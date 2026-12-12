# A signed angular obstruction for stationary radial Alcubierre profiles

## Abstract

Can an exact local four-dimensional trace equation hold on every sphere of a stationary, constant-velocity, unit-lapse, flat-slice radial Alcubierre wall along one travel axis? In this short technical note we show that for a prescribed residual consisting of the scalar curvature, the Weyl square with nonzero constant coefficient $c$, arbitrary constant multiples of the Euler scalar and $\Box R$, and arbitrary terms affine in $\cos^2\theta$, the answer is no. At some radius $s>0$ (depending on the coefficients), the quadratic coefficient in $\cos^2\theta$—equivalently twice a three-angle second difference—has the strict sign of $c$. The difference isolates a nonnegative square and a radial derivative whose flux vanishes at both ends, yielding a conformal-anomaly trace corollary for any nonzero net Weyl coefficient without integrating a fourth derivative or assuming monotonicity. We also summarize analytical extensions (outside the Lean receipt) closing noncancellation for arbitrary additional $\gamma R^2$ terms and giving uniform lower bounds on the angular trace error of compact $C^4$ transitions. The result excludes only this exact pointwise trace equation on this restricted metric class; it does not rule out general sources, establish an effective-field-theory discrepancy above higher-curvature truncation errors, or construct a quantum state. The metric-to-invariant reduction is checked by hand and by an accompanying zero-dependency exact-rational Python script, not certified in Lean.

## 1. Statement

In units with light speed and $8\pi G_{\rm N}$ equal to one, consider

$$
g=-dt^2+(dx-b(s)\,dt)^2+dy^2+dz^2,\qquad
s=x^2+y^2+z^2,\quad u=x^2,\quad w=s-u.
$$

Here **stationary** means independent of comoving time; we do not require $\partial_t$ to be everywhere timelike. The constant-speed [Alcubierre metric](https://arxiv.org/abs/gr-qc/0009013) with laboratory shift in the line element $dX-vf\,dt$ gives this form by $x=X-vt$, $b(s)=v(f(\sqrt{s})-1)$. On a sphere $s>0$, let $z_*=u/s=\cos^2\theta$ for polar angle $\theta$ from the travel axis. All radial derivatives below are in **squared** radius $s$. Throughout, $G_{ab}$ denotes the Einstein tensor and $G_{\rm N}$ Newton's constant.

A wall consists of five real functions on $\mathbb R$ with pointwise derivatives

$$
b'=p,\quad p'=q,\quad q'=j,\quad j'=k\qquad(s\ge0),
$$

including ordinary two-sided derivatives at zero, and

$$
b(0)=0,\qquad b(s)\to L\in\mathbb R\setminus\{0\},\qquad
p(s),q(s),j(s)\to0\qquad(s\to+\infty).
$$

There is no continuity or decay condition on $k$. The wall hypotheses alone do **not** imply asymptotic curvature decay: for example, $b(s)=1-\sin(s)/s$ (smoothly extended at $s=0$) satisfies them while axial $R(s,s)=8\sin s+o(1)$. As a smooth compact-transition example, let $H(t)=e^{-1/t}$ for $t>0$ and zero otherwise. All right derivatives vanish at zero since exponential decay dominates every power of $1/t$. Then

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

This section is **not certified in Lean**. Every identity below—from the four-dimensional metric and Christoffel symbols through the orthonormal Riemann/Ricci components, $R$, $I$, $J$, $\Box R$, and the Einstein components used in §5.2 and Appendix A—is independently checked by exact multivariate rational arithmetic in [`../alcubierre/verify_p05_invariants.py`](../alcubierre/verify_p05_invariants.py) (zero external dependencies; run `python3 research/alcubierre/verify_p05_invariants.py`), which is a computer-algebra check distinct from Lean kernel certification. Use the orthonormal frame $e_0=\partial_t+b\partial_x$, $e_i=\partial_i$ for $i=1,2,3$ along $x,y,z$. Define $R_{abcd}=g(e_a,([\nabla_c,\nabla_d]-\nabla_{[e_c,e_d]})e_b)$, $R_{bd}=R^a{}_{bad}$, where $\nabla_c=\nabla_{e_c}$. Write $b_i=\partial_i b$, $S_{ij}=(b_i\delta_{1j}+b_j\delta_{1i})/2$, $\Omega_{ij}=S_{ij}-b_i\delta_{1j}$. The only nontrivial brackets are $[e_0,e_i]=-b_i e_1$. The Koszul formula gives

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

The last identity uses (4); the spatial Laplacian contributes nothing at this order. In terms of the angular variable $z_*=u/s=\cos^2\theta$, the quadratic coefficient of $D$ on the sphere of squared radius $s$ is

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

The results in this section are **analytical** (with algebraic identities and polynomial integrals checked by exact rational arithmetic in [`../alcubierre/verify_p05_invariants.py`](../alcubierre/verify_p05_invariants.py)) and are **not** part of Lean receipt 114. They retain the same stationary, constant-velocity, unit-lapse, one-axis wall setup.

### 4.1 Regularity control (`P05b.1`)

Even smooth walls satisfying §1's hypotheses need not have bounded fourth derivative $k$. On $s\ge0$,

$$
b(s)=\frac{s}{1+s}+\frac{\cos(\pi s^2)-1}{(1+s)^{7/2}}
$$

extends smoothly through zero with $b(0)=0$, $b(s)\to 1$, and $p,q,j\to 0$ (each derivative of the oscillatory factor costs at most one factor of $s$), yet $k(s)=16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$ is unbounded at even integers. Avoiding any integration or continuity assumption on $k$ in §3 is therefore essential.

### 4.2 Adding a literal $\gamma R^2$ trace term (`P05f`–`P05f.3`)

Consider $D_\gamma=D+\gamma R^2$ with constant $\gamma\in\mathbb R$, and set $r_\gamma=\gamma/c$, $\tau=h/c$, and $\mathcal{F}=b^2A'$. The normalized quadratic angular coefficient is

$$
K=\frac{2\,\delta_s D_\gamma}{cs^2}=\tfrac{16}{3}T^2+r_\gamma A^2-4\tau\mathcal{F}'.
$$

Although the *universal sign* $c\,\delta_s D_\gamma>0$ fails in general for $r_\gamma<0$, noncancellation ($K\not\equiv0$) holds for **every** $\gamma,h\in\mathbb R$ and $c\ne0$:

- **Direct ranges (`P05f`):** For $r_\gamma\ge0$, $r_\gamma A^2\ge0$ preserves §3's proof ($K>0$ somewhere). Using $(bp^3)'=P^2+3TP$, the exact decompositions
  $$A^2=64T^2+4P^2+32(bp^3)'=100T^2-36(T+P/3)^2+40(bp^3)'$$
  absorb $(bp^3)'$ into the vanishing-endpoint flux and yield $K<0$ somewhere for $r_\gamma\le -1/12$ and $K>0$ somewhere for $-4/75\le r_\gamma<0$. For $\tau=0$, **every** $r_\gamma\in\mathbb R$ retains $K>0$ somewhere: $|b|^{3/4}|p|$ vanishes at $0$ and $\infty$ without vanishing identically, so at a positive interior maximum $(b^3p^4)'=\frac12 b^2p^3 A=0$ gives $A=0$ and $T=-3P/4\ne0$, leaving $K=\frac{16}{3}T^2>0$.
- **Weighted proof closing the gap $-1/12<r_\gamma<-4/75$, $\tau\ne0$ (`P05f.1`):** Restrict to the last connected component of $\{s>0:b(s)\ne0\}$ (where $b=0$ at the left endpoint and $b\to L\ne0$ at $+\infty$). For $m>0$, $n=m+1$, and $w=|b|^m$, set
  $$
  \begin{aligned}
  J_w&=\tfrac13\big[96r_\gamma-4\tau m(6+8n)\big],\qquad
  \mathcal{G}=w\big[-4\tau\mathcal{F}+4\tau m\,bpA+J_w bp^3\big],\\
  C_w&=\tfrac{16}{3}+64r_\gamma-32\tau m,\qquad
  B_w=r_\gamma(36-32n)-4\tau mn(4-\tfrac{8}{3}n).
  \end{aligned}
  $$
  Then $wK=\mathcal{G}'+w(C_w T^2+B_w P^2)$ identically, with $\mathcal{G}\to0$ at both ends of the component.
  - If $\tau<0$, choosing $m=1/8$ gives $C_w=\frac{16}{3}+64r_\gamma-4\tau>0$ and $B_w=-\frac{9}{16}\tau>0$, forcing $K>0$ somewhere.
  - If $\tau>0$, choosing $m=(\frac{16}{3}+64r_\gamma)/(32\tau)>0$ sets $C_w=0$. If $B_w\ne0$, $K$ attains the sign of $B_w$ somewhere. If $B_w=0$ as well, any one-sided sign of $K$ makes $\mathcal{G}$ monotone and hence identically zero, giving $bA'=mpA+J_w p^3/(4\tau)$; for $X=(T,P)^{\mathsf T}$ this is the linear system $X'=(\log|b|)' M_w X$ with
    $$M_w=\begin{pmatrix}m-\tfrac32 & \tfrac18\big(6m+J_w/(4\tau)\big)\\ 2 & 0\end{pmatrix}.$$
    Thus $\exp(-M_w\log|b|)X$ is constant on the component; since $X\to0$ and $b\to L\ne0$ as $s\to\infty$, invertibility forces $p\equiv0$ on the component, impossible. Hence **both signs** of $K$ occur when $C_w=B_w=0$ (for example, $r_\gamma=-4/63$ at $\tau=1/10, 25/126, 1$ yields $B_w>0$, $B_w=0$ with $m=1/5$, and $B_w<0$, respectively).
- **Failure of universal positive sign (`P05f.2`) and two-sign region (`P05f.3`):** For $c=1$, $\tau=-1$, perturbing $b_0(s)=s/(1+s)$ at the unique positive simple zero $s_0=3/8$ of $A=(6-16s)/(1+s)^4$ by $-(s-s_0)^4\chi((s-s_0)/\epsilon)$ leaves jets through order 3 fixed at $s_0$ while shifting $k(s_0)$ by $-24$, giving $K_0(s_0)=\frac{16}{3}T^2+4\mathcal{F}'=-2735573760/214358881<0$; since $K_0<0$ for large $s$ and $A^2$ is bounded away from zero off a neighborhood of $s_0$, sufficiently negative $r_\gamma$ makes $K<0$ everywhere. Conversely, setting $m=5/4$ in the weighted identity gives $B_w+\frac{9}{16}C_w=3$ and
  $$wK=\big(\mathcal{G}-\tfrac12 C_w wbp^3\big)'+w\big[C_w(T+\tfrac34 P)^2+3P^2\big],\qquad C_w=\tfrac{16}{3}+64r_\gamma-40\tau,$$
  forcing $K>0$ somewhere whenever $C_w\ge0$ (hence **both signs** occur for $r_\gamma\le -1/12$ and $\tau\le \frac{2}{15}+\frac{8}{5}r_\gamma$).

As noted in §5.1, adding a finite $\alpha\int\sqrt{-g}R^2$ action term in [Asorey, Gorbar and Shapiro, Eqs. (6), (10), (15)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E15) shifts the $\Box R$ coefficient $h$ (by $12\alpha$ under their covariant-metric minus variation) rather than adding a literal $\gamma R^2$ to the trace; the $\gamma R^2$ results above therefore treat a separate nonconformal modification and do not exhaust general nonconformal matter.

### 4.3 Quantitative error lower bounds on compact $C^4$ transitions (`P05g`–`P05g.1`)

At fixed $s$, minimizing $\max_{z_*\in\{0,1/2,1\}}|D_\gamma(s,sz_*)|$ over arbitrary affine additions $m(s)+n(s)u$ yields $|c|s^2|K(s)|/8$ (since $|\delta_s D_\gamma|=|c|s^2|K|/2$ has weight sum $4$, with equality for the Chebyshev residual $\frac18 cs^2 K(8z_*^2-8z_*+1)$).

Now let $b\in C^4(\mathbb R)$ vanish on $[0,s_1]$ and equal $L\ne0$ on $[s_2,\infty)$ for $0<s_1<s_2$, with $W=s_2-s_1$, $x=(s-s_1)/W\in[0,1]$, and $y(x)=b(s_1+Wx)/L$ (note that [Rodal's](https://arxiv.org/html/2512.20738v1#S6) $\tanh$ profile is not compactly supported). Let bars denote $T,P,A,\mathcal{F},K$ formed from $y$ in $x$, so $K=L^4\bar K/W^4$, and let $\mathcal{E}=\sup_{s\in[s_1,s_2],\,z_*\in\{0,1/2,1\}}|D_\gamma(s,sz_*)|$. Integrating $s^{-2}\mathcal{E}\ge |c||K|/8$ over $[s_1,s_2]$ via $\int_0^1(s_1+Wx)^{-2}\,dx=1/(s_1 s_2)$ gives

$$
\mathcal{E}\ge\frac{|c|\,s_1 s_2\,L^4}{8W^4}\int_0^1|\bar K(x)|\,dx.
$$

Because $\bar{\mathcal{F}}(0)=\bar{\mathcal{F}}(1)=0$, the $\Box R$ flux drops out of $\int_0^1\bar K\,dx$:

- **Explicit $h$-independent bounds (`P05g`):** Integration by parts and Cauchy–Schwarz give $\int_0^1\bar T=-\int_0^1\bar P\le -1$ and $\int_0^1\bar T^2\ge1$. Thus for $r_\gamma\ge0$ (in particular $\gamma=0$), $\int_0^1\bar K\ge\frac{16}{3}$, yielding the shape- and $h$-independent lower bound
  $$\mathcal{E}\ge\frac{2|c|\,s_1 s_2\,L^4}{3(s_2-s_1)^4}$$
  (for the scaled §1 compact witness with $L=-2$, $s_1=\ell^2$, $s_2=2\ell^2$ and $\gamma=0$, this gives $\mathcal{E}\ge 64|c|/(3\ell^4)$). Similarly, $\int_0^1\bar K\ge\frac{16}{3}+84r_\gamma$ on $[-4/75,0]$ (interpolating to $\int_0^1\bar K\ge\frac{64}{75}$ at $r_\gamma=-4/75$), and $\int_0^1\bar K\le 4r_\gamma<0$ for $r_\gamma\le -1/12$. For the explicit $C^4$ polynomial transition $y'(x)=630x^4(1-x)^4$, $y(0)=0$, exact integration confirms $\int_0^1\bar T^2=1030323504/73465381$, $\int_0^1\bar A^2=68274476256/73465381$, $\int_0^1\bar{\mathcal{F}}'=0$, and $\int_0^1\bar K|_{r_\gamma=-4/75}=2726107776/108037325>64/75$.
- **All coefficient ratios (`P05g.1`):** For $\tau\ne0$ and $\delta=\min\big(\frac16,|\tau|/(12+169|r_\gamma|)\big)$, working backwards from $x=1$ to the first point where $|y''|=\delta$ gives $|y'|\le\delta$, $\frac12\le y\le\frac32$, $|\bar A|\le 13\delta$, $\frac{16}{3}\bar T^2\le 12\delta^2$, and $|\bar A|\ge 3\delta$ at the hit; integrating $4\tau\bar{\mathcal{F}}'=\frac{16}{3}\bar T^2+r_\gamma\bar A^2-\bar K$ and $\bar A'=\bar{\mathcal{F}}/y^2$ from $x=1$ yields $3\delta\le 4\sup|\bar{\mathcal{F}}|\le[(12+169|r_\gamma|)\delta^2+\int_0^1|\bar K|]/|\tau|$, hence $\int_0^1|\bar K|\ge 2|\tau|\delta$. For $\tau=0$, maximizing $|y|^{3/4}|y'|$ gives $\bar A=0$, $|y'|\ge\frac47$, and $\bar K=3(y')^4$, yielding $\mathcal{E}\ge\frac{3|c|s_1^2 L^4(4/7)^4}{8W^4}$ for any $r_\gamma$.

## 5. Conformal trace corollary, limits, and comparison

### 5.1 Conformal trace corollary and physical scales

The trace basis is motivated by the four-dimensional conformal anomaly ([Duff, hep-th/9308075, Eqs. (21)–(25), (30)–(31)](https://arxiv.org/pdf/hep-th/9308075); [Asorey, Gorbar and Shapiro, hep-th/0307187, Eqs. (6)–(15)](https://arxiv.org/pdf/hep-th/0307187); [Mottola and Vaulin, gr-qc/0604051, Eqs. (3.4)–(3.6b)](https://arxiv.org/pdf/gr-qc/0604051)). With $c_{\rm light}=1$, $\kappa=8\pi G_{\rm N}$ and $\ell_P^2=\hbar G_{\rm N}$, tracing the semiclassical equation $G_{ab}+\Lambda g_{ab}=\kappa(T^Q_{ab}+T^{\rm add}_{ab})$ gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. Under the standard free-field conformal trace

$$
\operatorname{tr}T^Q=\frac{\hbar}{(4\pi)^2}\left(w C^2-a_E E_4+d_B\Box R\right),
$$

with $120w=N_s+6N_D+12N_v$ and $360a_E=N_s+11N_D+62N_v$ for $N_s$ massless real conformal scalars, $N_D$ Dirac fermions and $N_v$ Maxwell vectors, one obtains $D=0$ with

$$
(c,e,h)=\frac{\ell_P^2}{2\pi}(w,-a_E,d_B)
$$

whenever $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}$ is affine in $u=s\cos^2\theta$ on each sphere. The finite $\int\sqrt{-g}R^2$ action counterterm ambiguity shifts only $h$ (not a literal $\gamma R^2$ trace term), so arbitrary $d_B\in\mathbb R$ is covered automatically.

**Corollary (scoped).** On any smooth four-dimensional stationary, constant-velocity, unit-lapse, flat-slice radial Alcubierre wall along one axis satisfying the wall endpoint hypotheses, the **exact** pointwise trace equation $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$ with the anomaly trace above, net $c\ne0$ (e.g., $c=\ell_P^2/(240\pi)$ for one real conformal scalar), arbitrary $e,h\in\mathbb R$, and $\operatorname{tr}T^{\rm add}$ affine in $\cos^2\theta$ cannot hold on every sphere.

### 5.2 Scope limits

- **Prescribed exact equation, not EFT or general sources:** Here the residual is **prescribed**, not derived from a renormalized quantum state on a curved wall. Any additional trace with a $\cos^4\theta$ harmonic can cancel (5). Moreover, rescaling a smooth wall by $s\mapsto s/\ell^2$ at macroscopic thickness $\ell\gg\ell_P$ makes curvature and covariant derivatives simultaneously small in Planck units while $|\delta_s D|=O(|c|/\ell^4)$ (for $b=\sigma/(1+\sigma)$ at $\sigma=1$, $h=0$, one scalar and $\ell=10^6\ell_P$, $\delta_s D=c/(24\ell^4)\approx 5.53\times 10^{-29}\ell_P^{-2}$; for the scaled compact witness of §4.3, $\mathcal{E}\ge 64|c|/(3\ell^4)$). Thus (1) excludes an *exact* trace solution, but does **not** prove an effective-field-theory obstruction above omitted higher-curvature truncation errors.
- **Energy conditions:** On every nontrivial wall, the axial null contractions $G(e_0\pm e_1,e_0\pm e_1)=\pm 4p$ imply that the total geometric tensor $G/\kappa$ violates NEC, WEC, DEC, and SEC globally at changing axial points. By contrast, all four energy conditions for $T^Q$ and for the residual tensor $G-\kappa T^Q$ are **undetermined** by a scalar trace equation alone; no matter realization is implied.
- **Stationarity and metric subclass:** The proof gives no time-dependent extension (the frame derivatives and stationary $\Box R$ in (4) require time independence; a separate reduced axial front–back parity test for time-dependent pulses is formalized in [`alcubierre-axial-trace`](../proofs/alcubierre-axial-trace/), plain receipt 172) and does not cover non-unit lapse, non-flat spatial slices, or non-radial shift profiles.

### 5.3 Prior work

- [Rodal, *Gen. Relativ. Gravit.* 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9) (checked on [arXiv:2512.20738v1, HTML §6 Eqs. (19)–(23)](https://arxiv.org/html/2512.20738v1#S6); PDF Eqs. (9)–(12), Appendix A) gives closed expressions for the Einstein trace, trace-adjusted Ricci square and Weyl square; his $G,r_1,I$ correspond here to $-R,J-R^2/4,C^2$, respectively. [Mattingly et al., arXiv:2010.13693](https://arxiv.org/abs/2010.13693) also compute constant-speed Alcubierre invariants, and [Varieschi and Burstein, arXiv:1208.3706, Eqs. (3)–(9)](https://arxiv.org/pdf/1208.3706) instead vary a Weyl action to obtain a Bach equation rather than this trace law. The curvature invariants themselves are not the contribution claimed here, and the $h=0$ projection follows readily from those published formulas plus nontriviality; the distinctive step here is handling **arbitrary constant $h$** via the vanishing-endpoint flux $\Phi$ in (5) (and the uniform compact-transition bounds of §4.3).
- [Lobo and Visser, gr-qc/0406083, Eqs. (11)–(12) and Appendix A](https://arxiv.org/pdf/gr-qc/0406083) obtain the negative Eulerian density and orthonormal Einstein components; $p=v f'(\sqrt{s})/(2\sqrt{s})$ reproduces their density and axial $2p$ after relabeling axes and restoring $8\pi G_{\rm N}$. [Santiago, Schuster and Visser, *Phys. Rev. D* 105, 064038 (2022), arXiv:2105.03079](https://arxiv.org/abs/2105.03079) establish NEC/WEC/DEC/SEC violation for generic warp drives across all observers. [Rodal, arXiv:2512.18008, §4.2, Fig. 6](https://arxiv.org/html/2512.18008v1#S4.F6) identifies a type-IV axial cut for his Alcubierre example; the interval result in Appendix A.1 uses $p(r)\ne0$ and makes no claim on flat plateaus, while non-circularity reconciles it with [Martín-Moruno and Visser, *Phys. Rev. D* 103, 124003 (2021)](https://arxiv.org/pdf/2102.13551).
- [Pfenning and Ford, *Class. Quantum Grav.* 14, 1743 (1997), gr-qc/9702026](https://arxiv.org/abs/gr-qc/9702026) constrain Alcubierre wall thickness and total negative energy via flat-space quantum inequalities. [Hiscock, gr-qc/9707024, Eqs. (17)–(24)](https://arxiv.org/pdf/gr-qc/9707024) studies a two-dimensional conformal field in a stationary, asymptotically empty state and finds a freely falling divergence at a superluminal horizon (Eqs. (23)–(24)). [Finazzi, Liberati and Barceló, arXiv:0904.0141](https://arxiv.org/abs/0904.0141) study dynamical superluminal bubbles and growing stress near the front white horizon. Neither a horizon, a speed threshold, nor a worldline quantum inequality enters (5).

A targeted search for competing results on Alcubierre curvature invariants, conformal trace equations and semiclassical backreaction found no equivalent signed three-angle inequality with arbitrary $h$ and affine trace additions (nor the uniform error bounds of §4.3). This is a limited comparison, not a claim of priority.

## 6. Verification boundary

Two distinct verification layers apply to this note:

1. **Lean formal root (reduced formulas only):** The formal project [`alcubierre-mode-trace`](../proofs/alcubierre-mode-trace/) (replay guide: [`research/proofs.md`](../proofs.md)) names the conjunction `WarpSource.subvacuum_and_source_obstruction` (`Challenge.lean:75–88`, `src/Main.lean:260–277`). The existing **plain** comparator receipt **114** ([`receipts.json`](../proofs/alcubierre-mode-trace/receipts.json)) records `accepted`, exit code `0`, with `nanoda` and `lean-default`:

   | File | SHA-256 |
   |---|---|
   | `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
   | `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

   Submission 147 reports zero errors and zero sorries; the listed axioms are `propext`, `Classical.choice`, `Quot.sound`. The receipt's `sorry` warning concerns the frozen challenge statement. The archived inputs (`lean-toolchain`: `leanprover/lean4:v4.35.0`, `lakefile.toml`, `lake-manifest.json`, `comparator.json`, `SHA256SUMS`) preserve the historical warning that the manifest `inputRev` (`v4.35.0`) differed from the `lakefile.toml` commit pin (`56a005855ea17e0b0958f73ec801ae140b0a1679`). This is a record of that local acceptance, **not** an independent clean replay or a paranoid check.
2. **Runnable exact-rational CAS script (outside Lean):** [`../alcubierre/verify_p05_invariants.py`](../alcubierre/verify_p05_invariants.py) (zero external dependencies; run `python3 research/alcubierre/verify_p05_invariants.py`) independently verifies the metric-to-invariant reduction (§2), the quadratic obstruction and rational witness (§3), the algebraic identities and polynomial integrals of §4 (`P05b.1`, `P05f–f.3`, `P05g–g.1`), and the Appendix A Frobenius 4-form and mode map. Computer-algebra execution is explicitly distinct from Lean kernel certification.

The Lean-checked result begins with explicit scalar formulas (2)–(4), the density and block equations, and the mode function. It does **not** certify the passage from the metric to those formulas (§2), the analytical extensions (§4), the non-circularity check (Appendix A.1), a physical trace law (§5), or a universal source obstruction. No human specialist review in quantum field theory on curved spacetime has been performed.

## Appendix A. Additional bundled conjuncts in receipt 114

The frozen Lean theorem `WarpSource.subvacuum_and_source_obstruction` bundles two logically independent conjuncts alongside Theorem (1) and the scalar drop. They are separated here so the main text remains focused on the angular trace obstruction without altering the frozen root.

### A.1 Equatorial density and axial Einstein block

For every wall and every $0<s_1<s_2$ with $b(s_1)\ne b(s_2)$, the mean value theorem gives $r\in(s_1,s_2)$ with $p(r)=(b(s_2)-b(s_1))/(s_2-s_1)\ne0$. Such intervals exist by continuity at zero and the nonzero tail. The frame calculation gives $G_{00}=-(s-u)p^2=:\rho(s,u)$, so

$$
\rho(r,0)\le -s_1\left(\frac{b(s_2)-b(s_1)}{s_2-s_1}\right)^2<0.
$$

On the **axis** at that same squared radius, the mixed Einstein tensor $G^a{}_b$ has a decoupled $(0,1)$ block with rows $(0,-2p)$ and $(2p,0)$. The real equations $-2p\ell=\lambda t$, $2pt=\lambda\ell$ imply $2p(t^2+\ell^2)=0$, impossible for $t\ne0$. This rules out a timelike eigenvector there (Hawking–Ellis type IV at $p(r)\ne0$). The density bound is on the **equator**, not at that axial point, and neither assertion identifies the witness of (1).

This axial block does **not** conflict with [Martín-Moruno and Visser, *Phys. Rev. D* 103, 124003 (2021), §3.5, Eqs. (3.40)–(3.53)](https://arxiv.org/pdf/2102.13551), whose on-axis type-I conclusion starts from a circular block metric. In cylindrical coordinates $(t,x,\varrho,\phi)$ with $s=x^2+\varrho^2$, the Killing one-forms $K^\flat=(b^2-1)dt-b\,dx$ and $Z^\flat=\varrho^2 d\phi$ satisfy

$$
K^\flat\wedge Z^\flat\wedge dK^\flat = 2\varrho^3(1+b^2)p\,dt\wedge d\phi\wedge d\varrho\wedge dx,
$$

which is nonzero arbitrarily close to the changing axis even for a subluminal wall with $|b|<1$, violating circularity in a neighborhood (compare [Babichev and Mazza, Eq. (1)](https://arxiv.org/html/2505.08880v3#S2.E1)).

### A.2 Independent scalar mode conjunct

An independent conjunct concerns only the scalar mode function (named `mode` in `Challenge.lean`)

$$
\mathcal{M}_{a,\varphi}(\theta)=\frac{a^2-a\cos(\theta-\varphi)}{1+a^2/2}.
$$

For every $0<a<1$ and real $\varphi$, $\mathcal{M}_{a,\varphi}<0$ and $\mathcal{M}_{a,\varphi+\pi}>0$ near $\theta=\varphi$, by evaluation there and continuity. Integrating the cosine over one period gives $\int_{\varphi}^{\varphi+2\pi}\mathcal{M}_{a,\varphi}\,d\theta=2\pi a^2/(1+a^2/2)>0$ (the frozen statement certifies positivity of the integral). This phase variable has no connection to the polar angle $\theta$ of §1, and the calculation neither prepares a quantum state nor supplies a source for the wall. In flat-space quantum optics/QFT, [Kuo and Ford, gr-qc/9304008, Eqs. (2.15)–(2.16)](https://arxiv.org/pdf/gr-qc/9304008) obtain the same cosine phase dependence for a vacuum-plus-two-particle state under $\epsilon=a/\sqrt{2}$ and $2\theta_{\rm KF}=\theta-\varphi$; because the intermediate bilinear expression and the displayed final line of (2.16) in that version differ by a factor of two, we compare phase structure only and do not rely on an unexamined absolute normalization.
