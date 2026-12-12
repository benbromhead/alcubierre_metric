# Achronal null energy at arbitrarily small Ricci curvature in a conformal-anomaly model

**Abstract.** We construct smooth, globally hyperbolic, conformally flat four-dimensional metrics for which the Einstein tensor has strictly negative integral on a complete achronal null geodesic, yet subtracting a specified local anomaly tensor leaves a conserved source satisfying the pointwise null energy condition. For coefficients $a<0$ and $b>3|a|/4$, the bounds $|aR|\le c$ and $|b\lambda|\le c$ for every real Ricci eigenvalue hold everywhere, for any prescribed $c>0$. The construction combines a log-concave pulse with exponential transverse dependence and a domain bounded by two causal graphs. A global coordinate map makes the Cauchy property explicit. The metric is extendible and some other null rays are incomplete. The result concerns a local curvature model; it does not identify the source with a quantum expectation value.

## 1. The question

The averaged null energy condition (ANEC) tests the integral of the stress tensor contracted twice with the affine tangent of a complete null geodesic. Graham and Olum [1, Condition 1] proposed restricting the test to achronal geodesics in self-consistent semiclassical solutions. There are two logically distinct difficulties in constructing a negative example. One must obtain a negative average for the **total** source of the geometry, and one must realize that source in the proposed matter class.

For a conformal deformation of flat space, the first requirement is easy: along a flat null line on which the conformal exponent is nonconstant and compactly supported, the integrated null Ricci curvature of the new metric is a negative Dirichlet integral. The second requirement is restrictive even if the quantum contribution is replaced by a prescribed local tensor. Subtracting that tensor from the Einstein tensor must leave a source nonnegative on **every** null direction, not just in the average or on the chosen line.

We impose this second requirement exactly, without reducing the order of the field equation. The key is to cancel the linear terms in the classical null contraction and factor the remainder into two signed terms. The transverse dependence that makes this possible grows exponentially. A global Cauchy chart confines the growing mode where the pulse is active, without cutting off the distinguished null line.

## 2. Model and statement

Use $8\pi G_{\rm N}=1$, signature $(-+++)$ and

$$
R^i{}_{jkl}=\partial_k\Gamma^i_{jl}-\partial_l\Gamma^i_{jk}
 +\Gamma^i_{km}\Gamma^m_{jl}-\Gamma^i_{lm}\Gamma^m_{jk},
\qquad R_{jl}=R^i{}_{jil}.
$$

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

The chart is $\mathbb R^4$ with first coordinate $T$. We require a smooth Lorentzian metric with $g^{-1}(dT,dT)<0$ and a representation $g=\Omega^2\phi^*\eta$ for smooth $\Omega>0$, smooth $\phi:\mathbb R^4\to\mathbb R^4$ and the Minkowski metric $\eta$. The field and matter conditions are

$$
G[g]=S=S_{\rm cl}+T^Q[a,b;g],\qquad
S_{\rm cl}(n,n)\ge0\quad\text{whenever }g(n,n)=0.
$$

Both $S$ and $S_{\rm cl}$ must be smooth, symmetric and covariantly conserved. The field equation is a tensor equality everywhere. No further matter dynamics, equation of state or quantum state is specified. The subscript “cl” denotes exactly this class of classical remainders.

The **smallness test** at every point is

$$
 |a|\,|R|\le c,\qquad |b|\,|\lambda|\le c
 \quad\text{for every }\lambda\in\mathbb R\text{ such that }
 R_{ij}v^j=\lambda g_{ij}v^j\text{ for some }0\ne v\in\mathbb R^4.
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

Take $S=G[h]$ and $S_{\rm cl}=G[h]-T^Q[-1,d;h]$ for now. These tensors are smooth and symmetric. For conservation, the contracted Bianchi identity gives $\nabla^iR_{ij}=\nabla_jR/2$. In $\nabla^i H^{(1)}_{ij}$ the Hessian commutator contributes $2R_j{}^k\nabla_k R$, which cancels the remaining terms. For $H^{(3)}$ the divergence is

$$
 R^{ik}(\nabla_iR_{kj}-\nabla_jR_{ki})
 -\tfrac16 R_j{}^k\nabla_kR+\tfrac16R\nabla_jR.
$$

In four conformally flat dimensions, $\nabla_iR_{kj}-\nabla_jR_{ki}=(h_{kj}\nabla_iR-h_{ki}\nabla_jR)/6$, so this too vanishes. Indeed the vanishing Weyl tensor gives
$R_{ijkl}=h_{ik}P_{jl}-h_{il}P_{jk}-h_{jk}P_{il}+h_{jl}P_{ik}$ with $P=(\operatorname{Ric}-Rh/6)/2$; taking the first divergence and using $\nabla^iP_{ij}=\nabla_jR/6$ in the contracted differential Bianchi identity gives the stated relation.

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

On $|s|<1$ let $\ell=ds$, $p=dx+(\log f)'ds$, $L=(\log f)''$ and $D=F\,d/dF$. Then $p^2=1$, $p\cdot\ell=\ell^2=0$, and for any scalar function $U(F)$,

$$
 dU=(DU)p,\qquad \partial^2 U=(D^2U)p\otimes p+(DU)L\ell\otimes\ell.
$$

Introduce the functions

$$
 A=DW,\quad B=D^2W,\quad C=B-A^2,\quad J=B+2A^2,
 \qquad r=-6e^{-2W}(B+A^2).
$$

Thus $R=r(F)$ and $\operatorname{Ric}=-2(Cp\otimes p+AL\ell\otimes\ell)-J\eta$. Write $\zeta=p(n)$ and $n^s=\ell(n)$. Squaring the covector $-2C\zeta p-2AL n^s\ell-J\eta(n,\cdot)$ with $h^{-1}$ gives

$$
 4e^{-2W}\big[(C^2+JC)\zeta^2+JAL(n^s)^2\big].
$$

The $J^2$ term vanishes by nullity, the $L^2$ term by $\ell^2=0$. The Hessian contributes $(D^2r-2A Dr)\zeta^2+(Dr)L(n^s)^2$ before multiplication by $a/3$. Consequently, with $Z=1-(2d-1)r/3$, the normalized classical contraction is exactly

$$
\begin{aligned}
 S_{\rm cl}(n,n)&=P(F)\zeta^2+Q(F)L(n^s)^2,\\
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

The two terms of the exact contraction are therefore nonnegative for all null directions at once. No uniform bound on $(\log f)'$ or $L$ is needed. At $|s|\ge1$ the pulse and all its jets vanish, so $S_{\rm cl}=0$ there, including the two edges. The coefficient range is the one allowing both strict leading signs for this ansatz; no converse for other profiles or coefficients is asserted.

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

by $e^{1/v}\ge1/(24v^4)$; for $v\le0$ the derivatives vanish. For $\rho>0$ write $H=\Phi(r)$ with $r=2(\sigma+2)/\rho$, $j(r)=(r+\sqrt{r^2+1})/2$ and $\Phi=1/(1+j)$. Then $\Phi'\le0$ and $r^2|\Phi'|\le1$. For $r\ge0$ use $j\ge r$, $j'\le1$; for $r<0$ use

$$
 j'=\frac{1}{2\sqrt{r^2+1}(\sqrt{r^2+1}+|r|)},\qquad r^2 j'\le\tfrac14.
$$

Consequently

$$
 H_\sigma+2\rho H_\rho^2=\frac{2\Phi'}{\rho}(1+r^2\Phi')\le0.
$$

Since $H_\rho=-r\Phi'/\rho\ge0$ for $\sigma\ge-2$, and $\rho_s=0$ for $s<-2$, the chain rule yields $2(h_+)_s+(h_+)_x^2\le2H_\sigma+4\rho H_\rho^2\le0$. At $\rho=0$ both graph derivatives vanish. Reflection proves the other inequality.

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

## 5. Uniform estimates and choice of amplitude

Let $M=\max(1,\|f\|_\infty,\|f'\|_\infty,\|f''\|_\infty)$ and set

$$
 K=2M+64\gamma M^2,\qquad
 \varepsilon=\min\left\{1,\frac{F_0}{2},\frac1K,
                  \frac{c}{48K},\frac{c}{64Kd}\right\},\qquad
 \delta=\varepsilon K.
$$

This is positive and $\delta\le1$. On $V$, $0\le F\le2\varepsilon\le F_0$, so Section 3 gives the pointwise NEC. Each Cartesian partial of $F$ through order two has absolute value at most $2\varepsilon M$: inside the pulse use $e^x<2$ and $s=t+z$; outside it all jets vanish. The product rule for $F^2$ gives at most four products of such terms. In particular all first and second partials of $w$ are bounded by $\delta$.

The conformal Ricci formula now gives $|R_{ij}|\le2(\delta+\delta^2)+4\delta+8\delta^2\le16\delta$ in these Cartesian coordinates. Since $w\ge0$, the scalar formula gives $|R|\le6(4\delta+4\delta^2)\le48\delta$. If $R_{ij}v^j=\lambda h_{ij}v^j$ for a nonzero real vector, choose $i$ maximizing $|v^i|$. Then

$$
 |\lambda|e^{2w}|v^i|\le\sum_j |R_{ij}|\,|v^j|\le64\delta |v^i|,
$$

so $|\lambda|\le64\delta$. No eigenbasis is assumed. These scalar and spectral estimates are invariant under the coordinate change. After multiplying by $m$, they give $|a|\,|R[g]|\le48\delta\le c$ and $|b|\,|\lambda[g]|\le64d\delta\le c$. The final sources are $S=G[g]$ and $S_{\rm cl}=G[g]-T^Q[a,b;g]$, with all required properties by Sections 3 and 4.

## 6. The complete line and its average

Let $w_0(s)=w(s,0,0,0)$ in $(s,u,x,y)$ coordinates. On the axis $u=x=y=0$, define

$$
 \lambda(s)=\int_0^s e^{2w_0(r)}\,dr.
$$

This is a smooth increasing bijection of $\mathbb R$ onto itself: its derivative is at least one and equals one outside $[-1,1]$. For the inverse $s(\lambda)$, let $\Gamma$ be the inverse chart image of $(s(\lambda),0,0,0)$. Its image tangent in $V$ is $e^{-2w_0}\partial_s$, nonzero and null. The connection formula gives $\nabla_{\partial_s}\partial_s=2w_0'\partial_s$ there, canceled exactly by differentiating the affine speed. The constant metric factor $m$ does not change the connection. A future timelike curve has $\dot u>0$ almost everywhere, hence strictly increasing $u$, whereas $u=0$ everywhere on the axis. This proves achronality.

Only the Ricci term contributes to $G(k,k)$. On the axis $R_{ss}=-2(w_0''-(w_0')^2)$, so the affine integrand is smooth and compactly supported. Writing $\psi=e^{-w_0}$ yields

$$
\begin{aligned}
 \int_{\mathbb R} S(k,k)\,d\lambda
 &=-2\int_{\mathbb R}\big(w_0''-(w_0')^2\big)e^{-2w_0}\,ds\\
 &=2\int_{\mathbb R}\psi\psi''\,ds
 =-2\int_{\mathbb R}(\psi')^2\,ds<0.
\end{aligned}
$$

The boundary term vanishes because $\psi=1$ on both tails. Strictness follows from $w_0(0)>0$ and $w_0(1)=0$. This completes the proof.

## 7. Scope and relation to other results

**Extension and neighboring rays.** The inclusion into $(\mathbb R^4,m e^{2w}\eta)$ in Minkowski coordinates is a proper smooth isometric extension; the energy and smallness estimates were imposed only on $V$. At fixed $s,x,y$ in the base of the region, $\partial_u$ is an affine null direction since $w_u=0$, yet $u$ ranges over the bounded open interval $(h_-,h_+)$. These rays reach the boundary in finite affine time.

In fact the complete null lines in $V$ can be identified directly. Null geodesics are straight Minkowski null lines up to reparametrization, by the conformal connection formula. The affine speed conversion $d\lambda/d\lambda_\eta$ is proportional to $e^{2w}$, bounded above and below on $V$, so a complete one must contain the full Minkowski line. Bounded $u$ then forces constant $u$, and nullity forces constant $x,y$. At fixed $x$, $h_+\to0$ as $s\to+\infty$ and $h_-\to0$ as $s\to-\infty$, forcing $u=0$. Exactly $x<\log 2$ allows this for all $s$. Thus the complete lines do not fill an open tube. Global hyperbolicity here implies neither null completeness nor inextendibility.

**Curvature amplitude versus length scale.** The smallness test is not a long-wavelength approximation. For example, at a fixed interior point with $f>0$, let $e_x=m^{-1/2}e^{-w}\partial_x$ in the extended coordinates. As $\varepsilon\downarrow0$, $r=-6F+O(F^2)$ and $\partial_x=D$ on functions of $F$. Thus

$$
 \frac{m(\nabla^2 R[g])(e_x,e_x)}{R[g]}
 =e^{-2w}\frac{D^2r-A Dr}{r}\longrightarrow 1.
$$

Small amplitude does not suppress the relative second derivative on the scale $\sqrt{|a|}$. Flanagan and Wald [2] treated perturbative backreaction with reduction of order and a long-wavelength limit, obtaining a positivity result with suitable transverse smearing. We make neither reduction nor smearing.

**Comparison with field-theoretic ANEC.** Urban and Olum [3, Sections III and V] obtained anomalous ANEC violation for a conformally coupled field on a prescribed conformally flat background and explicitly distinguished it from self-consistency. Their subsequent discussion [4, equation (22)] separates a classical source and a quantum expectation value. The conformal null-curvature obstruction itself is also familiar; see Folkestad and Hernández-Cuenca [5] for the relation between null convergence, completeness and nonconstant conformal factors. The additional assertion here is the simultaneous realization of an exact pointwise NEC remainder, the specified arbitrarily small Ricci bounds, a Cauchy chart and a negative **total** affine average. It is conditional on the local tensor law, not on a construction of a Hadamard state or of classical fields realizing the remainder. In particular it does not settle the semiclassical conjecture of [1].

Kontou and Olum [6, Section II, Theorem 1] consider a free massless minimally coupled scalar in a tube with a Hadamard state, a causal isolation hypothesis, null convergence and bounds on Riemann components and specified transverse derivatives through order three in adapted coordinates. Those bounds are finite, not necessarily small. Their conclusion excludes uniform convergence to negative averages throughout the null congruence. Here the classical NEC is **not** geometric null convergence: the negative integral forces $R_{ij}k^ik^j<0$ somewhere on the very line in question. Nor is there an open tube of complete generators. The different field, geometric hypotheses and quantifiers preclude a contradiction.

## 8. Formal certificate

The chart theorem of Section 2 is the negated universal assertion `MasterConjecture.wgh_full` in the Lean 4 project `anec-wgh-full`. Its conclusion, with $a,b$ denoted by $\alpha,\beta$, is

```lean
¬ MC (T_anom α β) (fun g S => A_small α β c g S ∧ A_gh g S)
```

The local comparator records for the same statement and solution are **139** (plain) and **140** (paranoid), both accepted with exit code zero. The recorded SHA-256 digests are:

- `Challenge.lean`: `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242`
- `src/Main.lean`: `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907`

The declaration audit lists `propext`, `Classical.choice` and `Quot.sound`. These identifiers describe local records, not a public archive. The certification covers the model theorem, not the additional geometric observations in Section 7 or any quantum-field interpretation.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/abs/0705.3193), arXiv:0705.3193 (2007).
2. É. É. Flanagan and R. M. Wald, [Does backreaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/abs/gr-qc/9602052), arXiv:gr-qc/9602052 (1996).
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/abs/0910.5925), arXiv:0910.5925 (2009).
4. D. Urban and K. D. Olum, [Spacetime averaged null energy condition](https://arxiv.org/abs/1002.4689), arXiv:1002.4689 (2010).
5. Å. Folkestad and S. Hernández-Cuenca, [Conformal rigidity from focusing](https://arxiv.org/abs/2106.09037), arXiv:2106.09037 (2021).
6. E.-A. Kontou and K. D. Olum, [Proof of the averaged null energy condition in a classical curved spacetime using a null-projected quantum inequality](https://arxiv.org/abs/1507.00297), arXiv:1507.00297 (2015).
