# Euclidean endpoint selection and a strict two-screen deficit

**Abstract.** For $T,\delta,R>0$, suppose a Euclidean endpoint relation admits displacement at least $T+\delta$ from the origin but at most $T+\delta/4$ from starts of norm at least $R$. Maximizing $L=\|y-rx\|$ on the compact truncation to starts of norm at most $R$, with $r=1+\delta/(2R)$, gives an interior pair supported against the **whole** relation with projected displacement at least $T+\delta/2$. Unit endpoint velocities have scaled mismatch at least $r-1$, even when equal. Under the screen hypotheses below, $L\int_a^b(k_U+k_W)\,dt\le-\delta^2/(2R^2)<0$. At the illustrative $\delta/R=1/2$ the sharp product bound is $-1/8$; no uniform negative bound survives without $L$.

**Analytical application, outside receipt 149.** For one smooth compact flow on all of $\mathbb R^4$ we construct the screens using the full causal relation. In units of length $L_0$, $T=\delta=1$, $R=6$, displacement ceiling $M=2$, $r=13/12$. A complete achronal null line with final affine time speed one has $\int\mathrm{Ric}(K,K)\,d\lambda\le-1/(180L_0)$ in physical units. At $L_0=10^{16}\ell_P$ the curvature and its first two covariant derivatives in the Eulerian frame are simultaneously small in Planck units. Yet for $\mathcal P=\mathrm{Ric}(K,K)$ no finite constant $C_*\ge0$ gives $|d^2\mathcal P/d\lambda^2|\le C_*|\mathcal P|$ pointwise along this line. This failure concerns affine derivatives, not ratios of global suprema. This is a geometry, not a matter realization or quantum state.

## 1. Statement

| Notation | Meaning |
|---|---|
| $V,S,p=(x,y),(u,v)$ | Euclidean triples, endpoint relation, selected and competing pairs |
| $T,\delta,R,K_R$ | Reference displacement, excess, start cutoff, truncation |
| $r,d_r,L_r,L,e$ | Scale, scaled displacement, its norm, selected norm, unit support direction |
| $U,W;s,X,Y;\xi,\eta;A,B$ | Screens; variation parameter and endpoint curves; velocities and accelerations at zero |
| $[a,b],t,F,k$ | Flux interval, parameter, scalar primitive and derivative |
| $n,h;m,d,P$ | Example axis and transverse unit vector; ball offset, radius and translation length |
| $q,C,\rho,z,D,\sigma,\omega;c$ | Equality scale, size, start radius, remainder, its radius, orientation, angular rate; tilt coefficient |
| $g,\tau,\mathbf x,\mathbf z,H$ | Metric, coordinate time, spatial coordinate, inertial coordinate and flat translation profile |
| $\boldsymbol b,w,\chi,\mathsf B,M$ | Flow (negative ADM shift), time pulse, spatial cutoff, spatial flow Jacobian, displacement ceiling |
| $\epsilon,\mu_\epsilon,\psi_\epsilon,m_\epsilon$ | Smoothing scale, box density, mollifier and combined kernel |
| $\nu,\boldsymbol\pi,\boldsymbol P,\lambda,K,\alpha,\ell$ | Control, adjoint, spatial momentum, affine parameter, tangent, affine time speed, affine cut separation |
| $E_i,J_i,Z_i,\zeta_i,f,O$ | Parallel vectors, variation fields, spatial parts, control variations, common weight, transverse transport matrix |
| $\mathcal R,\mathcal P,D_\mu,\Theta$ | Curvature operator, null Ricci contraction, Eulerian frame, symmetric flow gradient |
| $\mathsf C,\Gamma,N_\pm,\varrho,\chi_{\rm rad}$ | Frame brackets, connection coefficients, axial null directions, spatial radius, radial profile |
| $\sigma_0,\mathcal Z,\beta,\mathcal I$ | Negative initial axial coordinate, axial trajectory, longitudinal flow derivative there, complete null Ricci integral |
| $D_*,C_*$ | Guaranteed integral deficit magnitude and candidate pointwise relative bound |
| $\mathsf A,j_0,j_1$ | Frame component array, tensor rank and remaining coordinate derivative order |
| $L_0,\ell_P,G_N,G,\Lambda,\kappa$ | Length unit, Planck length, Newton constant, Einstein tensor, cosmological constant, gravitational coupling |
| $\mathcal T,\mathcal Q,\mathcal D$ | Total stress, model term in geometric units, residual |

Write $V=\mathbb R^3$ with its Euclidean inner product. For $S\subset V\times V$, $p=(x,y)$ and $r\in\mathbb R$, put

$$
 K_R=\{(u,v)\in S:\|u\|\le R\},\qquad d_r(p)=y-rx,\qquad L_r(p)=\|d_r(p)\|.
$$

A unit vector $e$ **supports** $p$ if for every $(u,v)\in S$,

$$
 e\cdot u\le e\cdot x,\qquad e\cdot v\ge e\cdot y
 \quad\Longrightarrow\quad e\cdot u=e\cdot x,\qquad e\cdot v=e\cdot y.
 \tag{1}
$$

Thus simultaneous improvement, strict on at least one side, is excluded. Equality of projections is not equality of endpoints.

A **screen** at $(p,e,r)$ on $[a,b]$, $a<b$, consists of the following data:

* Differentiable $X,Y:\mathbb R\to V$ with $(X(0),Y(0))=p$ and $(X(s),Y(s))\in S$ for all $s$ in a neighborhood of zero. The velocities $X',Y'$ exist everywhere, have unit norm at zero, and are differentiable at zero with derivatives $A=X''(0)$ and $B=Y''(0)$.
* Functions $F,k:\mathbb R\to\mathbb R$ with $k$ continuous on $[a,b]$ and ordinary derivative $F'(t)=k(t)$ at every $t\in[a,b]$, including the endpoints, satisfying

  $$
  F(a)=r\,e\cdot A,\qquad F(b)=e\cdot B. \tag{2}
  $$

Here $s$ varies the endpoints; $t$ parametrizes the flux. For two screens $U,W$ on the same interval, **orthogonality** means $X'_U(0)\cdot X'_W(0)=Y'_U(0)\cdot Y'_W(0)=0$. No orthogonality to $e$ is stipulated.

**Theorem (`Arrival.advance`).** Let $T,\delta,R>0$. Assume:

1. $K_R$ is compact.
2. There is a $(0,y_0)\in S$ with $\|y_0\|\ge T+\delta$.
3. Every $(u,v)\in S$ with $\|u\|\ge R$ satisfies $\|v-u\|\le T+\delta/4$.
4. For **every** real $r>1$, every $p=(x,y)\in S$ with $\|x\|<R$ maximizing $L_r$ on $K_R$, and every unit $e$ with $d_r(p)=L_r(p)e$, there exist $a<b$ and two orthogonal screens at $(p,e,r)$ on $[a,b]$.

Set $r=1+\delta/(2R)$. There exist $p=(x,y)\in S$ and a unit $e$ such that $\|x\|<R$, $p$ maximizes $L_r$ on $K_R$, $d_r(p)=Le$ with $L=L_r(p)$, and

$$
 e\cdot(y-x)\ge T+\delta/2,\qquad e\text{ supports }p\text{ in }S.
$$

At this same $(p,e,r)$ an orthogonal pair exists on some interval. Moreover, **for every** $a<b$ and **every** two screens $U,W$ there on $[a,b]$,

$$
 \boxed{\displaystyle L\int_a^b (k_U(t)+k_W(t))\,dt
 \le -2(r-1)^2=-\frac{\delta^2}{2R^2}<0.} \tag{3}
$$

The pair in (3) need not be orthogonal or even distinct. Hypothesis 4 is stronger than existence at the selected scale alone; the proof calls it only at that scale. It ensures that the universal conclusion has an orthogonal instance.

## 2. Proof

**Selection.** The witness belongs to $K_R$, so continuity and compactness give a maximizer $p$ with $L\ge T+\delta>0$. Set $e=d_r(p)/L$. Since $(r-1)R=\delta/2$,

$$
 e\cdot(y-x)=L+(r-1)e\cdot x\ge L-(r-1)R\ge T+\delta/2. \tag{4}
$$

Any $(u,v)\in S$ attaining this lower bound on $e\cdot(v-u)$ must have $\|u\|<R$: otherwise Cauchy–Schwarz and hypothesis 3 bound that projection by $T+\delta/4$. This applies to $p$ and to every competitor satisfying the two inequalities in (1). For such a competitor, maximality now gives

$$
 0\le e\cdot(v-y)+r\,e\cdot(x-u)
 =e\cdot(v-ru)-L\le L_r(u,v)-L\le0.
$$

Both summands vanish because each is nonnegative and $r>0$. This proves global support without maximizing $L_r$ outside $K_R$. Hypothesis 4 supplies the asserted orthogonal pair.

**One screen.** By continuity of $X$ and strict interiority, feasible pairs stay in $K_R$ near zero. Thus $\Phi(s)=\|Y(s)-rX(s)\|^2$ has a local maximum there. We have $\Phi'(0)=0$ and $\Phi''(0)\le0$: a positive second derivative would give $\Phi'(s)>0$ for all sufficiently small positive $s$, contradicting maximality by the mean value theorem. No continuity of second derivatives is needed. Write $\xi=X'(0)$ and $\eta=Y'(0)$. The product rule gives, **before** using the unit speeds,

$$
 0\ge\tfrac12\Phi''(0)=\|\eta-r\xi\|^2+L\,e\cdot(B-rA).
$$

The quadratic term is just the block Hessian of half the squared distance on $(r\xi,\eta)$ [1]. By (2) and the fundamental theorem of calculus the projection is $F(b)-F(a)=\int_a^b k(t)\,dt$. For unit velocities, $\|\eta-r\xi\|^2=(r-1)^2+r\|\eta-\xi\|^2$, hence

$$
 L\int_a^b k(t)\,dt\le-\|\eta-r\xi\|^2\le-(r-1)^2. \tag{5}
$$

**Two screens.** Add (5) twice and use linearity of integration. The factor two counts estimates, not a tensor trace. The product is strictly negative even when $\xi=\eta$; the inequality against the negative bound is non-strict. ∎

## 3. Checking the all-scale hypothesis

Everything from here on is outside the formal theorem. In the examples take $T=\delta=1$, $R=2$ in fixed length units, fix a unit $n$, and use the two members of an orthonormal basis of the indicated transverse plane for $h$. Smooth curves below are defined on $\mathbb R$ and need be feasible only near zero. For any such curves use

$$
 F(t)=(1-t)r\,e\cdot A+t\,e\cdot B,\qquad k=F',\qquad [a,b]=[0,1].
$$

**Translated balls.** For $m\ge0$, $d,P>0$, $m+d<2$, put

$$
 \mathcal B(m,d,P)=\{(x,x+Pn):\|x+mn\|\le d\}.
$$

For every $r>1$ its maximum is $P+(r-1)(m+d)$, uniquely at $x=-(m+d)n$, $e=n$, by the triangle inequality and its equality case. Take $h\perp n$ and

$$
 X(s)=-mn-dn\cos(s/d)+dh\sin(s/d),\qquad Y=X+Pn.
$$

Then $\xi=\eta=h$, $A=B=n/d$, $k=(1-r)/d$. Thus any finite union of these branches with other pairs starting at norm at least $2$ supplies screens at **every** qualifying interior maximum, including branch ties.

In particular, let $S=\mathcal B(0,1,2)\cup\{(x,x):\|x\|\ge2\}$. The truncation comprises compact images of a closed ball and a sphere; $(0,2n)$ witnesses the advance and the tail displacement vanishes. The maxima are $2+(r-1)$ and $2(r-1)$. The pair $(-n,n)$ qualifies for $1<r\le3$, including the tie at $3$; above $3$ hypothesis 4 holds vacuously. At $r=5/4$, $L=9/4$ and (3) has left side $-9/8$ versus $-1/8$. At $r=1$ the same curves give zero flux difference. For every $r>1$ the objective is unbounded on the full diagonal tail. Conversely, the singleton $\{(0,2n)\}$ satisfies 1–3 but admits no unit-speed variation.

**Sharpness with no vacuous scales.** Fix $q>1$, $C\ge2$, and set

$$
 S=\{(x,qx+z):\|x\|\le1,\ \|z\|=C-\|x\|^4\}
 \ \cup\ \{(x,x):\|x\|\ge3\}.
$$

The first branch is the whole truncation, a continuous image of the closed unit ball times the unit sphere. All maximizers are interior, the origin admits displacement $C$ and the tail has zero displacement. For $r\ne q$ the exact envelope at $\rho=\|x\|$ is $C-\rho^4+|q-r|\rho$; its derivative gives $\rho=\min\{1,(|q-r|/4)^{1/3}\}>0$ at the maximum. Equality requires $x=\sigma\rho e$, $z=De$ with $\sigma=\operatorname{sgn}(q-r)$ and $D=C-\rho^4>0$. For $h\perp e$ take

$$
 X(s)=\sigma\rho e\cos(s/\rho)+\rho h\sin(s/\rho),\qquad
 Y(s)=qX(s)+D\big(e\cos((1-q)s/D)+h\sin((1-q)s/D)\big).
$$

Both radii stay fixed, even at $\rho=1$, and $\xi=\eta=h$. At $r=q$ every maximizer has $x=0,z=Ce$. Instead take

$$
 X(s)=sh,\qquad Y(s)=qX(s)+(C-s^4)(e\cos(\omega s)+h\sin(\omega s)),
 \qquad \omega=(1-q)/C .
$$

These are feasible for $|s|\le1$, with $\xi=\eta=h$ and $e\cdot(B-qA)=-C\omega^2$. This proves hypothesis 4 for all directions and scales. At $q=5/4$ we attain (3):

$$
 L=C,\qquad \int_0^1(k_U+k_W)\,dt=-1/(8C),\qquad
 L\int_0^1(k_U+k_W)\,dt=-1/8.
$$

Taking $C\to\infty$ rules out any strictly negative uniform upper bound for the integral alone at these fixed $T,\delta,R$. A lower bound on $L$ cannot replace it in the denominator of a negative upper bound.

**Scale threshold versus half-margin.** Return to arbitrary positive $T,\delta,R$ and set $r=1+c\delta/R$. For $0<c<3/4$, (4) gives projection at least $T+(1-c)\delta>T+\delta/4$, hence interiority and support as before. At $c=3/4$ every boundary pair satisfies

$$
 L_r(u,v)\le\|v-u\|+(r-1)R\le T+\delta.
$$

If a boundary pair maximizes, the origin witness therefore **ties** it and is interior. Choose that witness, or any interior maximizer if none is on the boundary. Then $e\cdot(y-x)\ge L-(r-1)\|x\|>T+\delta/4$, so the support argument still applies. In all these cases (5) twice gives $-2c^2\delta^2/R^2$ as product bound. At the endpoint only **existence** of an interior maximizer is guaranteed: in the quartic example take $q=11/8$, $C=2$ and add the boundary pair $(-2n,-3n/4)$. Its value $5/4+2(r-1)$ ties $2$ at $r=q$; adding it introduces no new interior maxima.

Two failures distinguish the thresholds. Again $T=\delta=1$, $R=2$; include that same boundary pair as the entire tail. Truncations below are compact, the tail saturates the cap, and $\mathcal B(0,d,2)$ supplies the witness. The circle construction covers all scales.

* For $0<c\le3/4$ choose $P=2-c+\varepsilon$, $0<\varepsilon<c$, $0<m<2$ with $cm/2>2-P$, and $0<d<2-m$. Include $\mathcal B(0,d,2)$ and $\mathcal B(m,d,P)$. The second maximum $P+c(m+d)/2$ exceeds the first $2+cd/2$, itself above the boundary value $5/4+c$. The unique maximizer has projection $P$. Thus $2-c$ is an infimum, not attained at interior starts; for $c>1/2$ small enough $\varepsilon$ loses the half-margin.
* For any $c>3/4$ include only $\mathcal B(0,d,2)$ besides the tail, with $0<d<2-3/(2c)$. Then $2+cd/2<5/4+c$; **only the boundary** maximizes. Hypothesis 4 does not rescue the selection.

## 4. What the scalar deficit does and does not measure

**Freedom of the flux.** Each $k$ is negative somewhere in $(a,b)$ by continuity and (5), not necessarily everywhere or at any specified point. Adding a smooth function vanishing at both ends to $F$ and its derivative to $k$ preserves the integral. For instance, at any chosen $t_0$ one can vary the coefficient of $(t-a)(b-t)(t-t_0)$ for interior $t_0$, or of $(t-a)(b-t)$ at an endpoint. With $s,t$ lengths, $F,k$ have inverse-length and inverse-length-squared units. In the unit-ball example on $[0,\ell]$, $F=r+(1-r)t/\ell$ makes $|k|$ arbitrarily small with all its derivatives zero as $\ell$ grows; endpoint-zero oscillations can instead give arbitrarily large derivatives. Dimensional agreement is not a curvature law.

**Flat control: restricted versus full competition.** In ordinary inertial coordinates the displacement $2n$ in one time unit is spacelike. Instead on all of $\mathbb R^4$ use light speed one, signature $-+++$, and a smooth $H$ equal to zero for $\tau\le0$ and one for $\tau\ge1$. Set

$$
 g=-d\tau^2+\|d\mathbf x-H'(\tau)n\,d\tau\|^2,\qquad
 \mathbf z=\mathbf x-H(\tau)n .
$$

This is a global change to inertial coordinates $(\tau,\mathbf z)$. For a direct tensor check, the inertial connection vanishes, so multiply the second coordinate derivatives of $(\tau,\mathbf z)$ by the inverse Jacobian: only $\Gamma^i_{\tau\tau}=-H''n^i$ can be nonzero. Antisymmetrized derivatives vanish and all contracted connection products vanish. Thus curvature and every derivative vanish identically. The full cut relation is

$$
 S_{\rm full}=\{(x,y):\|y-x-n\|\le1\}.
$$

Both displacements $2n,0$ of the **restricted** unit-ball example are null. The selected pair $(-n,n)$ lies on $\mathbf z=(\tau-1)n$, an achronal straight null line complete for affine parameter $\lambda=\tau$. Its affine time speeds are $1,1$, not $5/4,1$. The genuine boundary difference $n\cdot(B-A)=0$ contrasts with $n\cdot(B-rA)=-1/4$ per screen.

In $S_{\rm full}$, displacement $2n$ is available at every radius, violating the cap $5/4$. At $r=5/4$, the triangle bound $L_r\le2+2(r-1)=5/2$ on the truncation is attained at $(-2n,0)$, beating $9/4$. This improves the start projection but worsens the end projection. In fact $(-n,n)$ still has support because no displacement projects above $2$. Support does not imply maximization. This control tests restricted competition, not a claim requiring full competition **and** escape.

The cuts are not spacetime boundaries. The full control is geodesically complete by straight lines and admits no proper connected smooth isometric extension of the same dimension: a short geodesic in a convex normal neighborhood from an interior image point to a boundary point would, by completeness and uniqueness, remain in the image. This says nothing about completeness or inextendibility for an arbitrary realization.

### 4.1 A compact shift with full competition [Analytical]

We write the spatial differential as $d\mathbf x-\boldsymbol b\,d\tau$: $\boldsymbol b$ is the **flow**, so the ADM shift in the convention with a plus sign is $-\boldsymbol b$.

We specialize the earlier null-control argument [8], **not** the restricted flat example. For now use $L_0$ as unit. On all of $\mathbb R^4$ set
$$
 g=-d\tau^2+\|d\mathbf x-\boldsymbol b\,d\tau\|^2,\qquad
 \boldsymbol b=w(\tau)\chi(\mathbf x)n,\qquad T=\delta=1,\quad R=6. \tag{6}
$$
Let $\mu_\epsilon$ be the uniform density on $[-\epsilon,\epsilon]$ and $\psi_\epsilon$ the unit-mass multiple of $\exp[-1/(1-(t/\epsilon)^2)]$ inside that interval, zero elsewhere. Convolve four such boxes with the mollifier, $m_\epsilon=\mu_\epsilon^{*4}*\psi_\epsilon$, and take
$$
 w=2\,\mathbf1_{[1/4,3/4]}*m_{1/32},\qquad
 \chi(\mathbf x)=(\mathbf1_{(-\infty,5/2]}*m_{1/10})(\|\mathbf x\|).
$$
Thus $0\le w\le2$, $w(1/2)=2$, $\int w=1$, $\operatorname{supp}w\subset[3/32,29/32]$. The smooth radial cutoff is nonincreasing, one on the radius-two ball and zero at and beyond radius three. The cuts have entire Minkowski collars and infinite flat ends.

**All competitors.** The inverse metric has $g^{\tau\tau}=-1$. With increasing time orientation every future causal arc between cuts is a graph, up to reparametrization, with
$$
 \dot{\mathbf x}=\boldsymbol b(\tau,\mathbf x)+\nu(\tau),\qquad \|\nu\|\le1 \quad\text{a.e.} \tag{7}
$$
Indeed the cone inequality bounds spatial increments by $\int(1+w)\,d\tau$; conversely every such absolutely continuous graph is causal. Use **all** measurable controls and all launches for $S$. Each subarc moves by at most $M=2$; launches of norm at least six therefore stay at radius at least four, with displacement at most one. From zero, $\mathbf x=(\tau+\int_0^\tau w)n$ stays in the core and reaches $2n$. This witness is not the optimum: translating the arc by $-2n$ still stays in the core and gives $L_r=2+2(r-1)$.

For starts in the closed radius-six ball the graphs are bounded by eight and $3$-Lipschitz. In an Arzelà–Ascoli uniform limit the inequality
$$
 \left\|\mathbf x(\tau_2)-\mathbf x(\tau_1)-
 \int_{\tau_1}^{\tau_2}\boldsymbol b(\tau,\mathbf x(\tau))\,d\tau\right\|\le\tau_2-\tau_1
$$
persists on every subinterval. Differentiation gives (7); the closed start bound persists too. Taking endpoints proves compactness of $K_R$. This verifies 1–3 without assuming smoothness of an optimizer.

### 4.2 Normal, affine speed and domain [Analytical]

Fix **any** $r>1$, any interior maximizer on $K_R$ and any realizing arc. Since $L\ge2$, the aligned direction is uniquely determined. The same arc maximizes $e\cdot(y-rx)$ on the truncation. Put $\mathsf B=D_{\mathbf x}\boldsymbol b$ along it and solve the absolutely continuous adjoint equation
$$
 \dot{\boldsymbol\pi}=-\mathsf B^T\boldsymbol\pi,\qquad \boldsymbol\pi(1)=e .
$$
Vary the launch by $s\xi$ and the control to $(1-s)\nu+s\tilde\nu$ for any admissible $\tilde\nu$, $0\le s\le1$. Locally the start stays interior. The first spatial variation $Z$ solves $\dot Z=\mathsf BZ+\tilde\nu-\nu$, $Z(0)=\xi$ (subtract the integral equations and use bounded spatial derivatives and Grönwall). Hence
$$
 0\ge e\cdot(Z(1)-r\xi)
 =(\boldsymbol\pi(0)-re)\cdot\xi+\int_0^1\boldsymbol\pi\cdot(\tilde\nu-\nu)\,d\tau .
$$
Keeping the control fixed allows both signs, so $\boldsymbol\pi(0)=re$. In particular $\xi=e$ yields $e\cdot Z(1)=r$; transverse data alone would miss this. Uniqueness keeps $\boldsymbol\pi$ nonzero. Choosing $\tilde\nu=\boldsymbol\pi/\|\boldsymbol\pi\|$ forces equality of controls a.e. by pointwise strict maximization. With that representative the coupled equations are smooth.

Write $\alpha=\|\boldsymbol\pi\|$, $d\tau/d\lambda=\alpha$, $\lambda(0)=0$, $\lambda(1)=\ell$ (cut values), $K=\alpha(1,\boldsymbol b+\nu)$. Dots denote time derivatives here; primes on line data denote affine derivatives. To check affinity directly, the Lagrangian $\tfrac12(-\tau'^2+\|\mathbf x'-\tau'\boldsymbol b\|^2)$ has spatial momentum $\boldsymbol P=\mathbf x'-\tau'\boldsymbol b$. Its Euler–Lagrange equations, writing $\alpha=\tau'$, are
$$
 \boldsymbol P'=-\alpha\mathsf B^T\boldsymbol P,\qquad
 \alpha'=-\boldsymbol P^T\mathsf B\boldsymbol P. \tag{8}
$$
The second follows by differentiating the time momentum $-\alpha-\boldsymbol b\cdot\boldsymbol P$ and using the first. Both hold with $\boldsymbol P=\boldsymbol\pi$. Thus this is an affine null geodesic with straight tails in direction $e$ and constant time speeds $r,1$ respectively. Since $\|\nabla\chi\|\le5$ (one box bounds $\|m_{1/10}\|_\infty$), $\int\|\mathsf B\|_{\rm op}\,d\tau\le5$. The adjoint bounds $|d\log\alpha/d\tau|$ by $\|\mathsf B\|_{\rm op}$, so $\exp(-5)\le\alpha,\ell\le\exp(5)$. Both tails are affinely infinite.

**Achronality.** For $r=13/12$, §2 gives support on *all* of $S$, independently of hypothesis 4. Given a timelike bypass anywhere on the line, extend along the line at both ends to times bracketing both the bypass and the cuts strictly. From these fixed outer points reduce the spatial speeds slightly on short flat pieces, then propagate the original controls forward and backward respectively to the bypass times. The perturbed bypass endpoints remain timelike related by openness (perturb the ends inside short timelike segments). The resulting causal chain has strict distance slack on each flat leg. Its cut crossings satisfy $e\cdot u<e\cdot x$ and $e\cdot v>e\cdot y$, impossible by (1). Even for another tilt a bypass confined between the cuts is impossible: append legs of duration less than $(R-\|x\|)/2$ so every new launch stays in the truncation and strict improvement contradicts projected maximality. No global support at arbitrary tilts is used.

**Spacetime versus slab.** The open slab alone cuts off the line at finite affine times. In the full chart every inextendible causal curve crosses each time slice: at a finite time end (7) gives a limiting position and hence continuation. Geodesic completeness, including spacelike directions, needs a separate check. For (8) rescale a nonconstant geodesic so $\|\boldsymbol P\|^2-\alpha^2\in\{-1,0,1\}$. On each excursion $|\alpha|>1$ time is monotone and
$$
 \left|\frac{d\log|\alpha|}{d\tau}\right|\le2\sup_{\mathbf x}\|\mathsf B\|_{\rm op}\le10 w(\tau).
$$
Starting at the initial datum or the crossing $|\alpha|=1$ bounds $|\alpha|$ by $\exp(10)\max(1,|\alpha_{\rm initial}|)$ in either direction, regardless of the number of excursions. Momentum and coordinate velocities stay bounded, so on finite affine intervals the smooth geodesic system continues. The same convex-neighborhood argument as in the flat control now proves smooth same-dimensional inextendibility of the full spacetime.

### 4.3 Constructing both screens [Analytical]

For the arbitrary interior maximizer in §4.2 parallel transport an orthonormal basis of $\{0\}\times e^\perp$ along $K$, obtaining $E_1,E_2$. For **one common** $f\in C^\infty(\mathbb R)$ put
$$
 J_i=(0,Z_i)=f\left(E_i-\frac{E_i^\tau}{\alpha}K\right),\qquad
 \zeta_i=\dot Z_i-\mathsf B Z_i .
$$
Here $Z_i$ is read in coordinate time. Orthogonality gives $\boldsymbol\pi\cdot Z_i=0$; differentiation by the adjoint equation gives $\nu\cdot\zeta_i=0$. For each arm use
$$
 X_i(s)=x+sZ_i(0),\qquad
 \nu_{i,s}=\frac{\nu+s\zeta_i}{\sqrt{1+s^2\|\zeta_i\|^2}} .
$$
The control has norm one. Solve (7) and let $Y_i(s)$ be its terminal position. These are smooth two-sided null families for all real $s$ by bounded speed and smooth ODE dependence. Their linearized equation has precisely the solution $Z_i$. Use the **same** time map $\tau(\lambda)$ for every curve, not a varied affine gauge. No Jacobi boundary interpolation is assumed.

Use $\mathcal R(V_1,V_2)=[\nabla_{V_1},\nabla_{V_2}]-\nabla_{[V_1,V_2]}$ and $\mathcal P=\mathrm{tr}(V_1\mapsto\mathcal R(V_1,K)K)=\mathrm{Ric}(K,K)$. Twice differentiating the identically zero action $\tfrac12\int g(\partial_\lambda\gamma_s,\partial_\lambda\gamma_s)\,d\lambda$ gives
$$
 0=e\cdot(B_i-rA_i)+\int_0^\ell
 \left[g(\nabla_KJ_i,\nabla_KJ_i)-g(\mathcal R(J_i,K)K,J_i)\right]d\lambda .
$$
Indeed, commuting derivatives gives $g(\mathcal R(J_i,K)J_i,K)$ and the derivative of the variation acceleration paired with parallel $K$; integrating the latter gives final minus initial spatial acceleration at the flat cuts. Multiples of $K$ drop out of both integrands. Thus define on the entire line
$$
 k_i=f^2 g(\mathcal R(E_i,K)K,E_i)-(f')^2,\qquad
 F_i(\lambda)=r e\cdot A_i+\int_0^\lambda k_i\,d\lambda .
$$
The action gives $F_i(\ell)=e\cdot B_i$; both endpoint derivatives are ordinary two-sided derivatives. At $f=1$ the representatives have orthonormal spatial values at each cut: subtracting a multiple of $K$ preserves their Gram matrix in $K^\perp$. This supplies hypothesis 4 at **every** required maximum, with actual index densities as flux derivatives.

Let $O$ be the orthogonal matrix of the terminal representatives for weight one in the initial basis of $e^\perp$. Only the two transverse contractions survive in the null-frame Ricci trace by curvature antisymmetry. Applying the **pre-unit** Hessian in §2 to the two families gives
$$
 L\int_0^\ell(2(f')^2-f^2\mathcal P)\,d\lambda
 \ge \|f(\ell)O-rf(0)I\|_{\rm HS}^2
 \ge 2\big(|f(\ell)|-r|f(0)|\big)^2, \tag{9}
$$
by the reverse triangle inequality on each column. General weights need not give unit speeds. At $f=1$ the same bound follows from (3) for these particular screens. For the supported line, curvature vanishes off the strip and $L\le M+(r-1)R=5/2$. Hence
$$
 \boxed{\displaystyle\int_{\mathbb R}\mathcal P\,d\lambda
 \le-\frac{2(1/12)^2}{L}\le-\frac1{180}.} \tag{10}
$$
The **upper** bound on $L$ is essential. Rescaling $K$ by a positive constant multiplies this integral by that constant. The central witness itself stays in a locally flat core throughout the pulse and does not supply (10).

### 4.4 Tensor and scale checks [Analytical]

Use the orthonormal frame $D_0=\partial_\tau+\boldsymbol b\cdot\nabla_{\mathbf x}$, $D_i=\partial_i$ ($i=1,2,3$); take axis 1 along $n$. For a reproducible reduction write $[D_\mu,D_\nu]=\mathsf C^\rho_{\mu\nu}D_\rho$. Only $\mathsf C^j_{0i}=-\partial_i b^j$ and antisymmetric partners can be nonzero. Lower the output index with $\operatorname{diag}(-1,1,1,1)$. The connection and curvature are
$$
 2\Gamma_{\rho\mu\nu}=\mathsf C_{\rho\mu\nu}-\mathsf C_{\mu\nu\rho}+\mathsf C_{\nu\rho\mu},
 \qquad
 \mathcal R(D_\mu,D_\nu)D_\sigma=
 \left(D_\mu\Gamma^\rho_{\nu\sigma}+
 \Gamma^\eta_{\nu\sigma}\Gamma^\rho_{\mu\eta}
 -(\mu\leftrightarrow\nu)-\mathsf C^\eta_{\mu\nu}\Gamma^\rho_{\eta\sigma}\right)D_\rho .
$$
Here $\nabla_{D_\mu}D_\nu=\Gamma^\rho_{\mu\nu}D_\rho$ and the exchange acts on the first two terms only. In particular $\nabla_{D_i}D_j=\Theta_{ij}D_0$, $\nabla_{D_i}D_0=\Theta_{ij}D_j$, $\Theta=(\mathsf B+\mathsf B^T)/2$. Thus $g(\mathcal R(D_i,D_j)D_j,D_i)=\Theta_{ii}\Theta_{jj}-\Theta_{ij}^2$ for fixed $i,j$. Their sum over $i<j$ is
$$
 G(D_0,D_0)=\tfrac12[(\mathrm{tr}\Theta)^2-\mathrm{tr}(\Theta^2)]
 =-\tfrac14 w^2\big((\partial_2\chi)^2+(\partial_3\chi)^2\big). \tag{11}
$$
This agrees with [7] for smooth bounded flow, unit lapse and flat spatial slices. At $\tau=1/2$ along axis 2 the mean value theorem gives a radius with $|\partial_2\chi|=1$. There $G(D_0,D_0)$ and the $1,2$ sectional curvature are $-1$; globally $-25\le G(D_0,D_0)\le0$ in these units.

**Two local directions.** Put $N_\pm=D_0\pm D_1$. For each transverse index $i=2,3$, the connection above gives
$$
 \nabla_{N_\pm}N_\pm=\pm(\partial_1 b^1)N_\pm
       \pm\sum_{j=2}^3(\partial_j b^1)D_j,\qquad
 \nabla_{D_i}N_\pm=\pm\tfrac12(\partial_i b^1)N_\pm .
$$
In $g(\mathcal R(D_i,N_\pm)N_\pm,D_i)$ the first derivative term gives $\pm\partial_i^2 b^1$; the subtracted derivative and bracket terms each cost $(\partial_i b^1)^2/2$ since $[D_i,N_\pm]=(\partial_i b^1)D_1$. Summing gives
$$
 G(N_\pm,N_\pm)=-w^2\sum_{i=2}^3(\partial_i\chi)^2
                 \ \pm w\sum_{i=2}^3\partial_i^2\chi . \tag{12}
$$
Write $\chi(\mathbf x)=\chi_{\rm rad}(\varrho)$, $\varrho=\|\mathbf x\|$. On axis 1 in the wall, (11) vanishes but (12) is $\pm2w\chi_{\rm rad}'(\varrho)/\varrho$. These signs are opposite at an active strict drop. This is a directional comparison, not a pair of line integrals.

**Joint absolute bounds, not samples.** Let $\|\,\cdot\,\|_\infty$ maximize absolute frame components over spacetime. For the unit profile,
$$
 1\le\|\mathcal R\|_\infty,\qquad
 \|\nabla^j\mathcal R\|_\infty\le10^6(5000)^j,\qquad j=0,1,2 .
$$
Differentiating a different box each time costs at most $\epsilon^{-1}$ in total variation; through order four the pulse and radial profile derivatives are bounded by $2\cdot32^j$ and $10^j$. Cartesian derivatives of radius in the transition have bounds $1,1/\varrho,3/\varrho^2,15/\varrho^3$ by differentiating the unit radial vector. The chain rule gives Cartesian cutoff bounds $32^j$ (at order four use $10^4+6\cdot10^3+7\cdot2\cdot10^2+2\cdot10$).

For a frame component array $\mathsf A$ set $|\mathsf A|_{j_1}^{\rm jet}=\max_{0\le j\le j_1}32^{-j}\|\partial^j\mathsf A\|_\infty$ over coordinate derivatives. Products of entries cost $2^{j_1}$ by Leibniz. Each flow component has norm at most two through order four, so frame differentiation from order $j_1+1$ to $j_1\le3$ costs at most $32(1+6\cdot2^{j_1})\le1600$. Thus $|\mathsf C|_3^{\rm jet}\le64$ and $|\Gamma|_3^{\rm jet}\le96$. In the curvature formula there are two differentiated connections and three products each summed over four values. Hence
$$
 |\mathcal R|_2^{\rm jet}\le 2(1600)(96)+12(4)96^2=749568<10^6 .
$$
For a tensor of rank $j_0$, each slot adds four connection products at the **output** order. Consequently
$$
 |\nabla\mathsf A|_{j_1}^{\rm jet}
 \le (1600+4j_0\,2^{j_1}\,96)|\mathsf A|_{j_1+1}^{\rm jet}.
$$
For $\mathcal R$ use $(j_0,j_1)=(4,1)$, giving $1600+4\cdot4\cdot2\cdot96=4672$. For $\nabla\mathcal R$ use $(5,0)$, giving $1600+5\cdot4\cdot1\cdot96=3520$. Both factors are below $5000$; the rank increases as the remaining order decreases.

Restore $L_0$ by evaluating the same shift at $(\tau/L_0,\mathbf x/L_0)$ in physical coordinates. Lengths multiply by $L_0$, (10) scales by $L_0^{-1}$, and the order-$j$ bounds by $L_0^{-2-j}$. Thus for $L_0=10^{16}\ell_P$ the three Planck-normalized upper bounds are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$. Even $\ell_P^j\|\nabla^j\mathcal R\|_\infty/\|\mathcal R\|_\infty$ is at most $5\cdot10^{-7},2.5\cdot10^{-19}$ for $j=1,2$. At $L_0=\ell_P$ at least one component is Planckian. These statements use this frame, not all boosts.

**Zeros matter.** For physical affine length $\ell$ between cuts put $D_*=1/(180L_0)$. Smooth flat joins and (10) require
$$
 \|\mathcal P\|_\infty\ge D_*/\ell,\quad
 \|\mathcal P'\|_\infty\ge4D_*/\ell^2,\quad
 \|\mathcal P''\|_\infty\ge24D_*/\ell^3 .
$$
The constant, linear and half-quadratic envelopes from the nearer endpoint integrate to $\ell,\ell^2/4,\ell^3/24$ times the respective suprema. In contrast, $|\mathcal P''|\le C_*|\mathcal P|$ pointwise for any fixed finite $C_*\ge0$ would force zero. Starting from zero data on an interval of length $\Delta$, the supremum is at most $C_*\Delta^2/2$ times itself; choose this factor below one and iterate. Imposing the inequality only where nonzero gives it everywhere by continuity and on open zero sets. Dilation cannot pass **that** relative test.

**Sign on the selected line.** A separate radial argument [11] gives information absent from (10) alone. Return to unit lengths and $r=13/12$. For any unit projection direction $e$, (7) and radial monotonicity give
$$
 \frac{d}{d\tau}(e\cdot\mathbf x)\le1+w\chi_{\rm rad}(|e\cdot\mathbf x|).
$$
Let $\mathcal Z$ solve the equality equation starting at $-\sigma_0=e\cdot x$. The projection stays at or below $\mathcal Z$: the difference satisfies a linear equation with bounded divided-difference coefficient and nonnegative forcing, so a strict loss on a set of positive measure persists to the end. The bound $\mathcal Z(1)+r\sigma_0$ on the projected objective is attained along $n$ by launching at $-\sigma_0 n$ with control $n$. Thus the maximum of $L_r$ is the maximum of this scalar objective over $[-6,6]$ (take $e$ aligned for the upper bound).

At $\sigma_0=2$ the gain $\mathcal Z(1)+\sigma_0-1$ is one, its greatest possible value. No smaller $\sigma_0$ wins; smoothness gives zero gain derivative there, so the objective still increases at 2. Zero gain cannot win either since $1+6(r-1)<2$. Hence at a maximum $\sigma_0>2$, $\mathcal Z<0$ throughout the strip and equality forces $e=n$, $\nu=n$ a.e. by positive gain. The transverse offset is constant. At an interior maximum differentiation in $\sigma_0$ gives
$$
 r=-\partial_{\sigma_0}\mathcal Z(1)=\exp\!\left(\int_0^1\beta\,d\tau\right),\qquad
 \beta=-w\chi_{\rm rad}'(|\mathcal Z|)\ge0 .
$$
Thus $\beta>0$ on an interval, where a nonzero offset would strictly reduce the flow, contradicting equality. The selected line is axial, $K=\alpha N_+$, and (12) gives $\mathcal P=-2\alpha^2\beta/|\mathcal Z|\le0$ on the strip and zero on the tails. In fact $\dot\alpha=-\alpha\beta$ by (8), so $\int_0^1\alpha\beta\,d\tau=r-1$. Since the strict drop lies in $2<|\mathcal Z|<3$, restoring lengths yields
$$
 -\frac1{12L_0}<\mathcal I:=\int_{\mathbb R}\mathcal P\,d\lambda
 =-\frac2{L_0}\int_0^1\frac{\alpha\beta}{|\mathcal Z|}\,d\tau
 <-\frac1{18L_0}. \tag{13}
$$

### 4.5 Energy interpretation [Analytical]

With light speed and $\hbar$ one, $\ell_P^2=G_N$. To convert (10) to an **unweighted** stress integral assume
$$
 G+\Lambda g=\kappa\mathcal T,\qquad \kappa=8\pi G_N>0\ \text{constant},
$$
with every other term included on the right. The metric term drops out: $\int_{\mathbb R}\mathcal T(K,K)\,d\lambda\le-1/(180\kappa L_0)$. The minimum normalized coupling $\kappa/(8\pi\ell_P^2)$ is then exactly one by assumption, not inferred. For an inference from a **negative average alone**, positivity of a varying factor does not suffice. On disjoint smooth stress bumps of integrals $-1,+2$, take smooth positive coupling equal to $3,1$ on their respective supports. The weighted integral is $-3+2=-1$, the unweighted one $-1+2=+1$. This is an algebraic test, not a field solution.

The pointwise sign proved for (13) changes that conclusion. If $\mathcal P=\kappa\mathcal T(K,K)$ everywhere along this line with continuous positive $\kappa$, its minimum and maximum between cuts give
$$
 \frac{\mathcal I}{\kappa_{\min}}\le\int_{\mathbb R}\mathcal T(K,K)\,d\lambda
 \le\frac{\mathcal I}{\kappa_{\max}}<0 .
$$
The tails contribute zero; there is no model-independent numerical floor for this variable coupling.

**Conservation is separate.** For the full tensor law with constant $\Lambda$, smooth $\kappa(\tau)>0$ and separately conserved $\mathcal T$, the contracted Bianchi identity requires $\mathcal T(\nabla\kappa,\cdot)=0$. Since $\nabla\tau=-D_0$, a nonzero derivative requires the entire Eulerian row to vanish on that slice. The flat exterior then forces $\Lambda=0$, while (11) is strictly negative somewhere on every slice with $w>0$. Thus the coupling must be constant on each connected active interval, and everywhere if $\Lambda\ne0$. A null contraction alone gives no such conservation statement.

For a zero-model benchmark set $\Lambda=0$, scalar, spinor and vector counts all zero and finite curvature counterterms zero. Then $\mathcal Q=0$ in either species-count convention, $\mathcal D=G-\mathcal Q=G$ is a **residual**, and (11) divided by $8\pi\ell_P^2L_0^2$ gives the required physical density from the unit profile. The compact shift is **not** a vacuum solution. No nonzero field content, subtraction scheme, state or variable effective coupling is deduced. With an unspecified model in geometric units, residual NEC would require $\mathcal Q(K,K)\le G(K,K)<0$ wherever $\mathcal P<0$, not a norm inequality.

| Object on the full indicated domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar relations and fluxes | undefined | undefined | undefined | undefined |
| Stipulated $\mathcal Q=0$ in either geometry | saturated | saturated | saturated | saturated |
| Flat control $G$, zero stress and zero-model residual | saturated | saturated | saturated | saturated |
| Compact shift $G$ and zero-model residual | fails | fails | fails | fails |
| Required compact-shift total $\mathcal T$ under the stated law | fails | fails | fails | fails |
| Unspecified model $\mathcal Q$ and corresponding residual $\mathcal D$ | unknown | unknown | unknown | unknown |
| Physical stress without a sourcing law | unknown | unknown | unknown | unknown |

A negative null contraction somewhere follows from (10); WEC and SEC imply NEC by a null limit, DEC implies WEC. These are failures of global conditions, not negativity everywhere. No residual NEC witness, self-consistent semiclassical ANEC counterexample, cosmology or propulsion result follows.

## 5. Comparisons

The Hessian [1] is elementary; the point here is using one scale for both competitor exclusion and velocity mismatch. Olum [2] requires geodesically generated spacelike surfaces isolating one causal pair, and uses genericity and the negative Ricci term in the expansion equation. Projection ties in (1) need not isolate a pair.

Gao and Wald [3] assume null convergence and null genericity in both theorems. Their Theorem 1 adds null geodesic completeness: given a compact region, there is a larger compact set such that if **both** events lie outside it and the second is causally but not chronologically to the future of the first, every connecting causal curve avoids the original region. Theorem 2 instead assumes a smooth conformal completion with timelike boundary, strong causality and compact causal diamonds in the completion. For a boundary point and a point on the relative boundary of its interior-reachable set, connecting causal curves stay on the conformal boundary. This is not a second general null-completeness hypothesis or a comparison of two finite cuts.

Graham and Olum [4] order arrivals and departures at null infinity in a simply connected, asymptotically flat, globally hyperbolic setting with genericity and conjectural self-consistent achronal ANEC. Their wormhole example shows why a homotopy restriction can hide a timelike bypass; they distinguish segment from complete-line integrals. Fewster and Kontou [5] use signature $+---$, Einstein equation $G=-8\pi\mathcal T$, an affine normal geodesic, a fixed final point and parallel transverse directions with weight going from one to zero. Piccione and Tausk [6] use the curvature convention of §4 and initial minus, final plus shape terms at two normal incidences; their decomposition assumes terminal tangent coverage by initial-submanifold Jacobi fields and a variation space containing the corresponding Jacobi subspace. Neither provides the moving-cut families of §4.3.

Santiago, Schuster and Visser [7] write the same metric with their **flow** equal to $\boldsymbol b$, explicitly minus their ADM shift after (2.1). Their symmetric gradient is $\Theta$ and their Eulerian density is (11) divided by $8\pi$ for $G_N=1$. It does not by itself locate an achronal line or give its integrated cost. We instantiate the control route of [8] for (6), not a general stability, distinct-line or priority claim.

Lobo and Visser [9] tie the velocity to a moving center; (6) has a fixed center. With their axis relabeled 1 and $G_N=1$, their (15) agrees locally with (12) divided by $8\pi$ at matching spatial jets. Their (16) averages **directions**, cancelling the transverse Laplacian, not averaging along a geodesic. Their (13) is a spatial integral, not ADM mass. Indeed integrating (11) in the zero-model benchmark gives
$$
 \int_{\tau=\mathrm{const}}\mathcal T(D_0,D_0)\,d{\rm vol}
 =-\frac{L_0 w^2}{12\ell_P^2}\int_2^3(\chi_{\rm rad}'(\varrho))^2\varrho^2\,d\varrho ,
$$
using unit-profile arguments and angular integral $8\pi/3$ for the transverse fraction. Cauchy–Schwarz gives radial integral at least $1/\int_2^3\varrho^{-2}d\varrho=6$, strictly greater since a smooth flat join excludes a derivative proportional to $\varrho^{-2}$. At peak the slice energy is below $-2L_0/\ell_P^2$ despite the small local amplitudes at large $L_0$.

Le [10] uses $G=8\pi\mathcal T$ in geometric units. Table 8(a) gives numerical finite-window geodesic integrals, with initial Eulerian frequency one by (35); neither omitted tail is bounded there. Table 8(b) instead projects null directions along coordinate paths, not necessarily their tangents. Neither diagnostic is a complete-line bound. Here both tails are exactly flat, the **final** frequency is one, and changing to initial-unit frequency on this same line divides (13)'s integral by $r$. The metrics and searches differ; this normalization check is not a comparison of numerical minima.

## 6. Formal scope and provenance

In the [project archive](../proofs/achronal-endpoint-deficit/), [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) and [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) agree on lines 1–46: triples, pairs, `displacement` and `starts` (7–12), global `supported` (16–18), `Screen` including local feasibility, global endpoint derivatives and two-sided flux derivatives (22–43), and `TwoScreens` (45–46). `Arrival.advance` at Challenge 51–65 matches Main 106–120. Main 48–101 proves `second_nonpos` and `screen_bound`; 121–174 selects, invokes existence and sums. The root stops at the weak product bound in (3); strict negativity is arithmetic. `tidal` and “integrated trace” mean scalar functions and addition only. No example, other scale, spacetime calculation or comparison is certified.

* Challenge SHA-256: `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`
* Main SHA-256: `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`
* Prior manuscript v3 SHA-256: `cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d`
* Prior manuscript v4 SHA-256: `4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c`
* Receipt file SHA-256: `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`

**Order and access.** On 12 December 2026 UTC, [agent report 2](endpoint-deficit.review2.md) records creation 05:56:51 → submission **186** 06:00:47 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → [receipt **149**](../proofs/achronal-endpoint-deficit/receipts.json) 06:00:52–06:01:52, `plain`, `accepted`, exit 0, reported `nanoda` and `lean-default`. The `sorry` belongs to the frozen statement at line 66. Public order: [06:17:31 v1 `a7f5001c` and first report](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) → [08:25:07 reports 2–3 on v1](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → [09:11:40 joint statement/proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → [19:14:16 v2 `8dc0118a`](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) (no matched review pair) → [13 December 06:19:18 v3 `cdbfa91a`, reports 4–5](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) → [28 December v4 `4727c47b`, reports 6–7](../../logs/20261228T160002Z.md#endpoint-review) → this v5.

The [first report](endpoint-deficit.review.md) records the equality family, report 2 the tie argument and [report 3](endpoint-deficit.review3.md) the flat control; these records do not establish first authorship. [Report 4](endpoint-deficit.review4.md) gave the projection infimum; [report 5](endpoint-deficit.review5.md) tested the index sign and affine derivative bounds. Both flagged constant coupling. The v4 pulse construction and the review lead's radial selection and sign argument are recorded in [11]. [Report 6](endpoint-deficit.review6.md) and [report 7](endpoint-deficit.review7.md) identify the rank/order error in v4; report 7 also derives the directional, slice and conservation checks. None of these analytical additions changes the receipt. No prior review transfers.

All nine archive files matched public bytes at backfill, [revision `2241023`](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit) and [v3](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/achronal-endpoint-deficit). `SHA256SUMS` and the receipt cover seven inputs including the Mathlib-only `src/Statements.lean`. `comparator.json` targets only `Arrival.advance` in Challenge/Main with those three permitted axioms and nanoda enabled. The receipt reports run-file config and matched build sidecar. Lean is `leanprover/lean4:v4.35.0`; the [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) resolves plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Mathlib `inputRev` tag `v4.35.0` differs from the Lake request (historical warning), but resolved `rev`, Lake pin and export-time HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`.

Public inputs are not an authenticated challenge-first history. Original logs, exact historical imports, checker builds and pre-backfill revisions remain internal-only or unavailable; the historical run is not independently replayable from this extract. See the [replay guide and limits](../proofs.md). No clean replay, paranoid run or human review is claimed. Retain as an internal helper with an analytical example. Independent clean replay, separate correctness and physical-relevance reviews of the same revision and human QFT-on-curved-spacetime specialist review are required before submission.

## References

[1] M. G. Crandall, H. Ishii and P.-L. Lions, [*User’s guide to viscosity solutions of second order partial differential equations*](https://arxiv.org/pdf/math/9207212), §3, p. 17, block matrix before (3.9).

[2] K. D. Olum, [*Superluminal travel requires negative energies*](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6, Condition 1(i–ii), (3)–(8).

[3] S. Gao and R. M. Wald, [*Theorems on gravitational time delay and related issues*](https://arxiv.org/pdf/gr-qc/0007021), (2), (9), §2 Theorem 1 (p. 6), §3 (16)–(17) and Theorem 2 (pp. 12–13).

[4] N. Graham and K. D. Olum, [*Achronal averaged null energy condition*](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and following example; §IV.4, last two paragraphs.

[5] C. J. Fewster and E.-A. Kontou, [*A new derivation of singularity theorems with weakened energy hypotheses*](https://arxiv.org/html/1907.13604v1#S2.SS2), end of §1 (conventions), §2.2 (18)–(22).

[6] P. Piccione and D. V. Tausk, [*A note on the Morse index theorem for geodesics between submanifolds in semi-Riemannian geometry*](https://arxiv.org/pdf/math/9905136), §2, pp. 3, 9–10, (1), (11), Theorem 2.7.

[7] J. Santiago, S. Schuster and M. Visser, [*Generic warp drives violate the null energy condition*](https://arxiv.org/html/2105.03079v2), §2 (2.1), (2.3), §3 (3.2), (3.19), §4 (4.1).

[8] P07f.1, [earlier analytical result](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) and [construction record](../../logs/041-hourly-findings-posts-38453871.md#L45-L51): TimeTransfer 235/1094 §§1–3, JointEnergy 236/1099 §§1–2, CheckRoutes 237/1127. Internal attribution via these records; original attachments not independently checked. The specialized proof is given in §§4.1–4.3.

[9] F. S. N. Lobo and M. Visser, [*Fundamental limitations on “warp drive” spacetimes*](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), §II (1)–(2), §II.1 (4)–(5), (10)–(13), (15)–(16).

[10] A. T. Le, [*Observer-robust energy condition verification for warp drive spacetimes*](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §3.5 (35), [Table 8(a–b)](https://arxiv.org/html/2602.18023v6#S3.T8).

[11] [Analytical pulse record](../../logs/20261228T160002Z.md#which-line-is-selected), P07f.7–11 (construction, projection and wall integral), .11a and .15 (conservation and directions); [attribution](../../logs/20261228T160002Z.md#attribution). Internal analytical evidence, not a formal proof.