# Rigidity and Violation of Achronal Null Energy in Friedmann and Warped-Product Cosmologies with a Local Conformal-Anomaly Stress

**Abstract.** We classify rigidity versus violation of the achronal averaged null energy condition (ANEC) on Friedmann–Robertson–Walker (FRW) and warped-product spacetimes obeying the four-dimensional unreduced local conformal-anomaly equation $G = D + T^Q[\alpha,\beta;g]$, where $T^Q = -(\alpha/6)H^{(1)} - \beta H^{(3)}$ and $D = G - T^Q$ is a smooth, symmetric, covariantly conserved **residual tensor** obeying pointwise null energy ($D_{ll}\ge 0$). All geometries are unified by a single signed warped-product reduction with curvature invariants $(X,Y,U)$, scalar coupling $f = 1 - \alpha R/3$, and effective null-Ricci coupling $F = f - 2\varepsilon\beta X$, giving $D_{ll} = F R_{ll} - \nabla^2 f(l,l)$. Without extra admissibility restrictions, universal achronal ANEC holds **if and only if** $\alpha = \beta = 0$ (and unrestricted chart residual WEC fails across all $\alpha > 0$, all $\alpha = 0, \beta \ne 0$, and all $\alpha < 0$ with $\beta < 0$ or $\beta > -6\alpha$; Theorem 1), but every strict witness in that unrestricted cover is strong-curvature and drives $F < 0$ somewhere. Imposing physical admissibility reverses the outcome across FRW cosmologies, led by the complete flat-FRW benchmark: (i) on smooth complete flat FRW charts ($\mathbb R\times\mathbb R^3$) with one two-sided complete affine null geodesic and **global** residual NEC, **either** small curvature amplitude $c_* \le 9/11$ for arbitrary $(\alpha,\beta)$ **or** pointwise $F > 0$ for $\beta \ge 0$ and arbitrary $\alpha$ (including the non-tachyonic Starobinsky sign $\alpha < 0$) forces Minkowski space ($\dot a \equiv 0$, $\mathcal I = 0$), with the second test subsuming the first for $\beta \ge 0$ and extending at $\alpha = 0$ to all conformally flat $\mathcal A_F$ chart metrics; analytically, the all-sign amplitude threshold tightens to $c_* \le 4617/2339$, placing the global nonstatic flat infimum in $(4617/2339,\, 2.493)$ via an explicit non-power bounce ($c_* < 2.493$, $\inf F = -241/320$, active-scale $D_2 \ge 2.7312491$, $D_2^{(\alpha)} \ge 1.2138885$), while throughout $\beta + 9\alpha \le 0$ a flat monotone kernel forces staticity under global residual NEC together with either bounded expansion $H$ or integrable total contraction (Theorems 2a–2b); (ii) for **every** $k,\beta\in\mathbb R$ and tachyonic $\alpha > 0$, requiring $F > 0$ and $D_{ll}\ge 0$ **only at times with $Y > 0$** on $\mathbb R$ forces $Y \le 0$ globally (Theorem 3); and (iii) on closed FRW conformal strips of duration $\le \pi$ with $\alpha \le 0$ and global residual NEC, a two-end quartic calibration (and its Hardy-shifted refinement) forces closed de Sitter space under $(2\beta+4\alpha)\Xi < 3$ (or $Q_s > 0$ with shifted zero boundary limits), with regular-strip WEC analytically excluding noncosines through $\beta/\lvert\alpha\rvert \le 17/6$ while the first shifted NEC+$F>0$ test has infimum ratio $11/9$ (Theorem 4). Across the rigidity boundary, we pair these obstructions with two counterexample families: closed FRW bounces with physical Euler sign $\beta > 0$, $\alpha < 0$, residual WEC (and analytically DEC), and pointwise $f > F > 0$ across three chart projects covering $7 \le \beta/\lvert\alpha\rvert \le 28$ (`[Lean: 4D chart]`, with an explicit uniform floor $F \ge 1/500$ `[Analytical]` from the witness polynomials) plus a computer-assisted/analytical large-ratio family covering $\beta/\lvert\alpha\rvert \ge 16573167/592000$ (joining $[7,28]$ to cover all $\beta/\lvert\alpha\rvert \ge 7$ with residual `1110`, but with $F_\infty \to 0$ and no uniform positive floor), all failing small-amplitude and active-scale ($D_{\max}^{1/2}$) slow-variation bounds, exhibiting tiny positive radiation-transfer tolerance ($C_{r,\max}/\beta \in [0.36\%,0.85\%]$ on $[7,28]$ and $O(A^2)$ collapse as $\varrho\to\infty$), and crossing Theorem 4's calibration by $\sup C_\star\Xi \ge 3 + 3\lvert\alpha\rvert\,\lvert\mathcal I\rvert/L > 3$ (Theorem 5); and, segregated in the unphysical $\beta < 0$ quadrant, global fourth-order open FRW vacuum-plus-$\Lambda$ bounces with sign-changing couplings ($f(0)=-1$, $F(0)=-1-2r_{\rm op}$) (Theorem 6), alongside the NEC-only non-globally-hyperbolic static $\mathrm{AdS}_3$-sliced mirror (Appendix A). This v3 synthesis consolidates six constituent drafts (A01, A08a, A09b, A07d/j, A03/A03f, A04) with strict verification tiers (`[Lean: 4D chart]`, `[Lean: scalar ODE]`, `[Computer-assisted / Analytical]`, `[Analytical]`) and a complete coefficient-region $\times$ six-admissibility phase matrix. It is a conditional mathematical classification of an unreduced local tensor law—not a quantum-state construction, not an Alcubierre warp analysis, and not a substitute for independent clean replay or human specialist review.

---

## 1. Introduction, local model, and complete phase diagram

In self-consistent semiclassical gravity, the stress tensor whose null average is tested must source the very geometry that determines the null geodesic and its causal structure. Graham and Olum [1, Condition 1] proposed the **achronal averaged null energy condition (ANEC)** as a self-consistent principle in the physical regime of semiclassical gravity, building on perturbative backreaction studies by Flanagan and Wald [2] (see also Kontou and Olum [3] for curved-spacetime proofs from quantum energy inequalities and Kontou and Sanders [4] for a broader review of energy conditions in general relativity and QFT). In Friedmann cosmology, Burwig and Easson [5, 6] proved an unconditional kinematic obstruction for the *total* Einstein tensor: nonstatic geodesically complete flat ($k=0$) and open ($k=-1$) FRW spacetimes cannot obey affine ANEC, leaving the closed ($k=+1$) branch uniquely compatible with total affine ANEC (extended to Bianchi I by Zhang and Zhou [7]).

Here we answer the sharper dynamical question for a prescribed four-dimensional local conformal-anomaly stress $T^Q[\alpha,\beta;g]$: **when does imposing the pointwise null energy condition only on the residual tensor $D = G - T^Q$ force geometric null convergence or achronal ANEC, and where do counterexamples survive?** Because $T^Q$ contains fourth-order metric derivatives, the residual null projection differentiates one curvature factor ($f = 1 - \alpha R/3$) while multiplying the null Ricci tensor by another ($F = f - 2\varepsilon\beta X$). That mismatch ($f \ne F$ whenever $\beta X \ne 0$) organizes the entire phase diagram—with complete flat-FRW rigidity (Theorems 2a–2b) serving as the central benchmark where both signs of $\alpha$ are controlled on full $\mathbb R\times\mathbb R^3$ charts, bounded against all-curvature tachyonic rigidity (Theorem 3), closed-FRW two-end calibrations (Theorem 4), closed physical-$\beta>0$ bounces (Theorem 5), and segregated unphysical-$\beta<0$ constructions (Theorem 6 and Appendix A).

### 1.1. Conventions, field equation, and scalaron sign

Work in units $8\pi G_{\rm N} = 1$ (restoring $\hbar = c_{\rm light} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$ when discussing physical scales) with metric signature $(-,+,+,+)$, curvature conventions

$$
R^a{}_{bcd} = \partial_c\Gamma^a_{bd} - \partial_d\Gamma^a_{bc}
 + \Gamma^a_{ce}\Gamma^e_{bd} - \Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd} = R^c{}_{bcd}, \qquad R = g^{ab}R_{ab},
$$

Einstein tensor $G_{ab} = R_{ab} - \tfrac12 R g_{ab}$, Schouten tensor $P_{ab} = \tfrac12(R_{ab} - \tfrac16 R g_{ab})$, and $\Box = \nabla^a\nabla_a$. For real constants $(\alpha,\beta)\in\mathbb R^2$, define the conserved local fourth-order tensors [8]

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

1. **Unitary Euler sign ($\beta > 0$ vs. $\beta < 0$).** For free conformal matter—and more generally for four-dimensional unitary parity-preserving CFTs obeying the conformal collider bound $a_4/c_4 \ge 1/3$ [9, 10]—the Euler anomaly coefficient is strictly positive ($\beta > 0$, see §6.1). A finite local $R^2$ counterterm shifts $\alpha$ by an arbitrary $\Delta\alpha\in\mathbb R$ but cannot change $\beta$ [11, 12]. Accordingly, we segregate the physical half-plane $\beta > 0$ from the unphysical mathematical branch $\beta < 0$ (where Theorem 6 and Appendix A live).
2. **Scalaron trace-operator sign ($\alpha < 0$ vs. $\alpha > 0$).** At $\beta = 0$, the field equation $D = G + (\alpha/6)H^{(1)}$ comes from the Jordan-frame metric Lagrangian $f_{\rm act}(R) = R - (\alpha/6)R^2$, whose trace is $\operatorname{tr} D = -R - \alpha\Box R = \alpha(\ddot R + 3H\dot R - \alpha^{-1}R)$ in FRW. With the trace source $\operatorname{tr} D$ held fixed, the homogeneous trace operator carries mass-squared $M^2 = -1/\alpha$ (a sign comparison for fixed trace source, not an independent linear-stability spectrum for arbitrary $D$). Thus **$\alpha < 0$ is the non-tachyonic Starobinsky sign** ($f_{\rm act}''(R) = -\alpha/3 > 0$, $M^2 > 0$ [13]), where curvature can bounce smoothly in closed FRW (Theorem 5) unless obstructed by a calibration (Theorem 4); conversely, **$\alpha > 0$ is the tachyonic-scalaron sign** ($M^2 < 0$, realized at $\Delta\alpha = 0$ by a single real conformal scalar), explaining why positive curvature excursions drive finite-time runaways on $\mathbb R$ in Theorem 3.

### 1.2. Chart predicates and canonical notation

In the chart theorems (Theorems 1, 2a, 5, 6, and Appendix A), a *spacetime* is a smooth Lorentzian metric $g$ on $\mathbb R^4$ with $g^{00} < 0$ and time orientation $dx^0 > 0$, conformally flat via **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive factor $\Omega$ satisfying $g = \Omega^2\phi^*m$ (where $m = \operatorname{diag}(-1,1,1,1)$; $\phi$ need not be surjective). The residual stress laws are:

- $\mathcal T_N(\alpha,\beta)$: residual pointwise NEC, $D(v,v)\ge 0$ for all null $v$;
- $\mathcal T_W(\alpha,\beta)$: residual pointwise WEC, $D(v,v)\ge 0$ for all causal $v$;
- $\mathcal T_\Lambda(\alpha,\beta)$: vacuum plus nonnegative cosmological constant, $D = -\Lambda g$ with $\Lambda \ge 0$ (which implies $\mathcal T_W$).

The admissibility predicates on $(g,S)$ are:

- $\mathcal A_{\rm true}$: no extra restriction;
- $\mathcal A_{\rm gh}$: Cauchy coordinate time (every future causal curve with $t$ bounded above has a future endpoint, and bounded below has a past endpoint);
- $\mathcal A_{\rm small}(c)$: at every point, $\lvert\alpha R\rvert\le c$ and $\lvert\beta\lambda_{\rm Ric}\rvert\le c$ for every real eigenvalue $\lambda_{\rm Ric}$ of the mixed Ricci operator $R^a{}_b$;
- $\mathcal A_F$: at every point there exist $\mu, c_{\rm Sch}\in\mathbb R$ and a covector $\omega$ (of arbitrary causal type) such that $P = \mu g + c_{\rm Sch}\,\omega\otimes\omega$ and $F = f - 4\beta\mu > 0$ (pointwise, with no uniform floor); $\mathcal A_+ := \mathcal A_F \wedge (\forall x,\, f(x)>0)$; and $\mathcal A_{F \ge F_0}$ strengthens $\mathcal A_F$ by a uniform positive floor $F \ge F_0 > 0$.

A **null line** is a two-sided complete affinely parametrized geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere-zero null tangent $k = d\Gamma/d\lambda$ whose image is achronal (no two points can be joined by an absolutely continuous curve on a compact interval with $dx^0/ds > 0$ and $g(c',c')<0$ a.e.). Write $\mathcal P(\mathcal T,\mathcal A)$ (denoted `MC` in Lean) for the assertion that for every chart solution $(g,S)$ obeying $\mathcal T$ and $\mathcal A$ and every null line $\Gamma$,

$$
S(k,k) \in L^1(\mathbb R,d\lambda) \quad\Longrightarrow\quad \mathcal I(S,\Gamma) := \int_{\mathbb R} S(k,k)\,d\lambda \ge 0.
\tag{3}
$$

To eliminate symbol collisions across the six constituent drafts (including separating the vector anomaly weight $\chi_{\rm vec}$ from the closed coefficient ratio $\varrho = \beta/\lvert\alpha\rvert$, separating $\tan\eta$ from $z_{\rm sc} = \arcsin(\tanh\sigma_0 t)$, writing $V(\phi)$ for scalar potentials, separating the curvature invariant $U$ from $S^3$ embedding coordinates $\Upsilon_1,\ldots,\Upsilon_4$, separating the Schouten coefficient $\mu$ from the flat inverse width $\mu_{\rm f}$, separating the flat power exponent $\nu$ from variation rate $\gamma_{\rm var}$, and disambiguating multiplier, Minkowski, and auxiliary parameters with subscripts), Table 1 fixes one canonical symbol per quantity throughout this manuscript.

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
| $\Pi, p, N$ | Normal residual $D_{rr}$ ($\rho$ in FRW), FRW pressure $p$, null sum $D_{ll}/(l^r)^2$ | $\rho, P$ (A04, A07d) |
| $W_{\rm fl}, Z, \Omega_{\rm fl}, Q_{\rm fl}, J_{\rm fl}$ | Theorem 2a/2b flat cubic-corrected expansion, Riccati variable, Part II pair, and $a^3\Omega_{\rm fl}$ | $W, Z, J$ (A08a); $\Omega, Q$ (A09b II) |
| $P_0, r_Y, E, v_s$ | Theorem 3 (A09b I) blowup variables: $a^4 Y$, $(\dot Y + 4HY)/a$, $X + Y/2$, $Ha$ | $r, w$ (A09b §2) |
| $\eta, (\eta_-,\eta_+), v, u, T_\eta$ | Theorem 4 closed conformal time/strip $\subseteq(-\pi/2,\pi/2)$, $v=1/a$, $u=v'$, $\tan\eta$ | $(p,q), T$ (A07d, A09b §4) |
| $W_{\rm cl}, C_\star, \Xi, B, B_s, Q_s$ | Theorem 4 calibration defect $u+vT_\eta$, $2\beta+4\alpha$, $\Xi$, boundary functionals & shifted bracket | $W, C, B, Q_H$ (A07d, A07j, A09b §4) |
| $\varrho, \sigma_0, q(x), u_*, b_*, z_{\rm sc}$ | Theorem 5 closed ratio $\beta/\lvert\alpha\rvert$ ($\alpha<0$), rate, polynomial in $x=\tanh^2(\sigma_0 t)$, $(\lvert\alpha\rvert\sigma_0^2, \beta\sigma_0^2)$, $\arcsin(\tanh\sigma_0 t)$ | $\chi, c, u, B, z$ (A03, A09b) |
| $c_*, A_{\rm amp}, D_{\max}, D_j, D_j^{(\alpha)}, D_j^{(\beta)}$ | Joint amplitude $\sup\max(\lvert\alpha R\rvert,\max_i\lvert\beta\lambda_i\rvert)$ ($c_*$ flat, $A_{\rm amp}$ general); active scale $D_{\max}=\max(\lvert\alpha\rvert,\lvert\beta\rvert)$; derivative ratios $D_j=D_{\max}^{j/2}\lVert\partial_r^j Y\rVert_\infty/\lVert Y\rVert_\infty$ ($j=1,2$) with $\alpha$- and $\beta$-scale components $D_j^{(\alpha)}, D_j^{(\beta)}$ | $c_*, A, D_j$ (A08a, A09b, A07d) |
| $\sigma, r_{\rm op}, \tau_s, L_{\rm ode}, \mathcal F_{\rm ode}, V_{\rm ode}$ | Theorem 6 open-FRW ($\alpha,\beta<0$) scale $\sqrt{-\alpha}$, ratio $\beta/\alpha>0$, $t/\sigma$, constraint, ODE RHS, Lyapunov | $s, r, L, F, V$ (A04) |
| $\chi_{\rm vec}, \kappa, \Delta\alpha, C_r, C_{\rm Cas}, \Lambda_{\rm sp}$ | Vector trace weight ($-18$ or $+12$), full $R^2$ action coeff. ($\Delta\alpha=-96\pi G_{\rm N}\kappa$), shift, radiation const. $C_r/a^4$, $S^3$ Casimir offset, species cutoff $M_{\rm P}/\sqrt{n}$ | $\chi, \eta, K$ (A01, A07d, A08a) |

### 1.3. Complete coefficient-region $\times$ admissibility phase matrix and theorem index

Every main claim carries one of four strict verification-tier tags: **`[Lean: 4D chart]`** (full metric-to-tensor-to-geodesic 4D chart theorem checked locally by `lake comparator`), **`[Lean: scalar ODE]`** (reduced scalar differential-inequality kernel checked locally by `lake comparator`), **`[Computer-assisted / Analytical]`** (two-party exact rational Bernstein polynomial certificates combined with an analytical geometric bridge outside the Lean roots), and **`[Analytical]`** (hand or exact-rational proof outside the Lean roots).

Table 2 gives the complete **coefficient-region $\times$ admissibility matrix** partitioning $\mathbb R^2$ into six mutually disjoint regions against all six admissibility classes, explicitly distinguishing pointwise $F > 0$ from a uniform positive floor $F \ge F_0 > 0$. Every cell is explicitly marked **Rigidity**, **Counterexample**, or **Open** under its exact geometric and boundary hypotheses. Table 3 indexes the six main theorems and Appendix A in presentation order.

**Table 2.** Complete coefficient-region $\times$ admissibility phase diagram for the local conformal-anomaly law (1). Labels: **Rigidity** = forced staticity, $Y\le 0$, or closed de Sitter (hence $\mathcal I \ge 0$); **Counterexample** = negative achronal ANEC ($\mathcal I < 0$) constructed; **Open** = unclassified under the stated premises.

| $(\alpha,\beta)$ region | (1) Unrestricted residual NEC ($\mathcal T_N, \mathcal A_{\rm true}$) | (2) Global hyperbolicity ($\mathcal A_{\rm gh}$) | (3) Residual WEC ($\mathcal T_W$) | (4a) Pointwise $F > 0$ ($\mathcal A_F$, no floor) | (4b) Uniform floor $F \ge F_0 > 0$ | (5) Small curvature amplitude ($\mathcal A_{\rm small}(c)$) | (6) Small amplitude + slow variation ($D_{\max}^{1/2}$) + global null completeness |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **$\alpha = 0,\; \beta = 0$** *(Einstein GR)* | **Rigidity** ($G = D \implies \mathcal I \ge 0$ on all charts) `[Lean: 4D chart]` (Thm 1) | **Rigidity** (all GH charts) `[Lean: 4D chart]` | **Rigidity** `[Lean: 4D chart]` | **Rigidity** ($F \equiv 1$) `[Lean: 4D chart]` | **Rigidity** ($F \equiv 1$) `[Lean: 4D chart]` | **Rigidity** ($c_* \equiv 0$) `[Lean: 4D chart]` | **Rigidity** `[Lean: 4D chart]` |
| **$\alpha > 0,\; \beta \ge 0$** *(tachyonic; $\beta>0$ physical)* | **Counterexample** (flat FRW $\mathbb R\times\mathbb R^3$, $F<0$ somewhere) `[Lean: 4D chart]` (Thm 1) | **Counterexample** (flat FRW is GH & complete, $F<0$) `[Lean: 4D chart]` (Thm 1) + `[Analytical]` | **Counterexample** across the entire quadrant: unrestricted chart $\mathcal T_W$ `[Lean: 4D chart]` (`m2_iff` conj. 2); FRW-symmetric GH WEC+DEC (`1110`, `[Analytical]` §3.1): flat $a=\sqrt{\cosh(2ht)}$ on $0\le\beta/\alpha\le 4$ (flat power-cosh obeys $\beta/\alpha\le 9/2$; A08a.8 at $c_*<2.493$, $\nu=2/3, 1$) joined by closed-cosh ($\beta K_0=3/5,\beta C_0=4/5$) on $\beta/\alpha\ge 3$ (all $F\le 0$ / $F<0$) | **Rigidity** on all global FRW$_k$ on $\mathbb R$ ($Y\le 0$, conditional on $\{Y>0\}$) `[Lean: scalar ODE]` (Thm 3); complete flat static `[Lean: 4D chart]` (Thm 2a); **Open** non-FRW | **Rigidity** on all global FRW$_k$ (follows from 4a; flat `[Lean: 4D chart]`, all-$k$ `[Lean: scalar ODE]`); **Open** non-FRW | **Rigidity** on complete flat FRW for $c_* \le 9/11$ `[Lean: 4D chart]` and $c_* \le 4617/2339$ `[Analytical]` (Thm 2a; $\beta=0$: $c_*<3$ gives $F>0$); **Open** flat in $(4617/2339, 2.493)$ and closed/open/non-FRW | **Rigidity** on complete flat FRW ($c_*\le 4617/2339$ alone suffices; all flat witnesses fail slow variation: $D_2 \ge 2$ on power/A08a.8, $D_2^{(\alpha)}\ge 1$); **Open** general non-FRW (every FRW witness fails) |
| **$\alpha > 0,\; \beta < 0$** *(tachyonic; unphysical Euler)* | **Counterexample** (flat/curved charts; static $\mathrm{AdS}_3$ on $\beta+9\alpha\le 0$) `[Lean: 4D chart]` (Thm 1) | **Counterexample** across the entire quadrant on general Cauchy charts: flat FRW (GH & complete, Thm 1) on $\beta+9\alpha > 0$ (`[Lean: 4D chart]` + `[Analytical]`), and extendible non-FRW Cauchy lens **A02c** (`anec-wgh-mirror`, `[Lean: 4D chart]`, #374/#376) on $\beta < -3\alpha/2 \supset \{\beta+9\alpha\le 0\}$. **Open** FRW-restricted GH on $\beta+9\alpha \le 0$ (flat bounded-$H$ or integrable-contraction is **Rigidity** `[Analytical]` Thm 2b) | **Counterexample** across the entire quadrant on unrestricted charts `[Lean: 4D chart]` (`m2_iff` conj. 2: flat FRW on $\beta+9\alpha>0$, static plane/$\mathrm{AdS}_3$ on $\beta+9\alpha\le 0$; explicit flat power-cosh WEC proof on $\beta+9\alpha>0$ in §3.1 `[Analytical]`); **Open** for FRW-symmetric / GH residual WEC on $\beta+9\alpha \le 0$ (App. A static mirror fails WEC) | **Rigidity** on all global FRW$_k$ on $\mathbb R$ ($Y\le 0$) `[Lean: scalar ODE]` (Thm 3). **Counterexample** on non-FRW static $\mathrm{AdS}_3$ wall for $7\alpha\le -\beta\le 28\alpha$ (NEC-only, non-GH, pointwise $f>F>0$) `[Lean: 4D chart]` (App. A) | **Rigidity** on all global FRW$_k$ (from 4a); **Counterexample** on non-FRW static $\mathrm{AdS}_3$ wall for $F_0 \le 1/500$ on $7\alpha\le -\beta\le 28\alpha$ (NEC-only: pointwise $f>F>0$ `[Lean: 4D chart]`, uniform floor $F\ge 1/500$ `[Analytical]` from witness polynomials, App. A); **Open** for $F_0 \ge 1/2$ | **Rigidity** on complete flat FRW for $c_* \le 9/11$ `[Lean: 4D chart]`, $c_*<3$ `[Analytical]` ($F>0$, Thm 2a/3), and any finite $c_*$ on $\beta+9\alpha\le 0$ `[Analytical]` (Thm 2b). **Counterexample** on extendible non-FRW Cauchy lens for $\beta < -3\alpha/2$, **all $c>0$** `[Lean: 4D chart]` (Track B A02c, #374/#376) | **Rigidity** on complete flat FRW ($c_*<3$ alone suffices); **Open** general non-FRW (A02c drops homogeneity, is extendible/null-incomplete off axis, and lacks slow-variation control) |
| **$\alpha < 0,\; \beta > 0$** *(Starobinsky; physical Euler)* | **Counterexample** (flat/curved FRW charts) `[Lean: 4D chart]` (Thm 1) | **Counterexample** on closed FRW $\mathbb R\times S^3$ bounces for $\varrho \ge 7$ (GH & complete, Thm 5 `[Lean: 4D chart]` + `[Analytical]`; flat Thm 1 on $\varrho>9$), and on extendible non-FRW Cauchy charts for **$\varrho > 3/4$** (`[Lean: 4D chart]`, Track B **A02**, `anec-wgh-full`). **Open** FRW on $\varrho\in(0,7)$ and general charts on $\varrho\in(0,3/4]$ | **Counterexample** on closed hemispheres for $\varrho > 6$ (`[Lean: 4D chart]`, `m2_iff` conj. 2, $F<0$ somewhere; flat power-cosh fails WEC at $t=0$), and with $f>F>0$ + DEC (`1110`) for $7\le\varrho\le 28$ (`[Lean: 4D chart]` Thm 5) and $\varrho \ge 16573167/592000$ (`[Computer-assisted / Analytical]` A03i); **Rigidity** on regular closed strips for $\varrho \le 17/6$ `[Analytical]` (Thm 4/A07j); **Open** closed-FRW WEC in $\varrho\in(17/6, 6]$ (and with $F>0$ in $\varrho\in(17/6, 7)$) | **Rigidity** on complete flat FRW `[Lean: 4D chart]` (Thm 2a) and closed strips with $C_\star\Xi<3$ (automatic $\varrho\le 2$) `[Lean: scalar ODE]` (Thm 4). **Counterexample** on closed FRW for $7\le\varrho\le 28$ `[Lean: 4D chart]` (Thm 5) and $\varrho\ge 28$ (`[Computer-assisted / Analytical]` A03i, $F_\infty\to 0$). **Open** closed NEC+$F>0$ on $\varrho \in (2, 7)$ | **Rigidity** on complete flat FRW `[Lean: 4D chart]` (Thm 2a). **Counterexample** on closed FRW for $F_0 \le 1/500$ on $7\le\varrho\le 28$ (pointwise $f>F>0$ `[Lean: 4D chart]`, uniform floor $F\ge 1/500$ and $\inf F<0.09$ `[Analytical]` from Table 5 polynomials, Thm 5), whereas A03i has $F_\infty\to 0$ (no uniform floor as $\varrho\to\infty$; A03i.1). **Open** for moderate floor $F_0 \ge 1/2$ in closed FRW | **Rigidity** on complete flat FRW for $c_*\le 9/11$ `[Lean: 4D chart]` and $c_*\le 9/2$ `[Analytical]` (Thm 2a); regular closed strips for $A_{\rm amp}\le 9/11$ when $\varrho < 36/7$ `[Analytical]` (Thm 4). **Counterexample** on extendible non-FRW Cauchy chart for $\varrho > 3/4$, **all $c>0$** `[Lean: 4D chart]` (Track B A02); closed Thm 5 has $A_{\rm amp}>3/2$ ($>1.8$ on $[7,28]$) | **Rigidity** on complete flat FRW ($c_*\le 9/2$ alone suffices) and regular closed strips ($\varrho < 36/7$, $A_{\rm amp}\le 9/11$); **Open** closed $\varrho \ge 36/7$ and general non-FRW (Thm 5 fails $A_{\rm amp}$ and active-scale $D_1, D_2$ throughout $\varrho\ge 7$, even though $D_j^{(\alpha)}\to 0$ along A03i; Track B A02 fails slow variation and completeness) |
| **$\alpha < 0,\; \beta \le 0$** *(Starobinsky; unphysical/zero Euler)* | **Counterexample** (open FRW Thm 6 for $\beta<0$; static wall Thm 1 for $\beta\le 0$) `[Lean: 4D chart]` | **Counterexample** for $\beta<0$ (open FRW $\mathbb H^3$ vacuum bounce, GH & complete, $f(0)=-1, F(0)<0$) `[Lean: 4D chart]` (Thm 6); **Open** for $\beta=0$ | **Counterexample** for $\beta<0$ (open FRW $D=-\Lambda g$ obeys WEC/DEC) `[Lean: 4D chart]` (Thm 6 & `m2_iff` conj. 2); **Open** for $\beta=0$ | **Rigidity** on complete flat FRW at $\beta=0$ `[Lean: 4D chart]` (Thm 2a) and closed strips with $B\to 0$ (automatic $C_\star\le 0$) `[Lean: scalar ODE]` (Thm 4). **Open** for complete flat FRW with $\beta<0$ and uncontrolled ends (unbounded nonintegrable $H$), and for open FRW with $F>0$ | **Rigidity** on complete flat FRW at $\beta=0$ `[Lean: 4D chart]` (Thm 2a) and closed strips with $B\to 0$ `[Lean: scalar ODE]` (Thm 4). **Open** for complete flat FRW ($\beta<0$, uncontrolled ends) and open FRW with $F\ge F_0>0$ | **Rigidity** on complete flat FRW for $c_*\le 9/11$ `[Lean: 4D chart]` and **any finite $c_*$** `[Analytical]` (Thm 2a/2b, since $\beta+9\alpha<0$ and bounded $H$ suffices); closed regular strips (`[Lean: scalar ODE]` Thm 4). **Open** open FRW & non-FRW (Thm 6 has $\lvert\alpha R(0)\rvert=6$) | **Rigidity** on complete flat FRW (any finite $c_*$) and regular closed strips; **Open** open FRW and general non-FRW |
| **$\alpha = 0,\; \beta \ne 0$** *(pure Euler)* | **Counterexample** (curved $k=+1$ closed FRW for $\beta>0$, static $\mathrm{AdS}_3$ for $\beta<0$; flat FRW is rigid) `[Lean: 4D chart]` (Thm 1) + `[Analytical]` | **Counterexample** for $\beta>0$ (closed FRW $a=w_0\cosh c_0 t$ extends to GH complete $\mathbb R\times S^3$) `[Lean: 4D chart]` + `[Analytical]` (Thm 1); **Open** GH for $\beta<0$ | **Counterexample** for both signs of $\beta\ne 0$ `[Lean: 4D chart]` (`m2_iff` conj. 2: static $\mathrm{AdS}_3$ chart for $\beta<0$ (`1100`), closed hemisphere for $\beta>0$); analytically (§3.1), closed-cosh $\beta K_0=3/5,\beta C_0=4/5$ gives complete GH $\mathbb R\times S^3$ WEC+DEC (`1110`, $F\in[-3/5,-1/5]$) for $\beta>0$ (whereas $C_0=2K_0$ recipe (14) is `1001`); **Open** GH WEC for $\beta<0$ | **Rigidity** on **all** $\mathcal A_F(0,\beta)$ conformally flat chart metrics `[Lean: 4D chart]` (`anec-effective-coupling` clause 5: $D_{kk}=F R_{kk}\ge 0, F>0 \implies G_{kk}\ge 0$ pointwise everywhere); algebraically on all FRW$_k$ `[Analytical]` (Thm 3 rem.); non-Schouten-rank-$\le 1$ metrics lie outside $\mathcal A_F$ | **Rigidity** on **all** $\mathcal A_{F\ge F_0}(0,\beta)$ chart metrics (immediate from 4a) `[Lean: 4D chart]` | **Rigidity** on complete flat FRW for all $c<\infty$ (`[Analytical]` §3.1; $c\le 9/11$ `[Lean: 4D chart]`) and closed regular strips for $\beta S_X < 1/4$ (automatic for $\beta<0$) `[Lean: scalar ODE]` + `[Analytical]` (Thm 4); **Open** non-FRW outside $\mathcal A_F$ | **Rigidity** on complete flat FRW (unconditionally) and regular closed strips ($\beta S_X<1/4$); active scale $D_{\max}=\lvert\beta\rvert$ keeps $(D_1,D_2)=(D_1^{(\beta)},D_2^{(\beta)})$ well-defined; **Open** general non-FRW outside $\mathcal A_F$ |

**Table 3.** Index of main theorems and verification tiers in presentation order.

| Result | $(\alpha,\beta)$ regime | Geometry, domain & completeness | Residual & admissibility | Main conclusion | Verification tier |
| --- | --- | --- | --- | --- | --- |
| **Thm 1** (§3, A01) | All $(\alpha,\beta)\in\mathbb R^2$ | Conformally flat $\mathbb R^4$ charts (flat/hemisphere/$\mathrm{AdS}_3$; static non-GH) | $\mathcal T_N$ & $\mathcal T_W$, $\mathcal A_{\rm true}$ (unrestricted) | $\mathcal P(\mathcal T_N,\mathcal A_{\rm true}) \iff \alpha=\beta=0$; $\neg\mathcal P(\mathcal T_W,\mathcal A_{\rm true})$ for $\alpha>0$, $\alpha=0\wedge\beta\ne 0$, and $\alpha<0\wedge(\beta<0\vee\beta>-6\alpha)$; every strict witness has $F<0$ somewhere | `[Lean: 4D chart]` (`anec-m2-iff`, conj. 1–3); scales/closed-cosh WEC+DEC/extensions `[Analytical]` |
| **Thm 2a** (§4.1, A08a) | Any $\alpha\in\mathbb R$ *(incl. $\alpha<0$)*, any $\beta$ (test 1) or $\beta\ge 0$ (test 2); $\alpha=0$ all $\beta$ (all $\mathcal A_F$) | Smooth flat FRW on $\mathbb R\times\mathbb R^3$, one two-sided complete null geodesic (and all $\mathcal A_F$ charts at $\alpha=0$) | Global $N\ge 0$; $\mathcal A_{\rm small}(c\le 9/11)$ or $\mathcal A_F$ ($\beta\ge 0$; all charts at $\alpha=0$) | $\dot a\equiv 0$ (Minkowski, $\mathcal I=0$); test 2 subsumes test 1 for $\beta\ge 0$; analytic bracket $(4617/2339, 2.493)$ via A08a.7–8b; $\mathcal P(\mathcal T_N(0,\beta),\mathcal A_F(0,\beta))$ on all charts | `[Lean: 4D chart]` (`anec-small-curvature`, `anec-effective-coupling` clauses 1–5); overlap/A08a.7–10 `[Analytical]` |
| **Thm 2b** (§4.1, A09b II + A08a.6) | $\beta + 9\alpha \le 0$ | Flat FRW jets / complete flat chart on $\mathbb R$ | **Global** $N_0\ge 0$ (no $F$ assumption); plus bounded $H$ or $\int\lvert\dot H\rvert\,dt/a < \infty$ | $\Omega_{\rm fl}$ nonincreasing; $\Omega_{\rm fl}\equiv\text{const}\implies H\equiv 0$; bounded $H$ (A08a.6) or $\int\lvert\dot H\rvert\,dt/a<\infty$ forces $H\equiv 0$ | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` II); end steps `[Analytical]` |
| **Thm 3** (§4.2, A09b I) | $\alpha > 0$ *(tachyonic)*, any $\beta\in\mathbb R$ | Global FRW$_k$ on $t\in\mathbb R$, any $k\in\mathbb R$ | Conditional on $\{Y>0\}$: $F>0$ and $N\ge 0$ | $Y\le 0$ everywhere; corollaries: $k<0$ impossible, $k=0$ static (complete null geodesic), $k=1$ closed dS (full-$S^3$ null line) | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` I); corollaries `[Analytical]` |
| **Thm 4** (§4.3, A07d + A07j) | $\alpha \le 0$ *(Starobinsky)*, any $\beta$ (automatic for $\beta\le -2\alpha$) | Closed FRW strip $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$ | Global $N\ge 0$; ($C_\star\Xi<3$ & $B\to 0$) or ($Q_s>0$ & $B_s\to 0$) | $v = h\cos\eta$ (closed dS); interior $v\to 0 \implies v\equiv 0$; regular WEC excludes $\varrho \le 17/6$; shifted NEC+$F>0$ bracket infimum $11/9$ (A07j.3) | `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`); regular-end/WEC/A07j.3 `[Analytical]` |
| **Thm 5** (§5.1, A03 + A03f + A03i) | $\alpha < 0$, $\varrho=\beta/\lvert\alpha\rvert\ge 7$ *(physical $\beta>0$)* | Closed FRW open hemisphere (full $\mathbb R\times S^3$ complete, GH, $C^0$-inext.) | $\mathcal T_W$ (analytic DEC `1110`), pointwise $f > F > 0$ (`[Lean: 4D chart]`); uniform floor $F\ge 1/500$ on $[7,28]$ (`[Analytical]`); $F_\infty\to 0$ on A03i | $\mathcal I < 0$ on complete achronal null line; crosses Thm 4 by $\sup C_\star\Xi \ge 3 + 3\lvert\alpha\rvert\,\lvert\mathcal I\rvert/L$; nonperturbative ($A_{\rm amp}>3/2$, $D_1,D_2>1$); tiny $C_{r,\max}/\beta\in[0.36\%,0.85\%]$ | `[Lean: 4D chart]` (`wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); A03i `1110` `[Computer-assisted / Analytical]`; $F\ge 1/500$/DEC/crossing/$C_{r,\max}$/A03i.1/extension `[Analytical]` |
| **Thm 6** (§5.2, A04) | $\alpha < 0$, $\beta < 0$ *(unphysical $\beta<0$)* | Open FRW horospheric $\mathbb H^3$ chart (complete, GH, $C^0$-inext.) | $\mathcal T_\Lambda$ ($D=-\Lambda g$, $\Lambda=-3\beta/\alpha^2$), $\mathcal A_{\rm gh}$ | Global 4th-order ODE bounce, $\mathcal I < 0$; nonperturbative, sign-changing $f(0)=-1$, $F(0)=-1-2r_{\rm op}$ | `[Lean: 4D chart]` (`anec-m2gh-u3-all`); completeness/inext./A15 `[Analytical]` |
| **Prop. A.1** (App. A, A03 mirror) | $\alpha > 0$, $7\alpha\le -\beta\le 28\alpha$ *(unphysical $\beta<0$)* | Static $\mathrm{AdS}_3$-sliced Poincaré chart (non-GH; $\widetilde{\mathrm{AdS}}_3$ complete) | $\mathcal T_N$ (fails WEC; analytic SEC `1001`), pointwise $f > F > 0$ (`[Lean: 4D chart]`); floor $F\ge 1/500$ (`[Analytical]`) | $\mathcal I < 0$ via sign-flip transfer of Thm 5 (separate NEC-only hypotheses) | `[Lean: 4D chart]` (`static-wide` $[10,28]$, `wide2` $[7,10]$, pointwise $\mathcal A_+$); $F\ge 1/500$/extension/SEC `[Analytical]` |

### 1.4. Relation to external literature

Our results sit at the intersection of four established literatures, whose boundaries and primary-source verification limits we keep explicit:

1. **Trace-anomaly cosmology and higher-derivative bounces.** Conformal-anomaly backreaction in FRW spacetimes originates in Brown and Cassidy [8], Fischetti, Hartle, and Hu [14], Starobinsky [13, 15], Mamaev and Mostepanenko [16], Anderson [17, 18, 19], and Azuma and Wada [20], and continues in Hawking, Hertog, and Reall [12], Carlson et al. [21], Cesar e Silva, Bertini, and Shapiro [22, 23, 24], and Gao, Anderson, and Link [25]. As recorded in Appendix B (S11a), publisher paywalls prevented direct verification of the full primary equations in [8, 13, 14, 17, 18] (whereas Starobinsky 1981 [15] (1)–(4), (7), Anderson's erratum [19] qualifying only their (3.3) and time-symmetric bounce, Hawking–Hertog–Reall [12], Carlson et al. [21], and Gao–Anderson–Link [25] were checked directly); we therefore make no historical priority or equation-overlap claims against those paywalled originals. Crucially, Simon [26, 27] and Parker and Simon [28] (checking Simon 1990 p. 3730 §§V–VI and Simon 1992 pp. 1954, 1957–58 (6)–(9), (30)–(38) directly, where matching the particle-free homogeneous (9) gives $\alpha = 6(\alpha_S+\beta_S)$, $\beta = -\gamma_S$ and selects the perturbatively expandable branch $\widetilde\Lambda = \Lambda(1-\gamma_S\Lambda/3)$ without relying on Parker–Simon's disputed first-order radiation sign) showed that genuine smallness / perturbative order reduction eliminates high-curvature nonperturbative branches. We intentionally retain the unreduced fourth-order law (1) through turning points (unlike [28, (3.8)], which divides by $\dot a$), and verify explicitly that every counterexample in Theorems 1, 2a (A08a.8), 5, and 6 fails slow-variation or perturbative-EFT bounds.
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

On any metric (4) with $a(r) \ge a_* > 0$, define conformal base parameter and affine parameter by

$$
\vartheta(r) = \int_0^r \frac{ds}{a(s)}, \qquad \lambda(r) = \int_0^r a(s)\,ds, \qquad d\lambda = a(r)\,dr = a^2\,d\vartheta.
\tag{10}
$$

Because $a \ge a_* > 0$, $\lambda:\mathbb R\to\mathbb R$ is a global diffeomorphism. Every unit-speed fiber geodesic $q(\vartheta)$ of squared speed $\varepsilon$ lifts to a two-sided complete affine null geodesic $\Gamma(\lambda)$ with $dr/d\lambda = 1/a$, $d\vartheta/d\lambda = 1/a^2$, and total affine integral

$$
\mathcal I(G,\Gamma) = -2\int_{\mathbb R} \frac{Y(r)}{a(r)^2}\,d\lambda = -2\int_{\mathbb R} \frac{Y(r)}{a(r)}\,dr = -2\int_{\vartheta_-}^{\vartheta_+} Y\,d\vartheta.
\tag{11}
$$

Table 4 collects the five explicit global chart conformal maps $g = \Omega^2\phi^*m$ and distinguished null lines used across Theorems 1, 2a, 5, 6, and Appendix A.

**Table 4.** Conformal maps $g = \Omega^2\phi^*m$ and two-sided complete achronal null lines on $\mathbb R^4$.

| Geometry $(\varepsilon, k)$ | Slice metric $\gamma_{\varepsilon k}$ | Conformal map $\phi$ and factor $\Omega$ | Distinguished null line $\Gamma(\lambda)$ | Conformal image $\phi(\Gamma)$ |
| --- | --- | --- | --- | --- |
| Flat FRW $(+1, 0)$ | $dx^2+dy^2+dz^2$ | $(\vartheta(t),x,y,z)$, $\Omega=a$ | $(t,\vartheta,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Static plane $(-1, 0)$ | $-dt^2+dy^2+dz^2$ | $(t,\vartheta(s),y,z)$, $\Omega=a$ | $(\vartheta,s,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Closed FRW hemisphere $(+1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $d\mathbf\Upsilon\cdot d\mathbf\Upsilon$ on $\Upsilon_4>0\subset S^3$ | $D_0^{-1}(\sin\vartheta,\Upsilon_1,\Upsilon_2,\Upsilon_3)$, $\Omega=aD_0$, $D_0=\cos\vartheta+\Upsilon_4$ | Great circle $\mathbf\Upsilon=(-\sin\vartheta,0,0,\cos\vartheta)$ | $\tfrac12(\tan\vartheta,-\tan\vartheta,0,0)$ |
| Static $\mathrm{AdS}_3$ Poincaré $(-1, +1)$ ($\lvert\vartheta\rvert<\pi/2$) | $dy^2+e^{-2y}(-dt^2+dz^2)$ | $(t,e^y\cos\vartheta,e^y\sin\vartheta,z)$, $\Omega=ae^{-y}$ | $(\tan\vartheta,s,-\log\cos\vartheta,0)$ | $(\tan\vartheta,1,\tan\vartheta,0)$ |
| Open FRW horospheric $(+1, -1)$ | $dx^2+e^{2x}(dy^2+dz^2)$ | $(w\sinh\vartheta,w\cosh\vartheta,y,z)$, $w=e^{-x}$, $\Omega=a/w$ | $(t,\vartheta,0,0)$ | $(e^{-\vartheta}\sinh\vartheta,\,e^{-\vartheta}\cosh\vartheta,\,0,\,0) = \tfrac12(1-e^{-2\vartheta},\,1+e^{-2\vartheta},\,0,\,0)$ |

In all five rows, $\phi$ preserves time orientation and maps $\Gamma$ onto a straight Minkowski null line (or future-directed null line segment in Row 5, where $w = e^{-\vartheta}$ gives $\phi_0 + \phi_1 = 1$ and $d\phi_0 = -d\phi_1 = e^{-2\vartheta}d\vartheta > 0$); any absolutely continuous future timelike competitor maps to a curve with $T' > \lvert\mathbf X'\rvert$ a.e., ruling out endpoints on $\Gamma$. In Row 5 (horospheric $\mathbb H^3$), any future timelike curve also directly satisfies $dx/dv < (dt/dv)/a$ a.e., so $\vartheta(t)-x$ strictly increases.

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
   *At every $(\alpha,\beta)\ne(0,0)$ there exists a chart witness from Table 4 (flat FRW, static plane, closed-FRW open hemisphere, or static wall with Poincaré-patch $\mathrm{AdS}_3$ fibers—not four-dimensional AdS, since $Y > 0$) with $Y > 0$ everywhere, $G(k,k) = -2Y/a^2 \in L^1(\mathbb R,d\lambda)$, and $\mathcal I(G,\Gamma) < 0$ on a two-sided complete achronal null geodesic.*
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
   Positive $(h,\mu_{\rm f})$ making $L_0,L_1\ge 0$ exist if and only if $\tilde\alpha\ne 0$ and $\tilde b_9 := \tilde\beta + 9\tilde\alpha > 0$ (since $\tilde b_9 - [\tilde\beta + \tilde\alpha\kappa_{\rm f}(2\kappa_{\rm f}-3)] = \tilde\alpha(3-\kappa_{\rm f})(2\kappa_{\rm f}+3) > 0$). Setting $\kappa_{\rm f} = 3 - s$ ($s = \tilde b_9/(18\tilde\alpha+\tilde b_9)$) for $\tilde\alpha>0$ and $\kappa_{\rm f} = 3 + s$ ($s = \tilde b_9/(\tilde b_9-22\tilde\alpha)$) for $\tilde\alpha<0$, with $h = 1 + (4\lvert\tilde\alpha\rvert s)^{-1} + \tilde b_9^{-1}$ (note $h\mu_{\rm f}$ scales as $h^2\kappa_{\rm f}$), makes $L_0, L_1 > 0$. Choosing $\varepsilon = +1$ covers $\beta+9\alpha > 0$ and $\varepsilon = -1$ covers $\beta+9\alpha < 0$.
2. *Curved slices ($k=+1$, closing the two missing lines $\alpha=0$ and $\beta=-9\alpha$).* Take $a(r) = w_0\cosh(c_0 r)$ with $C_0 := c_0^2 > K_0 := w_0^{-2} > 0$, so $\lvert\vartheta\rvert < \pi/(2w_0 c_0) < \pi/2$, $X = K_0 + (C_0-K_0)\xi$, $Y = (C_0-K_0)(1-\xi) > 0$, and $\mathcal I = -\pi(C_0-K_0)/(c_0 w_0) < 0$. Equation (8) again factors affinely:
   $$
   N/Y = (1-\xi)M_0 + \xi M_1, \qquad
   M_0 = -2 + 4K_0(\tilde\alpha+\tilde\beta) + 8\tilde\alpha C_0, \qquad
   M_1 = -2 + 4C_0(\tilde\beta-\tilde\alpha).
   \tag{14}
   $$
   With $C_0 = 2K_0$, the explicit choice $K_0 = [2(\tilde\beta+5\tilde\alpha)]^{-1} + [4(\tilde\beta-\tilde\alpha)]^{-1}$ yields $M_0,M_1 > 0$ whenever $\tilde\beta+5\tilde\alpha > 0$ and $\tilde\beta > \tilde\alpha$. Selecting $\varepsilon = \operatorname{sgn}\beta$ (when $\alpha=0$) or $\varepsilon = -\operatorname{sgn}\alpha$ (when $\beta=-9\alpha$) covers both missing lines.
3. *Unrestricted residual WEC (conjunct 2 of `m2_iff`).* In `anec-m2-iff/src/Main.lean`, tuning the flat, static-plane, static-$\mathrm{AdS}_3$, and closed-hemisphere witnesses enforces $\rho \ge 0$ (for $\varepsilon=+1$) or $D_{\tau\tau} \ge 0$ (for $\varepsilon=-1$) together with $N \ge 0$: flat FRW (`clause_W1`) and closed hemisphere (`clause_HW1`, e.g. $K_0 = 1/(2\beta), C_0 = 1/\beta$ at $\alpha=0,\beta>0$) cover $\alpha \ge 0,\; \beta > 0$ and $\alpha > 0,\; -9\alpha < \beta \le 0$; static plane (`clause_W2`) and static $\mathrm{AdS}_3$ (`clause_A1`, `clause_A2`) cover $\alpha > 0,\; \beta \le -9\alpha$, $\alpha = 0,\; \beta < 0$, and $\alpha < 0,\; \beta < 0$; and closed hemisphere (`clause_HW2`, with $F < 0$ somewhere) covers $\alpha < 0,\; \beta > -6\alpha$ (i.e., $\varrho > 6$, settling unrestricted chart WEC on $\varrho \in (6,7)$ prior to Theorem 5's positive-$F$ family on $\varrho \ge 7$).

A scale-homogeneous alternative cover `[Analytical]` avoids small denominators away from $(0,0)$: take flat $\kappa_{\rm f} = 8/3$, $h^2 = 3/\lvert\alpha\rvert$, $\varepsilon = \operatorname{sgn}\alpha$ for $\lvert\beta\rvert\le 6\lvert\alpha\rvert$ ($L_0 = 26/3$, $L_1 \ge 2/3$), and curved $K_0 = 4/\lvert\beta\rvert$, $C_0 = 2K_0$, $\varepsilon = \operatorname{sgn}\beta$ for $\lvert\beta\rvert > 6\lvert\alpha\rvert$ ($M_0 > 2/3$, $M_1 > 74/3$). $\square$

*Static-plane comparison with Nakayama [47].* For $(\varepsilon,k)=(-1,0)$ with $a = e^{\phi_N}$, our reduced equation reads $N = -(2 + 4\beta(\phi_N')^2)\phi_N'' - 2\alpha(\phi_N^{(4)} + 3\phi_N'\phi_N''' + 6(\phi_N'')^2)$, matching Nakayama's displayed Eq. (16) only after eliminating the $\alpha\Box R$ term ($\alpha = 0$) with his parameter $a$ in the slot of $\beta$; this is a match strictly between displayed reduced equations without alleging any error in his Eq. (15).

### 3.1. Why unrestricted witnesses fail physical admissibility (`[Analytical]`)

Four analytical diagnostics clarify the physical admissibility boundaries of Theorem 1 and motivate §§4–5:

1. **Flat FRW rigidity on the line $\alpha = 0$.** On spatially flat FRW ($k=0$) with $\alpha = 0$ and a two-sided complete null geodesic, (8) becomes $(4\beta H^2 - 2)\dot H \ge 0$. For $\beta \le 0$ this gives $\dot H \le 0$ immediately; for $\beta > 0$, $\dot H \le 0$ on $(-b,b)$ with $b = (2\beta)^{-1/2}$, so $\lvert H\rvert \ge b$ anywhere traps $H$ beyond $\pm b$ in one time direction, making $\int a\,dt$ finite at that end and contradicting null completeness. Thus $\dot H \le 0$ everywhere, and the same exponential tail bound forces $H \equiv 0$. Curved slices are therefore essential on $\alpha = 0$.
2. **Strong curvature, rapid variation, and forced negative coupling.** With active anomaly scale $D_{\max} := \max(\lvert\alpha\rvert,\lvert\beta\rvert)$ and inverse variation length $\gamma_{\rm var}\in\{\mu_{\rm f},c_0\}$ (giving $Y''/Y = 2\gamma_{\rm var}^2(3\xi-1)$ and hence active-scale second-derivative ratio $D_2 = 2D_{\max}\gamma_{\rm var}^2$ in the unit base direction), on the four explicit recipes above—(13), (14), and the two scale-homogeneous choices—**both** $D_{\max}\sup\lvert R\rvert > 1$ and $D_2 = 2D_{\max}\gamma_{\rm var}^2 > 1$: on the curved $\alpha=0$ recipe (14), $\lvert\beta R\rvert = \frac92(3+\xi)\in[27/2,18)$ (supremum $18$, unattained), $4\lvert\beta\rvert c_0^2 = 6$, $f = 1$, and $\inf F = -2$ (unattained, $F \in (-2,-1/2]$); in (14) with $C_0=2K_0$, $D_{\max}K_0 \ge (7+2\sqrt{10})/24 \approx 0.555$ gives $D_{\max}\sup\lvert R\rvert > 13.3$ and $D_2 = 2D_{\max}c_0^2 > 2.22$; on the scale-homogeneous cover, the (amplitude, $D_2$) pairs are $(48, 256/3)$ (flat) and $(96, 32)$ (curved). (Note this statement applies to those four explicit recipes, not to arbitrary power choices: e.g. small powers like $p = 1/5$ can pass a derivative test alone while still failing small amplitude.) Moreover, rewriting (7) along the affine null line as $N/a^2 = F R_{kk} - d^2 f/d\lambda^2$ and integrating over $\mathbb R$ (where $df/d\lambda \to 0$ at both ends, $N > 0$, and $R_{kk} < 0$) forces **$F < 0$ somewhere on every strict witness of Theorem 1** (even when $f > 1$ everywhere on flat $\tilde\alpha < 0$, whereas homogeneous curved $\alpha/\beta = 1/28$ has a genuine zero of $f = (1-2\xi)/7$).
3. **Global hyperbolicity and extensions.** The certified curved chart $(+1,+1)$ uses an open hemisphere $\Upsilon_4 > 0$, which is **not** globally hyperbolic and loses off-axis geodesics at the omitted equator; analytically, its natural $\mathbb R\times S^3$ extension is globally hyperbolic, geodesically complete (all causal types), preserves achronality ($\Delta\vartheta < \pi$), and is **$C^0$-inextendible** by Galloway–Ling–Sbierski [48, Theorem 1]. By contrast, both static charts ($\varepsilon = -1$) map to finite-width slabs or wedges in Minkowski space and are **not** globally hyperbolic (bounded causal diamonds approach the omitted boundary faces); the Poincaré $\mathrm{AdS}_3$ fiber is additionally null-incomplete unless analytically extended to $\widetilde{\mathrm{AdS}}_3$ (which is complete and smoothly inextendible, though still non-globally-hyperbolic; continuous inextendibility of static walls is not claimed without a separate argument).
4. **FRW-symmetric globally hyperbolic residual WEC+DEC coverage (`[Analytical]`).** Distinguishing unrestricted chart WEC (Theorem 1(2), which uses non-GH static walls where needed) from **FRW-symmetric, globally hyperbolic** residual WEC reveals exact parameter boundaries (all with $F \le 0$ / $F < 0$ somewhere):
   - *Flat power-cosh obstruction on $\alpha > 0, \beta \ge 0$:* On any flat power-cosh profile $a(t) = \cosh(\mu_{\rm f} t)^{h/\mu_{\rm f}}$, asymptotic density $\rho(\infty) = 3h^2(1 - \beta h^2) \ge 0$ forces $\beta h^2 \le 1$, whereas central NEC $L_0 = -2 + 4\alpha h^2\kappa_{\rm f}(3-\kappa_{\rm f}) \ge 0$ forces $\alpha h^2 \ge 2/9$ (since $\kappa_{\rm f}(3-\kappa_{\rm f}) \le 9/4$). Dividing yields the exact flat power-cosh WEC obstruction **$\beta/\alpha \le 9/2$** (excluding, e.g., pure Maxwell vectors at $\chi_{\rm vec} = +12$ where $\beta/\alpha = 31/6$).
   - *Complete FRW-symmetric WEC+DEC cover of $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$:* Taking $a(t) = \sqrt{\cosh(2ht)}$ ($\kappa_{\rm f} = 2$, $4\alpha h^2 = 1$) on complete flat FRW gives $f \equiv 0$, $F = -(\beta/(2\alpha))\xi \le 0$, $N = 2h^2(\beta/\alpha)\xi(1-\xi) \ge 0$, $\rho = 3h^2(1 - \frac{\beta}{4\alpha}\xi^2) \ge 0$, and $2\rho - N = 6h^2[1 - \frac{\beta}{12\alpha}\xi(4-\xi)] \ge 6h^2(1 - \frac{\beta}{4\alpha}) \ge 0$ (`1110`) throughout **$0 \le \beta/\alpha \le 4$**. To cover $\beta/\alpha \ge 3$ and the pure-Euler ray $\alpha = 0, \beta > 0$ (where the $C_0 = 2K_0$ recipe (14) fails WEC with residual `1001` because $\beta C_0 = 3/2 > 1$), take the closed-cosh bounce $a(t) = w_0\cosh(c_0 t)$ with **$\beta K_0 = 3/5$, $\beta C_0 = 4/5$**, conformal duration $L = \pi\sqrt{K_0/C_0} = \pi\sqrt{3}/2 < \pi$, and analytical $\mathbb R\times S^3$ completion (complete, GH, $C^0$-inextendible, $\mathcal I < 0$). Single-box 2D exact rational Bernstein certification on $(\alpha/\beta, \xi) \in [0, 1/3]\times[0,1]$ proves $N/Y \ge 2/15 > 0$, $\beta\rho \ge 12/25 > 0$, $\beta(2\rho - N) \ge 24/25 > 0$, and $F \le -1/5 < 0$ ($F \in [-3/5, -1/5]$ at $\alpha = 0$), while SEC fails at $\xi = 1$ ($\beta(\rho+3p) \to -24/25 < 0$, global `1110`). Overlapping on $\beta/\alpha \in [3, 4]$, these two families supply FRW-symmetric GH WEC+DEC counterexamples across the entire closed first quadrant $(\alpha \ge 0, \beta \ge 0)\setminus\{(0,0)\}$.
   - *Flat FRW WEC on $\alpha > 0, -9\alpha < \beta < 0$ (and failure for $\alpha < 0, \beta > 0$):* On (13) with $L_0, L_1 > 0$, exact conservation gives $d\rho/d\xi = -\tfrac32 h^2[(1-\xi)L_0 + \xi L_1] < 0$, with $\rho(0) = 3\alpha(h\mu_{\rm f})^2$ and $\rho(\infty) = 3h^2(1 - \beta h^2)$. For $\alpha > 0, -9\alpha < \beta < 0$, both $\rho(0) > 0$ and $\rho(\infty) > 3h^2 > 0$, so monotonicity forces $\rho > 0$ globally (flat FRW GH residual WEC). Conversely, for $\alpha < 0, \beta > 0$, $\rho(0) = 3\alpha(h\mu_{\rm f})^2 < 0$, so flat power-cosh always fails WEC at $t = 0$.

---

## 4. Rigidity theorems on FRW spacetimes

We now impose the admissibility conditions violated by Theorem 1: small curvature eigenvalues $\mathcal A_{\rm small}(c)$, positive effective coupling $F > 0$, bounded expansion, or a closed-universe two-end calibration. Following the flat-first structure of the FRW program, we lead with complete flat-FRW rigidity across **both** signs of $\alpha$ (Theorems 2a–2b, consolidating A08a with A09b Part II and A08a.6–10), then present the all-curvature tachyonic $\alpha > 0$ conditional blowup theorem (Theorem 3, A09b Part I), and finally establish the closed-FRW two-end quartic calibration for $\alpha \le 0$ (Theorem 4, A07d/A07j/A07j.3) prior to classifying the closed and open counterexamples in §5.

### 4.1. Complete flat-FRW rigidity for both signs of $\alpha$ and the flat monotone kernel (A08a + A09b Part II)

On complete flat FRW charts ($\mathbb R\times\mathbb R^3$), a cubic-corrected affine Riccati identity yields end-to-end 4D chart rigidity for **both** signs of $\alpha$—including the physically non-tachyonic Starobinsky half-plane $\alpha < 0$—without assuming achronality or integrability of $G_{kk}$.

**Theorem 2a (complete flat-FRW rigidity and $\alpha = 0$ all-metric $\mathcal A_F$ rigidity) `[Lean: 4D chart]` (`anec-small-curvature` clauses 1–3; `anec-effective-coupling` clauses 1–5).** *On the smooth flat FRW chart $g = -dt^2 + a(t)^2 d\mathbf x^2$ on $\mathbb R^4$ ($a > 0$), suppose (1) and **global** residual NEC ($N \ge 0$ everywhere) hold and there exists a two-sided complete affine null geodesic in the flat chart. Then $\dot a \equiv 0$ (Minkowski space, $S = T^Q = D = 0$, and $\mathcal I = 0$ on every complete achronal null geodesic) under **either** of:*

1. *$\mathcal A_{\rm small}(c)$ with $c \le 9/11$ and arbitrary $\alpha,\beta \in \mathbb R$ (equivalent to $\lvert\alpha\cdot 6(\dot H+2H^2)\rvert, \lvert\beta\cdot 3(\dot H+H^2)\rvert, \lvert\beta(\dot H+3H^2)\rvert \le c$ everywhere);*
2. *$\mathcal A_F$ with $\beta \ge 0$ and arbitrary $\alpha \in \mathbb R$ (equivalent to $F = 1 - 2\alpha(\dot H+2H^2) - 2\beta H^2 > 0$ everywhere, with no uniform positive lower bound).*

*Furthermore (clause 5 of `anec-effective-coupling`), at $\alpha = 0$ and arbitrary $\beta \in \mathbb R$, $\mathcal P(\mathcal T_N(0,\beta), \mathcal A_F(0,\beta))$ holds on **every** conformally flat chart metric obeying $\mathcal A_F(0,\beta)$—without restricting to FRW—because clause 1 gives $D_{kk} = F R_{kk} \ge 0$ and $F > 0$, forcing $G_{kk} = R_{kk} \ge 0$ pointwise everywhere. Neither achronality nor $S(k,k)\in L^1(d\ell)$ is a premise of flat staticity (the `MC` clauses add both and conclude $\mathcal I \ge 0$).*

*Proof.* Along any complete affine null geodesic, $a\,dt/ds = q_{\rm null} \ne 0$ is constant, so $\ell(t) = \int_0^t a(u)\,du$ maps $\mathbb R$ diffeomorphically onto $\mathbb R$. Write primes for $d/d\ell = a^{-1}d/dt$ and set $\theta = H/a$. Then $N/a^2 = F R_{kk} - f''$ with $R_{kk} = -2\dot H/a^2$. Because the $\beta$-mismatch $4\beta H^2\dot H$ in $N$ is a cosmic-time derivative, introduce the cubic-corrected expansion

$$
W_{\rm fl} := \dot f + 2Hf - \tfrac{4\beta}{3}H^3, \qquad
\dot W_{\rm fl} = -N + 3H\dot f.
\tag{15}
$$

Wherever $f > 0$, define $\sigma_f = f'/f$, $m = 4\beta H^2/(3f)$, and $Z = W_{\rm fl}/(af) = \sigma_f + (2-m)\theta$. Differentiating $Z$ gives the exact affine Riccati identity

$$
Z' = -\frac{N}{a^2 f} - Q_{\rm fl}^{\rm Ric}, \qquad
Q_{\rm fl}^{\rm Ric} = \sigma_f^2 - m\sigma_f\theta + (2-m)\theta^2.
\tag{16}
$$

- *Under test 1 ($c \le 9/11$):* Since $(\dot H+3H^2) - (\dot H+H^2) = 2H^2$, $\mathcal A_{\rm small}(c)$ gives $2\lvert\beta\rvert H^2 \le 4c/3$, $f \ge 1 - c/3 \ge 8/11 > 0$, and $\lvert m\rvert \le 8c/(9-3c) \le 1$. Then $Q_{\rm fl}^{\rm Ric} \ge \tfrac12(\sigma_f^2+\theta^2)$ and $Z^2 \le 10(\sigma_f^2+\theta^2)$, so $Z' \le -Z^2/20$.
- *Under test 2 ($\mathcal A_F$, $\beta \ge 0$):* Now $f = F + 2\beta H^2 > 0$ and $0 \le m < 2/3$ (as $2 - 3m = 2F/f > 0$). Completing the square yields
  $$
  Q_{\rm fl}^{\rm Ric} - \frac{11}{36}Z^2
  = \frac{25}{36}\left(\sigma_f - \frac{22+7m}{25}\theta\right)^2
  + \frac{3}{25}(1+m)(2-3m)\theta^2 \ge 0,
  \tag{17}
  $$
  giving $Z' \le -(11/36)Z^2$.

In both cases $Z' \le -\delta Z^2$ on $\mathbb R$ for $\delta > 0$. Any nonzero $Z(\ell_0)$ forces finite-affine blowup of $1/Z$ toward the sign-preserving end, impossible. Thus $Z \equiv 0$, hence $Q_{\rm fl}^{\rm Ric} \equiv 0$, forcing $\theta \equiv 0$ and $H \equiv 0$ everywhere. $\square$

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
   *If $\beta + 9\alpha \le 0$ and **$N_0(t) \ge 0$ globally for all $t\in\mathbb R$**, then $\Omega_{\rm fl}$ is nonincreasing, and if $\Omega_{\rm fl}(t) = \Omega_{\rm fl}(0)$ for all $t$, then $H \equiv 0$.*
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

For Part 3 (A09b §3.1), $g_0 := H x_{\rm fl} = -\dot x_{\rm fl}$ obeys $dg_0/d\ell = x_{\rm fl}^2\dot H - g_0^2$ with integrable forcing, forcing $g_0 \to 0$ at both ends. If $\Omega_{\rm fl} \not\equiv 0$, reflection and translation put $\Omega_{\rm fl}(0) < 0$ with $\lvert\dot x_{\rm fl}\rvert$ small thereafter; integrating (19) gives $Q_{\rm fl}(t) \ge Q_{\rm fl}(0) + \delta t + 9\int_0^t (t-y)x_{\rm fl}\dot x_{\rm fl}^2\,dy$ for $\delta > 0$. Integrating against $(t+L_0)^{-5}$ yields a positive linear-term contribution of order $\delta L_0^{-3}$ against errors of order $L_0^{-4}$ (after absorbing $I_L = \int_0^\infty (t+L_0)^{-5}x_{\rm fl}^3\,dt$ via the Hardy expansion of $\int(t+L_0)^{-3}(\dot z_0 - 2z_0/(t+L_0))^2$ for $z_0 = x_{\rm fl}^{3/2}$), impossible for large $L_0$. Thus $\Omega_{\rm fl} \equiv 0$, and Part 1 forces $H \equiv 0$. $\square$

*Necessity of global residual NEC in Theorem 2b `[Analytical]`.* Unlike Theorem 3 below, conditional NEC on $\{Y > 0\}$ does **not** suffice for Theorem 2b: at $k=0$, $\alpha = 1$, $\beta = -9$, $a = e^{-t^4/4}$, $H = -t^3$, we have $Y = -3t^2 \le 0$ and $F = 1 + 6t^2 + 14t^6 > 0$ everywhere, so Theorem 3's conditional hypothesis holds vacuously, yet $N_0(0) = -12$ gives $\dot\Omega_{\rm fl}(0) = 12 > 0$ while $N_0(1) = 246$ gives $\dot\Omega_{\rm fl}(1) = -252 e^{3/4} < 0$, refuting monotonicity in either direction. Conversely, global $N_0 \ge 0$ is sufficient rather than necessary for $\dot\Omega_{\rm fl} \le 0$ (e.g. $\alpha=\beta=0$, $H = 2+\sin t$ has $N_0(0) = -2$ yet $\dot\Omega_{\rm fl} < 0$), and does not by itself force constancy without an end condition ($\alpha=\beta=0$, $H = h > 0$ has $N_0 = 0$ and $\Omega_{\rm fl} = 2h e^{-3ht}$). Note that unbounded, nonintegrable ends in the negative corner $\alpha < 0, \beta < 0$ remain open even assuming $F > 0$ (clause 8 of `anec-effective-coupling` instead assumes $f > 0$ and eventual signs $\dot a \ge 0$ future, $\dot a \le 0$ past).

**Overlap, analytical amplitude bracket $(4617/2339,\, 2.493)$, non-power bounce, and radiation sensitivity `[Analytical]`.** Keep the common complete-flat premises of Theorem 2a throughout (static Minkowski space trivially satisfies $c_* = 0$, $F = 1$, and bounded $H$; what is not necessary are the coefficient sign guards, and the sufficiency thresholds below are not asserted to be sharp):

1. *Whole-axis overlap of tests 1 and 2:* On the full cosmic axis $\mathbb R$, $c_* \le c < \infty$ gives $\dot H \le c/\lvert\beta\rvert - 3H^2$ ($\beta\ne 0$) and $\dot H \le c/(6\lvert\alpha\rvert) - 2H^2$ ($\alpha\ne 0$). Any excursion beyond equilibrium blows up in finite cosmic time in one direction, forcing globally
   $$
   3\lvert\beta\rvert H^2 \le c, \qquad 12\lvert\alpha\rvert H^2 \le c, \qquad F = 1 - \alpha R/3 - 2\beta H^2 \ge 1 - c.
   \tag{20}
   $$
   For $c \le 9/11$ this gives $F \ge 2/11 > 0$, so **test 2 strictly subsumes test 1 whenever $\beta \ge 0$**. By contrast, the expanding flat de Sitter patch $a = e^{ht}$ at $(\alpha h^2,\beta h^2) = (1/20,1/20)$ satisfies both tests ($c_* = 3/5$, $F = 7/10$, $N = 0$, $D = -(57/20)h^2 g$) yet is excluded because $\ell(t) = (e^{ht}-1)/h \in (-1/h,\infty)$ is past null-incomplete in the flat chart (a chart cut of global de Sitter, not a curvature singularity).
2. *Sign-dependent analytical amplitude thresholds and tightening to $c_* \le 4617/2339$ (A08a.7):* Using (20) alongside Theorem 2b(2) and the $\dot\Psi = N - 6\alpha\dot H^2 \ge 0$ bump-averaging argument yields sign-specific sufficiency well beyond $9/11$:
   - $\alpha \le 0$: bounded $H$ and $\beta H^2 \le 3/2$ suffice—hence **any finite $c_*$** for $\beta \le 0$, and $c_* \le 9/2$ for $\beta > 0$;
   - $\alpha > 0, \beta \le 0$: $c_* < 3$ gives $F \ge f > 0$ (hence staticity by Theorem 3), and **any finite $c_*$** suffices on $\beta + 9\alpha \le 0$ by Theorem 2b(2);
   - $\alpha > 0, \beta > 0$: using (20) gives $\lvert m\rvert \le M = 4c/(9-3c)$, extending (16) directly to $c_* \le 9/7$ (and $Z/f$ to $c_* < 9\sqrt 3/(4+3\sqrt 3)$). Differentiating the generalized multiplier $V_m = (\dot f + 2Hf - \frac{4}{3}r_m\beta H^3)/(af^{s_m})$ with $s_m = 2$, $b = 1 - c/3$, $T = c/(3b)$, $M = 4T/3$, $K = \min(1, \beta/(4\alpha))$, and $r_m = \min(1, 5/(8K))$ yields $-f V_m' = N/(a^2 f) + Q_m(\sigma_f, \theta)$ with quadratic-form determinant $\Delta = 3 - r_m^2 M^2 \xi_m^2 - 6M(1-r_m)\zeta_m$ (where $\xi_m = m/M \in [0,K]$, $\zeta_m = 4\beta\dot H/(3Mf)$). At $M = 64/25$ ($c = 144/73 \approx 1.97260$), the upper boundary $\zeta_m \le \min\bigl(2K-2\xi_m,\, [1+(T/K-1-T)\xi_m]/[1+T-T/(2K)]\bigr)$ (using $\zeta_m+\xi_m \le 1$ at $K=1$) gives $\Delta \ge \min(3/49,\, 11/25,\, 21/1600) = 21/1600 > 0$. Moreover (A08a.7), for $K > 5/8$ the second upper line has $\xi_m=0$ intercept $1/[1+T(1-1/(2K))]$ decreasing in $T$ with fixed join $(2K-1, 2-2K)$, so the allowed region for $\zeta_m > 0$ **contracts** as $M$ increases. Raising $M$ to $513/200$ multiplies the nonnegative subtraction from $3$ by at most $(513/512)^2$, preserving a strict determinant margin $\Delta \ge 3 - (3 - 21/1600)(513/512)^2 = 606549/419430400 > 0$ (and for $\zeta_m \le 0$ or $K \le 5/8$, $\Delta \ge 3 - (513/512)^2(64/25) > 0$). Hence staticity holds for **all coefficient signs** through
     $$
     c_* \le \frac{9M}{4+3M} = \frac{4617}{2339} \approx 1.97392,
     \tag{21}
     $$
     strictly above $144/73$ (and by continuity in $M$, the strict determinant margin implies $c_{\rm inf}^{\rm flat} > 4617/2339$ strictly). By contrast, at $c = 189/95 \approx 1.98947$ with $\beta = 7\alpha/2 > 0$, testing the two jets $(H^2,\dot H) = (0, c/(3\beta))$ and $(c/(4\beta), c/(12\beta))$ gives $4096\Delta_1 + 472\Delta_0 + (s_m + 63x_m - 48)^2 = 8[-7 + 20(s_m-2) - 59(s_m-2)^2] < 0$ for every constant multiplier pair $(r_m, s_m)$ (with $x_m = s_m(1-r_m)$). This is strictly an **obstruction to the constant-parameter pointwise quadratic multiplier method**, not a global counterexample to flat-FRW rigidity.
3. *Non-power flat bounce (A08a.8 & A08a.8a–b) and power-family optimum (A08a.9):* In the power-cosh family $a = \cosh^\nu(ht)$ ($\nu, h > 0$), residual NEC requires $c_* \ge 12\nu^2/(6\nu - 2) \ge 8/3$ for $\nu > 1/3$ (and $c_* > 9/2$ for $0 < \nu < 1/3$, failing at $\nu = 1/3$). The family minimum $c_* = 8/3$ is attained uniquely at exponent $\nu = 2/3$, but its coefficients are **nonunique** (A08a.9): at $\widehat\alpha := \alpha h^2 = 1/2$, shifting $\widehat\beta := \beta h^2 = 9/8 + \delta$ for any $0 \le \delta \le 5/24$ preserves $c_* = 8/3$ (with $\inf F = -8(1+\delta)/9$, residual NEC/WEC/DEC, and SEC failing at $t=0$; at $\delta = 0$, $D = -\tfrac23 h^2 g$). Dropping the power ansatz strictly lowers the global upper bound below $8/3$ (A08a.8–8a): set $\tau = ht$, $H = hy$, $x = y^2$, $y(0) = 0$, $a(0) = 1$, and evolve $dy/d\tau = g(x) = (1-x)P(x)$ and $d\log a/d\tau = y$ with
   $$
   1000 P(x) = 1790 + 146 x + 103 x^2 + 63 x^3 + 66 x^4 + 75 x^5,
   \qquad
   L_{\rm fl} := \alpha h^2 = \frac{33}{160}, \qquad B_{\rm fl} := \beta h^2 = \frac{297}{640}
   \tag{22}
   $$
   (ratio $\beta/\alpha = 9/4$). Because $P(x) > 0$ on $[0,1]$ with simple zeros of $g$ at $y = \pm 1$, the solution is smooth, odd, globally defined on $\mathbb R$ with $a \ge 1$, geodesically complete for all causal types, smoothly inextendible, and has complete straight achronal null lines with finite negative $\mathcal I = -2\int \dot H\,dt/a < 0$. Writing $u_g = g_x$, $v_g = g_{xx}$, the reduced residual quantities
   $$
   w_{\rm fl} = \frac{N}{2h^2 g} = -1 + 2B_{\rm fl} x + L_{\rm fl}\bigl[6g + 6xu_g + 2gu_g + 4x(u_g^2 + g v_g)\bigr],
   \quad
   r_{\rm fl} = \frac{\rho}{h^2} = 3\bigl[x - B_{\rm fl} x^2 + L_{\rm fl}(g^2 - 6xg - 4xgu_g)\bigr]
   \tag{23}
   $$
   satisfy exact rational Bernstein positivity on $[0,1]$ for $w_{\rm fl} - 1/1000 > 0$ (on 4 equal subintervals) and for $r_{\rm fl} - 3/2 > 0$, $r_{\rm fl} - g w_{\rm fl} > 0$, $-(g+x)' > 0$, $(g+3x)' > 0$, and $-F_x > 0$ (single cell $[0,1]$). Thus the residual satisfies global NEC/WEC/DEC (failing SEC in the tails), while $G$ and $T^Q$ violate all four; $\inf F = F(1) = -241/320$, and the central second-derivative ratio rules out slow variation on both scales: $D_2 = D_2^{(\beta)} \ge 2B_{\rm fl}\lvert g(0)g_x(0)\rvert = 21849993/8000000 \approx 2.7312491$ (global $(D_1, D_2) \approx (0.921, 2.731)$) and $D_2^{(\alpha)} \ge 2L_{\rm fl}\lvert g(0)g_x(0)\rvert = 2427777/2000000 = 1.2138885$ (global $D_1^{(\alpha)} \approx 0.614$). Exact spectral maxima are $3B_{\rm fl} g(0) = 2.492015625$ and $3B_{\rm fl} = 1.3921875$, while the scalar curvature product $p_{\rm sc}(x) = 6L_{\rm fl}(g+2x)$ satisfies $p_{\rm sc}'' < -1/10$ on $[0,1]$ and attains at $x_0 = 87/100$ the exact value $p_{\rm sc}(x_0) = 199437053908021875/80000000000000000 \approx 2.4929632$ with proved ceiling $p_{\rm sc}(x_0) + 5 p_{\rm sc}'(x_0)^2 < 2.493$. Hence **$2.4929 < c_* < 2.493$**. Combining (21) with (22) places the sharp global flat-FRW amplitude rigidity infimum analytically in the open interval
   $$
   c_{\rm inf}^{\rm flat} \in \left(\frac{4617}{2339},\; 2.493\right) \approx (1.97392,\; 2.493),
   \tag{24}
   $$
   strictly above the Lean-certified $9/11$ and strictly below the power-family optimum $8/3$. Moreover (A08a.8b), setting $y = \sin z$ ($\lvert z\rvert < \pi/2$, $\dot z = h\cos z\,P(\sin^2 z)$) defines a globally invertible smooth scalar coordinate via $d\phi/dz = \sqrt{2w_{\rm fl}/P}$ (positive and periodic in $z$) and potential $V(\phi) = h^2(r_{\rm fl} - g w_{\rm fl})$ that explicitly realizes the **residual** $D$ as a canonical minimally coupled scalar field ($\dot\phi^2 = N$, energy density $h^2 r_{\rm fl}$). Physically, $V(\phi)$ has a **local minimum** at the asymptotic ends $x = 1$ ($V(1) \approx 1.608 h^2$, $d^2V/d\phi^2\big|_{\rm end} \approx +1.698 h^2 > 0$) and a **local maximum** at the bounce $x = 0$ ($V(0) \approx 1.980 h^2$): contracting Hubble anti-friction ($H < 0$) fine-tuned-pumps $\phi$ out of the past minimum and over the hilltop so it settles into the adjacent future minimum—underscoring that this realization is a profile-specific classical reconstruction of $D$ and does **not** realize $T^Q$ or supply a quantum state.
4. *Fixed-geometry radiation-transfer sensitivity (R14v3P2):* At fixed metric $g$, transferring a conserved isotropic traceless radiation component $C_r/a^4$ from $D$ to $T^Q$ subtracts $4C_r/(3a^4)$ from the residual null sum $N$. Any $C_r > 0$ immediately violates residual NEC on all $N \equiv 0$ solutions (including the $F=0$ and $\nu=2/3$ powers) and also breaks A08a.8's strict residual NEC in the asymptotic tails (since $a^{-4}$ decays slower than $N$'s exponential falloff $e^{-4.486\lvert\tau\rvert}$ governed by $2P(1) = 4.486$). By contrast, the flat radiation power $a = \cosh(ht)$ at $(\widehat\alpha,\widehat\beta) = (1/2, 1)$ ($c_* = 6$, $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p = \rho/3$, $\mathcal I = -\pi h$) permits positive transfer across $0 \le C_r \le 3h^2/2$.
5. *Weighted splitting at $\beta = 0$ and the Woolgar–Wylie caveat:* On smooth **full flat $\mathbb R^3$ slices** over the whole cosmic axis, with $\beta = 0$, **global** $f > 0$ and $N \ge 0$, and one two-sided complete null geodesic (so $d\ell = a\,dt$ makes *all* null geodesics complete and straight conformal lines are achronal), setting $\psi = -\log f$ gives the 5-dimensional Bakry–Émery Ricci contraction $\mathrm{Ric}^5_\psi(k,k) = R_{kk} - f''/f = N/(a^2 f) \ge 0$. Comparing with Woolgar and Wylie [40, Theorem 1.6(i), Def. 1.3, (4.7), §5] at synthetic dimension $5 > 4$ requires an explicit caveat: although their theorem statement prints no extra weighted-completeness assumption for $N_{\rm syn} > n$, their following paragraph and conformal-rescaling proof in §5 invoke divergence of $\int f\,d\ell$ at **both** ends. That divergence holds automatically under a uniform positive floor $f \ge f_0 > 0$ (as in test 1), but does **not** follow from pointwise $f > 0$ alone. Our direct flat Riccati proof avoids weighted completeness completely: setting $\theta_{\rm vol} = 2H/a$ and $v_f = \sigma_f$ at $\beta = 0$, $Z = \theta_{\rm vol} + v_f$ satisfies
   $$
   Z' = -\frac{N}{a^2 f} - \frac{\theta_{\rm vol}^2}{2} - v_f^2 \le -\frac{Z^2}{3},
   \tag{25}
   $$
   since $3(\theta_{\rm vol}^2/2 + v_f^2) - (\theta_{\rm vol}+v_f)^2 = \tfrac12(\theta_{\rm vol}-2v_f)^2 \ge 0$, forcing $Z \equiv 0$ and $H \equiv 0$ directly on both affine tails without any floor on $f$. At $\beta \ne 0$, $\mathrm{Ric}^5_\psi(k,k)$ acquires the unsigned term $2\beta H^2 R_{kk}/f$, so the weighted splitting route does not transfer.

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

*where $Q_s = 1 - (2C_\star - 2b_a s)v^2 - (2C_\star - 2b_a s(1-s))v^2 T_\eta^2 + (\frac43 C_\star + 4b_a s)v W_{\rm cl} T_\eta - \frac13 C_\star W_{\rm cl}^2$ (recovering $Q_0 = 1 - \frac13 C_\star\Xi$ at $s=0$). Replacing $C_\star\Xi < 3$ and $\lim_{\eta_\pm} B = 0$ by $Q_s > 0$ and the **shifted** limits $\lim_{\eta\downarrow\eta_-} B_s = \lim_{\eta\uparrow\eta_+} B_s = 0$ yields the same cosine rigidity and short-interval exclusion. Clauses 4–5 of `ClosedRigid2.closed_rigid2` additionally certify two algebraic sufficient tests for $Q_s > 0$: (clause 4) for $d_s = 6b_a s - 2b_a s^2 - C_\star > 0$, taking $k_s \ge \max\bigl(2C_\star - 2b_a s,\, C_\star/3 + (C_\star/3 + 2b_a s)^2/d_s\bigr)$ with $k_s X < 1$; and (clause 5) at $s = 1/2$, restricting coefficients to $C_\star \ge \tfrac98 b_a$ and bounding both $X \le S$ and $v^2(1+T_\eta^2) \le S$ with $(2C_\star - b_a/2)S < 1$.*

*Proof of (29).* Since $T_\eta' = 1 + T_\eta^2$, $(v W_{\rm cl})' = W_{\rm cl}^2 - Y$, while differentiating $Q_{\rm cl}$ and subtracting $XY = -v(u^2+v^2)(z+v)$ cancels $z$ and factors as $-3(Q_{\rm cl}' - XY) = W_{\rm cl}^2\Xi$, giving (29). All three terms on the right are nonnegative, so $B$ is nondecreasing on $I$ (by the mean value theorem on compact subintervals, without integrating $j'$) and squeezed to $B \equiv 0$ by its two one-sided zero limits. Thus $B' \equiv 0$, strict $3 - C_\star\Xi > 0$ forces $W_{\rm cl} \equiv 0$, differentiating $W_{\rm cl} = 0$ gives $z + v = 0$ (hence $Y \equiv 0$ even at $\alpha = 0$), and $(v/\cos\eta)' = W_{\rm cl}/\cos\eta = 0$ gives $v = h\cos\eta$. At an interior end where $\cos\eta > 0$, $v \to 0$ forces $h = 0$. $\square$

**Regular-end corollaries, WEC vs. NEC+$F>0$ gap (A07j.3), and classical benchmarks `[Analytical]`.**

- *Regular ends, arcsine estimate, and amplitude corollary (A07d.2):* At an end where $v \to 0$ with $H = -u$, $Y$, $\dot Y$ bounded, $\lvert v\rvert = O(\delta_\eta)$ in conformal distance $\delta_\eta$, so $v T_\eta = O(1)$ even at a pole $\pm\pi/2$ and $r_{\rm cl}, B, B_s \to 0$. If $v \to 0$ at **both** ends of $I$ and $S_X := \sup_I X < \infty$, integrating $\lvert(\arcsin(v/m))'\rvert \le 1$ from the nearer end ($m \downarrow \sqrt{S_X}$) yields $\lvert v\rvert \le \sqrt{S_X}\cos\eta$, $v^2(1+T_\eta^2) \le S_X$, and $\Xi \le 6S_X$ (attained on $v = h\cos\eta$, not pointwise $\Xi \le 6X$). Thus $C_\star S_X < 1/2$ suffices alongside regular ends. Moreover (A07d.2), for regular ends with $\alpha < 0, \beta > 0$, $2\beta S_X \le A_{\rm amp}$ (via the attained-maximum or escaping-sequence argument $X - \epsilon\sqrt{1+t^2}$), so $C_\star\Xi \le 6A_{\rm amp}(1 - 2/\varrho)$ for $\varrho = \beta/\lvert\alpha\rvert > 2$; hence $A_{\rm amp} \le 9/11$ enforces the strict test for $2 < \varrho < 36/7$ (and is automatic for $\varrho \le 2$).
- *Regular-strip WEC bound ($\varrho \le 17/6$) versus the open NEC+$F>0$ range and corrected $11/9$ infimum (A07j.3):* Keep regular two-end closed strips of conformal duration $\le \pi$ with $\alpha = -b_a < 0$, $\beta > b_a > 0$, $c_H := C_\star/b_a = 2\varrho - 4 > 0$:
  1. *Under residual WEC ($\rho \ge 0, N \ge 0$):* Evaluating (9) at an attained maximum of $X$ (using $YU = (Y+X)^2 - X^2$ at $H=0$, and $Y=0, H\dot U \le 0$ at $H\ne 0$ or along an escaping sequence) gives $S_X \le 1/(\beta - b_a)$, which via `anec-m2-gh-7` clause 4 at $s = 9/20$ excludes noncosines through $\varrho \le 2.49$ (right-endpoint value $34817/23670 < 1.49$). Under the further regular-strip WEC maximum analysis (`A07j.1–2`, superseding the older $\approx 2.4971$ estimate when $S_X \le 1/\beta$ holds—noting a maximum at $H=0$ does not automatically supply $1/\beta$ without the separate check), clause 5 at $s = 1/2$ and the shifted comparison extend regular-strip **WEC** exclusion through **$\varrho \le 17/6$ inclusive** (so any regular-strip noncosine at $\varrho \ge 17/6$ must violate $b_a S_X < 1/(4\varrho - 17/2)$).
  2. *Under residual NEC + $F > 0$ alone (A07j.3):* On a regular two-end closed strip of duration $\le \pi$, $F > 0$ implies **$S_X \le 1/C_\star$** for any noncosine **even with multiple bounces** (an attained maximum of $X$ at $H = 0$ forces a cosine or gives $Y \to 0$ along a maximizing sequence there or at infinity, so $1 - C_\star S_X \ge 0$). However, the first A07j bracket (clause 4) **cannot close from $S_X \le 1/C_\star$ alone**: writing $t_s = s/c_H$, the second entry divided by $C_\star$ is
     $$
     \frac{1}{3} + \frac{(1/3 + 2t_s)^2}{6t_s - 1 - 2c_H t_s^2} > \frac{11}{9}
     \tag{31}
     $$
     on the entire positive-denominator domain, because $(1/3 + 2t_s)^2 - \frac89(6t_s - 1) = (2t_s - 1)^2 \ge 0$ and $-2c_H t_s^2 < 0$. The infimum **$11/9 \approx 1.2222$** is approached as $t_s = 1/2, c_H \downarrow 0$ (explicitly **refuting** an earlier extrapolated uniform floor $K_{\min}/C_\star \ge 1.233$: at $c_H = 1/100, s = c_H/2$, the ratio is $4397/3591 \approx 1.22445 < 1.225$). Because $11/9 > 1$, the NEC+$F>0$ range $\varrho \in (2, 7)$ remains **open** and must not be conflated with the regular-strip WEC exclusion $\varrho \le 17/6$.
- *Sharpness controls, full-sphere cuts, and residual fraction:* One zero boundary limit is insufficient ($v\equiv 1, \alpha=\beta=0$ on $(0,\pi/4)$ has $B = 2T_\eta$); dropping the bound fails ($v\equiv 1, \alpha=0, \beta=3/8$ on $(-\pi/4,\pi/4)$ has $N = 1/2$, $B = \tfrac12 T_\eta(1-T_\eta^2)\to 0$, $C_\star\Xi \ge 9/2$, $F = 1/4$). Analytically, weak $C_\star\Xi \le 3$ also forces $W_{\rm cl} = 0$ (A07d.1). On the full unit sphere $S^3$, any strip of height $\le \pi$ makes interior great-circle segments achronal ($\Delta\eta < \pi$), but interior cuts have finite affine length $\lambda = h^{-2}\tan\eta + \text{const}$ (proper open subsets, not proper inclusion maps) and extend smoothly to full complete closed de Sitter $(-\pi/2,\pi/2)$. On any admitted positive cosine ($C_\star h^2 < 1/2$), $\min f = 1 - 4\alpha h^2 \ge 1$ and $\min F = 1 - C_\star h^2 > 1/2$. Shifting traceless radiation $C_r/a^4$ to $T^Q$ replaces $N$ by $N - 4C_r/(3a^4)$, excluding every $C_r > 0$ under the remaining rigidity hypotheses (while changing the SEC verdict on the cosine when $C_r \ne 0$). Under the unshifted free-field trace dictionary ($\Delta\alpha = 0$ in §6.1 with $\chi_{\rm vec} = -18$; for $\chi_{\rm vec} = +12$ every nonempty unshifted list has $\alpha > 0$, losing admission to $\alpha \le 0$ even though $H^{(1)} = 0$ on cosines at fixed $\beta, h$), every admitted nonempty unshifted list obeys $\alpha/\beta \ge -9/31$, hence $C_\star \ge 26\beta/31$, $\beta h^2 < 31/52$, and residual density fraction $1 - \beta h^2 > 21/52$ (the pure-model branch $\beta h^2 = 1$ requires $\alpha/\beta < -3/8$ and $A_{\rm amp} > 9/2$).
- *Classical comparisons:* Unlike Gao–Wald [41, Cor. 1] (null genericity, failed by de Sitter), Galloway–Solis [43, Thms 1.2 & 4.1] (identifying an **open subset** of de Sitter containing a Cauchy surface under positive-$\Lambda$ vacuum or restricted DEC matter), and Folkestad–Hernández-Cuenca [44, Thms 1–2] (bounded $C^2$ $\log(\cos\eta/v)$ and geometric null convergence), Theorem 4 begins from the fourth-order residual sign $N \ge 0$ without assuming geometric null convergence ($N = 26 > 0$ with $Y = 1 > 0$ occurs locally near $\eta=0$ for $\alpha=-1,\beta=2,v=1-\eta^2+\eta^4$, whose global extension on $\mathbb R$ has $R \sim +6\eta^8 \to +\infty$, $F \to -\infty$, $f \to +\infty$, and $N(1) = -1582 < 0$).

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
   *At each pair $(\alpha,\beta)$, a single closed-FRW **open-hemisphere** chart witness certifies all three negations simultaneously, with residual WEC ($\rho \ge 0, N \ge 0$), pointwise positive coupling $f > F > 0$ everywhere (which is the exact target predicate exposed in `Challenge.lean`), conformal lifetime $L < \pi$, and a two-sided complete achronal great-circle null geodesic with finite strictly negative total average $\mathcal I < 0$. (Analytically—and via internal Bernstein lemmas on the Table 5 witness polynomials, outside the `Challenge.lean` target predicate—these witnesses also satisfy the explicit uniform floor $F \ge 1/500 > 0$ and tighter row enclosures below.)*
2. *(Large-ratio tail $\varrho \ge 16573167/592000 \approx 27.9952$, A03i) `[Computer-assisted / Analytical]`.* *An explicit one-parameter rational profile family parameterized by $0 < A \le 37/2000$ covers all $\varrho \ge 16573167/592000$ (joining Part 1 to cover all $\varrho \ge 7$) with residual WEC and DEC (`1110`), $f > F > 0$, $L < \pi$, and $\mathcal I < 0$, **without** a uniform positive floor on $F$ as $\varrho \to \infty$ ($F_\infty = A(9/5 + 57A/4) \to 0$). This tail is verified by two-party exact rational Bernstein certificates plus an analytical height/homothety bridge, **not** by the Lean roots of Part 1.*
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

Clearing denominators by $Q = q(x)$ reduces Lemma 1 to univariate rational polynomials $P_F, P_\rho, P_N$ in $x = T_0^2$ satisfying $F = P_F/Q^2$, $\rho = \sigma_0^2 P_\rho/Q^4$, and $N = \sigma_0^2(1-x)P_N/Q^4$. Exact rational Bernstein subdivisions at each paired endpoint (876 inequalities on `[10,28]`; 27 split modules on `[7,10]`), transferred affinely in $(-u_*, b_*)$, certify $\rho \ge 0$, $N \ge 0$, and pointwise $f > F > 0$ (`[Lean: 4D chart]`), while the quantitative uniform floor $F \ge 1/500 > 0$ (and tighter enclosures below) follows `[Analytical]` from the witness polynomials. Because $L < \pi$, the great circle of Table 4 stays inside the open hemisphere $\Upsilon_4 > 0$, is two-sided complete and achronal (even in the full $\mathbb R\times S^3$ extension), and with $v(\eta) = 1/a$ vanishing at $\pm L/2$ gives

$$
\mathcal I = -2\int_{-L/2}^{L/2} Y\,d\eta = 2\int_{-L/2}^{L/2}(v^2 - u^2)\,d\eta = -2\int_{-L/2}^{L/2} W_{\rm cl}^2\,d\eta < 0,
\tag{36}
$$

since $(v'+vT_\eta)^2 = (v')^2 - v^2 + (v^2 T_\eta)'$ with bounded $T_\eta$ on $[-L/2,L/2]$ and $v = h\cos\eta$ cannot vanish at interior ends $\pm L/2$. (Meanwhile $\int N\,d\eta = -2\int FY\,d\eta \ge 0$ forces $Y$ to change sign.)

*Construction for Part 2 (A03i) `[Computer-assisted / Analytical]`.* In end units ($\sigma_0 = 1$), take $0 < A \le 37/2000$ and set

$$
\alpha = -A, \qquad \beta = \frac{1}{2}\Bigl(1 + \frac{11}{5}A - \frac{57}{4}A^2\Bigr),
\qquad a(t) = \frac{\cosh t}{q_A(x)}, \qquad q_A(x) = 1 + A P_0(x) + A^2 P_1(x),
\tag{37}
$$

with ascending exact rational coefficients $2000 P_0 = (-7400, 16180, -2174, -1880, 389)$ and $100 P_1 = (-415, 668, 5020, -2246, -4027)$. Dotting with the arcsine weights $\binom{2j}{j}/4^j = (128, 64, 48, 40, 35)/128$ yields exact means $-77617/256000$ and $-193/12800$, both strictly negative, so $L < \pi$ for every $A \in (0, 37/2000]$. The ratio $\varrho(A) = \beta/A$ decreases strictly to $\varrho(37/2000) = 16573167/592000 \approx 27.9952 < 28$, overlapping Table 5. Independent exact 2D rational Bernstein checks on $(A, x) \in [0, 37/2000]\times[0,1]$ verify strictly positive cleared numerators for $q_A$, $F/A$, $f$, $\rho$, $N/[A^2(1-x)]$ (after factor removal), and **residual DEC** $2P_\rho - (1-x)P_N$ (single box, min Bernstein coefficient $> 2.168$). At the ends ($x \to 1$, $X \to 1$, $Y \to 0$, $U \to 2$), $N \to 0$ and $\rho \to 3(1-\beta) = \frac32(1 - \frac{11}{5}A + \frac{57}{4}A^2)$, giving $\lim_{x\to 1}(\rho + 3p) = -2\rho_\infty \le -46280499/16000000 \approx -2.8925 < 0$ (refuting SEC, so A03i has global residual **`1110`**) and

$$
F_\infty(A) = 1 + 4A - 2\beta = A\Bigl(\frac{9}{5} + \frac{57}{4}A\Bigr) \;\longrightarrow\; 0 \qquad \text{as } A \downarrow 0 \ (\varrho \to \infty),
\tag{38}
$$

so A03i provides **no uniform positive floor** on $F$ across $\varrho \to \infty$ (and does not yield strict $F > 0$ at $A = 0$). Combining (37) with the closed-height and homothety bridge gives residual-WEC+DEC (`1110`), $f > F > 0$ closed-FRW counterexamples for all $\varrho \ge 7$ (note that the static sign mirror of A03i would remain NEC-only and non-GH, and is not audited here).

*Proof of Part 3 (A03i.1) `[Analytical]`.* Suppose a fixed short-height profile ($L < \pi$, $\mathcal I < 0$) admitted a sequence $(\alpha_n, \beta_n)$ with $\alpha_n < 0$, $\beta_n > 0$, $\beta_n/\lvert\alpha_n\rvert \to \infty$, $F_n \ge 0$, and $N_n \ge 0$. If $\beta_n$ had a bounded subsequence, passing to a limit gives $\alpha = 0$, $\beta \ge 0$ with $F \ge 0$ and $N = -2YF \ge 0$; on the nonempty open set $\{Y > 0\}$ (forced by $\mathcal I < 0$), this requires $F = 1 - 2\beta X \equiv 0$, hence $\beta > 0$, $X$ constant, $0 = \dot X = 2HY$, so $H \equiv 0$ and $Y = -1/a^2 < 0$, contradiction. If instead $\beta_n \to +\infty$, dividing $F_n \ge 0$ at any fixed time by $\beta_n$ yields the limit $-2X < 0$, again impossible. $\square$

**Quantitative separation from Theorem 4, nonperturbative diagnostics, and full-sphere extension `[Analytical]`.** Integrating Theorem 4's identity (29) over $[-L/2, L/2]$—where bounded $T_\eta$ and decaying $v$ force $B \to 0$ at both ends—shows exactly how positive $F$ evades closed rigidity:

$$
\sup C_\star\Xi \;\ge\; \frac{\int C_\star\Xi\,W_{\rm cl}^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
= 3 + \frac{\tfrac32\int N\,d\eta + 6\lvert\alpha\rvert\int Y^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
\;\ge\; 3 + \frac{3\lvert\alpha\rvert\,\lvert\mathcal I\rvert}{L} > 3,
\tag{39}
$$

using Cauchy–Schwarz and $\int Y\,d\eta = \int W_{\rm cl}^2\,d\eta = \lvert\mathcal I\rvert/2$. At the even center $t = 0$ ($u = T_\eta = 0$), exact evaluation gives $C_\star\Xi(0) = 12(b_* - 2u_*)(1000/K)^2$: across the three original rows $[10,28]$ this exceeds **$27/5$** uniformly (minima of $b_*-2u_*$ are $0.21048, 0.26748, 0.31662$), while across the two widening rows $[7,10]$ it exceeds **$5$** uniformly (minima $0.16410, 0.17381$; not the same $27/5$ constant). Furthermore, exact eight-subinterval rational Bernstein enclosures at all ten paired endpoints of Table 5 establish (these are certified sufficient enclosures, not fitted extrema or claims of optimality):

1. *Residual DEC and density floor:* $\rho/\sigma_0^2 \ge 19/10$ and $2\rho - N \ge 3\sigma_0^2 > 0$, proving **closed residual DEC** ($\rho \ge \lvert p\rvert$) everywhere (while residual SEC fails as $\lvert t\rvert\to\infty$ since $N \to 0$ and $\rho \to 3\sigma_0^2(1-b_*) > 0$). Note that $F \ge 1/2$ fails throughout Table 5.
2. *Deeply nonperturbative scales and active-scale ($D_{\max}^{1/2}$) variation diagnostics:*
   - On $[10,28]$: $0.0065 \le \inf F < 0.04$, $1.06 < \sup 2\lvert\beta\rvert X \le 1.20$, $\sup\lvert\alpha R\rvert \le 0.77$, $1.8 < A_{\rm amp} \le 2.1$, active-scale $(D_1, D_2) = (D_1^{(\beta)}, D_2^{(\beta)}) \in [1.29, 1.40]\times[3.86, 4.28]$ (with $\alpha$-scale $D_1^{(\alpha)} > 0.24$, $D_2^{(\alpha)} > 0.15$).
   - On $[7,10]$: $0.01 \le \inf F < 0.09$, $1.22 < \sup 2\lvert\beta\rvert X \le 1.30$, $\sup\lvert\alpha R\rvert \le 1.20$, $2.0 < A_{\rm amp} \le 2.3$, active-scale $(D_1, D_2) = (D_1^{(\beta)}, D_2^{(\beta)}) \in [1.24, 1.33]\times[3.76, 4.15]$ (with $\alpha$-scale $D_1^{(\alpha)} > 0.30$, $D_2^{(\alpha)} > 0.37$).
   - On the large-ratio tail A03i ($\varrho \ge 16573167/592000$): because $q_A = 1 + A P_0 + A^2 P_1$ gives $Y = A Y_0 + O(A^2)$ with $O(1)$ smooth profile $Y_0$, the $\alpha$-only normalization **degenerates to zero** as $A \downarrow 0$ ($(D_1^{(\alpha)}, D_2^{(\alpha)}) = (O(\sqrt A), O(A)) \to (0,0)$, e.g. $(0.0954, 0.0123)$ at $A = 10^{-3}$, $\varrho \approx 501.1$). On the physically active anomaly scale $D_{\max} = \beta$, however, $(D_1, D_2) = (D_1^{(\beta)}, D_2^{(\beta)})$ remain **$O(1)$** throughout the entire tail ($(2.156, 5.870)$ at $A = 37/2000$, $(2.136, 6.151)$ at $A = 10^{-3}$, approaching $(2.136, 6.171)$ as $A \downarrow 0$), while $A_{\rm amp} \in (3/2, 1.601]$ ($A_{\rm amp} \to 3/2$).
3. *Hemisphere chart vs. full-sphere extension:* We never extend from the certified open hemisphere $\Upsilon_4 > 0$ by notation. In the certified hemisphere chart, off-axis geodesics aimed outward hit the omitted equator in arbitrarily short finite affine parameter, and causal diamonds near the equator are noncompact (so the chart itself is neither complete nor globally hyperbolic). Analytically, passing to the natural full-sphere manifold $\mathbb R\times S^3$ preserves all local tensor signs by $SO(4)$ isotropy, supplies compact Cauchy slices (hence global hyperbolicity), yields completeness of **all** causal and spacelike geodesics (by conserved spatial momentum $J = a^2\lvert d\mathbf p/ds_a\rvert_\gamma$ and $\inf a > 0$), preserves achronality of the designated great circle (every segment has conformal separation $< L < \pi$, equal to full round distance, barring timelike shortcuts), and implies smooth and $C^0$-inextendibility [48, Theorem 1] of the full-sphere spacetime (not of the hemisphere subchart).
4. *Interior radiation-transfer tolerance ($C_r/a^4$) and closed-$S^3$ ESU Casimir comparison:* Transferring a conserved traceless radiation component $C_r/a^4$ from $D$ to $T^Q$ at fixed metric shifts $N \mapsto N - 4C_r/(3a^4)$. Unlike A08a.8 (§4.1), on Theorem 5 $N \sim (1-x) \sim e^{-2\sigma_0\lvert t\rvert}$ decays *slower* than $a^{-4} \sim e^{-4\sigma_0\lvert t\rvert}$, so $a^4 N \to +\infty$ in the tails and a strictly positive interior tolerance $C_{r,\max} := \tfrac34\inf_{t\in\mathbb R}(a^4 N) > 0$ exists. Across all ten Table 5 endpoints, however, this margin is **tiny**:
   $$
   C_{r,\max}\sigma_0^2 \in [0.00080,\, 0.00285], \qquad \frac{C_{r,\max}}{\beta} \in [0.36\%,\, 0.85\%],
   $$
   ranging from $0.00080$ ($0.363\%$ of $b_*$) at the $[7, 17/2]$ right endpoint ($\varrho = 17/2$) up to $0.00285$ ($0.811\%$ of $b_*$) at $[20,28]$ left ($\varrho = 20$) and $0.00266$ ($0.853\%$ of $b_*$) at $[14,20]$ left ($\varrho = 14$). Along A03i, $N = O(A^2)$ drives quadratic collapse $C_{r,\max} \sim 0.165\,A^2$ as $A \downarrow 0$ ($7.15\times 10^{-5}$ at $A = 37/2000$; $1.93\times 10^{-7}$ at $A = 10^{-3}$). Thus transferring less than $0.4\%$ of $\beta$ as positive radiation destroys residual NEC on Table 5, and any fixed $C_r > 0$ breaks A03i at sufficiently large $\varrho$. Compare this against the closed-$S^3$ conformal-vacuum Casimir stress [25, §IV (4.1)–(4.5)]: on the Einstein static universe $\mathbb R\times S^3$ ($a = \text{const}$, $X = 1/a^2$, $Y = -1/a^2$, $U = 1/a^2$), (9) gives $T^Q_{tt}\big|_{\rm ESU} = 3(\alpha + \beta)/a^4$. In units of $\ell_{\rm P}^2/(360\pi a^4)$ (with $8\pi\ell_{\rm P}^2$ absorbed), the free conformal-vacuum Casimir energy densities on unit $S^3$ ($\frac{1}{480\pi^2}$ real scalar, $\frac{17}{1920\pi^2}$ Majorana fermion, $\frac{11}{240\pi^2}$ Maxwell vector) equal $(6, \frac{51}{2}, 132)$: at $\chi_{\rm vec} = -18, \Delta\alpha = 0$ (§6.1), $3(\alpha+\beta)$ reproduces $(6, \frac{51}{2}, 132)$ identically—so $\langle T_{ab}\rangle_{\rm conf\ vac} = T^Q_{ab}$ with **$C_{\rm Cas} = 0$** for all unshifted free mixtures (including $(12, 0, 1)$)—whereas at $\chi_{\rm vec} = +12, \Delta\alpha = 0$ (dimensional regularization [25]), $3(\alpha+\beta)$ yields $222$ per vector instead of $132$, leaving a nonzero Casimir offset **$C_{\rm Cas}^{\rm vec} = -90 n_v\ell_{\rm P}^2/(360\pi) = -n_v\ell_{\rm P}^2/(4\pi) = O(\beta)$**, two orders of magnitude larger than Table 5's $C_{r,\max}$ unless compensated by the physical local counterterm $\kappa = +n_v/(1152\pi^2)$.

### 5.2. Unphysical-$\beta < 0$ open-FRW vacuum-plus-$\Lambda$ bounces (A04)

To complete the FRW phase diagram in the remaining quadrant $\alpha < 0$, $\beta < 0$, we record the global fourth-order ODE bounce with pure cosmological-constant residual $D = -\Lambda g$. **Physical caveat:** Because $\beta < 0$ violates unitary conformal-field positivity ($a_4 > 0$ [9, 10]) and cannot be shifted by any $R^2$ counterterm or traceless state contribution, Theorem 6 belongs strictly to the unphysical mathematical branch of (1).

**Theorem 6 (global open-FRW vacuum bounce) `[Lean: 4D chart]` (`anec-m2gh-u3-all`).** *For every $\alpha < 0$ and $\beta < 0$, set $\sigma = \sqrt{-\alpha}$, $r_{\rm op} = \beta/\alpha > 0$, and tuned $\Lambda = 3r_{\rm op}/\sigma^2 = -3\beta/\alpha^2 > 0$. There exists a smooth positive scale factor $a$ on $\mathbb R$ such that the horospheric open-FRW metric $g = -dt^2 + a(t)^2(dx^2 + e^{2x}(dy^2+dz^2))$ solves $G = -\Lambda g + T^Q[\alpha,\beta;g]$ globally, has Cauchy coordinate time ($\mathcal A_{\rm gh}$), and admits a two-sided complete achronal null geodesic with finite strictly negative total integral*

$$
\mathcal I = -2\int_{\mathbb R} \frac{H^2 + a^{-2}}{a}\,dt < 0.
$$

*In particular, for every $\alpha < 0, \beta < 0$, $\neg\mathcal P(\mathcal T_j(\alpha,\beta), \mathcal A_{\rm gh})$ holds for all $j\in\{\Lambda, W, N\}$.*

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

Positivity of the right side of the first identity whenever $0 < U_s < 1$ prevents $h_s$ from returning to zero, while $V_{\rm ode} \le C_{\rm op} \tau_s$ yields explicit finite-time sup-norm bounds on $(h_s,p_s,q_s,\ell_s)$ that permit global continuation by clamped Picard iteration and reflection symmetry. On $[1,\infty)$, $h_s V_{\rm ode} \ge m_0 := r_{\rm op}(1 - U_s(1)) > 0$ gives $(\log V_{\rm ode})' \le -(C_{\rm op}/(2m_0))U_s'$, bounding $V_{\rm ode}$ uniformly above and $h_s$ uniformly away from zero ($h_s \ge c > 0$). Thus $a(t) \ge \sigma \max\{1, e^{c(\lvert t\rvert/\sigma - 1)}\}$ with bounded $H, Y$, verifying $\mathcal A_{\rm gh}$, absolute integrability, and the Burwig–Easson negative integral via Table 4. $\square$

**Analytical deductions and obstructions `[Analytical]`.**

1. *Quartic bounce, asymptotics, and completeness:* Local uniqueness gives even parity $a(t) = \sigma(1 + \frac{2r_{\rm op}+1}{24}(t/\sigma)^4 + O((t/\sigma)^6))$ and limiting expansion rate $H \to \pm h_*/\sigma$ with $h_*^2 = (\sqrt{1+4r_{\rm op}^2}-1)/(2r_{\rm op}) < r_{\rm op}$. Because $\mathbb H^3$ is complete and $a \ge \sigma$, all geodesics are complete and the spacetime is $C^0$-inextendible [48, Theorem 1].
2. *Nonperturbative sign-changing couplings and variation diagnostics:* At the bounce, $\lvert\alpha R(0)\rvert = 6$, $\lvert\alpha\ddot Y(0)/Y(0)\rvert = \lvert\alpha\ddot R(0)/R(0)\rvert = 2r_{\rm op} + 1$, $f(0) = -1$, and $F(0) = -1 - 2r_{\rm op}$ (proving $\inf F \le -1 - 2r_{\rm op}$; RK4 integration confirms global attainment $\min F = F(0)$ numerically across $r_{\rm op}\in[0.1, 5]$), whereas both $f$ and $F$ become positive asymptotically; both couplings therefore cross zero. Because $\sigma^2 Y(\tau_s) = 1 + \tfrac12(2r_{\rm op}+1)\tau_s^2 + O(\tau_s^4)$, $Y(0) = 1/\sigma^2$ is a **local minimum** strictly smaller than $\lVert Y\rVert_\infty$, so the central ratio $2r_{\rm op}+1$ does not equal (and is not a lower bound on) $D_2$: numerical RK4 integration of (40) gives $\max(\sigma^2 Y) \approx 1.321, 1.737, 3.167$ and global $(D_1^{(\alpha)}, D_2^{(\alpha)}) \approx (0.759, 1.638),\, (1.132, 3.487),\, (2.651, 12.800)$ at $r_{\rm op} = 0.1, 1.0, 5.0$ respectively (with active-scale $D_j = \max(1, r_{\rm op})^{j/2} D_j^{(\alpha)}$, giving $(5.927, 64.00)$ at $r_{\rm op} = 5$). By contrast, first-order reduction of order [28] keeps $H^2 = a^{-2} + \Lambda/3 + \beta(\Lambda/3)^2 > 0$ for $\lvert\beta\rvert\Lambda \ll 1$.
3. *Arbitrary $\Lambda > 0$ and homogeneous persistence (A15, uncertified):* For any prescribed $d_\Lambda = \Lambda\sigma^2/3 > 0$, choosing $U_b > 0$ with $(r_{\rm op}+1)U_b^2 - U_b = d_\Lambda$ yields a global quartic bounce of radius $\sigma/\sqrt{U_b}$, and global quadratic bounces persist on a relatively open neighborhood of constrained homogeneous initial data in $L_{\rm ode} = d_\Lambda$. At **every** turning point $h_s = 0$ of $L_{\rm ode} = d_\Lambda$, $(r_{\rm op}+1)U_s^2 = U_s + p_s^2 + d_\Lambda$ forces $F = -r_{\rm op} U_s - d_\Lambda/U_s - (p_s - U_s)^2/U_s < 0$.

---

## 6. Physical scales, renormalization scheme, energy conditions, and open cells

### 6.1. Field-content trace dictionary, counterterm normalization, and unshifted mixtures

Restoring $\hbar = c_{\rm light} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$, and absorbing $8\pi G_{\rm N}$ into stresses, $(\alpha,\beta)$ have dimensions of length squared. Matching **only** the conformally flat trace (2), $\operatorname{tr}_g T^Q = \alpha\Box R - \tfrac{\beta}{2}E_4$ (with $E_4 = \tfrac23 R^2 - 2R_{ab}R^{ab}$), to $(n_s, n_M, n_v)$ free real conformal scalars, Majorana fermions (equivalently $n_M = 2 n_D$ for Dirac fermions), and Maxwell vectors [11, 12, 25] gives

$$
(\alpha,\beta) = \frac{\ell_{\rm P}^2}{360\pi}\bigl(n_s + 3 n_M + \chi_{\rm vec} n_v,\; n_s + \tfrac{11}{2} n_M + 62 n_v\bigr) + (\Delta\alpha, 0),
\tag{42}
$$

where $\Delta\alpha \in \mathbb R$ is the arbitrary finite local $R^2$ counterterm and the scheme-dependent vector weight is $\chi_{\rm vec} = -18$ in point-splitting/zeta-function regularization [11, 12] (Hawking, Hertog, and Reall [12] print $-18$ directly in their Eq. (2.8) while discussing the dimensional-regularization comparison $+12$ in the surrounding text) versus $\chi_{\rm vec} = +12$ in dimensional regularization [12, 25].

- *Action-to-coefficient normalization (factor of 2):* For the curvature-squared functional $I_2 = \int \sqrt{-g}\,R^2\,d^4x$, variation with respect to $g^{ab}$ gives $\delta I_2/\delta g^{ab} = -\sqrt{-g}\,H^{(1)}_{ab}$. With $T_{ab} = -\frac{2}{\sqrt{-g}}\frac{\delta S_{\rm matter}}{\delta g^{ab}}$, adding $+\kappa I_2$ to the **full** Lorentzian matter/effective source action contributes $+2\kappa H^{(1)}_{ab}$ before absorbing $8\pi G_{\rm N}$. Matching $-\tfrac{\Delta\alpha}{6}H^{(1)} = 8\pi G_{\rm N}(2\kappa H^{(1)})$ therefore gives
  $$
  -\frac{\Delta\alpha}{6} = 16\pi G_{\rm N}\kappa \qquad\Longleftrightarrow\qquad \Delta\alpha = -96\pi G_{\rm N}\kappa
  \tag{43}
  $$
  (and half that, $\Delta\alpha = -48\pi G_{\rm N}\alpha_0$, when the action term is instead written with a half coefficient $\frac{\alpha_0}{2}I_2$ [21, 25]). Switching the vector prescription from $\chi_{\rm vec} = +12$ to $\chi_{\rm vec} = -18$ lowers $\alpha$ by $30 n_v \ell_{\rm P}^2/(360\pi) = n_v\ell_{\rm P}^2/(12\pi)$, which corresponds to the full-action counterterm $\kappa = +n_v/(1152\pi^2)$ (checked directly: $-96\pi G_{\rm N}\cdot n_v/(1152\pi^2) = -n_v\ell_{\rm P}^2/(12\pi)$). **Transfer vs. theory change:** changing $\Delta\alpha$ in the action alters the physical equation; by contrast, merely transferring a local term between $D$ and $T^Q$ at fixed total $G = D + T^Q$ alters the residual NEC predicate unless the compensating change is applied to both sides.
- *Unshifted mixtures (A08a.10) and Planck-scale numbers:* Every nonempty free-field list in (42) has $\beta > 0$ (ruling out Theorem 6 and Appendix A regardless of $\Delta\alpha$). A lone Maxwell vector at $\chi_{\rm vec} = -18$ ($\Delta\alpha = 0$) even satisfies $\beta + 9\alpha = (62 - 162)\ell_{\rm P}^2/(360\pi) < 0$ (placing it inside Theorem 2b's flat monotone wedge and giving $A_{\rm amp} \simeq 1.91\times 10^{-7}$, $\min F > 0.99999995$ on closed de Sitter at $h\ell_{\rm P} = 10^{-3}$). For one vector plus $n$ real scalars at $\Delta\alpha = 0$, the ratio is $\beta/\alpha = (n+62)/(n+\chi_{\rm vec})$:
  1. **Flat bounces (A08a.8 & $\nu=2/3, 1$):** At $\chi_{\rm vec} = -18$ and $+12$ respectively, $n = 82$ and $n = 28$ realize $\beta/\alpha = 9/4$ (matching A08a.8 and the $\nu=2/3$ optimizer with zero shift), while $n = 98$ and $n = 38$ realize $\beta/\alpha = 2$ (matching the flat radiation power $a = \cosh ht$). For A08a.8 at $\beta/\alpha = 9/4$, one copy gives $h^2\ell_{\rm P}^2 = \frac{297}{256}\pi$ ($\chi_{\rm vec} = -18, n=82$) and $\frac{297}{160}\pi$ ($\chi_{\rm vec} = +12, n=28$). For $n_s$ real scalars alone (requiring a counterterm shift for the bounces), the flat exponential, $\nu=2/3$ optimizer, $\nu=1$ radiation power, and A08a.8 require $h^2\ell_{\rm P}^2 = (18,\, 405,\, 360,\, 167.0625)\pi/n_s$ (with $\Delta\alpha\,h^2 = 0,\, -5/8,\, -1/2,\, -33/128$ respectively).
  2. **Closed bounces (Theorem 5):** For $n$ copies of $(12, 0, 1)$ at $\Delta\alpha = 0$, $\chi_{\rm vec} = -18$ yields $(-6, 74)$ ($\varrho = 37/3$, inside Theorem 5's first row), whereas $\chi_{\rm vec} = +12$ yields $(24, 74)$ and requires $\Delta\alpha = -n\ell_{\rm P}^2/(12\pi)$ ($\kappa = n/(1152\pi^2)$) to reach the same ratio. At $\varrho = 37/3$, linear interpolation (33) gives $u_* = 2044287/98150000 \approx 0.02083$ and $b_* \approx 0.25688$, hence asymptotic $H_\infty^2\ell_{\rm P}^2 = 60\pi u_*/n \approx 3.926/n$ and peak central curvature **$R(0)\ell_{\rm P}^2 \approx 113.13/n$** (needing $n \ge 114$ even to push $R(0)\ell_{\rm P}^2 < 1$).
  In every case, large species multiplicity $n$ lowers curvature in Planck units (and similarly lowers $\sup\ell_{\rm P}^2\lvert R\rvert = 6480\pi/(n_s + \frac{11}{2}n_M + 62 n_v)$ on Theorem 1's $\alpha=0$ branch) **without** reducing the dimensionless anomaly-unit obstructions ($c_*$, $A_{\rm amp}$, $D_1$, $D_2$, or $\inf F$) or creating a parametric long-wavelength EFT limit. Expressed via the semiclassical **species-scale EFT cutoff** $\Lambda_{\rm sp} \sim M_{\rm P}/\sqrt{n}$: because $(\alpha,\beta) \propto n\ell_{\rm P}^2 \sim \Lambda_{\rm sp}^{-2}$, the dimensionless curvature $A_{\rm amp} \sim n\ell_{\rm P}^2 R \sim R/\Lambda_{\rm sp}^2$ directly measures curvature in species-cutoff units. Every counterexample in Theorems 1, 2a (A08a.8), 5, and 6 has $R/\Lambda_{\rm sp}^2 \gtrsim O(1)$ and therefore lies **at or above the semiclassical species cutoff** regardless of $n$, where omitted higher-loop and nonlocal $R\log(\Box/\mu_{\rm ren}^2)R$ operators cannot be controlled.
- *State and truncation limits:* A trace match determines neither the conserved traceless state/radiation constant $C_r/a^4$ (which shifts $N$ by $-4C_r/(3a^4)$ in FRW; see §§4.1, 4.3, and 5.1, where Table 5's interior tolerance $C_{r,\max}/\beta \in [0.36\%,0.85\%]$ is two orders of magnitude smaller than the closed-$S^3$ ESU Casimir offset $C_{\rm Cas}^{\rm vec} = -n_v\ell_{\rm P}^2/(4\pi)$ at $\chi_{\rm vec} = +12$) nor a Hadamard quantum state realizing $T^Q$ (compare the closed conformal-vacuum tensor in [25, (4.1)–(4.5)] at $\chi_{\rm vec} = +12$, which is an extra state prescription beyond trace matching). None of our counterexamples controls omitted higher-order curvature terms, perturbative order reduction [26, 27, 28], dynamical stability, or stress fluctuations; accordingly, none settles Graham and Olum's physical semiclassical conjecture [1].

### 6.2. Unified global energy-condition table

Table 6 collects the global pointwise energy conditions (in order **NEC / WEC / DEC / SEC**, where **`1`** = holds everywhere, **`0`** = fails somewhere, **`?`** = undetermined by hypotheses alone) for all three tensors—total $G$, conserved **residual tensor** $D = G - T^Q$ (no matter realization assumed unless explicitly constructed), and local anomaly tensor $T^Q$—alongside amplitude $c_*$ (or $A_{\rm amp}$), active-scale derivative ratios $(D_1, D_2) = (D_{\max}^{1/2}\lVert\partial_r Y\rVert_\infty/\lVert Y\rVert_\infty,\, D_{\max}\lVert\partial_r^2 Y\rVert_\infty/\lVert Y\rVert_\infty)$ (with $\alpha$-scale components $D_j^{(\alpha)}$ noted where informative), and $\inf F$. All entries beyond the formally certified residual laws are **`[Analytical]`**. On de Sitter profiles ($-\lambda_0 g$), $V_g(\lambda_0)$ denotes $(1,\, [\lambda_0\ge 0],\, [\lambda_0\ge 0],\, [\lambda_0\le 0])$.

**Table 6.** Unified global pointwise energy conditions (`NEC/WEC/DEC/SEC`: `1` holds, `0` fails somewhere, `?` undetermined) and active-scale ($D_{\max}^{1/2}$) diagnostics across Paper 1 families.

| Family and regime | $c_*$ or $A_{\rm amp}$;\; $\inf F$ | Active-scale $(D_1, D_2)$ (and $D_j^{(\alpha)}$) | Total $G$ | Residual $D = G - T^Q$ | Local $T^Q$ | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Minkowski (constant flat $a_0 > 0$) | $0$;\; $1$ | $(0, 0)$ | `1111` | `1111` | `1111` | Zero tensors; satisfies Thms 1–3 |
| Closed cosine or flat exponential, rate $h > 0$ | $h^2\max(12\lvert\alpha\rvert,3\lvert\beta\rvert)$;\; $1-C_\star h^2$ | $(0, 0)$ | `1110` | $V_g(1-\beta h^2)$ | $V_g(\beta)$ | Flat $e^{ht}$ past-incomplete; Thm 4 unshifted has $\beta h^2 < 31/52$, $\min F > 1/2$ |
| General global solution of Thm 3 ($Y \le 0$ on $\mathbb R$) | undetermined | undetermined | `11??` | `????` | `????` | $k<0$ impossible $\implies G_{tt}=3X\ge 0$ (WEC); $H=-t^3$ fails DEC/SEC, Minkowski passes |
| Control $H = -t^3$ ($\alpha=1,\beta=-9$, flat) | $\infty$;\; $1$ | undefined ($\lVert Y\rVert_\infty = \infty$) | `1100` | `0000` | `0000` | $Y=-3t^2\le 0$ (Thm 3 vacuous); $N_0(0)=-12$ refutes conditional Thm 2b |
| Flat $F = 0$ strictness ($a = \sqrt{\cosh(2ht)}$, $4\alpha h^2=1,\beta=0$) | $3$;\; $0$ | $(4/(3\sqrt 3),\, 2)$ | `0000` | `1110` | `0000` | $D = -3h^2 g$; complete, $\mathcal I < 0$; extends to $0\le\beta/\alpha\le 4$ (`1110`, $F\le 0$) |
| Flat power optimum ($a=\cosh^{2/3}(ht)$, $\widehat\alpha=\tfrac12, \widehat\beta=\tfrac98+\delta$, $0\le\delta\le\tfrac{5}{24}$) | $8/3$;\; $-8(1+\delta)/9$ | $(\frac{4}{3\sqrt 6}\sqrt{\frac94+2\delta},\, \frac94+2\delta)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1110` | `0000` | A08a.9 coefficient degeneracy; $\delta=0$ has $D=-\tfrac23 h^2 g$; complete, $\mathcal I<0$ |
| Flat non-power bounce (**A08a.8**, $\widehat\alpha=\tfrac{33}{160},\widehat\beta=\tfrac{297}{640}$) | $(2.4929, 2.493)$;\; $-241/320$ | $(\approx 0.921,\, \ge 2.7312491)$; $D_2^{(\alpha)}\ge 1.2138885$ | `0000` | `1110` | `0000` | Lowers global upper bound below $8/3$; scalar residual (A08a.8b), fails $C_r>0$ tail |
| Flat radiation power ($a=\cosh(ht)$, $\widehat\alpha=\tfrac12,\widehat\beta=1$) | $6$;\; $-3$ | $(4/(3\sqrt 3),\, 2)$; $D_j^{(\alpha)}=(4/(3\sqrt 6),1)$ | `0000` | `1111` | `0000` | $\rho = \tfrac32 h^2\operatorname{sech}^4(ht)$, $p=\rho/3$; tolerates $0\le C_r\le 3h^2/2$ |
| Thm 1 (A01) explicit strict recipes (13)–(14) & closed-cosh WEC | $>13.3$ (or $48,96$);\; $<0$ | $D_2 > 1$ on recipes (active $D_{\max}$) | `0000` | `1???` | `0000` | $D$ recipe-dependent (curved $\alpha=0$: `1001` FRW, `1100` static; $\beta K_0=\frac35,\beta C_0=\frac45$: `1110` on $\alpha/\beta\in[0,1/3]$) |
| Thm 5 (A03/A03f) closed bounces ($10\le\varrho\le 28$ / $7\le\varrho\le 10$) | $(1.8,2.1]$ / $(2,2.3]$;\; $\in[0.0065,0.09)$ | $[1.29,1.40]\times[3.86,4.28]$ / $[1.24,1.33]\times[3.76,4.15]$ ($D_j^{(\alpha)}>0.24,0.15$ / $0.30,0.37$) | `0000` | `1110` | `0000` | Pointwise $\mathcal T_W,\mathcal A_+$ `[Lean: 4D chart]`; floor $F\ge 1/500$, DEC ($2\rho-N\ge 3\sigma_0^2$), $C_{r,\max}/\beta\in[0.36\%,0.85\%]$ `[Analytical]` |
| Thm 5 Part 2 (**A03i**) large-ratio closed bounces ($\varrho \ge 16573167/592000$) | $(3/2,\, 1.601]$;\; $F_\infty(A)\to 0$ | $\approx(2.14\text{–}2.16,\, 5.87\text{–}6.17)$ ($D_j^{(\alpha)}\to (0,0)$ as $A\downarrow 0$) | `0000` | `1110` | `0000` | `[Computer-assisted / Analytical]`; 2D Bernstein DEC + SEC failure at $x=1$ ($\rho+3p\le -2.8925$); $C_{r,\max}\sim 0.165A^2$; no uniform floor |
| Prop. A.1 (App. A) static $\mathrm{AdS}_3$ mirror ($7\alpha\le -\beta\le 28\alpha$) | same as Thm 5;\; same as Thm 5 | same as Thm 5 | `0000` | `1001` | `0000` | Pointwise NEC/$\mathcal A_+$ `[Lean: 4D chart]`; floor $F\ge 1/500$ & SEC `[Analytical]`; non-GH, fails WEC/DEC |
| Thm 6 (A04) open vacuum bounce ($\alpha,\beta<0$) | $\ge 6$;\; $\le -1-2r_{\rm op}$ (attained at $0$ num.) | Central $\lvert\alpha\ddot Y(0)/Y(0)\rvert=2r_{\rm op}+1$ ($Y(0)$ local min); RK4 $(D_1,D_2)\approx(1.132,3.487)$ at $r_{\rm op}=1$ | `0000` | `1110` | `0000` | $D=-\Lambda g$ ($\Lambda=-3\beta/\alpha^2>0$, NEC saturated); $H^{(1)},H^{(3)}$ each `0000`; $D_j=\max(1,r_{\rm op})^{j/2}D_j^{(\alpha)}$ |

*Reverse-engineered scalar realization for the residual $D$ `[Analytical]`.* On any strict cosmological witness ($N > 0$), a profile-specific canonical minimally coupled scalar with $\dot\phi = \sqrt{N}$ and potential $V(\phi(t)) = \rho - N/2$ reproduces the blocks of the residual tensor $D$ (and conservation supplies $\ddot\phi + 3H\dot\phi + dV/d\phi = 0$). For Theorem 5, $d\phi/dz_{\rm sc} = \sqrt{N/[\sigma_0^2(1-x)]}$ is positive analytic and extends periodically in $z_{\rm sc} = \arcsin(\tanh\sigma_0 t)$; for A08a.8, $d\phi/dz = \sqrt{2w_{\rm fl}/P}$ does the same in $z = \arcsin y$, with contracting anti-friction finely tuned to climb from the asymptotic local minimum ($V''_{\rm end} \approx +1.698 h^2 > 0$) over the bounce hilltop (§4.1). This constructs a per-solution scalar potential for $D$ only—it neither provides a single common matter theory nor realizes $T^Q$ as a quantum expectation value.

### 6.3. Open cells, cross-track comparison (A02 / A02c), and scope boundaries

Six concrete open questions remain across the FRW and conformally flat program:

1. **Moderate positive coupling ($F \ge 1/2$) in closed FRW:** Theorem 5 Part 1 certifies pointwise $f > F > 0$ (`[Lean: 4D chart]`) and analytically achieves $F \ge 1/500$ with $\inf F < 0.09$, while Part 2 (A03i) has $F_\infty \to 0$ as $\varrho \to \infty$; whether any closed-FRW counterexample survives a moderate uniform floor $F \ge 1/2$ remains **open**.
2. **Closed positive-$F$ ratios in $\varrho \in (2, 7)$:** On regular closed strips with $\alpha < 0, \beta > 0$, Theorem 4's analytical WEC bounds exclude noncosines through $\varrho \le 17/6$ inclusive—while Theorem 1(2) (`anec-m2-iff` conjunct 2) already certifies closed-hemisphere WEC counterexamples for $\varrho > 6$ with $F < 0$ somewhere—leaving $\varrho \in (17/6, 6]$ open under WEC and $\varrho \in (17/6, 7)$ open under WEC + $F > 0$ (where separate uncertified computer-assisted vacuum enclosures exist at isolated points $17/5, \ldots, 4$), whereas under NEC + $F > 0$ alone A07j.3's $11/9$ obstruction leaves the entire interval $(2, 7)$ **open**.
3. **Negative-$\beta$, negative-$\alpha$ positive-$F$ rigidity with uncontrolled ends:** Complete flat FRW with $\alpha < 0, \beta < 0$, global $N \ge 0$, and $F > 0$ is settled whenever $H$ is bounded (Theorem 2b(2)) or $\int\lvert\dot H\rvert\,dt/a < \infty$ (Theorem 2b(3)), and closed FRW is settled under Theorem 4's two-end $B\to 0$ limits; the unbounded, nonintegrable flat case and open FRW with $F > 0$ remain **open**.
4. **Sharp flat-FRW amplitude threshold:** Analytically, the global nonstatic flat-FRW infimum lies in **$(4617/2339,\, 2.493)$** (strictly above the Lean-certified $9/11$ and the proved-rigid threshold $4617/2339$, and strictly below the power-family optimum $8/3$). Closing this gap requires moving beyond constant-parameter pointwise quadratic multipliers (obstructed at $189/95$).
5. **Simultaneous small curvature amplitude, slow variation, and global null completeness (cross-track comparison with Track B: A02 and A02c):** Every FRW counterexample in this paper violates small curvature amplitude, active-scale ($D_{\max}^{1/2}$) slow variation, or both (and sits at or above the species cutoff $R/\Lambda_{\rm sp}^2 \gtrsim O(1)$). Dropping spatial homogeneity permits arbitrarily small curvature eigenvalues ($c > 0$ arbitrary) on extendible Cauchy charts in **both** opposite sign wedges:
   - for $\alpha < 0, \beta > 3\lvert\alpha\rvert/4$ (A02, `anec-wgh-full`, extendible Cauchy chart with analytical residual DEC and certified NEC); and
   - for $\alpha > 0, \beta < -3\alpha/2$ (**A02c**, `proof:anec-wgh-mirror`, receipts #374 plain / #376 paranoid, two-sided cosh lens certifying $\neg\mathcal P(\mathcal T_N, \mathcal A_{\rm gh}\wedge \mathcal A_{\rm small}(c))$ for every $c > 0$).
   However, both A02 and A02c drop homogeneity, are extendible and null-incomplete off axis, and fail slow variation (transverse relative derivative ratios of order $1$), while single-chart null completeness in Track B (R22) occurs only at large curvature. Those non-FRW constructions are analyzed separately in the companion Track B synthesis ([`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md)). Whether a globally null-complete solution can violate achronal ANEC while obeying **both** small curvature amplitude and slow covariant variation remains **open**.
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

*Construction.* Take the closed profile $a(s)$ of (34) from Table 5 constructed for the opposite pair $(-\alpha,-\beta)$ and form $g_s = ds^2 + a(s)^2\bigl(dw^2 + e^{-2w}(-d\tau^2 + dz^2)\bigr)$ on $\mathbb R^4$ (ordered $(\tau,s,w,z)$). By Lemma 1(4), $f_s = f_c$, $F_s = F_c > 0$ (certified pointwise in `Challenge.lean` `[Lean: 4D chart]`, with the quantitative uniform floor $F_s \ge 1/500$ `[Analytical]` from the Table 5 witness polynomials), $D_{ss} = \rho_c$, and $D(k,k) = N_c(k^s)^2 \ge 0$, with $D = \rho_c\,ds^2 - p_c a^2\gamma_{-1}$ conserved by $\rho_c' + 3H(\rho_c+p_c) = 0$. Setting $y = e^w$, $\eta(s) = \int_0^s dv/a(v)$, and $(x_{\rm M}, y_{\rm M}) = (y\cos\eta, y\sin\eta)$ gives $g_s = (a/y)^2(-d\tau^2 + dx_{\rm M}^2 + dy_{\rm M}^2 + dz^2)$ onto the Minkowski sector $\lvert\eta\rvert < L/2 < \pi/2$. The curve $\tau = \tan\eta(s)$, $w = -\log\cos\eta(s)$, $z = 0$ maps to the straight Minkowski null segment $x_{\rm M} = 1$, $y_{\rm M} = \tau$, $z = 0$, has affine parameter $d\ell = (a/y)^2 d\tau = a\,ds$ covering $\mathbb R$, is achronal, and yields the exact same negative integral (36). $\square$

**Energy conditions and global $\widetilde{\mathrm{AdS}}_3$ extension `[Analytical]`.** A timelike observer tangent to the $\mathrm{AdS}_3$ slice measures energy density $p_c$ and pressures $(\rho_c, -p_c, -p_c)$. Since $p_c \to -3\sigma_0^2(1-b_*) < 0$ at $\lvert s\rvert\to\infty$, residual WEC and DEC fail; however, residual SEC reduces to $N_c \ge 0$ and $\rho_c - p_c \ge 0$, both of which hold by §5.1 (so $D$ has global `1001`). The Poincaré chart has two distinct domain defects: causal diamonds can approach the missing timelike boundary $y = 0$, while on the totally geodesic slice $s = 0$ the null ray $\tau = y$, $z = 0$ reaches the Poincaré horizon $y = \infty$ in finite affine parameter $\propto \int^\infty y^{-2}\,dy$. Replacing the Poincaré fiber analytically by the universal cover $\widetilde{\mathrm{AdS}}_3$ (where the global metric is conformal to $-dT_g^2 + d\zeta_{\rm AdS}^2 + \sin^2\zeta_{\rm AdS}\,d\varphi^2 + \cos^2\zeta_{\rm AdS}\,d\eta^2$ and every segment along $\zeta_{\rm AdS}=0, T_g=\eta$ still realizes round distance $< L < \pi$) yields a smooth, geodesically complete (using the constant signed fiber norm $J_m$ and bounded $a^{-2}$), smoothly inextendible spacetime with unchanged local tensor signs and preserved achronality of the designated line, though it remains **non-globally-hyperbolic** (fixed-$s$ diamonds separated by more than $\pi$ still approach conformal infinity $\zeta_{\rm AdS} = \pi/2$).

---

## Appendix B. Unified Lean-vs-analytical provenance map, constituent digests, and external blockers

All formal results cited in this paper are archived under [`research/proofs/`](../proofs/README.md) with `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json`, and `SHA256SUMS` (see [`research/proofs.md`](../proofs.md) for isolated replay instructions). Every listed run used Lean `v4.35.0`, Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`, both implicit-variable options off, and reported only the standard axioms `propext`, `Classical.choice`, `Quot.sound`, with exit code `0` in both plain (`nanoda`, `lean-default`) and paranoid (`leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`) local comparator runs.

**Table B.1.** Verified Lean project provenance for Paper 1 (local comparator records, not independent third-party replays).

| Paper 1 result | Tier | Project & declaration | Receipts (plain / paranoid) | SHA-256 (`Challenge.lean` / `src/Main.lean`) |
| --- | --- | --- | --- | --- |
| **Thm 1** (A01) | `[Lean: 4D chart]` | [`anec-m2-iff`](../proofs/anec-m2-iff/) · `MasterConjecture.m2_iff` (conjuncts 1–3: full-plane NEC iff + unrestricted WEC counterexamples on $\alpha>0$, $\alpha=0\wedge\beta\ne 0$, and $\alpha<0\wedge(\beta<0\vee\beta>-6\alpha)$) | 67 / 71 | `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`<br>`1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6` |
| **Thm 2a(1)** (A08a) | `[Lean: 4D chart]` | [`anec-small-curvature`](../proofs/anec-small-curvature/) · `MasterConjecture.small_curvature_rung` (clauses 1–3) | 79 / 91 | `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`<br>`f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec` |
| **Thm 2a(2)** (A08a) | `[Lean: 4D chart]` | [`anec-effective-coupling`](../proofs/anec-effective-coupling/) · `MasterConjecture.effective_coupling_rung` (clauses 1–5: flat $\beta\ge 0$ rigidity + clause 5 $\alpha=0$ all-metric $\mathcal A_F$ rigidity) | 57 / 58, 60 | `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`<br>`c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc` |
| **Thm 2b(1) & Thm 3** (A09b) | `[Lean: scalar ODE]` | [`anec-frw-rigidity-kernels`](../proofs/anec-frw-rigidity-kernels/) · `FRWRigid.frw_rigidity_kernels` | 150 / 152 | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`<br>`163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |
| **Thm 4** (A07d) | `[Lean: scalar ODE]` | [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/) · `ClosedRigid.closed_rigid` | 146 / 148 | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495`<br>`42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
| **Thm 4** (A07j) | `[Lean: scalar ODE]` | [`anec-m2-gh-7`](../proofs/anec-m2-gh-7/) · `ClosedRigid2.closed_rigid2` | 160 / 167 | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8`<br>`d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` |
| **Thm 5(1)** ($[10,28]$, A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-wide`](../proofs/anec-effective-coupling-wide/) · `MasterConjecture.effective_coupling_wide` (pointwise $\mathcal A_F \wedge f>0$; uniform floor $F\ge 1/500$ `[Analytical]`) | 120 / 121 | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b`<br>`8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` |
| **Thm 5(1) & Prop. A.1** ($[7,10]$, A03f) | `[Lean: 4D chart]` | [`anec-effective-coupling-wide2`](../proofs/anec-effective-coupling-wide2/) · `MasterConjecture.effective_coupling_wide2` (1–3 closed, 4–5 static; pointwise $\mathcal A_F \wedge f>0$; floor $F\ge 1/500$ `[Analytical]`) | 155 / 161 | `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11`<br>`4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86` |
| **Prop. A.1** ($[10,28]$, A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-static-wide`](../proofs/anec-effective-coupling-static-wide/) · `MasterConjecture.effective_coupling_static_wide` (pointwise $\mathcal A_F \wedge f>0$; floor $F\ge 1/500$ `[Analytical]`) | 123 / 128 | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71`<br>`b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` |
| **Thm 6** (A04) | `[Lean: 4D chart]` | [`anec-m2gh-u3-all`](../proofs/anec-m2gh-u3-all/) · `MasterConjecture.m2gh_open_neg_all` | 141 / 142 | `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`<br>`ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` |
| *Cross-track ref.* (**A02c**, Track B) | `[Lean: 4D chart]` | [`anec-wgh-mirror`](../proofs/anec-wgh-mirror/) · `MasterConjecture.wgh_mirror` (non-FRW $\alpha>0,\beta<-3\alpha/2$, $\mathcal A_{\rm small}\wedge\mathcal A_{\rm gh}$) | 374 / 376 | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5`<br>`b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

*(Notes: `anec-effective-coupling-wide2` is split across 27 lemma modules; its accepted split submission corresponds to receipts 155/161 above, distinct from an earlier failed attempt #177. Track B's opposite-wedge Cauchy-chart witness A02, `anec-wgh-full` for $\alpha<0,\varrho>3/4$ under $\mathcal A_{\rm small}\wedge\mathcal A_{\rm gh}$, is audited in the companion Track B manuscript [`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md).)*

**Table B.2.** Current constituent draft digests and role mapping (all six constituent files are preserved untouched at their current on-disk SHA-256 prefixes).

| Constituent ID & file | Current SHA-256 prefix | Role in this v3 consolidated manuscript |
| --- | --- | --- |
| A01 · [`anomaly-classification.md`](anomaly-classification.md) (v4) | `b2d70111` | §2 master signed reduction; §3 Theorem 1 & diagnostics |
| A08a · [`flat-frw-rigidity.md`](flat-frw-rigidity.md) (v3) | `6115e189` | §4.1 Theorem 2a, overlap, A08a.6 bounded expansion, A08a.7–10 bracket/non-power bounce/mixtures |
| A09b · [`frw-classification.md`](frw-classification.md) (v3) | `e26a754d` | §§1, 4.1–4.2 (Theorems 2b & 3), §5.1 Eq. (39) & $C_\star\Xi(0)$ bounds, §6 synthesis |
| A07d · [`closed-frw-rigidity.md`](closed-frw-rigidity.md) (v3) | `6d64882e` | §4.3 Theorem 4 (joined with A07j & A07j.3) |
| A03 · [`positive-coupling.md`](positive-coupling.md) | `1a361122` | §5.1 Theorem 5 (closed bounces $[10,28]$, joined with A03f $[7,10]$ & A03i $\ge 28$); Appendix A |
| A04 · [`open-vacuum-bounce.md`](open-vacuum-bounce.md) | `2961811d` | §5.2 Theorem 6 (segregated unphysical $\beta<0$ quadrant) |

**Open external blockers (R1, R8, S11a).** Three external verification gates remain explicitly open before any submission:

1. **Independent clean replay (R1 / S12b):** As documented in [`research/proofs.md`](../proofs.md), historical comparator logs emitted a stale-manifest warning because `lake-manifest.json` records `inputRev = "v4.35.0"` while `lakefile.toml` pins the full Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (matching the manifest's resolved `rev`). Public backfilled snapshots are **not** independent clean replays and do not authenticate pre-export chronology. Clean independent replay of all ten Paper 1 Lean projects on the pinned toolchain without updating manifests—plus preservation of raw replay logs—remains required. Furthermore, every claim tagged `[Computer-assisted / Analytical]` (including A03i's two-party 2D Bernstein positivity/DEC enclosures and height/homothety bridge) or `[Analytical]` (including all tensor reductions for scalar-ODE roots, global $\mathbb R\times S^3$ / $\widetilde{\mathrm{AdS}}_3$ / $\mathbb H^3$ completeness and inextendibility proofs, the uniform floor $F\ge 1/500$ and Bernstein DEC/scale/radiation-tolerance/Casimir calculations, the closed-cosh WEC+DEC cover, Eq. (39), A07j.3, and A08a.6–10) lies outside the Lean kernel certificates.
2. **Human specialist review (R8 / S12c):** All reviews to date are agent reviews, not peer review. **Independent human specialist review in quantum field theory on curved spacetime**—covering the physical scheme normalization, radiation-transfer/state caveats, and analytical proofs—is required before external submission.
3. **Paywalled 1979–84 primary equations (S11a / S11a.1 & S11b.1):** Full primary text and equations remain unobtained behind publisher paywalls for Brown–Cassidy [8], Fischetti–Hartle–Hu [14], Starobinsky 1980 [13] (Starobinsky 1981 [15] was checked directly), and Anderson I–II [17, 18] (only Anderson's 1983 erratum [19] p. 2695 was visually confirmed, qualifying solely their (3.3) and time-symmetric bounce). Similarly, Parker–Simon's journal publication [28] has not been compared against the preprint (3.12)/(3.14) radiation sign (which is not relied upon here). Accessible copies of those primary papers must be inspected before drawing any historical equation-overlap conclusions.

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
