# A signed angular obstruction for stationary radial Alcubierre profiles

## Abstract

Consider a four-dimensional, constant-velocity Alcubierre metric with unit lapse, flat slices and a stationary comoving radial shift along one axis. The shift starts at zero and tends to a nonzero constant, with its first three squared-radius derivatives tending to zero. For the prescribed trace residual $R+cC^2+eE_4+h\Box R$ plus arbitrary terms affine in $\cos^2\theta$, the quadratic coefficient in $\cos^2\theta$ has the strict sign of $c$ on **some** sphere for every constant $c\ne0$ and arbitrary constants $e,h$. A three-angle difference isolates a square and a derivative with zero endpoint flux. This excludes an exact conformal trace equation even at weak curvature: for one real conformal scalar, $c/\ell_P^2=1/(240\pi)$, chosen net $h=0$, a rational wall of scale $10^6\ell_P$ has difference $5.53\times10^{-29}\ell_P^{-2}$ at one sphere while its global Planck-normalized curvature and first two relative derivative measures are all below $0.002$. A literal $\gamma R^2$ addition can destroy the sign, but not the exclusion. We give uniform error bounds for compact $C^4$ transitions. Neither general sources nor effective-theory truncation errors are ruled out. The archived Lean result concerns reduced formulas without $\gamma R^2$; the tensor derivation, extensions and physical application are separate.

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
| $W,\xi,Y,\mathcal E$ | Squared-radius width, unit transition coordinate, normalized shift and three-sample error supremum (§4.3) |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts and finite matter-action coefficient of $R^2$ |
| $\phi_*,\mathcal V,\xi_*$ | Additional classical radial scalar, potential and curvature coupling, distinct from the quantized fields (§5.1) |
| $H_i^{\rm sp},\mathcal R_i,d$ | Unit-profile spatial derivative bounds (including shift bound at order zero), global frame curvature derivative suprema and comparison length (§5.2) |
| $\Gamma,\lambda,E_{\rm geo},\varepsilon_{\rm geo}$ | Geodesic, affine parameter, conserved Killing energy and squared tangent norm; dots mean $d/d\lambda$ (§5.3) |
| $l,R_{ll},a_\lambda$ | Left-going axial null tangent, its Ricci contraction and positive affine half-length (§5.3) |
| $\Pi_x,F_*,H_*,A_*,X_*,\beta$ | Longitudinal momentum; inverse shift gap, its increment from the center, integrated derivative, dimensionless axial cutoff and power exponent (§5.3) |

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

**Absolute bounds for every ratio.** For $\tau\ne0$ set $\eta=\min(1/6,|\tau|/(12+169|r_\gamma|))$. Starting at $\xi=1$ move backwards to the first hit $|Y''|=\eta$. It exists: otherwise $Y'(1)=0$ gives $|Y'(\xi)|\le\eta(1-\xi)$ and $1\le\eta/2$. On the terminal interval up to this hit, $|Y'|\le\eta$ and $|Y-1|\le\eta/2$, in particular $1/2\le Y\le3/2$. Thus $|\bar A|\le12\eta+6\eta^2\le13\eta$, $16\bar T^2/3\le12\eta^2$, while at the hit $|\bar A|\ge4\eta-6\eta^2\ge3\eta$. Integrate $4\tau\bar{\mathcal F}'=16\bar T^2/3+r_\gamma\bar A^2-\bar K$ from the flat end, then $\bar A'=\bar{\mathcal F}/Y^2$ there. Both primitives vanish at $1$ and the interval has length at most one, so

$$
3\eta\le4\sup_{\rm terminal}|\bar{\mathcal F}|
\le\frac{(12+169|r_\gamma|)\eta^2+\int|\bar K|}{|\tau|}.
$$

Hence $\int|\bar K|\ge2|\tau|\eta$ in (7). This estimate degenerates as $\tau\to0$.

For $\tau=0$ put $M=\max|Y|\ge1$. Integrating the derivative of $|Y|^{7/4}$ from zero to a point attaining $M$ gives $\max |Y|^{3/4}|Y'|\ge4M^{7/4}/7$. This positive maximum is interior. There $|Y'|\ge4M/7$, $\bar A=0$ by §4.2 and $\bar K=3(Y')^4$. The fixed-sphere estimate, using $s\ge s_1$, gives $\mathcal E\ge3|c|s_1^2L^4(4/7)^4/(8W^4)$ for any $r_\gamma$. No monotonicity, absence of overshoot or sharpness of the integrated bounds is assumed.

## 5. Conformal trace corollary, limits, and comparison

### 5.1 Conformal trace corollary and physical scales

Assume a **smooth** wall spacetime and an admissible renormalized state (e.g. Hadamard) obeying the following pointwise trace prescription. The bare wall jets do not justify this assumption. Tracing $G_{ab}+\Lambda g_{ab}=\kappa(T^Q_{ab}+T^{\rm add}_{ab})$ and multiplying by $-1$ gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. Use the gravitational part of the conformal trace [2, (21)–(25), (30)–(31); 3, (3.4)–(3.6b)]:

$$
\operatorname{tr}T^Q=\frac{\hbar}{(4\pi)^2}(w_C C^2-a_E E_4+d_B\Box R),\qquad
(c,e,h)=\frac{\ell_P^2}{2\pi}(w_C,-a_E,d_B).
$$

For free massless real conformal scalars (coupling $1/6$), four-component Dirac fields and Maxwell fields, respectively,
$120w_C=N_s+6N_D+12N_v$ and $360a_E=N_s+11N_D+62N_v$.
In [3]'s notation, restoring $\hbar$ in their coefficients, $h=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$; extra background gauge terms are not assumed. The least nonempty ordinary field content gives $c=\ell_P^2/(240\pi)$ and $e=-\ell_P^2/(720\pi)$, one scalar. The theorem needs no positive lower threshold on $|c|$ or speed and postulates no variable effective Newton coupling.

**Subtraction convention.** Define $T_{ab}=-2(\delta S/\delta g^{ab})/\sqrt{-g}$. Adding $+\alpha\int\sqrt{-g}R^2\,d^4x$ to the **matter** action gives $\Delta h=-12\kappa\alpha$. Indeed under $\delta g_{ab}=2\psi g_{ab}$, $\delta R=-2\psi R-6\Box\psi$; thus $\delta S_{\rm ct}=-12\alpha\int\sqrt{-g}\,R\Box\psi\,d^4x=\int\sqrt{-g}\,\psi\,\Delta\operatorname{tr}T\,d^4x$ for compactly supported $\psi$. Integrating by parts twice gives the stated sign. Asorey, Gorbar and Shapiro [4, (6), (9)–(10), (12)–(15)] instead use a **minus** variation against the **covariant** metric and report $+12\alpha$ in their trace. Neither convention adds a literal $\gamma R^2$ to the trace.

**Which coefficient is compared?** In Duff's displayed combination [2, (21)], the Weyl term comes with $+2\Box R/3$, hence $h=2c/3$ before any additional local term in this convention. For one scalar, taking
$$
\alpha=\frac{\hbar}{2160(4\pi)^2},\qquad
12\kappa\alpha=\frac{\ell_P^2}{360\pi}=\frac{2c}{3}
$$
sets the matter contribution to zero **in the box channel**. With no separate gravitational box contribution this gives the benchmark $h=0$, not a unique scalar prediction. Here $h$ in $D$ is the **net** coefficient after bringing all terms to the same side. At fixed renormalized theory, moving a local term between matter and gravity requires a compensating change on the other side and leaves this net coefficient unchanged. Comparing different net values below compares different prescribed equations, not an observable changed by relabeling.

**Corollary.** If $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m(s)+n(s)u$, the trace equation is $D=0$. By (1) it cannot hold on every sphere for nonzero net $c$, whatever the constant Euler and box coefficients. A freely chosen quadratic angular coefficient can cancel the projection; a prescribed non-affine source need not do so. This is not a classification of nonconformal matter, a quantum state construction, or an exclusion of approximate or reduced-order solutions.

**A source test.** Take an additional stationary radial classical scalar $\phi_*(s)$ with Lagrangian $-(\nabla\phi_*)^2/2-\mathcal V(\phi_*)-\xi_*R\phi_*^2/2$. The curvature term contributes $\xi_*[\phi_*^2G_{ab}+(g_{ab}\Box-\nabla_a\nabla_b)\phi_*^2]$ by metric variation [17, (3)–(6), with the mass potential generalized]. Since $g^{xx}=1-b^2$, its full scalar-field trace is
$$
\operatorname{tr}T^{\phi_*}=-4(s-b^2u)(\phi_*')^2-4\mathcal V(\phi_*)+\xi_*[3\Box(\phi_*^2)-R\phi_*^2].
$$
For any stationary radial function $W_*(s)$, the divergence formula of §2 gives
$$
\Box W_*=4sW_*''+(6-2b^2)W_*'-4u(b^2W_*')'.
$$
Thus even **off shell** the trace is affine by (2). Neither this field nor a finite sum repairs the discrepancy. We have not divided by $1-\kappa\xi_*\phi_*^2$ or assumed a positive lower bound on it.

For minimal coupling $\xi_*=0$, a $C^2$ solution in $s$ through the center with $C^2$ potential is necessarily constant. In $\Box\phi_*=\mathcal V'(\phi_*)$ the angular coefficient gives $(b^2\phi_*')'=0$; the center sets the constant to zero. The nonzero tail then gives constant field data at a critical point of $\mathcal V$. The equatorial equation $4s\phi_*''+(6-2b^2)\phi_*'=\mathcal V'(\phi_*)$ has a locally Lipschitz first-order system on $s>0$. Uniqueness against the same constant solution propagates through all zero plateaus of $b$; continuity covers zero. This rigidity does not follow for the improved equation with its own $R\phi_*$ term. Neither argument covers general nonradial fields or quantum expectation values.

### 5.2 Amplitude, derivatives and error scale

Define $\mathcal R_i$ as the global supremum of absolute frame components of $\nabla^i\mathrm{Riem}$ for $i=0,1,2$ in §2's frame. Test simultaneously
$$
d^2\mathcal R_0,\qquad d\mathcal R_1/\mathcal R_0,\qquad d^2\mathcal R_2/\mathcal R_0,\qquad
d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|}).
$$
These are relative to **global** amplitude, not pointwise ratios at zeros or bounds over arbitrary boosts. Dilation $b(s)=b_{\rm unit}(s/\ell^2)$ scales $\mathcal R_i$ by $\ell^{-2-i}$ and $K$ by $\ell^{-8}$. For fixed coefficient ratios the three-angle signal at fixed $\sigma$ therefore scales as $|c|/\ell^4$.

Here are conservative component bounds. At unit length let $H_i^{\rm sp}$ bound all order-$i$ ordinary spatial derivatives of $b$ for $1\le i\le4$, and $H_0^{\rm sp}=\max(1,\sup|b|)$. By §2 each curvature component has at most one Hessian in absolute coefficient sum (possibly multiplied by $b$) and at most four gradient products: in $R_{0ijk}$ the common Hessian terms cancel. Thus bounds for curvature and its first two ordinary derivatives are
$$
U_0=H_0^{\rm sp}H_2^{\rm sp}+4(H_1^{\rm sp})^2,\qquad
U_1=H_0^{\rm sp}H_3^{\rm sp}+9H_1^{\rm sp}H_2^{\rm sp},
$$

$$
U_2=H_0^{\rm sp}H_4^{\rm sp}+10H_1^{\rm sp}H_3^{\rm sp}+9(H_2^{\rm sp})^2.
$$
The connection and its spatial derivative are bounded by $H_1^{\rm sp},H_2^{\rm sp}$. The frame derivative costs at most $H_0^{\rm sp}$ times a spatial derivative by stationarity. Counting four connection slots, then five, each summed over four indices, yields
$$
\mathcal R_0\le U_0,\quad \mathcal R_1\le V_1=H_0^{\rm sp}U_1+16H_1^{\rm sp}U_0,\quad
\mathcal R_2\le H_0^{\rm sp}[H_1^{\rm sp}U_1+H_0^{\rm sp}U_2+16(H_2^{\rm sp}U_0+H_1^{\rm sp}U_1)]+20H_1^{\rm sp}V_1 .
$$

* **Rational wall.** Differentiating $b=1-(1+\sigma)^{-1}$ with each dimensionless coordinate bounded by $\sqrt{1+\sigma}$ gives $(H_0^{\rm sp},\ldots,H_4^{\rm sp})=(1,2,10,72,696)$ as upper bounds. Hence $1\le\ell^2\mathcal R_0\le26$ (use $R_{0313}$ at zero), $\ell^3\mathcal R_1\le1084$, $\ell^4\mathcal R_2\le60000$. For one scalar with $\gamma=0$ and either $h=0$ or $h=2c/3$, $d=\ell_P$. At $\ell=10^6\ell_P$ the three tests are at most $2.6\times10^{-11},0.001084,6\times10^{-8}$. At $\sigma=1$ the shift is $1/2$ and $p=1/(4\ell^2)$. Project **before** numerical evaluation: subtracting unprojected terms of order $\ell^{-2}$ can lose the much smaller signal to roundoff. By §3, at this sphere

  $\delta_sD=(2c-27h)/(48\ell^4)$. For $h=0$ this is $c/(24\ell^4)\simeq5.53\times10^{-29}\ell_P^{-2}$; for $h=2c/3$ it is $-c/(3\ell^4)\simeq-4.42\times10^{-28}\ell_P^{-2}$.

  At least one of the three magnitudes is at least $|\delta_sD|/4$. These samples do not locate extrema of $|D|$. For $h=0$, however, (5) gives $\ell^4\delta_sD/c=32\sigma^4/[3(1+\sigma)^8]$, so $(1+\sigma)^2\ge4\sigma$ proves that $\sigma=1$ maximizes the **absolute difference**. For $h=2c/3$, the rational flux derivative in §4.2 gives a positive witness at $\sigma=2$: $\ell^4\delta_s D/c=512/19683+(2/3)(2560/6561)=5632/19683$.
* **Compact walls.** For §1's $L=-2$ transition at $\sigma=3/2$, $b=-1$, $p=-4/\ell^2$, $q=0$, giving axial $R=208/\ell^2$, $R_{0101}=-104/\ell^2$ and equatorial $G_{00}=-24/\ell^2$. For §4.3's polynomial with the same plateaus $p=-315/(64\ell^2)$ at the midpoint and $q=0$. The midpoint difference therefore vanishes for both when $h=\gamma=0$. At $\sigma=5/4$ instead, substituting the two profiles into $\ell^4\delta_s D/c=(8/3)\sigma^2(b\ell^4q)^2$ gives approximately $23.9053$ and $11.0093$, respectively (samples only). Both have $\ell^2\mathcal R_0\ge104$. For explicit upper bounds put $H_0^{\rm sp}=2$, $H_i^{\rm sp}=8192^i$ for $1\le i\le4$. To see sufficiency, Cauchy's derivative estimate on $|\zeta-\xi|=\xi/2$ gives $|H^{(i)}(\xi)|\le i!(2/\xi)^i e^{-1/(2\xi)}\le(i!)^2 4^i$ for $\xi>0$. The denominator $H(\xi)+H(1-\xi)\ge e^{-2}$ on $[0,1]$. Differentiating its product with the quotient $Y$ gives $|Y^{(i)}|\le(i!)^2 128^i$ by induction: after dividing by $(i!)^2 4^i$ the bound is $e^2(1+2\sum_{a=0}^{i-1}32^a)\le32^i$ for $i\ge1$. The polynomial satisfies the same bounds by expansion (for $i=1$ use $630/256$). Thus $|d^i b_{\rm unit}/d\sigma^i|\le2(1024)^i$ up to order four. For $\sigma\le2$ the spatial chain rule gives coefficient sums at most $4^i$ (at fourth order $64+96+12$), proving the stated $H_i^{\rm sp}$. Consequently $\ell^2\mathcal R_0\le6(8192)^2$, $\ell^3\mathcal R_1\le118(8192)^3$, $\ell^4\mathcal R_2\le3010(8192)^4$. Even these loose bounds put all three tests below $10^{-5}$ at $\ell=10^{18}d$. For each fixed $0<|L|<1$ rescaling, the same dilation powers apply but not the common lower bound $104$; a nonzero $p$ gives a positive profile-dependent floor by $R_{0313}$. The polynomial is only a $C^4$ test, not a smooth field background.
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

The minimal scalar has $T^{\phi_*}(N,N)=(N\phi_*)^2$ for null $N$; constant fields of either potential sign illustrate the other tests. The rows concern separate tensors when defined, not a simultaneous solution or a state on a rough wall. At $\Lambda=0$, $G-\kappa T^Q$ is a geometrized **residual tensor**, not realized matter. Even if $T^Q$ were conserved, conservation of the residual by Bianchi would not realize it. Residual NEC in a violating direction requires $\kappa T^Q(N,N)\le G(N,N)<0$, not a tensor norm bound.

**Domain.** On the full $\mathbb R^4$ chart $g^{tt}=-1$ and every future causal curve has $|d\mathbf x/dt-b\hat x|\le1$. The bounded shift gives a spatial limit at any finite endpoint in $t$, allowing continuation. Thus the slices are Cauchy. A finite time cut extends in this chart. On a flat plateau $G=0$ satisfies all four non-strict tests and $D=0$ for $m=n=0$, but in the full wall (1) forces a nonzero sample in the transition. Even two distinct angular values of $u$ per sphere can be fitted by $m,n$; they do not test the three-angle relation. Global hyperbolicity alone does not decide affine completeness.

**All-geodesic continuation.** Suppose $|b|<1$. Along an affine geodesic $\Gamma$ the constants $E_{\rm geo}=-g(\partial_t,\dot\Gamma)=(1-b^2)\dot t+b\dot x$ and $\varepsilon_{\rm geo}=g(\dot\Gamma,\dot\Gamma)$ give
$$
\dot x^2+(1-b^2)(\dot y^2+\dot z^2)=E_{\rm geo}^2+(1-b^2)\varepsilon_{\rm geo}.
$$
If $(1-b^2)^{-1}=O(1+\sigma)$, spatial speed grows at most linearly in radius. On finite affine intervals positions and then all velocities stay bounded, so the geodesic ODE continues. This covers the rational wall, the sufficiently small bump of §4.2 and the chirp of §4.1. For the chirp, $0\le b\le\sigma/(1+\sigma)$: on $0<\sigma\le1$ use $1-\cos(\pi\sigma^2)\le\pi^2\sigma^4/2$ and $\sigma^3/(1+\sigma)^{5/2}\le2^{-5/2}$; above 1 use $1-\cos(\pi\sigma^2)\le2$.

A second sufficient test is bounded $|p|/(1-b^2)$, without the growth bound. Indeed $\dot x$ is bounded by the norm identity, hence $x$ stays bounded on finite affine intervals. The geodesic Lagrangian $g(\dot\Gamma,\dot\Gamma)/2$ gives
$$
\Pi_x=\dot x-b\dot t,\qquad \dot\Pi_x=-2xp\dot t\,\Pi_x,\qquad
\dot t=E_{\rm geo}-b\Pi_x=\frac{E_{\rm geo}-b\dot x}{1-b^2}.
$$
The quotient bounds the coefficient of $\Pi_x$ in its linear equation. Integration bounds $\Pi_x$, hence $\dot t$; now $\dot y^2+\dot z^2=\varepsilon_{\rm geo}+\dot t^2-\Pi_x^2$ is bounded too. Both tests give completeness in both directions. A proper connected same-dimensional $C^2$ isometric extension would admit a short geodesic exiting the open image in a convex normal neighborhood of a boundary point, impossible by uniqueness and completeness.

**Direction matters.** For nondecreasing $0\le b<1$, the axial null curve $dx/dt=b(x^2)-1$ is achronal: $t+\int_0^x[1-b(\zeta^2)]^{-1}d\zeta$ is constant there but increases strictly along future timelike curves since $dx/dt>b(s)-1\ge b(x^2)-1$. This includes the small bump: on its fixed compact interval the original slope has positive minimum and the change is $O(\epsilon^3)$ in unit lengths. The axis is totally geodesic by rotational symmetry and uniqueness. On either axial null branch $\dot x=\pm E_{\rm geo}$ and $\dot t=E_{\rm geo}/(1\pm b)$ for $E_{\rm geo}>0$, so both are complete: every finite $x$ is regular.

The **right-going** full geodesic is not achronal. In fact take any nonconstant $0\le b<1$, even the chirp. For $y=\epsilon_* f_*(x)$, $z=0$, with smooth dimensionless compactly supported $f_*$, the positive null slope $t_x=dt/dx$ solves $(1-b^2)t_x^2+2bt_x=1+\epsilon_*^2(\partial_x f_*)^2$. At the axis $t_x=1/(1+b)$ and the derivative with respect to the right side is $1/2$. Expanding also in $s=x^2+\epsilon_*^2 f_*^2$ gives the travel-time change between the support endpoints:
$$
\epsilon_*^2\int\left[\tfrac12(\partial_x f_*)^2-\frac{p(x^2)f_*^2}{(1+b(x^2))^2}\right]dx+O(\epsilon_*^4).
$$
Take an even cutoff, one on $[-N_*,N_*]$, decreasing to zero on $[N_*,2N_*]$ by scaling a fixed ramp. The derivative cost is $O(1/N_*)$. For monotone walls the gain is bounded below on a fixed positive-slope interval. More generally, writing $Q_*(x)=b(x^2)/(1+b(x^2))$, the integrated gain is
$$
\int \frac{\partial_x Q_*}{2x} f_*^2\,dx
=\int Q_*\left(\frac{f_*^2}{2x^2}-\frac{f_*\partial_x f_*}{x}\right)dx.
$$
There is no boundary term at zero since $Q_*=O(x^2)$. Both terms on the right are nonnegative and the first has a fixed positive contribution away from zero. Fix large $N_*$ first, then small nonzero $\epsilon_*$ so the compact-interval expansion gives an earlier arrival. Increasing $t_x$ slightly makes the detour timelike with time left to wait at the endpoint, where $\partial_t$ is timelike. This does not classify short segments or the chirp's left-going line.

**Integral versus mean.** Return to nondecreasing $0\le b<1$. On the left line choose affine length units, $x=-E_{\rm geo}\lambda$ and $l=E_{\rm geo}(e_0-e_1)/(1-b)$. Put $F_*(\sigma)=[1-b(\ell^2\sigma)]^{-1}$, $H_*=F_*-F_*(0)$, $X_*=E_{\rm geo}a_\lambda/\ell$, and $A_*(X_*)=\int_0^{X_*} F_*'(v_*^2)\,dv_*$, with $F_*'$ in $\sigma$. Then $R_{ll}=-4E_{\rm geo}^2p/(1-b)^2=-4E_{\rm geo}^2F_*'(\sigma)/\ell^2$. Thus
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

**Sharp examples.** For $F_*=(1+\sigma)^\beta$, $\beta>0$, the second continuation test applies since $p/(1-b^2)=\beta/[\ell^2(1+\sigma)(1+b)]$, even for $\beta>1$. The integrand of $A_*$ is $\beta(1+v_*^2)^{\beta-1}$, integrable exactly for $\beta<1/2$. At equality $A_*=\tfrac12\operatorname{arsinh}X_*$; above it $A_*\sim\beta X_*^{2\beta-1}/(2\beta-1)$ by power comparison. The mean is therefore zero in the limit for $\beta<1$, **even with divergent integral** for $1/2\le\beta<1$, and diverges negatively for $\beta>1$. At $\beta=1$ (rational wall), $A_*=X_*$, so the integral is $-8a_\lambda E_{\rm geo}^2/\ell^2$ and the mean is $-4E_{\rm geo}^2/\ell^2$ at every length. The compact bump changes the integral by a bounded amount and the mean by $O(1/a_\lambda)$ since $1-b$ stays positive on its support.

Even a bounded contraction need not have a limiting mean: $F_*=1+\sigma[2+\sin\log(1+\sigma)]$ has $2-\sqrt2\le F_*'\le2+\sqrt2$, but $F_*/\sigma$ oscillates. The first continuation test applies. Both this example and every fixed power pass §5.2's three tests together at sufficient dilation: derivatives of order $i=1,\ldots,4$ of $1/F_*$ in $\sigma$ are $O(\sigma^{-1-i})$ here (differentiate $F_*(1/F_*)=1$ using $F_*^{(i)}=O(\sigma^{1-i})$), and $O(\sigma^{-\beta-i})$ for powers. Thus spatial derivatives through four are bounded and $\ell^2\mathcal R_0\ge\ell^2p(0)>0$. Global frame control does not bound the boost $E_{\rm geo}F_*$.

**Incomplete examples.** For either monotone $-2$ compact transition, at $x=\ell\sqrt{3/2},\,y=z=0$ the null Killing orbit of $\mathcal T=\partial_t=e_0+e_1$ satisfies $\nabla_{\mathcal T}\mathcal T=b_x\mathcal T$ by $\nabla_{\mathcal T}\mathcal T=-\nabla(g_{tt})/2$. Here $b_x=2xp<0$, so the affine increment is proportional to $e^{b_xt}dt$, integrable at future infinity. On that entire fixed-$x$ plane $b\le-1$, so future timelike crossings require $dx/dt<0$: the orbit is achronal. Its Ricci contraction $4p$ becomes proportional to $4p e^{-2b_xt}$ on the affine tangent and diverges at the finite end. This excludes a regular $C^2$ continuation of that geodesic, not every extension of the spacetime. By contrast replacing $-2$ by $0<|L|<1$ on either transition makes $(1-b^2)^{-1}$ uniformly bounded and gives completeness by the preceding argument, excluding a proper connected same-dimensional isometric extension of the corresponding regularity. For increasing shifts the same left-going achronality test works; for decreasing ones reflect $x$ and use the right-going ray.

For the §1 sine tail at $x=\ell\sqrt\pi$, $y=z=0$, $b=1$, $p=1/(\pi\ell^2)$, so $\mathcal T=e_0-e_1$, $b_x>0$: the analogous orbit is past incomplete with affine Ricci divergence from $-4p$. It is **not** achronal. A future timelike path can travel along increasing $x$ to the sphere $s=5\pi\ell^2/2$, traverse it slowly to the opposite pole since $|b|<1$ there, and return along increasing $x$ to the starting spatial point (on axial legs take $dx/dt=b+1/2$). Global inextendibility of these incomplete examples is not established. Equation (1) needs neither completeness nor an averaged energy hypothesis.

### 5.4 Prior work and scope

Rodal [5] gives the closest invariant calculation. In the published (3), (9)–(12), his $G,r_1,I$ are $-R,J-R^2/4,C^2$, with **no** extra $1/4$ in $r_1$. Specialize (16) and Appendix A (A1)–(A5) to constant velocity: $f_{ti}=-vf_{Xi}$ in laboratory coordinates, so $vf_i=b_i$ and $v(vff_{Xi}+f_{ti})=b\,b_{xi}$. For example, the last two negative Hessian groups of (A5), including the prefactor, give $-(b_{zz}-b_{yy})^2-4b_{yz}^2-b_{xz}^2-b_{xy}^2=-16s(s-u)q^2$ on the meridian, affine in $u$. These substitutions apply beyond the illustrated $\tanh$ profile (18), which lacks the exact flat ends required by §4.3. The $h=0$ projection follows readily from such expressions and nontriviality; the step here is the vanishing-endpoint flux for arbitrary constant $h$ and the compact error estimates. Mattingly et al. [6] also compute constant-speed invariants; Varieschi and Burstein [7] instead vary a Weyl action and obtain a Bach tensor equation.

Lobo and Visser [8] give the Eulerian density and Einstein components: relabeling their travel axis $z$ and using $vf'(\sqrt s)/\sqrt s=2p$ reproduces the off-diagonal covariant frame entry $G_{01}=2p$ on the axis; raising the time index gives $G^0{}_1=-2p$. Santiago, Schuster and Visser [9] discuss Alcubierre NEC violation and a broader localized warp-drive argument; the present axial test needs no spatial falloff of curvature. Rodal [10] reports a type-IV axial cut for his profile, not a theorem on flat plateaus. Appendix A addresses circularity [11,12].

Pfenning and Ford [13] use a locally flat quantum inequality and a wall approximation to estimate thickness and negative energy. Hiscock [14] uses a stationary asymptotically empty state in two dimensions; (21)–(22) alone use singular coordinates, while (23)–(24) test the freely falling divergence at a superluminal horizon. Finazzi, Liberati and Barceló [15] instead find growing white-horizon stress in a dynamical $1+1$ model. No horizon, superluminal speed or sampling inequality enters (5). The comparison is limited, not a priority claim. Time dependence changes the frame derivatives and (4); no result here covers pulses, non-unit lapse, non-flat spatial slices or non-radial shifts.

## 6. Verification boundary

**Public reduced statement and solution.** The [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) supplies [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean), [Main](../proofs/alcubierre-mode-trace/src/Main.lean), `src/Statements.lean` (imports Mathlib), the toolchain, Lake file, lock, comparator configuration, checksums and [receipt](../proofs/alcubierre-mode-trace/receipts.json). The seven public input hashes agree with the export map. Challenge and Main share the first 73 lines: `mode`, `Wall` (two-sided `HasDerivAt` including zero), `restPossible`, `riemSq`, `ricSq`, `scalar`, `density`, `boxR`, `residual`. These are the formulas in Appendix A and (2)–(4), **not** tensor definitions in Lean.

`WarpSource.subvacuum_and_source_obstruction` (Challenge 75–88, Main 260–277) asserts the mode neighborhoods and positive integral, existence of the **unit-scale** $0$ and $-2$ plateaus, then for every wall the changing-interval consequences, scalar drop and coefficient-dependent (1). The challenge ends the specification with `sorry`; Main supplies the proof. Plain receipt 114 records `accepted`, exit 0, reported `nanoda` and `lean-default`, binding:

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

`comparator.json` selects that single target from Challenge and Main, enables Nanoda and allows `Classical.choice`, `Quot.sound`, `propext`. The toolchain is `leanprover/lean4:v4.35.0`. Mathlib's resolved `rev`, Lake request and export HEAD all equal `56a005855ea17e0b0958f73ec801ae140b0a1679`; the [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) also pins eight inherited packages. Its `inputRev` is the tag `v4.35.0`, not the Lake request string. Preserve the historical manifest warning: agreement at export does not attest to the historical cache. See the [replay guide](../proofs.md) for isolated comparison, not a manifest update. Raw attempt logs and historical build environment are internal-only, not replayable from this export. This is neither a fresh independent replay nor a paranoid check.

**Chronology (UTC).** The [historical report](radial-trace-obstruction.review3.md) records partial attempts 144–145, refuted strategy 146 and submitted proof 147 on 11 December 2026, followed by plain receipt 114 (23:42:25–23:43:40). The [public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) on 12 December exposed Challenge and Main together, not a separately timestamped prior commitment to the statement. Both match the later pinned export. The export does not authenticate the internal attempt sequence.

[Manuscript order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) (SHA-256 prefixes): [8156af88](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/radial-trace-obstruction.md) → [a7debb75](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/radial-trace-obstruction.md) → [176cf824](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/radial-trace-obstruction.md) with companion script (all 12 December) → [8ef1579d](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9/research/papers/radial-trace-obstruction.md) (28 December) → [25c607d4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b9f894f97f498e77a79000a5f2fc3dac81610b85/research/papers/radial-trace-obstruction.md) → [4f92fd7a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b3d5cd406d70d2a112d0d920fd48eb7ab558eba8/research/papers/radial-trace-obstruction.md) (both 29 December) → this revision (v7).

The [initial](radial-trace-obstruction.review.md), [correctness](radial-trace-obstruction.review2.md) and [physics](radial-trace-obstruction.review3.md) reports concern v1. Both roles held submission on v4 ([4](radial-trace-obstruction.review4.md), [5](radial-trace-obstruction.review5.md)), v5 ([6](radial-trace-obstruction.review6.md), [7](radial-trace-obstruction.review7.md)) and v6. The v6 [correctness report, §7](radial-trace-obstruction.review8.md#7-original-self-contained-calculation-and-observed-output) supplies a self-contained polynomial frame check; the [physics report, §7](radial-trace-obstruction.review9.md#7-independent-runnable-calculation) supplies a separate numerical coordinate check. Both include runnable source and reported output independent of the companion, not certification of this revision. These are agent assessments, not peer review; no verdict transfers. The [six-draft register](../../logs/002-six-draft-review.md) does not authenticate the original external assessment. Separate same-byte correctness and physics checks, clean comparator replay on unchanged inputs recording package and checker revisions and warnings, and human QFT-on-curved-spacetime specialist review of states, subtraction, scales and omitted terms remain necessary before submission.

**Companion calculation.** From the repository root, `python3 research/alcubierre/verify_p05_invariants.py` uses the standard library and needs the two exported Lean files. [Script](../alcubierre/verify_p05_invariants.py) SHA-256: `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f`. **Discard output with assertions disabled** (e.g. `-O` or a nonzero `PYTHONOPTIMIZE`): Python removes `assert` comparisons, including the digest tests, but leaves the success messages. Even with assertions enabled, the unchanged header and final “EXACT” label overstate coverage. The following distinctions are from source inspection, not a new execution:

* `verify_metric_and_obstruction` differentiates the full coordinate metric using $\partial_i b=2x_ip$ and successive jets, forms Christoffels and curvature, transforms all four slots and contracts with signature signs. It compares the independent meridian entries, scalar contractions, divergence-form box, density, axial block, null contractions, quadratic coefficients, (5), rational samples and Frobenius coefficient using exact polynomial or rational arithmetic. The $10^6\ell_P$ benchmark (a microscopic length) and mode substitution are **floating-point samples**, not symbolic integration or a normalization check.
* `verify_p05f_extensions` checks polynomial identities including (6) after clearing $b$, the matrix algebra, selected coefficient cases, the jet **at** $s_0$ and the shifted square. It does not establish endpoint limits, matrix uniqueness, bump support, the tail or the compact remainder.
* `verify_p05g_and_p05b1` checks alternation at three points, the polynomial integrals and selected constants exactly. It samples oscillatory derivatives at $100,10000$ in floating point. It does not prove minimax optimality, the general inequalities, first-hit existence or asymptotics. `verify_lean_hashes_match_paper` compares two source digests, not proof validity.

Neither the metric bridge nor §§4–5, the circularity argument, or a quantum interpretation of the mode is certified by receipt 114.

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
5. J. Rodal, [*Gen. Relativ. Gravit.* **55**, 134 (2023)](https://doi.org/10.1007/s10714-023-03182-9), published online 18 November 2023 ([metadata](https://api.crossref.org/works/10.1007/s10714-023-03182-9)). [Journal text](https://link.springer.com/article/10.1007/s10714-023-03182-9), (3), (9)–(12), (16), (18), Appendix A (A1)–(A5). The appendix formulas appear as §6 (19)–(23) in [arXiv:2512.20738v1 HTML](https://arxiv.org/html/2512.20738v1#S6), (A1)–(A5) in the [preprint PDF](https://arxiv.org/pdf/2512.20738v1). The comparison in §5.4 concerns these conventions and terms, not a verification of every published invariant.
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
