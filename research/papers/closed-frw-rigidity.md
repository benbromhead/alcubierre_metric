# A two-end scalar calibration for closed Friedmann cosmology (A07d)

## Abstract

Let $v$ have four derivatives on $-\pi/2\le p<\eta<q\le\pi/2$. In an unreduced local curvature model, assume $\alpha\le0$, the residual null inequality $N\ge0$ everywhere, $(2\beta+4\alpha)\Xi<3$ pointwise (automatic for $\beta\le-2\alpha$), and both one-sided limits of $B$ zero. A signed derivative identity forces $v=h\cos\eta$. For $v=1/a>0$ and full unit round spatial sections this is closed de Sitter, **possibly cut in time**. A zero profile limit at an interior end excludes that cut; the two limits of $B$ alone do not.

Separately, for smooth positive $a$ on the entire cosmic axis, conformal duration at most $\pi$, $\alpha<0$, $\beta>0$ and global residual NEC, we obtain full de Sitter analytically under residual WEC through $\beta/|\alpha|=17/6$, or amplitude $A\le9/11$ through $51/2$. No end regularity is assumed in these tests. The full solution saturates geometric averaged null energy on complete achronal lines. For one unshifted $-18$ vector and $h\ell_P=10^{-3}$, $A\simeq1.91\times10^{-7}$, curvature derivatives vanish and $\min F>0.99999995$. For every nonempty unshifted field list admitted by the **strict** scalar test on a positive cosine, the residual supplies more than $21/52$ of the density. Neither rigidity nor the coupling sign selects a vacuum.

**Scope · v4.** This is the scalar argument supporting the closed entry in the [FRW synthesis](frw-classification.md) and [Track A](frw-anec-classification.md), not a second classification. §1 states the three A07d clauses. §§2–5 distinguish the separate A07j result from the analytical reduction, extensions and tests. §6 compares primary sources; §7 distinguishes public inputs from replay.

| Symbol | Meaning throughout |
|---|---|
| $p,q,I,\eta,T$ | strip endpoints, $I=(p,q)$, conformal time, $T=\tan\eta$ |
| $v,u,z,j,h$ | profile, its first three conformal derivatives, cosine amplitude |
| $t,a,H,k$ | cosmic time, scale factor, $\dot a/a$, spatial curvature index ($+1$ unless comparing models) |
| $X,Y,U;\lambda_t,\lambda_s$ | $u^2+v^2,-v(z+v),Y+2X$; temporal and spatial mixed Ricci eigenvalues |
| $G,G_N,\ell_P;T^Q,D$ | Einstein tensor, Newton constant, Planck length; local model term and residual $G-T^Q$ |
| $\rho,P;K$ | density, isotropic pressure; optional radiation constant added on the model side |
| $\alpha,\beta,C; f,F$ | effective coefficients, $C=2\beta+4\alpha$; $f=1-2\alpha U$, $F=f-2\beta X$ |
| $W,\Xi,r,N,Q,B$ | defect, coordinate quadratic, derivative auxiliary, residual null scalar, quartic primitive, boundary expression (§1) |
| $l,\lambda,J$ | null tangent, affine parameter, conserved spatial momentum magnitude |
| $S_X,A,D_i(L)$ | supremum of $X$, joint amplitude, relative variation on length $L$ (§3) |
| $b,\chi,c_*,s,B_s,Q_s$ | $-\alpha$, ratios $\beta/b,C/b$ for $b>0$, shift parameter, shifted boundary expression and bracket (§3) |
| $\delta,\Lambda,y$ | lower bound on $F$, prescribed source cosmological constant, $\beta h^2$ |
| $n_s,n_M,n_v,\kappa$ | real scalar, Majorana and vector counts; full source-action coefficient of $R^2$ |
| $L_0,x$ | example length unit and $\eta^2$ in §5 |

## 1. Scalar theorem and proof

Take real $\alpha,\beta,p,q$ with $-\pi/2\le p<q\le\pi/2$. Let $v,u,z,j:\mathbb R\to\mathbb R$ satisfy $v'=u$, $u'=z$, $z'=j$ and differentiability of $j$ at each point of $I$. Primes are ordinary derivatives in $\eta$. No continuity of $j'$ or endpoint jets is assumed. With $X,Y,C,T$ as above set

$$
\begin{aligned}
 W&=u+vT,&\Xi&=(u-vT)^2+2v^2T^2+6v^2,\\
 r&=v^2[-u(z+v)-v(j+u)]-4vuY,& N&=-2(1-CX-2\alpha Y)Y+2\alpha r',\\
 Q&=-vu^3/3-v^3u-(T^3/3+T)v^4,&B&=2\alpha r+2vW+2CQ.
\end{aligned}\tag{1}
$$

**Theorem (`ClosedRigid.closed_rigid`).**

1. Assume $\alpha\le0$, $C\Xi<3$ and $N\ge0$ at **every** point of $I$, and $\lim_{\eta\downarrow p}B=\lim_{\eta\uparrow q}B=0$. Then $W=Y=0$ on $I$ and some real $h$ satisfies $v=h\cos\eta$ throughout $I$. If $q<\pi/2$ and $\lim_{\eta\uparrow q}v=0$, then $v\equiv0$ on $I$. Separately, if $p>-\pi/2$ and $\lim_{\eta\downarrow p}v=0$, then $v\equiv0$ there.
2. Independently, for all real $\alpha,\beta,h$, the jets $(h\cos\eta,-h\sin\eta,-h\cos\eta,h\sin\eta)$ give $N=0$ for **all** real $\eta$, and $B=0$ wherever $\cos\eta\ne0$.
3. Independently, for all real $\alpha,\beta,x_0,x_1,\tau$, if $C\le0$ then $C[(x_1-x_0\tau)^2+2x_0^2\tau^2+6x_0^2]<3$.

**Proof.** Since $\cos\eta>0$ on $I$, $T'=1+T^2$. The jets make $r=v^2Y'-4vuY$ differentiable. Directly,

$$
(vW)'=u^2+vz+(1+T^2)v^2+2Tvu=W^2-Y,
$$
$$
Q'=-v(u^2+v^2)z-u^4/3-3v^2u^2-(1+T^2)^2v^4-4(T^3/3+T)v^3u.
$$

Subtracting $XY$ cancels $z$ and leaves

$$
-3(Q'-XY)=u^4+6v^2u^2+4(T^3+3T)v^3u+3(T^4+2T^2)v^4=W^2\Xi.
$$

The $2\alpha r'$ terms in $B'$ and $N$ agree. Hence

$$
\boxed{B'=N+\tfrac23(3-C\Xi)W^2-4\alpha Y^2.}\tag{2}
$$

Every summand is nonnegative. The mean value theorem on compact subintervals makes $B$ nondecreasing, without integrating a possibly discontinuous fourth derivative. The left limit bounds every value below and the right one above. Thus $B=B'=0$ and strict positivity forces $W=0$; no uniform gap is needed. Now $W'=z+v+TW$ gives $Y=0$ even for $\alpha=0$ or at zeros of $v$. Since $(v/\cos\eta)'=W/\cos\eta$, connectedness gives the cosine form. At either interior end the corresponding cosine is positive, proving the two extra implications. For the stated jets $z+v=j+u=0$ globally, so $Y=r=r'=N=0$; where cosine is nonzero, $u=-vT$ cancels both $vW$ and $Q$. Finally the quadratic in part 3 is nonnegative. This proves all three parts.

On the cosine $\Xi=6h^2$. For $\alpha\le0$, every real $h$ works when $C\le0$; otherwise $Ch^2<1/2$ is required. The identities persist at equality, but the strict hypothesis fails. Positive, negative and zero $h$ are scalar possibilities; only $h>0$ gives a positive scale factor.

**Weak inequality (analytical only).** Even $C\Xi\le3$ suffices with the other premises, by an extra argument. If $W\ne0$ on an open patch, the same squeeze gives $B=0$, $C\Xi=3$ there, and $\alpha r=0$ because either $\alpha=0$ or $Y$ vanishes throughout. Shrink to $vT\ne0$; $v$ cannot vanish identically and the zeros of $T$ are isolated. Factoring $Q=-vW(u^2-uvT+v^2T^2+3v^2)/3$ gives $C(u^2-uvT+v^2T^2+3v^2)=3$. Subtraction forces $u/v=2T+3/T$, so $v=c_0\sin^3\eta/\cos^2\eta$ with $c_0\ne0$. Then $\Xi=3c_0^2T^4(T^2+3)$ cannot be constant there. This is not a claim of optimality; §5 tests removing the bound altogether.

## 2. From the metric to the residual

Here and below impose smooth positive $a$ and full round $S^3$. Use $(-+++)$, $R^a{}_{bcd}=\partial_c\Gamma^a_{db}-\partial_d\Gamma^a_{cb}+\cdots$, $R_{bd}=R^a{}_{bad}$, $\Box=\nabla^a\nabla_a$. Set $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$ and absorb $8\pi G_N$ into all stresses. No separate cosmological term is on the left. In

$$
g=-dt^2+a^2\gamma=a^2(-d\eta^2+\gamma),\qquad d\eta=dt/a,\quad v=1/a,
$$

$\gamma$ is the unit round metric. $a,t$ have units of length; $\eta$ is dimensionless. Thus $v,h,H$ have inverse length, $X,Y,U,\Xi,N,B$ inverse length squared, $\alpha,\beta,K$ length squared. Dots mean cosmic derivatives, $\partial_t=v\partial_\eta$, so

$$
H=-u,\quad \dot H=-vz,\quad X=H^2+a^{-2},\quad Y=\dot H-a^{-2},\quad
\dot X=2HY,\quad r=v\dot U,\quad r'=\ddot U-H\dot U.
$$

Prescribe, without reduction of order or extra state term,

$$
\begin{aligned}
T^Q&=-\alpha H^{(1)}/6-\beta H^{(3)},\qquad D=G-T^Q,\\
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+g_{ab}R^2/2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-2RR_{ab}/3-g_{ab}R_{cd}R^{cd}/2+g_{ab}R^2/4.
\end{aligned}\tag{3}
$$

The nonspatial connection coefficients are $\Gamma^t_{ij}=Hg_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$ with their symmetric partners. With $\mathrm{Ric}(\gamma)=2\gamma$, contraction gives $R_{tt}=-3(\dot H+H^2)$ and $R_{ij}=(\dot H+3H^2+2/a^2)g_{ij}$. Thus $\lambda_t=3(X+Y)$, $\lambda_s=3X+Y$ (triple), $R=6U$. The orthonormal spatial Hessian of $R$ is $-H\dot R\,\delta_{ij}$. For $l^t=1$ put $\delta_R=\lambda_s-\lambda_t=-2Y$. Then

$$
\begin{aligned}
H^{(1)}_{ll}&=2(\ddot R-H\dot R-R\delta_R),& H^{(1)}_{tt}&=18YU-6H\dot R,\\
H^{(3)}_{ll}&=\lambda_s^2-\lambda_t^2-2R\delta_R/3=4XY,& H^{(3)}_{tt}&=-3X^2.
\end{aligned}
$$

For any nonzero null tangent this yields

$$
\rho_D=3X-3\beta X^2+\alpha(3YU-6H\dot U),\qquad
\frac{D_{ll}}{(l^t)^2}=\rho_D+P_D=-2FY+2\alpha(\ddot U-H\dot U)=N.\tag{4}
$$

Differentiating (4) with $\dot X=2HY$ gives $\dot\rho_D+3HN=0$ without dividing by $H$. Thus $N\ge0$ is **residual NEC**, not a matter realization, a geometric sign $-2Y\ge0$, or an averaged inequality. $F$ is the dimensionless coefficient of null Ricci curvature in this split, not a stability criterion.

<details>
<summary>Reproducible symbolic reduction (Python 3 with SymPy; run as a single block)</summary>

This independent recipe starts with the diagonal cosmic-time metric in a spherical coordinate patch. It forms the connection, Ricci tensor and scalar Hessian before contracting (3). The last assertions compare cosmic and conformal derivatives via the chain rule. The identities to check are zero differences, not numerical samples. This block is supplied for reproduction, not as an executed check or a Lean proof.

```python
import sympy as S
t, x, y, phi = coord = S.symbols('t x y phi', real=True)
a = S.Function('a', positive=True)(t)
al, be = S.symbols('alpha beta')
g = [-S.Integer(1), a**2, a**2*S.sin(x)**2,
     a**2*S.sin(x)**2*S.sin(y)**2]
idx = range(4)
def d(w, i=0):
    return S.diff(w, coord[i])
def simp(w):
    return S.simplify(S.trigsimp(S.expand(w)))
def eq(w, target=0):
    assert simp(w-target) == 0, w-target
conn = [[[simp(((i==k and d(g[i],j) or 0) + (i==j and d(g[i],k) or 0)
               - (j==k and d(g[j],i) or 0))/(2*g[i]))
          for k in idx] for j in idx] for i in idx]
def ric(i,j):
    return simp(sum(d(conn[k][i][j],k)-d(conn[k][i][k],j)
        + sum(conn[k][k][m]*conn[m][i][j]-conn[k][j][m]*conn[m][i][k]
              for m in idx) for k in idx))
Rij = [[ric(i,j) for j in idx] for i in idx]
eig = [simp(Rij[i][i]/g[i]) for i in idx]
R = simp(sum(eig))
def hess(i,j):
    return simp(d(d(R,j),i)-sum(conn[k][i][j]*d(R,k) for k in idx))
for i in idx:
    for j in range(i):
        eq(Rij[i][j]); eq(hess(i,j))
box = simp(sum(hess(i,i)/g[i] for i in idx))
sq = sum(w**2 for w in eig)
def residual(i):
    e = eig[i]
    first = 2*hess(i,i)/g[i]-2*box+R**2/2-2*R*e
    third = e**2-2*R*e/3-sq/2+R**2/4
    return simp(e-R/2+al*first/6+be*third)
rho = -residual(0)
v = 1/a
def prime(w):
    return simp(a*d(w))
u = prime(v); z = prime(u); j = prime(z)
H = d(a)/a; X = u**2+v**2; Y = -v*(z+v); U = Y+2*X
r = v**2*(-u*(z+v)-v*(j+u))-4*v*u*Y
N = -2*(1-(2*be+4*al)*X-2*al*Y)*Y+2*al*prime(r)
eq(R,6*U); eq(eig[0],3*(X+Y)); eq(r,v*d(U))
for i in range(1,4):
    eq(eig[i],3*X+Y); eq(rho+residual(i),N)
eq(rho,3*X-3*be*X**2+al*(3*Y*U-6*H*d(U)))
eq(d(rho)+3*H*N)
```

The spherical coordinates exclude their polar axes; the tensor identities extend there by smoothness. This calculation tests the local reduction, not any global causal claim.
</details>

## 3. End data, amplitude and the shifted comparison

**Regular ends.** At an end where $v\to0$ and $H,Y,\dot Y$ are bounded, $r=v(\dot Y+4HY)\to0$. Since $u=-H$ is bounded, extension by zero and the mean value theorem give $v=O(d)$ in conformal distance $d$ to that end. Even at a pole $T=O(1/d)$, so $vT$ stays bounded. In $Q=-v[u^3/3+v^2u+(vT)^3/3+v^2(vT)]$ and $vW$ the outer $v$ suffices. This proves the corresponding $B$ limit. With both ends regular, $\int d\eta/v$ and $\int d\eta/v^2$ diverge at each end; cosmic time covers $\mathbb R$.

Conversely, suppose $S_X=\sup_I X<\infty$ and both null affine tails $\int d\eta/v^2$ are infinite. Bounded $|v'|$ gives endpoint limits; a positive limit would give a finite tail. Hence both vanish. This argument alone does **not** bound $\dot Y$.

**Arcsine estimate.** For both zero limits and finite $S_X$, take $m>\sqrt{S_X}$. Then $|(\arcsin(v/m))'|=|u|/\sqrt{m^2-v^2}\le1$. Use the right end for $\eta\ge0$ and the left for $\eta<0$; the distance is at most $\pi/2-|\eta|$. Taking sine and letting $m\downarrow\sqrt{S_X}$ gives

$$
 |v|\le\sqrt{S_X}\cos\eta,\quad |vT|,|u|\le\sqrt{S_X-v^2},\qquad \Xi\le6S_X.\tag{5}
$$

Cosine attains the last bound. This is not $\Xi\le6X$ pointwise. For $C>0$, $CS_X<1/2$ suffices for the strict test, in particular $\beta S_X<1/4$ when $\alpha\le0$. Also $2X=\lambda_s-\lambda_t/3$ gives $C\Xi\le8c_1$ if $\beta>0,\alpha\le0$ and every $|\beta\lambda_i|\le c_1$; $c_1<3/8$ suffices. Neither amplitude estimate discharges the $B$ limits by itself.

**Joint diagnostic.** In the comoving frame set

$$
A=\sup_I\max(|\alpha R|,|\beta\lambda_t|,|\beta\lambda_s|),\qquad
D_i(L)=L^i\|\partial_t^iY\|_\infty/\|Y\|_\infty,\quad i=1,2.
$$

Use $L=\sqrt{|\alpha|},\sqrt{|\beta|},\ell_P$ separately, omitting zero lengths. Assign zero variation to $Y\equiv0$; otherwise require a finite nonzero denominator, not a quotient at individual zeros. Test $A\le9/11$ **and** both $D_i(L)\le1/10$ on all indicated lengths, not just small Planck curvature. These are chosen diagnostics, not an effective-theory error bound. For locally symmetric examples all covariant curvature derivatives vanish as well.

**Equality at a turn.** In (5) pass to the limit in the **two-point** Lipschitz inequality, including the zero endpoints. If $X=S_X$ at $H=0$, then $v=\sqrt{S_X}$ there. The limiting angle $\arcsin(v/\sqrt{S_X})$ reaches $\pi/2$, requiring at least $\pi/2$ on each side. Thus the strip is full and the peak is at zero. The lower bound from that peak and upper bounds from the ends coincide at $\pi/2-|\eta|$, so $v=\sqrt{S_X}\cos\eta$ on both halves. No differentiation at the peak or single-bounce assumption is needed. This concerns a **global** maximum of $X$, not a local turn.

**A07j compared, not merged.** The separate [shifted statement](../proofs/anec-m2-gh-7/Challenge.lean#L62) uses any real $s$, $b=-\alpha\ge0$, and

$$
\begin{aligned}
 B_s&=B+4bs v^2W^2T,\\
 Q_s&=1-(2C-2bs)v^2-(2C-2bs(1-s))v^2T^2
       +(4C/3+4bs)vWT-CW^2/3,\\
 B_s'&=N+2W^2Q_s+4b(Y-svWT)^2.
\end{aligned}\tag{6}
$$

Use $vW'=vTW-Y$ to differentiate. At $s=0$, $Q_0=1-C\Xi/3$. The shifted result requires $Q_s>0$, both **shifted** limits zero, the same strip, jets and global $N\ge0$. Regular ends give the limits since $v^2T=O(v)$, not the bracket. Its two algebraic tests are: for $d_s=6bs-2bs^2-C>0$ take $k_s\ge\max(2C-2bs,C/3+(C/3+2bs)^2/d_s)$ and require $k_sX<1$; or at $s=1/2$ require $C\ge9b/8$, both $X,v^2(1+T^2)\le S$ and $(2C-b/2)S<1$. These are sufficient, not necessary.

### 3.1. Automatic end control (analytical)

For §§3.1–3.2 take **smooth positive $a$ on $t\in\mathbb R$, full unit round slices, $\int_{\mathbb R}dt/a\le\pi$, $b=-\alpha>0$, and $N\ge0$ everywhere**, with no radiation transfer. Translate conformal time into the indicated strip. A complete achronal null geodesic implies the height bound (§4). These are not assumptions about arbitrary scalar jets.

**Bounded $X$ suffices.** Suppose $S_X<\infty$. Both $v$ limits vanish by Lipschitz continuity and infinite cosmic tails. In fixed time units, expanding (4) and completing a square gives
$$
 \ddot Y+3H\dot Y\le -6Y^2+\big[(CX-1)/b+4(H^2-v^2)\big]Y\le M_1
$$
for a finite $M_1\ge0$. On every unit interval the **signed** integral of $Y=\dot H-v^2$ has absolute value at most $M_2=2\sqrt{S_X}+S_X$. Continuity gives a point with $|Y|\le M_2$ in each of $[t-3,t-2]$ and $[t-1,t]$. Between them the mean value theorem gives $|\dot Y|\le2M_2$ somewhere. Integrating $(a^3\dot Y)^{\displaystyle\cdot}\le M_1a^3$ forward from there bounds $\dot Y(t)$ above by $(2M_2+3M_1)e^{9\sqrt{S_X}}$, since $|H|\le\sqrt{S_X}$. Time reversal gives the lower bound. Comparing again with the last unit interval bounds $Y$. The ends are therefore regular, including both $B_s$ limits for any fixed $s$. This is boundedness, not slow variation.

Here are three ways to get bounded $X$ without assuming regular ends.

* **Amplitude.** If $U\le M$ for some $M>0$ (in particular if $A<\infty$), then $\dot H\le M-2H^2$. A value $|H|>\sqrt M$ leads, orienting time to make $H$ negative, to finite-time blowup by integrating $\dot H\le-H^2$. Thus $|(\log v)^{\displaystyle\cdot}|\le\sqrt M$, and $\pi\ge\int_t^{t+1}v\,dt\ge v(t)e^{-\sqrt M}$.
* **Coupling.** For $C>0$, $F\ge\delta$ implies $CS_X\le1-\delta$. At any strict excess orient time so $H\ge0$. Then $2bY\ge CX-1+\delta>0$, $\dot H=Y+v^2>0$, $\dot X=2HY\ge0$ sustain the excess. A positive lower bound on $\dot H$ eventually implies $\dot H\ge CH^2/(4b)$ by the same inequality, impossible on a half-line. In particular $\delta\ge1$ is impossible.
* **Residual WEC, $\beta>0$.** First, $X>1/\beta$ forces $Y<0$. Otherwise start at $X_0>1/\beta$, $Y\ge0$ and orient to $H\ge0$. While $X\ge X_0$, $Y\ge0$, (4) and $\rho_D\ge0$ give
  $$
  2H\dot U\ge Y(Y+2X)+\mu_0 X^2,\qquad \mu_0=(\beta-1/X_0)/b>0.
  $$
  Thus $H>0$, $\dot X\ge0$, and at $Y=0$ one has $\dot Y=\dot U>0$, preventing exit. For $w_0=Y/X$, $\dot w_0=\dot U/X-2Hw_0(2+w_0)$. On $0\le w_0\le d_1$ this is at least $[\mu_0/2-2d_1(2+d_1)]\sqrt X$; take $d_1>0$ small. Eventually $w_0\ge d_1$ permanently, so $\dot H\ge d_1 H^2$, impossible.

  Now at any $X>2/\beta$ orient to contraction. Until $H=0$, $X$ and $v$ cannot decrease, so finite conformal duration forces a turn (possibly immediate). There $v_0^2>2/\beta$. On either side at distance $d\le\pi/4$, while $X>1/\beta$, $v''+v=-Y/v>0$. Variation of constants from the turn with kernel $\sin(d-\xi)$ gives $v\ge v_0\cos d$, preventing first exit. An end within that distance would have finite cosmic time. All such turns lie in the compact interior interval $[p+\pi/4,q-\pi/4]$ if any exist. Their bounded $v_0^2$ bounds every initial $X>2/\beta$.

### 3.2. Sufficient tests on the whole axis (analytical)

With $S_X<\infty$ and $\beta>0$, a noncosine has no global $X$ maximum at $H=0$ by the two-point argument. At any other maximum $Y=0$ and $H\dot U=H\dot Y\le0$. If the supremum is not attained, maximize $X-\epsilon\sqrt{1+t^2}$. Comparison with each fixed time gives $X\to S_X$; maximizers escape compact sets, $|\dot X|\le\epsilon$, $\ddot X\le\epsilon$. There $v\to0$, $H^2\to S_X>0$, $Y\to0$ and
$$
 H\dot U=\ddot X/2-\dot H Y+4H^2Y,\qquad \limsup H\dot U\le0
$$
by §3.1. Thus the Ricci eigenvalues give $3\beta S_X\le A$, and under WEC (4) gives $0\le3S_X(1-\beta S_X)$, hence $\beta S_X\le1$. On a cosine these bounds follow directly. This strengthens the earlier $2\beta S_X\le A$ estimate.

**Amplitude and WEC.** Either **WEC with $\chi\le17/6$** or **$A\le9/11$ with $\chi\le51/2$** forces the full cosine. For $\chi\le2$ use (2). For $2<\chi<41/16$, (5) gives $C\Xi\le12(1-2/\chi)\beta S_X<3$ in both cases. For $\chi\ge41/16$ expand
$$
\begin{aligned}
 Q_{1/2}={}&1-(2C-b/2)S_X+bv^2/2\\
 &+(4C/3-3b/2)[S_X-v^2(1+T^2)]\\
 &+(2C/3+b)(S_X-X)+(C/3+b)W^2 .
\end{aligned}
$$
Here $C\ge9b/8$; the last two lines are nonnegative by (5). The product $(2C-b/2)S_X=(4-17/(2\chi))\beta S_X$ is at most one in the respective ranges, using $\beta S_X\le1$ or $3/11$. The interior term $bv^2/2>0$ handles equality, so (6) excludes a noncosine. In fact $A\le3/4$ works for **all** $\chi>0$. The product bound here is on $S_X$, not on the possibly smaller $\sup(v/\cos\eta)^2$.

**Coupling floors.** For $c_*=C/b>0$ it suffices instead that $F\ge\delta_*(c_*)$ globally, where
$$
\delta_*(c_*)=
\begin{cases}
(18+14c_*)/(99-4c_*),&0<c_*\le9/8,\\
(2c_*-1)/(4c_*-1),&c_*\ge9/8 .
\end{cases}
$$
Both give $5/14$ at the join and stay below $1/2$. The second range follows from §3.1 and the displayed $Q_{1/2}$ expansion. In the first take $s=9c_*/(18+2c_*)$. Then $d_s/(bc_*)=(36+c_*)(9/2-c_*)/(9+c_*)^2>0$. Completing the square in $vT$ gives
$$
 Q_s\ge 1-b(2c_*-2s)v^2-b k_*u^2,\quad
 k_*=\frac{c_*}3+\frac{(c_*/3+2s)^2}{d_s/b}=\frac{c_*(99-4c_*)}{81-18c_*}.
$$
Here $k_*>2c_*-2s$ (the difference has numerator $c_*(162+63c_*+32c_*^2)$ over $(81-18c_*)(9+c_*)$). Since $bk_* S_X\le1$ and $v>0$, the bracket is strictly positive even at the threshold. Thus in both ranges the shifted test applies. A half-unit floor also follows directly from §3.1, (5) and the weak argument of §1.

These sufficient floors are not claimed sharp. Mere $F>0$ gives $CS_X\le1$, insufficient for the first algebraic test alone: writing $\tau_s=s/c_*$, its second coefficient divided by $C$ is
$$
 \tfrac13+(1/3+2\tau_s)^2/(6\tau_s-1-2c_*\tau_s^2)>11/9
$$
when $d_s>0$, since $(1/3+2\tau_s)^2-8(6\tau_s-1)/9=(2\tau_s-1)^2$. The infimum is approached at $\tau_s=1/2$, $c_*\downarrow0$. This is a limitation of the bound, not a necessity theorem. All end, equality and threshold deductions in §§3.1–3.2 are by hand, **not** relaxations of the strict exported clauses.

### 3.3. Comparison with the shared FRW map

Only for $k=+1$ use the tangent calibration. In the other rows substitute $X=H^2+k/a^2$, $Y=\dot H-k/a^2$, $U=Y+2X$, $F=1-2\alpha U-2\beta X$ and $N=-2FY+2\alpha(\ddot U-H\dot U)$; the Ricci eigenvalue formulas are unchanged. Here $\chi$ is the ratio called $\varrho$ in [Track A](frw-anec-classification.md), never the vector weight.

| Regime | Hypotheses and conclusion |
|---|---|
| Full flat, A08a | Smooth positive $a$ on all cosmic time, a two-sided complete null geodesic, global residual NEC and either $\beta\ge0,F>0$ everywhere or $A\le9/11$: static. |
| Closed, $\alpha\le0$ | Strip, global residual NEC and either $C\Xi<3$ with both $B$ limits zero or $Q_s>0$ with both $B_s$ limits zero: cosine, possibly cut. Only the first A07j algebraic test uses $X$ alone. |
| Closed, $\alpha<0,\beta>0$ | On the whole-axis strip of §3.1 the amplitude, WEC or positive floor **bounds above** suffice. [Positive-coupling examples](positive-coupling.md) show that mere positivity does not suffice in general. |
| Other sign, A09b | On all cosmic time, $\alpha\ge0$, arbitrary $k,\beta$, $F>0,N\ge0$ where $Y>0$ imply $Y\le0$ (algebraic at zero). The separate flat monotonicity clause needs **global** $N\ge0$ and $\beta+9\alpha\le0$. |

Global hyperbolicity alone supplies neither the height nor the end hypotheses. These tests do not classify WEC with positive $F$ throughout $17/6<\chi<7$, unrestricted geometries or the general joint small-and-slow problem.

## 4. Geometry, sources and physical scales

**Whole spacetime versus cuts.** With $v>0$ the conclusion gives

$$
t-t_0=h^{-1}\operatorname{artanh}(\sin\eta),\qquad a=h^{-1}\cosh(h(t-t_0)).
$$

The whole round sphere matters. On a strip of height $q-p\le\pi$ every interior null segment projects to a great-circle arc of length $\Delta\eta<\pi$, equal to spherical distance. A future timelike competitor parametrized by $\eta$ has speed below one almost everywhere, hence cannot cover that distance. For height above $\pi$ there are arcs longer than the cut distance and timelike shortcuts. Removing an angular chart boundary by taking the full sphere creates no shortcut below the threshold. On the full sphere each constant-$\eta$ slice is Cauchy: bounded spatial speed gives a limiting point at any interior endpoint, allowing continuation. This global hyperbolicity holds even for time cuts.

With $a\,dt/d\lambda=1$, $d\lambda=a^2d\eta$ and $\lambda=h^{-2}\tan\eta+\mathrm{const}$. On $(-\pi/4,\pi/4)$ both $B$ limits vanish but both $v$ limits are $h/\sqrt2$, and the affine span is $2/h^2$. On $(-\pi/2,0)$ only the pole gives an infinite tail and a zero $v$ limit. Every shorter strip has at least one interior end: imposing a zero limit there excludes a positive solution. The cuts are incomplete and extend smoothly to the full positive cosine with the same curvature bounds and, **for $K=0$**, the same tensor signs. Their images are proper open subsets, not proper inclusion maps (a convergent sequence meeting the missing boundary and its limit is compact in the extension).

On the full strip $t\in\mathbb R$, $a\ge1/h$. Along **any** affine geodesic the spatial equation gives constant $J=a^2|dx/d\lambda|_\gamma$ and $(dt/d\lambda)^2=J^2/a^2-g(d\gamma_{\rm geo}/d\lambda,d\gamma_{\rm geo}/d\lambda)$ with constant norm. Bounded velocities, compact spatial slices and bounded $t$ on finite affine intervals give continuation by the geodesic equation. Thus the spacetime, not merely a coordinate patch, is geodesically complete. A proper connected same-dimensional $C^2$ isometric extension would admit a short geodesic in a convex normal neighborhood from inside to a boundary point. Completeness and uniqueness preclude a first exit at finite parameter. No claim about rougher extensions is needed. $R_{ll}=-2Y(l^t)^2=0$ on every cosine domain; only the full solution supplies two infinite tails and a complete achronal line with zero geometric affine integral. The identical scale function on **flat** slices has $Y=\dot H>0$, not this saturation [6].

**Energy conditions.** For an isotropic tensor the null, weak, dominant and strong conditions (NEC, WEC, DEC, SEC) require respectively $\rho+P\ge0$; also $\rho\ge0$; $\rho\ge|P|$; and both $\rho+P\ge0$, $\rho+3P\ge0$. Before using rigidity only the residual NEC is imposed; the other residual and model conditions are not specified. On every positive cosine with $K=0$, $X=h^2,Y=0$, each tensor is $-\rho g$. The following are exact on the cuts and extension, including equality.

| Tensor | $\rho$ | NEC | WEC | DEC | SEC |
|---|---:|---|---|---|---|
| $G$ | $3h^2$ | saturated | yes | yes | no |
| $T^Q$ | $3\beta h^4$ | saturated | $\beta\ge0$ | $\beta\ge0$ | $\beta\le0$ |
| $D$ | $3h^2(1-\beta h^2)$ | saturated | $\beta h^2\le1$ | $\beta h^2\le1$ | $\beta h^2\ge1$ |

A source-side cosmological constant of the indicated sign can realize this particular residual. The scalar theorem does not produce a general matter model. The minima are exactly $\min f=1-4\alpha h^2\ge1$, $\min F=1-Ch^2>1/2$ under the strict hypotheses. For any cosine $A=h^2\max(12|\alpha|,3|\beta|)$, $D_1=D_2=0$ and $\nabla\mathrm{Riem}=0$. Thus for fixed coefficients the joint test can always be met by decreasing $h$; this yields saturation, not a violation.

**What the trace leaves free.** On this conformally flat metric $E_4=2R^2/3-2R_{ab}R^{ab}$ and $\mathrm{tr}\,T^Q=\alpha\Box R-\beta E_4/2$. A conserved isotropic trace-free difference has $P=\rho/3$ and $\partial_t(a^4\rho)=0$. Add such radiation with density $K/a^4$ to the model and subtract it from the residual. The actual residual null scalar becomes $N-4K/(3a^4)$. For $K\ge0$ its nonnegativity implies the original $N\ge0$; with all other hypotheses rigidity then rules out **every** $K>0$, however small. For $K<0$ the implication need not follow. On the cosine $G$ is unchanged. For either shifted tensor take its original density $d_0$ from the table and $w=K/a^4$ for the model or $-K/a^4$ for the residual. The pointwise tests are

$$
\mathrm{NEC}: w\ge0;\qquad \mathrm{WEC}:w\ge0,\ d_0+w\ge0;\qquad
\mathrm{DEC}:w\ge0,\ d_0+w/3\ge0;\qquad \mathrm{SEC}:w\ge0,\ w\ge d_0.
$$

The residual fails all four for $K>0$. For general $K$ the **formulas**, not necessarily the verdicts, extend: $w=\pm Kh^4\cos^4\eta$ tends to zero at the poles. At $\alpha=\beta=0$, $K=-12/h^2$, residual SEC requires $12\cos^4\eta\ge3$, true on $(-\pi/4,\pi/4)$ but false near either pole. Neither $F$ nor curvature diagnostics change.

**Why negative transfer matters.** Here is an analytical changed-law control, not a state claim. Take $\alpha=\beta=0$, $h\ell_P=10^{-3}$, $\varepsilon=10^{-3}$, $z_c=\cos\eta$, $v=hz_c(1+\varepsilon z_c^4)$ on the full strip, $K=-6\varepsilon/h^2$. Then
$$
Y=4\varepsilon h^2 z_c^4(1+\varepsilon z_c^4)(6z_c^2-5),\qquad W=-4\varepsilon h\sin\eta\,z_c^4.
$$
At zero $G$ (also the original residual) fails NEC, hence all four global tests. The original zero model passes all four; the shifted negative radiation fails all four. The shifted residual obeys DEC: $-2Y+4|K|v^4/3\ge0$ since $(1+\varepsilon z_c^4)^3\ge6z_c^2-5$, and $\rho-P=6X+2Y+2|K|v^4/3>0$ since $X\ge h^2$, $|Y|\le20\varepsilon(1+\varepsilon)h^2$. Thus NEC and WEC hold too, but SEC fails near the poles. Both tails diverge in cosmic and affine time; bounded $v$ gives completeness and $C^2$-inextendibility as above. The lines are achronal and $\int R_{ll}\,d\lambda=-2\int Y\,d\eta=-2\int W^2d\eta<0$ by the vanishing $vW$ limits.

Here $f=F=1$, $A=0$, $|R|\ell_P^2<3\times10^{-5}$ by $v\le1.001h$, $|u|\le1.005h$. For $Y/(4\varepsilon h^2)$ the norm is at least one, and the first two conformal derivatives are bounded by 57 and 300, by summing the absolute coefficients of each power $z_c^n$ weighted by $n,n^2$ respectively. Thus $D_1(\ell_P)<0.058$, $D_2(\ell_P)<0.00037$; both curvature coefficient lengths vanish. The joint curvature test passes in either split. **Only the shifted residual** obeys NEC; the stipulated $N\ge0$ fails.

**State scope.** For unspecified states the individual signs and even applicability of the split are unknown. If a conformally transported Einstein-static ground state yields a de Sitter invariant stress on the full cosine with the same conservation, trace and finite renormalizations as (3), the difference is invariant and traceless, hence zero. Carrying $K=0$ to other profiles additionally requires the same state prescription and transformation law. Neither the field-specific global representation and vacuum identification nor the compatible renormalized stress transport is proved here. Compare [8,11].

**Coefficients and scales.** For real massless conformally coupled scalars, Majorana fermions and vectors with counts $(n_s,n_M,n_v)$, matching **only** the conformally flat trace $-a_E E_4+d_E\Box R$ gives $8\pi G_N(d_E,2a_E)$ before a finite shift [7,8]:

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).\tag{7}
$$

Dirac fields double the Majorana entries. For $I_2=\int\sqrt{-g}R^2$, $\delta I_2/\delta g^{ab}=-\sqrt{-g}H^{(1)}_{ab}$. A Lorentzian **source** action $\kappa I_2$ contributes $2\kappa H^{(1)}$ before absorbing $8\pi G_N$. Thus $\Delta\alpha=-96\pi G_N\kappa$, or $-48\pi G_N\alpha_0$ for $\kappa=\alpha_0/2$ [9,11]. Reassigning terms across the equation requires compensation. The alternative vector weight $+12$ raises $\alpha$ by $30n_v\ell_P^2/(360\pi)$; $\kappa=n_v/(1152\pi^2)$ offsets this change. Without compensation every nonempty $+12$ list loses $\alpha\le0$ admission, yet at fixed $h,\beta$ the $K=0$ cosine stress is unchanged: $H^{(1)}=0$. A real scalar alone gives equal positive entries. All nonempty lists have $\beta>0$; unshifted $-18$ lists with $\alpha<0$ have $\chi\ge31/9>17/6$, so the WEC range by itself excludes none of them.

For **nonempty unshifted lists and positive cosines admitted by §1's strict test**, $\alpha/\beta\ge-9/31$, hence $C\ge26\beta/31$ and $y=\beta h^2<31/52$. Thus $\rho_D/\rho_G=1-y>21/52$. By contrast the pure local branch $D=0$ requires $y=1$, so strict admission requires $\alpha/\beta<-3/8$. Then $A>9/2$ despite zero derivatives, $F=-1-4\alpha/\beta>1/2$, and $R\ell_P^2=4320\pi/(n_s+11n_M/2+62n_v)$ if (7) is used with a shift. Many species can lower Planck curvature without lowering $y$. In [8]'s large-rank notation $\beta=N_{\rm rank}^2G_N/(4\pi)$ and $\alpha/\beta=2\alpha_{\rm HHR}$ **by the trace**, so that vacuum radius passes the strict test only for $\alpha_{\rm HHR}<-3/16$.

**Fixed source, two branches.** Prescribe $D=-\Lambda g$, $\beta>0$, $K=0$. Then $y(1-y)=\beta\Lambda/3$. For the unshifted vector ratio and $\beta\Lambda=297/400$, **both** $y=9/20,11/20$ pass: $Ch^2=26y/31<1/2$, $F=1-26y/31$, $f=1+36y/31$. Both have $A=108y/31>9/11$ with zero variation. As $\beta\downarrow0$ at fixed positive $\Lambda$, only the lower branch has $h^2\to\Lambda/3$; the upper diverges. Positive $F$ and the calibration do not enforce perturbative branch selection [11,15].

For one unshifted vector $\chi=31/9$. Write $e=(h\ell_P)^2/(360\pi)$. Then $\alpha h^2=-18e$, $\beta h^2=62e$, $C\Xi=312e$, $A=216e$, $\min f=1+72e$, $\min F=1-52e$, $2\beta X=124e$. At $h\ell_P=10^{-3}$, $R\ell_P^2=1.2\times10^{-5}$ and $2\beta X\simeq1.0964\times10^{-7}$. At $10^{-2}$, $R\ell_P^2=0.0012$ and $A<2\times10^{-5}$. Both satisfy the joint test on the entire spacetime and all cuts. These are evaluations of constants, not sampled extrema or bounds on omitted quantum effects.

## 5. Tests of the hypotheses

Use a length unit $L_0$ (for instance $10^3\ell_P$), measuring $v$ in $L_0^{-1}$, coefficients in $L_0^2$ and densities and curvatures in $L_0^{-2}$. All examples use $K=0$.

* **One limit.** On $(0,\pi/4)$ take $v=1$, $\alpha=\beta=0$. Then $N=2$, $C\Xi=0$, $B=2T$ has only the left zero limit, and $W=T$. Here $f=F=1$, $A=0$.
* **No bracket.** On $(-\pi/4,\pi/4)$ take $v=1$, $\alpha=0$, $\beta=3/8$. Then $N=1/2$, $B=T(1-T^2)/2$ tends to zero at both ends, but $W=T$ and $C\Xi=9/2+9T^2/4$. Here $f=1$, $F=1/4$, $2\beta X=3/4$, $A=3/4$. It passes the stated amplitude and derivative test, not a half-unit coupling floor or the regular-end test.

Both static strips have $R\ell_P^2=6(\ell_P/L_0)^2$, covariantly constant curvature and $D_i(L)=0$. They are incomplete and achronal along their null arcs. Their natural extensions are the full static product $\mathbb R\times S^3$ with the same signs, complete by the product geodesics and $C^2$-inextendible by §4. Long great-circle arcs lose achronality. The following entries apply throughout each extension.

| Static case | Tensor | $(\rho,P)$ | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|---|
| One limit | $G,D$ | $(3,-1)$ | yes | yes | yes | yes |
| One limit | $T^Q$ | $(0,0)$ | yes | yes | yes | yes |
| No bracket | $G$ | $(3,-1)$ | yes | yes | yes | yes |
| No bracket | $T^Q$ | $(9/8,3/8)$ | yes | yes | yes | yes |
| No bracket | $D$ | $(15/8,-11/8)$ | yes | yes | yes | no |

**Local sign separation.** Take $\alpha=-1$, $\beta=2$, $v=1-\eta^2+\eta^4$. At zero, $C=0$, $Y=1$, $r'=-16$, $N=26$, yet $R_{ll}/(l^t)^2=-2$. With $x=\eta^2$ the exact polynomials are
$$
 X=1+2x-13x^2+14x^3+x^4,\quad Y=1-12x+11x^2-10x^3-x^4,\quad
 R=18-48x-90x^2+108x^3+6x^4.
$$
On $|\eta|<1/100$, $X$ increases in $x$ from 1 to below $1.0004$; $Y,R$ decrease and $Y>0.998$. Thus $A=18$ (both weighted Ricci magnitudes are below 13). With $x_e=10^{-4}$, $\inf F=1+2Y(x_e)>2.996$, $\inf f=1+R(x_e)/3>6.99$, $\sup 2\beta X=4X(x_e)$, all **unattained**. Differentiating gives $|\dot Y|\le0.24$, $|\ddot Y+24|<0.023$ using $\ddot Y=v^2Y''+vuY'$. The end limit of $|\dot Y|$ exceeds $0.239$ and $\ddot Y(0)=-24$. Hence
$$
0.239<D_1(L)L_0/L\le0.24,\qquad 24\le D_2(L)(L_0/L)^2<24.1.
$$
Both coefficient lengths $L_0,\sqrt2L_0$ fail the variation test however small $18(\ell_P/L_0)^2$ becomes.

The table gives **attained** center extrema and signs throughout the cut. For reproduction, use $r'=v^2Y''-2vuY'-4(u^2+vz)Y$, (4), $P_D=N-\rho_D$, $P_G=-2Y-3X$ and subtraction for $T^Q$. In row order, density then pressure, the linear coefficients in $x$ are $(6,18,84,-348,-78,366)$. For each polynomial $\sum c_i x^i$, summing $\sum_{i\ge2}|c_i|x_e^{i-1}$ gives upper bounds $(0.004,0.002,0.036,0.212,0.040,0.210)$ respectively. These bounds give four strict minima and two strict maxima and keep $25.9<N<26.1$, $-13<\rho_D<-11$. In particular $T^Q$ violates NEC and $D$ satisfies SEC.

| Tensor | $(\rho,P)$ at zero | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $(3,-5)$ | no | no | no | no |
| $T^Q$ | $(15,-43)$ | no | no | no | no |
| $D$ | $(-12,38)$ | yes | no | no | yes |

The cut has finite affine tails and achronal arcs. By (2), $B$ increases strictly, precluding two zero limits. The positive polynomial extends to all real $\eta$ as a metric profile, not a single tangent strip. At $\eta=1$, $Y=-11$, $F=-21$, $f=-1$, $r'=560$, $N=-1582$. Thus each tensor fails each **global** condition somewhere. Now $F\to-\infty$ but $f\to+\infty$; its minimum is $1+R(x_*)/3$ at $\eta=\pm\sqrt{x_*}$, where $8x_*^3+108x_*^2-60x_*-16=0$ has exactly one positive root (one sign change, opposite values in sign at 0 and 1). The amplitude is unbounded and the relative variation diagnostic undefined. The cylinder remains globally hyperbolic but long arcs have timelike shortcuts. Since $v\sim\eta^4$, cosmic and null tails are finite. This incomplete spacetime is nevertheless $C^2$-inextendible: $R\sim+6\eta^8$ at both ends, whereas any sequence approaching a new regular boundary point must escape every compact closed time slab with full sphere.

**Realization and scale checks.** On each positive-$N$ cut a canonical homogeneous scalar in absorbed units realizes this particular residual: set $\dot\phi=\sqrt N$, $V(\phi(t))=\rho_D-N/2$. Invertibility and conservation give the scalar equation. The static potentials are $2,13/8$ respectively; the polynomial gives $V=-25$ at the center and cannot continue this realization through $N<0$. This is not one common potential or a realization of $T^Q$. By trace alone, $n$ copies of $(18,0,1)$ in (7) give the second static pair at $L_0^2=16n\ell_P^2/(27\pi)$; $n$ vectors give the polynomial pair at $L_0^2=31n\ell_P^2/(360\pi)$ with $\Delta\alpha=-13n\ell_P^2/(360\pi)$.

## 6. Primary comparisons

The contribution at issue is (2) for the specified residual with two limits. The following comparisons are at the stated equations or theorems, not claims of priority.

1. [Gao and Wald](https://arxiv.org/pdf/gr-qc/0007021v2#page=11), Corollary 1 and following paragraph: global hyperbolicity with compact Cauchy surface, null completeness, geometric null convergence and null genericity give eventual visibility of an entire Cauchy surface. De Sitter fails genericity; residual NEC is not that convergence premise.
2. [Leblond, Marolf and Myers](https://arxiv.org/pdf/hep-th/0202094v3#page=16), §5.2, Fig. 6: spherical height equals width in de Sitter and exceeds it under the generic focusing comparison. Our strip imposes the opposite height bound, not the absence of a causal hypothesis.
3. [Galloway](https://arxiv.org/pdf/math/9909158v1#page=16), Theorem 4.1: null completeness, geometric convergence and a null line yield a smooth closed achronal totally geodesic null hypersurface, not by themselves an identification of the spacetime.
4. [Galloway and Solis](https://arxiv.org/pdf/gr-qc/0703131v1#page=3), Theorems 1.2, 3.7, 4.1 and conditions A–D, pp. 13–14: global hyperbolicity, asymptotically de Sitter ends, a line joining conformal infinities and positive-$\Lambda$ Einstein equations give an **open subset containing a Cauchy surface** in the four-dimensional vacuum case or with restricted matter (DEC, nonpositive trace near infinity, null saturation forcing vanishing, falloff (4.2)). Nonzero vacuum energy left in the matter tensor fails C. Maximal vacuum development supplies a further global conclusion. We assume symmetry instead and need not have complete ends.
5. [Folkestad and Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1#page=8), Theorems 1–2: on the full strip $g=(\cos\eta/v)^2g_{\rm dS,unit}$ in fixed units. A bounded $C^2$ log-rescaling of the connected complete zero-null-curvature background and geometric convergence of the rescaling force constancy. A lower bound alone suffices with null completeness of both. Neither geometric convergence nor such log control is (1).
6. [Burwig and Easson](https://arxiv.org/pdf/2605.18965v2#page=8), (2.5)–(2.6), (5.7)–(5.9): independent affine endpoints, total Einstein contraction and exactly the closed cosh saturation, unlike flat cosh. This is not uniqueness under total ANEC.
7. [Grisa and Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=10), (3.2), (3.4)–(3.9) and following paragraph: trace-free state piece, Euler sign, Majorana counts and finite shift. Equation (7) does not import their domain-wall state assumptions.
8. [Hawking, Hertog and Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), (2.6)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28): Dirac counts, $-18$ versus $+12$, dimensionless Euclidean counterterm. Pole regularity fixes **their** integration constant to $\alpha_{\rm HHR}/2$ (no extra radiation); the sphere continues to closed cosh. Neither this choice nor their vacuum radius follows from our two limits.
9. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5#page=12), (2.5)–(2.15): flat conformal vacuum plus dark energy, opposite third tensor, $+12$ vector weight and a half coefficient in the action. Their effective pair maps to $8\pi(-6\alpha_{\rm C},6\beta_{\rm C})$ for $G_N=1$.
10. [Urban and Olum](https://arxiv.org/pdf/0910.5925v2#page=7), (27)–(33), (41)–(42): transformed excited state versus geometric violation from Minkowski. Their scalar $\gamma_{\rm UO}=-2\beta_{\rm UO}>0$ gives equal positive entries here. Discarding an integrated Hessian boundary term is not a pointwise operation.
11. [Gao, Anderson and Link](https://arxiv.org/pdf/2308.11040v1#page=9), (2.13a,b), [§4 (4.1)–(4.6b) and following paragraph](https://arxiv.org/pdf/2308.11040v1#page=14): same first tensor, opposite third with compensating sign. For their specified closed conformal vacuum the full stress matches (3) at $\Delta\alpha=0$ in the $+12$ convention with $\beta=8\pi G_N\beta_q$; classical radiation is separate. With no radiation their two roots agree with §4. They reject the divergent plus branch by the classical limit, not by a calibration.
12. [Parker and Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=14), §3.1 (3.6)–(3.11): first-order reduction in $\hbar$ with radiation and $\Lambda$, dividing by nonzero $\dot a$ at (3.8). We retain all derivatives through turns. In §3.2 expanding (3.12) gives a negative $\widetilde\alpha_3/\widetilde a_0^6$ term rather than the plus in (3.14) of v1; we use neither correction. The [journal text](https://doi.org/10.1103/PhysRevD.47.1339) was inaccessible; its sign is unchecked.
13. [Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=3), (6)–(8), (15a): metric Jordan equation, positive Lagrangian derivative and separate matter and Hessian tests, opposite displayed flat scalar sign. With $\beta=0$ our $R-\alpha R^2/6$ gives $D_{ll}=fR_{ll}-\nabla^2 f(l,l)$ without division by $f$. One sign on the combination does not give both signs. In $-R-\alpha\Box R=\mathrm{tr}\,D$, $-1/\alpha$ for $\alpha\ne0$ is a mass-squared parameter of the homogeneous trace operator **with trace source fixed**, e.g. linearizing about constant curvature. Defining $D$ freely gives an identity, not an autonomous mode spectrum or stability theorem.
14. [Cesar e Silva and Shapiro](https://arxiv.org/pdf/2402.18785#page=5), (6)–(9): the gauge trace term produces $a^{-4}\log(a/a_0)$ alongside a radiation integration constant. This is not the purely local gravitational law (3).
15. Simon [1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI, distinguishes quantum corrections from a required small perturbation; [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), p. 3313 (18)–(24), treats expandable linearized solutions about flat space. In [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55, 1957–58, (6)–(10), (30)–(38), the brackets in the particle-free homogeneous equation (9) are $2H\dot U-YU$ and $X^2$, giving $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ by the $tt$ equation. At $\Lambda=0$, (10) has $y=1$; the expandable prescription discards it. For $k=1$, $\Lambda>0$, (37)–(38) instead give closed cosh with $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, not a solution rule for arbitrary residuals.
16. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1), pp. 438–39, (1)–(4) and text after (2): opposite signature, photon weights $k_2=62,k_3=-18$, scales $360\pi/(G_Nk_2)$ and $-360\pi/(G_Nk_3)$ corresponding to $1/\beta,-1/\alpha$ for that unshifted example. The perturbation calculation includes nonlocal polarization, not our scalar premise.

17. [Anderson, erratum to I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695, lower entry: (3.3) starts at the beginning time. The corrected finite-probability statement singles out the time-symmetric bounce among asymptotically classical solutions, existing for **their** $\beta/\alpha>3$. This is not a threshold for our residual inequality.

**Unchecked originals.** Full equations were not accessible here for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) (publisher PDF access denied), or [Starobinsky 1980](https://doi.org/10.1016/0370-2693%2880%2990670-X). Neither [16] nor [17] substitutes for the corresponding original. No coefficient identification or overlap judgment from abstracts.

## 7. Formal evidence, chronology and limits

**A07d.** In [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/), [Challenge](../proofs/anec-m2-gh-6/Challenge.lean#L12) and [Main](../proofs/anec-m2-gh-6/src/Main.lean#L236) agree in definitions and theorem type. Lines 12–32 map `v1,v2,v3` to $u,z,j$ and `Yc,Xc,rc,Nc,Bc` to $Y,X,r,N,B$, including `deriv rc`. Challenge 49–72 and Main 236–259 require the interior jet relations, strict bound and sign on `Ioo p q`, right filter at $p$, left filter at $q$; the extra profile limits belong only to their respective implications. Main 260–280 assembles the three conjuncts. The comment about shorter height needs that extra endpoint qualification. Neither the comment's matter label nor its integral is a theorem premise or conclusion. The challenge is the specification, not the proof.

| Export / SHA-256 | Challenge | Submitted Main |
|---|---|---|
| A07d, [146 / 148](../proofs/anec-m2-gh-6/receipts.json) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
| A07j, [160 / 167](../proofs/anec-m2-gh-7/receipts.json) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` | `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` |

A07j [Challenge 62–95](../proofs/anec-m2-gh-7/Challenge.lean#L62) and [Main from 246](../proofs/anec-m2-gh-7/src/Main.lean#L246) agree on `ClosedRigid2.closed_rigid2`: `wj`, `Qs`, `B2` are $W,Q_s,B_s$. Its five parts cover shifted scalar rigidity, cosine identities, the zero shift and two algebraic bracket tests, **not** the WEC reduction or numerical ranges in §3. Neither project checks spacetime geometry, the tensor calculation, the weak variant, A07d.2 or a quantum state.

**Record order (12 December 2026 UTC).** The [earlier correctness report](closed-frw-rigidity.review2.md) records internal creation 05:51:29 and proved submission 184 at 05:51:53. The exported A07d receipts finish 05:53:17 and 05:57:32, A07j at 07:14:03 and 07:54:35. Each pair reports plain then paranoid, accepted exit 0, run-file configuration and matching build sidecar. Plain lists `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. The [configuration](../proofs/anec-m2-gh-6/comparator.json) targets `ClosedRigid.closed_rigid` from `Challenge` versus `Main`, enables nanoda and permits `Classical.choice`, `Quot.sound`, `propext`; the [other configuration](../proofs/anec-m2-gh-7/comparator.json) changes the target. AuditH 1111/1180 are internal board references only, not authenticated checker receipts or human review.

The [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) served all nine files for each project byte-for-byte as exported, including `src/Statements.lean`, checksums, configurations, resolved manifests and receipts. Both receipt hash pairs and the seven input digests per project match. [Lean 4.35.0](../proofs/anec-m2-gh-6/lean-toolchain), both implicit options false, [Lake requirement](../proofs/anec-m2-gh-6/lakefile.toml), [resolved manifest including transitive pins](../proofs/anec-m2-gh-6/lake-manifest.json) and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; the historical warning concerns manifest `inputRev` `v4.35.0` versus the requested commit, not a different recorded `rev`.

Public path history shows [v1 and first report together](https://github.com/benbromhead/alcubierre_metric/tree/6d93a11d64c2200623842ef7c4efa9b20094d338/research/papers) (06:17, draft SHA-256 `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7`), [reports 2–3](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) on v1 (08:25), [A07d Challenge and Main backfilled together](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-gh-6) (09:11), then [v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/closed-frw-rigidity.md) (19:14, `410906ff82525a26350dec7e8b19b077cc27db8bab2dba06b206f6235fec5406`), the source of v3. This does not authenticate a public challenge-first sequence. The pre-backfill history, raw runs and historical checker/dependency bytes are internal-only or unavailable, not publicly replayable as a historical execution. Use the [isolated replay instructions](../proofs.md) with the project slug above for a fresh comparison, not a build of `Main` alone. No independent clean replay is claimed.

**Revision boundary.** The subsequent v3 (`6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be`) received [correctness](closed-frw-rigidity.review4.md) and [physics](closed-frw-rigidity.review5.md) objections, notably to §5's sign and extrema. This v4 incorporates their two-point comparison and develops the [whole-axis estimates](../../logs/20261228T130002Z.md#automatic-end-control) analytically. Neither the prior reports nor the scalar receipts cover these revised arguments. Separate correctness and physical-relevance reports with independently run calculations on the same digest are required. **Hold external submission pending independent human review by a QFT-on-curved-spacetime specialist.**
