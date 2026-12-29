# Rigidity and Violation of Achronal Null Energy in Friedmann and Warped-Product Cosmologies with a Local Conformal-Anomaly Stress

Version 5 · Track A · R23

## Abstract

For the exact unreduced law $G=D+T^Q$ in four dimensions, assume a smooth positive flat Friedmann scale on the whole cosmic axis, full Euclidean slices, one two-sided complete affine null geodesic and **global** residual null energy condition (NEC). The chart is Minkowski if the scalar/spectral amplitude is at most $9/11$, or if $\beta\ge0$ and the null Ricci coefficient $F$ is positive. For $\beta+9\alpha\le0$, global NEC makes the corrected expansion (18) nonincreasing; bounded expansion or absolutely integrable affine contraction suffices for staticity. Varying both real coefficients and all smooth nonstatic profiles under the initial hypotheses gives the analytical bracket $(2313/1171,2493/1001)$ in (24), refined in the flat companion (§4.1), not a certified sharp threshold.

For $\alpha>0$, $F>0$ and residual NEC both restricted to $Y>0$ force null convergence in whole-axis FRW. For $\alpha<0$, $\beta/|\alpha|>2$, whole cosmic time, full round slices, a null line, global NEC and $F\ge1/2$ force de Sitter. In contrast, for ratios $7$–$28$ a hemisphere chart admits negative **Einstein** average with residual weak energy and $F\ge1/500$. The chart is incomplete; the full-sphere extension is complete by a separate analytical argument. The examples cost amplitude $>1.8$ and normalized second derivative $>3.76$. Both coefficients negative allow open cosmological-constant bounces. Every nonzero pair admits a finite negative achronal average with unrestricted residual weak energy and, separately, with residual NEC and Cauchy chart time. The pure negative Euler ray illustrates the scope: the integrable implication holds in whole-axis FRW but fails on a Cauchy chart. These are results about an effective tensor law, not a quantum state, a controlled approximation or a negative matter average.

---

## 1. Introduction, local model, and scope of the phase map

In self-consistent semiclassical gravity, the stress tensor whose null average is tested must source the very geometry that determines the null geodesic and its causal structure. Graham and Olum [1, Condition 1] proposed the **achronal averaged null energy condition (ANEC)** as a self-consistent principle in the physical regime of semiclassical gravity, building on perturbative backreaction studies by Flanagan and Wald [2] (see also Kontou and Olum [3] for curved-spacetime proofs from quantum energy inequalities and Kontou and Sanders [4] for a broader review of energy conditions in general relativity and QFT). In Friedmann cosmology, Burwig and Easson [5, 6] give a kinematic obstruction for the *total* Einstein tensor: nonstatic geodesically complete flat ($k=0$) and open ($k=-1$) FRW spacetimes cannot obey affine ANEC, leaving the closed ($k=+1$) branch uniquely compatible with total affine ANEC among those nonstatic FRW branches. A negative average of $G$ need not be a negative matter average.

For comparison, [7, §VI, Theorem 1] treats Bianchi I on a Cartesian cover: null convergence on one two-sided complete null geodesic and on a null direction with spatial part in the kernel of its conserved momentum at each time forces staticity. Neither assumption there is a sign on $D$. In [6, (2.4)–(2.5), Thm 1 (3.4)–(3.5)] the flat/open Einstein integral uses independent endpoint limits and may be $-\infty$; (3) below requires absolute integrability.

Here we answer the sharper dynamical question for a prescribed four-dimensional local conformal-anomaly stress $T^Q[\alpha,\beta;g]$: **when does imposing the pointwise null energy condition only on the residual tensor $D = G - T^Q$ force geometric null convergence or achronal ANEC, and where do counterexamples survive?** Because $T^Q$ contains fourth-order metric derivatives, the residual null projection differentiates one curvature factor ($f = 1 - \alpha R/3$) while multiplying the null Ricci tensor by another ($F = f - 2\varepsilon\beta X$). That mismatch ($f \ne F$ whenever $\beta X \ne 0$) organizes the entire phase diagram—with complete flat-FRW rigidity (Theorems 2a–2b) serving as the central benchmark where both signs of $\alpha$ are controlled on full $\mathbb R\times\mathbb R^3$ charts, bounded against all-curvature tachyonic rigidity (Theorem 3), closed-FRW two-end calibrations (Theorem 4), closed physical-$\beta>0$ bounces (Theorem 5), and segregated unphysical-$\beta<0$ constructions (Theorem 6 and Appendix A).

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
2. **Scalaron trace-operator sign ($\alpha < 0$ vs. $\alpha > 0$).** At $\beta = 0$, the field equation $D = G + (\alpha/6)H^{(1)}$ comes from the Jordan-frame metric Lagrangian $f_{\rm act}(R) = R - (\alpha/6)R^2$, whose trace is $\operatorname{tr} D = -R - \alpha\Box R = \alpha(\ddot R + 3H\dot R - \alpha^{-1}R)$ in FRW. With the trace source $\operatorname{tr} D$ held fixed, the homogeneous trace operator carries mass-squared $M^2 = -1/\alpha$ (a sign comparison for fixed trace source, not an independent linear-stability spectrum for arbitrary $D$). Thus **$\alpha < 0$ is the non-tachyonic Starobinsky sign** ($f_{\rm act}''(R) = -\alpha/3 > 0$, $M^2 > 0$ by the displayed trace equation), where curvature can bounce smoothly in closed FRW (Theorem 5) unless obstructed by a calibration (Theorem 4); conversely, **$\alpha > 0$ is the tachyonic-scalaron sign** ($M^2 < 0$, realized at $\Delta\alpha = 0$ by a single real conformal scalar), a sign label, not a stability derivation; Theorem 3 separately rules out positive $Y$ excursions under its hypotheses on $\mathbb R$.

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
| $r, a(r), H$ | Base coordinate ($t$ FRW, $s$ static), warp/scale factor $a>0$, rate $a'/a$ | $w$ (A01), $b$ (A03 §6) |
| $X, Y, U$ | $H^2 + k/a^2$, $H' - k/a^2$, $Y + 2X$ ($R = 6\varepsilon U$, $R_{ll} = -2Y(l^r)^2$) | $F$ for $U$ (A01); $W$ for $U$ (A03) |
| $\lambda_{\rm n}, \lambda_{\rm t}, P, \mu, c_{\rm Sch}$ | Mixed Ricci eigenvalues $3\varepsilon(X+Y), \varepsilon(3X+Y)$; Schouten $P=\mu g+c_{\rm Sch}\,\omega\otimes\omega$, $\mu=\tfrac12\varepsilon X$ | $A, B$ (A08a); $\lambda_t, \lambda_s$ (A07d) |
| $f, F$ | $1 - \alpha R/3 = 1 - 2\tilde\alpha U$ and effective null-Ricci coupling $f - 4\beta\mu = f - 2\tilde\beta X$ | $f_R, J$ (A01); $F_{\rm eff}$ (A04) |
| $\Pi, p, N$ | Normal residual $D_{rr}$ ($\rho$ in FRW), FRW pressure $p$, null coefficient $N$ in (8), equal to $D_{ll}/(l^r)^2$ only for $l^r\ne0$ | $\rho, P$ (A04, A07d) |
| $W_{\rm fl}, Z, \Omega_{\rm fl}, Q_{\rm fl}, J_{\rm fl}$ | Theorem 2a/2b flat cubic-corrected expansion, Riccati variable, Part II pair, and $a^3\Omega_{\rm fl}$ | $W, Z, J$ (A08a); $\Omega, Q$ (A09b II) |
| $P_0, r_Y, E, v_s$ | Theorem 3 (A09b I) blowup variables: $a^4 Y$, $(\dot Y + 4HY)/a$, $X + Y/2$, $Ha$ | $r, w$ (A09b §2) |
| $\eta, (\eta_-,\eta_+), v, u, T_\eta$ | Theorem 4 closed conformal time/strip $\subseteq(-\pi/2,\pi/2)$, $v=1/a$, $u=v'$, $\tan\eta$ | $(p,q), T$ (A07d, A09b §4) |
| $W_{\rm cl}, C_\star, \Xi, B, B_s, Q_s$ | Theorem 4 calibration defect $u+vT_\eta$, $2\beta+4\alpha$, $\Xi$, boundary functionals & shifted bracket | $W, C, B, Q_H$ (A07d, A07j, A09b §4) |
| $\varrho, \sigma_0, q(x), u_*, b_*, z_{\rm sc}$ | Theorem 5 closed ratio $\beta/\lvert\alpha\rvert$ ($\alpha<0$), rate, polynomial in $x=\tanh^2(\sigma_0 t)$, $(\lvert\alpha\rvert\sigma_0^2, \beta\sigma_0^2)$, $\arcsin(\tanh\sigma_0 t)$ | $\chi, c, u, B, z$ (A03, A09b) |
| $c_*, A_{\rm amp}, D_{\max}, D_j, D_j^{(\alpha)}, D_j^{(\beta)}$ | Joint amplitude $\sup\max(\lvert\alpha R\rvert,\max_i\lvert\beta\lambda_i\rvert)$ ($c_*$ flat, $A_{\rm amp}$ general); active scale $D_{\max}=\max(\lvert\alpha\rvert,\lvert\beta\rvert)$; derivative ratios $D_j=D_{\max}^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$ ($j=1,2$) with $\alpha$- and $\beta$-scale components $D_j^{(\alpha)}, D_j^{(\beta)}$ | $c_*, A, D_j$ (A08a, A09b, A07d) |
| $\sigma, r_{\rm op}, \tau_s, L_{\rm ode}, \mathcal F_{\rm ode}, V_{\rm ode}$ | Theorem 6 open-FRW ($\alpha,\beta<0$) scale $\sqrt{-\alpha}$, ratio $\beta/\alpha>0$, $t/\sigma$, constraint, ODE RHS, Lyapunov | $s, r, L, F, V$ (A04) |
| $\chi_{\rm vec}, \kappa, \Delta\alpha, C_r, \Lambda_{\rm sp}$ | Vector trace weight ($-18$ or $+12$), full $R^2$ action coeff. ($\Delta\alpha=-96\pi G_{\rm N}\kappa$), shift, radiation const. $C_r/a^4$, heuristic species scale $M_{\rm P}/\sqrt{n}$ | $\chi, \eta, K$ (A01, A07d, A08a) |
| $m_{\rm M},\phi,\phi_{\rm sc},V$ | Minkowski metric, chart map, canonical scalar, its potential | $V(\phi_{\rm sc}(t))$ is the value along the orbit |
| $m_{\rm Ric},K_m,L_{\rm Hdy},S_{\rm bd}$ | Riccati ratio (16), multiplier cutoff, Hardy offset, common clause-5 bound | distinct from $K$ in (34) and endpoint $L_0$ in (13) |
| $y_{\rm fl},x_{\rm sp},P_{\rm sp},z_{\rm fl}$ | normalized flat rate, its square, speed polynomial, $\arcsin y_{\rm fl}$ | $x$ in §5.1 instead means $\tanh^2(\sigma_0 t)$ |

The norms in Table 1 are **global** along the unit base $r$ (cosmic time or proper distance); use $D_j=0$ for $Y\equiv0$, and no finite ratio claim for an unbounded denominator. A component superscript substitutes that coefficient's absolute value for $D_{\max}$. A joint test below means $A_{\rm amp}\le9/11$ **and** $D_1,D_2\le1/10$; it is not a pointwise relative test in the tails. No $Y$ is defined for a general chart; for a separate comparison fix the orthonormal frame (adapted comoving or wall frame for (4), conformally normalized Cartesian frame for lenses) before testing $D_{\max}^{j/2}|(\nabla^j R)_{i_1\cdots i_j}|\le |R|/10$ componentwise, including zeros without division (§6.3). The componentwise bound is frame dependent; neither diagnostic is a sufficient EFT criterion. All-null completeness means extension of **every** null initial datum for all affine time, not (3)'s single tested curve.

### 1.3. Coefficient map: change one hypothesis at a time

`[Lean: 4D chart]` and `[Lean: scalar ODE]` refer only to recorded comparator conclusions (Appendix B); `[Analytical]` denotes work outside them, and `[Computer-assisted / Analytical]` a computational sign check plus a separate geometric argument. No tag includes a new independent replay. The flat comparison is the benchmark. The others are **not cumulative**: all-time FRW uses full simply connected slices, a full round line requiring $L\le\pi$; the chart columns use §1.2 and need not admit a complete extension with those properties. A full sphere is not the hemisphere chart.

**Table 2a.** R = implication (3), with metric conclusion only as stated; C = counterexample; O = not settled by the indicated arguments. All columns use global residual NEC, except the explicit W columns, which use residual WEC. All-time FRW means a smooth positive whole-axis scale, complete simply connected spatial slices and a null line, not necessarily a single chart of §1.2. Chart columns assume no symmetry. Write $\varrho=\beta/|\alpha|$ for $\alpha<0$, $b_U=-\beta/\alpha$ for $\alpha>0,\beta<0$.

| Region | Flat N | Flat W | All-time FRW N / W | Unrestricted chart N / W | Cauchy chart N | Cauchy chart W |
| --- | --- | --- | --- | --- | --- | --- |
| Origin | R static | R static | R / R | R / R | R | R |
| $\alpha>0,\ \beta\ge0$ | C | C through $9\alpha/2$ by powers, through $6.17\alpha$ by §4.1; O higher here | C / C (flat + round) | C / C | C | C (flat + A07l) |
| $\alpha>0,\ \beta<0$ | C for $b_U<9$, R otherwise | same | C / C (U1) | C / C | C | C (U1) |
| $\alpha<0,\ \beta>0$ | R through 9, C above | R (§4.1) | C / C below 1 (G3); C N above 3, C W above 4; O otherwise | C / C | C | C (G3 + A07i) |
| $\alpha<0,\ \beta\le0$ | R | R | C / C (G3 at zero, U3 below) | C / C | C | C |
| $\alpha=0,\ \beta>0$ | R static | R static | C / C (round) | C / C | C | C (A07l) |
| $\alpha=0,\ \beta<0$ | R static | R static | R / R (§4.2; integrability essential) | C / C | C (A07h.1) | O here; restricted product report §6.3 |

**Table 2b.** Independent restrictions on general charts under residual NEC. Every R survives W; C N alone leaves W open, C W implies C N. Unlisted subranges are O **here**. The last two columns test $A_{\rm amp}\le9/11$ alone and with the fixed-frame component bounds of §1.2, respectively. The lenses give C for every positive amplitude cutoff, with Cauchy time; the W strengthening for sufficiently small pulses is analytical, not the chart root. Floors include the Schouten restriction.

| Region | $F>0$ | $F\ge1/500$ | $F\ge1/2$ | Small | Small + slow |
| --- | --- | --- | --- | --- | --- |
| Origin or $\beta=0$ | R | R | R | R | R |
| $\alpha>0,\beta>0$ | O | O | O | O | O |
| $\alpha>0,\beta<0$ | C N for $7\le b_U\le28$ | same | O | C W for $b_U>3/2$ (A02c) | O |
| $\alpha<0,\beta>0$ | C W for $\varrho\ge7$ | C W on $[7,28]$ and where (38) is at least $1/500$ on its branch | O | C W for $\varrho>3/4$ (A02) | O |
| $\alpha<0,\beta<0$ | O | O | O | O | O |
| $\alpha=0,\beta\ne0$ | R (clause 5) | R | R | O | O |

**Symmetric overrides.** On complete flat FRW both small columns are R static throughout. Strict positivity and either floor give R there for $\beta\ge0$ by Theorem 2a, $\alpha>0$ by Theorem 3, and in the remaining wedge for (3) by Theorem 2b. In all-time FRW the small and joint (global $Y$ norms) tests give R for $\alpha\ge0,\beta\ge0$, also for $\beta=0$ and $\alpha=0,\beta<0$. With $\alpha>0$ either Euler sign gives R under $F>0$ and hence either floor. Otherwise retain the open cases of the chart tests unless restricted further: on the **full round line** with $\alpha<0$, small and joint give R for $\beta\le0$ and through $\varrho=51/2$ for $\beta>0$; W alone gives R for $0<\varrho\le17/6$. The **half-floor without prior end data** in §4.3 uses $\varrho>2$, i.e. $C_\star>0$, not an arbitrary hemisphere or the entire negative-$\alpha$ half-plane. Theorem 5's round C examples persist on the sphere. Neither the static mirror nor the small lenses supply joint C.

For the flat R entries at $\beta+9\alpha\le0$, integrability is already in (3); staticity without it uses e.g. bounded $H$, not a conclusion of (19) alone for unbounded nonintegrable profiles; see the separate end argument reported in §4.1. For $\alpha\ge0,\beta\ge0$ the small test gives $F>0$ on $Y>0$: if $X>0$ use $3(X+Y)=\lambda_{\rm n}$, otherwise the Euler term helps. At $\alpha=0$ use $N=-2FY$ directly. For general charts with $\alpha=0$ and $\mathcal A_F$, clause 5 gives (3) by the null equation, not a staticity theorem. For arbitrary signs in FRW, $2X=\lambda_{\rm t}-\lambda_{\rm n}/3$ gives $F\ge1-5c/3$, useful for $c<3/5$, not $9/11$ in general. For $\beta=0$, even without Schouten restrictions, $f>0$ (automatic for $c<3$) gives R by the cutoff argument in §4.1. The small-amplitude lenses are extendible and not all-null complete. No all-null or joint derivative assertion follows from their small column.

The chart cover is a **union**, not one plane-wide root. In particular A01 leaves a W gap; G3 and A07i close it, with independent HW3 and U4 comparisons in §3.2. In the positive quadrant the flat W range meets $15\alpha^2\le\beta^2+\alpha\beta$ before it ends. A07l requires $\alpha\ge0,\beta>0$ and this last inequality; the shifted wave is not FRW. The pure negative Euler chart uses a different wave. No field interpretation is assumed for the negative Euler sign.

**Table 3.** Index of main theorems and verification tiers in presentation order.

| Result | $(\alpha,\beta)$ regime | Geometry, domain & completeness | Residual & admissibility | Main conclusion | Verification tier |
| --- | --- | --- | --- | --- | --- |
| **Thm 1** (§3, A01) | All $(\alpha,\beta)\in\mathbb R^2$ | Conformally flat $\mathbb R^4$ charts (flat/hemisphere/$\mathrm{AdS}_3$; static non-GH) | $\mathcal T_N$ & $\mathcal T_W$, $\mathcal A_{\rm true}$ (unrestricted) | $\mathcal P(\mathcal T_N,\mathcal A_{\rm true}) \iff \alpha=\beta=0$; $\neg\mathcal P(\mathcal T_W,\mathcal A_{\rm true})$ for $\alpha>0$, $\alpha=0\wedge\beta\ne 0$, and $\alpha<0\wedge(\beta<0\vee\beta>-6\alpha)$; each explicit strict NEC recipe in (13)–(14) has $F<0$ somewhere | `[Lean: 4D chart]` (`anec-m2-iff`, conj. 1–3); scales/closed-cosh WEC+DEC/extensions `[Analytical]` |
| **Thm 2a** (§4.1, A08a) | Any $\alpha\in\mathbb R$ *(incl. $\alpha<0$)*, any $\beta$ (test 1) or $\beta\ge 0$ (test 2); $\alpha=0$ all $\beta$ (all $\mathcal A_F$) | Smooth flat FRW on $\mathbb R\times\mathbb R^3$, one two-sided complete null geodesic (and all $\mathcal A_F$ charts at $\alpha=0$) | Global $N\ge 0$; $\mathcal A_{\rm small}(c\le 9/11)$ or $\mathcal A_F$ ($\beta\ge 0$; all charts at $\alpha=0$) | $\dot a\equiv 0$ (Minkowski, $\mathcal I=0$); test 1 implies test 2 for $\beta\ge 0$; analytic bracket $(2313/1171, 2493/1001)$ via A08a.7–8b; $\mathcal P(\mathcal T_N(0,\beta),\mathcal A_F(0,\beta))$ on all charts | `[Lean: 4D chart]` (`anec-small-curvature`, `anec-effective-coupling` clauses 1–5); overlap/A08a.7–10 `[Analytical]` |
| **Thm 2b** (§4.1, A09b II + A08a.6) | $\beta + 9\alpha \le 0$ | Flat FRW jets / complete flat chart on $\mathbb R$ | **Global** $N_0\ge 0$ (no $F$ assumption); plus bounded $H$ or $\int\lvert\dot H\rvert\,dt/a < \infty$ | $\Omega_{\rm fl}$ nonincreasing; $\Omega_{\rm fl}\equiv\text{const}\implies H\equiv 0$; bounded $H$ (A08a.6) or $\int\lvert\dot H\rvert\,dt/a<\infty$ forces $H\equiv 0$ | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` II); end steps `[Analytical]` |
| **Thm 3** (§4.2, A09b I) | $\alpha > 0$ *(tachyonic)*, any $\beta\in\mathbb R$ | Global FRW$_k$ on $t\in\mathbb R$, any $k\in\mathbb R$ | Conditional on $\{Y>0\}$: $F>0$ and $N\ge 0$ | $Y\le 0$ everywhere; corollaries: $k<0$ impossible, $k=0$ static (complete null geodesic), $k=1$ closed dS (full-$S^3$ null line) | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` I); corollaries `[Analytical]` |
| **Thm 4** (§4.3, A07d + A07j) | $\alpha \le 0$ (including zero), any $\beta$ ($C_\star\Xi<3$ automatic for $\beta\le -2\alpha$, not the end limit) | Closed FRW strip $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$ | Global $N\ge 0$; ($C_\star\Xi<3$ & $B\to 0$) or ($Q_s>0$ & $B_s\to 0$) | $v = h\cos\eta$ (closed dS); whole-axis round WEC excludes **noncosines** for $\varrho \le 17/6$; limiting shifted NEC+$F>0$ bracket infimum $11/9$ (A07j.3) | `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`); (29)–(30) are proof identities, not separate root clauses; end/WEC/A07j.3 `[Analytical]` |
| **Thm 5** (§5.1, A03 + A03f + A03i) | $\alpha < 0$, $\varrho=\beta/\lvert\alpha\rvert\ge 7$ *(physical $\beta>0$)* | Closed FRW open hemisphere (full $\mathbb R\times S^3$ complete, GH, $C^0$-inext.) | $\mathcal T_W$ (analytic DEC `1110`), pointwise $\mathcal A_+$ on the finite rows ($f>F$ by $X>0$); uniform floor $F\ge 1/500$ on $[7,28]$ (`[Analytical]`); $F_\infty\to 0$ on A03i | $\mathcal I < 0$ on complete achronal null line; crosses Thm 4 by $\sup C_\star\Xi \ge 3 + 3\lvert\alpha\rvert\,\lvert\mathcal I\rvert/L$; nonperturbative ($A_{\rm amp}>3/2$ on finite rows); five-row interpolation maximum $C_{r,\max}/\beta\in(0.8875\%,0.8876\%)$ | `[Lean: 4D chart]` (`wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); A03i `1110` `[Computer-assisted / Analytical]`; $F\ge 1/500$/DEC/crossing/$C_{r,\max}$/A03i.1/extension `[Analytical]` |
| **Thm 6** (§5.2, A04) | $\alpha < 0$, $\beta < 0$ *(unphysical $\beta<0$)* | Open FRW horospheric $\mathbb H^3$ chart (complete, GH, $C^0$-inext.) | $\mathcal T_\Lambda$ ($D=-\Lambda g$, $\Lambda=-3\beta/\alpha^2$), $\mathcal A_{\rm gh}$ | Global 4th-order ODE bounce, $\mathcal I < 0$; nonperturbative, sign-changing $f(0)=-1$, $F(0)=-1-2r_{\rm op}$ | `[Lean: 4D chart]` (`anec-m2gh-u3-all`, three chart negations); tuned profile/completeness/inext./A15 `[Analytical]` |
| **Prop. A.1** (App. A, A03 mirror) | $\alpha > 0$, $7\alpha\le -\beta\le 28\alpha$ *(unphysical $\beta<0$)* | Static $\mathrm{AdS}_3$-sliced Poincaré chart (non-GH; $\widetilde{\mathrm{AdS}}_3$ complete) | $\mathcal T_N$ (fails WEC; analytic SEC `1001`), pointwise $\mathcal A_+$ ($f>F$ by sign flip); floor $F\ge 1/500$ (`[Analytical]`) | $\mathcal I < 0$ via sign-flip transfer of Thm 5 (separate NEC-only hypotheses) | `[Lean: 4D chart]` (`static-wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); $F\ge 1/500$/extension/SEC `[Analytical]` |

### 1.4. Relation to external literature

Our results sit at the intersection of four established literatures, with the following scope. Primary passages compared here are [1, Condition 1 and following qualification], [6, (2.4)–(2.5), (3.5)], [7, §VI, Thm 1], [9, (1)–(2)], [10, (1.1) and introduction], [11, (3.6)–(3.9)], [12, (2.6)–(2.11), (2.15)–(2.16) and following text], [21, (2.9a), (2.10)], [25, (2.13a,b), (4.1)–(4.3b), (4.6a,b)], [28, preprint (3.8)], [40, Def. 1.3, Thm 1.6(i), (4.7), §5], [41, Cor. 1], [43, Thms 1.2, 4.1], [44, Thms 1–2], [47, (16)] and [48, Thm 1]. Other literature comparisons are historical reports from the constituent drafts, unchecked in this revision and not premises of our derivations:

1. **Trace-anomaly cosmology and higher-derivative bounces.** Conformal-anomaly backreaction in FRW spacetimes originates in Brown and Cassidy [8], Fischetti, Hartle, and Hu [14], Starobinsky [13, 15], Mamaev and Mostepanenko [16], Anderson [17, 18, 19], and Azuma and Wada [20], and continues in Hawking, Hertog, and Reall [12], Carlson et al. [21], Cesar e Silva, Bertini, and Shapiro [22, 23, 24], and Gao, Anderson, and Link [25]. As recorded in Appendix B (S11a), publisher paywalls prevented direct verification of the full primary equations in [8, 13, 14, 17, 18] (whereas Starobinsky 1981 [15] (1)–(4), (7), Anderson's erratum [19] qualifying only their (3.3) and time-symmetric bounce, Hawking–Hertog–Reall [12], Carlson et al. [21], and Gao–Anderson–Link [25] were reported checked in the constituent audit; those historical checks are not new verifications here); we therefore make no historical priority or equation-overlap claims against those paywalled originals. Crucially, Simon [26, 27] and Parker and Simon [28] (the earlier comparison cites Simon 1990 p. 3730 §§V–VI and Simon 1992 pp. 1954, 1957–58 (6)–(9), (30)–(38) directly, where matching the particle-free homogeneous (9) gives $\alpha = 6(\alpha_S+\beta_S)$, $\beta = -\gamma_S$ and selects the perturbatively expandable branch $\widetilde\Lambda = \Lambda(1-\gamma_S\Lambda/3)$ without relying on Parker–Simon's disputed first-order radiation sign) showed that genuine smallness / perturbative order reduction eliminates high-curvature nonperturbative branches. We intentionally retain the unreduced fourth-order law (1) through turning points (unlike [28, (3.8)], which divides by $\dot a$), and distinguish failure of joint smallness from failure of slow variation alone.
2. **Energy conditions in modified/$f(R)$ gravity and semiclassical ANEC.** Urban and Olum [29] studied anomalous ANEC violations on prescribed conformally flat backgrounds (transforming a quantum state and discarding an integrated Hessian boundary term, which is not a pointwise residual-NEC argument); Flanagan and Wald [2] and Kontou and Olum [3] studied perturbative/QEI-based ANEC. In metric $f(R)$ gravity ($\beta=0$), Santos et al. [30] analyze Jordan-frame energy conditions with separate derivative inequalities (noting their displayed flat scalar curvature sign is opposite to ours, while our $f_{\rm act}(R) = R - \alpha R^2/6$ has $f = f_{\rm act}'(R)$ and we do not impose a separate Hessian sign), while Capozziello, Lobo, and Mimoso [31, 32] emphasize the separation between matter/residual energy conditions and geometric focusing—precisely the distinction between $D_{ll}\ge 0$ and $Y\le 0$ quantified here. Unlike pure $f(R)$ gravity, turning on $\beta H^{(3)}$ decouples $F$ from $f$ in $D_{ll} = F R_{ll} - \nabla^2 f(l,l)$, breaking the Barceló–Visser [33] single-factor integration by parts.
3. **Lorentzian splitting, weighted focusing, and de Sitter uniqueness.** Galloway [34] proved the classical null splitting theorem under null completeness and geometric null convergence; Fewster and Galloway [35] and Fewster and Kontou [36] extended focusing to averaged/QEI bounds on the *total* Ricci tensor. For $\beta = 0$, the modified expansion $Z = 2\theta + (\log f)'$ appears in Jacobson, Kang, and Myers [37] for horizon entropy, and connects to Bakry–Émery weighted splitting theorems by Case [38], Galloway and Woolgar [39], and Woolgar and Wylie [40] (with an important weighted-completeness caveat resolved directly in §4.1). On closed spheres, Gao and Wald [41] (using null genericity, which de Sitter fails), Leblond, Marolf, and Myers [42] (conformal height vs. $\pi$), Galloway and Solis [43] (identifying an *open subset* of de Sitter containing a Cauchy surface under positive-$\Lambda$ vacuum or restricted DEC matter), and Folkestad and Hernández-Cuenca [44] (bounded $C^2$ conformal rescaling under geometric null convergence) provide the classical benchmarks against which Theorem 4's residual calibration is contrasted.
4. **Domain-wall/cosmology duality and holographic $c$-theorems.** Skenderis and Townsend [45] paired cosmologies with domain walls by reversing the normal signature and scalar potential; Grisa and Pujolàs [11] and Pujolàs [46] studied anomaly-dressed AdS-sliced walls; Nakayama [47] derived a monotone $c$-function on flat static warps after setting the $\Box R$ anomaly coefficient to zero. Our §2 generalizes that pairing to both anomaly coefficients simultaneously while retaining the fourth-order $H^{(1)}$ sector.

---

## 2. Master signed warped-product reduction and sign-flip duality

All six constituent drafts share a single warped-product calculation. Let $\varepsilon \in \{+1, -1\}$ and $k \in \mathbb R$, and consider a smooth four-dimensional metric on a coordinate domain with base coordinate $r$ ($r = t$ for $\varepsilon = +1$, cosmological FRW; $r = s$ for $\varepsilon = -1$, static domain wall) and positive warp/scale factor $a(r)$:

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
3. *The normal residual component $\Pi := D_{rr}$ (energy density $\rho = D_{tt}$ when $\varepsilon = +1$; radial pressure $D_{ss}$ when $\varepsilon = -1$) is*
   $$
   \Pi = 3X - 3\tilde\beta X^2 + \tilde\alpha(3YU - 6H U'),
   \tag{9}
   $$
   *with tangential block $D_{ij} = \varepsilon(N - \Pi)g_{ij}$. Both $G$ and $D$ are smooth, symmetric, and covariantly conserved via $\Pi' + 3HN = 0$ without dividing by $H$.*
4. *(Sign-flip duality.) Reversing $(\varepsilon, \alpha, \beta) \mapsto (-\varepsilon, -\alpha, -\beta)$ at fixed $(k, a)$ preserves $(\tilde\alpha,\tilde\beta)$, hence leaves $f$, $F$, $N$, $\Pi$, and $G_{ll} = -2Y(l^r)^2$ invariant while reversing the causal type of the base and the sign of the slice curvature.*

*Proof.* Using fiber indices $i,j,m$, the only nonzero Christoffel symbols beyond $\bar\Gamma^i_{jm}(\gamma_{\varepsilon k})$ are $\Gamma^r_{ij} = \varepsilon H g_{ij}$ and $\Gamma^i_{rj} = H\delta^i_j$. Substituting into the curvature formula with $\bar R^i{}_{jmn} = \varepsilon k(\delta^i_m\gamma_{jn} - \delta^i_n\gamma_{jm})$ yields $R_{rr} = -3(X+Y)$, $R_{ij} = \varepsilon(3X+Y)g_{ij}$, $R_{ri} = 0$, and $R = 6\varepsilon U$, giving the mixed eigenvalues and (6). Uniqueness of $\mu = \tfrac12\varepsilon X$ follows because the difference of two tensors of rank at most one cannot equal a nonzero multiple of the rank-four metric $g$ (no differentiation of witnesses is ever performed). Note $\lambda_{\rm t} - R/6 = \varepsilon(3X+Y) - \varepsilon(2X+Y) = \varepsilon X = 2\mu$.

For null $l$, $g_{ij}l^i l^j = \varepsilon(l^r)^2$, so $R_{ll} = [-3(X+Y) + (3X+Y)](l^r)^2 = -2Y(l^r)^2$. In $H^{(3)}_{ll}$, all metric multiples drop out, leaving $\varepsilon[(3X+Y)^2 - 9(X+Y)^2 + 8UY](l^r)^2 = 4\varepsilon XY(l^r)^2 = -2\varepsilon X R_{ll}$. For any function $\psi(r)$, the Hessian has blocks $\psi''$ and $-\varepsilon H\psi' g_{ij}$ (with $\Box\psi = -\varepsilon(\psi'' + 3H\psi')$), so $(\nabla^2\psi)(l,l) = (\psi'' - H\psi')(l^r)^2$. Combining these in $D = G + (\alpha/6)H^{(1)} + \beta H^{(3)}$ gives (7)–(8) (using $U'' - HU' = Y'' + 3HY' + 4Y(H' - H^2)$). For the $rr$-component, $R_{cd}R^{cd} = 9(X+Y)^2 + 3(3X+Y)^2$ yields $2(\nabla_r\nabla_r R - g_{rr}\Box R) = -6H R' = -36\varepsilon H U'$ and $\tfrac12 g_{rr}R^2 - 2R R_{rr} = 18\varepsilon Y U$, so $H^{(1)}_{rr} = 18\varepsilon YU - 36\varepsilon H U'$ and $H^{(3)}_{rr} = -3\varepsilon X^2$; multiplying by $\alpha/6$ and $\beta$ establishes (9). Conservation $\nabla^a D_{ai} = 0$ holds by slice isotropy; for the base component, $\nabla^a D_{ar} = -\varepsilon(\Pi' + 3HN)$, where the $\tilde\beta$-terms cancel via $X' = 2HY$ and the $\tilde\alpha$-coefficient reduces to $3U(Y' + 4HY - U') = 0$. Part 4 is immediate from invariance of $(\tilde\alpha,\tilde\beta)$. $\square$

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
| Static plane $(-1, 0)$ | $-dt^2+dy^2+dz^2$ | $(t,\vartheta(s),y,z)$, $\Omega=a$ | $(\vartheta,s,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Closed FRW hemisphere $(+1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $d\mathbf\Upsilon\cdot d\mathbf\Upsilon$ on $\Upsilon_4>0\subset S^3$ | $D_0^{-1}(\sin\vartheta,\Upsilon_1,\Upsilon_2,\Upsilon_3)$, $\Omega=aD_0$, $D_0=\cos\vartheta+\Upsilon_4$ | Great circle $\mathbf\Upsilon=(-\sin\vartheta,0,0,\cos\vartheta)$ | $\tfrac12(\tan\vartheta,-\tan\vartheta,0,0)$ |
| Static $\mathrm{AdS}_3$ Poincaré $(-1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $dy^2+e^{-2y}(-dt^2+dz^2)$ | $(t,e^y\cos\vartheta,e^y\sin\vartheta,z)$, $\Omega=ae^{-y}$ | $(\tan\vartheta,s,-\log\cos\vartheta,0)$ | $(\tan\vartheta,1,\tan\vartheta,0)$ |
| Open FRW horospheric $(+1, -1)$ | $dx^2+e^{2x}(dy^2+dz^2)$ | $(w\sinh\vartheta,w\cosh\vartheta,y,z)$, $w=e^{-x}$, $\Omega=a/w$ | $(t,\vartheta,0,0)$ | $(e^{-\vartheta}\sinh\vartheta,\,e^{-\vartheta}\cosh\vartheta,\,0,\,0) = \tfrac12(1-e^{-2\vartheta},\,1+e^{-2\vartheta},\,0,\,0)$ |

In all five rows, $\phi$ preserves time orientation and maps $\Gamma$ into a straight Minkowski null line (generally only an interval, e.g. in Row 5, where $w = e^{-\vartheta}$ gives $\phi_0 + \phi_1 = 1$ and $d\phi_0 = -d\phi_1 = e^{-2\vartheta}d\vartheta > 0$); any absolutely continuous future timelike competitor maps to a curve with $T' > \lvert\mathbf X'\rvert$ a.e., ruling out endpoints on $\Gamma$. In Row 5 (horospheric $\mathbb H^3$), any future timelike curve also directly satisfies $dx/dv < (dt/dv)/a$ a.e., so $\vartheta(t)-x$ strictly increases.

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
   Positive $(h,\mu_{\rm f})$ making $L_0,L_1\ge 0$ exist if and only if $\tilde\alpha\ne 0$ and $\tilde b_9 := \tilde\beta + 9\tilde\alpha > 0$ (since $\tilde b_9 - [\tilde\beta + \tilde\alpha\kappa_{\rm f}(2\kappa_{\rm f}-3)] = \tilde\alpha(3-\kappa_{\rm f})(2\kappa_{\rm f}+3) > 0$). Setting $\kappa_{\rm f} = 3 - s$ ($s = \tilde b_9/(18\tilde\alpha+\tilde b_9)$) for $\tilde\alpha>0$ and $\kappa_{\rm f} = 3 + s$ ($s = \tilde b_9/(\tilde b_9-22\tilde\alpha)$) for $\tilde\alpha<0$, with numerical values in a fixed length unit (coefficients in its square, rates in its inverse) and $h = 1 + (4\lvert\tilde\alpha\rvert s)^{-1} + \tilde b_9^{-1}$ (note $h\mu_{\rm f}$ scales as $h^2\kappa_{\rm f}$), makes $L_0, L_1 > 0$. Choosing $\varepsilon = +1$ covers $\beta+9\alpha > 0$ and $\varepsilon = -1$ covers $\beta+9\alpha < 0$.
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

Four analytical diagnostics clarify the physical admissibility boundaries of Theorem 1 and motivate §§4–5:

1. **Flat FRW rigidity on the line $\alpha = 0$.** On spatially flat FRW ($k=0$) with $\alpha = 0$ and a two-sided complete null geodesic, (8) becomes $(4\beta H^2 - 2)\dot H \ge 0$. For $\beta \le 0$ this gives $\dot H \le 0$ immediately; for $\beta > 0$, $\dot H \le 0$ on $(-b,b)$ with $b = (2\beta)^{-1/2}$, so $\lvert H\rvert \ge b$ anywhere traps $H$ beyond $\pm b$ in one time direction, making $\int a\,dt$ finite at that end and contradicting null completeness. Thus $\dot H \le 0$ everywhere, and the same exponential tail bound forces $H \equiv 0$. Curved slices are therefore essential on $\alpha = 0$.
2. **Global scale diagnostics.** For (13) and (14) let $\gamma_{\rm var}=\mu_{\rm f},c_0$ respectively. Maximizing $2\sqrt\xi(1-\xi)$ and $2|(3\xi-1)(1-\xi)|$ gives $D_1=4\gamma_{\rm var}\sqrt{D_{\max}}/(3\sqrt3)$ and $D_2=2D_{\max}\gamma_{\rm var}^2$; the pointwise tail ratio $D_{\max}|Y''/Y|$ instead tends to $4D_{\max}\gamma_{\rm var}^2$. For (13),
   $$
   A_{\rm amp}=h^2\max\{6|\alpha|\max(\kappa_{\rm f},2),3|\beta|\max(\kappa_{\rm f},1)\},\quad
   \inf F=\min\{1-2\tilde\alpha h^2\kappa_{\rm f},1-(4\tilde\alpha+2\tilde\beta)h^2\}.
   $$
   In (14) with $0<K_0<C_0$, $A_{\rm amp}=C_0\max(12|\alpha|,3|\beta|)$; minimize $F$ over $1-2\tilde\alpha(C_0+K_0)-2\tilde\beta K_0$ and $1-(4\tilde\alpha+2\tilde\beta)C_0$. These are endpoint tests because the blocks are affine in $\xi$. On the homogeneous cover the pairs $(A_{\rm amp},D_2)$ are $(\max(48,24|\beta/\alpha|),\tfrac{128}3\max(1,|\beta/\alpha|))$ and $(24,16)$; the curved $D_{\max}\sup|R|=96$ is **not** the joint amplitude. The strict $\alpha=0$ prescription in (14) has $(9/2,3)$, $|\beta|\sup|R|=18$, $f=1$, $\inf F=-2$. On the explicit strict choices the joint test fails: for (13) already $L_0>0$ forces $6|\alpha|h^2\max(\kappa_{\rm f},2)>1$ (for $\kappa_{\rm f}>3$ use the displayed recipe $3<\kappa_{\rm f}<4$ and its $h$); for (14) $M_1>0$ implies $A_{\rm amp}>6/5$. Integrating $N/a^2=FR_{ll}-d^2f/d\lambda^2$ with vanishing derivative endpoints forces $F<0$ somewhere on **these** strict $Y>0$ witnesses, not on all counterexamples.
3. **Global hyperbolicity and extensions.** On full FRW products with whole cosmic axis and complete slices, an inextendible causal curve with a finite cosmic endpoint has a Cauchy spatial tail by the speed bound $1/a$, impossible on a complete slice. A geodesic has conserved spatial momentum norm $J=a^2|d\mathbf x/ds|_\gamma$ and $(dt/ds)^2=J^2/a^2-g(\dot\Gamma,\dot\Gamma)$; a positive lower bound on $a$ bounds both speeds on every finite affine interval and gives continuation by completeness of the slice and the geodesic equation. Thus [48, Thm 1] applies (smooth time-oriented GH and timelike complete), not to a single line or to a cut. The certified curved chart $(+1,+1)$ uses an open hemisphere $\Upsilon_4 > 0$, which is **not** globally hyperbolic and loses off-axis geodesics at the omitted equator; analytically, its natural $\mathbb R\times S^3$ extension is globally hyperbolic, geodesically complete (all causal types), preserves achronality ($\Delta\vartheta < \pi$), and is **$C^0$-inextendible** by Galloway–Ling–Sbierski [48, Theorem 1]. By contrast, both static charts ($\varepsilon = -1$) map to finite-width slabs or wedges in Minkowski space and are **not** globally hyperbolic (bounded causal diamonds approach the omitted boundary faces); the Poincaré $\mathrm{AdS}_3$ fiber is additionally null-incomplete unless analytically extended to $\widetilde{\mathrm{AdS}}_3$ (which is complete and smoothly inextendible, though still non-globally-hyperbolic; continuous inextendibility of static walls is not claimed without a separate argument).

   For the static plane on its full normal axis use $J_s=a^4\gamma(\dot x,\dot x)$, a **signed** constant, so $\dot s^2=g(\dot\Gamma,\dot\Gamma)-J_s/a^2$. The lower bound on $a$ bounds the normal speed and $a^{-2}$, the fiber reparametrization rate. The complete flat fiber thus gives all-type completeness even though the slab is not globally hyperbolic. The same continuation applies after replacing the Poincaré fiber by its complete cover, not on the cut itself.
4. **FRW-symmetric globally hyperbolic residual WEC+DEC coverage (`[Analytical]`).** Distinguishing unrestricted chart WEC (Theorem 1(2), which uses non-GH static walls where needed) from **FRW-symmetric, globally hyperbolic** residual WEC gives family-dependent boundaries (all with $F \le 0$ / $F < 0$ somewhere):
   - *Flat power-cosh obstruction on $\alpha > 0, \beta \ge 0$:* On any flat power-cosh profile $a(t) = \cosh(\mu_{\rm f} t)^{h/\mu_{\rm f}}$, asymptotic density $\rho(\infty) = 3h^2(1 - \beta h^2) \ge 0$ forces $\beta h^2 \le 1$, whereas central NEC $L_0 = -2 + 4\alpha h^2\kappa_{\rm f}(3-\kappa_{\rm f}) \ge 0$ forces $\alpha h^2 \ge 2/9$ (since $\kappa_{\rm f}(3-\kappa_{\rm f}) \le 9/4$). Dividing yields the exact flat power-cosh WEC obstruction **$\beta/\alpha \le 9/2$** (excluding, e.g., pure Maxwell vectors at $\chi_{\rm vec} = +12$ where $\beta/\alpha = 31/6$).
   - *Complete FRW-symmetric WEC+DEC cover of $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$:* Taking $a(t) = \sqrt{\cosh(2ht)}$ ($\kappa_{\rm f} = 2$, $4\alpha h^2 = 1$) on complete flat FRW gives $f \equiv 0$, $F = -(\beta/(2\alpha))\xi \le 0$, $N = 2h^2(\beta/\alpha)\xi(1-\xi) \ge 0$, $\rho = 3h^2(1 - \frac{\beta}{4\alpha}\xi^2) \ge 0$, and $2\rho - N = 6h^2[1 - \frac{\beta}{12\alpha}\xi(4-\xi)] \ge 6h^2(1 - \frac{\beta}{4\alpha}) \ge 0$ (`1110`) throughout **$0 \le \beta/\alpha \le 4$**. To cover $\beta/\alpha \ge 3$ and the pure-Euler ray $\alpha = 0, \beta > 0$ (where the $C_0 = 2K_0$ recipe (14) fails WEC with residual `1001` because $\beta C_0 = 3/2 > 1$), take the closed-cosh bounce $a(t) = w_0\cosh(c_0 t)$ with **$\beta K_0 = 3/5$, $\beta C_0 = 4/5$**, conformal duration $L = \pi\sqrt{K_0/C_0} = \pi\sqrt{3}/2 < \pi$, and analytical $\mathbb R\times S^3$ completion (complete, GH, $C^0$-inextendible, $\mathcal I < 0$). Single-box 2D exact rational Bernstein certification on $(\alpha/\beta, \xi) \in [0, 1/3]\times[0,1]$ proves $N/Y \ge 2/15 > 0$, $\beta\rho \ge 12/25 > 0$, $\beta(2\rho - N) \ge 24/25 > 0$, and $F \le -1/5 < 0$ ($F \in [-3/5, -1/5]$ at $\alpha = 0$), while SEC fails at $\xi = 1$ ($\beta(\rho+3p) \to -24/25 < 0$, global `1110`). Overlapping on $\beta/\alpha \in [3, 4]$, these two families supply FRW-symmetric GH WEC+DEC counterexamples across the entire closed first quadrant $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$.
   - *Flat FRW WEC on $\alpha > 0, -9\alpha < \beta < 0$ (and failure for $\alpha < 0, \beta > 0$):* On (13) with $L_0, L_1 > 0$, exact conservation gives $d\rho/d\xi = -\tfrac32 h^2[(1-\xi)L_0 + \xi L_1] < 0$, with $\rho(0) = 3\alpha(h\mu_{\rm f})^2$ and $\rho(\infty) = 3h^2(1 - \beta h^2)$. For $\alpha > 0, -9\alpha < \beta < 0$, both $\rho(0) > 0$ and $\rho(\infty) > 3h^2 > 0$, so monotonicity forces $\rho > 0$ globally (flat FRW GH residual WEC). Conversely, for $\alpha < 0, \beta > 0$, $\rho(0) = 3\alpha(h\mu_{\rm f})^2 < 0$, so flat power-cosh always fails WEC at $t = 0$.

For the closed first-quadrant cover in item 4, put $z_c=\alpha/\beta$. The degree-two Bernstein triples in $\xi$ for $\beta\rho$ and $\beta(2\rho-N)$ are respectively $(18+21z_c,33/2-12z_c,12)/25$ and $(34-2z_c,30-16z_c,24)/25$. Here $A_{\rm amp}=\max(12/5,48z_c/5)$, $D_2=8/5$, $\inf F=-3/5-16z_c/5$. These are separate from the strict $C_0=2K_0$ recipes.

**Slow but large.** In (13) take $\varepsilon=1$, $\nu=h/\mu_{\rm f}\ge1$, $\alpha\mu_{\rm f}^2=1/[2(3\nu-1)]$, $\beta\mu_{\rm f}^2=(1-\alpha\mu_{\rm f}^2)/\nu^2$. Both $L_i=0$, so $D=-3\nu^2\mu_{\rm f}^2(\alpha\mu_{\rm f}^2)g$. At $\nu=1$ the active $D_2=3/2$ (only $1/2$ on the $\alpha$ scale); at $\nu=5$ it is $27/350\simeq0.0771$, but $D_1=4\sqrt{27/700}/(3\sqrt3)>0.1$. For $\nu\ge6$, $D_2=1/(3\nu-1)$, $D_1\to0$ while $c_*=6\nu^2/(3\nu-1)\to\infty$. The family can be slow in **both** global diagnostics but never passes the joint test. The exponent is $\nu$, not its reciprocal.

### 3.2. Independent Cauchy witnesses and the curved gaps

`m2_globally_hyperbolic` (Challenge lines 296–306) has **chart** negations: N for $\alpha\ne0,\beta+9\alpha>0$, W for $\alpha>0,-9\alpha<\beta\le9\alpha/2$, and cosmological residual through $3\alpha$ on the same open-left range. The flat witness and its geometry give the flat interpretation. Its $\alpha+\beta<0$ W clause negates `MCinf`, **not** (3): `MCinf` implies `MC`, not conversely. A separate bounded static Cauchy example U4 at $\alpha<0,-7/2\le\varrho\le15/4$ gives N, not an FRW or W conclusion.

* **U1**, $\alpha>0,\beta\le0$, including and below the flat seam: open $k=-1$, $\mu_U^2=8/\alpha$, $w=\log\cosh(\mu_U t)$, $z_U=w+3/2$, $a=z_U/\mu_U$. Thus $X=-e^{-2w}/a^2$, $Y=(z_U+1)e^{-2w}/a^2$. See `m2gh_open` and the `aU`, `RU` construction (Main around 7331–7356) for W and N. Already $\alpha R(0)=32/3$, $F(0)=-23/9+64\beta/(9\alpha)$; this is not small.
* **G3**, $\alpha<0,0\le\varrho<1$: use the open version of (14), $a=(-K_0)^{-1/2}\cosh(\sqrt{C_0}t)$, $K_0=-5/[2(-\alpha-\beta)]$, $C_0=1/(\beta-\alpha)$. Then $M_0=8\varrho/(1+\varrho)$, $M_1=2$, $F(0)=-4+2/(1+\varrho)$ and $|\alpha R(0)|\ge9$. With $M(\xi)=N/Y$, integration of conservation gives $2\rho-N=6C_0(1-\beta C_0)+(C_0-K_0)(1-\xi)(M(\xi)+3M_1)/2>0$, hence DEC by hand, SEC fails in the tails. The W chart root is `m2gh_wec_gap` (Main 2078–2100); A07i for $\varrho\ge1$ is instead a spacelike-normal de Sitter throat.
* **Round, $\alpha<0$**: (14) gives N for $\varrho>3$ with $K_0=1/(\beta-3|\alpha|)$, $C_0/K_0=(\varrho+1)/4$, and W for $\varrho>6$ with $C_0=1/\beta$, $K_0/C_0=(\varrho+4)/(2(\varrho-1))$ (check $M_i$ and $\rho(1)$). HW3 fills $4<\varrho\le6$: set $d=(\varrho-4)/40$, $s_D=\operatorname{sech}^2(t/\sqrt\beta)$, $a^{-2}=(1-2d)s_D(1+ds_D)/\beta$. Then
  $$\beta Y=\frac{d s_D^2(2+6d-ds_D+6d^2s_D-d^2s_D^2+2d^3s_D^2)}{(1+ds_D)^2}>0,\quad L\le\pi\sqrt{(1-2d)(1+d)}<\pi.$$
  The W calculation is in `anec-m2-wec-final/src/Main.lean` 7018, 7198–7213, 7386–7451, 7642–7706; the root at Challenge 249–253 gives only the unrestricted union, leaving $[1,4]$ in that quadrant. Here $\beta X\to1$, $F\to4/\varrho-1<0$. These are not positive-coupling results.

For these cosmologies $Y>0$, $Y/a$ is integrable and §3.1 applies to the full models; in the round cases $L<\pi$ preserves the line. Both $G$ and $T^Q$ fail NEC and thus all four tests. Here are the residual and scale calculations beyond the W clauses.

**Logarithmic U1** ([derivation A01q–q.2](../../logs/20261228T210002Z.md#open-logarithmic-bounce)). Include $b_U=0$ and write $e_U=e^{-2w}$. Then $U/\mu_U^2=(z_U-1)e_U/z_U^2$ and $3(X+Y)/\mu_U^2=3e_U/z_U$ dominates $|3X+Y|/\mu_U^2$. Both decrease, as does $|X|$, so $A_{\rm amp}=\max(32/3,16b_U)$ and $\min F=F(0)$. For $y_U=Y/Y(0)=9e_U(z_U+1)/(10z_U^2)\le e_U$, $d_U=-\partial_w\log y_U=2+2/z_U-1/(z_U+1)\le44/15$. Then
$$
\partial_{\mu_U t}^2 y_U=y_U[(1-e_U)(d_U^2-\partial_w d_U)-e_U d_U].
$$
The negative magnitude peaks at $44/15$ centrally; the positive part is at most $[(44/15)^2+8/9]/4$ since $-\partial_w d_U\le8/9$. Thus $D_2=352D_{\max}/(15\alpha)$ and $D_1\le88\sqrt{8D_{\max}/\alpha}/(45\sqrt3)$.

From (9), $\rho/\mu_U^2=3e_U z_U^{-4}[31z_U^2-16z_U-32+e_U(8b_U-24z_U^2+16z_U+24)]$. Conservation gives $3N=-z_U\partial_w\rho$ (extend by continuity), so $N/\rho\sim2z_U/3$: DEC fails. SEC requires $3N-2\rho\ge0$, equivalently $b_U\ge b_{\rm sec}:=\max_{w\ge0}[-(e^{2w}A_U+B_U)/(32(w+2))]$, where the ascending coefficients of $4A_U,4B_U$ are $(-187,970,988,248),(144,-1376,-1472,-384)$. The derivative of this quotient has sign opposite to $e^{2w}(1379+7458w+8368w^2+3464w^3+496w^4)-2896-5888w-3776w^2-768w^3$, negative at zero with all nonconstant Taylor coefficients positive. This gives one maximum ($b_{\rm sec}\simeq0.44516$; use the exact test for equality), not the central test $43/256$.

**Cosh and HW3** ([A01k, A01l–l.2](../../logs/20261228T140002Z.md#closed-bounces)). The G3 identity for $2\rho-N$ also proves DEC for the round W choice above 6; $M_0=0$ and $\rho(0)>0$ exclude SEC. On the other round choice above 3, $\beta C_0=\varrho(\varrho+1)/[4(\varrho-3)]>1$ excludes WEC and DEC by the tail. Use §3.1's endpoint formulas for both; for G3 use the same affine blocks with $K_0<0$, taking both absolute endpoints before maximizing. Its $F$ is smallest at zero.

For HW3 set $s_D=\operatorname{sech}^2(t/\sqrt\beta)$ as above, $d_D=1+ds_D$, $\sqrt\beta H=\tanh(t/\sqrt\beta)(2-d_D^{-1})$. In the displayed formula for $\beta Y$, the bracket $P_D$ exceeds $1.94$ and $|\partial_{s_D}P_D|<0.08$ for $0<d\le1/20$. Thus $\partial_{s_D}\log Y=2/s_D+P_D'/P_D-2d/d_D>1.8$ for $s_D>0$, the center maximizes $Y$, and $D_2\ge 2\partial_{s_D}\log Y|_{1}>3.6$. As $X$ increases and $Y$ decreases outwards, $\inf F=4/\varrho-1<0$. For reproducible DEC and SEC tests use (8)–(9) to form the polynomials
$$
G_{\rho D}=-\rho/(3P_{\rm wt}),\quad G_{ND}=-N/(2P_{\rm wt}),\quad P_{\rm wt}=d^2s_D^2|\alpha|/(\beta^2d_D^4).
$$
Cancel exact factors before extending to the edges. In the tensor Bernstein basis of bidegree $(6,7)$ on $(s_D,20d)\in[0,1]^2$ (conversion below (21) in each variable), the least controls of $-G_{ND},-G_{\rho D},G_{ND}-3G_{\rho D},-\partial_{s_D}^2(G_{\rho D}-G_{ND})$ are $46,40,40,240$. Hence DEC holds. For SEC the concave difference must be nonnegative: at $s_D=0$ it is $40+120d$, at 1 its ascending coefficients in $d$ are $(4,-140,-839,-1958,-2471,-1860,-812,-160)$. Thus SEC holds through its unique positive root inclusive ($\varrho\simeq4.98793$). For $a_q\ge0$, the §6.1 split $D+Q_q$ on HW3 has the integrated null projection of $[1+(|\alpha|+a_q)R/3]G_{ll}$ since $dR/d\lambda$ vanishes at both ends. This is negative ($R,Y>0$), as is the $Q_q$ average; both tensors fail all four tests. No field state is implied.

**A conditional field-count comparison.** Every unshifted nonempty $+12$ list in (42) has $b_{\rm list}=\beta/\alpha\ge1$. Through $b_{\rm list}=3$ take $\kappa_{\rm f}=1+\sqrt{1-b_{\rm list}/3}$, $2\alpha h^2\kappa_{\rm f}(3-\kappa_{\rm f})=1$ in (13). Above 3 take $C_0=1/[2(\beta-\alpha)]$, $K_0/C_0=(b_{\rm list}-3)/(b_{\rm list}+1)$ in (14). Both endpoints of the respective null factor vanish; $D=-\Lambda g$, $\Lambda=3C_0(1-\beta C_0)>0$ (replace $C_0$ by $h^2$ in the flat case). The tail is on the upper algebraic root for $b_{\rm list}>9/4$; compare [25, (4.6a,b)], not a perturbative selection. For one Maxwell vector $b_{\rm list}=31/6$, $K_0/C_0=13/37$, $\alpha C_0=3/25$, $\beta C_0=31/50$, $\Lambda=57C_0/50$, $\inf f=13/25$, $\inf F=-18/25$. This is a trace-coefficient match, not a state calculation.

On either branch $G,D,T^Q$ have respectively `0000`, `1110`, `0000`; $A_{\rm amp}$, $\inf F$ and $D_j$ follow by the endpoint and width formulas of §3.1. For $n_v$ identical $+12$ vectors $C_0\ell_{\rm P}^2=18\pi/(5n_v)$, $\sup R\ell_{\rm P}^2=216\pi/(5n_v)$, $A_{\rm amp}=93/50$, $D_2=31/25$: 136 copies suffice for the scalar in Planck units to fall below one, not for joint smallness.

---

## 4. Rigidity theorems on FRW spacetimes

We now impose the admissibility conditions violated by Theorem 1: small curvature eigenvalues $\mathcal A_{\rm small}(c)$, positive effective coupling $F > 0$, bounded expansion, or a closed-universe two-end calibration. Following the flat-first structure of the FRW program, we lead with complete flat-FRW rigidity across **both** signs of $\alpha$ (Theorems 2a–2b, consolidating A08a with A09b Part II and A08a.6–10), then present the all-curvature tachyonic $\alpha > 0$ conditional blowup theorem (Theorem 3, A09b Part I), and finally establish the closed-FRW two-end quartic calibration for $\alpha \le 0$ (Theorem 4, A07d/A07j/A07j.3) prior to classifying the closed and open counterexamples in §5.

### 4.1. Complete flat-FRW rigidity for both signs of $\alpha$ and the flat monotone kernel (A08a + A09b Part II)

On complete flat FRW charts ($\mathbb R\times\mathbb R^3$), a cubic-corrected affine Riccati identity yields end-to-end 4D chart rigidity for **both** signs of $\alpha$—including the physically non-tachyonic Starobinsky half-plane $\alpha < 0$—without assuming achronality or integrability of $G_{ll}$.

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

For Part 3 ([A09b](frw-classification.md)), abbreviate $x_H=x_{\rm fl}$. Then $g_0=Hx_H=-\dot x_H$ satisfies $dg_0/d\ell=x_H^2\dot H-g_0^2$. Subtract a bounded primitive of the integrable first term. The difference decreases, cannot tend to $-\infty$ by comparison with minus a quarter of its square, and thus has finite limit. Consequently $g_0$ has a limit and integrable square, hence tends to zero. Reverse time for the other end. If $\Omega_{\rm fl}$ is nonzero anywhere, reflect to fix a strictly negative upper bound on a future tail, then translate far enough to absorb the cubic error in (19) by half the resulting lower bound on $-3\Omega_{\rm fl}/2$. This yields for some $\delta>0$
$$
Q_{\rm fl}(t)\ge Q_{\rm fl}(0)+\delta t+9\int_0^t(t-y)x_H(y)\dot x_H(y)^2dy,\qquad Q_{\rm fl}=x_H^3-3\alpha x_H^2\ddot x_H+\tfrac{33}2\alpha x_H\dot x_H^2.
$$
Set $d_L=t+L_{\rm Hdy}$, $L_{\rm Hdy}\ge1$, $z_0=x_H^{3/2}$, $I_L=\int_0^\infty d_L^{-5}x_H^3dt$. Integrate against $d_L^{-5}$. The last lower term gives $\frac13\int d_L^{-3}\dot z_0^2\ge\frac43 I_L-\frac23 L_{\rm Hdy}^{-4} z_0(0)^2$ by expanding $\int d_L^{-3}(\dot z_0-2z_0/d_L)^2$. Integrate $d_L^{-5}x_H^2\ddot x_H$ by parts first on finite intervals. The upper boundary vanishes since $\dot x_H$ is bounded and $x_H=O(1+t)$; what remains is $-L_{\rm Hdy}^{-5}x_H(0)^2\dot x_H(0)+\int(5d_L^{-6}x_H^2\dot x_H-2d_L^{-5}x_H\dot x_H^2)dt$. Thus the weighted integral of $Q_{\rm fl}$ is at most $I_L+O(L_{\rm Hdy}^{-5})+C\int d_L^{-5}(x_H+x_H^2/d_L)dt\le 7I_L/6+O(L_{\rm Hdy}^{-4})$, by bounded $x_H/d_L$ and $C'x_H\le x_H^3/6+C''$. Hence $I_L/6+\delta/(12L_{\rm Hdy}^3)\le O(L_{\rm Hdy}^{-4})$, impossible. Part 1 finishes the proof. $\square$

*Necessity of global residual NEC in Theorem 2b `[Analytical]`.* Unlike Theorem 3 below, conditional NEC on $\{Y > 0\}$ does **not** suffice for Theorem 2b: at $k=0$, $\alpha = 1$, $\beta = -9$, $a = e^{-t^4/4}$, $H = -t^3$, we have $Y = -3t^2 \le 0$ and $F = 1 + 6t^2 + 14t^6 > 0$ everywhere, so Theorem 3's conditional hypothesis holds vacuously, yet $N_0(0) = -12$ gives $\dot\Omega_{\rm fl}(0) = 12 > 0$ while $N_0(1) = 246$ gives $\dot\Omega_{\rm fl}(1) = -252 e^{3/4} < 0$, refuting monotonicity in either direction. Conversely, global $N_0 \ge 0$ is sufficient rather than necessary for $\dot\Omega_{\rm fl} \le 0$ (e.g. $\alpha=\beta=0$, $H = 2+\sin t$ has $N_0(0) = -2$ yet $\dot\Omega_{\rm fl} < 0$), and does not by itself force constancy without an end condition ($\alpha=\beta=0$, $H = h > 0$ has $N_0 = 0$ and $\Omega_{\rm fl} = 2h e^{-3ht}$). The incomplete $H=-t^3$ example tests the kernel, not the end theorem. For unbounded, nonintegrable ends the [subsequent normalized-energy and expanding-tail arguments A08a.23, .26–28](../../logs/20261229T080002Z.md#a-whole-axis-classification-without-an-integral-assumption) propose removing both extra end assumptions on the whole wedge. That separate argument, including the critical equality and the control of affine measure, is not assumed here or in the receipts. Clause 8 of the effective-coupling root instead requires $f>0$ and eventual signs $\dot a\ge0$ future and $\dot a\le0$ past.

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
     for the determinant of the quadratic part. By (20) and the time eigenvalue, $0\le\xi_m\le K_m$, $\zeta_m+\xi_m\le b_m/f\le1$. Choose $s_m=2$, $r_m=\min(1,5/(8K_m))$; then $\Delta=3-(r_m M\xi_m)^2-6M(1-r_m)\zeta_m$. **First discard** $K_m\le5/8$ (then $r_m=1$) or $\zeta_m\le0$: $\Delta\ge3-(5M/8)^2$. Otherwise (and only now; the prospective denominator at $M=64/25$ vanishes at $K_m=24/73$) $D_K=1+T_m-T_m/(2K_m)>0$. For $K_m<1$ use $(1+T_m)b_m/f=1+T_m(\zeta_m+2\xi_m)/(2K_m)$; for $K_m=1$ use $\zeta_m+\xi_m\le1$ directly. Hence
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
   strictly above the Lean-certified $9/11$ and strictly below the power-family optimum $8/3$. Moreover (A08a.8b), setting $y_{\rm fl} = \sin z_{\rm fl}$ ($\lvert z_{\rm fl}\rvert < \pi/2$, $\dot z_{\rm fl} = h\cos z_{\rm fl}\,P_{\rm sp}(\sin^2 z_{\rm fl})$) defines a globally invertible smooth scalar coordinate via $d\phi_{\rm sc}/dz_{\rm fl} = \sqrt{2w_{\rm fl}/P_{\rm sp}}$ (positive and periodic in $z_{\rm fl}$) and potential $V(\phi_{\rm sc}) = h^2(r_{\rm fl} - g_{\rm sp} w_{\rm fl})$ that explicitly realizes the **residual** $D$ as a canonical minimally coupled scalar field ($\dot\phi_{\rm sc}^2 = N$, energy density $h^2 r_{\rm fl}$). Physically, $V(\phi_{\rm sc})$ has a **local minimum** at the asymptotic ends $x_{\rm sp} = 1$ (for the original coefficients $V|_{x_{\rm sp}=1} \approx 1.608 h^2$, $d^2V/d\phi_{\rm sc}^2\big|_{\rm end} \approx +1.698 h^2 > 0$; the exact mass squared for either choice is $h^2 P_{\rm sp}(1)(3-P_{\rm sp}(1))$ by conservation and $d\phi_{\rm sc}/dz_{\rm fl}$) and a **local maximum** at the bounce $x_{\rm sp} = 0$ ($V|_{x_{\rm sp}=0} \approx 1.980 h^2$): contracting Hubble anti-friction ($H < 0$) drives $\phi_{\rm sc}$ out of the past minimum and over the hilltop so it settles into the adjacent future minimum—underscoring that this realization is a profile-specific classical reconstruction of $D$ and does **not** realize $T^Q$ or supply a quantum state.
4. *Fixed-geometry radiation-transfer sensitivity (R14v3P2):* At fixed metric $g$, transferring a conserved isotropic traceless radiation component $C_r/a^4$ from $D$ to $T^Q$ subtracts $4C_r/(3a^4)$ from the residual null sum $N$. Any $C_r > 0$ immediately violates residual NEC on all $N \equiv 0$ solutions (including the $F=0$ power and the $\nu=2/3$ optimizer at $\delta=0$) and also breaks both (22) and its rescaling’s strict residual NEC in the asymptotic tails (since $a^{-4}$ decays slower than $N$'s exponential falloff $e^{-4.486\lvert\tau\rvert}$ governed by $2P_{\rm sp}(1) = 4.486$). By contrast, the flat radiation power $a = \cosh(ht)$ at $(\alpha h^2,\beta h^2) = (1/2, 1)$ ($c_* = 6$, $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p = \rho/3$, $\mathcal I = -\pi h$) permits positive transfer across $0 \le C_r \le 3h^2/2$.
5. *Weighted splitting at $\beta = 0$ and the Woolgar–Wylie caveat:* On smooth **full flat $\mathbb R^3$ slices** over the whole cosmic axis, with $\beta = 0$, **global** $f > 0$ and $N \ge 0$, and one two-sided complete null geodesic (so $d\ell = a\,dt$ makes *all* null geodesics complete and straight conformal lines are achronal), setting $\psi = -\log f$ gives the synthetic-dimension-five (spacetime dimension four) Bakry–Émery Ricci contraction $\mathrm{Ric}^5_\psi(l,l) = R_{ll} - f''/f = N/(a^2 f) \ge 0$. Comparing with Woolgar and Wylie [40, Theorem 1.6(i), Def. 1.3, (4.7), §5] at synthetic dimension $5 > 4$ requires an explicit caveat: although their theorem statement prints no extra weighted-completeness assumption for $N_{\rm syn} > n$, their following paragraph and conformal-rescaling proof in §5 invoke divergence of $\int f\,d\ell$ at **both** ends. To use their proof impose this on **all** null generators, in addition to all-null completeness, a null line and global weighted null convergence; their conclusion is a smooth closed achronal totally geodesic null hypersurface containing the line with potential constant along its generators, not global metric splitting into Minkowski space. That divergence holds automatically under a uniform positive floor $f \ge f_0 > 0$ (as in test 1), but is not supplied by the pointwise inequality $f>0$ in isolation. Our direct flat Riccati proof avoids weighted completeness completely: setting $\theta_{\rm vol} = 2H/a$ and $v_f = \sigma_f$ at $\beta = 0$, $Z = \theta_{\rm vol} + v_f$ satisfies
   $$
   Z' = -\frac{N}{a^2 f} - \frac{\theta_{\rm vol}^2}{2} - v_f^2 \le -\frac{Z^2}{3},
   \tag{25}
   $$
   since $3(\theta_{\rm vol}^2/2 + v_f^2) - (\theta_{\rm vol}+v_f)^2 = \tfrac12(\theta_{\rm vol}-2v_f)^2 \ge 0$, forcing $Z \equiv 0$ and $H \equiv 0$ directly on both affine tails without any floor on $f$. At $\beta \ne 0$, $\mathrm{Ric}^5_\psi(l,l)$ acquires the unsigned term $2\beta H^2 R_{ll}/f$, so the weighted splitting route does not transfer.

   In a **general** chart at $\beta=0$, global residual NEC and $f>0$ give $G_{ll}\ge f''/f$ on an affine null line. Multiply by $\chi^2$ for smooth compactly supported $\chi$ and integrate by parts:
   $$\int\chi^2G_{ll}\ge\int(\chi(\log f)'-\chi')^2-\int(\chi')^2.$$
   Dilate a fixed cutoff equal to one near zero. The cost tends to zero and dominated convergence under (3) gives nonnegativity, not metric rigidity. Neither splitting nor a floor is needed.

**Flat WEC beyond powers** ([A08a.29–30a](../../logs/20261229T080002Z.md#wec-outside-the-power-family); analytical). Within (3), Theorem 2b already covers $\alpha<0,\beta\le0$. For $\alpha=-b_a<0,\beta>0$ the density alone bounds $\beta H^2\le1$. Otherwise take $z_H=|H|>1/\sqrt\beta$ at some time and orient toward $z_H'\ge0$ there, primes here in the chosen cosmic direction. While increasing, (9) gives $z_H''+3z_H z_H'\ge d_H z_H^3$ with $d_H=(\beta-z_H(0)^{-2})/(2b_a)>0$ (the other orientation of the mixed term is stronger). Thus increase persists. Take $k_H>0$ with $k_H(3+2k_H)<d_H$; while $z_H'\le k_H z_H^2$, the derivative of $z_H'-k_Hz_H^2$ has a positive lower bound. The resulting persistent $z_H'\ge k_H z_H^2$ contradicts global existence. Now the bounded-$H$ argument after (20) proves staticity. No sign of $F$ was assumed.

Conversely at $\alpha>0$ one need not stop at the **power** ceiling $9/2$. For $9/2\le\beta/\alpha\le617/100$, retain the flow and formulas (22)–(23) but use
$$1000P_{\rm sp}=1800+520x_{\rm sp}+200x_{\rm sp}^2+35x_{\rm sp}^3+300x_{\rm sp}^4-955x_{\rm sp}^6,\quad B_{\rm fl}=.999,\quad L_{\rm fl}=B_{\rm fl}\alpha/\beta.$$
On 64 equal cells the Bernstein lower tests at both coefficient endpoints are $P_{\rm sp}\ge1.8$, $-2.34<g_{\rm sp}'\le-1.28$, $w_{\rm fl}>.00129$, $r_{\rm fl}-g_{\rm sp}w_{\rm fl}\ge.003$, $3B_{\rm fl}P_{\rm sp}(0)-6L_{\rm fl}(g_{\rm sp}+2x_{\rm sp})>2.63$ (prime in $x_{\rm sp}$). Interpolate in $L_{\rm fl}$, not the ratio. The same geometry gives negative finite total average with residual DEC and positive tail density, hence not SEC. The active scale costs $c_*=5.3946$, $\inf F=1-4L_{\rm fl}-2B_{\rm fl}$, $D_2\ge2B_{\rm fl}|g_{\rm sp}(0)g_{\rm sp}'(0)|>4.6$; the $+12$ Maxwell ratio $31/6$ is included with $h^2\ell_{\rm P}^2=.999(360\pi)/(62n_v)$, not a Maxwell state. This is distinct from the [power budget](../../logs/20261229T050002Z.md#L43-L75) using $D_{\max}\sup|R|$, a **pointwise** second ratio $4D_{\max}\mu_{\rm f}^2=2D_2$, and a floor on $f$, not on $F$. For example at $\kappa_{\rm f}=4$, $(\alpha h^2,\beta h^2)=(-1/8,3)$ both brackets vanish, $\inf f=3/2$ but $\inf F=-9/2$, $D_2=96$, $c_*=36$ and $D=6h^2g$ has NEC and SEC only. A budget optimum or jump for that different problem is not used here.

**Which bracket?** Equation (24) retains the low-degree construction to exhibit the radiation obstruction with $P_{\rm sp}(1)>2$. For the same infimum [A09b v5](frw-classification.md) gives $(2349/1183,2.48416)$, then [A08a v5](flat-frw-rigidity.md) gives $(117819/59273,8280723/3333461)$ by a coefficient-dependent **constant** exponent and a different speed with endpoint value 2. These are analytical comparisons, not amendments to the chart predicate. For fixed speed, lowering the coefficients to optimize amplitude can introduce an interior zero of $N$ and destroy all positive radiation slack. Conversely strict slack at a slightly higher budget permits positive transfer. The [subsequent speed III and contact tests](../../logs/20261229T080002Z.md#new-quantitative-checks) report costs below $2.4798$ and distinguish strict scalar reconstruction from contact at saturation; these further optimizations are not inputs to (24) or a sharpness claim.

### 4.2. All-curvature conditional rigidity for $\alpha > 0$ (A09b Part I)

In the tachyonic-scalaron half-plane $\alpha > 0$, positive effective coupling $F > 0$ and residual NEC need only hold on the open set $\{Y > 0\}$—with no positive lower bound on $F$, no null line, no integrability, and arbitrary $k,\beta\in\mathbb R$—to force geometric null convergence $Y \le 0$ globally. This conditional sign structure is strictly distinct from the **global** $N_0 \ge 0$ premise of Theorem 2b.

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

*Necessity of hypotheses `[Analytical]`.* Both the whole cosmic axis and strict $F > 0$ are sharp: (i) on $\lvert t\rvert < 1/2$ with $k=\beta=0$, $\alpha = 1/4$, $a = e^{t^2/2}$, $H = t$, one has $Y = 1 > 0$, $F = 1/2 - t^2 > 0$, and $N = 1 > 0$; (ii) globally on $\mathbb R$ with $k=\beta=0$, $a = \sqrt{\cosh(2ht)}$ ($h>0$), $4\alpha h^2 = 1$, one has $Y = 2h^2\operatorname{sech}^2(2ht) > 0$, $R = 12h^2$, $F = f \equiv 0$, $N \equiv 0$, $D = -3h^2 g$, and a complete achronal null line with finite negative ANEC.

### 4.3. Closed-FRW two-end quartic calibration for $\alpha \le 0$ (A07d, A07j, and A07j.3)

On closed FRW ($k=+1$) in the non-tachyonic Starobinsky half-plane $\alpha \le 0$, neither Theorem 2a nor Theorem 3 applies. Passing to conformal time $d\eta = dt/a$ and reciprocal scale factor $v(\eta) = 1/a$ yields an exact fourth-order two-end calibration that establishes the closed-universe rigidity baseline before §5's counterexamples.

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
  Hence $Q_{1/2}>0$ even at equality in the constant term, since $v>0$ inside. Substitution excludes noncosines through **$17/6$ inclusive for WEC**, or **$51/2$ inclusive for $A_{\rm amp}\le9/11$**. This endpoint argument is by hand, not the strict clause 5 itself. The old $36/7$ used only $2\beta S_X\le A_{\rm amp}$. These results exclude profiles, not coefficients or de Sitter.
- *NEC with $F>0$ alone.* For $C_\star>0$ set $c_H=C_\star/b_a=2\varrho-4$, $t_s=s/c_H$. The estimate $C_\star S_X\le1$ alone cannot close clause 4: the second entry divided by $C_\star$ is
     $$
     \frac{1}{3} + \frac{(1/3 + 2t_s)^2}{6t_s - 1 - 2c_H t_s^2} > \frac{11}{9}
     \tag{31}
     $$
     on the entire positive-denominator domain, because $(1/3 + 2t_s)^2 - \frac89(6t_s - 1) = (2t_s - 1)^2 \ge 0$ and $-2c_H t_s^2 < 0$. The infimum **$11/9 \approx 1.2222$** is approached as $t_s = 1/2, c_H \downarrow 0$ (explicitly **refuting** an earlier extrapolated uniform floor $K_{\min}/C_\star \ge 1.233$: at $c_H = 1/100, s = c_H/2$, the ratio is $4397/3591 \approx 1.22445 < 1.225$). This is a limiting infimum over coefficients, not an optimum at fixed $c_H$. The unclassified **intervals** for positive $F$ in this comparison are $(2,7)$ for NEC and $(17/6,7)$ for WEC; isolated reported vacuum ratios $17/5,69/20,7/2,18/5,15/4,19/5,4$ (A03b–c) are unchecked here and not an interval result.
- **Half-floor without regular-end assumptions** `[Analytical]`. Suppose $\alpha=-b_a<0$, $C_\star>0$, global cosmic time, full round slices with a null line ($L\le\pi$), $N\ge0$ and $F\ge1/2$ globally. Then $2b_aY\ge C_\star X-1/2$. If $X>1/(2C_\star)$ anywhere, orient time so $H\ge0$ there. Since $\dot H=Y+v^2$, $\dot X=2HY$, the excess persists, $H$ grows at least linearly and ultimately $\dot H\gtrsim H^2$, impossible. Thus $C_\star S_X\le1/2$. Bounded $u$ and finite conformal height give endpoint limits $v=0$ (otherwise cosmic time is finite). The angle bound gives $B'\ge4b_aY^2$ and $B=-2b_ar_{\rm cl}+O(v)$.

  If $B<0$ anywhere then $r_{\rm cl}\ge c_r>0$ near the left end. Integrate $(Y/v^4)'=r_{\rm cl}/v^6$ from there to a fixed interior point of this tail. Over just the first conformal length $v/(2+2\sup|u|)$ the function stays at most $3v/2$, giving $Y\le O(v^4)-c'/v$ with $c'>0$, contrary to the lower bound above. So $B\ge0$; reflection gives $B\le0$. Thus $Y=0$, and the two zero ends force the full cosine. For $C_\star\le0$ retain the end hypotheses of (29) unless supplied separately.

- **When ends are automatic** ([closed companion v5 §3.1](closed-frw-rigidity.md)). Take $b_a>0$ and the same whole-axis round geometry with global NEC. If $S_X<\infty$, the two primitives vanish without assuming bounded $\dot Y$. Indeed $v$ has zero limits as above. By (8),
  $$\ddot Y+3H\dot Y\le-6Y^2+[(C_\star X-1)/b_a+4(H^2-v^2)]Y\le M_Y$$
  for a finite constant. The signed integral of $Y=\dot H-v^2$ on each unit interval is uniformly bounded, giving a bounded value somewhere on each of $[t-3,t-2]$ and $[t-1,t]$. Between those points $|\dot Y|$ is bounded somewhere by the mean value theorem. Integrate $(a^3\dot Y)^{\displaystyle\cdot}\le M_Y a^3$ forward from that point; bounded $H$ controls scale ratios. Reflection gives the opposite bound. This bounds $\dot Y$ and then $Y$, giving both limits. Finite amplitude bounds $U$, hence $H$ by the whole-axis Riccati comparison $\dot H\le\sup U-2H^2$, and $v$ by $\int vdt\le\pi$ and bounded logarithmic derivative. This proves the whole-axis small exclusions, including for $C_\star\le0$. For $C_\star>0$, $F\ge\delta_F$ similarly implies $C_\star S_X\le1-\delta_F$ by the excess argument; when $c_H\ge9/8$ the expansion above suffices already at $\delta_F=(2c_H-1)/(4c_H-1)$.

  For $\beta>0$, WEC also bounds $X$. If $X\ge X_0>1/\beta$ and $Y\ge0$, orient to $H\ge0$. Equation (9) gives $2H\dot U\ge YU+(\beta-1/X_0)X^2/b_a\gtrsim U^2$. Thus $H>0$, $X$ cannot decrease, and $\dot Y=\dot U>0$ at $Y=0$. This persists, forcing $\dot U\gtrsim U^{3/2}$ since $H^2\le U/2$, impossible. So $Y<0$ above the threshold. Orient to contraction at an excess: $X,v$ cannot decrease until a turn, which finite height forces. At each such turn $v^2\ge X_0$. For conformal distance $d$ on either side up to any fixed $d_*<\arccos((\beta X_0)^{-1/2})$, $v''+v=-Y/v>0$ gives $v\ge\sqrt{X_0}\cos d$ by the sine kernel, preventing first exit or a cosmic end there. All these turns lie in a compact interior substrip; their largest $X$ is a global maximum. The two-point argument forces a cosine with negative density, impossible. Hence $\beta S_X\le1$. This removes the prior regular-end assumption in the stated W exclusion, not in arbitrary irregular NEC classes.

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

so A03i provides **no uniform positive floor** on $F$ across $\varrho \to \infty$ (and does not yield strict $F > 0$ at $A = 0$). Combining (37) with the closed-height and homothety bridge gives residual-WEC+DEC (`1110`), $f > F > 0$ closed-FRW counterexamples for all $\varrho \ge 7$ (note that the static sign mirror of A03i would remain NEC-only and non-GH, and is not audited here).

**Reproduction and provenance.** The [first calculation](frw-anec-classification.review.md) and [second calculation](frw-anec-classification.review2.md) (reports on v2, manuscript 57a6261f, report SHA-256 prefixes 7864bc22 and b183f4e8) checked the A03i signs, not the original search. For the refined comparison use [A03 v5 §§4.4–6](positive-coupling.md#L440-L473). In (37) use the same clearing as after (35) with $K=1$, $q=q_A$. Form $P_F=q_A^2F$, $P_\rho=q_A^4\rho$, $P_N=q_A^4N/(1-x)$ from (8)–(9). Cancel all exact factors **before** testing endpoints. Apply the Bernstein conversion after (21) first in $2000A/37$, then in $x$. The positive tests $q_A,P_F/A,P_\rho,P_\rho-(1-x)P_N$ have respective bidegrees $(2,4),(9,17),(18,34),(18,34)$ and need no splits. For $P_N/A^2$ of bidegree $(16,33)$ take 16 equal $x$ cells. In particular $N<\rho$ at finite time. These checks recover final polynomial signs, not a certificate of optimal search or a new proof replay.

In fact (38) is the **infimum for each member**, not just an upper bound ([A03 v5, sharp floor](positive-coupling.md#L461-L473)). Divide $(P_F-F_\infty q_A^2)$ exactly by $A(1-x)$; apply the same unsplit transform of bidegree $(9,16)$. The least of the 170 controls, at $(9,16)$, is $4960602824518294153646926749/3276800000000000000000000000>3/2$. Thus $F>F_\infty$ at finite times and $\varrho\inf F\to9/10$.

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
   - On $[10,28]$ the finite-row comparison gives $0.0065\le\inf F<0.04$, $1.06<\sup 2\beta X\le1.20$, $\sup|\alpha R|\le0.77$. On $[7,10]$ the corresponding ranges are $[0.01,0.09)$, $(1.22,1.30]$, $\le1.20$. For a reproducible amplitude lower test use $3\beta(X+Y)$ at $x=0$ or the two eigenvalues directly: $\max(|3\beta(X+Y)|,|\beta(3X+Y)|)\ge3\beta X/2$. In fact the rows exceed $3/2$ by the stronger tests below.
   - Reproduce the finite-row bounds by $H/\sigma_0=T_0(1-2(1-x)q'/q)$, $X/\sigma_0^2=(H/\sigma_0)^2+(1-x)q^2/K^2$, $Y/\sigma_0^2=(1-x)[\partial_{T_0}(H/\sigma_0)-q^2/K^2]$. At each coefficient endpoint check the two-sided polynomial inequalities after clearing positive denominators; for the amplitude lower test evaluate $3b_* (X+Y)/\sigma_0^2$ at $x=0$ (or test $b_*(3X+Y)/\sigma_0^2$ there). Upper bounds interpolate affinely before maximizing. The additional [A03 v5 bounds](positive-coupling.md#L360-L372) enclose $(A_{\rm amp},D_1,D_2)$ on the two respective bands in $(1.8,2.1]\times(1.29,1.40]\times(3.86,4.28]$ and $(2,2.3]\times(1.24,1.33]\times(3.76,4.15]$. To distinguish these rational comparisons from sampled peaks put $\bar Y=Y/\sigma_0^2$, $Y_j=q^{2+j}[(1-T_0^2)\partial_{T_0}]^j\bar Y$. Check $|\bar Y|\le\bar Y(0)$ and the amplitude endpoints as above, then test the upper bounds $d_1,d_2$ via $d_1^2\bar Y(0)^2q^6-b_*Y_1^2$ and $d_2\bar Y(0)q^4\pm b_*Y_2$ on eight equal $x$ cells. For the lower tests use $T_0=13/50,0$ respectively. These tests are affine in $b_*$ and disprove slowness separately from amplitude.
   - On the large-ratio tail A03i ($\varrho \ge 16573167/592000$): because $q_A = 1 + A P_{A,0} + A^2 P_{A,1}$ gives $Y = A Y_{\rm lead} + O(A^2)$ with $O(1)$ smooth profile $Y_{\rm lead}$, the $\alpha$-only normalization **degenerates to zero** as $A \downarrow 0$ ($(D_1^{(\alpha)}, D_2^{(\alpha)}) = (O(\sqrt A), O(A)) \to (0,0)$, e.g. $(0.0954, 0.0123)$ at $A = 10^{-3}$, $\varrho \approx 501.1$). On the physically active anomaly scale $D_{\max} = \beta$, however, $(D_1, D_2) = (D_1^{(\beta)}, D_2^{(\beta)})$ remain **$O(1)$** throughout the entire tail ($(2.156, 5.870)$ at $A = 37/2000$, $(2.136, 6.151)$ at $A = 10^{-3}$, approaching $(2.136, 6.171)$ as $A \downarrow 0$), as sampled, not interval enclosures. For uniform **lower tests**, take $q=q_A$ and $\sigma_0=1$. The unsplit transform gives $11q_A^2\pm Y_0/A>0$ and, at $T_0=2/5,0$ respectively, $Y_1/A>26q_A^3$ and $Y_2/A>108q_A^4$. Thus $D_1>26\sqrt\beta/11$, $D_2>108\beta/11$ in end units. Already $A_{\rm amp}\ge3\beta>3/2$ ($A_{\rm amp}\to3/2$).
3. *Hemisphere chart vs. full-sphere extension:* We never extend from the certified open hemisphere $\Upsilon_4 > 0$ by notation. In the certified hemisphere chart, off-axis geodesics aimed outward hit the omitted equator in arbitrarily short finite affine parameter, and causal diamonds near the equator are noncompact (so the chart itself is neither complete nor globally hyperbolic). Analytically, passing to the natural full-sphere manifold $\mathbb R\times S^3$ preserves all local tensor signs by $SO(4)$ isotropy, supplies compact Cauchy slices (hence global hyperbolicity), yields completeness of **all** causal and spacelike geodesics (by conserved spatial momentum $J = a^2\lvert d\mathbf p/ds_a\rvert_\gamma$ and $\inf a > 0$), preserves achronality of the designated great circle (every segment has conformal separation $< L < \pi$, equal to full round distance, barring timelike shortcuts), and implies smooth and $C^0$-inextendibility [48, Theorem 1] of the full-sphere spacetime (not of the hemisphere subchart).
4. **Radiation transfer at fixed geometry.** Adding a conserved radiation density $C_r/a^4$ to the model term subtracts $4C_r/(3a^4)$ from $N$. This changes the split in (1), not the metric. For (34) the exact residual-NEC tolerance is
   $$C_{r,\max}=\tfrac34\inf a^4N,\qquad C_{r,\max}\sigma_0^2=\min_{0\le x<1}\frac{3K^4P_N(x)}{4(1-x)q(x)^8}.$$
   The positive numerator at 1 makes the minimum finite and attained away from that end; divide by $b_*$ for $C_{r,\max}/\beta$. The following rational comparison is outside the chart roots. In Table 5 order the **floors in parts per million** of the left/right relative tolerances are $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$. Thus endpoint enclosures are $[0.36\%,0.853\%]$ and $[0.000804,0.002854]$ in the absolute dimensionless normalization. A $0.39\%$ relative transfer fails on the $K=616$ row, but $0.4\%$ is tolerated throughout each other row. It is false that every profile fails below $0.4\%$.

   **Reproduction of the bounds** `[Computer-assisted / Analytical]`. For a lower threshold $j$ check positivity of $3\cdot10^6K^4 P_N-4j b_*(1-x)q^8$ on dyadic cells of depth 7. On each substitute $x=(i+y)/2^7$ and for monomial coefficients $a_m$ of degree $n$ test all $\sum_{m\le k}a_m\binom{k}{m}/\binom{n}{m}>0$. For the upper threshold $j+1$ use $x=0$ except at the left endpoints of rows 2 and 3, where use $117/1024$ and $83/1024$. At a fixed $x$ the relative value interpolates affinely in $w=\tau_{\rm int} B_1/b_*$; its minimum need not peak at a coefficient endpoint. On row 2 $w=7381/10000$ passes 8875. For 8876 the test at zero decreases with $w$ and that at $2113/20000$ increases; their necessary half-intervals do not overlap. Other rows are bounded above by testing both endpoints at zero except row 3 at $83/1024$. Thus the **maximum over these five interpolations only** lies strictly between $0.8875\%$ and $0.8876\%$. For absolute bounds replace $10^6$ by $10^9$ and $b_*$ by 1; use 804467 below (depth 3), 2853625 above at $0,2113/20000,203331/2500000,0,0$ respectively, with ordinary affine interpolation. These comparisons concern NEC, not preservation of DEC or a state prescription.

   For A03i set $B_A(x)=3N/[4A^2(1-x)q_A^4]$, continuing the cleared expression through $A=0,x=1$. Since $B_0(1)>0$, minimizers of $B_A/(1-x)$ stay away from 1 as $A\downarrow0$, so $C_{r,\max}/A^2\to\min B_0/(1-x)$ in the unit-rate normalization of (37). The limit is approximately $0.165$, **not** the exact constant $0.165$: the same test for $10^9 B_0-164904282(1-x)$ at depth 18 is positive, and the next integer fails at $1618989/12500000$. Any fixed positive transfer eventually fails.

   **Not a change of renormalization convention.** On the Einstein static universe $X=a^{-2},Y=-X$, (9) gives $T^Q_{tt}=3(\alpha+\beta)/a^4$. In units $\ell_{\rm P}^2/(360\pi a^4)$ (42) gives $(6,51/2,132)$ per scalar, Majorana and vector at $-18$. The local vector entry is $222$ at $+12$. Holding the **old reference** 132 fixed would leave $-90$ per vector, i.e. $-n_v\ell_{\rm P}^2/(4\pi)$ in $a^4$ times the density. That subtraction mixes prescriptions: changing the renormalized tensor and its local reference consistently shifts both by the same amount, leaving the excitation unchanged. It is not an inferred Casimir radiation bath, a reason to tune the action, or an NEC transfer comparable to the percent bounds. See §6.1.

### 5.2. Unphysical-$\beta < 0$ open-FRW vacuum-plus-$\Lambda$ bounces (A04)

For the remaining quadrant $\alpha < 0$, $\beta < 0$, we record the global fourth-order ODE bounce with pure cosmological-constant residual $D = -\Lambda g$. **Physical caveat:** Because $\beta < 0$ violates unitary conformal-field positivity ($a_4 > 0$ [9, 10]) and cannot be shifted by any $R^2$ counterterm or traceless state contribution, Theorem 6 belongs strictly to the unphysical mathematical branch of (1).

**Theorem 6 (open cosmological-residual chart negations)** `[Lean: 4D chart]` (`anec-m2gh-u3-all`, Challenge 279–282). *For every $\alpha<0,\beta<0$, $\neg\mathcal P(\mathcal T_j(\alpha,\beta),\mathcal A_{\rm gh})$ holds for each $j\in\{\Lambda,W,N\}$.* The cosmological law quantifies over $\Lambda\ge0$; the root neither fixes its value nor exposes a scale factor, equality for the integral, all-geodesic completeness or asymptotics.

**Witness and interpretation** `[Analytical]`. For every $\alpha < 0$ and $\beta < 0$, set $\sigma = \sqrt{-\alpha}$, $r_{\rm op} = \beta/\alpha > 0$, and tuned $\Lambda = 3r_{\rm op}/\sigma^2 = -3\beta/\alpha^2 > 0$. There exists a smooth positive scale factor $a$ on $\mathbb R$ such that the horospheric open-FRW metric $g = -dt^2 + a(t)^2(dx^2 + e^{2x}(dy^2+dz^2))$ solves $G = -\Lambda g + T^Q[\alpha,\beta;g]$ globally, has Cauchy coordinate time ($\mathcal A_{\rm gh}$), and admits a two-sided complete achronal null geodesic with finite strictly negative total integral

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

   **Reported samples only** ([A04 §6](open-vacuum-bounce.md), not a validated integration). Fixed-step RK4 of (40) from the tuned datum, steps $1/2000,1/4000$, at $r_{\rm op}=1$ on $[0,10]$ gives sampled $\max|E_s|\simeq1.737$, ratios $(1.132,3.487)$, sampled minimum $F=-3$. At $r_{\rm op}=100$ on $[0,2]$, $f$ reaches about $-15.190$ at $\tau_s\simeq0.4485$, far below its central value. Neither resolution agreement nor a finite window proves a global extremum or a whole interval of ratios. The older $0.1,1,5$ sample is not a bound. For comparison, inserting the zeroth-order open Einstein solution into the correction yields $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2$ to first order, positive for $|\beta|\Lambda\ll1$; this reduction is not the orbit solved here.
3. **Prescribed $\Lambda>0$ and homogeneous data** (A15, outside the root). Put $d_\Lambda=\Lambda\sigma^2/3>0$ and solve $(r_{\rm op}+1)U_b^2-U_b=d_\Lambda$ for $U_b>0$. Start with $h_s=p_s=q_s=0$, $U_s=U_b$; $q_s'=2d_\Lambda+U_b>0$. In (41) replace the $(1-U_s)$ product by $(U_b-U_s)[(r_{\rm op}+1)(U_b+U_s)-1]$. The bracket is at least $d_\Lambda/U_b>0$. Once $h_s>0$, $U_s<U_b$, return to zero is impossible, $V'_{\rm ode}\le C_{\rm op}U_b^2$, and the product stays bounded below by a positive constant from any strict entry onward. As before $(\log V_{\rm ode})'\le-\mathrm{const}\,U_s'$ there, proving continuation and exponential ends (reverse for the past). At any turn $F=-r_{\rm op}U_s-d_\Lambda/U_s-(p_s-U_s)^2/U_s<0$; $f_b=1-2U_b$ need not be negative.

   On a compact central interval with $q_s'>0$ and both strict end entries, smooth dependence gives persistence of the ends on $L_{\rm ode}=d_\Lambda$ (the $U_s$ derivative there at the center is $2(r_{\rm op}+1)U_b-1>0$). For **one quadratic bounce**, displace to $h_s=q_s=0$, $p_s=\epsilon>0$, $(r_{\rm op}+1)U_s^2-U_s=d_\Lambda+\epsilon^2$. Then $p_s\ge\epsilon$ centrally; a relative neighborhood of this displaced datum retains positive slope and opposite endpoint signs. Not a neighborhood of the quartic datum: $p_s=-\epsilon$ instead gives three turns by the opposite central crossing and Rolle's theorem ($h_s'''>0$). No inhomogeneous stability follows.

4. **Any prescribed positive vacuum turn** ([A04 v5 §§6.3–6.7](open-vacuum-bounce.md#L477-L582)). Put $K_r=1+r_{\rm op}$. At $h_s=0$ the constraint gives $K_rU_s^2=U_s+p_s^2+d_\Lambda$. Completing the square,
   $$K_rF^2-r_{\rm op}(1+4K_rd_\Lambda)=[2K_rp_s-(2K_rU_s-1)]^2,\qquad F\le-\sqrt{4r_{\rm op}d_\Lambda+r_{\rm op}/K_r}.$$
   This is an **upper** bound at a turn, not the orbit minimum. Equality has $p_s=\sqrt{(1+4K_rd_\Lambda)/(4K_rr_{\rm op})}$ and $U_s=p_s+1/(2K_r)$, so $f=r_{\rm op}/K_r>0$. The companion treats global attainment for $r_{\rm op}\ge200$; the [later A15.11 continuation](../../logs/20261229T110003Z.md#sharp-turns-without-a-large-ratio-restriction) proposes every ratio at $q_s=0$, not arbitrary data. No such attainment is required here.

   Write $y_T=p_s/U_s$, $m_T=\max(3|y_T|,|y_T-2|)$ and $T_T=\max(6|1-y_T|,r_{\rm op}m_T)$. The joint amplitude at the turn is $U_sT_T$, and $U_s(K_r-y_T^2)>1$. For $|y_T|\ge1$ it exceeds 3. Otherwise $(K_r-y_T^2)/T_T\le(1+y_T)/6+1/m_T\le11/12$ (split at $1/2$). Thus $A_{\rm amp}>12/11$. The lower endpoint is not included; [A04 v5, lines 561–590](open-vacuum-bounce.md#L561-L590) approaches it with $r_{\rm op}=2$, $y_T=1/2$ and $d_\Lambda\downarrow0$ on a different family. The separate unit pointwise scalar test also fails: if $m_s|p_s-U_s|\le1/6$, then $m_s E_s>5/6$, $-F\ge r_{\rm op}U_s>2/3$ by the turn constraint, and $(\sigma^2 U)''=-F E_s$ in normalized time there, violating $m_s|(\sigma^2 U)''|\le |\sigma^2 U|$. This does not estimate the global $Y$ ratios. The displaced and prescribed orbits above have finite negative Einstein integral by the same integration by parts and exponential ends, $D=-\Lambda g$ and $T^Q_{ll}=G_{ll}$.

   The [alternative trace match](open-vacuum-bounce.md#L642-L658) on a special open cosh family $0<r_{\rm op}<1$ is **not** another such vacuum law. For $\bar\beta=\widetilde\beta/\sigma^2>0$ its residual has a negative radiation term proportional to $-(1-r_{\rm op})(\bar\beta+r_{\rm op})a^{-4}$, hence fails all four tests. The [subsequent A15.12–13 and A06d comparisons](../../logs/20261229T110003Z.md#coupling-floors-and-an-averaged-sign) vary the assigned law, constant or radiation. Neither a common positive floor for two coefficients nor a positive model average restores residual NEC. No cell for (1) with NEC is changed by those proposals.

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
  (and half that, $\Delta\alpha = -48\pi G_{\rm N}\alpha_0$, when the action term is instead written with a half coefficient $\frac{\alpha_0}{2}I_2$ [21, (2.10)]; [25, (2.13a)] gives the variation). Switching the vector prescription from $\chi_{\rm vec} = +12$ to $\chi_{\rm vec} = -18$ lowers $\alpha$ by $30 n_v \ell_{\rm P}^2/(360\pi) = n_v\ell_{\rm P}^2/(12\pi)$, which corresponds to the full-action counterterm $\kappa = +n_v/(1152\pi^2)$ (checked directly: $-96\pi G_{\rm N}\cdot n_v/(1152\pi^2) = -n_v\ell_{\rm P}^2/(12\pi)$). **Transfer vs. theory change:** an uncompensated action change alters the equation. A pure scheme change accompanied by the opposite renormalized gravitational shift leaves the effective $(\alpha,\beta)$ fixed. A state/radiation transfer at fixed metric instead changes the proposed residual and tests a new predicate (§5.1). If $Q_q=T^Q[a_q,\beta;g]$ denotes only the proposed field term, then $D+Q_q=G-(a_q-\alpha)H^{(1)}/6$; a statement about $G$ is not generally one about this split or about realized matter.
- *Unshifted mixtures (A08a.10) and Planck-scale numbers:* Every nonempty free-field list in (42) has $\beta > 0$ (ruling out Theorem 6 and Appendix A regardless of $\Delta\alpha$). A lone Maxwell vector at $\chi_{\rm vec} = -18$ ($\Delta\alpha = 0$) even satisfies $\beta + 9\alpha = (62 - 162)\ell_{\rm P}^2/(360\pi) < 0$ (placing it inside Theorem 2b's flat monotone wedge and giving $A_{\rm amp} \simeq 1.91\times 10^{-7}$, $\min F > 0.99999995$ on closed de Sitter at $h\ell_{\rm P} = 10^{-3}$). For one vector plus $n$ real scalars at $\Delta\alpha = 0$, the ratio is $\beta/\alpha = (n+62)/(n+\chi_{\rm vec})$:
  1. **Flat bounces (A08a.8 & $\nu=2/3, 1$):** At $\chi_{\rm vec} = -18$ and $+12$ respectively, $n = 82$ and $n = 28$ realize $\beta/\alpha = 9/4$ (matching A08a.8 and the $\nu=2/3$ optimizer with zero shift), while $n = 98$ and $n = 38$ realize $\beta/\alpha = 2$ (matching the flat radiation power $a = \cosh ht$). For A08a.8 at $\beta/\alpha = 9/4$, one copy gives $h^2\ell_{\rm P}^2 = \frac{297}{256}\pi$ ($\chi_{\rm vec} = -18, n=82$) and $\frac{297}{160}\pi$ ($\chi_{\rm vec} = +12, n=28$). For $n_s$ real scalars alone (requiring a shift only for the listed bounces here, not the scalar-only $b_{\rm list}=1$ profile in §3.2), the flat exponential (rate $h$), $\nu=2/3$ optimizer, $\nu=1$ radiation power, and A08a.8 require squared rates (width $\mu_{\rm f}$ for the powers, $h$ otherwise) in Planck units $\text{rate}^2\ell_{\rm P}^2 = (18,\, 405,\, 360,\, 167.0625)\pi/n_s$ (with $\Delta\alpha\,\text{rate}^2 = 0,\, -5/8,\, -1/2,\, -33/128$ respectively).
  2. **Closed bounces (Theorem 5):** For $n$ copies of $(12, 0, 1)$ at $\Delta\alpha = 0$, $\chi_{\rm vec} = -18$ yields $(-6, 74)$ ($\varrho = 37/3$, inside Theorem 5's first row), whereas $\chi_{\rm vec} = +12$ yields $(24, 74)$ and requires $\Delta\alpha = -n\ell_{\rm P}^2/(12\pi)$ ($\kappa = n/(1152\pi^2)$) to reach the same ratio. At $\varrho = 37/3$, linear interpolation (33) gives $u_* = 2044287/98150000 \approx 0.02083$ and $b_* \approx 0.25688$, hence asymptotic $H_\infty^2\ell_{\rm P}^2 = 60\pi u_*/n \approx 3.926/n$ and central curvature **$R(0)\ell_{\rm P}^2 \approx 113.13/n$** (needing $n \ge 114$ even to push $R(0)\ell_{\rm P}^2 < 1$).
  In every case, large species multiplicity $n$ lowers curvature in Planck units (and similarly lowers $\sup\ell_{\rm P}^2\lvert R\rvert = 6480\pi/(n_s + \frac{11}{2}n_M + 62 n_v)$ on Theorem 1's $\alpha=0$ branch) **without** reducing the dimensionless anomaly-unit obstructions ($c_*$, $A_{\rm amp}$, $D_1$, $D_2$, or $\inf F$) or creating a parametric long-wavelength EFT limit.  A heuristic $\Lambda_{\rm sp}\sim M_{\rm P}/\sqrt n$ does not fix a numerical cutoff or identify a spectral amplitude with $R/\Lambda_{\rm sp}^2$. On the open tuned family even matching **only the magnitude** of the forbidden Euler sign gives $\sigma/\ell_{\rm P}=\sqrt{(n_s+11n_M/2+62n_v)/(360\pi r_{\rm op})}$ and $|R(0)|\ell_{\rm P}^2=6\ell_{\rm P}^2/\sigma^2$.
- *State and truncation limits.* Trace matching supplies neither the radiation constant nor a Hadamard state. No estimate here controls omitted higher-order or nonlocal terms, fluctuations, perturbative order reduction or dynamical stability. In particular [1, Condition 1 and the subsequent low-curvature qualification] is not decided by these exact effective-law examples.

### 6.2. Unified global energy-condition table

Table 6 collects the global pointwise energy conditions (in order **NEC / WEC / DEC / SEC**, where **`1`** = holds everywhere, **`0`** = fails somewhere, **`?`** = undetermined by hypotheses alone) for all three tensors—total $G$, conserved **residual tensor** $D = G - T^Q$ (no matter realization assumed unless explicitly constructed), and local anomaly tensor $T^Q$—alongside amplitude $c_*$ (or $A_{\rm amp}$), active-scale derivative ratios $(D_1, D_2) = (D_{\max}^{1/2}\lVert\partial_r Y\rVert_\infty/\lVert Y\rVert_\infty,\, D_{\max}\lVert\partial_r^2 Y\rVert_\infty/\lVert Y\rVert_\infty)$ (with $\alpha$-scale components $D_j^{(\alpha)}$ noted where informative), and $\inf F$. Formal status extends only to the stated law and chart clauses, not this diagnostic table. Approximate extrema are samples; §5.1 records the computer-assisted comparisons. On de Sitter profiles ($-\lambda_0 g$), $V_g(\lambda_0)$ denotes $(1,\, [\lambda_0\ge 0],\, [\lambda_0\ge 0],\, [\lambda_0\le 0])$.

**Table 6.** Unified global pointwise energy conditions (`NEC/WEC/DEC/SEC`: `1` holds, `0` fails somewhere, `?` undetermined) and active-scale ($D_{\max}^{1/2}$) diagnostics across Paper 1 families.

| Family and regime | $c_*$ or $A_{\rm amp}$;\; $\inf F$ | Active-scale $(D_1, D_2)$ (and $D_j^{(\alpha)}$) | Total $G$ | Residual $D = G - T^Q$ | Local $T^Q$ | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Minkowski (constant flat $a_0 > 0$) | $0$;\; $1$ | $(0, 0)$ | `1111` | `1111` | `1111` | Zero tensors; satisfies Thms 1–3 |
| Closed cosine or flat exponential, rate $h > 0$ | $h^2\max(12\lvert\alpha\rvert,3\lvert\beta\rvert)$;\; $1-C_\star h^2$ | $(0, 0)$ | `1110` | $V_g(1-\beta h^2)$ | $V_g(\beta)$ | Flat $e^{ht}$ past-incomplete; closed strict (29) gives $F>1/2$; with $\beta>0,\alpha/\beta\ge-9/31$ also $\beta h^2<31/52$; not (30) alone |
| General global solution of Thm 3 ($Y \le 0$ on $\mathbb R$) | undetermined | undetermined | `11??` | `????` | `????` | $k<0$ impossible $\implies G_{tt}=3X\ge 0$ (WEC); $H=-t^3$ fails DEC/SEC, Minkowski passes |
| Control $H = -t^3$ ($\alpha=1,\beta=-9$, flat) | $\infty$;\; $1$ | undefined ($\lVert Y\rVert_\infty = \infty$) | `1100` | `0000` | `0000` | $Y=-3t^2\le 0$ (Thm 3 vacuous); $N_0(0)=-12$ refutes conditional Thm 2b |
| Flat $F = 0$ strictness ($a = \sqrt{\cosh(2ht)}$, $4\alpha h^2=1,\beta=0$) | $3$;\; $0$ | $(4/(3\sqrt 3),\, 2)$ | `0000` | `1110` | `0000` | $D = -3h^2 g$; complete, $\mathcal I < 0$; extends to $0\le\beta/\alpha\le 4$ (`1110`, $F\le 0$) |
| Flat power optimum ($a=\cosh^{2/3}(\mu_{\rm f}t)$, $\widehat\alpha=\tfrac12, \widehat\beta=\tfrac98+\delta$, $0\le\delta\le\tfrac{5}{24}$) | $8/3$;\; $-8(1+\delta)/9$ | $(\frac{4}{3\sqrt 6}\sqrt{\frac94+2\delta},\, \frac94+2\delta)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1110` | `0000` | A08a.9 coefficient degeneracy; $\delta=0$ has $D=-\tfrac23 \mu_{\rm f}^2 g$; complete, $\mathcal I<0$ |
| Flat non-power bounce (**A08a.8**,  $L_{\rm fl}=\tfrac{33}{160},B_{\rm fl}=\tfrac{297}{640}$) | $(2.4929, 2.493)$;\; $-241/320$ | $(\approx 0.921,\, \ge 2.7312491)$; $D_2^{(\alpha)}\ge 1.2138885$ | `0000` | `1110` | `0000` | Original (22); scaling by $1000/1001$ gives (24); scalar residual (A08a.8b), fails $C_r>0$ tail |
| Flat radiation power ($a=\cosh(ht)$, $\alpha h^2=\tfrac12,\beta h^2=1$) | $6$;\; $-3$ | $(4/(3\sqrt 3),\, 2)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1111` | `0000` | $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p=\rho/3$; tolerates $0\le C_r\le 3h^2/2$ |
| Flat slow powers §3.1, $\nu\ge6$ | $6\nu^2/(3\nu-1)$; $1-(4\alpha+2\beta)h^2$ | $D_2=1/(3\nu-1),\ D_1=4\sqrt{D_2/2}/(3\sqrt3)$ | `0000` | `1110` | `0000` | Slow limit, diverging amplitude |
| Thm 1 explicit strict choices (13)–(14) | §3.1 endpoint formulas; $\inf F<0$ | $D_2=2D_{\max}\gamma_{\rm var}^2$ | `0000` | `1???` | `0000` | Homogeneous curved $(24,16)$ for amplitude and $D_2$; strict curved $\alpha=0$ gives $(9/2,3)$ and $D$ `1001` FRW, `1100` static |
| Closed first-quadrant W cover, $z_c\in[0,1/3]$ | $\max(12/5,48z_c/5)$; $-(3+16z_c)/5$ | $(8/(3\sqrt{15}),8/5)$ | `0000` | `1110` | `0000` | Not the strict $C_0=2K_0$ recipe |
| U1, $b_U=-\beta/\alpha\ge0$ | $\max(32/3,16b_U)$; $-(23+64b_U)/9$ | $D_2=352D_{\max}/(15\alpha)$; $D_1$ bound §3.2 | `0000` | `1101` if $b_U\ge b_{\rm sec}$, else `1100` | `0000` | Threshold §3.2, not central SEC alone |
| G3, $0\le\varrho<1$ | $\ge9$; $-4+2/(1+\varrho)$ | $D_2=2/(1+\varrho)$ | `0000` | `1110` | `0000` | $D_1$ from §3.1 with width $\sqrt{C_0}$ |
| Round (14), N recipe $\varrho>3$; W recipe $\varrho>6$ | §3.1; $\inf F<0$ | $D_2=2\beta C_0$, $D_1$ as for G3 | `0000` | `100?`; `1110` | `0000` | Distinct choices of $K_0,C_0$ |
| Round HW3, $4<\varrho\le6$ | $\ge3$; $4/\varrho-1$ | $D_1$ unknown, $D_2>3.6$ | `0000` | `1111` through §3.2 root, then `1110` | `0000` | Neither shifted sum nor field term passes NEC for $a_q\ge0$ |
| Conditional $+12$ vacuum union §3.2 | §3.1; vector case $93/50$ and $-18/25$ | §3.1; vector $D_2=31/25$ | `0000` | `1110` | `0000` | Coefficient match; $\Lambda$ varies |
| Extended flat flow $9/2\le\beta/\alpha\le6.17$ | $5.3946$; $1-4L_{\rm fl}-2B_{\rm fl}$ | $D_2>4.6$; $D_1$ not optimized | `0000` | `1110` | `0000` | Not a power |
| Thm 5 finite closed rows | $>1.8$; $\inf F\in[0.0065,0.09)$ | rational bounds in §5.1 | `0000` | `1110` | `0000` | $\mathcal T_W,\mathcal A_+$ chart; $F\ge1/500$, DEC and interpolation tolerance outside roots |
| Thm 5 A03i, $\varrho\ge16573167/592000$ | $\ge3\beta>3/2$; $0<\inf F=F_\infty(A)\to0$ | samples $(2.14,6.15)$ near $A=10^{-3}$; $D_j^{(\alpha)}\to0$ | `0000` | `1110` | `0000` | `[Computer-assisted / Analytical]`; $C_{r,\max}/A^2\to0.16490428\ldots$ |
| Prop. A.1 static mirror | same as finite rows | same as finite rows | `0000` | `1001` | `0000` | NEC/$\mathcal A_+$ chart; non-GH, SEC by hand |
| Thm 6 tuned open vacuum | $\ge6$; $\min F\le-1-2r_{\rm op}$ | sampled $(1.132,3.487)$ at $r_{\rm op}=1$; see §5.2 | `0000` | `1110` | `0000` | $D=-\Lambda g$; center is a local minimum of $Y$, not a global norm |
| Prescribed positive vacuum and displaced data §5.2 | $>12/11$; $\min F\le-\sqrt{4r_{\rm op}d_\Lambda+r_{\rm op}/K_r}$ | Global pair unknown; pointwise scalar unit test fails | `0000` | `1110` | `0000` | Turn bound, not an optimized global minimum |

*Reverse-engineered scalar realization for the residual $D$ `[Analytical]`.* On any strict cosmological witness ($N > 0$), a profile-specific canonical minimally coupled scalar with $\dot\phi_{\rm sc} = \sqrt{N}$ and potential $V(\phi_{\rm sc}(t)) = \rho - N/2$ reproduces the blocks of the residual tensor $D$ (and conservation supplies $\ddot\phi_{\rm sc} + 3H\dot\phi_{\rm sc} + dV/d\phi_{\rm sc} = 0$). For Theorem 5, $d\phi_{\rm sc}/dz_{\rm sc} = \sqrt{N/[\sigma_0^2(1-x)]}$ is positive analytic and extends periodically in $z_{\rm sc} = \arcsin(\tanh\sigma_0 t)$; for A08a.8, $d\phi_{\rm sc}/dz_{\rm fl} = \sqrt{2w_{\rm fl}/P_{\rm sp}}$ does the same in $z_{\rm fl} = \arcsin y_{\rm fl}$, with contracting anti-friction finely tuned to climb from the asymptotic local minimum ($V''_{\rm end} \approx +1.698 h^2 > 0$) over the bounce hilltop (§4.1). This constructs a per-solution scalar potential for $D$ only—it neither provides a single common matter theory nor realizes $T^Q$ as a quantum expectation value.

### 6.3. Open cells, cross-track comparison (A02 / A02c), and scope boundaries

The distinction between the integrable effective average (3) and a geometric or physical extension leaves the following boundaries.

1. **Closed floors.** The half-floor is not an open problem in the positive-$C_\star$, negative-$\alpha$ full round line class of §4.3. For $C_\star\le0$ the unshifted argument still requires boundary control unless supplied e.g. by bounded $X$ for $\alpha<0$ as in §4.3. No general nonsymmetric half-floor theorem follows. In the regular closed comparison without a floor, the intervals not settled by these arguments are $(2,3]$ for N and $(17/6,4]$ for W; adding strict $F>0$ changes these to $(2,7)$ and $(17/6,7)$ respectively, subject to the isolated reports in §4.3. A method obstruction is not a counterexample.
2. **Geometry gaps.** For $\alpha<0,\beta>0$, G3 and round witnesses leave the all-FRW N comparison at $[1,3]$ and W at $[1,4]$ unresolved here. For both signs negative, neither the open vacuum with $F$ changing sign nor flat rigidity settles open positive-$F$ FRW. For $\alpha=0,\beta<0$, §4.2 proves R for FRW; A07h.1 is a Cauchy **N** counterexample, not W. A [different restricted product construction A07k.5–6](../../logs/20261228T210002Z.md#L215-L219) reports an analytical/computational Cauchy W example. Its [scalar certificate](../proofs/anec-corner-cert/Challenge.lean) proves four tests only. On the axis $u_P=C_Pv_P(1-v_P)$, $C_P>0$, the integral $2\int_0^1u_P u_P''dv_P=-2C_P^2/3$ and both affine tails diverge by double poles of $1/u_P^2$. The W neighborhood, uniform two-vertex estimate in boosted frames, gluing and causal domain are not supplied by these clauses or established here. O in Table 2 means this bridge has not been adopted, not absence of a proposed solution or an all-null-complete result.
3. **Sharp flat threshold.** The successive brackets in §4.1 concern an infimum over laws and profiles; neither a fixed-speed optimum nor the method obstruction at $189/95$ gives the answer. Staticity without either end test in Theorem 2b is distinct from (3), whose integrability already supplies one.
4. **Small and slow.** In [R24 v5 §§3.2–3.3](non-frw-anec-counterexamples.md#L276-L403), A02 ($\alpha<0,\varrho>3/4$) and A02c ($\alpha>0,b_U>3/2$) achieve any positive amplitude cutoff on proper open Cauchy lenses. Use the conformally normalized Cartesian frame: the $|\alpha|\Box R/R$ edge limits $1,-1$ respectively, approached from within the pulse, preclude the component test (the four diagonal contributions could sum in magnitude to at most $0.4$). The complete two-parameter family fills a null sheet, not a tube; off-sheet cuts can lose affine completeness. The smooth ambient continuations **fail** global NEC. At the A02 central profile's transverse crossing $C_p=0$, $1<A_p<2$ in [the companion variables](non-frw-anec-counterexamples.md#L280-L284), the transverse null test tends to a positive multiple of $2A_p^3-12A_p^2+15A_p-6<0$. At $s=0,\sigma_{\rm mir}\xi=\pi/2$ the [mirror](non-frw-anec-counterexamples.md#L396) gives $D_{ss}=-(6b_U+15)F_h^2+O(F_h^3)<0$ for small nonzero central pulse amplitude $F_h$ (the lens block divisions apply only inside the support). This excludes these continuations, not every inextendible example. On either lens for sufficiently small pulses $G/D/T^Q$ have `0000/1110/0000` (N formal, other residual signs analytical), the natural ambient metrics are globally hyperbolic and null complete but fail residual NEC, hence all four residual tests. A general wave need not have the Schouten form of §1.2; no scalar $F$ floor is inferred from small eigenvalues.

   Other [chart-only comparisons](non-frw-anec-counterexamples.md#L134-L139) also have `0000` for $G,T^Q$. On A07h.1 $D$ has `1000`, spectral cost $3/2$ and unbounded relative Hessian. On A07l it has `1100`, unbounded spectral cost on the full domain and a nonzero box at a scalar zero. Neither gives the joint test; the §1.2 rank restriction and a positive minimum are not presumed. For U4 only `1???` is used here; amplitude, derivatives and floor are not determined here.
5. **Track B and the tested tensor.** For $\alpha=-A_b<0,\varrho\ge1$, [R20](cauchy-chart-counterexamples.md) is a Cauchy throat on a planar cut; its analytical full de Sitter-slice extension restores off-axis completeness (all types, $C^2$-inextendible). [R22](null-complete-bag.md) changes the neck, layer and cap; it is **not** that extension. Its root requires all null initial data, not Cauchy time. The [separate full bag argument](non-frw-anec-counterexamples.md#L607-L620) gives Cauchy time, all-geodesic completeness and hence [48] inextendibility by hand. Both have $G,T^Q$ `0000`, $D$ `11?0` before DEC tests. Neck spectral costs are at least $16\varrho,801\varrho/50$, $\min F=1-64(\varrho+1/2)/9,-578/225-64\varrho/9$ respectively; the $|\alpha|$-scaled normal relative scalar Hessians there exceed 10. For instance, with $n_s$ scalars the full-action choice $\kappa=n_s(1+1/\varrho)/(34560\pi^2)$ gives $|\alpha|/\ell_{\rm P}^2=n_s/(360\pi\varrho)$, so the bag neck alone needs $n_s>28836\pi\varrho/5$ for the normal Ricci magnitude below Planck. The [throat DEC threshold](non-frw-anec-counterexamples.md#L532-L539) ($8.450481829<\varrho_{\rm th}<8.450481834$; DEC iff $\varrho\ge\varrho_{\rm th}$) does not transfer.

   For the bag use $0<\epsilon_{\rm cap}\le\min(1/50000,1/(8\varrho))$. At outgoing radius $9/4$ the scaled DEC margin $2\Phi_E-\Phi_N$ (opposite to the gap in R22 (14)) divided by the positive profile is below $-54+225(16/67)<0$ at 8 and increases with ratio. The [later cap bounds](null-complete-bag.md#L394-L438) extend failure through $8.43$ and give DEC from $8.6$ (from $8.5$ for caps $\le10^{-6}$; the largest cap fails at $8.5$). Thus $D$ is `1100` or `1110` in those respective regimes; other intermediate pairs are not fully resolved. These are analytical estimates, not an identification of the existential cap in the receipt.

   For $0\le a_q\le\beta$, $G$ and $Q_q$ have negative crossing averages, while $D+Q_q$ has positive crossing average and zero on constant-$\sigma$ complete lines (the bag coordinate, not §5.2's length). **Independently of integration** put $q_b=a_q/A_b$. At fixed geometry
   $$D+Q_q=(1+q_b)\mathcal T_0-q_bG,\qquad \mathcal T_0=G-A_bH^{(1)}/6.$$
   In [R22 §5.3 (11)–(13)](null-complete-bag.md#L310-L391) set only the polynomial ratio parameter to zero. Slice symmetry reduces $\mathcal T_0$ NEC to the scaled normal-minus-slice entry. Use $L_{\rm bag}^2=A_b/8$, $z$ the slice radius in units of $L_{\rm bag}$, $S_{\rm bag}$ the outgoing profile of [R22 (2)–(3)](null-complete-bag.md#L80-L104), and the scaling $L_{\rm bag}^2 z^4$. The constant-step tests give nonnegativity before the cutoff; on $2\le z\le3$ the baseline is at least $4z^5S_{\rm bag}$ with $S_{\rm bag}>1/22$, and actual switching loses at most $3301z^5/20000$ by the first three step derivative bounds $(4,32,850)$. Indeed the perturbations to $(u,z u',z^2u'',z^3u''')$ are bounded by $\epsilon_{\rm cap}z^5(1/8,5/4,81/4,952)$; dot with the absolute partial bounds $(700,180,16,8)$ of R22 (13). The margin is positive; cap and flat side have zero null block. Since $G_{kk}\le0$, the sum obeys NEC. Its scaled neck density $-(2395148947+1818068947q_b)/128000000$ excludes WEC and DEC, and the positive cosmological cap excludes SEC. Thus the sum has `1000`, $Q_q$ and $T^Q-Q_q$ each `0000` by the separate neck tests and crossing signs. This is an analytical split, not a matter realization or root clause. At $a_q=\alpha<0$ the sum equals $G$ instead.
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

*Construction.* Take the closed profile $a(s)$ of (34) from Table 5 constructed for the opposite pair $(-\alpha,-\beta)$ and form $g_s = ds^2 + a(s)^2\bigl(dw^2 + e^{-2w}(-d\tau^2 + dz^2)\bigr)$ on $\mathbb R^4$ (ordered $(\tau,s,w,z)$). By Lemma 1(4), $f_s = f_c$, $F_s = F_c > 0$ (pointwise positivity, not equality between different metrics, is the condition in `Challenge.lean` `[Lean: 4D chart]`, with the quantitative uniform floor $F_s \ge 1/500$ `[Analytical]` from the Table 5 witness polynomials), $D_{ss} = \rho_c$, and $D(l,l) = N_c(l^s)^2 \ge 0$, with $D = \rho_c\,ds^2 - p_c a^2\gamma_{-1}$ conserved by $\rho_c' + 3H(\rho_c+p_c) = 0$. Setting $y = e^w$, $\eta(s) = \int_0^s dv/a(v)$, and $(x_{\rm M}, y_{\rm M}) = (y\cos\eta, y\sin\eta)$ gives $g_s = (a/y)^2(-d\tau^2 + dx_{\rm M}^2 + dy_{\rm M}^2 + dz^2)$ onto the Minkowski sector $\lvert\eta\rvert < L/2 < \pi/2$. The curve $\tau = \tan\eta(s)$, $w = -\log\cos\eta(s)$, $z = 0$ maps to the straight Minkowski null segment $x_{\rm M} = 1$, $y_{\rm M} = \tau$, $z = 0$, has affine parameter $d\ell = (a/y)^2 d\tau = a\,ds$ covering $\mathbb R$, is achronal, and yields the exact same negative integral (36). $\square$

**Energy conditions and global $\widetilde{\mathrm{AdS}}_3$ extension `[Analytical]`.** A timelike observer tangent to the $\mathrm{AdS}_3$ slice measures energy density $p_c$ and pressures $(\rho_c, -p_c, -p_c)$. Since $p_c \to -3\sigma_0^2(1-b_*) < 0$ at $\lvert s\rvert\to\infty$, residual WEC and DEC fail; however, residual SEC reduces to $N_c \ge 0$ and $\rho_c - p_c \ge 0$, both of which hold by §5.1 (so $D$ has global `1001`). The Poincaré chart has two distinct domain defects: causal diamonds can approach the missing timelike boundary $y = 0$, while on the totally geodesic slice $s = 0$ the null ray $\tau = y$, $z = 0$ reaches the Poincaré horizon $y = \infty$ in finite affine parameter $\propto \int^\infty y^{-2}\,dy$. Replacing the Poincaré fiber analytically by the universal cover $\widetilde{\mathrm{AdS}}_3$ (where the global metric is conformal to $-dT_g^2 + d\zeta_{\rm AdS}^2 + \sin^2\zeta_{\rm AdS}\,d\varphi^2 + \cos^2\zeta_{\rm AdS}\,d\eta^2$ and every segment along $\zeta_{\rm AdS}=0, T_g=\eta$ still realizes round distance $< L < \pi$) yields a smooth, geodesically complete (using the constant signed fiber norm $J_m$ and bounded $a^{-2}$), smoothly inextendible spacetime with unchanged local tensor signs and preserved achronality of the designated line, though it remains **non-globally-hyperbolic** (fixed-$s$ diamonds separated by more than $\pi$ still approach conformal infinity $\zeta_{\rm AdS} = \pi/2$).

---

## Appendix B. Unified Lean-vs-analytical provenance map, constituent digests, and external blockers

**Evidence scope.** [First public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) and [later snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): the first has 19 of the 21 Table B.1 projects, not `wgh-mirror` or `wedge-bag`. It has plain only for `effective-coupling-wide2`, `m2gh-wedge`, `corner-nec-gh` and `m2gh-dswave`; use the later receipts for their second modes and the later directories for mirror and bag. For each target public `Challenge.lean` and `src/Main.lean` access, `SHA256SUMS` entries against the recorded Challenge/Main digests, `comparator.json` selector, `receipts.json`, `lean-toolchain`, `lakefile.toml` and resolved `lake-manifest.json` were compared. For v5, the **later** public export was read file by file for these 21 projects plus `anec-corner-cert`: SHA-256 of all 186 listed source and configuration files agreed with `receipts.json` and the published checksum lists, including the extra modules, and the named target declarations occur in the corresponding solutions. There are 43 accepted entries for the table plus two for [`CornerCert.corner_cert`](../proofs/anec-corner-cert/Challenge.lean) (352 / 355, Challenge `621531f0e5a35bd64fd50dbcab1e0ed46d14e0edeba24d7bcbee3c3d98b7ed44`, Main `b4eb2041eccfdd29bd0dec0a0204f0992a125ba8ecff810d47f3e93dc6546991`). This checks public bytes, not proof validity, authentication of the original runs or an independent replay. The comparison of the first snapshot is at receipt level. Preserve `src/Statements.lean` and all imported files as well as Main; see [archive instructions](../proofs.md). Missing private working revisions, raw evidence not exported and unarchived calculations are internal-only, not publicly replayable.

The reported target is Challenge versus Main, Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` resolved (nine packages in the manifest), implicit-variable options off, nanoda enabled, permitted axioms `propext`, `Classical.choice` and `Quot.sound`. The listed plain and paranoid acceptances have exit 0 and matching digest pairs. The table records declarations, **not** a proof that the informal map is itself a formal theorem. For the common metric definitions compare e.g. `anec-m2gh-open/Challenge.lean` 50–64 (signs), 108–126 (geodesic/null/achronal), 182–191 (component equation, `Integrable` before inequality), 209–221 and 225–237 (one conformal pullback and conserved residual), 245–265 (Cauchy time). The extra all-null initial-data predicate is `anec-wedge-bag/Challenge.lean` 270–272; it is not part of ordinary `MC`.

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

**Table B.2.** Historical inputs to v3 (SHA-256 prefixes), retained as history rather than assertions about the current companion bytes.

| Constituent ID & file | Historical SHA-256 prefix | Role in this v3 consolidated manuscript |
| --- | --- | --- |
| A01 · [`anomaly-classification.md`](anomaly-classification.md) (v4) | `b2d70111` | §2 master signed reduction; §3 Theorem 1 & diagnostics |
| A08a · [`flat-frw-rigidity.md`](flat-frw-rigidity.md) (v3) | `6115e189` | §4.1 Theorem 2a, overlap, A08a.6 bounded expansion, A08a.7–10 bracket/non-power bounce/mixtures |
| A09b · [`frw-classification.md`](frw-classification.md) (v3) | `e26a754d` | §§1, 4.1–4.2 (Theorems 2b & 3), §5.1 Eq. (39) & $C_\star\Xi(0)$ bounds, §6 synthesis |
| A07d · [`closed-frw-rigidity.md`](closed-frw-rigidity.md) (v3) | `6d64882e` | §4.3 Theorem 4 (joined with A07j & A07j.3) |
| A03 · [`positive-coupling.md`](positive-coupling.md) | `1a361122` | §5.1 Theorem 5 (closed bounces $[10,28]$, joined with A03f $[7,10]$ & A03i $\ge 28$); Appendix A |
| A04 · [`open-vacuum-bounce.md`](open-vacuum-bounce.md) | `2961811d` | §5.2 Theorem 6 (segregated unphysical $\beta<0$ quadrant) |

**Revision order.** The [v3 mathematical](frw-anec-classification.review3.md) and [physical](frw-anec-classification.review4.md) reviews concern `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece`, following the earlier v2 reviews. For **v4**, later comparison inputs, not retroactive replacements for Table B.2, are A01 v5 `c8a150b0`, A08a v4 `3b5a04e2`, A09b v4 `02662d37`, A07d v4 `f9e16e12`, A03 v4 `b53ff746`, A04 v3 `6b332b04` then v4 `271442bb`, and the distinct R20 `1593bded`, R22 `6b1f88e0` and R24 `cbe9a2a2` comparisons. A backfill is not an ordered proof-edit history. No pre-export chronology or external review is inferred.

**v5.** The [mathematical](frw-anec-classification.review5.md) and [physical](frw-anec-classification.review6.md) reports (593c9ad23d55, 39109e95c831) and [28 December synthesis ledger](../../logs/20261228T210002Z.md#frw-synthesis-review) assessed v4 `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18`. Distinguish the later comparison texts A01 `caa958eba796`, A08a `4b1eb3f2e1b7`, A09b `ea87cbb8423f`, A07d `67f5df157249`, A03 `5cce6e00df28`, A04 `5cce8daa84b4`, R20 `5044d0a0b4fa`, R22 `c5ec6fa001a2` and R24 `814701f2c5a4` (SHA-256 prefixes) from the subsequent [06:00 closed](../../logs/20261229T060002Z.md), [08:00 flat](../../logs/20261229T080002Z.md) and [11:00 open](../../logs/20261229T110003Z.md) comparisons on 29 December. In particular, a new averaged premise, a stronger proposed end theorem or a sharp-turn continuation in those reports is not a comparator result or a retroactive premise of the reviewed drafts.

**Open external blockers (R1, R8, S11a).** Three external verification gates remain explicitly open before any submission:

1. **Independent clean replay (R1 / S12b):** As documented in [`research/proofs.md`](../proofs.md), historical comparator logs emitted a stale-manifest warning because `lake-manifest.json` records `inputRev = "v4.35.0"` while `lakefile.toml` pins the full Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (matching the manifest's resolved `rev`). Public backfilled snapshots are **not** independent clean replays and do not authenticate pre-export chronology. Clean independent replay of all Table B.1 dependencies on the pinned toolchain without updating manifests—plus preservation of raw replay logs—remains required. Furthermore, every claim tagged `[Computer-assisted / Analytical]` (including the [v2 first](frw-anec-classification.review.md) and [second](frw-anec-classification.review2.md) A03i 2D Bernstein sign comparisons, later [sharp floor](positive-coupling.md#L463-L471) and height/homothety bridge) or `[Analytical]` (including all tensor reductions for scalar-ODE roots, global $\mathbb R\times S^3$ / $\widetilde{\mathrm{AdS}}_3$ / $\mathbb H^3$ completeness and inextendibility proofs, the uniform floor $F\ge 1/500$ and Bernstein DEC/scale/radiation-tolerance/Casimir calculations, the closed-cosh WEC+DEC cover, Eq. (39), A07j.3, and A08a.6–10) lies outside the Lean kernel certificates.
2. **Human specialist review (R8 / S12c):** All reviews to date are agent reviews, not peer review. **Independent human specialist review in quantum field theory on curved spacetime**—covering the physical scheme normalization, radiation-transfer/state caveats, and analytical proofs—is required before external submission.
3. **Paywalled 1977–84 primary equations (S11a / S11a.1 & S11b.1):** Full primary text and equations remain unobtained for Brown–Cassidy [8], Fischetti–Hartle–Hu [14], Starobinsky 1980 [13] (Starobinsky 1981 [15] was reported checked previously), and Anderson I–II [17, 18] (only Anderson's 1983 erratum [19] p. 2695 was visually confirmed, qualifying solely their (3.3) and time-symmetric bounce). Similarly, Parker–Simon's journal publication [28] has not been compared against the preprint (3.12)/(3.14) radiation sign (which is not relied upon here). Accessible copies of those primary papers must be inspected before drawing any historical equation-overlap conclusions.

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
15. A. A. Starobinsky, Evolution of small excitation of isotropic cosmological models with one-loop quantum gravitation corrections, *JETP Lett.* **34**, 438–441 (1981).
16. S. G. Mamaev and V. M. Mostepanenko, Isotropic cosmological models determined by vacuum quantum effects, *Sov. Phys. JETP* **51**, 9–13 (1980).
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
29. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/abs/0910.5925), *Phys. Rev. D* **81**, 024039 (2010).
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
40. E. Woolgar and W. Wylie, [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/abs/1707.09058), *J. Geom. Phys.* **132**, 131–145 (2018).
41. S. Gao and R. M. Wald, [Theorems on gravitational time delay and related issues](https://arxiv.org/abs/gr-qc/0007021), *Class. Quantum Grav.* **17**, 4999–5008 (2000).
42. F. Leblond, D. Marolf, and R. C. Myers, [Tall tales from de Sitter space I: Renormalization group flows](https://arxiv.org/abs/hep-th/0202094), *JHEP* **06** (2002) 052.
43. G. J. Galloway and D. A. Solis, [Uniqueness of de Sitter space](https://arxiv.org/abs/gr-qc/0703131), *Class. Quantum Grav.* **24**, 3125–3138 (2007).
44. Å. Folkestad and S. Hernández-Cuenca, [Conformal rigidity from focusing](https://arxiv.org/abs/2106.09037), *Class. Quantum Grav.* **38**, 215005 (2021).
45. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/abs/hep-th/0602260), *Phys. Rev. Lett.* **96**, 191301 (2006).
46. O. Pujolàs, [Strongly coupled radiation from moving mirrors and holography in the Karch–Randall model](https://arxiv.org/abs/0809.0005), *JHEP* **12** (2008) 057.
47. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/abs/1211.4628), arXiv:1211.4628 (2012).
48. G. J. Galloway, E. Ling, and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Commun. Math. Phys.* **359**, 937–949 (2018).
