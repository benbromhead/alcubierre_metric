# Rigidity and Violation of Achronal Null Energy in Friedmann and Warped-Product Cosmologies with a Local Conformal-Anomaly Stress

**Abstract.** We classify rigidity versus violation of the achronal averaged null energy condition (ANEC) on Friedmann–Robertson–Walker (FRW) and warped-product spacetimes obeying the four-dimensional unreduced local conformal-anomaly equation $G = D + T^Q[\alpha,\beta;g]$, where $T^Q = -(\alpha/6)H^{(1)} - \beta H^{(3)}$ and $D = G - T^Q$ is a conserved **residual tensor** satisfying pointwise null energy ($D_{ll}\ge0$). All geometries are unified by a single signed warped-product reduction with curvature invariants $(X,Y,U)$, scalar coupling $f = 1 - \alpha R/3$, and effective null-Ricci coupling $F = f - 2\varepsilon\beta X$, for which $D_{ll} = F R_{ll} - \nabla^2 f(l,l)$. Without extra admissibility restrictions, universal achronal ANEC holds **if and only if** $\alpha = \beta = 0$ (Theorem 1), but every witness in that unrestricted cover is strong-curvature and drives $F < 0$ somewhere. Adding curvature, coupling, or boundary control reverses the outcome on FRW spacetimes: (i) for **every** $k,\beta\in\mathbb R$ and tachyonic $\alpha > 0$, global scale factors on $\mathbb R$ satisfy geometric null convergence $Y \le 0$ if $F > 0$ and $D_{ll}\ge0$ are required only at times with $Y > 0$ (Theorem 2); (ii) on complete flat FRW charts for **either** sign of $\alpha$ (including the non-tachyonic Starobinsky sign $\alpha < 0$), one two-sided complete null geodesic forces Minkowski space under either $|\alpha R|,|\beta\lambda_{\rm Ric}|\le 9/11$ or $(F>0,\beta\ge0)$, with the second test subsuming the first for $\beta\ge0$, while a separate flat monotone kernel requires **global** residual NEC and $\beta+9\alpha\le0$ (Theorem 3); and (iii) on closed FRW conformal strips of duration $\le\pi$, a two-end quartic calibration forces closed de Sitter space for $\alpha\le0$ and $(2\beta+4\alpha)\Xi < 3$ (Theorem 4). Across the rigidity boundary, we pair these obstructions with two counterexample families: closed FRW bounces with physical Euler sign $\beta > 0$, $\alpha < 0$, $10\le\beta/|\alpha|\le 28$, residual WEC (and analytically DEC), and $f > F \ge 1/500 > 0$ that nonetheless have finite negative achronal ANEC and must cross Theorem 4's calibration by $\sup(2\beta+4\alpha)\Xi \ge 3 + 3|\alpha|\,|\mathcal I|/L > 3$ and $C_\star\Xi(0) > 27/5$ while failing small-amplitude/slow-variation bounds ($A_{\rm amp}>1.8$, $D_1>0.24$, $D_2>0.15$) (Theorem 5); and, segregated in the unphysical $\beta < 0$ quadrant, global fourth-order open FRW vacuum-plus-$\Lambda$ bounces with sign-changing couplings ($f(0)=-1$, $F(0)=-1-2r$) (Theorem 6). This manuscript consolidates six constituent drafts (A01, A03, A04, A07d, A08a, A09b) with explicit per-theorem verification tiers (`[Lean: 4D chart]`, `[Lean: scalar ODE]`, `[Analytical]`). It is a conditional mathematical classification of a prescribed unreduced local curvature law—not a quantum-state construction, not an analysis of Alcubierre warp metrics, and not a substitute for independent replay or human specialist review.

---

## 1. Introduction, local model, and unified phase diagram

In self-consistent semiclassical gravity, the stress tensor whose null average is tested must source the very geometry that determines the null geodesic and its causal structure. Graham and Olum [1, Condition 1] proposed the **achronal averaged null energy condition (ANEC)** as a self-consistent principle in the physical regime of semiclassical gravity, building on perturbative backreaction studies by Flanagan and Wald [2] (see also Kontou and Olum [3] for first-order curved-spacetime proofs and Kontou and Sanders [4] for a broader review of energy conditions in general relativity and QFT). In Friedmann cosmology, Burwig and Easson [5, 6] proved an unconditional kinematic obstruction for the *total* Einstein tensor: nonstatic geodesically complete flat ($k=0$) and open ($k=-1$) FRW spacetimes cannot obey affine ANEC, leaving the closed ($k=+1$) branch uniquely compatible with total affine ANEC (extended to Bianchi I by Zhang and Zhou [7]).

Here we ask a sharper dynamical question for a prescribed four-dimensional local conformal-anomaly stress $T^Q[\alpha,\beta;g]$: **when does imposing the pointwise null energy condition only on the residual tensor $D = G - T^Q$ force total geometric null convergence or achronal ANEC, and where do counterexamples survive?** Because $T^Q$ contains fourth-order metric derivatives, the residual null projection differentiates one curvature factor ($f = 1 - \alpha R/3$) while multiplying the null Ricci tensor by another ($F = f - 2\varepsilon\beta X$). That mismatch ($f \ne F$ whenever $\beta X \ne 0$) governs the entire phase diagram of rigidity versus violation.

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

Here $S = G$ is the **total** gravitational source and $D = G - T^Q$ is the **residual tensor** (named `Scl` in the formal Lean files; no underlying matter Lagrangian, equation of state, or quantum state realization is assumed beyond smoothness, symmetry, and covariant conservation $\nabla^a D_{ab} = 0$). Equation (1) is studied as an exact, unreduced fourth-order tensor law; no perturbative reduction of order is applied.

Tracing (1) in four dimensions gives $\operatorname{tr} H^{(1)} = -6\Box R$ and $\operatorname{tr} H^{(3)} = \tfrac13 R^2 - R_{ab}R^{ab}$. On conformally flat spacetimes (vanishing Weyl tensor), the Euler density is $E_4 = R_{abcd}R^{abcd} - 4R_{ab}R^{ab} + R^2 = \tfrac23 R^2 - 2R_{ab}R^{ab}$, so

$$
\operatorname{tr}_g T^Q = \alpha\Box R - \tfrac{\beta}{2} E_4.
\tag{2}
$$

Two physical sign distinctions organize the $(\alpha,\beta)$ plane:

1. **Unitary Euler sign ($\beta > 0$ vs. $\beta < 0$).** For free conformal matter—and more generally for four-dimensional unitary parity-preserving CFTs obeying the conformal collider bound $a_4/c_4 \ge 1/3$ [9, 10]—the Euler anomaly coefficient is strictly positive ($\beta > 0$, see §6.1). A finite local $R^2$ counterterm shifts $\alpha$ by an arbitrary $\Delta\alpha\in\mathbb R$ but cannot change $\beta$ [11, 12]. Accordingly, we segregate the physical half-plane $\beta > 0$ from the unphysical mathematical branch $\beta < 0$ (where Theorem 6 and Appendix A live).
2. **Scalaron mass-squared sign ($\alpha < 0$ vs. $\alpha > 0$).** At $\beta = 0$, the field equation $D = G + (\alpha/6)H^{(1)}$ comes from the Jordan-frame metric Lagrangian $f_{\rm act}(R) = R - (\alpha/6)R^2$, whose trace is $\operatorname{tr} D = -R - \alpha\Box R = \alpha(\ddot R + 3H\dot R - \alpha^{-1}R)$ in FRW. The scalaron mass-squared is therefore $M^2 = -1/\alpha$. Thus **$\alpha < 0$ is the non-tachyonic Starobinsky sign** ($f_{\rm act}''(R) = -\alpha/3 > 0$, $M^2 > 0$ [13]), where curvature oscillates stably and global closed bounces (Theorem 5) can exist unless obstructed by a calibration (Theorem 4); conversely, **$\alpha > 0$ is the tachyonic-scalaron sign** ($M^2 < 0$, realized at $\Delta\alpha=0$ by a single real conformal scalar), explaining physically why positive curvature excursions drive finite-time runaways on $\mathbb R$ in Theorem 2.

### 1.2. Chart predicates and canonical notation

In the chart theorems (Theorems 1, 3, 5, 6, and Appendix A), a *spacetime* is a smooth Lorentzian metric $g$ on $\mathbb R^4$ with $g^{00} < 0$ and time orientation $dx^0 > 0$, conformally flat via **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive factor $\Omega$ satisfying $g = \Omega^2\phi^*m$ (where $m = \operatorname{diag}(-1,1,1,1)$; $\phi$ need not be surjective). The residual stress laws are:

- $\mathcal T_N(\alpha,\beta)$: residual pointwise NEC, $D(v,v)\ge0$ for all null $v$;
- $\mathcal T_W(\alpha,\beta)$: residual pointwise WEC, $D(v,v)\ge0$ for all causal $v$;
- $\mathcal T_\Lambda(\alpha,\beta)$: vacuum plus nonnegative cosmological constant, $D = -\Lambda g$ with $\Lambda \ge 0$ (which implies $\mathcal T_W$).

The admissibility predicates on $(g,S)$ are:

- $\mathcal A_{\rm true}$: no extra restriction;
- $\mathcal A_{\rm gh}$: Cauchy coordinate time (every future causal curve with $t$ bounded above has a future endpoint, and bounded below has a past endpoint);
- $\mathcal A_{\rm small}(c)$: at every point, $|\alpha R|\le c$ and $|\beta\lambda_{\rm Ric}|\le c$ for every real eigenvalue $\lambda_{\rm Ric}$ of the mixed Ricci operator $R^a{}_b$;
- $\mathcal A_F$: at every point there exist $\mu, d\in\mathbb R$ and a covector $\omega$ (of arbitrary causal type) such that $P = \mu g + d\,\omega\otimes\omega$ and $F = f - 4\beta\mu > 0$; and $\mathcal A_+ := \mathcal A_F \wedge (\forall x,\, f(x)>0)$.

A **null line** is a complete affinely parametrized geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere-zero null tangent $k = d\Gamma/d\lambda$ whose image is achronal (no two points can be joined by an absolutely continuous curve on a compact interval with $dx^0/ds > 0$ and $g(c',c')<0$ a.e.). Write $\mathcal P(\mathcal T,\mathcal A)$ (denoted `MC` in Lean) for the assertion that for every chart solution $(g,S)$ obeying $\mathcal T$ and $\mathcal A$ and every null line $\Gamma$,

$$
S(k,k) \in L^1(\mathbb R,d\lambda) \quad\Longrightarrow\quad \mathcal I(S,\Gamma) := \int_{\mathbb R} S(k,k)\,d\lambda \ge 0.
\tag{3}
$$

To eliminate symbol collisions across the six constituent drafts, Table 1 fixes one canonical notation throughout this paper.

**Table 1.** Canonical notation and mapping to constituent drafts.

| Canonical symbol | Meaning | Constituent symbols mapped |
| --- | --- | --- |
| $G, T^Q, D$ | Einstein tensor, local anomaly tensor (1), conserved residual tensor $G - T^Q$ | $S_{\rm res}$ (A01), $S_{\rm cl}$ (A03, A04, A08a), $D$ (A09b) |
| $\alpha,\beta;\;(\tilde\alpha,\tilde\beta)$ | Anomaly coefficients (length$^2$); signed pair $(\varepsilon\alpha,\varepsilon\beta)$ in §2 | $(A,B)$ in A01 |
| $\varepsilon \in \{+1,-1\},\; k\in\mathbb R$ | Base sign ($+1$ cosmological FRW, $-1$ static wall) and slice curvature parameter | $(\varepsilon, j)$ in A01; $k$ in A09b |
| $r, a(r), H$ | Base coordinate ($t$ FRW, $s$ static), warp/scale factor $a>0$, rate $a'/a$ | $w$ (A01), $b$ (A03 §6) |
| $X, Y, U$ | $H^2 + k/a^2$, $H' - k/a^2$, $Y + 2X$ (with $R = 6\varepsilon U$, $R_{ll} = -2Y(l^r)^2$) | $F$ for $U$ (A01); $W$ for $U$ (A03) |
| $f, F$ | $1 - \alpha R/3 = 1 - 2\tilde\alpha U$ and effective null-Ricci coupling $f - 2\tilde\beta X$ | $f_R, J$ (A01); $F_{\rm eff}$ (A04) |
| $\Pi, p, N$ | Normal residual $D_{rr}$ ($\rho$ in FRW), FRW pressure $p$, null sum $D_{ll}/(l^r)^2$ | $\rho, P$ (A04) |
| $P_0, r_Y, E, v_s$ | Theorem 2 blowup variables: $a^4 Y$, $(\dot Y + 4HY)/a$, $X + Y/2$, $Ha$ | $r, w$ (A09b §2) |
| $W_{\rm fl}, Z, \Omega_{\rm fl}, Q_{\rm fl}$ | Theorem 3 flat cubic-corrected expansion, Riccati variable, and Part II monotone pair | $W, Z$ (A08a); $\Omega, Q$ (A09b §2) |
| $\eta, (\eta_-,\eta_+), v, u, T_\eta$ | Theorem 4 closed conformal time/strip $\subseteq(-\pi/2,\pi/2)$, $v=1/a$, $u=v'$, $\tan\eta$ | $(p,q), T$ (A07d, A09b §4) |
| $W_{\rm cl}, C_\star, \Xi, B, B_s, Q_s$ | Theorem 4 calibration defect $u+vT_\eta$, $2\beta+4\alpha$, $\Xi$, boundary functionals & bracket | $W, C, B$ (A07d, A09b §4) |
| $\sigma_0, q(x), u_*, b_*$ | Theorem 5 (A03) bounce rate, denominator polynomial in $x=\tanh^2(\sigma_0 t)$, $(|\alpha|\sigma_0^2, \beta\sigma_0^2)$ | $c, u, B$ (A03) |
| $A_{\rm amp}, D_1, D_2$ | Joint amplitude $\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ and derivative ratios $|\alpha|^{j/2}\|\partial_t^j Y\|_\infty/\|Y\|_\infty$ | $A, D_j$ (A09b reviews) |
| $\sigma, r, \tau_s, L_{\rm ode}, \mathcal F_{\rm ode}, V_{\rm ode}$ | Theorem 6 (A04) scale $\sqrt{-\alpha}$, ratio $\beta/\alpha>0$, $t/\sigma$, constraint, ODE RHS, Lyapunov | $s, L, F, V$ (A04) |

### 1.3. Unified phase diagram and verification tiers

Every main result carries an explicit verification-tier tag distinguishing formal Lean scope from analytical arguments: **`[Lean: 4D chart]`** (full metric-to-tensor-to-geodesic chart theorem checked locally by `lake comparator`), **`[Lean: scalar ODE]`** (reduced scalar differential-inequality kernel checked locally by `lake comparator`), and **`[Analytical]`** (hand/exact-rational mathematical proof outside the Lean roots). Table 2 summarizes the complete FRW and warped-product phase diagram.

**Table 2.** Master phase diagram of rigidity versus achronal-ANEC violation in the local model (1).

| Result | $(\alpha,\beta)$ regime | Geometry, domain & completeness | Residual & admissibility | Conclusion | Verification tier |
| --- | --- | --- | --- | --- | --- |
| **Thm 1** (A01) | All $(\alpha,\beta)\in\mathbb R^2$ | Conformally flat $\mathbb R^4$ charts (flat/hemisphere/AdS; static non-GH) | $\mathcal T_N$, $\mathcal A_{\rm true}$ (unrestricted) | $\mathcal P(\mathcal T_N,\mathcal A_{\rm true}) \iff \alpha=\beta=0$; every strict witness has $F<0$ somewhere and strong curvature | `[Lean: 4D chart]` (`anec-m2-iff`); scales/extensions `[Analytical]` |
| **Thm 2** (A09b I) | $\alpha > 0$ *(tachyonic)*, any $\beta\in\mathbb R$ | Global FRW$_k$ on $t\in\mathbb R$, any $k\in\mathbb R$ | Conditional on $\{Y>0\}$: $F>0$ and $N\ge0$ | $Y\le0$ everywhere; corollaries: $k<0$ impossible, $k=0$ static (with complete null geodesic), $k=1$ closed dS (with full-$S^3$ null line) | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` I); corollaries `[Analytical]` |
| **Thm 3a** (A08a) | Any $\alpha\in\mathbb R$ *(incl. $\alpha<0$)*, any $\beta$ (test 1) or $\beta\ge0$ (test 2) | Smooth flat FRW on $\mathbb R\times\mathbb R^3$, one two-sided complete null geodesic | Global $N\ge0$; $\mathcal A_{\rm small}(c\le 9/11)$ or $\mathcal A_F$ ($\beta\ge0$) | $\dot a\equiv 0$ (Minkowski), $\mathcal I = 0$; test 2 subsumes test 1 for $\beta\ge0$ ($F\ge 1-c$); analytic refinements to $144/73$ | `[Lean: 4D chart]` (`anec-small-curvature`, `anec-effective-coupling`); overlap/refinements `[Analytical]` |
| **Thm 3b** (A09b II) | $\beta + 9\alpha \le 0$ | Flat FRW jets on $\mathbb R$ | **Global** $N_0 \ge 0$, no $F$ assumption | $\Omega_{\rm fl}$ nonincreasing; $\Omega_{\rm fl}\equiv\text{const} \implies H\equiv 0$ | `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels` II) |
| **Thm 4** (A07d / A07j) | $\alpha \le 0$ *(Starobinsky)*, any $\beta$ (automatic for $\beta\le -2\alpha$) | Closed FRW strip $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$ | Global $N\ge0$, $C_\star\Xi<3$ (or $Q_s>0$), $\lim_{\eta_\pm} B = 0$ | $v = h\cos\eta$ (closed dS); if $v\to0$ at an interior end then $v\equiv0$; regular-end corollary $\Xi\le 6\sup X$ | `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`); geometry/corollary `[Analytical]` |
| **Thm 5** (A03 + A09b §4) | $\alpha < 0$, $10|\alpha|\le\beta\le 28|\alpha|$ *(physical $\beta>0$)* | Closed FRW open hemisphere (full $\mathbb R\times S^3$ complete, GH, $C^0$-inext.) | $\mathcal T_W$ (analytic DEC), $f > F \ge 1/500 > 0$ | $\mathcal I < 0$ on complete achronal null line; crosses Thm 4 by $\sup C_\star\Xi \ge 3 + 3|\alpha|\,|\mathcal I|/L$ and $C_\star\Xi(0)>27/5$; nonperturbative ($A_{\rm amp}>1.8$) | `[Lean: 4D chart]` (`anec-effective-coupling-wide`); DEC/crossing/scales/extension `[Analytical]` |
| **Thm 6** (A04) | $\alpha < 0$, $\beta < 0$ *(unphysical $\beta<0$)* | Open FRW horospheric $\mathbb H^3$ chart (complete, GH, $C^0$-inext.) | $\mathcal T_\Lambda$ ($D = -\Lambda g$, $\Lambda = -3\beta/\alpha^2$), $\mathcal A_{\rm gh}$ | Global 4th-order ODE bounce, $\mathcal I < 0$; nonperturbative, sign-changing $f(0)=-1$, $F(0)=-1-2r$ | `[Lean: 4D chart]` (`anec-m2gh-u3-all`); completeness/inext./A15 `[Analytical]` |
| **App. A** (A03 mirror) | $\alpha > 0$, $10\alpha\le -\beta\le 28\alpha$ *(unphysical $\beta<0$)* | Static $\mathrm{AdS}_3$-sliced Poincaré chart (non-GH; $\widetilde{\mathrm{AdS}}_3$ complete) | $\mathcal T_N$ (fails WEC; analytic SEC), $f > F \ge 1/500$ | $\mathcal I < 0$ via sign-flip transfer of Thm 5 | `[Lean: 4D chart]` (`anec-effective-coupling-static-wide`); extension/SEC `[Analytical]` |

### 1.4. Relation to external literature

Our results sit at the intersection of four established literatures, whose boundaries we keep explicit:

1. **Trace-anomaly cosmology and higher-derivative bounces.** Conformal-anomaly backreaction in FRW spacetimes originates in Brown and Cassidy [8], Fischetti, Hartle, and Hu [14], Starobinsky [13, 15], Mamaev and Mostepanenko [16], Anderson [17, 18], and Azuma and Wada [19], and continues in Hawking, Hertog, and Reall [12], Carlson et al. [20], Cesar e Silva, Bertini, and Shapiro [21, 22, 23], and Gao, Anderson, and Link [24]. Historical 1979–84 backreaction papers [13, 14, 17, 18] found nonsingular isotropic models and bounces for particular parameter/radiation regimes; Theorems 2–4 explain which regimes are unconditionally obstructed under global residual NEC, while Theorems 5–6 construct exact unreduced counterexamples outside perturbative order reduction. Crucially, Simon [25] and Parker and Simon [26] showed that perturbative reduction of order restricts to solutions expandable in $\hbar$ and eliminates high-curvature nonperturbative branches; we intentionally retain the full fourth-order law (1) without order reduction, and note that our counterexamples (Theorems 1, 5, 6) do not survive a slow-variation or perturbative-EFT test.
2. **Energy conditions in modified/$f(R)$ gravity and semiclassical ANEC.** Urban and Olum [27] exhibited anomalous ANEC violations on prescribed conformally flat backgrounds; Flanagan and Wald [2] and Kontou and Olum [3] studied perturbative/QEI-based ANEC. In metric $f(R)$ gravity ($\beta=0$), Santos et al. [28] analyze Jordan-frame energy conditions with separate derivative inequalities, while Capozziello, Lobo, and Mimoso [29, 30] emphasize the conceptual separation between matter/residual energy conditions and effective geometric focusing—precisely the distinction between $D_{ll}\ge0$ and $Y\le0$ quantified here. Unlike pure $f(R)$ gravity, turning on $\beta H^{(3)}$ decouples $F$ from $f$ in $D_{ll} = F R_{ll} - \nabla^2 f(l,l)$, breaking the Barceló–Visser [31] single-factor integration by parts.
3. **Lorentzian splitting, weighted focusing, and de Sitter uniqueness.** Galloway [32] proved the classical null splitting theorem under null completeness and geometric null convergence; Fewster and Galloway [33] and Fewster and Kontou [34] extended focusing to averaged/QEI bounds on the *total* Ricci tensor. For $\beta = 0$, the modified expansion $Z = 2\theta + (\log f)'$ appears in Jacobson, Kang, and Myers [35] for horizon entropy, and connects to Bakry–Émery weighted splitting theorems by Case [36], Galloway and Woolgar [37], and Woolgar and Wylie [38] (with a subtle weighted-completeness caveat resolved directly in §4.2). On closed spheres, Gao and Wald [39] (using null genericity, which de Sitter fails), Leblond, Marolf, and Myers [40] (conformal height vs. $\pi$), Galloway and Solis [41] (identifying an *open subset* of de Sitter containing a Cauchy surface under vacuum/restricted matter), and Folkestad and Hernández-Cuenca [42] (bounded $C^2$ conformal rescaling under geometric null convergence) provide the classical benchmarks against which Theorem 4's residual calibration is contrasted.
4. **Domain-wall/cosmology duality and holographic $c$-theorems.** Skenderis and Townsend [43] paired cosmologies with domain walls by reversing the normal signature and scalar potential; Grisa and Pujolàs [11] and Pujolàs [44] studied anomaly-dressed AdS-sliced walls; Nakayama [45] derived a monotone $c$-function on flat static warps after setting the $\Box R$ anomaly coefficient to zero. Our §2 generalizes that pairing to both anomaly coefficients simultaneously while retaining the fourth-order $H^{(1)}$ sector.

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
   *In any pointwise rank-$\le1$ decomposition $P = \mu g + d\,\omega\otimes\omega$, the scalar $\mu = \tfrac12\varepsilon X$ is unique by rank. Hence $f = 1 - \alpha R/3 = 1 - 2\tilde\alpha U$ and $F = f - 4\beta\mu = 1 - 2\tilde\alpha U - 2\tilde\beta X$.*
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

*Proof.* Using fiber indices $i,j,m$, the only nonzero Christoffel symbols beyond $\bar\Gamma^i_{jm}(\gamma_{\varepsilon k})$ are $\Gamma^r_{ij} = \varepsilon H g_{ij}$ and $\Gamma^i_{rj} = H\delta^i_j$. Substituting into the curvature formula with $\bar R^i{}_{jmn} = \varepsilon k(\delta^i_m\gamma_{jn} - \delta^i_n\gamma_{jm})$ yields $R_{rr} = -3(X+Y)$, $R_{ij} = \varepsilon(3X+Y)g_{ij}$, $R_{ri} = 0$, and $R = 6\varepsilon U$, giving the mixed eigenvalues and (6). Uniqueness of $\mu = \tfrac12\varepsilon X$ follows because the difference of two tensors of rank at most one cannot equal a nonzero multiple of the rank-four metric $g$.

For null $l$, $g_{ij}l^i l^j = \varepsilon(l^r)^2$, so $R_{ll} = [-3(X+Y) + (3X+Y)](l^r)^2 = -2Y(l^r)^2$. In $H^{(3)}_{ll}$, all metric multiples drop out, leaving $\varepsilon[(3X+Y)^2 - 9(X+Y)^2 + 8UY](l^r)^2 = 4\varepsilon XY(l^r)^2 = -2\varepsilon X R_{ll}$. For any function $\psi(r)$, the Hessian has blocks $\psi''$ and $-\varepsilon H\psi' g_{ij}$ (with $\Box\psi = -\varepsilon(\psi'' + 3H\psi')$), so $(\nabla^2\psi)(l,l) = (\psi'' - H\psi')(l^r)^2$. Combining these in $D = G + (\alpha/6)H^{(1)} + \beta H^{(3)}$ gives (7)–(8) (using $U'' - HU' = Y'' + 3HY' + 4Y(H' - H^2)$). For the $rr$-component, $R_{cd}R^{cd} = 9(X+Y)^2 + 3(3X+Y)^2$ yields $2(\nabla_r\nabla_r R - g_{rr}\Box R) = -6H R' = -36\varepsilon H U'$ and $\tfrac12 g_{rr}R^2 - 2R R_{rr} = 18\varepsilon Y U$, so $H^{(1)}_{rr} = 18\varepsilon YU - 36\varepsilon H U'$ and $H^{(3)}_{rr} = -3\varepsilon X^2$; multiplying by $\alpha/6$ and $\beta$ establishes (9). Conservation $\nabla^a D_{ai} = 0$ holds by slice isotropy; for the base component, $\nabla^a D_{ar} = -\varepsilon(\Pi' + 3HN)$, where the $\tilde\beta$-terms cancel via $X' = 2HY$ and the $\tilde\alpha$-coefficient reduces to $3U(Y' + 4HY - U') = 0$. Part 4 is immediate from invariance of $(\tilde\alpha,\tilde\beta)$. $\square$

### 2.1. Conformal representations and affine null lines

On any metric (4) with $a(r) \ge a_* > 0$, define conformal base parameter and affine parameter by

$$
\vartheta(r) = \int_0^r \frac{ds}{a(s)}, \qquad \lambda(r) = \int_0^r a(s)\,ds, \qquad d\lambda = a(r)\,dr = a^2\,d\vartheta.
\tag{10}
$$

Because $a \ge a_* > 0$, $\lambda:\mathbb R\to\mathbb R$ is a global diffeomorphism. Every unit-speed fiber geodesic $q(\vartheta)$ of squared speed $\varepsilon$ lifts to a complete affine null geodesic $\Gamma(\lambda)$ with $dr/d\lambda = 1/a$, $d\vartheta/d\lambda = 1/a^2$, and total affine integral

$$
\mathcal I(G,\Gamma) = -2\int_{\mathbb R} \frac{Y(r)}{a(r)^2}\,d\lambda = -2\int_{\mathbb R} \frac{Y(r)}{a(r)}\,dr = -2\int_{\vartheta_-}^{\vartheta_+} Y\,d\vartheta.
\tag{11}
$$

Table 3 collects the five explicit global chart conformal maps $g = \Omega^2\phi^*m$ and distinguished null lines used across Theorems 1, 3, 5, 6, and Appendix A.

**Table 3.** Conformal maps $g = \Omega^2\phi^*m$ and complete achronal null lines on $\mathbb R^4$.

| Geometry $(\varepsilon, k)$ | Slice metric $\gamma_{\varepsilon k}$ | Conformal map $\phi$ and factor $\Omega$ | Distinguished null line $\Gamma(\lambda)$ | Conformal image $\phi(\Gamma)$ |
| --- | --- | --- | --- | --- |
| Flat FRW $(+1, 0)$ | $dx^2+dy^2+dz^2$ | $(\vartheta(t),x,y,z)$, $\Omega=a$ | $(t,\vartheta,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Static plane $(-1, 0)$ | $-dt^2+dy^2+dz^2$ | $(t,\vartheta(s),y,z)$, $\Omega=a$ | $(\vartheta,s,0,0)$ | $(\vartheta,\vartheta,0,0)$ |
| Closed FRW hemisphere $(+1, +1)$ ($|\vartheta|<\pi/2$) | $dU\cdot dU$ on $U_4>0\subset S^3$ | $D_0^{-1}(\sin\vartheta,U_1,U_2,U_3)$, $\Omega=aD_0$, $D_0=\cos\vartheta+U_4$ | Great circle $U=(-\sin\vartheta,0,0,\cos\vartheta)$ | $\tfrac12(\tan\vartheta,-\tan\vartheta,0,0)$ |
| Static $\mathrm{AdS}_3$ Poincaré $(-1, +1)$ ($|\vartheta|<\pi/2$) | $dy^2+e^{-2y}(-dt^2+dz^2)$ | $(t,e^y\cos\vartheta,e^y\sin\vartheta,z)$, $\Omega=ae^{-y}$ | $(\tan\vartheta,s,-\log\cos\vartheta,0)$ | $(\tan\vartheta,1,\tan\vartheta,0)$ |
| Open FRW horospheric $(+1, -1)$ | $dx^2+e^{2x}(dy^2+dz^2)$ | $(w\sinh\vartheta,w\cosh\vartheta,y,z)$, $w=e^{-x}$, $\Omega=a/w$ | $(t,\vartheta,0,0)$ | $(\sinh\vartheta,\cosh\vartheta,0,0)$ (or $\vartheta-x=0$ directly) |

In the first four rows, $\phi$ preserves time orientation and maps $\Gamma$ onto a straight Minkowski null line; any absolutely continuous future timelike competitor maps to a curve with $T' > |\mathbf X'|$ a.e., ruling out endpoints on $\Gamma$. In the fifth row (horospheric $\mathbb H^3$), any future timelike curve satisfies $dx/dv < (dt/dv)/a$ a.e., so $\vartheta(t)-x$ strictly increases, proving achronality directly.

---

## 3. Unrestricted baseline classification (A01)

Before imposing curvature bounds or positive effective coupling, we establish the unrestricted baseline for the entire $(\alpha,\beta)$ plane.

**Theorem 1 (coefficient-plane classification) `[Lean: 4D chart]` (`anec-m2-iff`).** *For all $\alpha,\beta\in\mathbb R$,*

$$
\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_{\rm true}\bigr)
\quad\Longleftrightarrow\quad
\alpha = 0 \ \text{and}\ \beta = 0.
\tag{12}
$$

*At every $(\alpha,\beta)\ne(0,0)$ there exists a chart witness from Table 3 with $Y > 0$ everywhere, $G(k,k) = -2Y/a^2 \in L^1(\mathbb R,d\lambda)$, and $\mathcal I(G,\Gamma) < 0$.*

*Proof sketch.* At $(\alpha,\beta) = (0,0)$, $T^Q \equiv 0$, so $G = D$ obeys pointwise NEC and $\mathcal I \ge 0$ by integration (nonvacuous on Minkowski space). For $(\alpha,\beta)\ne(0,0)$, Lemma 1 reduces residual NEC to $N \ge 0$ in (8) while $Y > 0$ gives $\mathcal I < 0$ via (11):

1. *Flat slices ($k=0$, covering $\alpha\ne0$ and $\beta+9\alpha\ne0$).* Take $a(r) = \cosh(\mu r)^{h/\mu}$ with $h,\mu > 0$, $\kappa = \mu/h$, and $\xi = \tanh^2(\mu r)\in[0,1)$. Then $H = h\tanh(\mu r)$, $Y = h\mu(1-\xi) > 0$, $\mathcal I = -2h\int_{-1}^1 (1-T^2)^{h/(2\mu)}\,dT \in (-4h,0)$, and (8) factors affinely as
   $$
   N = Y\bigl[(1-\xi)L_0 + \xi L_1\bigr], \qquad
   L_0 = -2 + 4\tilde\alpha\mu(3h-\mu), \qquad
   L_1 = -2 + 4\tilde\beta h^2 + 4\tilde\alpha\mu(2\mu-3h).
   \tag{13}
   $$
   Positive $(h,\mu)$ making $L_0,L_1\ge0$ exist if and only if $\tilde\alpha\ne0$ and $d := \tilde\beta + 9\tilde\alpha > 0$ (since $d - [\tilde\beta + \tilde\alpha\kappa(2\kappa-3)] = \tilde\alpha(3-\kappa)(2\kappa+3) > 0$). Setting $\kappa = 3 - s$ ($s = d/(18\tilde\alpha+d)$) for $\tilde\alpha>0$ and $\kappa = 3 + s$ ($s = d/(d-22\tilde\alpha)$) for $\tilde\alpha<0$, with $h = 1 + (4|\tilde\alpha|s)^{-1} + d^{-1}$, makes $L_0, L_1 > 0$. Choosing $\varepsilon = +1$ covers $\beta+9\alpha > 0$ and $\varepsilon = -1$ covers $\beta+9\alpha < 0$.
2. *Curved slices ($k=+1$, closing the two missing lines $\alpha=0$ and $\beta=-9\alpha$).* Take $a(r) = w_0\cosh(c_0 r)$ with $C_0 := c_0^2 > K_0 := w_0^{-2} > 0$, so $|\vartheta| < \pi/(2w_0 c_0) < \pi/2$, $X = K_0 + (C_0-K_0)\xi$, $Y = (C_0-K_0)(1-\xi) > 0$, and $\mathcal I = -\pi(C_0-K_0)/(c_0 w_0) < 0$. Equation (8) again factors affinely:
   $$
   N/Y = (1-\xi)M_0 + \xi M_1, \qquad
   M_0 = -2 + 4K_0(\tilde\alpha+\tilde\beta) + 8\tilde\alpha C_0, \qquad
   M_1 = -2 + 4C_0(\tilde\beta-\tilde\alpha).
   \tag{14}
   $$
   With $C_0 = 2K_0$, the explicit choice $K_0 = [2(\tilde\beta+5\tilde\alpha)]^{-1} + [4(\tilde\beta-\tilde\alpha)]^{-1}$ yields $M_0,M_1 > 0$ whenever $\tilde\beta+5\tilde\alpha > 0$ and $\tilde\beta > \tilde\alpha$. Selecting $\varepsilon = \operatorname{sgn}\beta$ (when $\alpha=0$) or $\varepsilon = -\operatorname{sgn}\alpha$ (when $\beta=-9\alpha$) covers both missing lines.

A scale-homogeneous alternative cover `[Analytical]` avoids small denominators away from $(0,0)$: take flat $\kappa = 8/3$, $h^2 = 3/|\alpha|$, $\varepsilon = \operatorname{sgn}\alpha$ for $|\beta|\le 6|\alpha|$, and curved $K_0 = 4/|\beta|$, $C_0 = 2K_0$, $\varepsilon = \operatorname{sgn}\beta$ for $|\beta| > 6|\alpha$. $\square$

*Static-plane comparison with Nakayama [45].* For $(\varepsilon,k)=(-1,0)$ with $a = e^{\phi_N}$, our reduced equation reads $N = -(2 + 4\beta(\phi_N')^2)\phi_N'' - 2\alpha(\phi_N^{(4)} + 3\phi_N'\phi_N''' + 6(\phi_N'')^2)$, matching Nakayama's displayed Eq. (16) at $\alpha = 0$ with his parameter $a$ in the slot of $\beta$ (a match strictly between displayed reduced equations, independent of trace-normalization conventions).

### 3.1. Why unrestricted witnesses fail physical admissibility (analytical)

Three analytical diagnostics `[Analytical]` explain why Theorem 1 does not settle the physically relevant regime and motivate §§4–5:

1. **Flat FRW rigidity on the line $\alpha = 0$.** On spatially flat FRW ($k=0$) with $\alpha = 0$ and a complete null geodesic, (8) becomes $(4\beta H^2 - 2)\dot H \ge 0$. For $\beta \le 0$ this gives $\dot H \le 0$ immediately; for $\beta > 0$, $\dot H \le 0$ on $(-b,b)$ with $b = (2\beta)^{-1/2}$, so $|H|\ge b$ anywhere traps $H$ beyond $\pm b$ in one time direction, making $\int a\,dt$ finite at that end and contradicting null completeness. Thus $\dot H \le 0$ everywhere, and the same exponential tail bound forces $H \equiv 0$. Curved slices are therefore essential on $\alpha = 0$.
2. **Strong curvature, rapid variation, and forced negative coupling.** Set $D_{\max} := \max(|\alpha|,|\beta|)$ and let $\nu\in\{\mu,c_0\}$ be the inverse variation length ($|Y''(0)|/Y(0) = 2\nu^2$). On every recipe in Theorem 1, **both** $D_{\max}\sup|R| > 1$ and $2D_{\max}\nu^2 > 1$: on the curved $\alpha=0$ recipe, $|\beta R| = \frac92(3+\xi)\in[27/2,18)$ (supremum $18$, unattained), $|\beta|c_0^2 = 3/2$, and $F\in(-2,-1/2]$; in (14) with $C_0=2K_0$, $D_{\max}K_0 \ge (7+2\sqrt{10})/24 \approx 0.555$ gives $D_{\max}\sup|R| > 13.3$ and $2D_{\max}c_0^2 > 2.22$; on the scale-homogeneous cover, $\sup|\alpha R| = 48$ (flat) and $\sup|\beta R| = 96$ (curved). Moreover, rewriting (7) along the affine null line as $N/a^2 = F R_{kk} - d^2 f/d\lambda^2$ and integrating over $\mathbb R$ (where $df/d\lambda \to 0$ at both ends, $N > 0$, and $R_{kk} < 0$) forces **$F < 0$ somewhere on every strict witness of Theorem 1**.
3. **Global hyperbolicity and extensions.** The certified curved chart $(+1,+1)$ uses an open hemisphere $U_4 > 0$, which loses off-axis rays at the equator; analytically, its natural $\mathbb R\times S^3$ extension is globally hyperbolic, geodesically complete (all causal types), preserves achronality ($\Delta\vartheta < \pi$), and is **$C^0$-inextendible** by Galloway–Ling–Sbierski [46, Theorem 1]. By contrast, both static charts ($\varepsilon = -1$) map to finite-width slabs or wedges in Minkowski space and are **not** globally hyperbolic (bounded causal diamonds approach the omitted boundary faces); the Poincaré $\mathrm{AdS}_3$ fiber is additionally null-incomplete unless analytically extended to $\widetilde{\mathrm{AdS}}_3$.

---

## 4. Rigidity theorems on FRW spacetimes

We now impose the admissibility conditions violated by Theorem 1: positive effective coupling $F > 0$, small curvature eigenvalues $\mathcal A_{\rm small}(c)$, or a closed-universe boundary calibration. This section merges the scalar blowup kernel of A09b Part I (Theorem 2), the end-to-end flat-FRW rigidity proofs of A08a with the flat monotone kernel of A09b Part II (Theorem 3), and the closed-FRW quartic calibrations of A07d and A07j (Theorem 4).

### 4.1. All-curvature conditional rigidity for $\alpha > 0$ (A09b Part I)

Remarkably, in the tachyonic-scalaron half-plane $\alpha > 0$, positive effective coupling $F > 0$ and residual NEC need only hold on the open set $\{Y > 0\}$—with no positive lower bound on $F$, no null line, no integrability, and arbitrary $k,\beta\in\mathbb R$—to force geometric null convergence $Y \le 0$ globally.

**Theorem 2 (all-curvature $\alpha > 0$ conditional rigidity) `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels`, clause 1).** *Let $\alpha > 0$ and $\beta, k \in \mathbb R$. Let $a, H, Y, Y_1, Y_2 : \mathbb R \to \mathbb R$ satisfy $a > 0$, $\dot a = Ha$, $\dot H = Y + k/a^2$, $\dot Y = Y_1$, $\dot Y_1 = Y_2$ pointwise everywhere (no continuity of $Y_2$ required). Define $F$ and $N$ by Lemma 1 (with $\varepsilon=+1$ and $Y_1,Y_2$ for $\dot Y,\ddot Y$). If at every $t\in\mathbb R$,*

$$
Y(t) > 0 \quad\Longrightarrow\quad F(t) > 0 \ \text{and}\ N(t) \ge 0,
\tag{15}
$$

*then $Y(t) \le 0$ for all $t\in\mathbb R$. (In particular, neither $F > 0$ nor $N \ge 0$ is asserted on the resulting solution.)*

*Proof.* Set $P_0 = a^4 Y$, $r_Y = (Y_1 + 4HY)/a$, $E = X + Y/2$, and $v_s = Ha$. The product rule yields four exact identities:

$$
\dot P_0 = a^5 r_Y, \qquad
2\alpha a\,\dot r_Y = N + 2YF, \qquad
\dot E = \tfrac12 a r_Y, \qquad
\dot v_s = a(E + Y/2).
\tag{16}
$$

Suppose $Y(t_0) > 0$. Reflecting $(a,-H,Y,-Y_1,Y_2)(-t)$ preserves the ODEs, $F,N$, and (15) while reversing $r_Y$, so we may assume $r_Y(t_0) \ge 0$. On the connected component of $\{Y > 0\}$ to the right of $t_0$, (15) forces $\dot r_Y > 0$, hence $r_Y > 0$ for $t > t_0$ and $P_0(t) \ge p_* := P_0(t_0) > 0$. By continuity of $P_0$, $Y$ cannot vanish at a finite right endpoint; thus $Y > 0$ on $[t_0,\infty)$, and after any fixed $t_1 > t_0$ we have $r_Y \ge c := r_Y(t_1) > 0$.

If $E < 0$ persisted on $[t_1,\infty)$, then $k < 0$ and $p_* \le a^4 Y < 2(-k)a^2$, bounding $a$ uniformly away from zero and hence bounding $\dot E \ge ca/2$ uniformly above zero—contradicting $E < 0$. Thus $E \ge 0$ eventually and remains so; thereafter $\dot v_s \ge P_0/(2a^3) > 0$. If $v_s \le 0$ persisted, $a$ would be nonincreasing, making $\dot v_s$ uniformly positive—again impossible. Choose $T \ge t_1$ after which $E \ge 0$ and $v_s > 0$ (including at $T$).

Put $b = \min\{c/6,\, (P_0 v_s/a^6)(T)\} > 0$. Then $(P_0 v_s - b a^6)^{\displaystyle\cdot} = a^5 v_s(r_Y - 6b) + P_0\dot v_s \ge 0$, so $P_0 v_s \ge b a^6$ and $v_s\dot v_s \ge b a^3/2$ on $[T,\infty)$. Next set $d = \min\{3b/8,\, (v_s^3/a^4)(T)\} > 0$. Since $(v_s^3 - d a^4)^{\displaystyle\cdot} = v_s(3v_s\dot v_s - 4da^3) \ge 0$, we obtain $v_s^3 \ge d a^4$, i.e. $\dot a \ge d^{1/3} a^{4/3}$, and hence $(a^{-1/3})^{\displaystyle\cdot} \le -d^{1/3}/3$ on $[T,\infty)$, contradicting $a > 0$ globally. All monotonicity steps use only the mean value theorem on compact intervals. $\square$

**Geometric corollaries of $Y \le 0$ on $\mathbb R$ `[Analytical]`.** Note that for $\alpha = 0$ the same implication (15) $\Rightarrow Y \le 0$ is immediate from $N = -2YF$. Once $Y \le 0$ holds on all of $\mathbb R$:

- *Open ($k < 0$):* **No** positive scale factor exists on $\mathbb R$. Since $\dot H \le k/a^2 < 0$, orient time so $H(t_0) > 0$. For $t \le t_0$, $H \ge H(t_0)$ forces $a \to 0$ exponentially as $t\to-\infty$, while $\dot X = 2HY \le 0$ gives $\dot a^2 \ge -k + X(t_0)a^2 \ge -k/2$ far enough in the past, contradicting $a > 0$ on $(-\infty, t_0]$.
- *Flat ($k = 0$):* $\dot H \le 0$; any nonzero $H(t_0)$ makes $\int a\,dt$ finite at one end, so **one two-sided complete null geodesic forces $H \equiv 0$** (for **either** sign of $\beta$). Global cosmic time alone does not suffice: $a = e^{ht}$ ($h>0$) has $Y \equiv 0$ with finite past affine length.
- *Closed ($k = +1$):* On the full round sphere $\mathbb R\times S^3$, existence of a null line forces conformal duration $L \le \pi$ (longer arcs admit timelike shortcuts). Centering $\eta \in (-L/2, L/2)$ and setting $v = 1/a$, $v/\cos\eta$ is a convex function of $\tan\eta$ (since $[(v/\cos\eta)']' = (v''+v)\cos\eta = -Y\cos\eta/v \ge 0$). Infinite cosmic time $\int d\eta/v = \infty$ at both ends forces $v/\cos\eta \equiv h > 0$, i.e. **closed de Sitter space** $a = 1/(h\cos\eta) = h^{-1}\cosh(h(t-t_0))$. (This uses the full sphere for the shortcut, not an arbitrary subchart.)

*Necessity of hypotheses `[Analytical]`.* Both the global axis and strict $F > 0$ are sharp: (i) on $|t| < 1/2$ with $k=\beta=0$, $\alpha = 1/4$, $a = e^{t^2/2}$, $H = t$, one has $Y = 1 > 0$, $F = 1/2 - t^2 > 0$, and $N = 1 > 0$; (ii) globally on $\mathbb R$ with $k=\beta=0$, $a = \sqrt{\cosh(2ht)}$ ($h>0$), $4\alpha h^2 = 1$, one has $Y = 2h^2\operatorname{sech}^2(2ht) > 0$, $R = 12h^2$, $F = f \equiv 0$, $N \equiv 0$, $D = -3h^2 g$, and a complete achronal null line with finite negative ANEC.

### 4.2. Complete flat-FRW rigidity for both signs of $\alpha$, and the flat monotone kernel (A08a + A09b Part II)

Theorem 2 does **not** cover the physically important non-tachyonic Starobinsky half-plane $\alpha < 0$. On complete flat FRW charts, a cubic-corrected affine Riccati identity yields end-to-end 4D chart rigidity for **both** signs of $\alpha$, cleanly merging A08a with the flat monotone kernel of A09b Part II.

**Theorem 3a (complete flat-FRW rigidity) `[Lean: 4D chart]` (`anec-small-curvature` clauses 1–3; `anec-effective-coupling` clauses 2–4).** *On the smooth flat FRW chart $g = -dt^2 + a(t)^2 d\mathbf x^2$ on $\mathbb R^4$ ($a > 0$), suppose (1) and global residual NEC ($N \ge 0$ everywhere) hold and there exists a two-sided complete affine null geodesic in the chart. Then $\dot a \equiv 0$ (Minkowski space, $S = 0$, and $\mathcal I = 0$ on every complete achronal null geodesic) under **either** of:*

1. *$\mathcal A_{\rm small}(c)$ with $c \le 9/11$ and arbitrary $\alpha,\beta \in \mathbb R$ (equivalent to $|\alpha\cdot 6(\dot H+2H^2)|, |\beta\cdot 3(\dot H+H^2)|, |\beta(\dot H+3H^2)| \le c$ everywhere);*
2. *$\mathcal A_F$ with $\beta \ge 0$ and arbitrary $\alpha \in \mathbb R$ (equivalent to $F = 1 - 2\alpha(\dot H+2H^2) - 2\beta H^2 > 0$ everywhere, with no uniform lower bound).*

*Neither achronality nor $S(k,k)\in L^1(d\ell)$ is a premise of staticity.*

*Proof.* Along any complete affine null geodesic, $a\,dt/ds = q_{\rm null} \ne 0$ is constant, so $\ell(t) = \int_0^t a(u)\,du$ maps $\mathbb R$ diffeomorphically onto $\mathbb R$. Write primes for $d/d\ell = a^{-1}d/dt$ and set $\theta = H/a$. Then $N/a^2 = F R_{kk} - f''$ with $R_{kk} = -2\dot H/a^2$. Because the $\beta$-mismatch $4\beta H^2\dot H$ in $N$ is a cosmic-time derivative, introduce the cubic-corrected expansion

$$
W_{\rm fl} := \dot f + 2Hf - \tfrac{4\beta}{3}H^3, \qquad
\dot W_{\rm fl} = -N + 3H\dot f.
\tag{17}
$$

Wherever $f > 0$, define $\sigma_f = f'/f$, $m = 4\beta H^2/(3f)$, and $Z = W_{\rm fl}/(af) = \sigma_f + (2-m)\theta$. Differentiating $Z$ gives the exact affine Riccati identity

$$
Z' = -\frac{N}{a^2 f} - Q_{\rm fl}^{\rm Ric}, \qquad
Q_{\rm fl}^{\rm Ric} = \sigma_f^2 - m\sigma_f\theta + (2-m)\theta^2.
\tag{18}
$$

- *Under test 1 ($c \le 9/11$):* Since $(\dot H+3H^2) - (\dot H+H^2) = 2H^2$, $\mathcal A_{\rm small}(c)$ gives $2|\beta|H^2 \le 4c/3$, $f \ge 1 - c/3 \ge 8/11 > 0$, and $|m| \le 8c/(9-3c) \le 1$. Then $Q_{\rm fl}^{\rm Ric} \ge \tfrac12(\sigma_f^2+\theta^2)$ and $Z^2 \le 10(\sigma_f^2+\theta^2)$, so $Z' \le -Z^2/20$.
- *Under test 2 ($\mathcal A_F$, $\beta \ge 0$):* Now $f = F + 2\beta H^2 > 0$ and $0 \le m < 2/3$ (as $2 - 3m = 2F/f > 0$). Completing the square yields
  $$
  Q_{\rm fl}^{\rm Ric} - \frac{11}{36}Z^2
  = \frac{25}{36}\left(\sigma_f - \frac{22+7m}{25}\theta\right)^2
  + \frac{3}{25}(1+m)(2-3m)\theta^2 \ge 0,
  \tag{19}
  $$
  giving $Z' \le -(11/36)Z^2$.

In both cases $Z' \le -\delta Z^2$ on $\mathbb R$ for $\delta > 0$. Any nonzero $Z(\ell_0)$ forces finite-affine blowup of $1/Z$ toward the sign-preserving end, impossible. Thus $Z \equiv 0$, hence $Q_{\rm fl}^{\rm Ric} \equiv 0$, forcing $\theta \equiv 0$ and $H \equiv 0$ everywhere. $\square$

**Overlap, analytical threshold refinements, and de Sitter exclusion `[Analytical]`.**

- *Overlap of tests 1 and 2:* On the full cosmic axis $\mathbb R$, $|\beta(\dot H+3H^2)|\le c$ ($\beta\ne0$) implies $\dot H \le 3(b^2 - H^2)$ with $b^2 = c/(3|\beta|)$. Any $|H(t_0)| > b$ blows up in finite cosmic time in one direction, forcing $3|\beta|H^2 \le c$ globally. Hence **$F = 1 - \alpha R/3 - 2\beta H^2 \ge 1 - c$**; for $c \le 9/11$ this gives $F \ge 2/11 > 0$, so **test 2 strictly subsumes test 1 whenever $\beta \ge 0$**.
- *Fenced analytical threshold refinements (outside the Lean $9/11$ certificate):* The global bound $3|\beta|H^2 \le c$ sharpens $|m| \le 4c/(9-3c)$, extending (18) by hand to $c \le 9/7$. Further register refinements (`A08a.2–A08a.5`, differentiating $W_r/(af^s)$ with ratio-coupled eigenvalue bounds and translated-average monotonicity for $\alpha\le0$) extend sufficiency to $c \le 144/73$ for all coefficient signs, while showing the constant-parameter pointwise quadratic method fails at $c = 189/95$. Conversely, the complete ($a \ge 1$) nonstatic flat bounce $a = \cosh^{2/3} t$ at $(\alpha,\beta) = (1/2, 9/8)$ satisfies $N \equiv 0$, $D = -\tfrac23 g$, $F = (3 - 11\tanh^2 t)/9$ ($\inf F = -8/9$), and $c_* = 8/3$ (minimal in the power-cosh family $a=\cosh^p(ht)$); and $a = \cosh t$ at $(\alpha,\beta)=(1/2,1)$ has radiation residual $\rho = \tfrac32\operatorname{sech}^4 t$, $p = \rho/3$, $c_* = 6$, and $\mathcal I = -\pi$. The sharp global amplitude threshold therefore lies in $[144/73, 8/3]$ analytically (strictly above the certified $9/11$).
- *Flat de Sitter exclusion:* The expanding flat patch $a = e^t$ at $\alpha = \beta = 1/20$ satisfies both tests with $c = 3/5$, $F = 7/10$, $N = 0$, $D = -(57/20)g$, yet is excluded by Theorem 3a because $\ell(t) = e^t - 1 \in (-1,\infty)$ is past null-incomplete in the flat chart.
- *Weighted splitting at $\beta = 0$ and the Woolgar–Wylie caveat:* At $\beta = 0$ and global $f > 0$, setting $\psi = -\log f$ on smooth full flat $\mathbb R^3$ slices with one two-sided complete null geodesic (making all null geodesics complete via $d\ell = a\,dt$ and giving achronal straight conformal null lines) yields the 5-dimensional Bakry–Émery Ricci contraction $\mathrm{Ric}^5_\psi(k,k) = R_{kk} - f''/f = N/(a^2 f) \ge 0$. Comparing with Woolgar and Wylie [38, Theorem 1.6(i)] at synthetic dimension $5 > 4$ requires care: although their theorem statement prints no extra weighted-completeness assumption for $N_{\rm syn} > n$, their subsequent remark and §5 conformal-rescaling proof (via Def. 1.3 and Eq. (4.7)) invoke divergence of $\int f\,d\ell$ at both ends—which holds automatically under $f \ge \varepsilon > 0$ (as in test 1) but does **not** follow from pointwise $f > 0$ alone. Our direct flat Riccati proof avoids weighted completeness entirely: setting $\theta_{\rm vol} = 2H/a$ and $v_f = \sigma_f$ at $\beta = 0$, $Z = \theta_{\rm vol} + v_f$ obeys
  $$
  Z' = -\frac{N}{a^2 f} - \frac{\theta_{\rm vol}^2}{2} - v_f^2 \le -\frac{Z^2}{3},
  $$
  forcing $Z \equiv 0$ and $H \equiv 0$ directly with no weighted-completeness premise. At $\beta \ne 0$, $\mathrm{Ric}^5_\psi(k,k)$ acquires the unsigned term $2\beta H^2 R_{kk}/f$.

When $\beta < 0$ and $\alpha \le 0$ (outside both Theorem 2 and Theorem 3a's test 2), a separate unconditional flat differential identity controls the half-plane $\beta + 9\alpha \le 0$ without any assumption on $F$:

**Theorem 3b (flat monotone kernel — A09b Part II) `[Lean: scalar ODE]` (`anec-frw-rigidity-kernels`, clause 2).** *Let $\alpha,\beta \in \mathbb R$ and $x_{\rm fl}, H, H_1, H_2, H_3 : \mathbb R \to \mathbb R$ satisfy $x_{\rm fl} > 0$, $\dot x_{\rm fl} = -H x_{\rm fl}$, $\dot H = H_1$, $\dot H_1 = H_2$, $\dot H_2 = H_3$. Writing $N_0 = -2H_1 + 4\beta H^2 H_1 + \alpha(12H_1^2 + 6HH_2 + 2H_3)$ (equal to $N$ at $k=0$ with $x_{\rm fl} = 1/a$), define*

$$
\Omega_{\rm fl} = x_{\rm fl}^3\bigl[-2\alpha H_2 - 12\alpha H H_1 + 2H - (\tfrac43\beta + 12\alpha)H^3\bigr],
\qquad Q_{\rm fl} = x_{\rm fl}^3\bigl[1 + 3\alpha(H_1 + \tfrac92 H^2)\bigr].
\tag{20}
$$

*Then unconditionally on $\mathbb R$,*

$$
\dot\Omega_{\rm fl} = x_{\rm fl}^3\bigl[-N_0 - 6H^2 + 4(\beta + 9\alpha)H^4\bigr],
\qquad
\dot Q_{\rm fl} = -\tfrac32 \Omega_{\rm fl} + (\tfrac{117}{2}\alpha + 2\beta)(\dot x_{\rm fl})^3.
\tag{21}
$$

*If $\beta + 9\alpha \le 0$ and **$N_0(t) \ge 0$ globally for all $t\in\mathbb R$**, then $\Omega_{\rm fl}$ is nonincreasing, and if $\Omega_{\rm fl}(t) = \Omega_{\rm fl}(0)$ for all $t$, then $H \equiv 0$.*

*Necessity of global residual NEC `[Analytical]`.* Unlike Theorem 2, the conditional hypothesis (15) does **not** suffice for Theorem 3b: at $k=0$, $\alpha = 1$, $\beta = -9$, $a = e^{-t^4/4}$, $H = -t^3$, we have $Y = -3t^2 \le 0$ and $F = 1 + 6t^2 + 14t^6 > 0$, so (15) holds vacuously, yet $N_0(0) = -12$ gives $\dot\Omega_{\rm fl}(0) = 12 > 0$ while $N_0(1) = 246$ gives $\dot\Omega_{\rm fl}(1) = -252 e^{3/4} < 0$, refuting monotonicity in either direction. Similarly, Theorem 3b alone does not deduce constancy of $\Omega_{\rm fl}$ (e.g., $\alpha=\beta=0$, $H = h > 0$ has $N_0 = 0$ and $\Omega_{\rm fl} = 2h e^{-3ht}$).

### 4.3. Closed-FRW two-end quartic calibration for $\alpha \le 0$ (A07d and Hardy refinement A07j)

On closed FRW ($k=+1$) in the non-tachyonic Starobinsky half-plane $\alpha \le 0$, neither Theorem 2 nor Theorem 3a applies. Instead, passing to conformal time $d\eta = dt/a$ and reciprocal scale factor $v(\eta) = 1/a$ yields an exact fourth-order two-end calibration.

**Theorem 4 (closed-FRW two-end calibration) `[Lean: scalar ODE]` (`anec-m2-gh-6`, `anec-m2-gh-7`).** *Let $\alpha \le 0$, $\beta \in \mathbb R$, $-\pi/2 \le \eta_- < \eta_+ \le \pi/2$, and $I = (\eta_-, \eta_+)$. Let $v, u, z, j : \mathbb R \to \mathbb R$ satisfy $v' = u$, $u' = z$, $z' = j$ and $j$ differentiable on $I$ (primes $= d/d\eta$, no continuity of $j'$ or positivity of $v$ assumed). Put $C_\star = 2\beta + 4\alpha$, $T_\eta = \tan\eta$, $W_{\rm cl} = u + v T_\eta$, $\Xi = (u - v T_\eta)^2 + 2v^2 T_\eta^2 + 6v^2$, $X = u^2 + v^2$, $Y = -v(z+v)$, $r_{\rm cl} = v^2 Y' - 4vuY$, $N = -2(1 - C_\star X - 2\alpha Y)Y + 2\alpha r_{\rm cl}'$, and*

$$
Q_{\rm cl} = -\tfrac13 v u^3 - v^3 u - \bigl(\tfrac13 T_\eta^3 + T_\eta\bigr)v^4,
\qquad
B = 2\alpha r_{\rm cl} + 2v W_{\rm cl} + 2 C_\star Q_{\rm cl}.
\tag{22}
$$

*Then identically on $I$,*

$$
\boxed{B' = N + \tfrac23(3 - C_\star\Xi)W_{\rm cl}^2 - 4\alpha Y^2.}
\tag{23}
$$

*Consequently, if $C_\star\Xi < 3$ (automatic whenever $\beta \le -2\alpha$) and $N \ge 0$ hold pointwise on $I$, and $\lim_{\eta\downarrow\eta_-} B(\eta) = \lim_{\eta\uparrow\eta_+} B(\eta) = 0$, then $W_{\rm cl} = Y = 0$ on $I$, and $v(\eta) = h\cos\eta$ on $I$ for some $h\in\mathbb R$. Moreover, if $\eta_+ < \pi/2$ and $\lim_{\eta\uparrow\eta_+} v = 0$ (or $\eta_- > -\pi/2$ and $\lim_{\eta\downarrow\eta_-} v = 0$), then $v \equiv 0$ on $I$. Unconditionally, the cosine jets $v = h\cos\eta$ satisfy $N = 0$ everywhere and $B = 0$ wherever $\cos\eta\ne0$.*

*Hardy-shifted refinement (A07j, `anec-m2-gh-7`) `[Lean: scalar ODE]`. For any real parameter $s\in\mathbb R$, shifting $B_s := B - 4\alpha s\, v^2 W_{\rm cl}^2 T_\eta$ satisfies the exact identity*

$$
B_s' = N + 2 W_{\rm cl}^2 Q_s - 4\alpha(Y - s v W_{\rm cl} T_\eta)^2,
\tag{24}
$$

*where $Q_s = 1 - (2C_\star + 2\alpha s)v^2 - (2C_\star + 2\alpha s(1-s))v^2 T_\eta^2 + (\frac43 C_\star - 4\alpha s)v W_{\rm cl} T_\eta - \frac13 C_\star W_{\rm cl}^2$ (recovering $Q_0 = 1 - \frac13 C_\star\Xi$ at $s=0$). Replacing $C_\star\Xi < 3$ and $B \to 0$ by $Q_s > 0$ and $B_s \to 0$ yields the same cosine rigidity and short-interval exclusion; `ClosedRigid2.closed_rigid2` additionally certifies sufficient conditions for $Q_s > 0$ purely from a bound $K X < 1$ (clauses 4–5).*

*Proof of (23).* Since $T_\eta' = 1 + T_\eta^2$, $(v W_{\rm cl})' = W_{\rm cl}^2 - Y$, while differentiating $Q_{\rm cl}$ and subtracting $XY = -v(u^2+v^2)(z+v)$ cancels $z$ and factors as $-3(Q_{\rm cl}' - XY) = W_{\rm cl}^2\Xi$, giving (23). All three terms on the right are nonnegative, so $B$ is nondecreasing on $I$ and squeezed to $B \equiv 0$ by its two one-sided zero limits. Thus $B' \equiv 0$, strict $3 - C_\star\Xi > 0$ forces $W_{\rm cl} \equiv 0$, differentiating $W_{\rm cl} = 0$ gives $z + v = 0$ (hence $Y \equiv 0$ even at $\alpha = 0$), and $(v/\cos\eta)' = W_{\rm cl}/\cos\eta = 0$ gives $v = h\cos\eta$. At an interior end where $\cos\eta > 0$, $v \to 0$ forces $h = 0$. $\square$

**Geometric scope, sharpness, and classical benchmarks `[Analytical]`.**

- *Sufficient endpoint criterion and regular-end amplitude corollary:* Under $a \to \infty$ ($v \to 0$) with $H = -u$, $Y$, $\dot Y$ bounded at an end, $|v| = O(d)$ by the mean value theorem, so $v T_\eta = O(1)$ even at a pole $\pm\pi/2$ and $r_{\rm cl}, B \to 0$. Moreover, if $v \to 0$ at **both** ends of $I$ and $M := \sup_I X < \infty$, integrating $|(\arcsin(v/m))'| \le 1$ from the nearer end ($m \downarrow \sqrt M$) yields $|v| \le \sqrt M\cos\eta$ and hence $\Xi \le 4(M-v^2) + 2(M-v^2) + 6v^2 = 6M$ (sharp on $v = h\cos\eta$, where $\Xi = 6h^2$). Thus $C_\star M < 1/2$ suffices analytically alongside bounded $Y,\dot Y$.
- *Sharpness tests:* One zero boundary limit is insufficient ($v\equiv1,\alpha=\beta=0$ on $(0,\pi/4)$ has $B = 2T_\eta$). Dropping the bound altogether fails ($v\equiv1,\alpha=0,\beta=3/8$ on $(-\pi/4,\pi/4)$ has $N = 1/2$, $B = \tfrac12 T_\eta(1-T_\eta^2)\to0$ at both ends, yet $W_{\rm cl} = T_\eta$, with $C_\star\Xi \ge 9/2$). Analytically, the weak bound $C_\star\Xi \le 3$ also appears to force $W_{\rm cl} = 0$ (on any open patch with $W_{\rm cl}\ne0$, $B=0, C_\star\Xi=3, \alpha r_{\rm cl}=0$ factor $Q_{\rm cl}$ to force $u/v = 2T_\eta + 3/T_\eta$, i.e. $v \propto \sin^3\eta/\cos^2\eta$, contradicting constant $\Xi$).
- *Strip achronality vs. completeness, and residual fraction:* On the full unit sphere $S^3$, any strip of length $L = \eta_+ - \eta_- \le \pi$ already makes every interior great-circle null segment achronal ($\Delta\eta < \pi$), but **not** complete: null affine length $\lambda = h^{-2}\tan\eta + \text{const}$ is finite at any interior cut, where the positive cosine smoothly extends to $(-\pi/2,\pi/2)$. Only the full strip is geodesically complete (and smoothly inextendible). On any admitted positive cosine ($C_\star h^2 < 1/2$), $f = 1 - 4\alpha h^2 \ge 1$ and $F = 1 - C_\star h^2 > 1/2$. Adding a conserved traceless radiation term $K/a^4$ to $T^Q$ shifts the actual residual null projection to $N - 4K/(3a^4)$, breaking residual NEC on the cosine for any $K > 0$. Under the unshifted free-field trace dictionary ($\Delta\alpha = 0$ in §6.1, in the $\chi = -18$ scheme; for $\chi = +12$ every nonempty unshifted list has $\alpha > 0$, outside $\alpha \le 0$), every nonempty field list satisfies $\alpha/\beta \ge -9/31$, hence $C_\star \ge 26\beta/31$ and $\beta h^2 < 31/52$, requiring a nonzero residual fraction $1 - \beta h^2 > 21/52$ (the pure-anomaly Starobinsky de Sitter branch $\beta h^2 = 1$ requires $\alpha/\beta < -3/8$, outside the unshifted list).
- *Classical comparisons:* Unlike Gao–Wald [39, Cor. 1] (which uses null genericity, failed by de Sitter), Galloway–Solis [41, Thms 1.2 & 4.1] (which identify an **open subset** of de Sitter containing a Cauchy surface under vacuum positive-$\Lambda$ or restricted DEC matter), and Folkestad–Hernández-Cuenca [42, Thms 1–2] (which assume bounded $C^2$ $\log(\cos\eta/v)$ and geometric null convergence), Theorem 4 starts from the fourth-order residual inequality $N \ge 0$ without assuming geometric null convergence ($N = 26 > 0$ with $Y = 1 > 0$ occurs locally at $\eta=0$ for $\alpha=-1,\beta=2,v=1-\eta^2+\eta^4$).

---

## 5. Counterexamples at the rigidity boundary

The rigidity theorems of §4 leave open two complementary regimes: closed FRW with $\alpha < 0$, $\beta > 0$, $F > 0$ where $C_\star\Xi$ exceeds $3$ (physical Euler sign $\beta > 0$), and open FRW with $\alpha < 0$, $\beta < 0$ (unphysical Euler sign $\beta < 0$). We establish exact counterexamples in both regimes and link them quantitatively back to §4.

### 5.1. Physical-$\beta > 0$ closed-FRW positive-coupling bounces and calibration crossing (A03 + A09b §4)

**Theorem 5 (closed-FRW positive-coupling counterexamples) `[Lean: 4D chart]` (`anec-effective-coupling-wide`).** *For every $\alpha < 0$ and $10|\alpha| \le \beta \le 28|\alpha|$,*

$$
\neg\mathcal P\bigl(\mathcal T_W(\alpha,\beta),\,\mathcal A_+\bigr), \qquad
\neg\mathcal P\bigl(\mathcal T_W(\alpha,\beta),\,\mathcal A_F\bigr), \qquad
\neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_F\bigr).
\tag{25}
$$

*At each pair $(\alpha,\beta)$, a single closed-FRW open-hemisphere witness certifies all three negations simultaneously, with residual WEC ($\rho \ge 0, N \ge 0$), $f > F \ge 1/500 > 0$ everywhere, conformal lifetime $L < \pi$, and a complete achronal great-circle null geodesic with finite strictly negative total average $\mathcal I < 0$.*

*Construction and 876-inequality rational certificate.* Put $r = \beta/|\alpha| \in [10,28]$ and select a row $[r_0,r_1]$ of Table 4. Define $q(x) = 1000 + \sum_{j=1}^5 q_j x^j$, $u_i = s_i/10^5$, $(A_i, B_i) = (-u_i, r_i u_i)$, interpolation weight $\tau_{\rm int} = u_0(r-r_0)/[u_0(r-r_0)+u_1(r_1-r)] \in [0,1]$, and rate $\sigma_0 > 0$ by $\sigma_0^2 = [(1-\tau_{\rm int})u_0 + \tau_{\rm int} u_1]/|\alpha|$, so that

$$
(-u_*, b_*) := (\alpha\sigma_0^2, \beta\sigma_0^2) = (1-\tau_{\rm int})(A_0,B_0) + \tau_{\rm int}(A_1,B_1).
\tag{26}
$$

With $T_0 = \tanh(\sigma_0 t)$ and $x = T_0^2$, set

$$
a(t) = \frac{K}{\sigma_0}\,\frac{\cosh(\sigma_0 t)}{q(x)}.
\tag{27}
$$

On $x\in[0,1]$, pairing terms gives $180 \le q(x) \le 1000$, so $a$ is smooth, strictly positive, and $a \ge K\cosh(\sigma_0 t)/(1000\sigma_0) \to \infty$ as $|t|\to\infty$. Substituting $T_0 = \sin z$ evaluates the exact conformal lifetime

$$
L = \int_{\mathbb R} \frac{dt}{a(t)} = \frac{\pi}{K}\sum_{j=0}^5 q_j \frac{\binom{2j}{j}}{4^j} < \pi \qquad (q_0 = 1000).
\tag{28}
$$

**Table 4.** Supplied rational witness data and Bernstein subdivision certificates for Theorem 5 (A03 Tables 1–2).

| Row $[r_0, r_1]$ | $K$ | $(q_1, q_2, q_3, q_4, q_5)$ | $(s_0, s_1)$ | $L/\pi$ | Cuts $(i=0\;/\;i=1)$ for $P_N$, $P_F-\epsilon_i$ ($\epsilon_0,\epsilon_1$) |
| --- | --: | --- | --- | --- | --- |
| $[10, 14]$ | 680 | $(-820, 485, -446, 289, -129)$ | $(2631, 1813)$ | $174023/174080$ | $P_N$: $\{\tfrac12,\tfrac34\}\;/\;\{\tfrac12\}$; $P_F-\epsilon_i$: none$\;/\;\{\tfrac12\}$ ($3082019/250$, $2489533/1000$) |
| $[14, 20]$ | 760 | $(-558, 223, -195, 109, -57)$ | $(2229, 1517)$ | $194423/194560$ | $P_N$: $\{\tfrac12\}\;/\;$none; $P_F-\epsilon_i$: none$\;/\;\{\tfrac12\}$ ($10101781/1000$, $2920759/1000$) |
| $[20, 28]$ | 821 | $(-388, 101, -88, 38, -24)$ | $(1759, 1238)$ | $52535/52544$ | $P_N$: none$\;/\;$none; $P_F-\epsilon_i$: none$\;/\;\{\tfrac12\}$ ($451893/50$, $2651573/1000$) |

Clearing denominators by $Q = q(x)$ reduces Lemma 1 to univariate rational polynomials $P_F, P_\rho, P_N$ in $x = T_0^2$ of degrees $\le 21, 42, 41$ satisfying $F = P_F/Q^2$, $\rho = \sigma_0^2 P_\rho/Q^4$, and $N = \sigma_0^2(1-x)P_N/Q^4$. Expanding $(1+z)^d P((l+uz)/(1+z))$ on each listed subinterval (with no cuts needed for $P_\rho$) yields $876$ nonnegative rational Bernstein coefficients at the six endpoints; affinity in $(-u_*, b_*)$ transfers $\rho \ge 0$, $N \ge 0$, and $f > F \ge 1/500$ to the entire range $[10,28]$. Because $L < \pi$, the great circle of Table 3 remains inside the open hemisphere, is complete and achronal (even in the full $\mathbb R\times S^3$ extension), and with $v(\eta) = 1/a$ vanishing at $\pm L/2$ has

$$
\mathcal I = -2\int_{-L/2}^{L/2} Y\,d\eta = 2\int_{-L/2}^{L/2}(v^2 - u^2)\,d\eta = -2\int_{-L/2}^{L/2} W_{\rm cl}^2\,d\eta < 0,
\tag{29}
$$

since $(v'+vT_\eta)^2 = (v')^2 - v^2 + (v^2 T_\eta)'$ with bounded $T_\eta$ on $[-L/2,L/2]$ and $v = h\cos\eta$ cannot vanish at interior ends $\pm L/2$. (Meanwhile $\int N\,d\eta = -2\int FY\,d\eta \ge 0$ forces $Y$ to change sign.) $\square$

**Quantitative separation from Theorem 4 and nonperturbative diagnostics `[Analytical]`.** Integrating Theorem 4's exact identity (23) over $[-L/2, L/2]$—where bounded $T_\eta$ and decaying $v$ make $B \to 0$ at both ends—reveals precisely how positive $F$ evades closed rigidity:

$$
\sup C_\star\Xi \;\ge\; \frac{\int C_\star\Xi\,W_{\rm cl}^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
= 3 + \frac{\tfrac32\int N\,d\eta + 6|\alpha|\int Y^2\,d\eta}{\int W_{\rm cl}^2\,d\eta}
\;\ge\; 3 + \frac{3|\alpha|\,|\mathcal I|}{L} > 3,
\tag{30}
$$

using Cauchy–Schwarz and $\int Y\,d\eta = \int W_{\rm cl}^2\,d\eta = |\mathcal I|/2$. Independently, at the even center $t = 0$ ($u = T_\eta = 0$), exact evaluation across the six paired endpoints gives **$C_\star\Xi(0) = 12(b_* - 2u_*)(1000/K)^2 > 27/5$** uniformly across all three rows. Furthermore, exact rational Bernstein enclosures on $[0,1]$ across all six endpoints establish:

1. *Residual DEC and density floor:* $\rho/\sigma_0^2 \ge 3(1-b_*) \ge 1.9446$ and $2P_\rho - (1-x)P_N \ge 0$ ($\rho - p \ge 3\sigma_0^2 > 0$), proving **closed residual DEC** ($\rho \ge |p|$) everywhere (while residual SEC fails as $|t|\to\infty$ since $N\to0, \rho\to 3\sigma_0^2(1-b_*)>0$).
2. *Deeply nonperturbative scales:* Across all three rows,
   $$
   0.006575 \le \inf F < 0.040, \qquad
   1.069 < \sup 2|\beta|X \le 1.20, \qquad
   |\alpha R| \le 0.77, \qquad
   |\beta R(0)| > 6.77,
   $$
   $$
   1.8 < A_{\rm amp} \le 2.1, \qquad
   D_1 > 0.24, \qquad
   D_2 > 0.15, \qquad
   |\beta|\,|R''(0)/R(0)| \in (0.11, 0.16).
   \tag{31}
   $$
   Thus no Theorem 5 profile satisfies $F \ge 1/2$, the $9/11$ amplitude bound, or a joint small-amplitude/slow-variation test.
3. *Full-sphere extension:* While the certified open hemisphere chart admits off-axis rays hitting the omitted equator, the natural $\mathbb R\times S^3$ extension inherits all local tensor signs by isotropy, has compact Cauchy slices, is geodesically complete for all causal types (by conserved spatial momentum $J = a^2|d\mathbf p/ds|_\gamma$ and $\inf a > 0$), preserves achronality of the great circle ($\Delta\eta < L < \pi$), and is smoothly and $C^0$-inextendible [46, Theorem 1].

### 5.2. Unphysical-$\beta < 0$ open-FRW vacuum-plus-$\Lambda$ bounces (A04)

To complete the FRW phase diagram in the remaining quadrant $\alpha < 0$, $\beta < 0$, we record the global fourth-order ODE bounce with pure cosmological-constant residual $D = -\Lambda g$. **Physical caveat:** Because $\beta < 0$ violates unitary conformal-field positivity ($a_4 > 0$ [9, 10]) and cannot be shifted by any $R^2$ counterterm or traceless state contribution, Theorem 6 belongs strictly to the unphysical mathematical branch of (1).

**Theorem 6 (global open-FRW vacuum bounce) `[Lean: 4D chart]` (`anec-m2gh-u3-all`).** *For every $\alpha < 0$ and $\beta < 0$, set $\sigma = \sqrt{-\alpha}$, $r = \beta/\alpha > 0$, and tuned $\Lambda = 3r/\sigma^2 = -3\beta/\alpha^2 > 0$. There exists a smooth positive scale factor $a$ on $\mathbb R$ such that the horospheric open-FRW metric $g = -dt^2 + a(t)^2(dx^2 + e^{2x}(dy^2+dz^2))$ solves $G = -\Lambda g + T^Q[\alpha,\beta;g]$ globally, has Cauchy coordinate time ($\mathcal A_{\rm gh}$), and admits a complete achronal null geodesic with finite strictly negative total integral*

$$
\mathcal I = -2\int_{\mathbb R} \frac{H^2 + a^{-2}}{a}\,dt < 0.
$$

*In particular, for every $\alpha < 0, \beta < 0$, $\neg\mathcal P(\mathcal T_j(\alpha,\beta), \mathcal A_{\rm gh})$ holds for all $j\in\{\Lambda, W, N\}$.*

*Proof outline.* In dimensionless time $\tau_s = t/\sigma$, put $a = \sigma e^{\ell_s}$, $h_s = \ell_s'$, $p_s = h_s'$, $q_s = p_s'$, $U_s = e^{-2\ell_s}$, $D_s = h_s^2 - U_s$, and $E_s = p_s + U_s$. Lemma 1 with $k = -1$ gives $\sigma^2\rho/3 = L_{\rm ode}$ and $-\sigma^2 N/2 = q_s' - \mathcal F_{\rm ode}$, where

$$
\begin{aligned}
L_{\rm ode} &= D_s + r D_s^2 + U_s^2 + 2U_s h_s^2 + 6h_s^2 p_s + 2h_s q_s - p_s^2, \\
\mathcal F_{\rm ode} &= -(1 + 2r D_s)E_s - 3h_s q_s - 6p_s^2 - 2p_s U_s + 2h_s^2 U_s + 2U_s^2.
\end{aligned}
\tag{32}
$$

Solving the autonomous system $(h_s,p_s,q_s,\ell_s)' = (p_s,q_s,\mathcal F_{\rm ode},h_s)$ from $(0,0,0,0)$ propagates the constraint $L_{\rm ode}' = 2h_s(q_s' - \mathcal F_{\rm ode}) = 0$ without dividing by $h_s$, fixing $L_{\rm ode} \equiv r$ (hence $\rho \equiv \Lambda$, $N \equiv 0$). Near $\tau_s = 0$, $h_s'''(0) = 2r + 1 > 0$. Introducing $V_{\rm ode} = 2q_s + 6h_s p_s + (2 - 2(r-1)U_s)h_s + \tfrac43 r h_s^3$ and $C_r = \frac16(r-1)^2 + 4(r+1)$ gives

$$
h_s V_{\rm ode} = p_s^2 + (1 - U_s)\bigl(r + (r+1)U_s\bigr) + h_s^2 + \tfrac{r}{3}h_s^4,
\qquad
V_{\rm ode}' = C_r U_s^2 - 2U_s - \tfrac16\bigl((r-1)U_s - 6p_s\bigr)^2 \le C_r.
\tag{33}
$$

Positivity of the right side of the first identity whenever $0 < U_s < 1$ prevents $h_s$ from returning to zero, while $V_{\rm ode} \le C_r \tau_s$ yields explicit finite-time sup-norm bounds on $(h_s,p_s,q_s,\ell_s)$ that permit global continuation by clamped Picard iteration and reflection symmetry. On $[1,\infty)$, $h_s V_{\rm ode} \ge m_0 := r(1 - U_s(1)) > 0$ gives $(\log V_{\rm ode})' \le -(C_r/(2m_0))U_s'$, bounding $V_{\rm ode}$ uniformly above and $h_s$ uniformly away from zero ($h_s \ge c > 0$). Thus $a(t) \ge \sigma \max\{1, e^{c(|t|/\sigma - 1)}\}$ with bounded $H, Y$, verifying $\mathcal A_{\rm gh}$, absolute integrability, and the Burwig–Easson negative integral via Table 3. $\square$

**Analytical deductions and obstructions `[Analytical]`.**

1. *Quartic bounce, asymptotics, and completeness:* Local uniqueness gives even parity $a(t) = \sigma(1 + \frac{2r+1}{24}(t/\sigma)^4 + O((t/\sigma)^6))$ and limiting expansion rate $H \to \pm h_*/\sigma$ with $h_*^2 = (\sqrt{1+4r^2}-1)/(2r) < r$. Because $\mathbb H^3$ is complete and $a \ge \sigma$, all geodesics are complete and the spacetime is $C^0$-inextendible [46, Theorem 1].
2. *Nonperturbative sign-changing couplings:* At the bounce, $|\alpha R(0)| = 6$, $|\alpha|\,|\ddot R(0)/R(0)| = 2r + 1$, $f(0) = -1$, and $F(0) = -1 - 2r$, whereas both $f$ and $F$ become positive asymptotically; both couplings therefore cross zero. By contrast, first-order reduction of order [26] keeps $H^2 = a^{-2} + \Lambda/3 + \beta(\Lambda/3)^2 > 0$ for $|\beta|\Lambda \ll 1$.
3. *Arbitrary $\Lambda > 0$ and homogeneous persistence (A15, uncertified):* For any prescribed $d = \Lambda\sigma^2/3 > 0$, choosing $U_b > 0$ with $(r+1)U_b^2 - U_b = d$ yields a global quartic bounce of radius $\sigma/\sqrt{U_b}$, and global quadratic bounces persist on a relatively open neighborhood of constrained homogeneous initial data in $L_{\rm ode} = d$. At **every** turning point $h_s = 0$ of $L_{\rm ode} = d$, $(r+1)U_s^2 = U_s + p_s^2 + d$ forces $F = -r U_s - d/U_s - (p_s - U_s)^2/U_s < 0$.

---

## 6. Physical scales, renormalization scheme, energy conditions, and open cells

### 6.1. Field-content trace dictionary and renormalization scheme

Restoring $\hbar = c_{\rm light} = 1$, $\ell_{\rm P}^2 = G_{\rm N}$, and absorbing $8\pi G_{\rm N}$ into stresses, $(\alpha,\beta)$ have dimensions of length squared. Matching **only** the conformally flat trace (2) to $(n_s, n_M, n_v)$ free real conformal scalars, Majorana fermions (equivalently $n_M = 2 n_D$ for Dirac fermions), and Maxwell vectors [11, 12, 24] gives

$$
(\alpha,\beta) = \frac{\ell_{\rm P}^2}{360\pi}\bigl(n_s + 3 n_M + \chi n_v,\; n_s + \tfrac{11}{2} n_M + 62 n_v\bigr) + (\Delta\alpha, 0),
\tag{34}
$$

where $\Delta\alpha \in \mathbb R$ is the arbitrary finite local $R^2$ counterterm and the scheme-dependent vector weight is $\chi = -18$ in point-splitting/zeta-function regularization [11] versus $\chi = +12$ in dimensional regularization [12, 24].

- *Species counts vs. dimensionless curvature:* Every nonempty free-field list has $\beta > 0$ (ruling out Theorem 6 and Appendix A regardless of $\Delta\alpha$). For $n$ copies of $(12, 0, 1)$ at $\Delta\alpha = 0$, the $\chi = -18$ prescription yields $(-6, 74)$ ($\beta/|\alpha| = 37/3$, inside Theorem 5's first row), whereas $\chi = +12$ yields $(24, 74)$ and requires $\Delta\alpha = -n\ell_{\rm P}^2/(12\pi)$ to reach the same ratio. At $r = 37/3$ in Theorem 5, linear interpolation (26) gives $u_* \approx 0.02083$ and $b_* \approx 0.2569$, hence asymptotic $H_\infty^2\ell_{\rm P}^2 = 60\pi u_*/n \approx 3.93/n$ and peak central curvature **$R(0)\ell_{\rm P}^2 \approx 113.1/n$**. Large species multiplicity $n$ lowers curvature in Planck units (and similarly lowers $\sup\ell_{\rm P}^2|R| = 6480\pi/(n_s + \frac{11}{2}n_M + 62n_v)$ on Theorem 1's $\alpha=0$ branch) **without** reducing the dimensionless anomaly-unit obstructions in (31) or yielding a parametric long-wave EFT limit.
- *State and truncation limits:* A trace match determines neither the conserved traceless state/radiation contribution (which shifts $N$ by $-4K/(3a^4)$ in FRW) nor a Hadamard quantum state realizing $T^Q$. None of the counterexamples controls higher-order terms, perturbative order reduction [25, 26], dynamical stability, or stress fluctuations; accordingly, none settles Graham and Olum's physical semiclassical conjecture [1].

### 6.2. Unified global energy-condition table

Table 5 collects the global pointwise energy conditions (in order **NEC / WEC / DEC / SEC**, with Y = holds everywhere, N = fails somewhere) across all representative families in this paper, separating total $G$, residual $D$, and local anomaly term $T^Q$. All entries beyond the formally certified residual laws are **`[Analytical]`**. On de Sitter profiles ($-d\,g$), $V(d)$ denotes $\text{Y}/(d\ge0)/(d\ge0)/(d\le0)$.

**Table 5.** Global pointwise energy conditions (NEC / WEC / DEC / SEC) across Paper 1 families.

| Family and regime | Total $G$ | Residual $D = G - T^Q$ | Local term $T^Q$ | Notes |
| --- | --- | --- | --- | --- |
| Minkowski (constant flat $a_0 > 0$) | Y/Y/Y/Y | Y/Y/Y/Y | Y/Y/Y/Y | Zero sources; satisfies Thms 1–3 |
| Closed cosine or flat exponential, rate $h > 0$ | Y/Y/Y/N | $V(1 - \beta h^2)$ | $V(\beta)$ | Flat $e^{ht}$ past-incomplete; Thm 4 unshifted has $\beta h^2 < 31/52$ |
| Flat $F = 0$ strictness ($a = \sqrt{\cosh t}$, $\alpha=1,\beta=0$) | N/N/N/N | Y/Y/Y/N | N/N/N/N | $c_* = 3$, $D_1 = 4/(3\sqrt3)$, $D_2 = 2$; $\mathcal I < 0$ |
| Flat barrier ($a = \cosh^{2/3} t$, $\alpha=\frac12,\beta=\frac98$) | N/N/N/N | Y/Y/Y/N | N/N/N/N | $c_* = 8/3$, $\inf F = -8/9$; $\mathcal I < 0$ |
| Flat radiation ($a = \cosh t$, $\alpha=\frac12,\beta=1$) | N/N/N/N | Y/Y/Y/Y | N/N/N/N | $\rho = \tfrac32\operatorname{sech}^4 t$, $p = \rho/3$, $c_* = 6$, $\mathcal I = -\pi$ |
| Thm 1 (A01) representative strict witnesses | N/N/N/N | Y/(param.-dep.) | N/N/N/N | $D$ WEC/DEC/SEC parameter-dependent (e.g., curved $\alpha=0$: Y/N/N/Y cosmo, Y/Y/N/N static) |
| Thm 5 (A03) closed bounces ($10\le\beta/|\alpha|\le 28$) | N/N/N/N | Y/Y/Y$^*$/N | N/N/N/N | WEC `[Lean: 4D chart]`; DEC ($^*$, $\rho-p\ge 3\sigma_0^2$) `[Analytical]` |
| App. A (A03) static $\mathrm{AdS}_3$ mirror ($\beta<0$) | N/N/N/N | Y/N/N/Y$^*$ | N/N/N/N | NEC `[Lean: 4D chart]`; SEC ($^*$) `[Analytical]` |
| Thm 6 (A04) open vacuum bounce ($\alpha,\beta<0$) | N/N/N/N | Y/Y/Y/N | N/N/N/N | $D = -\Lambda g$ ($\Lambda > 0$, NEC saturated); $H^{(1)}, H^{(3)}$ each N/N/N/N |

*Reverse-engineered scalar realization `[Analytical]`.* On any strict cosmological witness ($N > 0$), a profile-specific canonical minimally coupled scalar with $\dot\phi = \sqrt{N}$ and potential $V(\phi(t)) = \rho - N/2$ reproduces the blocks of $D$ (for Theorem 5, $d\phi/dz = \sqrt{N/[\sigma_0^2(1-x)]}$ is analytic through both ends in $z = \arcsin(\tanh\sigma_0 t)$). This reverse-engineers a potential per solution rather than realizing a common matter theory or quantum state.

### 6.3. Open cells and scope boundaries

Five concrete open questions remain in the FRW and conformally flat program:

1. **Moderate positive coupling ($F \ge 1/2$) in closed FRW:** Theorem 5 achieves $f > F \ge 1/500$ with $\inf F < 0.040$; whether any closed-FRW counterexample survives $F \ge 1/2$ remains open.
2. **Closed positive-$F$ ratios outside $[10,28]$:** Behavior for $\alpha < 0$ with $0 < \beta/|\alpha| < 10$ (where A07j's analytical WEC bounds exclude ratios up to $\approx 2.49$, with a multi-bounce gap above $17/6$) and $\beta/|\alpha| > 28$ remains open.
3. **Negative-$\beta$, negative-$\alpha$ positive-$F$ rigidity:** Complete flat or closed FRW with $\alpha < 0$, $\beta < 0$, and $F > 0$ outside Theorem 4's strip/boundary conditions is not settled by Theorems 2–3.
4. **Sharp flat-FRW amplitude threshold:** The exact optimal cutoff in Theorem 3a lies analytically in $[144/73, 8/3]$ (strictly above the formally certified $9/11$).
5. **Simultaneous small curvature, slow variation, and global null completeness:** Every FRW counterexample here violates small curvature amplitude, slow variation, or both. Dropping homogeneity permits arbitrarily small Ricci eigenvalues on a pinched extendible Cauchy chart (A02) and global single-chart null completeness at large curvature (R22); those non-FRW constructions are analyzed separately in the companion non-FRW paper ([`non-frw-anec-counterexamples.md`](non-frw-anec-counterexamples.md), consolidating A02, R20, R22, and A08e).

*Non-Alcubierre boundary.* This paper studies FRW and warped-product cosmological/domain-wall geometries under the local conformal-anomaly law (1). It does not analyze Alcubierre warp-drive metrics, superluminal travel, or finite-pulse quantum-packet bounds (which are treated strictly separately in the Alcubierre/pulse track).

---

## Appendix A. The static $\mathrm{AdS}_3$-sliced mirror of Theorem 5 (A03 Theorem 2)

Applying Lemma 1's sign-flip duality $(\varepsilon,\alpha,\beta) \mapsto (-1,-\alpha,-\beta)$ to Theorem 5's profiles transfers the 876-inequality certificate to static $\mathrm{AdS}_3$-sliced domain walls in the unphysical $\beta < 0$ quadrant. Because this reversal forces $\beta < 0$, violates residual WEC, and lives on a non-globally-hyperbolic Poincaré sector, it serves as a sign-transfer test of the local law rather than a physical cosmological model.

**Proposition A.1 (static mirror) `[Lean: 4D chart]` (`anec-effective-coupling-static-wide`).** *For every $\alpha > 0$ and $10\alpha \le -\beta \le 28\alpha$,*

$$
\neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_+\bigr), \qquad
\neg\mathcal P\bigl(\mathcal T_N(\alpha,\beta),\,\mathcal A_F\bigr).
$$

*Construction.* Take the closed profile $a(s)$ of (27) constructed for the opposite pair $(-\alpha,-\beta)$ and form $g_s = ds^2 + a(s)^2\bigl(dw^2 + e^{-2w}(-d\tau^2 + dz^2)\bigr)$ on $\mathbb R^4$ (ordered $(\tau,s,w,z)$). By Lemma 1(4), $f_s = f_c$, $F_s = F_c \ge 1/500 > 0$, $D_{ss} = \rho_c$, and $D(k,k) = N_c(k^s)^2 \ge 0$, with $D = \rho_c\,ds^2 - p_c a^2\gamma_{-1}$ conserved by $\rho_c' + 3H(\rho_c+p_c) = 0$. Setting $y = e^w$, $\eta(s) = \int_0^s dv/a(v)$, and $(\xi,\zeta) = (y\cos\eta, y\sin\eta)$ gives $g_s = (a/y)^2(-d\tau^2 + d\xi^2 + d\zeta^2 + dz^2)$ onto the Minkowski sector $|\eta| < L/2 < \pi/2$. The curve $\tau = \tan\eta(s)$, $w = -\log\cos\eta(s)$, $z = 0$ maps to the straight Minkowski null segment $\xi = 1$, $\zeta = \tau$, $z = 0$, has affine parameter $d\ell = (a/y)^2 d\tau = a\,ds$ covering $\mathbb R$, is achronal, and yields the exact same negative integral (29). $\square$

**Energy conditions and global extension `[Analytical]`.** A timelike observer tangent to the $\mathrm{AdS}_3$ slice measures energy density $p_c$ and pressures $(\rho_c, -p_c, -p_c)$. Since $p_c \to -3\sigma_0^2(1-b_*) < 0$ at $|s|\to\infty$, residual WEC and DEC fail; however, residual SEC reduces to $N_c \ge 0$ and $\rho_c - p_c \ge 0$, both of which hold by §5.1. The Poincaré chart has two distinct domain defects: causal diamonds can approach the missing timelike boundary $y = 0$, while on the totally geodesic slice $s = 0$ the null ray $\tau = y$, $z = 0$ reaches the Poincaré horizon $y = \infty$ in finite affine parameter $\propto \int^\infty y^{-2}\,dy$. Replacing the Poincaré fiber analytically by the universal cover $\widetilde{\mathrm{AdS}}_3$ yields a smooth, geodesically complete, smoothly inextendible spacetime with unchanged local tensor signs and preserved achronality of the designated line, though it remains **non-globally-hyperbolic** (fixed-$s$ AdS diamonds still approach conformal infinity).

---

## Appendix B. Unified Lean-vs-analytical provenance map and constituent supersession

All formal results cited in this paper are archived under [`research/proofs/`](../proofs/README.md) with `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json`, and `SHA256SUMS` (see [`research/proofs.md`](../proofs.md) for replay instructions). Every listed run used Lean `v4.35.0`, Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`, both implicit-variable options off, and reported only the standard axioms `propext`, `Classical.choice`, `Quot.sound`, with exit code `0` in both plain (`nanoda`, `lean-default`) and paranoid (`leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`) local comparator runs.

**Table B.1.** Verified Lean project provenance for Paper 1 (local comparator records, not external third-party replays).

| Paper 1 result | Tier | Project & declaration | Receipts (plain / paranoid) | SHA-256 (`Challenge.lean` / `src/Main.lean`) |
| --- | --- | --- | --- | --- |
| **Thm 1** (A01) | `[Lean: 4D chart]` | [`anec-m2-iff`](../proofs/anec-m2-iff/) · `MasterConjecture.m2_iff` (conjunct 1) | 67 / 71 | `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`<br>`1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6` |
| **Thm 2 & 3b** (A09b) | `[Lean: scalar ODE]` | [`anec-frw-rigidity-kernels`](../proofs/anec-frw-rigidity-kernels/) · `FRWRigid.frw_rigidity_kernels` | 150 / 152 | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`<br>`163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |
| **Thm 3a(1)** (A08a) | `[Lean: 4D chart]` | [`anec-small-curvature`](../proofs/anec-small-curvature/) · `MasterConjecture.small_curvature_rung` (clauses 1–3) | 79 / 91 | `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`<br>`f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec` |
| **Thm 3a(2)** (A08a) | `[Lean: 4D chart]` | [`anec-effective-coupling`](../proofs/anec-effective-coupling/) · `MasterConjecture.effective_coupling_rung` (clauses 2–4) | 57 / 58, 60 | `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`<br>`c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc` |
| **Thm 4** (A07d) | `[Lean: scalar ODE]` | [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/) · `ClosedRigid.closed_rigid` | 146 / 148 | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495`<br>`42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
| **Thm 4** (A07j) | `[Lean: scalar ODE]` | [`anec-m2-gh-7`](../proofs/anec-m2-gh-7/) · `ClosedRigid2.closed_rigid2` | 160 / 167 | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8`<br>`d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` |
| **Thm 5** (A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-wide`](../proofs/anec-effective-coupling-wide/) · `MasterConjecture.effective_coupling_wide` | 120 / 121 | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b`<br>`8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` |
| **App. A** (A03) | `[Lean: 4D chart]` | [`anec-effective-coupling-static-wide`](../proofs/anec-effective-coupling-static-wide/) · `MasterConjecture.effective_coupling_static_wide` | 123 / 128 | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71`<br>`b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` |
| **Thm 6** (A04) | `[Lean: 4D chart]` | [`anec-m2gh-u3-all`](../proofs/anec-m2gh-u3-all/) · `MasterConjecture.m2gh_open_neg_all` | 141 / 142 | `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`<br>`ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` |

**Table B.2.** Constituent draft mapping (all six constituent files are preserved untouched at their audited post-review digests).

| Constituent ID & file | Audited SHA-256 prefix | Role in this consolidated manuscript |
| --- | --- | --- |
| A01 · [`anomaly-classification.md`](anomaly-classification.md) | `fd5c12dc` | §2 master signed reduction; §3 Theorem 1 & diagnostics |
| A09b · [`frw-classification.md`](frw-classification.md) | `6e2bf001` | §§1, 4.1–4.2 (Theorems 2 & 3b), §5.1 Eq. (30) & $C_\star\Xi(0)>27/5$, §6 synthesis |
| A08a · [`flat-frw-rigidity.md`](flat-frw-rigidity.md) | `d1d02bde` | §4.2 Theorem 3a, overlap & analytical threshold refinements |
| A07d · [`closed-frw-rigidity.md`](closed-frw-rigidity.md) | `410906ff` | §4.3 Theorem 4 (joined with A07j) |
| A03 · [`positive-coupling.md`](positive-coupling.md) | `1a361122` | §5.1 Theorem 5 (closed bounces & 876 checks); Appendix A (static mirror) |
| A04 · [`open-vacuum-bounce.md`](open-vacuum-bounce.md) | `2961811d` | §5.2 Theorem 6 (segregated unphysical $\beta<0$ quadrant) |

**Replay and review caveats (R1, R8).** As documented in [`research/proofs.md`](../proofs.md), historical comparator logs emitted a stale-manifest warning because `lake-manifest.json` records `inputRev = "v4.35.0"` while `lakefile.toml` pins the full Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (matching the manifest's resolved `rev`). The exported files permit clean local replay without updating the manifest, but **no independent external third-party replay has been performed**, and every section tagged `[Analytical]` (including all tensor reductions for scalar-ODE roots, global $\mathbb R\times S^3$ / $\widetilde{\mathrm{AdS}}_3$ / $\mathbb H^3$ completeness and $C^0$-inextendibility proofs, Bernstein scale/DEC/SEC enclosures, Eq. (30), and analytical threshold extensions) lies outside the Lean certificates. **Independent human specialist review in quantum field theory on curved spacetime is required before any external submission.**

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
19. T. Azuma and S. Wada, Classification of spatially flat cosmological solutions in the presence of the cosmological constant and backreaction of conformally invariant quantum fields, *Prog. Theor. Phys.* **75**, 845–861 (1986).
20. E. D. Carlson, P. R. Anderson, J. R. Einhorn, B. Hicks, and A. J. Lundeen, [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/abs/1607.01699), *Phys. Rev. D* **95**, 044012 (2017).
21. W. Cesar e Silva and I. L. Shapiro, [Bounce and stability in the early cosmology with anomaly-induced corrections](https://arxiv.org/abs/2012.10554), *Symmetry* **13**, 50 (2021).
22. W. Cesar e Silva and I. L. Shapiro, [Semiclassical bounce with strong minimal assumptions](https://arxiv.org/abs/2402.18785), *Phys. Rev. D* **110**, 043540 (2024).
23. W. Cesar e Silva, N. R. Bertini, and I. L. Shapiro, [Low-energy limit in the anomaly-induced action and the semiclassical cosmological bounce](https://arxiv.org/abs/2608.09720), arXiv:2608.09720 (2026).
24. L. Gao, P. R. Anderson, and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), *Phys. Rev. D* **108**, 105011 (2023).
25. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](https://doi.org/10.1103/PhysRevD.41.3720), *Phys. Rev. D* **41**, 3720–3732 (1990).
26. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Phys. Rev. D* **47**, 1339–1355 (1993).
27. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/abs/0910.5925), *Phys. Rev. D* **81**, 024039 (2010).
28. J. Santos, J. S. Alcaniz, M. J. Rebouças, and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Phys. Rev. D* **76**, 083513 (2007).
29. S. Capozziello, F. S. N. Lobo, and J. P. Mimoso, [Energy conditions in modified gravity](https://arxiv.org/abs/1312.0784), *Phys. Lett. B* **730**, 280–283 (2014).
30. S. Capozziello, F. S. N. Lobo, and J. P. Mimoso, [Generalized energy conditions in extended theories of gravity](https://arxiv.org/abs/1407.7293), *Phys. Rev. D* **91**, 124019 (2015).
31. C. Barceló and M. Visser, [Scalar fields, energy conditions, and traversable wormholes](https://arxiv.org/abs/gr-qc/0003025), *Class. Quantum Grav.* **17**, 3843–3864 (2000).
32. G. J. Galloway, [Maximum principles for null hypersurfaces and null splitting theorems](https://arxiv.org/abs/math/9909158), *Ann. Henri Poincaré* **1**, 543–567 (2000).
33. C. J. Fewster and G. J. Galloway, [Singularity theorems from weakened energy conditions](https://arxiv.org/abs/1012.6038), *Class. Quantum Grav.* **28**, 125009 (2011).
34. C. J. Fewster and E.-A. Kontou, [A new derivation of singularity theorems with weakened energy hypotheses](https://arxiv.org/abs/1907.13604), *Class. Quantum Grav.* **37**, 065010 (2020).
35. T. Jacobson, G. Kang, and R. C. Myers, [Increase of black hole entropy in higher curvature gravity](https://arxiv.org/abs/gr-qc/9503020), *Phys. Rev. D* **52**, 3518–3528 (1995).
36. J. S. Case, [Singularity theorems and the Lorentzian splitting theorem for the Bakry–Émery–Ricci tensor](https://arxiv.org/abs/0712.1321), *J. Geom. Phys.* **60**, 477–490 (2010).
37. G. J. Galloway and E. Woolgar, [Cosmological singularities in Bakry–Émery spacetimes](https://arxiv.org/abs/1312.3410), *J. Geom. Phys.* **86**, 359–369 (2014).
38. E. Woolgar and W. Wylie, [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/abs/1707.09058), *J. Geom. Phys.* **132**, 131–145 (2018).
39. S. Gao and R. M. Wald, [Theorems on gravitational time delay and related issues](https://arxiv.org/abs/gr-qc/0007021), *Class. Quantum Grav.* **17**, 4999–5008 (2000).
40. F. Leblond, D. Marolf, and R. C. Myers, [Tall tales from de Sitter space I: Renormalization group flows](https://arxiv.org/abs/hep-th/0202094), *JHEP* **06** (2002) 052.
41. G. J. Galloway and D. A. Solis, [Uniqueness of de Sitter space](https://arxiv.org/abs/gr-qc/0703131), *Class. Quantum Grav.* **24**, 3125–3138 (2007).
42. Å. Folkestad and S. Hernández-Cuenca, [Conformal rigidity from focusing](https://arxiv.org/abs/2106.09037), *Class. Quantum Grav.* **38**, 215005 (2021).
43. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/abs/hep-th/0602260), *Phys. Rev. Lett.* **96**, 191301 (2006).
44. O. Pujolàs, [Strongly coupled radiation from moving mirrors and holography in the Karch–Randall model](https://arxiv.org/abs/0809.0005), *JHEP* **12** (2008) 057.
45. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/abs/1211.4628), arXiv:1211.4628 (2012).
46. G. J. Galloway, E. Ling, and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Commun. Math. Phys.* **359**, 937–949 (2018).
