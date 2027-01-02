# Euclidean endpoint selection and a strict two-screen deficit

**Abstract.** For $T,\delta,R>0$, suppose a Euclidean endpoint relation admits displacement at least $T+\delta$ from the origin but at most $T+\delta/4$ from starts of norm at least $R$. Maximizing $L=\|y-rx\|$ on the compact truncation to starts of norm at most $R$, with $r=1+\delta/(2R)$, gives an interior pair supported against the **whole** relation with projected displacement at least $T+\delta/2$. Unit endpoint velocities have scaled mismatch at least $r-1$, even when equal. Under the screen hypotheses below, $L\int_a^b(k_U+k_W)\,dt\le-\delta^2/(2R^2)<0$. At the illustrative $\delta/R=1/2$ the sharp product bound is $-1/8$; no uniform negative bound survives without $L$.

**Analytical application, outside receipt 149.** For a smooth compact flow on all of $\mathbb R^4$ we construct the screens using the full causal relation. In units of length $L_0$, $T=\delta=1$, $R=6$, $\delta/R=1/6$, displacement ceiling $M=2$, $r=13/12$. On a complete achronal null line with final affine time speed one, the screen estimate gives $L_0\mathcal I\le-1/180$ for $\mathcal I=\int\mathrm{Ric}(K,K)\,d\lambda$. Radial comparison sharpens this to $-1/12<L_0\mathcal I<-1/18$ and isolates the causal pair between transverse planes. At $L_0=10^{16}\ell_P$ the Eulerian curvature and first two covariant derivatives have simultaneous Planck-unit bounds $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$. Yet no finite $C_*\ge0$ gives $|\mathcal P''|\le C_*|\mathcal P|$ pointwise for the affine contraction $\mathcal P=\mathrm{Ric}(K,K)$. With $\Lambda=0$ and constant coupling $8\pi\ell_P^2$, the required stress is locally Type IV and violates all four standard pointwise energy conditions.

At the same scale, suppose the forward null component of the model $\mathcal Q$ consists only of the curvature products and second covariant derivatives of curvature in §4.5. For the residual $G-\mathcal Q$ to satisfy the null energy condition (NEC) at the peak event on axis 2 of radius $12L_0/5$, the expanded absolute coefficient sum there must exceed $4.018196763357\cdot10^{30}$, even for variable coefficients. This event gives a stronger test than radius $73L_0/30$ despite a smaller Einstein deficit. At any fixed finite $L_0>0$, **no finite constant list suffices globally**. Even for coefficients approaching spacetime constants uniformly at a positive power of the recent pulse-jet maximum, the forward residual takes both signs on every sufficiently early active slice. Neither test gives a field count. No matter realization or quantum state is supplied.

## 1. Statement

| Notation | Meaning |
|---|---|
| $V,S,p=(x,y),(u,v)$ | Euclidean triples, endpoint relation, selected and competing pairs |
| $T,\delta,R,K_R$ | Reference displacement, excess, start cutoff, truncation |
| $r,d_r,L_r,L,e$ | Scale, scaled displacement, its norm, selected norm, unit support direction |
| $U,W;s,X,Y;\xi,\eta;A,B$ | Screens; variation parameter and endpoint curves; velocities and accelerations at zero |
| $[a,b],t,F,k$ | Flux interval, parameter, scalar primitive and derivative |
| $\Phi,\ell_{\rm flux}$ | Squared objective along a variation, adjustable scalar flux duration |
| $n,h;m,d,P$ | Example axis and transverse unit vector; ball offset, radius and translation length |
| $q,C,\rho,z,D,\sigma,\omega;c$ | Equality scale, size, start radius, remainder, its radius, orientation, angular rate; tilt coefficient |
| $g,\tau,\mathbf x,\mathbf z,H$ | Metric, coordinate time, spatial coordinate, inertial coordinate and flat translation profile |
| $\boldsymbol b,w,\chi,\mathsf B,M$ | Flow (negative ADM shift), time pulse, spatial cutoff, spatial flow Jacobian, displacement ceiling |
| $\epsilon,\mu_\epsilon,\psi_\epsilon,m_\epsilon,\upsilon$ | Smoothing scale, box density, mollifier, combined kernel and convolution argument |
| $\nu,\boldsymbol\pi,\boldsymbol P,\lambda,K,\alpha,\ell$ | Control, adjoint, spatial momentum, affine parameter, tangent, affine time speed, affine cut separation |
| $E_i,J_i,Z_i,\zeta_i,f,O$ | Parallel vectors, variation fields, spatial parts, control variations, common weight, transverse transport matrix |
| $\mathcal R,\mathcal P,D_{\mathsf a},\Theta$ | Curvature operator, null Ricci contraction, Eulerian frame, symmetric flow gradient |
| $\mathsf a,\mathsf b,\mathsf c,\mathsf d,\mathsf l$ | Spacetime indices from 0 to 3; $\mathsf l$ is summed in the curvature formula |
| $\mathsf C,\Gamma,\Gamma_{\rm coord}$ | Frame bracket coefficients, frame connection coefficients, coordinate connection coefficients |
| $N_\pm,\varrho,\chi_{\rm rad}$ | Axial null directions, spatial radius, radial profile |
| $\vartheta,p_{\rm loss},d_{\rm J}$ | Boost rapidity, integration variable for accumulated speed loss, normal Jacobi scale |
| $\sigma_0,\mathcal Z,\mathcal H,\beta$ | Negative initial projection, axial comparison trajectory, drift gain, longitudinal flow derivative on the incoming axis |
| $\Delta_r,\Delta_{\rm crit},\mathcal I,I_{\rm line}$ | Tilt excess, radial transition value, physical complete null Ricci integral, its dimensionless value |
| $w_{\max},m_{\rm pk},J_{\rm wall},E_{\rm pk}$ | Peak pulse, central unit kernel height, radial gradient cost, magnitude of peak negative slice energy |
| $\varpi,\mathcal C,\mathcal L,A_{\rm out},A_{\rm in}$ | Reciprocal radius, cutoff in this variable, accumulated speed loss, two edge factors |
| $D_*,C_*$ | Guaranteed integral deficit magnitude and candidate pointwise relative bound |
| $\mathsf A,j_0,j_1$ | Frame component array, tensor rank and remaining coordinate derivative order |
| $L_0,\ell_P,G_N,G,\Lambda,\kappa$ | Length unit, Planck length, Newton constant, Einstein tensor, cosmological constant, gravitational coupling |
| $\mathcal T,\mathcal Q,\mathcal D$ | Total stress, model term in geometric units, residual |
| $f_{\rm ax},p_\perp,\mathsf H,\mathsf g,\mathsf E$ | Axial covariant flux, transverse diagonal, mixed Einstein matrix, frame metric, covariant perturbation |
| $v_*,z_*,\lambda_*,b_*$ | Euclidean-unit candidate eigenvector, axial-plane weight, real eigenvalue, required correction vector |
| $B_{\rm loc},D_{\rm loc},D_{\rm eq}$ | Cap on the expanded absolute coefficient sum for one contraction, spacetime monomial bound, actual peak-equator monomial maximum at a specified radius |
| $\iota,c_\iota,\mathcal U_\iota$ | Term index, dimensionless coefficient and frame monomial in that expansion |
| $m_{\rm ax},a_{\rm ax},J_{\rm en},E_{\rm en}$ | Fixed incoming slope magnitude, axial flux magnitude, residual energy current and slice integral |
| $B_{\rm box},M^\psi_j,F_{\rm eq}$ | Four-box density, unit mollifier moments, negative scaled forward contraction on the peak equator |
| $r^\psi_j,b^\psi_j,\xi_{\rm w},V_\psi$ | Even moment ratio, backward upper estimate, inward kernel argument, unit mollifier variate |
| $\mathfrak b,\mathsf T^{[j]},\mathsf I$ | Scalar axial flow, all-lowered curvature arrays with $j$ derivative slots in cut units, ordered slot word |
| $s_{\rm on},d_{\rm on},M_{\rm on},a_{\rm on},h_{\rm on}$ | Time since launch, fixed jet order, past pulse jet maximum, leading derivative value, interpolation spacing |
| $c_\iota^0,\theta_{\rm on},\delta_{\rm on},N_{\rm on}$ | Constant coefficient limit, convergence power, capped power, interpolation node count |
| $\Delta_\perp,P^{\rm on}_j,f^{\rm on}_j,j_*$ | Transverse Laplacian, spatial operators indexed by time order, linear profiles, highest surviving time order |
| $\widehat{\mathbf x},\mathbf v,\mathcal N(\mathbf v),\gamma,\omega_n,\omega_r,\Delta_{\rm G}$ | Radial unit vector, unit spatial direction, time-one null vector, three direction cosines and Gram determinant |
| $A_{\rm s},h_{\rm s},\mathbf a_{\rm s},\mathsf S$ | Central-sphere gradient magnitude, tangential Hessian magnitude, gradient and spatial Hessian of the scalar flow |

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

**Freedom of the flux.** Each $k$ is negative somewhere in $(a,b)$ by continuity and (5), not necessarily everywhere or at any specified point. Adding a smooth function vanishing at both ends to $F$ and its derivative to $k$ preserves the integral. For instance, at any chosen $t_0$ one can vary the coefficient of $(t-a)(b-t)(t-t_0)$ for interior $t_0$, or of $(t-a)(b-t)$ at an endpoint. With $s,t$ lengths, $F,k$ have inverse-length and inverse-length-squared units. In the unit-ball example on $[0,\ell_{\rm flux}]$, $F=r+(1-r)t/\ell_{\rm flux}$ makes $|k|$ arbitrarily small with all its derivatives zero as $\ell_{\rm flux}$ grows; endpoint-zero oscillations can instead give arbitrarily large derivatives. Dimensional agreement is not a curvature law.

**Flat control: restricted versus full competition.** In ordinary inertial coordinates the displacement $2n$ in one time unit is spacelike. Instead on all of $\mathbb R^4$ use light speed one, signature $-+++$, and a smooth $H$ equal to zero for $\tau\le0$ and one for $\tau\ge1$. Set

$$
 g=-d\tau^2+\|d\mathbf x-H'(\tau)n\,d\tau\|^2,\qquad
 \mathbf z=\mathbf x-H(\tau)n .
$$

This is a global change to inertial coordinates $(\tau,\mathbf z)$. For a direct tensor check, the inertial connection vanishes, so multiply the second coordinate derivatives of $(\tau,\mathbf z)$ by the inverse Jacobian: only $(\Gamma_{\rm coord})^i_{\tau\tau}=-H''n^i$ can be nonzero. Antisymmetrized derivatives vanish and all contracted connection products vanish. Thus curvature and every derivative vanish identically. The full cut relation is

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
Let $\mu_\epsilon$ be the uniform density on $[-\epsilon,\epsilon]$ and $\psi_\epsilon(\upsilon)$ the unit-mass multiple of $\exp[-1/(1-(\upsilon/\epsilon)^2)]$ inside that interval, zero elsewhere. Convolve four such boxes with the mollifier, $m_\epsilon=\mu_\epsilon^{*4}*\psi_\epsilon$, and take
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

**Achronality.** For $r=13/12$, §2 gives support on *all* of $S$, independently of hypothesis 4. Given a timelike bypass anywhere on the line, extend along the line at both ends to times bracketing both the bypass and the cuts strictly. From these fixed outer points reduce the spatial speeds slightly on short flat pieces outside both intervals, then propagate the original controls forward and backward respectively to the bypass times. The perturbed bypass endpoints remain timelike related by openness. The resulting causal chain has strict distance slack on each flat leg. Its cut crossings satisfy $e\cdot u<e\cdot x$ and $e\cdot v>e\cdot y$, impossible by (1). Even for another tilt a bypass confined between the cuts is impossible: append legs of duration less than $(R-\|x\|)/2$ so every new launch stays in the truncation and strict improvement contradicts projected maximality. Global support at other interior winners will follow separately from radial comparison.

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

Use the orthonormal frame $D_0=\partial_\tau+\boldsymbol b\cdot\nabla_{\mathbf x}$, $D_i=\partial_i$ ($i=1,2,3$); take axis 1 along $n$. Write $[D_{\mathsf a},D_{\mathsf b}]=\mathsf C^{\mathsf c}_{\mathsf{ab}}D_{\mathsf c}$ and $\nabla_{D_{\mathsf a}}D_{\mathsf b}=\Gamma^{\mathsf c}_{\mathsf{ab}}D_{\mathsf c}$. Only $\mathsf C^j_{0i}=-\partial_i b^j$ and antisymmetric partners can be nonzero. Lower the output index with $\operatorname{diag}(-1,1,1,1)$. The frame Koszul formula and curvature definition give
$$
 \begin{aligned}
 2\Gamma_{\mathsf{cab}}&=\mathsf C_{\mathsf{cab}}-\mathsf C_{\mathsf{abc}}+\mathsf C_{\mathsf{bca}},\\
 \mathcal R(D_{\mathsf a},D_{\mathsf b})D_{\mathsf d}
 &=\left[D_{\mathsf a}\Gamma^{\mathsf c}_{\mathsf{bd}}
 +\Gamma^{\mathsf l}_{\mathsf{bd}}\Gamma^{\mathsf c}_{\mathsf{al}}
 -(\mathsf a\leftrightarrow\mathsf b)
 -\mathsf C^{\mathsf l}_{\mathsf{ab}}\Gamma^{\mathsf c}_{\mathsf{ld}}\right]D_{\mathsf c}.
 \end{aligned}
$$
The exchange acts on the first two terms only. In particular $\nabla_{D_i}D_j=\Theta_{ij}D_0$, $\nabla_{D_i}D_0=\Theta_{ij}D_j$, $\Theta=(\mathsf B+\mathsf B^T)/2$. Thus $g(\mathcal R(D_i,D_j)D_j,D_i)=\Theta_{ii}\Theta_{jj}-\Theta_{ij}^2$ for fixed $i,j$. Their sum over $i<j$ is
$$
 G(D_0,D_0)=\tfrac12[(\mathrm{tr}\Theta)^2-\mathrm{tr}(\Theta^2)]
 =-\tfrac14 w^2\big((\partial_2\chi)^2+(\partial_3\chi)^2\big). \tag{11}
$$
This agrees with [7] for smooth bounded flow, unit lapse and flat spatial slices. At $\tau=1/2$ along axis 2 the mean value theorem gives a radius with $|\partial_2\chi|=1$. There $G(D_0,D_0)$ and the $1,2$ sectional curvature are $-1$; globally $-25\le G(D_0,D_0)\le0$ in these units.

**Two local directions.** Put $N_\pm=D_0\pm D_1$. The frame formula gives $\nabla_{D_0}D_0=0$ and $\nabla_{D_1}D_1=(\partial_1 b^1)D_0$. Torsion freeness gives $\nabla_{D_0}D_1=\nabla_{D_1}D_0-(\partial_1 b^1)D_1$, whence
$$
 \nabla_{D_0}D_1+\nabla_{D_1}D_0
 =(\partial_1 b^1)D_1+\sum_{j=2}^3(\partial_j b^1)D_j .
$$
Only this cross term changes sign. In particular the time component is $\partial_1 b^1$ **in both cases**:
$$
 \begin{aligned}
 \nabla_{N_+}N_+&=(\partial_1 b^1)N_++\sum_{j=2}^3(\partial_j b^1)D_j,\\
 \nabla_{N_-}N_-&=(\partial_1 b^1)N_--\sum_{j=2}^3(\partial_j b^1)D_j .
 \end{aligned}
$$
For fixed $i=2,3$, $\nabla_{D_i}N_\pm=\pm(\partial_i b^1)N_\pm/2$. Thus differentiating the longitudinal term along $D_i$ contributes nothing in the $D_i$ pairing. The three terms of $g(\mathcal R(D_i,N_\pm)N_\pm,D_i)$ are
$$
 \begin{aligned}
  g(\nabla_{D_i}\nabla_{N_\pm}N_\pm,D_i)&=\pm\partial_i^2 b^1,\\
 -g(\nabla_{N_\pm}\nabla_{D_i}N_\pm,D_i)&=-(\partial_i b^1)^2/2,\\
 -g(\nabla_{[D_i,N_\pm]}N_\pm,D_i)&=-(\partial_i b^1)^2/2 .
 \end{aligned}
$$
The last equality uses $[D_i,N_\pm]=(\partial_i b^1)D_1$ and $g(\nabla_{D_1}N_\pm,D_i)=\partial_i b^1/2$. In the null frame with complementary vector $N_\mp/2$ the two longitudinal trace terms vanish by curvature antisymmetry. Since $g(N_\pm,N_\pm)=0$, the transverse sum is both the Ricci and the Einstein contraction:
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

Restore $L_0$ by evaluating the same shift at $(\tau/L_0,\mathbf x/L_0)$ in physical coordinates. Lengths multiply by $L_0$, (10) scales by $L_0^{-1}$, and the order-$j$ bounds by $L_0^{-2-j}$. Thus for $L_0=10^{16}\ell_P$ the temporal and radial smoothing half-widths are $3.125\cdot10^{14}\ell_P$ and $10^{15}\ell_P$; the three Planck-normalized upper bounds are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$. Even $\ell_P^j\|\nabla^j\mathcal R\|_\infty/\|\mathcal R\|_\infty$ is at most $5\cdot10^{-7},2.5\cdot10^{-19}$ for $j=1,2$. At $L_0=\ell_P$ at least one component is Planckian. These statements use this frame, not all boosts.

**Zeros matter.** For physical affine length $\ell$ between cuts put $D_*=1/(180L_0)$. Smooth flat joins and (10) require
$$
 \|\mathcal P\|_\infty\ge D_*/\ell,\quad
 \|\mathcal P'\|_\infty\ge4D_*/\ell^2,\quad
 \|\mathcal P''\|_\infty\ge24D_*/\ell^3 .
$$
The constant, linear and half-quadratic envelopes from the nearer endpoint integrate to $\ell,\ell^2/4,\ell^3/24$ times the respective suprema. In contrast, $|\mathcal P''|\le C_*|\mathcal P|$ pointwise for any fixed finite $C_*\ge0$ would force zero. Starting from zero data on an interval of length $\Delta$, the supremum is at most $C_*\Delta^2/2$ times itself; choose this factor below one and iterate. Imposing the inequality only where nonzero gives it everywhere by continuity and on open zero sets. Dilation cannot pass **that** relative test.

**Joint optimization and sign [11,12].** Return to unit lengths. The comparison works for any smooth nonnegative unit-mass pulse supported inside $(0,1)$ and any smooth nonincreasing radial cutoff with the same core and exterior radii. Write $\Delta_r=r-1>0$. For a **fixed** unit projection direction $e$, (7) gives
$$
 \frac{d}{d\tau}(e\cdot\mathbf x)\le1+w\chi_{\rm rad}(|e\cdot\mathbf x|).
$$
Let $\mathcal Z$ solve the equality equation starting at $-\sigma_0=e\cdot x$, and put $\mathcal H(\sigma_0)=\mathcal Z(1)+\sigma_0-1$. The difference $\mathcal Z-e\cdot\mathbf x$ satisfies a linear equation with bounded divided-difference coefficient and nonnegative forcing. Its integrating factor shows that a loss on a set of positive measure persists to the end. Thus $e\cdot(y-rx)\le1+\mathcal H(\sigma_0)+\Delta_r\sigma_0$.

Attainment uses a **new choice $e=n$**, launch $-\sigma_0 n$ and control $n$. For example at $e=-n$, $\sigma_0=2$, drift projects nonpositively, giving at most $1+2\Delta_r$ instead of $2+2\Delta_r$. Taking the aligned direction for the upper bound and the axial choice for the lower gives the joint identity
$$
 \max_{K_6}L_r=\max_{(x,y)\in K_6,\ \|e\|=1}e\cdot(y-rx)
 =1+\max_{-6\le\sigma_0\le6}\{\mathcal H(\sigma_0)+\Delta_r\sigma_0\}.
$$
We have $0\le\mathcal H\le1=\mathcal H(2)$, so no smaller depth wins; smoothness gives $\mathcal H'(2)=0$, so 2 itself loses. From depth four onward the ray never enters the wall during the pulse and the gain is zero. At **any interior winner**, comparison with depth six gives $\mathcal H\ge\Delta_r(6-\sigma_0)>0$. Thus $2<\sigma_0<4$, and the displacement projects to $1+\mathcal H>1$. This excludes every exterior dominator even at a boundary tie, by the actual unit tail cap of §4.1. The maximality argument of §2 and bypass argument of §4.2 now give global support and achronality at every such winner.

In fact the boundary maximum is $1+6\Delta_r$. Comparing it with the scalar objective shows that all winners are interior below $\Delta_{\rm crit}=\max_{[2,4]}\mathcal H(\sigma_0)/(6-\sigma_0)$, both kinds occur at equality and none is interior above. The quotient increases at 2 and vanishes at 4, hence $1/4<\Delta_{\rm crit}<1/2$. This is a profile-dependent transition, not the universal threshold in §3.

At an interior winner $\mathcal Z<0$ throughout the strip since travel is at most two. Equality requires $e\cdot\nu=1$ a.e. and $e=n$ by positive gain, so the transverse offset is constant. Differentiation in $\sigma_0$ gives
$$
 r=-\partial_{\sigma_0}\mathcal Z(1)=\exp\!\left(\int_0^1\beta\,d\tau\right),\qquad
 \beta=-w\chi_{\rm rad}'(|\mathcal Z|)\ge0 .
$$
Thus $\beta>0$ on an interval, where a nonzero offset would strictly reduce the flow, contradicting equality. The line is axial, $K=\alpha N_+$, and (12) gives $\mathcal P=-2\alpha^2\beta/|\mathcal Z|\le0$ on the strip and zero on the tails. In fact $\dot\alpha=-\alpha\beta$ by (8), so $\int_0^1\alpha\beta\,d\tau=\Delta_r$. The strict drop lies in $2<|\mathcal Z|<3$. Hence $-\Delta_r<I_{\rm line}:=L_0\mathcal I<-2\Delta_r/3$; at $r=13/12$ this reads
$$
 -\frac1{12L_0}<\mathcal I:=\int_{\mathbb R}\mathcal P\,d\lambda
 =-\frac2{L_0}\int_0^1\frac{\alpha\beta}{|\mathcal Z|}\,d\tau
 <-\frac1{18L_0}. \tag{13}
$$
Since $1\le\alpha\le r$, the physical affine cut length is in $[L_0/r,L_0]$. The nearer-end envelopes above and (13) force
$$
 \|\mathcal P\|_\infty>\frac1{18L_0^2},\qquad
 \|\mathcal P'\|_\infty>\frac2{9L_0^3},\qquad
 \|\mathcal P''\|_\infty>\frac4{3L_0^4}.
$$
These lower bounds decay under dilation. Neither the comparison nor the bounds require uniqueness of the maximizing depth.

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

**Units and subtraction convention.** With $\Lambda=0$, include any modeled stress in $\mathcal Q$ on the right with a **plus** sign, multiplying physical stress by $8\pi\ell_P^2$. Include any finite local curvature terms in this same geometric tensor, reversing their sign if moved from the left. Thus $\mathcal Q$ and the **residual** $\mathcal D=G-\mathcal Q$ have inverse-length-squared units. In the zero-model benchmark there are zero real scalars, zero spinors (Weyl or Dirac counting) and zero vectors, all finite curvature counterterm coefficients vanish, and no independent state term is included. Hence $\mathcal Q=0$ and $\mathcal D=G$. Equation (11) divided by $8\pi\ell_P^2L_0^2$ gives the required physical density from the unit profile. The transverse mean-value witness gives $-10^{-32}\ell_P^{-4}/(8\pi)$ at the stated large scale; the stress integral $\mathcal I/\kappa$ has units of inverse length cubed. The compact shift is **not** a vacuum solution. No nonzero field content, preferred subtraction, state or variable effective coupling is deduced.

**No single perfect fluid [12–14].** On an active axial drop, (11) and the sum and difference of (12) give $G_{00}=G_{11}=0$ and $G_{01}=f_{\rm ax}=w\chi_{\rm rad}'(\varrho)/(\varrho L_0^2)<0$, using orthonormal components and unit-profile arguments. Rotational invariance eliminates transverse cross terms and gives a common transverse diagonal $p_\perp$. Raising the first index gives
$$
 \mathsf H=(G^{\mathsf a}{}_{\mathsf b})=
 \begin{pmatrix}0&-f_{\rm ax}\\ f_{\rm ax}&0\end{pmatrix}\oplus p_\perp I_2 .
$$
The pair $\pm\mathrm i f_{\rm ax}$ makes this Hawking–Ellis Type IV; every real eigenvector is spacelike. Adding $\Lambda g$ shifts the mixed eigenvalues by $\Lambda$ and dividing by positive $\kappa$ preserves the nonreal pair. A perfect fluid always has a timelike eigenvector, regardless of the sign of its pressure. The unit observer of rapidity $\vartheta$, $\cosh(\vartheta)D_0+\sinh(\vartheta)D_1$, measures $(f_{\rm ax}\sinh(2\vartheta)-\Lambda)/\kappa$, unbounded below under boosts at this event. This is not a proof of nonexistence of other conserved or quantum sources.

**Local stability, not dynamics.** The isolated nonreal pair persists under small real symmetric covariant perturbations, hence also in an open spacetime neighborhood. A Lorentz-self-adjoint operator with such a pair has no timelike eigenvector: its orthogonal complement would be positive definite and invariant. For a nonreal eigenvalue $\lambda_{\rm c}$ and eigenvector $v_{\rm c}$, self-adjointness already forces $(\lambda_{\rm c}-\bar\lambda_{\rm c})g(v_{\rm c},\bar v_{\rm c})=0$ by complex bilinear extension. This orthogonality is not a separate tuning condition.

More precisely, in this **fixed frame** take the Euclidean operator norm of a real symmetric covariant perturbation $\mathsf E$ to $G$, with $\mathsf g=\operatorname{diag}(-1,1,1,1)$. The infimum needed for $\mathsf H+\mathsf g\mathsf E$ to admit a timelike eigenvector is
$$
 \min\!\left\{|f_{\rm ax}|,\sqrt{f_{\rm ax}^2/2+p_\perp^2/4}\right\}. \tag{14}
$$
Indeed for a Euclidean-unit timelike candidate $v_*$, $z_*=v_{*0}^2+v_{*1}^2>1/2$. A real eigenvalue $\lambda_*$ requires $\mathsf E v_*=\mathsf g(\lambda_* I-\mathsf H)v_*=:b_*$. Thus
$$
 \|\mathsf E\|_{\rm op}^2\ge\|b_*\|^2
 =(f_{\rm ax}^2+\lambda_*^2)z_*+(p_\perp-\lambda_*)^2(1-z_*)
 \ge f_{\rm ax}^2z_*+p_\perp^2z_*(1-z_*).
$$
The last polynomial is concave, so its infimum is at an endpoint of $[1/2,1]$. For each $1/2<z_*\le1$ choose $v_*=(\sqrt{z_*},0,\sqrt{1-z_*},0)$ and $\lambda_*=p_\perp(1-z_*)$. A reflection normal to $v_*-b_*/\|b_*\|$ sends $v_*$ to $b_*/\|b_*\|$ (use the identity if equal). Scaling it by $\|b_*\|$ attains the directional cost with a symmetric matrix. The endpoint $1/2$ is only a timelike limit. This is distance to a rest frame, not to a perfect fluid or a field solution.

**Both regimes occur along one timelike curve [7,17].** In cut units on the incoming axis the only nonzero entry of $\Theta$ at a strict active drop is $\partial_1 b^1$, and $\Theta_{22}$ vanishes identically. Thus [7, (3.22)] gives $L_0^2p_\perp=-D_0(\partial_1 b^1)-(\partial_1 b^1)^2$. Fix $\mathbf x=-\varrho n$ where $0<\chi_{\rm rad}<1/2$ and $m_{\rm ax}=-\chi_{\rm rad}'>0$ (apply the mean value theorem between two such cutoff levels). This curve has $g_{\tau\tau}=-1+w^2\chi_{\rm rad}^2<0$ and infinite proper time on both flat tails. Since $\partial_1 b^1=wm_{\rm ax}$ there, the convective derivative is $m_{\rm ax}\dot w+w^2\chi_{\rm rad}\chi_{\rm rad}''$. Wherever $w>0$,
$$
 \frac{p_\perp}{f_{\rm ax}}=\varrho\left[\frac{\dot w}{w}
 +w\left(m_{\rm ax}+\frac{\chi_{\rm rad}\chi_{\rm rad}''}{m_{\rm ax}}\right)\right].
$$
On a positive component of the pulse, an upper bound on $(\log w)^{\cdot}$ near the left endpoint, or a lower bound near the right, would by integration bound $\log w$ below at a finite zero. The other term is bounded. Continuity therefore gives every real ratio, without requiring monotone limits. For $p_\perp^2<2f_{\rm ax}^2$ the infimum in (14) is only a null limit; otherwise $z_*=1$ attains it, including equality. The components are Eulerian, not measured in the curve's rest frame; the curve need not be a geodesic.

**Equal costs need not give interchangeable corrections [10,17].** At a pure-flux event $p_\perp=0$ just obtained, put $a_{\rm ax}=-f_{\rm ax}>0$. Restoring NEC costs at least $a_{\rm ax}$ in the same norm: $G(N_+,N_+)=-2a_{\rm ax}$ and the Euclidean square of $N_+$ is two, as in [10, Appendix E, Corollary 2 (58) and proof]. Adding $a_{\rm ax}\operatorname{diag}(1,1,0,0)$ gives the positive null square $a_{\rm ax}(1,-1,0,0)^{\otimes2}$, satisfying all four conditions. Adding $a_{\rm ax}I_4$ instead gives a positive semidefinite matrix (WEC and NEC); its trace reversal has diagonal $(2a_{\rm ax},0,0,0)$ and unchanged flux, hence is positive on timelike vectors (SEC). But on two future time-one null vectors with the same axial component $0<\omega_n<1$ and opposite transverse parts the corrected bilinear form is $a_{\rm ax}[(1-\omega_n)^2-(1-\omega_n^2)]<0$, violating DEC. These are single-event tests on the corrected tensors, not stress fields. The rest-frame infimum here is only $a_{\rm ax}/\sqrt2$.

**Conditional local contraction test [12].** Residual NEC requires $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$, not a norm comparison. Fix the **direction** $N_+=D_0+D_1$ in the Eulerian frame. At the events under test suppose that, after expanding all contractions including the two null slots,
$$
 \mathcal Q(N_+,N_+)=\ell_P^2\sum_\iota c_\iota(\tau,\mathbf x)\,\mathcal U_\iota,\qquad
 \sum_\iota|c_\iota(\tau,\mathbf x)|\le B_{\rm loc}.
$$
Each term in this finite list is a product of two frame curvature components or one frame component of $\nabla^2\mathcal R$, in physical units $L_0^{-4}$. The coefficients are dimensionless and multiply the **already differentiated** components. No other terms are allowed in this contraction. A fixed list of real constants is a special case; the pointwise estimate also allows bounded spatial weights or dependence on time. It needs neither a derivative bound on the weights nor a bound for a different null direction. This is a test on an expansion, not a generally covariant prescription for varying counterterms.

**What fits this list?** For comparison, Décanini and Folacci [21, §IV.A, (136a)–(142)] consider a scalar Hadamard renormalization **ambiguity** in four dimensions, discarding ambiguities divergent in the massless limit. Their three curvature-squared variations (related by (142)) have precisely the allowed derivative orders after expansion. A dimensionless coefficient multiplying such a tensor as a right-side physical stress acquires a factor $+8\pi$ before the slot expansion here, with $\ell_P^2$ already outside the sum. We compare tensor content, not signs of action coefficients. The mass-four metric term is null-invisible; a mass-squared Einstein term would need separate treatment or absorption into the coupling. This is not a representation of the full expectation value or a proof that order reduction is valid.

For the specified pulse §4.4 and the triangle inequality give
$$
 |\mathcal Q(N_+,N_+)|\le B_{\rm loc}D_{\rm loc}\ell_P^2/L_0^4,\qquad
 D_{\rm loc}=749568\cdot4672\cdot3520>749568^2.
$$
Since $\int_0^1\beta\,d\tau=\log r$ and the pulse occupies at most $26/32$ of the interval, somewhere on the selected line $-L_0^2G(N_+,N_+)>2(32/26)\log r/3$ by (12). This uses $N_+$, not the affinely scaled $K$. At $r=13/12$, $L_0/\ell_P=10^{16}$, residual NEC there requires
$$
 B_{\rm loc}>\frac{2(32/26)\log(13/12)}{3D_{\rm loc}}10^{32}>5.32\cdot10^{17}.
$$

**Where is the forward Einstein deficit largest? [17]** Keep $N_+$ fixed. We first optimize the negative Einstein contraction, **not** its ratio to a component bound. In the wall write $\widehat{\mathbf x}=\mathbf x/\varrho$, $\gamma=n\cdot\widehat{\mathbf x}$. The radial Hessian has radial eigenvalue $\chi_{\rm rad}''$ and two tangential eigenvalues $\chi_{\rm rad}'/\varrho$. Thus (12) becomes
$$
 L_0^2G(N_+,N_+)=-w^2(1-\gamma^2)(\chi_{\rm rad}')^2
 +w\left[(1-\gamma^2)\chi_{\rm rad}''+(1+\gamma^2)\chi_{\rm rad}'/\varrho\right].
$$
At fixed radius this is affine in $\gamma^2$ and concave in $0\le w\le2$. For the minimum it suffices to compare zero with the peak-time axis and equator; every corner is available. Off the wall the contraction vanishes.

To compare the corners let $m_{\rm pk}=m_1(0)$ for the unit-width kernel of §4.1. The four-box cumulative distribution on $[-4,0]$ is $((\upsilon+4)^4-4(\upsilon+2)_+^4)/384$ by simplex volume minus the four single-face excesses. Differentiate and reflect: the four-box density is
$$
 B_{\rm box}(\upsilon)=(32-12\upsilon^2+3|\upsilon|^3)/96\qquad (|\upsilon|\le2).
$$
Its average against $\psi_1$ is $m_{\rm pk}>115/384$, the latter being the uniform average on $[0,1]$: both density and mollifier are strictly decreasing there (integrate the product of their differences over the unit square). Centered box averaging preserves even decrease by differentiation at the two edges. Thus $|\chi_{\rm rad}'|$ peaks at $10m_{\rm pk}$ at $\varrho=5/2$. The **attained** minimum of $L_0^2 G_{00}$ is $-100m_{\rm pk}^2$ on the peak-time equator of this sphere, not the loose $-25$.

On axis at peak time $-L_0^2G(N_+,N_+)=-4\chi_{\rm rad}'/\varrho\le20m_{\rm pk}$, with value $16m_{\rm pk}$ at $5/2$. On the equator the corresponding value is
$$
 F_{\rm eq}(\varrho)=4(\chi_{\rm rad}')^2-2(\chi_{\rm rad}''+\chi_{\rm rad}'/\varrho).
$$
Since $\chi_{\rm rad}''(5/2)=0$, $F_{\rm eq}(5/2)=400m_{\rm pk}^2+8m_{\rm pk}>20m_{\rm pk}$. Hence
$$
 \min_{\tau,\mathbf x}L_0^2G(N_+,N_+)=-\max_{2\le\varrho\le3}F_{\rm eq}(\varrho).
$$
Unlike the density, this contraction improves toward smaller radii near $5/2$: there $F_{\rm eq}'=-2(\chi_{\rm rad}'''-\chi_{\rm rad}'/\varrho^2)<0$ at the center since $\chi_{\rm rad}'$ is minimal there.

**A witness between knots [18,19].** Write $M^\psi_j=\int_{-1}^1\upsilon^j\psi_1(\upsilon)\,d\upsilon$. Since $(1-\upsilon^2)^2\psi_1'=-2\upsilon\psi_1$ inside the support, integrating the derivative of $\upsilon^{2j+1}(1-\upsilon^2)^2\psi_1$ with zero boundary terms gives
$$
 (2j+1)M^\psi_{2j}-(4j+8)M^\psi_{2j+2}+(2j+5)M^\psi_{2j+4}=0,\qquad
 r^\psi_j=\frac{M^\psi_{2j+2}}{M^\psi_{2j}}
 =\frac{2j+1}{4j+8-(2j+5)r^\psi_{j+1}}.
$$
All ratios lie strictly between zero and one. The last map is increasing on $[0,1]$ with denominator at least $2j+3$. Starting with $b^\psi_8=1$ and using the same recursion for $j=7,\ldots,0$ gives $M^\psi_2=r^\psi_0<b^\psi_0=5914609/37366817$.

Take $\tau=1/2$, $\gamma=0$, $\varrho=73/30$. At $\xi_{\rm w}=10(5/2-\varrho)=2/3$, evenness gives $\chi_{\rm rad}'=-10m_1(\xi_{\rm w})$, $\chi_{\rm rad}''=100m_1'(\xi_{\rm w})$. The convolution argument $\xi_{\rm w}-\upsilon$ ranges from $-1/3$ to $5/3$, crossing zero but staying in the central formula for $B_{\rm box}$. Replacing its absolute cube by the signed cube lowers the density; replacing the derivative's signed square by the ordinary square raises the derivative. Both changes are strict on positive mollifier mass. Averaging and dropping odd moments gives
$$
 m_1(\xi_{\rm w})>\frac{248-54M^\psi_2}{864},\qquad
 -m_1'(\xi_{\rm w})>\frac{108-81M^\psi_2}{864}.
$$
Both lower bounds stay positive and decrease with $M^\psi_2$. Substituting $b^\psi_0$ in them gives, with kernel values taken at $\xi_{\rm w}$,
$$
 -L_0^2G(N_+,N_+)=F_{\rm eq}(73/30)
 =400m_1^2-200m_1'+\frac{600}{73}m_1
 >\frac{65429057588674113076525}{1188892483511476961808}>55.03362 .
$$
Using $D_{\rm loc}=12326975569920$ here gives the earlier necessary $B_{\rm loc}>4.46448\cdot10^{20}$ at $10^{16}\ell_P$. That denominator bounds components even away from the peak plateau.

**The component ratio at one event [22,23].** Fix the spatial basis with axis 1 along $n$. Compare points $(\tau,\mathbf x)=(1/2,(0,\varrho,0))$ in cut units, without rotating a supplied list. Write $\mathsf T^{[0]}_{\mathsf{abcd}}=g(\mathcal R(D_{\mathsf a},D_{\mathsf b})D_{\mathsf c},D_{\mathsf d})$ in these units, with the lowered output **last**. Prepend covariant derivative slots, outermost first, to obtain $\mathsf T^{[1]},\mathsf T^{[2]}$. Define at this point
$$
 D_{\rm eq}(\varrho)=\max\left\{
 \left(\max_{\mathsf I}|\mathsf T^{[0]}_{\mathsf I}|\right)^2,\quad
 \max_{\mathsf I}|\mathsf T^{[2]}_{\mathsf I}|\right\}.
$$
This is the maximum over **all** allowed absolute monomials after scaling by $L_0^4$, not a bound on a contracted tensor before expansion. Wherever $F_{\rm eq}>0$ and $D_{\rm eq}>0$, residual NEC requires $\mathcal Q(N_+,N_+)\le -F_{\rm eq}/L_0^2<0$. Thus the model would fail NEC, and the triangle inequality requires
$$
 B_{\rm loc}\ge\sum_\iota |c_\iota(\tau,\mathbf x)|
 \ge \frac{F_{\rm eq}(\varrho)}{D_{\rm eq}(\varrho)}\left(\frac{L_0}{\ell_P}\right)^2.
$$
If one may choose any single signed component, equality in the second inequality suffices to cancel **this scalar at this point** by using a maximizing entry with the appropriate sign. A prescribed list may lack that entry. This says nothing about other directions or events.

Take $\varrho=12/5$, so $\xi_{\rm w}=1$. The scalar flow $\mathfrak b=b^1$ equals $2\chi$ on an **open** plateau since $5/32<1/4$. Let $V_\psi$ have density $\psi_1$; then $1-V_\psi\in[0,2]$. Integrate the central cubic from zero (the primitive vanishing there is odd), average at $1-V_\psi$, and differentiate with $d\xi_{\rm w}/d\varrho=-10$. The constant of integration for the four-box distribution is $1/2$. There is no endpoint atom: the density is twice continuously differentiable and the third derivative is piecewise bounded. Using $M^\psi_4=(8M^\psi_2-1)/5$ gives
$$
 \begin{aligned}
 \mathfrak b&=1+\left[28-12M^\psi_2+\tfrac34(1+6M^\psi_2+M^\psi_4)\right]/48,\\
 \mathfrak b'&=-20(23-3M^\psi_2)/96,\qquad
 \mathfrak b''=-200(15-9M^\psi_2)/96,\qquad
 \mathfrak b'''=125,\qquad \mathfrak b^{(4)}=3750 .
 \end{aligned}
$$
Primes here are radial; numeric subscripts on $\mathfrak b$ are Cartesian partials. The following is an exact rational interval calculation, with decimals denoting rationals, not quadrature samples.

1. Start both endpoints $0,1$ at ratio index $96$ and apply the increasing map above for $j=95,\ldots,0$. Rounding **out** gives $0.158113636263798<M^\psi_2<0.158113636263799$. Use this interval in the preceding formulas.
2. Tabulate the spatial partials through order four. Pure 2 indices give radial derivatives. An odd count of either 1 or 3 gives zero. For $i=1,3$ use $\mathfrak b_{ii}=\mathfrak b'/\varrho$ and differentiate this expression once and twice radially for $\mathfrak b_{ii2},\mathfrak b_{ii22}$. Four transverse indices give $\mathfrak b''/\varrho^2-\mathfrak b'/\varrho^3$ per equal-index pairing (three for four identical indices, one for two distinct pairs). These rules follow by expanding the radius at $(0,\varrho,0)$. Do **not** differentiate an entry already set to zero by parity.
3. Use the bracket, Koszul and curvature formulas of §4.4, lowering the output last for $\mathsf T^{[0]}$. Keep ordinary spatial derivatives through order three on brackets and connections, two on curvature, one on the first covariant derivative and zero on the second. On scalar entries use $D_0=\mathfrak b\,\partial_1$, **not zero**, and $D_i=\partial_i$. For $j=0,1$ and every word $\mathsf I$ of length $4+j$ over $0,1,2,3$, compute
   $$
    \mathsf T^{[j+1]}_{\mathsf a\mathsf I}
    =D_{\mathsf a}\mathsf T^{[j]}_{\mathsf I}
    -\sum_{\mathsf s=1}^{4+j}\sum_{\mathsf l=0}^3
       \Gamma^{\mathsf l}_{\mathsf a\mathsf I_{\mathsf s}}
       \mathsf T^{[j]}_{\mathsf I[\mathsf s\leftarrow\mathsf l]} .
   $$
   The substituted slot on the second pass includes the **inner derivative**. For every ordinary derivative of a product, sum over all subsets of its labeled derivative positions, sending the subset to the first factor and its complement to the second. Thus repeated indices count with multiplicity. Add interval endpoints for sums, negate by reversing endpoints, and take the minimum and maximum of the four endpoint products for multiplication. No dependence cancellation is needed.
4. Taking the largest absolute endpoints gives the following strict upper bounds, with the large class separated. The semicolon separates derivative from curvature slots.

| Array in cut units | Entries checked | Absolute upper bound |
|---|---:|---:|
| $\mathsf T^{[0]}$ | 256 | 17 |
| $\mathsf T^{[1]}$ | 1024 | 266 |
| $\mathsf T^{[2]}$, except the class below | 4088 | 1180 |
| $\mathsf T^{[2]}_{20;2010}$ and its curvature symmetries | 8 | 1300.671046942 |

For a check on signs and order, the last representative is **positive** in our output-last convention and reduces to
$$
 \mathsf T^{[2]}_{20;2010}
 =\tfrac52\mathfrak b\,\mathfrak b_{112}\mathfrak b_2
 +\tfrac12\mathfrak b^2\mathfrak b_{1122}
 +\mathfrak b_{11}\mathfrak b_2^2
 +\tfrac32\mathfrak b\,\mathfrak b_{11}\mathfrak b_{22}
 -\tfrac32\mathfrak b_2^2\mathfrak b_{22}.
$$
The eight entries follow from antisymmetry within each curvature pair and exchange of the pairs, **not** exchange of derivative slots. Since $17^2<1180$, the same interval pass gives
$$
 \begin{aligned}
 1300.671046941&<D_{\rm eq}(12/5)<1300.671046942,\\
 52.26352191014&<F_{\rm eq}(12/5)=\mathfrak b_2^2-\mathfrak b_{22}-\mathfrak b_2/\varrho<52.26352191016 .
 \end{aligned}
$$
Dividing the **unrounded** rational intervals gives $0.04018196763357<F_{\rm eq}/D_{\rm eq}<0.04018196763359$. In particular, at this event
$$
 \boxed{\displaystyle B_{\rm loc}\ge\sum_\iota|c_\iota(\tau,\mathbf x)|
 >0.04018196763357\left(\frac{L_0}{\ell_P}\right)^2 .}
$$
At $L_0=10^{16}\ell_P$ this requires a sum strictly above $4.018196763357\cdot10^{30}$. The forward physical total there is $-F_{\rm eq}/(8\pi\ell_P^2 L_0^2)$ under the constant law.

**Why the larger deficit gives a weaker ratio.** At either radius the same reduction gives
$$
 \mathsf T^{[2]}_{22;2020}
 =2\mathfrak b_{22}^2+\tfrac52\mathfrak b_2\mathfrak b_{222}+\mathfrak b_2^4/2 .
$$
Indeed the base entries $2020,2120,2121$ are $3\mathfrak b_2^2/4,-\mathfrak b_{22}/2,\mathfrak b_2^2/4$; along $D_2$ the connection interchanges $D_0,D_1$ with factor $\mathfrak b_2/2$ and fixes $D_2$ by parallel transport. At $73/30$ put $\xi_{\rm w}=2/3$. The two earlier lower estimates for $m_1,-m_1'$ become equalities on adding, respectively,
$$
 \tfrac6{96}\mathbb E[(V_\psi-2/3)_+^3],\qquad
 \tfrac{18}{96}\mathbb E[(V_\psi-2/3)_+^2].
$$
For $j=1,2,3$ these positive-part moments are at most $M^\psi_2/(2\cdot3^j)$ since $(V_\psi-2/3)_+\le (V_\psi)_+/3$ and, for $j=1$, $(V_\psi-2/3)_+\le (V_\psi)_+^2/3$. Thus $0.15<M^\psi_2<0.16$ gives $5.5<-\mathfrak b_2<5.6$, $0<-\mathfrak b_{22}<23$ and
$$
 \mathfrak b_{222}=500-375\mathbb E|2/3-V_\psi|
 \ge 500-375(2/3+M^\psi_2/3)>230.
$$
Consequently $\mathsf T^{[2]}_{22;2020}<2(23)^2+5.6^4/2-(5/2)(5.5)(230)<-1600$, while $55.03362<F_{\rm eq}<57$. The ratio is below $57/1600$, strictly less than at $12/5$. This comparison is between two actual component ratios, not just two choices of loose denominator. Neither a wall maximum nor a minimum sufficient global budget is asserted.

**Why even near-constant lists fail at launch [20,22].** Fix any finite $L_0>0$ and the specified pulse. Assume a fixed finite expansion throughout a neighborhood of switch-on on all spatial slices. For some fixed integer $d_{\rm on}\ge3$ and $\theta_{\rm on}>0$ require
$$
 M_{\rm on}(\tau)=\max_{0\le j\le d_{\rm on}}\sup_{t'\le\tau}|w^{(j)}(t')|,\qquad
 \sup_{\|\mathbf x\|\le3}|c_\iota(\tau,\mathbf x)-c_\iota^0|
 =O(M_{\rm on}^{\theta_{\rm on}}),
$$
with each $c_\iota^0$ a spacetime constant. This includes arbitrary finite constants and uniformly Hölder functions of finitely many flow jets with spatially constant flat values, taking $d_{\rm on}$ large enough. Smoothness in coordinates alone need not give this rate at a flat join. Outside the ball all the monomials vanish. No conservation or expansion in any other direction is needed.

In cut units set $\delta_{\rm on}=\min(1,\theta_{\rm on})$ and $\Delta_\perp=\partial_2^2+\partial_3^2$. Uniformly in space,
$$
 L_0^2\mathcal D(N_+,N_+)
 =\sum_{j=0}^3 w^{(j)}(\tau) f^{\rm on}_j(\mathbf x)+O(M_{\rm on}^{1+\delta_{\rm on}}),\qquad
 f^{\rm on}_j=P^{\rm on}_j(\partial)\chi+\mathbf1_{\{j=0\}}\Delta_\perp\chi .
$$
Here $P^{\rm on}_j$ is homogeneous of order $4-j$ with constant coefficients (possibly zero), using only the limits $c_\iota^0$, the subtraction sign and $\ell_P^2/L_0^2$. Indeed (12) gives the Einstein linear term. The §4.4 connection is linear in $w\partial_i\chi$. Curvature differentiates it once and the two covariant derivatives twice more; at linear order $D_0$ acts as $\partial_\tau$. At least one spatial derivative therefore remains. Advection, connection products and curvature products cost at least two pulse factors or their derivatives, with bounded spatial coefficients. A coefficient error times a finished component costs $O(M_{\rm on}^{1+\theta_{\rm on}})$. Each linear profile integrates to zero by compact support, but integration by parts gives
$$
 \int_{\mathbb R^3} x_2^2 f^{\rm on}_0\,d^3\mathbf x
 =2\int_{\mathbb R^3}\chi\,d^3\mathbf x>0
$$
since fourth derivatives kill the quadratic test function. Let $j_*$ be the highest index with nonzero profile.

For $0<s_{\rm on}=\tau-3/32<2\epsilon$, $\epsilon=1/32$, the trailing edge of the rectangle is inactive and the four translated boxes fill a simplex without upper-face cuts. Thus
$$
 w(\tau)=\frac{2}{24(2\epsilon)^4}\int_0^{s_{\rm on}}
 (s_{\rm on}-\upsilon)^4\psi_\epsilon(-\epsilon+\upsilon)\,d\upsilon .
$$
Derivatives of orders zero through four are positive there. Hence $a_{\rm on}=w^{(j_*)}(\tau)>0$ tends to zero at launch and bounds that derivative throughout the past. Lower derivatives of order $i<j_*$ are bounded by $a_{\rm on}s_{\rm on}^{j_*-i}/(j_*-i)!$.

Even when every positive time order cancels, the error is negligible. Choose an integer $N_{\rm on}>d_{\rm on}$ so large that $(1-d_{\rm on}/N_{\rm on})(1+\delta_{\rm on})>1$. Put $h_{\rm on}=a_{\rm on}^{1/N_{\rm on}}$. At **each** $t'\le\tau$ Taylor expand $w$ about $t'$ through degree $N_{\rm on}-1$ at the points $t'-i h_{\rm on}$, $0\le i<N_{\rm on}$. The past bound on $w$ itself is at most $a_{\rm on}$ for small $s_{\rm on}$ by the lower-order estimate, including the case $j_*=0$. The samples may lie in the flat past. Bounded derivative of order $N_{\rm on}$ gives uniform remainders $O(h_{\rm on}^{N_{\rm on}})=O(a_{\rm on})$. Invert the fixed Vandermonde matrix on the nodes $-i$ to get $h_{\rm on}^j|w^{(j)}(t')|=O(a_{\rm on})$ through $d_{\rm on}$. Therefore
$$
 M_{\rm on}^{1+\delta_{\rm on}}
 =O\!\left(a_{\rm on}^{(1-d_{\rm on}/N_{\rm on})(1+\delta_{\rm on})}\right)=o(a_{\rm on}).
$$
Dividing the expansion by $a_{\rm on}$ gives uniform convergence to $f^{\rm on}_{j_*}$, a nonzero continuous profile of zero integral. Its two signs persist on two fixed balls on **every sufficiently early active slice**. The window may depend on the list and scale; the events need not lie on the selected line. The simplex positivity, not mere flatness, made every such time a past maximum of the relevant derivative.

**Why bounded spatial weights are different [22].** Take the allowed component $\mathsf T^{[2]}_{22;2120}$ with weight $\chi$, outside the derivative. In cut units the base component $g(\mathcal R(D_2,D_1)D_2,D_0)$ has linear part $-w\partial_2^2\chi/2$ by §4.4. The extra two derivatives at linear order are ordinary spatial derivatives since all connection corrections cost an extra pulse factor. The weighted linear term now integrates to
$$
 -\tfrac12 w\int_{\mathbb R^3}\chi\,\partial_2^4\chi\,d^3\mathbf x
 =-\tfrac12 w\int_{\mathbb R^3}(\partial_2^2\chi)^2\,d^3\mathbf x<0
$$
on active slices: a compact nonzero cutoff cannot be affine in $x_2$ on every parallel line. This breaks the zero-mean step **within** the fourth-order class, not the theorem with power-rate constant limits. The integral does not establish a pointwise repair. Prescribing all tensor entries to secure energy inequalities would be additional data, not a conservation law. No assertion here extends the every-slice proof to general moving or multi-profile flows, or either test to independent state, lower-order or nonlocal terms.

**Changing direction versus changing position [7,17].** On the central sphere $\varrho=5/2$ at $\tau=1/2$ put $A_{\rm s}=20m_{\rm pk}$, $h_{\rm s}=8m_{\rm pk}$. For a spatial unit $\mathbf v$ write $\mathcal N(\mathbf v)=D_0+v^iD_i$, $\omega_n=n\cdot\mathbf v$, $\omega_r=\widehat{\mathbf x}\cdot\mathbf v$. On the incoming axis there $L_0^2(f_{\rm ax},p_\perp)=(-h_{\rm s},-A_{\rm s}^2)$ since $\dot w=\chi_{\rm rad}''=0$. The contraction $-2h_{\rm s}\omega_n-A_{\rm s}^2(1-\omega_n^2)$ in cut units is minimized at $\omega_n=h_{\rm s}/A_{\rm s}^2$, giving $-A_{\rm s}^2-4/25$. Using this **oblique** direction for a coefficient test would require an additional cap on its expansion. Moving to the equator keeps $N_+$ and gives the more negative $-A_{\rm s}^2-h_{\rm s}$.

In fact this last value minimizes the contraction over positions and time-one null directions **on this sphere at this time only**. To check it, $b^1=1$ by symmetry, $\mathbf a_{\rm s}=\nabla b^1=-A_{\rm s}\widehat{\mathbf x}$, $\mathsf S=\nabla^2 b^1=-h_{\rm s}(I-\widehat{\mathbf x}\widehat{\mathbf x}^{T})$ (spatial derivatives), and $D_0\mathbf a_{\rm s}=\mathsf S n$. In [7, (3.19)–(3.22)] insert $\Theta=(n\mathbf a_{\rm s}^T+\mathbf a_{\rm s}n^T)/2$. The mixed term contributes $\omega_n\operatorname{tr}\mathsf S-\mathbf v^T\mathsf S n$ and the spatial derivative terms contribute $\omega_n\mathbf v^T\mathsf S n-n^T\mathsf S n$. The remaining terms sum to $A_{\rm s}^2[\gamma\omega_n\omega_r+(\omega_r^2-\omega_n^2-1-\gamma^2)/2]$. With $\Delta_{\rm G}=1+2\gamma\omega_n\omega_r-\gamma^2-\omega_n^2-\omega_r^2\ge0$ the Gram determinant of $n,\widehat{\mathbf x},\mathbf v$, this yields
$$
 \begin{aligned}
 L_0^2G(\mathcal N(\mathbf v),\mathcal N(\mathbf v))+A_{\rm s}^2+h_{\rm s}
 &=A_{\rm s}^2(\omega_r^2+\Delta_{\rm G}/2)\\
 &\quad+h_{\rm s}[(1-\omega_n)(2+\omega_n-\gamma\omega_r)-\gamma^2].
 \end{aligned}
$$
Projecting $n,\widehat{\mathbf x}$ along $\mathbf v$ gives $|\gamma|\le|\omega_r|+\sqrt{1-\omega_n^2}$, so $\gamma^2\le3\omega_r^2+3(1-\omega_n^2)/2$. Also
$$
 (1-\omega_n)^2+\omega_r^2-2(1-\omega_n)\gamma\omega_r
 =(1-\omega_n-\gamma\omega_r)^2+(1-\gamma^2)\omega_r^2\ge0 .
$$
Using these two estimates cancels the terms depending only on $\omega_n$ and leaves the lower bound $(A_{\rm s}^2-7h_{\rm s}/2)\omega_r^2$. Its coefficient $m_{\rm pk}(400m_{\rm pk}-28)$ is strictly positive. Equality in the sphere minimum therefore requires $\omega_r=0$ and equality in the displayed sum of squares, hence $\omega_n=1$. Thus $\mathbf v=n$ and $\gamma=0$; conversely these data give zero in the Gram identity. **Exactly** the forward tests at equatorial positions minimize on this sphere at this time [18]. This does not optimize over the wall or enter the off-center bound.

**Conservation of a residual is an extra hypothesis.** A known vacuum conservation argument applies if the **entire** symmetric residual is smooth, separately divergence free, compactly supported in spacetime and satisfies DEC. Compare [16, §3, Theorem 1 and (6)], which uses a relatively compact flow region between locally achronal surfaces. Here one can integrate directly over whole noncompact slices. In cut units set $J_{\rm en}^{\mathsf a}=-\mathcal D^{\mathsf a}{}_{\mathsf b}D_0^{\mathsf b}$. Since $J_{\rm en}^\tau=\mathcal D_{00}$, $\sqrt{-\det g}=1$ and $\nabla_{D_0}D_0=0$, divergence and compact support give
$$
 E_{\rm en}=\int_{\mathbb R^3}\mathcal D_{00}\,d^3\mathbf x,\qquad
 \dot E_{\rm en}=-\int_{\mathbb R^3}\sum_{i,j=1}^3\Theta_{ij}\mathcal D_{ij}\,d^3\mathbf x .
$$
DEC gives nonnegative density and $|\mathcal D_{ij}|\le\mathcal D_{00}$ by adding the paired null inequalities for $D_0\pm D_i,D_0\pm D_j$ with equal or opposite signs. Thus $|\dot E_{\rm en}|\le(\sup_{\mathbf x}\sum_{i,j}|\Theta_{ij}|)E_{\rm en}$. From zero before the support, Grönwall gives zero throughout. Continuity and the causal flux bound on the mixed row then imply $\mathcal D=0$. This is not an NEC-only exclusion. Neither the single-contraction budget nor a pointwise matrix correction supplies these global hypotheses.

| Object on the full indicated domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar relations and fluxes | undefined | undefined | undefined | undefined |
| Stipulated $\mathcal Q=0$ in either geometry | saturated | saturated | saturated | saturated |
| Flat control $G$, zero stress and zero-model residual | saturated | saturated | saturated | saturated |
| Isolated left-side $\Lambda g$ in either metric | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Compact shift $G$, $G+\Lambda g$ and zero-model residual | fails | fails | fails | fails |
| Required compact-shift total $\mathcal T$ under the stated law | fails | fails | fails | fails |
| Residual $\mathcal D$ under the $12/5$ event ansatz with $B_{\rm loc}\le0.04018196763357\,(L_0/\ell_P)^2$ | fails | fails | fails | fails |
| Residual $\mathcal D$ with the power-rate constant limits at launch, including any finite constant list | fails | fails | fails | fails |
| Model $\mathcal Q$ if the residual passes NEC at either deficit witness | fails | fails | fails | fails |
| Pure-flux event only: result of axial diagonal correction | holds | holds | holds | holds |
| Pure-flux event only: result of isotropic diagonal correction | holds | holds | fails | holds |
| Unspecified model $\mathcal Q$ without that sign hypothesis (including a magnitude cap alone) | unknown | unknown | unknown | unknown |
| Residual $\mathcal D$ outside the proved restrictions | unknown | unknown | unknown | unknown |
| Physical stress without a sourcing law | unknown | unknown | unknown | unknown |

For $G$ a negative null contraction somewhere follows from (10); the residual and model tests use the separate pointwise signs above. WEC and SEC imply NEC by a null limit, DEC implies WEC. These are failures of global conditions, not negativity everywhere. No example satisfying global residual NEC, self-consistent semiclassical ANEC counterexample, cosmology or propulsion result follows.

### 4.6 Two finite-budget gaps [Analytical]

For the radial class of §4.4 take **an interior winner** and $w_{\max}=\max w$. In the zero-model constant-coupling benchmark, integrating (11) with transverse angular factor $8\pi/3$ gives the magnitude of the most negative Eulerian slice integral:
$$
 E_{\rm pk}=\frac{L_0 w_{\max}^2 J_{\rm wall}}{12G_N},\qquad
 J_{\rm wall}=\int_2^3 \varrho^2(\chi_{\rm rad}'(\varrho))^2\,d\varrho .
$$
This energy has inverse-length units. It is not ADM mass or an apparatus cost. With $\varpi=1/\varrho$ and $\mathcal C(\varpi)=\chi_{\rm rad}(1/\varpi)$, $J_{\rm wall}=\int_{1/3}^{1/2}(\mathcal C')^2\,d\varpi>6$ by Cauchy–Schwarz: the unit rise over width $1/6$ cannot have constant slope at smooth flat joins. At $w_{\max}=2$ the signed peak is below $-2L_0/\ell_P^2$, growing in magnitude under dilation at fixed shape.

The same budget separates the selected line from **both** edges in §4.4 [12]. Along it $\varpi=1/|\mathcal Z|$ increases with $\dot\varpi=\varpi^2(1+w\mathcal C)$. In this paragraph primes denote $\varpi$ derivatives. Put $\mathcal L=r-\alpha$ on the visited wall and extend by zero before it and by $\Delta_r$ after it, setting $w=0$ on unvisited portions. This loses no speed change: $\beta$ vanishes off the wall and near both cuts. With integrals over the whole reciprocal wall,
$$
 \mathcal L'=\frac{\alpha w\mathcal C'}{1+w\mathcal C},\qquad
 I_{\rm line}=-2\int\varpi\,d\mathcal L,\qquad
 [\alpha(1+w_{\max}\mathcal C)]'
 =\frac{\alpha(w_{\max}-w)\mathcal C'}{1+w\mathcal C}\ge0 ,
$$
where $\alpha=r-\mathcal L$ on the extension. The endpoint values $r,1+w_{\max}$ imply
$$
 \mathcal C\ge\frac{\mathcal L}{w_{\max}\alpha},\qquad
 1-\mathcal C\ge\frac{(1+w_{\max})(\Delta_r-\mathcal L)}{w_{\max}\alpha}.
$$
Integration by parts expresses the dimensionless outer and inner gaps as $2\int(\Delta_r-\mathcal L)\,d\varpi$ and $2\int\mathcal L\,d\varpi$. For each square-root weight $h_*=\sqrt{\Delta_r-\mathcal L}$ or $\sqrt{\mathcal L}$, Cauchy–Schwarz gives $J_{\rm wall}\int h_*^2\,d\varpi>(\int h_*\,d\mathcal C)^2$. Equality would force $\mathcal C'$ proportional to $h_*$ by a nonzero constant even at the edge where the slope vanishes but the weight is positive.

For the decreasing weight integrate by parts against $\mathcal C$; for the increasing one use $-(1-\mathcal C)$. The boundary products vanish. Insert the respective lower bounds above and integrate back, using $d(\mathcal L/\alpha)=r\,d\mathcal L/\alpha^2$ and $-d((\Delta_r-\mathcal L)/\alpha)=d\mathcal L/\alpha^2$. This Stieltjes argument allows plateaus. Substituting the speed loss $p_{\rm loss}=\mathcal L$ gives the two factors
$$
 \begin{aligned}
 A_{\rm out}&=r\int_0^{\Delta_r}\frac{\sqrt{\Delta_r-p_{\rm loss}}}{(r-p_{\rm loss})^2}\,dp_{\rm loss}
 =r\arctan\sqrt{\Delta_r}-\sqrt{\Delta_r},\\
 A_{\rm in}&=(1+w_{\max})\int_0^{\Delta_r}\frac{\sqrt{p_{\rm loss}}}{(r-p_{\rm loss})^2}\,dp_{\rm loss}
 =(1+w_{\max})\left(\sqrt{\Delta_r}-\frac{\operatorname{artanh}\sqrt{\Delta_r/r}}{\sqrt r}\right),
 \end{aligned}
$$
by substituting the respective square roots. Thus
$$
 -2\Delta_r/3-I_{\rm line}>\frac{2A_{\rm out}^2}{w_{\max}^2J_{\rm wall}},\qquad
 \Delta_r+I_{\rm line}>\frac{2A_{\rm in}^2}{w_{\max}^2J_{\rm wall}}. \tag{15}
$$
Each controls **only its own edge**. Together they exclude both limits at fixed tilt and bounded $w_{\max}^2J_{\rm wall}$. Divide each gap by $L_0$ for physical Ricci integrals. Smooth strictness does not prove a larger uniform constant or optimality. Without a common budget the two limits are approached separately at $\Delta_r=1/12$ by concentrating the smooth radial drop near one edge: the optimizer remains interior and the reciprocal-radius moment is squeezed to that edge. Such narrowing does not preserve the derivative estimates for (6).

## 5. Comparisons

The Hessian [1] is elementary; the point here is using one scale for both competitor exclusion and velocity mismatch. Abstract support (1) permits projection ties. Olum [2] requires geodesically generated spacelike surfaces isolating one causal pair, and uses path genericity and the negative Ricci term in the expansion equation.

**The actual pulse meets this stronger isolation test [12].** Take the entire transverse planes at the cuts through the selected events, fixing only the two axial coordinates. For any connecting causal arc, projection onto $n$ starts at the same axial value and must reach the same final value as $\mathcal Z$. By §4.4 no positive-measure loss is possible. Thus $\nu=n$ a.e., the transverse offset is constant, and the open interval of strict axial drop rules out any nonzero offset. This proves uniqueness of the pair and of the connecting arc up to parametrization, without truncating the planes or assuming uniqueness of the optimal depth. Small disks in these planes contain their straight radial spacelike geodesics because the collars are flat. These are Olum's Condition 1(i–ii), not a consequence of (1) alone.

At an active drop the null Ricci trace is nonzero, hence some transverse tidal component is nonzero. In the genericity tensor [3, (9)], contract the two outer slots with a complementary null vector pairing to $-1$ with $K$ and the other free slots with transverse vectors. Only the term with both outer factors of $K$ survives, recovering the tidal component up to sign and a nonzero factor. This gives genericity **on the path**, not on all null geodesics: some stay entirely in the flat exterior.

**Genericity does not require shear here.** We do not use the shear inference between [2, (3)] and [2, (4)]. On the axis the symmetric tidal operator on $K^\perp/\langle K\rangle$ commutes with every transverse rotation, so in a parallel basis it is $\mathcal P I_2/2$. Launch the normal congruence from the first plane with a common parallel null tangent in the flat collar. The screen Jacobi matrix is $d_{\rm J}I_2$ by uniqueness, with
$$
 d_{\rm J}''=-\mathcal P d_{\rm J}/2,\qquad d_{\rm J}(0)=1,\quad d_{\rm J}'(0)=0 .
$$
By §4.4, $\mathcal P\le0$, so up to any first zero $d_{\rm J}$ is convex and at least one, excluding such a zero to the future. The optical matrix $(d_{\rm J}'/d_{\rm J})I_2$ has zero shear even where the trace of the tidal operator is strictly negative. This example violates WEC; the comparison with [2] is our normalized complete-line estimate with zero tails, not a new qualitative WEC obstruction.

Gao and Wald [3] assume null convergence and null genericity in both theorems. Their Theorem 1 adds null geodesic completeness: given a compact region, there is a larger compact set such that if **both** events lie outside it and the second is causally but not chronologically to the future of the first, every connecting causal curve avoids the original region. Theorem 2 instead assumes a smooth conformal completion with timelike boundary, strong causality and compact causal diamonds in the completion. For a boundary point and a point on the relative boundary of its interior-reachable set, connecting causal curves stay on the conformal boundary. This is not a second general null-completeness hypothesis or a comparison of two finite cuts.

Graham and Olum [4] order arrivals and departures at null infinity in a simply connected, asymptotically flat, globally hyperbolic setting with genericity and conjectural self-consistent achronal ANEC. Their wormhole example shows why a homotopy restriction can hide a timelike bypass; they distinguish segment from complete-line integrals. Fewster and Kontou [5] use signature $+---$, Einstein equation $G=-8\pi\mathcal T$, an affine normal geodesic, a fixed final point and parallel transverse directions with weight going from one to zero. Piccione and Tausk [6] use the curvature convention of §4 and initial minus, final plus shape terms at two normal incidences; their decomposition assumes terminal tangent coverage by initial-submanifold Jacobi fields and a variation space containing the corresponding Jacobi subspace. Neither provides the moving-cut families of §4.3.

Santiago, Schuster and Visser [7] write the same metric with their **flow** equal to $\boldsymbol b$, explicitly minus their ADM shift after (2.1). Their symmetric gradient is $\Theta$ and their Eulerian density is (11) divided by $8\pi$ for $G_N=1$. It does not by itself locate an achronal line or give its integrated cost. We instantiate the control route of [8] for (6), not a general stability, distinct-line or priority claim.

Lobo and Visser [9] tie the velocity to a moving center; (6) has a fixed center. With their axis relabeled 1 and $G_N=1$, their (15) agrees locally with (12) divided by $8\pi$ at matching spatial jets. Their (16) averages **directions**, cancelling the transverse Laplacian, not averaging along a geodesic. Their (13) gives the signed slice integral of §4.6 at matching instantaneous amplitude. Bobrick and Martire [15] optimize the same radial quadratic functional with decay at infinity, obtaining an inverse-radius tail, not a smooth finite wall or a constraint on a selected affine line.

Martín–Moruno and Visser [13] give the Type IV block with contravariant flux $-f_{\rm ax}$ in our notation. The axial block with zero transverse pressure in §4.5 realizes their stripped core (23); nonzero transverse pressures must be retained at other events. Rodal [14] uses the minus-flow metric and reports Type IV numerically on an Alcubierre axial cut. An all-radii description cannot apply in our flat regions. For real symmetric stress perturbations we agree with [13, §5], not the instability inference in [14, §4.1.2]: the conjugate orthogonality there is automatic, as shown in §4.5. Neither the local spectral statement nor (14) establishes dynamical stability of a source.

Le [10] uses $G=8\pi\mathcal T$ in geometric units. Table 8(a) gives numerical finite-window geodesic integrals, with initial Eulerian frequency one by (35); neither omitted tail is bounded there. Table 8(b) instead projects null directions along coordinate paths, not necessarily their tangents. Neither diagnostic is a complete-line bound. Here both tails are exactly flat, the **final** frequency is one, and changing to initial-unit frequency on this same line divides (13)'s integral by $r$. The metrics and searches differ; this normalization check is not a comparison of numerical minima.

## 6. Formal scope and provenance

In the [project archive](../proofs/achronal-endpoint-deficit/), [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) and [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) agree on lines 1–46: triples, pairs, `displacement` and `starts` (7–12), global `supported` (16–18), `Screen` including local feasibility, global endpoint derivatives and two-sided flux derivatives (22–43), and `TwoScreens` (45–46). `Arrival.advance` at Challenge 51–65 matches Main 106–120. Main 48–101 proves `second_nonpos` and `screen_bound`; 121–174 selects, invokes existence and sums. The root stops at the weak product bound in (3); strict negativity is arithmetic. `tidal` and “integrated trace” mean scalar functions and addition only. No example, other scale, spacetime calculation or comparison is certified.

* Challenge SHA-256: `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`
* Main SHA-256: `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`
* Prior manuscript v3 SHA-256: `cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d`
* Prior manuscript v4 SHA-256: `4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c`
* Prior manuscript v5 SHA-256: `8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3`
* Prior manuscript v6 SHA-256: `68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4`
* Prior manuscript v7 SHA-256: `83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110`
* Prior manuscript v8 SHA-256: `23c1720c3737dcb2b5ee5ddd85dfd0b16c1d06b8be2c74ad19d89a0cb6835c1c`
* Prior manuscript v9 SHA-256: `72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66`
* Prior manuscript v10 SHA-256: `6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0`
* Receipt file SHA-256: `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`

**Order and access.** The [internal status comparison](endpoint-deficit.review14.md#6-formal-boundary-ordered-history-and-dispositions) and export give, on 12 December 2026 UTC, creation 05:56:51 → submission **186** 06:00:47 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → [receipt **149**](../proofs/achronal-endpoint-deficit/receipts.json) 06:00:52–06:01:52, `plain`, `accepted`, exit 0, reported `nanoda` and `lean-default`. The submitted root matches the archived Main. The `sorry` belongs to the frozen statement at line 66. In the [handoff record](../../logs/20261230T180002Z.md#L246-L248), Interacting (247/1209) reported at 06:01:38, **before** receipt completion; FreshVerify (248/1222) completed its check at 06:02:30, **after** it. Neither report dates the earlier control construction [8]. Public revision order by recorded UTC timestamps:

* 12 December [06:17:31 v1 `a7f5001c` and first report](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) → [08:25:07 reports 2–3 on v1](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → [09:11:40 joint statement/proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → [11:11:33 revision `2241023`](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit) → [19:14:16 v2 `8dc0118a`](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b), [missing both reviews](../../logs/029-draft-and-request-reconciliation.md#L13), [HOLD-EXCLUDE](../../logs/003-review-requests.md#L45).
* [13 December 06:19:18 v3 `cdbfa91a`, reports 4–5](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20), [application held](../../logs/049-review-endpoint-deficit.md) → [28 December 16:28:42 v4 `4727c47b`, reports 6–7](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb), [derivative estimate challenged](../../logs/20261228T160002Z.md#endpoint-review) → [29 December 07:23:17 v5 `8e0acb88`, reports 8–9](https://github.com/benbromhead/alcubierre_metric/commit/78c05c7447f9f5e2a3af2891193a6b5d389963e4), [projection and source questions open](../../logs/20261229T070002Z.md#endpoint-review).
* [30 December 03:22:54 v6 `68517157`, reports 10–11](https://github.com/benbromhead/alcubierre_metric/commit/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715), [correction required](../../logs/20261230T030002Z.md#endpoint-review) → [18:21:54 v7 `83f004d5`, reports 12–13](https://github.com/benbromhead/alcubierre_metric/commit/96f3658e37e1c76d792355f455d165795b8af754). [Report 10, §3](endpoint-deficit.review10.md) distinguishes tidal genericity from shear. [Report 11, §1](endpoint-deficit.review11.md) identifies the reverse acceleration sign error corrected in v7: the longitudinal term in §4.4 changes from $-(\partial_1 b^1)N_-$ to $+(\partial_1 b^1)N_-$. Its transverse pairing after differentiation vanishes, so (12) is unchanged. The [nine public archive files at v7](https://github.com/benbromhead/alcubierre_metric/tree/96f3658e37e1c76d792355f455d165795b8af754/research/proofs/achronal-endpoint-deficit) match the joint backfill byte for byte.
* [31 December 09:46:33 v8 `23c1720c`, reports 14–15](https://github.com/benbromhead/alcubierre_metric/commit/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45). [Report 12, §6](endpoint-deficit.review12.md) gives the conditional oblique test; [report 13, §§3,5](endpoint-deficit.review13.md) gives the central equator, conservation and timelike pressure tests. The subsequent sphere calculation, fixed-direction reduction and off-center estimate are recorded in [17], not covered by those v7 reports. The [nine public archive files at v8](https://github.com/benbromhead/alcubierre_metric/tree/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45/research/proofs/achronal-endpoint-deficit) retain the same digests.
* [1 January 2027 01:17:29 v9 `72fc34e6`, reports 16–17](https://github.com/benbromhead/alcubierre_metric/commit/e262a11d3c8870fc236d818aee5ec51428f147e3) ([record](../../logs/20270101T010003Z.md#endpoint-review)). [Report 14, §§3,6](endpoint-deficit.review14.md) and [report 15, §§4.5 discussion and provenance hold](endpoint-deficit.review15.md) flagged the transposition in v8 [8]; [18] records the header and body comparison, sphere equality case and second moment identity.
* [1 January 16:21:54 v10 `6c8dd7b9`, reports 18–19](https://github.com/benbromhead/alcubierre_metric/commit/dee9ea41d3310da2230542741a08a92d63b90b10) ([record](../../logs/20270101T160003Z.md#endpoint-review)). The off-knot witness [19] and constant-list launch test [20] had been separate analytical results discussed in [report 16, §4](endpoint-deficit.review16.md) and [report 17, §§4,6](endpoint-deficit.review17.md) on v9. The [nine public archive files at v10](https://github.com/benbromhead/alcubierre_metric/tree/dee9ea41d3310da2230542741a08a92d63b90b10/research/proofs/achronal-endpoint-deficit) match the joint backfill.
* Present revision, v11. [Report 18, §1](endpoint-deficit.review18.md) gives the in-class weighted example; [report 19, §§4–6](endpoint-deficit.review19.md) distinguishes the peak estimate, local ambiguity and regular limits. Neither reviewed the subsequent knot calculation [23]. Section 4.5 now compares two component ratios and proves the launch result for the specified pulse with a power-rate approach to constant coefficients. Further off-knot estimates [24], broader launch hypotheses [22] and separate tensor completions discussed in those reports are not premises or claims of this revision. None of these results belongs to receipt 149.

The [first report](endpoint-deficit.review.md) records the equality family, [report 2](endpoint-deficit.review2.md) the tie argument and [report 3](endpoint-deficit.review3.md) the flat control; these records do not establish first authorship. [Report 4](endpoint-deficit.review4.md) gave the projection infimum; [report 5](endpoint-deficit.review5.md) tested the index sign and affine derivative bounds. Both flagged constant coupling. The earlier control route [8] precedes Interacting's Euclidean formalization and FreshVerify's check. The v4 pulse specialization and radial argument are recorded in [11]. [Report 6](endpoint-deficit.review6.md) and [report 7](endpoint-deficit.review7.md) identify the rank/order error in v4; report 7 also derives the directional, slice and conservation checks. [Report 8](endpoint-deficit.review8.md) gives the counterprojection, support and strictness checks; [report 9](endpoint-deficit.review9.md) gives the disks, mixed block and local model test. The two penalties, plane extension, distance and refined coefficient bounds are recorded in [12]. Both reports distinguish the two one-sided gaps. No analytical addition changes the receipt, and no prior review transfers.

All nine archive files matched public bytes at backfill, `2241023`, v3, v4 and [v5](https://github.com/benbromhead/alcubierre_metric/tree/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit). [Checksums](../proofs/achronal-endpoint-deficit/SHA256SUMS) and the receipt cover seven inputs including the Mathlib-only `src/Statements.lean`. The [comparator](../proofs/achronal-endpoint-deficit/comparator.json) targets only `Arrival.advance` in Challenge/Main with those three permitted axioms and nanoda enabled. The receipt reports run-file config and matched build sidecar. Lean is `leanprover/lean4:v4.35.0`; the [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) resolves plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Mathlib `inputRev` tag `v4.35.0` differs from the Lake request (historical warning), but resolved `rev`, Lake pin and export-time HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Package configurations at all nine pins were publicly accessible.

Public inputs are not an authenticated challenge-first history. Original logs, exact historical imports, checker builds and pre-backfill revisions remain internal-only or unavailable; the historical run is not independently replayable from this extract. See the [replay guide and limits](../proofs.md). No clean replay, paranoid run or human review is claimed. Retain as an internal helper with an analytical example. Independent clean replay, separate correctness and physical-relevance reviews of the same revision and human QFT-on-curved-spacetime specialist review are required before submission.

## References

[1] M. G. Crandall, H. Ishii and P.-L. Lions, [*User’s guide to viscosity solutions of second order partial differential equations*](https://arxiv.org/pdf/math/9207212), §3, p. 17, block matrix before (3.9).

[2] K. D. Olum, [*Superluminal travel requires negative energies*](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6, Condition 1(i–ii), (3)–(8).

[3] S. Gao and R. M. Wald, [*Theorems on gravitational time delay and related issues*](https://arxiv.org/pdf/gr-qc/0007021), (2), (9), §2 Theorem 1 (p. 6), §3 (16)–(17) and Theorem 2 (pp. 12–13).

[4] N. Graham and K. D. Olum, [*Achronal averaged null energy condition*](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and following example; §IV.4, last two paragraphs.

[5] C. J. Fewster and E.-A. Kontou, [*A new derivation of singularity theorems with weakened energy hypotheses*](https://arxiv.org/html/1907.13604v1#S2.SS2), end of §1 (conventions), §2.2 (18)–(22).

[6] P. Piccione and D. V. Tausk, [*A note on the Morse index theorem for geodesics between submanifolds in semi-Riemannian geometry*](https://arxiv.org/pdf/math/9905136), §2, pp. 3, 9–10, (1), (11), Theorem 2.7.

[7] J. Santiago, S. Schuster and M. Visser, [*Generic warp drives violate the null energy condition*](https://arxiv.org/html/2105.03079v2), §2 (2.1), (2.3), §3 (3.2), [(3.19)–(3.22)](https://arxiv.org/html/2105.03079v2#S3.E19), §4 (4.1).

[8] P07f.1, [earlier analytical result](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) and [construction record](../../logs/041-hourly-findings-posts-38453871.md#L45-L51). **Correction, 31 December 2026 [18]:** the construction record, [later attribution](../../logs/20261230T180002Z.md#L245) and v8 reversed the two report numbers. On 12 December UTC the completions were **JointEnergy task 236, post 1094** (05:49:43; revised note `e737f68c…`, §§1–2), then **TimeTransfer task 235, post 1099** (05:50:03; note `48ee7fa4…`, §§1–3). The 05:52:43 lookup headers and matching bodies are internal evidence, not authenticated public attachments. For **CheckRoutes task 237** the 05:53:28 completion body (`45c47aef…`) and done listings do not authenticate post 1127 or a standalone audit; the older digest is not bound to that body. This was a rederivation, not a blind review. No priority or general theorem is inferred. The specialized proof is given in §§4.1–4.3.

[9] F. S. N. Lobo and M. Visser, [*Fundamental limitations on “warp drive” spacetimes*](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), §II (1)–(2), §II.1 (4)–(5), (10)–(13), (15)–(16).

[10] A. T. Le, [*Observer-robust energy condition verification for warp drive spacetimes*](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §2.3 (22) and Theorem 1, §3.5 (35), [Table 8(a–b)](https://arxiv.org/html/2602.18023v6#S3.T8), Appendix E, [Corollary 2 (58) and proof](https://arxiv.org/html/2602.18023v6#Thmcorollary2).

[11] [Analytical pulse record](../../logs/20261228T160002Z.md#which-line-is-selected), P07f.7–13 (construction, projection, wall integral, kernel and slice cost), .11a and .15 (conservation and directions); [attribution](../../logs/20261228T160002Z.md#attribution). Internal analytical evidence, not a formal proof.

[12] [Two wall penalties](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits), P07f.14a–b; [further checks](../../logs/20261229T070002Z.md#further-checks-on-the-selected-line), .9b, .10c, .14c, .17–17a; [source tests](../../logs/20261229T070002Z.md#what-could-source-the-pulse), .18–19a; [subsequent assessment](../../logs/20261229T080002Z.md#incoming-endpoint-evidence). Analytical records only.

[13] P. Martín–Moruno and M. Visser, [*Essential core of the Hawking–Ellis types*](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 conclusion after the perturbation examples.

[14] J. Rodal, [*A Warp Drive with Predominantly Positive Invariant Energy Density and Global Hawking–Ellis Type I*](https://arxiv.org/html/2512.18008v1), §3 (8), (11)–(12), §4.1.2 “Structural stability”, §4.2.1 “Alcubierre warp drive”, Fig. 6(a,c).

[15] A. Bobrick and G. Martire, [*Introducing Physical Warp Drives*](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and following inverse-radius solution.

[16] E. Minguzzi, [*The vacuum conservation theorem*](https://arxiv.org/pdf/1406.5915#page=4), §3, Theorem 1 and (6), p. 4.

[17] [Local correction tests](../../logs/20261230T180002Z.md#L1-L19), P07f.21–21b; [further findings](../../logs/20261230T180002Z.md#L141-L193), .19b–e.1, .18d, .21a.1 and .21c–d; [subsequent comparison](../../logs/20261230T190002Z.md#endpoint-recheck). Analytical records only.

[18] [Corrected report bindings](../../logs/20261231T090003Z.md#corrected-report-bindings), P07f.1a (lookup, completion-body and note digests); [moment estimate](../../logs/20261231T090003Z.md#bounding-the-witness-without-quadrature), .19j; [sphere equality](../../logs/20261231T090003Z.md#separate-analytical-results-and-scope), .19d.1. See also [report 14, §3](endpoint-deficit.review14.md#which-contraction-lines-469527). Internal provenance and analytical checks, not public authentication or formal verification.

[19] [Moment recursion](../../logs/20261231T090003Z.md#bounding-the-witness-without-quadrature), P07f.19k; [witness between spline knots](../../logs/20270101T010003Z.md#a-witness-between-spline-knots), .19l. Internal analytical records.

[20] [Leading spatial profile and record times](../../logs/20261231T090003Z.md#the-leading-spatial-profile), P07f.19f–h; [quadratic spatial test](../../logs/20261231T090003Z.md#separate-analytical-results-and-scope). Internal analytical records.

[21] Y. Décanini and A. Folacci, [*Hadamard renormalization of the stress-energy tensor for a quantized scalar field in a general spacetime of arbitrary dimension*](https://arxiv.org/pdf/gr-qc/0512118v2), opening conventions; §IV.A, pp. 16–17, massless-limit restriction and four-dimensional ambiguity (136a)–(142).

[22] [Flat limits and broader launch tests](../../logs/20270101T160003Z.md#a-launch-test-with-more-than-one-time-profile), P07f.19p–s; [peak estimates](../../logs/20270101T160003Z.md#how-much-does-the-local-bound-lose), .19t–u; [weighted example and indexed estimate](../../logs/20270101T160003Z.md#two-checks-on-the-coefficient-class), .19v–w. Analytical records only.

[23] [Signed frame entries](../../logs/20270101T170003Z.md#checking-the-incoming-endpoint-calculation), P07f.19x–y; [knot calculation](../../logs/20270101T180003Z.md#a-stronger-wall-budget-at-a-smaller-deficit), .19z; [independent comparison](../../logs/20270101T190003Z.md#L72). Analytical records only.

[24] [Beyond the knot](../../logs/20270101T190003Z.md#L72-L89), P07f.19aa; [tail comparison](../../logs/20270101T200003Z.md#off-knot-wall-check), .19ab; [short-interval calculation](../../logs/20270101T210003Z.md#an-off-knot-maximum-on-a-short-interval), .19ac; [subsequent check](../../logs/20270101T220003Z.md#local-wall-switch). Separate analytical records, not an optimization claim here.