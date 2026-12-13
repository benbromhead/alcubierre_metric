# A two-end scalar calibration for closed Friedmann cosmology (A07d)

**Abstract.** Let $v$ have four derivatives on $-\pi/2\le p<\eta<q\le\pi/2$. In a prescribed, unreduced local curvature model, assume $\alpha\le0$, the residual null inequality $N\ge0$ everywhere on the strip, the strict pointwise bound $(2\beta+4\alpha)\Xi<3$ (automatic for $\beta\le-2\alpha$), and $B(p^+)=B(q^-)=0$ in the sense of limits. A signed derivative identity forces $v=h\cos\eta$. For $v=1/a>0$ and full unit round spatial sections this is closed de Sitter, **possibly cut in time**. A zero profile limit at an interior end rules out such a cut; the two limits of $B$ alone do not. The full solution saturates geometric averaged null energy on complete achronal rays. For one vector in the unshifted $-18$ convention and $h\ell_P=10^{-3}$, the joint curvature amplitude is $1.91\times10^{-7}$ (rounded), curvature derivatives vanish and $\min F>0.99999995$. Yet for every admitted nonempty unshifted field list the residual supplies **more than $21/52$** of the total density. This is conditional rigidity, not vacuum selection, a state construction or a general averaged energy theorem.

**Scope · v3.** This is the detailed scalar argument for the closed entry in the [FRW synthesis](frw-classification.md) and [Track A](frw-anec-classification.md), not a second classification. §1 states exactly the three parts of the exported A07d result. §§2–5 give the physical reduction, extensions, comparisons and tests by hand. The separate A07j result is identified where used. §6 records the primary comparisons; §7 distinguishes public inputs from a replay.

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
| $b,\chi,s,B_s,Q_s$ | $-\alpha$, $\beta/b$ when $b>0$, shift parameter, shifted boundary expression and bracket (§3) |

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

**Regular-strip implication (A07d.2, analytical).** Suppose both ends regular, $\alpha<0$, $\beta>0$, and global residual NEC. Then $2\beta S_X\le A$. Indeed at an attained maximum of $X$, $\dot X=2HY=0$. If $H\ne0$ then $Y=0$; otherwise $\ddot X/2=\dot H(\dot H-X)\le0$ implies $Y\ge-X$. Either way $\lambda_s\ge2X$. For a nonattained supremum maximize $X-\epsilon\sqrt{1+t^2}$ in fixed time units. The maximizing points escape to the ends with $X\to S_X>0$, $|\dot X|\le\epsilon$, $\ddot X\le\epsilon$. Since $v\to0$, $H^2\to S_X$ and $Y\to0$. This proves the bound (the maximum argument itself did not need NEC). For $\chi>2$,

$$
C\Xi\le6A(1-2/\chi).
$$

Thus $A\le9/11$ gives the **strict** test for $2<\chi<36/7$; at $36/7$ this estimate gives only the weak test of §1. For $\chi\le2$ the strict test is automatic. No optimality, irregular-end result or derivative control follows.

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

For comparison, the following **hand argument** additionally assumes regular ends and residual WEC ($\rho_D,N\ge0$), $\beta>b>0$. It gives $S_X\le1/(\beta-b)$. At a maximum with $H=0$ use $YU=(Y+X)^2-X^2$ in (4); at another maximum $Y=0$, $H\dot U=H\dot Y\le0$, giving even $X\le1/\beta$. In the escaping sequence above, $H\dot U=\ddot X/2-\dot H Y+4H^2Y$ has nonpositive upper limit, so the latter bound also applies there.

For $2<\chi\le2.49$, take $s=9/20$, $c_s=C/b=2\chi-4\in(0,0.98]$. In the first test the two entries divided by $b$ are $2c_s-2s$ and $c_s/3+(c_s/3+2s)^2/(6s-2s^2-c_s)$. The denominator is positive; both functions are convex and strictly below $1+c_s/2=\chi-1$ at both endpoints (the second is $34817/23670<1.49$ at the right). Hence the WEC bound suffices. **If also** $S_X\le1/\beta$, take $s=1/2$: on $0.98\le c_s\le9/8$ the same convex comparison is now with $\chi=2+c_s/2$ (both entries below $2$ at each end). From $\chi=41/16$ up to but excluding $17/6$, the second test with $S=S_X$ follows from (5) and $2C-b/2<\beta$. The extra supremum bound does not follow just from a maximum at $H=0$. For $\chi\ge17/6$ a noncosine under the regular hypotheses must have $bS_X\ge1/(4\chi-17/2)$ by that same test, not a lower bound on $\sup(v/\cos\eta)^2$. No numerical search is an exclusion or a sharp threshold here.

| Regime in the shared FRW map | Additional hypotheses and conclusion |
|---|---|
| Flat comparison, A08a | Complete ray in the full flat chart, global residual NEC and either $\beta\ge0,F>0$ or $A\le9/11$: static. Not the closed conclusion. |
| Closed, $\alpha\le0$ | Strip, both $B$ limits, global residual NEC: cosine if $\beta\le-2\alpha$ (including negative $\beta$), otherwise with the strict test. Neither WEC nor a coupling floor is a premise. |
| Closed, $\alpha<0,\beta>0$ | Regular ends and NEC: the amplitude implication above; regular WEC: the separate shifted estimates. The [positive-coupling examples](positive-coupling.md) do not turn $F>0$ alone into rigidity. |
| Other sign, A09b | On all cosmic time, $\alpha>0$, arbitrary spatial curvature and $\beta$, $F>0,N\ge0$ where $Y>0$ imply $Y\le0$; at $\alpha=0$ this is algebraic. The distinct flat monotonicity clause needs **global** $N\ge0$ and $\beta+9\alpha\le0$. |

See the [shared results map](frw-classification.md) for the other hypotheses. Global hyperbolicity alone is not the strip or the two end conditions. Nothing here settles unrestricted geometries, the negative-$\beta$ flat positive-coupling question without further hypotheses, or the general joint small-and-slow question.

## 4. Geometry, sources and physical scales

**Whole spacetime versus cuts.** With $v>0$ the conclusion gives

$$
t-t_0=h^{-1}\operatorname{artanh}(\sin\eta),\qquad a=h^{-1}\cosh(h(t-t_0)).
$$

The whole round sphere matters. On a strip of height $q-p\le\pi$ every interior null segment projects to a great-circle arc of length $\Delta\eta<\pi$, equal to spherical distance. A future timelike competitor parametrized by $\eta$ has speed below one almost everywhere, hence cannot cover that distance. For height above $\pi$ there are arcs longer than the cut distance and timelike shortcuts. Removing an angular chart boundary by taking the full sphere creates no shortcut below the threshold. On the full sphere each constant-$\eta$ slice is Cauchy: bounded spatial speed gives a limiting point at any interior endpoint, allowing continuation. This global hyperbolicity holds even for time cuts.

With $a\,dt/d\lambda=1$, $d\lambda=a^2d\eta$ and $\lambda=h^{-2}\tan\eta+\mathrm{const}$. On $(-\pi/4,\pi/4)$ both $B$ limits vanish but both $v$ limits are $h/\sqrt2$, and the affine span is $2/h^2$. On $(-\pi/2,0)$ only the pole gives an infinite tail and a zero $v$ limit. Every shorter strip has at least one interior end: imposing a zero limit there excludes a positive solution. The cuts are incomplete, with a smooth continuation through each finite end to the full positive cosine, preserving all local signs and bounds below. Their images are proper open subsets, not proper inclusion maps (a convergent sequence meeting the missing boundary and its limit is compact in the extension).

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

In particular the residual fails all four for $K>0$. These tests extend through the cuts with the same formula; $w=\pm Kh^4\cos^4\eta$ tends to zero at the poles. Neither curvature diagnostics nor $F$ change. For unspecified states the individual signs and even applicability of the split are unknown. **Conditional state comparison:** if a conformally transported Einstein-static-universe ground state on the unit closed slices yields a de Sitter invariant stress on the full cosine, and the state transport, conservation, trace and finite renormalizations agree with (3), the difference there is invariant and traceless, hence zero. Carrying this $K=0$ to other profiles additionally requires the same conformal state prescription and transformation law. That chain is not established here; neither the trace nor a flat cosh example selects it. Compare [8,11].

**Coefficients and scales.** For real massless conformally coupled scalars, Majorana fermions and vectors with counts $(n_s,n_M,n_v)$, matching **only** the conformally flat trace $-a_E E_4+d_E\Box R$ gives $8\pi G_N(d_E,2a_E)$ before a finite shift [7,8]:

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).\tag{7}
$$

For $I_2=\int\sqrt{-g}R^2$ and variation in $g^{ab}$, $\delta I_2/\delta g^{ab}=-\sqrt{-g}H^{(1)}_{ab}$. A Lorentzian **source** action $\kappa I_2$ contributes $2\kappa H^{(1)}$ before absorbing $8\pi G_N$. Thus $-\Delta\alpha/6=16\pi G_N\kappa$, or $\Delta\alpha=-48\pi G_N\alpha_0$ for $\kappa=\alpha_0/2$ [9,11]. Moving terms across the equation requires the compensating change. The alternative vector weight $+12$ raises $\alpha$ by $30n_v\ell_P^2/(360\pi)$ with $\beta$ unchanged; it does not yield the same examples without a shift. One unshifted real scalar gives equal positive coefficients, outside $\alpha\le0$. No nonempty list in (7) has $\beta\le0$.

With $\Delta\alpha=0$, (7) implies $\alpha/\beta\ge-9/31$, so $C\ge26\beta/31$ and $\beta h^2<31/52$. Thus $\rho_D/\rho_G=1-\beta h^2>21/52$. The pure local model branch $D=0$ needs $\beta h^2=1$ and therefore $\alpha/\beta<-3/8$ for admission. It has $A>9/2$ despite zero derivatives, $F=-1-4\alpha/\beta>1/2$, and $R\ell_P^2=4320\pi/(n_s+11n_M/2+62n_v)$ if (7) is used with a shift. Many species can lower Planck curvature without lowering the unit $\beta h^2$. In [8]'s large-rank notation $\beta=N_{\rm rank}^2G_N/(4\pi)$ and $\alpha/\beta=2\alpha_{\rm HHR}$ **by the trace**, so that vacuum radius passes the strict test only for $\alpha_{\rm HHR}<-3/16$.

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

**Local sign separation.** Take $\alpha=-1$, $\beta=2$, $v=1-\eta^2+\eta^4$. At $\eta=0$, $C=0$, $Y=1$, $r'=-16$, $N=26$, yet $R_{ll}/(l^t)^2=-2$. This is a local test, not a two-end solution. On $|\eta|<1/100$, put $x=\eta^2$. Then $Y=1-12x+11x^2-10x^3-x^4$ decreases in $x$, $0.998<Y\le1$, $1\le X\le1.0004$, $|H|\le0.02$. Thus $\inf F=1+2Y|_{x=10^{-4}}>2.996$, $f=1+2U>6.99$, and $18\le A<18.01$. Differentiating the polynomial gives $|Y'|\le0.24$, $-24\le Y''<-23.98$, whence $|\dot Y|\le0.24$, $24\le\|\ddot Y\|_\infty<24.1$ (use $\ddot Y=v^2Y''+vuY'$). In particular $D_1(L)\le0.24 L/L_0$, $24(L/L_0)^2\le D_2(L)<24.1(L/L_0)^2$. Small Planck curvature by scaling $L_0$ cannot fix the failures on the coefficient lengths. Substitution in $r'=v^2Y''-2vuY'-4(u^2+vz)Y$ gives $-16.1<r'<-15.9$, so $N>25$ and (4) gives $-13<\rho_D<-11$. The center values below are **not extrema**; the signs follow on the whole indicated interval from these bounds and $\rho_G=3X$, $\rho_G+P_G=-2Y$.

| Tensor | $(\rho,P)$ at zero | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $(3,-5)$ | no | no | no | no |
| $T^Q$ | $(15,-43)$ | no | no | no | no |
| $D$ | $(-12,38)$ | yes | no | no | yes |

The cut has finite affine tails and achronal arcs. $B$ is strictly increasing there by (2), so both zero limits are impossible. The positive polynomial extends to all real $\eta$ as a metric profile (not a single tangent strip). At $\eta=1$, $Y=-11$, $F=-21$, $r'=560$, $N=-1582$; residual NEC fails. Each tensor therefore fails each **global** condition somewhere. The extended cylinder is globally hyperbolic but has timelike shortcuts for long arcs, $\inf F=-\infty$, unbounded curvature amplitude and no finite variation diagnostic. Both $\int d\eta/v$ and $\int d\eta/v^2$ converge at infinity. The spacetime is incomplete yet $C^2$-inextendible: $R\sim-6\eta^8$ diverges at either end, while every bounded closed conformal-time slab with full sphere is compact. A sequence approaching a new boundary point would have to escape every such slab. This obstruction is different from completeness.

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
11. [Gao, Anderson and Link](https://arxiv.org/pdf/2308.11040v1#page=9), (2.13a,b), (4.1)–(4.5): same first tensor, opposite third, closed conformal vacuum plus radiation, $+12$ convention and explicit closed de Sitter values. A state prescription is additional to conservation and trace.
12. [Parker and Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=14), §3.1 (3.6)–(3.11): first-order reduction in $\hbar$ with radiation and $\Lambda$, dividing by nonzero $\dot a$ at (3.8). We retain all derivatives through turning points; no numerical equivalence of reduced equations is assumed.
13. [Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=3), (6)–(8), (15a): metric Jordan-frame equation, positive derivative and separate matter and Hessian tests, opposite displayed flat scalar sign. In our convention $\beta=0$ corresponds to $R-\alpha R^2/6$, $D_{ll}=fR_{ll}-\nabla^2 f(l,l)$. A sign on the sum does not give both signs. The trace $-R-\alpha\Box R$ gives scalar mass squared $-1/\alpha$ for nonzero $\alpha$, positive in our negative-$\alpha$ regime, not a stability proof.
14. [Cesar e Silva and Shapiro](https://arxiv.org/pdf/2402.18785#page=5), (6)–(9): the gauge trace term produces $a^{-4}\log(a/a_0)$ alongside a radiation integration constant. This is not the purely local gravitational law (3).
15. Simon [1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI, distinguishes quantum corrections from a required small perturbation; [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), p. 3313, discusses expandable linearized solutions about flat space. In [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (6)–(9), (30)–(38), the particle-free first-order homogeneous equation (9) matches the $tt$ coefficients here with $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$. For matterless $k=1$, $\Lambda>0$, the expandable branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ at that order; the derivative coefficients drop out. This is not a prescription for our unrestricted residual or for retaining the extra vacuum branch.
16. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1), pp. 438–39, (1)–(4) and text after (2): opposite signature, photon weights $k_2=62,k_3=-18$, scales $360\pi/(G_Nk_2)$ and $-360\pi/(G_Nk_3)$ corresponding to $1/\beta,-1/\alpha$ for that unshifted example. The perturbation calculation includes nonlocal polarization, not our scalar premise.

**Unchecked originals.** Full equations were not accessible here for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) (publisher PDF access denied), or [Starobinsky 1980](https://doi.org/10.1016/0370-2693%2880%2990670-X) (landing page only). The later paper [16] is not a substitute. No overlap inference from abstracts.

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

Earlier reports do not review these bytes. Separate correctness and physical-relevance reports with independently run calculations on the same digest are required after revision. **Hold external submission pending independent human review by a QFT-on-curved-spacetime specialist.**
