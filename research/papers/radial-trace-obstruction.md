# A signed angular obstruction for stationary radial Alcubierre profiles

## Abstract

Consider a four-dimensional constant-velocity Alcubierre metric with unit lapse, flat slices and a stationary comoving radial shift $b$ along one axis. The shift starts at zero and tends to a nonzero constant. Four derivatives in squared radius $s$ exist; only the first three must tend to zero. For $R+cC^2+eE_4+h\Box R$ plus arbitrary terms affine in $\cos^2\theta$, a three-angle difference isolates a square and a derivative with zero endpoint flux. The quadratic coefficient in $\cos^2\theta$ has the strict sign of $c$ on **some** sphere for every constant $c\ne0$ and arbitrary constants $e,h$. This excludes the prescribed exact conformal trace equation even at weak curvature.

For one real conformal scalar, $c/\ell_P^2=1/(240\pi)$ and net $h=0$, take $b=\sigma/(1+\sigma)$ with $\sigma=s/\ell^2$ and $\ell=10^6\ell_P$. At $\sigma=1$ the difference is $5.53\times10^{-29}\ell_P^{-2}$ while the global Planck-normalized curvature and first two relative derivative measures are all below $0.002$. With constant extra trace, the larger absolute residual at equator and pole is at least half their gap, about $3.125\times10^{-13}\ell_P^{-2}$. Optimizing both the constant and net $h$ leaves a maximum angular error of about $1.435\times10^{-14}\ell_P^{-2}$ on this sphere; that optimum fails even a one-percent amplitude test. Under one-percent limits on all three measures at the Planck and coefficient scales, the global absolute error exceeds $0.61583/\ell^2$ for any one constant, or $0.92913354/\ell^2$ if the residual must vanish at infinity.

A literal $\gamma R^2$ addition can destroy the sign but not the exclusion. We bound the error on compact $C^4$ transitions. Separately, on the full $\mathbb R^4$ spacetime all geodesics are complete exactly when $|b|<1$ at every finite radius. Neither general sources nor effective-theory truncation errors are ruled out. The archived Lean result concerns reduced formulas without $\gamma R^2$; the tensor derivation, extensions and physical application are separate.

## 1. Statement

Use signature $(-+++)$ and light speed one. The geometric calculation uses no gravitational coupling; we restore it explicitly when comparing stresses.

$$
g=-dt^2+(dx-b(s)\,dt)^2+dy^2+dz^2,\qquad
s=x^2+y^2+z^2,\quad u=x^2,\quad w=s-u.
$$

Here **stationary** means independent of comoving time; we do not require $\partial_t$ to be everywhere timelike. Specializing Alcubierre [1, (6)–(8)] to constant velocity $v$, the laboratory form $dX-vf\,dt$ gives $x=X-vt$, $b(s)=v(f(\sqrt{s})-1)$. We allow general profiles, not just [1]'s shape.

| Symbol | Meaning |
|---|---|
| $s,u,w$ | Squared radial, axial and transverse distances; primes on wall data differentiate in $s$ |
| $\theta,z_*$ | Polar angle from the travel axis and $z_*=u/s=\cos^2\theta$ for $s>0$ |
| $b,L;\ p,q,j,k$ | Dimensionless shift and tail; successive derivatives of dimensions length to powers $-2,-4,-6,-8$ |
| $P,T,F,U,A$ | $p^2,bq,bp+2(T+P)u$ and the constant and linear coefficients of $R$ in $u$ |
| $I,J,C^2,E_4,B$ | Riemann, Ricci and Weyl contractions, Euler scalar and $\Box R$; all of dimension length$^{-4}$ |
| $D,D_\gamma;\ c,e,h,\gamma$ | Scalar residuals of dimension length$^{-2}$; coefficients of $C^2,E_4,B,R^2$ of dimension length$^2$ |
| $m,n$ | Affine additions $m+nu$, with dimensions length$^{-2}$ and length$^{-4}$ |
| $G_{ab},G_{\rm N},\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_{\rm N}$ and $\sqrt{\hbar G_{\rm N}}$ |
| $\ell,\sigma$ | Profile length and dimensionless squared radius $s/\ell^2$; unscaled examples use unit length |
| $\mathcal F,r_\gamma,\tau,K$ | Flux $b^2A'$, ratios $\gamma/c,h/c$ and normalized quadratic coefficient $2\delta_s D_\gamma/(cs^2)$ for $s>0$ (§4.2) |
| $W,\xi,Y,\eta_{\rm hit},\mathcal E$ | Squared-radius width, unit transition coordinate, normalized shift, first-hit threshold for $\lvert Y''\rvert$ and three-sample error supremum (§4.3) |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts and finite matter-action coefficient of $R^2$ |
| $\phi_*,\mathcal V,\xi_*$ | Additional classical radial scalar, potential and curvature coupling, distinct from the quantized fields (§5.1) |
| $s_b,Z_b,w_\phi,M_\phi$ | Last squared-radius zero of $b$, shift power, angular weight and equatorial integrating factor (§§4.2, 5.1) |
| $N_b,\widehat b,\widehat\phi,\widehat U,\widehat A,\mathcal V_\ell$ | Integer power, shift and field in $\sigma$, scaled coefficients $\ell^2 U,\ell^4 A$ and potential $\ell^2\mathcal V$ (§5.1) |
| $r_b,d_1,d_2,\mathcal J_\phi$ | Logarithmic shift derivative, first two central field derivatives in $\sigma$ and field flux (§5.1) |
| $H_i^{\rm sp},\mathcal R_i,d$ | Unit-profile spatial derivative bounds (including shift bound at order zero), global frame curvature derivative suprema and comparison length (§5.2) |
| $\eta,\Delta_{\rm ax}$ | Dimensionless shift fraction $\sigma/(1+\sigma)$ and first minus second axial sample in §5.2 |
| $\Gamma,\lambda,E_{\rm geo},\varepsilon_{\rm geo}$ | Geodesic, affine parameter, conserved Killing energy and squared tangent norm; dots mean $d/d\lambda$ (§5.3) |
| $l,R_{ll},a_\lambda$ | Left-going axial null tangent, its Ricci contraction and positive affine half-length (§5.3) |
| $\Pi_x,\mathbf y_\perp,\mathbf V_\perp,\Pi_*$ | Longitudinal momentum, transverse position, cutoff vector and corrected momentum (§5.3) |
| $a_c,Q_*,f_*,N_*,\epsilon_*,r_*$ | First contact radius, shift fraction, transverse ramp, plateau half-width, detour amplitude and displaced radius (§5.3) |
| $F_*,H_*,A_*,X_*,\beta$ | Inverse left shift gap, increment from center, integrated derivative, dimensionless axial cutoff and power exponent (§5.3) |

A wall consists of five real functions on $\mathbb R$ with pointwise derivatives

$$
b'=p,\quad p'=q,\quad q'=j,\quad j'=k\qquad(s\ge0),
$$

including ordinary two-sided derivatives at zero, and

$$
b(0)=0,\qquad b(s)\to L\in\mathbb R\setminus\{0\},\qquad
p(s),q(s),j(s)\to0\qquad(s\to+\infty).
$$

There is no continuity or decay condition on $k$. Formulas given only for $s\ge0$ and smooth near zero can be continued to all negative arguments by a cutoff within that neighborhood. The wall hypotheses alone do **not** imply asymptotic curvature decay: $b(s)=1-\sin(s)/s$ (smoothly filled at zero) satisfies them while axial $R(s,s)=8\sin s+o(1)$ by (2). As a smooth compact-transition example, let $H(\xi)=e^{-1/\xi}$ for $\xi>0$ and zero otherwise. All right derivatives vanish at zero since exponential decay dominates every power of $1/\xi$. Then

$$
b(s)=-2\frac{H(s-1)}{H(s-1)+H(2-s)}
$$

has positive denominator, is smooth, equals zero on $[0,1]$ and equals $-2$ on $[2,\infty)$. Replacing $-2$ by any nonzero $L$ works as well.

Write $I=R_{abcd}R^{abcd}$, $J=R_{ab}R^{ab}$, $R=g^{ab}R_{ab}$ and $B=\Box R$ with $\Box=\nabla^a\nabla_a$. The precise **reduced definitions** of these four symbols are (2)–(4) below. Set

$$
C^2=I-2J+R^2/3,\qquad E_4=I-4J+R^2,
$$

and define the residual and difference by

$$
\begin{aligned}
D(s,u)&=R+cC^2+eE_4+hB+m(s)+n(s)u,\\
\delta_s D&=D(s,0)+D(s,s)-2D(s,s/2).
\end{aligned}
$$

**Theorem.** For every wall, every $c,e,h\in\mathbb R$ with $c\ne0$, and every pair of functions $m,n:\mathbb R\to\mathbb R$, there exists $s>0$ such that

$$
\boxed{c\,\delta_sD>0.} \tag{1}
$$

Thus $D$ cannot vanish at all three angles on every sphere. For each coefficient choice, the unweighted difference has $\operatorname{sgn}(\delta_s D)=\operatorname{sgn} c$ at its existential witness $s>0$; this does **not** assert sign reversal pointwise at a fixed radius under $c\mapsto-c$ (see §3), nor a sign on every sphere. Separately, for every wall there exists $s>0$ with $R(s,s)<R(s,0)$.

## 2. From the metric to the reduced formulas (hand derivation and runnable CAS check)

The [companion calculation](../alcubierre/verify_p05_invariants.py) uses coordinate Christoffel symbols to check the resulting frame components and contractions, not the intermediate frame derivation below (§6). Neither route is part of the Lean theorem.

Use the orthonormal frame $e_0=\partial_t+b\partial_x$, $e_i=\partial_i$ for $i=1,2,3$ along $x,y,z$. Define $R_{abcd}=g(e_a,([\nabla_c,\nabla_d]-\nabla_{[e_c,e_d]})e_b)$, $R_{bd}=R^a{}_{bad}$, where $\nabla_c=\nabla_{e_c}$. Write $b_i=\partial_i b$, $S_{ij}=(b_i\delta_{1j}+b_j\delta_{1i})/2$, $\Omega_{ij}=S_{ij}-b_i\delta_{1j}$. The only nontrivial brackets are $[e_0,e_i]=-b_i e_1$. The Koszul formula gives

$$
\nabla_0e_0=0,\quad \nabla_i e_0=S_{ij}e_j,\quad
\nabla_i e_j=S_{ij}e_0,\quad \nabla_0e_i=\Omega_{ij}e_j.
$$

Substitution, retaining the bracket in the time-space commutator, gives

$$
\begin{aligned}
R_{0i0j}&=-b\partial_x S_{ji}+\Omega_{i\ell}S_{j\ell}-b_j S_{1i},\\
R_{0ijk}&=\partial_k S_{ji}-\partial_j S_{ki},\\
R_{ijkl}&=S_{ki}S_{lj}-S_{li}S_{kj}.
\end{aligned}
$$

Use $b_i=2x_i p$, $b_{ij}=2\delta_{ij}p+4x_i x_j q$ **before** rotating to $z=0$, $y^2=w$. Put $P=p^2$, $T=bq$, $F=bp+2(T+P)u$. Up to curvature symmetries the only potentially nonzero components are

$$
\begin{aligned}
R_{0101}&=-2F+Pw,& R_{0202}&=-3Pw,& R_{1212}&=-Pw,\\
R_{0102}&=-2xy(T+2P),& R_{0112}&=2qxy,\\
R_{0212}&=p+2qw,& R_{0313}&=p.
\end{aligned}
$$

The Ricci diagonal is $(-2(F+Pw),2(F-Pw),2Pw,0)$; the only possible off-diagonals are $R_{01}=2(p+qw)$, $R_{02}=-2qxy$, $R_{12}=2xy(T+2P)$. Hence

$$
R=4F+2Pw=U+uA,\qquad U=4bp+2sP,\quad A=8T+6P. \tag{2}
$$

For the Riemann contraction each antisymmetric pair contributes a factor two; off-diagonal pair entries occur twice, with a minus sign for an odd number of time indices. Since $x^2y^2=uw$, writing $M_{\rm off}=4uw((T+2P)^2-q^2)$ gives

$$
\begin{aligned}
I&=4\big[(-2F+Pw)^2+10P^2w^2+2\{M_{\rm off}-(p+2qw)^2-P\}\big],\\
J&=4(F+Pw)^2+4(F-Pw)^2+4P^2w^2+2\{M_{\rm off}-4(p+qw)^2\}.
\end{aligned} \tag{3}
$$

Finally $\det g=-1$, $g^{xx}=1-b^2$, so stationarity gives $\Box R=\Delta_{\rm space}R-\partial_x(b^2\partial_xR)$. With $V=U'+A+uA'$ one has $\partial_xR=2xV$, and the product rule yields

$$
\begin{aligned}
B={}&4s(U''+uA'')+6(U'+uA')+8uA'+2A\\
 &-8bpuV-b^2\big[2V+4u(U''+2A'+uA'')\big].
\end{aligned} \tag{4}
$$

Here $U'=6P+4T+4spq$, $U''=20pq+4bj+4s(q^2+pj)$, $A'=8bj+20pq$, $A''=8bk+28pj+20q^2$. Equations (2)–(4) can now be used purely as scalar definitions.

## 3. Proof of the reduced theorem

At fixed $s$, every term is at most quadratic in $u$. Denote the quadratic coefficient by $[u^2]$. Expanding (2)–(3) with $w=s-u$ gives

$$
\begin{aligned}
[u^2]I&=32T^2+32TP+12P^2,\\
[u^2]J&=24T^2+32TP+12P^2,\\
[u^2]R^2&=(8T+6P)^2.
\end{aligned}
$$

In particular the $q^2$ terms from $uw$ cancel those from $w^2$ in each contraction. It follows that

$$
[u^2]C^2=\tfrac{16}{3}T^2,\qquad [u^2]E_4=0,\qquad
[u^2]B=-8bpA'-4b^2A''=-4(b^2A')'.
$$

The last identity uses (4); the spatial Laplacian contributes nothing at this order. This square in the Weyl **coefficient** does not make the Lorentzian contraction nonnegative: for $b=s/(1+s)$ at $(s,u)=(1,0)$, (2)–(3) give $C^2=-11/12$ in unit lengths. In terms of the angular variable $z_*=u/s=\cos^2\theta$, the quadratic coefficient of $D$ on the sphere of squared radius $s$ is

$$
[z_*^2]D=s^2\left[\tfrac{16}{3}c(bq)^2-4h(b^2A')'\right]=2\,\delta_s D,
$$

since $\delta_s$ kills affine functions in $u$ and sends $u^2$ to $s^2/2$. Multiplying by $c$ gives the exact identity

$$
c\,\delta_s D=2s^2\left[\tfrac43 c^2(bq)^2-\Phi'\right],\qquad
\Phi=ch\,b^2(8bj+20pq). \tag{5}
$$

We use the same endpoint argument twice. If a function is continuous on $[0,\infty)$, differentiable inside, zero at zero and tending to zero at infinity, a nonnegative derivative forces the function to be identically zero: the mean value theorem makes it nondecreasing, so both endpoints bound each value by zero from opposite sides.

First, if $A\ge0$ everywhere on $(0,\infty)$, then

$$
(bp)'=p^2+bq=A/8+p^2/4\ge p^2/4.
$$

The function $bp$ vanishes at zero and tends to zero by the finite tail and $p\to0$. Thus $(bp)'=0$, forcing $p=0$ everywhere inside. The mean value theorem on $[0,s]$ then gives $b(s)=0$, contradicting $L\ne0$. Consequently $A(s_*)<0$ somewhere with $s_*>0$. This proves the scalar drop $s_*A(s_*)<0$ and gives $bq\ne0$ there.

Second, if (1) fails for all $s>0$, (5) implies

$$
\Phi'\ge\tfrac43 c^2(bq)^2\ge0.
$$

But $\Phi(0)=0$ by $b(0)=0$, and $\Phi\to0$ because $b\to L$ and $j,p,q\to0$. All products are differentiable by the wall hypotheses. The endpoint argument gives $\Phi'=0$ everywhere inside, contradicting the strict lower bound at $s_*$. This includes $h=0$ and either sign of $ch$. No integral of $k$ is needed. $\square$

The scalar drop alone does not locate the signed witness, nor does the sign reverse pointwise at fixed $s$ under $c\mapsto-c$. For $b=s/(1+s)$ on $s\ge0$ (extended smoothly through zero) at $s=1$, one gets $A=-5/8$, $(b^2A')'=9/32$, and $\delta_1 D=(2c-27h)/48$. Thus at $h=1$, both $c=1$ ($\delta_1 D=-25/48$) and $c=-1$ ($\delta_1 D=-29/48$) give negative differences, while $h=2c/27$ makes $\delta_1 D=0$ despite $A<0$. The restriction $c\ne0$ matters: with $c=e=h=0$, taking $m=-U$, $n=-A$ cancels the entire residual. Even for $c\ne0$, allowing a freely chosen quadratic term in $u$ as well as $m,n$ would permit cancellation coefficient by coefficient.

## 4. Analytical extensions (outside receipt 114)

These are hand proofs under §1's hypotheses, strengthened in §4.3. Section 6 specifies which algebraic steps have companion checks.

### 4.1 Regularity control (`P05b.1`)

Even smooth walls satisfying §1's hypotheses need not have bounded fourth derivative $k$. On $s\ge0$,

$$
b(s)=\frac{s}{1+s}+\frac{\cos(\pi s^2)-1}{(1+s)^{7/2}}
$$

extends smoothly through zero with $b(0)=0$, $b(s)\to 1$, and $p,q,j\to 0$. Each derivative falling on the oscillatory factor costs at most one power of $s$. Four differentiations of its phase give the leading term $(2\pi s)^4\cos(\pi s^2)/(1+s)^{7/2}$; all other oscillatory product terms are $O(s^{-3/2})$ or smaller. Thus $k(s)=16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$ is unbounded along even integers. Section 3 requires neither boundedness nor integrability of $k$.

### 4.2 Adding a literal $\gamma R^2$ trace term (`P05f`–`P05f.3`)

Consider $D_\gamma=D+\gamma R^2$ with constant $\gamma\in\mathbb R$, and set $r_\gamma=\gamma/c$, $\tau=h/c$, and $\mathcal{F}=b^2A'$. For $s>0$ the normalized quadratic angular coefficient is

$$
K=\frac{2\,\delta_s D_\gamma}{cs^2}=\tfrac{16}{3}T^2+r_\gamma A^2-4\tau\mathcal{F}'.
$$

**Noncancellation.** For every $\gamma,h\in\mathbb R$ and $c\ne0$, $K\not\equiv0$. Positive $K$ is equivalent to $c\,\delta_s D_\gamma>0$; this stronger existential sign can fail when $r_\gamma<0$. A literal square in the trace is not the finite action subtraction of §5.1.

**Direct ranges.** For $r_\gamma\ge0$ the witness from (1) still works. For negative ratios use $(bp^3)'=P^2+3TP$ to write

$$
A^2=64T^2+4P^2+32(bp^3)'=100T^2-36(T+P/3)^2+40(bp^3)'.
$$

In either expression the total derivative combines with $-4\tau\mathcal F'$ into a derivative of a function vanishing at both ends. A remainder of one weak sign, strict somewhere, forces that strict sign of $K$ somewhere: otherwise the flux is monotone and hence constant by §3. For $r_\gamma\le-1/12$ the first remainder is $(16/3+64r_\gamma)T^2+4r_\gamma P^2\le0$, strict wherever $p\ne0$. For $-4/75\le r_\gamma<0$ the second is $(16/3+100r_\gamma)T^2-36r_\gamma(T+P/3)^2\ge0$, strict where $A<0$ since $T<-3P/4$ there. This includes both threshold equalities.

If $\tau=0$, **every** ratio gives $K>0$ somewhere. The continuous function $|b|^{3/4}|p|$ vanishes at zero and tends to zero at infinity but is positive somewhere (otherwise $(b^2)'=0$). Its positive maximum is attained inside a sufficiently large finite interval. There $b,p\ne0$, so stationarity of $|b^3p^4|$ gives $(b^3p^4)'=b^2p^3A/2=0$. Hence $T=-3P/4$ and $K=3P^2>0$.

**Weighted argument in the gap $-1/12<r_\gamma<-4/75$, $\tau\ne0$.** The zero set of $b$ on $[0,\infty)$ is closed, contains zero and is bounded since $L\ne0$. Let $s_b$ be its last point. On $(s_b,\infty)$ choose $\mu>0$, $\nu=1+\mu$, $\omega=|b|^\mu$, and put

$$
\begin{aligned}
J_\mu&=\tfrac13[96r_\gamma-4\tau\mu(6+8\nu)],\\
\mathcal G&=\omega[-4\tau\mathcal F+4\tau\mu\,bpA+J_\mu bp^3],\\
C_\mu&=\tfrac{16}{3}+64r_\gamma-32\tau\mu,\qquad
B_\mu=r_\gamma(36-32\nu)-4\tau\mu\nu(4-\tfrac83\nu).
\end{aligned}
$$

Since $\omega'/\omega=\mu p/b$, the $bpA'$ contributions in $\mathcal G'/\omega$ cancel, leaving
$-4\tau\mathcal F'+4\tau\mu(T+\nu P)A+J_\mu(3TP+\nu P^2)$.
The mixed coefficient in $K-\mathcal G'/\omega$ is $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$, so

$$
\omega K=\mathcal G'+\omega(C_\mu T^2+B_\mu P^2). \tag{6}
$$

At $s_b$ the jets through $j$ are continuous and $b=0$; at infinity $p,q,j\to0$ and $b\to L$. Thus $\mathcal G$ tends to zero at each end. No differentiation of $\omega$ at a zero is needed. Also $p$ cannot vanish throughout this component, by its unequal limiting shift values.

* If $\tau<0$, take $\mu=1/8$. Then $C_\mu=16/3+64r_\gamma-4\tau>0$, $B_\mu=-9\tau/16>0$, forcing $K>0$ somewhere.
* If $\tau>0$, take $\mu=(16/3+64r_\gamma)/(32\tau)>0$, so $C_\mu=0$. When $B_\mu\ne0$, (6) forces its strict sign somewhere.
* If both coefficients vanish, either weak sign of $K$ throughout the component would force $\mathcal G\equiv0$ by monotonicity. Then $bA'=\mu pA+J_\mu p^3/(4\tau)$. Using $8bT'=bA'-12pT$ and $bP'=2pT$ gives, for $\mathbf Y=(T,P)^{\mathsf T}$,

$$
\mathbf Y'=(\log|b|)'M_\mu\mathbf Y,\qquad
M_\mu=\begin{pmatrix}\mu-\tfrac32 & (6\mu+J_\mu/(4\tau))/8\\ 2 & 0\end{pmatrix}.
$$

The derivative of $\exp(-M_\mu\log|b|)\mathbf Y$ is zero, without dividing by $p$ or requiring $b$ to be monotone. At infinity the matrix exponential has a finite invertible limit and $\mathbf Y\to0$. Thus the constant is zero and invertibility at each interior point gives $p\equiv0$, a contradiction. **Both signs** occur in this case. For instance at $r_\gamma=-4/63$, the stated $C_\mu=0$ choice for $\tau=1/10,25/126,1$ gives respectively $B_\mu>0,=0,<0$, with $\mu=1/5$ at equality.

**Failure of a universal positive witness.** Work in unit lengths with $c=1,\tau=-1$. Define $K_{\rm base}=16T^2/3+4\mathcal F'$ using the *perturbed* wall below, so $K=K_{\rm base}+r_\gamma A^2$. At $s=0$ use these jet expressions throughout, not the angular quotient: $b(0)=0$ gives $\mathcal F'(0)=T(0)=0$ and $K_{\rm base}(0)=0$. Start with $b_0=s/(1+s)$, for which $A_0=(6-16s)/(1+s)^4$ has the single simple zero $s_0=3/8$. Take a smooth cutoff $0\le\chi\le1$ supported in $(-1,1)$, one near zero, and set

$$
b=b_0-(s-s_0)^4\chi((s-s_0)/\epsilon).
$$

Choose a closed interval about $s_0$ inside $(0,1)$ on which $A_0'$ is strictly negative. For sufficiently small $\epsilon$ the support lies inside this interval and the changes in derivatives of order $i\le3$ are $O(\epsilon^{4-i})$ uniformly. Thus $A'$ remains negative there. The jets through order three at $s_0$ are unchanged; in particular $A(s_0)=0$, still the only zero. The change in $k(s_0)$ is $-24$, so $4\mathcal F'$ changes by $-768(3/11)^3$ there and

$$
K_{\rm base}(s_0)=-2735573760/214358881<0.
$$

Fix this wall. By continuity $K_{\rm base}<0$ on an open neighborhood $\mathcal U$ of $s_0$ inside $(0,1)$. **On the tail** $s\ge2$ the unperturbed expressions $T=-2s/(1+s)^4$ and $\mathcal F'=(-192s^3+344s^2-80s)/(1+s)^8$ give

$$
(1+s)^8K_{\rm base}=-768s^3+(1376+64/3)s^2-320s<0.
$$

Thus every negative $r_\gamma$ works there and on $\mathcal U$, even though $A^2\to0$ at infinity. **Only on the compact remainder** $\mathcal C=[0,2]\setminus\mathcal U$ do we use $\min_{\mathcal C}A^2>0$. Taking
$r_\gamma=-1-\max_{\mathcal C}\max(0,K_{\rm base})/\min_{\mathcal C}A^2$
gives $K<0$ there too. This disproves the positive-sign extension, not noncancellation.

**A further two-sign region.** In (6) take $\mu=5/4$. Then $B_\mu+9C_\mu/16=3$ and $(\omega bp^3)'=\omega(3TP+\nu P^2)$, giving

$$
\omega K=(\mathcal G-\tfrac12 C_\mu\omega bp^3)'
+\omega[C_\mu(T+\tfrac34 P)^2+3P^2],\qquad C_\mu=\tfrac{16}{3}+64r_\gamma-40\tau.
$$

Again both endpoint limits of the flux are zero. Even at $C_\mu=0$ the last square forces a positive witness. Thus both signs occur for $r_\gamma\le-1/12$ and $\tau\le2/15+8r_\gamma/5$. This is sufficient, not a complete sign classification.

### 4.3 Quantitative error lower bounds on compact $C^4$ transitions (`P05g`–`P05g.1`)

At fixed $s>0$, minimizing $\max_{z_*\in\{0,1/2,1\}}|D_\gamma(s,sz_*)|$ over the two affine coefficients gives exactly $|c|s^2|K(s)|/8$. Indeed $|\delta_sD_\gamma|=|c|s^2|K|/2$ and the absolute weights sum to four. Equality is attained by leaving the residual $cs^2K(8z_*^2-8z_*+1)/8$: the quadratic coefficient is unchanged and the parenthesis alternates $1,-1,1$. Its magnitude is at most one throughout $[0,1]$, so the same optimum holds over all angles, including the zero-error case $K=0$.

Suppose $b\in C^4(\mathbb R)$ vanishes on $[0,s_1]$ and equals $L\ne0$ on $[s_2,\infty)$, $0<s_1<s_2$. Set $W=s_2-s_1$, $\xi=(s-s_1)/W$, $Y(\xi)=b(s_1+W\xi)/L$. Thus $Y(0)=0$, $Y(1)=1$, and its first four derivatives vanish at both ends. Bars denote expressions formed from $Y$ with derivatives in $\xi$. Then $T,P,A$ scale by $L^2/W^2$, $\mathcal F$ by $L^4/W^3$, and $K=L^4\bar K/W^4$. Let $\mathcal E$ be the supremum of $|D_\gamma|$ on the transition at the three samples. Integrating $\mathcal E/(s_1+W\xi)^2\ge |c|L^4|\bar K|/(8W^4)$ on the unit interval gives

$$
\mathcal E\ge\frac{|c|s_1s_2L^4}{8W^4}\int_0^1|\bar K|\,d\xi. \tag{7}
$$

This uses $\int_0^1(s_1+W\xi)^{-2}d\xi=1/(s_1s_2)$, not integrability of arbitrary affine additions. It is automatic if $\mathcal E=\infty$.

**Bounds independent of $h$.** In the signed integral both $\bar{\mathcal F}$ and $Y(Y')^3$ have zero boundary differences. Write $\int$ for integration over $[0,1]$. Integration by parts gives $\int\bar T=-\int\bar P$, with $\int\bar P\ge(\int Y')^2=1$ and $\int\bar T^2,\int\bar P^2\ge1$. Applying the two decompositions of §4.2 gives

$$
\begin{array}{ll}
\int\bar K\ge16/3 & (r_\gamma\ge0),\\
\int\bar K\ge16/3+84r_\gamma & (-4/75\le r_\gamma\le0),\\
\int\bar K\le4r_\gamma\int\bar P^2\le4r_\gamma<0 &(r_\gamma\le-1/12).
\end{array}
$$

Indeed, at $-4/75$ the integral is $(48/25)\int(\bar T+\bar P/3)^2\ge(48/25)(2/3)^2=64/75$; interpolate linearly to zero ratio. At $-1/12$ the $\bar T^2$ coefficient in the first decomposition vanishes but the $\bar P^2$ term remains. Since $\int|\bar K|\ge|\int\bar K|$, for $r_\gamma\ge0$ (7) implies

$$
\mathcal E\ge\frac{2|c|s_1s_2 L^4}{3(s_2-s_1)^4}.
$$

For the scaled §1 example $L=-2$, $s_1=\ell^2$, $s_2=2\ell^2$ this is $64|c|/(3\ell^4)$. It bounds the uniform size of any omitted correction required to cancel the samples, not a measured maximum. As an algebraic example, $Y'=630\xi^4(1-\xi)^4$, $Y(0)=0$ integrates to $Y(1)=1$ and joins the constants in $C^4$. Termwise integration gives $\int\bar T^2=1030323504/73465381$, $\int\bar A^2=68274476256/73465381$, $\int\bar{\mathcal F}'=0$ and at $r_\gamma=-4/75$, $\int\bar K=2726107776/108037325$.

**Absolute bounds for every ratio.** For $\tau\ne0$ set $\eta_{\rm hit}=\min(1/6,|\tau|/(12+169|r_\gamma|))$. Starting at $\xi=1$ move backwards to the first hit $|Y''|=\eta_{\rm hit}$. It exists: otherwise $Y'(1)=0$ gives $|Y'(\xi)|\le\eta_{\rm hit}(1-\xi)$ and $1\le\eta_{\rm hit}/2$. On the terminal interval up to this hit, $|Y'|\le\eta_{\rm hit}$ and $|Y-1|\le\eta_{\rm hit}/2$, in particular $1/2\le Y\le3/2$. Thus $|\bar A|\le12\eta_{\rm hit}+6\eta_{\rm hit}^2\le13\eta_{\rm hit}$, $16\bar T^2/3\le12\eta_{\rm hit}^2$, while at the hit $|\bar A|\ge4\eta_{\rm hit}-6\eta_{\rm hit}^2\ge3\eta_{\rm hit}$. Integrate $4\tau\bar{\mathcal F}'=16\bar T^2/3+r_\gamma\bar A^2-\bar K$ from the flat end, then $\bar A'=\bar{\mathcal F}/Y^2$ there. Both primitives vanish at $1$ and the interval has length at most one, so

$$
3\eta_{\rm hit}\le4\sup_{\rm terminal}|\bar{\mathcal F}|
\le\frac{(12+169|r_\gamma|)\eta_{\rm hit}^2+\int|\bar K|}{|\tau|}.
$$

Hence $\int|\bar K|\ge2|\tau|\eta_{\rm hit}$ in (7). This estimate degenerates as $\tau\to0$.

For $\tau=0$ put $M=\max|Y|\ge1$. Integrating the derivative of $|Y|^{7/4}$ from zero to a point attaining $M$ gives $\max |Y|^{3/4}|Y'|\ge4M^{7/4}/7$. This positive maximum is interior. There $|Y'|\ge4M/7$, $\bar A=0$ by §4.2 and $\bar K=3(Y')^4$. The fixed-sphere estimate, using $s\ge s_1$, gives $\mathcal E\ge3|c|s_1^2L^4(4/7)^4/(8W^4)$ for any $r_\gamma$. No monotonicity, absence of overshoot or sharpness of the integrated bounds is assumed.

## 5. Conformal trace corollary, limits, and comparison

### 5.1 Conformal trace corollary and physical scales

Assume a **smooth** wall spacetime and an admissible renormalized state (e.g. Hadamard) obeying the following pointwise trace prescription. The bare wall jets do not justify this assumption. Tracing $G_{ab}+\Lambda g_{ab}=\kappa(T^Q_{ab}+T^{\rm add}_{ab})$ and multiplying by $-1$ gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. Use the gravitational part of the conformal trace [2, (21)–(25), (30)–(31); 3, (3.4)–(3.6b)]:

$$
\operatorname{tr}T^Q=\frac{\hbar}{(4\pi)^2}(w_C C^2-a_E E_4+d_B\Box R),\qquad
(c,e,h_{\rm matter})=\frac{\ell_P^2}{2\pi}(w_C,-a_E,d_B).
$$

For free massless real conformal scalars (coupling $1/6$), four-component Dirac fields and Maxwell fields, respectively,
$120w_C=N_s+6N_D+12N_v$ and $360a_E=N_s+11N_D+62N_v$.
In [3]'s notation, restoring $\hbar$ in their coefficients, $h_{\rm matter}=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$; extra background gauge terms are excluded here. The least nonempty ordinary field content gives $c=\ell_P^2/(240\pi)$ and $e=-\ell_P^2/(720\pi)$, one scalar. The theorem needs no positive lower threshold on $|c|$ or speed and postulates no variable effective Newton coupling.

**Subtraction convention.** Define $T_{ab}=-2(\delta S/\delta g^{ab})/\sqrt{-g}$. Adding $+\alpha\int\sqrt{-g}R^2\,d^4x$ to the **matter** action gives $\Delta h=-12\kappa\alpha$. Indeed under $\delta g_{ab}=2\psi g_{ab}$, $\delta R=-2\psi R-6\Box\psi$; thus $\delta S_{\rm ct}=-12\alpha\int\sqrt{-g}\,R\Box\psi\,d^4x=\int\sqrt{-g}\,\psi\,\Delta\operatorname{tr}T\,d^4x$ for compactly supported $\psi$. Integrating by parts twice gives the stated sign. Asorey, Gorbar and Shapiro [4, (6), (9)–(10), (12)–(15)] instead use a **minus** variation against the **covariant** metric and report $+12\alpha$ in their trace. Neither convention adds a literal $\gamma R^2$ to the trace.

**Which coefficient is compared?** In Duff's displayed combination [2, (21)], the Weyl term comes with $+2\Box R/3$, hence $h_{\rm matter}=2c/3$ before any additional local term in this convention. For one scalar, taking

$$
\alpha=\frac{\hbar}{2160(4\pi)^2},\qquad
12\kappa\alpha=\frac{\ell_P^2}{360\pi}=\frac{2c}{3}
$$

sets the matter contribution to zero **in the box channel**. With no separate gravitational box contribution this gives the benchmark $h=0$, not a unique scalar prediction. Here $h$ in $D$ is the **net** coefficient after bringing all terms to the same side. At fixed renormalized theory, moving a local term between matter and gravity requires a compensating change on the other side and leaves this net coefficient unchanged. Comparing different net values below compares different prescribed equations, not an observable changed by relabeling.

**Corollary.** If $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m(s)+n(s)u$, the trace equation is $D=0$. By (1) it cannot hold on every sphere for nonzero net $c$, whatever the constant Euler and box coefficients. A freely chosen quadratic angular coefficient can cancel the projection; a prescribed non-affine source need not do so. This is not a classification of nonconformal matter, a quantum state construction, or an exclusion of approximate or reduced-order solutions.

**A source test.** Take an additional real stationary radial classical scalar $\phi_*(s)$ with Lagrangian $-(\nabla\phi_*)^2/2-\mathcal V(\phi_*)-\xi_*R\phi_*^2/2$. The curvature term contributes $\xi_*[\phi_*^2G_{ab}+(g_{ab}\Box-\nabla_a\nabla_b)\phi_*^2]$ by inverse-metric variation [17, (3)–(6), with the mass potential generalized]. Using $g^{xx}=1-b^2$ and the divergence formula of §2, for any radial $W_*(s)$ we obtain

$$
\begin{aligned}
\operatorname{tr}T^{\phi_*}
 &=-4(s-b^2u)(\phi_*')^2-4\mathcal V(\phi_*)+\xi_*[3\Box(\phi_*^2)-R\phi_*^2],\\
\Box W_*&=4sW_*''+(6-2b^2)W_*'-4u(b^2W_*')'.
\end{aligned}
$$

By (2) the trace is affine even **off shell**, also for a finite sum of these stresses. No division by $1-\kappa\xi_*\phi_*^2$ is needed. For $\xi_*>0$ this factor has no universal positive floor off shell: a constant amplitude $1/\sqrt{\kappa\xi_*}$ already makes it zero.

**On shell.** For a §1 wall, suppose the field is $C^2$ in $s$ through the center, the potential is $C^2$ and $\xi_*$ is constant. The field equation $\Box\phi_*=\mathcal V'(\phi_*)+\xi_*R\phi_*$ separates into

$$
\begin{aligned}
4s\phi_*''+(6-2b^2)\phi_*'&=\mathcal V'(\phi_*)+\xi_* U\phi_*,\\
4(b^2\phi_*')'+\xi_* A\phi_*&=0.
\end{aligned} \tag{8}
$$

The first equation extends to zero by continuity; its first-order system is locally Lipschitz in field and slope on $s>0$. For $\xi_*=0$, the second gives $b^2\phi_*'=0$ by central regularity. Thus the field is constant on the nonzero tail, at a critical point of $\mathcal V$. Uniqueness for the first equation propagates this constant through every zero plateau; continuity covers the center.

For **$\xi_*>0$ the only possible solution is $\phi_*\equiv0$**, which solves (8) iff $\mathcal V'(0)=0$. Indeed take the last shift zero $s_b$ of §4.2. On its right $Z_b=|b|^{7/4}>0$ starts with $Z_b=Z_b'=0$ since $p$ is bounded locally. Multiplying the second equation by $7|b|^{-1/4}/32$ gives $\xi_*\phi_* Z_b''+\phi_*'Z_b'+(7/8)\phi_*''Z_b=0$. Where $\phi_*\ne0$, this gives

$$
(w_\phi Z_b')'=-\frac{7}{8\xi_*}w_\phi\frac{\phi_*''}{\phi_*}Z_b,
\qquad w_\phi=|\phi_*|^{1/\xi_*}.
$$

If $\phi_*(s_b)\ne0$, the regular linear system for $Z_b,w_\phi Z_b'$ with zero initial data forces local vanishing, impossible. At a simple field zero put $t_b=s-s_b$. Then $w_\phi\asymp t_b^{1/\xi_*}$ and $|\phi_*''/\phi_*|=O(1/t_b)$. Integrating from the zero flux limit and dividing by the weight gives $|Z_b'(s)|\le C_1\sup_{[s_b,s]} Z_b$ because $1/\xi_*>0$. A second integration forces that supremum to vanish for $C_1t_b<1$. At a double zero with $\phi_*''(s_b)\ne0$, Taylor expansion gives $\phi_*''/\phi_*>0$ immediately to the right. The flux decreases from zero, again contradicting positivity of $Z_b$.

Thus the field and its first two derivatives vanish at $s_b$, so (8) requires $\mathcal V'(0)=0$. If $s_b>0$, equatorial uniqueness gives the zero field throughout. If $s_b=0$, set

$$
M_\phi=s^{3/2}\exp\left(-\int_0^s\frac{b(v)^2}{2v}\,dv\right),\qquad
(M_\phi\phi_*')'=\frac{M_\phi}{4s}[\mathcal V'(\phi_*)+\xi_*U\phi_*].
$$

Since $b=O(s)$, $M_\phi\asymp s^{3/2}$ near zero. The bracket is bounded by a constant times $|\phi_*|$. Integrating from zero gives $|\phi_*'(s)|\le C_2\sup_{[0,s]}|\phi_*|$, forcing local zero as before, then global zero by uniqueness away from the center. The effective factor is therefore identically one in both on-shell cases. The equatorial uniqueness argument at zero works for either sign of $\xi_*$ when $\phi_*(0)=\mathcal V'(0)=0$.

#### Negative coupling: a test confined to rational powers

For $\xi_*<0$ the preceding simple-zero weight estimate no longer applies. We give a narrower **analytical** result for the benchmark and its integer powers. Keep (8) for **one** real stationary radial field, $C^2$ in squared radius through zero, with a single $C^2$ potential and constant coupling. On the full half-line take

$$
\widehat b(\sigma)=b(\ell^2\sigma)=L\left(\frac{\sigma}{1+\sigma}\right)^{N_b},
\qquad N_b\in\mathbb Z_{\ge1},\quad L\ne0 .
$$

Then the only possible field is zero, again requiring $\mathcal V'(0)=0$. This is a restriction from the field equation alone, independent of the trace prescription. For the proof put $\widehat\phi(\sigma)=\phi_*(\ell^2\sigma)$, $\widehat U=\ell^2 U$, $\widehat A=\ell^4 A$ at $s=\ell^2\sigma$, and $\mathcal V_\ell=\ell^2\mathcal V$. Equation (8) retains its form in these variables with $s$ replaced by $\sigma$. Primes on hatted functions and $r_b$ differentiate in $\sigma$; potential derivatives are in the field value.

**Center.** The leading term of $\widehat A$ is $L^2(14N_b^2-8N_b)\sigma^{2N_b-2}$, whereas $(\widehat b^2\widehat\phi')'=O(\sigma^{2N_b-1})$. Hence $\widehat\phi(0)=0$. For a nonzero solution the equator forces $d_1=\widehat\phi'(0)=\mathcal V_\ell'(0)/6\ne0$ by the uniqueness estimate above. Write $d_2=\widehat\phi''(0)$. For $\sigma>0$ the angular equation becomes

$$
\widehat\phi''+2r_b\widehat\phi'
 +\xi_*(2r_b'+7r_b^2/2)\widehat\phi=0,\qquad
 r_b=\frac{\widehat b'}{\widehat b}=\frac{N_b}{\sigma(1+\sigma)} .
$$

The pole has coefficient $d_1[2N_b+\xi_*(7N_b^2/2-2N_b)]$, so $\xi_*=-4/(7N_b-4)$. Using $r_b=N_b/\sigma-N_b+O(\sigma)$, the constant term then gives $(N_b+1)d_2=N_b(2+7N_b\xi_*)d_1$. Comparing the linear terms on the equator ($\widehat U\widehat\phi=O(\sigma^{2N_b})$) requires

$$
\mathcal V_\ell''(0)=10d_2/d_1
=-\frac{20N_b(7N_b+4)}{(N_b+1)(7N_b-4)} .
$$

**Return to the same field value.** Orient $d_1>0$ by reflecting the field and potential together if necessary. Directly from the angular equation,

$$
\begin{aligned}
\mathcal J_\phi
 &=|\widehat b|^{2-4\xi_*}(|\widehat b|^{2\xi_*}\widehat\phi)'
 =|\widehat b|^{-2\xi_*}(\widehat b^2\widehat\phi'+2\xi_*\widehat b\widehat b'\widehat\phi),\\
\mathcal J_\phi'
 &=(\xi_*/2-4\xi_*^2)|\widehat b|^{-2\xi_*}(\widehat b')^2\widehat\phi .
\end{aligned}
$$

The expanded flux tends to zero at the center even if the transformed field does not. If $\widehat\phi$ stayed positive, the flux would decrease strictly and eventually be bounded above by a negative constant. Since $|\widehat b|^{2-4\xi_*}$ is bounded above, the transformed field would then become negative. Thus there is a first positive zero. It is simple by angular uniqueness there, since $\widehat b$ never vanishes inside. Only at this regular point do we need a third derivative, supplied by the angular equation. There $\widehat\phi''/\widehat\phi'=-2r_b$ and $\widehat\phi'''/\widehat\phi'=-2r_b'+4r_b^2-\xi_*\widehat A/(4\widehat b^2)$. Differentiating the equator and dividing by the slope cancels $4\widehat b^2r_b-4\widehat b\widehat b'$ and gives

$$
\begin{aligned}
\mathcal V_\ell''(0)
 &=-8(1+\xi_*)\sigma r_b'+(16-14\xi_*)\sigma r_b^2-20r_b-\xi_*\widehat U\\
 &=\frac{N_b[16N_b-4-(4-16\xi_*)\sigma]}{\sigma(1+\sigma)^2}-\xi_*\widehat U .
\end{aligned}
$$

Here $\widehat U=4\widehat b\widehat b'+2\sigma(\widehat b')^2>0$. For $N_b=1$ the return value exceeds $-76/3$, contradicting the central $-110/3$. For $N_b\ge2$, $4-16\xi_*\le52/5$ and $16N_b-4\ge14N_b$. A negative return requires $\sigma>N_b$, hence exceeds $-52N_b/[5(1+N_b)^2]$, whereas the central value is below $-20N_b/(1+N_b)$. This proves the claim for all nonzero amplitudes, **not** for arbitrary profiles at the exceptional couplings. Nor does the node argument cover coupled fields, nonradial data or a quantum state. For negative coupling $1-\kappa\xi_*\phi_*^2\ge1$ even off shell, with equality at zeros.

### 5.2 Amplitude, derivatives and error scale

Define $\mathcal R_i$ as the global supremum of absolute frame components of $\nabla^i\mathrm{Riem}$ for $i=0,1,2$ in §2's frame. With $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$, test simultaneously

$$
d^2\mathcal R_0,\qquad d\mathcal R_1/\mathcal R_0,\qquad d^2\mathcal R_2/\mathcal R_0.
$$

These are relative to **global** amplitude, not pointwise ratios at zeros or bounds over arbitrary boosts. Dilation $b(s)=b_{\rm unit}(s/\ell^2)$ scales $\mathcal R_i$ by $\ell^{-2-i}$ and $K$ by $\ell^{-8}$. For fixed coefficient ratios the three-angle signal at fixed $\sigma$ therefore scales as $|c|/\ell^4$.

Here are conservative component bounds. At unit length let $H_i^{\rm sp}$ bound all order-$i$ ordinary spatial derivatives of $b$ for $1\le i\le4$, and $H_0^{\rm sp}=\max(1,\sup|b|)$. By §2 each curvature component has at most one Hessian in absolute coefficient sum (possibly multiplied by $b$) and at most four gradient products: in $R_{0ijk}$ the common Hessian terms cancel. Thus bounds for curvature and its first two ordinary derivatives are

$$
\begin{aligned}
U_0&=H_0^{\rm sp}H_2^{\rm sp}+4(H_1^{\rm sp})^2,\\
U_1&=H_0^{\rm sp}H_3^{\rm sp}+9H_1^{\rm sp}H_2^{\rm sp},\\
U_2&=H_0^{\rm sp}H_4^{\rm sp}+10H_1^{\rm sp}H_3^{\rm sp}+9(H_2^{\rm sp})^2.
\end{aligned}
$$

The connection and its spatial derivative are bounded by $H_1^{\rm sp},H_2^{\rm sp}$. The frame derivative costs at most $H_0^{\rm sp}$ times a spatial derivative by stationarity. Counting four connection slots, then five, each summed over four indices, yields

$$
\begin{aligned}
\mathcal R_0&\le U_0,\\
\mathcal R_1&\le V_1=H_0^{\rm sp}U_1+16H_1^{\rm sp}U_0,\\
\mathcal R_2&\le H_0^{\rm sp}\big[H_1^{\rm sp}U_1+H_0^{\rm sp}U_2\\
&\qquad +16(H_2^{\rm sp}U_0+H_1^{\rm sp}U_1)\big]+20H_1^{\rm sp}V_1.
\end{aligned}
$$

**Rational wall.** For $b=\eta=\sigma/(1+\sigma)$ the exact amplitude is $\ell^2\mathcal R_0=1$. Work at unit length with $p=(1+s)^{-2}$, $q=-2(1+s)^{-3}$. For position vector $\mathbf x$ and transverse indices $a,f$ in $\{2,3\}$, the entries $R_{0i1a}$ are columns of $p\,\mathrm{Id}+2q\mathbf x\mathbf x^{\mathsf T}$. Its operator norm is $\max(p,|1-3s|/(1+s)^3)\le1$, with $R_{0313}=1$ at zero. At fixed $s$, $R_{0101}$ interpolates linearly between $-\eta(1+\eta)(1-\eta)^2$ and $-6\eta(1-2\eta)(1-\eta)^2$, of magnitude at most $6\eta(1-\eta)^2\le8/9$. By §2, $|R_{010a}|\le s|bq+2p^2|\le2\eta(1-\eta)^2$, and $R_{0a0f},R_{1a1f}$ are $-3p^2x_ax_f,-p^2x_ax_f$, bounded in magnitude by $3sp^2<1$. This exhausts the frame components up to zeros and symmetries, without optimizing over boosts.

Differentiating $b=1-(1+\sigma)^{-1}$ with each dimensionless coordinate bounded by $\sqrt{1+\sigma}$ gives $(H_0^{\rm sp},\ldots,H_4^{\rm sp})=(1,2,10,72,696)$ as upper bounds. Hence $\ell^3\mathcal R_1\le1084$, $\ell^4\mathcal R_2\le60000$. For one scalar with $\gamma=0$ and either $h=0$ or $h=2c/3$, $d=\ell_P$. At $\ell=10^6\ell_P$ the amplitude test gives $10^{-12}$ and the two relative derivative tests are at most $0.001084,6\times10^{-8}$. At $\sigma=1$ the shift is $1/2$ and $p=1/(4\ell^2)$. Project **before** numerical evaluation: subtracting unprojected terms of order $\ell^{-2}$ can lose the much smaller signal to roundoff. By §3, at this sphere

$$
\delta_sD=\frac{2c-27h}{48\ell^4}.
$$

For $h=0$ this is $c/(24\ell^4)\simeq5.53\times10^{-29}\ell_P^{-2}$; for $h=2c/3$ it is $-c/(3\ell^4)\simeq-4.42\times10^{-28}\ell_P^{-2}$. At least one of the three magnitudes is at least $|\delta_sD|/4$. These samples do not locate extrema of $|D|$. For $h=0$, however, (5) gives $\ell^4\delta_sD/c=32\sigma^4/[3(1+\sigma)^8]$, so $(1+\sigma)^2\ge4\sigma$ proves that $\sigma=1$ maximizes the **absolute difference**. For $h=2c/3$, the rational flux derivative in §4.2 gives a positive witness at $\sigma=2$: $\ell^4\delta_s D/c=512/19683+(2/3)(2560/6561)=5632/19683$.

**Constant sources versus a free affine fit.** At $\sigma=1$, $h=0$, the §4.3 optimum $|\delta_sD|/4\simeq1.38\times10^{-29}\ell_P^{-2}$ allows both a constant and a slope on this sphere. A cosmological term and the on-shell minimal or positive-coupling scalar extras of §5.1 supply only a constant; the same holds for its negative-coupling result on this rational wall. In these cases $n=0$ and $m=-4\Lambda-4\kappa\mathcal V$ for one additional scalar at its constant value. With one quantized conformal scalar, $e=-c/3$ and $\gamma=0$, the equator-minus-axis differences of $(\ell^2R,\ell^4 C^2,\ell^4 E_4,\ell^4 B)$ are $(5/8,-11/12,-2,-49/8)$ by (2)–(4). Thus at $s=\ell^2$,

$$
\max\{|D(s,0)|,|D(s,s)|\}
 \ \ge\ \tfrac12|D(s,0)-D(s,s)|
 =\tfrac12\left|\frac5{8\ell^2}-\frac{c}{4\ell^4}-\frac{49h}{8\ell^4}\right|.
$$

At $h=0$, $\ell=10^6\ell_P$ this lower bound is approximately $3.125\times10^{-13}\ell_P^{-2}$, independent of tuning the constant. Thus **at this benchmark** the much smaller affine optimum is unattainable with a constant alone. More generally, for fixed $h$ a free constant attains the affine optimum on this sphere **if and only if** the endpoints agree, i.e. $5\ell^2=2c+49h$. Indeed equality in §4.3's triangle bound requires equal endpoint errors opposite to the midpoint error (all zero if the optimum vanishes). Conversely, equal endpoints allow a constant to center them against the midpoint, giving exactly the alternating quadratic of §4.3. For example $h=0$, $\ell^2=2c/5$ works, but $d^2\mathcal R_0\ge5/2$.

In fact **every** such attainment on this sphere costs
$d^2\mathcal R_0\ge\max(|c|,|h|)/\ell^2\ge5/51$:
the endpoint condition implies $5\ell^2\le2|c|+49|h|$. This excludes attainment at one-percent amplitude regardless of the field count whenever $e=-c/3$ and $n=\gamma=0$.

**Allowing every net box coefficient.** Still with $n=\gamma=0$, $e=-c/3$, take nine times the endpoint difference minus $98\delta_sD$ at $s=\ell^2$. On $z_*=0,1/2,1$ the weights $(-89,196,-107)$ annihilate both the constant and the box term. Their absolute sum gives

$$
\max_{z_*\in\{0,1/2,1\}}|D(\ell^2,\ell^2z_*)|
\ \ge\ \frac1{392}\left|\frac{45}{8\ell^2}-\frac{19c}{3\ell^4}\right|.
$$

This is sharp even over **all angles on this sphere** when both $h$ and the constant are free. Choose $h=(5\ell^2-2c)/49$ to equalize the endpoints and center as above. The errors then alternate with equal magnitude, saturating the weighted bound, and the interpolating quadratic stays within it. At the benchmark length the minimum is about $1.435\times10^{-14}\ell_P^{-2}$. Unlike the fixed-$h$ affine fit, this varies the net prescription, not just its bookkeeping. It gives neither a simultaneous optimum on other spheres nor a bound for free slopes. Here the optimizing $h$ has $d^2\mathcal R_0\ge |h|/\ell^2>0.10$, failing even a one-percent amplitude test.

**Exceptional exact fit.** Vanishing on the sphere requires both equal endpoints and $\delta_sD=0$, so $2c+49h=5\ell^2$ and $2c=27h$. Conversely these make the angular quadratic constant. At the pole (2)–(4) give $(\ell^2R,\ell^4(C^2-E_4/3),\ell^4B)=(0,-1/3,29/8)$, so the unique exact fit is

$$
(c/\ell^2,h/\ell^2,m\ell^2)=(135/152,\ 5/76,\ 35/608).
$$

It costs at least $135/152$ in amplitude and, by (1), cannot solve the trace on all spheres.

**Imposing derivative control as well.** At unit length on $(0,y,0)$, $\nabla_2$ exchanges $e_0,e_1$ with coefficient $yp$ and annihilates $e_2$. Hence

$$
(\nabla_2\mathrm{Riem})_{0212}
=\partial_y(p+2y^2q)-yp(R_{1212}+R_{0202})
=\frac{12y(y^2-1)}{(1+y^2)^4}+4y^3p^3.
$$

At $y=63/200$ this is less than $-2.26130664$, so $\ell^3\mathcal R_1>2.26130664$. This is a sample, not a derivative maximum. Since $d\ge\sqrt{|h|}$, requiring $d\mathcal R_1/\mathcal R_0\le0.01$ forces $|h|/\ell^2<(0.01/2.26130664)^2<0.000019556048$. This condition alone does not ensure simultaneous smallness.

For **one global constant** the same necessary condition already gives a stronger two-radius bound. Let $\Delta_{\rm ax}$ subtract the axial value at $\eta=139/200$ from that at $\eta=9/50$. Substituting $\sigma=\eta/(1-\eta)$ and the unit jets $p,q$ above, $j=6(1+\sigma)^{-4}$, $k=-24(1+\sigma)^{-5}$ in (2)–(4) gives

$$
\begin{aligned}
\Delta_{\rm ax}(\ell^2 R)&=1.232098875,\\
|\Delta_{\rm ax}(\ell^4(C^2-E_4/3))|&<2.108,\qquad
|\Delta_{\rm ax}(\ell^4 B)|<21.761.
\end{aligned}
$$

Thus for $0\le c/\ell^2\le10^{-12}$, including the one-scalar benchmark, the larger absolute residual is at least $|\Delta_{\rm ax}D|/2>0.61583/\ell^2$ whenever all three tests are at most $0.01$. This is a lower bound, not an optimized global fit. The zero-box benchmark passes all three tests.

**If the residual must vanish at infinity.** Keep the rational wall, $n=\gamma=0$, $e=-c/3$, $0\le c/\ell^2\le10^{-12}$ and the same one-percent tests. Uniformly for $0\le u\le s$, the rational jets in (2)–(4) give $\ell^2R=O(\sigma^{-2})$, $\ell^4 C^2,\ell^4 E_4=O(\sigma^{-4})$ and $\ell^4 B=O(\sigma^{-3})$. Thus $D\to m$ for fixed finite coefficients and one global constant. The added boundary condition forces **net** $m=0$, not separate vanishing of the cosmological and potential terms.

At the single axial point $\eta=0.17981635$ substitute $\sigma=\eta/(1-\eta)$ as above. Using $C^2-E_4/3=2(I-J)/3$ gives the outward bounds

$$
\ell^2R>0.92952652,\qquad
\ell^4|C^2-E_4/3|<3,\qquad
\ell^4|B|<20.09501 .
$$

Hence $\ell^2D>0.92952652-3\times10^{-12}-20.09501\cdot0.000019556048>0.92913354$. This is a lower bound from one event, not an extremum claim. The tail argument need not hold for general §1 walls.

#### Further scale tests

* **Compact walls.** For §1's $L=-2$ transition at $\sigma=3/2$, $b=-1$, $p=-4/\ell^2$, $q=0$, giving axial $R=208/\ell^2$, $R_{0101}=-104/\ell^2$ and equatorial $G_{00}=-24/\ell^2$. For §4.3's polynomial with the same plateaus $p=-315/(64\ell^2)$ at the midpoint and $q=0$. The midpoint difference therefore vanishes for both when $h=\gamma=0$. At $\sigma=5/4$ instead, substituting the two profiles into $\ell^4\delta_s D/c=(8/3)\sigma^2(b\ell^4q)^2$ gives approximately $23.9053$ and $11.0093$, respectively (samples only). Both have $\ell^2\mathcal R_0\ge104$. For explicit upper bounds put $H_0^{\rm sp}=2$, $H_i^{\rm sp}=8192^i$ for $1\le i\le4$. To see sufficiency, Cauchy's derivative estimate on $|\zeta-\xi|=\xi/2$ gives $|H^{(i)}(\xi)|\le i!(2/\xi)^i e^{-1/(2\xi)}\le(i!)^2 4^i$ for $\xi>0$. The denominator $H(\xi)+H(1-\xi)\ge e^{-2}$ on $[0,1]$. Differentiating its product with the quotient $Y$ gives $|Y^{(i)}|\le(i!)^2 128^i$ by induction: after dividing by $(i!)^2 4^i$ the bound is $e^2(1+2\sum_{a=0}^{i-1}32^a)\le32^i$ for $i\ge1$. The polynomial satisfies the same bounds by expansion (for $i=1$ use $630/256$). Thus $|d^i b_{\rm unit}/d\sigma^i|\le2(1024)^i$ up to order four. For $\sigma\le2$ the spatial chain rule gives coefficient sums at most $4^i$ (at fourth order $64+96+12$), proving the stated $H_i^{\rm sp}$. Consequently $\ell^2\mathcal R_0\le6(8192)^2$, $\ell^3\mathcal R_1\le118(8192)^3$, $\ell^4\mathcal R_2\le3010(8192)^4$. Even these loose bounds put all three tests below $10^{-5}$ at $\ell=10^{18}d$. For each fixed $0<|L|<1$ rescaling, the same dilation powers apply but not the common lower bound $104$; a nonzero $p$ gives a positive profile-dependent floor by $R_{0313}$. The polynomial is only a $C^4$ test, not a smooth field background.
* **Rational powers.** For each fixed $N_b,L$ of §5.1 the profile is smooth with order-$i$ derivatives $O(\sigma^{-1-i})$ for $1\le i\le4$ at infinity, so all four spatial derivative bounds are finite. At $\sigma=1$ the component $R_{0313}$ gives $\ell^2\mathcal R_0\ge |L|N_b/2^{N_b+1}$. Hence simultaneous smallness is possible by dilation, not uniformly in these parameters. For $|L|>1$ this does not prevent finite unit contact.
* **Other tails.** For each fixed small bump of §4.2, derivatives through order four are bounded on the changed compact interval and the rational tail is unchanged, so the same dilation powers give simultaneous smallness for fixed coefficients. In contrast neither oscillatory control admits these global bounds. At unit scale the axial scalar in §1 has $s$-derivative $8\cos s+O(1/s)$; in §4.1 its leading derivative is $64\pi^3\sqrt{s}\sin(\pi s^2)+O(s^{-1/2})$ by (2). Multiplying by $2\sqrt{s}$ gives an unbounded axial frame derivative in both cases, hence unbounded $\mathcal R_1$ at every fixed scale.

These are finite-order kinematic tests. A logarithmic derivative bound into a flat plateau would be different: a uniform first-derivative bound proportional to the local tensor norm would propagate zero by Grönwall's inequality along spatial curves. No omitted-term estimate is supplied by smallness alone; (7) is a necessary error scale, not a comparison with a computed effective-theory remainder.

### 5.3 Stresses and global geometry

At an axial point with $p\ne0$, $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$. One sign violates the null energy condition (NEC); the weak, dominant and strong energy conditions (WEC, DEC, SEC) also fail: WEC and SEC imply NEC by timelike limits, and DEC implies WEC. Such a point exists for each wall by Appendix A.1. “Fails” means failure somewhere, not for every observer. The cosmological term drops out on null vectors.

| Tensor on each nontrivial example | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Geometric total $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ specified only by trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independently postulated $T^{\rm add}$ with affine trace | unknown | unknown | unknown | unknown |
| Classical radial scalar, minimal, off shell | holds | potential dependent | potential dependent | potential dependent |
| Same, on shell: $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Classical radial scalar with curvature improvement, unspecified data | unknown | unknown | unknown | unknown |
| Positive improvement on shell under (8), or negative improvement on shell for §5.1's rational powers only: $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

The minimal scalar has $T^{\phi_*}(N,N)=(N\phi_*)^2$ for null $N$; constant fields of either potential sign illustrate the other tests. The rows concern separate tensors when defined, not a simultaneous solution or a state on a rough wall. At $\Lambda=0$, $G-\kappa T^Q$ is a geometrized **residual tensor**, not realized matter. Even if $T^Q$ were conserved, conservation of the residual by Bianchi would not realize it. Residual NEC in a violating direction requires $\kappa T^Q(N,N)\le G(N,N)<0$, not a tensor norm bound.

**Domain.** On the full $\mathbb R^4$ chart $g^{tt}=-1$ and every future causal curve has $|d\mathbf x/dt-b\hat x|\le1$. **For bounded shift**, in particular every §1 wall, this gives a spatial limit at any finite endpoint in $t$, allowing continuation. Thus the full slices are Cauchy. The weaker hypotheses of the completeness theorem below do not alone imply this: for $b(s)=s$ in unit lengths, the axial null curve $x=\tan t$ escapes at $t=\pi/2$ and misses later slices. This is not a §1 wall.

A finite time cut extends in the full chart and can destroy completeness even on the central timelike geodesic. On a flat plateau $G=0$ satisfies all four non-strict tests and $D=0$ for $m=n=0$, but in the full wall (1) forces a nonzero sample in the transition. Even two distinct angular values of $u$ per sphere can be fitted by $m,n$; they do not test the three-angle relation. Global hyperbolicity alone does not decide affine completeness.

#### Completeness and finite contact

**Theorem (analytical).** For the metric of §1 on all of $\mathbb R^4$, assume only $b\in C^2([0,\infty))$ and $b(0)=0$. All geodesics are affine complete in both directions **iff** $|b(s)|<1$ at every finite $s\ge0$. Timelike completeness alone is equivalent to the same condition. Neither a uniform gap nor any tail or monotonicity condition is needed. Without the center condition, even a constant unit shift is flat and complete.

**Transverse escape.** Assume strict subunit shift. Write $\mathbf y_\perp=(y,z)$ and $\Pi_x=\dot x-b\dot t$. The conserved quantities $E_{\rm geo}=-g(\partial_t,\dot\Gamma)=\dot t+b\Pi_x$ and $\varepsilon_{\rm geo}=g(\dot\Gamma,\dot\Gamma)$ give

$$
\begin{aligned}
\dot x^2+(1-b^2)|\dot{\mathbf y}_\perp|^2
 &=E_{\rm geo}^2+(1-b^2)\varepsilon_{\rm geo},\\
|\dot{\mathbf y}_\perp|^2
 &=\varepsilon_{\rm geo}+E_{\rm geo}^2-2bE_{\rm geo}\Pi_x-(1-b^2)\Pi_x^2.
\end{aligned} \tag{9}
$$

On approach to a putative finite affine endpoint, $\dot x$ and hence $x$ are bounded, and $|\dot{\mathbf y}_\perp|^2\le C_3(1+|\Pi_x|)$. On $|\mathbf y_\perp|\le1$ in fixed length units, the bounded spatial region has a uniform positive gap by compactness. There (9) and $(1-b^2)\dot t=E_{\rm geo}-b\dot x$ bound all velocities, hence accelerations by stationarity.

The Lagrangian $g(\dot\Gamma,\dot\Gamma)/2$ gives $\dot\Pi_x=-2xp\dot t\Pi_x$ and $\ddot{\mathbf y}_\perp=-2\mathbf y_\perp p\dot t\Pi_x$. Choose a smooth vector $\mathbf V_\perp(\mathbf y_\perp)$ zero near zero and equal to $\mathbf y_\perp/|\mathbf y_\perp|^2$ for $|\mathbf y_\perp|\ge1$. Outside the core $\mathbf V_\perp\cdot\mathbf y_\perp=1$ cancels the entire force in the derivative:

$$
\begin{aligned}
\Pi_*&=\Pi_x-x\mathbf V_\perp\cdot\dot{\mathbf y}_\perp,\\
\dot\Pi_*&=-\dot x\mathbf V_\perp\cdot\dot{\mathbf y}_\perp
 -x(D\mathbf V_\perp\,\dot{\mathbf y}_\perp)\cdot\dot{\mathbf y}_\perp.
\end{aligned}
$$

The vector and its Jacobian are bounded; inside the core all terms are bounded separately. Thus everywhere $|\dot\Pi_*|\le C_4(1+|\Pi_x|)$ and $|\Pi_x-\Pi_*|\le C_5\sqrt{1+|\Pi_x|}$. Absorbing half of $|\Pi_x|$ gives $|\Pi_x|\le2|\Pi_*|+C_6$. Grönwall in either direction bounds $\Pi_*$, hence all velocities by (9) and $\dot t=E_{\rm geo}-b\Pi_x$. Positions stay bounded too, so the geodesic ODE continues in a compact region of phase space. This includes spacelike and zero-energy data. A proper connected same-dimensional $C^2$ isometric extension would admit a short geodesic from the open image to a boundary point in a convex normal neighborhood, contradicting completeness and uniqueness.

**First contact.** Otherwise let $a_c>0$ be the first radius with $|b(a_c^2)|=1$, reflecting $x,b$ together to make $b(a_c^2)=1$. The rotation-fixed axis is totally geodesic by uniqueness. Where $|b|<1$ its future null branches have $\dot x=\pm E_{\rm geo}$ and $\dot t=E_{\rm geo}/(1\pm b)$ for $E_{\rm geo}>0$, by the null and Killing equations. From the center take $x=-E_{\rm geo}\lambda$. As $\lambda\uparrow a_c/E_{\rm geo}$, $0<1-b(x^2)\le C_7(x+a_c)$ by local Lipschitz continuity, so $t\to+\infty$ in finite affine length. Moreover

$$
l=\frac{E_{\rm geo}}{1-b}(e_0-e_1),\qquad
R_{ll}=-4E_{\rm geo}^2\frac{d}{ds}\frac1{1-b(s)}.
$$

The reciprocal diverges on a finite squared-radius interval, so its derivative is unbounded along a sequence approaching contact. This precludes regular continuation of **this geodesic** in a $C^2$ extension even for tangency or infinite-order contact. It does not establish a signed limit, blowup in the frame of §2, achronality, or global inextendibility on the incomplete branch.

**Timelike test.** Launch a unit timelike geodesic from the center along the negative axis with $E_{\rm geo}>1$. In proper time, (9) gives

$$
\dot x=-\sqrt{E_{\rm geo}^2-1+b^2},\qquad
\dot t=\frac{E_{\rm geo}-b\dot x}{1-b^2}.
$$

The sign cannot change. The geodesic approaches $-a_c$ to the future and $+a_c$ to the past, each within proper time $a_c/\sqrt{E_{\rm geo}^2-1}$. At both ends the numerator tends to $2E_{\rm geo}$ and $1-b^2\le C_8(a_c-|x|)$, so $|\dot x|\le E_{\rm geo}$ implies $|t|\to\infty$. By §2 the Ricci contraction is $-2F+4p\dot t\Pi_x$. Here $F$ stays bounded, $(1-b)\dot t\to E_{\rm geo}$ and $\Pi_x/\dot t\to-1$. Thus the same unbounded derivative $p/(1-b)^2$ obstructs $C^2$ continuation of this geodesic at either end. This is not a statement about every launch: the center admits a stationary timelike geodesic at $E_{\rm geo}=1$. $\square$

**Extension of the spacetime.** In the strict subunit case the shift is bounded, so the full spacetime is globally hyperbolic as above, time-oriented by $e_0$, at least $C^2$ and timelike complete. By Galloway, Ling and Sbierski [22, Theorem 1] it admits no proper connected same-dimensional **continuous** Lorentzian extension. This stronger conclusion does not follow from that theorem for a finite time cut or for a first-contact wall.

**Comparison.** In Natário [18, §3] the null speed relative to the flow is one and Eulerian energy times $1+\mathbf X\cdot\mathbf n$ is conserved. Here $\mathbf X=b\hat x$, so for $\mathbf n=-\hat x$ that energy is $E_{\rm geo}/(1-b)$. His stationarity criterion requires a timelike Killing field, unlike §1. Müller and Weiskopf [19, (5)–(7)] distinguish the everywhere regular comoving frame (our §2 after translation, light speed one) from a **laboratory** static frame requiring $|vf|<1$, not $|v(f-1)|<1$. In the reflection-symmetric $2+1$ metric of Barceló et al. [20, (4)–(9)], their $v=-b$, their conserved energy is $-E_{\rm geo}$ and their affine parameter is not our $\sigma$. They already obtain logarithmic time at finite affine approach to a simple axial crossing. Here radiality controls transverse escape and the reciprocal derivative tests even degenerate contact. In [21, Theorems 2.1, 3.2] bounded lapse and shift and complete uniformly controlled slices give global hyperbolicity; the sufficient future causal completeness test additionally uses time-integrable bounds on the lapse gradient and extrinsic curvature. Our §1 walls have unit lapse but nonzero time-independent extrinsic curvature somewhere, precluding the latter uniform integrable bound.

McMonigal, Lewis and O’Byrne [23, “Horizons”, (14) and the following timelike normalization] already discuss massive particles approaching the null horizon and divergence of $dt/d\lambda$ for their trajectories. For constant $v>1$ their interior quartic gives $|b|=v(\sqrt s/R_{\rm wall})^4$ and contact at $R_{\rm wall}/v^{1/4}$, with $R_{\rm wall}$ their bubble radius. Their coordinate speed is in the laboratory, not the comoving proper-time derivative above. We use neither their outer join nor a particular flight history.

González-Díaz [24, §II] uses the same static factor $1-v_0^2(1-f)^2=1-b^2$ on the axis. After the four-dimensional expression (2.10), the Kruskal construction (2.14)–(2.15) explicitly returns to the **two-dimensional** metric (2.6). Its intrinsic Ricci tensor is proportional to its metric, so its null contraction vanishes. An extension there would not establish continuation through the four-dimensional $R_{ll}$ divergence above.

#### Direction and detours

For nondecreasing $0\le b<1$, the left axial null line is achronal: $t+\int_0^x[1-b(\zeta^2)]^{-1}d\zeta$ is constant there but increases strictly along future timelike curves since $dx/dt>b(s)-1\ge b(x^2)-1$. This includes the small bump: on its fixed compact interval the original slope has positive minimum and the change is $O(\epsilon^3)$ in unit lengths.

**Tangency is not a shortcut criterion.** In unit lengths let $b=1-(1-s)^2/(1+s)^3$. This smooth §1 wall has $p=(1-s)(5-s)/(1+s)^4$. At the first contact $s=1$ the axial Killing orbit is null and complete: $\nabla_{\partial_t}\partial_t=-\nabla(g_{tt})/2=0$ there and $t$ spans $\mathbb R$. By contrast the approaching left ray from the center has $R_{ll}=-4E_{\rm geo}^2(1+s)^2(5-s)/(1-s)^3$ and finite affine length. It is achronal **inside the cut** $s<1$ by the preceding monotonicity argument. The metric extends across that sphere at finite $t$, but the ray escapes to infinite $t$.

In the **full spacetime**, travel from the center to $x=2$ at $dx/dt=b+1/2$, take a semicircle of radius 2 at Euclidean speed less than $1-b(4)=9/125$, then go from $x=-2$ to a target $-1<x<0$ at the same axial prescription. These legs are timelike by the speed inequality with strict sign; at fixed positive arc speed the time is uniformly bounded since $b\ge0$. Direct null time diverges as the target tends to $-1$, so there is time to wait there along $\partial_t$. The ray is not achronal in this extension of the cut. The rational tail has bounded spatial jets through four and $p(0)=5$ gives a unit-scale curvature floor of 5, so §5.2's three tests can all be made small by dilation.

The **right-going** full geodesic is not achronal for any nonconstant $0\le b<1$ with $b(0)=0$. Take $y=\epsilon_* f_*(x)$, $z=0$ with an even, compactly supported $C^1$ ramp $f_*$, one through $|x|=N_*$ and decreasing to zero by $2N_*$. Set $Q_*(s)=b(s)/(1+b(s))$. The positive null slope $t_x=dt/dx$ solves $(1-b^2)t_x^2+2bt_x=h_\perp$, where $h_\perp=1+\epsilon_*^2(\partial_x f_*)^2$. At fixed $s$ its value at $h_\perp=1$ is $1-Q_*(s)$ and its derivative in $h_\perp$ is $1/(2\sqrt{b^2+(1-b^2)h_\perp})\le1/2$. Taylor expansion in $s=x^2+\epsilon_*^2 f_*^2$ therefore bounds the travel-time change between the support endpoints by

$$
\Delta t\le\epsilon_*^2\left[\frac12\int(\partial_x f_*)^2dx
 -\int Q_*'(x^2) f_*^2dx+2N_*\epsilon_*^2\sup |Q_*''|\right],
$$

where the supremum is over $[0,4N_*^2+\epsilon_*^2]$. Integration by parts separately on both half-axes gives

$$
\int Q_*'(x^2) f_*^2\,dx
=\int Q_*(x^2)\left(\frac{f_*^2}{2x^2}-\frac{f_*\partial_x f_*}{x}\right)dx.
$$

The boundary term vanishes since $Q_*(x^2)=O(x^2)$. Both summands are nonnegative and the first has a fixed positive contribution away from zero for large $N_*$. Scaling a fixed ramp costs $O(1/N_*)$ in the first integral of the time bound. Fix large $N_*$ first, then small nonzero $\epsilon_*$. The earlier null arrival permits a slight increase of $t_x$ to make the detour timelike, with time left to wait at the endpoint since $\partial_t$ is timelike.

**Finite chirp shortcut.** For §4.1 in unit lengths, the loss relative to $s/(1+s)$ is at most $\pi^2s^3/[2(1+s)^{5/2}]\le\pi^2/2^{7/2}<1$ through one and $2/[s(1+s)^{5/2}]$ thereafter. Thus $0\le b<1$, with $b\ge1/2-2/2^{7/2}>1/4$ for $s\ge1$. It is nonmonotone: $p(0)=1$ but at $s=1/\sqrt2$, $(1+s)^{9/2}p=(1+s)^{5/2}-\pi(1+\sqrt2)+7/2<0$. Direct differentiation gives $|p|\le8+2\pi<15$, $|q|\le2+16\pi+4\pi^2+63/2<125$, hence $|Q_*''|\le|q|+2p^2<600$.

Take $N_*=8$, $\epsilon_*=10^{-3}$ and use $1-3v_r^2+2v_r^3$ on each ramp, $v_r=|x|/N_*-1$. The cost is $6/(5N_*)=3/20$ by integrating the squared derivative. Since $Q_*>1/5$ for $s\ge1$, the two plateaus $1\le|x|\le8$ give gain at least $\int_1^8 dx/(5x^2)=7/40$. Thus $\Delta t\le10^{-6}(3/20-7/40+9600\cdot10^{-6})=-1.54\times10^{-8}$. Increasing the null slope by $10^{-10}$ over 32 units leaves at least $1.22\times10^{-8}$ to wait. This proves a shortcut on one right segment, not optimality or a result on the chirp's left line.

**Stronger margin and a bounded-derivative variant.** On $0\le x\le16$ change variables in the displaced $Q_*$ integral to $r_*=\sqrt{x^2+\epsilon_*^2 f_*^2}$. It increases from $\epsilon_*$ to 16 with $0<dr_*/dx\le x/r_*\le1$ for $x>0$; on the ramp $x\ge8$ and $|\partial_x f_*|\le3/16$. Compared to the undisplaced integral, the lost central interval costs at most $\epsilon_*^3/3$ since $Q_*(r_*^2)\le r_*^2$. On $1\le r_*\le8$ the excess Jacobian is $(1-\epsilon_*^2/r_*^2)^{-1/2}-1\ge\epsilon_*^2/(2r_*^2)$. Doubling and subtracting the ramp cost and the same added slope gives a waiting margin of at least

$$
\epsilon_*^2(7/40-3/20)-2\epsilon_*^3/3-32\cdot10^{-10}
=2.11333\ldots\times10^{-8}.
$$

This bound needs no Taylor remainder. Multiply **only** the oscillatory addition of §4.1 by a smooth cutoff in $[0,1]$ equal to one through $s=257$ and zero from $258$ in unit lengths. The entire detour ($s\le256+10^{-6}$), nonmonotonicity and central slope are unchanged, and the shift stays between the original and rational profiles. The rational tail now gives bounded spatial jets through four; the unit-scale curvature floor is at least one. On dilating all coordinates by $\ell$ the segment runs from $-16\ell$ to $16\ell$, the displacement is $10^{-3}\ell$ on the plateau and the time margin scales by $\ell$. This modified wall passes all three tests for sufficiently large $\ell$; the uncut chirp still fails.

#### Integral versus mean

Return to a **nonconstant §1 wall** with nondecreasing $0\le b<1$ on the full spacetime. Strict negativity below uses $p>0$ somewhere; $b\equiv0$ satisfies the relaxed completeness hypotheses but gives zero integral. On the left line choose affine length units, $x=-E_{\rm geo}\lambda$ with $E_{\rm geo}>0$ and $l=E_{\rm geo}(e_0-e_1)/(1-b)$. Put $F_*(\sigma)=[1-b(\ell^2\sigma)]^{-1}$, $H_*=F_*-F_*(0)$, $X_*=E_{\rm geo}a_\lambda/\ell$, and $A_*(X_*)=\int_0^{X_*} F_*'(v_*^2)\,dv_*$, with $F_*'$ in $\sigma$. Then $R_{ll}=-4E_{\rm geo}^2p/(1-b)^2=-4E_{\rm geo}^2F_*'(\sigma)/\ell^2$. Thus

$$
\mathcal I_\lambda:=\int_{-a_\lambda}^{a_\lambda}R_{ll}\,d\lambda
=-\frac{8E_{\rm geo}}{\ell}A_*(X_*),\qquad
\frac{\mathcal I_\lambda}{2a_\lambda}
=-\frac{4E_{\rm geo}^2}{\ell^2}\frac{A_*(X_*)}{X_*}.
$$

Under positive rescaling of $\lambda$ by a factor, the energy and fixed-segment integral scale by its inverse, the mean by its inverse square. Divide by $\kappa$ for total stress only; neither quantum nor residual averages follow.

Integrating $dH_*(v_*^2)/(2v_*)$ and $2v_*\,dA_*(v_*)$ by parts gives

$$
A_*(X_*)=\frac{H_*(X_*^2)}{2X_*}+\frac14\int_0^{X_*^2}\frac{H_*(\sigma)}{\sigma^{3/2}}\,d\sigma,
$$

$$
H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*}A_*(v_*)\,dv_*.
$$

Here $H_*(v_*^2)=O(v_*^2)$ at zero. Subtracting 1 instead of $F_*(0)$ works there **only** because $b(0)=0$; a tail test from 1 is insensitive to this constant.

* The unnormalized geometric ANEC integral is finite (and strictly negative) **iff** $\int_1^\infty H_*(\sigma)\sigma^{-3/2}d\sigma<\infty$; otherwise it diverges to $-\infty$. Necessity follows by nonnegativity. For sufficiency, the integral from $S$ to $4S$ dominates $H_*(S)/\sqrt S$ by monotonicity, so the boundary term vanishes.
* The mean has finite limit $-4E_{\rm geo}^2a_*/\ell^2$ **iff** $F_*(\sigma)/\sigma\to a_*$ finite. Indeed if $A_*(X_*)=a_*X_*+o(X_*)$, the second identity gives $H_*(X_*^2)=a_*X_*^2+o(X_*^2)$. Conversely $H_*(\sigma)=a_*\sigma+o(\sigma)$ gives $a_*X_*/2+o(X_*)$ from each term of the first identity by bounding the error beyond a fixed cutoff. This equivalence needs no monotonicity.

**Sharp examples.** For $F_*=(1+\sigma)^\beta$, $\beta>0$, the integrand of $A_*$ is $\beta(1+v_*^2)^{\beta-1}$, integrable exactly for $\beta<1/2$. At equality $A_*=\tfrac12\operatorname{arsinh}X_*$; above it $A_*\sim\beta X_*^{2\beta-1}/(2\beta-1)$ by power comparison. The mean is therefore zero in the limit for $\beta<1$, **even with divergent integral** for $1/2\le\beta<1$, and diverges negatively for $\beta>1$. At $\beta=1$ (rational wall), $A_*=X_*$, so the integral is $-8a_\lambda E_{\rm geo}^2/\ell^2$ and the mean is $-4E_{\rm geo}^2/\ell^2$ at every length. The compact bump changes the integral by a bounded amount and the mean by $O(1/a_\lambda)$ since $1-b$ stays positive on its support.

Even a bounded contraction need not have a limiting mean: $F_*=1+\sigma[2+\sin\log(1+\sigma)]$ has $2-\sqrt2\le F_*'\le2+\sqrt2$, but $F_*/\sigma$ oscillates. Both this example and every fixed power pass §5.2's three tests together at sufficient dilation: derivatives of order $i=1,\ldots,4$ of $1/F_*$ in $\sigma$ are $O(\sigma^{-1-i})$ here (differentiate $F_*(1/F_*)=1$ using $F_*^{(i)}=O(\sigma^{1-i})$), and $O(\sigma^{-\beta-i})$ for powers. Thus spatial derivatives through four are bounded and $\ell^2\mathcal R_0\ge\ell^2p(0)>0$.

For $b=1-\exp(-\sigma^2)$ even $(1-b^2)^{-1}=\exp(\sigma^2)/(1+b)$ and $p/(1-b^2)=2\sigma/[\ell^2(1+b)]$ grow faster than linear in $\sigma$ and faster than a constant, respectively. Yet all these subunit examples are complete, with achronal left lines. Here $F_*=\exp(\sigma^2)$ and $A_*(X_*)=\int_0^{X_*}2v_*^2\exp(v_*^4)\,dv_*\sim\exp(X_*^4)/(2X_*)$ by derivative comparison. Both integral and mean diverge negatively. Positive-order spatial derivatives through four are polynomials times a decaying exponential in unit lengths. Though $p(0)=0$, $R_{0313}$ at $\sigma=1$ gives $\ell^2\mathcal R_0\ge2/\exp(1)$. Sufficient dilation thus passes all three tests simultaneously. Global frame control does not bound the boost $E_{\rm geo}F_*$.

**Incomplete examples.** For either monotone $-2$ compact transition, at $x=\ell\sqrt{3/2},\,y=z=0$ the null Killing orbit of $\mathcal T=\partial_t=e_0+e_1$ satisfies $\nabla_{\mathcal T}\mathcal T=b_x\mathcal T$ by $\nabla_{\mathcal T}\mathcal T=-\nabla(g_{tt})/2$. Here $b_x=2xp<0$, so the affine increment is proportional to $e^{b_xt}dt$, integrable at future infinity. On that entire fixed-$x$ plane $b\le-1$, so future timelike crossings require $dx/dt<0$: the orbit is achronal. Its Ricci contraction $4p$ becomes proportional to $4p e^{-2b_xt}$ on the affine tangent and diverges at the finite end. This excludes a regular $C^2$ continuation of that geodesic, not every extension of the spacetime. By contrast replacing $-2$ by $0<|L|<1$ on either transition makes $(1-b^2)^{-1}$ uniformly bounded and gives completeness by the preceding argument, excluding a proper connected same-dimensional isometric extension of the corresponding regularity. For increasing shifts the same left-going achronality test works; for decreasing ones reflect $x$ and use the right-going ray.

For the §1 sine tail at $x=\ell\sqrt\pi$, $y=z=0$, $b=1$, $p=1/(\pi\ell^2)$, so $\mathcal T=e_0-e_1$, $b_x>0$: the analogous orbit is past incomplete with affine Ricci divergence from $-4p$. It is **not** achronal. A future timelike path can travel along increasing $x$ to the sphere $s=5\pi\ell^2/2$, traverse it slowly to the opposite pole since $|b|<1$ there, and return along increasing $x$ to the starting spatial point (on axial legs take $dx/dt=b+1/2$). Global inextendibility of these incomplete examples is not established. Equation (1) needs neither completeness nor an averaged energy hypothesis.

### 5.4 Prior work and scope

Rodal [5] gives the closest invariant calculation. In the preprint (3), (9)–(12), his $G,r_1,I$ are $-R,J-R^2/4,C^2$, with **no** extra $1/4$ in $r_1$. Specialize (16) and the published Appendix A (A1)–(A5) to constant velocity: $f_{ti}=-vf_{Xi}$ in laboratory coordinates, so $vf_i=b_i$ and $v(vff_{Xi}+f_{ti})=b\,b_{xi}$. For example, the last two negative Hessian groups of (A5), including the prefactor, give $-(b_{zz}-b_{yy})^2-4b_{yz}^2-b_{xz}^2-b_{xy}^2=-16s(s-u)q^2$ on the meridian, affine in $u$. These substitutions apply beyond the illustrated $\tanh$ profile (18), which lacks the exact flat ends required by §4.3. The $h=0$ projection follows readily from such expressions and nontriviality; the step here is the vanishing-endpoint flux for arbitrary constant $h$ and the compact error estimates. Mattingly et al. [6] also compute constant-speed invariants; Varieschi and Burstein [7] instead vary a Weyl action and obtain a Bach tensor equation.

Lobo and Visser [8] give the Eulerian density and Einstein components: relabeling their travel axis $z$ and using $vf'(\sqrt s)/\sqrt s=2p$ reproduces the off-diagonal covariant frame entry $G_{01}=2p$ on the axis; raising the time index gives $G^0{}_1=-2p$. Santiago, Schuster and Visser [9] discuss Alcubierre NEC violation and a broader localized warp-drive argument; the present axial test needs no spatial falloff of curvature. Rodal [10] reports a type-IV axial cut for his profile, not a theorem on flat plateaus. Appendix A addresses circularity [11,12].

Pfenning and Ford [13] use a locally flat quantum inequality and a wall approximation to estimate thickness and negative energy. Hiscock [14] uses a stationary asymptotically empty state in two dimensions; (21)–(22) alone use singular coordinates, while (23)–(24) test the freely falling divergence at a superluminal horizon. Finazzi, Liberati and Barceló [15] instead find growing white-horizon stress in a dynamical $1+1$ model. No horizon, superluminal speed or sampling inequality enters (5). The comparison is limited, not a priority claim. Time dependence changes the frame derivatives and (4); no result here covers pulses, non-unit lapse, non-flat spatial slices or non-radial shifts.

## 6. Verification boundary

**Public reduced statement and solution.** The [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) supplies [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean), [Main](../proofs/alcubierre-mode-trace/src/Main.lean), `src/Statements.lean` (imports Mathlib), the toolchain, Lake file, lock, comparator configuration, checksums and [receipt](../proofs/alcubierre-mode-trace/receipts.json). The seven public input hashes agree with the export map. Challenge and Main share the first 73 lines: `mode`, `Wall` (two-sided `HasDerivAt` including zero), `restPossible`, `riemSq`, `ricSq`, `scalar`, `density`, `boxR`, `residual`. These are the formulas in Appendix A and (2)–(4), **not** tensor definitions in Lean.

`WarpSource.subvacuum_and_source_obstruction` (Challenge 75–88, Main 260–277) asserts the mode neighborhoods and positive integral, existence of the **unit-scale** $0$ and $-2$ plateaus, then for every wall the changing-interval consequences, scalar drop and coefficient-dependent (1). The challenge ends the specification with `sorry`; Main supplies the proof. Plain receipt 114 records `accepted`, exit 0, reported `nanoda` and `lean-default`. The first two digests below are its source bindings; the last identifies the export record itself.

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |
| `receipts.json` (export record) | `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` |

`comparator.json` selects that single target from Challenge and Main, enables Nanoda and allows `Classical.choice`, `Quot.sound`, `propext`. The toolchain is `leanprover/lean4:v4.35.0`. Mathlib's resolved `rev`, Lake request and export HEAD all equal `56a005855ea17e0b0958f73ec801ae140b0a1679`; the [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) also pins eight inherited packages. Its `inputRev` is the tag `v4.35.0`, not the Lake request string. Preserve the historical manifest warning: agreement at export does not attest to the historical cache. See the [replay guide](../proofs.md) for isolated comparison, not a manifest update. Raw attempt logs and historical build environment are internal-only, not replayable from this export. This is neither a fresh independent replay nor a paranoid check.

**Chronology (UTC).** The [historical report](radial-trace-obstruction.review3.md) records partial attempts 144–145, refuted strategy 146 and submitted proof 147 on 11 December 2026, followed by plain receipt 114 (23:42:25–23:43:40). The [public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) on 12 December exposed Challenge and Main together, not a separately timestamped prior commitment to the statement. Both match the later pinned export. The export does not authenticate the internal attempt sequence.

[Manuscript order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) (SHA-256 prefixes): [8156af88](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/radial-trace-obstruction.md) → [a7debb75](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/radial-trace-obstruction.md) → [176cf824](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/radial-trace-obstruction.md) with companion script (all 12 December) → [8ef1579d](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9/research/papers/radial-trace-obstruction.md) (28 December) → [25c607d4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b9f894f97f498e77a79000a5f2fc3dac81610b85/research/papers/radial-trace-obstruction.md) → [4f92fd7a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b3d5cd406d70d2a112d0d920fd48eb7ab558eba8/research/papers/radial-trace-obstruction.md) (both 29 December) → [076731c3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a9265d9a8f5768940142d065d687b75aa542bb05/research/papers/radial-trace-obstruction.md) (30 December) → [178eda6b](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/c4791a83208c4a302c9ba37fe87ac5a61f93d8fe/research/papers/radial-trace-obstruction.md) (31 December, [parent](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/d0988fe5a26e1124ba2783f45167aae438bcd5f2/research/papers/radial-trace-obstruction.md) still v7) → [ab351795](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/257141fcadddf86098e14b18228a30fce1552a31/research/papers/radial-trace-obstruction.md) (31 December, [parent](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/bb2b9a669f047d98537fd69a1c664a0b3a091d0c/research/papers/radial-trace-obstruction.md) still v8) → [890e812636c6](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers/radial-trace-obstruction.md) (1 January 2027, [parent](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85/research/papers/radial-trace-obstruction.md) still v9) → this revision (v11).

The [initial](radial-trace-obstruction.review.md), [correctness](radial-trace-obstruction.review2.md) and [physics](radial-trace-obstruction.review3.md) reports concern v1. Both roles held submission on v4 ([4](radial-trace-obstruction.review4.md), [5](radial-trace-obstruction.review5.md)), v5 ([6](radial-trace-obstruction.review6.md), [7](radial-trace-obstruction.review7.md)), v6 ([8](radial-trace-obstruction.review8.md), [9](radial-trace-obstruction.review9.md)), v7 ([10, §8](radial-trace-obstruction.review10.md#8-independent-runnable-calculation), [11, §7](radial-trace-obstruction.review11.md#7-independent-runnable-calculation)), v8 ([12, §7](radial-trace-obstruction.review12.md#7-independent-runnable-calculation), [13, §8](radial-trace-obstruction.review13.md#8-independent-runnable-calculations)), v9 ([14, §7](radial-trace-obstruction.review14.md#7-independent-runnable-calculation), [15, §8](radial-trace-obstruction.review15.md#8-independent-runnable-calculations)) and v10 ([16, §7](radial-trace-obstruction.review16.md#7-independent-runnable-calculation), [17, §8](radial-trace-obstruction.review17.md#8-independent-runnable-calculations)). The v8 pair includes independent coordinate calculations and finite-path checks with runnable source and reported output. These are agent assessments, not peer review; no verdict transfers. The [six-draft register](../../logs/002-six-draft-review.md) does not authenticate the original external assessment. Separate same-byte correctness and physics checks, clean comparator replay on unchanged inputs recording package and checker revisions and warnings, and human QFT-on-curved-spacetime specialist review of states, subtraction, scales and omitted terms remain necessary before submission.

**Companion calculation.** From the repository root, `python3 -I research/alcubierre/verify_p05_invariants.py` uses the standard library and needs the two exported Lean files. Isolated mode ignores `PYTHONOPTIMIZE`; do **not** add `-O` or `-OO`. [Script](../alcubierre/verify_p05_invariants.py) SHA-256: `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f`. **Discard output with assertions disabled:** Python removes `assert` comparisons, including digest tests, but leaves success messages. The script itself lacks a guard. Even with assertions enabled, neither its header nor its final “EXACT” label accurately describes all checks. This is a scope correction from source inspection, not a code change or new execution:

* `verify_metric_and_obstruction` differentiates the full coordinate metric using $\partial_i b=2x_ip$ and successive jets, forms Christoffels and curvature, transforms all four slots and contracts with signature signs. It compares the independent meridian entries, scalar contractions, divergence-form box, density, axial block, null contractions, quadratic coefficients, (5), rational samples and Frobenius coefficient using exact polynomial or rational arithmetic. The $10^6\ell_P$ benchmark (a microscopic length) and mode substitution are **floating-point samples**, not symbolic integration or a normalization check.
* `verify_p05f_extensions` checks polynomial identities including (6) after clearing $b$, the matrix algebra, selected coefficient cases, the jet **at** $s_0$ and the shifted square. It does not establish endpoint limits, matrix uniqueness, bump support, the tail or the compact remainder.
* `verify_p05g_and_p05b1` checks alternation at three points, the polynomial integrals and selected constants exactly. It samples oscillatory derivatives at $100,10000$ in floating point. It does not prove minimax optimality, the general inequalities, first-hit existence or asymptotics. `verify_lean_hashes_match_paper` compares two source digests, not proof validity.

The script does not check (8), (9), continuation, achronality or the finite travel-time bound. Neither the metric bridge nor §§4–5, the circularity argument, or a quantum interpretation of the mode is certified by receipt 114.

## Appendix A. Additional bundled conjuncts in receipt 114

The frozen theorem also includes the unit-scale plateau existence described in §1 and the two statements below. Their witnesses need not coincide with those of (1) or the scalar drop.

### A.1 Equatorial density and axial Einstein block

For every wall and every $0<s_1<s_2$ with $b(s_1)\ne b(s_2)$, the mean value theorem gives $r\in(s_1,s_2)$ with $p(r)=(b(s_2)-b(s_1))/(s_2-s_1)\ne0$. Such intervals exist by continuity at zero and the nonzero tail. The frame calculation gives $G_{00}=-(s-u)p^2=:\rho(s,u)$, so

$$
\rho(r,0)\le -s_1\left(\frac{b(s_2)-b(s_1)}{s_2-s_1}\right)^2<0.
$$

On the **axis** at that same squared radius, the mixed Einstein tensor $G^a{}_b$ has a decoupled $(0,1)$ block with rows $(0,-2p)$ and $(2p,0)$. The real eigenvector equations $-2p v^1=\lambda_G v^0$, $2p v^0=\lambda_G v^1$ imply $2p((v^0)^2+(v^1)^2)=0$, impossible for $v^0\ne0$. Thus no timelike eigenvector exists there; the pair $\pm2ip$ with real transverse block gives Hawking–Ellis type IV at $p(r)\ne0$. The density bound is **equatorial**, not at that axial point, and neither assertion identifies the witness of (1).

Martín-Moruno and Visser [11] start their on-axis type-I computation with a circular block metric. In cylindrical coordinates $(t,x,\varrho,\phi)$ with $s=x^2+\varrho^2$, the Killing one-forms $\mathcal T^\flat=(b^2-1)dt-b\,dx$ and $Z^\flat=\varrho^2 d\phi$ satisfy

$$
\mathcal T^\flat\wedge Z^\flat\wedge d\mathcal T^\flat
=2\varrho^3(1+b^2)p\,dt\wedge d\phi\wedge d\varrho\wedge dx.
$$

This is nonzero arbitrarily close to a changing axial point even when $|b|<1$, violating the neighborhood condition [12, (1a)]. Vanishing on the axis alone does not restore the hypothesis.

### A.2 Independent scalar mode conjunct

An independent conjunct concerns only the scalar mode function (named `mode` in `Challenge.lean`)

$$
\mathcal{M}_{a,\varphi}(\vartheta)=\frac{a^2-a\cos(\vartheta-\varphi)}{1+a^2/2}.
$$

For every $0<a<1$ and real $\varphi$, $\mathcal M_{a,\varphi}<0$ and $\mathcal M_{a,\varphi+\pi}>0$ near the **same** phase $\vartheta=\varphi$, by evaluation and continuity. Integrating the cosine gives $\int_{\varphi}^{\varphi+2\pi}\mathcal M_{a,\varphi}\,d\vartheta=2\pi a^2/(1+a^2/2)>0$; the frozen conclusion is positivity, not the value. The phase is unrelated to the polar angle.

Compare only the interference signs in Kuo and Ford [16]. For their flat vacuum-plus-two-particle state put $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$. Substituting (2.12)–(2.14) into the intermediate line of (2.16) gives $2K_{00}^{\rm KF}\mathcal M_{a,\varphi}$, whereas its displayed final line gives $K_{00}^{\rm KF}\mathcal M_{a,\varphi}$. Both factors are positive for the mode. No absolute stress normalization or curved-wall source is inferred.

## References

1. M. Alcubierre, [*The warp drive: hyper-fast travel within general relativity*](https://arxiv.org/pdf/gr-qc/0009013), (6)–(8).
2. M. J. Duff, [*Twenty years of the Weyl anomaly*](https://arxiv.org/pdf/hep-th/9308075), (21)–(25), (30)–(31) and the field counts following (31).
3. E. Mottola and R. Vaulin, [*Macroscopic Effects of the Quantum Trace Anomaly*](https://arxiv.org/pdf/gr-qc/0604051), (3.4)–(3.6b).
4. M. Asorey, E. V. Gorbar and I. L. Shapiro, [*Universality and Ambiguities of the Conformal Anomaly*](https://arxiv.org/pdf/hep-th/0307187), (6), (9)–(10), (12)–(15).
5. J. Rodal, [*Gen. Relativ. Gravit.* **55**, 134 (2023)](https://doi.org/10.1007/s10714-023-03182-9), published online 18 November 2023 ([metadata](https://api.crossref.org/works/10.1007/s10714-023-03182-9)). [Journal Appendix A](https://link.springer.com/article/10.1007/s10714-023-03182-9), (A1)–(A5); [preprint PDF](https://arxiv.org/pdf/2512.20738v1), (3), (9)–(12), (16), (18). The journal body was unavailable for this recheck; its corresponding equations remain unchecked here.
6. B. Mattingly et al., [arXiv:2010.13693](https://arxiv.org/pdf/2010.13693), §4, (15) and discussion of invariant plots.
7. G. U. Varieschi and Z. Burstein, [arXiv:1208.3706](https://arxiv.org/pdf/1208.3706), (3)–(9).
8. F. S. N. Lobo and M. Visser, [gr-qc/0406083](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14).
9. J. Santiago, S. Schuster and M. Visser, [arXiv:2105.03079](https://arxiv.org/pdf/2105.03079), §7.1 and §7.4, (7.30)–(7.34) and subsequent localization argument.
10. J. Rodal, [arXiv:2512.18008v1](https://arxiv.org/pdf/2512.18008v1), §4.2, Fig. 6a,c and “Axis of motion cut”.
11. P. Martín-Moruno and M. Visser, [arXiv:2102.13551](https://arxiv.org/pdf/2102.13551), §3.5, (3.40)–(3.41), (3.50)–(3.53).
12. E. Babichev and J. Mazza, [arXiv:2505.08880v3](https://arxiv.org/html/2505.08880v3#S2.E1), (1a)–(1b).
13. M. J. Pfenning and L. H. Ford, [gr-qc/9702026](https://arxiv.org/pdf/gr-qc/9702026), (22)–(23), (25)–(29).
14. W. A. Hiscock, [gr-qc/9707024](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24).
15. S. Finazzi, S. Liberati and C. Barceló, [arXiv:0904.0141](https://arxiv.org/pdf/0904.0141), §IV B, (82)–(83) and following discussion.
16. C.-I. Kuo and L. H. Ford, [gr-qc/9304008](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16).
17. K. Sanders, [arXiv:2007.14311](https://arxiv.org/pdf/2007.14311#page=2), (3)–(6), classical scalar action and stress only, not the Einstein-static-universe state construction.
18. J. Natário, [gr-qc/0110086v3](https://arxiv.org/pdf/gr-qc/0110086v3#page=6), §3, p. 6 null speed and stationarity, p. 8 energy equation below Fig. 2.
19. T. Müller and D. Weiskopf, [arXiv:1107.5650v1](https://arxiv.org/pdf/1107.5650v1#page=3), §2, (1)–(7) and text after (7).
20. C. Barceló et al., [*Warp Drive Aerodynamics*](https://arxiv.org/pdf/2207.06458#page=3), §III, (4)–(9), reflection symmetry and simple axial crossing.
21. Y. Choquet-Bruhat and S. Cotsakis, [*Global Hyperbolicity and Completeness*](https://arxiv.org/pdf/gr-qc/0201057), (2.1)–(2.3), Theorem 2.1 and Theorem 3.2, pp. 2, 6.
22. G. J. Galloway, E. Ling and J. Sbierski, [*Timelike completeness as an obstruction to $C^0$-extensions*](https://arxiv.org/pdf/1704.00353v4#page=1), Theorem 1, p. 1.
23. B. McMonigal, G. F. Lewis and P. O’Byrne, [*The Alcubierre Warp Drive: On the Matter of Matter*](https://arxiv.org/pdf/1202.5708), interior shape function and “Horizons”, (14) and following massive-particle calculation.
24. P. F. González-Díaz, [*On the warp drive space-time*](https://arxiv.org/pdf/gr-qc/9907026v2#page=2), §II, (2.4)–(2.6), text after (2.10), (2.14)–(2.15), pp. 2–4.
