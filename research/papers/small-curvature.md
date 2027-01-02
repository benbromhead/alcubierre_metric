# Achronal null energy at arbitrarily small Ricci curvature in a conformal-anomaly model

## Abstract

For every $a<0$, $b>3|a|/4$ and $c>0$ we construct a globally hyperbolic conformal metric in four dimensions with $|aR|,|b\lambda_{\rm Ric}|\le c$ for every real Ricci eigenvalue, yet a strictly negative **total** affine null average on a complete achronal line. Subtracting the prescribed local term $T^Q=-(a/6)H^{(1)}-bH^{(3)}$ from the Einstein tensor leaves a conserved residual obeying the null, weak and dominant, but not strong, energy condition. We give a classical scalar and null dust representation of that residual. For our fixed pulse and domain at $c=0.01$, the sharp amplitudes for $b/|a|=1,31/9$ are approximately $0.002265,0.001314$, respectively. The infima of $1-aR/3$ are about $0.99667,0.99806$; numerical axis integrals in the stated affine normalization are $-4.20\times10^{-6},-1.415\times10^{-6}$.

On the pinched graphs of §4 the complete null lines fill only a three-dimensional sheet. Another globally hyperbolic cut is foliated by tilted complete achronal lines with negative averages, **one direction per event**. Both cuts are extendible and incomplete; the natural full extension violates residual null positivity. On these two cuts absolute curvature derivatives through any fixed order can be made uniformly small in frames parallel transported **along future causal paths** with bounded initial boost. Arbitrary loops defeat this estimate. A third cut attaining all sharp fibre widths has unbounded Cartesian Ricci curvature even at zero boost. On all three cuts $|a|\,|g^{-1}(dR,dR)|/R^2$ and $|a|\,|\Box_gR|/|R|$ approach one on a transverse tail at every positive amplitude. A timelike observer crossing the exit sees an unbounded relative time derivative.

For the oscillatory mirror at $a>0,\ b=-2a$, amplitude $10^{-18}$ gives a dominant residual and both curvature costs below $2.3\times10^{-18}$. Yet the longitudinal scale is only $\sqrt a/12800$: at the center the second affine derivative of null Ricci exceeds $3.79/a^2$ for unit incident energy. Unlike the exponential example, this residual cannot be represented on any active open set by one minimally coupled canonical scalar and nonnegative null dust.

A separate two-null-coordinate construction gives a dominant residual for either sign of each nonzero coefficient. For unshifted scalars $a=b=N_s\ell_{\rm P}^2/(360\pi)>0$ at cap $0.01$, one sufficient amplitude is $10^{-65}$ with transverse half-width $10^{-47}$ in coefficient units. Despite $1-aR/3>1-1.28\times10^{-46}$, an incident-unit-energy null contraction of Ricci is about $-3.63\times10^{33}/N_s$ in Planck units at one event. On the complete axis there is a zero of $R$ with spacelike gradient and positive $\Box_gR$. More generally, for **every** positive amplitude of the prescribed two-null profile, any open neighborhood of the active axis contains an interior zero with non-null gradient and nonzero $\Box_gR$, possibly off axis. Neither relative bound can hold there with any finite cutoff. The mirror benchmark, recuts, stronger energy conditions, matter and derivative tests and two-null construction are analytical, not part of either formal theorem.

The choice of tensor matters. At $b/|a|=31/6-10^{-4}$, amplitude $0.0008$ and cap $0.01$, assigning the point-splitting vector coefficients to the field and a finite $R^2$ term to gravity gives **opposite signs** of the residual-plus-field average at different transverse offsets on one sheet. Changing the vector prescription with compensation at fixed net law removes the sign change. On the tilted cut a pair of opposite signs is lost for a reassignment of only about $7.12\times10^{-8}$ in the field coefficient divided by $|a|$. Both the field term alone and the Einstein total average negatively on every such generator in either vector prescription. These are local-law calculations, not a realization of a renormalized quantum source or a refutation of semiclassical achronal ANEC.

## 1. The question

The averaged null energy condition (ANEC) tests the integral of the stress tensor contracted twice with the affine tangent of a complete null geodesic. Graham and Olum [1, (1), Condition 1] proposed restricting the test to achronal geodesics in self-consistent semiclassical solutions. Their (1) prints strict positivity; we test nonnegativity as in [13, (83)], so zero passes. There are two logically distinct difficulties in constructing a negative example. One must obtain a negative average for the **total** source of the geometry, and one must realize that source in the proposed matter class.

For a conformal deformation of flat space, the first requirement is easy: along a flat null line on which the conformal exponent is nonconstant and compactly supported, the integrated null Ricci curvature of the new metric is a negative Dirichlet integral. The second requirement is restrictive even if the quantum contribution is replaced by a prescribed local tensor. Subtracting that tensor from the Einstein tensor must leave a source nonnegative on **every** null direction, not just in the average or on the chosen line.

We impose this second requirement exactly, without reducing the order of the field equation. The key is to cancel the linear terms in the residual null contraction and factor the remainder into two signed terms. The transverse dependence that makes this possible grows exponentially. A global Cauchy chart confines the growing mode where the pulse is active, without cutting off the distinguished null line.

This technical companion to the [non-FRW comparison](non-frw-anec-counterexamples.md) supplies the transverse sign test, causal cut and finite-amplitude analysis. Unlike the closed positive-coupling examples in the [homogeneous classification](frw-anec-classification.md), which change the spatial curvature of the flat Friedmann problem, we drop homogeneity while retaining the amplitude bound and Cauchy clock. There is no spherical chart to complete and no stationary-wall or propulsion claim.

## 2. Model, dictionary, and statement

Use $8\pi G_{\rm N}=1$, signature $(-+++)$ and

$$
R^i{}_{jkl}=\partial_k\Gamma^i_{jl}-\partial_l\Gamma^i_{jk}
 +\Gamma^i_{km}\Gamma^m_{jl}-\Gamma^i_{lm}\Gamma^m_{jk},
\qquad R_{jl}=R^i{}_{jil}.
$$

Coordinates of the normalized metric are dimensionless. We use the same tensor names before and after coordinate pullback, indicating the metric when a scale changes.

| Symbol | Meaning |
| --- | --- |
| $g,g_1,h,\eta$ | physical metric ($g=m g_1$ in the nonzero-$a$ normalization of §3), pullback $\phi^*h$, normalized ambient metric $e^{2w}\eta$, Minkowski metric |
| $a,b,m;\ d$ | net coefficients and $m=\lvert a\rvert$, all of dimension length squared; $d=b/m$ dimensionless when $m>0$ |
| $u_{\rm P},a_q,\Delta a,q_{\rm sh}$ | $\ell_{\rm P}^2/(360\pi)$, assigned field box coefficient, $a-a_q$, dimensionless split $a_q/m$ |
| $T_q,\mathcal T_q,\mathcal F_q$ | assigned local field tensor, residual plus that tensor, derivative of the compensating gravitational Lagrangian |
| $c,\kappa$ | amplitude tolerance and separate relative derivative cutoff |
| $T^Q,S,S_{\rm res}$ | local anomaly tensor, total stress $G$, and conserved residual tensor $G-T^Q$ |
| $\lambda_{\rm Ric},\lambda$ | real generalized Ricci eigenvalue and affine parameter along $\Gamma$ |
| $s,u,x,y;\ \ell,p_s,p,L$ | null and transverse coordinates; $ds$, $(\log f)'$, $dx+p_s ds$, $(\log f)''$ |
| $f,F,W,U,D$ | envelope, pulse variable, exponent profile, $e^{-2w}$, $F\,d/dF$ |
| $A,B,C,J,N$ | $w_x,w_{xx},B-A^2,B+2A^2,B+A^2$; on the pulse $A=DW,B=D^2W$ |
| $\Pi,T_y,l_\perp,q_\perp,v_\perp$ | normalized residual pressures $US_{{\rm res},xx},US_{{\rm res},yy}$, transverse distance for $h$, first and second derivatives of $w$ in that distance |
| $r,\tilde r$ | normalized scalar curvature $mR[g]$ before pullback (a function of $F$ for the pulse) and graph ratio variable (§4) |
| $P_{\rm Sch},P,Q,H_\eta$ | Schouten tensor and the three residual coefficients of $p\otimes p,L\ell\otimes\ell,\eta$ |
| $V,\phi,\Delta$ | pinched open Minkowski region, chart map $\mathbb R^4\to V$, coordinate width $h_+-h_-$ |
| $X_c,H_c,K_c$ | active transverse ceiling, positive fibre endpoint bound and excluded source set (§7.3) |
| $B_c,\underline B_c,H_D,h_c,k_c$ | replacement ceiling, outward minimum, actual upper fibre endpoint, $1-\lvert s\rvert$, pole order $2j+4$ (§7.4) |
| $r_c,v_c,Q_c,T_c$ | radial label, slope, squared projected interval and clock of the tilted cut |
| $\varphi,\mathcal V$ | reconstructed scalar and its potential, not the chart map or its image |
| $\mathcal F,Z$ | $R^2$-sector derivative $1-aR/3$ and Ricci multiplier $1-(a+2b)R/3$ |
| $\varepsilon,F_*,\mu,\mathcal I$ | amplitude, first crossing in §7.1, line amplitude $\varepsilon e^x$, §6 integral (axis unless offset specified) |
| $\mathcal K,\mathscr H,\langle\cdot\rangle$ | curvature-weighted to total integral ratio, its kernel divided by six, positive line mean (§7.5) |
| $\mathcal W_v,\mathcal A_v,\mathcal L_v$ | incident Einstein integrand, assigned-sum integral and its split derivative in units $1/\sqrt m$ at slope $v=v_c$ |
| $N_{v,0},k_D$ | initial vector count and number of Dirac fields replacing part of one vector's Euler weight |
| $\lambda_{\rm len},\lambda_{\rm in},e_{\hat t}$ | length-scaled and incident-unit-energy affine parameters, Cartesian unit observer |
| $d_{\rm mir},\sigma_{\rm mir},\theta_m,z_m$ | mirror ratio $-b/a$, wave number, phase and local amplitude $\varepsilon f(s)$ (§7.6) |
| $s_m,u_m,y_m;\ c_m,q_m$ | dilated mirror coordinates $\sigma_{\rm mir}(s,u,y)$; cosine and sine of $\theta_m$ |
| $P_m,L_m;\ M_m,T_m$ | first and second $s_m$ derivatives of $\log z_m$; mirror residual divided by $z_m^2$ modulo $\eta$, and its metric coefficient |
| $\rho_m,p_m$ | nondust density and pressure along the spacelike dyad, in Einstein units |
| $J_m,D_m$ | undivided mirror residual entries: transverse difference and mixed $s_m,\theta_m$ component |
| $k_{\rm in},\mathscr D_j$ | incident-unit-energy affine tangent and dimensionless order-$j$ affine derivative of null Ricci on the mirror axis |
| $\hat a,\hat b,v_J,z_J,\Phi_J$ | $a/m,b/m$, two coefficients of the alternative exponent and $(1+\hat a\Box_\eta)z_J$ |
| $D_J,U_J,t_J,J_J$ | frozen boost scale, reduced null coordinate, jet amplitude and transverse weight (§7.6.1) |
| $K_J,C_u,C_x$ | two-null mode parameter and positive longitudinal and transverse quadratic coefficients |
| $\theta_J,F_J,\mathcal B_J,s_*$ | $\varepsilon/e$, $ef$, $\Box_\eta w+dw\cdot dw$ and the nearby axis scalar zero in pre-boost coordinates |
| $\xi_J,g_f,H_J,\mathcal W_J$ | $\theta_J F_J$, $F_J'/F_J$, flat Hessian of $w$ and the wave polynomial at scalar zeros (§7.6.1) |
| $\tau_f,\chi_J$ | $(1-s^2)^{-1}$ and $s/\theta_J$ in the finite scalar example |
| $\mathfrak h,\mathfrak p,\mathfrak q$ | coefficients of $\xi_J,\xi_J^2$ in $w$ and of $\xi_J^2$ in $\Box_\eta w$ on $x=y=0$ |
| $\mathfrak s,\mathfrak u,\mathfrak n$ | $w_s,w_u,\mathcal B_J$ divided by $\xi_J$ on that plane |
| $p_b,D_b,l_b,C_b,E_b,J_b$ | $w_u,w_{uu},w_{xx}$ and $\mathcal B_J$ at $x=0$; crest values of $w_{su}$ and the quadratic coefficient of $w_{ss}$ in $u$ |
| $Z_J,M_J,T_J,Y_J,V_J$ | divided residual, representative modulo $\eta$, metric coefficient, positive matrix and potential coefficient (§7.6.1) |
| $M_0,T_0,d_h,\lambda_h$ | historical divided quadratic representative and metric coefficient, box half-width and algebraic shift (§7.6.1) |
| $L_E,S_E,\sigma_E,P_E$ | scaled mixed Ricci, its trace, sign of $b$ and mixed residual polynomial at $a=0$ (§7.6.2) |
| $a_E,w_E,m_E,n_E,d_E$ | real and imaginary parts of the complex pair, two real screen eigenvalues and residual plane value |
| $U_E,r_E,v_E$ | endpoint inverse normalized conformal factor, its value as a radial coordinate and the shifted null coordinate |

Write $R=g^{ij}R_{ij}$, $G_{ij}=R_{ij}-Rg_{ij}/2$ and $\Box=\nabla^i\nabla_i$. Define

$$
\begin{aligned}
H^{(1)}_{ij}&=2\nabla_i\nabla_j R-2g_{ij}\Box R
 +\tfrac12 g_{ij}R^2-2RR_{ij},\\
H^{(3)}_{ij}&=R_i{}^mR_{mj}-\tfrac23 RR_{ij}
 -\tfrac12 g_{ij}R_{mn}R^{mn}+\tfrac14 g_{ij}R^2,\\
T^Q[a,b;g]&=-\tfrac a6 H^{(1)}-bH^{(3)}.
\end{aligned}
$$

**Trace, normalization dictionary, and scheme dependence.** Take the displayed tensors as definitions. Tracing in four conformally flat dimensions (where $R_{ijkl}R^{ijkl}=2R_{ij}R^{ij}-R^2/3$ and $E_4=R_{ijkl}R^{ijkl}-4R_{ij}R^{ij}+R^2$) gives

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad
\operatorname{tr}_g H^{(3)}=\tfrac12 E_4,\qquad
\operatorname{tr}_g T^Q=a\Box R-\tfrac b2 E_4.
$$

Restore $c_{\rm light}=1$, $\ell_{\rm P}^2=\hbar G_{\rm N}$. Our stresses are $8\pi G_{\rm N}$ times physical stresses, so an orthonormal component has dimension length$^{-2}$. Urban and Olum [3, §III (28)–(35)] have the same conformal Ricci sign, $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$. With vanishing initial Minkowski stress the local coefficients here are $8\pi\ell_{\rm P}^2(\gamma_{\rm UO},-2\beta_{\rm UO})$; their real scalar has $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Thus **both** $a=b=\ell_{\rm P}^2/(360\pi)>0$, outside the negative-$a$ theorem of this section but inside the analytical construction of §7.6.1 without a finite shift. Dropping the affine second derivative in their integrated (33) is not legitimate for our pointwise test.

Hawking, Hertog and Reall [9, (2.2) and n. 2, (2.3)–(2.11)] use a positive-signature metric and positive sphere curvature. Match their $\nabla^2R$ coefficient to $a_q/(8\pi\ell_{\rm P}^2)$ before finite shifts and their positive Euler coefficient (multiplying **minus** the Euler density) to $b/(16\pi\ell_{\rm P}^2)$. With $N_s$ real conformal scalars, $N_D$ massless Dirac fermions (two Majorana per Dirac), and $N_v$ Maxwell vectors, this **trace** dictionary gives

$$
u_{\rm P}=\frac{\ell_{\rm P}^2}{360\pi},\qquad
a_q=u_{\rm P}(N_s+6N_D+\nu N_v),\quad a=a_q+\Delta a,\qquad
b=u_{\rm P}(N_s+11N_D+62N_v),
$$

with $\nu=-18$ for point splitting or zeta regularization and $+12$ for dimensional regularization **as reported there**. Adding $+\hbar\chi H^{(1)}$ to physical stress gives $\Delta T^Q=-\Delta a\,H^{(1)}/6$, $\Delta a=-48\pi\ell_{\rm P}^2\chi$. In a Lorentzian action with $T_{ij}=-2(\delta S_{\rm matter}/\delta g^{ij})/\sqrt{-g}$, adding $+\hbar\kappa_{\rm act}\int\sqrt{-g}R^2\,d^4x$ gives $\chi=2\kappa_{\rm act}$: the inverse-metric variation per volume is $2RR_{ij}-g_{ij}R^2/2+2(g_{ij}\Box-\nabla_i\nabla_j)R=-H^{(1)}_{ij}$. Compare the **printed tensor** $B_{ab}=H^{(1)}$ and free coefficients in [2, (2.8)–(2.9)]; the $+12\alpha$ shift in [8, (12)–(15)] uses their trace variation, not our source convention. At fixed net coupling switching $-18$ to $+12$ requires lowering $\Delta a$ by $30N_vu_{\rm P}$. An uncompensated change alters the law and the inferred residual.

There are three distinct claims. A trace match alone leaves a conserved traceless part undetermined. To identify the **net** local tensor with a renormalized expectation would require a state, a full stress transformation and a choice of finite term. Alternatively, assigning only $T_q=T^Q[a_q,b;g]$ to the field moves the compensator to the geometric side:
$$
 \mathcal T_q:=S_{\rm res}+T_q=G+\frac{\Delta a}{6}H^{(1)},\qquad
 \mathcal F_q=\frac{d}{dR}\left(R-\frac{\Delta a}{6}R^2\right)=1-\frac{\Delta a}{3}R .
$$
The geometry and residual stay fixed in this rearrangement. Neither $\mathcal T_q$ nor $T_q$ is in general the Einstein total tested by our theorem.

For pure scalars choose $\Delta a=-2b$: $d=1$, $\sqrt m/\ell_{\rm P}=\sqrt{N_s/(360\pi)}\simeq0.02974\sqrt{N_s}$, first at least one for $N_s=1131$. For pure vectors at $-18$ with zero shift, $d=31/9$, $\sqrt m/\ell_{\rm P}=\sqrt{N_v/(20\pi)}\simeq0.12616\sqrt{N_v}$, first at least one for $N_v=63$; the unshifted $+12$ prescription misses the sign. Reaching ten Planck lengths takes at least $113098$ scalars or $6284$ vectors respectively. These are transverse length comparisons, not validity cutoffs.

The chart is $\mathbb R^4$ with first coordinate $T$. We require a smooth Lorentzian metric with $g^{-1}(dT,dT)<0$ and a representation $g=\Omega^2\phi^*\eta$ for smooth $\Omega>0$, smooth $\phi:\mathbb R^4\to\mathbb R^4$ and the Minkowski metric $\eta$. The field and residual-source conditions are

$$
G[g]=S=S_{\rm res}+T^Q[a,b;g],\qquad
S_{\rm res}(n,n)\ge0\quad\text{whenever }g(n,n)=0.
$$

Both $S$ and $S_{\rm res}$ must be smooth, symmetric and covariantly conserved. The field equation is a tensor equality everywhere. No further matter dynamics, equation of state or quantum state is specified; in the formal specification of Section 8 the residual tensor $S_{\rm res}=G-T^Q$ is denoted `Scl` purely as a label for this remainder class.

The **smallness test** at every point is

$$
 |a|\,|R|\le c,\qquad |b|\,|\lambda_{\rm Ric}|\le c
 \quad\text{for every }\lambda_{\rm Ric}\in\mathbb R\text{ such that }
 R_{ij}v^j=\lambda_{\rm Ric} g_{ij}v^j\text{ for some }0\ne v\in\mathbb R^4.
$$

It is not a bound on components in all Lorentz frames, on Jordan blocks, on nonreal eigenvalues or on curvature derivatives. For instance a Ricci form proportional to $\ell\otimes\ell$ with $\ell$ null has zero trace and only zero eigenvalues regardless of its coefficient. We will actually bound the Ricci components in one distinguished frame before applying the test.

In particular the two field lists have $|a_q|\le b$. **If the entire spectrum is real**, $b|R|\le4c$ by tracing, even with Jordan blocks, so $\mathcal F_q\ge1-5c/3$. The predicate alone does not give this argument [47]. For example a Lorentz self-adjoint mixed Ricci block $b^{-1}\left(\begin{smallmatrix}-M_q&1\\-1&-M_q\end{smallmatrix}\right)$ with screens $\pm c/(2b)$, $b=a_q>0$, $a=-cb/(4M_q)$ has $|aR|=c/2$ but $\mathcal F_q=1-2M_q/3-c/6$ as $M_q\to\infty$. This varies the law and tests only the pointwise cap, not a complete line. The residual polynomial of §7.6.2 requires $a=0$; it cannot exclude this spectrum when a scalar Hessian enters.

Causal curves are absolutely continuous on compact parameter intervals, with $\dot T>0$ and $g(\dot c,\dot c)\le0$ almost everywhere; timelike curves have strict metric inequality. The **Cauchy time** requirement is that any such causal curve defined on $\mathbb R$ with $T$ bounded above has a limit in the chart at $+\infty$, and with $T$ bounded below has a limit there at $-\infty$. Achronality excludes a future timelike curve on any nondegenerate compact interval with both endpoints in the geodesic image.

**Theorem.** For every $a,b,c\in\mathbb R$ with

$$
a<0,\qquad b>\tfrac34|a|,\qquad c>0,
$$

there exist a metric and sources as above satisfying the smallness test and the Cauchy time requirement, and an affinely parametrized achronal geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere zero null tangent $k$, such that

$$
 S(k,k)\in L^1(\mathbb R,d\lambda),\qquad
 \int_{\mathbb R}S(k,k)\,d\lambda<0.
$$

In particular the universal nonnegative-average assertion fails for each fixed coefficient pair in this range, however small the positive tolerance. Completeness here quantifies over the affine parameter of the tested geodesic, not over all null geodesics of the metric.

## 3. The pulse and its null contraction

### 3.1. Normalization and conservation

Put $m=|a|$ and $d=b/m>3/4$. A constant rescaling $g=m g_1$ preserves the connection, covariant Ricci tensor and Einstein tensor. Scalar curvature and Ricci eigenvalues divide by $m$, as do both covariant tensors $H^{(1)},H^{(3)}$: each term has this weight since an inverse metric contributes $m^{-1}$ and a metric contributes $m$. Thus

$$
 T^Q[a,b;m g_1]=T^Q[-1,d;g_1].
$$

Conservation is unchanged since the divergence acquires just the factor $m^{-1}$. Null cones and affine geodesics are unchanged. We work first with $(-1,d)$.

In Cartesian coordinates $(t,z,x,y)$ set $s=t+z$, $u=(t-z)/2$, so that

$$
 \eta=-dt^2+dz^2+dx^2+dy^2=-2\,ds\,du+dx^2+dy^2.
$$

Use the smooth function $E(v)=e^{-1/v}$ for $v>0$ and $E(v)=0$ for $v\le0$. Every right derivative at zero vanishes since each differentiated expression is a polynomial in $1/v$ times $e^{-1/v}$. Define

$$
\begin{aligned}
 f(s)&=E(1-s^2), & F&=\varepsilon f(s)e^x,\\
 \gamma&=\tfrac12\left(\tfrac14+\tfrac d3\right), &
 W(F)&=F+\gamma F^2,\qquad w=W(F),\qquad h=e^{2w}\eta.
\end{aligned}
$$

Here $\varepsilon>0$ will be chosen in Section 5. The metric $h$ is defined on all Minkowski space; the estimates and energy condition will be needed only on the open region constructed in Section 4.

Take $S=G[h]$ and $S_{\rm res}=G[h]-T^Q[-1,d;h]$ for now. These tensors are smooth and symmetric. For conservation, the contracted Bianchi identity gives $\nabla^iR_{ij}=\nabla_jR/2$. In $\nabla^i H^{(1)}_{ij}$ the Hessian commutator contributes $2R_j{}^k\nabla_k R$, which cancels the remaining terms. For $H^{(3)}$ the divergence is

$$
 R^{ik}(\nabla_iR_{kj}-\nabla_jR_{ki})
 -\tfrac16 R_j{}^k\nabla_kR+\tfrac16R\nabla_jR.
$$

In four conformally flat dimensions, $\nabla_iR_{kj}-\nabla_jR_{ki}=(h_{kj}\nabla_iR-h_{ki}\nabla_jR)/6$, so this too vanishes. Indeed the vanishing Weyl tensor gives
$R_{ijkl}=h_{ik}(P_{\rm Sch})_{jl}-h_{il}(P_{\rm Sch})_{jk}-h_{jk}(P_{\rm Sch})_{il}+h_{jl}(P_{\rm Sch})_{ik}$ with $P_{\rm Sch}=(\operatorname{Ric}-Rh/6)/2$; taking the first divergence and using $\nabla^i(P_{\rm Sch})_{ij}=\nabla_jR/6$ in the contracted differential Bianchi identity gives the stated relation.

### 3.2. Exact factorization

For arbitrary coefficients and a null vector $n$, dropping terms proportional to the metric gives

$$
 (G-T^Q)(n,n)=\left(1-\tfrac{a+2b}{3}R\right)R_{nn}
 +\tfrac a3(\nabla^2 R)_{nn}
 +b\,g^{-1}\big(\operatorname{Ric}(n,\cdot),\operatorname{Ric}(n,\cdot)\big).
$$

In particular the Hessian cannot be discarded as a total derivative when testing pointwise positivity. For $h=e^{2w}\eta$, substitution of
$\Gamma^i_{jk}=\delta^i_j w_k+\delta^i_k w_j-\eta_{jk}\eta^{il}w_l$ gives, with flat contractions on the right,

$$
\begin{aligned}
 R_{ij}&=-2(w_{ij}-w_iw_j)-\eta_{ij}(\Box_\eta w+2\,dw\cdot dw),\\
 R&=-6e^{-2w}(\Box_\eta w+dw\cdot dw),\\
 (\nabla^2R)_{ij}&=\partial_i\partial_jR-w_i\partial_jR-w_j\partial_iR
 +\eta_{ij}\,dw\cdot dR.
\end{aligned}
$$

On $|s|<1$ let $\ell=ds$, $p=dx+(\log f)'ds$, $L=(\log f)''$ and $D=F\,d/dF$. Then $p^2=1$, $p\cdot\ell=\ell^2=0$, and for any scalar function $\Psi(F)$,

$$
 d\Psi=(D\Psi)p,\qquad \partial^2\Psi=(D^2\Psi)p\otimes p+(D\Psi)L\ell\otimes\ell.
$$

Introduce the functions $U=e^{-2W}$ and $N=B+A^2$, with

$$
 A=DW,\quad B=D^2W,\quad C=B-A^2,\quad J=B+2A^2,
 \qquad r=-6e^{-2W}(B+A^2).
$$

Thus $R=r(F)$ and $\operatorname{Ric}=-2(Cp\otimes p+AL\ell\otimes\ell)-J\eta$. Write $\zeta=p(n)$ and $n^s=\ell(n)$. Squaring the covector $-2C\zeta p-2AL n^s\ell-J\eta(n,\cdot)$ with $h^{-1}$ gives

$$
 4e^{-2W}\big[(C^2+JC)\zeta^2+JAL(n^s)^2\big].
$$

The $J^2$ term vanishes by nullity, the $L^2$ term by $\ell^2=0$. The Hessian contributes $(D^2r-2A Dr)\zeta^2+(Dr)L(n^s)^2$ before multiplication by $a/3$. Consequently, with $Z=1-(2d-1)r/3$, the normalized residual contraction is exactly

$$
\begin{aligned}
 S_{\rm res}(n,n)&=P(F)\zeta^2+Q(F)L(n^s)^2,\\
 P&=-2CZ-\tfrac13(D^2r-2A Dr)+4d e^{-2W}(C^2+JC),\\
 Q&=-2AZ-\tfrac13 Dr+4d e^{-2W}JA.
\end{aligned}
$$

### 3.3. Uniform signs

The functions $P,Q$ are analytic at zero even though $p$ is defined only in the interior of the pulse. We have $A=F+2\gamma F^2$, $B=F+4\gamma F^2$,

$$
 C=F+(4\gamma-1)F^2+O(F^3),\qquad
 r=-6F-6(4\gamma-1)F^2+O(F^3).
$$

In each coefficient the linear terms $-2F$ and $2F$ cancel. The three terms in $P$ contribute respectively $-8\gamma+6-8d$, $32\gamma-12$ and $8d$ at order two; in $Q$ they contribute $-4\gamma+4-8d$, $16\gamma-4$ and $4d$. Hence

$$
 P=(24\gamma-6)F^2+O(F^3),\qquad
 Q=-(4d-12\gamma)F^2+O(F^3).
$$

Both $p_0=24\gamma-6$ and $q_0=4d-12\gamma$ are positive since $1/4<\gamma<d/3$. For example, set

$$
 M_3=1+\max_{0\le v\le1}\max\{|P'''(v)|,|Q'''(v)|\},\qquad
 F_0=\min\{1,3\min(p_0,q_0)/M_3\}.
$$

Taylor's bound by $M_3 F^3/6$ gives $P\ge p_0F^2/2$ and $Q\le-q_0F^2/2$ throughout $0<F\le F_0$. Moreover

$$
 L=-\frac{2(1+3s^2)}{(1-s^2)^3}<0\qquad (|s|<1).
$$

The two terms of the exact contraction are therefore nonnegative for all null directions at once. No uniform bound on $(\log f)'$ or $L$ is needed. At $|s|\ge1$ the pulse and all its jets vanish, so $S_{\rm res}=0$ there, including the two edges. The coefficient range is the one allowing both strict leading signs for this ansatz; no converse for other profiles or coefficients is asserted.

Conversely, $n=(1,z_0^2/2,z_0,0)$ in $(s,u,x,y)$ coordinates is null. Setting $z_0=-(\log f)'$ forces $Q\le0$ under residual NEC; letting $|z_0|\to\infty$ forces $P\ge0$. Both signs matter even far off the axis.

## 4. A global Cauchy chart

We need $e^x<2$ where $|s|<1$, while admitting the entire line $u=x=y=0$. Simply imposing $x<\log 2$ introduces a timelike boundary. Instead, let the allowed $u$ interval shrink to zero where the transverse cutoff is needed.

### 4.1. Two graphs

Set $\theta(v)=E(v)/(E(v)+E(1-v))$, a smooth nondecreasing step from zero to one on $[0,1]$. Define

$$
\begin{aligned}
 q_+(s)&=\tfrac12\theta(2s+3),\qquad q_-(s)=q_+(-s),\\
 q(s)&=2q_+(s)q_-(s)=\min(q_+(s),q_-(s)),\\
 \rho_\pm(s,x)&=\tfrac16 E(1-q_\pm(s)e^x),\\
 H(\sigma,\rho)&=\frac{2\rho}{2\rho+2(\sigma+2)+\sqrt{4(\sigma+2)^2+\rho^2}},\\
 h_+(s,x)&=H(s,\rho_+(s,x)),\qquad h_-(s,x)=-h_+(-s,x).
\end{aligned}
$$

At least one of $q_\pm$ is always $1/2$, proving the formula for $q$. Both equal $1/2$ on $[-1,1]$. In $h_+$, if $s\le-3/2$ then $q_+=0$ and $\rho_+=e^{-1}/6$; thus whenever $\rho_+=0$ we have $s>-2$. The square root and denominator are strictly positive on the composite, and the reflected graph has the same regularity. We have $-1\le h_-\le0\le h_+\le1$, with each graph zero exactly when its corresponding $\rho$ vanishes. It follows that

$$
 h_+>h_-\quad\Longleftrightarrow\quad q(s)e^x<1.
$$

The open region $V=\{h_-(s,x)<u<h_+(s,x)\}$ contains the full axis because both $\rho_\pm(s,0)$ are positive. It has $e^x<2$ on $|s|\le1$.

**Graph inequality.** Each $h_\pm$ satisfies $2h_s+h_x^2\le0$. To prove this for $h_+$, write $v=1-q_+e^x$ and $\rho=\rho_+$. Then $\rho_s\le0$ and $\rho_x^2\le4\rho$. Indeed for $0<v\le1$,

$$
 \rho_x^2=\frac{E(v)^2(1-v)^2}{36v^4}\le\frac{24}{36}E(v)=4\rho
$$

by $e^{1/v}\ge1/(24v^4)$; for $v\le0$ the derivatives vanish. For $\rho>0$ write $H=\Phi(\tilde r)$ with $\tilde r=2(\sigma+2)/\rho$, $j(\tilde r)=(\tilde r+\sqrt{\tilde r^2+1})/2$ and $\Phi=1/(1+j)$. Then $\Phi'\le0$ and $\tilde r^2|\Phi'|\le1$. For $\tilde r\ge0$ use $j\ge\tilde r$, $j'\le1$; for $\tilde r<0$ use

$$
 j'=\frac{1}{2\sqrt{\tilde r^2+1}(\sqrt{\tilde r^2+1}+|\tilde r|)},\qquad \tilde r^2 j'\le\tfrac14.
$$

Consequently

$$
 H_\sigma+2\rho H_\rho^2=\frac{2\Phi'}{\rho}(1+\tilde r^2\Phi')\le0.
$$

Since $H_\rho=-\tilde r\Phi'/\rho\ge0$ for $\sigma\ge-2$, and $\rho_s=0$ for $s<-2$, the chain rule yields $2(h_+)_s+(h_+)_x^2\le2H_\sigma+4\rho H_\rho^2\le0$. At $\rho=0$ both graph derivatives vanish. Reflection proves the other inequality.

### 4.2. The coordinates and their time orientation

Write $\Delta=h_+-h_-$ and $\sigma_0(v)=(1+e^{-v})^{-1}$. The map $\phi:\mathbb R^4\to V$ from chart coordinates $(T,\alpha,\xi,Y)$ is

$$
\begin{aligned}
 s&=\alpha, & x&=\xi-\log(1+q(s)e^\xi), & y&=Y,\\
 u&=h_-+\Delta\sigma_0(T-s), & t&=s/2+u, & z&=s/2-u.
\end{aligned}
$$

Here the graphs are evaluated at $(s,x)$. Indeed $q(s)e^x<1$ and the sigmoid lies in $(0,1)$. The smooth inverse on $V$ is

$$
 \alpha=s,\qquad \xi=x-\log(1-q(s)e^x),\qquad Y=y,\qquad
 T=s+\Lambda,\qquad \Lambda=\log\frac{u-h_-}{h_+-u}.
$$

Thus $g_1=\phi^*h$ is smooth Lorentzian and $m g_1$ has the required conformal representation with $\Omega=\sqrt m\,e^{w\circ\phi}$. Tensor calculations on $V$ transfer by pullback: the pulled-back Levi-Civita connection is torsion free and metric compatible, hence is the connection of $g_1$. This also transports covariant divergence, geodesics and affine contractions.

To check the time coordinate, put $A_-=1/(u-h_-)$ and $A_+=1/(h_+-u)$. Then $dT=ds+\sum_\pm A_\pm(du-dh_\pm)$. With $A_*=A_-+A_+$, weighted Cauchy–Schwarz gives

$$
 \eta^{-1}(dT,dT)\le -2A_*+A_*\sum_\pm A_\pm\big(2(h_\pm)_s+(h_\pm)_x^2\big)<0.
$$

For a future Minkowski causal vector $v$, $v^s,v^u\ge0$ and $(v^x)^2+(v^y)^2\le2v^s v^u$. For either graph $h_\pm$, denoted here by $h_0$,

$$
 (du-dh_0)(v)\ge v^u+\tfrac12(h_0)_x^2 v^s-|(h_0)_x|\sqrt{2v^sv^u}\ge0.
$$

Thus $ds$ and $d\Lambda$ are nonnegative on this cone. Their sum is strictly positive on nonzero future causal vectors since it is timelike. This identifies the chart orientation with the Minkowski one.

### 4.3. Endpoints of causal curves

Along a future causal curve the Minkowski coordinates are absolutely continuous on compact intervals, by smooth composition. The almost-everywhere inequalities just proved imply that $s,u,\Lambda,u-h_-,u-h_+$ are nondecreasing. If $T$ is bounded above, then on a future tail $s$ and $\Lambda$ are separately bounded above, since each is bounded below by its initial value. Both have finite limits. Also $|u|\le1$, so $t=s/2+u$ has a finite limit. The causal inequalities $|\dot x|,|\dot y|,|\dot z|\le\dot t$ imply convergence of all spatial coordinates by integration between any two tail parameters.

The limit cannot escape through either graph: $u-h_-$ stays above its strictly positive initial value, and $h_+-u=(u-h_-)e^{-\Lambda}$ stays positive with a uniform lower bound. Hence the limit is in $V$, and the inverse chart gives a future endpoint. For a past tail with $T$ bounded below, $s,\Lambda$ are bounded below, $h_+-u$ stays above its initial positive value, and $u-h_-=(h_+-u)e^\Lambda$ is bounded away from zero. The same clock estimate gives a past endpoint. This proves the stated Cauchy time property.

This also gives the usual global hyperbolicity directly. Along an ambient future causal segment with endpoints in $V$, the lower gap is at least its initial value and the upper gap at least its final value. Thus $V$ is causally convex, its diamonds are the compact Minkowski diamonds, and it inherits strong causality.

## 5. Uniform estimates and choice of amplitude

Let $M=\max(1,\|f\|_\infty,\|f'\|_\infty,\|f''\|_\infty)$ and set

$$
 K=2M+64\gamma M^2,\qquad
 \varepsilon=\min\left\{1,\frac{F_0}{2},\frac1K,
                  \frac{c}{48K},\frac{c}{64Kd}\right\},\qquad
 \delta=\varepsilon K.
$$

This is positive and $\delta\le1$. On $V$, $0\le F\le2\varepsilon\le F_0$, so Section 3 gives the pointwise NEC. Each Cartesian partial of $F$ through order two has absolute value at most $2\varepsilon M$: inside the pulse use $e^x<2$ and $s=t+z$; outside it all jets vanish. The product rule for $F^2$ gives at most four products of such terms. In particular all first and second partials of $w$ are bounded by $\delta$.

The conformal Ricci formula now gives $|R_{ij}|\le2(\delta+\delta^2)+4\delta+8\delta^2\le16\delta$ in these Cartesian coordinates. Since $w\ge0$, the scalar formula gives $|R|\le6(4\delta+4\delta^2)\le48\delta$. If $R_{ij}v^j=\lambda_{\rm Ric} h_{ij}v^j$ for a nonzero real vector, choose $i$ maximizing $|v^i|$. Then

$$
 |\lambda_{\rm Ric}|e^{2w}|v^i|\le\sum_j |R_{ij}|\,|v^j|\le64\delta |v^i|,
$$

so $|\lambda_{\rm Ric}|\le64\delta$. No eigenbasis is assumed. These scalar and spectral estimates are invariant under the coordinate change. After multiplying by $m$, they give $|a|\,|R[g]|\le48\delta\le c$ and $|b|\,|\lambda_{\rm Ric}[g]|\le64d\delta\le c$. The final sources are $S=G[g]$ and $S_{\rm res}=G[g]-T^Q[a,b;g]$, with all required properties by Sections 3 and 4.

## 6. The complete line and its average

Let $w_0(s)=w(s,0,0,0)$ in $(s,u,x,y)$ coordinates. On the axis $u=x=y=0$, define

$$
 \lambda(s)=\int_0^s e^{2w_0(v)}\,dv.
$$

This is a smooth increasing bijection of $\mathbb R$ onto itself: its derivative is at least one and equals one outside $[-1,1]$. For the inverse $s(\lambda)$, let $\Gamma$ be the inverse chart image of $(s(\lambda),0,0,0)$. Its image tangent in $V$ is $e^{-2w_0}\partial_s$, nonzero and null. The connection formula gives $\nabla_{\partial_s}\partial_s=2w_0'\partial_s$ there, canceled exactly by differentiating the affine speed. The constant metric factor $m$ does not change the connection. A future timelike curve has $\dot u>0$ almost everywhere, hence strictly increasing $u$, whereas $u=0$ everywhere on the axis. This proves achronality.

Only the Ricci term contributes to $G(k,k)$. On the axis $R_{ss}=-2(w_0''-(w_0')^2)$, so the affine integrand is smooth and compactly supported. Writing $\psi=e^{-w_0}$ yields

$$
\begin{aligned}
 \mathcal I:=\int_{\mathbb R} S(k,k)\,d\lambda
 &=-2\int_{\mathbb R}\big(w_0''-(w_0')^2\big)e^{-2w_0}\,ds\\
 &=2\int_{\mathbb R}\psi\psi''\,ds
 =-2\int_{\mathbb R}(\psi')^2\,ds<0.
\end{aligned}
$$

The boundary term vanishes because $\psi=1$ on both tails. Strictness follows from $w_0(0)>0$ and $w_0(1)=0$. This completes the proof.

## 7. Scope, analytical limits, and relation to other results

The following refinements of the witness are analytical, not conclusions of the §2 Lean declaration. We identify separately the companion declaration and the later hand calculations.

### 7.1. Sharp amplitudes at two fixed parameter pairs

Fix the §4 graphs, §3 midpoint $\gamma$, §6 axis and dimensionless affine parameter $\lambda$. A positive rescaling $\lambda\mapsto\chi_{\rm aff}\lambda$ divides $\mathcal I$ by $\chi_{\rm aff}$; without normalization there is no finite lower optimum. We optimize **only over $\varepsilon$**.

**Length versus incident energy.** The length parameter $\lambda_{\rm len}=\sqrt m\,\lambda$ gives $\mathcal I/\sqrt m$. In the incoming flat tail $k=\partial_s$ and $e_{\hat t}=(\partial_s+\partial_u/2)/\sqrt m$, so $-g(k,e_{\hat t})=\sqrt m/2$. To make that energy one use
$$
 \lambda_{\rm in}=\tfrac12\sqrt m\,\lambda,\qquad
 \mathcal I_{\rm in}=2\mathcal I/\sqrt m .
$$
Neither is chart time $T$. For the physical stress divide the geometric integral by $8\pi G_{\rm N}$ as well. For the mirror in its original coordinates replace $\sqrt m$ in **both** conversions by $\sqrt a\,\sigma_{\rm mir}$ (§7.6).

The range of $F$ on $V$ is $[0,2\varepsilon/e)$: at $s=u=0$ every $x<\log2$ occurs. Raising an index in §3.2 gives eigenvalue $-U(J+2C)=-3UB$ on $p^\sharp$ (flat sharp), and $-UJ$ on its orthogonal complement up to a square-zero term proportional to $\ell^\sharp\otimes\ell$. Thus the three dimensionless amplitudes to bound are
$$
 6UN,\qquad 3dUB,\qquad dUJ.
$$
The last must not be dropped without comparing it. Differentiating $r=-6UN$ and inserting in §3.2 gives
$$
\begin{aligned}
 P/(2U)&=D^2N-6A\,DN+6A^2N-2dCA^2-Ce^{2W},\\
 Q/(2U)&=DB-2(d-1)AB-Ae^{2W}.
\end{aligned}
$$

**Uniform signs.** For $d=1,31/9$ the respective $\gamma$ are $7/24,151/216$. Throughout $0<F\le1/500$ both satisfy
$$
 F\le A\le1.003F,\quad F\le B\le1.006F,\quad F\le DB\le1.012F,
 \quad 0<C\le B,\quad DN=DB+2AB\le1.018F .
$$
These follow from the quadratic formulas and $A^2\le1.003^2 F^2$. Also $2F\le e^{2W}-1\le2.02F$ by $2W\le2.003F$ and $e^t\le1/(1-t)$ for $0\le t<1$. Since $DB-A=6\gamma F^2$,
$$
 \frac{Q}{2UF^2}\le 6\gamma-2(d-1)-2<0.
$$
For the other sign, $D^2N-C=12\gamma F^2+A^2+2B^2+2A\,DB\ge(12\gamma+5)F^2$. Using $2dCA^2/F^2\le 2(31/9)(1.006)(1.003)^2/500<0.014$ gives
$$
 \frac{P}{2UF^2}\ge12\gamma+5-6(1.003)(1.018)-0.014-2.02(1.006)>0.32 .
$$
These inequalities control the whole interval, including the field values needed below; they do not assume the conservative Taylor radius of §3.3 reaches that far.

**First constraint and extremum.** For each $Y_0=B,N,J$, $DY_0\ge F$, $Y_0<1.011F$, and hence $D(UY_0)=U(DY_0-2AY_0)>0$. Also $3B-J=2C>0$. For $d=1$ the trace dominates; for $d=31/9$ we have $2N/B=2(1+A^2/B)<2.005<d$, so $3dUB$ dominates. Denote the larger test by $\mathcal B$. At $c=1/100$ define $F_*$ by $\mathcal B(F_*)=c$ on this interval. The following rational brackets have $\mathcal B$ strictly below $c$ at the left endpoint and above it at the right: substitute $t=2W$ and use $1-t+t^2/2-t^3/6\le U\le1-t+t^2/2$.

| $d$ | $\mathcal B$ | proved bracket for $F_*$ | $\varepsilon_*=eF_*/2$ (approx.) | $\mathcal I(\varepsilon_*)$ (quadrature) |
|---|---|---|---|---|
| $1$ | $6UN$ | $(0.0016662,0.0016663)$ | $0.002264617$ | $-4.19989\times10^{-6}$ |
| $31/9$ | $3dUB$ | $(0.0009670,0.0009671)$ | $0.001314292$ | $-1.41524\times10^{-6}$ |

At $\varepsilon_*$ the limiting value $F_*$ is not attained, but the amplitude is admissible. Every larger amplitude includes an interval immediately above $F_*$ and so fails, regardless of any later decrease. Using $M\ge1$ in §5 and $e>2.718$, the two sharp amplitudes exceed the respective recipe values by factors greater than $299$ and $1350$. On the axis,
$$
 \mathcal I=-4\int_0^1 UA^2\left(\frac{2s}{(1-s^2)^2}\right)^2ds,\qquad
 F=\varepsilon e^{-1/(1-s^2)},\qquad D(UA^2)=2UAC>0.
$$
Thus the most negative integral in each family occurs at the proved amplitude maximum. The decimals are **not enclosures**: bisect the stated bracket 50 times and average the displayed integrand at $s=(j+1/2)/n$, $0\le j<n$, with $n=1000,2000$ (same displayed rounding). No sampled extremum is used in the proof.

**Couplings and scales.** In general $\mathcal F\ge1-c/3$ and $Z\ge1$ here, so any specified floor below one for $\mathcal F$ can be met by reducing $c$. At the two optima $\inf\mathcal F=1-2U(F_*)N(F_*)$ is **not attained**, whereas $\min Z=1$ on the exterior. The infima are $299/300$ and approximately $0.99806264$. The suprema of $(|aR|,\max |b\lambda_{\rm Ric}|)$ are approximately $(0.01,0.00499168)$ and $(0.00581207,0.01)$. In the two §2 prescriptions this gives
$$
 (\sup\ell_{\rm P}^2|R|,\ \sup\ell_{\rm P}^2|\lambda_{\rm Ric}|)
 \simeq (11.310,5.645)/N_s,\qquad (0.3652,0.1824)/N_v
$$
respectively, taking the supremum over all real eigenvalues too. A single shifted scalar at this optimum is not a sub-Planckian example. Both examples meet a floor of $1/2$ for $\mathcal F$ but not a floor of one. This multiplier belongs to the $R^2$ sector only, not a measurement of the full theory's gravitational coupling.

On the incident-energy clock the two numerical estimates give $\ell_{\rm P}\mathcal I_{\rm in}\simeq-2.825\,10^{-4}/\sqrt{N_s},-2.244\,10^{-5}/\sqrt{N_v}$ respectively. The spectral constraint active for the vector benchmark is the **simple** eigenvalue $-3UB$ in normalized units, not the triple $-UJ$.

**One observer, not an extremum.** At $s=0.9,\ u=y=0,\ e^x=1.9$ both graph gaps are positive. For the Cartesian unit observer $e_{\hat t}=m^{-1/2}e^{-w}(\partial_s+\partial_u/2)$, §3.2 gives
$$
 mR_{\hat t\hat t}=U[J-2(Cp_s^2+AL)],\qquad
 p_s=-2s/(1-s^2)^2 .
$$
Substituting the two optimal amplitudes gives $\ell_{\rm P}^2R_{\hat t\hat t}\simeq-74.874/N_s,-2.4142/N_v$, respectively. Even one vector, with both scalar and spectral numbers below one, exceeds one in magnitude here without an adjustable boost. The null part invisible to the spectrum contributes to this component.

### 7.2. Residual fields and energy conditions

Use either §5 or the admissible positive amplitudes of §7.1. Work in ambient coordinates with metric $m h$ on $V$. Retaining the metric terms gives
$$
 S_{\rm res}=H_\eta\eta+P\,p\otimes p+QL\,\ell\otimes\ell,\qquad
 H_\eta=S_{\rm res}(\partial_y,\partial_y).
$$
All contracted $\ell$ terms drop out of $H_\eta$, which is a function of $F$ alone. The $x$ divergence equation is $D(H_\eta+P)+2A(H_\eta+P)-A(4H_\eta+P)=0$: the first term is the flat divergence, the others the connection correction. Thus
$$
 U(H_\eta+P)=-3\int_0^F U(v)A(v)P(v)\,\frac{dv}{v}
$$
by the zero exterior value. In particular $H_\eta<-P<0$ in the pulse.

**Separate equations.** In Einstein units define
$$
 \varphi(F)=\int_0^F\frac{\sqrt{P(v)}}{v}\,dv,\qquad
 \mathcal V(\varphi(F))=-\frac{U}{m}(H_\eta+P/2).
$$
Since $P/F^2$ extends analytically to $p_0>0$ and is positive throughout the chosen interval, the integrand extends smoothly and positively at zero. The map is strictly increasing with smooth inverse on its range, including a local continuation at zero. The potential is single valued, positive inside, and
$\mathcal V(\varphi)=\varphi^2/(2m)+O(\varphi^3)$ since $H_\eta+P=O(F^3)$ and $\varphi=\sqrt{p_0}F+O(F^2)$. In particular $\mathcal V(0)=\mathcal V'(0)=0$. No unique continuation of this potential beyond the field range is required. In physical units the canonical scalar is $\varphi/\sqrt{8\pi G_{\rm N}}$ and its potential energy density is $\mathcal V/(8\pi G_{\rm N})$.

Now $d\varphi=\sqrt P\,p$ and $g^{-1}(d\varphi,d\varphi)=UP/m$ in this representation. The canonical stress
$$
 d\varphi\otimes d\varphi-
 \left(\tfrac12 g^{-1}(d\varphi,d\varphi)+\mathcal V\right)g
 =P\,p\otimes p+H_\eta\eta
$$
matches the entire nondust block. The remainder $QL\,ds\otimes ds$ is nonnegative null dust. Its future generator $-g^{-1}ds=(U/m)\partial_u$ is affinely geodesic (a null gradient) and divergence free by $u$ independence of $U$ and the volume density. It transports $QL$ unchanged, so the dust is separately conserved. Scalar conservation then gives $(\Box_g\varphi-\mathcal V'(\varphi))d\varphi=0$, hence the field equation since $\partial_x\varphi=\sqrt P>0$ inside. Outside, $\varphi=0$ solves it. At the edges $Q=O(F^2)$ times the rational pole $L$ extends smoothly by zero with every jet zero, as do the scalar and both stresses by flatness of $f$; no surface source is needed. This is an engineered classical realization **of the residual alone**.

**Global tests.** In an orthonormal frame with spatial axis along the scalar gradient the scalar density is $-UH_\eta/m$ and the pressures are $U(H_\eta+P,H_\eta,H_\eta)/m$. The density dominates all pressure magnitudes, with equality in two directions. Adding positive null dust preserves the dominant energy condition (DEC), hence also the weak (WEC) and null (NEC) conditions. For the strong condition (SEC), take unit timelike vectors orthogonal to $p$ boosted toward $\partial_u$ so $ds(v)\to0$. The residual trace-reversed contraction is then $-\mathcal V+QL\,ds(v)^2$, negative for sufficiently large boost in the interior. Dust alone has zero trace and obeys SEC too. By §6 there is a point with $T^Q_{kk}\le G_{kk}<0$, a comparison of contractions, not tensor norms. NEC failure excludes WEC and SEC by the timelike-to-null limit, and excludes DEC via WEC.

| Tensor on $V$ | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Total $G$ | fails | fails | fails | fails |
| Local term $T^Q$ | fails | fails | fails | fails |
| Residual $G-T^Q$ | holds | holds | holds | fails |
| Reconstructed scalar | holds | holds | holds | fails |
| Null dust | holds | holds | holds | holds |
| Independently specified quantum state | unknown | unknown | unknown | unknown |

The scalar's inverse length $1/\sqrt m$ is read from $\mathcal V''(0)$; this field is not one of the massless conformal species in §2. The DEC deduction needs only the strict pulse signs, so it also applies to the smaller pulses below. Neither a matter continuation past that range nor its energy conditions are established. The [different throat construction](cauchy-chart-counterexamples.md) has a formal WEC hypothesis; our stronger residual conclusion is analytical.

### 7.3. Domain, achronality and the natural extension

The inclusion of $(V,mh)$ into $(\mathbb R^4,mh)$ is a smooth isometric embedding **onto a proper open subset**, not a proper map: at $s=x=y=0$ the ambient compact segment $0\le u\le h_+(0,0)$ has noncompact preimage. The coordinate $u$-width, not a proper length, is $\Delta(0,0)=2H(0,e^{-2}/6)\simeq0.0112146$ and $\Delta(0,x)\to0$ as $x\uparrow\log 2$. At any fixed base point $(s,x,y)$ with positive width, $\partial_u$ is affine since $w_u=0$, yet its parameter interval is bounded. The global chart is not null complete.

Nor is the chart timelike geodesically complete: take a short ambient timelike geodesic crossing the upper graph at $s=x=y=0$ from inside. The graph conormal pairs strictly positively with a future timelike tangent, so restriction loses an endpoint at finite proper time.

By the conformal connection formula the unparametrized null geodesics are straight. The affine conversion factor is proportional to $e^{2w}$, bounded above and below on $V$. A two-sided complete null geodesic must therefore contain an entire flat line. Bounded $u$ forces constant $u$ and then nullity forces constant $x,y$. At fixed $x$, $h_+\to0$ as $s\to+\infty$ and $h_-\to0$ as $s\to-\infty$, forcing $u=0$. Exactly $x<\log2$ survives for all $s$. These lines are indexed by **two** coordinates $(x,y)$; their union is the **three-dimensional** sheet $u=0,\ x<\log2$ with free $(s,x,y)$. They are achronal even in the full extension by strict timelike increase of $u$; each has the §6 negative integral with $\varepsilon$ replaced by $\mu=\varepsilon e^x$ and $d\lambda=ds/U$ on that line. This sheet restriction belongs to the §4 graphs, not to the pulse.

**How wide can the cut be?** Replace $h_\pm$ by $\omega_g h_\pm$ with a common $\omega_g>0$. The transverse aperture, complete sheet, source inequalities and line normalization are unchanged. Within this one-parameter family the exact global-hyperbolicity limit is
$$
 \omega_g\le\omega_*=\frac{24e^{z_*}}{z_*^2(z_*-1)^2}\simeq8.70491,
 \qquad z_*=(5+\sqrt{17})/2 .
$$
Indeed for $\rho_+>0$, put $z_g=(1-q_+e^x)^{-1}\ge1$. Then $\rho_x^2/\rho=e^{-z_g}z_g^2(z_g-1)^2/6$, maximized at $z_*$ by logarithmic differentiation. Thus $\omega_g\rho_x^2\le4\rho$ in the stated range. The chain-rule proof of §4.1 gives the graph inequality after scaling; §4.3 uses $|u|\le\omega_g$ instead of one. In particular a fourfold widening is a strict globally hyperbolic extension even at either optimum. The limiting central coordinate width is about $0.0976222$.

For necessity, fix the maximizing $x$ on the late tail $q_+=1/2$, where $\rho_s=0$ and the gap is positive. The upper graph's squared flat conormal is
$$
 2\omega_g H_\sigma+\omega_g^2 H_\rho^2\rho_x^2
 =\frac{4\omega_g\Phi'}{\rho}
 \left(1-\frac{\omega_g\rho_x^2}{4\rho}\tilde r^2|\Phi'|\right).
$$
As $s\to\infty$, $\tilde r^2|\Phi'|\to1$. Above the threshold the boundary is therefore timelike at a finite point. Flatten it in a small coordinate box with a timelike coordinate direction tangent to the boundary. Two interior endpoints at opposite small times and the same sufficiently small inward distance have in their diamond a sequence at time zero approaching the boundary: the straight coordinate segments stay inside and have slopes as close to timelike as needed by taking that distance small compared with the time separation. The diamond is not compact. This tests global hyperbolicity, not just one clock. It does not optimize over other graph shapes.

**Sharp width allowing other cuts** [32, A02i.2–4]. At either §7.1 optimum take any globally hyperbolic open cut of the same ambient metric containing the entire axis. On the axis component the cap is equivalent to requiring **every active point** to satisfy
$$
 x<X_c(s)=\log2+\frac{s^2}{1-s^2}.
$$
Indeed continuity of $F$ from zero excludes passage through the first forbidden interval; equality at $F_*$ is impossible by openness and $F_x=F$. Conversely $F<F_*$ suffices. This is containment, not equality of sets: the §4 graphs already omit allowed events.

Assume this cap on the axis component. At $s=s_0,\ x=y=0$ the connected $u$ interval containing zero lies in $(-H_c(-s_0),H_c(s_0))$, where
$$
 H_c(s_0)=\inf_{-1<s<1,\ s<s_0}\frac{X_c(s)^2}{2(s_0-s)},\qquad \inf\varnothing=+\infty .
$$
Indeed if an interior $u$ exceeds one such cost, choose $u_1>0$ smaller than the excess. From a sufficiently early axis point there is an inside route to $(s_0,u,0,0)$ along the axis then the fibre. But there is also a flat timelike route through $(s,u_1,X_c(s),0)$, by the two strict flat cone inequalities. Interpolate spatial paths at equal Minkowski time. Speeds remain at most one by convexity. Parameters for which the whole path stays inside form an open set by compactness of the path and a closed set by compactness of the intrinsic diamond in ambient coordinates. This would force the forbidden event inside. Reverse $(s,u)$ for the lower bound.

A single cut realizes all these endpoint suprema and infima. Remove the ambient causal future and past of
$K_c=\{(s,0,x,y): |s|<1,\ x\ge X_c(s)\}$ and take the axis component. Both removed sets are closed: bounded converging endpoints bound transverse displacement from the sources by causality, and $X_c$ diverges at the edges, so a subsequence of sources converges in $K_c$. The complement is causally convex by transitivity, with compact diamonds and inherited strong causality. Equal $u$ along a causal segment forces equal transverse coordinates, so the axis survives; vertical null segments remove all forbidden points. Minimizing transverse distance to the sources gives precisely the displayed cost, attained when finite. The surviving interval connects to the axis. This proves global hyperbolicity, not a specific smooth chart clock for this cut.

For $s_0\ge0$ take $s=-z_c$ to maximize the available time at fixed $|s|$. With $L_c=\log2$, the stationary equation
$$
 4z_c(s_0+z_c)=[L_c+(1-L_c)z_c^2]\, (1-z_c^2)
$$
has exactly one root in $(0,1)$ by opposite monotonicity ($2L_c>1$). At zero, $z_c^2\simeq0.1563163$ and the central width $2H_c(0)\simeq1.951676$ (rounded, not proper distance). As $s_0\to\infty$, $z_c\sim L_c/(4s_0)$ and $2s_0 H_c(s_0)\to L_c^2$. Thus no such cut contains an open bundle of entire **parallel** $s$ lines around the axis. This does not optimize amplitude over cuts.

**Tilted generators** [32, A02i.5–7; 34, A02i.8–8a]. Instead take the connected image of $s,y\in\mathbb R,\ r_c>0,\ |v_c|<1/8$ under
$$
 x=\tfrac12-r_c+sv_c,\qquad u=-r_cv_c+sv_c^2/2,\qquad
 Q_c=(x-\tfrac12)^2-2su=r_c^2 .
$$
The label Jacobian in $(x,u)$ is $r_c$. The root of $u-v_c(x-1/2)+sv_c^2/2=0$ with positive derivative is unique and smooth, including at $s=0$. The flat metric is $(dr_c-s\,dv_c)^2+dy^2+2r_c\,ds\,dv_c$. This is the flat Kundt transformation [33, §2 (8), (11), Fig. 1] with their $(x,u,v)=(r_c,-v_c,s/(2r_c))$, $G_{\rm Kundt}=0$, $X=1/2-x$, $T+Z=s$, $T-Z=2u$ in their Minkowski notation. The old axis survives and $x<5/8<\log2$ on the support. Thus §5 and both §7.1 benchmarks work without changing amplitude.

An explicit clock is
$$
 T_c=(s+u)+(s+u)/Q_c-\operatorname{artanh}(8v_c).
$$
All three terms are nondecreasing on future causal curves. Indeed $-r_c\,dv_c=du-v_c\,dx+v_c^2ds/2$ is nonnegative by completing the null square. In the **three** projected coordinates $(s,u,x-1/2)$, inversion by $Q_c$ has differential a positive multiple of reflection in a spacelike normal, preserving the time cone. The first two differentials are timelike even after adding the $y$ coordinate, hence so is their sum with the third. A bounded upper clock on a future tail bounds each term, giving a finite ambient limit by the flat speed bound. A nonzero projected null limit would make inverted time diverge; the projected origin is spacelike separated from every interior projection. Thus $Q_c$ stays positive at the limit and the third term keeps $v_c$ interior. Reversing the argument gives the past endpoint. At fixed labels the clock slope is $(1+v_c^2/2)(1+r_c^{-2})>0$, so $(T_c,\log r_c,\operatorname{artanh}(8v_c),y)$ is a global real chart.

Each fixed-label line is straight and null, complete by its flat tails and achronal even in the ambient space by flat null separation. The §6 integral is strictly negative since $F=\varepsilon e^{1/2-r_c+sv_c}f(s)$ is nonconstant. Negativity is uniform away from zero on compact label boxes by continuity, not as $r_c\to\infty$. Conversely bounded affine conversion requires a full flat line. Constant-$s$ lines vary $u$ and lose at least one end by $Q_c>0$ or, at $s=0$, the tilt restriction. On any other line put $x-1/2=d_c+a_c s,\ y=y_0+j_c s,\ u=u_0+(a_c^2+j_c^2)s/2$. Then
$$
 Q_c=d_c^2+2(d_ca_c-u_0)s-j_c^2s^2 .
$$
Positivity for all $s$ forces $j_c=0,\ u_0=d_ca_c$; at zero $d_c<0,\ |a_c|<1/8$. These are exactly the fibres. The **image** is open, not the set of complete directions. Even an arbitrarily small nonzero $j_c$ forces finite exit.

Both new cuts retain the §7.2 energy rows, including the residual realization, since the same $F$ ranges suffice and the negative axis survives. Both lose vertical null endpoints at finite cost at the centre (tilted interval $|u|<1/16$). Both extend smoothly into the ambient spacetime and are timelike incomplete by the timelike-chain argument below.

**Full continuation.**

The full ambient metric has Minkowski causal structure and is globally hyperbolic, and $e^{2w}\ge1$ gives infinite affine length on both ends of each null line. It is timelike complete too. Normalize $h(\dot c,\dot c)=-1$ in proper time for $h$. The constants $p_u=e^{2w}\dot s\ne0$ and $e^{2w}\dot y$ follow from translation symmetry. The equation $d(e^{2w}\dot x)/d\tau=-A$ gives $d^2x/ds^2=-e^{2w}A/p_u^2\le0$. On a finite proper-time interval $s$ stays bounded, so the tangent-line upper bound on $x$ bounds $w,A$. Thus $e^{2w}\dot x$ stays bounded and $|\dot s|$ stays away from zero. Normalization bounds $\dot u$; positions and velocities stay in a compact set and the geodesic continues. A constant factor $m$ changes none of these completeness claims.

In particular the **ambient** metric has no proper connected smooth isometric extension of the same dimension. By uniqueness, any timelike geodesic segment starting in its image must stay there. Reachability by short timelike geodesic segments with either orientation has open equivalence classes: in a convex normal neighborhood use a point just to the future of two sufficiently close points. Connectedness gives one class. Conversely, every proper open restriction of this full formula is extendible, including the lens.

**Where positivity fails.** At $s=0$ increasing $x$ passes through $C=0$ since $C>0$ near zero and $C<0$ for large $F$. This is beyond the cut for our witnesses (otherwise the next strict violation would contradict positivity, also by continuity at the cut). Here $B=A^2$, $F=2A-A^2$, $1<A<2$ since $A>F>0$, and $DB=3A^2-2A$, $D^2B=7A^2-6A$. The $d$ term in §7.1 vanishes, giving
$$
 P=2UA(2A^3-12A^2+15A-6)<0;
$$
the cubic decreases from $-1$ on $[1,2]$. For $n_\omega=\omega\partial_s+(2\omega)^{-1}\partial_u+\partial_x$ with $\omega>0$, nullity and $L(0)=-2$ give $S_{\rm res}(n_\omega,n_\omega)=P-2Q\omega^2<0$ for small $\omega$. Thus all three tensors $G,T^Q,S_{\rm res}$ fail all four global tests in the full extension; the first two already fail in $V$. The §7.1 amplitude bounds also fail immediately above $F_*$ at the optimized amplitudes. The graphs are sufficient cuts, not asserted sign-transition surfaces. No inextendible witness can come from retaining this formula on an open subset of this ambient spacetime. Other continuations or different inextendible witnesses are not ruled out.

**How many complete directions can a cut retain?** The tilted cut attains the upper bound of **one per event** in any globally hyperbolic open restriction of this fixed exponential pulse with global residual NEC, even without a cap or a prescribed axis [36, §3.2; 37, A02i.9–10]. The relevant exclusion extends beyond the crest: at a positive root $F_C$ of $C$, the contraction above at each fixed $|s|<1$ is $P(1+\omega p_s)^2+QL\omega^2\to P<0$. Thus the whole surface $x=\log(F_C/\varepsilon)+1/(1-s^2)$ is forbidden, for all $u,y$.

For clarity, at an intersection of two complete lines the diamond argument used for width applies in **both** orders. Each line must cover its full flat line since finite flat endpoints cost finite affine length. For changing-$s$ lines write $\mathbf z=(x,y)=\mathbf z_i+s\mathbf v_i$, $u=u_i+s|\mathbf v_i|^2/2$. The supporting planes are $u=B_i(s,\mathbf z)=u_i+\mathbf v_i\cdot(\mathbf z-\mathbf z_i)-s|\mathbf v_i|^2/2$. Any point strictly between them is timelike between sufficiently early and late endpoints on the respective lines: for example the first test is $2(s-s')(u-B_1)>|\mathbf z-\mathbf z_1-s\mathbf v_1|^2$ as $s'\to-\infty$. The endpoints are linked **inside** via the intersection. Hence the planes must agree on the forbidden surface, forcing equal $y$ slopes by free $y$ and equal $x$ slopes by $x\to\infty$ as $s\uparrow1$. If one line is vertical at $s_0$, arbitrarily early or late vertical endpoints force inclusion of $s>s_0,\ u<B_i$ and $s<s_0,\ u>B_i$ for the other line. One region meets the forbidden surface. There is only one vertical direction. This uses neither causal convexity for unlinked points nor an obstruction for changed profiles.

**Redesigning the transverse end.** There is a stronger but symmetry-dependent obstruction [22]. Retain the normalized law, the same global conformal coordinates and both translations, allowing arbitrary smooth $w(s,x)$ past an incoming small-pulse tail. Fix an active $s$, a starting point $x_0$ far enough left that the original tail through $x_0$ has $A,C,P>0$, and a connected transverse interval with smooth neighborhoods to its right. Assume residual NEC throughout. With $r=-6U(B+A^2)$, one has
$$
 \Pi_x=-3A(\Pi-T_y),\quad \Pi-T_y\ge0,\qquad
 \frac{\Pi}{3}=U[A^2+U(B^2-2A\partial_x B+(d+3)A^4)] .
$$
Indeed the nonmetric part has indices $ss,sx,xx$; in the mixed divergence at lower index $x$ the extra flux differentiates in $u$, giving $\Pi_x+4A\Pi-A(\Pi+3T_y)=0$. Large transverse slope in the null test of §3.3 gives the inequality, **not** $\Pi\ge0$. For the pressure use $R_{xx}=-3B$, $H^{(1)}_{xx}=-6A r_x+18U(A^4-B^2)$ and $H^{(3)}_{xx}=3UA^4$ (§8.1).

Put $dl_\perp=e^w dx$, with dots denoting $d/dl_\perp$. Then $q_\perp=e^{-w}A$, $v_\perp=\dot q_\perp=UC$, and
$$
 \Pi/3=q_\perp^2+v_\perp^2-2q_\perp\dot v_\perp-6q_\perp^2v_\perp+dq_\perp^4,\qquad
 r=-6(v_\perp+2q_\perp^2).
$$
The incoming tail gives $\Pi_0<0$ by §7.2; the subscript zero here denotes $x_0$. While $v_\perp>0$, $q_\perp$ grows and $\Pi$ cannot increase. A first zero of $v_\perp$ would give $2q_\perp\dot v_\perp=q_\perp^2+dq_\perp^4-\Pi/3>0$, impossible. Thus $(e^{-w})_x=-q_\perp\le-q_{\perp,0}$ yields $x-x_0<1/A_0$. Also $\dot v_\perp+3q_\perp v_\perp>q_\perp/2$, so $d(v_\perp+3q_\perp^2/2)/dw>1/2$. For $x>x_0$ this gives $|r|-|r_0|>3(w-w(x_0))$. With the scalar cap the reach improves to
$$
 x-x_0<\frac{1-e^{-(c-|r_0|)/3}}{A_0}
$$
for positive displacements, with none allowed at initial saturation.

Even without a cap, $Y_\perp=v_\perp/q_\perp^2$ satisfies
$$
 \frac{dY_\perp}{dw}=\frac1{2q_\perp^2}-\frac{\Pi}{6q_\perp^4}
 +\frac d2-3Y_\perp-\frac32Y_\perp^2 .
$$
It cannot cross below $Y_{\min}=\min\{Y_{\perp,0},(\sqrt{9+3d}-3)/3\}>0$. Integrating $d(1/q_\perp)/dl_\perp=-Y_\perp$ gives $l_\perp-l_{\perp,0}<1/(q_{\perp,0}Y_{\min})$. This is a transverse proper distance in normalized units, not a null affine length. If the maximal interval is a global product with unrestricted $u,y$, it also bounds a spacelike geodesic: hold $s,y$ fixed, take $\dot x=e^{-w}$ and integrate $d(-e^{2w}\dot u)/dl_\perp=w_s$. These solve the unit spacelike geodesic equations up to the missing transverse end. Neither conclusion tests extensions losing the translations or changing the global chart.

### 7.4. Joint amplitude and variation test

For $m=|a|>0$, as a separate diagnostic require §2 **and**, everywhere,
$$
 m|g^{-1}(dR,dR)|\le\kappa^2 R^2,\qquad
 m|\Box_gR|\le\kappa^2 |R|,\qquad 0<\kappa<1 .
$$
For example $\kappa=0.1$ tests a ten-scale separation. At a zero of $R$ both left sides must vanish; do not divide there. These invariant tests can miss null jets. In the conformal Cartesian orthonormal frame one can additionally impose $\sqrt m\,|e_x R|\le\kappa|R|$ and $m|(\nabla^2 R)(e_x,e_x)|\le\kappa^2|R|$, $e_x=m^{-1/2}e^{-w}\partial_x$. At $a=0$ the literal invariant tests are automatic and this frame normalization is undefined. For $b\ne0$ the nontrivial alternative is
$$
 |b|\,|g^{-1}(dR,dR)|\le\kappa^2 R^2,\qquad
 |b|\,|\Box_gR|\le\kappa^2|R|,
$$
again including zeros. For frame tests replace $m$ by $|b|$ and specify a regular physical frame, e.g. $e_x=U_E\partial_x/\sqrt{|b|}$ on the endpoint domain of §7.6.2. These are extra hypotheses, not changes to §2.

For the exponential pulse on $R\ne0$ the two signed invariant ratios are
$$
 \frac{m\,g^{-1}(dR,dR)}{R^2}=U(Dr/r)^2,\qquad
 \frac{m\,\Box_g R}{R}=U(D^2r+2A Dr)/r.
$$
The corresponding frame ratios are $\sqrt U\,Dr/r$ and $U(D^2r-A Dr)/r$. **All four tend to one** at $s=u=0,\ x\to-\infty$ for every fixed $\varepsilon>0$, since $r=-6F+O(F^2)$. The flat exterior passes at zero, but no positive amplitude passes the joint relative test. Absolute fixed-order frame derivatives in coefficient units can instead be made uniformly small: all fixed jets of $f$ are bounded and $e^x<2$ where they contribute.

At fixed $x<\log2,y$ the sequence $u=0,\ s\to1^-$ is **null**. To test a single timelike observer instead, take $u=(s-1)/2$ near that edge, so $z=1/2$ and $-2\,ds\,du=-ds^2$. Both graph gaps are strictly positive at the limit and hence on a short interval. The unit tangent is exactly $e_{\hat t}$ of §7.1, not assumed geodesic. By $u$ independence the same component
$$
 \sqrt m\,|e_{\hat t}R|/|R|=\sqrt U\,|p_s Dr/r|
$$
diverges along this worldline, despite vanishing absolute jets at the edge. Replacing $m$ by $\max(m,|b|)$ in the tests cannot help. Large species counts can enlarge $\sqrt m$ in Planck units; they do not suppress these relative ratios or establish small fluctuations, stability, or bounds on omitted terms.

**Simultaneous absolute bounds.** Fix the coefficients, a finite order $j_{\max}$ and a bound on the initial rapidity relative to the conformal Cartesian tetrad. On the original and tilted cuts, for every future causal path starting anywhere and any such parallel-transported tetrad,
$$
 m^{1+j/2}|(\nabla^j\mathrm{Riem})_{\rm frame}|=O(\varepsilon)
 \qquad(0\le j\le j_{\max})
$$
componentwise, uniformly in path and endpoints [36, §6.2; 37, A02h.3–4]. The same holds for $G,T^Q$ and with $O(\varepsilon^2)$ for $S_{\rm res}$ by full linear cancellation (§7.6.1 with $\hat a=-1$, $\Box_\eta F=F$). In normalized coordinates all fixed jets of $w$ cost $O(\varepsilon e^x)$ on support. What matters for parallel transport is the **integrated** connection. On the graphs the active Cartesian time span is at most three. In the tilted cut $u$ need not be bounded, but $|u|\le r_c/8+1/128$ on support gives $x\le11/16-8|u|$. With $s,u$ nondecreasing,
$$
 \int_{|s|\le1}e^x\,dt=\int_{|s|\le1}e^x(ds/2+du)
 \le e^{5/8}+e^{11/16}/4 .
$$
Cartesian speeds are at most one, so the transport matrix and inverse have norm at most $\exp(O(\varepsilon))$ by the linear transport equation. Restoring the orthonormal scale gives the powers of $m$ above. Thus the cap, a floor arbitrarily close to one and any prescribed positive absolute tolerances through that order are compatible with strict negativity. This is not uniform in initial boost or order, does not give a fixed negative margin as $\varepsilon\downarrow0$, and supplies no parallel congruence as in [6, §II.A–B].

**Why the path and cut matter** [42–44]. In the conformally normalized coordinate basis the connection in direction $i$ is $\delta^a_i w_b-\eta_{ib}w^a$ (flat raising). At $s=y=0$ its $x$ matrix is zero and its $u$ matrix is $A(x)N_0$, where $N_0$ sends the $s$ basis vector to the $x$ vector, that one to the $u$ vector and the rest to zero. A small $(x,u)$ rectangle inside either cut gives a null rotation $\exp(\pm\Delta u\,\Delta A\,N_0)$ with $\Delta A\ne0$ since $B>0$. After $n$ circuits the transported $s$ vector has transverse component $\pm n\Delta u\,\Delta A$. At a base point with $Dr\ne0$, $dR$ on it grows linearly from fixed initial data; it is a fixed combination of tetrad vectors. The loop is not future causal.

On the cut deleting both causal shadows of $K_c$, take
$$
 0<s<1,\quad u=-1/8,\quad y=0,\quad x=X_c(s)-\log2 .
$$
No past source has small enough $u$. Reaching a later source would cost at least $(\log2)^2$ in squared transverse displacement, against budget $2(s'-s)/8<1/4$. Moving back to $x=0$, then to $u=0$, preserves exclusion, so the events are in the axis component. Here $F=\varepsilon/e$ is constant. At either optimum or any smaller positive amplitude, $C>0$, so $mR_{\hat t\hat t}=U[J-2(Cp_s^2+AL)]\to-\infty$ as $s\uparrow1$: the fourth-order pole beats the third. This is a sequence of **different unboosted starting events**, not blow-up on one worldline.

**Width with bounded derivatives** [44–46]. At either optimum replace $X_c$ in the source by any continuous $0<B_c\le X_c$ diverging at both ends. The same closed-shadow proof gives a globally hyperbolic cut with the corresponding fibre costs, complete achronal axis, cap and §7.2 signs. It remains extendible and incomplete by the central vertical segment and timelike-chain argument. Near $-1$ put $\underline B_c(s)=\min_{-1<z\le s}B_c(z)$; near $+1$ take the minimum over $s\le z<1$. For fixed integer $j\ge0$, bounded curvature derivatives through order $j$ under the causal transport test above are equivalent to
$$
 X_c-\underline B_c\ \ge\ k_c\log(1/h_c)-O(1)
 \quad\text{at both ends},\qquad h_c=1-|s|,\quad k_c=2j+4 .
$$

The minimum matters. Near $-1$, $u>0$ forces $x<\underline B_c$ by earlier sources at the same transverse position; $u\le0$ forces $x<B_c(0)$ by the central source. Conversely $u=1,\ y=0,\ x=\underline B_c-1$ is inside for small $h_c$: earlier sources cost at least one against $2(s+1)<1$, and the horizontal then vertical route connects to the axis. Reflect $(s,u)$ at the other end. Testing $u=0,x=B_c-1$ instead, as proposed in [45], can hit a shadow from *another* slice, even for $B_c=X_c$.

At any active events tending to an edge, bounded initial Cartesian curvature requires $F=O(h_c^4)$ by $C\ge F/2$, $A=O(F)$ and the pole comparison above. Then the all-$s$ component of $\nabla^j\operatorname{Ric}$ is $-2Fp_s^{j+2}(1+O_j(h_c)+O_j(F))$: a derivative hitting a log slope loses a pole order, and each connection insertion contributes an extra $F$ since $\partial_s^iF=O_i(Fh_c^{-2i})$. The null basis is bounded relative to the tetrad. Thus $F=O(h_c^{k_c})$ is necessary; evaluating at the inside events gives the gap.

Conversely the gap and the bump at negative $x$ give $F=O(\varepsilon h_c^{k_c}e^{-x_-/2})$, $x_-=\max(0,-x)$, bounding all jets needed through $j+2$. To control transport, compare to the source at $(s-1)/2$ for positive $u$, $(s+1)/2$ for negative $u$. Its ceiling is $O(1/h_c)$ and longitudinal separation at least $h_c/2$, giving $|u|=O((1+x_-)^2h_c^{-3})$. In the normalized connection the $w_s$ terms cancel in direction $u$, leaving $O(F)$ there and $O(Fh_c^{-2})$ elsewhere. Both $F/\varepsilon$ and $(Fh_c^{-2}/\varepsilon)^2$ are $O((1+|u|)^{-4/3})$. Integrate the former in $du$; for transverse motion use $dx^2+dy^2\le2ds\,du$ and Cauchy–Schwarz with the latter in $du$ and at most two units of active $s$. The $ds$ term is bounded directly. This gives integrated cost $O(\varepsilon)$ even for unbounded $u$, also as amplitude decreases on the fixed cut.

There is a sharp leading loss even among **arbitrary** globally hyperbolic cuts retaining the capped axis. For $s_0=-1+\delta_c'$, let $h_*$ minimize $X_c(-1+t)^2/[2(\delta_c'-t)]$ on $0<t<\delta_c'$. Since $X_c(-1+t)=1/(2t)+O(1)$, stationarity $\delta_c'-t=-X_c/(2X_c')$ gives $h_*=2\delta_c'/3+O((\delta_c')^2)$ and $(\delta_c')^3H_c\to27/32$. For the actual connected upper endpoint $H_D$ at $s_0$, order-$j$ control requires
$$
 H_D/H_c\le1-4k_ch_*\log(1/h_*)+O(h_*).
$$
Indeed if the ratio is at least $1/2$, at the minimizing slice take $x=X_c\sqrt{H_D/H_c}-1$, $u=1,y=0$. The unit inward shift saves order $(\delta_c')^{-2}$ in fibre cost, more than the added unit of $u$. Hence §7.3's linked-diamond argument forces this event inside. The necessary $F$ bound gives $X_c(1-\sqrt{H_D/H_c})\ge k_c\log(1/h_*)-O(1)$, proving the inequality; smaller ratios already suffice. Reflect for the lower endpoint.

Take $B_c=X_c-k_c\log(1/h_c)$ near the ends, interpolating to $X_c$ with $B_c>4$ wherever changed. It is outward increasing there. The new minimizer differs from $h_*$ by $O(h_*^2\log(1/h_*))$ by the same stationarity equation. The ratio of the minima lies between $(B_c/X_c)^2$ at the two minimizers, both giving the displayed leading loss. The central width is unchanged (modified costs exceed eight). For all fixed orders on a single cut, $B_c=X_c-\max(0,\sqrt{X_c}-2)$ keeps this central width and both end ratios tend to one by uniform comparison on the shrinking intervals. Neither choice attains the sharp end costs.

**Relative bounds.** For the two-null profile of §7.6.1, every open neighborhood of its active axis contains a scalar zero at which **both** undivided tests fail for every finite $\kappa$, at every fixed positive amplitude. The event can move off the complete line. This is an obstruction inside that pulse, not a general implication of the amplitude cap.

For the exponential pulse the same left tail survives in both recuts of §7.3. Also, for **any** smooth timelike crossing of an interior exit event at proper time $\tau_*$, put $v_*=\dot s(\tau_*)>0$ in the future orientation. Since $1-s\sim v_*(\tau_*-\tau)$ and $\dot x$ stays bounded,
$$
 (\tau_*-\tau)^2\frac{d\log|R|}{d\tau}
 =(\tau_*-\tau)^2(1+O(F))(\dot x+p_s\dot s)\longrightarrow -\frac1{2v_*}.
$$
This includes local geodesics through that event by smoothness [32, A02h.2], not a claim that every observer reaches the face or that this is a detector response.

The trace equation reads
$$
 (\Box_g-1/m)R=(\operatorname{tr}_g S_{\rm res}-bE_4/2)/m.
$$
At fixed points $S_{\rm res}=O(\varepsilon^2)$, but $a\Box_gR$ cancels the linear curvature since $\Box_\eta F=F$. This is a **geometric** positive-mass-squared $1/m$ homogeneous mode with spatial exponential dependence, not a quantized massive field. For $e^{\nu_x x}$ instead, $\nu_x>0$, the linearized residual at $s=0$ on $n_\omega$ becomes $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)F$. For $\nu_x<1$ choose $\omega<\nu_x/\sqrt2$, for $\nu_x>1$ choose $\omega>\nu_x/\sqrt2$: a negative leading sign on the small-$F$ tail excludes both fixed stretches. This does not settle the joint criterion for other metrics.

Moving $H^{(1)}$ left gives the metric Lagrangian function $\mathfrak f(R)=R-aR^2/6$, with derivative $\mathcal F$, but leaves $S_{\rm res}-bH^{(3)}$ on the right. Compare [12, (3), (5)–(10)]: their opposite-signature perfect fluid and positive-$\mathfrak f'$ FLRW effective focusing inequalities are not conditions on our residual alone. Order reduction about sourceless linear general relativity substitutes zero lower-order Ricci curvature in the higher derivatives and loses this mode. Expansion in pulse amplitude is not perturbation in the higher-derivative coupling. Simon [10, p. 3730, §§V–VI] distinguishes quantum origin from the additional constraint that corrections be perturbative; [14, (26)–(29), p. 3314] eliminates the extra modes at retained order around flat vacuum, not on arbitrary backgrounds. In the closed vacuum calculation [15, (33)–(38), p. 1958] the perturbative branch shifts an existing cosmological constant, not a new inflationary branch at zero constant. Parker and Simon [11, §3.1 (3.6)–(3.11)] substitute lower-order radiation equations through first order in $\hbar$ (dividing by $\dot a$ away from turns in their notation). None of these reductions constructs our exact pulse.

This observation assumes the higher-derivative term is itself assigned perturbative order. If an independent $R^2$ term is part of the leading gravitational action, reducing only loop corrections need not remove the fourth-order operator. Moving a term across the equation is not a change of perturbative order.

### 7.5. Exact split on the complete sheet

This section concerns only the original exponential pulse, not arbitrary redesigned ends [22,23]. Use normalized tensors for $h$, so $T_q=-q_{\rm sh}H^{(1)}/6-dH^{(3)}$ and $\mathcal T_q=G-(1+q_{\rm sh})H^{(1)}/6$. For each line take $F=\mu f(s)$, $0<\mu<2\varepsilon$, and the §6 clock. Write $\mathcal I=\int G_{kk}\,d\lambda=-2\int UA^2p_s^2\,ds<0$ on that line and normalize the positive weight $UA^2p_s^2\,ds$ to a probability measure, denoting its mean by $\langle\cdot\rangle$. Ratios below are evaluated inside the pulse only. From $G_{kk}\,d\lambda=2\psi\psi''ds$ one integration by parts gives $\int rG_{kk}\,d\lambda=2\int UA(Dr-Ar)p_s^2\,ds$. Thus
$$
 \mathcal K:=\frac{\int rG_{kk}\,d\lambda}{\mathcal I}
 =\left\langle r-\frac{Dr}{A}\right\rangle=6\langle\mathscr H\rangle,\qquad
 \mathscr H=U\left(\frac{DB}{A}-B-3A^2\right).
$$
The affine Hessian integrates to zero by the flat tails. It follows **exactly** that
$$
 \frac{\int\mathcal T_{q,kk}\,d\lambda}{\mathcal I}
 =1+(1+q_{\rm sh})\mathcal K/3,\qquad
 \mathcal F_q=1+(1+q_{\rm sh})r/3 .
$$
For the strict pulse signs and $c\le3$, §7.3 gives $v_\perp>0,\Pi<0$. Substituting the pressure into $r-Dr/A=6\dot v_\perp/q_\perp+18v_\perp-12q_\perp^2$ gives
$$
 r-Dr/A>3[1+v_\perp^2/q_\perp^2+(d-4)q_\perp^2]
 \ge3[1-\max(4-d,0)c/12]>0 .
$$
Hence $q_{\rm sh}=-1$ leaves the total unchanged, larger ratios amplify the negative average, and zero average occurs at $-1-3/\mathcal K$, not at $-1$. At the §7.1 optima $\inf\mathcal F_q=1-0.02/3$ for the positive scalar assignment $q_{\rm sh}=1$; the vector assignments $-1,2/3$ give $1,\simeq0.99677$ at fixed net vector law.

The ratio $3+2q_{\rm sh}$ is only the $\mu\to0$ limit. Indeed $DB/A=1+6\gamma F/(1+2\gamma F)$. At $d=1$ the bracket in $\mathscr H$ is below $1+0.75F<e^{2W}$. At $31/9$ its excess over one divided by $F$ exceeds $6\gamma/(1+2\gamma/500)-1.006-3(1.003)^2/500>3.17$, versus $(e^{2W}-1)/F\le2.02$ on the benchmark interval. Thus $\mathcal K<6$ and $>6$ respectively. Numerical axis means at the optima give $\mathcal K\simeq5.9973393,6.0014669$ by §7.1's midpoint rule. At $q_{\rm sh}=0$ the first factor is **below three**. Such a split fits $18$ real scalars and one $-18$ vector, $a_q=0$, $b=80u_{\rm P}$, $\Delta a=-b$, not the pure scalar assignment.

**Field alone.** Directly $H^{(3)}_{ss}=-4U[CA^2p_s^2+AB L]$ (§8.1). Since $d\lambda=ds/U$, integration by parts of $U^2AB L$ uses $D(U^2AB)=U^2(B^2+A\,DB-4A^2B)$ and gives
$$
 \frac{\int T_{q,kk}\,d\lambda}{\mathcal I}
 =q_{\rm sh}\mathcal K/3+
 2d\left\langle U\left[\frac{DB}{A}+\left(\frac BA\right)^2-5B+A^2\right]\right\rangle .
$$
For $|r|\le1$ along the line one has $B<1/3$: a first crossing would give $|r|\ge2e^{-2/3}>1$ since $W\le B$. Then $\mathscr H>0$ by $A\le B$ and $DB/A\ge1$. Both unshifted field lists of §2 with nonnegative counts and $b>0$ give $q_{\rm sh}/d\ge-9/31$. At this lowest ratio the combined integrand after removing $2dU$ is
$$
 \frac{22}{31}\frac{DB}{A}+(B/A)^2-\frac{146}{31}B+\frac{58}{31}A^2>13/93 .
$$
Consequently the assigned field integral is **negative**, independently of residual positivity. The species bound is not a bound on arbitrary finite subtractions.

**Vector assignment and critical ratio.** For pure vectors with $\nu=-18$, $q_{\rm sh}=-9d/31$. At $d=7$, $\Delta a=64N_vu_{\rm P}/7$, the sum ratio is $1-32\mathcal K/93<-1/31$ since $\mathcal K>3$. Thus the sum averages positively despite $\mathcal F_q\ge1$. For instance at $\varepsilon=10^{-4}$, $F<10^{-4}$, $\gamma=31/24$, $A,B<1.001F$, $DB<1.002F$, $DN<1.003F$ in the pulse. The §7.1 estimates give $P/(2UF^2)>20.5-6(1.001)(1.003)-0.002-2.02(1.001)>12.45$, $Q/(2UF^2)\le7.75-12-2<0$, and both caps below $0.00211$.

At fixed $d$ the limiting sum ratio $3-18d/31$ vanishes at $d_*=31/6$. Here $\mathscr H=1+(d-9/4)F+O(F^2)$, and the first surviving sum at equality is
$$
 \int\mathcal T_{q,kk}\,d\lambda
 =\frac{35}{6}\mu^3\int f(f')^2\,ds+O(\mu^4)>0
$$
for sufficiently small $\mu>0$. Indeed the ratio is $1-\langle\mathscr H\rangle$ and the weight after removing $\mu^2$ is $B_w(f')^2$ with $B_w=U(1+2\gamma F)^2$, uniformly smooth in $\mu$ with positive limiting mass. Thus for sufficiently small amplitude at **fixed** $d$ the sum is negative below $d_*$ and positive at or above it. This is not a uniform finite-amplitude threshold in $d$.

**Opposite signs on one lens.** Fix $d=d_*-10^{-4}$ and $\varepsilon=0.0008$. For any $N_v\ge1$, $a=-62N_vu_{\rm P}/d$ and $\kappa_{\rm act}=(62/d-18)N_v/(34560\pi^2)$ give this net law, with $\sqrt m/\ell_{\rm P}\simeq0.10301\sqrt{N_v}$. Everywhere $F<0.0006$. For $0<F\le0.001$, $0.95<\gamma<1$ gives $A\le1.002F$, $B\le1.004F$, $DB\le1.008F$, $DN<1.011F$, $C>0$, $e^{2W}-1<2.02F$. Hence
$$
 \frac{P}{2UF^2}>12(0.95)+5-6(1.002)(1.011)-0.012-2.02(1.004)>8,\qquad
 \frac{Q}{2UF^2}<6-2(d-1)-2<0
$$
by §7.1, using $2dCA^2/F^2<0.012$. On the actual lens $3dUB<0.00934$, $J<3B$ inside, $|r|<0.00362$, $\mathcal F>0.99879$ and $\min\mathcal F_q=1$. The §7.2 residual tests hold, the joint variation test still fails.

There is **one transverse $x$ offset**, with arbitrary $y$, at which the sum vanishes. To see uniqueness, differentiate in $F$: $2.5<\mathscr H'<6$ on this interval. For the lower bound differentiate the bracket and $U$, using $U>0.997$, $DB/A\le1.006$:
$$
 0.997[5.7/1.002^2-1.008-6(0.001002)(1.004)-2.004(1.006)]>2.5 .
$$
For the upper bound drop the negative terms. Both $B_w$ and $F(\log B_w)'$ increase since the latter starts at zero and has derivative $-2-8\gamma F+4\gamma/(1+2\gamma F)^2>0$. Thus $d\langle\mathscr H\rangle/d\mu$ is $\langle f\mathscr H'\rangle$ plus the nonnegative covariance of $\mathscr H$ and $F(\log B_w)'/\mu$ (average the product of differences on two independent copies and halve). Likewise
$$
 \langle f\rangle\ge\frac{\int f(f')^2ds}{\int(f')^2ds}\ge e^{-1}(2/3)^3>0.109 .
$$
For the second inequality substitute $z_f=s^2/(1-s^2)$ on the positive half: the integrands become a common constant times $z_f^{1/2}(1+z_f)^{3/2}e^{-j(1+z_f)}$, $j=3,2$. Rescale the numerator variable by $2/3$ and use $(1+2z_f/3)/(1+z_f)\ge2/3$.

The target excess $\langle\mathscr H\rangle-1=(18d/31-2)^{-1}-1$ lies between $0.000058$ and $0.000059$. At $\mu=10^{-5}$ the excess is at most $6\mu/e$; at $\mu=0.0008$ it exceeds $2.5\mu(0.109)$. The sum therefore averages negatively farther left and positively farther right, **at one fixed law**. Bisection in $-4<x<0$ with the §7.1 quadrature gives $x\simeq-1.838$ (not an enclosure). At the same two $\mu$ values, respectively, the numerical triples of integrals for $(G,\mathcal T_q,T_q)$ are
$$
 (-8.192\,10^{-11},-4.383\,10^{-15},-1.447\,10^{-9}),\qquad
 (-5.244\,10^{-7},1.606\,10^{-10},-9.264\,10^{-6}).
$$
The sign proof uses no quadrature. Arbitrarily small caps are possible **changing the law between lenses**: let $\varepsilon\downarrow0$, $d=d_*-\varepsilon/8$. The target excess $(18\varepsilon/248)/(1-18\varepsilon/248)$ stays below $2.5\varepsilon(0.109)$, while the mean excess tends to zero as $\mu\downarrow0$ on each lens.

**Sensitivity to the split** [32, A02g.8]. Keeping the net law fixed, an increment $\delta q_{\rm sh}$ changes the sum by $\delta q_{\rm sh}\mathcal K\mathcal I/3$. The increment that zeros it is
$$
 -\frac{3\int\mathcal T_{q,kk}\,d\lambda}{\int rG_{kk}\,d\lambda}
 =-1-q_{\rm sh}-3/\mathcal K .
$$
The two means $\mathcal K\simeq6.00002736,6.00218554$ give increments approximately $-2.68\times10^{-5},+1.53\times10^{-4}$ respectively (use unrounded means, §7.1 quadrature). These are reassignments, not error bars or changes of state.

**Control at fixed net law.** Switch from $-18$ to $+12$ in [9, (2.8) and following paragraph], lowering $\Delta a$ by $30N_vu_{\rm P}$. Neither $G$ nor $S_{\rm res}$ nor the line clock changes. Now $q_{\rm sh}=6d/31>0$ and $1+(1+q_{\rm sh})\mathcal K/3>1$ everywhere on the complete sheet. Thus the sum averages **negatively on every line**, with no zero offset. At the two preceding $\mu$ values the sums are approximately $-4.096\,10^{-10},-2.623\,10^{-6}$ [24, closeout]. The field alone remains negative by the field kernel; $\mathcal F_q>1-2(0.00362)/3$ on this lens. It is the assignment of the finite term, not a change of geometry or a measured Maxwell state, that distinguishes the two tests.

**Tilt at fixed central transverse position** [34, A02g.9–9a; 35, A02g.9b]. In the tilted cut replace $p_s$ along a fibre by $p_s+v_c$ throughout the integral derivations: its derivative is still $L$, and the flat tangent is $(1,v_c^2/2,v_c,0)$. Thus the field sign and compensated control persist. The incident-energy parameter is now $\sqrt m(1+v_c^2)\lambda/2$. For the same near-critical $d,\varepsilon$ and $-18$ assignment take $r_c=2.34$, so $F=0.0008\exp[-1.84+sv_c-1/(1-s^2)]$. In units of $1/\sqrt m$ the sum integral has integrand
$$
 -\frac{4UA^2(p_s+v_c)^2}{1+v_c^2}\,[1+2(1+q_{\rm sh})\mathscr H] .
$$
Compare $v_c=0$ and $0.12$. These are different lines at **different** central $u=-r_cv_c$. Aligning the events by $u$ translation uses an ambient isometry, not a symmetry of the cut. By §7.3 no globally hyperbolic restriction of this same pulse with global residual NEC retains both aligned lines as complete.

**How much reassignment changes the pair?** Write $v=v_c$, $\mathcal W_v=-4UA^2(p_s+v)^2/(1+v^2)$. In the same incident units the assigned sum changes exactly as $\mathcal A_v+\mathcal L_v\delta q_{\rm sh}$, where
$$
 \mathcal A_v=\int_{-1}^1\mathcal W_v[1+2(1-9d/31)\mathscr H]\,ds,\qquad
 \mathcal L_v=\int_{-1}^1 2\mathscr H\mathcal W_v\,ds<0 .
$$
The slope sign uses $\mathscr H>0$ and the nonconstant pulse. The numerical comparison [37, A02g.11; 38,39, A02g.11a–12] is

| $v$ | $10^{15}\mathcal A_v$ | $10^8\mathcal L_v$ | $-10^8\mathcal A_v/\mathcal L_v$ (rounded) |
|---|---:|---:|---:|
| $0$ | $-3.765726134808819$ | $-5.289984822466095975385$ | $-7.11859535$ |
| $0.12$ | $3.745929793858374$ | $-5.259582023878717989710$ | $7.12210548$ |

Only **between** the two roots are the signs opposite. Since $\delta\Delta a=-m\delta q_{\rm sh}$, the corresponding changes of $\kappa_{\rm act}$ per original vector are $62\delta q_{\rm sh}/(34560\pi^2d)$, about $-2.5044\times10^{-12},+2.5057\times10^{-12}$. These are not error bars. Losing this contrast need not remove all zeros elsewhere; no zero count in tilt follows.

**A discrete alternative.** Start with $N_{v,0}$ vectors in the $-18$ prescription. Replace one by $k_D$ Dirac fields and $62-11k_D$ real conformal scalars, $k_D=0,\ldots,5$. These exhaust scalar/Dirac replacements of one vector preserving the Euler weight [9, (2.6)–(2.9)]. The box weight increases by $80-5k_D$. Increase $\kappa_{\rm act}$ by $(80-5k_D)/(34560\pi^2)$ to keep the net law fixed. Then
$$
 \delta q_{\rm sh}=\frac{(80-5k_D)d}{62N_{v,0}},\qquad
 \text{opposite signs}\ \Longleftrightarrow\
 N_{v,0}>-\frac{(80-5k_D)d\,\mathcal L_{0.12}}{62\mathcal A_{0.12}} .
$$
Indeed the untilted sum only becomes more negative. In order of increasing $k_D$, the numerical thresholds are $93603466.7840,\ 87753250.1100,\ 81903033.4360,\ 76052816.7620,\ 70202600.0880,\ 64352383.4140$. The least retaining counts from this calculation are therefore
$$
 93603467,\quad87753251,\quad81903034,\quad76052817,\quad70202601,\quad64352384 .
$$
Even removing $n\ge2$ vectors cannot beat the 55-unit increment within this list: $11k_D\le62n$ gives $80n-5k_D\ge570n/11$ [43, §4]. The net law, geometry and residual stay fixed **within each replacement**, not across initial counts: $m=62N_{v,0}u_{\rm P}/d$. The field-alone bound persists. This changes the field list with compensation; it is not a continuous ambiguity for identical matter or a prediction of any state.

**Numerical precision for the integer comparison.** The two signs alone [34,35] need much less precision. For both integrands above put $\delta_c=1-|s|$. On the complex disc of radius $\delta_c/2$ the nearer pole in the half-sum of $(1\pm s)^{-1}$ contributes real part at least $1/(3\delta_c)$ by circle inversion; the other term has positive real part. Thus $|F|\le.001e^{-1/(3\delta_c)}$, $|p_s+v|\le9/\delta_c^2$, $|U|\le1.01$, $|\mathscr H|\le1.04$ by $DB/A=(1+8\gamma F)/(1+2\gamma F)$. Both multipliers of $\mathcal W_v$ have modulus at most $2.08$, so each integrand costs at most $.001\delta_c^{-4}e^{-2/(3\delta_c)}$. Cauchy's eighth derivative bound divided by $8!$ is at most $.001\,2^8(18/e)^{12}$ by maximizing in $1/\delta_c$; the endpoints are flat.

To reproduce [38], use $N_c=32768$ equal panels on $[-1,1]$, seven equispaced nodes including endpoints per panel and weights $(41,216,27,272,27,216,41)/840$ times panel length. Their moments at $j/6$ are $1/(i+1)$ for powers $0\le i\le7$. Subtracting the seventh Taylor polynomial at each midpoint gives total integration plus quadrature remainder at most $4(.001)2^8(18/2.7)^{12}/N_c^8<6\times10^{-27}$. Evaluate the two kernels directly, not by subtracting integrated stresses. Use zero endpoints, the rational $DB/A$ above, $y_f=1/(1-s^2)$, $p_s=-2sy_f^2$ and arithmetic truncated toward zero on the $10^{-50}$ grid. For $e^{-z}$ use zero beyond $120$, otherwise degree 34 Horner at $-z/256$ and eight squarings. If cut off, $y_f>118$ and each real integrand costs less than $.001y_f^4e^{-2y_f}$. At retained nodes $y_f<120$, $|p_s+v|<29000$; one may form $y_f$ directly from the rational node. The series error before squaring is below $2^{-35}/35!$, with fewer than 150 grid units of Horner error and amplification below 300. Allowing $10^{-41}$ absolute errors in $F,A,B,U,\mathscr H$ and $10^{-43}$ in $p_s+v$ still costs less than $10^{-30}$ per integrand; the positive weights sum to two. The resulting $10^{-26}$ allowance per **unscaled** integral including printing changes each threshold by less than $0.001$. These are bounded-error numerical evaluations [38,39], not formal certificates.

**Pointwise tests.** For any fixed nonzero $q_{\rm sh}$, $\mathcal T_q(n_\omega,n_\omega)=2q_{\rm sh}(1-2\omega^2)F+O(F^2)$ at $s=0$ on the left tail. Either sign occurs. At zero ratio use the negative sum integral for $c\le3$. Since $T_q=\mathcal T_q-S_{\rm res}$, both the sum and assigned field fail NEC, WEC, DEC and SEC on these lenses, whatever the sign on a particular line. A nonzero compensator alone also fails all four by the same two-sided linear test for $H^{(1)}$; the zero compensator satisfies all four. None of these assignments is a state identification.

### 7.6. Which coefficient restrictions belong to the profile?

For an analytic exponential profile $W=F+\gamma F^2+\tau_3 F^3+\cdots$ with $a<0$, the necessary signs in §3.3 require $1/4\le\gamma\le d/3$. At $d=3/4$, $\gamma=1/4$, use $A=F+F^2/2+3\tau_3F^3+\cdots$, $B=F+F^2+9\tau_3F^3+\cdots$ in §7.1. The cubic coefficients are $144\tau_3-30$ for $P$ and $48\tau_3-11/2$ for $Q$. They require $\tau_3\ge5/24$ and $\tau_3\le11/96$, respectively, an impossibility. For $a\ge0$ the linear factor $1+a\nu_{\rm phys}^2$ cannot vanish for a real positive transverse exponential rate in physical units. **Neither is a general sign theorem.**

| Coefficients | Negative total with residual NEC, Cauchy time and arbitrarily small cap | Residual WEC and $\mathcal F$ floor below one | Joint §7.4 test |
|---|---|---|---|
| $a<0,\ b>3\lvert a\rvert/4$ | §2 declaration | Yes, analytically even DEC | Fails on this pulse |
| $a>0,\ b<-3a/2$ | Mirror declaration (§8) | Yes, analytical for small pulses | Fails on mirror |
| All $ab\ne0$, including the two boundaries | Separate analytical construction (§7.6.1), not a comparator result | Yes, even DEC on its cut | Both inequalities fail at one zero for every positive amplitude; fixed-order absolute bounds possible |
| $b=0,\ c<3$ | Impossible even without Cauchy time by the line argument below | Same obstruction | Same obstruction |
| $a=0,\ b<0$ | Impossible for $c\le3/4$ (§7.6.2) | Impossible for $c\le3/2$ under WEC; $\mathcal F=1$ | No small-cap witness; $m$ tests vacuous |
| $a=0,\ b>0$ | Impossible for $c<1/2$ with one wholly real-spectrum point; everywhere IV open | Same restriction for WEC; DEC excludes IV at sufficiently small cap; $\mathcal F=1$ | $m$ tests add nothing; separate $\lvert b\rvert$ tests open on IV |

**Mirror: certified scope versus analysis.** Set $d_{\rm mir}=-b/a>3/2$, $\sigma_{\rm mir}=(2d_{\rm mir}-3)/(6400d_{\rm mir})$, $\theta_m=\sigma_{\rm mir}x$, $z_m=\varepsilon f(s)$. The exponent is
$$
 w=z_m\cos\theta_m-z_m^2[(6d_{\rm mir}+17)/8+\cos(2\theta_m)/4]
$$
with metric scale $a\sigma_{\rm mir}^2$ and $\cosh x$ replacing $e^x$ in the cut. The graph proof uses $|\sinh x|\le\cosh x$. The chart still has finite affine $u$ intervals, and exactly the complete achronal generators $u=0,\cosh x<2$ with two labels and three-dimensional union by §7.3. Each has negative average for sufficiently small positive amplitude since $\cos\theta_m$ is bounded away from zero there. Negative $b$ does not come from the species counts of §2. The mirror declaration requires only residual NEC among the four tests. We use the small-amplitude NEC range of its kernel (§8): $400d_{\rm mir}\sin^2\theta_m\le(2d_{\rm mir}-3)\cos^2\theta_m$ on the active band, since $|x|<2$ and $|\tan\theta_m|\le2|\theta_m|$ there.

The angular scale is $\sqrt a$, not the incoming clock scale $\sqrt a\,\sigma_{\rm mir}$. For the **analytical** comparison dilate all four coordinates by $\sigma_{\rm mir}$, so the metric scale is $a$ and the transverse coordinate is $\theta_m$. In these coordinates use $A_m=w_{\theta_m}$, $B_m=w_{\theta_m\theta_m}$ and $U=e^{-2w}$. The same $xx$ reduction with coefficients $(1,-d_{\rm mir})$ gives **inside the support**
$$
 \begin{aligned}
 U S_{{\rm res},\theta_m\theta_m}
 &=3U[A_m^2+U(2A_m\partial_{\theta_m}B_m-B_m^2-(3+d_{\rm mir})A_m^4)]
 =-3z_m^2+O(z_m^3),\\
 S_{{\rm res},\theta_m\theta_m}-S_{{\rm res},y_my_m}
 &=(9\cos(2\theta_m)-3)z_m^2+O(z_m^3),
 \end{aligned}
$$
where $y_m=\sigma_{\rm mir}y$. These remainders are uniform in angle by periodicity at fixed $d_{\rm mir}$; no singular $s$ derivatives enter (§8.1). The difference is strictly positive on the active narrow band for small amplitude. After removing the metric term the $(ds,d\theta_m)$ block is positive semidefinite by residual NEC: all pairs with nonzero $ds$ occur on null vectors, then use continuity. Completing the square leaves a spacelike dyad and nonnegative null dust. In the dyad frame the nondust density is $\rho_m=-US_{{\rm res},y_my_m}/a$ and the pressures are $(p_m,-\rho_m,-\rho_m)$ with $p_m=US_{{\rm res},\theta_m\theta_m}/a$. Thus $-\rho_m<p_m<0$ in the pulse. A boost orthogonal to the dyad toward the dust generator suppresses the dust and leaves $(p_m-\rho_m)/2<0$ in the trace-reversed contraction. Residual NEC/WEC/DEC hold but SEC fails, without inferring an integrable scalar gradient.

**A controlled mirror pulse** [49, §6; 50, A02c.3; 51]. Take $d_{\rm mir}=2$, $\sigma_{\rm mir}=1/12800$, $\varepsilon=10^{-18}$. This is a sufficient analytical choice, not an optimum or an evaluation of the existential radius in the proof export. In the dilated coordinates $(s_m,u_m,\theta_m,y_m)$ put $c_m=\cos\theta_m,\ q_m=\sin\theta_m$, $P_m=p_s/\sigma_{\rm mir},\ L_m=L/\sigma_{\rm mir}^2<0$. Write
$$
 S_{\rm res}/z_m^2=M_m+T_m\eta,\qquad T_m=S_{{\rm res},y_my_m}/z_m^2 .
$$
Only the $(s_m,\theta_m)$ block of $M_m$ survives. Its entries have the exact forms $\alpha_m P_m^2+\beta_m L_m,\ \gamma_m P_m,\ \delta_m$, respectively. Indeed in §3.2 the scalar and all fully contracted terms depend on transverse derivatives only; a contracted longitudinal derivative would need a missing $u_m$ derivative. Each free $s_m$ index off the metric term contributes one derivative, so the chain rule gives precisely these combinations.

The limits as $z_m\to0$ at fixed angle are
$$
 (\alpha_m,\beta_m,\gamma_m,\delta_m,T_m)
 \longrightarrow
 (1+18q_m^2,-1/2+14q_m^2,18c_mq_m,6-18q_m^2,-9+18q_m^2).
$$
For reproduction use the quadratic tensor in §7.6.1 with $(\hat a,\hat b)=(1,-2)$, linear mode $z_mc_m$ and transformed quadratic term $(1+\partial_{\theta_m}^2)(w-z_mc_m)=z_m^2[-29/8+3\cos(2\theta_m)/4]$. The gradient and Hessian squares of the linear mode are $z_m^2q_m^2,z_m^2c_m^2$; its linear residual vanishes. The $y_my_m$ row is essential: the **full** divided transverse entry tends to $-3$, not $6-18q_m^2$.

To bound the tails without bounding $P_m,L_m$, extract the coefficients on synthetic local jets $(P_m,L_m)=(1,0),(0,1)$. In a displacement $h_m$ replace $z_m$ by $z_m\exp(P_m h_m+L_m h_m^2/2)$. On the complex circle $|z_m|=.001$ all mixed jets of $w$ through order four cost at most $10|z_m|+4\cdot76|z_m|^2<1$: the first four derivatives and value of the exponential and its square at zero cost at most 10 and 76, and the quadratic angular factor through four costs at most four. The full-component estimate of §7.6.1 gives $40+10900e^2<90000$. Cauchy's bound summed from degree three gives, after division, at most
$$
 2(90000)10^9 z_m<.000067\qquad(0<z_m\le10^{-18}/e)
$$
per full entry on either synthetic jet. Allow twice this after metric subtraction. Thus on the active band $|q_m|<1/6400$ we have $\alpha_m>.99,\ \beta_m<-.49,\ |\gamma_m|<.004,\ \delta_m>5.99$. The determinant is greater than $5.92 P_m^2+.49(5.99)|L_m|$, including at $P_m=0$. This proves the null test for the actual, unbounded log jets.

For the pressure frame let $\omega_m=\gamma_m P_m/\delta_m$. Completing the square gives the spacelike covector $d\theta_m+\omega_m ds_m$ and a positive $ds_m^2$ remainder. Use $ds_m$ and $du_m+\omega_m d\theta_m+\omega_m^2 ds_m/2$ as the null pair with that covector and $dy_m$; multiplying the coframe by $\sqrt a\,e^w$ gives physical normalization. In this frame the **nondust** quantities obey
$$
 \left|a\rho_m/z_m^2-9\right|<.0001,\qquad
 \left|ap_m/z_m^2+3\right|<.0001 .
$$
Indeed apply the single-entry error to $T_m$ and to $\delta_m+T_m$ separately, with $|U-1|<3z_m$. The nondust block and the residual each obey NEC/WEC/DEC but fail SEC. The null square alone obeys all four. On the exterior the whole residual vanishes.

**Why the scalar reconstruction fails** [53, §2; 54]. On this mirror no nonempty active open set admits the §7.2 stress of one real $C^2$ minimally coupled canonical scalar, with any potential, plus nonnegative null dust. This is already an obstruction to matching the tensor, before imposing equations of motion. Use the **covariant** entries in dilated coordinates, without dividing by $z_m^2$ or converting to frame pressures:
$$
 J_m=S_{{\rm res},\theta_m\theta_m}-S_{{\rm res},y_my_m}=z_m^2\delta_m>0,\qquad
 D_m=S_{{\rm res},s_m\theta_m}=z_m^2 P_m\gamma_m .
$$
For dust $\varrho\,\ell_m\otimes\ell_m$ with $\varrho\ge0$ and null $\ell_m$,
$$
 0=S_{{\rm res},u_mu_m}=\varphi_{u_m}^2+\varrho\,\ell_m(\partial_{u_m})^2 .
$$
Thus $\varphi_{u_m}=0$. Wherever the dust contributes, its covector annihilates $\partial_{u_m}$ and nullity forces both transverse components to vanish, leaving only $ds_m$. Where the dust vanishes no direction need be assigned. Consequently $J_m=\varphi_{\theta_m}^2-\varphi_{y_m}^2>0$ and $0=S_{{\rm res},\theta_m y_m}=\varphi_{\theta_m}\varphi_{y_m}$ force $\varphi_{y_m}=0$. Differentiating $J_m=\varphi_{\theta_m}^2$ and $D_m=\varphi_{s_m}\varphi_{\theta_m}$, equality of mixed partials requires
$$
 J_m\partial_{s_m}J_m=2J_m\partial_{\theta_m}D_m-D_m\partial_{\theta_m}J_m .
$$
This identity involves only the analytic tensor on the connected strip $|s_m|<\sigma_{\rm mir},\ |\theta_m|<\sigma_{\rm mir}\operatorname{arcosh}2$. Validity on any open subset would imply validity throughout; no analyticity of the putative fields is needed.

At $\theta_m=0$, reflection gives $D_m=0$. In the quadratic tensor above, the mixed coefficient $18c_mq_m$ comes from $(12+10+4-8)c_mq_m$ in the first four terms of the null representative in §7.6.1; the two $\hat b$ terms cancel. The coefficients $\delta_m,\gamma_m$ are analytic in $(z_m,\theta_m)$ through $z_m=0$ by the synthetic-jet extraction. Hence at zero phase as $|s|\to1^-$, where $P_m\ne0$,
$$
 \frac{\partial_{s_m}J_m}{P_mz_m^2}=2\delta_m+z_m\partial_{z_m}\delta_m\longrightarrow12,\qquad
 \frac{2\partial_{\theta_m}D_m}{P_mz_m^2}=2\partial_{\theta_m}\gamma_m\longrightarrow36 .
$$
Since $J_m>0$ these limits contradict the identity. This does not exclude multiple scalars, nonminimal couplings or other matter.

**Cap, coupling and observer scale.** In the same coordinates the mixed Ricci matrix is triangular in the order $s_m,\theta_m,y_m,u_m$; its eigenvalues times $a$ are $-3UB_m$ and $-U(B_m+2A_m^2)$ (triple). Since $|w|,|A_m|,|B_m|<1.001z_m$ inside, both $|aR|$ and $|b\lambda_{\rm Ric}|$ are below $6.1z_m<2.3\cdot10^{-18}$. For the exact minimum put $z_{m0}=10^{-18}/e$. Then
$$
 \min\mathcal F
 =1-2z_{m0}(1-z_{m0})\exp(-2z_{m0}+31z_{m0}^2/4)
 >1-7.7\cdot10^{-19}.
$$
Indeed $aR=6Uz_m[c_m-z_mc_m^2+z_m^2 c_m(1-c_m^2)(2-z_mc_m)]$. On $.99\le c_m\le1$ the bracket exceeds $.98$, its $c_m$ derivative exceeds $.99$ and its $z_m$ derivative has magnitude below two. With $w=z_mc_m-z_m^2(27/8+c_m^2/2)$ this makes $aR$ increasing in both variables inside; the joint maximum occurs at $s=x=0$.

**Absolute cost in the incident clock** [53, §2; 54]. In the **original** coordinates $\lambda_{\rm in}=\sqrt a\,\sigma_{\rm mir}\lambda/2$ and $k_{\rm in}=2U\partial_s/(\sqrt a\,\sigma_{\rm mir})$ on the axis. With primes now denoting original $s$ derivatives, §3.2 gives
$$
 \mathscr D_j:=\left(\sqrt a\,\frac{d}{d\lambda_{\rm in}}\right)^j
 [a\,\operatorname{Ric}(k_{\rm in},k_{\rm in})]
 =\left(\frac{2U}{\sigma_{\rm mir}}\partial_s\right)^j
 \left[-\frac{8U^2}{\sigma_{\rm mir}^2}(w''-w'^2)\right].
$$
At zero phase $w=z_m-31z_m^2/8$. Since $z_m/z_{m0}=1-s^2-s^4/2+O(s^6)$, at $s=0$ the odd jets vanish, $w''=-2z_{m0}+31z_{m0}^2/2$ and $w^{(4)}=-12z_{m0}$. Differentiating the entire product, including $U^2$, gives at that event
$$
 \mathscr D_0=\frac{16U^2z_{m0}(1-31z_{m0}/4)}{\sigma_{\rm mir}^2}
 \simeq9.64\cdot10^{-10},\qquad
 \mathscr D_2=-\frac{32U^4}{\sigma_{\rm mir}^4}
 \left[w^{(4)}-6(w'')^2\right]\simeq3.79207>3.79 .
$$
The lower bound already follows from $U^4>1-8z_{m0}$ and $e<2.719$. These are event values, not maxima. In a parallel tetrad starting Cartesian in the incoming flat region, $k_{\rm in}=e_0+e_1$ throughout. Since the tangent is parallel, $\mathscr D_2$ contracts $a^2\nabla^2\mathrm{Riem}$ with four copies of it and traces the other pair. The $0,1$ trace terms cancel by curvature antisymmetry, leaving two screen terms, hence at most $2\cdot2^4$ signed frame entries. At least one exceeds $.118$ in absolute value. Even a $.01$ **absolute** per-entry budget through order two therefore fails at this amplitude, with zero initial boost.

Nevertheless $w$ is nonconstant along every complete generator of the cut since $\partial_{z_m}w>0$ there, so §6 gives a strictly negative average. The angular length per radian is $\sqrt a$ in the flat tail, while the incident longitudinal scale $\sqrt a\,\sigma_{\rm mir}$ reaches $\ell_{\rm P}$ only at $a/\ell_{\rm P}^2\ge163840000$. The negative $b$ rules out the §2 field lists even with their finite box shift. For fixed $\sigma_{\rm mir}$, **decreasing** the amplitude makes fixed-order absolute derivatives small by §7.4 (bounded active time and smooth bounded jets). This does not suppress relative derivatives: $aR=6z_m\cos\theta_m+O(z_m^2)$ and only transverse derivatives survive the scalar contractions. As $|s|\to1^-$ at fixed angle in the cut the gradient ratio tends to $\tan^2\theta_m$; in particular at the **transverse** crest $\theta_m=0$ the signed ratio $a\Box_gR/R\to-1$. This edge limit is not the value at $s=0$. Joint slow variation fails despite $\mathcal F\ge1-c/3$.

At $\theta_m=\pi/2$ **inside the pulse** in the natural full extension, $J_m<0$ for small amplitude by the uniform transverse expansion, defeating NEC by the large-slope test. Thus all four residual tests fail on the extension. The bounded periodic exponent gives null completeness; timelike completeness follows from the §7.3 momenta since $w,w_x$ are bounded, hence the same smooth inextendibility argument applies. Achronality persists. On either domain $G,T^Q$ each fail all four tests by the axis argument.

Here is the distinction behind the later proposals [16]. Normalize $\hat a=a/m=\pm1,\ \hat b=b/m$. With first-order exponent $w_1=f(s)h_1(x)$, $h_1''=-h_1/\hat a$, $h_1(0)=1$, the reported integrated second-order residual on the axis has coefficient
$-6+4\hat b(h_1'(0)^2-1/\hat a)$ multiplying $\int(f')^2ds$. At positive $\hat b$ an off-crest $\cosh x+\lambda_0\sinh x$ or $\cos x+\lambda_0\sin x$, respectively for negative or positive $\hat a$, makes this positive for $\lambda_0^2>3/(2\hat b)+1/\hat a$. This includes the exponential threshold with a **different** profile. The note tunes a quadratic correction to obtain strict transverse and longitudinal signs, and bounds the hyperbolic jets on the thin lens, not globally. For the other negative sectors it uses a mode linear in $u$ and a separate second-order correction. Its repaired domain step uses the isometry $(s,u)\mapsto(\delta_b s,u/\delta_b)$ with fixed envelope before choosing amplitude; shrinking support alone does not preserve derivative estimates. A positive integrated budget or a sampled box is not a proof of all-direction NEC. We do not certify the notes' uniform remainder estimates or promote these hand cases to a full-plane theorem. Neither construction supplies all-ray completeness or joint slow variation.

**Correction to the hand remainder.** In [16, §3.4(e), lines 109–114] the normalized jet has the form $\mathcal J(t_J)=t_J\mathcal J_1+t_J^2\mathcal J_2$, $t_J=\varepsilon f(s)/(1-s^2)^2\le4e^{-2}\varepsilon$. A bound on a third **jet** derivative on the unit ball is insufficient. The example's normalized $uu$ entry of $\mathcal J_2$ is $-3000$; $t_J\le1$ does not imply $\|\mathcal J(t_J)\|\le1$. Even for the map $z\mapsto z^2$ the third jet derivative vanishes but $(t_J+t_J^2)^2$ has a cubic term. Write $\mathscr X$ for the exact normalized residual contraction on a Euclidean-unit null direction. On the closed parameter box of [16] let $L_i=\sup\|\mathcal J_i\|$ and $M_{J,i}$ bound the operator norm of the jet differential $\mathrm d^i\mathscr X$ for $\|\mathcal J\|\le L_1+L_2$ and all those directions. Conditional on the stated continuous normalized jets, these are finite by compactness. With $J_*=L_1+2L_2$ the remainder after order two is bounded by $C_3t_J^3$ for $0\le t_J\le1$, where
$$
 C_3=1+\tfrac16(M_{J,3}J_*^3+6M_{J,2}J_*L_2),
 \qquad
 (\mathscr X\circ\mathcal J)'''=\mathrm d^3\mathscr X[\mathcal J',\mathcal J',\mathcal J']+6\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2].
$$
Given a **separately proved** uniform quadratic margin $\delta_2>0$ and zero lower orders, $\varepsilon\le\min(e^2/4,\delta_2 e^2/(8C_3))$ retains half the margin. This is conditional, not the printed constant. We recover **one** explicit box below by different bounds. For the other proposals in [16] the general coefficient sums and boxes remain unchecked: residual NEC claimed, WEC/DEC/SEC and extended signs unknown; conditional on NEC and negative total integral, $G,T^Q$ each fail all four. At fixed points with nonzero linear scalar the linear modes give $m\Box_g R/R\to-1/\hat a$ as amplitude tends to zero, not a slow limit.

**Two apertures.** In the mirror export, Main 2614–2633, 2740, the bump argument is $1-q_\pm\cosh x$ with plateau $1/2$, hence active half-width $\operatorname{arcosh}2$. In [25, §4, lines 64–75] it is $1-2q_\pm\cosh x$ with plateau $1/(2\cosh X_0)$, hence half-width $X_0$. Changing just the plateau in the export admits $\cosh x<2\cosh X_0$, too wide. The same graph proof works for the doubled cutoff since $|\sinh x|\le\cosh x$. For effective smaller cutoff $q_{\rm eff}=\min_\pm(2q_\pm)$ the transverse map is $\sinh x=\sinh\xi/\sqrt{1+\frac{q_{\rm eff}^2}{1-q_{\rm eff}^2}\sinh^2\xi}$, inverted by reversing the sign in the denominator and swapping $x,\xi$. For the export omit the two in $q_{\rm eff}$. A boost in $s,u$ never narrows $x$.

**Zero Euler coefficient.** For $b=0$ one can argue without a profile. Along the affine line write primes for affine derivatives. Then $S_{{\rm res},kk}=\mathcal F G_{kk}-\mathcal F''$ and $\mathcal F\ge1-c/3>0$. With any compactly supported smooth real cutoff $\chi_0$,
$$
 \int\chi_0^2 G_{kk}\,d\lambda
 \ge\int\left[(\chi_0(\log\mathcal F)'-\chi_0')^2-(\chi_0')^2\right]d\lambda .
$$
This follows by integration by parts. Dilate a cutoff equal to one near zero to arbitrarily large width; its derivative cost tends to zero and integrability gives the nonnegative total by dominated convergence. There is no division at a zero of the multiplier.

#### 7.6.1. A different two-null-coordinate construction

For $ab\ne0$ we first treat the modified profile of [24, A02e.3–11; 26], separately from [16]. Work before pullback with normalized coefficients $\hat a=\pm1,\hat b\ne0$, metric $e^{2w}\eta$ and the same $f$. Let $h_J'=-\hat a k_J,\ k_J'=h_J,\ (h_J,k_J)(0)=(1,0)$ in $x$. Put
$$
\begin{aligned}
 K_J&=-\hat a-2/\hat b,\qquad c_1=-\hat a K_J,\quad c_2=2\hat b(K_J+\hat a)-\hat a K_J-2,\\
 p_J&=-C_u f^2,\qquad q_J=-C_x(f^2+(f')^2),\\
 \phi_J&=c_1ff''+(c_2-c_1)(f')^2/2-f^2/2,\\
 v_J&=f'(h_J-K_J xk_J/2)-K_Jufh_J/2,\\
 \Phi_J&=\phi_J+(u^2p_J+x^2q_J)/2,\qquad
 z_J=\Phi_J-\hat a q_J+4p_J''+2\hat a u p_J',\qquad
 w=\varepsilon v_J+\varepsilon^2 z_J .
\end{aligned}
$$
Here derivatives of functions of $s$ are in $s$. The cross derivative $-2\partial_s\partial_u$ cancels the extra $x$ mode from $(\partial_x^2+\hat a)(xk_J)=2h_J$ and the unmatched $u$ powers in $z_J$. Thus $(1+\hat a\Box_\eta)(v_J,z_J)=(0,\Phi_J)$; $-3-2\hat b(K_J+\hat a)=1$ for **both** signs.

**Reproducing the quadratic tensor.** The full linearization is $2(\eta\Box_\eta-\partial^2)(1+\hat a\Box_\eta)w$, so there is no linear residual. Set $S_v=dv_J\cdot dv_J$, $W_v=(\partial_i\partial_jv_J)(\partial^i\partial^jv_J)$ with flat contractions. In §3.2 substitute scalar coefficients $r_1=6\hat a v_J,\ r_2=-6(\Box_\eta z_J+S_v+2\hat a v_J^2)$, Ricci coefficient $-2\partial^2v_J+\hat a v_J\eta$ and second-order Hessian $\partial^2r_2-dv_J\otimes dr_1-dr_1\otimes dv_J+\eta\,dv_J\cdot dr_1$. For a constant flat null $n$ this gives
$$
\begin{aligned}
 [\varepsilon^2]S_{\rm res}(n,n)
 &=-2(\Phi_J)_{nn}-10(v_J)_n^2-4v_J(v_J)_{nn}-2\hat a(S_v)_{nn}\\
 &\quad+4\hat b[d(v_J)_n\cdot d(v_J)_n+\hat a v_J(v_J)_{nn}],\\
 [\varepsilon^2]S_{{\rm res},yy}
 &=2\Box_\eta\Phi_J+3S_v+(-7\hat a+2\hat b)v_J^2+(4\hat a-2\hat b)W_v .
\end{aligned}
$$
For the second row use $\Box_\eta S_v=2W_v-2\hat a S_v$ and $\operatorname{Ric}^{[1]}_{ij}\operatorname{Ric}^{[1]ij}=4W_v+8v_J^2$. Together these determine all entries: a form vanishing on the null cone is proportional to $\eta$ by testing $(1,\pm\mathbf n)$ for all spatial unit directions. Compare [27, Appendix A] and the two-null reduction in §8.1.

**Uniform axis margin.** For $|s|<1$ put $\zeta_J=1-s^2$, $D_J=\zeta_J^{-2}$, $U_J=u/D_J$, $t_J=\varepsilon fD_J$. Freeze the null basis $(D_J^{-1}\partial_s,D_J\partial_u,\partial_x,\partial_y)$ before forming jets. For $f^{(i)}=fD_J^ij_i$ one has
$$
 j_0=1,\qquad j_{i+1}=\zeta_J^2 j_i'+(4is\zeta_J-2s)j_i,\qquad
 j_1=-2s,\quad j_2=6s^4-2,\quad J_J=\zeta_J^4+j_1^2\ge1 .
$$
After differentiation substitute $u=D_JU_J$. Each monomial in $v_J,z_J$ starts with weight at most one, two respectively (count $f^{(i)}$ as $i$ and $u$ as one); the basis factors offset changes under differentiation. Hence the full jet through order four is $t_J\mathcal J_1+t_J^2\mathcal J_2$, polynomial in $s,\zeta_J,U_J,x,h_J,k_J$ using up to $j_6$. Its coefficients, **not the boost**, extend to the closed box $|s|,|U_J|,|x|\le1$.

In this frame write $Z_J=S_{\rm res}/t_J^2$ continued analytically to $t_J=0$, $T_J=(Z_J)_{yy}$ and $M_J=Z_J-T_J\eta$. On $U_J=x=t_J=0$, using $S_v=K_Jff''$, $W_v=[K_J^2/2+(K_J+\hat a)^2]\, (f')^2$ **after** differentiation, the nonzero candidate entries are
$$
\begin{aligned}
 (M_J)_{ss}&=2[j_2^2+\zeta_J^4(j_1^2+j_2)],&
 (M_J)_{uu}&=2C_u-5K_J^2/2,\\
 (M_J)_{su}&=a_s j_2+b_s j_1^2,&
 (M_J)_{xx}&=2C_xJ_J+a_x j_2+b_x j_1^2,\\
 (a_s,b_s)&=(5K_J+\hat a K_J^2,\ 2K_J+\hat a K_J^2-\hat bK_J(K_J+2\hat a)),\\
 (a_x,b_x)&=(4K_J+2\hat a K_J^2,\ 4K_J(K_J+\hat a)(\hat b-\hat a)),\\
 T_J&=-2C_xJ_J+3K_J j_2+
 \big[-7\hat a+2\hat b+(4\hat a-2\hat b)(K_J^2/2+(K_J+\hat a)^2)\big]j_1^2 .
\end{aligned}
$$
In particular the mixed entry of the representative uses $Z_{J,su}+Z_{J,yy}$, not $Z_{J,su}$. The $ss$ bracket lies in $[1/64,24]$: if $j_1^2+j_2<0$ then $s^2<1/3$, so $j_2<-4/3$ and the bracket exceeds $4/9$. Otherwise $|j_2|\ge1/4$ suffices, and in the remaining case $1/2<s^2<2/3$ gives $\zeta_J^4(j_1^2+j_2)>(7/4)/81$. The upper bound uses $|j_2|,j_1^2\le4$.

Take $L_J=1+4(|a_s|+|b_s|)$, $C_u=5K_J^2/4+16(L_J^2+1)$ and start at $C_x=2(|a_x|+|b_x|)$. Then $Y_J=M_J+\eta$ has ordinary minimum eigenvalue at least $e_J=(48+2C_u)^{-1}$: its transverse entries are at least one and the $su$ block has determinant at least one and trace at most $48+2C_u$. Define
$$
 V_J=1-T_J-\tfrac12\operatorname{tr}_\eta Y_J,\qquad
 o_J=(1,1,0,0)/\sqrt2,\qquad
 V_J-Y_J(o_J,o_J)=-T_J-\tfrac12[(M_J)_{ss}+(M_J)_{uu}+(M_J)_{xx}].
$$
On the **divided axis at zero amplitude**, $U_J=x=t_J=0$, one has $\partial_{C_x}Z_J=2J_J(dx\otimes dx-\eta)$, not just a positive transverse square: the actual $xx$ entry does not change. This is not a finite-amplitude identity. It increases the gap by $J_J$ per unit while preserving the matrix bound. Increase $C_x$ by at least $1+\max_{|s|\le1}|V_J-Y_J(o_J,o_J)|$ at the starting value. The gap is now at least one.

**Full-tensor radius, after this increase.** For $i=1,2$ form $B_{J,i}$ as the largest absolute monomial sum over entries of $\mathcal J_i,\partial_{U_J}\mathcal J_i,\partial_x\mathcal J_i$, weighting each $h_J,k_J$ factor by two and all others by one. Use the **final** $C_x$; $|h_J|,|k_J|\le2$ on this box. Put
$$
 \rho_J=[4(1+B_{J,1}+B_{J,2})]^{-1},\qquad
 M_* =40+e^2(2500+4200|\hat b|).
$$
For either box derivative $\partial$ replace $\mathcal J_i$ by $\mathcal J_i+\omega_J\partial\mathcal J_i$ at the real base point. For complex $|t_J|\le\rho_J$, $|\omega_J|\le1$ every resulting jet entry has modulus at most one. The entire jet formula bounds **each covariant component** of $S_{\rm res}$ by $M_*$. Indeed $\Box_\eta w+dw\cdot dw$ and its first two partials cost $8,12,20$, so the scalar and its first two partials cost $(48,168,696)e^2$. Ricci costs 16, the covariant Hessian at most $(696+3\cdot168)e^2$, and $G$ at most 40. For the Hessian the deformed jets remain $y$ independent: $dw\cdot dR=-w_sR_{,u}-w_uR_{,s}+w_xR_{,x}$. The $yy$ correction has three products; in $xx$ one copy of $w_xR_{,x}$ cancels, in $su$ both cross terms cancel, and entries with $\eta_{ij}=0$ cost at most two products. Cancel the inverse conformal factors in $g\Box R$ and $gR^2$ before estimating. Then $H^{(1)}/6$ costs at most $(1200+4800+576+768)e^2/3$, and $H^{(3)}$ at most $(1024+512+2048+576)e^2$. This includes the terms invisible on null vectors.

Cauchy's coefficient bound on $t_J^2\omega_J$ controls each box derivative of the quadratic coefficient by $M_*/\rho_J^2$. At $\omega_J=0$, summing orders three and higher and dividing by $t_J^2$ costs at most $2M_*t_J/\rho_J^3$ for $0\le t_J\le\rho_J/2$. Thus for
$$
 \tau_J=e_J/32,\qquad 0<X_0\le\tau_J\rho_J^2/(4M_*),\qquad
 |U_J|,|x|\le X_0,\qquad t_J\le\tau_J\rho_J^3/(4M_*)
$$
each entry of $Z_J$ changes by at most $\tau_J$ from the divided axis value at the same $s$ and zero amplitude. The matrix perturbation of $Y_J$ has operator norm at most $8\tau_J$ and the gap loses at most $5\tau_J$. Consequently
$$
 Z_J=Y_J-\tfrac12(\operatorname{tr}_\eta Y_J)\eta-V_J\eta,\qquad
 Y_J>0,\qquad V_J>Y_J(o_J,o_J)>0 .
$$
Decompose $Y_J$ into covector squares. Each trace-adjusted square has observer energy $(p_0^2+|\mathbf p|^2)/2\ge|p_0||\mathbf p|$ in any orthonormal frame, hence causal energy flux. Adding $-V_J\eta$ preserves DEC; trace reversal on $o_J$ gives $Y_J(o_J,o_J)-V_J<0$. Positive conformal factors and $t_J^2$ preserve these signs. At the actual edges and outside use zero stress, not the divided limit. This is algebraic DEC, not a construction of matter fields.

**Amplitude, chart and line.** Let $B_*=1+B_{J,1}+B_{J,2}$. A sufficient positive choice is
$$
 \varepsilon=\frac{e^2}4\min\left\{\frac{\tau_J\rho_J^3}{4M_*},
 \frac{c}{64e^2 B_*\max(1,|\hat b|)}\right\}.
$$
Indeed $fD_J\le4e^{-2}$, and each frozen jet costs at most $B_*t_J\le1$. The §5 largest-component argument in this null basis gives normalized scalar and eigenvalue bounds $48e^2B_*t_J,64e^2B_*t_J$ (raising by $\eta^{-1}$ only permutes and signs rows). Scale the metric by $m$ as in §3.1. Thus $\mathcal F\ge1-c/3$, with any prescribed floor below one available. Neither these bounds nor the amplitude are uniform as $\hat b\to0$.

Use the image of the **fixed** mirror lens under dilation of all coordinates by $\delta_J=X_0/\operatorname{arcosh}2<1$. Separately boost the field to $w^\delta=w(s/\delta_J,\delta_Ju,x,y)$. This reciprocal map is a flat isometry, unlike the dilation; compute the law before pulling back by the dilated chart. On $|s|<\delta_J$ the dilated lens has $|x|<X_0$, $|u|\le\delta_J$, so the field samples $|U_J|\le\delta_J^2\le X_0$. Elsewhere it is flat. The chart metric differs from the original flat pullback by a positive factor including $\delta_J^2$; the causal curves, orientation and Cauchy clock of §4 persist. Conservation follows from §3.1.

The odd axis term $\varepsilon f'$ cannot cancel the even quadratic correction. Hence §6 gives a complete achronal line with negative total; in the new ambient $s$ clock its integral is $1/\delta_J$ times the unboosted one by change of variables, not an invariant gain. Bounded affine conversion on the cut and §7.3 give exactly the sheet $u=0,\ |x|<X_0$. Finite $u$ intervals still lose affine endpoints although $\partial_u$ need not be affine. Timelike geodesics can cross a smooth graph as in §7.3. The cut is smoothly extendible and not geodesically complete. The residual passes NEC/WEC/DEC and fails SEC; $G,T^Q$ fail all four by the axis. At fixed positive amplitude near a pulse edge on the axis, $mR$ starts with $6\hat a\varepsilon f'$ in the pre-boost variables. Nonlinear terms and their required derivatives carry at least two bumps times at worst rational poles, negligible compared with $f'$. Therefore $m\Box_g R/R\to-1/\hat a$ even at fixed amplitude. This is not a joint small-and-slow example.

**Unshifted scalar witness** [32, A02e.13–13c]. Take $a=b=m=N_su_{\rm P}$, $c=.01$. Now $\Delta a=0$, $\mathcal F_q=1$, $\mathcal T_q=G$ and $T_q=T^Q$; both averages are negative by the axis and residual NEC. The trace equation is $(\Box_g+1/m)R=(bE_4/2-\operatorname{tr}_g S_{\rm res})/m$. Its homogeneous linear part has **negative** mass squared $-1/m$, opposite to §7.4. This is neither a stability analysis nor a massive quantum species.

Here $K_J=-3$, $(a_s,b_s)=(-6,0)$, $(a_x,b_x)=(6,0)$, $L_J=25$, $C_u=10027.25$. At starting $C_x=12$ the gap is
$$
 12\zeta_J^4+6j_2-10016-(M_J)_{ss}/2\in[-10052,0)
$$
by $-2\le j_2\le4$ and the $ss$ bound. Thus $C_x=10065$ suffices. To reproduce conservative jet bounds, expand each $j_i$ in $s$ (degree at most $3i$) leaving unused powers of $\zeta_J$ factored. Starting at one, the coefficient one-norm grows by at most $4(3i)+8i+2=20i+2$ per recurrence. Products of total index at most six cost at most $\prod_{i=0}^5(20i+2)=958313664$ since the factors increase. In $z_J$ the prefactors sum in absolute value to at most $6.5+3C_x+6.5C_u<10^5$ before expanding derivatives of products. Leibniz costs at most $2^6$ and the powers of $x,U_J$ at most two including the extra box derivative. Hence $B_{J,2}<1.28\times10^{16}$. For $v_J$ the weighted derivatives of $xk_J$ through order five cost at most $2(1+5)$, giving $B_{J,1}\le[2+1.5(12+2)]958313664<10^{11}$.

Use the upper bound $B_*=10^{17}$, hence $\rho_J=2.5\times10^{-18}$, $M_*<50000$, $\tau_J>10^{-6}$. The ceilings for $X_0,t_J$ exceed $3.12\times10^{-47},7.81\times10^{-65}$ respectively. Choose
$$
 X_0=10^{-47},\qquad \varepsilon=10^{-65},\qquad
 \delta_J=X_0/\operatorname{arcosh}2\simeq7.5933\times10^{-48}.
$$
Then $B_*t_J<10^{-48}$, $|aR|<3.84\times10^{-46}$, $|b\lambda_{\rm Ric}|<5.12\times10^{-46}$ and $\mathcal F>1-1.28\times10^{-46}$. These are sufficient bounds, not extrema. Even the recipe itself is restrictive: the starting gap at zero is $-10018$, forcing $C_x\ge10031$ by this rule. At $x=U_J=0$ the divided quadratic $xx$ jet of the exponent tends to $-4C_x$ at an edge. Thus $\rho_J\le1/160500$ and $X_0<3.045\times10^{-22}$. A central transverse segment of length at most $2eX_0\sqrt m$ would require roughly $4.13\times10^{44}$ scalars or more to span $\ell_{\rm P}$ even at that ceiling. This is not a necessary bound for other estimates or profiles.

For the explicit choice at pre-boost $s=-1/2$ on axis, $j_3=25/16$, $f'''=(25/16)(16/9)^3 e^{-4/3}\simeq2.31416$. Undoing the frozen basis there ($D_J=16/9$) bounds $z_J$ and its first two $s$ derivatives by $10^{18}$. With $|f''|<10$, the new-coordinate component is
$$
 R_{ss}=-2\delta_J^{-2}\left[\varepsilon f'''+\varepsilon^2(z_J)_{ss}
 -(\varepsilon f''+\varepsilon^2(z_J)_s)^2\right]<-7\times10^{29}.
$$
The incident-unit-energy tangent $(2/\sqrt m)e^{-2w^\delta}\partial_s$ gives $\ell_{\rm P}^2R_{kk}\simeq-3.63\times10^{33}/N_s$ at this event. The incident scale $\delta_J\sqrt m$ reaches $\ell_{\rm P}$ only for $N_s\ge360\pi/\delta_J^2\simeq1.96\times10^{97}$. These are frame-specific comparisons, not validity thresholds; the invariant box ratio still tends to $-1$.


**A second sufficient scalar box** [44, A02e.16; 45]. This does not change the preceding witness. The three nonzero flat contraction slots bound $\mathcal B_J$ and its first two partials on the deformed jet ball by $6,9,15$, giving scalar bounds $(36,126,522)e^2$, covariant Hessian $900e^2$ and metric times box $(3\cdot522+6\cdot126)e^2$ by tracing directly. Ricci and Einstein each cost 13. Thus one may use $M_*'=13+e^2(1338+2664|\hat b|)$: the two correction costs in units $e^2$ are $(1800+4644+648+936)/6$ and $12\cdot13^2+24\cdot13+324$. With entry error $\tau_J'=e_J/6$, only one slot per row of $Y_J$ can double, so its norm loss is at most $5\tau_J'$, and the gap loss at most $3\tau_J'$ by its formula.

For the same $C_u,C_x$ the actual coefficient one-norms $N_i$ of $j_i$ through six are $(1,2,8,88,1096,14992,250016)$. For reproduction enumerate $n,p,l\ge0$ counts of $s,u,x$ derivatives with $n\le4,\ n+p+l\le4+\mathbf1_{p+l>0}$ (55 triples, including the extra displacement). Bound $v_J$ by $(5+3l)N_{1+n}\mathbf1_{p=0}+3N_n\mathbf1_{p\le1}$. For $z_J$ sum over its monomials $c_z u^{d_z}x^{q_z}\partial_s^t(f^{(i)}f^{(i')})$ the allowances
$$
 |c_z|(d_z)_p(q_z)_l\sum_{r'=0}^{n+t}\binom{n+t}{r'}N_{i+r'}N_{i'+n+t-r'}
$$
with falling factorials. The maxima of these allowances are $123224$ at $(4,0,1)$ and $55320849482$ at $(4,0,0)$, respectively. With $B_*=5.6\cdot10^{10}$ and $M_*'<30000$ the primed ceilings exceed $1.3769\cdot10^{-33},6.1471\cdot10^{-45}$. Thus $X_0=10^{-33},\varepsilon=10^{-45}$ work, both curvature costs below $2.868\cdot10^{-32}$ and $\mathcal F>1-10^{-32}$. The same incident comparisons now give about $1.96\cdot10^{69}$ scalars for one Planck length and $-3.63\cdot10^{25}/N_s$ at the sample, not an extremum.

**Causal type of the nearby zero.** Undo the boost. Throughout the zero calculations differentiate **before** restricting to $x=y=0$. Write $\mathcal B_J=\Box_\eta w+dw\cdot dw$, so $r=mR=-6e^{-2w}\mathcal B_J$. By parity and translation $r_x=r_y=0$ on this plane. Thus $m^3g^{-1}(dR,dR)=-2e^{-2w}r_s r_u$.

For fixed coefficients and profile, set $\theta_J=\varepsilon/e$, $F_J=ef$, so $F_J(0)=1$. On the axis $u=x=y=0$, $r/\theta_J$ extends smoothly to $6\hat a F_J'$ at zero amplitude, with $s$ derivative $-12\hat a$ at zero. The implicit function theorem gives a unique nearby zero $s_*=O(\theta_J)$, on the complete line. There $r_s=-12\hat a\theta_J+O(\theta_J^2)$ and $r_u=-3\hat a K_J\theta_J+O(\theta_J^2)$. Hence the normalized gradient square starts with $-72K_J\theta_J^2$ [37,38]. It is spacelike for $K_J<0$, timelike for $K_J>0$; the **absolute value** excludes both. We give finite bounds for both scalar witnesses below, after deriving the wave identity.

At $K_J=0$ one has $\hat b=-2\hat a$, $C_u=32$. The starting gap at $C_x=0$ is $3\hat a j_1^2-(M_J)_{ss}/2-32$, of magnitude at most $68$, so $70,513,514$ are all admissible choices of $C_x$ provided the radius is computed **after** choosing it. Write $\bar p_J=e^2p_J$, $\bar q_J=e^2q_J$, $\bar z_J=e^2z_J|_{x=u=0}=-3(F_J')^2-F_J^2/2-\hat a\bar q_J+4\bar p_J''$. At $x=u=0$ substitution gives $w=\theta_J F_J'+\theta_J^2\bar z_J$, $w_u=2\hat a\theta_J^2\bar p_J'$, $w_{uu}=\theta_J^2\bar p_J$, and
$$
\begin{aligned}
 \mathcal B_J&=-\hat a\theta_J F_J'+\theta_J^2(\bar q_J-4\hat a\bar p_J'')-4\hat a\theta_J^2w_s\bar p_J',\\
 \partial_u\mathcal B_J&=-2\theta_J^2(\bar p_J'+4\theta_J^2\bar p_J''\bar p_J'+w_s\bar p_J).
\end{aligned}
$$
The second line includes the $u$ derivative of the box, $-2\theta_J^2\bar p_J'$. At the zero $r_u=-6e^{-2w}\partial_u\mathcal B_J$. Uniqueness and invariance of $\mathcal B_J$ under simultaneous reversal of $s,\theta_J$ make $s_*$ odd. Expansion gives
$$
 s_*=\tfrac12(\hat a C_x+16 C_u)\theta_J+O(\theta_J^3),\qquad
 r_u(s_*)=24 C_u(\hat a C_x+16 C_u+1)\theta_J^3+O(\theta_J^5).
$$

There is a second cancellation at $\hat a=-1,\ C_x=16C_u+1=513$ [38,39, A02e.14c]. Here $F_J=1-s^2-s^4/2+O(s^6)$, so $\bar p_J=-C_u+2C_us^2+O(s^6)$ **without a quartic**, and $\bar z_J'=(-22+4\hat a C_x)s+O(s^3)$. Substituting $s_*=-\theta_J/2+b_*\theta_J^3+O(\theta_J^5)$ in $\mathcal B_J/\theta_J$ gives cubic coefficient $-2b_*+1/4-C_x/2+16C_u$, hence $b_*=4C_u-1/8$. The three terms in parentheses in $\partial_u\mathcal B_J$ contribute $4C_ub_*,-32C_u^2,-C_u(21/2+2C_x)$ at cubic order. Thus
$$
 r_u(s_*)=-12 C_u(48C_u+13)\theta_J^5+O(\theta_J^7)
 =-594816\,\theta_J^5+O(\theta_J^7).
$$
For sufficiently small positive amplitude and fixed admissible $C_x$, the gradient at this zero is spacelike for $\hat a=1$; for $\hat a=-1$ it is timelike below $513$ and spacelike **at and above** $513$.

The transition can be tuned [42–44]. At $\hat a=-1$, $r_u(s_*)/\theta_J^3$ is even analytic near $(0,513)$ in $(\theta_J,C_x)$, with $C_x$ derivative $-768$. The implicit function theorem gives $C_x=513-774.5\theta_J^2+O(\theta_J^4)$ making the gradient null there. Uniform jet bounds on a compact interval around 513 permit a common small cut. Yet $\theta_J\le1/(256 B_*^3)$ and $B_*\ge C_x$ by the quadratic $xx$ jet, so $\theta_J C_x\to0$ even for varying admissible choices. At $K_J=0,C_u=32$ the displayed identities extend $r/\theta_J,r_u/\theta_J^2$ smoothly in $(s,\theta_J,\theta_J C_x)$ with limits $6\hat a F_J',12\bar p_J'$ at zero parameters. Their $s$ derivatives at the origin are $-12\hat a,48C_u$. Thus $r_s,r_{su}$ remain nonzero at the nearby simple zero. If $r_u$ vanishes there the gradient square has a **simple** zero along the axis, whereas $r^2$ vanishes quadratically.

**The box at the same zero** [44,45]. For fixed recipes at sufficiently small amplitude, and also on the tuned curve, even the second undivided inequality fails for every finite cutoff:
$$
 m^2\Box_g R(s_*)/\theta_J^2\longrightarrow 6\hat a(C_x+2K_J)
$$
using the limiting parameters ($-3078$ on the tuned curve). Indeed put $v_\theta=ev_J$, $z_\theta=e^2z_J$, $S_\theta=dv_\theta\cdot dv_\theta$, and write $r=\theta_J r_{*1}+\theta_J^2r_{*2}+\cdots$ with the scalar coefficients above for $v_\theta,z_\theta$. Since $(\Box_\eta+\hat a)r_{*1}=0$ and $r(s_*)=0$, the limit is $(\Box_\eta+\hat a)r_{*2}+2dv_\theta\cdot dr_{*1}$ at the crest. There $v_\theta$ and its flat Hessian vanish, $S_\theta=-2K_J$, $\Box_\eta S_\theta=-2\hat a S_\theta$ and $(\Box_\eta+\hat a)\Box_\eta z_\theta=-\hat a C_x$. This gives the limit. The final $C_x>2(|a_x|+|b_x|)$ ensures noncancellation: for $K_J<0$, $|a_x|\ge|K_J|$ except possibly at $\hat a=1,-5/2<K_J<-3/2$, where $|b_x|=4|K_J|(3+K_J)>|K_J|$. This is not a uniform smallness range over coefficients.

**Simultaneous obstruction for every amplitude** [42–45; 49, §4; 50, A02e.14j–k; 51, A02e.14l; 52, §3]. Keep the specified $f,v_J,p_J,q_J,\Phi_J,z_J$, including the longitudinal correction $\phi_J$: a fixed linear combination of $ff''$, $(f')^2$ and $f^2$ as displayed above or in the historical example below. Here $K_J$ need not satisfy the coefficient rule. Fix finite parameters with $\hat a=\pm1$, $C_u>0$ and **any** $\varepsilon>0$. On the pre-boost plane $x=y=0$, in every open domain containing the active axis $u=0,\ -1<s<1$, all sufficiently small **nonzero** offsets $u$ have at least one scalar zero inside the pulse in that domain. At **every** interior zero for those offsets,
$$
 g^{-1}(dR,dR)\ne0,\qquad \Box_gR\ne0 .
$$
The offsets need not give complete lines. No residual sign, cap or common offset interval over amplitudes is asserted. The finite differential polynomial matters: its derivatives on the open support are finite sums of powers of the bump times rational functions of $s$. The linear wave identities alone would not ensure this. On the plane,
$$
 \mathcal B_J=-\hat a\theta_J(F_J'-K_JuF_J/2)
 +\theta_J^2(\bar q_J-4\hat a\bar p_J''-2u\bar p_J')-2w_s w_u
 =\sum_{i=0}^3 b_i u^i .
$$
At $u=0$ the linear term dominates at both edges with opposite signs. Choose a compact interior interval with these endpoint signs; openness gives a common small $u$ interval retaining them. No slice in $s$ gives the zero polynomial in $u$: $b_3=-\theta_J^4\bar p_J'\bar p_J$ off the crest, and $b_2=16\hat a\theta_J^4 C_u^2$ at it.

The cubic discriminant is not identically zero. Count powers of $\xi_J=\theta_J F_J$ near $s=1$, with rational coefficients in $s$ (higher powers beat all poles). For $K_J\ne0$ only $-4b_1^3b_3$ contributes at order seven since $b_1\sim\hat a K_J\xi_J/2$, $b_2=O_{\rm poly}(\xi_J^3)$, where the subscript allows polynomial pole losses. For $K_J=0$, $g_f=F_J'/F_J$, direct multiplication gives
$$
\begin{aligned}
 b_0&=-\hat a g_f\xi_J+[-C_x(1+g_f^2)+8\hat a C_u(g_f'+2g_f^2)]\xi_J^2+O_{\rm poly}(\xi_J^3),\\
 b_1&=4C_ug_f\xi_J^2+2C_u(g_f'+g_f^2)\xi_J^3+O_{\rm poly}(\xi_J^4),\\
 b_2&=-8\hat a C_u^2(g_f'+3g_f^2)\xi_J^4,\qquad b_3=-2C_u^2g_f\xi_J^4 .
\end{aligned}
$$
In $18b_3b_2b_1b_0-4b_3b_1^3-27b_3^2b_0^2$ (other terms start later), orders ten and eleven have coefficients
$$
 4C_u^4g_f^4(128C_u-27),\quad
 C_u^4g_f^3[C_u(1344g_f'+768g_f^2)-216\hat a C_x(1+g_f^2)] .
$$
Even at $C_u=27/128$ cancellation of the fourth-order pole inside the bracket leaves a third-order pole.

**Wave at the roots.** Set $H_J=\partial^2w$ and form the following polynomial in $u$ (flat contractions, degree at most four):
$$
 \mathcal W_J=\hat a(dw\cdot dw+\varepsilon^2\Box_\eta\Phi_J)
 +2(H_J)_{ij}(H_J)^{ij}-4H_J(dw^\sharp,dw^\sharp).
$$
At $\mathcal B_J=0$ this equals $-e^{4w}m^2\Box_gR/6$. Indeed the conformal wave acting on $e^{-2w}\mathcal B_J$ leaves $\Box_\eta\mathcal B_J-2dw\cdot d\mathcal B_J$ after removing the exponential factors at a zero. The terms with $d\Box_\eta w$ cancel, leaving $\Box_\eta^2w$ and the two Hessian terms. Use $(1+\hat a\Box_\eta)w=\varepsilon^2\Phi_J$ and $\Box_\eta w=-dw\cdot dw$ there. In particular **at a root** the first term of $\mathcal W_J$ simplifies to
$$
 \hat a\varepsilon^2\Box_\eta(\Phi_J-z_J)+\varepsilon v_J
 =(g_f-K_Ju/2)\xi_J+4\varepsilon^2p_J'' .
$$

To exclude an identically common root, first regard $\xi_J$ as an indeterminate with $s$ generic and fixed, $g_f\ne0$. Form derivatives **before** this step, using $\xi_J'=g_f\xi_J$. For reproduction,
$$
\begin{aligned}
 w_u&=-K_J\xi_J/2-C_u\xi_J^2(u+4\hat a g_f),\\
 w_s&=(g_f'+g_f^2-K_Jg_fu/2)\xi_J+
 \big[(\partial_s+2g_f)(z_J(s,0,0)/f^2)-4\hat a C_u(g_f'+2g_f^2)u-C_ug_fu^2\big]\xi_J^2,\\
 w_{xx}&=[-(\hat a+K_J)g_f+\hat a K_Ju/2]\xi_J-C_x(1+g_f^2)\xi_J^2,\\
 \varepsilon^2\Box_\eta\Phi_J&=[-C_x(1+g_f^2)+4C_ug_fu]\xi_J^2 .
\end{aligned}
$$
All first and mixed derivatives with a single transverse index vanish on this plane. Compute $\operatorname{Res}_u(\mathcal B_J,\mathcal W_J)$ with degrees three and four, padding if necessary: multiply $(-2C_u^2g_f\xi_J^4)^4$ by the three values of $\mathcal W_J$ at the complex roots with multiplicity.

* For $K_J=0$, dividing $\mathcal B_J$ by $g_f\xi_J$ in the variable $v_0=\xi_Ju$ gives the limiting cubic $-\hat a+4C_uv_0-2C_u^2v_0^3$. All $v_0$ stay bounded even at a repeated root. The sizes of $w_{ss},w_{su},w_{uu},w_{xx}$ are respectively $O(1),O(\xi_J),O(\xi_J^2),O(\xi_J)$; $w_s,w_u$ cost $O(1),O(\xi_J)$. Null raising pairs $ss$ with $uu$, so both Hessian contractions cost $O(\xi_J^2)$. The root identity gives $\mathcal W_J\sim g_f\xi_J$ on all three branches. The resultant starts with $16C_u^8g_f^7\xi_J^{19}$.
* For $K_J\ne0$, put $v_1=\xi_J^{3/2}u$. Then $\xi_J^{1/2}\mathcal B_J$ tends coefficientwise to $\hat a K_Jv_1/2-2C_u^2g_fv_1^3$. At the two nonzero limiting roots only $2w_{xx}^2$ contributes at order $\xi_J^{-1}$: $w_{ss},w_{su},w_{uu}$ cost $O(\xi_J^{-1}),O(\xi_J^{1/2}),O(\xi_J^2)$ and $w_s,w_u$ cost $O(\xi_J^{-1}),O(\xi_J^{1/2})$. The root identity costs $O(\xi_J^{-1/2})$. Thus $\mathcal W_J\sim\hat a K_J^3/(8C_u^2g_f\xi_J)$. The third root is $u=2g_f/K_J+O(\xi_J)$ by the simple finite root of $\mathcal B_J/\xi_J$. There $w_s,w_u,w_{su},w_{xx}$ have linear coefficients $g_f',-K_J/2,-K_Jg_f/2,-K_Jg_f$. The order-two coefficient of $\mathcal W_J$ gives the bracket in the leading resultant term
$$
 \tfrac14 C_u^4g_f^2 K_J^6
 [\hat a K_Jg_f'+(3K_J^2-\hat a C_x+8\hat a C_u/K_J)g_f^2-\hat a C_x]\,\xi_J^{16}.
$$
The bracket is not identically zero: cancelling the fourth-order pole leaves the third-order pole of $g_f'$. These are algebraic root tests, not events required to lie in the cut.

**Exceptional offsets.** Restore $\xi_J=\varepsilon f(s)$. The discriminant and wave resultant are finite sums of powers of $\xi_J$ with rational coefficients regular on $(-1,1)$. At **either** edge the first nonzero coefficient times its power dominates all higher powers, even if the coefficient tends to zero. Thus neither expression vanishes identically or has zeros accumulating at the edges.

Also take $\operatorname{Res}_u(\mathcal B_J,\partial_s\mathcal B_J)$, with the derivative of the actual profile. If identically zero, on a small interval away from the crest and discriminant the three simple complex roots are analytic in $s$. The product formula forces $\partial_s\mathcal B_J$ to vanish identically on one branch. Implicit differentiation makes that branch constant. This is impossible: for any fixed complex $u$ the linear term $-\hat a(g_f-K_Ju/2)\xi_J$ dominates near an edge, contradicting analytic continuation of the zero identity. This third expression has the same finite power form and hence also no edge accumulation.

Interior analyticity now leaves only finitely many exceptional $s$ in the **whole open support**, including the crest. Each excludes only finitely many real $u$ since no slice is the zero polynomial. For every other offset, every interior root has $\partial_s\mathcal B_J\,\partial_u\mathcal B_J\,\mathcal W_J\ne0$. Hence both numerators in §7.4 are nonzero there. In the full continuation the opposite edge signs hold at **each fixed finite** $u$. In a cut use only the compact sign-changing rectangle above: shrink its offset interval to exclude all nonzero exceptional offsets. Even after deleting a root, along its fixed offset the absolute ratios diverge as positive constants times $|s-s_{\rm root}|^{-2}$ and $|s-s_{\rm root}|^{-1}$ respectively, by simplicity. This does not prescribe a causal type or preclude a tuned null gradient on the central line.

For comparison [52, §3], adding a smooth function $h_0(s)$ to **both** $z_J,\Phi_J$ preserves the wave identities but changes $\mathcal B_J$ by $-2\varepsilon^2 h_0'w_u$. Fix $K_J\ne0$ and one positive amplitude. Near $s=u=0$ the original $w_u$ is nonzero. Along $u=e^{-1/s^2}\sin(1/s)$, extended by zero at $s=0$, set $h_0'=\mathcal B_J/(2\varepsilon^2 w_u)$ locally using the original quantities and cut off its primitive smoothly inside the pulse. The modified bracket vanishes on that graph locally, so at its turning points the partial $s$ derivative vanishes too. The nonzero extrema approach zero, giving infinitely many distinct exceptional offsets with null or zero gradient. This alteration lies outside the prescribed profiles.

**Finite scalar witnesses: axis versus ambient offsets** [37, A02e.14; 53, §3; 54,55]. For $(\hat a,\hat b,K_J,C_u,C_x)=(1,1,-3,10027.25,10065)$ with the modified $\phi_J$, we can locate a common failure **on the complete axis** at both stated amplitudes. In fact for $0<\varepsilon\le10^{-45}$, on the pre-boost plane $x=y=0$ every fixed $|u|\le1$ has exactly one interior zero in the **ambient** profile. Its gradient is spacelike and its wave positive. This band is not the aperture of the cut.

To bound the errors put $\tau_f=(1-s^2)^{-1}$, $\xi_J=\varepsilon f$, $g_f=-2s\tau_f^2$. On the plane $w=\xi_J\mathfrak h+\xi_J^2\mathfrak p$. The linear wave identities and ordinary differentiation give
$$
\begin{aligned}
 \mathfrak h&=g_f+3u/2,\\
 \mathfrak p&=(3-8C_u)g_f'+(C_x-16C_u)g_f^2+C_x-1/2-C_u u^2/2-4C_u u g_f,\\
 \mathfrak q&=-C_x(1+g_f^2)+8C_u(g_f'+2g_f^2)+4C_u u g_f,\\
 \mathfrak s=w_s/\xi_J&=g_f'+g_f\mathfrak h+\xi_J(\partial_s\mathfrak p+2g_f\mathfrak p),\qquad
 \mathfrak u=w_u/\xi_J=3/2+\xi_J\partial_u\mathfrak p,\\
 \mathfrak n=\mathcal B_J/\xi_J&=-\mathfrak h+\xi_J(\mathfrak q-2\mathfrak s\mathfrak u).
\end{aligned}
$$
Here $\mathfrak q$ includes the transverse second derivative; dropping $x$ before forming the wave would miss it.

For orders $0$ through $3$ the derivatives of $g_f$ cost at most $(2,10,72,700)$ times $\tau_f$ to powers $(2,3,4,5)$ respectively by $\tau_f'=2s\tau_f^2$. Thus for $i+j\le2$ the partials $\partial_s^i\partial_u^j$ of $\mathfrak p,\mathfrak q$ cost at most $10^9\tau_f^{4+i}$ (each coefficient below $2\cdot10^5$ in magnitude and $|(g_f^2)''|\le488\tau_f^6$). Since $\xi_J\tau_f^k<6\cdot10^{-38}$ for $0\le k\le12$ by maximizing $\tau_f^{12}e^{-\tau_f}$, the $\xi_J$ corrections in $\mathfrak s,\mathfrak u$ and their first partials are below $10^{-24}$: even differentiating $\xi_J(\partial_s\mathfrak p+2g_f\mathfrak p)$ costs at most $4\cdot10^{10}\xi_J\tau_f^8$. Hence
$$
 |\mathfrak s|\le19\tau_f^4,\quad |\partial_s\mathfrak s|\le140\tau_f^5,\quad
 |\partial_u\mathfrak s|\le4\tau_f^2,\quad |\mathfrak u|<2 .
$$
By the product rule $\mathfrak n+\mathfrak h$ and both first partials cost at most $10^{10}\xi_J\tau_f^6<2\cdot10^{-33}$, using $6^6e^{-6}<116$. Thus $\partial_s\mathfrak n>1.99$, $\partial_u\mathfrak n<0$, and $\mathfrak n$ runs from negative to positive infinity. This proves uniqueness and the gradient sign.

At the root $|\mathfrak h|<2\cdot10^{-33}$, $|g_f|<1.51$, $\tau_f<2$. The five entries $(w_s,w_u,w_{su},w_{xx},w_{uu})/\xi_J$ differ from $(g_f',3/2,3g_f/2,3g_f,0)$ by less than $10^{-22}$ each, using $w_{xx}/\xi_J=-\mathfrak h+3g_f-\xi_J C_x(1+g_f^2)$. Also $|w_{ss}/\xi_J|\le|\partial_s\mathfrak s|+|g_f\mathfrak s|<10^4$. In the wave polynomial use
$$
 H_J:H_J=2w_{ss}w_{uu}+2w_{su}^2+w_{xx}^2,\qquad
 H_J(dw^\sharp,dw^\sharp)=w_{ss}w_u^2+2w_{su}w_sw_u+w_{uu}w_s^2 .
$$
Substitution with $u=2(\mathfrak h-g_f)/3$ gives
$$
 \left|\frac{\mathcal W_J}{\xi_J^2}
 -\left[-3g_f'+(27-C_x-8C_u/3)g_f^2-C_x\right]\right|<10^{-15}.
$$
Indeed the $ss$ term pairs with $uu$ in the square, costing at most $4\cdot10^4\cdot10^{-22}$ after the factor two. All other quadratic products use entries below $81$ and the cubic contraction retains a factor $\xi_J$; the substitution in $4C_u u g_f$ loses at most $8C_u|g_f\mathfrak h|/3$. The bracket is below $-9800$ since $|g_f'|<80$ and the coefficient of $g_f^2$ is negative. Thus $\Box_gR>0$ at this zero.

Finally set $u=0$ and $s=\chi_J\theta_J$, $85247\le\chi_J\le85248$. Here $|s|<10^{-39}$, so $|\xi_J/\theta_J-1|,|g_f'+2|,|g_f/s+2|<10^{-75}$ directly from the bump. In particular $|\mathfrak q+170501|<10^{-69}$ and $\mathfrak s,\mathfrak u$ differ from $-2,3/2$ by less than $10^{-23}$. Consequently
$$
 \left|\frac{\mathcal B_J}{\theta_J^2}-(2\chi_J-170495)\right|<10^{-20}
$$
since $-C_x-16C_u+6=-170495$. The endpoints give leading values $-1,+1$. At the intervening zero the preceding wave estimate gives $|\mathcal W_J/\theta_J^2+10059|<2\cdot10^{-15}$ and $|w|<10^{-40}$, hence
$$
 \left|\frac{m^2\Box_gR}{\theta_J^2}-60354\right|<10^{-10}.
$$
The boost sends this entire axis segment into each corresponding cut. Its active points sample only $|u|\le\delta_J^2$ in pre-boost coordinates; a displaced ambient root need not be retained. No matter or cap conclusion is extended to the ambient band. Neither the finite bounds nor the sign on the axis are asserted for general tuples.

In contrast, the absolute parallel-frame estimate of §7.4 applies on a **fixed** dilated cut as $\varepsilon$ decreases [37, A02h.4]. Here the active Cartesian time span is at most $3\delta_J$ and all fixed jets of the two coefficients of $w^\delta$ are bounded on the active box, independently of $y$. The constants can grow rapidly as $\delta_J$ decreases. The incident sample above therefore need not stay large at smaller amplitudes on the same cut. The odd axis term preserves strict negativity, not a uniform negative margin.

**Countertest in the natural full continuation** [24, A02e.9–11; 26; 28, §6]. Undo the boost and take $x=0,\ 0<s<1$. Write $p_b=w_u$, $D_b=w_{uu}=-\varepsilon^2 C_u f^2<0$, $l_b=w_{xx}$ (affine in $u$), $C_b=l_b-2\partial_s p_b-2w_s p_b$. By parity $w_x=w_{ux}=0$. In normalized units $R=-6e^{-2w}C_b$, $R_{su}=C_b-2\partial_s p_b$, $R_{uu}=2(p_b^2-D_b)$. The squared Ricci row is $-2e^{-2w}R_{su}R_{uu}$, so
$$
 \tfrac12 e^{2w}S_{{\rm res},uu}
 =e^{2w}(p_b^2-D_b)
 -\hat a(\partial_u^2 C_b-6p_b\partial_u C_b+6p_b^2 C_b)
 +2\hat b(C_b+2\partial_s p_b)(p_b^2-D_b).
$$
Since $C_b\sim-D_b'D_bu^3$, the polynomial has fifth coefficient $2(3\hat a-\hat b)D_b'D_b^3$. At $\hat b=3\hat a$ it reduces to $\hat a[4D_b\partial_s p_b-10D_b'p_b+6(p_b\partial_u l_b-D_bl_b)]$ with nonzero slope $-6\hat aD_b'D_b$. Either way the exponential term decays and one tail violates NEC. All three tensors now fail all four tests globally. Both $u$ tails have finite affine cost $\int e^{2w}du$ and divergent $|R|$, so no regular $C^2$ endpoint there. Minkowski causal structure, global hyperbolicity and axis achronality survive.

**The stationary crest is different** [40,41]. At $s=0$, $D_b'=0$: neither the quintic nor the resonant slope applies. For $i=s,u$ the polynomial part of $e^{2w}S_{{\rm res},ii}/2$ is
$$
 -\hat a(\partial_i^2 C_b-6w_i\partial_i C_b+6w_i^2 C_b)
 +2\hat b(C_b+2\partial_s p_b)(w_i^2-w_{ii})
$$
by the same null-row calculation. At the crest $D_b=-C_u\theta_J^2$, $E_b=w_{su}=-8\hat a D_b$, $J_b=[u^2]w_{ss}=-2D_b$, $p_b=D_bu-K_J\theta_J/2$ and $l_b=\hat a K_J\theta_Ju/2-C_x\theta_J^2$. Thus $C_b=-2D_bE_bu^2+O(u)$, $\partial_s C_b=-2D_bJ_bu^3+O(u^2)$ and $\partial_s^2C_b=O(u^2)$ since $D_b'''=0$. The respective **$uu,ss$** quartic coefficients are
$$
 4(3\hat a-\hat b)E_bD_b^3,\qquad
 4(3\hat a-\hat b)D_bE_b(E_b^2-J_b).
$$
Off resonance their ratio (second to first) is $64-2/(C_u\theta_J^2)<0$. At $\hat b=3\hat a$ the $uu$ polynomial is instead the constant
$$
 -3K_J^2\theta_J^2/2-(32 C_u^2+6\hat a C_u C_x)\theta_J^4<0 .
$$
Indeed the final quadratic jets give $B_*\ge\max(1,C_u,C_x)$ and the sufficient amplitude gives $\theta_J\le1/(256B_*^3)$, so $C_u\theta_J^2<1/32$ and $6C_u C_x\theta_J^2\le6/256^2<3(5/3)^2/2$; at resonance $K_J=-5\hat a/3$. The Einstein terms decay on both Gaussian tails. Thus some null direction violates NEC on **both** crest tails, not always the $uu$ direction. The quadratic term of $C_b$ still forces $|R|\to\infty$ at finite null affine cost.

The ambient metric also has an incomplete timelike geodesic. In the totally geodesic reflection plane $x=y=0$, on $1/4\le s\le1/2$ we have $D_b<0,\ D_b'>0$ uniformly away from zero. For sufficiently large $u$, $w<0$, $w_s>0$, $w_u\le-\sigma_bu$ for some $\sigma_b>0$. The two intrinsic connection coefficients $2w_s,2w_u$ give $p_b^*=ds/du$ satisfying
$$
 \frac{dp_b^*}{du}=2w_u p_b^*-2w_s(p_b^*)^2.
$$
Start at $s=1/4$, large $u_0$ and $0<p_b^*(u_0)<\sigma_bu_0/2$. Uniqueness and integration give $0<p_b^*\le p_b^*(u_0)e^{-\sigma_b(u^2-u_0^2)}$. Remaining displacement is at most $p_b^*(u_0)/(2\sigma_bu_0)<1/4$, so the trajectory stays in the strip and continues to every finite $u$. Its proper time $\sqrt m\int e^w\sqrt{2p_b^*}\,du$ is finite; proper time restores affine parametrization. The cubic divergence is uniform here. These obstructions concern particular ends of this continuation, not its overall maximality or every extension of the cut.

**One historical box, not the historical family** [16, §§3.1–3.4(d); 42,43, §6; 44, A02e.15–15c]. Keep the form of $v_J,\Phi_J,z_J$ but take
$$
 (\hat a,\hat b,K_J,C_u,C_x)=(-1,-1/2,6,3000,1),\qquad
 \phi_J=6ff''-7(f')^2/2-f^2 .
$$
This is **not** the modified rule ($K_J=5$ there). The wave identities still hold; the $ss$ factor $-3-2\hat b(K_J+\hat a)$ is now two. In the frozen basis let $M_0,T_0$ denote $M_J,T_J$ at divided zero amplitude. Before freezing and dividing by $(fD_J)^2$ the representative and metric coefficient from the quadratic tensor are
$$
 -2(\Phi_J)_{ij}-10(v_J)_i(v_J)_j-2v_J(v_J)_{ij}
 +4(v_J)^k(v_J)_{ijk}+2(v_J)_i{}^k(v_J)_{jk},
 \qquad 2\Box_\eta\Phi_J+3S_v+6v_J^2-3W_v .
$$
Thus at $U_J=x=0$, writing $h_4=\zeta_J^4$,
$$
\begin{aligned}
 (M_0)_{ss}&=4[j_2^2+h_4(j_1^2+j_2)], & (M_0)_{uu}&=5910,\\
 (M_0)_{su}&=-6j_2-12j_1^2,& (M_0)_{xx}&=2h_4+62j_1^2-48j_2,\\
 T_0&=-2h_4+18j_2-125j_1^2 .
\end{aligned}
$$
Other independent entries of $M_0$ vanish: subtract the $yy$ term of the old representative before shifting by $\eta$.

Here $M_0+\eta\ge.1 I$. To reproduce, take $a_h=10(M_0)_{ss}-1$, $c_h=(M_0)_{su}-1$. For $a_h,59099a_h-100c_h^2,10(M_0)_{xx}+9$ in $s^2$ the Bernstein coefficients on 32 equal panels have lower bounds $1,23643,569$. Specifically substitute $(i+z)/32$, $0\le i<32$; for resulting powers $p_l$ use $\sum_{l\le k}p_l\binom{k}{l}/\binom{n}{l}$ for $0\le k\le n$, degrees $6,6,4$. These bound the polynomials by convexity; the middle test is 100 times the shifted null-block determinant. The same rule in $s$ at degrees $3i$ gives $|j_i|\le2^i$ through four by parity [42, Appendix].

Put $|x|,|U_J|\le d_h=5\cdot10^{-8}$. Through order three the divided frozen derivatives of $v_J$ with $n$ longitudinal and $l$ transverse indices are
$$
 j_{n+1}\psi^{(l)}-3U_Jj_n h_J^{(l)},\qquad
 \psi^{(l)}=(1-3l)h_J^{(l)}-3x h_J^{(l+1)},\quad h_J=\cosh x .
$$
One $u$ index instead differentiates this in $U_J$, two give zero. Since $\cosh x<1+10^{-13}$ and $|\sinh x|\le2d_h$, entries cost at most 22 and change by at most $80d_h$ (extra $x,U_J$ derivatives below 41,25 respectively). Products change by at most $3520d_h$. With three contraction slots the product weights in $M_0$ sum to at most 30. In the divided $-2\Phi_J''$ only $su,sx,ss$ move, by at most $24000d_h,40d_h,48080d_h^2$, respectively, from $p_J',q_J',p_J'',q_J''$. Thus entry changes cost $130000d_h$, operator norm at most $.0195$ on the three nonzero rows. In $T_0$ the box term costs $48000d_h$ and product weights sum to at most $9+6+27=42$, giving total change at most $.009792$.

For higher orders use $B_h=10^{17},\rho_h=1/(4B_h),M_h=40+4600e^2$. The earlier crude recurrence bound gives quadratic jet cost at most $128(6+7/2+1+3+6.5\cdot3000)958313664<B_h$; the linear bound with $K_J/2=3$ is smaller. The component circle estimate therefore bounds the full divided remainder by $2M_h t_J/\rho_h^3\le.005$ per entry when $0<t_J\le\rho_h^3/(400M_h)$. This replaces, rather than verifies, the old $C_3$. The resulting null margin exceeds $.1-.0195-.02>.05$ per Euclidean unit vector.

For DEC take $\lambda_h=.96$, $Y_h=M_J+\lambda_h\eta$, $V_h=T_J-\lambda_h-\operatorname{tr}_\eta Z_J/2$ for the **actual** divided tensor. Then $Z_J=Y_h-(\operatorname{tr}_\eta Y_h)\eta/2-V_h\eta$. The lower matrix bound is $.1-.04-.0195-.025=.0155$ (higher terms cost $.02$ plus $.005$ for the $yy$ subtraction). On the quadratic axis $V_h=h_4+82j_1^2-\lambda_h\ge.04$. The losses in $T_0$, $(M_0)_{su}-(M_0)_{xx}/2$ and the full remainder give
$$
 V_h\ge .04-.009792-1.5(.0065)-(.005+.01)=.005458 .
$$
Thus the same square decomposition proves residual DEC, WEC and NEC. At $s^2=1/2$, $u=x=0$, take the flat-unit timelike $(6,1/12,0,0)$ in the frozen basis. The trace-reversed contraction is at most
$$
 36(1.375)+5910/144+148.125/2-259.125+.005[(6+1/12)^2+2]<-94 ,
$$
so SEC fails. Outside the active pulse use zero stress.

For example $\varepsilon=10^{-60}$ meets this budget. With $X_0=d_h$ the same dilation and boost give $|aR|<2\cdot10^{-41}$, $|b\lambda_{\rm Ric}|<1.4\cdot10^{-41}$ and $\mathcal F>1-7\cdot10^{-42}$. The incident length is $d_h\sqrt m/\operatorname{arcosh}2$; negative $b$ has no §2 free-field count. The sheet, negative axis integral, incomplete extendible chart, edge ratio, moving-zero obstruction and off-crest continuation test apply unchanged. Thus $G,T^Q$ each fail all four tests already on the cut, and the full continuation also loses residual NEC, hence all four. No matter realization or general estimate for [16] follows.

#### 7.6.2. What changes for a pure Euler term?

Here $a=0$, $b\ne0$, $\mathcal F=1$. The scalar test is vacuous, not a bound on $|bR|$. The following analytical comparison [29, A16g–k] concerns the **same** real-eigenvalue cap and no added source. Put $L_E=|b|g^{-1}\operatorname{Ric}$, $S_E=\operatorname{tr}L_E$, $\sigma_E=\operatorname{sgn}b$. Then $|b|g^{-1}S_{\rm res}=P_E(L_E)$ with
$$
 P_E(z_E)=z_E-S_E/2+\sigma_E[z_E^2-2S_Ez_E/3+S_E^2/4-\operatorname{tr}(L_E^2)/2].
$$
Use the Lorentz forms [30, §2.1 (2.9), (2.11), (2.16), (2.18)], lowering one index. In types I–II write $t_E$ for the timelike or repeated eigenvalue and $x_E\le y_E\le z_E$ for the other three, including a repeated copy in II. NEC requires nonnegative spatial gaps $P_E(i)-P_E(t_E)$. In II the null dust is multiplied by $P_E'(t_E)$; boost toward its generator to suppress it for the diagonal tests and use the opposite null direction for its own sign. In III a surviving linear nilpotent term has both signs: on a null tilt $l+\xi_E e+\xi_E^2 n/2$ with $l\cdot n=-1$ and orthogonal unit screen $e$ along the mixed term, this term is cubic, the square quartic. If the derivative vanishes, only the square survives on the block, positive dust times $\sigma_E$.

**Complex pair.** In type IV let the pair be $a_E\pm i w_E$ and the two real entries $m_E,n_E$. The two plane null tests have opposite signs unless $1+2\sigma_E(a_E-S_E/3)=0$. This forces $a_E=m_E+n_E-3\sigma_E/2$, $S_E=3(m_E+n_E-\sigma_E)$. Substitution gives plane value $d_E=-\sigma_E[3+(m_E-n_E)^2]/4$ and screen gaps $\sigma_E[(i-a_E)^2+w_E^2]$. Thus negative $b$ excludes IV. For positive $b$ this branch passes WEC, though Ricci has both null signs.

For $b>0$ with real spectrum the gap factors $1+(t_E+i-2j-2k)/3$ for the other two entries $j,k$ are at least $1-2c$, including the derivative at a repeated value. Thus $c<1/2$ transfers NEC to null convergence. IV cannot meet that branch on a connected chart: $a_E\le2c-3/2<-c$ forbids a collision into the real spectrum by continuity. **One real-spectrum point suffices**, for instance a flat point. Otherwise a violating chart must be IV everywhere with $|bR+3|\le6c$. DEC alone excludes IV for $c\le3/2-\sqrt{3/2}$: ordering $n_E\le m_E$, it needs $(3/2-n_E)^2+w_E^2\le3/2+(m_E-n_E)^2/2$. The difference decreases with $n_E$ up to $m_E$ and is still strictly positive there. At $c=1/2$ a type II jet with $t_E=-1/2$, both screens $1/2$ and negative Ricci dust has $P_E'(t_E)=0$ and passes residual DEC. This is a point test only.

**Energy tests at resonance** [32, A16i.2–3]. For positive $b$ the plane pressure is $-\rho_E$ with density $\rho_E=-d_E$ in scaled units. Write $p_{E,i}=P_E(i)$ for $i=m_E,n_E$. The gaps $\rho_E+p_{E,i}$ are positive, proving NEC and WEC. DEC requires **both** gaps at most $2\rho_E$; the larger suffices to disprove it, not to order the smaller relative to $2\rho_E$. At $(m_E,n_E,w_E)=(.27,-.27,.01)$ the gaps are $3.133,1.513$ versus $2\rho_E=1.6458$. For a unit timelike vector the trace-reversed contraction is half the sum of the two screen pressures plus the nonnegative gap-weighted squares of its screen components. Its minimum therefore has the sign of
$$
 p_{E,m_E}+p_{E,n_E}
 =(3/2-m_E)^2+(3/2-n_E)^2+2w_E^2-\tfrac12[3+(m_E-n_E)^2]
 =3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2.
$$
Thus SEC holds through $c=(3-\sqrt3)/2$ since $m_E+n_E\le2c$ and $w_E\ne0$. Above it equal screens just above that threshold and sufficiently small nonzero $|w_E|$ give failure (at $.64,.64,.01$ the sum is $-.0206$). On the resonant plane $G$ has both null signs and $T^Q$ agrees with it on plane nulls, so each fails all four conditions. These are pointwise algebraic tests, not existence of an everywhere-IV spacetime.

**Negative sign.** For $b<0$ suppose $x_E<t_E$, write $y_E=x_E+j_E,z_E=x_E+k_E$, $h_E=j_E+k_E$ and $u_E=t_E-3x_E-h_E$. The first gap requires $4c\ge t_E-3x_E\ge3+2h_E$. WEC also needs
$$
 0\ge P_E(t_E)=u_E/2-u_E^2/12+[j_E^2+k_E^2+(j_E-k_E)^2]/6,
$$
so $4c\ge u_E\ge6$. With no bad gap, a II block with screens $i,j\ge t_E$ has $P_E'(t_E)=1+2(i+j-t_E)/3\ge1-2c/3$; equality at $c=3/2$ forces all entries $-3/2$, violating WEC. Thus NEC at $c<3/4$ or WEC at $c<3/2$ implies null convergence. At the respective endpoints a bad gap would force constant distinct eigenvalues $t_E=c$, $x_E=y_E=z_E=-c$ on an open set by continuity of a strict negative contraction. The Schouten Codazzi identity of §3.1 then makes the unit timelike eigenfield parallel: in the Codazzi equation with one orthogonal spatial field the two sides are spatial and temporal respectively, forcing both the spatial derivatives and acceleration to vanish. This contradicts nonzero timelike Ricci. Equality is therefore included on smooth conformally flat domains, not for isolated jets.

Under DEC the negative-sign bound improves to $c<3$. Indeed for a bad gap put $d_0=u_E-3-h_E\ge0$. Expanding gives
$$
 0\ge6[P_E(t_E)+P_E(x_E)]
 =9+3(j_E-k_E)^2+d_0(u_E+3+h_E+4x_E).
$$
Hence $d_0>0$ and $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$. Without a bad gap, negative Ricci dust in II would require $i+j\le t_E-3/2$, hence $t_E\le-3/2$ and $u_E=-i-j\ge3$; WEC again forces $u_E\ge6$, impossible for $c<3$.

**Global distinction.** Whenever null convergence follows, $0=\operatorname{Ric}_{kk}+2(\Omega\circ\Gamma)''/(\Omega\circ\Gamma)$ by applying [5, (2.3), (3.1)] to the flat target $\Omega^{-2}g$ in physical affine time. Nondegeneracy makes $\phi$ a local diffeomorphism; injectivity is unnecessary. A positive concave function on the whole line is constant. Thus every complete null line has zero total contraction; all-null completeness forces $d\Omega=0$ and flatness.

For contrast the $b<0$ DEC endpoint in [29, A16k.2–4] has $g=|b|U_E^{-2}\eta$, $U_E=1+x-s^2>0$. In units $|b|=1$, §3.2 gives $\operatorname{Ric}=-3g-4ds^2/U_E$ and $R=-12$. The mixed correction squares to zero; $P_E(-3)=0$, $P_E'(-3)=-1$, so $S_{\rm res}=4ds^2/U_E$ passes all four tests and $G,T^Q$ fail all four. This is the linear Siklos form [31, §4 (33)–(35)] via $r_E=U_E,\ u=v_E+2sr_E+2s^3/3$, profile $-4r_E$, $2\lambda_{\rm Siklos}^2=1$; no cosmological term enters our law. With $d\lambda=U_E^{-2}ds$ the axis integral is $-4\int_{-1}^1(1-s^2)ds=-16/3$. Every changing-$s$ chord encounters simple zeros at both ends and has infinite affine lengths; constant-$s$ rays are complete with zero contraction. Achronality follows in the flat coordinates. Null completeness excludes a proper connected $C^2$ extension: short broken geodesics in four independent null directions reach an open neighborhood by the inverse function theorem, and each segment from inside stays inside by uniqueness.

In fact **every affine geodesic** of this endpoint metric is complete [32, A16k.5–6]. In the shifted coordinates the normalized metric is $r_E^{-2}(dr_E^2+dy^2-2ds\,dv_E-4r_E\,ds^2)$. Denote the constant squared norm by $\epsilon_E$ and cyclic covector momenta by $p_{Ev},p_{Es},p_{Ey}$, using dots for affine derivatives. The $v_E,s,y$ equations and then the norm give
$$
 \dot s=-p_{Ev}r_E^2,\quad \dot v_E=-p_{Es}r_E^2+4p_{Ev}r_E^3,\quad
 \dot y=p_{Ey}r_E^2,\qquad
 \dot r_E^2=\epsilon_Er_E^2+r_E^4(2p_{Ev}p_{Es}-p_{Ey}^2-4r_Ep_{Ev}^2).
$$
For $p_{Ev}\ne0$ the negative fifth power bounds $r_E$ above and hence $|\dot r_E|/r_E$ is bounded. Otherwise $\epsilon_E\ge0$ and $|\dot r_E|/r_E\le\sqrt{\epsilon_E}$. Integrating in either direction keeps $r_E$ in a compact positive interval on any finite affine interval, even for spacelike data. Positions and velocities stay bounded there, so the smooth geodesic equation continues. Constant rescaling by $|b|$ does not affect this argument.

But no globally hyperbolic open cut retains a complete changing-$s$ chord here. Its finite flat endpoint is on a timelike boundary ($|dU_E|_\eta^2=1$); an earlier interior endpoint would cost finite affine length. Choose an interior event just timelike to the future of a chord point. From a sufficiently early chord point a causal path to that event lies in the cut, yet the flat diamond reaches outside: a short outward timelike step from the past endpoint lies strictly between the chosen events for a sufficiently early start. Interpolate spatial paths at equal Minkowski time between the inside route and one through this exterior point. The speed bound is convex; the interpolation parameters staying inside are open by compactness of a path and closed by compactness of the supposed intrinsic diamond. This contradiction applies even to the uncut domain. Here $R=-12/|b|$ passes even the $|b|$-weighted scalar derivative tests of §7.4, not a bound on the full Ricci jet; $c=3$ is not an arbitrarily small cap. Neither the large-cap globally hyperbolic DEC problem nor the unrestricted positive-sign everywhere-IV problem is settled. On the latter branch the literal $m$-weighted question is just the amplitude question; the $|b|$-weighted one is separately open.

### 7.7. Field-theoretic comparisons

**What a scalar state would fix.** Restrict the Minkowski conformal scalar vacuum to the causally convex $V$. For the massless operator $-\Box+R/6$, the natural two-point kernel on $mh$ multiplies the flat one by $(\sqrt m\,e^w)^{-1}$ in each argument. This preserves positivity by smearing both arguments; the volume change gives the corresponding weight three for test functions. The identity between the two oriented, time-oriented globally hyperbolic metrics is conformal. Pinamonti [17, §1.1, (1)–(3), Lemmas 2.1–2.4] gives the field equation, propagator and microlocal spectrum transport. This checks a state **candidate**, not its stress subtraction. With zero initial vacuum stress and the full transformation [3, (28)–(32)] the transported term has mixed weight $-4$ (covariant weight $-2$), leaving the positive scalar pair in §2. It does not supply $a=-b$ without a further finite choice $\Delta a=-2b$. The same vacuum transport on the causally convex dilated mirror cut in §7.6.1 permits the **unshifted** scalar comparison, but there we have only an algebraic residual, not material equations. We do not establish an independent renormalized stress calculation, a condition selecting the finite shift, a Maxwell stress transformation, or control of fluctuations or unreduced dynamics.

Urban and Olum [3, §III (37)–(39), §V] obtain violation on a prescribed background. Even their Gaussian does not by itself solve our residual problem. In their null coordinates the linear residual for exponent $\varepsilon\omega$ on a flat null vector is $-2\varepsilon\partial_n^2(1+a\Box_\eta)\omega$. For $\omega=(a_0+b_0x^2/r_0^2)e^{-(u^2+v^2+x^2+y^2)/r_0^2}$, restrict to $u=y=0$ after differentiation by $\Box_\eta$. The result of $(1+a\Box_\eta)$ is the Gaussian times a polynomial in $x/r_0$ with quartic coefficient $4ab_0/r_0^2$. If $ab_0\ne0$, fix $x$ where this is nonzero. The second $v$ derivative has opposite signs at $v=0,r_0$, defeating residual NEC for sufficiently small nonzero amplitude. The state plus classical source requirement of [4, (22) and following paragraph] is distinct from merely specifying this local tensor. Compare [1, Condition 1] and the absolute-convergence convention in [13, (83) and following paragraph]. Brown–Cassidy [7] is historical background only; its full text was unavailable for equation-level checking.

The null transformation in [5, (2.3), (3.1)] agrees with §6. Their Theorem 1 requires a geodesically complete zero-null-curvature background and bounded Weyl exponent; our cut background is incomplete and the uncut exponent unbounded. In any event the condition there is geometric null convergence, not residual NEC. Kontou and Olum [6, §II.A–C (3)–(5), Theorem 1] require null convergence, a causally isolated tube, finite (not necessarily small) adapted curvature and transverse derivative bounds through order three, and a free massless minimally coupled field there in a Hadamard state. They exclude uniform convergence to negative averages throughout that congruence. Here null convergence fails on the axis itself. The §4 graphs have only a sheet of complete generators; the tilted cut fills an open image but does not use their parallel transport of the initial tangent along transverse geodesics. Already in the incoming flat region this transport gives parallel directions, not varying slopes. Flanagan and Wald [2, §I.C (1.10)–(1.12) and Table I] use reduced-order perturbations, long wavelengths, transverse averaging and restrictions on incoming data, not our exact, unsmeared line test.

For the full flat base, [5, Theorem 2] also allows an exponent bounded only from below: the complete rescaling here indeed violates geometric null convergence. The closed de Sitter continuation in [9, (2.27)–(2.28)] is from a four-sphere equator, not a pinched domain. Full equations in Brown–Cassidy [7], Fischetti–Hartle–Hu [18], Anderson [19,20] and Starobinsky [21] remain **unchecked**: the APS PDFs were inaccessible, as were the publisher and [alternate listing](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) for [21]. No priority inference rests on metadata, abstracts or subsequent descriptions.

**A null-only comparison.** Wen [48, (1)–(7), (13), (20), Appendix A (A1)] proposes a large-$N$ state source with $\bar G=NG_{\rm N}$ fixed, not our local law. Write the metric there as $f_W(u)^{-2}\eta$. Then $\operatorname{Ric}=2(f_W''/f_W)\,du^2$ has zero trace and square-zero endomorphism. Both local tensors vanish, in agreement with (A1). With $dr_W=f_W^{-2}du$ and $f_W f_W'$ vanishing at both ends, the total integral is $-2\int(f_W')^2du<0$. Thus in **our** split $T^Q=0$ passes all four tests but $S_{\rm res}=G$ fails all four. The open Maxwell rectangle completes the tested segment, not the opposite null direction; the second construction uses $\mathbb R^{1,1}\times T^2$, not this global chart. Equation (3) bounds absolute derivatives for one geodesic observer field, not arbitrary transports or relative jets; our scalar diagnostics vanish identically. This comparison does not verify the proposed quantum states, applicability or priority.

## 8. Formal certificate and verification boundaries

The chart theorem of Section 2 is the negated universal assertion `MasterConjecture.wgh_full` in the Lean 4 project [`anec-wgh-full`](../proofs/anec-wgh-full/). Its conclusion in [`Challenge.lean`](../proofs/anec-wgh-full/Challenge.lean), with $a,b$ denoted by $\alpha,\beta$, is

```lean
¬ MC (T_anom α β) (fun g S => A_small α β c g S ∧ A_gh g S)
```

Local comparator records ([`receipts.json`](../proofs/anec-wgh-full/receipts.json)) for the same statement and solution are **139** (plain) and **140** (paranoid), both accepted with exit code zero (Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`). The recorded SHA-256 digests are:

- [`Challenge.lean`](../proofs/anec-wgh-full/Challenge.lean): `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242`
- [`src/Main.lean`](../proofs/anec-wgh-full/src/Main.lean): `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907`

**Definition map.** Challenge lines 19–64 fix the curvature, Hessian and both local signs. Lines 104–134, 158–191 and 199–221 require a smooth Lorentzian chart with timelike time differential, the global conformal representation (not surjectivity), smooth symmetric conserved sources, every field-equation component, all null directions for the residual, a nowhere-zero null affine tangent on the whole real line, no future timelike joining segment and **integrability of the total** before testing its sign. Lines 228–260 use real generalized eigenpairs and both bounded-clock endpoint implications for locally absolutely continuous causal curves. The FRW and radiation auxiliaries impose no conditions on lines 271–272. Negating the implication gives one witness **per triple**, not a common metric for all tolerances. Main lines 4509–4572 combine the sign kernel, pullback, rescaling, clock and separate integrability and strict-negativity conclusions.

The [mirror statement](../proofs/anec-wgh-mirror/Challenge.lean) has the same first 260 lines but hypotheses $0<a,\ b<-3a/2,\ c>0$. See [mirror proof](../proofs/anec-wgh-mirror/src/Main.lean) lines 1131–1143 and 4435 onward, and [receipts 374/376](../proofs/anec-wgh-mirror/receipts.json) (plain/paranoid, accepted/0), target `MasterConjecture.wgh_mirror`. Challenge and Main SHA-256 respectively:
`080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5`,
`b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b`.

**Public inputs, internal runs.** The two nine-file exports match the public [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) snapshots. For each, the challenge and Main share the first 260 lines. Both comparator configurations select the one named target, enable nanoda and permit `propext`, `Classical.choice`, `Quot.sound`. The [full](../proofs/anec-wgh-full/lake-manifest.json) and [mirror](../proofs/anec-wgh-mirror/lake-manifest.json) manifests pin the same nine packages, including Mathlib at the hash above. The manifest `inputRev` is `v4.35.0`, unlike the full hash requested by Lake; the resolved revision and recorded export HEAD agree. Preserve the historical manifest warning, do not update the pins, and follow the [isolated replay instructions](../proofs.md) for each project and each mode. Building Main alone is insufficient.

Recorded order (UTC): 12 December 2026, full comparator finishes 04:21 and 04:27 → [initial manuscript](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) `07679616` → [full statement backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) → [revised manuscript](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `26d03a1e`; 13 December, mirror finishes 05:59 and 06:07 → [mirror statement export](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7). The manuscript prefixes are SHA-256. This is not a complete pre-export revision history. The unsigned receipts report internal checks, not independently replayed historical environments; original caches, raw logs, exact checker builds and intermediate attempts are not reconstructed by the exports.

**Revision order and audit scope.** The public [third manuscript and reports](https://github.com/benbromhead/alcubierre_metric/tree/1fa871da49f4e94cb2fba20cf8fcbad774879caf/research/papers) follow on 28 December at 10:24 UTC. SHA-256 of the public manuscripts in order:
1. `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7` (target of reports 1–3).
2. `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098` (intermediate).
3. `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322` ([correctness 4](small-curvature.review4.md), [physics 5](small-curvature.review5.md); both held for revision).
4. `9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892` ([fourth manuscript and reports](https://github.com/benbromhead/alcubierre_metric/tree/b61cee2ee83984f7163654d558a892397d8de1ba/research/papers), 29 December 2026, 01:27 UTC). [Correctness 6](small-curvature.review6.md) `7ee6c0d7443b6814a074c813e8c088698bbade42b81b7dc6671e5ee38f6e7451` and [physics 7](small-curvature.review7.md) `962f8d40022024955ac725b81aa9575e14bdd2618564ec80f9aeb2795e107225` held release.
5. `ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a` ([fifth manuscript](https://github.com/benbromhead/alcubierre_metric/blob/b379879eb97870efe5d61dbbcf0d58bdbc009f44/research/papers/small-curvature.md), 29 December 2026, 21:25 UTC). [Correctness 8](small-curvature.review8.md) `2f8a80b61f6db15591199ef1089816bfa94cc463a058d3692d3ae32c06b02a5d` and [physics 9](small-curvature.review9.md) `cb663bf17ce092cac6b6c3c56c85c056b7f9e092c58c94534d6c6741ae8c89a9` assessed the component radius and pure-Euler comparison.
6. `4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d` ([sixth manuscript](https://github.com/benbromhead/alcubierre_metric/blob/1520b9051f561fcc73e4d23cef61645d09ea581f/research/papers/small-curvature.md), 30 December, 12:26 UTC). [Correctness 10](small-curvature.review10.md) `3c18a0b88934cde1a5a2d28596d532dc111540494f52759173ae1d27dcbea71f` and [physics 11](small-curvature.review11.md) `b4570004224954ea85e00bed738020b5751df6759774684215a49c2affbc8719` concern that revision.
7. `852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0` ([seventh manuscript and reports](https://github.com/benbromhead/alcubierre_metric/tree/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers), 31 December, 03:27 UTC; [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/c4791a83208c4a302c9ba37fe87ac5a61f93d8fe/research/papers/small-curvature.md) still sixth). Public SHA-256 for [42] `536d07e5ace98be88ba32ef240683fdd4001c125da9f397fa176d0f034878ff6` and [43] `f624fdde3aed57ca23d442f2471c52a8881a6f145c957e196d0ef19913eff527`. Their separate journal checks concern only [44, lines 1–74], not all subsequent claims.
8. `9cdd61fdbdec4ea04838c0a36b60e340badde99bf5afb82b65b8037114e5db9f` ([eighth manuscript and correctness report](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers), 31 December, 18:47 UTC; [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/257141fcadddf86098e14b18228a30fce1552a31/research/papers/small-curvature.md) still seventh). Public SHA-256 for [49] `90db8702b5ece79c6f07b95daf69f63ca585ee32c3ab3fe0b147e28d851737a9`. No matching physics assessment was available for that revision. The mirror estimate and common-zero argument were proposals in [49,50], extended to the offset statement in [51]. They enter the manuscript as analytical calculations in revision 9, not as reviewed results of revision 8.
9. `e855eae7b7bf9b307c6e1661d27abb5c88e67d9e103d2e1accc40bfc7a294deb` ([ninth manuscript and reports](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2/research/papers), 1 January 2027; [parent](https://github.com/benbromhead/alcubierre_metric/blob/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers/small-curvature.md) still eighth). SHA-256 for [52] `10038b73ea896143fd6fd8e2342c76e3232ce066393932ae4e4d5621d9b7b4ed` and [53] `db704a76d157bae4c50bc6d523d8e4a69946b74472bce216085d0a7a3e802392`. Revision 10 draws on their profile, mirror and central-axis calculations and [54,55]. These analytical additions are not assessments of revision 10 by those reviewers. **External submission remains on hold.**

The public check was byte comparison of all 18 files with the exports, including all seven hashed inputs in each receipt and checksum list, **not** execution. `Challenge.lean:273` is a specification stub, not the solution. All four Challenge/Main definition prefixes through line 260 agree. The mirror angular guard at Main 2126–2134, cut at 2622, transverse map at 2952–2959 and coefficient rescaling at 4435–4459 explain the separate chart. Both receipts per project report nanoda and lean-default; paranoid additionally reports leanchecker-paranoid, lean4lean, con-leche and con-ron. The nine resolved `rev` values agree across manifests (prefixes besides Mathlib: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`). A matched export sidecar does not authenticate historical binaries. Historical runs are internal-only, **not replayable as historical environments** from these inputs. Independent comparison needs observed full dependency revisions, checker builds, outputs and exit codes for both modes on each project.

Neither root certifies the sharp benchmarks, field reconstruction, stronger energy tests, extension and width claims, split averages, variation diagnostics, profile boundary, later hand cases or quantum interpretation. Agent assessments are not peer review or approval of changed bytes. Independent replay, fresh correctness and physical assessments with separate calculations on this exact revision, and human specialist review in quantum field theory on curved spacetime remain distinct requirements.

### 8.1. Reproducing the tensor reduction

The following standalone reduction was run with CPython 3.12.3 and SymPy 1.14.0, assertions enabled. Run as standard input to `python3 -` without `-O` or `PYTHONOPTIMIZE`; success is silent. It starts at a general $w(s,x)$ and forms all covariant entries before substituting profile jets (`b` in the code denotes $p_s$, `beta` the normalized Euler coefficient). Since the traced scalar has no $s$ derivatives of $w$, at most two such indices survive and no derivative of $L$ is needed. The pressure identity checks only the transverse divergence, not conservation in all directions. The final block uses the dilated mirror coordinates. This is not an edge, causal, integral or $u$-dependent hand-construction check.

```python
import sympy as S
s,u,x,y,alpha,beta = S.symbols('s u x y alpha beta')
coords = s,u,x,y
w = S.Function('w')(s,x)
U = S.exp(-2*w)
eta = S.Matrix([[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])
g = eta/U
inv = g.inv()
idx = range(4)
def mat(entry):
    return S.Matrix(4,4,entry).applyfunc(S.expand)
def partial(a,i): return a.diff(coords[i])
dg = [partial(g,i) for i in idx]
# conn[i] has row k, column j equal to Gamma^k_ij.
conn = [(inv*mat(lambda l,j: dg[i][l,j]+dg[j][l,i]-dg[l][i,j])/2).applyfunc(S.expand)
        for i in idx]
trace = [c.trace() for c in conn]
ric = mat(lambda i,j: sum(partial(conn[i][k,j],k)+trace[k]*conn[i][k,j]
                          for k in idx)-partial(trace[i],j)-(conn[i]*conn[j]).trace())
r = S.expand((inv*ric).trace())
grad = S.Matrix([partial(r,i) for i in idx])
hess = mat(lambda i,j: partial(grad[j],i)-(grad.T*conn[i])[j])
sq = ric*inv*ric
h1 = 2*hess+g*(r**2/2-2*(inv*hess).trace())-2*r*ric
h3 = sq-2*r*ric/3+g*(r**2/4-(inv*sq).trace()/2)
X = (ric-g*r/2+alpha*h1/6+beta*h3).applyfunc(S.expand)
A,B,B1,B2 = [w.diff(x,j) for j in range(1,5)]
C,J = B-A**2,B+2*A**2
def check(*terms): assert all(S.expand(t)==0 for t in terms)
check(r+6*U*(B+A**2),h1[2,2]+6*A*r.diff(x)-18*U*(A**4-B**2),
      h3[2,2]-3*U*A**4,(U*X[2,2]).diff(x)+3*A*U*(X[2,2]-X[3,3]))
# Profile jets: only derivatives with at most two s indices can survive.
b,L,d = S.symbols('b L d')
sub = {alpha:-1,beta:d}
for j in range(4): sub[w.diff(s,1,x,j)] = b*w.diff(x,j+1)
for j in range(3): sub[w.diff(s,2,x,j)] = b**2*w.diff(x,j+2)+L*w.diff(x,j+1)
p,e = S.Matrix([b,0,1,0]),S.eye(4)[:,0]
Z = 1-(2*d-1)*r/3
P = -2*C*Z-(r.diff(x,2)-2*A*r.diff(x))/3+4*d*U*C*(C+J)
Q = -2*A*Z-r.diff(x)/3+4*d*U*A*J
Y = X.xreplace(sub)
check(*(Y-Y[3,3]*eta-P*p*p.T-Q*L*e*e.T),
      S.expand(h3[0,0]).xreplace(sub)+4*U*(C*A**2*b**2+A*B*L))
# Mirror in angle coordinates: z is held fixed under x differentiation.
z = S.Symbol('z')
wave = z*S.cos(x)-z**2*((6*d+17)/8+S.cos(2*x)/4)
def quad(t):
    val = t.subs({alpha:1,beta:-d,w:wave}).doit()
    return S.trigsimp(val.series(z,0,3).removeO().expand())
assert S.trigsimp(quad(U*X[2,2])+3*z**2)==0
assert S.trigsimp(quad(X[2,2]-X[3,3])-z**2*(9*S.cos(2*x)-3))==0
```

**Two-null axis, including the metric row.** In the same environment take the first listing only through the definition of `X`, changing `w = S.Function('w')(s,x)` to `w = S.Function('w')(s,u,x)`. Append the following instead. The four-jet at the origin uses arbitrary ordinary envelope derivatives through six. The checks compare **unfrozen** coefficients, before the substitutions $f^{(i)}=fD_J^ij_i$. The two symbolic branches use $\hat b=-2/(K_J+\hat a)$, the third the old fixed example. This is a reproduction procedure (expected silent success), not a reported run, an off-axis bound or an independent replay.

```python
K,Cu,Cx,t = S.symbols('K Cu Cx t')
f0,f1,f2,f3,f4,f5,f6 = jets = S.symbols('f0:7')
f = sum(v*s**i/S.factorial(i) for i,v in enumerate(jets))
for a,b,k,cU,cX in [(1,-2/(K+1),K,Cu,Cx),(-1,-2/(K-1),K,Cu,Cx),
                    (-1,-S.Rational(1,2),S.Integer(6),3000,1)]:
    h,kk = 1-a*x**2/2+x**4/24, x-a*x**3/6
    scale = -3-2*b*(k+a)
    c1,c2 = -a*k,2*b*(k+a)-a*k-2
    p,q = -cU*f**2,-cX*(f**2+f.diff(s)**2)
    phi = c1*f*f.diff(s,2)+(c2-c1)*f.diff(s)**2/2-scale*f**2/2
    v = f.diff(s)*(h-k*x*kk/2)-k*u*f*h/2
    zz = phi+(u**2*p+x**2*q)/2-a*q+4*p.diff(s,2)+2*a*u*p.diff(s)
    poly = S.Poly(t*v+t**2*zz,s,u,x)
    def jet(indices):
        if y in indices: return S.Integer(0)
        powers = tuple(indices.count(i) for i in (s,u,x))
        return poly.coeff_monomial(powers)*S.prod(S.factorial(n) for n in powers)
    subs = {alpha:a,beta:b,w:jet(())}
    subs.update({d:jet(d.variables) for d in X.atoms(S.Derivative)})
    def at0(e): return e.subs(t,0)
    Z = X.xreplace(subs)
    assert all(S.cancel(at0(e.diff(t)))==0 for e in Z)
    mss = 2*scale*(f2**2+f1**2+f0*f2)
    muu = (2*cU-5*k**2/2)*f0**2
    msu = (5*k+a*k**2)*f0*f2+(2*k+a*k**2-b*k*(k+2*a))*f1**2
    mxx = 2*cX*(f0**2+f1**2)+(4*k+2*a*k**2)*f0*f2+4*k*(k+a)*(b-a)*f1**2
    T = -2*cX*(f0**2+f1**2)+3*k*f0*f2+(-7*a+2*b+(4*a-2*b)*(k**2/2+(k+a)**2))*f1**2
    target = S.diag(mss,muu,mxx,0)
    target[0,1] = target[1,0] = msu
    assert all(S.cancel(at0(e.diff(t,2))/2-goal)==0 for e,goal in zip(Z,target+T*eta))
```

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
10. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), *Physical Review D* **41**, 3720 (1990).
11. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Physical Review D* **47**, 1339 (1993), arXiv:gr-qc/9211002.
12. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Physical Review D* **76**, 083513 (2007), arXiv:0708.0411.
13. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Classical and Quantum Gravity* **37**, 193001 (2020), arXiv:2003.01815.
14. J. Z. Simon, [Stability of flat space, semiclassical gravity, and higher derivatives](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), *Physical Review D* **43**, 3308 (1991).
15. J. Z. Simon, [No Starobinsky inflation from self-consistent semiclassical gravity](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), *Physical Review D* **45**, 1953 (1992).
16. Wedge, [Smallness + Cauchy time, remaining sectors](../anec/round2/smallrest.md), research note, §§0–3.4, 5–6, SHA-256 `02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c`. Hand arguments; the referenced scratch scripts are not an exported proof.
17. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803), arXiv:0806.0803, §1.1 and §2.
18. M. V. Fischetti, J. B. Hartle and B. L. Hu, [Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries](https://doi.org/10.1103/PhysRevD.20.1757), *Physical Review D* **20**, 1757 (1979). Equations unchecked.
19. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://doi.org/10.1103/PhysRevD.28.271), *Physical Review D* **28**, 271 (1983). Equations unchecked.
20. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe. II](https://doi.org/10.1103/PhysRevD.29.615), *Physical Review D* **29**, 615 (1984). Equations unchecked.
21. A. A. Starobinsky, [A new type of isotropic cosmological models without singularity](https://doi.org/10.1016/0370-2693(80)90670-X), *Physics Letters B* **91**, 99 (1980). Equations unchecked.
22. [Transverse continuation, shifted line integral and widening the graphs](../../logs/20261228T100002Z.md), research journal, 28 December 2026, 10:00 UTC, A02f–i. Analytical notes.
23. [One lens with both signs](../../logs/20261228T190002Z.md#one-lens-with-both-signs), research journal, 28 December 2026, 19:00 UTC, A02g.4–6. Analytical notes.
24. [Composed jets, full residual and continuation tests](../../logs/20261229T010002Z.md), research journal, 29 December 2026, 01:00 UTC, A02e.3–11 and small-curvature closeout. Analytical notes.
25. [Mirror chart](../anec/round2/mirror.md), §4, lines 64–75. Hand aperture convention.
26. [Independent checks of the metric direction and escaping geodesic](../../logs/20261229T020002Z.md#L167-L171), research journal, 29 December 2026, 02:00 UTC.
27. [Independent correctness calculation](small-curvature.review6.md), §6 and Appendix A, on revision 4 and separate analytical evidence.
28. [Independent physical-relevance calculation](small-curvature.review7.md), §§2–3, 6 and Appendix, on revision 4 and separate analytical evidence.
29. [A pure Euler test on a connected chart](../../logs/20261229T100002Z.md#a-pure-euler-test-on-a-connected-chart), research journal, 29 December 2026, 10:00 UTC, A16g–k including [recut tests](../../logs/20261229T100002Z.md#L234-L238). Analytical notes.
30. P. Martín-Moruno and M. Visser, [Classical and semi-classical energy conditions](https://arxiv.org/pdf/1702.05915), arXiv:1702.05915, §2.1.
31. J. Podolský and O. Prikryl, [On conformally flat and type N pure radiation metrics](https://arxiv.org/pdf/0812.4944), arXiv:0812.4944, §4.
32. [Width, tilted cut, equal-coefficient test and review closeout](../../logs/20261229T210002Z.md), research journal, 29 December 2026, 21:00 UTC, A02i.2–7, A02h.2, A02e.13–13c, A02g.8, A16i.2–3 and A16k.5–6. Analytical notes.
33. J. Podolský and M. Beláň, [Geodesic motion in the Kundt spacetimes and the character of envelope singularity](https://arxiv.org/pdf/gr-qc/0404068), arXiv:gr-qc/0404068, §2, p. 3.
34. [Complete tilted directions and bounded-error test](../../logs/20261230T060002Z.md#a-bounded-error-test-for-the-tilted-pulse), research journal, 30 December 2026, 06:00 UTC, A02i.8–8a and A02g.9–9a; see also [direction classification](non-frw-anec-counterexamples.review9.md#L19-L21).
35. [Independent tilt enclosure](../../logs/20261230T070002Z.md#independent-tilt-enclosure), research journal, 30 December 2026, 07:00 UTC, A02g.9b. Numerical and analytical comparison, not a formal receipt.
36. [Non-Friedmann Conformally Flat Counterexamples to Achronal Null Energy](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md), §§3.2, 6.2, exponential direction bound and absolute transport only.
37. [Complete directions, transported frames and the finite scalar zero](../../logs/20261230T120002Z.md), analytical notes A02i.9–10, A02h.3–4, A02g.11 and A02e.14; see also [physical comparison](small-curvature.review11.md), §§3–5.
38. [Exceptional two-null pulse](../../logs/20261230T130002Z.md#the-exceptional-two-null-pulse) and [changing the field list](../../logs/20261230T130002Z.md#changing-the-field-list-on-a-tilted-pulse), analytical notes A02e.14a–c and numerical calculation A02g.11a–12.
39. [Exceptional coefficient and discrete threshold cross-checks](../../logs/20261230T140002Z.md#L80-L88), A02e.14c and A02g.11a–12.
40. [Stationary crest of the two-null example](../../logs/20261230T210003Z.md#the-stationary-crest-of-the-two-null-example), analytical notes A02e.9a–c.
41. [Crest coefficient and radius comparison](../../logs/20261230T220002Z.md#L112), A02e.9a–c.
42. [Correctness calculation on revision 7](small-curvature.review12.md), §§3, 5–6 and Appendix. Causal scope, axis tuning, discriminant and historical coefficients.
43. [Physical-relevance calculation on revision 7](small-curvature.review13.md), §§3–6 and Appendix. Sharp-cut countertest and full historical tensor.
44. [Zeros, historical box and width](../../logs/20261231T030002Z.md), A02e.14d–16b, A02h.5, A02i.11–14. Analytical notes.
45. [Derivative order and leading width loss](../../logs/20261231T040002Z.md#how-much-width-buys-a-derivative-bound) and [two-null checks](../../logs/20261231T040002Z.md#other-incoming-checks), A02i.15–16 and A02e.14–16. The shadow necessity test is corrected in §7.4.
46. [Width and transport](../../logs/20261231T050002Z.md#width-and-transport), A02i.15–16. Use the outward minimum as in §7.4.
47. [Shifted floor and nonreal spectrum](../../logs/20261231T130002Z.md#what-a-shifted-floor-needs), A02g.13–13d. Local tests, not complete-line witnesses.
48. J. Wen, [Negative Averaged Null Energy on Self-Consistent Null Lines](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf), provisional text marked version 1.2.0, 31 December 2026, pp. 1–5. The link is not a standard arXiv identifier.
49. [Correctness calculation on revision 8](small-curvature.review14.md), §4 (common scalar zero) and §6 (mirror estimate R11v8M1).
50. [Mirror benchmark and wave resultant](../../logs/20261231T180003Z.md#two-new-calculations-from-the-correctness-review), A02c.3 and A02e.14j–k, lines 250–280.
51. [Scalar zeros at varying offsets](../../logs/20261231T200004Z.md#what-changes-at-a-field-zero), A02c.3 and A02e.14j–l, lines 74–92.
52. [Correctness assessment of revision 9](small-curvature.review15.md), §3 (exceptional offsets, poles and smooth countertest).
53. [Physical assessment of revision 9](small-curvature.review16.md), §§2–3 (incident derivatives, scalar obstruction and finite central wave).
54. [Mirror and offset checks](../../logs/20270101T110003Z.md#mirror-and-offset-checks), A02c.3b–c and A02e.14o–r; [finite band](../../logs/20270101T110003Z.md#a-finite-band-and-the-first-folds), A02e.14s.
55. [Independent finite-band calculation](../../logs/20270101T120003Z.md#what-happens-at-the-first-pulse-folds), A02e.14s, lines 99–109.
