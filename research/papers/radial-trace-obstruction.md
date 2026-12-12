# A signed angular obstruction for stationary radial Alcubierre profiles

## Abstract

Can an exact local four-dimensional trace equation hold on every sphere of a stationary, constant-velocity, unit-lapse, flat-slice radial Alcubierre wall along one travel axis? For a prescribed residual consisting of the scalar curvature, the Weyl square with nonzero constant coefficient $c$, arbitrary constant multiples of the Euler scalar and $\Box R$, and arbitrary terms affine in $\cos^2\theta$, the answer is no. At some radius $s>0$ (depending on the coefficients), the quadratic coefficient in $\cos^2\theta$—equivalently twice a three-angle second difference—has the strict sign of $c$. The difference isolates a nonnegative square and a radial derivative whose flux vanishes at both ends, yielding a conformal-anomaly trace corollary for any nonzero net Weyl coefficient without integrating a fourth derivative or assuming monotonicity. The proof excludes only this exact pointwise trace equation on this restricted metric class; it does not rule out general sources, establish an effective-field-theory discrepancy above higher-curvature truncation errors, or construct a quantum state. The reduction from the metric to the reduced scalar formulas is verified by hand and exact computer algebra, not certified in Lean.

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

## 2. From the metric to the reduced formulas (by hand and exact algebra)

This section is **not machine-certified in Lean** (it has been checked both by hand and by independent exact polynomial algebra in Python, which is distinct from Lean kernel certification). Use the orthonormal frame $e_0=\partial_t+b\partial_x$, $e_i=\partial_i$ for $i=1,2,3$ along $x,y,z$. Define $R_{abcd}=g(e_a,([\nabla_c,\nabla_d]-\nabla_{[e_c,e_d]})e_b)$, $R_{bd}=R^a{}_{bad}$, where $\nabla_c=\nabla_{e_c}$. Write $b_i=\partial_i b$, $S_{ij}=(b_i\delta_{1j}+b_j\delta_{1i})/2$, $\Omega_{ij}=S_{ij}-b_i\delta_{1j}$. The only nontrivial brackets are $[e_0,e_i]=-b_i e_1$. The Koszul formula gives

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

### Analytical remark: adding $\gamma R^2$ (outside receipt 114)

The following extension is **analytical only** and not part of the formal certificate in §6. Consider $D_\gamma=D+\gamma R^2$ with constant $\gamma\in\mathbb R$, which adds $\gamma A^2$ to $[u^2]D$ and $c\gamma s^2 A^2/2$ to (5), giving $[u^2]D_\gamma=K:=\frac{16}{3}cT^2+\gamma A^2-4h(b^2A')'$.

- If $c\gamma\ge0$, the extra term $c\gamma A^2$ is nonnegative everywhere, so the proof above still gives $c\,\delta_s D_\gamma>0$ at some $s>0$.
- If $h=0$, the strict sign $c\,\delta_s D_\gamma>0$ holds at some $s>0$ for **every** $\gamma\in\mathbb R$: the continuous function $|b|^{3/4}|p|$ vanishes at $0$ and as $s\to\infty$ without vanishing identically, so at a positive interior maximum differentiating $b^3p^4$ gives $(b^3p^4)'=\frac12 b^2p^3 A=0$, hence $A=0$ and $T=-3p^2/4\ne0$, leaving $cK=\frac{16}{3}c^2T^2>0$.
- If $c\gamma<0$ and $h\ne0$, the **sign** extension fails in general. For $c=1$, $h=-1$, start from $b_0(s)=s/(1+s)$ whose $A=(6-16s)/(1+s)^4$ has a unique positive simple zero at $s_0=3/8$, and perturb to $b(s)=b_0(s)-(s-s_0)^4\chi((s-s_0)/\epsilon)$ with smooth bump $\chi$ equal to $1$ near $0$ and supported in $(-1,1)$. For small $\epsilon>0$, $s_0$ remains the sole positive zero of $A$, while $k(s_0)$ drops by $24$, yielding $K_0(s_0):=\frac{16}{3}T^2+4(b^2A')'=-2735573760/214358881<0$. Since $K_0<0$ for large $s$ and $A^2$ is bounded away from zero outside a neighborhood of $s_0$, taking $\gamma<0$ sufficiently negative makes $K<0$ everywhere. By contrast, writing $r_\gamma=\gamma/c$ and absorbing $(bp^3)'=p^4+3Tp^2$ into the vanishing-endpoint flux via the exact identities
  $$A^2=64T^2+4p^4+32(bp^3)'=100T^2-36(T+p^2/3)^2+40(bp^3)'$$
  yields $c\,\delta_s D_\gamma>0$ somewhere for $-4/75\le r_\gamma<0$ and $c\,\delta_s D_\gamma<0$ somewhere for $r_\gamma\le -1/12$. These regimes do not exhaust general nonconformal matter.

## 4. Ancillary conjuncts in the frozen formal statement

The frozen Lean theorem in §6 bundles two logically independent conjuncts alongside (1) and the scalar drop. We separate them here for exposition without modifying the frozen root.

### 4.1 Equatorial density and axial Einstein block

For every wall and every $0<s_1<s_2$ with $b(s_1)\ne b(s_2)$, the mean value theorem gives $r\in(s_1,s_2)$ with $p(r)=(b(s_2)-b(s_1))/(s_2-s_1)\ne0$. Such intervals exist by continuity at zero and the nonzero tail. The frame calculation gives $G_{00}=-(s-u)p^2=:\rho(s,u)$, so

$$
\rho(r,0)\le -s_1\left(\frac{b(s_2)-b(s_1)}{s_2-s_1}\right)^2<0.
$$

On the **axis** at that same squared radius, the mixed Einstein tensor $G^a{}_b$ has a decoupled $(0,1)$ block with rows $(0,-2p)$ and $(2p,0)$. The real equations $-2p\ell=\lambda t$, $2pt=\lambda\ell$ imply $2p(t^2+\ell^2)=0$, impossible for $t\ne0$. This rules out a timelike eigenvector there (Hawking–Ellis type IV at $p(r)\ne0$). The density bound is on the **equator**, not at that axial point, and neither assertion identifies the witness of (1).

This axial block does **not** conflict with [Martín-Moruno and Visser, §3.5, Eqs. (3.40)–(3.53)](https://arxiv.org/pdf/2102.13551), whose on-axis type-I conclusion starts from a circular block metric. In cylindrical coordinates $(t,x,\varrho,\phi)$ with $s=x^2+\varrho^2$, the Killing one-forms $K^\flat=(b^2-1)dt-b\,dx$ and $Z^\flat=\varrho^2 d\phi$ satisfy

$$
K^\flat\wedge Z^\flat\wedge dK^\flat = 2\varrho^3(1+b^2)p\,dt\wedge d\phi\wedge d\varrho\wedge dx,
$$

which is nonzero arbitrarily close to the changing axis even for a subluminal wall with $|b|<1$, violating circularity in a neighborhood (compare [Babichev and Mazza, Eq. (1)](https://arxiv.org/html/2505.08880v3#S2.E1)).

### 4.2 Independent scalar mode conjunct

An independent conjunct concerns only the scalar mode function (named `mode` in `Challenge.lean`)

$$
\mathcal{M}_{a,\varphi}(\theta)=\frac{a^2-a\cos(\theta-\varphi)}{1+a^2/2}.
$$

For every $0<a<1$ and real $\varphi$, $\mathcal{M}_{a,\varphi}<0$ and $\mathcal{M}_{a,\varphi+\pi}>0$ near $\theta=\varphi$, by evaluation there and continuity. Integrating the cosine over one period gives $\int_{\varphi}^{\varphi+2\pi}\mathcal{M}_{a,\varphi}\,d\theta=2\pi a^2/(1+a^2/2)>0$ (the frozen statement certifies positivity of the integral). This phase variable has no connection to the polar angle $\theta$ of §1, and the calculation neither prepares a quantum state nor supplies a source for the wall. In flat-space quantum optics/QFT, [Kuo and Ford, gr-qc/9304008, Eqs. (2.15)–(2.16)](https://arxiv.org/pdf/gr-qc/9304008) obtain the same cosine phase dependence for a vacuum-plus-two-particle state under $\epsilon=a/\sqrt{2}$ and $2\theta_{\rm KF}=\theta-\varphi$; because the intermediate bilinear expression and the displayed final line of (2.16) in that version differ by a factor of two, we compare phase structure only and do not rely on an unexamined absolute normalization.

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

- **Prescribed exact equation, not EFT or general sources:** Here the residual is **prescribed**, not derived from a renormalized quantum state on a curved wall. Any additional trace with a $\cos^4\theta$ harmonic can cancel (5). Moreover, rescaling a smooth wall by $s\mapsto s/\ell^2$ at macroscopic thickness $\ell\gg\ell_P$ makes curvature and covariant derivatives simultaneously small in Planck units while $|\delta_s D|=O(|c|/\ell^4)$ (for $b=\sigma/(1+\sigma)$ at $\sigma=1$, $h=0$, one scalar and $\ell=10^6\ell_P$, $\delta_s D=c/(24\ell^4)\approx 5.53\times 10^{-29}\ell_P^{-2}$). Thus (1) excludes an *exact* trace solution, but does **not** prove an effective-field-theory obstruction above omitted higher-curvature truncation errors.
- **Energy conditions:** On every nontrivial wall, the axial null contractions $G(e_0\pm e_1,e_0\pm e_1)=\pm 4p$ imply that the total geometric tensor $G/\kappa$ violates NEC, WEC, DEC, and SEC globally at changing axial points. By contrast, all four energy conditions for $T^Q$ and for the residual tensor $G-\kappa T^Q$ are **undetermined** by a scalar trace equation alone; no matter realization is implied.
- **Stationarity and metric subclass:** The proof gives no time-dependent extension (the frame derivatives and stationary $\Box R$ in (4) require time independence) and does not cover non-unit lapse, non-flat spatial slices, or non-radial shift profiles.

### 5.3 Prior work

- [Rodal, *Gen. Relativ. Gravit.* 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9) (checked on [arXiv:2512.20738v1, HTML §6 Eqs. (19)–(23)](https://arxiv.org/html/2512.20738v1#S6); PDF Eqs. (9)–(12), Appendix A) gives closed expressions for the Einstein trace, trace-adjusted Ricci square and Weyl square; his $G,r_1,I$ correspond here to $-R,J-R^2/4,C^2$, respectively. [Mattingly et al., arXiv:2010.13693](https://arxiv.org/abs/2010.13693) also compute constant-speed Alcubierre invariants, and [Varieschi and Burstein, arXiv:1208.3706, Eqs. (3)–(9)](https://arxiv.org/pdf/1208.3706) instead vary a Weyl action to obtain a Bach equation rather than this trace law. The curvature invariants themselves are not the contribution claimed here, and the $h=0$ projection follows readily from those published formulas plus nontriviality; the distinctive step here is handling **arbitrary constant $h$** via the vanishing-endpoint flux $\Phi$ in (5).
- [Lobo and Visser, gr-qc/0406083, Eqs. (11)–(12) and Appendix A](https://arxiv.org/pdf/gr-qc/0406083) obtain the negative Eulerian density and orthonormal Einstein components; $p=v f'(\sqrt{s})/(2\sqrt{s})$ reproduces their density and axial $2p$ after relabeling axes and restoring $8\pi G_{\rm N}$. [Santiago, Schuster and Visser, *Phys. Rev. D* 105, 064038 (2022), arXiv:2105.03079](https://arxiv.org/abs/2105.03079) establish NEC/WEC/DEC/SEC violation for generic warp drives across all observers. [Rodal, arXiv:2512.18008, §4.2, Fig. 6](https://arxiv.org/html/2512.18008v1#S4.F6) identifies a type-IV axial cut for his Alcubierre example; the interval result in §4.1 uses $p(r)\ne0$ and makes no claim on flat plateaus, while non-circularity reconciles it with [Martín-Moruno and Visser, *Phys. Rev. D* 103, 124003 (2021)](https://arxiv.org/pdf/2102.13551).
- [Pfenning and Ford, *Class. Quantum Grav.* 14, 1743 (1997), gr-qc/9702026](https://arxiv.org/abs/gr-qc/9702026) constrain Alcubierre wall thickness and total negative energy via flat-space quantum inequalities. [Hiscock, gr-qc/9707024, Eqs. (17)–(24)](https://arxiv.org/pdf/gr-qc/9707024) studies a two-dimensional conformal field in a stationary, asymptotically empty state and finds a freely falling divergence at a superluminal horizon (Eqs. (23)–(24)). [Finazzi, Liberati and Barceló, arXiv:0904.0141](https://arxiv.org/abs/0904.0141) study dynamical superluminal bubbles and growing stress near the front white horizon. Neither a horizon, a speed threshold, nor a worldline quantum inequality enters (5).

A targeted search for competing results on Alcubierre curvature invariants, conformal trace equations and semiclassical backreaction found no equivalent signed three-angle inequality with arbitrary $h$ and affine trace additions. This is a limited comparison, not a claim of priority.

## 6. Verification boundary

The formal project [`alcubierre-mode-trace`](../proofs/alcubierre-mode-trace/) (replay guide: [`research/proofs.md`](../proofs.md)) names the conjunction `WarpSource.subvacuum_and_source_obstruction` (`Challenge.lean:75–88`, `src/Main.lean:260–277`). Separate audits compared the frozen statement with the submitted theorem and checked the geometry by hand and by exact polynomial algebra. The existing **plain** comparator receipt **114** ([`receipts.json`](../proofs/alcubierre-mode-trace/receipts.json)) records `accepted`, exit code `0`, with `nanoda` and `lean-default`:

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

Submission 147 reports zero errors and zero sorries; the listed axioms are `propext`, `Classical.choice`, `Quot.sound`. The receipt's `sorry` warning concerns the frozen challenge statement. The archived inputs (`lean-toolchain`: `leanprover/lean4:v4.35.0`, `lakefile.toml`, `lake-manifest.json`, `comparator.json`, `SHA256SUMS`) preserve the historical warning that the manifest `inputRev` (`v4.35.0`) differed from the `lakefile.toml` commit pin (`56a005855ea17e0b0958f73ec801ae140b0a1679`). This is a record of that local acceptance, not an independent clean replay or a paranoid check. The Lean-checked result begins with explicit scalar formulas (2)–(4), the density and block equations, and the mode function. It does **not** certify the passage from the metric to those formulas (§2), the analytical $\gamma R^2$ remark (§3), the non-circularity check (§4.1), a physical trace law (§5), or a universal source obstruction. No human specialist review in quantum field theory on curved spacetime has been performed.
