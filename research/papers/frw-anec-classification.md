# Rigidity and Violation of Achronal Null Energy in Friedmann and Warped-Product Cosmologies with a Local Conformal-Anomaly Stress

Version 11 · Track A · R23

## Abstract

We study the exact four-dimensional law $G=D+T^Q$ with a prescribed local curvature tensor of trace $\alpha\Box R-\beta E_4/2$. On full Euclidean slices assume a smooth positive scale on the whole cosmic axis, one two-sided complete affine null geodesic and **global** residual null energy (NEC) for $D=G-T^Q$. The implication that **all** such flat Friedmann charts are Minkowski holds **exactly for** $\alpha=0$ or $\beta+9\alpha\le0$. For residual weak or dominant energy the region is $\alpha\le0$ or $\beta+9\alpha\le0$. Outside each region we exhibit a finite negative **Einstein** average; for both coefficients positive even $D=0$ suffices. For the small positive vacuum loads of §4.1 as $K_A=\sqrt{\beta/\alpha}\to\infty$, $\inf F\to-5$ and the active first and second derivative ratios grow as $2K_A$ and approximately $3.049K_A^2$. These classifications are analytical, including the end argument without bounds on expansion or integrability. Separately, strict positivity of the null Ricci coefficient $F$, or scalar/spectral amplitude at most $9/11$, forces flat staticity for all signs. Varying the coefficients and nonstatic profiles under the flat NEC hypotheses, we bound the amplitude infimum strictly between $123/61$ and $2.47975$ by an analytical multiplier estimate and a polynomial example. The chart records cover the amplitude test and the $\beta\ge0$ positivity test, not the full classification.

For $\alpha>0$ on whole-axis FRW, $F>0$ and residual NEC need hold only where $Y=\dot H-k/a^2>0$ to force $Y\le0$. In contrast, the flat monotonicity argument for $\beta+9\alpha\le0$ uses residual NEC **everywhere**. For $\alpha<0$, $\beta/|\alpha|>2$ on whole-axis full round slices with a null line, global residual NEC and $F\ge1/2$ force de Sitter. At ratios $7$–$28$ incomplete hemisphere charts instead allow a negative average with residual dominant energy and $F\ge1/500$. Their amplitude exceeds $1.8$ and normalized second derivative exceeds $3.76$ (joint cuts $9/11$ and $0.1$); their full-sphere extensions are complete. On the separate varying family covering ratios from $28$ to infinity, $\inf F\to0$ but the two active derivative ratios stay above $2.135$ and $5.8698$ by rational polynomial bounds.

On the five finite shapes' convex hull at fixed positive Euler weight and without extra radiation, every constant box assignment violates pointwise NEC somewhere for the assigned field and somewhere for the residual plus field, independently of the residual sign. The latter sum can have positive average. Both coefficients negative admit open cosmological-constant bounces. Without imposing FRW symmetry, every nonzero pair admits a Cauchy chart with residual weak energy and a finite negative achronal average. The pure negative Euler case uses a restricted domain and a hand proof, not an all-null-complete witness. These are conditional results for an unreduced tensor law, not a general quantum-state construction or a sign theorem for matter averages.

---

## 1. Introduction, local model, and scope of the phase map

In self-consistent semiclassical gravity, the stress tensor whose null average is tested must source the very geometry that determines the null geodesic and its causal structure. Graham and Olum [1, Condition 1] proposed the **achronal averaged null energy condition (ANEC)** as a self-consistent principle in the physical regime of semiclassical gravity, building on perturbative backreaction studies by Flanagan and Wald [2] (see also Kontou and Olum [3] for curved-spacetime proofs from quantum energy inequalities and Kontou and Sanders [4] for a broader review of energy conditions in general relativity and QFT). In Friedmann cosmology, Burwig and Easson [5, 6] give a kinematic obstruction for the *total* Einstein tensor: nonstatic geodesically complete flat ($k=0$) and open ($k=-1$) FRW spacetimes cannot obey affine ANEC, leaving the closed ($k=+1$) branch uniquely compatible with total affine ANEC among those nonstatic FRW branches. A negative average of $G$ need not be a negative matter average.

For comparison, [7, §VI, Theorem 1] treats Bianchi I on a Cartesian cover: null convergence on one two-sided complete null geodesic and on a null direction with spatial part in the kernel of its conserved momentum at each time forces staticity. Neither assumption there is a sign on $D$. In [6, (2.4)–(2.5), Thm 1 (3.4)–(3.5)] the flat/open Einstein integral uses independent endpoint limits and may be $-\infty$; (3) below requires absolute integrability.

Here we answer the sharper dynamical question for a prescribed four-dimensional local conformal-anomaly stress $T^Q[\alpha,\beta;g]$: **when does imposing the pointwise null energy condition only on the residual tensor $D = G - T^Q$ force geometric null convergence or achronal ANEC, and where do counterexamples survive?** Because $T^Q$ contains fourth-order metric derivatives, the residual null projection differentiates one curvature factor ($f = 1 - \alpha R/3$) while multiplying the null Ricci tensor by another ($F = f - 2\varepsilon\beta X$). That mismatch ($f \ne F$ whenever $\beta X \ne 0$) organizes the entire phase diagram—with complete flat-FRW rigidity (Theorems 2a–2b) serving as the central benchmark where both signs of $\alpha$ are controlled on full $\mathbb R\times\mathbb R^3$ charts, compared with all-curvature positive-box rigidity (Theorem 3), closed-FRW two-end calibrations (Theorem 4), closed physical-$\beta>0$ bounces (Theorem 5), and segregated unphysical-$\beta<0$ constructions (Theorem 6 and Appendix A).

### 1.1. Conventions, field equation, and scalaron sign

Work in units $8\pi G_{\rm N} = 1$ (restoring $\hbar = c_{\rm light} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$ when discussing physical scales) with metric signature $(-,+,+,+)$, curvature conventions

$$
R^a{}_{bcd} = \partial_c\Gamma^a_{bd} - \partial_d\Gamma^a_{bc}
 + \Gamma^a_{ce}\Gamma^e_{bd} - \Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd} = R^c{}_{bcd}, \qquad R = g^{ab}R_{ab},
$$

Einstein tensor $G_{ab} = R_{ab} - \tfrac12 R g_{ab}$, Schouten tensor $P_{ab} = \tfrac12(R_{ab} - \tfrac16 R g_{ab})$, and $\Box = \nabla^a\nabla_a$. For real constants $(\alpha,\beta)\in\mathbb R^2$, define the following local model (conserved on conformally flat metrics; for a convention comparison see [25, (2.13a,b)], not an identification with the unchecked [8])

$$
\begin{aligned}
H^{(1)}_{ab} &= 2\nabla_a\nabla_b R - 2g_{ab}\Box R + \tfrac12 g_{ab}R^2 - 2R R_{ab}, \\
H^{(3)}_{ab} &= R_a{}^c R_{cb} - \tfrac23 R R_{ab} - \tfrac12 g_{ab}R_{cd}R^{cd} + \tfrac14 g_{ab}R^2, \\
T^Q_{ab}[\alpha,\beta;g] &= -\tfrac{\alpha}{6} H^{(1)}_{ab} - \beta H^{(3)}_{ab},
\qquad G_{ab} = S_{ab} = D_{ab} + T^Q_{ab}.
\end{aligned}
\tag{1}
$$

Here $S = G$ is the **total** gravitational source and $D = G - T^Q$ is the **residual tensor** (named `Scl` in the formal Lean files; no underlying matter Lagrangian, equation of state, or quantum-state realization is assumed beyond smoothness, symmetry, and covariant conservation $\nabla^a D_{ab} = 0$). Equation (1) is studied as an exact, unreduced fourth-order tensor law; no perturbative reduction of order is applied.

Tracing (1) in four dimensions gives $\operatorname{tr} H^{(1)} = -6\Box R$ and $\operatorname{tr} H^{(3)} = \tfrac13 R^2 - R_{ab}R^{ab}$. On conformally flat spacetimes (vanishing Weyl tensor), the Euler density is $E_4 = R_{abcd}R^{abcd} - 4R_{ab}R^{ab} + R^2 = \tfrac23 R^2 - 2R_{ab}R^{ab}$, so

$$
\operatorname{tr}_g T^Q = \alpha\Box R - \tfrac{\beta}{2} E_4.
\tag{2}
$$

Two physical sign distinctions organize the $(\alpha,\beta)$ plane:

1. **Unitary Euler sign ($\beta > 0$ vs. $\beta < 0$).** For free conformal matter—and more generally for four-dimensional unitary parity-preserving CFTs with a unique stress tensor and positive $c_4$ obeying the conformal collider bound $a_4/c_4 \ge 1/3$ [9, (1)–(2); 10, (1.1) and scope in the introduction]—the Euler anomaly coefficient is strictly positive ($\beta > 0$, see §6.1). A finite local $R^2$ counterterm shifts $\alpha$ by an arbitrary $\Delta\alpha\in\mathbb R$ but cannot change $\beta$ [11, 12]. Accordingly, we segregate the physical half-plane $\beta > 0$ from the unphysical mathematical branch $\beta < 0$ (where Theorem 6 and Appendix A live).
2. **Scalaron trace-operator sign ($\alpha < 0$ vs. $\alpha > 0$).** At $\beta = 0$, $\alpha\ne0$, the field equation $D = G + (\alpha/6)H^{(1)}$ comes from the Jordan-frame metric Lagrangian $f_{\rm act}(R) = R - (\alpha/6)R^2$, whose trace is $\operatorname{tr} D = -R - \alpha\Box R = \alpha(\ddot R + 3H\dot R - \alpha^{-1}R)$ in FRW. With the trace source $\operatorname{tr} D$ held fixed, the homogeneous trace operator carries mass-squared $M^2 = -1/\alpha$ (a sign comparison for fixed trace source, not an independent linear-stability spectrum for arbitrary $D$). In **this comparison only**, $\alpha<0$ has $f_{\rm act}''=-\alpha/3>0$ and positive mass squared, whereas $\alpha>0$ has negative mass squared. A conformal scalar with the subtraction in §4.1 has the latter **box sign** but also nonzero Euler weight. Neither the fixed-source comparison nor a reconstructed scalar potential gives the coupled spectrum for the bounces below.

### 1.2. Chart predicates and canonical notation

In the chart theorems (Theorems 1, 2a, 5, 6, and Appendix A), a *spacetime* is a smooth Lorentzian metric $g$ on $\mathbb R^4$ with $g^{00} < 0$ and time orientation $dx^0 > 0$, conformally flat via **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive factor $\Omega$ satisfying $g = \Omega^2\phi^*m_{\rm M}$ (where $m_{\rm M} = \operatorname{diag}(-1,1,1,1)$; $\phi$ need not be surjective). The residual stress laws are:

- $\mathcal T_N(\alpha,\beta)$: residual pointwise NEC, $D(v,v)\ge 0$ for all null $v$;
- $\mathcal T_W(\alpha,\beta)$: residual pointwise WEC, $D(v,v)\ge 0$ for all causal $v$;
- $\mathcal T_\Lambda(\alpha,\beta)$: vacuum plus nonnegative cosmological constant, $D = -\Lambda g$ with $\Lambda \ge 0$ (which implies $\mathcal T_W$).

The admissibility predicates on $(g,S)$ are:

- $\mathcal A_{\rm true}$: no extra restriction;
- $\mathcal A_{\rm gh}$: Cauchy coordinate time (every curve on $\mathbb R$, locally absolutely continuous with future causal tangent and strictly positive time derivative a.e., with time bounded above has a future endpoint, and likewise to the past for time bounded below);
- $\mathcal A_{\rm small}(c)$: at every point, $\lvert\alpha R\rvert\le c$ and $\lvert\beta\lambda_{\rm Ric}\rvert\le c$ for every real eigenvalue $\lambda_{\rm Ric}$ of the mixed Ricci operator $R^a{}_b$;
- $\mathcal A_F$: at every point there exist $\mu, c_{\rm Sch}\in\mathbb R$ and a covector $\omega$ (of arbitrary causal type) such that $P = \mu g + c_{\rm Sch}\,\omega\otimes\omega$ and $F = f - 4\beta\mu > 0$ (pointwise, with no uniform floor); $\mathcal A_+ := \mathcal A_F \wedge (\forall x,\, f(x)>0)$; and $\mathcal A_{F \ge F_0}$ strengthens $\mathcal A_F$ by a uniform positive floor $F \ge F_0 > 0$.

A **null line** is a two-sided complete affinely parametrized geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere-zero null tangent $l = d\Gamma/d\lambda$ whose image is achronal (no two points can be joined by an absolutely continuous curve on a compact interval with $dx^0/ds > 0$ and $g(c',c')<0$ a.e.). Write $\mathcal P(\mathcal T,\mathcal A)$ (denoted `MC` in Lean) for the assertion that for every chart solution $(g,S)$ obeying $\mathcal T$ and $\mathcal A$ and every null line $\Gamma$,

$$
S(l,l) \in L^1(\mathbb R,d\lambda) \quad\Longrightarrow\quad \mathcal I(S,\Gamma) := \int_{\mathbb R} S(l,l)\,d\lambda \ge 0.
\tag{3}
$$

Table 1 distinguishes geometric tensors from scalar coefficients, and the variables used in the flat and round constructions.

**Table 1.** Canonical notation and crosswalk to constituent drafts (one meaning per symbol).

| Canonical symbol | Meaning | Constituent symbols mapped |
| --- | --- | --- |
| $G=S,\; T^Q,\; D$ | Einstein (total) tensor, local anomaly tensor (1), conserved residual tensor $G - T^Q$ | $S_{\rm res}$ (A01), $S_{\rm cl}$ (A03, A04, A08a), $D$ (A09b, A07d) |
| $\alpha,\beta;\;(\tilde\alpha,\tilde\beta)$ | Anomaly coefficients (length$^2$); signed pair $(\varepsilon\alpha,\varepsilon\beta)$ in §2 | $(A,B)$ in A01 |
| $\varepsilon \in \{+1,-1\},\; k\in\mathbb R$ | Base sign ($+1$ cosmological FRW, $-1$ static wall) and slice curvature parameter | $(\varepsilon, j)$ in A01; $k$ in A09b |
| $r, a(r), H$ | Base coordinate ($t$ FRW, $s_{\rm w}$ static), warp/scale factor $a>0$, rate $a'/a$ | $w$ (A01), $b$ (A03 §6) |
| $X, Y, U$ | $H^2 + k/a^2$, $H' - k/a^2$, $Y + 2X$ ($R = 6\varepsilon U$, $R_{ll} = -2Y(l^r)^2$) | $F$ for $U$ (A01); $W$ for $U$ (A03) |
| $\lambda_{\rm n}, \lambda_{\rm t}, P, \mu, c_{\rm Sch}$ | Mixed Ricci eigenvalues $3\varepsilon(X+Y), \varepsilon(3X+Y)$; Schouten $P=\mu g+c_{\rm Sch}\,\omega\otimes\omega$, $\mu=\tfrac12\varepsilon X$ | $A, B$ (A08a); $\lambda_t, \lambda_s$ (A07d) |
| $f, F$ | $1 - \alpha R/3 = 1 - 2\tilde\alpha U$ and effective null-Ricci coupling $f - 4\beta\mu = f - 2\tilde\beta X$ | $f_R, J$ (A01); $F_{\rm eff}$ (A04) |
| $\Pi, p, N$ | Normal residual $D_{rr}$ ($\rho$ in FRW), FRW pressure $p$, null coefficient $N$ in (8), equal to $D_{ll}/(l^r)^2$ only for $l^r\ne0$ | $\rho, P$ (A04, A07d) |
| $W_{\rm fl}, Z, \Omega_{\rm fl}, Q_{\rm fl}, J_{\rm fl}$ | Theorem 2a/2b flat cubic-corrected expansion, Riccati variable, Part II pair, and $a^3\Omega_{\rm fl}$ | $W, Z, J$ (A08a); $\Omega, Q$ (A09b II) |
| $P_0, r_Y, E, v_s$ | Theorem 3 (A09b I) blowup variables: $a^4 Y$, $(\dot Y + 4HY)/a$, $X + Y/2$, $Ha$ | $r, w$ (A09b §2) |
| $\eta, (\eta_-,\eta_+), v, u, T_\eta$ | Theorem 4 closed conformal time/strip $\subseteq(-\pi/2,\pi/2)$, $v=1/a$, $u=v'$, $\tan\eta$ | $(p,q), T$ (A07d, A09b §4) |
| $W_{\rm cl}, C_\star, \Xi, B, B_s, Q_s$ | Theorem 4 calibration defect $u+vT_\eta$, $2\beta+4\alpha$, $\Xi$, boundary functionals & shifted bracket | $W, C, B, Q_H$ (A07d, A07j, A09b §4) |
| $\varrho, \sigma_0, q(x), u_*, b_*, z_{\rm sc}$ | Theorem 5 closed ratio $\beta/\lvert\alpha\rvert$ ($\alpha<0$), rate, polynomial in $x=\tanh^2(\sigma_0 t)$, $(\lvert\alpha\rvert\sigma_0^2, \beta\sigma_0^2)$, $\arcsin(\tanh\sigma_0 t)$ | $\chi, c, u, B, z$ (A03, A09b) |
| $c_*, A_{\rm amp}, D_{\max}, D_j, D_j^{(\alpha)}, D_j^{(\beta)}$ | Joint amplitude $\sup\max(\lvert\alpha R\rvert,\max_{i:\lambda_i\in\mathbb R}\lvert\beta\lambda_i\rvert)$ ($c_*$ flat, $A_{\rm amp}$ general); active scale $D_{\max}=\max(\lvert\alpha\rvert,\lvert\beta\rvert)$; derivative ratios $D_j=D_{\max}^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$ ($j=1,2$) with $\alpha$- and $\beta$-scale components $D_j^{(\alpha)}, D_j^{(\beta)}$ | $c_*, A, D_j$ (A08a, A09b, A07d) |
| $\sigma, r_{\rm op}, \tau_s, L_{\rm ode}, \mathcal F_{\rm ode}, V_{\rm ode}$ | Theorem 6 open-FRW ($\alpha,\beta<0$) scale $\sqrt{-\alpha}$, ratio $\beta/\alpha>0$, $t/\sigma$, constraint, ODE RHS, Lyapunov | $s, r, L, F, V$ (A04) |
| $\chi_{\rm vec}, \kappa, \Delta\alpha, C_r, \Lambda_{\rm sp}$ | Vector trace weight ($-18$ or $+12$), full $R^2$ action coeff. ($\Delta\alpha=-96\pi G_{\rm N}\kappa$), shift, radiation const. $C_r/a^4$, heuristic species scale $M_{\rm P}/\sqrt{n}$ | $\chi, \eta, K$ (A01, A07d, A08a) |
| $m_{\rm M},\phi,\phi_{\rm sc},V$ | Minkowski metric, chart map, canonical scalar, its potential | $V(\phi_{\rm sc}(t))$ is the value along the orbit |
| $m_{\rm Ric},K_m,L_{\rm Hdy},S_{\rm bd}$ | Riccati ratio (16), multiplier cutoff, Hardy offset, common clause-5 bound | distinct from $K$ in (34) and endpoint $L_0$ in (13) |
| $y_{\rm fl},x_{\rm sp},P_{\rm sp},z_{\rm fl}$ | normalized flat rate, its square, speed polynomial, $\arcsin y_{\rm fl}$ | $x$ in §5.1 instead means $\tanh^2(\sigma_0 t)$ |
| $b_9,\chi_A,b_U,\varrho_F$ | $\beta+9\alpha$, positive-pair ratio $\beta/\alpha$, $-\beta/\alpha$ for $\alpha>0,\beta\le0$, and common recipe floor cutoff (§5.1) | $\chi_b$ in the flat comparison is $\chi_A$ for the positive pair |
| $s_{13},x_{\rm hyp},a_q,Q_q,\mathcal M$ | Auxiliary exponent displacement in (13), horospherical coordinate, assigned box coefficient, assigned field tensor and conditional sum $D+Q_q$ | $Q_q$ uses the same Euler weight; zero added radiation unless stated |
| $s$ | Real calibration shift indexing the boundary and interior expressions in §4.3 | Not the proper wall coordinate $s_{\rm w}$ |
| $x_{\rm rec},d_{\rm rec},B_{\rm rec},l_{\rm rec},m_{\rm rec},p_{\rm rec},n_{\rm rec},r_{\rm rec},A_{\rm rec}$ | Strict-recipe variable, reciprocal power, scale squared, endpoint and difference, tail constant, scaled null and normal blocks, signed box product (§3.1) | $r_{\rm rec}$ is not a coordinate |
| $\tau_A,y_A,u_A,p_A,\zeta_A,r_A,K_A$ | Flat time $t/\sqrt\beta$, signed rate $\sqrt\beta H$, square root on A, normalized speed, positive rate used as coordinate, density $\beta\rho/3$, $\sqrt{\chi_A}$ | $\zeta_A$ is **not** a square; $p_A$ need not be positive on later visits |
| $d,U_d,W_d,W_A,V_A,P_A,s_A,Z_A$ | Initial speed of comparison, first-rise speed and its square, competitor speed squared, envelope polynomial, peak cost, starting level, divided square difference | Zero load labels A, not the zero jet |
| $M_A,v_A,I_A,m_A,s_{\alpha},x_+$ | First maximum of the positive rate, speed divided by $K_A$, its first-rise rate integral, speed norm $\sup\lvert p_A\rvert$, short time $K_A\tau_A$, maximizing squared rate for the second derivative limit | $m_A$ always denotes the actual norm, also at zero load; not the energy bound $m_{\rm env}=\sqrt{3\chi_A}/2$ for family A |
| $y_m,q_m,t_m,n_m,z_{\rm bd},L_m,J_m,g_m,A_m$ | Normalized inverse $f$, ratio parameter, clipped trace variable, normalized squared rate, upper bound on $\zeta_m/y_m$, denominator, correction coefficient, integrating factor and numerator correction | Variable multiplier after (24); $s_m=fg_m'/g_m$ with derivative in $f$, not a variable power exponent |
| $q_{\rm off},J_s$ | Additive scale offset in §4.1; signed conserved fiber norm $a^4\gamma(\dot x,\dot x)$ in §3.1 and Appendix A | Neither is a multiplier parameter |
| $\phi_{51},V_{51};\ \beta_{16},y_{16},r_{16},u_{16}$ | Square root of $H$ and sextic potential in [51]; scalar Euler weight, squared radius in its units, $1-\dot a^2$ and normalized $Y$ in the comparison with [16] | Neither historical solution is a new orbit here |
| $A,\mathcal Y_0,\mathcal Y_1,\mathcal Y_2,\mathcal X,\mathcal U$ | Box magnitude in end units (37), three cleared jets after division by $A$, and numerators of $X,U$ over $q_A^2$ | $A$ is a parameter, not family A of §4.1 |
| $q_\circ,v_\circ^{\rm tail},w_\circ^{\rm tail},\mathcal G_d,\mathcal R_c,c_{\rm lim}$ | Central denominator and two central jet magnitudes, first-rate and radiation comparison polynomials, limiting scaled tolerance | §5.1; $d,c$ are trial thresholds in these polynomials |
| $C_Q,C_D,R_i^{\rm rad}$ | Radiation added to the field, subtracted from the residual, and cleared inverse fourth power at a probe | §6.1; $C_Q=C_D=C_r$ for a matched transfer |
| $d_{\rm ang},a_E,\xi_E$ | Conformal distance from a round turn, open radius ceiling, real part of a complex spectral pair | §§4.3, 4.2 and 6.3 respectively |
| $g_Q,j_Q,\widehat g_Q,\widehat j_Q$ | Rate-one null factors $2\bar Y,4\bar X\bar Y$ and their two-point weighted means | §6.1; $j_Q$ is the Euler column, not a derivative order |
| $\delta_D,d_D,s_D;\ w_U,z_U,e_U$ | HW3 deformation, denominator, squared sech; U1 log cosh, shifted log and exponential | Distinct from $d$ and from the interpolation weight in §5.1 |
| $h_\circ,g_\circ,v_\circ,m_\circ,d_\circ,\partial_\circ$ | Rate, speed, speed/rate, speed norm, comparison constant and time derivative on $\sqrt\alpha$ in family A | $h_\circ=y_A/K_A$, $g_\circ=p_A/K_A^2$ |
| $h_Q,c_Q,y_Q,\Delta_Q,g_{\rm mix},E_{\rm list}$ | Dimensionless box null term, assignment coefficient, normalized $Y$, null deficit, mixing allowance and Euler count (§6.1) | $a_q$ is dimensional; $c_Q=(\alpha-a_q)\sigma_0^2$ |
| $A_4,e_4,t_4,v_4,b_4,M_4$ | Static U4 box magnitude, inverse length, two hyperbolic tangents, signed Euler ratio, active scale ratio | §3.2 |
| $\alpha_{\rm KM},v_q,\mathcal H_q$ | Per-scalar finite stress coefficient in [54], negative assigned box/Euler ratio, null box correction per unit coefficient | Not the net action shift |
| $s_e,u_e,v_e,\mathcal E_e;\ u_P,E_P,S_P$ | Rescaled end time, rate, derivative variable and energy (§4.1); inverse conformal factor, shifted mixed Schouten and mixed residual (§3.3) | Local subscripts distinguish end and product tests |
| $R_P,\iota_P,h_P,b_P$ | Vertex size $v_P+2w_P$, boost speed, half-rapidity tangent (hyperbolic) and scalar Schur complement | §3.3, in the pulled-back null basis |

The norms in Table 1 are **global** along the unit base $r$ (cosmic time or proper distance); use $D_j=0$ for $Y\equiv0$, and no finite ratio claim for an unbounded denominator. A component superscript substitutes that coefficient's absolute value for $D_{\max}$. A joint test below means $A_{\rm amp}\le9/11$ **and** $D_1,D_2\le1/10$; it is not a pointwise relative test in the tails. No $Y$ is defined for a general chart; for a separate comparison fix the orthonormal frame (adapted comoving or wall frame for (4), conformally normalized Cartesian frame for lenses) before testing $D_{\max}^{j/2}|(\nabla^j R)_{i_1\cdots i_j}|\le |R|/10$ componentwise, including zeros without division (§6.3). The componentwise bound is frame dependent; neither diagnostic is a sufficient EFT criterion. All-null completeness means extension of **every** null initial datum for all affine time, not (3)'s single tested curve.

### 1.3. Coefficient map: change one hypothesis at a time

`[Lean: 4D chart]` and `[Lean: scalar ODE]` refer only to recorded comparator conclusions (Appendix B); `[Analytical]` denotes work outside them, and `[Computer-assisted / Analytical]` a computational sign check plus a separate geometric argument. No tag includes a new independent replay. The flat comparison is the benchmark. The others are **not cumulative**: all-time FRW uses full simply connected slices, a full round line requiring $L\le\pi$; the chart columns use §1.2 and need not admit a complete extension with those properties. A full sphere is not the hemisphere chart.

**Table 2a.** R = implication (3), with metric conclusion only as stated; C = counterexample; O = not settled by the indicated arguments. All columns use global residual NEC, except the explicit W columns, which use residual WEC. The two flat columns use **all** smooth positive scales over $\mathbb R$ with full Euclidean slices and both affine ends divergent. R there means every profile is static, without assuming integrability; C asserts existence, not a sign theorem on every nonstatic profile. Flat W has exactly the same entries with residual DEC, allowing the zero tensor. All-time FRW ranges over all three spatial curvatures and means a smooth positive whole-axis scale, complete simply connected spatial slices and a null line, not necessarily a single chart of §1.2. Chart columns assume no symmetry. Write $\varrho=\beta/|\alpha|$ for $\alpha<0$, $b_U=-\beta/\alpha$ for $\alpha>0,\beta\le0$.

| Region | Flat N | Flat W or DEC | All-time FRW N / W | Unrestricted chart N / W | Cauchy chart N | Cauchy chart W |
| --- | --- | --- | --- | --- | --- | --- |
| Origin | R static | R static | R / R | R / R | R | R |
| $\alpha>0,\ \beta\ge0$ | C | C (half power at zero; family A for $\beta>0$) | C / C (flat + round) | C / C | C | C (flat; also A07l in its range) |
| $\alpha>0,\ \beta<0$ | C for $b_U<9$, R otherwise | same | C / C (U1) | C / C | C | C (U1) |
| $\alpha<0,\ \beta>0$ | R through 9, C above | R (§4.1) | C / C below 1 (G3); C N above 3, C W above 4; O otherwise | C / C | C | C (G3 + A07i) |
| $\alpha<0,\ \beta\le0$ | R | R | C / C (G3 at zero, U3 below) | C / C | C | C |
| $\alpha=0,\ \beta>0$ | R static | R static | C / C (round) | C / C | C | C (A07l) |
| $\alpha=0,\ \beta<0$ | R static | R static | R / R (§4.2; integrability essential) | C / C | C (A07h.1) | C (restricted product §3.3, analytical) |

**Table 2b.** Independent restrictions on general charts under residual NEC. Every R survives W; C N alone leaves W open, C W implies C N. Unlisted subranges are O **here**. The last two columns test $A_{\rm amp}\le9/11$ alone and with the fixed-frame component bounds of §1.2, respectively. The lenses give C for every positive amplitude cutoff, with Cauchy time; the W strengthening for sufficiently small pulses is analytical, not the chart root. Floors include the Schouten restriction.

| Region | $F>0$ | $F\ge1/500$ | $F\ge1/2$ | Small | Small + slow |
| --- | --- | --- | --- | --- | --- |
| Origin or $\beta=0$ | R | R | R | R | R |
| $\alpha>0,\beta>0$ | O | O | O | O | O |
| $\alpha>0,\beta<0$ | C N for $b_U\ge7$ | C N for $7\le b_U\le\varrho_F$ | O | C W for $b_U>3/2$ (A02c) | O |
| $\alpha<0,\beta>0$ | C W for $\varrho\ge7$ | C W for $7\le\varrho\le\varrho_F$ | O | C W for $\varrho>3/4$ (A02) | O |
| $\alpha<0,\beta<0$ | O | O | O | O | O |
| $\alpha=0,\beta>0$ | R | R | R | O | O |
| $\alpha=0,\beta<0$ | R | R | R | O N; R W | O N; R W |

**Symmetric overrides.** On complete flat FRW both small columns are R static throughout. Strict positivity and either floor give R there for $\beta\ge0$ by Theorem 2a, $\alpha>0$ by Theorem 3, and in the remaining wedge by the whole-axis argument following Theorem 2b. In all-time FRW the small and joint (global $Y$ norms) tests give R for $\alpha\ge0,\beta\ge0$, also for $\beta=0$ and $\alpha=0,\beta<0$. With $\alpha>0$ either Euler sign gives R under $F>0$ and hence either floor. Otherwise retain the open cases of the chart tests unless restricted further: on the **full round line** with $\alpha<0$, small and joint give R for $\beta\le0$ and through $\varrho=51/2$ for $\beta>0$; W alone gives R for $0<\varrho\le17/6$. With the smaller amplitude cut $3/4$ the round exclusion holds at **all** positive ratios. See §4.3 for lower sufficient floors. The **half-floor without prior end data** in §4.3 uses $\varrho>2$, i.e. $C_\star>0$, not an arbitrary hemisphere or the entire negative-$\alpha$ half-plane. Theorem 5's round C examples persist on the sphere. Neither the static mirror nor the small lenses supply joint C.

The flat end proof in §4.1 uses global residual NEC, not just the sign wherever defocusing occurs. For $\alpha\ge0,\beta\ge0$ the small test gives $F>0$ on $Y>0$: if $X>0$ use $3(X+Y)=\lambda_{\rm n}$, otherwise the Euler term helps. At $\alpha=0$ use $N=-2FY$ directly. For general charts with $\alpha=0$ and $\mathcal A_F$, clause 5 gives (3) by the null equation, not a staticity theorem. For arbitrary signs in FRW, $2X=\lambda_{\rm t}-\lambda_{\rm n}/3$ gives $F\ge1-5c/3$, useful for $c<3/5$, not $9/11$ in general. For $\beta=0$, even without Schouten restrictions, $f>0$ (automatic for $c<3$) gives R by the cutoff argument in §4.1. The small-amplitude lenses are extendible and not all-null complete. No all-null or joint derivative assertion follows from their small column.

The chart cover is a **union**, not one plane-wide root. G3 and A07i fill the unrestricted W gap in A01. For Cauchy time the last W cell uses §3.3, **not** the A07h.1 wave. A07l is a separate shifted wave for $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$. Neither a Cauchy chart nor one complete line establishes an all-null extension. Table 2b imposes no Cauchy hypothesis; its static mirrors in particular do not have Cauchy time. The negative Euler W smallness implication is the local test in §6.3; it does not assert the same result for N at $9/11$.

**Table 3.** Index of main theorems and verification tiers in presentation order.

| Result | $(\alpha,\beta)$ regime | Geometry, domain & completeness | Residual & admissibility | Main conclusion | Verification tier |
| --- | --- | --- | --- | --- | --- |
| **Thm 1** (§3, A01) | All $(\alpha,\beta)\in\mathbb R^2$ | Conformally flat $\mathbb R^4$ charts (flat/hemisphere/$\mathrm{AdS}_3$; static non-GH) | $\mathcal T_N$ & $\mathcal T_W$, $\mathcal A_{\rm true}$ (unrestricted) | $\mathcal P(\mathcal T_N,\mathcal A_{\rm true}) \iff \alpha=\beta=0$; $\neg\mathcal P(\mathcal T_W,\mathcal A_{\rm true})$ for $\alpha>0$, $\alpha=0\wedge\beta\ne 0$, and $\alpha<0\wedge(\beta<0\vee\beta>-6\alpha)$; each explicit strict NEC recipe in (13)–(14) has $F<0$ somewhere | `[Lean: 4D chart]` (`anec-m2-iff`, conj. 1–3); scales/closed-cosh WEC+DEC/extensions `[Analytical]` |
| **Thm 2a** (§4.1, A08a) | Any $\alpha\in\mathbb R$ *(incl. $\alpha<0$)*, any $\beta$ (test 1) or $\beta\ge 0$ (test 2); $\alpha=0$ all $\beta$ (all $\mathcal A_F$) | Smooth flat FRW on $\mathbb R\times\mathbb R^3$, one two-sided complete null geodesic (and all $\mathcal A_F$ charts at $\alpha=0$) | Global residual NEC ($N\ge0$ in FRW); $\mathcal A_{\rm small}(c\le 9/11)$ or $\mathcal A_F$ ($\beta\ge 0$; all charts at $\alpha=0$) | **Flat with both affine ends:** $\dot a\equiv 0$ (Minkowski, $\mathcal I=0$); test 1 implies test 2 for $\beta\ge 0$; intermediate (24), tightened analytically to $(123/61,2.47975)$ in §4.1; **All charts at $\alpha=0$:** $\mathcal P(\mathcal T_N(0,\beta),\mathcal A_F(0,\beta))$ only, no metric conclusion | `[Lean: 4D chart]` (`anec-small-curvature`, `anec-effective-coupling` clauses 1–5); overlap/A08a.7–10 `[Analytical]` |
| **Thm 2b and whole-axis corollary** (§4.1) | $b_9\le0$; corollary classifies all signs | Flat jets for (19); full flat chart and two infinite affine ends for staticity | **Global** $N_0\ge0$; no floor, expansion bound or integrability for the corollary | $\Omega_{\rm fl}$ nonincreasing, constant only at $H=0$; exact N and W/DEC regions in Table 2a | [Lean: scalar ODE] (19), monotonicity and equality only; [Analytical] ends and converse |
| **Thm 3** (§4.2, A09b I) | $\alpha > 0$, any $\beta\in\mathbb R$ | Global FRW$_k$ on $t\in\mathbb R$, any $k\in\mathbb R$ | Conditional on $\{Y>0\}$: $F>0$ and $N\ge 0$ | $Y\le 0$ everywhere; corollaries: $k<0$ impossible, $k=0$ static (complete null geodesic), $k=1$ closed dS (full-$S^3$ null line) | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` I); corollaries `[Analytical]` |
| **Thm 4** (§4.3, A07d + A07j) | $\alpha \le 0$ (including zero), any $\beta$ ($C_\star\Xi<3$ automatic for $\beta\le -2\alpha$, not the end limit) | Closed FRW strip $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$ | Global $N\ge 0$; ($C_\star\Xi<3$ & $B\to 0$) or ($Q_s>0$ & $B_s\to 0$) | $v = h\cos\eta$ (closed dS); whole-axis round WEC excludes **noncosines** for $\varrho \le 17/6$; limiting shifted NEC+$F>0$ bracket infimum $11/9$ (A07j.3) | `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`); (29)–(30) are proof identities, not separate root clauses; end/WEC/A07j.3 `[Analytical]` |
| **Thm 5** (§5.1, A03 + A03f + A03i) | $\alpha < 0$, $\varrho=\beta/\lvert\alpha\rvert\ge 7$ *(physical $\beta>0$)* | Closed FRW open hemisphere (full $\mathbb R\times S^3$ complete, GH, $C^0$-inext.) | $\mathcal T_W$ (analytic DEC `1110`), pointwise $\mathcal A_+$ on the finite rows ($f>F$ by $X>0$); uniform floor $F\ge 1/500$ on $[7,28]$ (`[Analytical]`); $F_\infty\to 0$ on A03i | $\mathcal I < 0$ on complete achronal null line; crosses Thm 4 by $\sup C_\star\Xi \ge 3 + 3\lvert\alpha\rvert\,\lvert\mathcal I\rvert/L$; nonperturbative ($A_{\rm amp}>3/2$ on finite rows); five-row interpolation maximum $C_{r,\max}/\beta\in(0.8875\%,0.8876\%)$ | `[Lean: 4D chart]` (`wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); A03i `1110` `[Computer-assisted / Analytical]`; $F\ge 1/500$/DEC/crossing/$C_{r,\max}$/A03i.1/extension `[Analytical]` |
| **Thm 6** (§5.2, A04) | $\alpha < 0$, $\beta < 0$ *(unphysical $\beta<0$)* | Open FRW horospheric $\mathbb H^3$ chart (complete, GH, $C^0$-inext.) | $\mathcal T_\Lambda$ ($D=-\Lambda g$, $\Lambda=-3\beta/\alpha^2$), $\mathcal A_{\rm gh}$ | Global 4th-order ODE bounce, $\mathcal I < 0$; nonperturbative, sign-changing $f(0)=-1$, $F(0)=-1-2r_{\rm op}$ | `[Lean: 4D chart]` (`anec-m2gh-u3-all`, three chart negations); tuned profile/completeness/inext./A15 `[Analytical]` |
| **Prop. A.1** (App. A, A03 mirror) | $\alpha > 0$, $7\alpha\le -\beta$ *(unphysical $\beta<0$)* | Static $\mathrm{AdS}_3$-sliced Poincaré chart (non-GH; $\widetilde{\mathrm{AdS}}_3$ complete) | $\mathcal T_N$ (fails WEC; analytic SEC `1001`), pointwise $\mathcal A_+$ ($f>F$ by sign flip); floor $F\ge 1/500$ up to $b_U=\varrho_F$ (`[Analytical]`) | $\mathcal I < 0$ via sign-flip transfer of Thm 5 (separate NEC-only hypotheses) | `[Lean: 4D chart]` (`static-wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); $F\ge 1/500$/A03i mirror/extension/SEC `[Analytical]` |

### 1.4. Relation to external literature

Our results sit at the intersection of four established literatures, with the following scope. The equation locations below refer to the [correctness source audit](frw-anec-classification.review7.md#5-physical-conventions-and-numbered-primary-checks) and [physics source audit](frw-anec-classification.review8.md#6-primary-text-and-priority-audit), not a blanket reinspection of those editions. Their primary comparisons include [1, Condition 1 and following qualification], [6, (2.4)–(2.5), (3.5)], [7, §VI, Thm 1], [9, (1)–(2)], [10, (1.1) and introduction], [11, (3.6)–(3.9)], [12, (2.6)–(2.11), (2.15)–(2.16) and following text], [21, (2.9a), (2.10)], [25, (2.13a,b), (4.1)–(4.3b), (4.6a,b)], [28, preprint (3.8)], [40, Def. 1.3, Thm 1.6(i), (4.7), §5], [41, Cor. 1], [43, Thms 1.2, 4.1], [44, Thms 1–2], [47, (16)] and [48, Thm 1]. Other literature comparisons are historical reports from the constituent drafts, not premises of our derivations. The v8 preprint checks included [11, (3.6)–(3.8)], [12, (2.6)–(2.9)], [29, (28)–(32)], [40, Theorem 1.6 and proof before (5.4)], [50, Theorem 3.1(i), (3.10)], [56, (19)–(21), Theorem 1] and [57, Def. 1.1, Lemmas 2.1, 2.3–2.4 and Props. 3.1–3.2].

For [19] and [27] see the specific comparisons below. The checks of [26], the preprint of [28] and [40] versus [50] are carried forward from v9. See also the [v8 primary-source comparison](frw-anec-classification.review14.md#5-primary-texts-and-novelty-boundary).

1. **Trace-anomaly cosmology and higher-derivative bounces.** Conformal-anomaly backreaction in FRW spacetimes originates in Brown and Cassidy [8], Fischetti, Hartle, and Hu [14], Starobinsky [13, 15], Mamaev and Mostepanenko [16], Anderson [17, 18, 19], and Azuma and Wada [20], and continues in Hawking, Hertog, and Reall [12], Carlson et al. [21], Cesar e Silva, Bertini, and Shapiro [22, 23, 24], and Gao, Anderson, and Link [25]. As recorded in Appendix B (S11a), publisher paywalls prevented direct verification of the full primary equations in [8, 13, 14, 17, 18] (whereas Starobinsky 1981 [15] (1)–(4), (7), Hawking–Hertog–Reall [12], Carlson et al. [21], and Gao–Anderson–Link [25] were reported checked in the constituent audit; those historical checks are not new verifications here); we therefore make no historical priority or equation-overlap claims against those paywalled originals. In the [lower notice on p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) [19], Anderson starts (3.3) at the beginning of the universe and retracts the two general finite-probability assertions in the second paragraph after it (no particle horizon, or a horizon with positive ratio). Among asymptotically classical solutions, only the time-symmetric bounce has **finite probability in (3.3)**; the notice gives $\beta/\alpha>3$ for its existence **in Anderson’s notation**. This restricts the probability, not the existence of all other solutions. The ratio signs follow the [facsimile check](frw-anec-classification.review16.md#4-primary-comparisons-and-limits-of-novelty), not the ambiguous extracted glyphs. No coefficient translation from the unchecked [17] is assumed.

   **Open scalar precedent.** [16, pp. 10–11, (1)–(6), (8), (10), (12), (15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) uses $+---$, a negative source sign in (2), conformal-time dots and a finite removal of the first tensor after (5). For the massless scalar the local bracket in (6) is $[(d\log a/d\eta)^2+k]^2-2\delta_{k,-1}$ with prefactor $1/(480\pi^2a^2)$ inside $8\pi G_{\rm N}$. At $k=-1$ we have $(d\log a/d\eta)^2-1=a^2X$. The normalization below (10) gives the same reduction of (12):
   $$\alpha=0,\quad \beta_{16}=G_{\rm N}/(180\pi),\qquad 3X=3\beta_{16}X^2-6\beta_{16}/a^4.$$
   This is two real scalar Euler units in §6.1, with explicit **negative** radiation, no cosmological term. The expanding solution (15), (18) approaches Milne, not the exponential ends of Theorem 6. In contrast the **spinor** prefactor in (8) reads $11/(960\pi^2)$ without the corresponding $a^{-2}$. The spinor pair $(11/2,-51/2)\beta_{16}$ for Euler weight and radiation constant follows from (5), the scaling below (10) and (12) **alone**: it has Dirac normalization, but does not resolve (8). We do not silently insert a factor or use a spinor solution. See §5.3 for our separate tests on the scalar branch.

   **Choice of branch.** [26, p. 3730, §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes Taylor-expandable solutions from those of the unconstrained higher-order system. In [27, p. 1954, (3)–(9)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) the signature and Ricci contraction agree with ours. The expansion in (3) agrees with our first tensor but not with the **positive** inverse-metric variation printed there (see §6.1). In (4) the last curvature contraction has coefficient $-1$, leaving an algebraic Ricci square in the trace; cancellation in that convention requires $-2$. The trace of (5) is opposite to ours. Use the homogeneous particle-free **equation** (9) there, not an identification of the displayed tensors: its first bracket is
   $$2\dddot a\dot a/a^2-(\ddot a/a)^2+2\ddot a\dot a^2/a^3-3\dot a^4/a^4-2k\dot a^2/a^4+k^2/a^4=2H\dot U-YU.$$
   Hence comparison with our (9) divided by three gives $\alpha=6(\alpha_S+\beta_S)$ and $\beta=-\gamma_S$. In [27, pp. 1957–58, (32)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) the perturbative reduction gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$. The printed cosine in [(31)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5) gives $H^2+1/a^2-\Lambda/3=(2\Lambda/3)\tan^2(\sqrt{\Lambda/3}(t-t_0))$, not zero as required by (30) at $k=1$. The **cosh** in (38) satisfies the shifted equation. In (39) the mixed term is printed as $-2a\dot a\ddot a\dot N_{\rm lapse}/N_{\rm lapse}^3$. Squaring proper acceleration in $aN_{\rm lapse}(\ddot a/N_{\rm lapse}^2-\dot a\dot N_{\rm lapse}/N_{\rm lapse}^3)^2$ requires fourth power there. The difference starts at $(N_{\rm lapse}-1)\dot N_{\rm lapse}$ and does not affect the first variation at unit lapse, which gives the bracket above **including** the lapse-derivative contribution. This does not establish finite-lapse equivalence. Unlike [28, preprint (3.8) and following sentence], we do not divide by $\dot a$ at a turn or select a perturbative branch.
2. **Energy conditions in modified/$f(R)$ gravity and semiclassical ANEC.** Urban and Olum [29] studied anomalous ANEC violations on prescribed conformally flat backgrounds (transforming a quantum state and discarding an integrated Hessian boundary term, which is not a pointwise residual-NEC argument); Flanagan and Wald [2] and Kontou and Olum [3] studied perturbative/QEI-based ANEC. In metric $f(R)$ gravity ($\beta=0$), Santos et al. [30] analyze Jordan-frame energy conditions with separate derivative inequalities (noting their displayed flat scalar curvature sign is opposite to ours, while our $f_{\rm act}(R) = R - \alpha R^2/6$ has $f = f_{\rm act}'(R)$ and we do not impose a separate Hessian sign), while Capozziello, Lobo, and Mimoso [31, 32] emphasize the separation between matter/residual energy conditions and geometric focusing—precisely the distinction between $D_{ll}\ge 0$ and $Y\le 0$ quantified here. Unlike pure $f(R)$ gravity, turning on $\beta H^{(3)}$ decouples $F$ from $f$ in $D_{ll} = F R_{ll} - \nabla^2 f(l,l)$, breaking the Barceló–Visser [33] single-factor integration by parts.
3. **Lorentzian splitting, weighted focusing, and de Sitter uniqueness.** Galloway [34] proved the classical null splitting theorem under null completeness and geometric null convergence; Fewster and Galloway [35] and Fewster and Kontou [36] extended focusing to averaged/QEI bounds on the *total* Ricci tensor. For $\beta = 0$, the modified expansion $Z = 2\theta + (\log f)'$ appears in Jacobson, Kang, and Myers [37] for horizon entropy, and connects to Bakry–Émery weighted splitting theorems by Case [38], Galloway and Woolgar [39], and Woolgar and Wylie [40] (with an important weighted-completeness caveat resolved directly in §4.1). On closed spheres, Gao and Wald [41] (using null genericity, which de Sitter fails), Leblond, Marolf, and Myers [42] (conformal height vs. $\pi$), Galloway and Solis [43] (identifying an *open subset* of de Sitter containing a Cauchy surface under positive-$\Lambda$ vacuum or restricted DEC matter), and Folkestad and Hernández-Cuenca [44] (bounded $C^2$ conformal rescaling under geometric null convergence) provide the classical benchmarks against which Theorem 4's residual calibration is contrasted.
4. **Domain-wall/cosmology duality and holographic $c$-theorems.** Skenderis and Townsend [45] paired cosmologies with domain walls by reversing the normal signature and scalar potential; Grisa and Pujolàs [11] and Pujolàs [46] studied anomaly-dressed AdS-sliced walls; Nakayama [47] derived a monotone $c$-function on flat static warps after setting the $\Box R$ anomaly coefficient to zero. Our §2 generalizes that pairing to both anomaly coefficients simultaneously while retaining the fourth-order $H^{(1)}$ sector.

The [15, pp. 438–439, (1)–(2)] comparison uses $+---$ and photon weights $k_2=62,k_3=-18$ after (2); (3)–(4),(6) include further production or nonlocal terms. It does not identify [13]. In [29, (28)–(32)] the third tensor is opposite, the first agrees, and $\beta_U=-1/(5760\pi^2),\gamma_U=-2\beta_U$ give equal positive scalar weights, outside either lens wedge. Compare [30, (8),(13)–(15a)] for separate Hessian tests, [33, (2.7)–(2.9)] for the single denominator and [37, (26)] for horizon expansion. In [46, §2.B (24)–(28)] the AdS exterior has a width-dependent radiation pressure and separate junction condition; it is not the smooth fourth-order residual considered here. The Euclidean integral constant in [12, (2.15)–(2.16) and following text] is fixed there by the chosen regular solution, not a freely transferable Lorentzian state.

---

## 2. Master signed warped-product reduction and sign-flip duality

All six constituent drafts share a single warped-product calculation. Let $\varepsilon \in \{+1, -1\}$ and $k \in \mathbb R$, and consider a smooth four-dimensional metric on a coordinate domain with base coordinate $r$ ($r = t$ for $\varepsilon = +1$, cosmological FRW; $r = s_{\rm w}$ for $\varepsilon = -1$, static domain wall) and positive warp/scale factor $a(r)$:

$$
g = -\varepsilon\,dr^2 + a(r)^2 \gamma_{\varepsilon k},
\qquad (\tilde\alpha,\tilde\beta) := (\varepsilon\alpha,\varepsilon\beta).
\tag{4}
$$

Here $\gamma_{\varepsilon k}$ is a smooth three-dimensional metric of constant sectional curvature $\varepsilon k$—Riemannian for $\varepsilon = +1$ (Euclidean $\mathbb R^3$, round $S^3$, or hyperbolic $\mathbb H^3$ for $k=0,+1,-1$) and Lorentzian for $\varepsilon = -1$ (Minkowski $\mathbb R^{1,2}$ for $k=0$ or $\mathrm{AdS}_3$ for $k=+1$). Primes in this section denote $d/dr$. Define

$$
H = \frac{a'}{a},\qquad X = H^2 + \frac{k}{a^2},\qquad Y = H' - \frac{k}{a^2},\qquad U = Y + 2X.
\tag{5}
$$

These satisfy $X' = 2HY$ and $U' = Y' + 4HY$ identically.

**Lemma 1 (master signed reduction) `[Analytical]`.** *For the metric (4) with total source $S = G$ and residual tensor $D = G - T^Q[\alpha,\beta;g]$ from (1):*

1. *The mixed Ricci operator is diagonal with normal eigenvalue $\lambda_{\rm n} = 3\varepsilon(X+Y)$ and triple tangential eigenvalue $\lambda_{\rm t} = \varepsilon(3X+Y)$, scalar curvature $R = 6\varepsilon U$, and Schouten tensor*
   $$
   P = \tfrac12\varepsilon X\,g - Y\,dr^2.
   \tag{6}
   $$
   *In any pointwise rank-$\le 1$ decomposition $P = \mu g + c_{\rm Sch}\,\omega\otimes\omega$, the scalar $\mu = \tfrac12\varepsilon X$ is unique by rank (and is related to the triple mixed Ricci eigenvalue by $\lambda_{\rm t} = 2\mu + R/6$, distinguishing the Schouten metric coefficient $\mu$ from $\lambda_{\rm t}$). Hence $f = 1 - \alpha R/3 = 1 - 2\tilde\alpha U$ and $F = f - 4\beta\mu = 1 - 2\tilde\alpha U - 2\tilde\beta X$.*
2. *For every null vector $l$ with base component $l^r$,*
   $$
   G_{ll} = R_{ll} = -2Y(l^r)^2, \qquad
   D_{ll} = F R_{ll} - \nabla^2 f(l,l) = N(l^r)^2,
   \tag{7}
   $$
   *where*
   $$
   \begin{aligned}
   N &= -2YF + 2\tilde\alpha(U'' - H U') \\
     &= -2YF + 2\tilde\alpha\bigl(Y'' + 3H Y' + 4Y(Y + k/a^2 - H^2)\bigr).
   \end{aligned}
   \tag{8}
   $$
   *Thus residual NEC holds throughout the chart iff $N \ge 0$ everywhere.*
3. *The normal residual component $\Pi := D_{rr}$ (energy density $\rho = D_{tt}$ when $\varepsilon = +1$; radial pressure $D_{s_{\rm w}s_{\rm w}}$ when $\varepsilon = -1$) is*
   $$
   \Pi = 3X - 3\tilde\beta X^2 + \tilde\alpha(3YU - 6H U'),
   \tag{9}
   $$
   *with tangential block $D_{ij} = \varepsilon(N - \Pi)g_{ij}$. Both $G$ and $D$ are smooth, symmetric, and covariantly conserved via $\Pi' + 3HN = 0$ without dividing by $H$.*
4. *(Sign-flip duality.) Reversing $(\varepsilon, \alpha, \beta) \mapsto (-\varepsilon, -\alpha, -\beta)$ at fixed $(k, a)$ preserves $(\tilde\alpha,\tilde\beta)$, hence leaves $f$, $F$, $N$, $\Pi$, and $G_{ll} = -2Y(l^r)^2$ invariant while reversing the causal type of the base and the sign of the slice curvature.*

*Proof.* Using fiber indices $i,j,m$, the only nonzero Christoffel symbols beyond $\bar\Gamma^i_{jm}(\gamma_{\varepsilon k})$ are $\Gamma^r_{ij} = \varepsilon H g_{ij}$ and $\Gamma^i_{rj} = H\delta^i_j$. Substituting into the curvature formula with $\bar R^i{}_{jmn} = \varepsilon k(\delta^i_m\gamma_{jn} - \delta^i_n\gamma_{jm})$ yields $R_{rr} = -3(X+Y)$, $R_{ij} = \varepsilon(3X+Y)g_{ij}$, $R_{ri} = 0$, and $R = 6\varepsilon U$, giving the mixed eigenvalues and (6). Uniqueness of $\mu = \tfrac12\varepsilon X$ follows because the difference of two tensors of rank at most one cannot equal a nonzero multiple of the rank-four metric $g$ (no differentiation of witnesses is ever performed). Note $\lambda_{\rm t} - R/6 = \varepsilon(3X+Y) - \varepsilon(2X+Y) = \varepsilon X = 2\mu$.

For null $l$, $g_{ij}l^i l^j = \varepsilon(l^r)^2$, so $R_{ll} = \left[-3(X+Y) + (3X+Y)\right]\,(l^r)^2 = -2Y(l^r)^2$. In $H^{(3)}_{ll}$, all metric multiples drop out, leaving $\varepsilon\left[(3X+Y)^2 - 9(X+Y)^2 + 8UY\right]\,(l^r)^2 = 4\varepsilon XY(l^r)^2 = -2\varepsilon X R_{ll}$. For any function $\psi(r)$, the Hessian has blocks $\psi''$ and $-\varepsilon H\psi' g_{ij}$ (with $\Box\psi = -\varepsilon(\psi'' + 3H\psi')$), so $(\nabla^2\psi)(l,l) = (\psi'' - H\psi')(l^r)^2$. Combining these in $D = G + (\alpha/6)H^{(1)} + \beta H^{(3)}$ gives (7)–(8) (using $U'' - HU' = Y'' + 3HY' + 4Y(H' - H^2)$). For the $rr$-component, $R_{cd}R^{cd} = 9(X+Y)^2 + 3(3X+Y)^2$ yields $2(\nabla_r\nabla_r R - g_{rr}\Box R) = -6H R' = -36\varepsilon H U'$ and $\tfrac12 g_{rr}R^2 - 2R R_{rr} = 18\varepsilon Y U$, so $H^{(1)}_{rr} = 18\varepsilon YU - 36\varepsilon H U'$ and $H^{(3)}_{rr} = -3\varepsilon X^2$; multiplying by $\alpha/6$ and $\beta$ establishes (9). Conservation $\nabla^a D_{ai} = 0$ holds by slice isotropy; for the base component, $\nabla^a D_{ar} = -\varepsilon(\Pi' + 3HN)$, where the $\tilde\beta$-terms cancel via $X' = 2HY$ and the $\tilde\alpha$-coefficient reduces to $3U(Y' + 4HY - U') = 0$. Part 4 is immediate from invariance of $(\tilde\alpha,\tilde\beta)$. $\square$

### 2.1. Conformal representations and affine null lines

On a base interval in (4) containing zero (translate the reference point if necessary), define conformal base parameter and affine parameter by

$$
\vartheta(r) = \int_0^r \frac{ds}{a(s)}, \qquad \lambda(r) = \int_0^r a(s)\,ds, \qquad d\lambda = a(r)\,dr = a^2\,d\vartheta.
\tag{10}
$$

The affine map is a diffeomorphism onto $\mathbb R$ exactly when both endpoint integrals of $a\,dr$ diverge. A positive lower bound on the **whole real base** suffices, not on a cut (take $a=1$ on $(-1,1)$). A fiber geodesic of squared speed $\varepsilon$ defined throughout the conformal interval lifts to an affine null geodesic with $dr/d\lambda=1/a$, $d\vartheta/d\lambda=1/a^2$; substitute in the connection of Lemma 1. It is complete with the two divergences. Static null tangents with $l^r=0$ need not vanish and are not these lifts. For any corresponding compact intervals with endpoints indexed by $i=1,2$,

$$
\int_{\lambda_1}^{\lambda_2}G_{ll}\,d\lambda=-2\int_{\lambda_1}^{\lambda_2}\frac{Y}{a^2}\,d\lambda=-2\int_{r_1}^{r_2}\frac{Y}{a}\,dr=-2\int_{\vartheta_1}^{\vartheta_2}Y\,d\vartheta.
\tag{11}
$$

Take both endpoints to the ends to obtain $\mathcal I$ in (3) only for $\int |Y|\,dr/a<\infty$. For example, flat $a=2+\sin t$ has a complete straight conformal line but $Y/a=(-2\sin t-1)/(2+\sin t)^3$ recurs with both signs.

Table 4 collects the five explicit global chart conformal maps $g = \Omega^2\phi^*m_{\rm M}$ and distinguished null lines used across Theorems 1, 2a, 5, 6, and Appendix A.

**Table 4.** Conformal maps $g = \Omega^2\phi^*m_{\rm M}$ and two-sided complete achronal null lines on $\mathbb R^4$.

| Geometry $(\varepsilon, k)$ | Slice metric $\gamma_{\varepsilon k}$ | Conformal map $\phi$ and factor $\Omega$ | Distinguished null line $\Gamma(\lambda)$ | Conformal image $\phi(\Gamma)$ |
| --- | --- | --- | --- | --- |
| Flat FRW $(+1, 0)$ | $dx^2+dy^2+dz^2$ | $(\vartheta(t),x,y,z)$, $\Omega=a$ | $(t,\vartheta,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Static plane $(-1, 0)$ | $-dt^2+dy^2+dz^2$ | $(t,\vartheta(s_{\rm w}),y,z)$, $\Omega=a$ | $(\vartheta,s_{\rm w},0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Closed FRW hemisphere $(+1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $d\mathbf\Upsilon\cdot d\mathbf\Upsilon$ on $\Upsilon_4>0\subset S^3$ | $D_0^{-1}(\sin\vartheta,\Upsilon_1,\Upsilon_2,\Upsilon_3)$, $\Omega=aD_0$, $D_0=\cos\vartheta+\Upsilon_4$ | Great circle $\mathbf\Upsilon=(-\sin\vartheta,0,0,\cos\vartheta)$ | $\tfrac12(\tan\vartheta,-\tan\vartheta,0,0)$ |
| Static $\mathrm{AdS}_3$ Poincaré $(-1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $dy^2+e^{-2y}(-dt^2+dz^2)$ | $(t,e^y\cos\vartheta,e^y\sin\vartheta,z)$, $\Omega=ae^{-y}$ | $(\tan\vartheta,s_{\rm w},-\log\cos\vartheta,0)$ | $(\tan\vartheta,1,\tan\vartheta,0)$ |
| Open FRW horospheric $(+1, -1)$ | $dx_{\rm hyp}^2+e^{2x_{\rm hyp}}(dy^2+dz^2)$ | $(w\sinh\vartheta,w\cosh\vartheta,y,z)$, $w=e^{-x_{\rm hyp}}$, $\Omega=a/w$ | $(t,\vartheta,0,0)$ | $(e^{-\vartheta}\sinh\vartheta,\,e^{-\vartheta}\cosh\vartheta,\,0,\,0) = \tfrac12(1-e^{-2\vartheta},\,1+e^{-2\vartheta},\,0,\,0)$ |

In all five rows, $\phi$ preserves time orientation and maps $\Gamma$ into a straight Minkowski null line (generally only an interval, e.g. in Row 5, where $w = e^{-\vartheta}$ gives $\phi_0 + \phi_1 = 1$ and $d\phi_0 = -d\phi_1 = e^{-2\vartheta}d\vartheta > 0$); any absolutely continuous future timelike competitor maps to a curve with $T' > \lvert\mathbf X'\rvert$ a.e., ruling out endpoints on $\Gamma$. In Row 5 (horospheric $\mathbb H^3$), any future timelike curve also directly satisfies $dx_{\rm hyp}/dv < (dt/dv)/a$ a.e., so $\vartheta(t)-x_{\rm hyp}$ strictly increases.

---

## 3. Unrestricted baseline classification (A01)

Before imposing curvature bounds, positive effective coupling, or boundary control, we establish the unrestricted baseline for the entire $(\alpha,\beta)$ plane.

**Theorem 1 (coefficient-plane classification) `[Lean: 4D chart]` (`anec-m2-iff`, conjuncts 1–3).** *For all $\alpha,\beta\in\mathbb R$:*

1. *(Unrestricted residual NEC, conjunct 1)*
   $$
   \mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_{\rm true}\bigr)
   \quad\Longleftrightarrow\quad
   \alpha = 0 \ \text{and}\ \beta = 0.
   \tag{12}
   $$
   *More specifically, the following constructions (not the exposed negation alone) show that at every $(\alpha,\beta)\ne(0,0)$ there exists a chart witness from Table 4 (flat FRW, static plane, closed-FRW open hemisphere, or static wall with Poincaré-patch $\mathrm{AdS}_3$ fibers—not four-dimensional AdS, since $Y > 0$) with $Y > 0$ everywhere, $G(l,l) = -2Y/a^2 \in L^1(\mathbb R,d\lambda)$, and $\mathcal I(G,\Gamma) < 0$ on a two-sided complete achronal null geodesic.*
2. *(Unrestricted residual WEC, conjuncts 2–3)* *$\mathcal P(\mathcal T_W(0,0), \mathcal A_{\rm true})$ holds, whereas*
   $$
   \bigl(\alpha > 0\bigr) \;\vee\; \bigl(\alpha = 0 \wedge \beta \ne 0\bigr) \;\vee\; \bigl(\alpha < 0 \wedge (\beta < 0 \vee \beta > -6\alpha)\bigr)
   \quad\Longrightarrow\quad
   \neg\mathcal P\bigl(\mathcal T_W(\alpha,\beta),\,\mathcal A_{\rm true}\bigr),
   $$
   *leaving unrestricted chart residual WEC undecided in `m2_iff` solely on $\alpha < 0,\; 0 \le \beta \le -6\alpha$.*

*Proof sketch.* At $(\alpha,\beta) = (0,0)$, $T^Q \equiv 0$, so $G = D$ obeys pointwise NEC and $\mathcal I \ge 0$ by integration (nonvacuous on Minkowski space). For $(\alpha,\beta)\ne(0,0)$, Lemma 1 reduces residual NEC to $N \ge 0$ in (8) while $Y > 0$ gives $\mathcal I < 0$ via (11):

1. *Flat slices ($k=0$, covering $\alpha\ne 0$ and $\beta+9\alpha\ne 0$).* Take $a(r) = \cosh(\mu_{\rm f} r)^{h/\mu_{\rm f}}$ with $h,\mu_{\rm f} > 0$, $\kappa_{\rm f} = \mu_{\rm f}/h$, and $\xi = \tanh^2(\mu_{\rm f} r)\in[0,1)$. Then $H = h\tanh(\mu_{\rm f} r)$, $Y = h\mu_{\rm f}(1-\xi) > 0$, $\mathcal I = -2h\int_{-1}^1 (1-T^2)^{h/(2\mu_{\rm f})}\,dT \in (-4h,0)$, and (8) factors affinely as
   $$
   N = Y\bigl[(1-\xi)L_0 + \xi L_1\bigr], \qquad
   L_0 = -2 + 4\tilde\alpha\mu_{\rm f}(3h-\mu_{\rm f}), \qquad
   L_1 = -2 + 4\tilde\beta h^2 + 4\tilde\alpha\mu_{\rm f}(2\mu_{\rm f}-3h).
   \tag{13}
   $$
   Positive $(h,\mu_{\rm f})$ making $L_0,L_1\ge 0$ exist if and only if $\tilde\alpha\ne 0$ and $\tilde b_9 := \tilde\beta + 9\tilde\alpha > 0$ (since $\tilde b_9 - [\tilde\beta + \tilde\alpha\kappa_{\rm f}(2\kappa_{\rm f}-3)] = \tilde\alpha(3-\kappa_{\rm f})(2\kappa_{\rm f}+3) > 0$). Setting $\kappa_{\rm f} = 3 - s_{13}$ ($s_{13} = \tilde b_9/(18\tilde\alpha+\tilde b_9)$) for $\tilde\alpha>0$ and $\kappa_{\rm f} = 3 + s_{13}$ ($s_{13} = \tilde b_9/(\tilde b_9-22\tilde\alpha)$) for $\tilde\alpha<0$, with numerical values in a fixed length unit (coefficients in its square, rates in its inverse) and $h = 1 + (4\lvert\tilde\alpha\rvert s_{13})^{-1} + \tilde b_9^{-1}$ (note $h\mu_{\rm f}$ scales as $h^2\kappa_{\rm f}$), makes $L_0, L_1 > 0$. Choosing $\varepsilon = +1$ covers $\beta+9\alpha > 0$ and $\varepsilon = -1$ covers $\beta+9\alpha < 0$.
2. *Curved slices ($k=+1$, closing the two missing lines $\alpha=0$ and $\beta=-9\alpha$).* Take $a(r) = w_0\cosh(c_0 r)$ with $C_0 := c_0^2 > K_0 := w_0^{-2} > 0$, so $\lvert\vartheta\rvert < \pi/(2w_0 c_0) < \pi/2$, $\xi=\tanh^2(c_0r)$, $X = K_0 + (C_0-K_0)\xi$, $Y = (C_0-K_0)(1-\xi) > 0$, and $\mathcal I = -\pi(C_0-K_0)/(c_0 w_0) < 0$. Equation (8) again factors affinely:
   $$
   N/Y = (1-\xi)M_0 + \xi M_1, \qquad
   M_0 = -2 + 4K_0(\tilde\alpha+\tilde\beta) + 8\tilde\alpha C_0, \qquad
   M_1 = -2 + 4C_0(\tilde\beta-\tilde\alpha).
   \tag{14}
   $$
   With $C_0 = 2K_0$, the explicit choice $K_0 = [2(\tilde\beta+5\tilde\alpha)]^{-1} + [4(\tilde\beta-\tilde\alpha)]^{-1}$ yields $M_0,M_1 > 0$ whenever $\tilde\beta+5\tilde\alpha > 0$ and $\tilde\beta > \tilde\alpha$. Selecting $\varepsilon = \operatorname{sgn}\beta$ (when $\alpha=0$) or $\varepsilon = -\operatorname{sgn}\alpha$ (when $\beta=-9\alpha$) covers both missing lines.
3. *Unrestricted residual WEC (conjunct 2 of `m2_iff`).* In `anec-m2-iff/src/Main.lean` the flat FRW helper `clause_W1` uses $\alpha>0,-9\alpha<\beta\le9\alpha/2$; closed `clause_HW1` uses $\alpha\ge0,\beta>0,\beta\ge2\alpha$, and `clause_HW2` uses $\alpha<0,\varrho>6$. The static plane supplies `clause_W2` ($\alpha>0,\beta<-9\alpha$) **and** `clause_W3` (both negative); the static curved helpers `clause_A1` and `clause_A2` cover respectively $\alpha=0,\beta<0$ and $\alpha>0,\beta=-9\alpha$. These are sufficient, overlapping helper ranges, not optimality statements. Static WEC tests tangential energy, not $D_{rr}\ge0$.

A scale-homogeneous alternative cover `[Analytical]` avoids small denominators away from $(0,0)$: take flat $\kappa_{\rm f} = 8/3$, $h^2 = 3/\lvert\alpha\rvert$, $\varepsilon = \operatorname{sgn}\alpha$ for $\lvert\beta\rvert\le 6\lvert\alpha\rvert$ ($L_0 = 26/3$, $L_1 \ge 2/3$), and curved $K_0 = 4/\lvert\beta\rvert$, $C_0 = 2K_0$, $\varepsilon = \operatorname{sgn}\beta$ for $\lvert\beta\rvert > 6\lvert\alpha\rvert$ ($M_0 > 2/3$, $M_1 > 74/3$). $\square$

*Static-plane comparison with Nakayama [47].* For $(\varepsilon,k)=(-1,0)$ with $a = e^{\phi_N}$, our reduced equation reads $N = -(2 + 4\beta(\phi_N')^2)\phi_N'' - 2\alpha(\phi_N^{(4)} + 3\phi_N'\phi_N''' + 6(\phi_N'')^2)$, matching Nakayama's displayed Eq. (16) only after eliminating the $\alpha\Box R$ term ($\alpha = 0$) with his parameter $a$ in the slot of $\beta$; this is a match strictly between displayed reduced equations without alleging any error in his Eq. (15).

### 3.1. Why unrestricted witnesses fail physical admissibility (`[Analytical]`)

**Energy tests for the strict recipes only.** Put $x_{\rm rec}=1-\xi$. In (13) use $(d_{\rm rec},B_{\rm rec},l_{\rm rec},m_{\rm rec},p_{\rm rec})=(\kappa_{\rm f},h^2,L_1,L_0-L_1,3(1-\tilde\beta h^2))$; in (14) with $C_0=2K_0$ use $(1,K_0,M_1,M_0-M_1,6(1-2\tilde\beta K_0))$. From (9) and conservation,
$$n_{\rm rec}=N/B_{\rm rec}=d_{\rm rec} x_{\rm rec}(l_{\rm rec}+m_{\rm rec} x_{\rm rec}),\qquad r_{\rm rec}=\Pi/B_{\rm rec}=p_{\rm rec}+3l_{\rm rec} x_{\rm rec}/2+3m_{\rm rec} x_{\rm rec}^2/4.$$
Here $l_{\rm rec},l_{\rm rec}+m_{\rm rec}>0$, so NEC holds and $r_{\rm rec}$ increases. Test inclusive inequalities on $[0,1]$ by continuity. Beyond NEC the W, dominant and strong tests are respectively $r_{\rm rec},2r_{\rm rec}-n_{\rm rec},3n_{\rm rec}-2r_{\rm rec}\ge0$ in FRW and $n_{\rm rec}-r_{\rm rec},n_{\rm rec}-2r_{\rm rec},2r_{\rm rec}-n_{\rm rec}\ge0$ on the wall (density $n_{\rm rec}-r_{\rm rec}$, normal pressure $r_{\rm rec}$, two pressures opposite the density, all scaled). Codes follow Table 6.

* For powers with $A_{\rm rec}=\tilde\alpha B_{\rm rec}<0$, $r_{\rm rec}(1)=3A_{\rm rec}d_{\rm rec}^2<0$: FRW 1001, static 1110.
* For the positive signed box powers of §3, $2<d_{\rm rec}<3$. The quadratics $2r_{\rm rec}-n_{\rm rec},3n_{\rm rec}-2r_{\rm rec},n_{\rm rec}-r_{\rm rec}$ have positive initial slopes, so minima occur at endpoints. Their waist values are $2d_{\rm rec}[1+A_{\rm rec}d_{\rm rec}(2d_{\rm rec}-3)]>0$, $6d_{\rm rec}[A_{\rm rec}d_{\rm rec}(5-2d_{\rm rec})-1]$, $d_{\rm rec}[A_{\rm rec}d_{\rm rec}(9-4d_{\rm rec})-2]$. Thus FRW W and DEC, and static SEC, hold iff $p_{\rm rec}\ge0$. FRW SEC requires and suffices that $p_{\rm rec}\le0$ and the second waist value be nonnegative; static W likewise with the third. Static DEC always fails. In the homogeneous alternative $d_{\rm rec}=8/3,A_{\rm rec}=3$ the first criterion is $\tilde\beta/\tilde\alpha\le1/3$ and both latter waist tests fail.
* Curved zero-box, seam and homogeneous recipes, in that order: $2r_{\rm rec}-n_{\rm rec}$ increases (derivative $2l_{\rm rec}+m_{\rm rec} x_{\rm rec}>0$) to $1/2,-26/5,-32-8\tilde\alpha/\tilde\beta$; $r_{\rm rec}(1)=3/4,-12/5,-9+36\tilde\alpha/\tilde\beta$. On the first, $3n_{\rm rec}-2r_{\rm rec}=6-9x_{\rm rec}^2/2$ and $n_{\rm rec}-r_{\rm rec}=3-2x_{\rm rec}-3x_{\rm rec}^2/4$ are positive. Hence FRW 1001 throughout, static 1100 on the first and 1110 on the others. These are not tests of arbitrary retunings or new clauses of Theorem 1.

The following analytical diagnostics clarify the physical admissibility boundaries of Theorem 1 and motivate §§4–5:

1. **Flat FRW rigidity on the line $\alpha = 0$.** On spatially flat FRW ($k=0$) with $\alpha = 0$ and a two-sided complete null geodesic, (8) becomes $(4\beta H^2 - 2)\dot H \ge 0$. For $\beta \le 0$ this gives $\dot H \le 0$ immediately; for $\beta > 0$, $\dot H \le 0$ on $(-b,b)$ with $b = (2\beta)^{-1/2}$, so $\lvert H\rvert \ge b$ anywhere traps $H$ beyond $\pm b$ in one time direction, making $\int a\,dt$ finite at that end and contradicting null completeness. Thus $\dot H \le 0$ everywhere, and the same exponential tail bound forces $H \equiv 0$. Thus a nonstatic, two-ended cosmological example on $\alpha=0$ with global residual NEC in the whole-axis FRW class (4) requires curved slices. This is not a restriction on general conformally flat charts.
2. **Global scale diagnostics.** For (13) and (14) let $\gamma_{\rm var}=\mu_{\rm f},c_0$ respectively. Maximizing $2\sqrt\xi(1-\xi)$ and $2|(3\xi-1)(1-\xi)|$ gives $D_1=4\gamma_{\rm var}\sqrt{D_{\max}}/(3\sqrt3)$ and $D_2=2D_{\max}\gamma_{\rm var}^2$; the pointwise tail ratio $D_{\max}|Y''/Y|$ instead tends to $4D_{\max}\gamma_{\rm var}^2$. For (13),
   $$
   A_{\rm amp}=h^2\max\{6|\alpha|\max(\kappa_{\rm f},2),3|\beta|\max(\kappa_{\rm f},1)\},\quad
   \inf F=\min\{1-2\tilde\alpha h^2\kappa_{\rm f},1-(4\tilde\alpha+2\tilde\beta)h^2\}.
   $$
   In (14) with $0<K_0<C_0$, $A_{\rm amp}=C_0\max(12|\alpha|,3|\beta|)$; minimize $F$ over $1-2\tilde\alpha(C_0+K_0)-2\tilde\beta K_0$ and $1-(4\tilde\alpha+2\tilde\beta)C_0$. These are endpoint tests because the blocks are affine in $\xi$. On the homogeneous cover the pairs $(A_{\rm amp},D_2)$ are $(\max(48,24|\beta/\alpha|),\tfrac{128}3\max(1,|\beta/\alpha|))$ and $(24,16)$; the curved $D_{\max}\sup|R|=96$ is **not** the joint amplitude. The strict $\alpha=0$ prescription in (14) has $(9/2,3)$, $|\beta|\sup|R|=18$, $f=1$, $\inf F=-2$. On the explicit strict choices the joint test fails: for (13) already $L_0>0$ forces $6|\alpha|h^2\max(\kappa_{\rm f},2)>1$ (for $\kappa_{\rm f}>3$ use the displayed recipe $3<\kappa_{\rm f}<4$ and its $h$); for (14) $M_1>0$ implies $A_{\rm amp}>6/5$. Integrating $N/a^2=FR_{ll}-d^2f/d\lambda^2$ with vanishing derivative endpoints forces $F<0$ somewhere on **these** strict $Y>0$ witnesses, not on all counterexamples.
3. **Global hyperbolicity and extensions.** On full FRW products with whole cosmic axis and complete slices, an inextendible causal curve with a finite cosmic endpoint has a Cauchy spatial tail by the speed bound $1/a$, impossible on a complete slice. A geodesic has conserved spatial momentum norm $J=a^2|d\mathbf x/ds|_\gamma$ and $(dt/ds)^2=J^2/a^2-g(\dot\Gamma,\dot\Gamma)$; a positive lower bound on $a$ bounds both speeds on every finite affine interval and gives continuation by completeness of the slice and the geodesic equation. Thus [48, Thm 1] applies (smooth time-oriented GH and timelike complete), not to a single line or to a cut. The certified curved chart $(+1,+1)$ uses an open hemisphere $\Upsilon_4 > 0$, which is **not** globally hyperbolic and loses off-axis geodesics at the omitted equator; analytically, its natural $\mathbb R\times S^3$ extension is globally hyperbolic, geodesically complete (all causal types), preserves achronality ($\Delta\vartheta < \pi$), and is **$C^0$-inextendible** by Galloway–Ling–Sbierski [48, Theorem 1]. By contrast, both static charts ($\varepsilon = -1$) map to finite-width slabs or wedges in Minkowski space and are **not** globally hyperbolic (bounded causal diamonds approach the omitted boundary faces); the Poincaré $\mathrm{AdS}_3$ fiber is additionally null-incomplete unless analytically extended to $\widetilde{\mathrm{AdS}}_3$ (which is complete and smoothly inextendible, though still non-globally-hyperbolic; continuous inextendibility of static walls is not claimed without a separate argument).

   For the static plane on its full normal axis use $J_s=a^4\gamma(\dot x,\dot x)$, a **signed** constant, so $\dot s_{\rm w}^2=g(\dot\Gamma,\dot\Gamma)-J_s/a^2$. The lower bound on $a$ bounds the normal speed and $a^{-2}$, the fiber reparametrization rate. The complete flat fiber thus gives all-type completeness even though the slab is not globally hyperbolic. The same continuation applies after replacing the Poincaré fiber by its complete cover, not on the cut itself.
4. **FRW-symmetric globally hyperbolic residual WEC+DEC coverage (`[Analytical]`).** Distinguishing unrestricted chart WEC (Theorem 1(2), which uses non-GH static walls where needed) from **FRW-symmetric, globally hyperbolic** residual WEC gives family-dependent boundaries (all with $F \le 0$ / $F < 0$ somewhere):
   - *Flat power-cosh obstruction on $\alpha > 0, \beta \ge 0$:* On any flat power-cosh profile $a(t) = \cosh(\mu_{\rm f} t)^{h/\mu_{\rm f}}$, asymptotic density $\rho(\infty) = 3h^2(1 - \beta h^2) \ge 0$ forces $\beta h^2 \le 1$, whereas central NEC $L_0 = -2 + 4\alpha h^2\kappa_{\rm f}(3-\kappa_{\rm f}) \ge 0$ forces $\alpha h^2 \ge 2/9$ (since $\kappa_{\rm f}(3-\kappa_{\rm f}) \le 9/4$). Dividing yields the exact flat power-cosh WEC obstruction **$\beta/\alpha \le 9/2$** (excluding, e.g., pure Maxwell vectors at $\chi_{\rm vec} = +12$ where $\beta/\alpha = 31/6$).
   - *Complete FRW-symmetric WEC+DEC cover of $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$:* Taking $a(t) = \sqrt{\cosh(2ht)}$ ($\kappa_{\rm f} = 2$, $4\alpha h^2 = 1$) on complete flat FRW gives $f \equiv 0$, $F = -(\beta/(2\alpha))\xi \le 0$, $N = 2h^2(\beta/\alpha)\xi(1-\xi) \ge 0$, $\rho = 3h^2(1 - \frac{\beta}{4\alpha}\xi^2) \ge 0$, and $2\rho - N = 6h^2[1 - \frac{\beta}{12\alpha}\xi(4-\xi)] \ge 6h^2(1 - \frac{\beta}{4\alpha}) \ge 0$ (`1110`) throughout **$0 \le \beta/\alpha \le 4$**. To cover $\beta/\alpha \ge 3$ and the pure-Euler ray $\alpha = 0, \beta > 0$ (where the $C_0 = 2K_0$ recipe (14) fails WEC with residual `1001` because $\beta C_0 = 3/2 > 1$), take the closed-cosh bounce $a(t) = w_0\cosh(c_0 t)$ with **$\beta K_0 = 3/5$, $\beta C_0 = 4/5$**, conformal duration $L = \pi\sqrt{K_0/C_0} = \pi\sqrt{3}/2 < \pi$, and analytical $\mathbb R\times S^3$ completion (complete, GH, $C^0$-inextendible, $\mathcal I < 0$). Single-box 2D exact rational Bernstein certification on $(\alpha/\beta, \xi) \in [0, 1/3]\times[0,1]$ proves $N/Y \ge 2/15 > 0$, $\beta\rho \ge 12/25 > 0$, $\beta(2\rho - N) \ge 24/25 > 0$, and $F \le -1/5 < 0$ ($F \in [-3/5, -1/5]$ at $\alpha = 0$), while SEC fails at $\xi = 1$ ($\beta(\rho+3p) \to -24/25 < 0$, global `1110`). Overlapping on $\beta/\alpha \in [3, 4]$, these two families supply FRW-symmetric GH WEC+DEC counterexamples across the entire closed first quadrant $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$.
   - *Flat FRW WEC on $\alpha > 0, -9\alpha < \beta < 0$ (and failure for $\alpha < 0, \beta > 0$):* On (13) with $L_0, L_1 > 0$, exact conservation gives $d\rho/d\xi = -\tfrac32 h^2[(1-\xi)L_0 + \xi L_1] < 0$, with $\rho(0) = 3\alpha(h\mu_{\rm f})^2$ and $\rho(\infty) = 3h^2(1 - \beta h^2)$. For $\alpha > 0, -9\alpha < \beta < 0$, both $\rho(0) > 0$ and $\rho(\infty) > 3h^2 > 0$, so monotonicity forces $\rho > 0$ globally (flat FRW GH residual WEC). Conversely, for $\alpha < 0, \beta > 0$, $\rho(0) = 3\alpha(h\mu_{\rm f})^2 < 0$, so flat power-cosh always fails WEC at $t = 0$.

For the closed first-quadrant cover in item 4, put $z_c=\alpha/\beta$. The degree-two Bernstein triples in $\xi$ for $\beta\rho$ and $\beta(2\rho-N)$ are respectively $(18+21z_c,33/2-12z_c,12)/25$ and $(34-2z_c,30-16z_c,24)/25$. Here $A_{\rm amp}=\max(12/5,48z_c/5)$, $D_2=8/5$, $\inf F=-3/5-16z_c/5$. These are separate from the strict $C_0=2K_0$ recipes.

**Slow but large.** In (13) take $\varepsilon=1$, $\nu=h/\mu_{\rm f}\ge1$, $\alpha\mu_{\rm f}^2=1/[2(3\nu-1)]$, $\beta\mu_{\rm f}^2=(1-\alpha\mu_{\rm f}^2)/\nu^2$. Both $L_i=0$, so $D=-3\nu^2\mu_{\rm f}^2(\alpha\mu_{\rm f}^2)g$. At $\nu=1$ the active $D_2=3/2$ (only $1/2$ on the $\alpha$ scale); at $\nu=5$ it is $27/350\simeq0.0771$, but $D_1=4\sqrt{27/700}/(3\sqrt3)>0.1$. For $\nu\ge6$, $D_2=1/(3\nu-1)$, $D_1\to0$ while $c_*=6\nu^2/(3\nu-1)\to\infty$. The family can be slow in **both** global diagnostics but never passes the joint test. The exponent is $\nu$, not its reciprocal.

### 3.2. Independent Cauchy witnesses and the curved gaps

`m2_globally_hyperbolic` (Challenge lines 296–306) has **chart** negations: N for $\alpha\ne0,\beta+9\alpha>0$, W for $\alpha>0,-9\alpha<\beta\le9\alpha/2$, and cosmological residual through $3\alpha$ on the same open-left range. The flat witness and its geometry give the flat interpretation. Its $\alpha+\beta<0$ W clause negates `MCinf`, **not** (3): `MCinf` implies `MC`, not conversely. A separate bounded static Cauchy example U4 at $\alpha<0,-7/2\le\varrho\le15/4$ gives N, not an FRW or W conclusion.

* **U1**, $\alpha>0,\beta\le0$, including and below the flat seam: open $k=-1$, $\mu_U^2=8/\alpha$, $w_U=\log\cosh(\mu_U t)$, $z_U=w_U+3/2$, $a=z_U/\mu_U$. Thus $X=-e^{-2w_U}/a^2$, $Y=(z_U+1)e^{-2w_U}/a^2$. See `m2gh_open` and the `aU`, `RU` construction (Main around 7331–7356) for W and N. Already $\alpha R(0)=32/3$, $F(0)=-23/9+64\beta/(9\alpha)$; this is not small.
* **G3**, $\alpha<0,0\le\varrho<1$: use the open version of (14), $a=(-K_0)^{-1/2}\cosh(\sqrt{C_0}t)$, $K_0=-5/[2(-\alpha-\beta)]$, $C_0=1/(\beta-\alpha)$. Then $M_0=8\varrho/(1+\varrho)$, $M_1=2$, $F(0)=-4+2/(1+\varrho)$ and $|\alpha R(0)|\ge9$. With $M(\xi)=N/Y$, integration of conservation gives $2\rho-N=6C_0(1-\beta C_0)+(C_0-K_0)(1-\xi)(M(\xi)+3M_1)/2>0$, hence DEC by hand, SEC fails in the tails. The W chart root is `m2gh_wec_gap` (Main 2078–2100); A07i for $\varrho\ge1$ is instead a spacelike-normal de Sitter throat.
* **Round, $\alpha<0$**: (14) gives N for $\varrho>3$ with $K_0=1/(\beta-3|\alpha|)$, $C_0/K_0=(\varrho+1)/4$, and W for $\varrho>6$ with $C_0=1/\beta$, $K_0/C_0=(\varrho+4)/(2(\varrho-1))$ (check $M_i$ and $\rho(1)$). HW3 fills $4<\varrho\le6$: set $\delta_D=(\varrho-4)/40$, $s_D=\operatorname{sech}^2(t/\sqrt\beta)$, $a^{-2}=(1-2\delta_D)s_D(1+\delta_D s_D)/\beta$. Then
  $$\beta Y=\frac{\delta_D s_D^2(2+6\delta_D-\delta_D s_D+6\delta_D^2s_D-\delta_D^2s_D^2+2\delta_D^3s_D^2)}{(1+\delta_D s_D)^2}>0,\quad L\le\pi\sqrt{(1-2\delta_D)(1+\delta_D)}<\pi.$$
  The W calculation is in `anec-m2-wec-final/src/Main.lean` 7018, 7198–7213, 7386–7451, 7642–7706; the root at Challenge 249–253 gives only the unrestricted union, leaving $[1,4]$ in that quadrant. Here $\beta X\to1$, $F\to4/\varrho-1<0$. These are not positive-coupling results.

For these cosmologies $Y>0$, $Y/a$ is integrable and §3.1 applies to the full models; in the round cases $L<\pi$ preserves the line. Both $G$ and $T^Q$ fail NEC and thus all four tests. Here are the residual and scale calculations beyond the W clauses.

**Logarithmic U1** ([derivation A01q–q.2](../../logs/20261228T210002Z.md#open-logarithmic-bounce)). Include $b_U=0$ and write $e_U=e^{-2w_U}$. Then $U/\mu_U^2=(z_U-1)e_U/z_U^2$ and $3(X+Y)/\mu_U^2=3e_U/z_U$ dominates $|3X+Y|/\mu_U^2$. The scalar and **normal** magnitudes decrease outwards, as does $|X|$ (for the scalar the logarithmic derivative in $w_U$ is $1/(z_U-1)-2-2/z_U<0$). The tangential magnitude $e_U|z_U-2|/z_U^2$ in these units vanishes at $z_U=2$ and rises again, but never exceeds the normal magnitude. Thus $A_{\rm amp}=\max(32/3,16b_U)$ and $\min F=F(0)$. For $y_U=Y/Y(0)=9e_U(z_U+1)/(10z_U^2)\le e_U$, $d_U=-\partial_{w_U}\log y_U=2+2/z_U-1/(z_U+1)\le44/15$. Then
$$
\partial_{\mu_U t}^2 y_U=y_U[(1-e_U)(d_U^2-\partial_{w_U} d_U)-e_U d_U].
$$
The negative magnitude peaks at $44/15$ centrally; the positive part is at most $[(44/15)^2+8/9]/4$ since $-\partial_w d_U\le8/9$. Thus $D_2=352D_{\max}/(15\alpha)$ and $D_1\le88\sqrt{8D_{\max}/\alpha}/(45\sqrt3)$.

From (9), $\rho/\mu_U^2=3e_U z_U^{-4}[31z_U^2-16z_U-32+e_U(8b_U-24z_U^2+16z_U+24)]$. Conservation gives $3N=-z_U\partial_{w_U}\rho$ (extend by continuity), so $N/\rho\sim2z_U/3$: DEC fails. SEC requires $3N-2\rho\ge0$, equivalently $b_U\ge b_{\rm sec}:=\max_{w_U\ge0}[-(e^{2w_U}A_U+B_U)/(32(w_U+2))]$, where the ascending coefficients in $w_U$ of $4A_U,4B_U$ are $(-187,970,988,248),(144,-1376,-1472,-384)$. The derivative of this quotient has sign opposite to $e^{2w_U}(1379+7458w_U+8368w_U^2+3464w_U^3+496w_U^4)-2896-5888w_U-3776w_U^2-768w_U^3$, negative at zero with all nonconstant Taylor coefficients positive. This gives one maximum ($b_{\rm sec}\simeq0.44516$; use the exact test for equality), not the central test $43/256$.

**Cosh and HW3** ([A01k, A01l–l.2](../../logs/20261228T140002Z.md#closed-bounces)). The G3 identity for $2\rho-N$ also proves DEC for the round W choice above 6; $M_0=0$ and $\rho(0)>0$ exclude SEC. On the other round choice above 3, $\beta C_0=\varrho(\varrho+1)/[4(\varrho-3)]>1$ excludes WEC and DEC by the tail. Use §3.1's endpoint formulas for both; for G3 use the same affine blocks with $K_0<0$, taking both absolute endpoints before maximizing. Its $F$ is smallest at zero.

For the N choice put $c_N=|\alpha|C_0$, $k_N=|\alpha|K_0$ and $q_N=k_N/c_N$. Since $M_1-M_0=4[(\varrho+3)c_N-(\varrho-1)k_N]>0$, conservation gives $(3N-2\rho)_\xi=3(C_0-K_0)(1-\xi)(M_1-M_0)$. SEC on this NEC branch therefore needs exactly $c_N[2(\varrho+1)q_N-(\varrho-1)q_N^2-3]\ge1$ by the waist. In the specified N recipe $c_N=k_N+1/4$, $M_0=0$ and $|\alpha|\rho(0)/3=-3k_N^2-k_N/2-1/16<0$, so SEC holds, WEC fails.

For HW3 set $s_D=\operatorname{sech}^2(t/\sqrt\beta)$ as above, $d_D=1+\delta_D s_D$, $\sqrt\beta H=\tanh(t/\sqrt\beta)(2-d_D^{-1})$. In the displayed formula for $\beta Y$, the bracket $P_D$ exceeds $1.94$ and $|\partial_{s_D}P_D|<0.08$ for $0<\delta_D\le1/20$. Thus $\partial_{s_D}\log Y=2/s_D+P_D'/P_D-2\delta_D/d_D>1.8$ for $s_D>0$, the center maximizes $Y$, and $D_2\ge 2\partial_{s_D}\log Y|_{1}>3.6$. As $X$ increases and $Y$ decreases outwards, $\inf F=4/\varrho-1<0$. For reproducible DEC and SEC tests use (8)–(9) to form the polynomials
$$
G_{\rho D}=-\rho/(3P_{\rm wt}),\quad G_{ND}=-N/(2P_{\rm wt}),\quad P_{\rm wt}=\delta_D^2s_D^2|\alpha|/(\beta^2d_D^4).
$$
Cancel exact factors before extending to the edges. In the tensor Bernstein basis of bidegree $(6,7)$ on $(s_D,20\delta_D)\in[0,1]^2$ (conversion below (21) in each variable), the least controls of $-G_{ND},-G_{\rho D},G_{ND}-3G_{\rho D},-\partial_{s_D}^2(G_{\rho D}-G_{ND})$ are $46,40,40,240$. Hence DEC holds. For SEC the concave difference must be nonnegative: at $s_D=0$ it is $40+120\delta_D$, at 1 its ascending coefficients in $\delta_D$ are $(4,-140,-839,-1958,-2471,-1860,-812,-160)$. Thus SEC holds through its unique positive root inclusive ($\varrho\simeq4.98793$). For $a_q\ge0$, the §6.1 split $D+Q_q$ on HW3 has the integrated null projection of $[1+(|\alpha|+a_q)R/3]G_{ll}$ since $dR/d\lambda$ vanishes at both ends. This is negative ($R,Y>0$), as is the $Q_q$ average; both tensors fail all four tests. No field state is implied.

For the **global** HW3 rates write $\beta Y=\delta_D j_D$, $j_D=s_D^2 g_D$, $g_D=2(1+\delta_D)/d_D^2+(1+2\delta_D)/d_D-1+2\delta_D$. Then $\beta(X+Y)=1+\delta_D s_D^2/d_D+3\delta_D^2s_D^2(1-s_D)/d_D^2$ increases with $s_D$: after factoring $\delta_D s_D/d_D^3$ the positive term is at least 2 against loss at most $3\delta_D(1+\delta_D)$. Since $X,Y>0$ and $\varrho>4$, $A_{\rm amp}=3(1+2\delta_D)/(1+\delta_D)$. Put $B_D=2g_D+s_Dg_D'$ (prime here in $s_D$). The reciprocal powers give $2\le g_D\le2.3$, $-.265\le g_D'<0$, $0<g_D''\le.037$, $g_D'''<0$ and $g_D''\le-3\delta_D g_D'$. Hence $B_D>3.7$, $B_D'<0$, $B_D''\le.148$, $0<j_D''\le4.637$. The maximum of $2s_D^2\sqrt{1-s_D}B_D/g_D(1)$ gives $D_1$ at the unique root of $(4-5s_D)B_D+2s_D(1-s_D)B_D'=0$ in $(3/4,4/5)$: the log derivative decreases by $B_D''/B_D<.041$ and changes sign there. The second numerator $(4s_D-6s_D^2)j_D'+4s_D^2(1-s_D)j_D''$ lies between $-2j_D'(1)$ (attained) and $2j_D'(1)/3+16(4.637)/27<2j_D'(1)$. Thus $D_2=2B_D(1)/g_D(1)$, not the relative tail value 16. At $\delta_D=.05$ the rounded pair is $(1.1191,3.7746)$.

**Static U4** (analytical diagnostics; [profile and scaling](../proofs/anec-m2gh-u4/src/Main.lean#L3685-L3695)). On the §3.2 interval set $A_4=-\alpha$, $e_4=3/(8\sqrt{A_4})$, $a=[\cosh(8e_4r)/\cosh^8(e_4r)]^{7/15}$ in (4) with $\varepsilon=-1,k=0$. For $t_4=\tanh(e_4r)$, $v_4=\tanh(8e_4r)$, $A_4X=49(v_4-t_4)^2/25$, $A_4Y=21[8(1-v_4^2)-(1-t_4^2)]/40$. At zero $N/Y=83/80<\Pi/Y=441/40$, hence negative slice density. In the tails $Y<0$, $N/Y\to-7/8$, $\Pi=O(Y^2)$ so $2\Pi-N<0$ fails SEC. The static N witness therefore has $G/D/T^Q$ signs 0000/1000/0000. Since $1\le a\le128^{7/15}$, the optical range is infinite; the flat plane proof gives Cauchy time, all-geodesic completeness and [48], unlike a finite slab. The waist maximizes $|Y|$ by $|v_4|\ge|t_4|$. Thus $A_{\rm amp}\ge(147/40)\max(6,3|\beta|/A_4)$, $\min F\le-127/20$, $D_2\ge657D_{\max}/(32A_4)$ from $Y''(0)/Y(0)=-146e_4^2$, and at $v_4=1/2$, $D_1>(3/8)(46/7)\sqrt{D_{\max}/A_4}$. For the actual minimum compare 1 with stationary values of $1-2A_4Y-(4A_4-2\beta)X$ including zero on $0\le t_4<1$ (three rational tangent doublings).

**Global U4 extrema (analytical).** Write $b_4=\beta/A_4$, $M_4=\max(1,|b_4|)$, $z_4=t_4/v_4\in[1/8,1)$ by concavity of $\tanh$ and continuity at zero. The increasing ratio $(8-z_4^2)/(1-z_4)^2\ge511/49$ shows that both $A_4(2X+Y)$ and $A_4(X+Y)$ peak at $147/40$ and are at least $-21/40$. The tangential magnitude is at most $147/25+147/40<441/40$. Thus the amplitude bound above is exact. So is $D_2=657M_4/32$: the signed derivative factor $512h_4(v_4^2)-h_4(t_4^2)$, $h_4(u)=-1+4u-3u^2$, ranges between $-511$ (attained at zero) and $512/3+1$, since $4v_4^2-3v_4^4\ge t_4^2$. Exactly
$$D_1=\frac{3\sqrt{M_4}}{56}\max_{0\le t_4\le1}\{128v_4(1-v_4^2)-2t_4(1-t_4^2)\}.$$
The negative part has magnitude below one; the value at $.08$ exceeds 49. Use $v_4=P_4/Q_4$ with $P_4,Q_4$ the difference and sum of $(1\pm t_4)^8$.

For $C_4=(4-2b_4)49/25$ put $J_4=C_4(P_4-t_4Q_4)^2-(21/20)(8P_4^2-t_4^2Q_4^2)$. Then $F=-127/20-J_4/Q_4^2$. The ratio test puts the minimum at zero iff $b_4\ge-311/392$; below this transition use the **first** positive stationary point. For reproduction, degree-25 Bernstein controls of $J_4'Q_4-2J_4Q_4'$ at $b_4=-7/2,-311/392,15/4$ have signs $0+^5-^{19}+$, $0^3-^{21}+^2$, $0-^8+^{17}$ (exponents count entries). On each parameter interval interpolate the controls affinely: on the first, indices 3–5 switch in descending index order and 24 switches independently; on the second indices 9–23 switch in descending index order (compare each left value divided by left minus right). Ignoring zeros gives at most two interior roots below the transition, one otherwise. The initial sign and $F=1+(21/20)(1-t_4^2)+O((1-t_4)^2)$ at the outer end force these counts. Thus on either half-axis there is just one outer maximum above one and one zero. No part of this extremum test is a chart receipt.

**A conditional field-count comparison.** Every unshifted nonempty $+12$ list in (42) has $b_{\rm list}=\beta/\alpha\ge1$. Through $b_{\rm list}=3$ take $\kappa_{\rm f}=1+\sqrt{1-b_{\rm list}/3}$, $2\alpha h^2\kappa_{\rm f}(3-\kappa_{\rm f})=1$ in (13). Above 3 take $C_0=1/[2(\beta-\alpha)]$, $K_0/C_0=(b_{\rm list}-3)/(b_{\rm list}+1)$ in (14). Both endpoints of the respective null factor vanish; $D=-\Lambda g$, $\Lambda=3C_0(1-\beta C_0)>0$ (replace $C_0$ by $h^2$ in the flat case). The tail is on the upper algebraic root for $b_{\rm list}>9/4$; compare [25, (4.6a,b)], not a perturbative selection. For one Maxwell vector $b_{\rm list}=31/6$, $K_0/C_0=13/37$, $\alpha C_0=3/25$, $\beta C_0=31/50$, $\Lambda=57C_0/50$, $\inf f=13/25$, $\inf F=-18/25$. This is a trace-coefficient match, not a state calculation.

On either branch $G,D,T^Q$ have respectively `0000`, `1110`, `0000`; $A_{\rm amp}$, $\inf F$ and $D_j$ follow by the endpoint and width formulas of §3.1. For $n_v$ identical $+12$ vectors $C_0\ell_{\rm P}^2=18\pi/(5n_v)$, $\sup R\ell_{\rm P}^2=216\pi/(5n_v)$, $A_{\rm amp}=93/50$, $D_2=31/25$: 136 copies suffice for the scalar in Planck units to fall below one, not for joint smallness.

### 3.3. A Cauchy W counterexample on the pure negative Euler ray [Analytical]

Use the [two-factor construction](../anec/round2/corner4.md#L118-L139) **only on narrower diamonds**. All coordinate letters in this subsection carry a local product meaning. Normalize $\alpha=0,\beta=-1$; multiplying the metric by $b_E>0$ gives $\beta=-b_E$ with the same covariant residual. Write $m_P=-2dv_P\,dw_P+|dy_P|^2$, $y_P\in\mathbb R^2$, $X_P=(v_P,w_P,y_P)$, $A_P=(1,0,0)$, and
$$t_P^2=(v_P+2w_P)^2-4|y_P|^2,\quad z_P^2=1+(v_P-2w_P)/t_P,\quad U_P=t_P(3z_P+z_P^2)/4.$$
Take positive roots on $v_P+2w_P>2|y_P|$, $z_P^2>0$. Put $W_P=3\sqrt2/4$, $C_P=W_P+1/2$, $u_P=U_P(X_P)U_P(A_P-X_P)/C_P$, $g=u_P^{-2}m_P$. For sufficiently small $\kappa_P>0$ take the intersection of the chronological future of $(a_P,-\kappa_P a_P(1-a_P),0)$, $0<a_P<1$, with the chronological past of the reflected curve (unions over independent parameters).

**Reduction and central line.** Raise the first index with $m_P$ in $E_P=u_P\partial^2u_P+(1/4-|du_P|_{m_P}^2/2)m_P$. The conformal connection gives $E_P=g^{-1}P+I_4/4$. Substituting $g^{-1}\mathrm{Ric}=2g^{-1}P+\operatorname{tr}(g^{-1}P)I_4$ in (1) yields
$$S_P=g^{-1}D=4[(\operatorname{tr}E_P)E_P-E_P^2-e_2 I_4]+3I_4/4,\qquad 2e_2=(\operatorname{tr}E_P)^2-\operatorname{tr}(E_P^2).$$
For sign tests lower with $m_P$ (a positive rescaling). On $(v_P,0,0)$ let $q_P=v_P(1-v_P)$. The longitudinal block of $E_P$ has equal diagonal $d_P=1/4+C_P W_P(1-2q_P)$ and off-diagonals $j_P=C_P W_P(1-2q_P)+2W_P^2q_P$, $k_P=2C_P^2q_P$; transverse value $e_P=1/4+C_P W_P(1-4q_P)-C_P(1+3W_P)(1-2q_P)$. Indeed $U_{P,ww}=-W_P/v_P$, $U_{P,yy}=-(1+3W_P)/v_P$ on axis per transverse direction. Thus the corresponding mixed $S_P$ entries are
$$d_S=3/4-4e_P(2d_P+e_P),\quad 8e_Pj_P,\quad 8e_Pk_P,\quad p_P=3/4-4(d_P^2-j_Pk_P+2d_Pe_P).$$
Expansion gives precisely [the four axis polynomials](../proofs/anec-corner-cert/Challenge.lean#L23-L36): $4d_S=d4$, $8e_Pj_P=-3Q4/4$, $8e_Pk_P=-q_P Qd/2$, $16p_P=py16$ at $(\sqrt2,q_P)$. Both off-diagonals are negative (the two factors decrease to positive values at $1/4$); thus the smaller eigenvalue is timelike. With $\Delta_P=3q_P Qd\,Q4/8$, the density $\sqrt{\Delta_P}-d_S$ and the two null margins $2\sqrt{\Delta_P},\sqrt{\Delta_P}-d_S+p_P$ are strictly positive for $0<q_P\le1/4$. Compactness alone is insufficient near the two ends.

**Uniform control near a vertex.** If $2v_Pw_P-|y_P|^2\le0$, chronology from a lower tip gives $|w_P|<\kappa_P v_P$ and $2v_Pw_P-|y_P|^2>-2\kappa_P v_P^2$ by expanding the cone inequality. Thus $t_P^2=(v_P-2w_P)^2+4(2v_Pw_P-|y_P|^2)>0$ and $z_P^2\le2+O(\kappa_P)$; inside the future cone $0<z_P^2<2$. Reflect for the other factor. Write $X_P=\mu_P\Lambda_P Y_P$, $\mu_P=t_P$, $Y_P=(z_P^2/2,(2-z_P^2)/4,0)$. In $(v_P+2w_P,2y_P)$ use the pure boost taking $(1,0)$ to $(v_P+2w_P,2y_P)/\mu_P$, fixing $v_P-2w_P$. Then $\mu_P\|\Lambda_P\|\lesssim |X_P|$ even for divergent boosts. The pullback factor is $U_P F_P$ with $F_P(Y)=U_P(A_P-\mu_P\Lambda_P Y)/C_P$. Regularity of the reflected factor gives $F_P-1,\partial F_P,\partial^2F_P$ respectively $O(|X_P|),O(|X_P|),O(|X_P|^2)$.

For $U_P$ alone the radial, other longitudinal and transverse mixed eigenvalues of the shifted Schouten on this link are, writing $z=z_P$ locally,
$$32(d_L^P,l_L^P,e_L^P)=(26+12z+9z^2,\ -10+27z^2+6z^3,\ -10-24z-35z^2-12z^3).$$
These follow by differentiating before setting $y_P=0$; radial homogeneity gives the timelike direction for $0<z<\sqrt2$. The null margins are $8e_L^P(l_L^P-d_L^P)$ and $4(e_L^P-d_L^P)(l_L^P+e_L^P)$, both positive; 256 times the density is $108+960z+1436z^2+744z^3-377z^4-228z^5>0$ by $z^2\le2$. These bounds are uniform away from $\sqrt2$, including at zero. There the two longitudinal unit vectors $(v_P,\pm w_P,0)/\sqrt{2v_Pw_P}$ evaluated on the link grow like $1/z$, but $U_P=O(z)$ and $dU_P$ on them stays bounded ($U_{P,v}=O(1/z), U_{P,w}=O(z)$). In the Hessian errors each differentiated regular factor is paired with a power of $U_P$; the norm term has the same control. Thus the full matrix perturbation in this frame is uniformly $O(|X_P|)$.

Near $\sqrt2$ use the fixed null basis. Add $(S_P)_{vw}m_P$ to the lowered tensor to cancel the mixed entry. Positive definiteness of the result and $(S_P)_{vw}>0$ suffice for WEC. At the model horizon $(S_P)_{vw}=23/4+6\sqrt2$ and the complementary block to $vv$ is positive definite. On both sides the model $vv$ entry is $8e_L^P U_P U_{P,vv}\ge0$ since on the link $U_{P,vv}=(w_P/v_P)^2U_{P,ww}$ and $U_{P,ww}=-3z/4$. At $Y_P=(1,0,0)$ write $X_P=\lambda_P(1,h_P^2/2,h_P,0)$ up to rotation, $|h_P|<1$. Then $\partial_v F_P=-\lambda_P(1+W_Ph_P^2/(2C_P))+O(|X_P|^2)$. The product rule gives the linear correction to $vv$ as
$$-16e_L^P C_P^2\lambda_P(1+W_Ph_P^2/(2C_P)),$$
positive uniformly relative to $|X_P|$. For the same linear map at nearby link points the change is $O(|z-\sqrt2|\,|X_P|)$ by the boost bound (the two image norms are comparable by the triangle inequality). Taylor error and the Schur complement loss from transverse entries are $O(|X_P|^2)$. Shrink the link neighborhood first, then the vertex ball. Reflection gives the second ball; elsewhere $|w_P|<\kappa_P/4$, $|y_P|^2<\kappa_P$, so strict WEC on the compact remaining axis suffices after shrinking $\kappa_P$.

**Size of the transverse margin** ([A07k.7b](../../logs/20270101T210003Z.md#a-sharp-horizon-margin), analytical). In that adjusted lowered matrix let $b_P$ be the Schur complement at $vv$ after eliminating the other three coordinates. Write $R_P=v_P+2w_P$, $\iota_P=2|y_P|/R_P=2h_P/(1+h_P^2)$ with $0\le h_P<1$. The matrix $\mu_P\Lambda_P/R_P$ on the time and boost-direction coordinates has diagonal 1 and off-diagonal $\iota_P$, and acts by $\sqrt{1-\iota_P^2}$ on the other two directions. In particular its norm stays bounded; the image of the horizon link point has $\lambda_P=R_P/(1+h_P^2)$. In the lowered square of $E_P$, the $vv$ component equals twice the longitudinal mixed diagonal times the lowered $vv$ component, plus a sum of transverse squares. Thus at the horizon only $8e_L^P$ times $2C_P^2\partial_v F_P$ contributes at first order. Substituting $e_L^P=-(5+3\sqrt2)/2$ there and keeping the nonnegative model term gives
$$b_P=8e_L^P U_P U_{P,vv}
 +R_P\frac{7[26+18\sqrt2+(9+6\sqrt2)h_P^2]}{2(1+h_P^2)}
 +O(R_P^2+R_P|z-\sqrt2|).$$
Here the first term is evaluated at the actual link point. The remainder is uniform: link derivatives stay bounded near $\sqrt2$, the complementary block has bounded inverse and its coupling to $vv$ is $O(R_P)$. The coefficient decreases with $h_P^2$, so the joint lower limit of $b_P/R_P$ as $R_P\downarrow0$, $z\to\sqrt2$ is at least $7(35+24\sqrt2)/4$.

This bound is sharp **in this basis**, for every sufficiently small fixed width. Take $h_P=1-R_P$, $z=\sqrt2-R_P$, $\mu_P=R_P(1-h_P^2)/(1+h_P^2)$ and $X_P=\mu_P\Lambda_P Y_P(z)$. Then $2v_Pw_P-|y_P|^2=\mu_P^2 z^2(2-z^2)/4>0$, so each point lies strictly above the origin and hence above a sufficiently early lower tip by openness. A fixed reflected tip lies strictly above zero and therefore above the sequence eventually. The model term is $O(R_P^2)$ by the squared link ratio in $U_{P,vv}$, giving equality in the limit. Approaching **inside** the cone is essential: on the horizon $w_P<\kappa_P v_P$ forbids that boost limit. Reflecting gives the other end. This does not specify an admissible numerical width.

On the model link $1024e_2$ has ascending coefficients $(-480,-648,-528,-672,-980,-390)$; on axis $2<-e_P/d_P<3$ by affine endpoint tests, hence $e_2=d_P^2+4d_Pe_P+e_P^2-j_Pk_P<0$. Thus $\operatorname{tr}S_P=3-8e_2>0$ persists and trace reversal gives SEC. DEC fails near an end on axis since $p_P\to(457+318\sqrt2)/16$ exceeds limiting density $(23+24\sqrt2)/4$. The transverse mixed Ricci $2d_P+4e_P-3/2$ is below $-11$ at the midpoint, excluding amplitude and joint smallness. No Schouten rank restriction or multiplier floor is assumed.

**Chart and integral.** Causal convexity keeps entire compact Minkowski diamonds, giving global hyperbolicity. The domain is star-shaped about the axis midpoint: replace a lower tip with $a_P>1/2$ by the earlier $1-a_P$ at equal $w_P$, then use convexity of each chronological cone; reflect for upper tips. Projection along Minkowski time is a star-shaped open three-domain diffeomorphic to $\mathbb R^3$ (flow radially from a small central sphere, slowing the radial field smoothly near the boundary to ensure completeness, unchanged near the center). Each vertical interval is timelike inextendible there, so projection from a smooth spacelike Cauchy level is a bijective local diffeomorphism. The temporal splitting [49, Thm 1.1] thus gives a single $\mathbb R^4$ chart, with the inclusion composed with the splitting as conformal map. A locally absolutely continuous causal curve with bounded temporal coordinate must have an endpoint in that direction: otherwise its inextendible continuation in the other direction would miss a Cauchy level.

On the whole axis segment $u_P=C_Pv_P(1-v_P)$, $d\lambda=dv_P/u_P^2$ diverges at **each** end, the straight line is achronal and $G_{ll}d\lambda=2u_P U_{\rm ax}''dv_P$ with $U_{\rm ax}=C_Pv_P(1-v_P)$. Thus $\mathcal I=-2C_P^2/3$ absolutely convergently, and $G/D/T^Q$ have signs 0000/1101/0000. At $v_P=1/2,y_P=0$ increasing $w_P$ reaches the regular cut $\kappa_P/4$ in finite affine time. This is neither an inextendible nor an all-null example. The [scalar record](../proofs/anec-corner-cert/Challenge.lean#L31-L57) gives axis inequalities, a horizon polynomial, model tests and an interval integral plus nonintegrability of the reciprocal square. It does **not** give two separate affine divergences, the tensor identification, uniform neighborhoods or chart conclusion.

---

## 4. Rigidity theorems on FRW spacetimes

The following implications use additional hypotheses in specific combinations and coefficient ranges. Bounded expansion alone does not exclude Theorem 1’s flat powers: $a=\cosh(ht)$ has $|H|\le h$, two infinite affine ends and, at $(\alpha h^2,\beta h^2)=(1/2,1)$, a radiation residual satisfying DEC but $\mathcal I=-\pi h$ (§4.1). A specified small cap is different from mere boundedness. We first treat flat rigidity for both signs of $\alpha$ (Theorems 2a–2b), then conditional blowup for $\alpha>0$ at any spatial curvature (Theorem 3), and finally the two-end round calibration for $\alpha\le0$ (Theorem 4).

### 4.1. Complete flat-FRW rigidity for both signs of $\alpha$ and the flat monotone kernel (A08a + A09b Part II)

On complete flat FRW charts ($\mathbb R\times\mathbb R^3$), a cubic-corrected affine Riccati identity yields end-to-end 4D chart rigidity for **both** signs of $\alpha$—including $\alpha < 0$—without assuming achronality or integrability of $G_{ll}$.

**Theorem 2a (complete flat-FRW rigidity and $\alpha = 0$ general-chart $\mathcal A_F$ ANEC implication) `[Lean: 4D chart]` (`anec-small-curvature` clauses 1–3; `anec-effective-coupling` clauses 1–5).** *On the smooth flat FRW chart $g = -dt^2 + a(t)^2 d\mathbf x^2$ on $\mathbb R^4$ ($a > 0$), suppose (1) and **global** residual NEC ($N \ge 0$ everywhere) hold and there exists a two-sided complete affine null geodesic in the flat chart. Then $\dot a \equiv 0$ (Minkowski space, $S = T^Q = D = 0$, and $\mathcal I = 0$ on every complete achronal null geodesic) under **either** of:*

1. *$\mathcal A_{\rm small}(c)$ with $c \le 9/11$ and arbitrary $\alpha,\beta \in \mathbb R$ (equivalent to $\lvert\alpha\cdot 6(\dot H+2H^2)\rvert, \lvert\beta\cdot 3(\dot H+H^2)\rvert, \lvert\beta(\dot H+3H^2)\rvert \le c$ everywhere);*
2. *$\mathcal A_F$ with $\beta \ge 0$ and arbitrary $\alpha \in \mathbb R$ (equivalent to $F = 1 - 2\alpha(\dot H+2H^2) - 2\beta H^2 > 0$ everywhere, with no uniform positive lower bound).*

*Furthermore (clause 5 of `anec-effective-coupling`), at $\alpha = 0$ and arbitrary $\beta \in \mathbb R$, $\mathcal P(\mathcal T_N(0,\beta), \mathcal A_F(0,\beta))$ holds on **every** conformally flat chart metric obeying $\mathcal A_F(0,\beta)$—without restricting to FRW—because clause 1 gives $D_{ll} = F R_{ll} \ge 0$ and $F > 0$, forcing $G_{ll} = R_{ll} \ge 0$ pointwise everywhere. This is not general metric rigidity. Neither achronality nor $S(l,l)\in L^1(d\ell)$ is a premise of flat staticity (the `MC` clauses add both and conclude $\mathcal I \ge 0$).*

*Proof.* Along any complete affine null geodesic, $a\,dt/ds = q_{\rm null} \ne 0$ is constant, so $\ell(t) = \int_0^t a(u)\,du$ maps $\mathbb R$ diffeomorphically onto $\mathbb R$. Write primes for $d/d\ell = a^{-1}d/dt$ and set $\theta = H/a$. Then $N/a^2 = F R_{ll} - f''$ with $R_{ll} = -2\dot H/a^2$. Because the $\beta$-mismatch $4\beta H^2\dot H$ in $N$ is a cosmic-time derivative, introduce the cubic-corrected expansion

$$
W_{\rm fl} := \dot f + 2Hf - \tfrac{4\beta}{3}H^3, \qquad
\dot W_{\rm fl} = -N + 3H\dot f.
\tag{15}
$$

Wherever $f > 0$, define $\sigma_f = f'/f$, $m_{\rm Ric} = 4\beta H^2/(3f)$, and $Z = W_{\rm fl}/(af) = \sigma_f + (2-m_{\rm Ric})\theta$. Differentiating $Z$ gives the exact affine Riccati identity

$$
Z' = -\frac{N}{a^2 f} - Q_{\rm fl}^{\rm Ric}, \qquad
Q_{\rm fl}^{\rm Ric} = \sigma_f^2 - m_{\rm Ric}\sigma_f\theta + (2-m_{\rm Ric})\theta^2.
\tag{16}
$$

- *Under test 1 ($c \le 9/11$):* Since $(\dot H+3H^2) - (\dot H+H^2) = 2H^2$, $\mathcal A_{\rm small}(c)$ gives $2\lvert\beta\rvert H^2 \le 4c/3$, $f \ge 1 - c/3 \ge 8/11 > 0$, and $\lvert m_{\rm Ric}\rvert \le 8c/(9-3c) \le 1$. Then $Q_{\rm fl}^{\rm Ric} \ge \tfrac12(\sigma_f^2+\theta^2)$ and $Z^2 \le 10(\sigma_f^2+\theta^2)$, so $Z' \le -Z^2/20$.
- *Under test 2 ($\mathcal A_F$, $\beta \ge 0$):* Now $f = F + 2\beta H^2 > 0$ and $0 \le m_{\rm Ric} < 2/3$ (as $2 - 3m_{\rm Ric} = 2F/f > 0$). Completing the square yields
  $$
  Q_{\rm fl}^{\rm Ric} - \frac{11}{36}Z^2
  = \frac{25}{36}\left(\sigma_f - \frac{22+7m_{\rm Ric}}{25}\theta\right)^2
  + \frac{3}{25}(1+m_{\rm Ric})(2-3m_{\rm Ric})\theta^2 \ge 0,
  \tag{17}
  $$
  giving $Z' \le -(11/36)Z^2$.

In both cases $Z' \le -\delta Z^2$ on $\mathbb R$ for $\delta > 0$. If $Z(\ell_0)>0$ it stays positive to the past, and if negative it stays negative to the future. In either direction $(1/Z)'\ge\delta$ forces the reciprocal to reach zero or change sign within finite affine distance, impossible for a finite nonzero $Z$ there. Thus $Z \equiv 0$, hence $Q_{\rm fl}^{\rm Ric} \equiv 0$, forcing $\theta \equiv 0$ and $H \equiv 0$ everywhere. $\square$

**Flat monotone kernel and bounded-expansion rigidity (A09b Part II + A08a.6).** When $\beta < 0$ (outside test 2 of Theorem 2a) and $\alpha \le 0$ (outside Theorem 3), or when $\alpha > 0$ and $\beta \le -9\alpha$ without assuming $F > 0$, a separate unconditional flat differential identity controls the entire half-plane $\beta + 9\alpha \le 0$.

**Theorem 2b (flat monotone kernel and end arguments).**

1. *(Monotone kernel, A09b Part II) `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels`, clause 2).* *Let $\alpha,\beta \in \mathbb R$ and $x_{\rm fl}, H, H_1, H_2, H_3 : \mathbb R \to \mathbb R$ satisfy $x_{\rm fl} > 0$, $\dot x_{\rm fl} = -H x_{\rm fl}$, $\dot H = H_1$, $\dot H_1 = H_2$, $\dot H_2 = H_3$. Writing $N_0 = -2H_1 + 4\beta H^2 H_1 + \alpha(12H_1^2 + 6HH_2 + 2H_3)$ (equal to $N$ at $k=0$ with $x_{\rm fl} = 1/a$) and $b_9 := \beta + 9\alpha$, define*
   $$
   \begin{aligned}
   J_{\rm fl} &= 2H - \tfrac43 b_9 H^3 - 2\alpha(H_2 + 6HH_1), \\
   \Omega_{\rm fl} &= x_{\rm fl}^3 J_{\rm fl} = x_{\rm fl}^3\bigl[-2\alpha H_2 - 12\alpha H H_1 + 2H - (\tfrac43\beta + 12\alpha)H^3\bigr], \\
   Q_{\rm fl} &= x_{\rm fl}^3\bigl[1 + 3\alpha(H_1 + \tfrac92 H^2)\bigr].
   \end{aligned}
   \tag{18}
   $$
   *Then unconditionally on $\mathbb R$,*
   $$
   \dot\Omega_{\rm fl} = x_{\rm fl}^3\bigl[-N_0 - 6H^2 + 4 b_9 H^4\bigr],
   \qquad
   \dot Q_{\rm fl} = -\tfrac32 \Omega_{\rm fl} + (\tfrac{117}{2}\alpha + 2\beta)(\dot x_{\rm fl})^3.
   \tag{19}
   $$
   *If $\beta + 9\alpha \le 0$ and **$N_0(t) \ge 0$ globally for all $t\in\mathbb R$**, then $\Omega_{\rm fl}$ is nonincreasing (no such conclusion for $Q_{\rm fl}$ from (19)), and if $\Omega_{\rm fl}(t) = \Omega_{\rm fl}(0)$ for all $t$, then $H \equiv 0$.*
2. *(Bounded-expansion rigidity, A08a.6) `[Analytical]`.* *On a smooth complete flat FRW chart with both affine ends infinite, global $N_0 \ge 0$, and $\beta + 9\alpha \le 0$, **bounded expansion $\sup_{\mathbb R}\lvert H\rvert < \infty$ suffices for $H \equiv 0$** without assuming $\int\lvert\dot H\rvert\,dt/a < \infty$ or any sign on $F$. In particular, any finite amplitude $c_* < \infty$ forces staticity at every $(\alpha,\beta)\ne(0,0)$ with $\beta+9\alpha \le 0$.*
3. *(Integrable-contraction alternative, A09b §3.1) `[Analytical]`.* *Under the same flat completeness, global $N_0 \ge 0$, and $\beta + 9\alpha \le 0$ premises, absolute integrability $\int_{\mathbb R} \lvert\dot H\rvert\,dt/a < \infty$ also forces $H \equiv 0$ without assuming bounded $H$ or $F > 0$.*

*Proof of Parts 2 and 3 (analytical; outside the Lean kernel).* For Part 2 (A08a.6), at $\alpha = 0$ we have $\beta \le 0$ and $F \ge 1$, giving $H \equiv 0$ directly. For $\alpha \ne 0$, average the **unweighted** numerator $J_{\rm fl}$ (not $\Omega_{\rm fl}$) against translates of a smooth nonnegative unit-mass bump $\varphi\in C_c^\infty(0,1)$: moving derivatives of $H, H^2$ onto $\varphi$ bounds all unit averages of $J_{\rm fl}$. By monotonicity of $\Omega_{\rm fl} = a^{-3}J_{\rm fl}$ and bounded unit scale ratios $e^{-\lVert H\rVert_\infty} \le a(t+s)/a(t) \le e^{\lVert H\rVert_\infty}$, preceding (for $\Omega_{\rm fl}>0$) or following (for $\Omega_{\rm fl}<0$) averages bound $J_{\rm fl}$ pointwise, hence bound $(\dot H + 3H^2)^{\displaystyle\cdot}$; its primitive $\dot H + 3H^2$ has bounded unit averages and is therefore bounded, so $\dot H$ and $\ddot H$ are globally bounded. Suppose $\Omega_{\rm fl} \not\equiv 0$; reversing time if needed puts $\Omega_{\rm fl} \le -\epsilon < 0$ on a future tail, so $J_{\rm fl} \le -\epsilon a^3$ and $a$ is bounded above there.
- If $\alpha < 0$, $\Psi := -2H + \tfrac43\beta H^3 + 2\alpha\ddot H + 6\alpha H\dot H$ satisfies $\dot\Psi = N_0 - 6\alpha\dot H^2 \ge 0$, bounding $\Psi$ by bump averages and giving $\dot H \in L^2(dt)$ and a future limit of $H$, which must be $0$ by completeness and the upper bound on $a$. Hence $\Psi \le 0$ with $\Psi(+\infty)=0$. On a late tail where $L_H := 2 - \tfrac43\beta H^2 \ge 1$, we get $H \ge (2\alpha\ddot H + 6\alpha H\dot H)/L_H$, whose integral from a late time is bounded below (the second term is an exact derivative of a bounded function of $H$; integrating the first by parts uses bounded $\dot H$ and $\int\dot H^2\,dt < \infty$). Thus $a$ stays bounded below, contradicting $J_{\rm fl} \le -\epsilon a^3$ as translated averages of $J_{\rm fl}$ tend to $0$.
- If $\alpha > 0$, $H$ cannot have a nonnegative local maximum (since $J_{\rm fl} < 0$ forces $\ddot H > 0$ there) nor stay $\ge 0$ on a final tail (else $a$ is bounded below and $(\dot H + 3H^2)^{\displaystyle\cdot}$ has a positive lower bound). Thus $z := -H > 0$ eventually; completeness gives $\liminf z = 0$, and along a sequence with $z\to 0$ bounded $\ddot z$ and $z>0$ force $\dot z \to 0$ and hence $\rho \to 0$. Because $\dot\rho = 3z N_0 \ge 0$, $\rho \le 0$ on that tail, and since $\beta \le 0$,
  $$
  0 \ge \frac{\rho}{3} = z^2 - \beta z^4 + \alpha(\dot z^2 + 6z^2\dot z - 2z\ddot z)
  \quad\Longrightarrow\quad
  \bigl(\dot z - \tfrac32 z^2\bigr)^{\displaystyle\cdot} \ge \frac{z}{2\alpha}.
  $$
  The bounded primitive gives $\int z\,dt < \infty$, bounding $a$ away from zero and forcing $z \to 0$, again contradicting $J_{\rm fl} \le -\epsilon a^3$.

For Part 3 ([A09b](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md)), abbreviate $x_H=x_{\rm fl}$. Then $g_0=Hx_H=-\dot x_H$ satisfies $dg_0/d\ell=x_H^2\dot H-g_0^2$. Subtract a bounded primitive of the integrable first term. The difference decreases, cannot tend to $-\infty$ by comparison with minus a quarter of its square, and thus has finite limit. Consequently $g_0$ has a limit and integrable square, hence tends to zero. Reverse time for the other end. If $\Omega_{\rm fl}$ is nonzero anywhere, reflect to fix a strictly negative upper bound on a future tail, then translate far enough to absorb the cubic error in (19) by half the resulting lower bound on $-3\Omega_{\rm fl}/2$. This yields for some $\delta>0$
$$
Q_{\rm fl}(t)\ge Q_{\rm fl}(0)+\delta t+9\int_0^t(t-y)x_H(y)\dot x_H(y)^2dy,\qquad Q_{\rm fl}=x_H^3-3\alpha x_H^2\ddot x_H+\tfrac{33}2\alpha x_H\dot x_H^2.
$$
Set $d_L=t+L_{\rm Hdy}$, $L_{\rm Hdy}\ge1$, $z_0=x_H^{3/2}$, $I_L=\int_0^\infty d_L^{-5}x_H^3dt$. Integrate against $d_L^{-5}$. The last lower term gives $\frac13\int d_L^{-3}\dot z_0^2\ge\frac43 I_L-\frac23 L_{\rm Hdy}^{-4} z_0(0)^2$ by expanding $\int d_L^{-3}(\dot z_0-2z_0/d_L)^2$. Integrate $d_L^{-5}x_H^2\ddot x_H$ by parts first on finite intervals. The upper boundary vanishes since $\dot x_H$ is bounded and $x_H=O(1+t)$; what remains is $-L_{\rm Hdy}^{-5}x_H(0)^2\dot x_H(0)+\int(5d_L^{-6}x_H^2\dot x_H-2d_L^{-5}x_H\dot x_H^2)dt$. Thus the weighted integral of $Q_{\rm fl}$ is at most $I_L+O(L_{\rm Hdy}^{-5})+C\int d_L^{-5}(x_H+x_H^2/d_L)dt\le 7I_L/6+O(L_{\rm Hdy}^{-4})$, by bounded $x_H/d_L$ and $C'x_H\le x_H^3/6+C''$. Hence $I_L/6+\delta/(12L_{\rm Hdy}^3)\le O(L_{\rm Hdy}^{-4})$, impossible. Part 1 finishes the proof. $\square$

*Why a rise-only sign does not give Theorem 2b(1) `[Analytical]`.* At $k=0$, $\alpha = 1$, $\beta = -9$, $a = e^{-t^4/4}$, $H = -t^3$, we have $Y = -3t^2 \le 0$ and $F = 1 + 6t^2 + 14t^6 > 0$ everywhere, so Theorem 3's conditional hypothesis holds vacuously, yet $N_0(0) = -12$ gives $\dot\Omega_{\rm fl}(0) = 12 > 0$ while $N_0(1) = 246$ gives $\dot\Omega_{\rm fl}(1) = -252 e^{3/4} < 0$, refuting monotonicity in either direction. Conversely, global $N_0 \ge 0$ is sufficient rather than necessary for $\dot\Omega_{\rm fl} \le 0$ when $b_9\le0$ (e.g. $\alpha=\beta=0$, $H = 2+\sin t$ has $N_0(0) = -2$ yet $\dot\Omega_{\rm fl} < 0$), and does not by itself force constancy without an end condition ($\alpha=\beta=0$, $H = h > 0$ has $N_0 = 0$ and $\Omega_{\rm fl} = 2h e^{-3ht}$). The incomplete $H=-t^3$ example tests the kernel, not the end theorem. Clause 8 of the effective-coupling root instead requires $f>0$ and eventual signs $\dot a\ge0$ future and $\dot a\le0$ past.

**Whole-axis corollary (analytical; [flat comparison §4.1](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#41-two-end-arguments)).** On the full smooth flat chart with both infinite affine ends and global residual NEC, universal staticity holds iff $\alpha=0$ or $b_9\le0$. No bound on $H$ and no integrability assumption is needed. At zero box coefficient use §3.1. For $\alpha\ne0,b_9>0$ choose $\kappa_{\rm f}$ near three with $\alpha(3-\kappa_{\rm f})>0$: the second coefficient bracket in (13) tends to $b_9>0$. Large $h$ gives strict NEC and finite negative average. It remains to exclude unbounded ends when $b_9\le0$.

If $\Omega_{\rm fl}$ is ever nonzero, orient time to have $J_{\rm fl}\le-\epsilon a^3$ on a future tail, $\epsilon>0$. If $H\to0$ there with $a$ bounded below, translated unit bump averages of $J_{\rm fl}$ tend to zero by transferring derivatives to the bump, a contradiction. In the next three cases use $B_H=\dot H+3H^2$ and $\Psi$ as in the bounded proof.

* **$\alpha>0$.** Where $H\ge0$, $\dot B_H\ge c_a a^3+H/\alpha$, $c_a=\epsilon/(2\alpha)$. There is no nonnegative local maximum. If $H$ stays nonnegative then eventually $B_H>0$ and $b_a^*=a^3$ has nonnegative first two derivatives and third derivative at least $3c_a(b_a^*)^2$. Integrating thrice bounds each doubling time by $(2/(c_a b_a^*))^{1/3}$, summable. Thus eventually $z=-H>0$ with $\liminf z=0$ by affine completeness. Take local minima tending to zero or, if none such exist, a decreasing tail to zero (a rise after a sufficiently low record would give such a minimum). In the latter case $-\dot z$ is integrable; take first upward hits of higher negative derivative levels approaching zero. In either case along a sequence $z,\dot z\to0$, $\ddot z\ge0$. The density formula above gives $\limsup\rho\le0$ there; $\dot\rho=3zN\ge0$ gives $\rho\le0$ throughout the tail. Hence $(\dot z-3z^2/2)^{\displaystyle\cdot}\ge z/(2\alpha)$. This primitive stays negative by the finite-pole test and is bounded below by its initial value. Consequently $\int z<\infty$, $a$ stays bounded below, and $z$ is bounded (otherwise $\dot z\ge3z^2/2-\mathrm{const}$ forces a pole). Bounded derivative gives $z\to0$, impossible.
* **$\alpha=-A_-<0$, finite limit of $\Psi$.** Now $\dot H\in L^2$ on the tail, so unit oscillations tend to zero. Along unbounded initial values the bump mean of $-2H+4\beta H^3/3$ diverges in magnitude, while the derivative terms average to $o(1+|H|)$ by subtracting initial values before integration by parts. Thus $H$ is bounded on this tail. The bounded proof applies there: bump bounds on $J_{\rm fl}$ bound $a$ above, and the cluster argument after (20) gives a limit of $H$, necessarily zero. Then $\Psi\uparrow0$ and the same $L_H$ integration gives a positive lower bound on $a$.
* **$\alpha=-A_-<0$, $\Psi\to+\infty$.** In fixed units start where $\Psi\ge1$. Set $ds_e=\Psi^{1/3}dt$, starting at zero; use a subscript $s_e$ for this derivative. Put $(u_e,v_e,n_e)=(H\Psi^{-1/3},\dot H\Psi^{-2/3},N\Psi^{-4/3})$, $p_e=(\log\Psi)_{s_e}=n_e+6A_-v_e^2$, $\delta_e=1/(2A_-)$. Direct differentiation gives
  $$\begin{aligned}
  (u_e)_{s_e}&=v_e-p_eu_e/3,\\
  (v_e)_{s_e}&=-3u_ev_e+2\beta u_e^3/(3A_-)-u_e\Psi^{-2/3}/A_- -\delta_e-2p_ev_e/3,\\
  \mathcal E_e&=v_e^2/2-\beta u_e^4/(6A_-)+\delta_e(u_e^2\Psi^{-2/3}+u_e),\\
  (\mathcal E_e)_{s_e}&=\delta_e u_e n_e-4p_e\mathcal E_e/3,\\
  R_e&=-J_{\rm fl}/\Psi=1-6A_-u_e(v_e+2u_e^2)>0,\\
  (I_e)_{s_e}&=(\log(-\Omega_{\rm fl}))_{s_e}=(n_e+6u_e^2\Psi^{-2/3}-4b_9u_e^4)/R_e\ge n_e/R_e,\quad I_e(0)=0.
  \end{aligned}$$
  On $u_e>0$, $(u_e)_{s_e}\le1/(6A_-u_e)-2u_e^2$, bounding the positive part. Since $n_e\le p_e$, energy is nonincreasing above a fixed ceiling; $v_e^2=O(1+u_e^4)$ and $R_e=O(1+|u_e|^3)$. Also $(u_e^2)_{s_e}\le2u_ev_e-4A_-u_e^2v_e^2\le1/(4A_-)$, so growth is at most polynomial.

  On $u_e>0$, $2\mathcal E_e\ge v_e^2-3u_e^4+u_e/A_-\ge v_e^2/4$. For $12A_-u_e^3\le1$ this is immediate; otherwise $v_e<1/(6A_-u_e)-2u_e^2<0$, and at that upper value the middle expression equals $(u_e^2+1/(6A_-u_e))^2$. Write $\int_+$ for the positive-$u_e$ part of $[0,s_e]$. There $R_e$ is bounded, so $\int_+ n_e=O(I_e)$. Integrating the derivative of $\max(\mathcal E_e,0)$, nonpositive elsewhere, gives $\int_+v_e^4=O(1+I_e)$ since the loss dominates $A_-v_e^4$. From $(\log R_e)_{s_e}=(I_e)_{s_e}+3u_e-p_e$ and $R_e=1$ at internal endpoints,
  $$3\int_+u_e\le O(1)+\int_+p_e=O(1+I_e+\sqrt{s_e(1+I_e)}).$$
  Every sufficiently late unit interval has $\int(|u_e|+(I_e)_{s_e})\ge c_e>0$. Otherwise on the latter halves of a sequence, $u_e\to0$ uniformly by the upper derivative bound on $u_e^2$. Then $v_e,R_e$ are bounded, $\int n_e\to0$, and $\int(p_e+|(v_e)_{s_e}|)$ stays bounded. Integrate $v_e^2=v_e(u_e)_{s_e}+v_ep_eu_e/3$ by parts to get $\int v_e^2\to0$, hence $\int p_e\to0$. On translated half intervals $(v_e)_{s_e}$ tends distributionally to zero but its equation tends to $-\delta_e$, impossible.

  Wherever $I_e\ge\epsilon_e s_e$ the affine density $a\,dt/ds_e=(R_e/(-\Omega_{\rm fl}))^{1/3}$ decays exponentially up to a polynomial. Else $\int_0^{s_e}|u_e|\ge(c_e-\epsilon_e)s_e-O(1)$. Choosing $\epsilon_e>0$ small, the positive-part estimate gives $\log(a/a_{\rm start})=2\int_+u_e-\int_0^{s_e}|u_e|\le-c_e s_e/2$ eventually in this case. Since $\Psi\ge1$, the affine tail is finite even if the two cases alternate. This contradiction includes $b_9=0$.

Thus $\Omega_{\rm fl}=0$ and (19) finishes the proof. The two shorter arguments above remain alternatives under their extra hypotheses.

**Overlap, analytical amplitude bracket $(2313/1171,2493/1001)$ in (24) and later refinements, non-power bounce and radiation sensitivity `[Analytical]`.** Keep the common complete-flat premises of Theorem 2a throughout (static Minkowski space trivially satisfies $c_* = 0$, $F = 1$, and bounded $H$; what is not necessary are the coefficient sign guards, and the sufficiency thresholds below are not asserted to be sharp):

1. *Whole-axis overlap of tests 1 and 2:* On the full cosmic axis $\mathbb R$, $c_* \le c < \infty$ gives $\dot H \le c/\lvert\beta\rvert - 3H^2$ ($\beta\ne 0$) and $\dot H \le c/(6\lvert\alpha\rvert) - 2H^2$ ($\alpha\ne 0$). Any excursion beyond equilibrium blows up in finite cosmic time in one direction, forcing globally
   $$
   3\lvert\beta\rvert H^2 \le c, \qquad 12\lvert\alpha\rvert H^2 \le c, \qquad F = 1 - \alpha R/3 - 2\beta H^2 \ge 1 - c.
   \tag{20}
   $$
   For $c \le 9/11$ this gives $F \ge 2/11 > 0$, so test 1 implies test 2 for $\beta\ge0$. This inclusion can be strict **as a curvature predicate**, e.g. $\alpha<0,\beta=0$ and a large constant $H$; not as solution classes after global NEC and completeness force staticity. By contrast, the expanding flat de Sitter patch $a = e^{ht}$ at $(\alpha h^2,\beta h^2) = (1/20,1/20)$ satisfies both tests ($c_* = 3/5$, $F = 7/10$, $N = 0$, $D = -(57/20)h^2 g$) yet is excluded because $\ell(t) = (e^{ht}-1)/h \in (-1/h,\infty)$ is past null-incomplete in the flat chart (a chart cut of global de Sitter, not a curvature singularity).
2. *Sign-dependent analytical amplitude thresholds and first tightening to $c_* \le 4617/2339$ (A08a.7):* Using (20) alongside Theorem 2b(2) and the $\dot\Psi = N - 6\alpha\dot H^2 \ge 0$ bump-averaging argument yields sign-specific sufficiency well beyond $9/11$:
   - $\alpha \le 0$: bounded $H$ and $\beta H^2 \le 3/2$ suffice—hence **any finite $c_*$** for $\beta \le 0$, and $c_* \le 9/2$ for $\beta > 0$; For the nontrivial $\alpha<0$ case, translated bump means bound monotone $\Psi=-2H+4\beta H^3/3+2\alpha(\ddot H+3H\dot H)$ at both ends, hence $\dot H\in L^2$. Around any tail cluster value $z_H$, translates of $H$ converge locally uniformly along that subsequence by Cauchy–Schwarz. Testing $\ddot H$ and $(H^2)^{\displaystyle\cdot}$ against the bump gives zero in the limit, so $-2z_H+4\beta z_H^3/3=\Psi(\pm\infty)$. Connected cluster sets and finitely many roots give one limit per end. Completeness forces $H_-\le0\le H_+$. The bound $\beta H^2\le3/2$ now gives $\Psi(-\infty)\ge0\ge\Psi(+\infty)$, so $\Psi$ is constant, $\dot H=0$ and $H=0$.
   - $\alpha > 0, \beta \le 0$: $c_* < 3$ gives $F \ge f > 0$ (hence staticity by Theorem 3), and **any finite $c_*$** suffices on $\beta + 9\alpha \le 0$ by Theorem 2b(2);
   - $\alpha,\beta>0$: (20) gives $0\le m_{\rm Ric}\le M=4c/(9-3c)$ for $0<c<3$ ($c=0$ is immediate). Equation (16) works through $9/7$, and differentiating $Z/f$ suffices below $9\sqrt3/(4+3\sqrt3)$. Set $b_m=1-c/3$, $T_m=c/(3b_m)=3M/4$, $K_m=\min(1,\beta/(4\alpha))$, $\xi_m=m_{\rm Ric}/M$, $\zeta_m=4\beta\dot H/(3Mf)$. For constants $r_m,s_m$, define $V_m=(\dot f+2Hf-4r_m\beta H^3/3)/(af^{s_m})$. Direct differentiation gives, with $v_m=s_m(2-r_mM\xi_m)$,
     $$
     -f^{s_m-1}V_m'=\frac{N}{a^2f}+s_m\sigma_f^2+(v_m-2)\sigma_f\theta+[2-r_mM\xi_m-3M(1-r_m)\zeta_m]\theta^2,
     \quad \Delta=2v_m-1-v_m^2/4-3s_mM(1-r_m)\zeta_m
     $$
     for the determinant of the quadratic part. By (20) and the time eigenvalue, $0\le\xi_m\le K_m$, $\zeta_m+\xi_m\le b_m/f\le1$. Choose $s_m=2$, $r_m=\min(1,5/(8K_m))$; then $\Delta=3-(r_m M\xi_m)^2-6M(1-r_m)\zeta_m$. **First discard** $K_m\le5/8$ (then $r_m=1$) or $\zeta_m\le0$: $\Delta\ge3-(5M/8)^2$. Otherwise (and only now; the prospective denominator at $M=64/25$ vanishes at $K_m=24/73$) $D_K=1+T_m-T_m/(2K_m)>0$. For $K_m<1$ use $(1+T_m)b_m/f=1+T_m(\zeta_m+2\xi_m)/(2K_m)$; for $K_m=1$ the same relation with $\le$ holds since $2\xi_m+\zeta_m>0$ and $\beta/(4\alpha)\ge1$, and $\zeta_m+\xi_m\le1$ gives the first line bound. Hence
     $$\zeta_m\le\min\{2K_m-2\xi_m,\,[1+(T_m/K_m-1-T_m)\xi_m]/D_K\}.$$
     The determinant decreases in $\zeta_m$ and is concave along either segment. At $M=64/25$ the losses from 3 at abscissae $0,K_m$ are at most $144/49,64/25$ respectively. At the join $(2K_m-1,2-2K_m)$, $j_m=K_m-7/8\ge-1/4$ gives $25K_m^2\Delta=27/64-3j_m/4+(587+768j_m)j_m^2\ge21/64$. Thus $\Delta\ge21/1600$. Increasing $M$ to $513/200$ lowers the second intercept while preserving the join, so the maximal loss grows by at most $(513/512)^2$ and $\Delta\ge606549/419430400>0$. This gives the intermediate bound
     $$
     c_* \le \frac{9M}{4+3M} = \frac{4617}{2339} \approx 1.97392,
     \tag{21}
     $$
     For $M=257/100$, the endpoint losses are at most $9M/(4+3M/2)$ (maximize $6M(K_m-5/8)/(K_mD_K)$ at 1) and $(5M/8)^2$, both below 3. At the join $25600K_m^2\Delta=951/16-2067j_m+(602108+789504j_m)j_m^2\ge951/16-2067^2/(4\cdot404732)>0$. Compactness on $[5/8,1]$ and the direct discarded-case bound permit a common small increase of $M$. The matrix entries are bounded by the amplitude tests, $s_m>0$, so a uniform positive determinant implies uniform coercivity. Since $f$ is bounded above and away from zero, $V_m=f^{1-s_m}[\sigma_f+(2-r_mM\xi_m)\theta]$ satisfies $V_m'\le-\delta V_m^2$ on the whole affine axis for some $\delta>0$. As in (16), $V_m=0$ and coercivity forces $H=0$. This proves the strict lower bound in (24).

     **Limitation, not a counterexample.** At $c=189/95$ and $\beta=7\alpha/2>0$, use $(H^2,\dot H)=(0,c/(3\beta)),(c/(4\beta),c/(12\beta))$, so $(\xi_m,\zeta_m)=(0,32/59),(3/4,1/4)$. Substitution in the **general** determinant gives $4096\Delta_1+472\Delta_0+(s_m+63x_m-48)^2=8[-7+20(s_m-2)-59(s_m-2)^2]<0$ with $x_m=s_m(1-r_m)$. For each fixed pair one determinant is strictly negative. Here $\Delta_i$ is evaluated on the indicated jet (subscripts $0,1$ in order). At the first jet $\theta=0$, so move both jets slightly inward by common scaling and perturb the first to $H^2>0$ with all three products strictly below $c$. Negativity persists. Now $\ddot H$ sets any desired $\sigma_f/\theta$, and $N=0$ solves smoothly for $H'''$ since $2\alpha\ne0$. This realizes a bad direction locally, not necessarily on a complete orbit.

     **Polynomial convention.** On each subinterval rescale to $[0,1]$. For degree $n$ and ascending monomial coefficients $a_i$, the Bernstein controls are $\sum_{i\le j}a_i\binom ji/\binom ni$ for $0\le j\le n$. Their extrema enclose the range. Apply successively in each variable, using rational arithmetic including for finite decimals.
3. *Non-power flat bounce (A08a.8 & A08a.8a–b) and power-family optimum (A08a.9):* In the power-cosh family $a = \cosh^\nu(\mu_{\rm f}t)$ ($\nu, \mu_{\rm f} > 0$), residual NEC requires $c_* \ge 12\nu^2/(6\nu - 2) \ge 8/3$ for $\nu > 1/3$ (and $c_* > 9/2$ for $0 < \nu < 1/3$, failing at $\nu = 1/3$). The family minimum $c_* = 8/3$ is attained uniquely at exponent $\nu = 2/3$, but its coefficients are **nonunique** (A08a.9): at $\widehat\alpha := \alpha \mu_{\rm f}^2 = 1/2$, shifting $\widehat\beta := \beta \mu_{\rm f}^2 = 9/8 + \delta$ for any $0 \le \delta \le 5/24$ preserves $c_* = 8/3$ (with $\inf F = -8(1+\delta)/9$, residual NEC/WEC/DEC, and SEC failing at $t=0$; at $\delta = 0$, $D = -\tfrac23 \mu_{\rm f}^2 g$). Here hats use the squared width $\mu_{\rm f}^2$, not the squared limiting rate $h^2=\nu^2\mu_{\rm f}^2$. Dropping the power ansatz strictly lowers the global upper bound below $8/3$ (A08a.8–8a): set $\tau = ht$, $H = h y_{\rm fl}$, $x_{\rm sp} = y_{\rm fl}^2$, $y_{\rm fl}(0) = 0$, $a(0) = 1$, and evolve $dy_{\rm fl}/d\tau = g_{\rm sp}(x_{\rm sp}) = (1-x_{\rm sp})P_{\rm sp}(x_{\rm sp})$ and $d\log a/d\tau = y_{\rm fl}$ with
   $$
   1000 P_{\rm sp}(x_{\rm sp}) = 1790 + 146 x_{\rm sp} + 103 x_{\rm sp}^2 + 63 x_{\rm sp}^3 + 66 x_{\rm sp}^4 + 75 x_{\rm sp}^5,
   \qquad
   L_{\rm fl} := \alpha h^2 = \frac{33}{160}, \qquad B_{\rm fl} := \beta h^2 = \frac{297}{640}
   \tag{22}
   $$
   (ratio $\beta/\alpha = 9/4$). Because $P_{\rm sp}(x_{\rm sp}) > 0$ on $[0,1]$ with simple zeros of $g_{\rm sp}$ at $y_{\rm fl} = \pm 1$, the solution ($y_{\rm fl}$ odd, $a$ even) is smooth, globally defined on $\mathbb R$ with $a \ge 1$, geodesically complete for all causal types, smoothly inextendible, and has complete straight achronal null lines with finite negative $\mathcal I = -2\int \dot H\,dt/a < 0$. Writing $u_g=\partial_{x_{\rm sp}}g_{\rm sp}$, $v_g=\partial_{x_{\rm sp}}^2g_{\rm sp}$, the reduced residual quantities
   $$
   w_{\rm fl} = \frac{N}{2h^2 g_{\rm sp}} = -1 + 2B_{\rm fl} x_{\rm sp} + L_{\rm fl}\bigl[6g_{\rm sp} + 6x_{\rm sp}u_g + 2g_{\rm sp}u_g + 4x_{\rm sp}(u_g^2 + g_{\rm sp} v_g)\bigr],
   \quad
   r_{\rm fl} = \frac{\rho}{h^2} = 3\bigl[x_{\rm sp} - B_{\rm fl} x_{\rm sp}^2 + L_{\rm fl}(g_{\rm sp}^2 - 6x_{\rm sp}g_{\rm sp} - 4x_{\rm sp}g_{\rm sp}u_g)\bigr]
   \tag{23}
   $$
   satisfy exact rational Bernstein positivity on $[0,1]$ for $w_{\rm fl} - 1/1000 > 0$ (on 4 equal subintervals) and for $r_{\rm fl} - 3/2 > 0$, $r_{\rm fl} - g_{\rm sp} w_{\rm fl} > 0$, $-(g_{\rm sp}+x_{\rm sp})' > 0$, $(g_{\rm sp}+3x_{\rm sp})' > 0$, and $-\partial_{x_{\rm sp}}F > 0$ (single cell $[0,1]$). Thus the residual satisfies global NEC/WEC/DEC (failing SEC in the tails), while $G$ and $T^Q$ violate all four; $\inf F = F(1) = -241/320$, and the central second-derivative ratio rules out slow variation on both scales: $D_2 = D_2^{(\beta)} \ge 2B_{\rm fl}\lvert g_{\rm sp}(0)u_g(0)\rvert = 21849993/8000000 \approx 2.7312491$ (sampled $(D_1, D_2) \approx (0.921, 2.731)$) and $D_2^{(\alpha)} \ge 2L_{\rm fl}\lvert g_{\rm sp}(0)u_g(0)\rvert = 2427777/2000000 = 1.2138885$ (sampled $D_1^{(\alpha)} \approx 0.614$). Exact spectral maxima are $3B_{\rm fl} g_{\rm sp}(0) = 2.492015625$ and $3B_{\rm fl} = 1.3921875$, while the scalar curvature product $p_{\rm sc}(x_{\rm sp}) = 6L_{\rm fl}(g_{\rm sp}+2x_{\rm sp})$ satisfies $p_{\rm sc}'' < -1/10$ on $[0,1]$ and attains at $x_{\rm sp,0} = 87/100$ the exact value $p_{\rm sc}(x_{\rm sp,0}) = 199437053908021875/80000000000000000 \approx 2.4929632$ with proved ceiling $p_{\rm sc}(x_{\rm sp,0}) + 5 p_{\rm sc}'(x_{\rm sp,0})^2 < 2.493$. Hence **$2.4929 < c_* < 2.493$**. This retains the original (22). Now rescale **both** $L_{\rm fl},B_{\rm fl}$ by $\lambda_b=1000/1001$, keeping the dimensionless geometry. Then $w_b=\lambda_b(w_{\rm fl}+1)-1>0$, $r_b=\lambda_b r_{\rm fl}+3(1-\lambda_b)x_{\rm sp}$ and $r_b-g_{\rm sp}w_b=\lambda_b(r_{\rm fl}-g_{\rm sp}w_{\rm fl})+(1-\lambda_b)(3x_{\rm sp}+g_{\rm sp})>0$. The scalar peak still exceeds both spectral peaks, all amplitudes and the $D_2$ lower bounds scale by $\lambda_b$, and $\inf F=1-561\lambda_b/320$. Thus for the infimum over **all coefficient pairs and nonstatic smooth flat profiles with both affine ends infinite and global residual NEC**, not the power family alone, we obtain
   $$
   c_{\rm inf}^{\rm flat} \in \left(\frac{2313}{1171},\;\frac{2493}{1001}\right),
   \tag{24}
   $$
   strictly above the Lean-certified $9/11$ and strictly below the power-family optimum $8/3$. Moreover (A08a.8b), setting $y_{\rm fl} = \sin z_{\rm fl}$ ($\lvert z_{\rm fl}\rvert < \pi/2$, $\dot z_{\rm fl} = h\cos z_{\rm fl}\,P_{\rm sp}(\sin^2 z_{\rm fl})$) defines a globally invertible smooth scalar coordinate via $d\phi_{\rm sc}/dz_{\rm fl} = \sqrt{2w_{\rm fl}/P_{\rm sp}}$ (positive and periodic in $z_{\rm fl}$) and potential $V(\phi_{\rm sc}) = h^2(r_{\rm fl} - g_{\rm sp} w_{\rm fl})$ that explicitly realizes the **residual** $D$ as a canonical minimally coupled scalar field ($\dot\phi_{\rm sc}^2 = N$, energy density $h^2 r_{\rm fl}$). Physically, $V(\phi_{\rm sc})$ has a **local minimum** at the asymptotic ends $x_{\rm sp} = 1$ (for the original coefficients $V|_{x_{\rm sp}=1} \approx 1.608 h^2$, $d^2V/d\phi_{\rm sc}^2\big|_{\rm end} \approx +1.698 h^2 > 0$; the exact mass squared for either choice is $h^2 P_{\rm sp}(1)(3-P_{\rm sp}(1))$ by conservation and $d\phi_{\rm sc}/dz_{\rm fl}$) and a **local maximum** at the bounce $x_{\rm sp} = 0$ ($V|_{x_{\rm sp}=0} \approx 1.980 h^2$). The two endpoint minima are **not adjacent**. With $x_{\rm sp}$ as variable, $V'/h^2=-3w_{\rm fl}-(g_{\rm sp}w_{\rm fl})'$ by conservation. For each coefficient pair (original or rescaled), substitution at $0,.09,.20,.45,.70$ gives signs $-,+,-,+,-$. To check exhaustiveness expand the derivative as $\sum a_i x_{\rm sp}^i$; the degree-16 controls $\sum_{i\le j}a_i\binom ji/\binom{16}i$ have four sign changes (equivalently two, one, one and zero after subdivision into quarters). Descartes after mapping each interval to the positive half-line bounds the number by four. All are simple. Thus on **each** open half the monotone scalar crosses two further minima and two maxima. Contracting anti-friction and subsequent expansion on this selected orbit establish neither a single barrier nor stability, nor a state for $T^Q$.
4. *Fixed-geometry radiation-transfer sensitivity (R14v3P2):* At fixed metric $g$, transferring a conserved isotropic traceless radiation component $C_r/a^4$ from $D$ to $T^Q$ subtracts $4C_r/(3a^4)$ from the residual null sum $N$. Any $C_r > 0$ immediately violates residual NEC on all $N \equiv 0$ solutions (including the $F=0$ power and the $\nu=2/3$ optimizer at $\delta=0$) and also breaks both (22) and its rescaling’s strict residual NEC in the asymptotic tails (since $a^{-4}$ decays slower than $N$'s exponential falloff $e^{-4.486\lvert\tau\rvert}$ governed by $2P_{\rm sp}(1) = 4.486$). By contrast, the flat radiation power $a = \cosh(ht)$ at $(\alpha h^2,\beta h^2) = (1/2, 1)$ ($c_* = 6$, $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p = \rho/3$, $\mathcal I = -\pi h$) permits positive transfer across $0 \le C_r \le 3h^2/2$.

   **Same law, different load.** The power density is quadratic in $\xi$ while radiation for exponent $\nu=h/\mu_{\rm f}$ scales as $(1-\xi)^{2\nu}$, so nonzero radiation plus a constant alone requires $\nu=1/2$ or $1$. At $(\alpha h^2,\beta h^2)=(.4,.9)$ take $a=\cosh(ht)+q_{\rm off}$, $0\le q_{\rm off}\le1$. Directly (9) gives $\rho/h^2=.3+6q_{\rm off}(1-q_{\rm off}^2)/(5a^3)+.9(1-q_{\rm off}^2)^2/a^4$. After constant spatial rescaling the endpoints are powers with reciprocal exponents $1,1/2$, not the constant-free radiation point above. Positive vacuum plus nonnegative dust and radiation gives 1110; $Y=h^2(1+q_{\rm off}\cosh(ht))/a^2>0$ gives 0000 for total and model. These complete flat bounces have $A_{\rm amp}\ge4.8$ and $\inf F\le-2.4$ by the tails. The expression $2K_m-1$ used for $q_m$ on the middle multiplier band would give the fixed value $1/8$ here, outside that band. This is not a fixed-source deformation.
5. *Weighted splitting at $\beta = 0$ and the Woolgar–Wylie caveat:* On smooth **full flat $\mathbb R^3$ slices** over the whole cosmic axis, with $\beta = 0$, **global** $f > 0$ and $N \ge 0$, and one two-sided complete null geodesic (so $d\ell = a\,dt$ makes *all* null geodesics complete and straight conformal lines are achronal), setting $\psi = -\log f$ gives the synthetic-dimension-five (spacetime dimension four) Bakry–Émery Ricci contraction $\mathrm{Ric}^5_\psi(l,l) = R_{ll} - f''/f = N/(a^2 f) \ge 0$. Comparing with Woolgar and Wylie [40, Theorem 1.6(i), Def. 1.3, (4.7), §5] at synthetic dimension $5 > 4$ requires an explicit caveat: although their theorem statement prints no extra weighted-completeness assumption for $N_{\rm syn} > n$, the next paragraph discusses dispensing with it and the conformal-rescaling proof in §5 invokes divergence of $\int f\,d\ell$ at **both** ends. To use their proof impose this on **all** null generators, in addition to all-null completeness, a null line and global weighted null convergence; their conclusion is a smooth closed achronal totally geodesic null hypersurface containing the line with potential constant along its generators, not global metric splitting into Minkowski space. That divergence holds automatically under a uniform positive floor $f \ge f_0 > 0$ (as in test 1), but is not supplied by the pointwise inequality $f>0$ in isolation. Our direct flat Riccati proof avoids weighted completeness completely: setting $\theta_{\rm vol} = 2H/a$ and $v_f = \sigma_f$ at $\beta = 0$, $Z = \theta_{\rm vol} + v_f$ satisfies
   $$
   Z' = -\frac{N}{a^2 f} - \frac{\theta_{\rm vol}^2}{2} - v_f^2 \le -\frac{Z^2}{3},
   \tag{25}
   $$
   since $3(\theta_{\rm vol}^2/2 + v_f^2) - (\theta_{\rm vol}+v_f)^2 = \tfrac12(\theta_{\rm vol}-2v_f)^2 \ge 0$, forcing $Z \equiv 0$ and $H \equiv 0$ directly on both affine tails without any floor on $f$. At $\beta \ne 0$, $\mathrm{Ric}^5_\psi(l,l)$ acquires the unsigned term $2\beta H^2 R_{ll}/f$, so the weighted splitting route does not transfer.

   This caveat concerns the **proof step** immediately before [40, p. 20, (5.4)](https://arxiv.org/pdf/1707.09058v2#page=20), not a necessary hypothesis for finite positive excess. Ling, Ohanyan and Woolgar [50, pp. 9–12, Thm 3.1(i), Lemma 3.4(i), (3.8)–(3.11)](https://arxiv.org/pdf/2510.26675v1#page=9) use an elliptic support argument with ordinary affine bound $-3/r_{\rm aff}$ for excess $m=5-4=1$. Here $\nabla^2\psi-d\psi\otimes d\psi=-\nabla^2f/f$. In the full flat application the two divergent integrals of $a\,dt$ give spacetime null completeness by conservation of spatial momentum; Euclidean distance minimization gives a null line. With $\beta=0$ and **global** $f>0,N\ge0$, this yields the hypersurface and constant weight along generators without $\int f\,d\ell$ divergence. The proof discusses the non-GH passage before (3.8); full flat slices already give GH. One complete line on an incomplete cut is not the spacetime completeness hypothesis.

   In a **general** chart at $\beta=0$, global residual NEC and $f>0$ give $G_{ll}\ge f''/f$ on an affine null line. Multiply by $\chi^2$ for smooth compactly supported $\chi$ and integrate by parts:
   $$\int\chi^2G_{ll}\ge\int(\chi(\log f)'-\chi')^2-\int(\chi')^2.$$
   Dilate a fixed cutoff equal to one near zero. The cost tends to zero and dominated convergence under (3) gives nonnegativity, not metric rigidity. Neither splitting nor a floor is needed.

**One-line refinement (analytical).** Along a single complete achronal null geodesic assume $D_{ll}=F R_{ll}-f''\ge0$, $F>0$, with the rank hypothesis for $\beta\ne0$. The mixed Schouten coefficient $\mu$ is locally $C^{1,1}$ along it: using the mixed matrices $P_i=g^{-1}P$ at the comparison points in one smooth frame, any three rank-at-most-one remainders $P_i-\mu_i I$ have common kernel, hence applying a matrix combination to a Euclidean unit vector there gives $|\sum c_i\mu_i|\le\|\sum c_iP_i\|$. Two-point differences give continuity, centered three-point differences are bounded by $h^2\sup\|P''\|$ on compact intervals. Adding and subtracting the corresponding quadratic makes the result convex and concave respectively, giving the derivative bound without choosing a smooth covector.

Suppose $f'F'\ge b_\ell(f')^2$, $0\le b_\ell\le1$ measurable with infinite integral on each affine tail. This includes $\beta=0,b_\ell=1$ without rank assumptions. For parallel orthonormal screen vectors $E_i$, the fixed-end index $I(V)=\int(|V'|^2-\mathcal K(V,V))$ is nonnegative, with $\operatorname{tr}\mathcal K=R_{ll}$. Indeed a negative index for a smooth compact screen field gives a timelike competitor: prescribe second covariant variation equal to a parallel complementary null vector ($l\cdot n=-1$) times the primitive of the integrand minus its mean on the segment. Both endpoints stay fixed, the first speed-squared variation is zero and its quadratic coefficient is the strictly negative mean. Extend by density to compact Lipschitz tests. For $v_\ell=f'/F$, integration by parts gives
$$0\le\sum_i I(\chi E_i)+\int\chi^2D_{ll}/F\le\int(2\chi'^2+2\chi\chi'v_\ell-b_\ell\chi^2v_\ell^2)\le6/L_\ell.$$
Use a unit plateau exhausting the line and two ramps of slopes $\pm b_\ell/L_\ell$ each accumulating weight $L_\ell\to\infty$. Completing the **whole** square costs at most $\chi'^2/b_\ell$ on the positive set, zero elsewhere. Thus $D_{ll}=0$; pair each vanishing index with arbitrary compact screen tests by Cauchy–Schwarz. On their support the plateau has zero derivative, so every entry of $\mathcal K$ vanishes. Then $f''=0$ and any nonzero slope would force $F$ negative at one end. This gives $f'=0$, not a surrounding hypersurface. Positivity alone does not supply the slope hypothesis (§6.1).

**Flat WEC beyond powers** ([A08a.29–30a](../../logs/20261229T080002Z.md#wec-outside-the-power-family); analytical). The whole-axis corollary already covers $\alpha<0,\beta\le0$. For $\alpha=-b_a<0,\beta>0$ the density alone bounds $\beta H^2\le1$. Otherwise take $z_H=|H|>1/\sqrt\beta$ at some time and orient toward $z_H'\ge0$ there, primes here in the chosen cosmic direction. While increasing, (9) gives $z_H''+3z_H z_H'\ge d_H z_H^3$ with $d_H=(\beta-z_H(0)^{-2})/(2b_a)>0$ (the other orientation of the mixed term is stronger). Thus increase persists. Take $k_H>0$ with $k_H(3+2k_H)<d_H$; while $z_H'\le k_H z_H^2$, the derivative of $z_H'-k_Hz_H^2$ has a positive lower bound. The resulting persistent $z_H'\ge k_H z_H^2$ contradicts global existence. Now the bounded-$H$ argument after (20) proves staticity. No sign of $F$ was assumed.

**Exact WEC and DEC converse** ([flat comparison §5.2](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#52-a-non-power-bounce-and-a-smaller-amplitude), analytical). Together with the preceding exclusion the rigidity region for either sign law is exactly $\alpha\le0$ or $b_9\le0$. At $\alpha>0,\beta=0$ take the half power of §3.1. For $-9<\beta/\alpha<0$ use the strict powers above, $3/2<\kappa_{\rm f}<3$. Write $w_p=N/(2Y)>0$, affine in $\xi$. By conservation $(\rho-N/2)_\xi/h^2=(\kappa_{\rm f}-3)w_p-\kappa_{\rm f}(1-\xi)w_{p,\xi}$. For nonnegative slope the minimum is at 1; for negative slope the gap is concave. The endpoint gaps divided by $h^2$ are $\kappa_{\rm f}[1+\alpha h^2\kappa_{\rm f}(2\kappa_{\rm f}-3)]$ and $3(1-\beta h^2)$, both positive. SEC fails in the tails.

For **every** $\chi_A=\beta/\alpha>0$ with $\alpha>0$, use [family A](../anec/round1/frw.md), not a thermal orbit. With $\tau_A=t/\sqrt\beta$, prime here in $\tau_A$, put $y_A=\sqrt\beta H=u_A^2$, $p_A=y_A'$. Equation (9) gives
$$\beta\rho/3=u_A^4(1-u_A^4)-4u_A^3(u_A''+3u_A^2u_A')/\chi_A.$$
Take the positive unstable branch of $u_A''+3u_A^2u_A'=\chi_Au_A(1-u_A^4)/4$ at zero. The saddle eigenvalues are $\pm\sqrt{\chi_A}/2$, hence exponential past decay. Energy $u_A'^2/2+\chi_A(u_A^6-3u_A^2)/24$ decreases from zero with derivative $-3u_A^2u_A'^2$. After each finite time the negative sublevel is compact away from zero, $0<u_A<3^{1/4}$. The future limit set is invariant with zero dissipation, hence just $(1,0)$. Thus $H>0$, $\rho=0$ and conservation gives $N=0$: **$D=0$**, not a nonzero scalar or radiation requirement. This is expansion, not a bounce. Normalize $a(-\infty)=1$; the future grows at least exponentially. Section 3.1 gives completeness and Cauchy time. Bounded $p_A$ with past exponential decay gives absolute convergence; $H/a\to0$ at both ends gives $\mathcal I=-2\int H^2dt/a<0$.

Energy gives $|p_A|\le\sqrt{\chi_A}y_A\sqrt{1-y_A^2/3}\le m_{\rm env}=\sqrt{3\chi_A}/2$. Thus $c_*\ge\max(3,12/\chi_A)$ and $-5-(2m_{\rm env}+12)/\chi_A\le\inf F\le-1-4/\chi_A$ by the future limit and $y_A^2<3$. The rates follow by differentiating $p_A'=p_A^2/(2y_A)-3y_Ap_A+\chi_A y_A(1-y_A^2)/2$, with $|p_A/y_A|\le\sqrt{\chi_A}$; divide the suprema of $|p_A'|,|p_A''|$ by $m_A=\|p_A\|_\infty$ and multiply by $(D_{\max}/\beta)^{j/2}$. At $\chi_A=9/4$, $y_A=(1+e^{-3\tau_A/2})^{-1}$ has $p_A=3y_A(1-y_A)/2$, hence $m_A=3/8$ rather than $m_{\rm env}=3\sqrt3/4$, and gives $(c_*,\inf F,D_1,D_2)=(16/3,-25/9,1/\sqrt3,9/8)$. The limiting $H^2\ell_P^2$ equals $360\pi/(n_s+11n_M/2+62n_v)$ under (42); this need not be the peak. Amplitude alone excludes the joint cut throughout family A.

**Which derivative length?** On A, $D_j^{(\beta)}=K_A^jD_j^{(\alpha)}$ and $D_j=\max(1,K_A^j)D_j^{(\alpha)}$. In fact both $.1$ tests fail even on $\sqrt\alpha$ ([R14 v8 §§5.2–5.3](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#L653-L804)). Here is a direct check. Use $h_\circ=y_A/K_A$, $g_\circ=\alpha\dot H$, $v_\circ=g_\circ/h_\circ$, $m_\circ=\|g_\circ\|_\infty$, $d_\circ=\max(3/2,K_A)$ and $\partial_\circ=\sqrt\alpha\,\partial_t$. Then
$$\partial_\circ g_\circ=h_\circ(v_\circ^2+1-K_A^2 h_\circ^2-6g_\circ)/2,\qquad
\partial_\circ^2g_\circ+3h_\circ\partial_\circ g_\circ=(1-2K_A^2h_\circ^2-6g_\circ)g_\circ.$$
Energy gives $|v_\circ|\le1$, $K_A m_\circ\le\sqrt3/2$. A repeated rate has no greater absolute speed than on first visit, so the maximum occurs on the first rise (zero limiting speeds) and $6m_\circ\le2$. On that rise $v_\circ\ge1-d_\circ h_\circ$ while the right side is positive: in $d(g_\circ^2/h_\circ)/dh_\circ=1-K_A^2 h_\circ^2-6g_\circ$ the trial $h_\circ(1-d_\circ h_\circ)$ has left minus right $(6-4d_\circ)h_\circ(1-d_\circ h_\circ)+(K_A^2-d_\circ^2)h_\circ^2\le0$. Subtract with nonnegative damping and zero initial divided difference. Thus at $h_\circ=1/(4d_\circ)$,
$$D_1^{(\alpha)}\ge\frac{3/4-9/(16d_\circ)}{4d_\circ m_\circ}\ge\sqrt3/8-1/16,$$
using the two bounds on $m_\circ$ on opposite sides of $d_\circ=3\sqrt3/2$. For $K_A\ge3/2$, probing $h_\circ=1/(2K_A)$ gives $K_A m_\circ\ge1/4$; at the maximum $-\partial_\circ^2g_\circ/m_\circ=v_\circ^2+K_A^2h_\circ^2\ge2K_A m_\circ$. Otherwise at $h_\circ=1/3$, $v_\circ\ge1/2$ and $-3\partial_\circ^2 g_\circ=5v_\circ^2/2-2v_\circ+1/2+(2v_\circ-1/2)K_A^2/9\ge1/8$, so $D_2^{(\alpha)}\ge1/8$. For $K_A\ge10$ the first-rise identity below at $y_A=1/\sqrt2$ gives $p_A^2/K_A^2\ge5/12-3/(2\sqrt2 K_A)$ using $p_A\le K_A y_A$ (the lower bound stays positive up to this probe). Substitution gives $D_1^{(\alpha)}\ge(2/\sqrt3)(\sqrt2/3-9/(4K_A))$. These are A-specific exclusions, not rigidity results for other histories.

**Prior equation and solution.** Mukherjee et al. [51, pp. 3–4, (6)–(9)](https://arxiv.org/pdf/gr-qc/0505103v1#page=4) already give the logistic example. Multiply their (7) by $K_3$ and put $K_3=\beta$, $-6K_1=\alpha$. The choice $K_1=-2K_3/27$ gives $a\propto(B_{\rm em}+e^{3\tau_A/2})^{2/3}$; differentiating (8) retains $B_{\rm em}$ in the numerator of $\dot H$ until time translation normalizes it to one. Moreover [51, p. 6, (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=6) already substitutes $H=\phi_{51}^2$ and gives the damped sextic equation. Indeed $2H\ddot H+6H^2\dot H-\dot H^2=4\phi_{51}^3(\ddot\phi_{51}+3\phi_{51}^2\dot\phi_{51})$, so on $H>0$
$$\ddot\phi_{51}+3\phi_{51}^2\dot\phi_{51}+V_{51}'(\phi_{51})=0,\qquad
V_{51}=-\frac{\phi_{51}^2}{8\alpha}+\frac{\beta\phi_{51}^6}{24\alpha}.$$
For $K_1<0$ these are precisely their coefficients $-1/(48|K_1|)$ and $K_3/(144|K_1|)$. Thus $u_A=\beta^{1/4}\phi_{51}$ is a rescaling, **not** a canonical scalar sourcing $D$. We claim neither the substitution nor the logistic orbit; the positive unstable-branch continuation for arbitrary positive ratios, completeness at both affine ends and absolute convergence with a negative average are separate arguments. This compares homogeneous equations, not full stress tensors. The past growth time of $H$ is $\sqrt\alpha$ by the saddle eigenvalue, not evidence for slow variation.

For conformal massless scalar data in Gottschalk, Rothe and Siemssen [56, pp. 8–10, (19)–(23), Thm 1(i)–(iii)], $k_2=0$. The derivative bracket of (21) divided by $a^2$ is $H\ddot H-\dot H^2/2+3H^2\dot H$, giving (9) at zero residual with $\alpha=k_1/k_4$, $\beta=k_3/(2k_4)$; for gravitational coupling $8\pi G_{\rm N}$ the latter is $G_{\rm N}/(360\pi)$. Their nondegeneracy is $k_1\ne0$ here. They give interval uniqueness, constraint propagation and a Hadamard state with vanishing moment tower, more than trace matching. It is not a theorem about arbitrary field lists or about complete ends. For the switching argument on an infinite past use finite earlier slices, with the Minkowski vacuum on the past side of the switch (compare the $t_f$ versus $t_i$ notation on p. 10); a common global prescription, subtraction and propagation must be checked before identifying an actual source here.

**Conditional full-axis scalar assignment** ([R14 v8 §5.5](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#L943-L992)). No switch at an infinite endpoint is needed. For one massless conformal real scalar restrict the Minkowski vacuum two-point distribution to the open, causally convex conformal slab and divide by $a(\eta)a(\eta')$. Positivity follows by rescaling the smeared tests; the operator, commutator and Hadamard wavefront condition transport under the orientation-preserving conformal identification [57, Def. 1.1, Lemmas 2.1, 2.3–2.4, Props. 3.1–3.2; field weight one, test weight three]. This is **not** a stress prescription.

Assume a common locally covariant, germ-local conserved coincidence prescription with normalized Hadamard singularity, zero Minkowski vacuum value, no unfixed metric or Einstein terms and physical trace $(\Box R-E_4/2)/(2880\pi^2)$. Compare [29, v2 (28)–(32)] **before** dropping the Hessian: their third tensor is $-H^{(3)}$, first $H^{(1)}$, giving $\alpha=\beta=G_{\rm N}/(360\pi)$ after absorption. The difference from (1)'s local term is isotropic, conserved and traceless, hence has density constant times $a^{-4}$. Keep $\log a$ unchanged near any chosen interior time, cutting it smoothly to zero in an auxiliary flat past, and use the same conformally rescaled vacuum there. The constant vanishes in that past, hence everywhere on the auxiliary history. The metric and two-point germs agree near the chosen time, so the original difference vanishes there too. On A at $\chi_A=1$ this gives $D=0$, $Q_q=T^Q=G$ with finite negative average and `0000` for the assigned field and sum. Already the limit gives $c_*\ge12$, $\inf F\le-5$ and $H^2\ell_{\rm P}^2\to360\pi$ for one scalar. This does not establish a controlled semiclassical regime, a Maxwell prescription, or the same assigned average after moving a finite term to gravity.

For a **nonzero** residual at $\alpha>0$ one need not stop at the **power** ceiling $9/2$. For $9/2\le\beta/\alpha\le617/100$, retain the flow and formulas (22)–(23) but use
$$1000P_{\rm sp}=1800+520x_{\rm sp}+200x_{\rm sp}^2+35x_{\rm sp}^3+300x_{\rm sp}^4-955x_{\rm sp}^6,\quad B_{\rm fl}=.999,\quad L_{\rm fl}=B_{\rm fl}\alpha/\beta.$$
On 64 equal cells the Bernstein lower tests at both coefficient endpoints are $P_{\rm sp}\ge1.8$, $-2.34<g_{\rm sp}'\le-1.28$, $w_{\rm fl}>.00129$, $r_{\rm fl}-g_{\rm sp}w_{\rm fl}\ge.003$, $3B_{\rm fl}P_{\rm sp}(0)-6L_{\rm fl}(g_{\rm sp}+2x_{\rm sp})>2.63$ (prime in $x_{\rm sp}$). Interpolate in $L_{\rm fl}$, not the ratio. The same geometry gives negative finite total average with residual DEC and positive tail density, hence not SEC. The active scale costs $c_*=5.3946$, $\inf F=1-4L_{\rm fl}-2B_{\rm fl}$, $D_2\ge2B_{\rm fl}|g_{\rm sp}(0)g_{\rm sp}'(0)|>4.6$; the $+12$ Maxwell ratio $31/6$ is included with $h^2\ell_{\rm P}^2=.999(360\pi)/(62n_v)$, not a Maxwell state. This is distinct from the [power budget](../../logs/20261229T050002Z.md#L43-L75) using $D_{\max}\sup|R|$, a **pointwise** second ratio $4D_{\max}\mu_{\rm f}^2=2D_2$, and a floor on $f$, not on $F$. For example at $\kappa_{\rm f}=4$, $(\alpha h^2,\beta h^2)=(-1/8,3)$ both brackets vanish, $\inf f=3/2$ but $\inf F=-9/2$, $D_2=96$, $c_*=36$ and $D=6h^2g$ has NEC and SEC only. A budget optimum or jump for that different problem is not used here.

**Which bracket?** For the same infimum over coefficients and profiles, [flat comparison v8 §§4.2, 5.2](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#42-joint-bound-for-positive-coefficients) sharpens (24) analytically to $(117819/59273,2.47975)$. The upper test uses [speed III](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L392-L400) with $(\alpha h^2,\beta h^2)=(.20430778,.47253815)$, not a common rescaling. In (22)–(23) the squared rate is $x_{\rm sp}$. The companion's 1024-cell Bernstein bounds give $w_{\rm fl}>3.86\cdot10^{-8}$ and scalar cost below $2.47974949$ but above $2.47974946$ at $.8775$, larger than both spectral maxima. Here $P_{\rm sp}(1)=2$, $\inf F=-.76230742$, $(D_1^{(\alpha)})^2>.319577$, $D_2^{(\alpha)}>1.144291$. This is a strict positive-density DEC example, not a sharp optimum or a chart receipt. The original lower-degree comparison retains its distinct tail obstruction to transferring radiation. Neither $9/2$ for powers nor $6.17$ for the positive-density interpolation limits WEC existence.

**A stronger lower bound with a variable multiplier** `[Analytical]` ([A08a.18o](../../logs/20270101T190003Z.md#L49-L70)). Under exactly the hypotheses defining (24),
$$
                    123/61 < c_{\rm inf}^{\rm flat}<2.47975 .
$$
Here is a derivation including the additional numerator term and a rational check in Appendix B. Only $\alpha,\beta>0$ need work by the sign-dependent tests above. Use the variables preceding (21) at $T_m=41/20$ ($c=3T_m/(1+T_m)=123/61$), so $M=4T_m/3$. Put $y_m=b_m/f$. Then (20), the normal eigenvalue and the definition of $f$ give
$$
 0\le\xi_m\le K_m y_m,\qquad \xi_m+\zeta_m\le y_m\le1,\qquad
 2\xi_m+\zeta_m=\frac{\beta}{2\alpha T_m}[(1+T_m)y_m-1].
$$

* For $K_m\le2/3$ use $r_m=1,s_m=13/4$. The determinant above (21) is concave in $\xi_m$ alone, with values $23/16,146/2025$ at $0,2/3$.
* For $K_m\ge187/200$ use $r_mM=31/20,s_m=3/2$. On the upper envelope preceding (21), the left intercept is at most $1/[1+T_m(1-100/187)]$, giving $\Delta\ge715/29228$. At the join $\Delta(2K_m-1,2-2K_m)$ is concave in $K_m$ with endpoint values $1503719/64000000,1511/6400$. At the right end $\Delta(K_m,0)\ge1511/6400$. Concavity on each segment and decrease in $\zeta_m$ suffice.
* In the remaining closed band set $q_m=2K_m-1$, $n_m=\xi_m/y_m$, $t_m=\max(0,(2\xi_m+\zeta_m)/y_m-1)$. Then
$$
0\le t_m\le q_m,\quad t_m\le n_m\le K_m,\quad \zeta_m/y_m\le1+t_m-2n_m,\qquad
 y_m\le(1+q_m)/L_m,\quad L_m=1+q_m+T_m(q_m-t_m).
$$
Indeed $K_m=\beta/(4\alpha)$ here; the last bound is equality when $t_m>0$. In particular $y_m t_m$ is a function of $f$ alone. Define $g_m(1)=1$ by $d\log g_m/d\log f=s_m=(1-T_m y_m t_m/2)^{-1}$, clipping the product to $[0,.87]$ off its attained range. This gives a positive $C^1$ factor, **not** $f^{s_m(f)}$. Set $J_m=T_m/[5(1+T_m)]$ and use
$$
 A_m=\frac{\beta H^3}{5}(T_m b_m q_m-\beta H^2),\qquad
 V_m=\frac{\dot f+2Hf-\beta H^3+A_m}{a g_m(f)} .
$$

Compared with $r_m=3/4$ the added contribution to $-(g_m/f)V_m'$ is $(H A_m-\dot A_m+s_m A_m\dot f/f)/(a^2 f)$, where the prime is **affine** and the dots are cosmic. Thus the result is $N/(a^2 f)$ plus a form in $(\sigma_f,\theta)$ whose first diagonal, off-diagonal and second diagonal are
$$
 s_m,\qquad -\tfrac12 s_m T_m y_m[n_m-t_m-J_m n_m(q_m-n_m)],\qquad
 2-T_m(\xi_m+\zeta_m)+T_m J_m[q_m(\xi_m-3\zeta_m)-n_m(\xi_m-5\zeta_m)].
$$
The last decreases in $\zeta_m$ since $1+J_m(3q_m-5n_m)>0$. Replace $\zeta_m$ by its upper bound. With $z_{\rm bd}=1+t_m-2n_m$, the Schur complement becomes
$$
 2-T_m y_m\{n_m+z_{\rm bd}-J_m[q_m(n_m-3z_{\rm bd})-n_m(n_m-5z_{\rm bd})]\}
 -\frac{[T_m y_m(n_m-t_m-J_m n_m(q_m-n_m))/2]^2}{1-T_m y_m t_m/2}.
$$
For fixed $q_m,t_m,n_m$ this is concave in $y_m$ (the second derivative of $y^2/(1-by)$ is $2/(1-by)^3$), and starts at 2. At the upper endpoint multiply by $L_m^2(1-T_m y_m t_m/2)>0$. Parametrize $q_m=1/3+(161/300)u_1$, $t_m=q_m u_2$, $n_m=t_m+(K_m-t_m)u_3$ on the unit cube. The resulting polynomial has tensor degrees $(6,4,4)$; the least of 175 Bernstein controls is $5696427824747/1220000000000000$ at $(6,4,0)$. This is a lower certificate, not minimization over actual orbits.

All margins persist for a **common** small increase of $T_m$ by compactness, using the same bands and recomputing $b_m,M,J_m,g_m$. The matrix entries are bounded and uniformly coercive; $g_m^{\pm1}$ are bounded on the compact positive $f$ range. The coefficients of $V_m$ as a linear form in $(\sigma_f,\theta)$ are bounded since $\beta H^2=T_m b_m n_m$. Thus $V_m'\le-\delta V_m^2$ with $\delta>0$. The two infinite affine ends force $V_m=0$ as in (16), hence $H=0$. This gives the **strict infimum** bound, not just exclusion at equality. The extra term and integrating factor escape the constant-parameter obstruction after (21); there is no curved-slice or general-chart improvement here.

**Radiation is speed dependent.** For III the [two fixed pairs and contact tests](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) give respectively $10^6 C_{r,\max}/h^2\in(19.01275,19.01280),(.1672234,.1672242)$ for $(.20431,.47254)$ and the sharper pair above. With $a(0)=1$, minimize $3a^4g_{\rm sp}w_{\rm fl}/2$ in $x_{\rm sp}$: $J_r=a^4(1-x_{\rm sp})$ has logarithmic derivative $(2-P_{\rm sp})/g_{\rm sp}$. The companion isolates the minimizing cells $3429329,3429325$ at depth 22. Up to equality the changed residual has 1110, the changed model and total 0000. At contact the changed null sum $N_c^{\rm rad}$ has a double zero; the necessary condition $(N_c^{\rm rad})'''=-9H(N_c^{\rm rad})''$ in cosmic time fails there by the cited polynomial test. It follows by differentiating the canonical field equation at zero velocity. Thus even a finite set of smooth homogeneous canonical fields cannot implement that saturation. Above threshold the residual has 0000; the changed model is not classified there. On the distinct interpolation to 6.17 the end exponent $4/P_{\rm sp}(1)=40/19$ for positive radiation precludes simply importing a zero-transfer analytic endpoint argument.

For clarity, with $P_{\rm sp},g_{\rm sp},w_{\rm fl}$ evaluated at $x_{\rm sp}$, set $S_r=(2-P_{\rm sp})/(1-x_{\rm sp})$ (polynomial), $D_r=(P_{\rm sp}w_{\rm fl})'+S_rw_{\rm fl}$. Thus the derivative of the objective is $3J_r D_r/2$. At a minimizing zero of $D_r$, using $dx_{\rm sp}/d(ht)=2\sqrt{x_{\rm sp}}g_{\rm sp}$ on the positive side in the necessary condition gives
$$2x_{\rm sp}g_{\rm sp}D_r''+(5x_{\rm sp}-4x_{\rm sp}P_{\rm sp}+3g_{\rm sp}+6x_{\rm sp}g_{\rm sp}')D_r'=0.$$
The left sides lie respectively in $(575.00,575.02)$ and $(574.96,574.99)$ on the two cells ([rational bounds](../../logs/20261230T150002Z.md#L326-L334); local reproduction in Appendix B). Neither pair is a zero-slack optimization datum.

**Fixed-ratio comparison (analytical).** Distinguish the free bracket from [large-ratio asymptotics](../../logs/20261230T080002Z.md#second-term-in-the-flat-curvature-cost) and the [constant-load comparison](../../logs/20261230T150002Z.md#comparing-first-visits). Keep the smooth full flat hypotheses of Table 2a, global NEC and both affine ends. At $K_A=\sqrt{\chi_A}$ sufficiently large, the infimum of $c_*$ over nonstatic profiles at this fixed positive ratio is
$$\frac{3\sqrt3}{2}K_A+9(1-\sqrt2)+O(K_A^{-1}),$$
unchanged for W or DEC. The following first-visit argument explains why family A gives these terms but need not minimize.

Use $\zeta_A=y_A=\sqrt\beta H$ as rate coordinate on a positive rise, not its square; $p_A=dy_A/d\tau_A$, $r_A=\beta\rho/3$, $V_A(\zeta_A)=\zeta_A^2-\zeta_A^4/3$. Dots here mean $d/d\tau_A$; primes on functions of $\zeta_A$ mean rate derivatives. Equations (8)–(9) yield
$$\begin{aligned}K_A^2r_A&=K_A^2(\zeta_A^2-\zeta_A^4)+p_A^2-6\zeta_A^2p_A-2\zeta_A\dot p_A,\qquad \dot r_A=-\zeta_A\beta N,\\
(a^3\dot p_A)^{\displaystyle\cdot}&\ge a^3 p_A[K_A^2(1-2\zeta_A^2)-6p_A].\end{aligned}$$
The last inequality uses global NEC; equality is the regular third-order $N=0$ equation, including at zero rate. With $(y_A,p_A,\dot p_A)=(0,d,0)$ for $d>0$, it propagates $K_A^2r_A=d^2$. At $d=0$ take **A**, not those zero data. On a rise $W_A=p_A^2$ satisfies $(W_A/\zeta_A)'=K_A^2(1-\zeta_A^2)-6p_A-K_A^2r_A/\zeta_A^2$. For the equality solutions write $W_d=U_d^2$ with $U_d>0$. Integrate after subtracting $d^2/\zeta_A$ inside the derivative. The integration constant vanishes by $W_d'(0)=2\dot p_A(0)=0$ for a positive start and $U_0\sim K_A\zeta_A$ for A. Thus
$$W_d(\zeta_A)=d^2+K_A^2V_A(\zeta_A)-6\zeta_A\int_0^{\zeta_A}U_d(t)\,dt.$$
For $0\le d\le K_A$, $U_d\le d+K_A \zeta_A$ bounds the loss by $6\zeta_A^2(d+K_A \zeta_A)$. Since $1-(7/5)^2/3>1/4$, for large $K_A$ we have $W_d\ge d^2+K_A^2 \zeta_A^2/4$ through $7/5$: neither a first stop nor asymptotic stalling is possible, and on compact positive rate intervals the constraint bounds acceleration.

**Attainment within the small-load family.** For $0<d\le1/32$ put
$$\mathcal E_A=\frac{p_A^2}{8\zeta_A}+\mathcal V_A(\zeta_A),\qquad \mathcal V_A(\zeta_A)=-\frac{d^2+K_A^2V_A(\zeta_A)}{8\zeta_A}.$$
Then $\dot{\mathcal E}_A=-3p_A^2/4$; on first rise $\mathcal E_A=-3\int_0^{\zeta_A}U_d/4$. By $\zeta_A=1/2$ it is at most $-3K_A/64$. But $\mathcal V_A(d/K_A)>-K_A d/4$, and $8\zeta_A^2\mathcal V_A'=d^2-K_A^2\zeta_A^2(1-\zeta_A^2)$ is positive from $d/K_A$ to the smaller equilibrium. Neither that equilibrium nor the singular origin is accessible thereafter. Since $\mathcal V_A\to+\infty$ at infinity, the part of this sublevel with $\zeta_A\ge d/K_A$ is compact in $(\zeta_A,p_A)$ and separated from zero. The constraint determines $\dot p_A$ smoothly there. Continuation and invariance of the limit set at zero dissipation leave only the upper equilibrium. Uniqueness at the regular initial jet under $y_A(\tau_A)\mapsto-y_A(-\tau_A)$ gives reflection, hence two exponential scale ends and both affine divergences. Bounded speeds give absolute convergence and $H/a\to0$ gives $-2\int H^2dt/a<0$. The residual is positive vacuum (`1110`), not A's zero tensor.

At every repeated rate $|p_A|$ is no greater than on first visit by energy loss. For $0\le d\le1/32$ the cost therefore equals
$$P_A(d)=3\max_{1\le \zeta_A\le7/5}(U_d(\zeta_A)+\zeta_A^2).$$
Indeed $p_A^2\le d^2+K_A^2V_A$, $\zeta_A^2\le4$; $V_A$ has a strict gap outside this interval from its positive maximum at $z_A=\sqrt{3/2}$. The peak has leading order $3K_A\sqrt3/2$, while $|p_A+3\zeta_A^2|$ and $6|p_A+2\zeta_A^2|/K_A^2$ have strictly smaller leading coefficients. Define $P_A$ by the same rise expression up to $d=K_A$ without asserting completeness for those larger loads.

**Arbitrary competitor.** It suffices to consider costs at most $P_A(0)$; the normal product bounds $p_A\le K_A$ for large $K_A$. Orient so some rate is positive. Its connected positive-rate component has a finite left zero or extends to the infinite past with arbitrarily small rates there: a positive lower bound on a past tail makes the past affine length finite. In that component take arbitrarily small levels below half a fixed positive rate, and follow each to its first doubling. The mean value theorem supplies a positive-speed point below that doubled level. Follow its **positive-speed interval within the component** backwards. At a finite endpoint of zero speed, or on an infinite-past rise (speed integrable by the finite rate increment), there are smaller earlier speeds. A second mean value argument supplies a point with $\dot p_A>0$ and positive speed at a still small positive level.

The remaining endpoint is a transverse **upcrossing** of zero rate. Reflection negates rate and acceleration but preserves speed; it cannot turn a downcrossing into an upcrossing. Choose the side giving $\dot p_A\ge0$ at the upcrossing. The displayed NEC inequality gives strict growth immediately to its right and prevents a stall from any such start up to $1/2$, since $K_A^2/2-6K_A>0$. Thus we have starts $\zeta_A=s_A\downarrow0$, $p_A=d>0$, $\dot p_A\ge0$. There $K_A^2r_A\le d^2+K_A^2s_A^2$ and density cannot increase on the rise. For $Z_A=(W_A-W_d)/\zeta_A$,
$$Z_A'+\frac{6\zeta_A}{\sqrt{W_A}+U_d}Z_A=\frac{d^2-K_A^2r_A}{\zeta_A^2}\ge-K_A^2s_A^2/\zeta_A^2,\qquad Z_A(s_A)\ge-K_A^2s_A.$$
Nonnegative damping gives $W_A\ge W_d-2K_A^2s_A \zeta_A$. This is uniformly positive on $[1/2,7/5]$ for small starts, forcing passage in finite time. On the maximizing interval the loss in speed is $O(K_A s_A)$ uniformly in $d$. Hence $c_*\ge\inf_{0\le d\le K_A}P_A(d)-O(K_A s_A)$. Only **after** this infimum send $s_A\downarrow0$ at fixed $K_A$; neither the component nor $d$ need converge.

Set $B_A^{\rm rise}=U_d+U_0$. Solving the first-order equation for $\int_0^{\zeta_A}(U_d-U_0)$ gives, for $d>0$,
$$\frac{W_d-W_0}{d^2}=1-6\zeta_A\int_0^{\zeta_A}\frac{\exp[-\int_t^{\zeta_A}6v/B_A^{\rm rise}(v)\,dv]}{B_A^{\rm rise}(t)}\,dt.$$
Since $\max(d,K_A \zeta_A)\le B_A^{\rm rise}\le d+2K_A \zeta_A$, the integral on the maximizing interval lies between $e^{-8.4/K_A}\log(1+2K_A\zeta_A/d)/(2K_A)$ and $(1+\log(K_A\zeta_A/d))/K_A$. Thus $d\ge1/32$ cannot improve A for sufficiently large $K_A$, while sufficiently small positive $d$ improves it strictly throughout this interval. The factor $d^2$ gives uniform continuity at zero; elsewhere use continuous dependence through transverse first visits. The minimum on $[0,1/32]$ realizes the unrestricted infimum **at this fixed positive ratio**, for NEC, WEC and DEC. Improvement requires exponentially small $d$ and is itself exponentially small by the upper bound. No uniqueness of histories or numerical onset is asserted.

Finally near $z_A$, the first-rise formula gives $U_0=K_A\sqrt{V_A}-3\zeta_A[1-(1-\zeta_A^2/3)^{3/2}]/\sqrt{V_A}+O(K_A^{-1})$: first use the loss bound to get $U_0-K_A\sqrt{V_A}=O(\zeta_A^2)$ uniformly to $7/5$, then substitute and integrate $\sqrt{V_A}$. The leading maximum has quadratic loss; a Lipschitz correction changes its value from central evaluation by only $O(K_A^{-1})$ beyond the constant term. This gives the stated asymptotic, not a derivative bound or a comparator clause.

**Coupling and rates of the loaded bounces** ([finite estimates](frw-anec-classification.review13.md#L54-L60); [asymptotic comparison](../../logs/20261231T140003Z.md#how-much-the-loaded-minimum-overshoots), analytical). Take only the constant-load solutions $0<d\le1/32$ above and $K_A$ sufficiently large, in particular $K_A\ge100$. All estimates here are uniform in that interval of loads; they do not apply to arbitrary competitors. On the outgoing half set $v_A=p_A/K_A$ and let $M_A$ be the first maximum of $y_A$. On the first rise, writing $I_A(y_A)=\int_0^{y_A}v_A(\zeta)\,d\zeta$,
$$v_A^2=V_A(y_A)+d^2/K_A^2-6y_A I_A(y_A)/K_A.$$
The earlier loss bound gives $W_d\ge d^2+y_A^2[(12-6\sqrt3)K_A-6d]>0$ through $y_A^2=3-36/K_A$. Since $I_A(1)$ stays bounded away from zero, $\sqrt3$ cannot be reached. The derivative of $v_A^2$ in rate tends uniformly to $-2\sqrt3$ in this shrinking final strip, so the first stop occurs in finite time. Energy loss on the increasing outer potential wall prohibits any larger subsequent rate. Thus $3-36/K_A\le M_A^2<3$ and $m_A=\sup|p_A|\le K_A$. Substitution at the stop and the global speed bound in $F=1-2y_A^2-2(p_A+2y_A^2)/K_A^2$ give
$$-5-2/K_A-17/K_A^2\le\inf F\le-5+72/K_A,\qquad D_1\ge3K_A/16-3/2-1/(1024K_A),\quad D_2\ge K_A^2.$$
Indeed at $y_A=1/2$ the constraint gives $\dot p_A\ge3K_A^2/16-3K_A/2-d^2$. The maximum speed magnitude occurs on first rise in $[1,7/5]$ by the strict gap of $V_A$; there $-\ddot p_A/m_A=K_A^2(2y_A^2-1)+6m_A$. These derivatives use $\tau_A$ and hence the active length $\sqrt\beta$.

For the more precise minimum, $I_A$ tends on the rise to $I_{A,0}(y_A)=1-(1-y_A^2/3)^{3/2}$. Rationalization gives $K_A(v_A-\sqrt{V_A})\to-3y_A I_{A,0}/\sqrt{V_A}$ at fixed interior rates; the positive part is bounded by $d$, the negative part in magnitude by $6I_A/\sqrt{1-y_A^2/3}$. The latter has a common integrable majorant. The missing leading integral from $M_A$ to $\sqrt3$ is $O(K_A^{-3/2})$. Thus, along any load sequence, substitution $y_A=\sqrt3\sin\theta$ and the stop equation give
$$\begin{aligned}I_A(M_A)&=1+\sqrt3(2-3\pi/2)/K_A+o(K_A^{-1}),\\
M_A^2&=3-6\sqrt3/K_A+(27\pi-54+d^2)/K_A^2+o(K_A^{-2}).\end{aligned}$$
For each rate the first visit minimizes $F$ by dissipation; reflection preserves $p_A$. To improve on $F$ at the stop one must be near it by the leading quadratic term. There $p_A\le C K_A\sqrt{M_A-y_A}$ by the bounded slope of $v_A^2$, so improvement requires $K_A^2(M_A-y_A)$ bounded. On this layer $p_A^2=2\sqrt3 K_A^2(M_A-y_A)+o(1)$ uniformly. Hence $K_A^2(F-F|_{y_A=M_A})=2p_A^2-2p_A+o(1)$; speed $1/2$ occurs in the layer. The global result is
$$\inf F=-5+12\sqrt3/K_A+(191/2-54\pi-2d^2)/K_A^2+o(K_A^{-2}).$$
The minimum is not at the stop; the remainder need not separate exponentially close loads.

In short time $s_{\alpha}=K_A\tau_A=t/\sqrt\alpha$ the equations read
$$\partial_{s_{\alpha}}v_A=\frac{v_A^2-d^2/K_A^2}{2y_A}+\frac{y_A(1-y_A^2)}2-3y_Av_A/K_A,\quad
\partial_{s_{\alpha}}^2v_A=(1-2y_A^2-6v_A/K_A)v_A-3y_A\partial_{s_{\alpha}}v_A/K_A.$$
The quotient for $y_A>0$ is at most $V_A/(2y_A)$ by energy loss; on first rise it differs from this by $-3I_A/K_A$, and after that it is at least $-d/(2K_A)$ by the inner barrier. The envelopes $y_A(1-y_A^2)/2$ and $y_A(1-2y_A^2/3)$ have absolute maxima $\sqrt3$ on $[0,\sqrt3]$, approached at the stop. The speed norm tends after division by $K_A$ to $\sqrt3/2$. The limiting second derivative norm is the maximum of $|1-2y_A^2|\sqrt{V_A}$ by the same energy bound and first visits, attained in the limit at squared rate $x_+=(5+\sqrt{19})/4$. Reflection covers the other half. Consequently
$$D_1/K_A=D_1^{(\alpha)}\longrightarrow2,\qquad D_2/K_A^2=D_2^{(\alpha)}\longrightarrow 2(2x_+-1)\sqrt{x_+(1-x_+/3)/3}\simeq3.049.$$
Neither derivative test survives even on the shorter length.

### 4.2. All-curvature conditional rigidity for $\alpha > 0$ (A09b Part I)

For $\alpha > 0$, positive effective coupling $F > 0$ and residual NEC need only hold on the open set $\{Y > 0\}$—with no positive lower bound on $F$, no null line, no integrability, and arbitrary $k,\beta\in\mathbb R$—to force geometric null convergence $Y \le 0$ globally. This conditional sign structure is strictly distinct from the **global** $N_0 \ge 0$ premise of Theorem 2b.

**Theorem 3 (all-curvature $\alpha > 0$ conditional rigidity) `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels`, clause 1).** *Let $\alpha > 0$ and $\beta, k \in \mathbb R$. Let $a, H, Y, Y_1, Y_2 : \mathbb R \to \mathbb R$ satisfy $a > 0$, $\dot a = Ha$, $\dot H = Y + k/a^2$, $\dot Y = Y_1$, $\dot Y_1 = Y_2$ pointwise everywhere (no continuity of $Y_2$ required). Define $F$ and $N$ by Lemma 1 (with $\varepsilon=+1$ and $Y_1,Y_2$ for $\dot Y,\ddot Y$). If at every $t\in\mathbb R$,*

$$
Y(t) > 0 \quad\Longrightarrow\quad F(t) > 0 \ \text{and}\ N(t) \ge 0,
\tag{26}
$$

*then $Y(t) \le 0$ for all $t\in\mathbb R$. (In particular, neither $F > 0$ nor $N \ge 0$ is asserted on the resulting solution.)*

*Proof.* Set $P_0 = a^4 Y$, $r_Y = (Y_1 + 4HY)/a$, $E = X + Y/2$, and $v_s = Ha$. The product rule yields four exact identities:

$$
\dot P_0 = a^5 r_Y, \qquad
2\alpha a\,\dot r_Y = N + 2YF, \qquad
\dot E = \tfrac12 a r_Y, \qquad
\dot v_s = a(E + Y/2).
\tag{27}
$$

Suppose $Y(t_0) > 0$. Reflecting $(a,-H,Y,-Y_1,Y_2)(-t)$ preserves the ODEs, $F,N$, and (26) while reversing $r_Y$, so we may assume $r_Y(t_0) \ge 0$. On the connected component of $\{Y > 0\}$ to the right of $t_0$, (26) forces $\dot r_Y > 0$, hence $r_Y > 0$ for $t > t_0$ and $P_0(t) \ge p_* := P_0(t_0) > 0$. By continuity of $P_0$, $Y$ cannot vanish at a finite right endpoint; thus $Y > 0$ on $[t_0,\infty)$, and after any fixed $t_1 > t_0$ we have $r_Y \ge c := r_Y(t_1) > 0$.

If $E < 0$ persisted on $[t_1,\infty)$, then $k < 0$ and $p_* \le a^4 Y < 2(-k)a^2$, bounding $a$ uniformly away from zero and hence bounding $\dot E \ge ca/2$ uniformly above zero—contradicting $E < 0$. Thus $E \ge 0$ eventually and remains so; thereafter $\dot v_s \ge P_0/(2a^3) > 0$. If $v_s \le 0$ persisted, $a$ would be nonincreasing, making $\dot v_s$ uniformly positive—again impossible. Choose $T \ge t_1$ after which $E \ge 0$ and $v_s > 0$ (including at $T$).

Put $b = \min\{c/6,\, (P_0 v_s/a^6)(T)\} > 0$. Then $(P_0 v_s - b a^6)^{\displaystyle\cdot} = a^5 v_s(r_Y - 6b) + P_0\dot v_s \ge 0$, so $P_0 v_s \ge b a^6$ and $v_s\dot v_s \ge b a^3/2$ on $[T,\infty)$. Next set $d_0 = \min\{3b/8,\, (v_s^3/a^4)(T)\} > 0$. Since $(v_s^3 - d_0 a^4)^{\displaystyle\cdot} = v_s(3v_s\dot v_s - 4d_0 a^3) \ge 0$, we obtain $v_s^3 \ge d_0 a^4$, i.e. $\dot a \ge d_0^{1/3} a^{4/3}$, and hence $(a^{-1/3})^{\displaystyle\cdot} \le -d_0^{1/3}/3$ on $[T,\infty)$, contradicting $a > 0$ globally. All monotonicity steps use only the mean value theorem on compact intervals. $\square$

**Geometric corollaries of $Y \le 0$ on $\mathbb R$ `[Analytical]`.** Note that for $\alpha = 0$ the same implication (26) $\Rightarrow Y \le 0$ is immediate algebraically from $N = -2YF$. Once $Y \le 0$ holds on all of $\mathbb R$:

- *Open ($k < 0$):* **No** positive scale factor exists on $\mathbb R$. Since $\dot H \le k/a^2 < 0$, orient time so $H(t_0) > 0$. For $t \le t_0$, $H \ge H(t_0)$ forces $a \to 0$ exponentially as $t\to-\infty$, while $\dot X = 2HY \le 0$ gives $\dot a^2 \ge -k + X(t_0)a^2 \ge -k/2$ far enough in the past, contradicting $a > 0$ on $(-\infty, t_0]$. Consequently, every global solution on $\mathbb R$ satisfying $Y \le 0$ automatically has $k \ge 0$, hence $G_{tt} = 3(H^2 + k/a^2) \ge 0$ (so total $G$ globally obeys both NEC and WEC).
- *Flat ($k = 0$):* $\dot H \le 0$; any nonzero $H(t_0)$ makes $\int a\,dt$ finite at one end, so **one two-sided complete null geodesic forces $H \equiv 0$** (for **either** sign of $\beta$). Global cosmic time alone does not suffice: $a = e^{ht}$ ($h>0$) has $Y \equiv 0$ with finite past affine length.
- *Closed ($k = +1$):* On the **full round sphere** $\mathbb R\times S^3$ (not an arbitrary hemisphere subchart), existence of a null line forces conformal duration $L \le \pi$ (longer arcs admit timelike shortcuts by the spherical distance bound). Centering $\eta \in (-L/2, L/2)$ and setting $v = 1/a$, $T_\eta = \tan\eta$, the chain rule $d/dT_\eta = \cos^2\eta\,d/d\eta$ gives $\frac{d}{dT_\eta}(v/\cos\eta) = v'\cos\eta + v\sin\eta$ and
  $$
  \frac{d^2}{dT_\eta^2}\!\left(\frac{v}{\cos\eta}\right) = (v'' + v)\cos^3\eta = -\frac{Y}{v}\cos^3\eta \ge 0,
  $$
  so $g_{\rm cl}(T_\eta) := v/\cos\eta > 0$ is convex on $(-T_{\rm end}, T_{\rm end})$ ($T_{\rm end} = \tan(L/2) \in (0, \infty]$). Since $d\eta/v = dT_\eta/(\sqrt{1+T_\eta^2}\,g_{\rm cl}(T_\eta))$, infinite cosmic time $\int d\eta/v = \infty$ at both ends excludes $T_{\rm end} < \infty$ (a positive convex function cannot vanish at both endpoints) and, on $T_{\rm end} = \infty$ ($L = \pi$), excludes any nonconstant convex $g_{\rm cl}$ (which grows at least linearly toward at least one end, making $\int dT_\eta/(\sqrt{1+T_\eta^2}\,g_{\rm cl}(T_\eta))$ converge there). Thus $v/\cos\eta \equiv h > 0$, i.e. **closed de Sitter space** $a = 1/(h\cos\eta) = h^{-1}\cosh(h(t-t_0))$.

**Pure negative Euler ray** (analytical; [A07h.8](../../logs/20261228T210002Z.md#missing-cells-and-analytical-checks)). For $\alpha=0$, $\beta=-b_E<0$, $N=-2(1+2b_EX)Y$. Flat and round slices have $F\ge1$ and the preceding conclusions apply. On open slices normalize $k=-1$. If $F>0$ somewhere orient to $H\ge0$ there. Going backwards, $\dot H\le-a^{-2}$ and $\dot X=2HY\le0$ keep $H>0$ and $F$ at least its initial positive value by continuation. This loses the past affine end by exponential decay. Otherwise $X\le-1/(2b_E)$, so $a\le a_E=\sqrt{2b_E}$. The integrability in (3) gives $\int|Y|dt\le a_E\int|Y|dt/a<\infty$; now $\dot H=Y-a^{-2}$ gives $H(t)\le C-t/a_E^2$ forward, again losing the affine end. Thus there is no integrable open line under these hypotheses. A constant open radius $a\le a_E$ has NEC but divergent negative integral. This is R for (3), not absence of complete open models and not a Cauchy-chart W conclusion.

On these complete open slices the least amplitudes for existence under N, W and DEC are respectively $1,2,4$, **not** thresholds for finite integrals. Indeed $q_E=-b_EX\ge1/2$, $n_E=b_E\ddot a/a$, $b_E\rho=3q_E(q_E-1)$, $b_EN=2(2q_E-1)(n_E+q_E)$, and the scaled eigenvalues are $3n_E,n_E-2q_E$. W requires $q_E\ge1$. At cost $\le2m_E$ with $m_E=1/2,1$ respectively, $n_E\ge2(q_E-m_E)\ge0$, so bounded convex $a$ is constant. DEC gives $n_E\le q_E(q_E-2)/(2q_E-1)\le2(q_E-2)/3$. At cost $\le4$ the opposite bound $n_E\ge2(q_E-2)$ forces $q_E\le2$, hence concavity and constancy. The products $a=\sqrt{b_E/m_E}$, $m_E=1/2,1,2$, attain equality with $F=1-2m_E$, $D_j=0$, $D$ respectively 1001, 1101, 1111 and $G,T^Q$ both 0000. None passes the joint cut.

*Necessity of hypotheses `[Analytical]`.* Both the whole cosmic axis and strict $F > 0$ are sharp: (i) on $\lvert t\rvert < 1/2$ with $k=\beta=0$, $\alpha = 1/4$, $a = e^{t^2/2}$, $H = t$, one has $Y = 1 > 0$, $F = 1/2 - t^2 > 0$, and $N = 1 > 0$; (ii) globally on $\mathbb R$ with $k=\beta=0$, $a = \sqrt{\cosh(2ht)}$ ($h>0$), $4\alpha h^2 = 1$, one has $Y = 2h^2\operatorname{sech}^2(2ht) > 0$, $R = 12h^2$, $F = f \equiv 0$, $N \equiv 0$, $D = -3h^2 g$, and a complete achronal null line with finite negative ANEC.

### 4.3. Closed-FRW two-end quartic calibration for $\alpha \le 0$ (A07d, A07j, and A07j.3)

On closed FRW ($k=+1$) with $\alpha \le 0$, neither Theorem 2a nor Theorem 3 applies. Passing to conformal time $d\eta = dt/a$ and reciprocal scale factor $v(\eta) = 1/a$ yields an exact fourth-order two-end calibration that establishes the closed-universe rigidity baseline before §5's counterexamples.

**Theorem 4 (closed-FRW two-end calibration) `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`).** *Let $\alpha \le 0$, $\beta \in \mathbb R$, $-\pi/2 \le \eta_- < \eta_+ \le \pi/2$, and $I = (\eta_-, \eta_+)$. Let $v, u, z, j : \mathbb R \to \mathbb R$ satisfy $v' = u$, $u' = z$, $z' = j$ and $j$ differentiable on $I$ (primes $= d/d\eta$, no continuity of $j'$ or positivity of $v$ assumed). Put $C_\star = 2\beta + 4\alpha$, $T_\eta = \tan\eta$, $W_{\rm cl} = u + v T_\eta$, $\Xi = (u - v T_\eta)^2 + 2v^2 T_\eta^2 + 6v^2$, $X = u^2 + v^2$, $Y = -v(z+v)$, $r_{\rm cl} = v^2 Y' - 4vuY$, $N = -2(1 - C_\star X - 2\alpha Y)Y + 2\alpha r_{\rm cl}'$, and*

$$
Q_{\rm cl} = -\tfrac13 v u^3 - v^3 u - \bigl(\tfrac13 T_\eta^3 + T_\eta\bigr)v^4,
\qquad
B = 2\alpha r_{\rm cl} + 2v W_{\rm cl} + 2 C_\star Q_{\rm cl}.
\tag{28}
$$

*Then identically on $I$,*

$$
\boxed{B' = N + \tfrac23(3 - C_\star\Xi)W_{\rm cl}^2 - 4\alpha Y^2.}
\tag{29}
$$

*Consequently, if $C_\star\Xi < 3$ (automatic whenever $\beta \le -2\alpha$) and **global** $N \ge 0$ hold pointwise on $I$, and $\lim_{\eta\downarrow\eta_-} B(\eta) = \lim_{\eta\uparrow\eta_+} B(\eta) = 0$, then $W_{\rm cl} = Y = 0$ on $I$, and $v(\eta) = h\cos\eta$ on $I$ for some $h\in\mathbb R$. Moreover, if $\eta_+ < \pi/2$ and $\lim_{\eta\uparrow\eta_+} v = 0$ (or $\eta_- > -\pi/2$ and $\lim_{\eta\downarrow\eta_-} v = 0$), then $v \equiv 0$ on $I$. Unconditionally, the cosine jets $v = h\cos\eta$ satisfy $N = 0$ everywhere and $B = 0$ wherever $\cos\eta\ne 0$.*

*Hardy-shifted refinement (A07j, `anec-m2-gh-7`) `[Lean: scalar ODE]`. For any real parameter $s\in\mathbb R$, setting $b_a = -\alpha \ge 0$ and shifting $B_s := B + 4 b_a s\, v^2 W_{\rm cl}^2 T_\eta$ satisfies the exact identity*

$$
B_s' = N + 2 W_{\rm cl}^2 Q_s + 4 b_a(Y - s v W_{\rm cl} T_\eta)^2,
\tag{30}
$$

*where $Q_s = 1 - (2C_\star - 2b_a s)v^2 - (2C_\star - 2b_a s(1-s))v^2 T_\eta^2 + (\frac43 C_\star + 4b_a s)v W_{\rm cl} T_\eta - \frac13 C_\star W_{\rm cl}^2$ (recovering $Q_0 = 1 - \frac13 C_\star\Xi$ at $s=0$). Replacing $C_\star\Xi < 3$ and $\lim_{\eta_\pm} B = 0$ by $Q_s > 0$ and the **shifted** limits $\lim_{\eta\downarrow\eta_-} B_s = \lim_{\eta\uparrow\eta_+} B_s = 0$ yields the same cosine rigidity and short-interval exclusion. Clauses 4–5 of `ClosedRigid2.closed_rigid2` additionally certify two algebraic sufficient tests for $Q_s > 0$: (clause 4) for $d_s = 6b_a s - 2b_a s^2 - C_\star > 0$, taking $k_s \ge \max\bigl(2C_\star - 2b_a s,\, C_\star/3 + (C_\star/3 + 2b_a s)^2/d_s\bigr)$ with $k_s X < 1$; and (clause 5) at $s = 1/2$, restricting coefficients to $C_\star \ge \tfrac98 b_a$ and bounding both $X \le S_{\rm bd}$ and $v^2(1+T_\eta^2) \le S_{\rm bd}$ with $(2C_\star - b_a/2)S_{\rm bd} < 1$.*

*Proof of (29).* Since $T_\eta' = 1 + T_\eta^2$, $(v W_{\rm cl})' = W_{\rm cl}^2 - Y$, while differentiating $Q_{\rm cl}$ and subtracting $XY = -v(u^2+v^2)(z+v)$ cancels $z$ and factors as $-3(Q_{\rm cl}' - XY) = W_{\rm cl}^2\Xi$, giving (29). All three terms on the right are nonnegative, so $B$ is nondecreasing on $I$ (by the mean value theorem on compact subintervals, without integrating $j'$) and squeezed to $B \equiv 0$ by its two one-sided zero limits. Thus $B' \equiv 0$, strict $3 - C_\star\Xi > 0$ forces $W_{\rm cl} \equiv 0$, differentiating $W_{\rm cl} = 0$ gives $z + v = 0$ (hence $Y \equiv 0$ even at $\alpha = 0$), and $(v/\cos\eta)' = W_{\rm cl}/\cos\eta = 0$ gives $v = h\cos\eta$. At an interior end where $\cos\eta > 0$, $v \to 0$ forces $h = 0$. $\square$

**Regular-end corollaries, WEC vs. NEC+$F>0$ gap (A07j.3), and classical benchmarks `[Analytical]`.**

- *Regular two-end problem.* Assume $v=1/a>0$ tends to zero at both ends, $H=-u,Y,\dot Y$ bounded, and height $L\le\pi$, centering the strip in $(-\pi/2,\pi/2)$. Then $v=O(\delta_\eta)$ in endpoint distance, $vT_\eta$ bounded and $r_{\rm cl},B,B_s\to0$. For $S_X=\sup X$ and $m_{\rm ang}>\sqrt{S_X}$, $\arcsin(v/m_{\rm ang})$ is 1-Lipschitz. Pass to the limit in the **two-point** inequality: $v^2(1+T_\eta^2)\le S_X$ and $\Xi\le6S_X$ (expand with $X\le S_X$ and $v^2T_\eta^2\le S_X-v^2$). If the maximum of $X$ occurs at $H=0$, the angle there is $\pi/2$. Each endpoint is at least $\pi/2$ away, so equality on both sides forces the cosine by the Lipschitz cones.
- *The stronger maximum bound.* On a noncosine, an interior maximum thus has $H\ne0$, $Y=0$, $H\dot U\le0$ by $\dot X=2HY$. If the supremum escapes, maximize $X-\epsilon\sqrt{1+t^2}$: $X\to S_X$, $v\to0$, $H^2\to S_X>0$, $|\dot X|\le\epsilon$, $\ddot X\le\epsilon$, hence $Y\to0$ and $\limsup H\dot U\le0$. With $\alpha=-b_a<0,\beta>0$ this gives $3\beta S_X\le A_{\rm amp}$ by the spectrum, $\beta S_X\le1$ under residual WEC by (9), and $C_\star S_X\le1$ under $F>0$. These last two are **different** hypotheses.
- *Regular noncosine exclusions under global NEC.* Through $\varrho=2$ use (29); for $2<\varrho<41/16$ use $C_\star\Xi\le12(1-2/\varrho)<3$ under either WEC or $A_{\rm amp}\le9/11$. Above, including $41/16$, expand (30):
  $$\begin{aligned}
  Q_{1/2}={}&1-(2C_\star-b_a/2)S_X+b_av^2/2\\
  &+(4C_\star/3-3b_a/2)[S_X-v^2(1+T_\eta^2)]\\
  &+(2C_\star/3+b_a)(S_X-X)+(C_\star/3+b_a)W_{\rm cl}^2.
  \end{aligned}$$
  Hence $Q_{1/2}>0$ even at equality in the constant term, since $v>0$ inside. Substitution excludes noncosines through **$17/6$ inclusive for WEC**, or **$51/2$ inclusive for $A_{\rm amp}\le9/11$**. This endpoint argument is by hand, not the strict clause 5 itself. For $A_{\rm amp}\le3/4$, $\beta S_X\le1/4$ and the same expansion (or the low-ratio test) works for every positive $\varrho$. These results exclude profiles, not coefficients or de Sitter.
- *NEC with $F>0$ alone.* For $C_\star>0$ set $c_H=C_\star/b_a=2\varrho-4$, $t_s=s/c_H$. The estimate $C_\star S_X\le1$ alone cannot close clause 4: the second entry divided by $C_\star$ is
     $$
     \frac{1}{3} + \frac{(1/3 + 2t_s)^2}{6t_s - 1 - 2c_H t_s^2} > \frac{11}{9}
     \tag{31}
     $$
     on the entire positive-denominator domain, because $(1/3 + 2t_s)^2 - \frac89(6t_s - 1) = (2t_s - 1)^2 \ge 0$ and $-2c_H t_s^2 < 0$. The infimum **$11/9 \approx 1.2222$** is approached as $t_s = 1/2, c_H \downarrow 0$ (explicitly **refuting** an earlier extrapolated uniform floor $K_{\min}/C_\star \ge 1.233$: at $c_H = 1/100, s = c_H/2$, the ratio is $4397/3591 \approx 1.22445 < 1.225$). This is a limiting infimum over coefficients, not an optimum at fixed $c_H$. The unclassified **intervals** for positive $F$ in this comparison are $(2,7)$ for NEC and $(17/6,7)$ for WEC; isolated reported vacuum ratios $17/5,69/20,7/2,18/5,15/4,19/5,4$ (A03b–c) are unchecked here and not an interval result.
- **Sufficient floors below one half** ([closed comparison §3.2](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical)). On the same whole-axis round line with $\alpha<0,c_H>0$ and global residual NEC it suffices to have $F\ge\delta_*(c_H)$, where $\delta_*=(18+14c_H)/(99-4c_H)$ through $9/8$, and $(2c_H-1)/(4c_H-1)$ thereafter. Both equal $5/14$ at the join. Use $C_\star S_X\le1-\delta_*$ and automatic ends below. For $c_H\ge9/8$ use the displayed $Q_{1/2}$ expansion. Otherwise set $s=9c_H/(18+2c_H)$; then $d_s>0$ and completing the square in $vT_\eta$ gives $Q_s\ge1-b_a(2c_H-2s)v^2-b_a k_{\rm bd}u^2$ with $k_{\rm bd}=c_H(99-4c_H)/(81-18c_H)>2c_H-2s$. Since $b_a k_{\rm bd}S_X\le1$ and $v>0$, positivity holds even at the floor. These are sufficient, not sharp, and do not apply to arbitrary charts.

- **Half-floor without regular-end assumptions** `[Analytical]`. Suppose $\alpha=-b_a<0$, $C_\star>0$, global cosmic time, full round slices with a null line ($L\le\pi$), $N\ge0$ and $F\ge1/2$ globally. Then $2b_aY\ge C_\star X-1/2$. If $X>1/(2C_\star)$ anywhere, orient time so $H\ge0$ there. Since $\dot H=Y+v^2$, $\dot X=2HY$, the excess persists, $H$ grows at least linearly and ultimately $\dot H\gtrsim H^2$, impossible. Thus $C_\star S_X\le1/2$. Bounded $u$ and finite conformal height give endpoint limits $v=0$ (otherwise cosmic time is finite). The angle bound gives $B'\ge4b_aY^2$ and $B=-2b_ar_{\rm cl}+O(v)$.

  If $B<0$ anywhere then $r_{\rm cl}\ge c_r>0$ near the left end. Integrate $(Y/v^4)'=r_{\rm cl}/v^6$ from there to a fixed interior point of this tail. Over just the first conformal interval of length $v/(2\sqrt{S_X})$ (available sufficiently near the end since $v\to0$ and $0<S_X<\infty$), the bound $|u|\le\sqrt{S_X}$ keeps the function at most $3v/2$, giving $Y\le O(v^4)-c'/v$ with $c'>0$, contrary to the lower bound above. So $B\ge0$; reflection gives $B\le0$. Thus $Y=0$, and the two zero ends force the full cosine. For $C_\star\le0$ retain the end hypotheses of (29) unless supplied separately.

- **When ends are automatic** ([R16 v8 §3.1](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md#L236-L257)). Take $b_a>0$ and the same whole-axis round geometry with global NEC. If $S_X<\infty$, the two primitives vanish without assuming bounded $\dot Y$. Indeed $v$ has zero limits as above. By (8),
  $$\ddot Y+3H\dot Y\le-6Y^2+[(C_\star X-1)/b_a+4(H^2-v^2)]Y\le M_Y$$
  for a finite constant. The signed integral of $Y=\dot H-v^2$ on each unit interval is uniformly bounded, giving a bounded value somewhere on each of $[t-3,t-2]$ and $[t-1,t]$. Between those points $|\dot Y|$ is bounded somewhere by the mean value theorem. Integrate $(a^3\dot Y)^{\displaystyle\cdot}\le M_Y a^3$ forward from that point; bounded $H$ controls scale ratios. Reflection gives the opposite bound. This bounds $\dot Y$ and then $Y$, giving both limits. Finite amplitude bounds $U$, hence $H$ by the whole-axis Riccati comparison $\dot H\le\sup U-2H^2$, and $v$ by $\int vdt\le\pi$ and bounded logarithmic derivative. This proves the whole-axis small exclusions, including for $C_\star\le0$. For $C_\star>0$, $F\ge\delta_F$ similarly implies $C_\star S_X\le1-\delta_F$ by the excess argument; when $c_H\ge9/8$ the expansion above suffices already at $\delta_F=(2c_H-1)/(4c_H-1)$.

  For $\beta>0$, WEC also bounds $X$. If $X\ge X_0>1/\beta$ and $Y\ge0$, orient to $H\ge0$. Equation (9) gives $2H\dot U\ge YU+(\beta-1/X_0)X^2/b_a\gtrsim U^2$. Thus $H>0$, $X$ cannot decrease, and $\dot Y=\dot U>0$ at $Y=0$. This persists, forcing $\dot U\gtrsim U^{3/2}$ since $H^2\le U/2$, impossible. So $Y<0$ above the threshold. Orient to contraction at an excess: $X,v$ cannot decrease until a turn, which finite height forces. At each such turn $v^2\ge X_0$. For conformal distance $d_{\rm ang}$ on either side up to any fixed $d_{\rm ang,*}<\arccos((\beta X_0)^{-1/2})$, $v''+v=-Y/v>0$ gives $v\ge\sqrt{X_0}\cos d_{\rm ang}$ by the sine kernel, preventing first exit or a cosmic end there. All these turns lie in a compact interior substrip; their largest $X$ is a global maximum. The two-point argument forces a cosine with negative density, impossible. Hence $\beta S_X\le1$. This removes the prior regular-end assumption in the stated W exclusion, not in arbitrary irregular NEC classes.

- **Changing the premise.** With smooth data, fixed $s$, $Q_s>0$ and both shifted ends zero, integrating (30) shows that even $\liminf_{x\downarrow\eta_-,\,y\uparrow\eta_+}\int_x^y N\,d\eta\ge0$ forces $W_{\rm cl}=0$: the continuous nonnegative remainder has zero integral on every compact subinterval. This is the **residual** affine average at unit momentum, not (11). The preceding automatic-end argument used pointwise NEC and cannot simply be recycled. The [later analysis A07j.8–10](../../logs/20261229T060002Z.md#averaging-the-shifted-identity) treats end sequences, a weak-bracket short-strip exception at $b_a=0$, and two separated pulses for the averaged problem. Its high-ratio comparison approaches $3/(4-17/(2\varrho))$ for $\varrho\ge4$ in amplitude with small global variation, but the pulse taper violates pointwise NEC. Neither this reported sharpness nor that joint example settles a pointwise cell of Table 2.
- *Sharpness controls, full-sphere cuts, and residual fraction:* One zero boundary limit is insufficient ($v\equiv 1, \alpha=\beta=0$ on $(0,\pi/4)$ has $B = 2T_\eta$); dropping the bound fails ($v\equiv 1, \alpha=0, \beta=3/8$ on $(-\pi/4,\pi/4)$ has $N = 1/2$, $B = \tfrac12 T_\eta(1-T_\eta^2)\to 0$, $C_\star\Xi \ge 9/2$, $F = 1/4$). Analytically, weak $C_\star\Xi \le 3$ also forces $W_{\rm cl} = 0$ (A07d.1). On the full unit sphere $S^3$, any strip of height $\le \pi$ makes interior great-circle segments achronal ($\Delta\eta < \pi$), but interior cuts have finite affine length $\lambda = h^{-2}\tan\eta + \text{const}$ (proper open subsets, not proper inclusion maps) and extend smoothly to full complete closed de Sitter $(-\pi/2,\pi/2)$. On a positive cosine $X=h^2$, $Y=W_{\rm cl}=0$, $f=1-4\alpha h^2\ge1$, $F=1-C_\star h^2$ and the residual density fraction is $1-\beta h^2$. A positive transfer $C_r/a^4$ subtracts $4C_r/(3a^4)$ from the initially zero $N$ and violates NEC.

  **Three different tests.** Strict **unshifted calibration** (29) gives $\Xi=6h^2$, hence $C_\star h^2<1/2$ and $F>1/2$. Only with the **additional** free-field ratio $\alpha/\beta\ge-9/31$, $\beta>0$ of a nonempty unshifted list (§6.1, $-18$ convention) does this imply $\beta h^2<31/52$ and fraction $>21/52$. At $\alpha=-\beta/2$, $\beta h^2=1$, the strict calibration alone holds with zero fraction. No nonempty unshifted $+12$ list has $\alpha\le0$.

  **Shifted calibration** (30) does not imply those strict bounds. At $\alpha/\beta=-9/31$, $\beta h^2=3/5$, clause 5 works with common bound $h^2$ since $(2C_\star-b_a/2)h^2=57/62$; yet $F=77/155$ and the fraction is $2/5$. More generally for $u_c=-\alpha/\beta\ge0$, $\beta>0$, on the full strip the pole limit of $Q_s$ is $1-[4-8u_c-2u_cs(1-s)]\beta h^2$, at most $1-(4-17u_c/2)\beta h^2$, attained at $s=1/2$ with the additional interior term $u_c\beta h^2\cos^2\eta/2$. Thus the list bound is now fraction $\ge33/95$, attained for $u_c=9/31$, $\beta h^2=62/95$ by strict interior positivity and $B_s=0$. For $\beta h^2=1$ some shift works iff $u_c\ge6/17$, whereas (29)'s strict test needs $u_c>3/8$. This concerns the bracket itself, not the stricter sufficient inequality of clause 5. Neither an action shift nor an independently imposed half-floor is a calibration shift.
- *Classical comparisons:* Unlike Gao–Wald [41, Cor. 1] (null genericity, failed by de Sitter), Galloway–Solis [43, Thms 1.2 & 4.1] (global hyperbolicity, asymptotically de Sitter ends and a boundary-to-boundary line; identifying an **open subset** of de Sitter containing a Cauchy surface under positive-$\Lambda$ vacuum or matter satisfying A–D), and Folkestad–Hernández-Cuenca [44, Thms 1–2] (starting with zero null curvature and bounded $C^2$ $\log(\cos\eta/v)$ and geometric null convergence), Theorem 4 begins from the fourth-order residual sign $N \ge 0$ without assuming geometric null convergence ($N = 26 > 0$ with $Y = 1 > 0$ occurs locally near $\eta=0$ for $\alpha=-1,\beta=2,v=1-\eta^2+\eta^4$, whose global extension on $\mathbb R$ has $R \sim +6\eta^8 \to +\infty$, $F \to -\infty$, $f \to +\infty$, and $N(1) = -1582 < 0$).

---

## 5. Counterexamples at the rigidity boundary

The rigidity theorems of §4 leave open two complementary FRW regimes: closed FRW with physical Euler sign $\beta > 0$, $\alpha < 0$, and $F > 0$ where $C_\star\Xi$ exceeds $3$ (Theorem 5); and open FRW with unphysical Euler sign $\beta < 0$, $\alpha < 0$ (Theorem 6). We establish exact counterexamples in both regimes, separating formally certified intervals from computer-assisted/analytical extensions and distinguishing open hemisphere charts from full-sphere extensions.

### 5.1. Physical-$\beta > 0$ closed-FRW positive-coupling bounces, calibration crossing, and large-ratio tail (A03, A03f, A03i)

**Theorem 5 (closed-FRW positive-coupling counterexamples).** *Let $\alpha < 0$ and $\varrho = \beta/\lvert\alpha\rvert > 0$.*

1. *(Certified closed-FRW range $7 \le \varrho \le 28$) `[Lean: 4D chart]` (`anec-effective-coupling-wide` for $[10,28]$; `anec-effective-coupling-wide2` clauses 1–3 for $[7,10]$).* *For every $\alpha < 0$ and $7\lvert\alpha\rvert \le \beta \le 28\lvert\alpha\rvert$,*
   $$
   \neg\mathcal P\bigl(\mathcal T_W(\alpha,\beta),\,\mathcal A_+\bigr), \qquad
   \neg\mathcal P\bigl(\mathcal T_W(\alpha,\beta),\,\mathcal A_F\bigr), \qquad
   \neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_F\bigr).
   \tag{32}
   $$
   *At each pair $(\alpha,\beta)$, the proof uses a common closed-FRW **open-hemisphere** construction for the three separately quantified negations, with residual WEC ($\rho \ge 0, N \ge 0$), pointwise $\mathcal A_+=\mathcal A_F\wedge (f>0)$ (the exposed predicate; $f>F$ additionally follows from $X>0$, $\beta>0$), conformal lifetime $L < \pi$, and a two-sided complete achronal great-circle null geodesic with finite strictly negative total average $\mathcal I < 0$. (Analytically—and via internal Bernstein lemmas on the Table 5 witness polynomials, outside the `Challenge.lean` target predicate—these witnesses also satisfy the explicit uniform floor $F \ge 1/500 > 0$ and tighter row enclosures below.)*
2. *(Large-ratio tail $\varrho \ge 16573167/592000 \approx 27.9952$, A03i) `[Computer-assisted / Analytical]`.* *An explicit one-parameter rational profile family parameterized by $0 < A \le 37/2000$ covers all $\varrho \ge 16573167/592000$ (joining Part 1 to cover all $\varrho \ge 7$) with residual WEC and DEC (`1110`), $f > F > 0$, $L < \pi$, and $\mathcal I < 0$, **without** a uniform positive floor on $F$ as $\varrho \to \infty$ ($F_\infty = A(9/5 + 57A/4) \to 0$). The evidence is the exact rational Bernstein checks specified below plus an analytical height/homothety bridge, **not** by the Lean roots of Part 1.*
3. *(Fixed-profile obstruction, A03i.1) `[Analytical]`.* *No fixed short-height profile (and hence no finite list of profiles) can cover $\varrho \to \infty$ with $F \ge 0$, $N \ge 0$, and $\mathcal I < 0$; varying profiles as in Part 2 are mathematically necessary.*

*Construction for Part 1 (five rows across two Lean chart projects).* Put $\varrho = \beta/\lvert\alpha\rvert \in [7,28]$ and select the row $[\varrho_0,\varrho_1]$ of Table 5. Define $q(x) = 1000 + \sum_{j=1}^{d_q} q_j x^j$ ($d_q = 5$ on $[10,28]$, $d_q = 7$ on $[7,10]$), $u_i = s_i/10^5$, $(A_i, B_i) = (-u_i, \varrho_i u_i)$, interpolation weight $\tau_{\rm int} = u_0(\varrho-\varrho_0)/[u_0(\varrho-\varrho_0)+u_1(\varrho_1-\varrho)] \in [0,1]$, and rate $\sigma_0 > 0$ by $\sigma_0^2 = [(1-\tau_{\rm int})u_0 + \tau_{\rm int} u_1]/\lvert\alpha\rvert$, so that

$$
(-u_*, b_*) := (\alpha\sigma_0^2, \beta\sigma_0^2) = (1-\tau_{\rm int})(A_0,B_0) + \tau_{\rm int}(A_1,B_1).
\tag{33}
$$

With $T_0 = \tanh(\sigma_0 t)$ and $x = T_0^2$, set

$$
a(t) = \frac{K}{\sigma_0}\,\frac{\cosh(\sigma_0 t)}{q(x)}.
\tag{34}
$$

Across all five rows, $100 \le q(x) \le 1001$ on $x\in[0,1]$ ($180 \le q \le 1000$ on $[10,28]$), so $a$ is smooth, strictly positive, and $a \ge K\cosh(\sigma_0 t)/(1001\sigma_0) \to \infty$ as $\lvert t\rvert\to\infty$. Substituting $T_0 = \sin z_{\rm sc}$ evaluates the exact conformal lifetime

$$
L = \int_{\mathbb R} \frac{dt}{a(t)} = \frac{\pi}{K}\sum_{j=0}^{d_q} q_j \frac{\binom{2j}{j}}{4^j} < \pi \qquad (q_0 = 1000).
\tag{35}
$$

**Table 5.** Supplied rational witness data for Theorem 5 Part 1 across the original three rows (`anec-effective-coupling-wide`, degree 5, 876 Bernstein inequalities) and the two widening rows (`anec-effective-coupling-wide2`, degree 7).

| Row $[\varrho_0, \varrho_1]$ | Lean project | $K$ | $(q_1,\ldots,q_{d_q})$ | $(s_0, s_1)$ | $L/\pi$ |
| --- | --- | --: | --- | --- | --- |
| $[10, 14]$ | `wide` | 680 | $(-820, 485, -446, 289, -129)$ | $(2631, 1813)$ | $174023/174080$ |
| $[14, 20]$ | `wide` | 760 | $(-558, 223, -195, 109, -57)$ | $(2229, 1517)$ | $194423/194560$ |
| $[20, 28]$ | `wide` | 821 | $(-388, 101, -88, 38, -24)$ | $(1759, 1238)$ | $52535/52544$ |
| $[7, 17/2]$ | `wide2` | 616 | $(-1080, 868, -980, 1035, -1008, 669, -235)$ | $(3282, 2609)$ | $1261335/1261568$ |
| $[17/2, 10]$ | `wide2` | 615 | $(-1069, 817, -890, 898, -850, 550, -194)$ | $(2674, 2212)$ | $628277/629760$ |

Clearing denominators by $Q = q(x)$ reduces Lemma 1 to univariate rational polynomials $P_F, P_\rho, P_N$ in $x = T_0^2$ satisfying $F = P_F/Q^2$, $\rho = \sigma_0^2 P_\rho/Q^4$, and $N = \sigma_0^2(1-x)P_N/Q^4$. Exact rational Bernstein subdivisions at each paired endpoint (876 inequalities on `[10,28]`; 27 split modules on `[7,10]`), transferred affinely in $(-u_*, b_*)$, certify $\rho \ge 0$, $N \ge 0$, and pointwise $\mathcal A_+$ (`[Lean: 4D chart]`; the comparison $f>F$ uses $2\beta X>0$), while the quantitative uniform floor $F \ge 1/500 > 0$ (and tighter enclosures below) follows `[Analytical]` from the witness polynomials. Because $L < \pi$, the great circle of Table 4 stays inside the open hemisphere $\Upsilon_4 > 0$, is two-sided complete and achronal (even in the full $\mathbb R\times S^3$ extension), and with $v(\eta) = 1/a$ vanishing at $\pm L/2$ gives

$$
\mathcal I = -2\int_{-L/2}^{L/2} Y\,d\eta = 2\int_{-L/2}^{L/2}(v^2 - u^2)\,d\eta = -2\int_{-L/2}^{L/2} W_{\rm cl}^2\,d\eta < 0,
\tag{36}
$$

since $(v'+vT_\eta)^2 = (v')^2 - v^2 + (v^2 T_\eta)'$ with bounded $T_\eta$ on $[-L/2,L/2]$ and $v = h\cos\eta$ cannot vanish at interior ends $\pm L/2$. (Meanwhile $\int N\,d\eta = -2\int FY\,d\eta \ge 0$ forces $Y$ to change sign.)

*Construction for Part 2 (A03i) `[Computer-assisted / Analytical]`.* In end units ($\sigma_0 = 1$), take $0 < A \le 37/2000$ and set

$$
\alpha = -A, \qquad \beta = \frac{1}{2}\Bigl(1 + \frac{11}{5}A - \frac{57}{4}A^2\Bigr),
\qquad a(t) = \frac{\cosh t}{q_A(x)}, \qquad q_A(x) = 1 + A P_{A,0}(x) + A^2 P_{A,1}(x),
\tag{37}
$$

with ascending exact rational coefficients $2000 P_{A,0} = (-7400, 16180, -2174, -1880, 389)$ and $100 P_{A,1} = (-415, 668, 5020, -2246, -4027)$. Dotting with the arcsine weights $\binom{2j}{j}/4^j = (128, 64, 48, 40, 35)/128$ yields exact means $-77617/256000$ and $-193/12800$, both strictly negative, so $L < \pi$ for every $A \in (0, 37/2000]$. The ratio $\varrho(A) = \beta/A$ decreases strictly to $\varrho(37/2000) = 16573167/592000 \approx 27.9952 < 28$, overlapping Table 5. Independent exact 2D rational Bernstein checks on $(A, x) \in [0, 37/2000]\times[0,1]$ verify strictly positive cleared numerators for $q_A$, $F/A$, $f$, $\rho$, $N/[A^2(1-x)]$ (after factor removal), and **residual DEC** $2P_\rho - (1-x)P_N$ (single box, min Bernstein coefficient $> 2.168$). At the ends ($x \to 1$, $X \to 1$, $Y \to 0$, $U \to 2$), $N \to 0$ and $\rho \to 3(1-\beta) = \frac32(1 - \frac{11}{5}A + \frac{57}{4}A^2)$, giving $\lim_{x\to 1}(\rho + 3p) = -2\rho_\infty \le -46280499/16000000 \approx -2.8925 < 0$ (refuting SEC, so A03i has global residual **`1110`**) and

$$
F_\infty(A) = 1 + 4A - 2\beta = A\Bigl(\frac{9}{5} + \frac{57}{4}A\Bigr) \;\longrightarrow\; 0 \qquad \text{as } A \downarrow 0 \ (\varrho \to \infty),
\tag{38}
$$

so A03i provides **no uniform positive floor** on $F$ across $\varrho \to \infty$ (and does not yield strict $F > 0$ at $A = 0$). Combining (37) with the closed-height and homothety bridge gives residual-WEC+DEC (`1110`), $f > F > 0$ closed-FRW counterexamples for all $\varrho \ge 7$ (the analytical static transfer in Appendix A is NEC-only and non-GH).

**Reproduction and provenance.** The [first calculation](frw-anec-classification.review.md) and [second calculation](frw-anec-classification.review2.md) (reports on v2, manuscript 57a6261f, report SHA-256 prefixes 7864bc22 and b183f4e8) checked the A03i signs, not the original search. For the refined comparison use [R12 v8 §4.4](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L358-L400) and [§6.1](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L502-L547). In (37) use the same clearing as after (35) with $K=1$, $q=q_A$. Form $P_F=q_A^2F$, $P_\rho=q_A^4\rho$, $P_N=q_A^4N/(1-x)$ from (8)–(9). Cancel all exact factors **before** testing endpoints. Apply the Bernstein conversion after (21) first in $2000A/37$, then in $x$. The positive tests $q_A,P_F/A,P_\rho,P_\rho-(1-x)P_N$ have respective bidegrees $(2,4),(9,17),(18,34),(18,34)$ and need no splits. For $P_N/A^2$ of bidegree $(16,33)$ take 16 equal $x$ cells. In particular $N<\rho$ at finite time. These checks recover final polynomial signs, not a certificate of optimal search or a new proof replay.

In fact (38) is the **infimum for each member**, not just an upper bound ([R12 v8 §6.1, sharp floor](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L502-L547)). Divide $(P_F-F_\infty q_A^2)$ exactly by $A(1-x)$; apply the same unsplit transform of bidegree $(9,16)$. The least of the 170 controls, at $(9,16)$, is $4960602824518294153646926749/3276800000000000000000000000>3/2$. Thus $F>F_\infty$ at finite times and $\varrho\inf F\to9/10$.

Consequently the **inclusive** upper ratio for the $1/500$ floor on this varying family is $\varrho_F=2+499/(1000A_F^*)$, where $A_F^*>0$ solves $9A_F^*/5+57(A_F^*)^2/4=1/500$. The floor increases in $A$ while the ratio decreases. Substituting $499/[1000(\varrho-2)]$ into the increasing polynomial gives opposite signs relative to target at $455.016,455.017$, respectively positive and negative. Thus $455.016<\varrho_F<455.017$. Together with Table 5 this proves the fixed floor throughout $[7,\varrho_F]$, for both the round W and static N constructions. Beyond it only **this recipe's** fixed floor is lost.

*Proof of Part 3 (A03i.1) `[Analytical]`.* Suppose a fixed short-height profile ($L < \pi$, $\mathcal I < 0$) admitted a sequence $(\alpha_n, \beta_n)$ with $\alpha_n < 0$, $\beta_n > 0$, $\beta_n/\lvert\alpha_n\rvert \to \infty$, $F_n \ge 0$, and $N_n \ge 0$. If $\beta_n$ had a bounded subsequence, passing to a limit gives $\alpha = 0$, $\beta \ge 0$ with $F \ge 0$ and $N = -2YF \ge 0$; on the nonempty open set $\{Y > 0\}$ (forced by $\mathcal I < 0$), this requires $F = 1 - 2\beta X \equiv 0$, hence $\beta > 0$, $X$ constant, $0 = \dot X = 2HY$, so $H \equiv 0$ and $Y = -1/a^2 < 0$, contradiction. If instead $\beta_n \to +\infty$, dividing $F_n \ge 0$ at any fixed time by $\beta_n$ yields the limit $-2X < 0$, again impossible. $\square$

**Quantitative separation from Theorem 4, nonperturbative diagnostics, and full-sphere extension `[Analytical]`.** Integrating Theorem 4's identity (29) over $[-L/2, L/2]$—where bounded $T_\eta,H,Y,\dot Y$ and decaying $v$ force $B \to 0$ at both ends—shows exactly how positive $F$ evades closed rigidity:

$$
\sup C_\star\Xi \;\ge\; \frac{\int C_\star\Xi\,W_{\rm cl}^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
= 3 + \frac{\tfrac32\int N\,d\eta + 6\lvert\alpha\rvert\int Y^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
\;\ge\; 3 + \frac{3\lvert\alpha\rvert\,\lvert\mathcal I\rvert}{L} > 3,
\tag{39}
$$

using Cauchy–Schwarz and $\int Y\,d\eta = \int W_{\rm cl}^2\,d\eta = \lvert\mathcal I\rvert/2$. At the even center $t = 0$ ($u = T_\eta = 0$), exact evaluation gives $C_\star\Xi(0) = 12(b_* - 2u_*)(1000/K)^2$: across the three original rows $[10,28]$ this exceeds **$27/5$** uniformly (minima of $b_*-2u_*$ are $0.21048, 0.26748, 0.31662$), while across the two widening rows $[7,10]$ it exceeds **$5$** uniformly (minima $0.16410, 0.17381$; not the same $27/5$ constant). Furthermore, exact eight-subinterval rational Bernstein enclosures at all ten paired endpoints of Table 5 supply the following finite-row energy and scale comparisons; sampled extrema are identified separately:

1. *Residual DEC and density floor:* $\rho/\sigma_0^2 \ge 19/10$ and $2\rho - N \ge 3\sigma_0^2 > 0$, proving **closed residual DEC** ($\rho \ge \lvert p\rvert$) everywhere (while residual SEC fails as $\lvert t\rvert\to\infty$ since $N \to 0$ and $\rho \to 3\sigma_0^2(1-b_*) > 0$). Note that $F \ge 1/2$ fails throughout Table 5.
2. *Deeply nonperturbative scales and active-scale ($D_{\max}^{1/2}$) variation diagnostics:*
   - On $[10,28]$ the finite-row comparison gives $0.0065\le\inf F<0.04$, $1.06<\sup 2\beta X\le1.20$, $\sup|\alpha R|\le0.77$. On $[7,10]$ the corresponding ranges are $[0.01,0.09)$, $(1.22,1.30]$, $\le1.20$. A weaker general estimate is $\max(|3\beta(X+Y)|,|\beta(3X+Y)|)\ge3\beta X/2$. In fact the rows exceed $3/2$ by the stronger tests below.
   - Reproduce the finite-row bounds by $H/\sigma_0=T_0(1-2(1-x)q'/q)$, $X/\sigma_0^2=(H/\sigma_0)^2+(1-x)q^2/K^2$, $Y/\sigma_0^2=(1-x)[\partial_{T_0}(H/\sigma_0)-q^2/K^2]$. At each coefficient endpoint check the two-sided polynomial inequalities after clearing positive denominators; for the amplitude lower test evaluate $3b_* (X+Y)/\sigma_0^2$ at $x=0$ **only using the normal eigenvalue**. With $q_1=q'(0)$ its value is $3b_*(1-2q_1/1000)$. For 615 right and 821 left this gives $2.0823768,1.8743904$; the tangential products $1.86380,1.66865$ (rounded) would not establish the respective lower bounds. Upper bounds interpolate affinely before maximizing. The additional [R12 v8 §4.5 bounds](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L401-L439) enclose $(A_{\rm amp},D_1,D_2)$ on the two respective bands in $(1.8,2.1]\times(1.29,1.40]\times(3.86,4.28]$ and $(2,2.3]\times(1.24,1.33]\times(3.76,4.15]$. To distinguish these rational comparisons from sampled peaks put $\bar Y=Y/\sigma_0^2$, $Y_j=q^{2+j}[(1-T_0^2)\partial_{T_0}]^j\bar Y$. Check $|\bar Y|\le\bar Y(0)$ and the amplitude endpoints as above, then test the upper bounds $d_1,d_2$ via $d_1^2\bar Y(0)^2q^6-b_*Y_1^2$ and $d_2\bar Y(0)q^4\pm b_*Y_2$ on eight equal $x$ cells. For the lower tests use $T_0=13/50,0$ respectively. These tests are affine in $b_*$ and disprove slowness separately from amplitude.
   - **Continuous varying-family bounds** `[Computer-assisted / Analytical]`. In (37), for every $0<A\le37/2000$,
     $$3/2<3\beta\le A_{\rm amp}<1.601,\qquad 2.135<D_1<2.156,\qquad 5.8698<D_2<6.1713.$$
     Thus each active test fails even as $D_j^{(\alpha)}=(A/\beta)^{j/2}D_j\to0$. The following exact rational tests include the parameter face $A=0$ **after** cancellation; at the undeformed geometry itself $Y\equiv0$, so the limiting ratios are not its ratios.

     Use $q=q_A$, $J_q=q-2(1-x)q'$ with primes in $x$. Define
     $$\begin{aligned}
     \mathcal X&=xJ_q^2+(1-x)q^4=q^2X,\\
     \mathcal Y_0&=(1-x)[J_q q+2x(J_q'q-J_q q')-q^4]/A=q^2Y/A,\\
     \mathcal Y_1&=2(1-x)(q\mathcal Y_0'-2q'\mathcal Y_0),\\
     \mathcal Y_2&=(1-x)[q\mathcal Y_1+2x(q\mathcal Y_1'-3q'\mathcal Y_1)],\qquad
     \mathcal U=2\mathcal X+A\mathcal Y_0 .
     \end{aligned}$$
     Then $\dot Y/A=T_0\mathcal Y_1/q^3$ and $\ddot Y/A=\mathcal Y_2/q^4$. Put $(q_\circ,v_\circ^{\rm tail},w_\circ^{\rm tail})=(q,-\mathcal Y_0,\mathcal Y_2)|_{x=0}$. All three have positive parameter controls. For reproducibility use the two-variable Bernstein rule in the reproduction paragraph following (38), at actual polynomial degrees, with no subdivision unless stated. For $\|\!Y\!\|_\infty$ test $v_\circ^{\rm tail}q^2\pm q_\circ^2\mathcal Y_0$; for $\|\ddot Y\|_\infty$ test $w_\circ^{\rm tail}q^4\pm q_\circ^4\mathcal Y_2$. Divide out $x$ in the vanishing cases (plus, minus respectively). All remaining controls are positive, so both maxima are central. Thus
     $$D_2=\frac{\beta w_\circ^{\rm tail}}{q_\circ^2 v_\circ^{\rm tail}},\qquad
     \mathcal G_d=d^2(v_\circ^{\rm tail})^2q^6-\beta x\mathcal Y_1^2 q_\circ^4.$$
     The two cleared $D_2$ gaps have positive degree-13 controls. For $D_1$, $-\mathcal G_{2.135}$ at $x=.137$ has positive controls, while $\mathcal G_{2.156}$ of bidegree $(28,43)$ on 32 equal $x$ cells has least control $>.0098$. For amplitude test $1.601q^2$ plus and minus each of $3\beta(\mathcal X+A\mathcal Y_0),\beta(3\mathcal X+A\mathcal Y_0),6A\mathcal U$; all controls are positive using 16 equal $x$ cells for the normal upper bound and no split otherwise. The ends give $3\beta$; at $A=37/2000,x=.67$ the normal product exceeds $1.6007$.

     Continuity on the closed rectangle and $v_\circ^{\rm tail}(0)=439/50$ give $A_{\rm amp}\to3/2$, $D_2\to13546/2195$ and $2.13581<\lim D_1<2.13582$. For the last comparison set $A=0$ in $\mathcal G_d$: the lower threshold fails at $x=.13467$ and the upper passes by degree-11 controls on 512 equal cells. These are bounds on global norms, not values on a time grid.
3. *Hemisphere chart vs. full-sphere extension:* We never extend from the certified open hemisphere $\Upsilon_4 > 0$ by notation. In the certified hemisphere chart, off-axis geodesics aimed outward hit the omitted equator in arbitrarily short finite affine parameter, and causal diamonds near the equator are noncompact (so the chart itself is neither complete nor globally hyperbolic). Analytically, passing to the natural full-sphere manifold $\mathbb R\times S^3$ preserves all local tensor signs by $SO(4)$ isotropy, supplies compact Cauchy slices (hence global hyperbolicity), yields completeness of **all** causal and spacelike geodesics (by conserved spatial momentum $J = a^2\lvert d\mathbf p/ds_a\rvert_\gamma$ and $\inf a > 0$), preserves achronality of the designated great circle (every segment has conformal separation $< L < \pi$, equal to full round distance, barring timelike shortcuts), and implies smooth and $C^0$-inextendibility [48, Theorem 1] of the full-sphere spacetime (not of the hemisphere subchart).
4. **Radiation transfer at fixed geometry.** Adding a conserved radiation density $C_r/a^4$ to the model term subtracts $4C_r/(3a^4)$ from $N$. This changes the split in (1), not the metric. For (34) the exact residual-NEC tolerance is
   $$C_{r,\max}=\tfrac34\inf a^4N,\qquad C_{r,\max}\sigma_0^2=\min_{0\le x<1}\frac{3K^4P_N(x)}{4(1-x)q(x)^8}.$$
   The positive numerator at 1 makes the minimum finite and attained away from that end; divide by $b_*$ for $C_{r,\max}/\beta$. The following rational comparison is outside the chart roots. In Table 5 order the **floors in parts per million** of the left/right relative tolerances are $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$. Thus endpoint enclosures are $[0.36\%,0.853\%]$ and $[0.000804,0.002854]$ in the absolute dimensionless normalization. A $0.39\%$ relative transfer fails on the $K=616$ row, but $0.4\%$ is tolerated throughout each other row. It is false that every profile fails below $0.4\%$.

   **Reproduction of the bounds** `[Computer-assisted / Analytical]`. For a lower threshold $j$ check positivity of $3\cdot10^6K^4 P_N-4j b_*(1-x)q^8$ on dyadic cells of depth 7. On each substitute $x=(i+y)/2^7$ and for monomial coefficients $a_m$ of degree $n$ test all $\sum_{m\le k}a_m\binom{k}{m}/\binom{n}{m}>0$. For the upper threshold $j+1$ use $x=0$ except at the left endpoints of rows 2 and 3, where use $117/1024$ and $83/1024$. At a fixed $x$ the relative value interpolates affinely in $w=\tau_{\rm int} B_1/b_*$; its minimum need not peak at a coefficient endpoint. On row 2 $w=7381/10000$ passes 8875. For 8876 the test at zero decreases with $w$ and that at $2113/20000$ increases; their necessary half-intervals do not overlap. Other rows are bounded above by testing both endpoints at zero except row 3 at $83/1024$. Thus the **maximum over these five interpolations only** lies strictly between $0.8875\%$ and $0.8876\%$. For absolute bounds replace $10^6$ by $10^9$ and $b_*$ by 1; use 804467 below (depth 3), 2853625 above at $0,2113/20000,203331/2500000,0,0$ respectively, with ordinary affine interpolation. These comparisons concern NEC, not preservation of DEC or a state prescription.

   **Sharp scaled lower tolerance on (37)** `[Computer-assisted / Analytical]`. In end units put $\mathcal R_c=3P_N/A^2-4c(1-x)q_A^8$. The minimum of $3(P_N/A^2)/[4(1-x)q_A^8]$ is $C_{r,\max}/A^2$. Denote its continuous limiting value by $c_{\rm lim}$: the cleared numerator stays positive at $(A,x)=(0,1)$, so minimizers stay away from 1 and the limit is the minimum with $A=0$. In fact
   $$.164904282<c_{\rm lim}<.164904283,\qquad
   c_{\rm lim}< C_{r,\max}/A^2<.6 \quad(0<A\le37/2000).$$
   At $A=0$ the degree-nine $\mathcal R_{.164904282}$ passes the positive test to dyadic depth 18 (stop on any positive cell), and $\mathcal R_{.164904283}<0$ at $1618989/12500000$. For the full rectangle split $A$ into four equal closed cells. Expand $\mathcal R_{.165}$ at bidegree $(16,33)$, with 16 equal $x$ cells. **Omit only** parameter index 0 on the first parameter cell; every other control exceeds $.0194$. Replacing $.165$ by $c_{\rm lim}$ increases or preserves those controls, since $(1-x)q_A^8$ has nonnegative controls by products. The omitted parameter coefficient as a **function of $x$** is now $\mathcal R_{c_{\rm lim}}(0,x)\ge0$ by definition. Some strictly positive parameter weight remains for every $A>0$, proving the strict lower bound and its sharpness in the limit. For the upper bound take $x=.16,.16,.40,.435$ on the four successive parameter cells: the degree-16 controls of $-\mathcal R_{.6}$ there all exceed $.12$. This is a residual NEC tolerance only. Any fixed positive transfer eventually fails.

   **Not a change of renormalization convention.** On the Einstein static universe $X=a^{-2},Y=-X$, (9) gives $T^Q_{tt}=3(\alpha+\beta)/a^4$. In units $\ell_{\rm P}^2/(360\pi a^4)$ (42) gives $(6,51/2,132)$ per scalar, Majorana and vector at $-18$. The local vector entry is $222$ at $+12$. Holding the **old reference** 132 fixed would leave $-90$ per vector, i.e. $-n_v\ell_{\rm P}^2/(4\pi)$ in $a^4$ times the density. That subtraction mixes prescriptions: changing the renormalized tensor and its local reference consistently shifts both by the same amount, leaving the excitation unchanged. It is not an inferred Casimir radiation bath, a reason to tune the action, or an NEC transfer comparable to the percent bounds. See §6.1.

   **Energy versus scalar at contact.** For nonnegative transfer on these rows $N<\rho$ before transfer, and the pressure becomes more negative. Thus residual DEC holds precisely while NEC does; SEC still fails at the ends. At equality $\sqrt{N-4C_r/(3a^4)}$ need not give a smooth monotone field. The [scalar contact test](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L669-L736) distinguishes a simple zero in $x$ at the waist (choose odd velocity; the even field is locally invertible in $t^2$) from an off-center contact, which also requires compatibility of the potential on the two branches. No general scalar realization at the closed energy threshold is asserted.

   **Conditional closed scalar prescription.** Work on the full round conformal strip, not a separately quantized hemisphere. For a real massless conformal scalar the Einstein cylinder ground state has frequencies $j+1$ on the unit sphere [53, (21)–(24), Thm 3.1 (32)–(33); $m^2+R/6=1$ there]. Use the restricted conformal modes $e^{-i(j+1)\eta}/\sqrt{2(j+1)}$ and one inverse scale per field insertion. Kontou and Meda [54, (67), (69a), (79), Prop. 3.1 (92)–(97), (119)–(121)] require a closed $C^4$ scale and sufficiently regular homogeneous isotropic state. Their $I=-H^{(1)}$, third tensor as in (1), and reference $C_\omega=0$ give per field, before gravitational rescaling,
   $$-H^{(3)}/(2880\pi^2)-(6\alpha_{\rm KM}+1/(2880\pi^2))H^{(1)}/6.$$
   The static reference already includes $(1/(480\pi^2)+18\alpha_{\rm KM})/a^4$. For $n_s$ copies and $\beta=n_sG_{\rm N}/(360\pi)$ choose $\alpha_{\rm KM}=-(1+1/\varrho)/(17280\pi^2)$ per field, **or** keep it zero and put $\kappa=n_s(1+1/\varrho)/(34560\pi^2)$ on gravity to obtain the same net box term. Not both. Only the first allocation assigns all of (1)'s local term to the field.

   One number quantum in the normalized constant harmonic of one copy adds $\cos(\eta-\eta')/(2\pi^2)$ to the cylinder two-point function: frequency one, spatial volume $2\pi^2$. The kinetic and oscillator pieces contribute equally, giving density increment $1/(2\pi^2 a^4)$, hence $C_r=4G_{\rm N}/\pi$, $C_r/\beta=1440/n_s$. Mixtures can have smaller expectations. For this particular increment the [refined row 760 tests](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L669-L736) give maximum ppm in $(8875.34147136,8875.34147138)$ and first feasible integer $162248$. At that count the energy interval in right-end fraction $w$ is closed, containing $[.738036404,.738143418]$ and contained in $(.738036403,.738143419)$. The off-center left contact fails the third-derivative condition above; the right contact permits the waist turn. This changes the required residual potential, not just a label on one scalar solution. For any transfer through the DEC ceiling the total and shifted model have 0000 by the null test; above it the residual has 0000 and the shifted model is unclassified here. No Maxwell state, stability or general count bound follows.

   **Reduced-orbit control.** Jalalzadeh [55, (4.1)–(4.5), (4.15) and following paragraph] instead includes ground energy $1/(240a)$ in a reduced model. Write $d_J=G_{\rm N}/(180\pi)$, $y_J=d_J/a^4$, $h_J=1/L_{\rm dS}$, $0<4d_Jh_J^2<1$. The outer branch $2h_J^2a^2=1+\sqrt{1-4d_Jh_J^2}\cosh(2h_Jt)$ has $X=h_J^2+y_J,Y=-2y_J$. It is complete by the scale floor on full slices, GH and inextendible by [48], but smaller than the de Sitter scale, hence conformal duration **above** $\pi$ and no full null line. Equation (9) gives local density $3\beta h_J^4+6(\beta+2\alpha)h_J^2y_J+3\beta y_J^2$; the last term cannot be canceled on this varying orbit by a constant and radiation for $\beta\ne0$. At $\alpha=\beta=d_J/2$, $w_J=y_J/h_J^2<1$, $\lambda_J=\beta h_J^2<1/8$, all three tensors have 1110: $N_Q=8\beta y_J(3h_J^2+y_J)<4y_J$, and the model and residual dominant gaps are $\beta h_J^4(6+12w_J-2w_J^2)$ and $h_J^2[6(1-\lambda_J)+2(1-6\lambda_J)w_J+2\lambda_J w_J^2]$; positive vacuum tails defeat SEC. Here $A_{\rm amp}=12\lambda_J$, $\inf F=1-\lambda_J(6+2\max w_J)$, $D_1\le4\sqrt{\lambda_J},D_2\le20\lambda_J$ by $\dot y_J=-4Hy_J$, $|H|\le h_J,|\dot H|\le h_J^2$. Thus $\lambda_J=10^{-8}$ passes both cuts without furnishing a line counterexample.

### 5.2. Unphysical-$\beta < 0$ open-FRW vacuum-plus-$\Lambda$ bounces (A04)

For the remaining quadrant $\alpha < 0$, $\beta < 0$, we record the global fourth-order ODE bounce with pure cosmological-constant residual $D = -\Lambda g$. **Physical caveat:** Because $\beta < 0$ violates unitary conformal-field positivity ($a_4 > 0$ [9, 10]) and cannot be shifted by any $R^2$ counterterm or traceless state contribution, Theorem 6 belongs strictly to the unphysical mathematical branch of (1).

**Theorem 6 (open cosmological-residual chart negations)** `[Lean: 4D chart]` (`anec-m2gh-u3-all`, Challenge 279–282). *For every $\alpha<0,\beta<0$, $\neg\mathcal P(\mathcal T_j(\alpha,\beta),\mathcal A_{\rm gh})$ holds for each $j\in\{\Lambda,W,N\}$.* The cosmological law quantifies over $\Lambda\ge0$; the root neither fixes its value nor exposes a scale factor, equality for the integral, all-geodesic completeness or asymptotics.

**Witness and interpretation** `[Analytical]`. For every $\alpha < 0$ and $\beta < 0$, set $\sigma = \sqrt{-\alpha}$, $r_{\rm op} = \beta/\alpha > 0$, and tuned $\Lambda = 3r_{\rm op}/\sigma^2 = -3\beta/\alpha^2 > 0$. There exists a smooth positive scale factor $a$ on $\mathbb R$ such that the horospheric open-FRW metric $g = -dt^2 + a(t)^2(dx_{\rm hyp}^2 + e^{2x_{\rm hyp}}(dy^2+dz^2))$ solves $G = -\Lambda g + T^Q[\alpha,\beta;g]$ globally, has Cauchy coordinate time ($\mathcal A_{\rm gh}$), and admits a two-sided complete achronal null geodesic with finite strictly negative total integral

$$
\mathcal I = -2\int_{\mathbb R} \frac{H^2 + a^{-2}}{a}\,dt < 0.
$$

Indeed $\int\dot H\,dt/a=[H/a]+\int H^2\,dt/a$; the endpoint term vanishes by the bounds below. This is an integral identity, not a pointwise replacement of $Y$ by $H^2+a^{-2}$.

*Proof outline.* In dimensionless time $\tau_s = t/\sigma$, put $a = \sigma e^{\ell_s}$, $h_s = \ell_s'$, $p_s = h_s'$, $q_s = p_s'$, $U_s = e^{-2\ell_s}$, $D_s = h_s^2 - U_s$, and $E_s = p_s + U_s$. Lemma 1 with $k = -1$ gives $\sigma^2\rho/3 = L_{\rm ode}$ and $-\sigma^2 N/2 = q_s' - \mathcal F_{\rm ode}$, where

$$
\begin{aligned}
L_{\rm ode} &= D_s + r_{\rm op} D_s^2 + U_s^2 + 2U_s h_s^2 + 6h_s^2 p_s + 2h_s q_s - p_s^2, \\
\mathcal F_{\rm ode} &= -(1 + 2r_{\rm op} D_s)E_s - 3h_s q_s - 6p_s^2 - 2p_s U_s + 2h_s^2 U_s + 2U_s^2.
\end{aligned}
\tag{40}
$$

Solving the autonomous system $(h_s,p_s,q_s,\ell_s)' = (p_s,q_s,\mathcal F_{\rm ode},h_s)$ from $(0,0,0,0)$ propagates the constraint $L_{\rm ode}' = 2h_s(q_s' - \mathcal F_{\rm ode}) = 0$ without dividing by $h_s$, fixing $L_{\rm ode} \equiv r_{\rm op}$ (hence $\rho \equiv \Lambda$, $N \equiv 0$). Near $\tau_s = 0$, $h_s'''(0) = 2r_{\rm op} + 1 > 0$. Introducing $V_{\rm ode} = 2q_s + 6h_s p_s + (2 - 2(r_{\rm op}-1)U_s)h_s + \tfrac43 r_{\rm op} h_s^3$ and $C_{\rm op} = \frac16(r_{\rm op}-1)^2 + 4(r_{\rm op}+1)$ gives

$$
h_s V_{\rm ode} = p_s^2 + (1 - U_s)\bigl(r_{\rm op} + (r_{\rm op}+1)U_s\bigr) + h_s^2 + \tfrac{r_{\rm op}}{3}h_s^4,
\qquad
V_{\rm ode}' = C_{\rm op} U_s^2 - 2U_s - \tfrac16\bigl((r_{\rm op}-1)U_s - 6p_s\bigr)^2 \le C_{\rm op}.
\tag{41}
$$

Positivity of the right side of the first identity whenever $0 < U_s < 1$ prevents $h_s$ from returning to zero, while $V_{\rm ode} \le C_{\rm op} \tau_s$ yields explicit finite-time sup-norm bounds on $(h_s,p_s,q_s,\ell_s)$ that permit global continuation by clamped Picard iteration and reflection symmetry. On $[1,\infty)$, $h_s V_{\rm ode} \ge m_0 := r_{\rm op}(1 - U_s(1)) > 0$ gives $(\log V_{\rm ode})' \le -(C_{\rm op}/(2m_0))U_s'$, bounding $V_{\rm ode}$ uniformly above and $h_s$ uniformly away from zero ($h_s \ge c > 0$). Thus $a(t) \ge \sigma \max\{1, e^{c(\lvert t\rvert/\sigma - 1)}\}$ with bounded $H, Y$, verifying $\mathcal A_{\rm gh}$, absolute integrability, and a complete achronal line via Table 4 and the negative integral above. $\square$

**Analytical deductions and obstructions `[Analytical]`.**

1. **Tuned quartic orbit.** Reflection and uniqueness give $a=\sigma[1+(2r_{\rm op}+1)\tau_s^4/24+O(\tau_s^6)]$. The exponential bound makes $U_s$ integrable on the future tail. Integrate the second identity of (41) with $V_{\rm ode}\ge0$: $((r_{\rm op}-1)U_s-6p_s)^2$ is integrable, hence $p_s\in L^2$. The first identity bounds $p_s,h_s$, then the definition of $V_{\rm ode}$ bounds $q_s$ and (40) bounds $q_s'$. Uniform continuity forces $p_s\to0$ (otherwise disjoint intervals give infinite squared integral); likewise $q_s\to0$ since sustained excursions would contradict $p_s\to0$. The constraint now gives $H\to\pm h_*/\sigma$, $h_*^2=(\sqrt{1+4r_{\rm op}^2}-1)/(2r_{\rm op})$. On the complete $\mathbb H^3$ slice with $a\ge\sigma$, §3.1 gives all-geodesic completeness and [48, Thm 1] gives $C^0$-inextendibility.
2. **Scales, minima and numerics.** Here $|\alpha R(0)|=6$, $f(0)=-1$, $F(0)=-1-2r_{\rm op}$ and both limits are positive. Writing $P_s=\sup|p_s|$, we have $1-2P_s-2(1+r_{\rm op})\le\min F\le-1-2r_{\rm op}$ from $F=1+2p_s+(4+2r_{\rm op})h_s^2-2(1+r_{\rm op})U_s$; similarly $-1-2P_s\le\min f\le-1$. The central $|\alpha\ddot Y/Y|=|\alpha\ddot R/R|=2r_{\rm op}+1$ is **not a determination or a comparison either way** for the global $D_2$: $E_s=\sigma^2Y=1+(2r_{\rm op}+1)\tau_s^2/2+O(\tau_s^4)$ has a local minimum. The scale test already fails on amplitude. With $m_s=\max(1,r_{\rm op})$, compute $D_j=m_s^{j/2}\|E_s^{(j)}\|_\infty/\|E_s\|_\infty$ using $E_s'=q_s-2h_sU_s$ and $E_s''=\mathcal F_{\rm ode}+(4h_s^2-2p_s)U_s$.

   **Reported samples only** ([R13 v8 §6.3](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L438-L505), not a validated integration). Fixed-step RK4 of (40) from the tuned datum, steps $1/2000,1/4000$, at $r_{\rm op}=1$ on $[0,10]$ gives sampled $\max|E_s|\simeq1.737$, ratios $(1.132,3.487)$, sampled minimum $F=-3$. At $r_{\rm op}=100$ on $[0,2]$, $f$ reaches about $-15.190$ at $\tau_s\simeq0.4485$, far below its central value. Neither resolution agreement nor a finite window proves a global extremum or a whole interval of ratios. The older $0.1,1,5$ sample is not a bound. For comparison, inserting the zeroth-order open Einstein solution into the correction yields $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2$ to first order, positive for $|\beta|\Lambda\ll1$; this reduction is not the orbit solved here.
3. **Prescribed $\Lambda>0$ and homogeneous data** (A15, outside the root). Put $d_\Lambda=\Lambda\sigma^2/3>0$ and solve $(r_{\rm op}+1)U_b^2-U_b=d_\Lambda$ for $U_b>0$. Start with $h_s=p_s=q_s=0$, $U_s=U_b$; $q_s'=2d_\Lambda+U_b>0$. In (41) replace the $(1-U_s)$ product by $(U_b-U_s)[(r_{\rm op}+1)(U_b+U_s)-1]$. The bracket is at least $d_\Lambda/U_b>0$. Once $h_s>0$, $U_s<U_b$, return to zero is impossible, $V'_{\rm ode}\le C_{\rm op}U_b^2$, and the product stays bounded below by a positive constant from any strict entry onward. As before $(\log V_{\rm ode})'\le-\mathrm{const}\,U_s'$ there, proving continuation and exponential ends (reverse for the past). At any turn $F=-r_{\rm op}U_s-d_\Lambda/U_s-(p_s-U_s)^2/U_s<0$; $f_b=1-2U_b$ need not be negative.

   On a compact central interval with $q_s'>0$ and both strict end entries, smooth dependence gives persistence of the ends on $L_{\rm ode}=d_\Lambda$ (the $U_s$ derivative there at the center is $2(r_{\rm op}+1)U_b-1>0$). For **one quadratic bounce**, displace to $h_s=q_s=0$, $p_s=\epsilon>0$, $(r_{\rm op}+1)U_s^2-U_s=d_\Lambda+\epsilon^2$. Then $p_s\ge\epsilon$ centrally; a relative neighborhood of this displaced datum retains positive slope and opposite endpoint signs. Not a neighborhood of the quartic datum: $p_s=-\epsilon$ instead gives three turns by the opposite central crossing and Rolle's theorem ($h_s'''>0$). No inhomogeneous stability follows.

4. **Any prescribed positive vacuum turn** ([open comparison §§6.3–6.5](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L438-L650)). Put $K_r=1+r_{\rm op}$. At $h_s=0$ the constraint gives $K_rU_s^2=U_s+p_s^2+d_\Lambda$. Completing the square,
   $$K_rF^2-r_{\rm op}(1+4K_rd_\Lambda)=[2K_rp_s-(2K_rU_s-1)]^2,\qquad F\le-\sqrt{4r_{\rm op}d_\Lambda+r_{\rm op}/K_r}.$$
   This is an **upper** bound at a turn, not the orbit minimum. Equality has $p_s=\sqrt{(1+4K_rd_\Lambda)/(4K_rr_{\rm op})}$ and $U_s=p_s+1/(2K_r)$, so $f=r_{\rm op}/K_r>0$. With $q_s(0)=0$ the [R13 v8 proof, §6.5 (20)–(20a)](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L543-L650) attains this turn value on a complete single bounce for **every** $r_{\rm op},d_\Lambda>0$, not for arbitrary optimizing jets. Here is the comparison used there. Set $z_a=e^{\ell_s}$, $Z_a=z_a^2$, $w_a=dz_a/d\tau_s$, $d\eta_a=d\tau_s/z_a$, $Z_b=1/U_b$, $y_T=p_s(0)/U_s(0)$. Reach $Z_b$ with $h_s>0$, hence cross to $U_s<U_b$ before applying the end proof. Initially $w_a=0$, $\partial_{\eta_a}w_a=y_T$, and
   $$\partial_{\eta_a}^2w_a=[2(r_{\rm op}-1)-Z_a+2(3-r_{\rm op})w_a^2/3]w_a+I_a,\qquad \partial_{\eta_a}I_a=2d_\Lambda Z_a^2+(1+w_a^2)Z_a,\quad I_a(0)=0.$$
   Through ratio three, reaching $w_a=1$ from below suffices by (20a). Through one the companion controls $B_a=\sigma^2U+U_b$ by comparing $B_a/\cos\tau_s$ up to $\pi/(2\sqrt{2U_b})$; $\partial_{\tau_s}^2 Z_a+2U_b Z_a=2+2B_aZ_a>2$ forces a hit unless $w_a=1$ intervenes. For $1\le r_{\rm op}\le3$, $y_T<1$, the required gain $\tfrac12\log(Z_b/Z_a(0))$ is below $2y_T/3$, supplied by integrating $y_T\sin(\sqrt3\eta_a)/\sqrt3$ over the first half-wave. For $y_T\ge1$ in this range, $\partial_{\eta_a}(I_a-Z_a)\ge0$ instead yields $(\partial_{\eta_a}w_a)^2\ge y_T^2+(2r_{\rm op}-2-Z_a(0))w_a^2+(1-r_{\rm op}/3)w_a^4>0$ up to the stop. Above three **for the optimizer**, the gain is at most $y_T\log(1+1/r_{\rm op})/4$, smaller than the cost $1/(1+\sqrt{1+6K_r})$ to reach one. Reflection supplies the other end. This analytical comparison does not change Theorem 6's tuned quartic datum.

   At a turn write $y_T=p_s/U_s$, $m_T=\max(3|y_T|,|y_T-2|)$ and $T_T=\max(6|1-y_T|,r_{\rm op}m_T)$. The joint amplitude at the turn is $U_sT_T$, and $U_s(K_r-y_T^2)>1$. For $|y_T|\ge1$ it exceeds 3. Otherwise $(K_r-y_T^2)/T_T\le(1+y_T)/6+1/m_T\le11/12$ (split at $1/2$). Thus $A_{\rm amp}>12/11$. The lower endpoint is not included; [the distinct mixed curve (21)](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L652-L680) takes $r_{\rm op}=2$, $y_T=1/2$, $q_s(0)=0$, $(11/4)U_s(0)^2-U_s(0)=d_\Lambda$. For **every** $d_\Lambda>0$ its required gain is below $\log(12/11)/2<1/3$, within the sine comparison. Its **turn** cost $3U_s(0)$ approaches $12/11$ as $d_\Lambda\downarrow0$, not an orbit-supremum claim. The separate unit pointwise scalar test also fails: if $m_s|p_s-U_s|\le1/6$, then $m_s E_s>5/6$, $-F\ge r_{\rm op}U_s>2/3$ by the turn constraint, and $(\sigma^2 U)''=-F E_s$ in normalized time there, violating $m_s|(\sigma^2 U)''|\le |\sigma^2 U|$. This does not estimate the global $Y$ ratios. The displaced and prescribed orbits above have finite negative Einstein integral by the same integration by parts and exponential ends, $D=-\Lambda g$ and $T^Q_{ll}=G_{ll}$.

   The [alternative trace match (22)–(27)](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L688-L832) on a special open cosh family $0<r_{\rm op}<1$ is **not** another vacuum law. With alternative positive Euler coefficient $\bar\beta$ in $\sigma^2$ units its residual includes negative radiation proportional to $-(1-r_{\rm op})(\bar\beta+r_{\rm op})a^{-4}$. Total, residual and alternative local term each fail NEC and thus all four tests. Yet the alternative model-to-total integral ratio is $(1-2r_{\rm op}-3\bar\beta)/K_r$ by the $\operatorname{sech}^5/\operatorname{sech}^3$ moment ratio $3/4$. Neither a different model average nor an alternative positive floor changes Table 2.

   The [broader analytical comparison, Theorem 2](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L523-L650) at $d_\Lambda>0$ covers every symmetric simple minimum ($p_s>0,q_s=0$ at the turn) for $0<r_{\rm op}\le3$; for larger ratios it also describes data with arbitrarily many further turns on finite intervals, **not** a completeness claim for them. The distinct [trapped solutions, R13 v8 §6.10, Theorem 3](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md#L931-L954) with sufficiently small initial $Z_a$ at fixed ratio above three and fixed positive load are incomplete; they are not complete-line witnesses. For a separate Einstein-fluid precedent see Saharian et al. [52, (21)–(24), p. 9, negative matter with positive constant]: in three spatial dimensions, open slices and radiation, $(dx_{\rm rad}/ds_{\rm rad})^2=x_{\rm rad}^2+1-B_{\rm rad}/x_{\rm rad}^2$ with $x_{\rm rad}=H_\Lambda a,s_{\rm rad}=H_\Lambda t,B_{\rm rad}>0$. Thus $2x_{\rm rad}^2=\sqrt{1+4B_{\rm rad}}\cosh(2s_{\rm rad})-1$; the negative radiation fails NEC. This uses the sign-specific passage, not a general negative-curvature summary, and does not identify the unreduced law.

---

### 5.3. A historical open branch with negative radiation, not a vacuum of (1)

For the **scalar** equation of [16] in §1.4 set $y_{16}=a^2/\beta_{16}$, $r_{16}=(\sqrt{y_{16}^2+8}-y_{16})/2$. The lower root has $\dot a^2=1-r_{16}$ in cosmic time. This has a simple zero at $y_{16}=1$ (slope $1/3$). Reflection gives a smooth minimum: use $\ddot a=\tfrac12\partial_a(1-r_{16})$ and the zero initial velocity. Both ends have $a\sim |t|$. On full hyperbolic slices the two affine lengths diverge and spatial minimization gives achronality. With $0<r_{16}\le1$ put $T_{16}=2-r_{16}^2$, $P_{16}=2+r_{16}^2$, $Q_{16}=4+r_{16}^4$. Then
$$\beta_{16}X=-r_{16}^2/T_{16},\qquad
\beta_{16}Y=4r_{16}^2/(T_{16}P_{16}),\qquad
F=P_{16}/T_{16}>1.$$
Thus $\inf F=1$, and (11) is strictly negative and absolutely convergent ($Y/a=O(|t|^{-5})$). In (1) the residual is negative radiation, not zero. The local term has density $3\beta_{16}X^2$ and null sum $-4\beta_{16}XY$; $Y/|X|=4/P_{16}$ gives SEC but precludes global DEC. Assigning the radiation to the field instead gives field $G$ and zero residual, changing the law. This is not a state identification or a counterexample to the zero-box theorem.

**Scales of this comparison** ([scalar test](frw-anec-classification.review18.md#5-source-comparison-interpretation-and-r23v10e3), [global rate calculation](../../logs/20270101T210003Z.md#L301-L307), outside the chart records). The two absolute spectral products are $3r_{16}^2/P_{16}$ and $r_{16}^2(2+3r_{16}^2)/(T_{16}P_{16})$, increasing to $1,5/3$. The radius at the turn is $\ell_{\rm P}/\sqrt{180\pi}$. For primes in $t/\sqrt{\beta_{16}}$, $r_{16}'{}^2=4r_{16}^3T_{16}(1-r_{16})/P_{16}^2$. Normalize $u_{16}=3\beta_{16}Y/4$ so its maximum is one. Differentiation gives
$$\begin{aligned}
(u_{16}')^2&=\frac{144r_{16}^5(1-r_{16})Q_{16}^2}{T_{16}^3P_{16}^6},\qquad
u_{16}''=\frac{12r_{16}^3 L_{16}}{T_{16}^2 P_{16}^5},\\
L_{16}&=(5-6r_{16})Q_{16}T_{16}P_{16}+8r_{16}^4(1-r_{16})T_{16}P_{16}\\
&\quad+6r_{16}^2(1-r_{16})Q_{16}P_{16}-12r_{16}^2(1-r_{16})Q_{16}T_{16}.
\end{aligned}$$
For $D_1$ the squared lower test $.481310^2$ is exceeded at $r_{16}=.86249$ and the upper gap at $.481311^2$, cleared by $T_{16}^3P_{16}^6$, has positive degree-18 Bernstein controls on 256 equal intervals. For $D_2$ the degree-14 controls of $20T_{16}^2P_{16}^5\pm324r_{16}^3L_{16}$ are positive except the final plus control, zero at the turn. Hence $D_2=20/27$. The reflection, line and scale tests are deductions here, not attributed to [16].

---

## 6. Physical scales, renormalization scheme, energy conditions, and open cells

### 6.1. Field-content trace dictionary, counterterm normalization, and unshifted mixtures

Restoring $\hbar = c_{\rm light} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$, and absorbing $8\pi G_{\rm N}$ into stresses, $(\alpha,\beta)$ have dimensions of length squared. Matching **only** the conformally flat trace (2), $\operatorname{tr}_g T^Q = \alpha\Box R - \tfrac{\beta}{2}E_4$ (with $E_4 = \tfrac23 R^2 - 2R_{ab}R^{ab}$), to $(n_s, n_M, n_v)$ free real conformal scalars, Majorana fermions (equivalently $n_M = 2 n_D$ for Dirac fermions), and Maxwell vectors [11, 12, 25] gives

$$
(\alpha,\beta) = \frac{\ell_{\rm P}^2}{360\pi}\bigl(n_s + 3 n_M + \chi_{\rm vec} n_v,\; n_s + \tfrac{11}{2} n_M + 62 n_v\bigr) + (\Delta\alpha, 0),
\tag{42}
$$

where $\Delta\alpha \in \mathbb R$ is the arbitrary finite local $R^2$ counterterm and the scheme-dependent vector weight is $\chi_{\rm vec} = -18$ in point-splitting/zeta-function regularization [11, 12] (Hawking, Hertog, and Reall [12] print $-18$ directly in their Eq. (2.8) while discussing the dimensional-regularization comparison $+12$ in the surrounding text) versus $\chi_{\rm vec} = +12$ in dimensional regularization [12, 25]. Specifically [11, (3.6)–(3.9)] counts Majoranas and [12, (2.6)–(2.11)] Dirac fields; the latter's (2.15)–(2.16) and following paragraph distinguish a radiation integration constant from its vacuum value, not universally zero. In [25, (2.13a,b), (4.1)–(4.3b)] $H^{(1)}$ agrees, their $H^{(3)}$ is **minus** ours, and the spin-half weights $6,11$ are per Dirac count here. Their closed, homogeneous isotropic state split and conformal vacuum choice are additional inputs, not deductions from (2).

- *Action-to-coefficient normalization (factor of 2):* For the curvature-squared functional $I_2 = \int \sqrt{-g}\,R^2\,d^4x$, variation with respect to $g^{ab}$ gives $\delta I_2/\delta g^{ab} = -\sqrt{-g}\,H^{(1)}_{ab}$. With $T_{ab} = -\frac{2}{\sqrt{-g}}\frac{\delta S_{\rm matter}}{\delta g^{ab}}$, adding $+\kappa I_2$ to the **full** Lorentzian matter/effective source action contributes $+2\kappa H^{(1)}_{ab}$ before absorbing $8\pi G_{\rm N}$. Matching $-\tfrac{\Delta\alpha}{6}H^{(1)} = 8\pi G_{\rm N}(2\kappa H^{(1)})$ therefore gives
  $$
  -\frac{\Delta\alpha}{6} = 16\pi G_{\rm N}\kappa \qquad\Longleftrightarrow\qquad \Delta\alpha = -96\pi G_{\rm N}\kappa
  \tag{43}
  $$
  (and half that, $\Delta\alpha = -48\pi G_{\rm N}\alpha_0$, when the action term is instead written with a half coefficient $\frac{\alpha_0}{2}I_2$ [21, (2.10)]; [25, (2.13a)] gives the variation). Emulating the switch of vector prescription from $\chi_{\rm vec} = +12$ to $\chi_{\rm vec} = -18$ lowers $\alpha$ by $30 n_v \ell_{\rm P}^2/(360\pi) = n_v\ell_{\rm P}^2/(12\pi)$, which corresponds to the full-action counterterm $\kappa = +n_v/(1152\pi^2)$ (checked directly: $-96\pi G_{\rm N}\cdot n_v/(1152\pi^2) = -n_v\ell_{\rm P}^2/(12\pi)$). **Transfer vs. theory change:** an uncompensated action change alters the equation. Actually moving the field assignment from $+12$ to $-18$ while changing the gravitational coefficient by $-n_v/(1152\pi^2)$ leaves the effective $(\alpha,\beta)$ fixed. A state/radiation transfer at fixed metric instead changes the proposed residual and tests a new predicate (§5.1). If $Q_q=T^Q[a_q,\beta;g]$ denotes only the proposed field term, then $D+Q_q=G-(a_q-\alpha)H^{(1)}/6$; a statement about $G$ is not generally one about this split or about realized matter.
- *Unshifted mixtures (A08a.10) and Planck-scale numbers:* Every nonempty free-field list in (42) has $\beta > 0$ (ruling out Theorem 6 and Appendix A regardless of $\Delta\alpha$). A lone Maxwell vector at $\chi_{\rm vec} = -18$ ($\Delta\alpha = 0$) even satisfies $\beta + 9\alpha = (62 - 162)\ell_{\rm P}^2/(360\pi) < 0$ (placing it inside Theorem 2b's flat monotone wedge and giving $A_{\rm amp} \simeq 1.91\times 10^{-7}$, $\min F > 0.99999995$ on closed de Sitter at $h\ell_{\rm P} = 10^{-3}$). For one vector plus $n$ real scalars at $\Delta\alpha = 0$, the input $n=18,\chi_{\rm vec}=-18$ gives $(\alpha,\beta)=(0,80)\ell_{\rm P}^2/(360\pi)$: apply the zero-box axis, not a slope. For $n+\chi_{\rm vec}\ne0$ the ratio is $\beta/\alpha = (n+62)/(n+\chi_{\rm vec})$:
  1. **Flat bounces (A08a.8 & $\nu=2/3, 1$):** At $\chi_{\rm vec} = -18$ and $+12$ respectively, $n = 82$ and $n = 28$ realize $\beta/\alpha = 9/4$ (matching A08a.8 and the $\nu=2/3$ optimizer with zero shift), while $n = 98$ and $n = 38$ realize $\beta/\alpha = 2$ (matching the flat radiation power $a = \cosh ht$). For A08a.8 at $\beta/\alpha = 9/4$, one copy gives $h^2\ell_{\rm P}^2 = \frac{297}{256}\pi$ ($\chi_{\rm vec} = -18, n=82$) and $\frac{297}{160}\pi$ ($\chi_{\rm vec} = +12, n=28$). For $n_s$ real scalars alone (requiring a shift only for the listed bounces here, not the scalar-only $b_{\rm list}=1$ profile in §3.2), the flat exponential (rate $h$), $\nu=2/3$ optimizer, $\nu=1$ radiation power, and A08a.8 require squared rates (width $\mu_{\rm f}$ for the powers, $h$ otherwise) in Planck units $\text{rate}^2\ell_{\rm P}^2 = (18,\, 405,\, 360,\, 167.0625)\pi/n_s$ (with $\Delta\alpha\,\text{rate}^2 = 0,\, -5/8,\, -1/2,\, -33/128$ respectively).
  2. **Closed bounces (Theorem 5):** For $n$ copies of $(12, 0, 1)$ at $\Delta\alpha = 0$, $\chi_{\rm vec} = -18$ yields $(-6, 74)$ ($\varrho = 37/3$, inside Theorem 5's first row), whereas $\chi_{\rm vec} = +12$ yields $(24, 74)$ and requires $\Delta\alpha = -n\ell_{\rm P}^2/(12\pi)$ ($\kappa = n/(1152\pi^2)$) to reach the same ratio. At $\varrho = 37/3$, linear interpolation (33) gives $u_* = 2044287/98150000 \approx 0.02083$ and $b_* \approx 0.25688$, hence asymptotic $H_\infty^2\ell_{\rm P}^2 = 60\pi u_*/n \approx 3.926/n$ and central curvature **$R(0)\ell_{\rm P}^2 \approx 113.13/n$** (needing $n \ge 114$ even to push $R(0)\ell_{\rm P}^2 < 1$).
  In every case, large species multiplicity $n$ lowers curvature in Planck units (and similarly lowers $\sup\ell_{\rm P}^2\lvert R\rvert = 6480\pi/(n_s + \frac{11}{2}n_M + 62 n_v)$ on Theorem 1's $\alpha=0$ branch) **without** reducing the dimensionless anomaly-unit obstructions ($c_*$, $A_{\rm amp}$, $D_1$, $D_2$, or $\inf F$) or creating a parametric long-wavelength EFT limit.  A heuristic $\Lambda_{\rm sp}\sim M_{\rm P}/\sqrt n$ does not fix a numerical cutoff or identify a spectral amplitude with $R/\Lambda_{\rm sp}^2$. On the open tuned family even matching **only the magnitude** of the forbidden Euler sign gives $\sigma/\ell_{\rm P}=\sqrt{(n_s+11n_M/2+62n_v)/(360\pi r_{\rm op})}$ and $|R(0)|\ell_{\rm P}^2=6\ell_{\rm P}^2/\sigma^2$.

**Same coefficients, opposite conditional averages** ([R12 v8 §6.6](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L737-L811); computer-assisted, not a receipt). Take $\mathcal M=D+Q_q$ without extra radiation. On the regular short round profiles $\dot U/a\to0$ gives
$$\mathcal I[\mathcal M]=\int[-2+4(\alpha-a_q)U]Y\,d\eta,\qquad \mathcal I[Q_q]=-4\int(a_q U+\beta X)Y\,d\eta.$$
By the primitive in (29), $\int XY\,d\eta=\int\Xi W_{\rm cl}^2d\eta/3$, so $\int UY\,d\eta>0$ for these noncosines. For $a_q\ge\alpha$ this gives $\mathcal I[\mathcal M]\le\mathcal I[G]<0$, and residual NEC then gives $\mathcal I[Q_q]<0$.

Instead take the $-18$ Maxwell assignment $a_q/\beta=-9/31$ and net $\alpha/\beta=-1/10$. At fixed dimensional $\beta$ set the rates **separately**, $\beta\sigma_0^2=.2631,.2212$ for $K=680,615$ respectively. In units $\pi\sigma_0^2$ the respective pairs of intervals for $(\mathcal I[\mathcal M],\mathcal I[Q_q])$ are $((.00130,.00131),(-.01588,-.01587))$ and $((-.00794,-.00793),(-.02953,-.02952))$. To reproduce, substitute the rational blocks of §5.1 and $d\eta=q\,dz_{\rm sc}/K$. The resulting means have denominator $Kq^3$. Bound each integrand in magnitude by 100 by clearing this denominator and testing Bernstein controls at depth 8. Replace each $1/q$ by $\sum_{i=0}^{127}(1-q/551)^i/551$ and integrate via (35); the absolute error is below $400(451/551)^{128}<3\cdot10^{-9}$. At the waist the null coefficient of $\mathcal M$ is $-2Y+(\alpha-a_q)(4UY+2\ddot U)$, between $-.73\sigma_0^2$ and $-.68\sigma_0^2$ on both rows. Thus $\mathcal M,Q_q$ both have 0000 even when the first integral is positive. The local difference $T^Q-Q_q$ also fails NEC by the opposite signs of the box coefficient of (8) at $x=0,1/2$. The total stays negative. The rates squared in Planck units are approximately $4.80/n_v,4.04/n_v$ for identical Maxwell copies. This is not the unshifted list of 118 scalars and 11 vectors, which already gives $(-80,800)$ in (42), nor evidence of a state or a universal change at ratio ten.

**Scope and compensation.** At fixed geometry, Euler total and net law, $v_q=-a_q/\beta$ is an Euler-weighted mean for the free lists of (42), with no extra field-side subtraction. Thus the lower vector $9/31$ maximizes the conditional matter integral among **these lists**, not among arbitrary finite prescriptions. The null coefficient of $T^Q-Q_q$ is $-(\alpha-a_q)\mathcal H_q=(59/31)\alpha\mathcal H_q$ here, $\mathcal H_q=4UY+2(\ddot U-H\dot U)$, not $-\alpha\mathcal H_q$. With $n$ lower vectors the net tuning requires $\kappa=(-18+62/10)n/(34560\pi^2)$. Replace one vector by 62 real scalars and increase this full-action coefficient by $80/(34560\pi^2)$: $\beta$, the metric and $D$ are unchanged at each $n$, but $v_q=9/31-40/(31n)$. Thus the new sum integral is $\mathcal I[\mathcal M]-400(\mathcal I[\mathcal M]-\mathcal I[G])/(59n)$ using the original vector sum. With the same 128-term moment rule on 680 it lies in $(-3.64,-3.61)\cdot10^{-6}$ at 244 and $(1.70,1.74)\cdot10^{-6}$ at 245 in the above units; it increases through zero between them. Even the maximum on 615 is negative. This compares different field contents with compensation, not occupations of one theory. Both recipes also fail the one-line slope hypothesis: rational substitution at $x=.3$ gives $f_x<-.05$, $F_x>.04$ in each, hence opposite affine slopes on open intervals. Neither positivity nor the integral determines matter NEC.

**Which replacement first?** On 680 at ratio ten write $m_Y,m_{UY}$ for the means of $q\bar Y/K,q\bar U\bar Y/K$ in $dz_{\rm sc}/\pi$ with $\bar U=U/\sigma_0^2$, $\bar Y=Y/\sigma_0^2$. The strict positivity criterion for the sum is
$$9/31-v_q<g_{\rm mix}=9/31-1/10-m_Y/(2b_*m_{UY}),\qquad .00527356511<g_{\rm mix}<.00527356512.$$
To reproduce the narrower interval, replace $q^{-3}$ in the cleared means by $690^{-3}\sum_{i=0}^{72}\binom{i+2}2(1-q/690)^i$ and integrate monomials by (35). The controls give $379\le q\le1000$, $|q'|\le820$, $|q-2(1-x)q'|\le2640$, $|(q-2(1-x)q')'|\le4400$, hence $|\bar Y|<64$, $|X|/\sigma_0^2<52$. For $z_m=311/690$ the omitted relative error is at most $(1000/690)^3 75^2z_m^{73}/(1-z_m)^3<6\cdot10^{-21}$; absolute error below $10^{-15}$ per mean. The means are $.0229079091833,.2352598576972$ (rounded; use the rational sums).

Under the common $-18$ prescription at $E_{\rm list}=62n$, replacing $j\ge1$ vectors requires even Majorana count, equivalent to $n_D$ Diracs and $62j-11n_D$ scalars. Cost in box units $80j-5n_D$ is smallest at $n_D=\lfloor62j/11\rfloor$ and that minimum increases by at least 50 per step. Compensate on gravity by this cost divided by $34560\pi^2$. The least nonzero cost is **55** (five Diracs and seven scalars), requiring $62ng_{\rm mix}>55$, first at **169** rather than 245. Thus these two replacements have opposite signs at 169–244. Without divisibility by 62 the loss is $(40n_s/31+285n_M/62)/E_{\rm list}$. Up to weight 249 at most one scalar and no Majorana fit; with one scalar $62n_v+1>40/(31g_{\rm mix})\in(244,245)$ first holds at **249**. This comparison varies the dimensional scale, not just assignment on one geometry. See also [R12 v8 §6.6](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L787-L810).

**Two local tests defeat every constant box split** ([first comparison](frw-anec-classification.review12.md#2-independent-split-test); [hull extension](../../logs/20261230T230002Z.md#the-two-local-constraints-on-a-round-assignment); exact arithmetic below). Fix Euler weight and add no independent radiation. In rate units let $y_Q=\bar Y$, $h_Q=\mathcal H_q/\sigma_0^4$, $c_Q=(\alpha-a_q)\sigma_0^2$. Then $\mathcal M=G+(\alpha-a_q)H^{(1)}/6$ has null coefficient $-\sigma_0^2\Delta_Q$ with $\Delta_Q=2y_Q-c_Qh_Q$. Setting $J_q=q-2(1-x)q'$ gives
$$h_Q/4=\bar U y_Q+(1-x)[(1-3x-xJ_q/q)\bar U_x+2x(1-x)\bar U_{xx}].$$
For all five rows $h_Q>0$ at zero and $h_Q<0$ at $3/10$; $2y_Q/h_Q$ is respectively above $.14$ and below $.11$. NEC would require $c_Q>.14$ and $c_Q<.11$. On (37) instead use $0,3/5$. Cancel $A$ from $q_A^4h_Q$ and $q_A^4(2y_Q+h_Q/4)$. In degree **15** in $2000A/37$ the least controls for the signed first polynomial ($+$ then $-$) exceed $76,31$; those for the second exceed $1.50,1.84$. Hence $c_Q\le-1/4$ fails at the first point and $c_Q\ge-1/4$ at the second. These strict bounds do not require locating minima.

Thus $\mathcal M$ has `0000` on each recipe for **every** constant assignment, even beyond free lists. Subtraction of the NEC residual gives `0000` for $Q_q$ there. The difference $T^Q-Q_q$ has `0000` if nonzero by the changing sign of $h_Q$, else `1111`. Matched radiation transfer leaves the sum unchanged, but the subtraction argument for the field requires NEC of the changed residual. Independent extra radiation and a changed Euler weight are different tests.

**Convex hull of shapes, not of solutions.** For any convex combination of the five pairs $(K,q)$ at one rate, $q/K$ is a convex combination of their quotients with weights reweighted by $K$. Thus $q>0$, $L<\pi$ and the full sphere retains completeness and negative total average by (36). No residual sign or floor is assumed for interpolated shapes. The old probes fail to prove the generalization: three parts 821 to one part 616 give $h_Q<0$ at both old points and $c_Q=-7$ passes both. Instead take $x_1=.01$ and either $x_2=.31$ or $.40$. Write $g_Q=2y_Q$, $j_Q=4\bar X\bar Y$ and $(h_Q,g_Q,j_Q)_i=(H_i,Y_i,J_i)/C_i$ with $C_i=K^4q(x_i)^4>0$. In units of $\sigma_0^2$ at unit null time component, the negatives of the null contractions are
$$\begin{array}{c|ccc}
&\mathcal M&Q_q&D\\ \hline
\text{deficit}&g_Q-c_Qh_Q&a_q\sigma_0^2 h_Q+b_*j_Q&g_Q-\alpha\sigma_0^2 h_Q-b_*j_Q
\end{array}$$
Appendix B tests $H_1>0>H_2$. Average with weights proportional to $-h_Q(x_2),h_Q(x_1)$, eliminating the box term **in each column**. With $[H,Y]=H_1Y_2-H_2Y_1$ and similarly for $J,C$, the means $\widehat g_Q=[H,Y]/[H,C]$, $\widehat j_Q=[H,J]/[H,C]$ obey
$$\begin{array}{c|ccc}
x_2&\widehat g_Q&\widehat j_Q&\widehat g_Q/\widehat j_Q\\ \hline
.31&>.0079&>.00214&>.19791\\
.40&>.04828&>.203&>.19829
\end{array}$$
Thus for **every** constant assignment the sum has a deficit above $.04828$ at a probe and, for $\beta>0$ with **no extra radiation**, the assigned field independently has a deficit above $.203 b_*$ at a possibly different probe. This direct field test does **not** assume residual NEC; it includes $T^Q$ itself. The field conclusion fails for the zero assignment at $\beta=0$. The total, sum and (for positive Euler weight) assigned and net local terms each have `0000`; the difference $T^Q-Q_q$ has `0000` unless zero (`1111`). For an untested hull member $D$ remains `????`; its NEC would require $b_*>.19829$. A matched radiation transfer preserves only the sum argument automatically. These coefficient bounds are sufficient, not sharp optimizations, and add neither a phase-map cell nor a state construction.

**How much radiation could repair the field?** On the same hull at $\beta>0$ let $C_Q/a^4$ be added to the assigned density and $C_D/a^4$ subtracted from the residual density. The pressure changes are one third as large. These constants have units of length squared for unit round curvature. Test the two signs separately; only equal transfers preserve the original sum. Write $R_i^{\rm rad}=(1-x_i)^2 q(x_i)^8$, so $R_i^{\rm rad}/C_i=(\sigma_0 a)^{-4}$ at the probe. The field deficit decreases by $4\sigma_0^2 C_Q R_i^{\rm rad}/(3C_i)$, the residual deficit increases by the same expression with $C_D$. At $x_2=.40$ the same positive averaging gives the necessary tests
$$
 \begin{aligned}
 Q_q\text{ with added radiation obeys NEC} &\ \Longrightarrow\quad
 C_Q/\beta\ \ge\frac{3[H,J]}{4[H,R^{\rm rad}]}>.08316189,\\
 \text{both modified tensors obey NEC} &\ \Longrightarrow\quad
 \sigma_0^2(C_Q-C_D)\ \ge\frac{3[H,Y]}{4[H,R^{\rm rad}]}>.01956942 .
 \end{aligned}
$$
The second inequality adds the two separately averaged deficits; it even allows different constant box conventions. Its lower bound is **not** a fraction of $\beta$. The least coefficient ratios, floored to twelve decimal places, are $.083161898867,.019569424897$, both at powers $(0,0,3,13,0)$ in Appendix B order ([A03h.14–15](../../logs/20270101T060003Z.md#radiation-costs-on-the-five-shape-hull)). Those powers do not specify a minimizing mixture. A field at or below the first displayed strict cutoff fails all four pointwise conditions; above it this test alone gives `????`. For a matched transfer at least one tensor fails all four; this is not a sufficiency claim for any load or a prescription of a state.
- *State and truncation limits.* Trace matching supplies neither the radiation constant nor a Hadamard state. No estimate here controls omitted higher-order or nonlocal terms, fluctuations, perturbative order reduction or dynamical stability. In particular [1, Condition 1 and the subsequent low-curvature qualification] is not decided by these exact effective-law examples.

### 6.2. Unified global energy-condition table

Table 6 collects the global pointwise energy conditions (in order **NEC / WEC / DEC / SEC**, where **`1`** = holds everywhere, **`0`** = fails somewhere, **`?`** = not classified here (including unresolved tests for a specified recipe)) for all three tensors—total $G$, conserved **residual tensor** $D = G - T^Q$ (no matter realization assumed unless explicitly constructed), and local anomaly tensor $T^Q$—alongside amplitude $c_*$ (or $A_{\rm amp}$), active-scale derivative ratios $(D_1, D_2) = (D_{\max}^{1/2}\lVert\partial_r Y\rVert_\infty/\lVert Y\rVert_\infty,\, D_{\max}\lVert\partial_r^2 Y\rVert_\infty/\lVert Y\rVert_\infty)$ (with $\alpha$-scale components $D_j^{(\alpha)}$ noted where informative), and $\inf F$. Formal status extends only to the stated law and chart clauses, not this diagnostic table. Approximate extrema are samples; §5.1 records the computer-assisted comparisons. On de Sitter profiles ($-\lambda_0 g$), $V_g(\lambda_0)$ denotes $(1,\, [\lambda_0\ge 0],\, [\lambda_0\ge 0],\, [\lambda_0\le 0])$.

**Table 6.** Unified global pointwise energy conditions (`NEC/WEC/DEC/SEC`: `1` holds, `0` fails somewhere, `?` undetermined) and active-scale ($D_{\max}^{1/2}$) diagnostics across Paper 1 families.

| Family and regime | $c_*$ or $A_{\rm amp}$;\; $\inf F$ | Active-scale $(D_1, D_2)$ (and $D_j^{(\alpha)}$) | Total $G$ | Residual $D = G - T^Q$ | Local $T^Q$ | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Minkowski (constant flat $a_0 > 0$) | $0$;\; $1$ | $(0, 0)$ | `1111` | `1111` | `1111` | Zero tensors; satisfies Thms 1–3 |
| Closed cosine or flat exponential, rate $h > 0$ | $h^2\max(12\lvert\alpha\rvert,3\lvert\beta\rvert)$;\; $1-C_\star h^2$ | $(0, 0)$ | `1110` | $V_g(1-\beta h^2)$ | $V_g(\beta)$ | Flat $e^{ht}$ past-incomplete; closed strict (29) gives $F>1/2$; with $\beta>0,\alpha/\beta\ge-9/31$ also $\beta h^2<31/52$; not (30) alone |
| General global solution of Thm 3 ($Y \le 0$ on $\mathbb R$) | undetermined | undetermined | `11??` | `????` | `????` | $k<0$ impossible $\implies G_{tt}=3X\ge 0$ (WEC); $H=-t^3$ fails DEC/SEC, Minkowski passes |
| Control $H = -t^3$ ($\alpha=1,\beta=-9$, flat) | $\infty$;\; $1$ | undefined ($\lVert Y\rVert_\infty = \infty$) | `1100` | `0000` | `0000` | $Y=-3t^2\le 0$ (Thm 3 vacuous); $N_0(0)=-12$ refutes only the weakened monotonicity test imposing NEC on $Y>0$; neither affine end is infinite |
| Flat $F = 0$ strictness ($a = \sqrt{\cosh(2ht)}$, $4\alpha h^2=1,\beta=0$) | $3$;\; $0$ | $(4/(3\sqrt 3),\, 2)$ | `0000` | `1110` | `0000` | $D = -3h^2 g$; complete, $\mathcal I < 0$; extends to $0\le\beta/\alpha\le 4$ (`1110`, $F\le 0$) |
| Flat power optimum ($a=\cosh^{2/3}(\mu_{\rm f}t)$, $\widehat\alpha=\tfrac12, \widehat\beta=\tfrac98+\delta$, $0\le\delta\le\tfrac{5}{24}$) | $8/3$;\; $-8(1+\delta)/9$ | $(\frac{4}{3\sqrt 6}\sqrt{\frac94+2\delta},\, \frac94+2\delta)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1110` | `0000` | A08a.9 coefficient degeneracy; $\delta=0$ has $D=-\tfrac23 \mu_{\rm f}^2 g$; complete, $\mathcal I<0$ |
| Flat non-power bounce (**A08a.8**,  $L_{\rm fl}=\tfrac{33}{160},B_{\rm fl}=\tfrac{297}{640}$) | $(2.4929, 2.493)$;\; $-241/320$ | $(\approx 0.921,\, \ge 2.7312491)$; $D_2^{(\alpha)}\ge 1.2138885$ | `0000` | `1110` | `0000` | Original (22); scaling by $1000/1001$ gives (24); scalar residual (A08a.8b), fails $C_r>0$ tail |
| Flat radiation power ($a=\cosh(ht)$, $\alpha h^2=\tfrac12,\beta h^2=1$) | $6$;\; $-3$ | $(4/(3\sqrt 3),\, 2)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1111` | `0000` | $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p=\rho/3$; tolerates $0\le C_r\le 3h^2/2$ |
| Flat slow powers §3.1, $\nu\ge6$ | $6\nu^2/(3\nu-1)$; $1-(4\alpha+2\beta)h^2$ | $D_2=1/(3\nu-1),\ D_1=4\sqrt{D_2/2}/(3\sqrt3)$ | `0000` | `1110` | `0000` | Slow limit, diverging amplitude |
| Thm 1 explicit strict choices (13)–(14) | §3.1 endpoint formulas; $\inf F<0$ | $D_2=2D_{\max}\gamma_{\rm var}^2$ | `0000` | NEC; W/DEC/SEC iff tests in §3.1 | `0000` | Homogeneous curved $(24,16)$ for amplitude and $D_2$; strict curved $\alpha=0$ gives $(9/2,3)$ and $D$ `1001` FRW, `1100` static |
| Closed first-quadrant W cover, $z_c\in[0,1/3]$ | $\max(12/5,48z_c/5)$; $-(3+16z_c)/5$ | $(8/(3\sqrt{15}),8/5)$ | `0000` | `1110` | `0000` | Not the strict $C_0=2K_0$ recipe |
| U1, $b_U=-\beta/\alpha\ge0$ | $\max(32/3,16b_U)$; $-(23+64b_U)/9$ | $D_2=352D_{\max}/(15\alpha)$; $D_1$ bound §3.2 | `0000` | `1101` if $b_U\ge b_{\rm sec}$, else `1100` | `0000` | Threshold §3.2, not central SEC alone |
| G3, $0\le\varrho<1$ | $\ge9$; $-4+2/(1+\varrho)$ | $D_2=2/(1+\varrho)$ | `0000` | `1110` | `0000` | $D_1$ from §3.1 with width $\sqrt{C_0}$ |
| Round (14), N recipe $\varrho>3$; W recipe $\varrho>6$ | §3.1; $\inf F<0$ | $D_2=2\beta C_0$, $D_1$ as for G3 | `0000` | `1001`; `1110` | `0000` | Distinct choices of $K_0,C_0$ |
| Round HW3, $4<\varrho\le6$ | $3(1+2\delta_D)/(1+\delta_D)$; $4/\varrho-1$ | §3.2 root for $D_1$; $D_2=2B_D(1)/g_D(1)$ | `0000` | `1111` through §3.2 SEC root, then `1110` | `0000` | Neither shifted sum nor field term passes NEC for $a_q\ge0$ |
| U4, static flat | exact extrema §3.2; $\min F\le-127/20$ | $D_2=657M_4/32$ | `0000` | `1000` | `0000` | Cauchy, not FRW |
| Product §3.3 | $>11$; no rank premise | no $Y$ diagnostic | `0000` | `1101` | `0000` | Narrow domain only |
| Family A, positive pair | $\ge\max(3,12/\chi_A)$; $\inf F\le-1-4/\chi_A$ | $D_1^{(\alpha)}>.154$, $D_2^{(\alpha)}\ge1/8$; logistic $D_2=9/8$ | `0000` | `1111` | `0000` | Expanding, $D=0$; §4.1 scalar assignment only conditionally |
| Small positive load §4.1, $0<d\le1/32$, sufficiently large $K_A$ | $P_A(d)$; $-5-2/K_A-17/K_A^2\le\inf F\le-5+72/K_A$ | $D_1\ge3K_A/16-3/2-1/(1024K_A)$, $D_2\ge K_A^2$ | `0000` | `1110` | `0000` | Complete symmetric bounce; not the zero-load orbit |
| Speed III strict pair | $<2.47975$; $-.76230742$ | $D_2^{(\alpha)}>1.144291$ | `0000` | `1110` | `0000` | Distinct from (24)'s speed |
| Conditional $+12$ vacuum union §3.2 | §3.1; vector case $93/50$ and $-18/25$ | §3.1; vector $D_2=31/25$ | `0000` | `1110` | `0000` | Coefficient match; $\Lambda$ varies |
| Extended flat flow $9/2\le\beta/\alpha\le6.17$ | $5.3946$; $1-4L_{\rm fl}-2B_{\rm fl}$ | $D_2>4.6$; $D_1$ not optimized | `0000` | `1110` | `0000` | Not a power |
| Thm 5 finite closed rows | $>1.8$; $\inf F\in[0.0065,0.09)$ | rational bounds in §5.1 | `0000` | `1110` | `0000` | $\mathcal T_W,\mathcal A_+$ chart; $F\ge1/500$, DEC and interpolation tolerance outside roots |
| Thm 5 A03i, $\varrho\ge16573167/592000$ | $(3/2,1.601)$; $0<\inf F=F_\infty(A)\to0$ | $(2.135,2.156)\times(5.8698,6.1713)$; $D_j^{(\alpha)}\to0$ | `0000` | `1110` | `0000` | `[Computer-assisted / Analytical]`; $C_{r,\max}/A^2>c_{\rm lim}$ with equality only in the limit |
| Static mirror, Prop. A.1 and analytical tail | as corresponding closed row | as corresponding closed row | `0000` | `1001` | `0000` | NEC/$\mathcal A_+$ chart; non-GH, SEC by hand |
| Thm 6 tuned open vacuum | $\ge6$; $\min F\le-1-2r_{\rm op}$ | sampled $(1.132,3.487)$ at $r_{\rm op}=1$; see §5.2 | `0000` | `1110` | `0000` | $D=-\Lambda g$; center is a local minimum of $Y$, not a global norm |
| Prescribed positive vacuum and displaced data §5.2 | $>12/11$; $\min F\le-\sqrt{4r_{\rm op}d_\Lambda+r_{\rm op}/K_r}$ | Global pair unknown; pointwise scalar unit test fails | `0000` | `1110` | `0000` | Turn bound, not an optimized global minimum |
| Open scalar comparison [16], §5.3 | $5/3$; $\inf F=1$ | $.481310<D_1<.481311$, $D_2=20/27$ | `0000` | `0000` | `1101` | In (1) the radiation is residual. Moving it to the field gives `1111` residual, `0000` field |

*Reverse-engineered scalar realization for the residual $D$ `[Analytical]`.* On any strict cosmological witness ($N > 0$), a profile-specific canonical minimally coupled scalar with $\dot\phi_{\rm sc} = \sqrt{N}$ and potential $V(\phi_{\rm sc}(t)) = \rho - N/2$ reproduces the blocks of the residual tensor $D$ (and conservation supplies $\ddot\phi_{\rm sc} + 3H\dot\phi_{\rm sc} + dV/d\phi_{\rm sc} = 0$). For Theorem 5, $d\phi_{\rm sc}/dz_{\rm sc} = \sqrt{N/[\sigma_0^2(1-x)]}$ is positive analytic and extends periodically in $z_{\rm sc} = \arcsin(\tanh\sigma_0 t)$; for A08a.8, $d\phi_{\rm sc}/dz_{\rm fl} = \sqrt{2w_{\rm fl}/P_{\rm sp}}$ does the same in $z_{\rm fl} = \arcsin y_{\rm fl}$, with contracting anti-friction finely tuned to climb from the asymptotic local minimum ($V''_{\rm end} \approx +1.698 h^2 > 0$) through intervening extrema to the bounce maximum and then through their reflections to a nonadjacent minimum (§4.1). This constructs a per-solution scalar potential for $D$ only—it neither provides a single common matter theory nor realizes $T^Q$ as a quantum expectation value.

### 6.3. Open cells, cross-track comparison (A02 / A02c), and scope boundaries

The distinction between the integrable effective average (3) and a geometric or physical extension leaves the following boundaries.

1. **Closed floors.** The half-floor is not an open problem in the positive-$C_\star$, negative-$\alpha$ full round line class of §4.3. For $C_\star\le0$ the unshifted argument still requires boundary control unless supplied e.g. by bounded $X$ for $\alpha<0$ as in §4.3. No general nonsymmetric half-floor theorem follows. In the regular closed comparison without a floor, the intervals not settled by these arguments are $(2,3]$ for N and $(17/6,4]$ for W; adding strict $F>0$ changes these to $(2,7)$ and $(17/6,7)$ respectively, subject to the isolated reports in §4.3. A method obstruction is not a counterexample.
2. **Geometry gaps.** At $\alpha<0,\beta>0$ the all-FRW N comparison remains open here on $[1,3]$ in $\varrho$, W on $[1,4]$. For both signs negative neither the open vacuum nor flat rigidity settles positive-$F$ open FRW. The negative Euler axis at zero box distinguishes the integrable FRW exclusion (§4.2), the N-only Cauchy wave and the W product (§3.3).
3. **Flat threshold.** The coefficient classification on full Euclidean slices with both infinite affine ends and no additional asymptotic bounds is exact; the infimum over laws and nonstatic profiles in §4.1 is only bracketed. Neither a fixed-speed optimum nor the obstruction at $189/95$ is a sharpness proof.
4. **Small and slow.** In [non-FRW comparison §§3.2–3.3](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L283-L450), A02 ($\alpha<0,\varrho>3/4$) and A02c ($\alpha>0,b_U>3/2$) achieve any positive amplitude cutoff on proper open Cauchy lenses. Use the conformally normalized Cartesian frame: the $|\alpha|\Box R/R$ edge limits $1,-1$ respectively, approached from within the pulse, preclude the relative component test (the four diagonal contributions could sum in magnitude to at most $0.4$). The complete two-parameter family fills a null sheet, not a tube; off-sheet cuts can lose affine completeness. The smooth ambient continuations **fail** global NEC. At the A02 central profile's transverse crossing $C_p=0$, $1<A_p<2$ in [the companion variables](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L283-L297), the transverse null test tends to a positive multiple of $2A_p^3-12A_p^2+15A_p-6<0$. At $s=0,\sigma_{\rm mir}\xi=\pi/2$ the [mirror](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L435-L450) gives $D_{ss}=-(6b_U+15)F_h^2+O(F_h^3)<0$ for small nonzero central pulse amplitude $F_h$ (the lens block divisions apply only inside the support). This excludes these continuations, not every inextendible example. On either lens for sufficiently small pulses $G/D/T^Q$ have `0000/1110/0000` (N formal, other residual signs analytical), the natural ambient metrics are globally hyperbolic and null complete but fail residual NEC, hence all four residual tests. A general wave need not have the Schouten form of §1.2; no scalar $F$ floor is inferred from small eigenvalues. Both derivative orders in §1.2 use $|R|$ on the right, even at zeros. Replacing it by an absolute reference curvature is a different question: see [R24 v8 §6.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L884-L897) for small pulses on a cut passing absolute transported bounds, not the simultaneous relative test here.

   Other [chart-only comparisons](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L135-L150) also have `0000` for $G,T^Q$. On A07h.1 $D$ has `1000`, spectral cost $3/2$ and unbounded relative Hessian. On A07l it has `1100`, unbounded spectral cost on the full domain and a nonzero box at a scalar zero. Neither gives the joint test; the §1.2 rank restriction and a positive minimum are not presumed. The corner wave loses the residual sign in its larger overlap; the shifted wave preserves W on its full domain but transverse finite-affine escape has divergent curvature [R20 §3.4](https://github.com/benbromhead/alcubierre_metric/blob/3c3deef7981b581de902275892141ca74cc53daf/research/papers/cauchy-chart-counterexamples.md#L296-L327). Its $C^2$ obstruction is not a $C^0$ theorem.

   **Negative Euler W at small amplitude** ([non-FRW comparison §6.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L884-L943), analytical). Let $L_E=|\beta|g^{-1}\mathrm{Ric}$, $S_E=\operatorname{tr}L_E$. At $\alpha=0,\beta<0$ the mixed residual times $|\beta|$ is $P_E(L_E)$ for $P_E(x)=x-S_E/2-x^2+2S_Ex/3-S_E^2/4+\operatorname{tr}(L_E^2)/2$. A complex Lorentz-plane pair $\xi_E\pm i w_E$ would require $P_E'(\xi_E)=0$ by the two null rays, leaving negative screen gaps $-[(x-\xi_E)^2+w_E^2]$. In a size-three null Jordan block a nonzero linear coefficient gives opposite signs on the two small screen tilts of the repeated ray, and if zero the negative square gives a negative null contraction. Thus only diagonal or size-two null blocks remain. Write $t_E$ for the timelike or repeated value, $x_E\le y_E\le z_E$ for the others (including the repeat); diagonal tests in the null block follow by boosts suppressing the dust. A bad gap $x_E<t_E$ requires $t_E-3x_E\ge3+2(j_E+k_E)$ by $P_E(x_E)-P_E(t_E)\ge0$, where $j_E=y_E-x_E,k_E=z_E-x_E$. Thus $u_E=t_E-3x_E-j_E-k_E\ge3$; but W requires $P_E(t_E)=u_E(6-u_E)/12+[j_E^2+k_E^2+(j_E-k_E)^2]/6\le0$, impossible for $u_E\le4(9/11)<6$. With no bad gap the size-two dust multiplier $1+2(i_E+j'_E-t_E)/3$ for actual screens $i_E,j'_E\ge t_E$ is positive, so Ricci dust is nonnegative too. Hence null convergence. For N alone the gap test works at $c<3/4$, not at $9/11$. On the positive Euler axis real spectrum gives positive divided differences for $c<1/2$; a complex pair is not excluded by bounding only real eigenvalues. These are not all-null completeness assumptions.
5. **Track B and the tested tensor.** For $\alpha=-A_b<0,\varrho\ge1$, [R20 v9 §2](https://github.com/benbromhead/alcubierre_metric/blob/3c3deef7981b581de902275892141ca74cc53daf/research/papers/cauchy-chart-counterexamples.md#L102-L165) is a Cauchy throat on a planar cut; its analytical full de Sitter-slice extension restores off-axis completeness (all types, $C^2$-inextendible). [R22 v7 §2](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md#L78-L113) changes the neck, layer and cap; it is **not** that extension. Its root requires all null initial data, not Cauchy time. The [separate full bag argument, R24 v8 §§5.1–5.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L612-L674) gives Cauchy time, all-geodesic completeness and hence [48] inextendibility by hand. Both have $G,T^Q$ `0000`, $D$ `11?0` before DEC tests. Neck spectral costs are at least $16\varrho,801\varrho/50$, $\min F=1-64(\varrho+1/2)/9,-578/225-64\varrho/9$ respectively; the $|\alpha|$-scaled normal relative scalar Hessians there exceed 10. For instance, with $n_s$ scalars the full-action choice $\kappa=n_s(1+1/\varrho)/(34560\pi^2)$ gives $|\alpha|/\ell_{\rm P}^2=n_s/(360\pi\varrho)$, so the bag neck alone needs $n_s>28836\pi\varrho/5$ for the normal Ricci magnitude below Planck. The [R24 v8 §4.3 throat DEC threshold](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L558-L607) ($8.450481829<\varrho_{\rm th}<8.450481834$; DEC iff $\varrho\ge\varrho_{\rm th}$) does not transfer.

   For the bag use $0<\epsilon_{\rm cap}\le\min(1/50000,1/(8\varrho))$. At outgoing radius $9/4$ the scaled DEC margin $2\Phi_E-\Phi_N$ (equal to $\Phi_N-2\Pi$ in [R22 v7 (14)](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md#L421-L434), opposite to the earlier neck expression proportional to $N-2E$ in its notation) divided by the positive profile is below $-54+225(16/67)<0$ at 8 and increases with ratio. The [later cap bounds](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md#L421-L469) extend failure through $8.43$ and give DEC from $8.6$ (from $8.5$ for caps $\le10^{-6}$; the largest cap fails at $8.5$). Thus $D$ is `1100` or `1110` in those respective regimes; other intermediate pairs are not fully resolved. These are analytical estimates, not an identification of the existential cap in the receipt.

   For $0\le a_q\le\beta$, $G$ and $Q_q$ have negative crossing averages, while $D+Q_q$ has positive crossing average and zero on constant-$\sigma_{\rm bag}$ complete lines (the bag invariant). **Independently of integration** put $q_b=a_q/A_b$. At fixed geometry
   $$D+Q_q=(1+q_b)\mathcal T_0-q_bG,\qquad \mathcal T_0=G-A_bH^{(1)}/6.$$
   In [R22 §5.3 (11)–(13)](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md#L321-L419) set only the polynomial ratio parameter to zero. Slice symmetry reduces $\mathcal T_0$ NEC to the scaled normal-minus-slice entry. Use $L_{\rm bag}^2=A_b/8$, $z$ the slice radius in units of $L_{\rm bag}$, $S_{\rm bag}$ the outgoing profile of [R22 (2)–(3)](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md#L78-L113), and the scaling $L_{\rm bag}^2 z^4$. The constant-step tests give nonnegativity before the cutoff; on $2\le z\le3$ the baseline is at least $4z^5S_{\rm bag}$ with $S_{\rm bag}>1/22$, and actual switching loses at most $3301z^5/20000$ by the first three step derivative bounds $(4,32,850)$. Indeed the perturbations to $(u,z u',z^2u'',z^3u''')$ are bounded by $\epsilon_{\rm cap}z^5(1/8,5/4,81/4,952)$; dot with the absolute partial bounds $(700,180,16,8)$ of R22 (13). The margin is positive; cap and flat side have zero null block. Since $G_{kk}\le0$, the sum obeys NEC. Its scaled neck density $-(2395148947+1818068947q_b)/128000000$ excludes WEC and DEC, and the positive cosmological cap excludes SEC. Thus the sum has `1000`, $Q_q$ and $T^Q-Q_q$ each `0000` by the separate neck tests and crossing signs. This is an analytical split, not a matter realization or root clause. At $a_q=\alpha<0$ the sum equals $G$ instead.
6. **Non-Alcubierre boundary:** This paper studies FRW and warped-product cosmological/domain-wall geometries under the prescribed local conformal-anomaly law (1). It does **not** analyze Alcubierre warp-drive metrics, superluminal travel, or finite-pulse quantum-packet bounds (which are treated strictly separately in the Alcubierre/pulse track), and makes no propulsion or pipeline-reproducibility claims.

---

## Appendix A. The static $\mathrm{AdS}_3$-sliced mirror of Theorem 5 (A03 Theorem 2 & A03f)

Applying Lemma 1's sign-flip duality $(\varepsilon,\alpha,\beta) \mapsto (-1,-\alpha,-\beta)$ to Theorem 5's profiles transfers the rational certificates to static $\mathrm{AdS}_3$-sliced domain walls in the unphysical $\beta < 0$ quadrant. Because this reversal forces $\beta < 0$, **violates residual WEC and DEC**, and lives on a **non-globally-hyperbolic** Poincaré sector, we keep its hypotheses strictly separate from the cosmological WEC/GH classification of §5.1.

**Proposition A.1 (static mirror, NEC-only) `[Lean: 4D chart]` (`anec-effective-coupling-static-wide` for $[10,28]$; `anec-effective-coupling-wide2` clauses 4–5 for $[7,10]$).** *For every $\alpha > 0$ and $7\alpha \le -\beta \le 28\alpha$,*

$$
\neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_+\bigr), \qquad
\neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_F\bigr).
$$

*(Neither $\mathcal T_W$ nor $\mathcal A_{\rm gh}$ holds on these witnesses.)*

*Construction.* Take the closed profile $a(s_{\rm w})$ of (34) from Table 5 constructed for the opposite pair $(-\alpha,-\beta)$ and form $g_s = ds_{\rm w}^2 + a(s_{\rm w})^2\bigl(dw^2 + e^{-2w}(-d\tau^2 + dz^2)\bigr)$ on $\mathbb R^4$ (ordered $(\tau,s_{\rm w},w,z)$). By Lemma 1(4), $f_s = f_c$, $F_s = F_c > 0$ (pointwise positivity, not equality between different metrics, is the condition in `Challenge.lean` `[Lean: 4D chart]`, with the quantitative uniform floor $F_s \ge 1/500$ `[Analytical]` from the Table 5 witness polynomials), $D_{rr} = \rho_c$, and $D(l,l) = N_c(l^{s_{\rm w}})^2 \ge 0$, with $D = \rho_c\,ds_{\rm w}^2 - p_c a^2\gamma_{-1}$ conserved by $\rho_c' + 3H(\rho_c+p_c) = 0$. Setting $y = e^w$, $\eta(s_{\rm w}) = \int_0^{s_{\rm w}} dv/a(v)$, and $(x_{\rm M}, y_{\rm M}) = (y\cos\eta, y\sin\eta)$ gives $g_s = (a/y)^2(-d\tau^2 + dx_{\rm M}^2 + dy_{\rm M}^2 + dz^2)$ onto the Minkowski sector $\lvert\eta\rvert < L/2 < \pi/2$. The curve $\tau = \tan\eta(s_{\rm w})$, $w = -\log\cos\eta(s_{\rm w})$, $z = 0$ maps to the straight Minkowski null segment $x_{\rm M} = 1$, $y_{\rm M} = \tau$, $z = 0$, has affine parameter $d\ell = (a/y)^2 d\tau = a\,ds_{\rm w}$ covering $\mathbb R$, is achronal, and yields the exact same negative integral (36). $\square$

**Varying-family transfer [Computer-assisted / Analytical].** For $b_U\ge16573167/592000$ use (37) for the opposite pair with $\sigma_0^2=A/\alpha$ in the static variables. The same transformation works because $q_A>0$, $L<\pi$ and $a$ grows exponentially at both ends. It preserves the sign of (36), $N,\Pi,f,F$ and the absolute spectral and derivative costs. The strict finite-time lower estimate after (38) gives exactly the same tail infimum, hence the same cutoff $\varrho_F$. At $\sigma_0=1$ the slice density tends to $-3(1-\beta_{\rm opp})<0$ with $\beta_{\rm opp}$ the positive coefficient in (37). Thus this extends **only** the analytical N assertion to all $b_U\ge7$, not the recorded range of Proposition A.1, WEC or Cauchy time.

**Energy conditions and global $\widetilde{\mathrm{AdS}}_3$ extension `[Analytical]`.** A timelike observer tangent to the $\mathrm{AdS}_3$ slice measures energy density $p_c$ and pressures $(\rho_c, -p_c, -p_c)$. Since $p_c \to -3\sigma_0^2(1-b_*) < 0$ at $\lvert s_{\rm w}\rvert\to\infty$, residual WEC and DEC fail; however, residual SEC reduces to $N_c \ge 0$ and $\rho_c - p_c \ge 0$, both of which hold by §5.1 (so $D$ has global `1001`). The Poincaré chart has two distinct domain defects: causal diamonds can approach the missing timelike boundary $y = 0$, while on the totally geodesic slice $s_{\rm w} = 0$ the null ray $\tau = y$, $z = 0$ reaches the Poincaré horizon $y = \infty$ in finite affine parameter $\propto \int^\infty y^{-2}\,dy$. Replacing the Poincaré fiber analytically by the universal cover $\widetilde{\mathrm{AdS}}_3$ (where the global metric is conformal to $-dT_g^2 + d\zeta_{\rm AdS}^2 + \sin^2\zeta_{\rm AdS}\,d\varphi^2 + \cos^2\zeta_{\rm AdS}\,d\eta^2$ and every segment along $\zeta_{\rm AdS}=0, T_g=\eta$ still realizes round distance $< L < \pi$) yields a smooth, geodesically complete (using the conserved signed fiber norm $J_s$ of §3.1 and bounded $a^{-2}$), smoothly inextendible spacetime with unchanged local tensor signs and preserved achronality of the designated line, though it remains **non-globally-hyperbolic** (fixed-$s_{\rm w}$ diamonds separated by more than $\pi$ still approach conformal infinity $\zeta_{\rm AdS} = \pi/2$).

---

## Appendix B. Unified Lean-vs-analytical provenance map and evidence limits

**Evidence scope.** [First public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) and [later snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): the first has 19 of the 21 Table B.1 projects, not `wgh-mirror` or `wedge-bag`. It has plain only for `effective-coupling-wide2`, `m2gh-wedge`, `corner-nec-gh` and `m2gh-dswave`; use the later receipts for their second modes and the later directories for mirror and bag. As recorded in the [source comparison](frw-anec-classification.review8.md#7-requests-exact-evidence-and-replay-boundary), for each target public `Challenge.lean` and `src/Main.lean` access, `SHA256SUMS` entries against the recorded Challenge/Main digests, `comparator.json` selector, `receipts.json`, `lean-toolchain`, `lakefile.toml` and resolved `lake-manifest.json` were compared. In that audit the **later** public export was read file by file for these 21 projects plus `anec-corner-cert`: SHA-256 of all 186 listed source and configuration files agreed with `receipts.json` and the published checksum lists, including the extra modules, and the named target declarations occur in the corresponding solutions. There are 43 accepted entries for the table plus two for [`CornerCert.corner_cert`](../proofs/anec-corner-cert/Challenge.lean) (352 / 355, Challenge `621531f0e5a35bd64fd50dbcab1e0ed46d14e0edeba24d7bcbee3c3d98b7ed44`, Main `b4eb2041eccfdd29bd0dec0a0204f0992a125ba8ecff810d47f3e93dc6546991`). This checks public bytes, not proof validity, authentication of the original runs or an independent replay. The comparison of the first snapshot is at receipt level. Preserve `src/Statements.lean` and all imported files as well as Main; see [archive instructions](../proofs.md). Missing private working revisions, raw evidence not exported and unarchived calculations are internal-only, not publicly replayable.

The reported target is Challenge versus Main, Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` resolved (nine packages in the manifest), implicit-variable options off, nanoda enabled, permitted axioms `propext`, `Classical.choice` and `Quot.sound`. The listed plain and paranoid acceptances have exit 0 and matching digest pairs. The table records declarations, **not** a proof that the informal map is itself a formal theorem. For the common metric definitions compare e.g. `anec-m2gh-open/Challenge.lean` 50–64 (signs), 108–126 (geodesic/null/achronal), 182–191 (component equation, `Integrable` before inequality), 209–221 and 225–237 (one conformal pullback and conserved residual), 245–265 (Cauchy time). The extra all-null initial-data predicate is `anec-wedge-bag/Challenge.lean` 270–272; it is not part of ordinary `MC`.

**Version and reduction keys.** The revision sequence (SHA-256 prefixes, not proof chronology) through v6 is $\text{81a63e388cc79798}\to\text{57a6261f36c3e488}\to\text{3ad5d4b8f3b61a3d}\to\text{26bc6e2ce28d5569}\to\text{eef5da26470dff11}\to\text{9ae404ab3394373f}$. [Correctness 9](frw-anec-classification.review9.md) and [physics 10](frw-anec-classification.review10.md) concern only the last of these, not later revisions. Next came v7 `e394562d5e7a3c80f9d5b5a00ff731de05a7132c7613cc19a0deeace3a05ce35`: [correctness 11](frw-anec-classification.review11.md) and [physics 12](frw-anec-classification.review12.md) refer to **v7 only**. For v8, public access at the later snapshot was checked against each project's receipt hashes for Challenge, Main, Lake file, resolved manifest, toolchain and comparator (132/132 matches, 22 projects; 45 accepted exit-zero entries with matching source pairs). The other eight resolved revision prefixes beside Mathlib in the `m2-iff` manifest are Cli `c24fe607`, LeanSearchClient `d6b4c7be`, Qq `dce0ad79`, aesop `4a174c49`, batteries `66e46918`, importGraph `a41f0e9a`, plausible `dfa4f381`, proofwidgets `df72b022`. This checks the export, not the original imported environments, raw logs or a new build. Accepted receipt numbers in increasing order: 57, 58, 60, 67, 71, 79, 82, 85, 90, 91, 92, 93, 98, 110, 112, 120, 121, 123, 128, 139–142, 146, 148, 150, 152, 155, 160, 161, 164, 166, 167, 170, 171, 176, 184–186, 188, 190, 352, 355, 374, 376. The split proof at 155 is not a successful monolithic run.

The earlier v8 was `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`. [Correctness 13](frw-anec-classification.review13.md) and [physics 14](frw-anec-classification.review14.md) apply to **v8 only**. Their §8 calculations include separate simplex and transfer diagnostics, not the loaded second-order expansion. For v9 the 186 receipt-listed files were fetched from the later static snapshot and their SHA-256 values compared with the 22 receipt inventories. The nine resolved package records agree across projects; the comparator settings, toolchain and all 45 recorded status, exit and manuscript digest pairs agree with the account above. The receipt list is also in recorded start order. This is a public-file comparison only; no proof or evidence program was run.

The v9 digest was `68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd`. [Correctness 15, §§3, 8](frw-anec-classification.review15.md#8-independent-runnable-calculation) and [physics 16, §6](frw-anec-classification.review16.md#6-independent-runnable-calculation-global-iii-contact) concern **v9 only**. They give separate global checks of the two III contacts (14 stationary cells, seven minima per pair); they do not certify the stronger multiplier or the radiation determinants here. For v10 an anonymous static comparison at `ac594619` again matched all 186 listed file hashes, all 45 accepted exit-zero digest pairs in the order above, the common nine resolved revisions, toolchain and comparator settings. The target names occur in both statement and proof exports. In particular compare [Challenge 38–61](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-frw-rigidity-kernels/Challenge.lean#L38-L61) with [Main 578–608](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-frw-rigidity-kernels/src/Main.lean#L578-L608): the first implication tests both signs only on $Y>0$, whereas the flat monotonicity implication uses $N_0\ge0$ **everywhere** and $b_9\le0$. The derivative identities do not require that sign; monotonicity alone need not imply it. For instance at zero coefficients $H=2+\sin t$ gives $\dot H-3H^2<0$ but $N_0=-2\cos t$ changes sign. This is not a two-ended counterexample. The missing pre-export edit and attempt sequence, raw build records and original search histories remain **internal-only, not replayable from this archive**.

The immediate predecessor is v10 `a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682`. [Correctness 17, §§6, 8–9](frw-anec-classification.review17.md) and [physics 18, §§3, 5–6](frw-anec-classification.review18.md) concern **v10 only**, not the continuous comparisons here. For v11 the same public pin `ac594619` supplied 22 receipt inventories. All 186 listed files matched their receipt hashes; the Challenge/Main pairs and exit-zero statuses matched all 45 accepted entries in the start order above. The nine resolved revisions, toolchain, comparator modules, allowed axioms and nanoda setting agree across the exports. The sign clauses were compared directly at the linked Challenge and Main lines. This is static access, not reconstruction of environments or an independent comparator run.

The eight historical companion inputs below were checked byte-for-byte by SHA-256 from their public pins for v10. They are not replaced by current working copies. Line numbers and claims belong only to those editions; later revisions and reciprocal links confer no approval. In particular R12 §1 cites the earlier synthesis v6, not this revision.

- [R14 flat v8](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md) `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485`
- [R19 FRW v8](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md) `e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4`
- [R16 round v8](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md) `2a686e0c53abd4844a1f0ce23f98cbd9790bb5727d969aeead8ea2e49d36a706`
- [R12 coupling v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md) `be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a`
- [R13 open v8](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md) `f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d`
- [R20 v9](https://github.com/benbromhead/alcubierre_metric/blob/3c3deef7981b581de902275892141ca74cc53daf/research/papers/cauchy-chart-counterexamples.md) `20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403`
- [R22 v7](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md) `44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5`
- [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a`

For comparison only, [R19 v10](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md#L5-L9) `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad` (public bytes checked) has this same distinction. Its [splitting comparison](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md#L1117-L1138) needs the full flat, zero-Euler, global-sign and two-end assumptions of §4.1, not weighted completeness inferred from strict positivity. The subsequent flat v10 §4.2 (comparison copy SHA-256 `a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095`, [edition record](../../logs/20270101T170003Z.md#flat-review)) gives $2356461/1185487$ with coefficient-dependent constants. The variable estimate above is a separate calculation, not attributed to either companion or to the scalar kernel.

**Later comparisons, not substituted inputs.** The [R19 v11 abstract](../../logs/20270102T040003Z.md#L153) (`007069c10aa8f58d`) preserves conditional I versus global II. The [R14 v11 §4.2 record](../../logs/20270102T080003Z.md#L209) (`19b095d4fe382ff2`) reports a stronger $837/404$ lower bound with a different nonlinear correction; §4.1 here proves its own $123/61$, not a best-known or sharp endpoint. The [R12 v11 comparison](../../logs/20270101T220003Z.md#L166) (`6d34ca2d004e17da`) distinguishes finite from varying field-repair tests. Our scaled tolerance in §5.1 instead tests **residual** NEC. In [R13 v11](../../logs/20270102T110003Z.md#L251) (`14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c`), lines 883–892 compare the same massless normalization with an intersection requiring an **added** positive constant. Section 5.3 here uses zero constant. Neither that intersection nor the later species and fluctuation analysis enters Theorem 6. Digests here identify comparison copies, not reviews of those claims.

For a direct independent reduction start with the two Riemann blocks $R_{rirj}=-(X+Y)g_{ij}$ and $R_{ijkl}=\varepsilon X(g_{ik}g_{jl}-g_{il}g_{jk})$ from §2; contract with $g^{rr}=-\varepsilon$ and the inverse slice block, then insert the two scalar Hessian blocks before taking the trace or null projection. For the non-warped product, pulses and bag use $g=u^{-2}m$, $P=u^{-1}\partial^2u-|du|_m^2m/(2u^2)$, $\mathrm{Ric}=2P+g\operatorname{tr}_gP$, $R=6\operatorname{tr}_gP$ and $\Gamma^a_{bc}=-(\delta^a_bu_c+\delta^a_cu_b-m_{bc}m^{ad}u_d)/u$ in Cartesian coordinates. Form $\partial_b\partial_cR-\Gamma^d_{bc}\partial_dR$ **before** restricting a transverse coordinate, insert (1), lower mixed blocks and test the actual causal cone; compare §3.3 and [R24 reduction](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L1038). These hand instructions and the rational checks do not replace an independent runnable all-profile tensor and tail bundle. Missing search histories, continuous certificates and historical raw environments remain internal-only, not publicly replayable.

**Runnable algebra for §§2, 3.3, 4.1 and 6.1.** Python 3, standard library only; pass the whole block to `python3 -I -` on standard input with assertions enabled. The polynomial keys encode powers in base 32; the largest total degree in the simplex is 16, so adding keys never carries. The first test differentiates the diagonal metric in stereographic fiber coordinates at the origin. Normalize the fiber scale to one at the test event, with quadratic form $m_3=\operatorname{diag}(\varepsilon,1,1)$ and fiber denominator $(1+\varepsilon(k/a^2)m_3(x,x)/4)^2$ using the event value of $a$. The rate and its derivative are independent base jets; the origin suffices by slice homogeneity. From metric derivatives it forms the connection and its derivative, all sixteen Ricci entries and then contracts (1) on the two mixed eigenblocks, with Hessian entries $-6U'',-6HU'$ and $\Box R=-6(U''+3HU')$; it checks (8)–(9) identically, not by random jets. In `probe`, $a,b,c,d,e$ are local Taylor **coefficients** of $q$ through order four in the offset from the chosen $x$; $J,L,M,T$ those of $J_q$ through order three. $Y,W$ are the numerators of $y_Q,\bar U$ over $K^2q^2$ and $W1,W2$ are first and second Taylor coefficients of that numerator. The four outputs clear $h_Q,g_Q,1,j_Q$ respectively, using $4\bar X\bar Y=2y_Q(\bar U-y_Q)$, with common denominator $K^4q^4$. For (37) the four printed lower controls after the five threshold pairs are $76.256,1.504,31.48907776,1.84287949\ldots$ in probe order, **degree 15** after cancellation, not degree-elevated minima. The simplex calculation uses a common positive integer scaling at each point; for each pair test the 495 signed degree-eight coefficients per slope and the 4845 degree-sixteen coefficients per determinant. Strict lower bounds follow by cross multiplication coefficient by coefficient, including pure vertices. This tests the two-point exclusions, not residual positivity on the hull or a sharp uniform deficit.

**Derivative and sign cross-checks.** In `base_der` the independent slots are $H,H',H'',H''',k/a^2,a^{-1},\alpha,\beta$, with primes in the **unit base**. Differentiate $U$ before null projection, including $(k/a^2)'=-2Hk/a^2$, and use $H^{(3)}_{ll}/(l^r)^2=4\varepsilon XY$ with the **plus** sign in $D$. Check (8) and the affine Hessian $d^2 f/d\lambda^2$ with $d/d\lambda=a^{-1}d/dr$, then (19) in **cosmic** time at $k=0$; $(\dot x_{\rm fl})^3$ is not the derivative of a cube. No division by $H$ or $Y$. For the cube after (24) the first three polynomial slots instead represent $u_1,u_2,u_3$. The simplex radiation column clears $(\sigma_0 a)^{-4}$ with exactly the same scale as the other four columns. For this calculation $d/d(\sigma_0 t)=2\tanh(\sigma_0 t)(1-x)d/dx$ on functions of $x$, so the second derivative operator is $2(1-x)(1-3x)\partial_x+4x(1-x)^2\partial_x^2$.

The non-warped product check computes directional jets of $U_P$ from $t_P$ and $j=t_P+v_P-2w_P$ via $(3\sqrt{t_P j}+j)/4$, then multiplies the two factors before taking second derivatives. It compares $d_P,j_P,k_P,e_P$ of §3.3 in the null basis, including a transverse direction and mixed derivative by polarization. This part uses **floating samples only**; it cannot replace the uniform moving-frame and horizon arguments, nor the two separate affine-end tests. It is independent of the code for the polynomial inequalities.

The last polynomial test reproduces the **local** speed III contact exclusion on the two specified dyadic cells, not their global selection. It builds the density and null factor from the same scale speed, converts to Bernstein coefficients by $b_j=\sum_{i\le j}p_i\binom ji/\binom ni$, then follows each cell’s 22 binary digits by midpoint subdivision. Opposite endpoint signs and a positive derivative isolate a simple zero in each tested cell; the obstruction stays strictly positive throughout. The original global minimization and integration error budget are separate. The v9 reports linked above supply separate runnable global selection checks for the quoted intervals; their code was not executed for this revision.

```python
from fractions import Fraction as R
from math import comb
class P(dict):
    def __add__(a,b):
        r=P(a)
        for k,c in poly(b).items(): r[k]=r.get(k,0)+c
        return r
    __radd__=__add__
    def __neg__(a): return (-1)*a
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return (-a)+b
    def __mul__(a,b):
        r=P()
        for i,v in a.items():
            for j,w in poly(b).items(): r[i+j]=r.get(i+j,0)+v*w
        return r
    __rmul__=__mul__
def poly(b): return b if isinstance(b,P) else P({0:b})
# Exact mixed blocks. B=U', C=U'', h=H, X and Y as in (5).
h,X,Y,B,C,alpha,beta=[P({32**i:1}) for i in range(7)]
for e in (1,-1):
    u=Y+2*X; Rg=6*e*u
    n=3*e*(X+Y); t=e*(3*X+Y)
    # g_ii and g^ii agree at this point. Base index 0, fiber indices 1..3.
    sig=(-e,e,1,1); axes=range(4); curvature=X-h*h
    def dg(i,j,r):
        return 2*sig[i]*h if i==j!=0 and r==0 else 0
    def ddg(i,j,r,s):
        if i!=j or i==0 or r!=s: return 0
        if r==0: return 2*sig[i]*(Y+curvature+2*h*h)
        return -e*curvature*sig[i]*sig[r]
    def gamma(i,j,l):
        return R(sig[i],2)*(dg(i,j,l)+dg(i,l,j)-dg(j,l,i))
    def dgamma(i,j,l,r):
        return (R(sig[i],2)*(ddg(i,j,l,r)+ddg(i,l,j,r)-ddg(j,l,i,r))
                -sig[i]*dg(i,i,r)*gamma(i,j,l))
    for j in axes:
        for l in axes:
            ric=sum(dgamma(i,j,l,i)-dgamma(i,i,j,l)+sum(
                gamma(i,i,m)*gamma(m,j,l)-gamma(i,l,m)*gamma(m,i,j)
                for m in axes) for i in axes)
            expected=sig[j]*(t if j else n) if j==l else 0
            assert not any(poly(ric-expected).values())
    def residual(lam,hess):
        h1=2*hess+12*(C+3*h*B)+Rg*Rg*R(1,2)-2*Rg*lam
        h3=lam*lam-R(2,3)*Rg*lam-R(1,2)*(n*n+3*t*t)+Rg*Rg*R(1,4)
        return lam-Rg*R(1,2)+alpha*h1*R(1,6)+beta*h3
    pi=-e*residual(n,-6*C); null=pi+e*residual(t,-6*h*B)
    F=1-2*e*(alpha*u+beta*X)
    assert not any((pi-(3*X-3*e*beta*X*X+e*alpha*(3*Y*u-6*h*B))).values())
    assert not any((null+2*Y*F-2*e*alpha*(C-h*B)).values())

    # Trace and divergence without dividing by the rate, also at a turn.
    trace=-e*pi+3*e*(null-pi)
    assert not any((trace+Rg-6*alpha*(C+3*h*B)-12*beta*X*(X+Y)).values())
    xp=2*h*Y; yp=B-2*xp
    pip=3*xp-6*e*beta*X*xp+e*alpha*(3*yp*u+3*Y*B-6*(Y+curvature)*B-6*h*C)
    assert not any((pip+3*h*null).values())

# Differentiate the curvature jets before specializing k or taking a turn.
H0,H1,H2,H3,Kx,inv,al,be=[P({32**i:1}) for i in range(8)]
def base_der(p):
    dp=P()
    for key,val in p.items():
        assert not (key//32**3)%32  # no fourth derivative of H is needed
        for i,rate in [(0,H1),(1,H2),(2,H3),(4,-2*H0*Kx),(5,-H0*inv)]:
            unit=32**i; power=(key//unit)%32
            if power: dp=dp+P({key-unit:power*val})*rate
    return dp
def zero(p): assert not any(p.values())
for curvature in (Kx,0):
    xx=H0*H0+curvature; yy=H1-curvature; uu=yy+2*xx
    du=base_der(uu); ddu=base_der(du); dy=base_der(yy)
    zero(du-dy-4*H0*yy)
    for sign in (1,-1):
        f0=1-2*sign*al*uu; F0=f0-2*sign*be*xx
        aff2=inv*base_der(inv*base_der(f0))
        zero(aff2+2*sign*al*inv*inv*(ddu-H0*du))
        null0=-2*yy+2*sign*al*(ddu-H0*du+2*uu*yy)+4*sign*be*xx*yy
        zero(null0+2*F0*yy-2*sign*al*(base_der(dy)+3*H0*dy+4*yy*(H1-H0*H0)))
        if curvature or sign<0: continue
        cube=inv*inv*inv; b9=be+9*al
        om=cube*(2*H0-R(4,3)*b9*H0*H0*H0-2*al*(H2+6*H0*H1))
        qf=cube*(1+3*al*(H1+R(9,2)*H0*H0)); dx=base_der(inv)
        zero(base_der(om)-cube*(-null0-6*xx+4*b9*xx*xx))
        zero(base_der(qf)+R(3,2)*om-(R(117,2)*al+2*be)*dx*dx*dx)

# Endpoint of the Schur complement in the variable-multiplier band.
from itertools import product
u1,u2,u3=[P({32**i:1}) for i in range(3)]
Tm=R(41,20); Jm=Tm/(5*(1+Tm)); qm=R(1,3)+R(161,300)*u1
tm=qm*u2; nm=tm+((1+qm)*R(1,2)-tm)*u3; zm=1+tm-2*nm
Lm=1+qm+Tm*(qm-tm)
first=2*Lm-Tm*(1+qm)*(nm+zm-Jm*(qm*(nm-3*zm)-nm*(nm-5*zm)))
cross=Tm*R(1,2)*(1+qm)*(nm-tm-Jm*nm*(qm-nm))
pol=first*(Lm-Tm*R(1,2)*tm*(1+qm))-cross*cross
deg=(6,4,4); coeff={}
for key,val in pol.items():
    if not val: continue
    powers=tuple((key//32**i)%32 for i in range(3))
    assert key<32**3 and all(i<=d for i,d in zip(powers,deg))
    coeff[powers]=val
controls={}
for index in product(*(range(d+1) for d in deg)):
    total=0
    for powers,val in coeff.items():
        for i,j,d in zip(powers,index,deg): val*=R(comb(j,i),comb(d,i))
        total+=val
    controls[index]=total
assert len(controls)==175 and min(controls.values())==controls[6,4,0]==R(5696427824747,1220000000000000)

rows=[(680,[1000,-820,485,-446,289,-129]),(760,[1000,-558,223,-195,109,-57]),
      (821,[1000,-388,101,-88,38,-24]),(616,[1000,-1080,868,-980,1035,-1008,669,-235]),
      (615,[1000,-1069,817,-890,898,-850,550,-194])]
def probe(q,k,x):
    s=1-x
    a,b,c,d,e=[sum(comb(j,i)*x**(j-i)*q[j] for j in range(i,len(q))) for i in range(5)]
    J=a-2*s*b; L=3*b-4*s*c; M=5*c-6*s*d; T=7*d-8*s*e
    # Y=(1-x)(J/q+2x(J/q)' - q^2/K^2); U=Y+2X
    A=J*a+2*x*(L*a-J*b)
    B=L*a+J*b+2*(L*a-J*b)+4*x*(M*a-J*c)
    C=M*a+L*b+J*c+4*(M*a-J*c)+2*x*(3*T*a+M*b-L*c-3*J*d)
    a2=a*a; k2=k*k
    Y=s*(k2*A-a2*a2)
    W=k2*(s*A+2*x*J*J)+s*a2*a2
    W1=k2*(s*B-A+2*J*J+4*x*J*L)+4*s*a2*a*b-a2*a2
    W2=k2*(s*C-B+4*J*L+2*x*(2*J*M+L*L))+s*(4*a2*a*c+6*a2*b*b)-4*a2*a*b
    D=a*W1-2*b*W
    E=2*a2*W2-4*a*b*W1+(6*b*b-4*a*c)*W
    h=4*(Y*W+s*k2*(((1-3*x)*a-x*J)*D+2*x*s*E))
    return h,2*k2*a2*Y,k2*k2*a2*a2,2*Y*(W-Y)
for k,q in rows:
    h,y,_,_=probe(q,k,R(0)); g,v,_,_=probe(q,k,R(3,10))
    assert h>0>g and y/h>R(14,100) and v/g<R(11,100)
    print(k,float(y/h),float(v/g))
A=P({1:R(37,2000)})
q=[poly(int(i==0))+A*R(b,2000)+A*A*R(c,100) for i,(b,c) in enumerate(zip(
   [-7400,16180,-2174,-1880,389],[-415,668,5020,-2246,-4027]))]
for x,sgn in [(R(0),1),(R(3,5),-1)]:
    h,y,_,_=probe(q,1,x)
    for p in (sgn*h,y+h*R(1,4)):
        assert not p[0] and max(p)<=16
        low=min(sum(p.get(j+1,0)*R(comb(i,j),comb(15,j)) for j in range(i+1)) for i in range(16))
        assert low>0
        print(float(low*R(2000,37)))
# Linear forms in the original weights, encoded as powers of base 32.
k=P({32**i:r[0] for i,r in enumerate(rows)})
q=[P({32**i:(r[1]+[0,0])[j] for i,r in enumerate(rows)}) for j in range(8)]
def hull(t):
    def scale(v):
        w=v*100**60
        assert w.denominator==1
        return w.numerator
    x0=R(t,100); val=sum(b*x0**i for i,b in enumerate(q))
    v4=val*val*val*val; rad=(1-x0)**2*v4*v4
    return [P({i:scale(v) for i,v in p.items() if v}) for p in (*probe(q,k,x0),rad)]
h,y,c,j,rad1=hull(1)
for t,lower in [(31,(790,214,19791)),(40,(4828,20300,19829))]:
    g,v,b,z,rad2=hull(t)
    norm=h*b-g*c; matter=h*v-g*y; field=h*z-g*j
    for p,n in [(h,8),(-g,8),(norm,16),(matter,16),(field,16)]:
        assert len(p)==comb(n+4,4) and min(p.values())>0
    for num,den,bound in zip((matter,field,matter),(norm,norm,field),lower):
        assert all(100000*num[i]>bound*den[i] for i in den)
    print(t,lower)
    if t==40:
        den=h*rad2-g*rad1
        assert len(den)==4845 and min(den.values())>0
        for num,target in [(field,83161898867),(matter,19569424897)]:
            ratio,key=min((R(3*num[i],4*v),i) for i,v in den.items())
            assert key==3*32**2+13*32**3 and int(10**12*ratio)==target

# Directional Taylor coefficients of both factors, in (v,w,y1,y2).
from math import sqrt
def jet(v,w,y,b):
    # Base point (v,0,0,0), direction b. Taylor triples, not raw Hessians.
    def mul(a,c): return [sum(a[i]*c[j-i] for i in range(j+1)) for j in range(3)]
    def add(a,c,k=1): return [u+k*z for u,z in zip(a,c)]
    def root(a):
        t=sqrt(a[0]); d=a[1]/(2*t)
        return [t,d,(a[2]-d*d)/(2*t)]
    x=[v,b[0],0]; r=[w,b[1],0]; d=add(x,r,2)
    p=mul(d,d)
    for u,z in zip(y,b[2:]): p=add(p,mul([u,z,0],[u,z,0]),-4)
    t=root(p); j=add(t,add(x,r,-2))
    return [u/4 for u in add(j,root(mul(t,j)),3)]
def joint(v,w,y,b):
    a=jet(v,w,y,b); c=jet(1-v,-w,[-t for t in y],[-t for t in b])
    return [sum(a[i]*c[j-i] for i in range(j+1))/cp for j in range(3)]
wp=3*sqrt(2)/4; cp=wp+0.5
for v in (0.125,0.5,0.875):
    qv=v*(1-v); y=[0,0]
    vv,ww,yy,vw=[joint(v,0,y,b) for b in ([1,0,0,0],[0,1,0,0],[0,0,1,0],[1,1,0,0])]
    u=vv[0]; shift=0.25+vv[1]*ww[1]
    got=[shift-u*(vw[2]-vv[2]-ww[2]),-2*u*ww[2],-2*u*vv[2],shift+2*u*yy[2]]
    expected=[0.25+cp*wp*(1-2*qv),cp*wp*(1-2*qv)+2*wp**2*qv,
              2*cp**2*qv,0.25+cp*wp*(1-4*qv)-cp*(1+3*wp)*(1-2*qv)]
    assert max(abs(t-z) for t,z in zip(got,expected))<1e-12

# Speed III. Here x is squared normalized rate, polynomial keys are exponents.
x=P({1:1})
speed=P({i:R(v,10**6) for i,v in enumerate([
    1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,
    -23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,
    -93687420,-100000000,60627397,100000000,-67402102])})
assert sum(speed.values())==2
g=(1-x)*speed
S=P({i:2-sum(speed[j] for j in range(i+1)) for i in range(20)})
def deriv(p): return P({i-1:i*b for i,b in p.items() if i})
def cell(p,index):
    n=max(p)
    a=[sum(p.get(i,0)*R(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
    for bit in format(index,'022b'):
        left=[]; right=[]
        while a:
            left.append(a[0]); right.append(a[-1])
            a=[(u+v)*R(1,2) for u,v in zip(a,a[1:])]
        a=left if bit=='0' else right[::-1]
    return a
for L,B,i,lo,hi in [(20431000,47254000,3429329,57500,57502),
                     (20430778,47253815,3429325,57496,57499)]:
    dens=x-R(B,10**8)*x*x+R(L,10**8)*(g*g-6*x*g-4*x*g*deriv(g))
    w=-deriv(dens); D=deriv(speed*w)+S*w
    a=cell(D,i); b=cell(deriv(D),i)
    assert a[0]<0<a[-1] and min(b)>0
    O=2*x*g*deriv(deriv(D))+(5*x-4*x*speed+3*g+6*x*deriv(g))*deriv(D)
    c=cell(O,i)
    assert R(lo,100)<min(c)<=max(c)<R(hi,100)
    print(i,lo,hi)
```

**Table B.1.** Verified Lean project provenance for Paper 1 (local comparator records, not independent third-party replays).

| Paper 1 result | Tier | Project & declaration | Receipts (plain / paranoid) | SHA-256 (`Challenge.lean` / `src/Main.lean`) |
| --- | --- | --- | --- | --- |
| **Thm 1** (A01) | `[Lean: 4D chart]` | [`anec-m2-iff`](../proofs/anec-m2-iff/) · `MasterConjecture.m2_iff` (conjuncts 1–3: full-plane NEC iff + unrestricted WEC counterexamples on $\alpha>0$, $\alpha=0\wedge\beta\ne 0$, and $\alpha<0\wedge(\beta<0\vee\beta>-6\alpha)$) | 67 / 71 | `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`<br>`1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6` |
| **Thm 2a(1)** (A08a) | `[Lean: 4D chart]` | [`anec-small-curvature`](../proofs/anec-small-curvature/) · `MasterConjecture.small_curvature_rung` (clauses 1–3) | 79 / 91 | `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`<br>`f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec` |
| **Thm 2a(2)** (A08a) | `[Lean: 4D chart]` | [`anec-effective-coupling`](../proofs/anec-effective-coupling/) · `MasterConjecture.effective_coupling_rung` (clauses 1–5: flat $\beta\ge 0$ rigidity + clause 5 $\alpha=0$ $\mathcal A_F$ chart ANEC implication, **not metric rigidity**) | 57 / 58, 60 | `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`<br>`c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc` |
| **Thm 2b(1) & Thm 3** (A09b) | `[Lean: scalar ODE]` | [`anec-frw-rigidity-kernels`](../proofs/anec-frw-rigidity-kernels/) · `FRWRigid.frw_rigidity_kernels` | 150 / 152 | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`<br>`163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |
| **Thm 4** (A07d) | `[Lean: scalar ODE]` | [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/) · `ClosedRigid.closed_rigid` | 146 / 148 | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495`<br>`42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
| **Thm 4** (A07j) | `[Lean: scalar ODE]` | [`anec-m2-gh-7`](../proofs/anec-m2-gh-7/) · `ClosedRigid2.closed_rigid2` | 160 / 167 | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8`<br>`d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` |
| **Thm 5(1)** ($[10,28]$, A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-wide`](../proofs/anec-effective-coupling-wide/) · `MasterConjecture.effective_coupling_wide` (pointwise $\mathcal A_F \wedge f>0$; uniform floor $F\ge 1/500$ `[Analytical]`) | 120 / 121 | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b`<br>`8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` |
| **Thm 5(1) & Prop. A.1** ($[7,10]$, A03f) | `[Lean: 4D chart]` | [`anec-effective-coupling-wide2`](../proofs/anec-effective-coupling-wide2/) · `MasterConjecture.effective_coupling_wide2` (1–3 closed, 4–5 static; pointwise $\mathcal A_F \wedge f>0$; floor $F\ge 1/500$ `[Analytical]`) | 155 / 161 | `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11`<br>`4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86` |
| **Prop. A.1** ($[10,28]$, A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-static-wide`](../proofs/anec-effective-coupling-static-wide/) · `MasterConjecture.effective_coupling_static_wide` (pointwise $\mathcal A_F \wedge f>0$; floor $F\ge 1/500$ `[Analytical]`) | 123 / 128 | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71`<br>`b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` |
| **Thm 6** (A04; three negations only) | `[Lean: 4D chart]` | [`anec-m2gh-u3-all`](../proofs/anec-m2gh-u3-all/) · `MasterConjecture.m2gh_open_neg_all` | 141 / 142 | `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`<br>`ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` |
| *Cross-track ref.* (**A02c**, Track B) | `[Lean: 4D chart]` | [`anec-wgh-mirror`](../proofs/anec-wgh-mirror/) · `MasterConjecture.wgh_mirror` (non-FRW $\alpha>0,\beta<-3\alpha/2$, $\mathcal A_{\rm small}\wedge\mathcal A_{\rm gh}$) | 374 / 376 | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5`<br>`b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |
| Cauchy ranges (§3.2) | `[Lean: 4D chart]` | [`anec-m2-globally-hyperbolic`](../proofs/anec-m2-globally-hyperbolic/Challenge.lean) · `MasterConjecture.m2_globally_hyperbolic` | 82 / 93 | `b4b0cfa0dc0376b126916133585b9bd6fe77f6a7a6dcdd10b2dc81933d3e444b`<br>`c4a23a1d929d029ae0f046f8c6e803be6445dbd6d4d6bf016379cfbb1a25810c` |
| U1: N and W | `[Lean: 4D chart]` | [`anec-m2gh-open`](../proofs/anec-m2gh-open/Challenge.lean) · `MasterConjecture.m2gh_open` | 92 / 98 | `b118c938cc7ea372bbfdb12f0e6f6c7d1e9531db84540ca0c0796239b751ef57`<br>`db52538c72bfd9bd1e38bed1ba14fc5d869cf35a462aae600b59311bb1afe085` |
| G3: W | `[Lean: 4D chart]` | [`anec-m2gh-wec-gap`](../proofs/anec-m2gh-wec-gap/Challenge.lean) · `MasterConjecture.m2gh_wec_gap` | 170 / 171 | `ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824`<br>`ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440` |
| U4: static N | `[Lean: 4D chart]` | [`anec-m2gh-u4`](../proofs/anec-m2gh-u4/Challenge.lean) · `MasterConjecture.m2gh_static` | 110 / 112 | `f29570a849066d1fcfd04bc5723659ec9d8b9804c9bc9e4bfd4a64a506f10f9d`<br>`35f8c7bc22d77594c97cc8eff7030e38a7ad5e296e7c2e1062b1493811485df8` |
| Unrestricted W union; HW3 in proof | `[Lean: 4D chart]` | [`anec-m2-wec-final`](../proofs/anec-m2-wec-final/Challenge.lean) · `MasterConjecture.m2_wec_final` | 85 / 90 | `761d963e355d90398cdc966d49d7535e8f471381361f767a2024669cf264f729`<br>`1f267ebe4a371e4a20871876c71bbaacd6bfba92976453c93251c2c9c9702c28` |
| A07i: throat W | `[Lean: 4D chart]` | [`anec-m2gh-wedge`](../proofs/anec-m2gh-wedge/Challenge.lean) · `MasterConjecture.m2gh_wedge` | 164 / 184 | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d`<br>`4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| A07h.1: pure negative Euler N | `[Lean: 4D chart]` | [`anec-corner-nec-gh`](../proofs/anec-corner-nec-gh/Challenge.lean) · `MasterConjecture.corner_nec_gh` | 166 / 185 | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c`<br>`9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |
| A07l: shifted-wave W and N | `[Lean: 4D chart]` | [`anec-m2gh-dswave`](../proofs/anec-m2gh-dswave/Challenge.lean) · `MasterConjecture.m2gh_ds_wave` | 176 / 186 | `085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde`<br>`cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1` |
| A02: small + Cauchy N | `[Lean: 4D chart]` | [`anec-wgh-full`](../proofs/anec-wgh-full/Challenge.lean) · `MasterConjecture.wgh_full` | 139 / 140 | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242`<br>`af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| R22: W + all-null data | `[Lean: 4D chart]` | [`anec-wedge-bag`](../proofs/anec-wedge-bag/Challenge.lean) · `MasterConjecture.wedge_bag_acomplete` | 188 / 190 | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`<br>`b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

Plain receipt order (IDs in Table B.1): 57, 67, 79, 82, 85, 92, 110, 120, 123, 139, 141, 146, 150, 155, 160, 164, 166, 170, 176, 188, 374. These order recorded checks, not private revisions. In particular `anec-effective-coupling-wide2` uses 27 split modules; acceptance 155/161 is distinct from failed attempt 177 (attempt IDs are not receipt IDs). The bag imports its supporting modules; the separate auxiliary kernel is not being used as a substitute for its chart root. No listed acceptance certifies the Table 2 synthesis, a choice of state, or the new analytical bounds.

**Scope of the evidence.** The [flat amplitude statement](../proofs/anec-small-curvature/Challenge.lean#L229-L240) tests real eigenvalues, not components. The [coupling statement](../proofs/anec-effective-coupling/Challenge.lean#L239-L246) is pointwise and rank restricted. The [two scalar kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38-L61) separate the conditional signs at lines 45–46 from the global sign at 59. The [product selector](../proofs/anec-corner-cert/comparator.json) and [receipts](../proofs/anec-corner-cert/receipts.json) concern four scalar clauses only (§3.3); 352 precedes 355. A frozen statement with a proof hole is a specification; compare the named Main solution and its full imports. Neither accepted modes nor the public comparison supply an ordered record of earlier private statements, proof edits and unsuccessful attempts. The calculations here reproduce reductions and checks on supplied profiles, not their original numerical searches. The source audits and analytical companion arguments are evidence of different kinds; none independently verifies this synthesis.

**Open external blockers (R1, R8, S11a).** Three external verification gates remain explicitly open before any submission:

1. **Independent clean replay (R1 / S12b):** As documented in [`research/proofs.md`](../proofs.md), historical comparator logs emitted a stale-manifest warning: `lake-manifest.json` records `inputRev = "v4.35.0"` while `lakefile.toml` pins the full Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (matching the manifest's resolved `rev`). Public backfilled snapshots are **not** independent clean replays and do not authenticate pre-export chronology. Clean independent replay of all Table B.1 dependencies on the pinned toolchain without updating manifests—plus preservation of raw replay logs—remains required. Furthermore, every claim tagged `[Computer-assisted / Analytical]` (including the [v2 first](frw-anec-classification.review.md) and [second](frw-anec-classification.review2.md) A03i 2D Bernstein sign comparisons, later [sharp floor](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md#L502-L547) and height/homothety bridge) or `[Analytical]` (including all tensor reductions for scalar-ODE roots, global $\mathbb R\times S^3$ / $\widetilde{\mathrm{AdS}}_3$ / $\mathbb H^3$ completeness and inextendibility proofs, the uniform floor $F\ge 1/500$ and Bernstein DEC/scale/radiation-tolerance/Casimir calculations, the closed-cosh WEC+DEC cover, Eq. (39), A07j.3, and A08a.6–10) lies outside the Lean kernel certificates. Required historical evidence includes the ordered statement and proof edits, archived imports and binaries, failed runs and unfiltered warnings. The executable algebra above does not reconstruct the original searches, all transverse neighborhoods, all two-variable enclosures or the transfer and contact certificates.
2. **Human specialist review (R8 / S12c):** All reviews to date are agent reviews, not peer review. **Independent human specialist review in quantum field theory on curved spacetime**—covering the physical scheme normalization, radiation-transfer/state caveats, and analytical proofs—is required before external submission.
3. **Historical primary equations (S11a / S11a.1 & S11b.1):** Full primary text and equations remain unobtained for Brown–Cassidy [8], Fischetti–Hartle–Hu [14], Starobinsky 1980 [13] (Starobinsky 1981 [15] was reported checked previously), and Anderson I–II [17, 18]. The 1981 scan [15] is distinct from [13]. The [16] facsimile (SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`) supports the **scalar** comparison in §§1.4, 5.3; authoritative resolution of the spinor prefactor in (8) remains open. [20] and uninspected equations are unchecked here. The lower erratum [19] and the scans [26, p. 3730] and [27, pp. 1954, 1957–58] were inspected at the locations in §1.4; these resolve the printed lapse power and contraction, not [17] or a covariant action identity. In the [28] preprint, (3.12) subtracts the radiation correction whereas the first-order line of (3.14) adds it; the journal printing remains unmatched. No priority or full equation agreement is inferred.

---

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/abs/0705.3193), *Phys. Rev. D* **76**, 064001 (2007).
2. É. É. Flanagan and R. M. Wald, [Does back reaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/abs/gr-qc/9602052), *Phys. Rev. D* **54**, 6233–6283 (1996).
3. E.-A. Kontou and K. D. Olum, [Proof of the averaged null energy condition in a classical curved spacetime using a null-projected quantum inequality](https://arxiv.org/abs/1507.00297), *Phys. Rev. D* **92**, 124009 (2015).
4. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Class. Quantum Grav.* **37**, 193001 (2020).
5. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/abs/2510.13971), *Phys. Rev. D* **113**, 083530 (2026).
6. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/abs/2605.18965), arXiv:2605.18965v2 (2026).
7. A. Zhang and Y. Zhou, [How much averaged null energy must an anisotropic bounce violate?](https://arxiv.org/abs/2608.29556), arXiv:2608.29556v4 (2026).
8. L. S. Brown and J. P. Cassidy, [Stress tensors and their trace anomalies in conformally flat space-time](https://doi.org/10.1103/PhysRevD.16.1712), *Phys. Rev. D* **16**, 1712–1716 (1977).
9. C. P. Herzog and K.-W. Huang, [Stress tensors from trace anomalies in conformal field theories](https://arxiv.org/abs/1301.5002), *Phys. Rev. D* **87**, 081901 (2013).
10. D. M. Hofman, D. Li, D. Meltzer, D. Poland, and F. Rejon-Barrera, [A proof of the conformal collider bounds](https://arxiv.org/abs/1603.03771), *JHEP* **06** (2016) 111.
11. L. Grisa and O. Pujolàs, [Dressed domain walls and holography](https://arxiv.org/abs/0712.2786), *JHEP* **06** (2008) 059.
12. S. W. Hawking, T. Hertog, and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/abs/hep-th/0010232), *Phys. Rev. D* **63**, 083504 (2001).
13. A. A. Starobinsky, [A new type of isotropic cosmological models without singularity](https://doi.org/10.1016/0370-2693(80)90670-X), *Phys. Lett. B* **91**, 99–102 (1980).
14. M. V. Fischetti, J. B. Hartle, and B. L. Hu, [Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries](https://doi.org/10.1103/PhysRevD.20.1757), *Phys. Rev. D* **20**, 1757–1771 (1979).
15. A. A. Starobinsky, [Evolution of small perturbations of isotropic cosmological models with one-loop quantum gravitational corrections](http://jetpletters.ru/ps/1520/article_23236.pdf), *JETP Lett.* **34**, 438–441 (1981).
16. S. G. Mamaev and V. M. Mostepanenko, [Isotropic cosmological models determined by vacuum quantum effects](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), *Sov. Phys. JETP* **51**, 9–13 (1980), pp. 10–11, (1)–(6), (8), (10), (12), (15), (18).
17. P. R. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://doi.org/10.1103/PhysRevD.28.271), *Phys. Rev. D* **28**, 271–285 (1983).
18. P. R. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe. II](https://doi.org/10.1103/PhysRevD.29.615), *Phys. Rev. D* **29**, 615–627 (1984).
19. P. R. Anderson, [Erratum: Effects of quantum fields on singularities and particle horizons in the early universe](https://doi.org/10.1103/PhysRevD.28.2695.2), *Phys. Rev. D* **28**, 2695 (1983).
20. T. Azuma and S. Wada, Classification of spatially flat cosmological solutions in the presence of the cosmological constant and backreaction of conformally invariant quantum fields, *Prog. Theor. Phys.* **75**, 845–861 (1986).
21. E. D. Carlson, P. R. Anderson, J. R. Einhorn, B. Hicks, and A. J. Lundeen, [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/abs/1607.01699), *Phys. Rev. D* **95**, 044012 (2017).
22. W. Cesar e Silva and I. L. Shapiro, [Bounce and stability in the early cosmology with anomaly-induced corrections](https://arxiv.org/abs/2012.10554), *Symmetry* **13**, 50 (2021).
23. W. Cesar e Silva and I. L. Shapiro, [Semiclassical bounce with strong minimal assumptions](https://arxiv.org/abs/2402.18785), *Phys. Rev. D* **110**, 043540 (2024).
24. W. Cesar e Silva, N. R. Bertini, and I. L. Shapiro, [Low-energy limit in the anomaly-induced action and the semiclassical cosmological bounce](https://arxiv.org/abs/2608.09720), arXiv:2608.09720 (2026).
25. L. Gao, P. R. Anderson, and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), *Phys. Rev. D* **108**, 105011 (2023).
26. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](https://doi.org/10.1103/PhysRevD.41.3720), *Phys. Rev. D* **41**, 3720–3732 (1990).
27. J. Z. Simon, [No Starobinsky inflation from self-consistent semiclassical gravity](https://doi.org/10.1103/PhysRevD.45.1953), *Phys. Rev. D* **45**, 1953–1960 (1992).
28. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Phys. Rev. D* **47**, 1339–1355 (1993).
29. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2), *Phys. Rev. D* **81**, 024039 (2010).
30. J. Santos, J. S. Alcaniz, M. J. Rebouças, and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Phys. Rev. D* **76**, 083513 (2007).
31. S. Capozziello, F. S. N. Lobo, and J. P. Mimoso, [Energy conditions in modified gravity](https://arxiv.org/abs/1312.0784), *Phys. Lett. B* **730**, 280–283 (2014).
32. S. Capozziello, F. S. N. Lobo, and J. P. Mimoso, [Generalized energy conditions in extended theories of gravity](https://arxiv.org/abs/1407.7293), *Phys. Rev. D* **91**, 124019 (2015).
33. C. Barceló and M. Visser, [Scalar fields, energy conditions, and traversable wormholes](https://arxiv.org/abs/gr-qc/0003025), *Class. Quantum Grav.* **17**, 3843–3864 (2000).
34. G. J. Galloway, [Maximum principles for null hypersurfaces and null splitting theorems](https://arxiv.org/abs/math/9909158), *Ann. Henri Poincaré* **1**, 543–567 (2000).
35. C. J. Fewster and G. J. Galloway, [Singularity theorems from weakened energy conditions](https://arxiv.org/abs/1012.6038), *Class. Quantum Grav.* **28**, 125009 (2011).
36. C. J. Fewster and E.-A. Kontou, [A new derivation of singularity theorems with weakened energy hypotheses](https://arxiv.org/abs/1907.13604), *Class. Quantum Grav.* **37**, 065010 (2020).
37. T. Jacobson, G. Kang, and R. C. Myers, [Increase of black hole entropy in higher curvature gravity](https://arxiv.org/abs/gr-qc/9503020), *Phys. Rev. D* **52**, 3518–3528 (1995).
38. J. S. Case, [Singularity theorems and the Lorentzian splitting theorem for the Bakry–Émery–Ricci tensor](https://arxiv.org/abs/0712.1321), *J. Geom. Phys.* **60**, 477–490 (2010).
39. G. J. Galloway and E. Woolgar, [Cosmological singularities in Bakry–Émery spacetimes](https://arxiv.org/abs/1312.3410), *J. Geom. Phys.* **86**, 359–369 (2014).
40. E. Woolgar and W. Wylie, [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/pdf/1707.09058v2), *J. Geom. Phys.* **132**, 131–145 (2018).
41. S. Gao and R. M. Wald, [Theorems on gravitational time delay and related issues](https://arxiv.org/abs/gr-qc/0007021), *Class. Quantum Grav.* **17**, 4999–5008 (2000).
42. F. Leblond, D. Marolf, and R. C. Myers, [Tall tales from de Sitter space I: Renormalization group flows](https://arxiv.org/abs/hep-th/0202094), *JHEP* **06** (2002) 052.
43. G. J. Galloway and D. A. Solis, [Uniqueness of de Sitter space](https://arxiv.org/abs/gr-qc/0703131), *Class. Quantum Grav.* **24**, 3125–3138 (2007).
44. Å. Folkestad and S. Hernández-Cuenca, [Conformal rigidity from focusing](https://arxiv.org/abs/2106.09037), *Class. Quantum Grav.* **38**, 215005 (2021).
45. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/abs/hep-th/0602260), *Phys. Rev. Lett.* **96**, 191301 (2006).
46. O. Pujolàs, [Strongly coupled radiation from moving mirrors and holography in the Karch–Randall model](https://arxiv.org/abs/0809.0005), *JHEP* **12** (2008) 057.
47. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/abs/1211.4628), arXiv:1211.4628 (2012).
48. G. J. Galloway, E. Ling, and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Commun. Math. Phys.* **359**, 937–949 (2018).
49. A. N. Bernal and M. Sánchez, [Smoothness of time functions and the metric splitting of globally hyperbolic spacetimes](https://arxiv.org/pdf/gr-qc/0401112#page=2), *Commun. Math. Phys.* **257**, 43–50 (2005), Theorem 1.1.
50. E. Ling, A. Ohanyan and E. Woolgar, [The Penrose singularity theorem, MOTS stability, and horizon topology in weighted spacetimes](https://arxiv.org/pdf/2510.26675v1), (1.1), Thm 3.1(i), pp. 9–12.
51. S. Mukherjee et al., [Emergent universe in Starobinsky model](https://arxiv.org/pdf/gr-qc/0505103v1), pp. 3–4, (6)–(9), and [p. 6, (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=6).
52. A. A. Saharian et al., [Cosmological evolution with negative energy densities](https://arxiv.org/pdf/2205.01619v3), (21)–(24), p. 9.
53. K. Sanders, [Static symmetric solutions of the semi-classical Einstein-Klein-Gordon system](https://arxiv.org/pdf/2007.14311v2), (21)–(24), Thm 3.1.
54. E.-A. Kontou and P. Meda, [Semiclassical homogeneous gravitational collapse of a conformally coupled field: an initial value problem approach](https://arxiv.org/pdf/2612.37425v1), (67), (69a), (79), Prop. 3.1, (119)–(121).
55. S. Jalalzadeh, [Conformal Casimir energy and the tunneling exponent of a closed universe](https://arxiv.org/pdf/2612.15761v1), (4.1)–(4.5), (4.15).
56. H. Gottschalk, N. Rothe and D. Siemssen, [Special cosmological models derived from the semiclassical Einstein equation on flat FLRW space-times](https://arxiv.org/pdf/2112.15050v2), pp. 8–10, (19)–(23), Thm 1.
57. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2), Def. 1.1, Lemmas 2.1, 2.3–2.4, Props. 3.1–3.2.
