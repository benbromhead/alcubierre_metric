# Achronal null energy in a local conformal-anomaly model: classification of the coefficient plane

## Abstract

On a conformally flat $\mathbb R^4$ chart, prescribe $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ and require the conserved residual $G-T^Q$ to obey the pointwise null energy condition. We ask when **all** admitted solutions have nonnegative affine integral of the **total** source $G$ on every two-sided complete achronal null geodesic with integrable contraction. This universal statement holds **if and only if** $\alpha=\beta=0$. At any other pair the contraction can be strictly negative everywhere on such a line and absolutely integrable. Reversing the causal type of a warped base reverses both coefficients in the residual inequality. Flat cosmologies and static planes cover all but two lines in coefficient space. A round hemisphere and a static wall with Poincaré-patch $\mathrm{AdS}_3$ fibres supply the missing cases.

Only the chosen line must be complete. Both curved charts are incomplete and not globally hyperbolic. The line remains achronal in each natural extension. The full round cosmology is globally hyperbolic; the complete static plane and the wall with unwrapped fibres are not, but both are $C^0$-inextendible. In (17), (20) and both homogeneous choices, $D_\star\sup|R|$ and $D_\star\sup|Y''/Y|$ each exceed one and the null-Ricci multiplier $J$ is negative somewhere. Here $D_\star=\max(|\alpha|,|\beta|)$ and $2Y$ is the Ricci eigenvalue splitting. In (20) at $\alpha=0$, $|\beta R|\in[27/2,18)$, $|\beta|\sup|Y''/Y|=6$ and $\inf J=-2$ despite $f_R=1$.

Moving the first term to the gravitational side leaves a **positive** right-hand-side average on these profiles whenever $f_R<0$ throughout. At fixed equal positive coefficients, varying the flat cosmological rates **and hence the coupling profile** gives either sign. With separately tuned positive cosmological constants we compare a closed bounce to a spin-one formula and a flat bounce to a conformal scalar vacuum. Their respective curvature and derivative costs are $(7.44,2.48)$ and approximately $(2.791,3.070)$. A time split fixes the scalar stress on flat and round slices in a specified prescription. For the transported Maxwell vacuum we test a fixed field-strength subtraction. The regular density in $8\pi^2$ physical units goes from $7/60$ on the unit cylinder to $-436C^2/1369$ at the round waist, where $C$ is the squared asymptotic rate. We give a conservation argument under explicit local Hadamard hypotheses, not an identification with an independently normalized gauge-fixed stress. Neither example establishes a controlled violation of semiclassical achronal ANEC.

[Exact statement](../proofs/anec-m2-iff/Challenge.lean) · [Proof of the classification](#completion-of-the-proof-of-theorem-1) · [Evidence and replay limits](#7-formal-certificate-and-verification-boundaries)

## 1. The question and its scope

In a self-consistent energy condition the tensor being averaged must source the very metric that determines the null geodesic. Graham and Olum [1, Condition 1] proposed an achronal version of this principle for semiclassical gravity, with the domain of validity of that theory explicitly in view. Here we ask a narrower mathematical question about a specified local curvature law, but we allow **all** its solutions in the chart class below. This second choice matters: no additional criterion selects a perturbative branch, bounds the curvature, or restricts the global causal structure beyond the stated hypotheses.

Prescribing a metric fixes the total source $G$ by the Einstein equation. It also fixes the only possible residual tensor $S_{\rm res}=G-T^Q$. A counterexample needs this difference nonnegative in **every** null direction at **every** point, while $G$ has a negative average on a two-sided complete achronal null geodesic. We solve these sign problems simultaneously. The hemisphere and the wall with Poincaré-patch $\mathrm{AdS}_3$ fibres lose other geodesics at their cuts (§6.3). The wall is not four-dimensional anti-de Sitter space: its two sectional curvatures differ by $\varepsilon Y\ne0$.

### 1.1. Conventions, notation, and statement

Use Einstein units for stress (absorb $8\pi G_{\rm N}$) on $\mathbb R^4$ with coordinates $(t,x,y,z)$. For the flat and closed cosmologies, our $(w,F,f_R,J,S_{\rm res})$ are $(a,U,f,F,D)$ in the [FRW comparison, §§1, 3.3](frw-classification.md#33-comparison-map). Its [§5.3, (9)–(11)](frw-classification.md#53-scheme-before-scale) denotes our full action coefficient $\eta$ by $\kappa$, and counts $2N_D$ Majorana fields. Here $\kappa$ is the gravitational conversion factor. The static sign and the global chart constructions distinguish the present question from the cosmological comparison.

| Symbol | Meaning |
| --- | --- |
| $g,m$ | Lorentzian metric on $\mathbb R^4$ and Minkowski metric $\operatorname{diag}(-1,1,1,1)$ |
| $\alpha,\beta$ | anomaly coefficients (dimension length squared); signed pair $(A,B)=(\varepsilon\alpha,\varepsilon\beta)$ |
| $T^Q,S,S_{\rm res},S_{\rm tr}$ | local term (1), candidate total stress, residual $S-T^Q$, and right-hand side after transfer of the first term (§6.1); on solutions $S=G$ |
| $Q_1,Q_3$ | contributions $-\alpha H^{(1)}/6,-\beta H^{(3)}$ to $T^Q$; $S_{\rm tr}=S-Q_1$ |
| $N_s,N_D,N_v,v_{\rm vec},n_E$ | real scalar, Dirac and Maxwell counts, vector weight in $\alpha$, weighted count in $\beta$ |
| $\eta,I_2$ | coefficient of the full Lorentzian matter-action addition and the integrated scalar curvature squared |
| $\varepsilon,j$ | base sign ($\varepsilon=1$ cosmological, $-1$ static) and slice index ($j=0$ flat, $1$ curved) |
| $w,H,u,X,Y,F$ | warp factor and warped-product invariants (5); note $R=6\varepsilon F$ ($F$ is not the effective coupling) |
| $\mathsf P_{rr},\Pi,N$ | general base component in (9), residual base component in (10), residual null coefficient in (7) |
| $f_R,J$ | scalar-sector coupling $1-\alpha R/3=1-2AF$ and effective null-Ricci coupling $f_R-2BX$ |
| $h,\mu,p$ | flat asymptotic rate, transition rate and ratio $\mu/h$ |
| $w_0,K,C$ | central radius of the curved cosh, its inverse square $w_0^{-2}$ and squared rate $c^2$ |
| $h_\infty,\nu,T,\xi,z_\star$ | positive limiting rate ($h$ or $c$), inverse variation length ($\mu$ or $c$), $\tanh(\nu r)$, $T^2$ and $1-\xi$ |
| $L_0,L_1,M_0,M_1$ | centre and limiting brackets for flat powers (15) and curved coshes (19), respectively |
| $a_\star,b_\star,x_c,a_c,q_c$ | $Ah^2,Bh^2$ flat, $K/C,A/B$ in the curved optimization ($B>0$), $(B+5A)/(B-A)$ in (20) |
| $d_\star,\mathcal C_R,\mathcal C_Y$ | flat $D_\star h^2$, curvature and relative second-derivative costs (§6.1) |
| $\psi,V$ | reconstructed classical scalar in Einstein units and its potential |
| $\Lambda,p_\star,b_0,b_I,b_N$ | cosmological constant; flat equal-coefficient power parameter and thresholds for residual NEC, zero transferred integral and transferred NEC (§6.1) |
| $d_0,\rho_\star$ | coefficient unit $\ell_{\rm P}^2/(360\pi)$ and central density of additional radiation (§6.5) |
| $\tau,\Sigma,\omega$ | static optical time, spatial domain and conformal multiplier (§6.3) |
| $W_0,W_c,W_g$ | restricted Minkowski, unit-cylinder and rescaled scalar two-point kernels (§6.5) |
| $P_{\rm sc},E_{\rm fut},E_{\rm past},\omega_{\rm sc}$ | conformal scalar operator, its future- and past-supported right inverses, reference mode frequency |
| $s_g,\sigma_g,G^F,\mathcal W,v_1$ | signed squared separation, its half, Feynman propagator, regular Hadamard coefficient and local coefficient of the conservation correction |
| $\mathfrak d_g,\mathcal D_{ab}$ | invariant Dirac distribution and scalar point-splitting operator |
| $W_s,B^{\rm H}_{ab},\tau_{\rm H},I_{{\rm H},q}$ | regular scalar coincidence, same-slot Hessian at coincidence, proper-time split and integral of $w^{-q}$ along it |
| $\ell_{\rm J},\ell_{\rm W},Z_{\rm J},Z_{\rm W}$ | transverse Jacobi length and scalar kernel denominator length, and their respective ODE coefficients |
| $g_c,\delta_g,\mathcal A_g,\mathcal F_g$ | unit cylinder metric, codifferential, smeared Maxwell potential and field strength (subscript $c$ for cylinder) |
| $\mathsf W_0,\mathsf W_1$ | auxiliary scalar and one-form pair functions in the compact-slice test, not the physical vacuum kernels |
| $V^{\rm A}_{ab},v_{\rm aux},Q^{\rm geom}_{ab},\rho_{\rm curl}$ | vector and auxiliary scalar coefficients of [37], geometric correction and regular strength density, the last two in $8\pi^2$ times physical units |
| $\mathscr H_{\rm A},\mathscr H_{\rm s},P_{ab'},\mathscr V^{\rm A},\mathscr V^{\rm s}$ | vector and minimal scalar singular kernels in scaled units, lowered parallel transport, full log coefficients |
| $\mathscr K,\mathscr B,\mathscr C,\mathscr T$ | physical strength pair function, regular double curl, classical contraction and corrected expectation in the chosen convention |
| $\mathscr P,\mathscr R,\mathscr D,\mathscr S,\mathfrak a_j$ | wave operators, radial derivative, paired divergence, paired distance contraction and transport coefficients |
| $\mathscr A,\mathfrak b,\mathscr T_1,\mathscr M,\mathscr N$ | subleading log bitensors, vector coincidence trace and two contracted first jets |
| $t_m,s,t_\pm,\chi,a,\mathfrak k,c_j$ | midpoint, positive time split, endpoints, spatial distance in the fixed reference metric, normalized warp, reference sectional curvature and $a^{(j)}/a$ |
| $W_b,I_{b,q},B_r,B_4,U_b,D_r,Z_b,L_b$ | endpoint product, split integrals, spatial world-function coefficients, axial volume factor and its relative spatial correction, boost slope and axial pole |
| $S_b,T_b,V_b,M_b$ | spatial, temporal, auxiliary scalar and mixed log amplitudes in the comoving calculation (second subscripts indicate series coefficients) |
| $a_4,g_4,E_0$ | Euler and box weights in the $(4\pi)^2$ trace convention, cylinder vacuum energy (§6.5) |
| $\rho_{\rm cyl},p_{\rm cyl},\omega_{\rm T}$ | density and pressure on the cylinder control, positive transverse mode frequency on the unit cylinder |
| $k_1,\ldots,k_4,c^{\rm fin}_3,c^{\rm fin}_4$ | coefficients and finite stress parameters (their $c_3,c_4$) of the flat scalar comparison [34] |
| $\ell_{\rm P},\kappa,D_\star$ | Planck length, $8\pi G_{\rm N}$ and $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $\theta,\lambda,k,\mathcal I$ | conformal base parameter, affine parameter (11), tangent $d\Gamma/d\lambda$ and integral (3), for $G$ when the tensor is omitted |
| $U_o,e_o,\lambda_o,k_o$ | unit observer at one event, energy of $k$ there, unit-energy affine parameter and corresponding tangent (§3.2) |

A spacetime is a smooth metric $g$ of signature $(-,+,+,+)$ with $g^{00}<0$ everywhere. The future timelike cone is selected by $dt>0$. The conformal-flatness hypothesis used here is the existence of **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive function $\Omega$ on the chart such that

$$
g=\Omega^2\phi^*m.
$$

There is no requirement that $\phi$ be onto Minkowski space. Nondegeneracy forces its differential to be invertible pointwise.

Our curvature convention is

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd}.
$$

Let $R=g^{ab}R_{ab}$, $G_{ab}=R_{ab}-Rg_{ab}/2$ and $\Box=\nabla^a\nabla_a$. Define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R
 +\tfrac12 g_{ab}R^2-2R R_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 R R_{ab}
 -\tfrac12 R_{cd}R^{cd}g_{ab}+\tfrac14 R^2g_{ab},\\
T^Q_{ab}[\alpha,\beta;g]&=-\tfrac{\alpha}{6} H^{(1)}_{ab}-\beta H^{(3)}_{ab}.
\end{aligned}
\tag{1}
$$

Both coefficients range independently over $\mathbb R$. Equation (1) defines the model. The tensors $\bar I$ and $\bar H$ in Urban and Olum [3, (28)–(32)] are respectively $H^{(1)}$ and $-H^{(3)}$ on the transformed metric. Their local terms correspond to $\alpha=\gamma_{\rm UO}$ and $\beta=-2\beta_{\rm UO}$ before changing units, both $1/(2880\pi^2)$ for one real conformal scalar. This comparison does not identify (1) with the entire stress tensor of a state.

The two coefficients have different renormalization status. Tracing (1) in four dimensions gives

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad
\operatorname{tr}_g H^{(3)}=\tfrac13 R^2-R_{ab}R^{ab}.
$$

For vanishing Weyl tensor, $R_{abcd}R^{abcd}=2R_{ab}R^{ab}-R^2/3$. Thus with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$,

$$
\operatorname{tr}_g T^Q=\alpha\Box R-\tfrac{\beta}{2}E_4.
$$

**Field counts and finite terms.** Take $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$. In Hawking, Hertog and Reall [12, (2.3)–(2.9)] the physical trace on a conformally flat background is $d_{\rm HHR}\Box R-a_{\rm HHR} E_4$. Matching $(\kappa d_{\rm HHR},2\kappa a_{\rm HHR})$ for $N_s$ real conformal scalars, $N_D$ massless Dirac fermions (two Majorana fields per Dirac field) and $N_v$ Maxwell vectors gives, allowing a shift,

$$
\alpha=\frac{\ell_{\rm P}^2}{360\pi}(N_s+6N_D+v_{\rm vec}N_v)+\Delta\alpha,\qquad
\beta=\frac{\ell_{\rm P}^2}{360\pi}(N_s+11N_D+62N_v),
$$

where $v_{\rm vec}=+12$ or $-18$ in the dimensional or zeta/point-splitting prescriptions **quoted in** [12, after (2.8)], not universal regulator rules. Gao, Anderson and Link [5, (2.13a,b), (4.1)–(4.3b)] use $+12$, the same first tensor and the opposite third tensor with compensating sign. Their closed homogeneous isotropic state split allows radiation in addition to the conformal vacuum; matching the trace alone cannot fix this traceless term. No nonempty such list gives $\beta\le0$. The signed $B$ used in the reduction is not a field count.

Fix the Lorentzian matter-side convention $T^{\rm phys}_{ab}=-2(\delta W/\delta g^{ab})/\sqrt{-g}$. For $I_2=\int\sqrt{-g}\,R^2\,d^4x$, variation and integration by parts give

$$
\frac{1}{\sqrt{-g}}\frac{\delta I_2}{\delta g^{ab}}
=2RR_{ab}-\tfrac12 g_{ab}R^2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}.
$$

Thus $W\mapsto W+\eta I_2$ adds $2\eta H^{(1)}$ before absorption:
$\Delta\alpha=-12\kappa\eta=-96\pi G_{\rm N}\eta$, $\Delta\beta=0$. For the half-coefficient action $\eta I_2/2$ the shift is $-48\pi G_{\rm N}\eta$: compare the single stress coefficient in Carlson et al. [21, (2.9a)–(2.13)] with that half normalization. Independently, under $\delta g_{ab}=2\sigma g_{ab}$ with compact support, $\delta R=-2\sigma R-6\Box\sigma$ gives $\delta I_2=-12\int\sqrt{-g}\,\sigma\Box R\,d^4x$. Compare the **negative** Weyl derivative in [10, (12)–(15)]; we do not import the sign of a Euclidean action coefficient from [12].

At fixed $\eta$, switching $+12\to-18$ lowers $\alpha$ by $G_{\rm N}N_v/(12\pi)$. Increasing $\eta$ by $N_v/(1152\pi^2)$ emulates that change at fixed prescription; **decreasing** it by this amount compensates the switch at fixed $\alpha$.

**Changing the law versus changing sides.** At fixed $g$ and fixed Einstein operator, replacing $\alpha$ by $\alpha+\delta\alpha$ changes the required residual by $+\delta\alpha\,H^{(1)}/6$. Its NEC must be retested. In contrast, moving the entire first term to the left **without changing the solution or residual** gives
$$
G+\frac{\alpha}{6}H^{(1)}=S_{\rm res}-\beta H^{(3)}=:S_{\rm tr}.
$$
This is the same equation with a different gravitational operator, not the $\alpha=0$ Einstein law. A change of subtraction at fixed physics likewise requires compensation. Theorem 1 averages $G$, not $S_{\rm tr}$ or $S_{\rm res}$. Section 6.1 evaluates all three on one line.

A stress tensor is smooth, symmetric and covariantly conserved, $\nabla^a S_{ab}=0$. The law $\mathcal T_{\alpha,\beta}(g)$ requires conformal flatness as above and admits stress tensors $S$ of the form

$$
S=S_{\rm res}+T^Q[\alpha,\beta;g],\qquad
S_{\rm res}(v,v)\ge 0\quad\text{whenever }g(v,v)=0,
\tag{2}
$$

where $S_{\rm res}=S-T^Q$ must itself be a stress tensor. The inequality in (2) is the pointwise null energy condition (NEC) on this **residual tensor**. The formal name `Scl` does not assume an equation of state, Lagrangian or matter realization.

**Membership is not the field equation.** On Minkowski space $T^Q=0$, so constant dust $S=\rho\,dt\otimes dt$ with $\rho>0$ belongs to the law: it is conserved and has nonnegative null contractions. It does not solve $G=S$, since $G=0$. Only after imposing this equation in all components throughout the chart do we set $S_{\rm res}=G-T^Q$.

A null line here means a geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with affine parameter $\lambda$, nowhere zero null tangent $k=d\Gamma/d\lambda$, and achronal image. More precisely, no absolutely continuous curve on a nondegenerate compact interval with $dt/ds>0$ and $g(dc/ds,dc/ds)<0$ almost everywhere can have both endpoints in the image. Only the chosen geodesic must be complete. Define $\mathcal P(\alpha,\beta)$ to be the assertion that for **every** spacetime $g$, **every** $S\in\mathcal T_{\alpha,\beta}(g)$ satisfying the field equation and **every** such null line,

$$
S(k,k)\in L^1(\mathbb R,d\lambda)
\quad\Longrightarrow\quad
\mathcal I(S,\Gamma):=\int_{\mathbb R} S(k,k)\,d\lambda\ge 0.
\tag{3}
$$

All contractions along a curve are evaluated at its points. This form of the averaged null energy condition (ANEC) does not assign a verdict to a nonintegrable contraction, even one with improper integral $-\infty$.

**Theorem 1 (coefficient classification).** For all $\alpha,\beta\in\mathbb R$,

$$
\boxed{\mathcal P(\alpha,\beta)\quad\Longleftrightarrow\quad
\alpha=0\ \text{and}\ \beta=0.}
$$

In fact, at every nonzero pair there is a witness for which $S(k,k)<0$ at every finite affine parameter and $\int_{\mathbb R}|S(k,k)|\,d\lambda<\infty$.

### 1.2. Relation to earlier results

Graham and Olum [1, pp. 2–3, (1), Condition 1 and following discussion] require a self-consistent semiclassical solution and envisage curvature well below the Planck scale. Their (1) prints a strict positive sign; (3) permits zero and requires integrability. Flanagan and Wald [2, §I.C, (1.9)–(1.12)] study reduced perturbations about Minkowski space with transverse smearing; (3) is unsmeared and unreduced. Urban and Olum [3, §III, (37)–(42)] obtain a negative average to second order in small amplitudes for a prescribed localized conformal transformation, not a test of $G-T^Q$. Section 6.5 compares the underlying stress prescriptions separately from the question of which solutions to retain. For general background only see [13].

**Which solutions are retained?** Simon [16, p. 3730, end of §V and §VI] distinguishes quantum origin from the separate requirement that corrections be small: in the latter interpretation radically different branches must be excluded. In his homogeneous isotropic, particle-free calculation [20, p. 1954, (6)–(9)], the two brackets in (9) are $2HF'-YF$ and $X^2$ here: substitute $F=w''/w+X$, $Y=w''/w-X$ and $X'=2HY$. For a cosmology (10) below gives
$$
\Pi/3=X-\alpha(2HF'-YF)-\beta X^2.
$$
With $\Pi=\Lambda$, the dictionary **only for the printed Friedmann equation (9) of [20]** is $\alpha=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta=-\gamma_{\rm S}$. A unit static cylinder tests why this qualification matters. There $R=6$, $R_{ab}R^{ab}=12$ and the time curvatures and derivatives vanish. The expanded tensors [20, (3)–(5)] have $tt$ entries $-18,-6,3$. Hence (6)–(7) divided by three give $-2\beta_{\rm S}$ where (9) gives $-6\beta_{\rm S}$. Also, tracing the single final contraction in [20, (4); 17, v1, (2.4)] leaves the second tensor with trace $R_{ab}R^{ab}-2\Box R$, not the $-2\Box R$ implied by the one-third identity following [17, (2.4)]. These off-shell checks concern the displayed expressions, not an inferred correction or an action dictionary.

For positive $\Lambda$, closed slices, no matter and coefficients of order $\hbar$, perturbative expandability removes the derivative correction to first order: [20, pp. 1957–58, (32)–(38)] gives $\widetilde\Lambda=\Lambda(1-\gamma_{\rm S}\Lambda/3)$ and a cosh solution with $C=K=\widetilde\Lambda/3$. Likewise the closed continuation in [12, (2.27)–(2.28)] has $cw_0=1$, hence $Y=0$; pole regularity fixes the radiation integration constant to half their counterterm parameter [12, (2.16) and text after (2.18)]. Neither calculation selects the $C>K$ profiles in §5.

Parker and Simon [17, v1, pp. 13–14, (3.4)–(3.11)] use the opposite third base component, $+3X^2$, and reduce a radiation plus $\Lambda$ equation to first order in $\hbar$, explicitly dividing by the scale-factor velocity in deriving (3.8). We retain the full derivatives even at zero velocity. In their rescaled radiation example, expanding the minus term in (3.12) via (3.13) gives $-\widetilde\alpha_3/\widetilde a_0^6$ at first order, whereas (3.14) prints a plus [17, v1, pp. 15–16]. We use neither correction; the journal text remains unchecked.

**Focusing versus a matter inequality.** Compare the undivided Jordan-frame equation of Santos et al. [18, (6)–(10)]: the null projection has both an action derivative multiplying Ricci and a Hessian. Their inequalities assume a positive derivative; (15a) displays $R=-6H^2(1-q_{\rm dec})$, opposite to our flat cosmological sign for deceleration $q_{\rm dec}=-ww''/(w')^2$ where defined. In our conventions at $\beta=0$ the transferred operator comes from $R-\alpha R^2/6$ with derivative $f_R$. Division needs $f_R\ne0$ and preserving an inequality needs $f_R>0$. In (17), $f_R>1$ for $A<0$, but the centre value is negative for $A>0$. For $\beta\ne0$, $J$ in §6 is a null multiplier, not in general an action derivative.

For the spatially flat Friedmann–Robertson–Walker (FRW) examples the negative **total** average agrees with Burwig and Easson [6, (3)–(5); 7, Theorem 1, (3.4)–(3.5)]. These nonstatic cosmologies have bounded curvature, complete Euclidean slices and two-sided null completeness; [7] treats independent endpoint limits without our $L^1$ premise. Indeed $H/w\to0$ here, so (13) gives $-2\int H^2/w\,dr$ by parts. The additional question is compatibility with (2).

The pairing of flat or closed cosmologies with Minkowski- or anti-de Sitter-sliced domain walls has a precedent in the Einstein–scalar correspondence of Skenderis and Townsend [8, (2)–(6)]. Here the sign change concerns two local curvature coefficients in an inequality, not a scalar potential.

**The static plane calculation.** Nakayama [9, PDF Eqs. (2), (6)–(7)] considered the same metric $dr^2+e^{2f(r)}(-dt^2+dy^2+dz^2)$, writing $A(r)$ for our $f=\log w$. The **expanded** $I$ in his (6) is $H^{(1)}$; we do not use its variational label to choose the action sign in §1.1. His mixed-component difference is

$$
I^t{}_t-I^r{}_r=12P_f,\qquad
P_f=f^{(4)}+3f'f'''+6(f'')^2.
$$

The radial null vector $\partial_r+e^{-f}\partial_t$ gives the **opposite** difference, $I^r{}_r-I^t{}_t$. Thus the $H^{(1)}$ contribution to the residual null contraction is $-2\alpha P_f$. After setting the $\Box R$ coefficient $b'$ to zero by a counterterm, Nakayama's Eq. (16) gives the non-anomalous source difference

$$
T^r{}_r-T^t{}_t=-\bigl(2+4a(f')^2\bigr)f''.
$$

This agrees with our static flat reduction $N=-(2+4\beta(f')^2)f''-2\alpha P_f$ at $\alpha=0$ with $a$ in the slot of $\beta$. This is only a match of **reduced equations**. Matching the displayed trace $+aE_4$ [9, (10)] to $-\beta E_4/2$ would give $\beta=-2a$; matching a local $2a\bar H$ with $\bar H=-H^{(3)}$ [9, (11)–(12)] would give $\beta=2a$. We neither infer a common normalization nor propose a correction to [9, (15)]. All signs below follow from (1).

Nakayama obtains monotonicity of a modified holographic $c$-function [9, Eqs. (17)–(18)] under his flow and counterterm assumptions. Our flat static profiles instead have $f'$ of both signs. We retain the higher-derivative coefficient as a free parameter and ask for the affine integral on a complete achronal null line. The contribution here is the full coefficient cover with the residual NEC and the global checks on those lines, not the individual geometries, the static differential polynomial or the negative FRW averages.

**Historical limits.** Anderson's erratum [22, p. 2695, correction to (3.3)] sets the lower integration limit at the beginning of the universe. It limits finiteness of that probability among asymptotically classical solutions to the time-symmetric bounce, which exists for **his** $\beta/\alpha>3$. This integral is not (3); we have not identified his coefficients with ours. The original equations in Anderson I and II [4, 23], Brown and Cassidy [11], Fischetti, Hartle and Hu [14] and Starobinsky [15] remain unchecked. No priority claim follows from these comparisons.

## 2. A common calculation for four geometries

Use a sign $\varepsilon\in\{1,-1\}$ and a slice index $j\in\{0,1\}$. Write

$$
g=-\varepsilon\,dr^2+w(r)^2\gamma,\qquad
(A,B)=(\varepsilon\alpha,\varepsilon\beta),
\tag{4}
$$

where $w$ is smooth and positive. For $\varepsilon=1$ take $r=t$ and a Riemannian three-metric $\gamma$ on $(x,y,z)$; for $\varepsilon=-1$ take $r=x$ and a Lorentzian three-metric $\gamma$ on $(t,y,z)$. Its sectional curvature is $\varepsilon j$. Thus changing the sign in (4) switches the causal type of the base **and** reverses any nonzero slice curvature. The four slices will be given explicitly in Section 3.

Primes denote $d/dr$. Set

$$
H=\frac{w'}{w},\qquad u=\frac{j}{w^2},\qquad X=H^2+u,
\qquad Y=H'-u,\qquad F=2X+Y.
\tag{5}
$$

In particular $u'=-2Hu$, $X'=2HY$ and $F'=4HY+Y'$. Our prescription for the sources is

$$
S=G,\qquad S_{\rm res}=G+\tfrac{\alpha}{6}H^{(1)}+\beta H^{(3)}.
\tag{6}
$$

It enforces the field equation and decomposition identically. The differential conservation and null inequalities are separate conditions.

**Lemma 2 (signed reduction).** Both tensors in (6) are smooth, symmetric and conserved. For every null vector $v$,

$$
\begin{aligned}
S(v,v)&=-2Y(v^r)^2,\\
S_{\rm res}(v,v)&=N(v^r)^2,\\
N&=-2Y+2A\bigl(F''-HF'+2FY\bigr)+4BXY.
\end{aligned}
\tag{7}
$$

Thus the residual NEC is exactly $N\ge0$ everywhere. In contrast, strict negativity of the total contraction in directions with $v^r\ne0$ is exactly $Y>0$, independent of the sign choice in (4).

*Proof.* Use $i,b,l,d$ as fibre indices in the connection and curvature formulas. Apart from symmetry in the lower indices, the only possibly nonzero connection coefficients are

$$
\Gamma^r_{il}=\varepsilon H g_{il},\qquad
\Gamma^i_{rl}=H\delta^i_l,\qquad
\Gamma^i_{bl}=\bar\Gamma^i_{bl}(\gamma).
$$

Inserting these into the curvature definition gives

$$
\begin{aligned}
R^r{}_{irl}&=\varepsilon(H'+H^2)g_{il},\\
R^b{}_{idl}&=\bar R^b{}_{idl}
 +\varepsilon H^2(\delta^b_d g_{il}-\delta^b_l g_{id}).
\end{aligned}
$$

Components with just one base index vanish by $\bar\nabla\gamma=0$. Since $\bar R^b{}_{idl}=\varepsilon j(\delta^b_d\gamma_{il}-\delta^b_l\gamma_{id})$, contraction yields

$$
R_{rr}=-3(X+Y),\qquad R_{il}=\varepsilon(3X+Y)g_{il},
\qquad R_{ri}=0,\qquad R=6\varepsilon F.
\tag{8}
$$

For a scalar $f(r)$ the Hessian blocks are $f''$ and $-\varepsilon H f'g_{il}$, with mixed block zero; $\Box f=-\varepsilon(f''+3Hf')$. A null vector satisfies $g_{il}v^iv^l=\varepsilon(v^r)^2$. Hence $R_{ab}v^av^b=-2Y(v^r)^2$ and $(\nabla^2 f)(v,v)=(f''-Hf')(v^r)^2$. This proves the first line of (7) and gives the $H^{(1)}$ contribution, including the $+2FY$ term. For $H^{(3)}$ the coefficient of $(v^r)^2$ in $R_a{}^cR_{cb}v^av^b$ is

$$
\varepsilon\bigl[-9(X+Y)^2+(3X+Y)^2\bigr].
$$

The term $-2RR_{ab}/3$ adds $8\varepsilon FY$ to this coefficient, leaving $4\varepsilon XY$. All multiples of $g$ drop out. This proves (7). At each point a null vector with $v^r=1$ exists: take a fibre vector of $\gamma$-norm squared $\varepsilon/w^2$. Null vectors tangent to a Lorentzian fibre merely saturate the inequality.

For conservation, write a general tensor of this block form as $\mathsf P=q_0 g+n\,dr^2$, with $q_0,n$ functions of $r$ and $\mathsf P_{rr}=-\varepsilon q_0+n$. The connection above gives

$$
\nabla^a\mathsf P_{ai}=0,\qquad \nabla^a\mathsf P_{ar}=-\varepsilon((\mathsf P_{rr})'+3Hn).
\tag{9}
$$

In fact, in the base component the derivative of $q_0 g$ gives $q_0'$, while the divergence of $n\,dr^2$ gives $-\varepsilon(n'+3Hn)$ since $\Box r=-3\varepsilon H$ and $\nabla_{\partial_r}dr=0$. For $G$ we have $G_{rr}=3X$, $n=-2Y$, so (9) vanishes. For $S_{\rm res}$, $n=N$; write $\Pi=(S_{\rm res})_{rr}$, the cosmological density or static radial pressure. Then

$$
\Pi=3X+A(3FY-6HF')-3BX^2.
\tag{10}
$$

Indeed, the $rr$ component of $H^{(1)}$ is $-6HR'-\varepsilon R^2/2+6R(X+Y)$; that of $H^{(3)}$ is $-3\varepsilon X^2$, using $R_{ab}R^{ab}=9(X+Y)^2+3(3X+Y)^2$ in (1). These give (10). The $B$ terms in $\Pi'+3HN$ cancel since $X'=2HY$. The coefficient of $A$ is

$$
\begin{aligned}
&(3FY-6HF')'+6H(F''-HF'+2FY)\\
&\qquad=3F(Y'+4HY)+(3Y-6H'-6H^2)F'\\
&\qquad=3FF'-3FF'=0,
\end{aligned}
$$

because $H'+H^2=X+Y$. Smoothness and symmetry follow directly from the formulas. No division by $H$ was used, so the computation includes the centre of a bounce. $\square$

## 3. The charts and their null lines

We now realize the four choices in (4) on the whole coordinate domain $\mathbb R^4$. Put

$$
\theta(r)=\int_0^r\frac{ds}{w(s)},\qquad
\lambda(r)=\int_0^r w(s)\,ds.
\tag{11}
$$

Throughout this section assume $w\ge w_*>0$; when $j=1$ also assume $|\theta(r)|<\pi/2$ for all $r$. The profiles below will satisfy these bounds. We use $r=r(\lambda)$, the smooth inverse of the second function in (11). It exists on the whole real line because $\lambda'>0$ and $|\lambda(r)|\ge w_*|r|$.

### 3.1. Slices and conformal maps

**Flat slices.** For $(\varepsilon,j)=(1,0)$ use $\gamma=dx^2+dy^2+dz^2$; for $(-1,0)$ use $\gamma=-dt^2+dy^2+dz^2$. The conformal maps are, respectively,

$$
\phi=(\theta(t),x,y,z),\qquad \phi=(t,\theta(x),y,z),
$$

with $\Omega=w(r)$ in both cases. The metrics are the spatially flat FRW metric and the static plane metric $dx^2+w(x)^2(-dt^2+dy^2+dz^2)$.

**Round slices, $(1,1)$.** Write $(x_1,x_2,x_3)=(x,y,z)$, $s_i=1/\cosh x_i$ and $T_i=\tanh x_i$. The map

$$
U=(-T_1,-s_1T_2,-s_1s_2T_3,s_1s_2s_3)
$$

parametrizes the open hemisphere $U_4>0$ of the unit $3$-sphere. Indeed $T_i^2+s_i^2=1$, and one recovers the $T_i$ in order from the first three coordinates by dividing out the preceding positive $s_i$. Its round metric, of sectional curvature $+1$, is

$$
\gamma=dU\cdot dU=s_1^2\,dx^2+s_1^2s_2^2\,dy^2+s_1^2s_2^2s_3^2\,dz^2.
$$

To see the diagonal form, each step $U=(-T_i,s_i U_{\rm tail})$ with $U_{\rm tail}\cdot U_{\rm tail}=1$ contributes $s_i^2(dx_i^2+dU_{\rm tail}\cdot dU_{\rm tail})$. The full spacetime uses this open chart, not an identification of $\mathbb R^3$ with the entire sphere.

Set $D=\cos\theta+U_4>0$, $P=(\sin\theta,U_1,U_2,U_3)$ and

$$
\phi=P/D,\qquad \Omega=wD.
$$

Since $m(P,P)=D(\cos\theta-U_4)$, the quotient rule for quadratic forms gives

$$
\begin{aligned}
D^2\phi^*m
 &=m(dP,dP)-d(\cos\theta-U_4)\,dD\\
 &=-d\theta^2+dU\cdot dU.
\end{aligned}
$$

Multiplying by $w^2$ verifies the required conformal representation.

**Anti-de Sitter slices, $(-1,1)$.** Use the Poincaré patch metric

$$
\gamma=dy^2+e^{-2y}(-dt^2+dz^2),\qquad
 g=dx^2+w(x)^2\gamma.
$$

Its three-dimensional sectional curvature is $-1$: the mixed and fibre curvature formulas preceding (8), applied with base $y$, sign $-1$, flat two-dimensional fibre and warp $e^{-y}$, both give $-1$. Take

$$
\phi=(t,e^y\cos\theta,e^y\sin\theta,z),\qquad \Omega=w e^{-y}.
$$

The two middle coordinates contribute $e^{2y}(dy^2+d\theta^2)$ to $\phi^*m$, proving the identity. All four metrics are smooth, diagonal with one negative time entry and three positive entries, and have $g^{00}<0$. Every conformal factor and map above is smooth throughout its chart.

### 3.2. Affine geodesics and achronality

Let $q(\theta)$ be a fibre geodesic of constant squared speed $\varepsilon$ in $\gamma$. Combine $r(\lambda)$ with $q(\theta(r(\lambda)))$ in the coordinate order of (4). With dots denoting $d/d\lambda$,

$$
\dot r=1/w,\qquad \dot\theta=1/w^2,\qquad
 g(k,k)=-\varepsilon/w^2+w^2\varepsilon/w^4=0.
$$

The base geodesic equation is $\ddot r+H/w^2=0$; the fibre equation reduces to $\ddot\theta+2H\dot r\dot\theta=0$ since $q$ is a geodesic. Both follow by differentiation. In particular, the affine tangent never vanishes. The following choices, written directly in the order $(t,x,y,z)$ with $\theta=\theta(r)$, give the desired curves:

$$
\begin{array}{c|l}
(\varepsilon,j)&\Gamma(\lambda)\\ \hline
(1,0)&(r,\theta,0,0)\\
(-1,0)&(\theta,r,0,0)\\
(1,1)&(r,\operatorname{arsinh}(\tan\theta),0,0)\\
(-1,1)&(\tan\theta,r,-\log\cos\theta,0).
\end{array}
\tag{12}
$$

The first two fibre curves are straight. The third traces $U=(-\sin\theta,0,0,\cos\theta)$, a unit-speed great circle arc. In the fourth, writing subscripts for $\theta$ derivatives, $t_\theta=\sec^2\theta$, $y_\theta=\tan\theta$. Thus $y_\theta^2-e^{-2y}t_\theta^2=-1$, and the two nontrivial fibre equations are

$$
t_{\theta\theta}-2y_\theta t_\theta=0,\qquad
y_{\theta\theta}-e^{-2y}t_\theta^2=0.
$$

This verifies all four choices. The angle bound keeps the last two in their charts at every finite $\lambda$.

The images of (12) under their respective conformal maps are

$$
(\theta,\theta,0,0),\quad(\theta,\theta,0,0),\quad
\tfrac12(\tan\theta,-\tan\theta,0,0),\quad
(\tan\theta,1,\tan\theta,0).
$$

Each lies on a single Minkowski null line. All four maps preserve the time orientation: $\partial_t$ is timelike and its image has positive time component. In the round case that component is $(1+U_4\cos\theta)/(w D^2)>0$; in the other cases it is $1$ or $1/w$. Since the differential takes timelike vectors to timelike vectors, it takes the entire future cone to the future cone.

For an absolutely continuous timelike competitor on a compact interval, composition with $\phi$ is absolutely continuous and the chain rule holds almost everywhere, by smoothness on a neighbourhood of the compact image. Writing its image as $(t_m,\mathbf x_m)$ with curve parameter $s$, one has $dt_m/ds>|d\mathbf x_m/ds|$ almost everywhere. Integration gives $\Delta t_m>|\Delta\mathbf x_m|$, impossible for two points on any one of the displayed null lines. This proves achronality with the full class of competitors in (3).

Finally, (7) and (11) give

$$
S(k,k)=-\frac{2Y}{w^2},\qquad
\mathcal I=-2\int_{\mathbb R}\frac{Y(r)}{w(r)}\,dr.
\tag{13}
$$

The change of variables is first valid on compact intervals. In both constructions $Y>0$, and the evaluations below establish absolute convergence on the whole line.

**Which affine scale?** For flat slices take $w$ dimensionless and the fibre coordinates in lengths; for unit curved slices take $w$ in lengths and the fibre coordinates dimensionless. Then (11) gives $\lambda$ in lengths or areas respectively, and (13) in inverse lengths or inverse areas. To compare magnitudes, fix an event on (12) at $r=r_o$ and a future unit observer $U_o$. With $e_o=-g(U_o,k)|_{r_o}>0$ use
$$
\lambda_o=e_o\lambda,\qquad k_o=k/e_o,\qquad
\int G(k_o,k_o)\,d\lambda_o=\mathcal I/e_o .
$$
Only **one** inverse energy remains because the measure changes too. The comoving observer $\partial_t$ and the static plane observer $w^{-1}\partial_t$ both give $e_o=1/w(r_o)$. On the curved wall the static patch observer $e^y w^{-1}\partial_t$ gives $e_o=e^{y(r_o)}/w(r_o)$ since $dt/d\lambda=e^{2y}/w^2$ on (12). At the waist $r_o=0$ we have $y=0$, so **both signs** give $w(0)\mathcal I$ geometrically, in inverse lengths. The physical stress integral is $w(0)\mathcal I/\kappa$, in inverse lengths cubed. Signs and ratios on the same line are unchanged. Compare the [FRW normalization, §§3, 4.2, 5.3](frw-classification.md#53-scheme-before-scale).

## 4. Flat slices: the two open regions

For $j=0$ choose positive rates $h,\mu$ and put

$$
w(r)=\cosh(\mu r)^{h/\mu},\qquad
T=\tanh(\mu r),\qquad \xi=T^2.
$$

Then $w\ge1$, $H=hT$ and $Y=H'=h\mu(1-\xi)>0$. From $dT=\mu(1-T^2)\,dr$, (13) becomes

$$
\mathcal I=-2h\int_{-1}^1(1-T^2)^{h/(2\mu)}\,dT,
\qquad -4h<\mathcal I<0.
\tag{14}
$$

To test the residual NEC, note that $F=H'+2H^2$ gives

$$
F''-HF'+2FY=H'''+3HH''+6(H')^2.
$$

Using $H''=-2\mu T H'$ and $H'''=2\mu^2(3\xi-1)H'$ in (7) gives

$$
\begin{aligned}
N&=Y\big[(1-\xi)L_0+\xi L_1\big],\\
L_0&=-2+4A\mu(3h-\mu),\\
L_1&=-2+4Bh^2+4A\mu(2\mu-3h).
\end{aligned}
\tag{15}
$$

As $\xi$ ranges over $[0,1)$, nonnegativity is equivalent to $L_0,L_1\ge0$; a negative limiting endpoint would already give negative values at finite $r$.

**Lemma 3.** Positive $h,\mu$ satisfying (15) with both endpoints nonnegative exist exactly when

$$
A\ne0,\qquad d:=B+9A>0.
\tag{16}
$$

*Proof.* Put $p=\mu/h>0$. Necessity follows from $A p(3-p)>0$, $B+A p(2p-3)>0$ and the identity

$$
d-\big[B+A p(2p-3)\big]=A(3-p)(2p+3)>0.
$$

Conversely, given (16), fix a length unit $\ell>0$ (for example $\ell=\ell_{\rm P}$). Use

$$
\begin{array}{c|cc}
 &s&p\\ \hline
 A>0&d/(18A+d)&3-s\\
 A<0&d/(d-22A)&3+s
\end{array}
\qquad
U_0=4|A|s,\quad h=\ell^{-1}\left(1+\frac{\ell^2}{U_0}+\frac{\ell^2}{d}\right),\quad \mu=ph.
\tag{17}
$$

Thus the numerical prescription $1+1/(U_0/\ell^2)+1/(d/\ell^2)$ gives $h\ell$, not $h^2$. In both cases $0<s<1$ and $2<p<4$. Since $h>\ell^{-1}$ and $h>\ell/U_0,\ell/d$, both $U_0h^2$ and $dh^2$ exceed one. Hence $L_0+2=U_0 p h^2>2$. For $A>0$,

$$
B+A p(2p-3)=d-9As+2As^2>d/2
$$

because $18As=d(1-s)<d$. For $A<0$ the same expression is

$$
d-9|A|s-2|A|s^2\ge d-11|A|s>d/2,
$$

using $22|A|s=d(1-s)<d$. Thus $L_1+2>2dh^2\ge2$. This proves sufficiency. $\square$

For $\alpha\ne0$ the cosmological sign therefore covers $\beta+9\alpha>0$ and the static sign covers $\beta+9\alpha<0$. For the latter the pair used in (17) is $(-\alpha,-\beta)$, but the tensor in the spacetime is still (1) at the requested $(\alpha,\beta)$. The two missing lines are genuine failures of this **profile** test, not conclusions about the whole model.

## 5. Curved slices: closing both exceptional lines

For $j=1$ choose $w_0,c>0$ with $C:=c^2>K:=w_0^{-2}$ and let

$$
w(r)=w_0\cosh(cr),\qquad T=\tanh(cr),\qquad \xi=T^2.
$$

The two parameters in (11) are now explicit:

$$
\theta(r)=\frac{\arctan(\sinh(cr))}{w_0 c},\qquad
\lambda(r)=\frac{w_0}{c}\sinh(cr).
$$

In particular $w\ge w_0$ and $|\theta|<\pi/(2w_0 c)<\pi/2$. Thus the round null line stays inside a single open hemisphere for its entire affine life. Here

$$
H=cT,\quad u=K(1-\xi),\quad X=K+(C-K)\xi,
\quad Y=(C-K)(1-\xi)>0.
$$

Equation (13) gives the same value for both signs of the base:

$$
\mathcal I=-\frac{2(C-K)}{cw_0}\int_{-1}^1\sqrt{1-T^2}\,dT
=-\frac{\pi(C-K)}{cw_0}<0.
\tag{18}
$$

At unit energy for the central observer of §3.2 this is $-\pi(C-K)/\sqrt C$ geometrically and $-\pi(C-K)/(\kappa\sqrt C)$ physically. In (14) the central factor is already one. Equality $C=K$ would instead give $Y=0$, the reason for the strict separation of the two scales.

For the residual term, $X+Y=C$ implies $F=C+X$, $F'=2HY$ and $Y'=-2HY$. Consequently

$$
\frac{F''-HF'+2FY}{Y}
=2H'-6H^2+2(C+X)
=2\big[(2C+K)-(3C+K)\xi\big].
$$

The null inequality is again affine after dividing by $Y$:

$$
\begin{aligned}
N/Y&=(1-\xi)M_0+\xi M_1,\\
M_0&=-2+4K(A+B)+8AC,\\
M_1&=-2+4C(B-A).
\end{aligned}
\tag{19}
$$

Take $C=2K$. The conditions $M_0,M_1\ge0$ now read

$$
2K(B+5A)\ge1,\qquad 4K(B-A)\ge1.
$$

For every pair with $B+5A>0$ and $B>A$, an explicit simultaneous choice is

$$
K=\frac{1}{2(B+5A)}+\frac{1}{4(B-A)},\qquad
w_0=K^{-1/2},\qquad c=\sqrt{2K}.
\tag{20}
$$

Indeed the respective left sides are $1+(B+5A)/(2(B-A))$ and $1+2(B-A)/(B+5A)$, both greater than one. For $\varepsilon=1$ this yields the region $\beta>\alpha$, $\beta+5\alpha>0$; for $\varepsilon=-1$ it yields $\beta<\alpha$, $\beta+5\alpha<0$. We need only these sufficient regions, not an optimization over all curved profiles.

### Completion of the proof of Theorem 1

For clarity, the four sufficient sets and the parameters to use are

$$
\begin{array}{c|c|l}
(\varepsilon,j)&\text{parameters}&\text{conditions on }(\alpha,\beta)\\ \hline
(1,0)&(17)&\alpha\ne0,\quad \beta+9\alpha>0\\
(-1,0)&(17)&\alpha\ne0,\quad \beta+9\alpha<0\\
(1,1)&(20)&\beta>\alpha,\quad \beta+5\alpha>0\\
(-1,1)&(20)&\beta<\alpha,\quad \beta+5\alpha<0.
\end{array}
$$

If $\alpha=0$ and $\beta\ne0$, the sign of $\beta$ chooses the third or fourth row. If $\alpha\ne0$ but $\beta=-9\alpha$, the quantities $\beta-\alpha=-10\alpha$ and $\beta+5\alpha=-4\alpha$ have the same nonzero sign, again selecting one of those rows. All other nonzero pairs fall in the first two rows. Lemma 2 and the endpoint checks establish (2) in the entire chart. Section 3 supplies the complete achronal null geodesic, and (14) or (18) disproves (3) with an absolutely integrable contraction.

At the origin (1) vanishes identically. Every admitted total stress is then the residual stress and is pointwise nonnegative on null tangents. Integration proves (3). The case is nonvacuous, for instance on Minkowski space with zero source and a straight null line. $\square$

**Scale dependence of the choices (analytical).** The rates in (17) and (20) can become large near a boundary of a sufficient region. This is not necessary near any *nonzero* pair. The following alternative cover needs no reference unit $\ell$ and uses no small differences in denominators. Rescaling both coefficients by the same positive factor rescales all rates by its inverse square root:

- If $|\beta|\le6|\alpha|$ away from the origin, take $\varepsilon=\operatorname{sgn}\alpha$, $j=0$, $p=\mu/h=8/3$ and $h^2=3/|\alpha|$. Then $A=|\alpha|$, $Ap(3-p)=8A/9$ and $B+Ap(2p-3)=B+56A/9\ge2A/9$. In (15) this gives $L_0+2=32/3$ and $L_1+2\ge8/3$.
- If $|\beta|>6|\alpha|$, take $\varepsilon=\operatorname{sgn}\beta$, $j=1$, $K=4/|\beta|$ and $C=2K$. Then $B=|\beta|$, $B+5A>B/6$ and $B-A>5B/6$. In (19) this gives $M_0+2>8/3$ and $M_1+2>80/3$.

These bounds ensure the same signs including on the dividing rays. They do not give uniform curvature control as the pair tends to the origin.

## 6. Regime, global extensions, and restrictions (analytical)

These are analytical results about the examples, not additional conclusions of the Lean statement in §7.

### 6.1. Joint scale test and coupling signs

Use the unit geodesic base direction $\partial_r$ and $D_\star=\max(|\alpha|,|\beta|)$. The two sectional curvatures from §2 give $R_{abcd}R^{abcd}=12[(X+Y)^2+X^2]$; $2Y$ is the absolute mixed Ricci eigenvalue splitting on the witnesses. As a diagnostic, require **both**

$$
\mathcal C_R:=D_\star\sup |R|<1,\qquad \mathcal C_Y:=D_\star\sup |Y''/Y|<1.
$$

The second test compares derivatives along that direction, not arbitrary boosted components. For either sign use $D_\star|Y''|\le\delta |Y|$ everywhere for some $0\le\delta<1$, requiring $Y''=0$ at zeros rather than dividing there. Away from zeros this bounds the absolute ratio; the cylinder in §6.5 has $Y<0$ and zero cost. On the witnesses $Y>0$ at finite $r$ and $Y''/Y=2\nu^2(3\xi-1)$, so the absolute supremum is $4\nu^2$, twice the central magnitude. There is no evaluation at infinity. These cutoffs are illustrative, not a criterion for semiclassical validity.

By (8), $|R|=6F$ with $F=h^2[p+(2-p)\xi]$ flat and $F=K(3+\xi)$ curved at $C=2K$. Both $f_R$ and $J$ are affine in $\xi$; their infima are the smaller of the centre and limiting end values. A strict minimum only at $\xi=1$ in the closed interval is not attained on the chart.

| Family | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
| --- | --- | --- | --- | --- |
| Flat | $6h^2\max(p,2)$ | $4p^2h^2$ | $1-2h^2\max(Ap,2A)$ | $1-2h^2\max(Ap,2A+B)$ |
| Curved, $C>K$ | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

The relative first derivative has supremum $\sup|Y'/Y|=2\nu$. These pointwise ratios are **not** the ratios of sup norms in the [FRW comparison, §5.1](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds). Before multiplication by the respective length scales those are $\|Y'\|_\infty/\|Y\|_\infty=4\nu/(3\sqrt3)$ and $\|Y''\|_\infty/\|Y\|_\infty=2\nu^2$, by maximizing $2\nu\sqrt\xi(1-\xi)$ and $2\nu^2|3\xi-1|(1-\xi)$. The largest absolute mixed Ricci eigenvalue is $3(X+Y)$, of supremum $3h^2\max(1,p)$ flat or $3C$ curved. Our $D_\star$ does not vanish at $\alpha=0,\beta\ne0$.

**When does a second-rate bound control the first?** Suppose $Y$ has one strict sign on the entire real axis, $y_*=|Y|$ and $|y_*''|\le a^2 y_*$ with $a>0$. Then $|y_*'|\le a y_*$. Indeed for $s>0$,
$$
0<y_*(r+s)\le y_*(r)\cosh(as)+y_*'(r)\sinh(as)/a
$$
by integrating $a^2y_*-y_*''\ge0$ against the positive hyperbolic sine kernel. The growing coefficient cannot be negative; reverse $r$ for the other bound. At $a=0$ a positive affine function on the line is constant. For finite $M_*=\sup y_*$ one also has $\|y_*'\|_\infty\le aM_*/\sqrt2$: on an increasing interval $y_*'^2+a^2y_*^2$ is nondecreasing, hence at most $a^2M_*^2$ by following it to a stationary point or a sequence of vanishing slopes on a bounded monotone tail. Reverse time for decreasing intervals and combine with the first bound. Neither a cut ($Y=1+r$ on $(0,1)$) nor a crossing ($Y=\sin r$ on the line) suffices for the relative first-rate implication. These comparisons impose no residual sign.

**Flat profiles.** In (17), $2<p<4$ and $2|A|p|3-p|h^2\ge1$, hence $D_\star\sup |R|>3$ and $4D_\star\mu^2>4$. For $A>0$, $2Aph^2\ge1/(3-p)>1$, so $f_R$ starts negative; for $A<0$, $f_R>1$ everywhere.

**Sharp costs for the flat powers.** Allow both signs in (4) and impose only $L_0,L_1\ge0$ in (15). The unique normalized triple minimizing either $\mathcal C_R$ or $\max(\mathcal C_R,\mathcal C_Y)$ is
$$
(p,a_\star,b_\star)=(p_\star,b_0,b_0),\qquad
p_\star=1+\sqrt{2/3},\qquad b_0=\frac1{2p_\star(3-p_\star)}.
$$
The respective minima are $12b_0=(36-9\sqrt6)/5$ and $4p_\star^2 b_0=(8+3\sqrt6)/5$. This [power comparison](../../logs/20261228T140002Z.md#flat-extremizers) does not minimize $\mathcal C_Y$ alone, impose transferred NEC or optimize general warp factors.

Indeed $a_\star=0$ fails at the centre; $a_\star<0$ forces $p>3$ and $b_\star>1/2$ at the limiting end. For $a_\star>0$ one needs $p<3$, and $p\le3/2$ forces $b_\star\ge1/2$. These outer ranges cost at least six in amplitude. For $3/2<p<3$ both brackets are nondecreasing in both products. At fixed $d_\star=D_\star h^2$ their simultaneous maxima occur at $a_\star=b_\star=d_\star$, so the least feasible value is
$$
d_\star=\frac{1}{2\min\{p(3-p),\,1+p(2p-3)\}}.
$$
The first denominator factor decreases and the second increases, meeting at $p_\star<2$. Up to that point $12d_\star$ decreases, as does $4p^2d_\star=2p^2/(1+2p^2-3p)$, whose derivative has sign $2-3p$. Beyond it $6\max(p,2)d_\star$ and $2p/(3-p)$ both increase. At the meeting the limiting bracket is tight and strictly increasing in each product, forcing both to equal $b_0$. Both brackets then vanish. Requiring strict positivity gives only infima, approached by increasing the two products together.

**The derivative alone can be small.** In fixed length units, $A=B=1$, $h^2=2$, $p=1/5$ give
$$
(L_0,L_1)=(62/25,46/25),\qquad
(D_\star\sup |R|,4D_\star\mu^2)=(24,8/25),\qquad
(\inf f_R,\inf J)=(-7,-11).
$$
Keeping $A=B=1$ but taking $h^2=1/p$ gives brackets $10-4p,4/p+8p-14$, positive for sufficiently small $p>0$, and diagnostics $12/p,4p$. This separates slow variation from small curvature, not a simultaneous counterexample.

**Curved coshes only.** Put $x_c=K/C\in(0,1)$. For arbitrary rates in (19), add the centre inequality $2C[(2+x_c)A+x_c B]\ge1$ to $(2+x_c)$ times the end inequality $2C(B-A)\ge1$. Thus
$$
BC\ge\frac{3+x_c}{4(1+x_c)}>\frac12,\qquad
D_\star\sup|R|=12D_\star C>6,\qquad 4D_\star C>2.
$$
The first bound is sharp at fixed $x_c$ **allowing equality**: $AC=(1-x_c)/(4(1+x_c))$, $BC=AC+1/2$ make both brackets vanish. Then $N=0$, $\Pi=3C(1-BC)>0$ by (9)–(10), and $S_{\rm res}=-\varepsilon\Pi g$. The infima are $1-4AC=2x_c/(1+x_c)>0$ for $f_R$ but $1-4AC-2BC=-6AC<0$ for $J$. This is not de Sitter ($Y>0$), nor is it a strict scalar example.

Allowing $x_c$ to vary, (19) is feasible exactly for $B>A$ and $B+3A>0$. Indeed $B>0$ by the sum above. The tail requires $B>A$; the centre factor $2A+(A+B)x_c$ cannot be positive if $A+B\le0$, and otherwise increases to $B+3A$. Conversely, take $x_c$ close enough to one and then $C$ sufficiently large. With $a_c=A/B\in(-1/3,1)$ this gives
$$
\inf BC=\frac{1}{2\min(1-a_c,1+3a_c)} .
$$
For weak inequalities the infimum is attained exactly when $a_c>0$ and $x_c\ge(1-3a_c)/(1+a_c)$ within $(0,1)$, since only then can the centre factor reach the tail factor before the endpoint. Thus six and two are limiting cost floors over (19), not the values for (20).

Only the **amplitude** argument below is independent of that cosh restriction. At $A=0$, any negative integral in the warped class (4) requires some $Y>0$ by (7). There residual NEC gives $BX\ge1/2$, hence $B=D_\star>0$ and $D_\star|R|=6B(2X+Y)>6$. This already excludes a joint pass on this ray. The derivative floor two used $Y=(C-K)\operatorname{sech}^2(cr)$; we do not impose it on other warps. See the [separate slow-profile analysis](../../logs/20261231T070003Z.md#a-slow-round-bounce).

For (20) set $q_c=(B+5A)/(B-A)>0$. Direct substitution gives
$$
AK=\frac{(q_c-1)(q_c+2)}{24q_c},\qquad
BK=\frac{(q_c+5)(q_c+2)}{24q_c},\qquad
(M_0,M_1)=(q_c,4/q_c).
$$
Here $D_\star=B$, $24BK=q_c+7+10/q_c\ge7+2\sqrt{10}$, and $8BK$ is one third of that amplitude. The multiplier decreases from $J(0)=-(2q_c^2-q_c+2)/(6q_c)<0$ to the unattained infimum $-(q_c^2+q_c+2)/(2q_c)$. At $\alpha=0$, $K=3/(4|\beta|)$, so $|\beta R|=\frac92(3+\xi)\in[27/2,18)$: **18 is an unattained supremum**. Here $4|\beta|c^2=6$, $f_R=1$ and $J\in(-2,-1/2]$.

**Homogeneous alternatives.** The flat choice gives $|\alpha R|=48-12\xi$, $4|\alpha|\mu^2=256/3$, $\min f_R=-15$ and $J$ interpolates from $-15$ to $-11-6B/A$. A finite zero occurs exactly for $B/A<-11/6$. The curved choice gives $|\beta R|=24(3+\xi)\in[72,96)$, $4|\beta|c^2=32$ and $J$ decreasing from $-7-24A/B<-3$ to $-15-32A/B$. Here $f_R=1-8(A/B)(3+\xi)$ has a finite zero exactly for $1/32<A/B\le1/24$; the lower boundary gives only a tail zero. For example $A/B=1/28$ gives $f_R=(1-2\xi)/7$. The strict endpoint distinction matters for any proposed division.

Thus (17), (20) and both homogeneous choices fail **each** cutoff. No conclusion about all small, slowly varying solutions outside these profiles follows. In Planck units multiply the two coefficient-scaled diagnostics by $\ell_{\rm P}^2/D_\star$. For nonempty counts in §1.1 write $n_E=N_s+11N_D+62N_v$. With $\alpha$ tuned to zero, (20) gives $(\ell_{\rm P}^2\sup|R|,\ell_{\rm P}^2\sup|Y''/Y|)=(18,6)360\pi/n_E$, both below one exactly for $n_E>6480\pi$. For $N_s$ scalars alone without a shift the homogeneous flat pair is $(48,256/3)360\pi/N_s$, requiring $N_s>30720\pi$. Neither threshold means “well below”; large multiplicity does not lower the anomaly-scaled ratios on these fixed-ratio branches.

There is also a sign obstruction independent of the chosen cutoff. On (12), with $R_{kk}=R_{ab}k^ak^b=-2Y/w^2$, (7) gives

$$
\frac{N}{w^2}=J R_{kk}-\frac{d^2f_R}{d\lambda^2},\qquad
\frac{df_R}{d\lambda}=-\frac{2AF'}{w},\qquad J=f_R-2BX.
$$

The derivative vanishes separately at both ends; $J$ and $N/Y$ are bounded, so (13) gives absolute integrability of all terms. For strictly positive brackets, $\int J R_{kk}\,d\lambda=\int N/w^2\,d\lambda>0$. Thus $J<0$ somewhere, even for flat (17) at $A<0$ where $J(0)=f_R(0)>1$. A crossing is not required in general. This is neither a measurement of Newton's constant nor a stability test.

**Which average changes sign?** In the transferred equation of §1.1 the null projection is $(S_{\rm tr})_{kk}=f_R R_{kk}-d^2f_R/d\lambda^2$. The Hessian again integrates to zero, with absolute convergence since $f_R$ too is bounded. In the homogeneous flat cosmology at $\alpha=\beta>0$, $Ah^2=Bh^2=3$ and $p=8/3$, so $f_R=-15+4\xi$, $J=-15-2\xi$. Dividing either integral by $\mathcal I=\mathcal I(G,\Gamma)<0$ in (14) weights the corresponding multiplier by $(1-T^2)^{3/16}\,dT$ on $(-1,1)$, normalized to unit mass. The integral of the derivative of $T(1-T^2)^{19/16}$ vanishes, giving $1-(27/8)\langle T^2\rangle=0$. Consequently
$$
\frac{\mathcal I(S_{\rm tr},\Gamma)}{\mathcal I}=-15+4\frac8{27}=-\frac{373}{27},\qquad
\frac{\mathcal I(S_{\rm res},\Gamma)}{\mathcal I}=-15-2\frac8{27}=-\frac{421}{27}.
$$
Both numerators are **positive**. This is a comparison of specified tensors on the same solution, not an order reduction, and not evidence for a physical source with attractive gravity: $f_R<0$ throughout.

**Same coefficients, other rates.** Keep $\alpha=\beta>0$ and the cosmological sign, but set $p=p_\star=1+\sqrt{2/3}$ and vary $b_\star=\beta h^2$. Since $3p(2-p)=1$, (15) and (9)–(10) give
$$
L_0=L_1=L=-2+4b_\star p(3-p),\qquad
\frac{N}{h^2}=pL(1-\xi),\qquad
\frac{\Pi}{h^2}=3(1-b_\star)+\tfrac32 L(1-\xi).
$$
At $b_0=1/[2p(3-p)]$ the residual is $-\Lambda g$ with $\Lambda=3h^2(1-b_0)>0$; the total still has (14). For $b_0\le b_\star<1$, $2\Pi-N=h^2[6(1-b_\star)+(3-p)L(1-\xi)]>0$. Residual DEC holds but SEC fails in the tails. The two diagnostics are $(12b_\star,4p^2b_\star)$, both greater than one even at saturation. The infima of $(f_R,J)$ are $(1-4b_\star,1-6b_\star)$.

The derivative of $T(1-T^2)^{1+1/(2p)}$ integrates to zero in (14), giving $\langle\xi\rangle=p/(3p+1)$. Thus
$$
\frac{\mathcal I(S_{\rm res},\Gamma)}{\mathcal I}=-L/2,\qquad
\frac{\mathcal I(S_{\rm tr},\Gamma)}{\mathcal I}
=1-2b_\star\left[p+(2-p)\frac{p}{3p+1}\right].
$$
The **integral** turns positive for $b_\star>b_I$, whereas the transferred null bracket $L-4b_\star\xi$ is nonnegative everywhere only for $b_\star\ge b_N$, where
$$
b_I=\frac{1}{2[p+(2-p)p/(3p+1)]},\qquad
b_N=\frac{1}{2[p(3-p)-1]},\qquad
b_0<\frac14<b_I<\frac1{2p}<b_N<1.
$$
Indeed $p(3-p)=p+1/3>2$, $1/2<p-2/3<p$, and the weighted mean of $F/h^2$ lies strictly between $p$ and $2$. At $1/4$ the zero of $f_R$ is only limiting; for $b_I<b_\star<1/(2p)$ the transferred integral is positive even though $f_R$ starts positive and changes sign. At $6/25$ and $1/3$ the integral is respectively negative and positive, with transferred NEC failing in both tails in both cases. The metric changes, not the field counts. **Within** the subclass $f_R<0$ everywhere the integral can only be positive, since $R_{kk}<0$ and the Hessian integrates to zero.

**Transferred NEC for all the powers.** Keep the metric fixed and put $B=0$ in the residual *formulas* to evaluate $S_{\rm tr}$, not to change the original test (2). For either curved sign (19) would require $A(2C+K)\ge1/2$ and $-AC\ge1/2$, impossible. For either flat sign (15) requires both $2a_\star p(3-p)\ge1$ and $2a_\star p(2p-3)\ge1$. Equivalently,
$$
\boxed{\,3/2<p<3,\qquad a_\star\ge\frac{1}{2p\min(3-p,2p-3)}\,}.
\tag{21}
$$
In (21), $\sup f_R=1-2a_\star\min(p,2)<0$ except at $p=2,a_\star=1/4$, where $f_R\equiv0$ and $S_{\rm tr}=-3\varepsilon h^2g$. Indeed for $p<2$ use $2a_\star p\ge1/(2p-3)>1$ and for $p>2$ use $4a_\star\ge2/[p(3-p)]>1$. The same bounds and $D_\star h^2\ge a_\star$ give $D_\star\sup|R|\ge3$ and $4D_\star\mu^2\ge4$: the derivative bound is at least $2p/(2p-3)$ below two and $2p/(3-p)$ above.

**Equality under both NEC tests.** Each cost is strictly above its floor for $p\ne2$. At two, equality in either requires $D_\star h^2=a_\star=1/4$, hence $|b_\star|\le1/4$. The **original** bracket in (15) is then $4b_\star\xi$. Thus both floors are attained together exactly at
$$
p=2,\qquad a_\star=1/4,\qquad 0\le b_\star\le1/4.
$$
For either base sign, $J=-2b_\star\xi$ has infimum $-2b_\star$ and the transferred integral vanishes throughout this interval. At zero the residual equals the transferred constant and its integral vanishes too. At every positive $b_\star$, including $B=A$ where the bracket is $\xi$, the residual integral is positive despite central saturation. No division by $f_R$ is possible. These bounds concern (15), (19), not arbitrary profiles.

### 6.2. Spatially flat cosmology alone

Let $w(t)>0$ be smooth on the whole cosmic axis with full Euclidean spatial slices. **Assume both (2) and the field equation $S=G$ everywhere.** If $\alpha=0$ and there is a two-sided complete null geodesic with nonzero tangent, then $H\equiv0$. Neither achronality nor integrability is needed here.

Membership alone would give a false statement. In fixed length units take $\alpha=\beta=0$, $w=\cosh t$ and $S=0$. Both $S$ and $S_{\rm res}$ vanish, and (11)–(12) give a complete achronal null geodesic. Yet $H=\tanh t$ and $G_{tt}=3H^2$ is not identically zero.

For a solution, $S_{\rm res}=G-T^Q$ and (7) reduces its NEC to

$$
(4\beta H^2-2)H'\ge0.
$$

For $\beta\le0$ this implies $H'\le0$ at once. If $\beta>0$, put $b=1/\sqrt{2\beta}$. On $-b<H<b$ we have $H'\le0$, so $H$ cannot cross any two levels in this interval upwards: between the last visit to the lower level and the first subsequent visit to the upper one, the mean value theorem would give a positive derivative. Thus $H(t_0)\ge b$ forces $H\ge b$ throughout the past of $t_0$, while $H(t_0)\le-b$ forces $H\le-b$ throughout its future. In the first case $w(t)\le w(t_0)e^{b(t-t_0)}$ for $t\le t_0$; in the second $w(t)\le w(t_0)e^{-b(t-t_0)}$ for $t\ge t_0$.

Either estimate makes $\int w\,dt$ finite at one end. But the time equation for **any** affine null geodesic here is $\ddot t+H\dot t^2=0$, by nullity and the connection in Section 2. Hence $w(t)\dot t$ is a nonzero constant: $\dot t=0$ would force zero tangent. The function $\int_0^{t(\lambda)}w(s)\,ds$ must therefore be affine with nonzero slope on $\mathbb R$, impossible if bounded at either end of the time axis. This excludes $|H|\ge b$ when $\beta>0$, proving $H'\le0$ for all $\beta$.

Now $H(t_0)>0$ bounds $H$ below by $H(t_0)$ throughout the past, and $H(t_0)<0$ bounds it above by $H(t_0)$ throughout the future. The same exponential estimates with $|H(t_0)|$ in place of $b$ exclude both possibilities. Thus $w$ is constant and the total null contraction vanishes. The result for $\alpha=0$, $\beta\ne0$ in Theorem 1 cannot be obtained by changing only the spatially flat scale factor.

The [FRW comparison, §§3.1, 3.3](frw-classification.md#33-comparison-map) gives the stronger analytical staticity region $\alpha=0$ **or** $\beta+9\alpha\le0$ under global residual NEC, full Euclidean slices, the whole cosmic axis and a two-sided complete null geodesic. No coupling or integral premise is needed for that row. Its WEC or DEC row instead uses $\alpha\le0$ **or** $\beta+9\alpha\le0$. Neither is a conclusion of Lemma 3, which tests only a particular family of powers.

**Comparison of diagnostics.** The [v11 companion, §§3.1–3.3, 5.1](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/frw-classification.md#33-comparison-map) bounds the full-flat infimum of $\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$, with $\lambda_i$ the mixed Ricci eigenvalues, between $261/127$ and $2.47975$ under those NEC and completeness hypotheses, varying both coefficients and nonstatic profiles. This is neither the cost nor the admissible set of our power optimization. Its expanding family A at positive coefficients has **zero residual**, not the positive $\Lambda$ in §6.5. Its forced solutions instead prescribe a smooth integrable $N\ge0$ starting at $H=H'=H''=0$. In the outward expanding direction $( -\Pi/3)'=HN$ makes the residual density negative after onset, so WEC and DEC fail despite NEC and SEC.

For example, in its equal-positive-coefficient slow drive put $y=100\tanh(t/(100\sqrt\alpha))$, $\sqrt\alpha H=y^3$. The companion bounds the two scaled **ratios of suprema** by $.08,.0016$, but $\mathcal C_R=12\cdot100^6$ and $\inf J=1-6\cdot100^6$. Moreover $Y=3y^2(1-y^2/100^2)/\alpha$ has a double zero with $Y''(0)=6/\alpha^2$: our undivided second test fails there too. Small derivatives in one convention do not imply joint control in either. These comparisons use the companion's analytical results, not additional chart certificates.

### 6.3. Chart boundaries and natural extensions

**Cosmologies.** The round chart cuts the spatial sphere at the equator. A point sufficiently close to that face can reach it along an outward null ray during a compact cosmic-time interval, hence in finite affine time. A small causal diamond between two events at the same nearby spatial point can contain a sequence approaching the omitted equator: choose half the conformal time separation larger than the distance to the face. Thus the chart is incomplete and not globally hyperbolic despite (12).

On $\mathbb R\times S^3$ the same great-circle line is achronal. Each future segment has $\Delta\theta<\pi/(cw_0)<\pi$, equal to its spherical distance below the antipodal cut. An absolutely continuous timelike shortcut would have spatial length strictly less than that distance. In both this extension and the Euclidean-slice cosmology, a causal curve has spatial speed at most one in conformal time. A finite interior endpoint in time would give a spatial limit by completeness, hence continuation. Cosmic time slices are therefore Cauchy. This argument uses complete spatial slices, not just the finite width of the conformal strip.

**Static charts.** The flat conformal image is a finite-width spatial slab since $w(r)\ge2^{-h/\mu}e^{h|r|}$. The curved image is a spatial wedge of opening $\pi/(cw_0)<\pi$. Both have unrestricted time, so diamonds can accumulate at the omitted optical faces at finite spatial distance. This obstructs global hyperbolicity, not necessarily affine completeness: the flat slab is complete as shown below. A **different** escape occurs at the Poincaré horizon. At fixed $r,z$, the fibre null geodesic $t=Z=e^y$ reaches $Z=\infty$ in finite affine parameter proportional to $\int^\infty dZ/Z^2$; nullity cancels the base acceleration. In the quadric below it reaches $(0,1,0,0)$ for $z=0$, not the timelike conformal boundary.

Extend that fibre to the universal cover of unit $\mathrm{AdS}_3$. In global coordinates its metric is $\sec^2\rho(-d\tau^2+d\rho^2+\sin^2\rho\,d\varphi^2)$, $0\le\rho<\pi/2$, $\tau\in\mathbb R$. To see the embedding, write $Z=e^y$ and on the unit quadric in signature $(-,-,+,+)$ take

$$
\mathcal Q=\left(\frac{1+Z^2+z^2-t^2}{2Z},\frac tZ,\frac zZ,
\frac{1-Z^2-z^2+t^2}{2Z}\right)
=(\sec\rho\cos\tau,\sec\rho\sin\tau,\tan\rho\cos\varphi,\tan\rho\sin\varphi).
$$

Differentiation recovers both fibre metrics. The patch $\mathcal Q_1+\mathcal Q_4>0$ lifts with $\tau=0$ at the centre event of (12); the chosen line has $\mathcal Q=(\cos\theta,\sin\theta,0,0)$, hence $\rho=0,\tau=\theta$. Dividing the extended spacetime metric by $w^2\sec^2\rho$ leaves $-d\tau^2$ plus the spatial metric

$$
d\rho^2+\sin^2\rho\,d\varphi^2+\cos^2\rho\,d\theta^2.
$$

This is the pullback from the unit sphere under $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$. Spatial paths between two points on the line have length at least their spherical distance $|\Delta\theta|<\pi$. A future timelike path has spatial length strictly less than $\Delta\tau=|\Delta\theta|$ in the increasing direction, impossible even after extension. Unwrapping time is essential. Diamonds still accumulate at $\rho=\pi/2$ at fixed $\theta$, so global hyperbolicity fails.

**Completeness and inextendibility.** Both natural extensions preserve (7)–(10) and every local energy test by constant slice curvature; neither extension is assumed in Theorem 1. For any geodesic of constant squared speed $E$, reparametrize its fibre by $d\sigma_f/d\lambda=w^{-2}$. The fibre equation gives a geodesic of $\gamma$ with constant squared speed $E_f$, and

$$
-\varepsilon\dot r^2=E-E_f/w^2,\qquad \ddot r=-\varepsilon HE_f/w^2.
$$

With $w\ge w_*>0$, both $\dot r$ and $\dot\sigma_f$ stay bounded. Over finite parameter intervals the base stays in a compact interval, so the base acceleration stays bounded, and a complete fibre geodesic has position and velocity limits at any finite fibre parameter. Hence the geodesic continues. This applies to every causal type for the two flat models and both extensions: the quadric geodesic equation $d^2\mathcal Q/d\sigma_f^2=E_f\mathcal Q$ has global solutions which lift to the cover.

These complete models have no proper smooth extension into a connected spacetime of the same dimension: join an interior point to a boundary point in a convex normal neighbourhood of the latter and take the first exit at finite parameter. For a $C^0$ extension we still mean a smooth isometric embedding as a proper subset of a connected spacetime of the same dimension, now with continuous nondegenerate Lorentzian metric [19, §3; 25, §2.1]. For the smooth time-oriented full cosmologies the Cauchy argument above gives global hyperbolicity and the geodesic argument gives timelike completeness. These are **hypotheses** of [19, p. 1, Theorem 1], whose conclusion is $C^0$-inextendibility. That theorem does **not** apply to the static models.

**The two complete static domains.** We use Galloway and Ling [25, pp. 4–7, Proposition 2.3, Definition 2.4, Theorem 2.5 and Corollary 2.8], not a result for anti-de Sitter spacetime itself. Write the metric as $\omega^2(-d\tau^2+d\Sigma^2)$ with unrestricted time. For the plane $\tau=t$, $\omega=w$ and $\Sigma$ is the open Euclidean slab. For the lifted wall $\omega=w\sec\rho$ and the spherical map above identifies $\Sigma$ with
$$
\{(z_1,z_2)\in S^3\subset\mathbb C^2:
\Re z_2>|\Im z_2|\cot(\pi\sqrt{K/C}/2)\}.
$$
This intersection of open hemispheres contains no antipodal pair. The short great-circle arc stays inside by its positive sine weights. At any base point the inverse spherical exponential off the antipode therefore takes $\Sigma$ diffeomorphically onto an open star-shaped tangent domain containing zero. Linear interpolation gives the same property for the slab. By Corollary 2.8 the conformal products are future one-connected: any two future timelike curves with the same endpoints are timelike homotopic fixing the endpoints.

Neither optical space is complete, so we prove **future divergence** directly. On any future-inextendible timelike curve let $s$ be elapsed optical time and $d_s$ the spatial distance from its start. Spatial speed is less than one. A fixed nontrivial prefix has elapsed time exceeding spatial length by some $\delta>0$, so $d_s\le s-\delta$ thereafter. If $s\to\infty$, a constant-speed minimizing spatial segment over that time gives Lorentzian distance at least
$$
w_*\sqrt{s^2-d_s^2}\ \ge\ w_*\sqrt{2s\delta-\delta^2}\ \longrightarrow\ \infty .
$$
If $s$ stays bounded, the spatial curve has a limit in the ambient Euclidean space or sphere. An interior limit would give an endpoint. At a slab face $w\to\infty$; on the spherical boundary either $|z_2|=\cos\rho\to0$ or the angle tends to a face and $w\to\infty$. Thus $\omega\to\infty$. Reach each late spatial position $\delta/2$ early along the minimizing segment and wait there. The waiting piece alone has length $\omega\delta/2$. This proves divergence of **distance**, not necessarily of the curve's own length.

Theorem 2.5 now excludes the future timelike boundary; reversing time excludes the past one. Proposition 2.3 requires at least one for any proper extension. This proves $C^0$-inextendibility of the plane and the lifted wall, **not** the Poincaré patch. Both curved chart extensions preserve the chosen integral and the local residual realization. Neither a classification under global hyperbolicity nor a formal extension theorem follows.

### 6.4. Energy conditions and a scalar reconstruction

For any admitted solution, $T^Q_{kk}=G_{kk}-(S_{\rm res})_{kk}\le G_{kk}$, so $|T^Q_{kk}|\ge|G_{kk}|$ wherever $G_{kk}<0$. This compares one contraction, not tensor norms. On the witnesses the null coefficients of $G$ and $T^Q$ are $-2Y$ and $-2Y-N$; a crossing null direction exists at every point. Thus each violates NEC and hence also the weak, dominant and strong energy conditions (WEC, DEC, SEC) at every point. Static fibre-null saturation does not suffice. At the Minkowski control all three zero tensors pass all four tests.

For the residual the orthonormal density and principal pressures are $(\Pi;N-\Pi,N-\Pi,N-\Pi)$ cosmologically and $(N-\Pi;\Pi,\Pi-N,\Pi-N)$ statically. Given $N\ge0$, the WEC, DEC and SEC tests, respectively, are nonnegativity of

$$
(\Pi,\ 2\Pi-N,\ 3N-2\Pi)\quad\text{or}\quad
(N-\Pi,\ N-2\Pi,\ 2\Pi-N).
$$

Here DEC implies WEC. To decide **any** recipe, including curved overlaps, put $z_\star=1-\xi$, $N=n_1z_\star+n_2z_\star^2$ from (15) or (19), and $h_\infty=h$ flat or $c$ curved. Integrating (9) with the end value from (10) gives

$$
\Pi=3h_\infty^2(1-Bh_\infty^2)+
\frac{3h_\infty}{2\nu}(n_1z_\star+n_2z_\star^2/2).
$$

For each test quadratic $a_2\xi^2+a_1\xi+a_0$, check $0,1$ and also $-a_1/(2a_2)$ if $a_2>0$ and the vertex is interior. A negative limit already fails at finite $r$. These are exact global tests, not samples.

For flat rows define $b_\star=Bh^2$, $\Pi_0=3Ah^4p^2$, $N_0=h^2pL_0$. The residual tests below are necessary and sufficient **only on the indicated profiles**. “No” means failure somewhere; “?” means not determined by the hypotheses, not failure. The general-law rows concern solutions of (2) with $G=S$, not a claim of pointwise violations on all such solutions.

| Tensor and case | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| $G$ or $T^Q$, all witnesses with $Y>0,N\ge0$ | no | no | no | no |
| All tensors below, Minkowski control | yes | yes | yes | yes |
| Residual, flat (17) or homogeneous, cosmology | yes | $b_\star\le1$ | $b_\star\le1$ | $b_\star\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual, flat (17) or homogeneous, static | yes | $b_\star\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b_\star\le1$ |
| Residual, curved (20) or homogeneous, cosmology | yes | no | no | yes |
| Residual, curved (20), static | yes | $q_c\le4/3$ or $q_c\ge2$ | $q_c\le5-\sqrt{17}$ or $q_c\ge5+\sqrt{17}$ | no |
| Residual, homogeneous curved, static | yes | yes | yes | no |
| Residual, curved equality in §6.1, cosmology / static | yes / yes | yes / no | yes / no | no / yes |
| Residual, flat equality interval after (21), cosmology / static | yes / yes | yes / no | yes / no | no / yes |
| Residual, flat cosmology $p=p_\star$, $\alpha=\beta>0$, $b_0\le b_\star<1$ | yes | yes | yes | no |
| Residual, slow controls of §6.1, cosmology / static | yes / yes | no / yes | no / yes | yes / no |
| $S_{\rm tr}$, flat satisfying (21), cosmology / static | yes / yes | yes / no | yes / no | no / yes |
| $S_{\rm tr}$, other flat powers or curved profiles (19) | no | no | no | no |
| $Q_1$, witnesses (15), (19) | $A=0$ | $A=0$ | $A=0$ | $A=0$ |
| $Q_3$, same, cosmology | $B\le0$ | $B=0$ | $B=0$ | $B\le0$ |
| $Q_3$, same, static | $B\le0$ | $B\le0$ | $B\le0$ | $B=0$ |
| Residual, general law | yes | ? | ? | ? |
| $G$ or $T^Q$, general law | ? | ? | ? | ? |
| $S_{\rm tr},Q_1,Q_3$ separately, general law | ? | ? | ? | ? |

For the two cosmological saturations in §6.5, $S_{\rm tr}$ has the same null coefficient as $-\beta H^{(3)}$, namely $-4\beta XY<0$ wherever $X>0$. At either saturation $S_{\rm res}=-\Lambda g$ passes NEC, WEC and DEC but fails SEC; $G+\Lambda g=T^Q$ fails all four. No microscopic interpretation is needed for these tests.

**Transferred tensor.** In (21) let $L_{\rm tr}=L_0+\xi(L_1-4b_\star-L_0)$ and $P_{\rm tr}=(S_{\rm tr})_{rr}$. Conservation gives $P_{\rm tr}/h^2=3+3(1-\xi)[L_{\rm tr}+L_{\rm tr}(1)]/4$. For $D_{\rm tr}=2P_{\rm tr}/h^2-p(1-\xi)L_{\rm tr}$,
$$
\partial_\xi D_{\rm tr}=(p-3)L_{\rm tr}-p(1-\xi)\partial_\xi L_{\rm tr}.
$$
If $L_{\rm tr}$ is nondecreasing this is nonpositive; otherwise $\partial_\xi^2D_{\rm tr}=(2p-3)\partial_\xi L_{\rm tr}<0$. Both endpoints, $2p[1+a_\star p(2p-3)]$ and $6$, are positive. This proves cosmological DEC and static SEC. The limiting base component $3h^2>0$ and vanishing null sum exclude cosmological SEC and static WEC. This includes the homogeneous flat choice ($L_{\rm tr}=26/3+64\xi$) and the $p_\star$ family precisely for $b_\star\ge b_N$. For (17) the transferred NEC holds exactly for $A>0$: then $p>2$ puts the transferred end bracket above the centre; for $A<0$ it is negative.

**Separate model terms.** The base and null entries of $Q_3$ are $(3BX^2,-4BXY)$. For $B>0$ there is a negative null sum wherever $X>0$; for $B<0$ the signs in the table follow by substituting these two entries for $\Pi,N$. At the flat centre $Q_3=0$ so $Q_1$ must supply the negative model contraction. In (19) its null coefficient divided by $Y$ is $-4A[(2C+K)-(3C+K)\xi]$, changing sign unless $A=0$. A zero contribution passes all tests.

**Flat residual.** With $L=(1-\xi)L_0+\xi L_1>0$, $\Pi_\xi=-3h^2L/2$, $N=h^2p(1-\xi)L$ and $\Pi_\infty=3h^2(1-b_\star)$. For $p>2$, both $3N-2\Pi$ and $N-\Pi$ are concave if $L$ increases, decreasing otherwise. For $A<0$, $\Pi$ starts negative and decreases. For $A>0$, $p<3$ and $2\Pi_0-N_0=h^2p[2+(4p-6)Ah^2p]>0$; $2\Pi-N$ is concave if $L$ decreases, decreasing otherwise. These endpoint checks give the (17) and homogeneous flat rows.

On the separate equality interval after (21),
$$
0\le N/h^2=8b_\star\xi(1-\xi)\le1/2,\qquad
\Pi/h^2=3-3b_\star\xi^2\ge9/4 .
$$
Thus the residual and $S_{\rm tr}$ both pass NEC, WEC and DEC but not SEC cosmologically, NEC and SEC only statically. $G,T^Q,Q_1$ each fail all four on both signs. $Q_3$ passes all four at $b_\star=0$ because it vanishes, and fails all four for $0<b_\star\le1/4$ by its off-centre null sign. At the right endpoint $N/h^2=2\xi(1-\xi)$, not identically zero.

The slow countercase $p=1/5$ is **outside** those flat rows. There $(\Pi_0,N_0)/h^2=(6/25,62/125)$ and $\Pi_\infty<0$. For $m_\star=1,3$,
$$
(m_\star N-2\Pi)_\xi/h^2=(3-m_\star p)L+m_\star p(1-\xi)L_\xi.
$$
Both derivatives are positive since $L\ge46/25$ and $L_\xi=-16/25$, and both tests start positive. For $h^2=1/p$ at sufficiently small positive $p$, $L$ is positive and increasing, so the derivatives are again positive and $N_0-2\Pi_0=h^2p(4-4p)>0$. In both cases the residual passes NEC and SEC but not WEC or DEC cosmologically; statically it passes NEC, WEC and DEC but not SEC.

**Curved choices.** For (20), write $M=q_c(1-\xi)+4\xi/q_c$. Then
$$
N/K=(1-\xi)M,\qquad \Pi_\xi/K=-3M/2,\qquad
\frac{\Pi_0}{K}=\frac{q_c^2+10q_c-8}{4q_c},\qquad
\frac{\Pi_\infty}{K}=-\frac{q_c^2-5q_c+10}{2q_c}<0.
$$
Thus cosmological WEC and static SEC fail. The cosmological SEC expression has derivative $3K(1-\xi)M_\xi$ of fixed sign and positive endpoints (centre value $K[5(q_c-1)^2+3]/(2q_c)$). Static DEC reduces to the centre since $(N-2\Pi)_\xi/K=2M+(1-\xi)M_\xi>0$ and $(N_0-2\Pi_0)/K=(q_c^2-10q_c+8)/(2q_c)$. For static WEC,
$$
(N-\Pi)/K=-\Pi_\infty/K-2z_\star/q_c+(q_c-4/q_c)z_\star^2/4.
$$
For $q_c\le\sqrt8$ this is minimized at $z_\star=1$ with value $(3q_c-4)(q_c-2)/(4q_c)$. Otherwise the vertex gives $[q_c^2-5q_c+10-8/(q_c^2-4)]/(2q_c)>0$, since the quadratic is at least $15/4$ and the subtraction is below $2$. This proves the thresholds, including equality; $A=0$ gives $q_c=1$, $B=-9A$ gives $2/5$. In the homogeneous curved choice $BK=4$, $|AK|<2/3$, so $\Pi_0/K=3(1+3AK-BK)<0$ and $\Pi$ decreases. The separate equality row follows from the constant multiple of $g$ found in §6.1.

**What can be realized?** For (17), (20) and the homogeneous choices both brackets are strictly positive, including the limiting endpoint. Define $\psi'=\sqrt N$ and $V(\psi(r))=\varepsilon(\Pi-N/2)$. Then

$$
d\psi\otimes d\psi-g\big[(\nabla\psi)^2/2+V\big]
=N\,dr^2+\varepsilon(N-\Pi)g=S_{\rm res}.
$$

Since $\psi'\ne0$, (9) yields $V_{,\psi}=-\varepsilon(\psi''+3H\psi')=\Box\psi$. Inversion gives a smooth potential on the open field range. At either end, $N$ is $e^{-2\nu|r|}$ times an analytic function of $e^{-2\nu|r|}$ positive at zero. Consequently $\psi$ has a finite limit and differs from it by an analytic function of $e^{-\nu|r|}$ with nonzero linear term. The potential thus extends smoothly past both limits. Differentiating before taking the limits, $\psi''/\psi'\to\mp\nu$, $\psi'''/\psi'\to\nu^2$, $H\to\pm h_\infty$ and $H'\to0$ as $r\to\pm\infty$, so
$$
V_{,\psi}\to0,\qquad
V_{,\psi\psi}=-\varepsilon\left(\frac{\psi'''}{\psi'}+3H'+3H\frac{\psi''}{\psi'}\right)
\longrightarrow\varepsilon\nu(3h_\infty-\nu).
$$
For cosmological $p=7/2$ this gives $-7h^2/4$, versus $8h^2/9$ at $p=8/3$. These are potential curvatures, not a mode or stability calculation. This constructs a canonical scalar **for the residual of each strict profile**, not a fixed universal potential, a source for $T^Q$ or a compatible Hadamard state. It does not refute [1].

### 6.5. Two conditional vacuum comparisons

Theorem 1 does not require a state. That does not rule out a state interpretation of an individual solution. At both cosmological saturations below the residual is just a positive cosmological constant on the matter side. Thus the equation to compare is $G+\Lambda g=T^Q$; the null average is the same on both sides and equals the negative total average. The value of $\Lambda$ is chosen **separately** in each case.

**Closed slices: what the Maxwell formula would give.** Use the full $\mathbb R\times S^3$ extension, not a vacuum defined by boundary data at the equator. Gao, Anderson and Link [5, pp. 9–10, 14–15, (2.13a,b), (3.1a,b) and footnote 1, (4.1)–(4.3b)] open §IV with scalar fields but explicitly list spin one in (4.3). We **substitute in that formula**. Their expanded tensors are $H^{(1)},-H^{(3)}$; with $G_{\rm N}$ restored, $(\alpha,\beta)=\kappa(\alpha_q,\beta_q)$. Set the **additional** radiation to zero, with no extra gravitational $R^2$ coupling. For $N_v>0$ Maxwell fields alone this gives $(\alpha,\beta)=(12,62)N_v d_0$.

To solve the unreduced equation, set both brackets of (19) to zero. The end fixes $C=1/[2(\beta-\alpha)]$; the centre gives $x_c=(\beta-3\alpha)/(\beta+\alpha)$. Hence
$$
x_c=\frac{13}{37},\qquad
\alpha C=\frac3{25},\qquad \beta C=\frac{31}{50},\qquad
\Lambda=\Pi=3C(1-\beta C)=\frac{57}{50}C .
$$
Indeed $N\equiv0$ makes $\Pi$ constant by (9), and the limit in (10) fixes that constant. Thus $T^Q_{tt}=3X-\Lambda$ and $\operatorname{tr}T^Q=4\Lambda-6F$, precisely the density and trace required in [5, (3.1a,b)] after absorption. Isotropy fixes every spatial component, including at $H=0$. This is a tensor match, not just a trace match. A conserved isotropic traceless difference would have density proportional to $w^{-4}$ and pressure one third of it; the density equation leaves no such addition here.

The spacetime is **not** the de Sitter ansatz [5, (4.4)–(4.5c)]: $X$ runs from $K$ towards $C$, with $Y>0$. We use their constant-curvature equation only to compare the two asymptotic ends, where $Y\to0$ and $X\to X_\infty=C$. For this limiting squared rate [5, (4.6a,b)] becomes
$$
X_\infty=\frac{1\pm\sqrt{1-4\beta\Lambda/3}}{2\beta}.
$$
Here $\beta C=31/50>1/2$ selects the **upper** root (the other gives $19/50$ after multiplication by $\beta$). The paragraph following (4.6) rejects the upper root because it diverges as $\beta\to0$ at fixed $\Lambda$. Our tuning instead keeps $\beta\Lambda$ fixed; it provides no perturbative selection or regular classical limit. The line has (18) even on the full sphere, with conformal duration $\pi\sqrt{13/37}<\pi$. The infima of $(f_R,J)$ are $(13/25,-18/25)$, and the two coefficient-scaled suprema are $(186/25,62/25)$. Both Planck tests are below one exactly for $N_v>216\pi/5$, i.e. at least 136, without lowering either coefficient-scaled value.

**Cylinder control and state assumption.** Zero additional radiation does **not** mean zero vacuum energy. At constant round radius $w$, $Y=-X=-w^{-2}$ and (10) gives $T^Q_{tt}=3(\alpha+\beta)/w^4$. Per vector this is $222$ or $132$ in units $d_0/w^4$ for $+12$ or $-18$. Altaie [26, pp. 5, 8, (2)–(4), (14)–(16)] uses signature $+---$ with unit lapse and quotes the zero-temperature photon density $11/(240\pi^2w^4)$. Multiplying by $\kappa$ gives **132**, a numerical match, not identification of the full prescription. Keeping the old $222$ while switching to $-18$ would manufacture a **positive** offset of $90$, exactly the subtraction difference. The [FRW comparison, §5.3](frw-classification.md#53-scheme-before-scale) considers the opposite switch; [17, after (3.5)] already includes a vacuum contribution in the closed radiation reference.

On this control $G$ passes all four tests. Each of $T^Q,Q_1,Q_3$ is radiation, passing all four iff $\alpha+\beta,\alpha,\beta$, respectively, is nonnegative, otherwise failing all four. For the residual put $s_c=(\alpha+\beta)/w^2$; for $S_{\rm tr}$ put $s_c=\alpha/w^2$. Then $(\rho_{\rm cyl},p_{\rm cyl})=(3-3s_c,-1-s_c)/w^2$, so each of NEC, WEC and DEC holds iff $s_c\le1/2$, and SEC iff $s_c\le0$. Here $D_\star|R|=6D_\star/w^2$, $Y''=0$, $f_R=1-2\alpha/w^2$ and $J=1-2(\alpha+\beta)/w^2$. A large cylinder can pass both scale tests but a null geodesic on the full sphere loses achronality beyond the antipode.

**Maxwell state transport.** Write $g=w^2g_c$ on the open conformal interval times $S^3$, with $g_c=-d\theta^2+d\Omega_3^2$. This interval embeds causally convexly in the unit cylinder; both spaces are globally hyperbolic, oriented and time-oriented, with $H^1=H^2=0$ in de Rham cohomology. For the embedding into the cylinder the conformal factor is $1/w$. Dappiaggi and Siemssen [32, pp. 3–4, (2.1)–(2.4); pp. 11–12, Definitions 3.8–3.9, Proposition 3.10] give the weight $-2$ push-forward on compactly supported co-closed one-forms. Explicitly, extending tests by zero,
$$
\mathcal A_g(f)\longmapsto\mathcal A_c(w^2 f),\qquad
\mathcal F_g(h_2)=\mathcal A_g(\delta_g h_2)\longmapsto
\mathcal A_c(\delta_c h_2)
$$
for compactly supported two-forms $h_2$, since the four-dimensional Hodge star on two-forms has weight zero.

To check the commutator without mixing propagator signs, use Fewster and Pfenning [27, pp. 3–7, (22)–(24), (29)–(31), M1–M4] **on both sides** with signature $+---$ (negate both metrics), wave operator $-(d\delta+\delta d)$, advanced minus retarded and commutator $-i$ times the paired propagator. A common signature flip reverses both codifferentials, not the weights. Co-closure follows by pairing with exact tests, since the integrated one-form pairing scales by $w^2$. Also $w^2\delta_g d=\delta_c d$. For either support direction the cylinder solution of $-\delta_c d$ with source $w^2 f$ restricts to a solution with source $f$ on the strip. Its difference from the strip Lorenz-gauge solution has closed and co-closed **field strength**, hence zero field strength by wave uniqueness with vanishing past or future data. The potential difference is exact by $H^1=0$ and drops out against co-closed tests. This proves preservation of the paired propagator and the field relations without assuming the gauge itself is conformally invariant.

Thus we use [32] for the **test map**, not to identify two commutator conventions. In particular the verbal order of the fundamental solutions in [32, p. 3] does not set the sign here: [27, (22)–(23)] uses past support minus future support, with the propagator acting on the second test in M4.

Pull back the transverse-mode vacuum [27, pp. 8–9, 12, (36), (38), §IV.C (67)–(69)]. The sphere is compact with trivial first homology. Positivity passes to the pullback. Rotations preserve each transverse frequency space; in (67) the spectral weight $1/(2\omega_{\rm T})$ is constant **within that space**, so rotating its orthonormal basis leaves the sum unchanged. It is the conformal test factor $w^2$, not the spectral weight, that varies with time alone.

To check the potential Hadamard condition, smoothly splice the factor to one in the past on the same strip, retaining $w$ on a later open interval. Pull back the **same** cylinder state. In a causal normal neighbourhood of an early Cauchy sphere its co-closed tests have the cylinder two-point function, so [27, Appendix A, Theorem A.1, pp. 22–23, (A2)] gives a Hadamard state on the spliced strip. In a sufficiently small common later Cauchy neighbourhood its Hadamard bisolution represents the original state's co-closed data; apply the theorem again. This does not infer a potential bisolution merely from a field-strength wavefront bound.

**What remains conditional.** Aros et al. [33, pp. 3, 5, (7), (13)–(17)] compare a Euclidean cylinder to flat space with zero vacuum energy. In their conformally flat convention $(4\pi)^2\langle T\rangle=-a_4 E_4+g_4\nabla^2R$, the unit-radius energy scales to $wE_0=3(a_4+g_4/2)/4$. Inserting [12, p. 7, (2.3)–(2.8) and following text] gives $a_4=31/180$, $g_4=v_{\rm vec}/180$, hence $wE_0=37/240$ or $11/120$. Dividing by $2\pi^2w^3$ and absorbing $\kappa$ reproduces $222$ or $132$ above. This is a conformal field theory calibration, **not** a derivation of the absolute Lorentzian stress of the transported state. Nor does extending a conformal net given a representation and invariant cyclic vector [28, pp. 11–13, (1.6), Lemma 1.9 and Proposition 1.10] supply that identification.

**Two distinct questions.** We can **choose** a subtraction on physical strengths and ask what expectation it gives. To infer the same answer from an independently specified gauge-fixed theory requires its state Ward identity and cancellation of the gauge-breaking and ghost terms [27, p. 8, remark (d)], as well as matching finite terms. Invariance of the state alone answers neither question. For the first, the cylinder argument needs a conserved Lorentzian expectation, covariant under isometries and local in the metric and state: agreement on an open neighbourhood must give the same expectation there. It also needs the absolute cylinder value for this vacuum and the indicated trace on every splice with fixed gravitational terms.

Given those hypotheses, spatial symmetry makes the difference from (1) isotropic. Its vanishing trace and conservation give $\partial_\theta(w^4\Delta\rho)=0$. The cylinder past fixes zero, and agreement on the later interval transfers the result to the target. Alternatively, if the same physical reference on a full de Sitter strip is de Sitter invariant, a time-translated de Sitter collar can replace the cylinder past: on de Sitter the difference is proportional to $g$ by isotropy under the Lorentz group, hence zero by trace. Stationarity of the cylinder kernel permits the translation; locality transfers the value to the collar. This removes a separate cylinder input **only under the stated symmetry and stress hypotheses**. Assigning (1) to a reference and adding the classical polarization of smooth strength differences, as in the [closed comparison, §4.2 (8a)](closed-frw-rigidity.md#42-state-and-coefficient-restrictions), does not derive its curvature coefficients.

**A necessary Maxwell density test away from the cylinder.** There is a more restrictive comparison than matching the trace or a static energy. Use one vector, signature $-+++$, and $8\pi^2$ times physical stress in this calculation. In Belokogne and Folacci [37, pp. 7–9, 12–16, (59), (68), (80)–(81), (103a), (111a), (114a), (120), (125)–(130)] compare the **separated** Maxwell expression (129) with the classical vector part (114a) at zero mass, not the limit of the entire massive stress (123), which also contains a scalar. Use the half-anticommutator, one fixed log length and no optional finite terms. The state-dependent terms cancel in the subtraction. With $V^{\rm A}_{ab}=v^{\rm A}_{1ab}$ and $v_{\rm aux}$ the **minimally coupled** auxiliary coefficient, the geometric terms change from $6V^{\rm A}_{ab}-3g_{ab}\operatorname{tr}V^{\rm A}$ to $2V^{\rm A}_{ab}-g_{ab}(3\operatorname{tr}V^{\rm A}/2+v_{\rm aux})$. Thus the correction to the classical strength contraction of the regular vector part is
$$
Q^{\rm geom}_{ab}=-4V^{\rm A}_{ab}
 +g_{ab}\left(\tfrac32\operatorname{tr}V^{\rm A}-v_{\rm aux}\right).
$$
Here (114a) already uses the vector wave identities. This subtraction compares expressions under their hypotheses; it does not construct the required gauge representative.

For reproduction, [37, p. 8, (72d), (74c)] at zero mass gives
$$
\begin{aligned}
720v_{\rm aux}&=6\Box R+\tfrac52 R^2-R_{ab}R^{ab}+R_{abcd}R^{abcd},\\
V^{\rm A}_{ab}&=g_{ab}v_{\rm aux}
 -\tfrac1{24}(\Box R_{ab}+R R_{ab})
 +\tfrac18 R_a{}^cR_{cb}-\tfrac1{48}R_{acde}R_b{}^{cde}.
\end{aligned}
$$
The trace of $Q^{\rm geom}$ is $2\operatorname{tr}V^{\rm A}-4v_{\rm aux}$. In conformal flatness this is $[62(R_{ab}R^{ab}-R^2/3)-18\Box R]/360$, agreeing with (130): **$-18$, not $+12$**. For the density, the connection in §2 gives $\nabla_i R_{jt}=2HYg_{ij}$, hence
$$
(\Box R)_{tt}=3\big((X+Y)''+3H(X+Y)'\big)-12H^2Y,\qquad
R_{tcde}R_t{}^{cde}=-6(X+Y)^2 ,
$$
where the first left side denotes the rough wave operator on the Ricci tensor. Using $X'=2HY$ gives
$$
Q^{\rm geom}_{tt}=\frac{7F''-19HF'}{40}
 +\frac{31}{60}X(X+Y)+\frac{Y^2}{4}.
$$
In particular this correction is $1/4$ on the unit static cylinder despite zero trace there. If (129) gives the transported vacuum stress with **no** extra radiation, then the regular double curl contracted for energy, denoted $\rho_{\rm curl}$, must satisfy
$$
\begin{aligned}
\rho_{\rm curl}
&=\frac{-18(6HF'-3FY)+186X^2}{360}-Q^{\rm geom}_{tt}\\
&=-\frac7{40}(F''-HF')-\frac{13}{60}XY-\frac1{10}Y^2 .
\end{aligned}
$$
This is a **target**, not a calculation from the state. We next specify the operation and compute it without using that target.

#### A fixed subtraction on physical strengths

Use $\sigma_g$ equal to half the signed squared distance, negative timelike. In a convex normal neighbourhood put
$$
\mathscr H_{\rm A}=\frac{\Delta^{1/2}P}{\sigma_g}
 +\mathscr V^{\rm A}\log(M_{\rm H}^2|\sigma_g|),\qquad
\mathscr V^{\rm A}=\sum_{j=0}^n \sigma_g^j\mathscr V^{\rm A}_j .
$$
Here $P$ transports from the primed point with the first index lowered, $\Delta$ is the van Vleck determinant and $M_{\rm H}$ is a fixed inverse length. Use the real symmetric Hadamard boundary value, not a pointwise inverse on the cone. For $\mathscr H_{\rm s}$ replace $P$ by 1 and use the minimal scalar log. These are $8\pi^2$ times the singular halves of the anticommutators [37, pp. 5–8, (35)–(39), (43), (59), (68), (70)]. Take $n\ge4$ sufficiently high for a $C^3$ potential remainder. No smooth term is included.

Let $\mathscr K$ denote the ordered physical strength two-point distribution in ordinary units. Our convention is
$$
\begin{aligned}
\mathscr B&=8\pi^2\operatorname{Re}\mathscr K-d_xd_{x'}\mathscr H_{\rm A},\\
\mathscr T_{ab}&=\mathscr C_{ab}[\mathscr B]+Q^{\rm geom}_{ab},\\
\mathscr C_{ab}[\mathscr B]&=
 \tfrac12 g^{ij}\big([\mathscr B_{ai\,b'j'}]+[\mathscr B_{bi\,a'j'}]\big)
 -\tfrac14g_{ab}g^{ik}g^{jl}[\mathscr B_{ij\,k'l'}].
\end{aligned}
$$
Brackets identify primed indices **after** taking derivatives and restricting the regular tensor to the diagonal. In particular $\rho_{\rm curl}=\mathscr C_{tt}[\mathscr B]$. The correction is added **once**, not to (129) again. Fix the Einstein and cosmological terms and set the optional finite tensors of [37, (133)] to zero.

**Ordering test.** For any potential kernel $L_{ij'}$ our double curl is
$$
\partial_a\partial_{b'}L_{ij'}-\partial_a\partial_{j'}L_{ib'}
-\partial_i\partial_{b'}L_{aj'}+\partial_i\partial_{j'}L_{ab'} .
$$
Keep both crossed terms, or symmetrize the free stress indices when using twice one ordering at coincidence on an exchange-symmetric kernel. Compare the parentheses in [37, p. 11, (93a)] with (103a)–(104a) on p. 12. Exchange of the two fields alone is **not** symmetrization in $a,b$ of a single ordered term. On a flat diamond take a spatial potential $A_i=(M_z)_{ij}x^j$, $A_t=0$, with $M_{12}=M_{23}=1$ the only nonzero entries of $M$ and $M_z=(M-M^T+z(M+M^T))/2$. The parameter adds a gradient of a harmonic quadratic. All these are divergence-free waves with identical strength. On the smooth product $A\otimes A$, using $-2M_z^2$ instead of $-M_z^2-(M_z^T)^2$ for the crossed pair gives stress entries $13,31$ equal to $-1-z,-1+z$ instead of $-1,-1$. This distinguishes readings of an operator, not author intent. It is invisible in the energy component. We use the symmetric operation throughout, including the comparison of (114a) and (129).

**Domain of this calculation.** Require a local one-form wave-bisolution representative on co-closed data with the above Hadamard singularity, and source-free physical strengths in **both** slots. These are not positivity or Ward assumptions on an auxiliary scalar. Equation (38) of [27] tests the representative on two codifferentials; hence its double curl is the physical distribution, independent of the lift. Subtraction then leaves a $C^1$ double curl with a direction-independent limit. Smooth physical differences at fixed prescription give exactly the polarized classical stress, by linearity. Local agreement of metric and strength kernels suffices; the singular coefficients are local and isometry covariant.

For the round pullback the reason to expect this domain is stronger than a wavefront inclusion. In [27, pp. 10–12, Theorem IV.1 (44), (67)–(69)] the minus in the indefinite mode sum cancels the negative spatial pseudo-norm, leaving positive transverse weight $1/(2\omega_{\rm T})$; the zero-frequency time mode is omitted. In our signature the leading spatial pole is positive spacelike. Its normalization can also be tested by the leading strength singularity below. With this pole, wave transport fixes the log coefficients. On a cylinder past one may propagate the representing Cauchy data of both slots, using the null wavefront (34) to restrict to spacelike surfaces. The de Rham wave intertwines with $d$; the transported strengths are themselves wave bisolutions by the middle-degree Maxwell equations. Agreement on the early collar squared propagates by uniqueness, first smearing one variable in the collar and then the other. For propagation of **form** see [27, Theorem A.1] and [40, pp. 21–25, Definition 5.1, Theorem 5.5]: a wave bisolution modulo smooth terms with Hadamard form on a causal normal neighbourhood of a Cauchy surface, not a lift inferred from a strength wavefront bound. We use this propagation statement, not an independent numerical normalization from [40]. The comparison below explicitly requires the common normalized local form on each splice.

#### Conservation in this convention

Here is a local divergence check that does not assume a state Ward substitution. Write $\mathscr P=\Box-\mathrm{Ric}$ on one-forms, $\Box$ on scalars, $\mathscr R=\sigma_g^{;i}\nabla_i$ and, on pairs $L=(L^{\rm A},L^{\rm s})$,
$$
(\mathscr D L)_{c'}=\nabla^i L^{\rm A}_{ic'}+\nabla_{c'}L^{\rm s},\qquad
(\mathscr S L)_{c'}=\sigma_g^{;i}L^{\rm A}_{ic'}+\sigma_{g;c'}L^{\rm s}.
$$
Use paired transport coefficients $\mathfrak a_0=\Delta^{1/2}(P,1)$,
$\mathfrak a_{j+1}=(-2)^{j+1}j!(\mathscr V^{\rm A}_j,\mathscr V^{\rm s}_j)$. By [37, (39), (43); 39, pp. 12–14, (96)–(98), (118)–(120)] at zero mass in Feynman gauge,
$$
(\mathscr R+(\Box\sigma_g-4)/2+j)\mathfrak a_j=\mathscr P\mathfrak a_{j-1}\qquad(j\ge1).
$$
Use reciprocity **before differentiation**: [38, pp. 1–2, Theorem 1; p. 5, (4.13)–(4.16)] applies after factoring out volume and transport, with real metric connection and self-adjoint endomorphism $-\mathrm{Ric}$ or zero. The fibre metric need not be positive.

In fact $\mathscr D\mathfrak a_j=\mathscr S\mathfrak a_{j+1}/2$. Apply $\mathscr D$ to the formal series $q^{-2}e^{-\sigma_g/(2q)}\sum q^j\mathfrak a_j$. The extra leading term vanishes since $\mathscr S\mathfrak a_0=0$. Divergence intertwines the unprimed waves and the primed scalar gradient commutes with the unprimed scalar wave. Thus the difference coefficients satisfy the same scalar transport recursion, with homogeneous leading transport and zero initial coincidence by the vanishing first jets of volume and transport. Radial uniqueness gives zero successively. This is formal coefficient algebra, not a Lorentzian heat evolution or a state identity; compare the **supported inverse** identity [39, p. 4, (20)–(23)].

Put $\mathscr A=\mathscr V^{\rm A}_1$, $\mathfrak b=\mathscr V^{\rm s}_1$, still bitensors. Cancelling poles and telescoping the logs gives the following jets:
$$
\mathscr D(\mathscr H_{\rm A},\mathscr H_{\rm s})\ \sim_2\ \mathscr S(\mathscr A,\mathfrak b),\qquad
\mathscr P\mathscr H_{\rm A}\ \sim_1\ 6\mathscr A+2\mathscr R\mathscr A .
$$
Here $\sim_j$ retains derivatives through order $j$ at coincidence. Indeed $\mathscr D\mathfrak a_0=-\mathscr S(\mathscr V^{\rm A}_0,\mathscr V^{\rm s}_0)$, and applying the wave to the log gives $(\Box\sigma_g-2+2\mathscr R)\mathscr V^{\rm A}/\sigma_g$ besides the undifferentiated log. Use $\Box\sigma_g=4+O(|x-x'|^2)$. The remaining smooth terms start in degrees three and two respectively; log errors have factors $\sigma_g^n\log|\sigma_g|$ with smooth coefficients. Differentiate these expressions off the cone in a timelike subcone with $|\sigma_g|$ bounded below by a positive multiple of squared coordinate separation. The indicated derivatives of the errors vanish there. We take the actual limit on the regular kernel, not by differentiating an unspecified radial error across the cone.

By closure and exchange the derivative on the second slot of the quadratic contraction cancels the trace derivative: the divergence is $[\nabla^a\mathscr B_{ai\,j'}{}^{i'}]$ contracting $i,i'$. Thus take $[\nabla_{j'}Z_i{}^{i'}-\nabla^{i'}Z_{ij'}]$ with
$$
Z_{ic'}=-(\mathscr P\mathscr H_{\rm A})_{ic'}+\nabla_i\mathscr D(\mathscr H_{\rm A},\mathscr H_{\rm s})_{c'} .
$$
Only **inside this primed curl** may we discard the full source-free strength term and add the primed scalar gradient. Define $\mathscr T_1=\operatorname{tr}[\mathscr A]$, $\mathscr M_j=[\nabla^i\mathscr A_{ij'}]$, $\mathscr N_j=[\nabla^i\mathscr A_{ji'}]$. Reciprocity and the $j=2$ transport identity give
$\mathscr M+\mathscr N=\operatorname{div}[\mathscr A]$, $\mathscr M=-dv_{\rm aux}/2$.
The negative wave term contributes $-2d\mathscr T_1+6\mathscr N-2\mathscr M$ using $[\nabla_{j'}\sigma_g^{;k}]=-\delta_j^k$. For the gradient term the mixed derivative of the radial pair is
$$
[\nabla_{j'}\mathscr A_{ic'}]-[\nabla_i\mathscr A_{jc'}]
 -g_{ic}\partial_j v_{\rm aux}/2+g_{jc}\partial_i v_{\rm aux}/2 .
$$
The two contractions give $d\mathscr T_1/2-\mathscr N-3dv_{\rm aux}/2$ and $\mathscr N-\mathscr M$. Subtracting the latter and adding the wave term gives
$$
\operatorname{div}\mathscr C[\mathscr B]=4\operatorname{div}[\mathscr A]
 -3d\mathscr T_1/2+dv_{\rm aux}=-\operatorname{div}Q^{\rm geom}.
$$
This proves conservation **under the local hypotheses above**. Neither summand is separately assumed conserved. No positivity, commutator or two-point function for a ghost has been used.

#### Direct comoving tests

Use a fixed spatial reference of sectional curvature $\mathfrak k$ and normalize $a(t)=w(t)/w(t_m)$ to one at the event under study, so $\mathfrak k=1/w(t_m)^2$ on the round slice. Hold that normalization and the reference fixed while varying both endpoints $t_\pm=t_m\pm s/2$. Write $a_\pm=a(t_\pm)$, $W_b=a_+a_-$, $I_{b,q}=\int_{t_-}^{t_+}a^{-q}dt$ and $\partial_\pm=\tfrac12\partial_{t_m}\pm\partial_s$. For a single electric and complementary magnetic component **sum**, take both coordinate curls before converting to orthonormal frames. Multiply the result by $3/2$ for energy. The full pair, before subtraction, is
$$
\frac{16}{[\sqrt{W_b}\,2\sin(\sqrt{\mathfrak k}I_{b,1}/2)/\sqrt{\mathfrak k}]^4}.
$$
Indeed [27, pp. 19–21, (116)–(122), (135)] gives two transverse families, frequency $n$ on the unit sphere, multiplicity $n^2-1$ each for $n\ge2$. In energy units here the damped sum is $4\sum(n^3-n)z^n=24z^2/(1-z)^4$ with $z=\exp(-i\sqrt{\mathfrak k}I_{b,1}-\epsilon)$. Take its real boundary value away from coincidence, scale by $\mathfrak k^2/W_b^2$ and divide by $3/2$. The flat expression is the continuous limit. This is a physical strength sum, not a sum over three polarizations.

**Static check.** For the unit sphere put $d_s=\chi/\sin\chi$, with $\chi$ the spatial distance. The pole is $d_sP/\sigma_g$. In spatial frames identified by parallel transport with radial unit $n_r$, [37, (39b)] gives
$$
\mathscr V^{\rm A}_{0,tt'}=d_s/2,\qquad
\mathscr V^{\rm A}_{0,\rm space}P^{-1}
=\frac{I}{1+\cos\chi}+\left(\frac1{1+\cos\chi}-\frac{d_s}{2}\right)n_r\otimes n_r.
$$
For unit positions $x,y$, transport sends $v$ at $y$ to $v-(x+y)(x\cdot v)/(1+x\cdot y)$. Its radial derivative is zero and each transverse derivative is a rotation generator of magnitude $\tan(\chi/2)$ in that radial plane. Summing squares gives $-\tan^2(\chi/2)(I+n_r\otimes n_r)$ for the rough Laplacian times inverse transport (the skew part vanishes by transverse symmetry). Since $\Delta_{S^3}d_s=d_s$, twice the radial derivative of $\chi\mathscr V^{\rm A}_{0,\rm space}P^{-1}/d_s$ is $I+\tan^2(\chi/2)(I+n_r\otimes n_r)$. Integration gives the displayed regular solution.

In independent spatial normal coordinates the mixed transport derivative is
$[\partial_i\partial_{j'}P_{kl'}]=(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})/2$ by differentiating the chord formula. In particular the magnetic crossed entry $\partial_j\partial_{k'}P_{kj'}$ for distinct $j,k$ is **$-1/2$**. With $24V^{\rm A}=\operatorname{diag}(-3,1,1,1)$ and $v_{\rm aux}=1/8$, each pole curl gives $8/s^4-2/(3s^2)$. The spatial leading log in identified frames is $I/2+\chi^2(I/8+n_r\otimes n_r/24)+O(\chi^4)$. Including $\sigma_g\mathscr A$, the undifferentiated magnetic log cancels between equal diagonal and crossed coefficients $-1/4-1/24$; the electric combination is $1/24-1/6+1/8=0$. Derivatives **of** the log add $2/s^2$ each with constants $1/4,-1/12$ respectively for electric, magnetic. The energy subtraction therefore has constant $1/4$. The full energy has constant $11/30$, leaving $7/60$. Restoring $Q^{\rm geom}_{tt}=1/4$ gives $11/30$, i.e. integrated physical energy $11/120$.

**Why the undifferentiated log drops out locally.** On a causally convex conformal normal patch use arbitrary compact two-form tests. A supported potential sourced by the codifferential has zero divergence by uniqueness. The transported strengths solve the same sourced Maxwell equations because the codifferentials of both two-forms scale alike. In flat four-space the supported wave kernel and its derivatives have only cone support. Thus for strictly timelike separated test supports the two-curl kernel of the supported inverse vanishes. By [37, p. 7, (54)] this kills the double curl of the smooth **tail** there and hence its coincidence limit by continuity. Equivalently, for a finite Hadamard expansion only the corresponding diagonal jets are needed: a nonzero constant multiplying $\log|\sigma_g|$ on the time axis is incompatible with a continuous remainder and the log-free full pair above. This argument neither removes the potential tail nor drops derivatives acting on the logarithm, nor extends through caustics.

**Moving endpoints.** The following formulas allow a nonstatic check without assuming conservation. For momentum $b_p$ per unit proper time the geodesic has $\chi=b_p I_{b,2}-b_p^3 I_{b,4}/2+\cdots$ and $\partial_\chi\sigma_g=b_p(s-b_p^2 I_{b,2}/2+\cdots)$. Inverting,
$$
\begin{aligned}
\sigma_g&=-s^2/2+B_r\chi^2/2+B_4\chi^4/4+\cdots,\quad
 B_r=s/I_{b,2},\quad B_4=(sI_{b,4}-I_{b,2}^2)/(2I_{b,2}^4),\\
\Delta^{1/2}&=U_b(1+D_r\chi^2+\cdots),\quad U_b=(B_r/W_b)^{3/2},\\
D_r&=5B_4/(2B_r)+\partial_+\partial_- B_r/4
 -(\partial_+ B_r)(\partial_- B_r)/(2B_r)+\mathfrak k/6 .
\end{aligned}
$$
In the mixed determinant [31, (24)] the radial and two transverse factors start with $B_r+3B_4\chi^2$ and $B_r+(B_4+\mathfrak k B_r/6)\chi^2$ respectively. The two time-derivative terms come from the time–radial block. The boost transporting the tangent has rapidity $\operatorname{arsinh}(b_p/a_+)-\operatorname{arsinh}(b_p/a_-)$. Put $Z_b=(1/a_+-1/a_-)/I_{b,2}$, $L_b=-2U_b/s^2$. For displacement $\chi_i$ from minus to plus the lowered mixed transports start with $a_+ Z_b\chi_i,-a_- Z_b\chi_i$. Thus the pole contribution to the pair is
$$
\frac{\partial_+\partial_-(W_bL_b)+\partial_+(a_+ Z_b L_b)+\partial_-(a_- Z_b L_b)
 +L_b(\mathfrak k-2D_r-2B_r/s^2+2Z_b^2)}{W_b}.
$$
Both mixed derivatives **add**. For $a=\cosh(\sqrt C t)$ at midpoint zero, $Z_b=0$ but $\partial_{t_m}Z_b=-C/\cosh(\sqrt C s/2)$, so the two mixed terms contribute $-CL_b$ to the numerator.

For the full log coefficients use axial orthonormal spatial and temporal entries $S_b,T_b$, minimal scalar $V_b$ and mixed coordinate entries $a_+ M_b(s)\chi_i,-a_-M_b(-s)\chi_i$ to first order in displacement. Product differentiation gives the log-derivative contribution
$$
\frac{2W_bS_b-4s\partial_s(W_bS_b)+B_r(2T_b+4S_b)}{W_b s^2}
+\frac{2(a_+M_b(s)-a_-M_b(-s))}{W_b s}.
$$
For reproduction put $c_j=a^{(j)}/a$, so $c_2=X+Y$. The axial entries are even at fixed midpoint, with constants $(X/2,X/2-c_2,-F/2)$. For any one of them, say $E_b$, [37, (71)–(74)] gives
$$
 E_{b,2}=\tfrac12(\text{same-slot quadratic jet}-\text{subleading coincidence})-E_{b,0}''/8 .
$$
Here the jet is the coefficient **before** $1/2$ in (71a) or (73a), with two time directions. The last term shifts the expansion from the later endpoint to the midpoint, including the linear Taylor term. Explicitly, with $G_b$ the $tt$ coefficient of (74b),
$$
\begin{aligned}
G_b&=-3F''/20-(\Box\mathrm{Ric})_{tt}/120+Fc_2/4-c_2^2/15+c_2(2X+c_2)/60,\\
\text{jets}_{S,T,V}&=\left((c_2''+2X'')/6-c_2(2X+c_2)/4-c_2^2/12+G_b,\ 
 c_2^2-c_2''/2-G_b,\ G_b\right).
\end{aligned}
$$
Subtract $V^{\rm A}_{ii},V^{\rm A}_{tt},v_{\rm aux}$ respectively in the half-difference. No sum on $i$.

**Mixed-slot check.** The geometric divergence relation [37, (84)], not the state relation (85), gives $-\partial_+T_b+3M_b/a_+-3H_+T_b+\partial_-V_b=0$ on the axis to the orders used. Thus
$$
 M_{b,0}=H T_{b,0}+(X'-c_2'/2)/6,\qquad
 M_{b,1}=2(T_{b,2}+V_{b,2})/3+H'T_{b,0}/2+HM_{b,0}/2 .
$$
One can check the slot signs directly at the later endpoint. In (71a) the first spatial coefficient before the minus sign is $L_m=HY/2+F'/12$, from $\nabla_i R_{it}=2HY$ and (72b). The spatial separation gradient there is $\chi_i(1-Hs/2)+O(s^2\chi)$ to linear order; the boost has no $s\chi$ term. The symmetrized mixed second derivative of Ricci is $H'Y+2HY'-H^2Y$ (differentiate $2HY$ along time and include the connection on the derivative index in the reverse order). The symmetrized Riemann product in (72c) is $-c_2 X$. Including the derivative of the antisymmetric coefficient gives
$$
\begin{aligned}
M_{b,0}&=-HX/2-L_m=-HX/2-(c_2'+4X')/12,\\
M_{b,1}&=(-L_m'+HL_m)/2+(H'Y+2HY'-H^2Y)/6-c_2X/12+(F''-HF')/24\\
 &= (Hc_2'-c_2^2)/12 .
\end{aligned}
$$
These agree since $X'=2HY$, $H'=c_2-H^2$ and $T_{b,2}+V_{b,2}=c_2^2+(3Hc_2'-4H^2Y-6Fc_2)/16$. This checks geometric jets, **not** the existence of a Ward-compatible physical lift.

**Results of the split.** At a cosh waist $\mathfrak k=K$ the quadratic axial coefficients are $-(C^2+6CK+K^2)/48,(3C-K)^2/16,(C^2-K^2)/16$ and $M_{b,1}=-C^2/12$. Expanding in $s$ gives the following coefficients before multiplying by $3/2$:
$$
\begin{array}{c|ccc}
 &s^{-4}&s^{-2}&s^0\\ \hline
\text{full}&16&(-16C+8K)/3&(10C^2-10CK)/9+11K^2/45\\
\text{pole}&16&-(10C+4K)/3&11C^2/45+2CK/3\\
\text{log derivatives}&0&4K-2C&7C^2/6-2CK+K^2/6
\end{array}
$$
For instance $B_r/W_b=\sqrt C s/\sinh(\sqrt C s)$ and $D_r=C/12+K/6+C^2s^2/240+\cdots$. In the full term $2\sin(\sqrt K I_{b,1}/2)/(\sqrt K s)$ starts with $1-(C+K)s^2/24+(5C^2+10CK+K^2)s^4/1920$. Subtracting cancels both poles and yields
$$
\rho_{\rm curl}=-9C^2/20+CK/3+7K^2/60 .
$$
It vanishes at $K=C$. At $K/C=13/37$ this is $-436C^2/1369$; adding $42199C^2/82140$ gives **positive** $16039C^2/82140$ in the $-18$ convention.

Two controls distinguish cancellations special to a cosh from transport identities.

* At a reflection point with $c_2=C$ the regular density gains $-7(c_4-C^2)/40$. Indeed the finite series coefficients are polynomials of weight four in the normalized jets ($c_j$ of weight $j$, $\mathfrak k$ of weight two), so the change is linear in $c_4$. Isolate it at $a=1+t^4/24$, $\mathfrak k=0$, midpoint zero: the quartic coefficients of $B_r,W_b,U_b$ are $1/960,1/192,-1/160$ and the quadratic ones of $D_r,\partial_{t_m}Z_b$ are $1/480,-1/24$. The full and pole pair constants are $-2/15,-1/60$, the log constant zero by the jets above. The geometric term changes oppositely.
* For a moving test take $(H,c_2,c_3,c_4,\mathfrak k)=(1,2,-1,5,1)$ in fixed units. Then $X=2,Y=0,c_2'=-3,X'=0$, $M_{b,0}=-3/4$, $M_{b,1}=-7/12$. The quadratic axial entries are $-2/3,5/8,-3/16$. Here $W_b=1+s^2/4+7s^4/64+\cdots$, $B_r=1-s^2/12+43s^4/576+\cdots$, $D_r=1/2-3s^2/32+\cdots$. The full, pole and log pair constants are $-16/45,145/36,-47/12$. Thus $\rho_{\rm curl}=-7/10$ and $\mathscr T_{tt}=-7/10+11/3=89/30$. Freezing $M_{b,0}$ at $-HX/2$ and using it in the divergence recursion shifts the answer by $+3/2$. This is a local check, not an all-direction computation or a bound.

**What follows.** Under the normalized representative hypotheses on the time splices, the conservation calculation, trace and static normalization now give the $-18$ expectation for the transported transverse vacuum by the collar argument above. The other splits test that conclusion independently in one direction. None of this derives the correction from physical Ward identities, proves equivalence with a full gauge/ghost prescription or fixes the admissible finite ambiguity from occupations. To reach $+12$ add $-H^{(1)}/(576\pi^2)$ per vector in physical units, equivalently $\eta=-1/(1152\pi^2)$ per vector. It adds $90d_0/w^4$ after absorption on the cylinder but changes the scaled waist density by $-(C^2-K^2)/4$, giving **negative** $-53C^2/2220$. The $+12$ bounce is a match to [5] and to this conditional assignment, not an independently verified Maxwell backreaction solution. No separate energy conditions are assigned to the subtraction pieces.

**A compact-slice limitation, not a Maxwell no-go.** Finster and Strohmaier [35, pp. 5–6, Appendix B pp. 24–25] work with real tests; Assumption B.1 includes **infinite** spatial volume. Their displayed scalar diagonal inequality on real tests must be distinguished from the stronger positive type supplied by a Hilbert-space pairing: for every finite list of real scalar tests $b_i$, the matrix $(\mathsf W_0(b_i,b_j))$ must be positive semidefinite for **complex** coefficients. For example, the Hermitian matrix with diagonal $(0,1)$ and off-diagonal entries $i/2,-i/2$ is nonnegative on real vectors but has determinant $-1/4$.

We use the pairing in [35] only to distinguish notions of positivity. With ordinary Hilbert conjugacy, property (iii) and the final scalar pairing on p. 25 give $\omega^0(f,g)-\omega^0(g,f)=2iG^0(f,g)$ in their symbols, whereas p. 24 lists $-iG^0(f,g)$. Exchanging slots alone cannot supply the missing factor of two. We do not assume a reconciliation or import this normalization.

On the full cylinder or round strip that stronger condition cannot coexist with the full massless scalar commutator, a one-form bisolution and the mixed identity below. Write $P_0=\delta_g d$, $P_1=d\delta_g+\delta_g d$. Choose a smooth time step $\chi_{\rm step}$ from zero to one between two interior Cauchy spheres. The tests $b_1^{\rm form}=d\chi_{\rm step}$ and $b=\delta_g b_1^{\rm form}$ are compact, although $\chi_{\rm step}$ is not. Since $db=P_1 b_1^{\rm form}$, either relative sign in
$$
\mathsf W_0(\delta_g f,b)=\pm\mathsf W_1(f,db)
$$
forces $\mathsf W_0(b,b)=0$ at $f=b_1^{\rm form}$. We do not transfer a relative propagator sign between degrees from [35]. The retarded and advanced solutions of $P_0 u=b$ are $\chi_{\rm step}$ and $\chi_{\rm step}-1$ by uniqueness, so their difference is the constant one. For a real compact scalar test $b'$ of spacetime integral one the scalar commutator therefore has magnitude one. Hermiticity and the positive-type determinant bound give
$$
\mathsf W_0(b,b)\,\mathsf W_0(b',b')\ \ge\ |\mathsf W_0(b,b')|^2\ \ge\ 1/4 ,
$$
a contradiction. Dropping the constant mode would change the commutator. This argument does not apply to positivity only on physical co-closed tests [27, p. 8, (36), remark (d)]; compare the vector restriction to the kernel of the adjoint gauge generator in [36, pp. 18–20, (3.23), Proposition 3.4 (3.27)–(3.28)]. Neither the obstruction nor avoiding it determines an absolute stress.

#### Scalar kernels and their absolute stress

**Flat slices: scalar kernel versus renormalized stress.** In conformal time the entire flat cosmology is $g=w^2m$ on the open strip $|\theta|<\int_0^\infty dr/w(r)<\infty$. Minkowski time is monotone on future causal curves, so the strip is causally convex. Its constant-time slices are Cauchy for both metrics by the spatial speed bound in §6.3. The identity from the flat strip to its rescaling preserves orientation and time orientation, with smooth positive $w$ in the interior. These are the hypotheses of Pinamonti [24, pp. 3–4, Definitions 1.1–1.2 and CLoc]. No smooth extension of $w$ to the strip ends is required.

**Ordered kernels on both cosmologies.** Put $\Delta\theta=\theta(P)-\theta(P')$, increasing $\theta$ future, and use $W(P,P')=\langle\Phi(P)\Phi(P')\rangle$. For a real massless conformally coupled scalar take, respectively, the Minkowski vacuum and the ground state on the unit cylinder, restricted to the appropriate open strip:
$$
W_0=\frac{1}{4\pi^2\big(|\mathbf x-\mathbf x'|^2-(\Delta\theta-i0)^2\big)},\qquad
W_c=\frac{1}{8\pi^2\big(\cos(\Delta\theta-i0)-\cos\gamma_{\rm sep}\big)} .
$$
Here $\gamma_{\rm sep}$ is spherical distance. The second formula is [30, pp. 4–5, (11)–(12), (19)–(24)] at unit radius and coupling $1/6$: the frequencies are $1,2,\ldots$, with no zero mode. Use the **full** sphere; the causal convexity and Cauchy checks for its strip are the same as for Maxwell. In either case divide by $w(P)w(P')$ to get $W_g$. Indeed $P_{\rm sc}=-\Box_g+R/6$ applied to $w^{-1}f$ gives $w^{-3}$ times the corresponding reference operator on $f$. With metric volumes each test pulls back to $w^3 f$, preserving compact support and positivity. Use [24, pp. 6–9, Lemmas 2.1–2.4] for covariance of the equation, supported inverses and Hadamard wavefront condition, not for an absolute stress.

For clarity fix $P_{\rm sc}E_{\rm fut/past}=+\mathfrak d_g$, with output in the causal future/past of the input, respectively. Pair on real tests as $\int f_1(E f_2)\,d{\rm vol}_g$. For each reference mode of frequency $\omega_{\rm sc}>0$, the right inverse of $\partial_\theta^2+\omega_{\rm sc}^2$ supported to the future has kernel $\mathbf1_{\Delta\theta>0}\sin(\omega_{\rm sc}\Delta\theta)/\omega_{\rm sc}$; the past one has the negative sine on $\Delta\theta<0$. The ordered vacuum mode is $e^{-i\omega_{\rm sc}\Delta\theta}/(2\omega_{\rm sc})$. Thus, with the inverse acting on test **two**,
$$
W_g-W_g^{\rm T}=-i(E_{\rm fut}-E_{\rm past})
$$
also after rescaling. In particular the first-time derivative of the antisymmetric reference mode at equality is $-i$. Reversing the clock requires transposing the ordering, not reusing the same positive-frequency formula in the reversed coordinate. This convention is fixed by the modes, not by the labels “advanced” and “retarded”: compare the support and difference in [24, pp. 7–8] and its CCR on p. 11 with $i(G_{\rm ret}-G_{\rm adv})$ in [34, pp. 3–4, following (2)]. A sign comparison requires the inverse normalization and test slot as well. This scalar convention is separate from the one-form pairing in [27].

**A normalized scalar prescription.** Use Décanini and Folacci [31, v2, pp. 3–5, (2)–(9), (21)–(23), (28)] for a normalized Hadamard state in four dimensions, zero mass, coupling $1/6$, no external potential or boundary. Their curvature commutator agrees with ours and their scalar operator is $\Box-R/6$. Their $G^F=i\langle\mathrm T\Phi\Phi\rangle$ solves $(\Box-R/6)G^F=-\mathfrak d_g$, where the invariant Dirac distribution satisfies $\int\mathfrak d_g(P,P')f(P')\,d{\rm vol}_g(P')=f(P)$. Here $2\sigma_g=s_g$ is the signed squared separation, positive spacelike. At one fixed logarithmic scale the expansion is
$$
G^F=\frac{i}{8\pi^2}\left[
\frac{U_{\rm H}}{\sigma_g+i0}
+V_{\rm H}\log\!\big(M_{\rm H}^2(\sigma_g+i0)\big)+\mathcal W\right],
\qquad [U_{\rm H}]=1 ,
$$
where brackets denote coincidence, $M_{\rm H}$ is a fixed inverse length and $U_{\rm H},V_{\rm H}$ are geometric Hadamard coefficients [31, (76), (101)–(108)]. Only the local expansion through the required derivatives is needed. The input to point splitting is **$-iG^F$**, not twice its spacelike value.

Use the expanded operator $\mathcal D_{ab}$ of [31, p. 8, (61)] from their classical tensor (9), subtract the two geometric singular terms and take
$$
\langle T^{\rm phys}_{ab}\rangle
=\frac{1}{8\pi^2}\left([\mathcal D_{ab}\mathcal W]+2g_{ab}v_1\right).
$$
The **plus** correction follows from conservation [31, v2, pp. 8–9, (56)–(57), (63)–(64), (68), (70)]. In (70) the term inside the bracket is $+(D/2)g_{ab}v_1$ in dimension $D=4$. To see why (71) looks different, put $W_s=[\mathcal W]$, $B^{\rm H}_{ab}=[\mathcal W_{;ab}]$ with both derivatives in the first slot. Symmetry gives the mixed coincidence $\nabla_a\nabla_bW_s/2-B^{\rm H}_{ab}$. Using $\operatorname{tr}B^{\rm H}=RW_s/6-6v_1$ from (56a), the same prescription becomes
$$
8\pi^2\langle T^{\rm phys}_{ab}\rangle
=\tfrac13\nabla_a\nabla_bW_s-B^{\rm H}_{ab}
-\tfrac1{12}g_{ab}\Box W_s+\tfrac16 R_{ab}W_s-g_{ab}v_1 .
$$
Its trace is $2v_1$ in this normalization. The Minkowski massless vacuum has no regular remainder in this subtraction and $v_1=0$ there. With no additional conserved tensor $\Theta_{ab}$, [31, pp. 10, 12, (83), (109)–(111)] gives
$$
\langle T^{{\rm phys}\,a}{}_a\rangle=\frac{v_1}{4\pi^2}
=\frac{\Box R-R_{ab}R^{ab}+R_{abcd}R^{abcd}}{2880\pi^2}
=\frac{\Box R-E_4/2}{2880\pi^2}.
$$
In particular $-(1/6-1/5)/24=1/720$ in (109).

**Finite signs.** In the linked **v2 PDF** of [31, p. 4, (6), (9); p. 17, (136a,b)] the metric indices in both variational denominators are raised. The expanded stress (9) has positive kinetic term, as obtained with **minus** twice the inverse-metric variation of (3); a literal plus in (6) with that denominator would reverse it. Likewise (136b) is $H^{(1)}$, whereas the inverse-metric derivative per volume of $I_2$ is $-H^{(1)}$ (§1.1). We use the expanded operators, not those labels. This comparison does not diagnose a misprint in the unchecked journal edition.

Fix the metric and Einstein terms with the cosmological and Newton constants. The Euler variation vanishes for compactly supported variations and the Weyl-square first variation vanishes at zero Weyl. Thus the Ricci-square and Riemann-square variations each reduce to one third of the scalar-square variation. In the **expanded** basis [31, pp. 17–18, (136)–(144)] the optional trace shift is $(-6C_1-2C_2-2C_3)\Box R$; the action addition of §1.1 alone would give $C_1=2\eta$. We take all three zero. The logarithmic scale term (143) also vanishes here by the same identities at zero mass and conformal coupling.

**Edition limit.** As in the [flat rigidity comparison, §5.5](flat-frw-rigidity.md#55-a-conditional-scalar-state-prescription), do not substitute the literal parametrix printed in Moretti [29, v2, pp. 5–6, (6)–(7); pp. 24–25, (55), (57), (59), (62)]. For the real part of the two-point function, full $s_g$ and unit leading coefficient these give $-1/(2\pi^2s_g)$ in four dimensions. At equal times with spatial separation $r_s>0$ the regulated flat mode integral is instead
$$
\frac1{4\pi^2r_s}\int_0^\infty e^{-\epsilon k_s}\sin(k_s r_s)\,dk_s
=\frac1{4\pi^2(r_s^2+\epsilon^2)}
\longrightarrow\frac1{4\pi^2s_g},
$$
as in the spacelike pole of $-iG^F$ above. The difference $3/(4\pi^2s_g)$ is not a finite local adjustment. The conservation parameter $1/3$ in [29, pp. 8–9, Theorem 2.1] is not $\eta$ and does not reconcile the printed inputs. This comparison neither rejects the conservation principle nor adjudicates the unchecked journal edition.

**Direct absolute scalar density.** The trace does not determine a radiation constant. Compute the missing component using [31, pp. 5–6, 9, 11–12, (23)–(25), (37b), (71), (75), (101)–(109)]. Split the first argument from the second along a comoving geodesic, from $t$ to $t+\tau_{\rm H}$ in a convex normal neighbourhood. Write $w_+=w(t+\tau_{\rm H})$, $I_{{\rm H},q}=\int_t^{t+\tau_{\rm H}}w(s)^{-q}\,ds$, and define
$$
\ell_{\rm J}=ww_+ I_{{\rm H},2},\qquad
\ell_{\rm W}=\sqrt{ww_+}\begin{cases}
 I_{{\rm H},1} & j=0,\\
 2\sin(I_{{\rm H},1}/2)&j=1 .
\end{cases}
$$
Both lengths vanish at zero split with slope one. Differentiating twice in $\tau_{\rm H}$ gives $\ell''=Z(t+\tau_{\rm H})\ell$ with
$$
 Z_{\rm J}=X+Y,\qquad Z_{\rm W}=(X+2Y)/4 .
$$
Indeed the conformal-time argument has derivative $1/w_+$, so differentiating $\sqrt{w_+}$ cancels the first-derivative term and the sine contributes $-j/(4w_+^2)$. By (8) and the base sectional curvature, $\ell_{\rm J}$ is the common transverse Jacobi length. The exponential map has transverse volume ratio $(\ell_{\rm J}/\tau_{\rm H})^3$ and unit longitudinal factor, giving $U_{\rm H}=(\tau_{\rm H}/\ell_{\rm J})^{3/2}$.

Here $\sigma_g=-\tau_{\rm H}^2/2$, and off coincidence $8\pi^2(-iG^F)=-2/\ell_{\rm W}^2$ by the two kernels. Thus through second order the regular part is
$$
\mathcal W=\frac{2}{\tau_{\rm H}^2}
 \left[\left(\frac{\tau_{\rm H}}{\ell_{\rm J}}\right)^{3/2}
 -\left(\frac{\tau_{\rm H}}{\ell_{\rm W}}\right)^2\right]+o(\tau_{\rm H}^2).
$$
The displayed quotient extends smoothly through zero since both ratios start at one with zero slope. A nonzero log coefficient through order two would contradict the twice differentiable Hadamard remainder there. This concerns the **combined** $V_{\rm H}$ along this split, not the separate coefficient $v_1$.

To reproduce the expansion use, for either length,
$$
\frac{\ell}{\tau_{\rm H}}=1+\frac{Z}{6}\tau_{\rm H}^2
 +\frac{Z'}{12}\tau_{\rm H}^3+
 \left(\frac{Z''}{40}+\frac{Z^2}{120}\right)\tau_{\rm H}^4+O(\tau_{\rm H}^5)
$$
from the ODE. The constant and twice the quadratic coefficient of $\mathcal W$ give
$$
\begin{aligned}
W_s&=-Z_{\rm J}/2+2Z_{\rm W}/3=-F/6,\\
120 B^{\rm H}_{tt}
 &=-18Z_{\rm J}''+24Z_{\rm W}''+19 Z_{\rm J}^2-32Z_{\rm W}^2\\
 &=-6F''+17X^2+30XY+11Y^2 .
\end{aligned}
$$
The second line differentiates **one** slot, not the diagonal. With $720v_1=-6F''-18HF'-12X(X+Y)$, (71) of [31] yields
$$
8\pi^2\rho_{\rm phys}
 =\frac{-F''+HF'}{24}-B^{\rm H}_{tt}+\frac{(X+Y)F}{12}+v_1
 =\frac{6HF'-3FY+3X^2}{360}.
$$
After multiplication of the physical density by $\kappa$ this is precisely $3X-\Pi$ in (10) at $\alpha=\beta=d_0$. Isotropy and the trace fix the pressure even at rest. On the static sphere the absorbed density is $6d_0/w^4$, already including the ground energy. This absolute match is for these smooth scalar references and fixed finite terms, not a Maxwell calculation.

**Why no radiation constant on this strip?** Around any interior conformal time cut off $\log w$ smoothly in time alone, keeping it unchanged on a neighbourhood and zero outside a compact subinterval of the strip. Exponentiate on all Minkowski space to get $w_{\rm aux}$ and transport the same vacuum kernel. The auxiliary spacetime is globally hyperbolic and retains spatial homogeneity and isotropy. Use (70) of [31] with the **same** scale and finite choices on both backgrounds. After absorption, the difference from (1) with $\alpha=\beta=d_0$ is conserved and traceless on the auxiliary metric by the preceding calculation and §2. Thus $\partial_\theta(w_{\rm aux}^4\Delta\rho)=0$; the flat past fixes zero. On the unchanged interval the metrics and two-point distributions agree locally, so the geometric subtraction, coincidence derivatives and correction agree there as well. This proves the full tensor match for that prescription, consistent with the zero mixed-index state term in [3, p. 7, (28)–(32)]. A spatial cutoff would not preserve the argument. No endpoint bound or analogous vacuum on the non-globally-hyperbolic walls is used.

**Prior flat state theorem and its boundary.** Gottschalk, Rothe and Siemssen [34, pp. 3–6, (1)–(3), (8)–(10); pp. 8–11, (19)–(23)] use our signature, the opposite box and, at unit field strength, gravitational coupling $\kappa$. For one massless conformal scalar on flat spatial slices with zero moment tower they have $k_1=12(3c^{\rm fin}_3+c^{\rm fin}_4)+1/(480\pi^2)$, $k_2=0$, $k_3=1/(240\pi^2)$, $k_4=6/\kappa$. Their cosmic-time dots are our primes. The bracket multiplying $k_1$ in their constraint (21), divided by $w^2$, is $HH''+3H^2H'-(H')^2/2$. Multiplying the constraint by $-2/(k_4w^2)$ therefore gives $\Pi/3=0$ in (10), with
$$
\alpha=k_1/k_4=d_0+16\pi G_{\rm N}(3c^{\rm fin}_3+c^{\rm fin}_4),\qquad
\beta=k_3/(2k_4)=d_0 .
$$
Their (19) gives $F-\alpha(F''+3HF')-2\beta H^2(H'+H^2)=0$, the vanishing residual trace. The shift corresponds to $\eta=-(3c^{\rm fin}_3+c^{\rm fin}_4)/6$ in §1.1. This is the **zero residual** row of the [FRW comparison, §5.3](frw-classification.md#53-scheme-before-scale), not the positive $\Lambda$ saturation below.

For positive initial scale and three specified derivatives, [34, Theorem 1(i)–(iii), pp. 9–10] requires $k_2\log(\lambda_0 w(0))-k_1\ne0$, here $k_1\ne0$. It gives interval existence and uniqueness, propagation of (21) **if imposed initially**, and a massless Hadamard state with zero moments on the solution interval. The proof switches from a flat past; vacuum data must lie there (compare $t_i$ defining the flat region with $t_f$ in the next sentence on p. 10). For an infinite past use two finite earlier switch times. This is more than trace matching, but neither a whole-axis existence estimate nor an identification of every subtraction prescription. We use our own flat calculation above, not an extension of that theorem to nonzero $\Lambda$, round slices or spin one.

**Rest is not a bounce in the zero-residual problem.** At $H(t_o)=0$, [34, p. 9, (21)] reduces to $-k_1 w''(t_o)^2/2=0$. Thus $H'(t_o)=0$ under the nondegeneracy hypothesis. Conversely, in the notation of [34] all rest data
$$
(w,w',w'',w''')(t_o)=(a_0,0,0,a_3),\qquad a_0>0,\quad a_3\in\mathbb R ,
$$
satisfy the constraint and give local solutions by Theorem 1 there. If $a_3\ne0$, then $H(t)=a_3(t-t_o)^2/(2a_0)+O((t-t_o)^3)$: the rate touches zero without changing sign. If $a_3=0$, uniqueness for the regular fourth-order trace equation gives constant scale throughout the connected solution interval. Thus there is no sign-changing turn, even of higher order. This uses both equations without dividing by $H$ and does not apply to nonzero moments, $k_1=0$, curved slices or a net added source.

**Flat saturation with an added source.** Take a finite product of $N_s>0$ centered independent copies of the conformal vacuum on the **same** geometry. The two-point matrix is diagonal with entries $W_g$; subtract the same one-field parametrix in each diagonal entry and sum the stresses, with no further common shift. This gives $\alpha=\beta=N_s d_0$ without changing the field normalization. Compare the [FRW finite-product argument, §5.3](frw-classification.md#53-scheme-before-scale): additivity is a prescription for the multiplet, not a multiplet theorem in [34]. Here the strip kernels are given on the whole cosmology.

Use §6.1 at $p=p_\star$, $b_\star=b_0$. Here $H'(0)=p_\star h^2>0$ and (10) gives $\Pi(0)=3\alpha H'(0)^2=\Lambda>0$, not zero. The absorbed scalar density at the minimum is $-\Lambda$, shared equally among the fields, each violating all four energy conditions. Even though $\beta h^2=b_0<1/4$ gives the **lower** limiting root, this is not the unforced solution of [34]. At fixed shape $h^2=b_0/\beta$ still diverges as $\beta\to0$. The two costs are $((36-9\sqrt6)/5,(8+3\sqrt6)/5)$ and the floors $(1-4b_0,1-6b_0)$. Both Planck tests are below one iff $N_s>360\pi\,4p_\star^2 b_0$, i.e. at least 3472. The kernel and flat normalization do not select $\eta$.

**Averages at saturation.** In both matches $\mathcal I(S_{\rm res},\Gamma)=0$ and $\mathcal I(T^Q,\Gamma)=\mathcal I<0$. Weighting by $-R_{kk}\,d\lambda$ normalized to unit mass gives $\langle J\rangle=0$ and
$$
\frac{\mathcal I(S_{\rm tr},\Gamma)}{\mathcal I}
=\frac{\mathcal I(Q_3,\Gamma)}{\mathcal I}
=\langle f_R\rangle=2\beta\langle X\rangle
=\begin{cases}
589/925 & \text{closed Maxwell formula},\\
(9-\sqrt6)/50 & \text{flat scalar prescription}.
\end{cases}
$$
Indeed (18) has semicircle weight with $\langle\xi\rangle=1/4$, giving $\langle X\rangle/C=19/37$; (14) gives $\langle X\rangle/h^2=p_\star/(3p_\star+1)$. Each ratio lies strictly between zero and one, so **both** model pieces have negative integrals. In each case $J$ is strictly decreasing affine in $\xi$, vanishing at the mean, despite a positive $f_R$ floor.

**Retuning these two fixed metrics.** Keep the Einstein normalization fixed. An uncompensated change of $\alpha$ alone changes the closed brackets by $4C\Delta\alpha(2+x_c,-1)$, destroying residual NEC for either nonzero sign. The vector switch gives $(-522/185,6/5)$. The flat changes are $4h^2p_\star\Delta\alpha(3-p_\star,2p_\star-3)$, so either sign destroys equality but only a negative change destroys NEC.

More generally ask whether new coefficients can give a residual consisting only of $-(\Lambda+\Delta\Lambda)g$ and homogeneous radiation of central density $\rho_\star$. On the round metric the required null sum is $4\rho_\star z_\star^2/3$. In (19) the coefficient of $z_\star$ forces $\Delta\alpha=\Delta\beta=:\delta$; then $\Delta M_0=8(C+K)\delta$. Matching the quadratic and the limiting density gives exactly
$$
\rho_\star=6(C^2-K^2)\delta,\qquad \Delta\Lambda=-3C^2\delta .
$$
These suffice by (9) even through the turn. At fixed $\Lambda$ there is no change. On the flat metric the radiation power is $z_\star^{2/p_\star}$ with exponent strictly between one and two. It cannot match a linear combination of $z_\star,z_\star^2$ unless all coefficients vanish. Thus $\rho_\star=0$ and (15) fixes first $\alpha$, then $\beta$; (10) fixes $\Lambda$. This argument is not for the coincident powers at $p=1,2$ or for general state stresses.

For example, two $+12$ vectors and the unshifted $-18$ list $(N_s,N_D,N_v)=(18,4,1)$ both give $(24,124)d_0$, not the same field theory. Instead add $N_s>0$ scalars to the original $+12$ vectors. Then $\delta=N_s d_0$, $\rho_\star/K^2=7200\delta/169$ and $\Lambda+\Delta\Lambda>0$ iff $N_s<38N_v$. Both costs grow by a factor $1+N_s/(62N_v)$; the floors become $13/25-4C\delta,-18/25-6C\delta$. The metric in Planck units has not changed.

**Scalar realization of the increment.** On the unit round cylinder a massless conformal scalar has constant harmonic $1/\sqrt{2\pi^2}$ and frequency one [30, pp. 2, 5–7, (6), (20)–(24), Theorem 3.1 (32)–(33)]. A number-diagonal excess of mean occupation $\mathfrak n$ in this mode adds $\mathfrak n\cos(\theta-\theta')/(2\pi^2)$ to the kernel before division by the two warp factors. This is a smooth difference. In (6) of [30] the kinetic and curvature terms each contribute half the excess cylinder density. In cosmic time the homogeneous mode contributes $\tfrac12[(\partial_t+H)\Phi]^2+u\Phi^2/2$ to the improved density; inserting $\Phi=w^{-1}\Phi_c$ gives exactly $w^{-4}$ times the cylinder expression. The absorbed coefficient per scalar is therefore $\kappa\mathfrak n/(2\pi^2)=1440d_0\mathfrak n$.

Take the vacuum and the one-quantum state in this mode with probabilities $164/169$ and $5/169$, all other modes in their ground states. This gives exactly the required increment per copy. In fact, on the fixed round bounce the scalar **vacuum** density per copy is $3d_0 C^2-6d_0(C^2-K^2)z_\star^2$ by the time split; its null sum is negative at the waist, failing all four tests. Adding the stated radiation cancels the second term. By the trace, the resulting scalar stress per copy is $-3d_0 C^2 g$ in Einstein units: NEC, WEC and DEC hold, SEC fails. This is a scalar stress calculation on a prescribed geometry. It does not provide the negative null sum of $G$, which still requires the conditional vector term in this comparison.

Negative radiation fails all four tests even with a cosmological constant added, since the null sum stays negative. Nonnegative radiation alone passes all four. With it the retuned residual passes NEC, and by the limiting density and pressure sum it passes WEC and DEC iff $\Lambda+\Delta\Lambda\ge0$, SEC iff $\Lambda+\Delta\Lambda\le0$. The total and the local term still fail all four in this admitted case. Putting the radiation with the model instead leaves its null sum equal to that of $G$ and the residual a pure constant. At the original saturations no positive radiation can be moved from the residual to the model while retaining residual NEC. None of these comparisons estimates fluctuations, stability or omitted higher-order terms. Failure of the illustrative cutoffs does not prove impossibility of a semiclassical interpretation.

## 7. Formal certificate and verification boundaries

The equivalence of Theorem 1 is the first conjunct of the Lean 4 / Mathlib declaration `MasterConjecture.m2_iff` in project [`anec-m2-iff`](../proofs/anec-m2-iff/). In the locked notation of [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean) this conjunct is

```lean
∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)
```

Here `A_true` imposes no additional admissibility predicate, `T_anom` encodes (1)–(2) on conformally flat $\mathbb R^4$ charts, and `MC` includes the integrability premise of (3). The remaining conjuncts of `m2_iff` concern a partial WEC restriction (`T_anomW`) and are not part of Theorem 1. The repository proof archive records the following SHA-256 digests and local comparator receipts ([`receipts.json`](../proofs/anec-m2-iff/receipts.json)):

- [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean): `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`
- [`src/Main.lean`](../proofs/anec-m2-iff/src/Main.lean): `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`

**Definition map.** In `Challenge.lean`, lines 13–64 define the four coordinates, partial derivatives, connection, Riemann and Ricci contractions, Hessian, box and (1). Lines 103–134 require the affine equations on all reals, nonzero null velocity, componentwise absolutely continuous competitors with the strict inequalities almost everywhere, and the whole-line integral. Lines 154–173 impose smoothness, pointwise congruence to Minkowski signature, timelike $dt$, symmetry and conservation. Lines 181–221 give all sixteen equations, the universal quantifiers and `Integrable` premise, trivial admissibility, the all-null test, one map with factor evaluated on the **domain**, and both stress requirements. The target at 253–258 contains a `sorry`; the separate solution at `src/Main.lean` 6094–6114 proves the first conjunct via `clause_N1`, `clause_A3`, `clause_H3` and `MC_anom_zero`.

The public files agree through line 242 and on the target at Challenge 253–257 and Main 6094–6098. The smooth affine system upgrades differentiability of position and velocity to smoothness. A competitor specified only on the compact interval extends constantly outside it, preserving the almost-everywhere tests. No cosmological, radiation or global hyperbolicity condition enters through unused definitions.

**Evidence and replay limits.** The internal record orders a failed declaration audit **84** (return $-15$, with a manifest warning), successful submission **85**, then **67** plain and **71** paranoid, both accepted with exit zero. The [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) backfilled statement and solution together, not a public statement-first record. The seven [input hashes](../proofs/anec-m2-iff/SHA256SUMS) include [`src/Statements.lean`](../proofs/anec-m2-iff/src/Statements.lean), a root of the `Main` Lake library containing only `import Mathlib`. Both `Challenge.lean` and `src/Main.lean` import Mathlib directly, not `Statements`. The remaining inputs are the [toolchain](../proofs/anec-m2-iff/lean-toolchain) Lean `v4.35.0`, [Lake request](../proofs/anec-m2-iff/lakefile.toml), [manifest with nine resolved revisions](../proofs/anec-m2-iff/lake-manifest.json) and [comparator configuration](../proofs/anec-m2-iff/comparator.json). Requested and resolved Mathlib and the reported export HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`, although `inputRev` is `v4.35.0`. The comparator selects `Challenge` versus `Main` for `MasterConjecture.m2_iff`, enables nanoda and permits only `propext`, `Classical.choice`, `Quot.sound`. The receipts bind the statement and solution, not an authenticated historical dependency cache. The original execution and pre-export ordering are internal-only, not replayable from this archive. The manifest warning remains unresolved; see [replay instructions and limits](../proofs.md). No independent clean replay is claimed.

**Reproducing the reduction.** The [coordinate calculation](anomaly-classification.review5.md#7-independent-executable-check) differentiates all four diagonal metrics with free warp derivatives and compares blocks, trace and divergences to §2; its `S` means the residual. For [v5](https://github.com/benbromhead/alcubierre_metric/blob/d5ee60578ea88896ef67fbd34eff9e5b9398714f/research/papers/anomaly-classification.md), see the [frame calculation](anomaly-classification.review7.md#8-independent-executable-check) and [interpolation check](anomaly-classification.review8.md#8-independent-executable-check). For [v6](https://github.com/benbromhead/alcubierre_metric/blob/59de0c084ec2c6dca199e60b9852d9d95c214abe/research/papers/anomaly-classification.md), see the [conformal-product calculation](anomaly-classification.review9.md#8-independent-executable-check) and [density and trace comparison](anomaly-classification.review10.md#8-independent-executable-check). For [v7](https://github.com/benbromhead/alcubierre_metric/blob/946e26e24fc5f058a623855f832add074c6d4fb7/research/papers/anomaly-classification.md), see the [mixed-block calculation](anomaly-classification.review11.md#9-independent-runnable-calculation) and [warp-jet check](anomaly-classification.review12.md#8-independent-executable-check). Each supplies a standalone Python block for standard input to `python3 -` with assertions enabled.

For [v8](https://github.com/benbromhead/alcubierre_metric/blob/1fd4175b485cc9c9306038a07c385bd971ae2551/research/papers/anomaly-classification.md) see the [sectional-curvature calculation](anomaly-classification.review13.md#9-independent-runnable-calculation) (`node -`) and [polynomial and time-split check](anomaly-classification.review14.md#8-independent-executable-check) (`python3 -`), including the [earlier round scalar calculation](anomaly-classification.review14.md#r10v8p2--independent-time-split-test-including-a-round-extension-of-the-scalar-check).

For [v9](https://github.com/benbromhead/alcubierre_metric/blob/a5a6d5281c7703f93fdb845a95d96fad194870ba/research/papers/anomaly-classification.md) the [coordinate jets](anomaly-classification.review15.md#9-independent-runnable-calculation) and [mixed Ricci and Hessian calculation](anomaly-classification.review16.md#5-independent-runnable-calculation) (`node -` each) also test the flat brackets of [34]. For [v10](https://github.com/benbromhead/alcubierre_metric/blob/5d636a6c442a5023d2da3c0baafbe012d60d7f10/research/papers/anomaly-classification.md) see the [signed block identities](anomaly-classification.review17.md#8-independent-runnable-calculation) and [scalar time-split and ordering checks](anomaly-classification.review18.md#9-independent-runnable-calculation) (`node -` each). The [Maxwell correction and directed cylinder calculation](closed-frw-rigidity.review17.md#2-maxwell-findings-and-independent-normalization-test) concern the static test, not the nonstatic regular density required in §6.5.

For [v11](https://github.com/benbromhead/alcubierre_metric/blob/bdc3f1ae4835bb4274e9be75928d8341f0170412/research/papers/anomaly-classification.md) (`77d8535576ff3e5aafd09ef9f05cd8d51670ff79384185f813cb35992300e558`), see the [rational signed and reflection jets](anomaly-classification.review19.md#8-independent-runnable-calculation) (`python3 -`) and [independent scalar, vector and cost checks](anomaly-classification.review20.md#9-independent-runnable-calculation) (`node -`). The reports test the directed subtraction separately from the v11 text. For the moving example see the [endpoint series and finite tests](closed-frw-rigidity.review19.md#4-independent-calculation-no-reflection-assumption) (`bun -`), using its $k,c_j$ for our $\mathfrak k,c_j$. These calculations test algebra, not the physical state hypotheses, general bounds or this revision as a whole.

**Chronology.** The public histories of [statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) both begin on 12 December 2026 at 09:11:40 UTC. The exported receipts report finishes on 11 December at 21:57:51 and 22:05:24 UTC respectively for plain and paranoid; audit 84 and submission 85 are **not** in those receipts. The [public paper history through v11](https://github.com/benbromhead/alcubierre_metric/commits/bdc3f1ae4835bb4274e9be75928d8341f0170412/research/papers/anomaly-classification.md) starts at **v2**, not v1. In chronological order the SHA-256 prefixes for v2–v11 are `a0352f9f`, `fd5c12dc`, `b2d70111`, `c8a150b0`, `caa958eb`, `664596b2`, `c2f337d4`, `dcdfcf3b`, `260521d8`, `77d85355`; v3 was an inventory revision, not a fresh review pair. See the [report chronology](anomaly-classification.review15.md#7-formal-scope-changed-evidence-and-release-gates). A [separate account](../../logs/20270101T150003Z.md#changed-coefficient-paper) reports a **private reconstruction** from the archived initial write and edits of the 28,098-byte v1 matching `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`. This is not a public v1 artifact or an independently replayable history.

No earlier assessment transfers to v12. Separate correctness and physical assessments with independent calculations on matching bytes, reconciliation of the unchecked editions and historical build record, independent clean pinned replay and human QFT-on-curved-spacetime review of states, subtraction and regime remain necessary before submission.

**Scope.** Only the biconditional is claimed here from the first conjunct. The unified signed reduction, strict pointwise negativity, evaluations (14) and (18), Lemma 3 necessity, homogeneous alternative and §6 (including both extensions) are analytical arguments, not additional receipt claims.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2), *Physical Review D* **76**, 064001 (2007), Condition 1 and §III.
2. É. É. Flanagan and R. M. Wald, [Does back reaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/pdf/gr-qc/9602052v2), *Physical Review D* **54**, 6233 (1996).
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2), *Physical Review D* **81**, 024039 (2010).
4. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.28.271), *Physical Review D* **28**, 271 (1983).
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/pdf/2308.11040v1), arXiv:2308.11040.
6. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/pdf/2510.13971v2), arXiv:2510.13971.
7. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965.
8. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260v2), arXiv:hep-th/0602260.
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628v1), arXiv:1211.4628, PDF equation numbers.
10. M. Asorey, E. V. Gorbar and I. L. Shapiro, [Universality and Ambiguities of the Conformal Anomaly](https://arxiv.org/pdf/hep-th/0307187v1), arXiv:hep-th/0307187v1, §2, Eqs. (12)–(15).
11. L. S. Brown and J. P. Cassidy, [Stress tensors and their trace anomalies in conformally flat space-time](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.16.1712), *Physical Review D* **16**, 1712 (1977).
12. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4), *Physical Review D* **63**, 083504 (2001), arXiv:hep-th/0010232v4.
13. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Classical and Quantum Gravity* **37**, 193001 (2020), arXiv:2003.01815.
14. M. V. Fischetti, J. B. Hartle and B. L. Hu, [Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.20.1757), *Physical Review D* **20**, 1757 (1979).
15. A. A. Starobinsky, [A new type of isotropic cosmological models without singularity](https://doi.org/10.1016/0370-2693(80)90670-X), *Physics Letters B* **91**, 99 (1980).
16. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), *Physical Review D* **41**, 3720 (1990), p. 3730.
17. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1), *Physical Review D* **47**, 1339 (1993).
18. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/pdf/0708.0411v2), *Physical Review D* **76**, 083513 (2007).
19. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353v4), *Communications in Mathematical Physics* **359**, 937 (2018).
20. J. Z. Simon, [No Starobinsky inflation from self-consistent semiclassical gravity](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), *Physical Review D* **45**, 1953 (1992), pp. 1954, 1957–58.
21. E. D. Carlson, P. R. Anderson, J. R. Einhorn, B. Hicks and A. J. Lundeen, [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699v5#page=13), arXiv:1607.01699v5, (2.9a)–(2.13).
22. P. Anderson, [Erratum to [4]](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), *Physical Review D* **28**, 2695 (1983), lower correction, (3.3).
23. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe. II](https://doi.org/10.1103/PhysRevD.29.615), *Physical Review D* **29**, 615 (1984).
24. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2), arXiv:0806.0803v2, Definitions 1.1–1.2 and Lemmas 2.1–2.4.
25. G. J. Galloway and E. Ling, [Some remarks on the $C^0$-(in)extendibility of spacetimes](https://arxiv.org/pdf/1610.03008v2), §§2.1–2.2.
26. M. B. Altaie, [Back-reaction of quantum fields in an Einstein universe](https://arxiv.org/pdf/gr-qc/0104100v1), (2)–(4), (14)–(16).
27. C. J. Fewster and M. J. Pfenning, [A quantum weak energy inequality for spin-one fields in curved spacetime](https://arxiv.org/pdf/gr-qc/0303106v1), (36), (38), §IV.
28. R. Brunetti, D. Guido and R. Longo, [Modular structure and duality in conformal quantum field theory](https://arxiv.org/pdf/funct-an/9302008v1), (1.6), Lemma 1.9 and Proposition 1.10.
29. V. Moretti, [Comments on the stress-energy tensor operator in curved spacetime](https://arxiv.org/pdf/gr-qc/0109048v2), Theorem 2.1.
30. K. Sanders, [Static symmetric solutions of the semi-classical Einstein–Klein–Gordon system](https://arxiv.org/pdf/2007.14311v2), (6), (20)–(21), Theorem 3.1, (57)–(61).
31. Y. Décanini and A. Folacci, [Hadamard renormalization of the stress-energy tensor for a quantized scalar field in a general spacetime of arbitrary dimension](https://arxiv.org/pdf/gr-qc/0512118v2), v2, §§II, III.C, IV.
32. C. Dappiaggi and D. Siemssen, [Hadamard States for the Vector Potential on Asymptotically Flat Spacetimes](https://arxiv.org/pdf/1106.5575v4), v4, §2.2 and Proposition 3.10.
33. R. Aros, F. Bugini, D. E. Díaz and C. Núñez-Barra, [Casimir energy on the sphere and 6D CFT trace anomaly](https://arxiv.org/pdf/2404.15561v3), v3, (7), (13)–(17).
34. H. Gottschalk, N. Rothe and D. Siemssen, [Special Cosmological Models Derived from the Semiclassical Einstein Equation on Flat FLRW Space-Times](https://arxiv.org/pdf/2112.15050v2#page=8), v2, (1)–(3), (8)–(10), (19)–(23), Theorem 1.
35. F. Finster and A. Strohmaier, [Gupta-Bleuler quantization of the Maxwell field in globally hyperbolic space-times](https://arxiv.org/pdf/1307.1632v6#page=24), v6, pp. 5–6 and Appendix B, pp. 24–25.
36. M. Wrochna and J. Zahn, [Classical phase space and Hadamard states in the BRST formalism for gauge field theories on curved spacetime](https://arxiv.org/pdf/1407.8079v4#page=20), v4, (3.23), Proposition 3.4 (3.27)–(3.28).
37. A. Belokogne and A. Folacci, [Stueckelberg massive electromagnetism in curved spacetime: Hadamard renormalization of the stress-energy tensor and the Casimir effect](https://arxiv.org/pdf/1512.06326v3#page=8), v3, (35)–(43), (54), (68)–(74), (80)–(85), (93a), (103a)–(104a), (114a), (120), (123)–(130), (133).
38. W. Kamiński, [Elementary proof of symmetry of the off-diagonal Seeley-DeWitt (and related Hadamard) coefficients](https://arxiv.org/pdf/1904.03708v1#page=2), v1, Theorem 1 and (4.13)–(4.16).
39. M. B. Fröb and M. Taslimi Tehrani, [Green's functions and Hadamard parametrices for vector and tensor fields in general linear covariant gauges](https://arxiv.org/pdf/1708.00444v2#page=14), v2, (20)–(23), (96)–(98), (118)–(120).
40. H. Sahlmann and R. Verch, [Microlocal spectrum condition and Hadamard form for vector-valued quantum fields in curved spacetime](https://arxiv.org/pdf/math-ph/0008029v2#page=25), v2, Definition 5.1 and Theorem 5.5.
