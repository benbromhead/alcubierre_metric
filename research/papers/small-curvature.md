# Achronal null energy at arbitrarily small Ricci curvature in a conformal-anomaly model

## Abstract

For every $a<0$, $b>3|a|/4$ and $c>0$ we construct a globally hyperbolic conformal metric in four dimensions with $|aR|,|b\lambda_{\rm Ric}|\le c$ for every real Ricci eigenvalue, yet a strictly negative **total** affine null average on a complete achronal line. Subtracting the prescribed local term $T^Q=-(a/6)H^{(1)}-bH^{(3)}$ from the Einstein tensor leaves a conserved residual obeying the null, weak and dominant, but not strong, energy condition. We give a classical scalar and null dust representation of that residual. For our fixed pulse and domain at $c=0.01$, the sharp amplitudes for $b/|a|=1,31/9$ are approximately $0.002265,0.001314$, respectively. The infima of $1-aR/3$ are about $0.99667,0.99806$; numerical axis integrals in the stated affine normalization are $-4.20\times10^{-6},-1.415\times10^{-6}$.

The Cauchy chart covers a pinched proper open subset of Minkowski coordinates. A two-parameter family of complete lines fills a three-dimensional null sheet, not an open tube. Other null geodesics are incomplete; the natural full extension violates residual null positivity. At every positive amplitude the relative scalar derivatives $|a|\,|g^{-1}(dR,dR)|/R^2$ and $|a|\,|\Box_g R|/|R|$ approach one along a transverse tail. Thus this is a small-amplitude result for an exact local law, not a slowly varying solution, a quantum-state construction or a refutation of semiclassical achronal ANEC.

## 1. The question

The averaged null energy condition (ANEC) tests the integral of the stress tensor contracted twice with the affine tangent of a complete null geodesic. Graham and Olum [1, Condition 1] proposed restricting the test to achronal geodesics in self-consistent semiclassical solutions. There are two logically distinct difficulties in constructing a negative example. One must obtain a negative average for the **total** source of the geometry, and one must realize that source in the proposed matter class.

For a conformal deformation of flat space, the first requirement is easy: along a flat null line on which the conformal exponent is nonconstant and compactly supported, the integrated null Ricci curvature of the new metric is a negative Dirichlet integral. The second requirement is restrictive even if the quantum contribution is replaced by a prescribed local tensor. Subtracting that tensor from the Einstein tensor must leave a source nonnegative on **every** null direction, not just in the average or on the chosen line.

We impose this second requirement exactly, without reducing the order of the field equation. The key is to cancel the linear terms in the residual null contraction and factor the remainder into two signed terms. The transverse dependence that makes this possible grows exponentially. A global Cauchy chart confines the growing mode where the pulse is active, without cutting off the distinguished null line.

This is a non-Friedmann companion to the [non-FRW comparison](non-frw-anec-counterexamples.md), not another cell in the [homogeneous classification](frw-anec-classification.md). The transverse profile, all-direction sign test and causal cut are the extra steps: the construction drops spatial homogeneity, not the amplitude bound or the Cauchy clock. No stationary-wall or propulsion claim is involved.

## 2. Model, dictionary, and statement

Use $8\pi G_{\rm N}=1$, signature $(-+++)$ and

$$
R^i{}_{jkl}=\partial_k\Gamma^i_{jl}-\partial_l\Gamma^i_{jk}
 +\Gamma^i_{km}\Gamma^m_{jl}-\Gamma^i_{lm}\Gamma^m_{jk},
\qquad R_{jl}=R^i{}_{jil}.
$$

To avoid symbol collisions across sections, we summarize the notation below:

| Symbol | Meaning |
| --- | --- |
| $g,g_1,h,\eta$ | physical chart metric $m g_1$, pullback $\phi^*h$, normalized ambient metric $e^{2w}\eta$, Minkowski metric |
| $a,b,m,d$ | coefficients of dimension length squared, $m=\lvert a\rvert$, $d=b/m$ when $m>0$ |
| $c,\kappa$ | amplitude tolerance and separate relative derivative cutoff |
| $T^Q,S,S_{\rm res}$ | local anomaly tensor, total stress $G$, and conserved residual tensor $G-T^Q$ |
| $\lambda_{\rm Ric},\lambda$ | real generalized Ricci eigenvalue and affine parameter along $\Gamma$ |
| $s,u,x,y;\ \ell,p,L$ | null and transverse coordinates; $ds$, $dx+(\log f)'ds$, $(\log f)''$ |
| $f,F,W,U,D$ | envelope, pulse variable, exponent profile, $e^{-2W}$, $F\,d/dF$ |
| $A,B,C,J,N$ | $DW,D^2W,B-A^2,B+2A^2,B+A^2$ |
| $r(F),\tilde r$ | normalized scalar curvature $mR[g]$ before pullback and graph ratio variable (§4) |
| $P_{\rm Sch},P,Q,H_\eta$ | Schouten tensor and the three residual coefficients of $p\otimes p,L\ell\otimes\ell,\eta$ |
| $V,\phi,\Delta$ | pinched open Minkowski region, chart map $\mathbb R^4\to V$, coordinate width $h_+-h_-$ |
| $\varphi,\mathcal V$ | reconstructed scalar and its potential, not the chart map or its image |
| $\mathcal F,Z$ | $R^2$-sector derivative $1-aR/3$ and Ricci multiplier $1-(a+2b)R/3$ |
| $\varepsilon,F_*,\mathcal I$ | amplitude, first active constraint in §7.1, §6 axis integral |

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

Restore $c_{\rm light}=1$, $\ell_{\rm P}^2=\hbar G_{\rm N}$. Our stresses are $8\pi G_{\rm N}$ times physical stresses, so an orthonormal component has dimension length$^{-2}$. Urban and Olum [3, §III (28)–(35)] have the same conformal Ricci sign, $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$. With vanishing initial Minkowski stress the local coefficients here are $8\pi\ell_{\rm P}^2(\gamma_{\rm UO},-2\beta_{\rm UO})$; their real scalar has $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Thus **both** $a=b=\ell_{\rm P}^2/(360\pi)>0$, outside our theorem. Dropping the affine second derivative in their integrated (33) is not legitimate for our pointwise test.

Hawking, Hertog and Reall [9, (2.2) and n. 2, (2.3)–(2.10)] use positive sphere curvature. Match their $\nabla^2R$ coefficient to $a/(8\pi\ell_{\rm P}^2)$ before finite shifts and their positive Euler coefficient (multiplying **minus** the Euler density) to $b/(16\pi\ell_{\rm P}^2)$. With $N_s$ real conformal scalars, $N_D$ massless Dirac fermions (two Majorana per Dirac), and $N_v$ Maxwell vectors, this **trace** dictionary gives

$$
a=\frac{\ell_{\rm P}^2}{360\pi}(N_s+6N_D+\nu N_v)+\Delta a,\qquad
b=\frac{\ell_{\rm P}^2}{360\pi}(N_s+11N_D+62N_v),
$$

with $\nu=-18$ for point splitting or zeta regularization and $+12$ for dimensional regularization **as reported there**. Define our shift on the source side: adding $+\hbar\chi H^{(1)}$ to physical stress gives $\Delta T^Q=-\Delta a\,H^{(1)}/6$ and $\Delta a=-48\pi\ell_{\rm P}^2\chi$. Compare the explicit $B_{ab}=H^{(1)}$ freedom in [2, (2.8)–(2.9)] and the $+12\alpha$ trace shift in the action convention of [8, (12)–(15)]. At fixed net coupling a scheme change must be compensated: switching $-18$ to $+12$ requires lowering $\Delta a$ by $30N_v\ell_{\rm P}^2/(360\pi)$ or an equivalent gravitational adjustment. An uncompensated change alters the law and the residual under test.

For pure scalars choose $\Delta a=-2b$: $d=1$, $\sqrt m/\ell_{\rm P}=\sqrt{N_s/(360\pi)}\simeq0.02974\sqrt{N_s}$, first at least one for $N_s=1131$. For pure vectors at $-18$ with zero shift, $d=31/9$, $\sqrt m/\ell_{\rm P}=\sqrt{N_v/(20\pi)}\simeq0.12616\sqrt{N_v}$, first at least one for $N_v=63$; the unshifted $+12$ prescription misses the sign. These counts set the transverse length, not a validity cutoff. A trace does not determine a traceless state contribution. No Hadamard-state construction or control of omitted corrections follows.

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

Fix the §4 graphs, §3 midpoint $\gamma$, §6 axis and clock. The coordinate $s$ and this affine parameter are dimensionless; replacing $\lambda$ by $\sqrt m\,\lambda$ divides $\mathcal I$ by $\sqrt m$. In general $\lambda\mapsto \chi_{\rm aff}\lambda$ for $\chi_{\rm aff}>0$ divides it by $\chi_{\rm aff}$, so without normalization there is no finite lower optimum. We optimize **only over $\varepsilon$**.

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
respectively, taking the supremum over all real eigenvalues too. A single shifted scalar at this optimum is not a sub-Planckian example. The multiplier $\mathcal F$ belongs to the $R^2$ sector only, not a measurement of the full theory's gravitational coupling.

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

**Global tests.** In an orthonormal frame with spatial axis along the scalar gradient the scalar density is $-UH_\eta/m$ and the pressures are $U(H_\eta+P,H_\eta,H_\eta)/m$. Their absolute values are dominated by the density. Adding positive null dust preserves the dominant energy condition (DEC), hence also the weak (WEC) and null (NEC) conditions. For the strong condition (SEC), take unit timelike vectors orthogonal to $p$ boosted toward $\partial_u$ so $ds(v)\to0$. The residual trace-reversed contraction is then $-\mathcal V+QL\,ds(v)^2$, negative for sufficiently large boost in the interior. Dust alone has zero trace and obeys SEC too. By §6 there is a point with $T^Q_{kk}\le G_{kk}<0$, a comparison of contractions, not tensor norms. Each of WEC, DEC and SEC implies NEC by continuity or implication.

| Tensor on $V$ | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Total $G$ | fails | fails | fails | fails |
| Local term $T^Q$ | fails | fails | fails | fails |
| Residual $G-T^Q$ | holds | holds | holds | fails |
| Reconstructed scalar | holds | holds | holds | fails |
| Null dust | holds | holds | holds | holds |
| Independently specified quantum state | unknown | unknown | unknown | unknown |

This analytical DEC result already includes WEC. A [different throat construction](cauchy-chart-counterexamples.md) with a formal WEC hypothesis is not needed to infer it here.

### 7.3. Domain, achronality and the natural extension

The inclusion of $(V,mh)$ into $(\mathbb R^4,mh)$ is a smooth isometric embedding **onto a proper open subset**, not a proper map: at $s=x=y=0$ the ambient compact segment $0\le u\le h_+(0,0)$ has noncompact preimage. The coordinate $u$-width, not a proper length, is $\Delta(0,0)=2H(0,e^{-2}/6)\simeq0.0112146$ and $\Delta(0,x)\to0$ as $x\uparrow\log 2$. At any fixed base point $(s,x,y)$ with positive width, $\partial_u$ is affine since $w_u=0$, yet its parameter interval is bounded. The global chart is not null complete.

By the conformal connection formula the unparametrized null geodesics are straight. The affine conversion factor is proportional to $e^{2w}$, bounded above and below on $V$. A two-sided complete geodesic must therefore contain an entire flat line. Bounded $u$ forces constant $u$ and then nullity forces constant $x,y$. At fixed $x$, $h_+\to0$ as $s\to+\infty$ and $h_-\to0$ as $s\to-\infty$, forcing $u=0$. Exactly $x<\log2$ survives for all $s$. These lines are indexed by **two** coordinates $(x,y)$; their union is the **three-dimensional** sheet $u=0,\ x<\log2$ with free $(s,x,y)$. They are achronal even in the full extension by strict timelike increase of $u$; each has the §6 negative integral with $\varepsilon$ replaced by $\varepsilon e^x$. They do not fill an open tube.

The full ambient metric has Minkowski causal structure and is globally hyperbolic, and $e^{2w}\ge1$ gives infinite affine length on both ends of each null line. It is timelike complete too. Normalize $h(\dot c,\dot c)=-1$ in proper time for $h$. The constants $p_u=e^{2w}\dot s\ne0$ and $e^{2w}\dot y$ follow from translation symmetry. The equation $d(e^{2w}\dot x)/d\tau=-A$ gives $d^2x/ds^2=-e^{2w}A/p_u^2\le0$. On a finite proper-time interval $s$ stays bounded, so the tangent-line upper bound on $x$ bounds $w,A$. Thus $e^{2w}\dot x$ stays bounded and $|\dot s|$ stays away from zero. Normalization bounds $\dot u$; positions and velocities stay in a compact set and the geodesic continues. A constant factor $m$ changes none of these completeness claims.

In particular the **ambient** metric has no proper connected smooth isometric extension of the same dimension. By uniqueness, any timelike geodesic segment starting in its image must stay there. Reachability by short timelike geodesic segments with either orientation has open equivalence classes: in a convex normal neighborhood use a point just to the future of two sufficiently close points. Connectedness gives one class. Conversely, every proper open restriction of this full formula is extendible, including the lens.

**Where positivity fails.** At $s=0$ increasing $x$ passes through $C=0$ since $C>0$ near zero and $C<0$ for large $F$. This is beyond the cut for our witnesses (otherwise the next strict violation would contradict positivity, also by continuity at the cut). Here $B=A^2$, $F=2A-A^2$, $1<A<2$ since $A>F>0$, and $DB=3A^2-2A$, $D^2B=7A^2-6A$. The $d$ term in §7.1 vanishes, giving
$$
 P=2UA(2A^3-12A^2+15A-6)<0;
$$
the cubic decreases from $-1$ on $[1,2]$. For $n_\omega=\omega\partial_s+(2\omega)^{-1}\partial_u+\partial_x$ with $\omega>0$, nullity and $L(0)=-2$ give $S_{\rm res}(n_\omega,n_\omega)=P-2Q\omega^2<0$ for small $\omega$. Thus all three tensors $G,T^Q,S_{\rm res}$ fail all four global tests in the full extension; the first two already fail in $V$. The §7.1 amplitude bounds also fail immediately above $F_*$ at the optimized amplitudes. The graphs are sufficient cuts, not asserted sign-transition surfaces. No inextendible witness can come from retaining this formula on an open subset of this ambient spacetime. Other continuations or different inextendible witnesses are not ruled out.

### 7.4. Joint amplitude and variation test

As a separate diagnostic require §2 **and**, everywhere,
$$
 m|g^{-1}(dR,dR)|\le\kappa^2 R^2,\qquad
 m|\Box_gR|\le\kappa^2 |R|,\qquad 0<\kappa<1 .
$$
For example $\kappa=0.1$ tests a ten-scale separation. At a zero of $R$ both left sides must vanish; do not divide there. These invariant tests can miss null jets. In the conformal Cartesian orthonormal frame one can additionally impose $\sqrt m\,|e_x R|\le\kappa|R|$ and $m|(\nabla^2 R)(e_x,e_x)|\le\kappa^2|R|$, $e_x=m^{-1/2}e^{-w}\partial_x$. On $R\ne0$ the two signed invariant ratios are
$$
 \frac{m\,g^{-1}(dR,dR)}{R^2}=U(Dr/r)^2,\qquad
 \frac{m\,\Box_g R}{R}=U(D^2r+2A Dr)/r.
$$
The corresponding frame ratios are $\sqrt U\,Dr/r$ and $U(D^2r-A Dr)/r$. **All four tend to one** at $s=u=0,\ x\to-\infty$ for every fixed $\varepsilon>0$, since $r=-6F+O(F^2)$. The flat exterior passes at zero, but no positive amplitude passes the joint relative test. Absolute fixed-order frame derivatives in coefficient units can instead be made uniformly small: all fixed jets of $f$ are bounded and $e^x<2$ where they contribute.

The trace equation reads
$$
 (\Box_g-1/m)R=(\operatorname{tr}_g S_{\rm res}-bE_4/2)/m.
$$
At fixed points $S_{\rm res}=O(\varepsilon^2)$, but $a\Box_gR$ cancels the linear curvature since $\Box_\eta F=F$. This is a **geometric** positive-mass-squared $1/m$ homogeneous mode with spatial exponential dependence, not a quantized massive field. For $e^{\nu_x x}$ instead, $\nu_x>0$, the linearized residual at $s=0$ on $n_\omega$ becomes $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)F$. For $\nu_x<1$ choose $\omega<\nu_x/\sqrt2$, for $\nu_x>1$ choose $\omega>\nu_x/\sqrt2$: a negative leading sign on the small-$F$ tail excludes both fixed stretches. This does not settle the joint criterion for other metrics.

Moving $H^{(1)}$ left gives the metric Lagrangian function $\mathfrak f(R)=R-aR^2/6$, with derivative $\mathcal F$, but leaves $S_{\rm res}-bH^{(3)}$ on the right. Compare [12, (3), (5)–(10)]: their opposite-signature perfect fluid and positive-$\mathfrak f'$ FLRW effective focusing inequalities are not conditions on our residual alone. Order reduction about sourceless linear general relativity substitutes zero lower-order Ricci curvature in the higher derivatives and loses this mode. Expansion in pulse amplitude is not perturbation in the higher-derivative coupling. Simon [10, p. 3730, §§V–VI] distinguishes quantum origin from the additional constraint that corrections be perturbative; [14, (26)–(29), p. 3314] eliminates the extra modes at retained order around flat vacuum, not on arbitrary backgrounds. In the closed vacuum calculation [15, (33)–(38), p. 1958] the perturbative branch shifts an existing cosmological constant, not a new inflationary branch at zero constant. Parker and Simon [11, §3.1 (3.6)–(3.11)] substitute lower-order radiation equations through first order in $\hbar$ (dividing by $\dot a$ away from turns in their notation). None of these reductions constructs our exact pulse.

### 7.5. Which coefficient restrictions belong to the profile?

For an analytic exponential profile $W=F+\gamma F^2+\tau_3 F^3+\cdots$ with $a<0$, the necessary signs in §3.3 require $1/4\le\gamma\le d/3$. At $d=3/4$, $\gamma=1/4$, use $A=F+F^2/2+3\tau_3F^3+\cdots$, $B=F+F^2+9\tau_3F^3+\cdots$ in §7.1. The cubic coefficients are $144\tau_3-30$ for $P$ and $48\tau_3-11/2$ for $Q$. They require $\tau_3\ge5/24$ and $\tau_3\le11/96$, respectively, an impossibility. For $a\ge0$ the linear factor $1+a\nu_{\rm phys}^2$ cannot vanish for a real positive transverse exponential rate in physical units. **Neither is a general sign theorem.**

| Coefficients | Evidence for the §2 amplitude and Cauchy tests together |
|---|---|
| $a<0,\ b>3\lvert a\rvert/4$ | This theorem; analytical DEC and coupling floors above |
| $a>0,\ b<-3a/2$ | Separate mirror declaration (§8); NEC, not a certified DEC or derivative bound |
| Remaining $a\ne0,\ b>0$ | Off-crest hand construction [16, §§1–2, 5]; not a declaration here |
| Remaining $a\ne0,\ b<0$ | Second-null-coordinate hand construction [16, §§3.1–3.4]; includes $a>0,\ b=-3a/2$ |
| $b=0,\ c<3$ | Nonnegative integral by the line argument below |
| $a=0,\ b\ne0$ | Not covered by these normalizations |

For the mirror case set $d_{\rm mir}=-b/a>3/2$ and $\sigma_{\rm mir}=(2d_{\rm mir}-3)/(6400d_{\rm mir})$. Its profile is $\varepsilon f\cos(\sigma_{\rm mir}x)-(\varepsilon f)^2[(6d_{\rm mir}+17)/8+\cos(2\sigma_{\rm mir}x)/4]$ with metric scale $a\sigma_{\rm mir}^2$ on a two-sided lens, not a stretch of the exponential. Negative $b$ is not supplied by the positive species counts in §2. For this separate witness the negative total average and residual NEC again force failure of all four global tests for $G,T^Q$; residual WEC, DEC and SEC are not inferred.

Here is the distinction behind the later proposals [16]. Normalize $\hat a=a/m=\pm1,\ \hat b=b/m$. With first-order exponent $w_1=f(s)h_1(x)$, $h_1''=-h_1/\hat a$, $h_1(0)=1$, the reported integrated second-order residual on the axis has coefficient
$-6+4\hat b(h_1'(0)^2-1/\hat a)$ multiplying $\int(f')^2ds$. At positive $\hat b$ an off-crest $\cosh x+\lambda_0\sinh x$ or $\cos x+\lambda_0\sin x$, respectively for negative or positive $\hat a$, makes this positive for $\lambda_0^2>3/(2\hat b)+1/\hat a$. This includes the exponential threshold with a **different** profile. The note tunes a quadratic correction to obtain strict transverse and longitudinal signs, and bounds the hyperbolic jets on the thin lens, not globally. For the other negative sectors it uses a mode linear in $u$ and a separate second-order correction. Its repaired domain step uses the isometry $(s,u)\mapsto(\delta_b s,u/\delta_b)$ with fixed envelope before choosing amplitude; shrinking support alone does not preserve derivative estimates. A positive integrated budget or a sampled box is not a proof of all-direction NEC. We do not certify the notes' uniform remainder estimates or promote these hand cases to a full-plane theorem. Neither construction supplies all-ray completeness or joint slow variation.

For $b=0$ one can argue without a profile. Along the affine line write primes for affine derivatives. Then $S_{{\rm res},kk}=\mathcal F G_{kk}-\mathcal F''$ and $\mathcal F\ge1-c/3>0$. With any compactly supported smooth real cutoff $\chi_0$,
$$
 \int\chi_0^2 G_{kk}\,d\lambda
 \ge\int\left[(\chi_0(\log\mathcal F)'-\chi_0')^2-(\chi_0')^2\right]d\lambda .
$$
This follows by integration by parts. Dilate a cutoff equal to one near zero to arbitrarily large width; its derivative cost tends to zero and integrability gives the nonnegative total by dominated convergence. There is no division at a zero of the multiplier.

### 7.6. Field-theoretic comparisons

Urban and Olum [3, §III (37)–(39), §V] obtain violation on a prescribed background. Even their Gaussian does not by itself solve our residual problem. In their null coordinates the linear residual for exponent $\varepsilon\omega$ on a flat null vector is $-2\varepsilon\partial_n^2(1+a\Box_\eta)\omega$. For $\omega=(a_0+b_0x^2/r_0^2)e^{-(u^2+v^2+x^2+y^2)/r_0^2}$, restrict to $u=y=0$ after differentiation by $\Box_\eta$. The result of $(1+a\Box_\eta)$ is the Gaussian times a polynomial in $x/r_0$ with quartic coefficient $4ab_0/r_0^2$. If $ab_0\ne0$, fix $x$ where this is nonzero. The second $v$ derivative has opposite signs at $v=0,r_0$, defeating residual NEC for sufficiently small nonzero amplitude. The state plus classical source requirement of [4, (22) and following paragraph] is distinct from merely specifying this local tensor. Compare [1, Condition 1] and the absolute-convergence convention in [13, (83) and following paragraph]. Brown–Cassidy [7] is historical background only; its full text was unavailable for equation-level checking.

The null transformation in [5, (2.3), (3.1)] agrees with §6. Their Theorem 1 requires a geodesically complete zero-null-curvature background and bounded Weyl exponent; our cut background is incomplete and the uncut exponent unbounded. In any event the condition there is geometric null convergence, not residual NEC. Kontou and Olum [6, §II.A–C (3)–(5), Theorem 1] require null convergence, a causally isolated tube, finite (not necessarily small) adapted curvature and transverse derivative bounds through order three, and a free massless minimally coupled field there in a Hadamard state. They exclude uniform convergence to negative averages throughout that congruence. Here null convergence fails on the axis itself and no open tube of complete generators exists. Flanagan and Wald [2, §I.C (1.10)–(1.12) and Table I] use reduced-order perturbations, long wavelengths, transverse averaging and restrictions on incoming data, not our exact, unsmeared line test.

The closed de Sitter continuation in [9, (2.27)–(2.28)] is from a four-sphere equator, not a pinched domain. We could not check the original cosmological equations of [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) or [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) in full text. No historical priority inference rests on abstracts or later descriptions.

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

Neither root certifies the sharp benchmarks, field reconstruction, stronger energy tests, extension and width claims, variation diagnostics, profile boundary, later hand cases or quantum interpretation. Earlier agent reviews of different bytes do not approve this revision. Independent replay, separate correctness and physical assessments of this exact revision, and human specialist review in quantum field theory on curved spacetime remain distinct requirements.

### 8.1. Reproducing the tensor reduction

The following standalone Python 3/SymPy calculation uses the coordinate metric, not the null-contraction formula, to compute the connection, Ricci tensor, scalar Hessian and both full correction tensors in normalized units. It checks the residual including the metric part via its divergence identity. The symbolic jets use $q_1=(\log f)'$, $\partial_s q_1=L$; the scalar is independent of both before it is differentiated again. No pulse-edge or global claim is checked by this algebra.

```python
import sympy as sp
U,A,B,B1,B2,q1,L,d = sp.symbols("U A B B1 B2 q1 L d", nonzero=True)
I = range(4)
eta = sp.Matrix([[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])
g, inv = eta/U, U*eta
p, ell = sp.Matrix([q1,0,1,0]), sp.Matrix([1,0,0,0])
def D(t):
    return (-2*A*U*t.diff(U) + B*t.diff(A) + B1*t.diff(B) + B2*t.diff(B1))
def pd(i,t):
    return p[i]*D(t) + ell[i]*L*t.diff(q1)
def mat(fn):
    return sp.Matrix(4,4,fn).applyfunc(sp.expand)
Gm = [mat(lambda i,j: sum(inv[k,l]*(pd(i,g[l,j])+pd(j,g[l,i])
      -pd(l,g[i,j])) for l in I)/2) for k in I]
Ric = mat(lambda i,j: sum(pd(k,Gm[k][i,j])-pd(j,Gm[k][i,k])
      +sum(Gm[k][k,l]*Gm[l][i,j]-Gm[k][j,l]*Gm[l][i,k]
           for l in I) for k in I))
def tr(M):
    return sp.expand((inv*M).trace())
def zero(M):
    assert all(sp.expand(t)==0 for t in M)
r = tr(Ric)
C,J,N = B-A**2, B+2*A**2, B+A**2
zero(Ric+J*eta+2*C*p*p.T+2*A*L*ell*ell.T)
assert sp.expand(r+6*U*N)==0
Hess = mat(lambda i,j: pd(i,pd(j,r))-sum(Gm[k][i,j]*pd(k,r) for k in I))
H1 = 2*Hess-2*g*tr(Hess)+g*r**2/2-2*r*Ric
RR = Ric*inv*Ric
H3 = RR-2*r*Ric/3-g*tr(RR)/2+g*r**2/4
X = (Ric-r*g/2-H1/6+d*H3).applyfunc(sp.expand)
P = 2*U*(D(D(N))-6*A*D(N)+6*A**2*N-2*d*C*A**2)-2*C
Q = 2*U*(B1-2*(d-1)*A*B)-2*A
Y = X[3,3]
zero(X-Y*eta-P*p*p.T-Q*L*ell*ell.T)
flux = sp.expand(U*(Y+P))
assert not flux.has(B2)
assert sp.expand(D(flux)+3*U*A*P)==0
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
