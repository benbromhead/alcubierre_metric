# A signed angular obstruction for stationary radial Alcubierre profiles

## Abstract

Can a local four-dimensional trace equation hold on every sphere of a stationary radial Alcubierre wall? For a residual consisting of the scalar curvature, Weyl square with nonzero coefficient, arbitrary constant multiples of the Euler scalar and the wave operator on scalar curvature, and arbitrary terms affine in squared axial distance, the answer is no. At some radius a three-angle second difference has the strict sign of the Weyl coefficient. The difference isolates a square and a radial derivative whose flux vanishes at both ends. We prove the reduced result without integrating a fourth derivative or assuming monotonicity. The reduction from the metric is a separate hand calculation.

## 1. Statement

In units with light speed and $8\pi G_{\rm N}$ equal to one, consider

$$
g=-dt^2+(dx-b(s)\,dt)^2+dy^2+dz^2,\qquad
s=x^2+y^2+z^2,\quad u=x^2,\quad w=s-u.
$$

Here **stationary** means independent of comoving time; we do not require $\partial_t$ to be everywhere timelike. The constant-speed [Alcubierre metric](https://arxiv.org/abs/gr-qc/0009013) with laboratory shift in the line element $dX-vf\,dt$ gives this form by $x=X-vt$, $b(s)=v(f(\sqrt{s})-1)$. On a sphere $s>0$, $u/s=\cos^2\theta$ for polar angle from the travel axis. All radial derivatives below are in **squared** radius $s$.

A wall consists of five real functions on $\mathbb R$ with pointwise derivatives

$$
b'=p,\quad p'=q,\quad q'=j,\quad j'=k\qquad(s\ge0),
$$

including ordinary two-sided derivatives at zero, and

$$
b(0)=0,\qquad b(s)\to L\in\mathbb R\setminus\{0\},\qquad
p(s),q(s),j(s)\to0\qquad(s\to+\infty).
$$

There is no continuity or decay condition on $k$. For example, let $H(t)=e^{-1/t}$ for $t>0$ and zero otherwise. All right derivatives vanish at zero since exponential decay dominates every power of $1/t$. Then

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

Thus $D$ cannot vanish at all three angles on every sphere. The sign of the *unweighted* difference reverses for negative $c$. The theorem does not assert a sign on every sphere. Separately, for every wall there exists $s>0$ with $R(s,s)<R(s,0)$.

## 2. From the metric to the reduced formulas (by hand)

This section is **not machine-certified**. Use the orthonormal frame $e_0=\partial_t+b\partial_x$, $e_i=\partial_i$ for $i=1,2,3$ along $x,y,z$. Define $R_{abcd}=g(e_a,([\nabla_c,\nabla_d]-\nabla_{[e_c,e_d]})e_b)$, $R_{bd}=R^a{}_{bad}$, where $\nabla_c=\nabla_{e_c}$. Write $b_i=\partial_i b$, $S_{ij}=(b_i\delta_{1j}+b_j\delta_{1i})/2$, $\Omega_{ij}=S_{ij}-b_i\delta_{1j}$. The only nontrivial brackets are $[e_0,e_i]=-b_i e_1$. The Koszul formula gives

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

For the Riemann contraction each antisymmetric pair contributes a factor two; off-diagonal pair entries occur twice, with a minus sign for an odd number of time indices. Since $x^2y^2=uw$, writing $M=4uw((T+2P)^2-q^2)$ gives

$$
\begin{aligned}
I&=4\big[(-2F+Pw)^2+10P^2w^2+2\{M-(p+2qw)^2-P\}\big],\\
J&=4(F+Pw)^2+4(F-Pw)^2+4P^2w^2+2\{M-4(p+qw)^2\}.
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

The last identity uses (4); the spatial Laplacian contributes nothing at this order. Since $\delta_s$ kills affine functions and sends $u^2$ to $s^2/2$, we have the exact identity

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

The scalar drop alone does not locate the signed witness. For $b=s/(1+s)$ on $s\ge0$ (extended by the same formula near zero), $c=h=1$ and $s=1$, one gets $A=-5/8$ but $\Phi'=9/32$ and $c\delta_sD=-25/48$. The restriction $c\ne0$ matters: with $c=e=h=0$, taking $m=-U$, $n=-A$ cancels the entire residual. Even for $c\ne0$, allowing a freely chosen quadratic term as well as $m,n$ would permit cancellation coefficient by coefficient.

## 4. Separate conclusions in the formal statement

For every wall and every $0<a<d$ with $b(a)\ne b(d)$, the mean value theorem gives $r\in(a,d)$ with $p(r)=(b(d)-b(a))/(d-a)\ne0$. Such intervals exist by continuity at zero and the nonzero tail. The frame calculation gives $G_{00}=-(s-u)p^2=:\rho(s,u)$, so

$$
\rho(r,0)\le -a\left(\frac{b(d)-b(a)}{d-a}\right)^2<0.
$$

On the **axis** at that same squared radius, the mixed Einstein tensor has a decoupled $(0,1)$ block with rows $(0,-2p)$ and $(2p,0)$. The real equations $-2p\ell=\lambda t$, $2pt=\lambda\ell$ imply $2p(t^2+\ell^2)=0$, impossible for $t\ne0$. This rules out a timelike eigenvector there. The density bound is on the **equator**, not at that axial point, and neither assertion identifies the witness of (1).

An independent conjunct concerns only the scalar mode function

$$
M_{a,\varphi}(\theta)=\frac{a^2-a\cos(\theta-\varphi)}{1+a^2/2}.
$$

For every $0<a<1$ and real $\varphi$, $M_{a,\varphi}<0$ and $M_{a,\varphi+\pi}>0$ near $\theta=\varphi$, by evaluation there and continuity. Integrating the cosine over one period gives $\int_{\varphi}^{\varphi+2\pi}M_{a,\varphi}\,d\theta=2\pi a^2/(1+a^2/2)>0$. This phase variable has no connection to the polar angle. The calculation neither prepares a quantum state nor supplies a source for the wall.

## 5. Comparison and limits

The trace basis is motivated by the four-dimensional conformal anomaly; [Asorey, Gorbar and Shapiro](https://arxiv.org/abs/hep-th/0307187) analyze the distinction between the Euler and Weyl terms and the ambiguity of the derivative term. Here the residual is **prescribed**, not derived from a quantum theory. If a model requires $D=0$ pointwise, (1) excludes these walls in that model. The proof says nothing comparable for unrestricted angular source traces, and does not calculate a renormalized stress tensor. It gives no time-dependent extension: the frame derivatives and the stationary wave operator used in (4) depend on time independence.

- [Rodal, arXiv:2512.20738, Eqs. (21)–(23)](https://arxiv.org/html/2512.20738v1#S6) gives closed expressions for the Einstein trace, trace-adjusted Ricci square and Weyl square. His $G,r_1,I$ correspond here to $-R,J-R^2/4,C^2$, respectively. The curvature invariants themselves are not the contribution claimed here.
- [Lobo and Visser, gr-qc/0406083, Eqs. (11)–(12) and Appendix A](https://arxiv.org/pdf/gr-qc/0406083) obtain the negative Eulerian density and orthonormal Einstein components. Indeed $p=v f'(\sqrt{s})/(2\sqrt{s})$ reproduces their density after relabeling axes and restoring $8\pi G_{\rm N}$. [Rodal, arXiv:2512.18008, §4.2, Fig. 6](https://arxiv.org/html/2512.18008v1#S4.F6) also identifies a type-IV axial cut for his Alcubierre example. The interval result above uses $p(r)\ne0$; it makes no such claim on flat portions.
- [Hiscock, gr-qc/9707024, Eqs. (17)–(22)](https://arxiv.org/pdf/gr-qc/9707024) studies a two-dimensional conformal field with a stationary, asymptotically empty state and finds a superluminal horizon divergence. [Finazzi, Liberati and Barceló](https://arxiv.org/abs/0904.0141) study dynamical superluminal bubbles and growing stress near the front wall. Neither a horizon nor a speed threshold enters (5).

A targeted search for competing results on Alcubierre curvature invariants, conformal trace equations and semiclassical backreaction found no equivalent signed three-angle inequality with arbitrary $h$ and affine trace additions. This is a limited comparison, not a claim of priority.

## 6. Verification boundary

The formal project `alcubierre-mode-trace` names the conjunction `WarpSource.subvacuum_and_source_obstruction`. Separate audits compared the frozen statement with the submitted theorem and checked the geometry by hand. The existing **plain** comparator receipt **114** records `accepted`, exit code `0`, with `nanoda` and `lean-default`:

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

Submission 147 reports zero errors and zero sorries; the listed axioms are `propext`, `Classical.choice`, `Quot.sound`. The receipt's `sorry` warning concerns the frozen challenge statement. It also warns that the manifest was out of date because the Mathlib dependency revision changed. This is a record of that acceptance, not a fresh replay or a guarantee of a reproducible dependency lock. The checked result begins with explicit scalar formulas, the density and block equations, and the mode function. It does **not** certify the passage from the metric to those formulas, a physical trace law, or a universal source obstruction.
