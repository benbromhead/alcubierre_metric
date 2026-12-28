# One positive kinetic law for a pulsed shift and four signed loadings

## Abstract

One positive six-scalar kinetic law admits two shift settings and both signs of a probe on $(-1,121)\times\mathbb R^3$. Four material fields equal the coordinates. A selector and a probe start at zero with disjoint velocity supports; only the probe's **launch velocity** is required to be radial. The proof constructs the waves and encodes both curvature profiles and both unsigned probe gradients in a single material matrix, positive on the whole target. For conformal slope $-10^{-3}$, drift $\mu>0$, packet radius $\rho=\mu/10^4$ and one existential positive pair $h,\epsilon$ fixed before either sign, the on reading at $120-\mu$ has magnitude at least $\epsilon e^{-4/3}\rho^2/1920$. The off reading vanishes from launch through $120-\mu/2$.

Analytical wall tests require $\mu<7.2\times10^{-8}$ and on-point magnitude below $1.9\times10^{-28}$ in these field units. The proof's entrywise positivity recipe lowers these ceilings to $2.25\times10^{-9}$ and $3.14\times10^{-33}$. The 1% relative second-derivative test at the packet center then requires a pulse duration above $6.28\times10^{13}$ Planck times at a fixed operational mark. These are necessary bounds; a separate sufficient curvature estimate permits $\mu=5\times10^{-13}$ with loadings still chosen from the wave gradients. Switching changes distant initial data, the Einstein-frame exterior has infinite integrated energy, and the specified causally complete metric continuation loses null convergence. The earlier scalar value is neither a detector output nor a passenger arrival.

## 1. Statement and conventions

Use $(-+++)$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$ and $R_{bd}=R^a{}_{bad}$. Coordinates and field values are dimensionless; §5 restores units. Spatial norms are Euclidean. The marks are fixed in these coordinates, not in an asymptotic reference frame.

| Symbol | Meaning |
|---|---|
| $p=(t,\mathbf x)$, $\mathbf x=(x,y,z)$, $r$ | chart point, spatial position and $\lVert\mathbf x\rVert$ |
| $A,B,d_A$ | spatial marks $(-100,0,0),(20,0,0)$ and distance to $A$ |
| $I,f,m,b_m$ | cumulative pulse, radial cutoff, drift parameter and $m I'(t)f(r)$ |
| $s,\sigma$ | signs in $\{-1,+1\}$: setting (off/on) and probe polarity |
| $\mu,m_s,\rho$ | integrated on drift, $(1+s)\mu/2$ and launch radius |
| $a,\Omega,F$ | positive slope magnitude, conformal scale and $\Omega^{-2}$ |
| $j_m,g_m,\mathcal R_m,G[\cdot]$ | operational metric, Einstein metric, $\operatorname{Ric}(g_m)$ and Einstein tensor operator |
| $\Phi,q,\chi,u_s,U,\psi$ | material map, unsigned and signed selector, unsigned probe, flat reference and signed probe |
| $H,c,h,\epsilon$ | material block, selector argument, selector weight and probe loading magnitude |
| $D_m,N_m$ | divergence wave operator of $j_m$ and $\partial_t+b_m\partial_x$ |
| $i,j,k$; $\alpha,\beta$; $e_\alpha$ | spacetime indices $0,\ldots,3$; spatial indices $1,2,3$; spatial coordinate basis |
| $\eta,\nabla_\perp,\Delta_\perp$ | $j_0$, $(\partial_y,\partial_z)$ and $\partial_y^2+\partial_z^2$ |
| $w,J,\mathcal D,R$ | intermediate time, scalar drift increment, accumulated path drift and nonnegative launch-ball radius |
| $S,v,\gamma,\tau$ | smooth step, unsigned radial launch velocity, selector gate and time window |
| $K,O$ | normal deformation and frame rotation matrices in §5 |
| $L,\ell_P,M_*,\mathscr L,\zeta$ | chart length unit, Planck length, reduced Planck mass, $L/\ell_P$ and dimensionless tolerance |

A `Pulse` is a smooth nondecreasing $I$ equal to 0 for $t\le100$ and 1 for $t\ge101$, and a smooth $f$ valued in $[0,1]$ on nonnegative radii, equal to 1 through radius 17 and 0 from 18. No monotonicity of $f$ is required. Put

$$
\begin{aligned}
j_m&=-dt^2+(dx-b_mdt)^2+dy^2+dz^2,\\
g_m&=\Omega^2j_m,\quad D_m \varphi=\partial_i(j_m^{ij}\partial_j\varphi)
=-\partial_t(N_m\varphi)+\Delta\varphi-\partial_x(b_m N_m\varphi).
\end{aligned}\tag{1}
$$

Here $i,j$ range over the four coordinates. Inverting the $t,x$ block gives entries $-1,-b_m,1-b_m^2$ in the upper triangle, with $\det j_m=-1$. Thus $\sqrt{-\det g_m}\,g_m^{-1}=\Omega^2 j_m^{-1}$. These elementary metric identifications explain the arrays used in the statement.

**Theorem (P12t, coordinate version).** There are three conjuncts, with separate quantifiers.

1. **Comparison.** For every pulse and $m\ge0$, if two smooth functions on $\mathbb R^4$ have equal values and equal time derivatives at $t=0$ but differ at $(T,\mathbf X)$, $0<T\le120$, then their $D_m$ outputs differ at some $(w,\mathbf Y)$ with
   $$
   0<w<T,\qquad \lVert\mathbf X-\mathbf Y-J e_1\rVert\le T-w,\qquad 0\le J\le m(I(T)-I(w)).\tag{2}
   $$
   Here $e_1$ points in the $x$ direction. This is an enclosure, not an assertion of a causal path realizing that $J$.
2. **Existence.** For every pulse, every **real** $m$ and every compactly supported smooth spatial velocity, there is a smooth function $\varphi$ on $\mathbb R^4$ with that velocity and zero displacement at $t=0$ solving $D_m\varphi=0$ on the open slab $-1<t<121$. No equation is required of its extension outside the slab.
3. **Joint realization [6, lines 205–240].** There exists one tuple (3) with the data below, $h,\epsilon,F>0$ and $H$ of (11) positive definite at every $(p,c)$. It satisfies (4) for **all four** sign pairs, the launch and mark calibrations, the clock identity (14), the two point minima and off-ball exclusion in §3, (9), both strict on signs, the **lower** bound in (10) and off silence for $0\le t\le120-\mu/2$. Neither a wave nor positivity is assumed. The packet construction, general path bound and choice (12) explain the proof; the upper bound, response infima, scale tests and physical conclusions are not clauses of this root.

For the third part use $E(u)=e^{-1/u}$ for $u>0$ and zero otherwise, and $S(u)=E(u)/(E(u)+E(1-u))$ [1]. Set

$$
\begin{aligned}
I(t)&=S(t-100),& f(r)&=1-S(r-17),\\
\Omega(t)&=1-atS(124-t),& a&=1/1000,\\
v(d)&=E(1-d^2/\rho^2),&\rho&=\mu/10000,\\
\gamma(c)&=S(c+1/2),&\tau(t)&=S(t+2)S(122-t).
\end{aligned}\tag{3}
$$

In particular $123a<1/4$, $\Omega>0$ everywhere, $\Omega=1-at$ on $[-3,123]$, $0<\rho<\mu/2$, $0<\mu\le1$ and $\mu I'<1$. The unsigned fields $q,u_s,U$ are smooth on $\mathbb R^4$ and start at zero. The velocities of $u_s,U$ are $v(d_A)$; $D_0U=0$ on the slab. `Inputs.kirchhoff` requires the flat sample in (9) with multiplier one and distance $d_A$ only for $0<t\le120$, $d_A>0$. The selector velocity vanishes if $|y|<10$ or $r>190$ and is $-a$ at $(x,y,z)=(0,20,0)$. On $99<t<122$, $r<43$ one has $q=1$. On the slab $D_{m_s}u_s=0$ and $\partial_i(\Omega^2 j_0^{ij}\partial_jq)=0$.

Take $\Phi(p)=p$, $\chi=sq$, $\psi=\sigma\epsilon u_s$. Writing $dZ^2$ for $dZ\otimes dZ$, the four `Loaded` requirements on the slab are

$$
\begin{aligned}
H(p,\chi)+h\,d\chi^2+F\,d\psi^2&=\mathcal R_{m_s},&
\partial_c H(p,\chi)&=0,\\
\partial_i(h\Omega^2 j_{m_s}^{ij}\partial_j\chi)&=0,&
D_{m_s}\psi&=0.
\end{aligned}\tag{4}
$$

The derivative is entrywise at fixed material argument, not a total derivative along the solution. The first equality is **trace reversed**. The specification does not contain Euler–Lagrange equations for the four $\Phi$ components.

## 2. Independent propagation and smooth evolution

**A moving energy weight.** Subtract the two fields, writing the difference as $d$, $b=b_m$, $V=N_m d$, $Z=\nabla d$, $P=D_m d$. With $\mathcal E=(d^2+V^2+|Z|^2)/2$ the current $\mathcal J=(\mathcal E,b\mathcal E e_1-VZ)$ satisfies

$$
\operatorname{div}\mathcal J=b_x(\mathcal E-V^2-Z_1^2)-b_y Z_1Z_2-b_z Z_1Z_3+dV-VP.\tag{5}
$$

Indeed $N_mV=\operatorname{div} Z-b_xV-P$ and $N_m Z=\nabla V-Z_1\nabla b$. At time $w$ let $\mathcal I_w$ be the segment from $\mathbf X-m(I(T)-I(w))e_1$ to $\mathbf X$, and let $W=[(T-w)^2-\operatorname{dist}(\mathbf Y,\mathcal I_w)^2]_+^2$. The squared distance is the transverse square plus the squares of the two positive longitudinal overshoots. This makes $W$ continuously differentiable even where the nearest endpoint changes. In its positive region the derivative of the gap along $\partial_w+b\partial_x$ is at most $-2(T-w)$: on the left $b\le m I'(w)$ and on the right $b\ge0$. The spatial gradient has norm at most $2(T-w)$ there, and $|VZ|\le\mathcal E$. Hence $dW(\mathcal J)\le0$, where $dW$ denotes the differential.

If there is no witness to (2), the $WVP$ term vanishes, including at the base by zero data. On the box centered spatially at $\mathbf X$ with half-width $121+m$ and time interval $[0,T]$, bound the three spatial derivatives of $b$ by $B_1$. Multiplying (5) by $e^{-(2+3B_1)w}W$ gives a weighted current with divergence at most $-e^{-(2+3B_1)w}W\mathcal E$. Its boundary flux vanishes: zero data below, zero weight on the sides and top. Integration forces zero energy wherever $W>0$ inside. Approach the tip vertically and use continuity. The $d^2$ term controls the value itself; no small-drift restriction was used.

**Why a cutoff wave exists.** The uniform translation used later need not solve the cutoff equation outside the core. Choose $R_0>18$ enclosing the data, periodize on a cube of half-width $D_{\rm box}=R_0+124$, and use spatial Fourier modes $\mathbf n\in\mathbb Z^3$, frequencies $\xi_{\mathbf n}=\pi\mathbf n/D_{\rm box}$. Coefficients of the data and cutoff decay faster than any power, by sampling the Fourier transforms of smooth compactly supported functions. For the projection $P_n$ to $|\mathbf n|_\infty\le n$, solve the finite linear system

$$
\partial_t W_n=V_n-P_n(b\partial_xW_n),\qquad
\partial_t V_n=\Delta W_n-\partial_x P_n(bV_n),\tag{6}
$$

with zero displacement and projected velocity. Products use convolution, not pointwise multiplication of coefficient arrays. Include $Z_n=\nabla W_n$ as three exact derived rows. The free derivative couplings between $V_n$ and $Z_n$ cancel in the real energy pairing. Differentiating the first equation gives the transport of $Z_n$ plus $-(\nabla b)(Z_n)_1$ under projection; this step uses the gradient constraint. The symmetric part of transport is controlled by derivatives of $b$, since the spatial differentiation multiplier is skew-adjoint and multiplication by the real cutoff is self-adjoint.

Weight the five rows by $(1+|\xi_{\mathbf n}|^2)^{l/2}$ in $\ell^2$ at integer grade $l\ge0$. The squared norm at grade $l+1$ is the sum of the squared grade-$l$ norms of the rows and their three first derivatives. Every commutator puts a derivative on the coefficient. Summability of its differentiated Fourier coefficients then gives, for the unprojected row operator $\mathcal A(t)$ and **real** pairing,
$$
|2\langle Y,\mathcal A Y\rangle_l|\le C_l^{\rm form}\|Y\|_l^2,\qquad
\|\mathcal A Y\|_l\le C_l^{\rm op}\|Y\|_{l+1}.
$$
The $W_n,V_n$ pairing is bounded, not skew. Projection commutes with the weights. The tail inequality $\|(1-P_n)Y\|_l\le C_*\|Y\|_{l+1}/(n+1)$ therefore needs grade $l+2$ for the evolution error, $l+1$ for the initial error. Energy bounds in both time directions supply them. Comparing two cutoffs as forced unprojected evolutions gives uniform $O_l((n+1)^{-1})$ error to the limit on $[-123,123]$ for fixed data, pulse, box and drift, not uniformly for shrinking packets.

Higher grades give summable majorants after every polynomial weight. Pass convolution and then time derivatives through the series using the two modal equations inductively. Fourier inversion and taking real parts give the periodic solution, smooth on $-3<t<123$. **Before** using (2), multiply it by $S(2t+5)S(245-2t)$ and extend by zero. This gives a global smooth function unchanged on $-2<t<122$ [6, Main 3124–3142, 3183–3201].

The annulus $R_0<r<2D_{\rm box}-R_0$ has flat operator and zero initial velocity. For $-2<t<122$ and $R_0+|t|<r<D_{\rm box}$, the flat comparison cone stays in this annulus. Compare with time times the periodically extended velocity: same global data and zero locally there. Dilation of all coordinates by the nonzero query time reduces even negative times to time one and multiplies the flat residual by the square of the dilation. This proves vanishing in a collar. Apply the **second** time cutoff $\tau$ and extend by zero at $r=D_{\rm box}$. Support was recovered after the limit, not attributed to a Fourier projection.

## 3. Preparing the unsigned fields and comparing the readings

**Selector.** Let $P_a(y)=S(y-10)(1-ay)-S(-y-10)(1+ay)$ and $V_a(\mathbf x)=P_a'(y)S(190^2-r^2)$. Before the final support trim, take

$$
\Omega q=\frac{t}{4\pi}\int_{\mathbb S^2}V_a(\mathbf x+t\mathbf n_{\rm sph})\,dA_{\mathbb S^2}.\tag{7}
$$

Here $\mathbf n_{\rm sph}$ is a unit direction. At $t=0$ the displacement is zero and the velocity is $V_a$. Use polar axis $y$. For $t\ne0$, $(\Delta-\partial_t^2)(t V_a(\mathbf x+t\mathbf n_{\rm sph}))=t^{-1}\Delta_{\mathbb S^2}V_a(\mathbf x+t\mathbf n_{\rm sph})$; the polar boundary term vanishes by the sine factor and the azimuthal terms cancel by periodicity. Smooth differentiation covers $t=0$. On the slab $\Omega''=0$, so the density wave operator on $q$ is $\Omega D_0(\Omega q)$. On the specified plateau $r+t<165$; the radial cutoff is one throughout the integral. The angular average reduces to $[P_a(y+t)-P_a(y-t)]/2=1-at$ since $y+t>56$, $y-t<-56$. Thus a free, spatially separated seed produces the required constant region.

**Flat packet.** Before the support trim of §4 define $A_v(l)=l v(|l|)$ and

$$
U(t,\mathbf x)=\frac12\int_{-1}^1 A_v(t+\lambda d_A)\,d\lambda.
\tag{8}
$$

The integrand uses a smooth odd function. The result is even in $d_A$ and lifts smoothly through the center: for a smooth even profile $Q$, $Q_r/r=\int_0^1 Q_{rr}(t,\lambda r)\,d\lambda$ extends smoothly and evenly, so spatial differentiation can be iterated. Multiplication by $2d_A$ gives a difference of values of the even primitive of $A_v$ at $t\pm d_A$. This proves the radial wave equation off the center and then everywhere by continuity. Oddness gives zero displacement; integrating $A_v'$ gives initial velocity $v(d_A)$. Use $u_-=U$ and construct $u_+$ by (6). Equation (8) remains valid on the slab, not for the final trimmed $U$ at all times. Subscripts $+,-$ refer to setting, **not** probe polarity.

**Transfer, not a global translation.** Compare $u_s$ with $U(t,\mathbf x-m_s I(t)e_1)$. The latter has the same data and solves (1) with spatial cutoff replaced by 1, by the chain rule. A difference at $(T,B)$ through time 120 would, by (2), force a nonzero cutoff residual of this translate at $(w,x,y,z)$. Local agreement of the two operators requires such a point to have $100\le w\le101$ and $r\ge17$. The flat integral is zero on an open neighborhood outside its forward reach. Thus, with $d_1=m_s I(w)$, one must have

$$
(x+100-d_1)^2+y^2+z^2\le(w+\rho)^2,\qquad
(20-x-J)^2+y^2+z^2\le(T-w)^2.
$$

But $d_1,J\le1$, $\rho<1/2$ imply $-1\le x\le5/2$ and $y^2+z^2\le400-(33/2)^2$. Hence $r^2\le134<17^2$, a contradiction. The receiver equality follows without assuming any receiver-specific mismatch principle. For $0<t\le120$, write $d_s(t)=120-m_s I(t)>0$. Then

$$
\psi(t,B)=\frac{\sigma\epsilon}{2d_s(t)}
\int_{|d_s(t)-t|}^{d_s(t)+t} l v(l)\,dl.\tag{9}
$$

At $t=0$ use the data, not a quotient involving time. At the on point time $t_+=120-\mu$, $d_+(t_+)=t_+$. Integrate over $[0,\rho/2]$, where $v\ge e^{-4/3}$, and use $2t_+\le240$. Conversely $v\le e^{-1}$ and the integral stops contributing at $\rho$. Thus on setting

$$
\frac{\epsilon e^{-4/3}\rho^2}{1920}\le\sigma\psi(t_+,B)
\le\frac{\epsilon e^{-1}\rho^2}{4(120-\mu)}.
\tag{10}
$$

Only the lower inequality is in [6]. The formal sample uses $t/(2d_s t)$, canceled only for $t,d_s>0$. From launch, the off reading at $B$ stays zero through $120-\mu/2$: for positive times in that interval the lower limit exceeds $\rho$. In either setting (9) gives the **infimum** of nonzero response times $t\ge0$ as $120-m_s-\rho$. Contact has zero value; $v>0$ in the interior gives nonzero values immediately afterwards. Neither negative times nor a whole spacetime diamond are covered. In particular $u_+$ is not radial about $A$: at $t_+$ it is nonzero at $B$ but zero at $(-220,0,0)$, also at distance 120 from $A$, by local agreement with $u_-$ there (§4).

**Independent arrival test.** For $R\ge0$, `Mixed` uses continuous longitudinal position, transverse radius and cumulative drift $\mathcal D$ starting at zero drift. The projected endpoints are in the closed launch ball of radius $R$ about $A$ and at $B$, respectively. On every subinterval $0\le\Delta\mathcal D\le m\Delta I$, with upper equality on core intervals. The projected displacement minus $\Delta\mathcal D\,e_1$ has norm at most the elapsed time. `arrivals` additionally requires $\mathcal D'=b_m$ along the path at interior times. Actual future causal curves project to such paths: integrate $|d\mathbf x/dt-b_m e_1|\le1$ and use the reverse triangle inequality on transverse radii. This does not turn (2) into a path construction.

Since $x(0)\le-100+R$, the first component gives $T\ge120-R-m$ for $0\le m\le\mu$. The sign of $R$ matters because the formal launch inequality contains $R^2$. This general estimate is intermediate in [6, Main 1840ff.] and explicit in [8]. At $R=0$ the path $x=-100+t+mI(t)$ on the axis, $\mathcal D=mI$, stays in the core during the pulse and attains the bound. The **point** minima are $120-\mu,120$. There is no off arrival from the radius-$\rho$ ball through $120-\mu/2<120-\rho$. The distributed data in (9) are not a point source.

## 4. One law, chosen before either sign

Set $H_0^{\rm mat}=a^2 F\operatorname{diag}(3,1,1,1)$. For all material arguments $p$ and real $c$ prescribe

$$
\begin{aligned}
H(p,c)={}&H_0^{\rm mat}+\tau\big[\mathcal R_0+\gamma(c)(\mathcal R_\mu-\mathcal R_0)-H_0^{\rm mat}\big]\\
&-h\,dq^2-\epsilon^2 F\big[(1-\gamma(c))du_-^2+\gamma(c)du_+^2\big].
\end{aligned}\tag{11}
$$

All coefficients on the right are fixed functions of the material variables, not curvature or wave measurements performed during evolution. Smoothness follows by composition and differentiation, since $f$ is constant near the origin and $\Omega$ has no zeros. The target kinetic matrix is block diagonal with blocks $H,h,F$; it has no dependence on the probe argument. In particular, $\gamma$ interpolates between two **squares**, not the square of an interpolated wave.

**Local cancellation.** On the slab $u_+=u_-$ wherever $t<100$ or $r>41$. Indeed compare the pair with the flat operator, scaling by the query time as in §2. A discrepancy would require a flat residual in the time span between zero and the query, supported in $100\le t\le101$, $r\le18$. Its remaining flat reach before 121 is less than 21. This excludes both proposed regions, including negative times. This reasoning controls a neighborhood wherever a strict inequality holds. At every slab point either $q=1$ locally, or both shifts vanish and both profiles agree locally (the buffers $99,43$ versus $100,41$ matter). In the first case $\gamma$ is constant near $c=sq=\pm1$ and selects the correct branch. In the second the two curvatures and both probe gradients coincide, so the choice of $c$ drops out. Since $\tau=1$, (11) reduces locally in $c$ to $\mathcal R_{m_s}-h\,dq^2-\epsilon^2 F\,du_s^2$. This proves the derivative and pullback equalities in (4). Where the shift can act, $d\chi=0$ locally; elsewhere use the seed equation. The probe density factor is $\Omega^2F=1$. This proves the two divergence equalities.

**Simultaneous positivity.** In $-2<t<122$ the unshifted connection is $\Gamma^k_{ij}=(\Omega'/\Omega)(\delta_i^0\delta_j^k+\delta_j^0\delta_i^k+\eta_{ij}\delta_0^k)$. Its temporal and spatial Ricci blocks are $-3(\Omega'/\Omega)'$ and $[(\Omega'/\Omega)'+2(\Omega'/\Omega)^2]\delta_{\alpha\beta}$, with zero mixed terms, hence $\mathcal R_0=H_0^{\rm mat}$. For both shifts $\Gamma^k_{ik}=4\partial_i\log\Omega$; the antisymmetric part of Ricci vanishes by commutation of mixed derivatives.

First use joint continuity of the coordinate Ricci expression in $m,p$ on a compact box covering the time window, $r\le18$, $|m|\le1$. Outside that radius the shifts agree locally. There is $\delta>0$ such that $|m|<\delta$ ensures $|\Omega^2(\mathcal R_m-\mathcal R_0)_{ij}|\le a^2/32$ throughout the window. Take

$$
\mu=\min\left\{(1+\sup_{[100,101]}|I'|)^{-1},\delta/2\right\}.
$$

Only **now** fix the packet width and solve the waves. On the slab, $\Omega q,u_-,u_+$ vanish for $r>400$ by flat exterior comparison, since the velocities vanish for $r>190$. Multiply $q,u_-,u_+$ by $S(500^2-t^2-r^2)$ and take the resulting off field for $U$. This changes no slab germ and preserves the full selector plateau through $t<122$. The trimmed fields have compact support in the four target coordinates. Take one finite $C\ge0$ bounding $|\partial_iq|,|\Omega\partial_iq|,|\partial_i u_s|$ for every $i,s,p$, and choose

$$
h=\frac{a^2}{32(1+C^2)},\qquad \epsilon=\sqrt h.\tag{12}
$$

The curvature variation, selector square and convex combination of probe squares each cost at most $a^2/32$ per entry after multiplication by $\Omega^2$. The background replacement costs nothing on the support of $\tau$. Thus $|H_{ij}-(H_0^{\rm mat})_{ij}|\le a^2 F/8$. Since $(\sum_i|X_i|)^2\le4|X|^2$, for every real material vector $X$,

$$
X^\top H X\ge\tfrac12 a^2 F |X|^2.\tag{13}
$$

Estimate (13) explains simultaneous `PosDef`, even off the loaded graphs. On the slab $0.879<\Omega<1.001$, so $F$ has infimum $1/1.001^2$ there. The full matrix has minimum eigenvalue $h$ for this recipe, attained in the selector direction, since $h\le a^2/32<a^2/(2\cdot1.001^2)$. Over the **whole target** the infimum is zero: $F\to0$ as $t\to-\infty$. The formal argument requires no numerical $\delta$ or $C$. Section 5.4 supplies a sufficient $\delta$ analytically, not a numerical bound on the wave gradients. There is no uniform positive lower guarantee for $\mu$ or $\epsilon$.

## 5. What the four solutions imply

Except for the marked clock and data clauses, this section gives analytical consequences and limitations, not additional verified roots.

### 5.1. The observer, the decision and the rider

Both operational metrics equal Minkowski on the launch slice and at each mark for all time. At fixed setting the velocities at $A$ are $\pm\epsilon/e$. The probe sign changes the Cauchy data only inside the launch ball. It changes a signed scalar reading but neither the quadratic stress nor the geometry. A stress-only reader cannot distinguish the two signs. This ideal binary choice is not an intervention after an identical past.

Changing **setting** reverses the selector velocity even at $(0,20,0)$ in space, over 100 units from $A$ and only $20\sqrt2$ light-travel units from $B$ before the pulse. The receiver is thus already causally accessible to the changed data well before time 100. Neither the selector switch nor the two precomputed profiles in the action implement a late command confined to the sender. No independent clock synchronization, prelaunch round trip, vacuum reference experiment, polarity-sensitive detector or noise margin is provided.

Use physical metrics $L^2j_m,L^2g_m$. The pulse has coordinate duration $L$, also its proper duration at a mark or along a normal observer for $j_m$. A fixed interior spatial coordinate instead accumulates $L\sqrt{1-b_m^2}\,dt$; multiply either increment by $\Omega$ for $g_m$. For the two point times, the difference at $B$ is $L\mu$ operationally, or $L$ times the **root identity**
$$
\int_{120-\mu}^{120}\Omega\,dt=\mu(1-120a+a\mu/2)>0
\tag{14}
$$
in the Einstein metric. This compares calibrated times, not physical readings induced by a common late decision.

For example, in the on setting choose a timelike rider on the axis
$$
T_{\rm r}=120-\mu/2,\qquad V_{\rm r}=1-\frac{\mu}{240-\mu},\qquad
x=-100+V_{\rm r}t+\mu I(t).
$$
During the pulse $-1<x<2$ (use $\mu\le1$), hence the speed relative to the operational normals really is $V_{\rm r}$. This path reaches $B$ at $T_{\rm r}$. Its Lorentz factor $(1-V_{\rm r}^2)^{-1/2}$ exceeds $40000$ by §5.4, so its operational proper duration is below $120L/40000$; the Einstein duration is smaller still. This is one trajectory, not a bound on every rider's instantaneous speed. At arrival the **on** integration limit in (9) is $\mu/2>\rho$, so both polarities are silent, as is the off setting. The guaranteed nonzero reading was earlier, at $t_+$. Transporting or recording that information would need additional dynamics.

### 5.2. Classical equations and exterior cost

Set $c_{\rm light}=\hbar=1$, $\ell_P^2=G_{\rm N}$ and $M_*^2=(8\pi G_{\rm N})^{-1}$. Use the six real fields $\mathcal Z=(\Phi^0,\ldots,\Phi^3,\chi,\psi)$, target indices $\mathsf a,\mathsf b,\mathsf c$ and matrix $\mathcal H=\operatorname{diag}(H(\Phi,\chi),h,F(\Phi^0))$. In chart units write
$$
\mathcal P_{ij}=\mathcal H_{\mathsf a\mathsf b}\partial_i\mathcal Z^{\mathsf a}\partial_j\mathcal Z^{\mathsf b},\qquad
\mathcal L=\tfrac12 M_*^2\sqrt{-g}\,[\operatorname{Scal}(g)-g^{ij}\mathcal P_{ij}].
$$
There is no potential, cosmological term, quantum stress, anomaly term or finite curvature counterterm. These are not six free conformal species; no state, renormalization prescription or reduction of order is invoked. The stress is $T_E/M_*^2=\mathcal P-g\operatorname{tr}_g\mathcal P/2$. Thus (4) is precisely the **trace reversal** of $G[g]=T_E/M_*^2$, not $G[g]=\mathcal P$.

Vary before setting $\Phi=p$. Write $\partial^{\rm tar}_{\mathsf a}$ for a derivative at fixed other target arguments and use the $g$ connection and contractions. The scalar equations and the divergence identity are
$$
\begin{aligned}
\mathcal F_{\mathsf a}&=\nabla_i(\mathcal H_{\mathsf a\mathsf b}\nabla^i\mathcal Z^{\mathsf b})
-\tfrac12(\partial^{\rm tar}_{\mathsf a}\mathcal H_{\mathsf b\mathsf c})
\,\partial\mathcal Z^{\mathsf b}\cdot\partial\mathcal Z^{\mathsf c}=0,\\
\nabla^i(T_E)_{ij}/M_*^2&=\mathcal F_{\mathsf a}\,\partial_j\mathcal Z^{\mathsf a} .
\end{aligned}\tag{15}
$$
In the second line the Hessian on the last gradient of $\mathcal P_{ij}$ cancels the two equal gradient-derivative terms from the trace by scalar Hessian symmetry. The remaining trace derivative differentiates the target matrix, giving the force in the first line. In particular $\mathcal F_{\Phi^0}$ includes $-F'(\Phi^0)(\partial\psi)^2/2$ as well as the derivatives of $H$. On the loaded graph, (4) kills $\mathcal F_\chi$ (including the $\partial_cH$ force) and $\mathcal F_\psi$; the probe density reduces to $j^{-1}$ because $\Omega^2 F=1$. Contracted Bianchi and invertibility of $d\Phi$ now kill all four remaining equations. This verifies the classical equations **on these graphs**. It does not prove nonlinear well-posedness, stability, or minimal coupling of all observers to $j$.

An orthonormal curvature component scales as $L^{-2}$; a stress component scales as $M_*^2/L^2$, or $\mathscr L^{-2}/(8\pi)$ times dimensionless frame $G$ in units $\ell_P^{-4}$. Outside $r=18$ on the slab, $G[g]$ has normal component $3a^2/\Omega^4$ in chart-frame units by §4. The density $3M_*^2a^2/(L^2\Omega^4)$ integrates against $L^3\Omega^3d^3\mathbf x$ to **infinity** on every slice. This is a proper-volume integral, not an ADM mass. Both marks are in this prepared background. Compact velocity supports and an exactly flat operational exterior do not imply a finite-energy apparatus.

### 5.3. Reproducing the curvature and energy tests

Let $b=b_m$, $N=N_m$, $b_\alpha=\partial_\alpha b$ and
$$
K_{\alpha\beta}=\tfrac12(b_\alpha\delta_{\beta1}+b_\beta\delta_{\alpha1}),\qquad
O_{\alpha\beta}=K_{\alpha\beta}-b_\alpha\delta_{\beta1}.
$$
In the $j_m$ orthonormal frame, $[N,e_\alpha]=-b_\alpha e_1$. Koszul gives $\nabla_N N=0$, $\nabla_{e_\alpha}N=K_{\alpha\beta}e_\beta$, $\nabla_{e_\alpha}e_\beta=K_{\alpha\beta}N$ and $\nabla_Ne_\alpha=O_{\alpha\beta}e_\beta$. Contracting curvature with the sign of §1 gives, with $\theta=\operatorname{tr}K=b_x$,
$$
\begin{aligned}
\operatorname{Ric}(j_m)_{NN}&=-N\theta-\operatorname{tr}(K^2),\\
\operatorname{Ric}(j_m)_{N\alpha}&=\partial_\beta K_{\beta\alpha}-\partial_\alpha\theta,\\
\operatorname{Ric}(j_m)_{\rm spatial}&=NK+KO-OK+\theta K.
\end{aligned}\tag{16}
$$
In particular the spatial trace is $N\theta+\theta^2$, the $N1$ entry is $\Delta_\perp b/2$, and $(KO-OK)_{11}=-|\nabla_\perp b|^2/2$. Therefore
$$
G[j_m]_{NN}=-|\nabla_\perp b|^2/4,\qquad
G[j_m](N\pm e_1,N\pm e_1)=-|\nabla_\perp b|^2\pm\Delta_\perp b.
\tag{17}
$$
For the conformal step put $\omega=\log\Omega$. Substitution of the connection difference $\delta_i^k\omega_j+\delta_j^k\omega_i-j_{m,ij}j_m^{kl}\omega_l$ gives
$$
\mathcal R_m=\operatorname{Ric}(j_m)-2\operatorname{Hess}_{j_m}\omega
+2\,d\omega^2-j_m(\Box_{j_m}\omega+2|d\omega|_{j_m}^2).
\tag{18}
$$
Here $d\omega^2=d\omega\otimes d\omega$; the Hessian blocks are $\omega'',0,-\omega' K$ and $\Box_{j_m}\omega=-\omega''-\theta\omega'$. In the affine band the spatial correction is $2\omega'K+(a^2/\Omega^2+\theta\omega')\mathrm{Id}$. To recover coordinate entries substitute $\partial_t=N-b e_1$ **before** taking differences of matrices for different shifts. Independent coordinate-jet calculations for specific events are archived in [9, 10]; (16)–(18) give the general reduction.

At $t=100.5$, $(x,y,z)=(0,17.5,0)$, the on values are $b=\mu$, $b_x=0$, $b_y=-4\mu$, $\Delta_\perp b=-8\mu/35$. For $k_+=N+e_1$,
$$
G[j_\mu]_{NN}=-4\mu^2,\qquad
G[j_\mu](k_+,k_+)=-16\mu^2-8\mu/35,\qquad
G[g_\mu](k_+,k_+)=4a^2/\Omega^2-16\mu^2-8\mu/35>0.
\tag{19}
$$
The same vector is null for both metrics; for the Einstein unit-time normalization divide the last expression by $\Omega^2$. Strict positivity follows from (4) and invertible $d\Phi$; dropping the quadratic cost gives only $\mu<35a^2/(2\Omega^2)<2.17\times10^{-5}$, weaker than §5.4. These are exact local values, not global extrema. Operational null convergence fails pointwise, not necessarily in average.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $T_E$ and each of the three kinetic block stresses in $g$, slab | yes | yes | yes | yes |
| $G[g_0],G[g_\mu]$, slab | yes | yes | yes | yes |
| $G[j_0]$, slab and natural continuation | yes | yes | yes | yes |
| $G[j_\mu]$, slab and natural continuation | no | no | no | no |
| $G[g_0],G[g_\mu]$, natural all-time continuation (§5.6) | no | no | no | no |
| Separate operational matter, quantum split or associated residual not specified here | unknown | unknown | unknown | unknown |

“No” means failure somewhere. Diagonalize the positive target at the event. Each kinetic square gives nonnegative null stress and trace-reversed timelike contraction. For an observer the density is half the sum of the squared temporal and spatial derivatives, bounding their product flux. Sums preserve future causality, though blocks need not be separately conserved. This algebra still holds for kinetic stresses evaluated off shell, not for the continued Einstein tensor. A negative null contraction excludes the other three tests by timelike limits and the null insensitivity to trace reversal. $G[j_0]=0$. Subtracting a putative model contribution from $G$ gives a **residual**, not realized matter without additional equations.

### 5.4. Necessary ceilings versus a sufficient construction

Write $p_*=S(1/4)$, $v_*=S'(1/4)$, $d_*=S''(1/4)$, $o=1-100.25a$. The log odds of $S(u)$ on $(0,1)$ are $-1/u+1/(1-u)$, giving
$$
p_*=(1+e^{8/3})^{-1},\quad v_*=p_*(1-p_*)160/9,\quad
d_*=p_*(1-p_*)[(1-2p_*)(160/9)^2-3328/27].
$$
The exponential series through degree six with the remaining tail bounded by $3/2$ times term seven gives $14<e^{8/3}<15$. Thus $1/16<p_*<1/15$, $v_*<2$ and $d_*>(14/240)[(13/15)(160/9)^2-3328/27]$. At the midpoint $S'=2,S''=0$. In fact with $z_*=2u-1$,
$$
S'=2(1+z_*^2)(1-z_*^2)^{-2}\operatorname{sech}^2(2z_* /(1-z_*^2))\le2,
$$
by $\cosh^2 x\ge1+x^2$. Thus **peak core speed is $2\mu$**, not the drift $\mu$, and the speed condition gives $\mu<1/2$.

**Two transverse checks.** At $t=100.25$, $(0,17.5,0)$, $b_x=b_{xy}=0$, $b_y=-2\mu v_*$, $b_{xx}=-4\mu v_*/35$. The $xy$ entry of (16) is $b_{ty}/2$ and the sum of the $xx,yy$ entries is $b b_{xx}$. Hence
$$
o^2\mathcal R_{\mu,xy}=-\mu C_{\rm w},\quad C_{\rm w}=o^2d_*-2aov_*>6.9,\qquad
\mathcal R_{\mu,xx}+\mathcal R_{\mu,yy}=2a^2/o^2-2\mu^2v_*^2/35.
$$
The pullback in (4) is positive on **every** nonzero vector, not only on null vectors. Testing $e_1+e_2$ gives $\mu C_{\rm w}<a^2$ for any joint witness, whereas the §4 curvature budget needs $\mu C_{\rm w}\le a^2/32$. These give respectively $\mu<1.5\times10^{-7}$ and $\mu<5\times10^{-9}$.

Independently, at $t=100.5$, $(0,17.25,0)$, put $o_1=0.8995$, $D_*=d_*+v_*/17.25$, $\alpha_*=2(1-p_*)$. Here $b=\alpha_*\mu$, $b_y=-2\mu v_*$, $\Delta_\perp b=-2\mu D_*$. Equations (16)–(18) give
$$
\mathcal R_\mu(k_+,k_+)=4a^2/o_1^2-4\mu^2v_*^2-2\mu D_*,
\qquad
(\mathcal R_\mu-\mathcal R_0)(N,e_1)=-\mu D_*-ba^2/o_1^2 .
$$
The coordinate entry budget bounds the latter magnitude times $o_1^2$ by $(1+b)a^2/32$. This yields the recipe ceiling $a^2/(32o_1^2D_*+31\alpha_*a^2)\simeq4.16\times10^{-9}$ [10], not an allowed setting inferred from positivity.

**Stronger axial check.** At $t=100.25$, $(17.5,0,0)$ only $K_{11}=b_x=-2\mu v_*$ is nonzero, $O=0$, $b_{xx}=0$, $b_{tx}=-2\mu d_*$. Thus (16) contributes $b_{tx}+b_x^2$ to the $xx$ entry, and (18) adds $a^2/o^2-3ab_x/o$. Consequently
$$
o^2\mathcal R_{\mu,xx}=a^2-\mu B_{\rm w},\qquad
B_{\rm w}=2o^2d_*-6aov_*-4o^2\mu v_*^2>13.9-16\mu .
\tag{20}
$$
The last bound uses the rational estimates above and $0.899<o<1$. First $\mu<1/2$ and positivity imply $\mu<a^2/5.9<2\times10^{-7}$, then $B_{\rm w}>13.89$. Any joint witness requires $\mu B_{\rm w}<a^2$; the recipe requires $\mu B_{\rm w}\le a^2/32$. The following strict ceilings use (10), $120-\mu>119$ and the launch bounds below.

| Scope | Drift $\mu$ | Radius $\rho$ | On magnitude at $t_+,B$ |
|---|---:|---:|---:|
| Every joint tuple of [6] | $7.2\times10^{-8}$ | $7.2\times10^{-12}$ | $1.9\times10^{-28}$ |
| §4 entry budget, seed (7) and (12) | $2.25\times10^{-9}$ | $2.25\times10^{-13}$ | $3.14\times10^{-33}$ |

Indeed $H_{00}>0$ at launch at $A$ forces $(\epsilon/e)^2<3a^2$. For the recipe (7) at $(0,10.5,0)$ gives $C\ge2(1-10.5a)-a/2=1.9785$, hence $h<6.36\times10^{-9}$ and $\epsilon<8\times10^{-5}$. The ceilings are neither optima nor a numerical solution for the pair. Enlarging $C$ lowers both loadings.

At the second transverse point the two probes vanish locally: the backward enclosure misses the launch support since $d_A>t+\mu+\rho$ (compare to $t\,v(d_A)$ in (2)). There $\partial_cH(p,0)=2(\mathcal R_\mu-\mathcal R_0)$ despite zero derivative on the graphs. In canonical selector units the derivative is divided by $M_*\sqrt h$ and can grow without bound at fixed drift as $C$ increases. Large $L$ alone does not imply weak target interactions. The coefficient floor is not a lower bound on Newton's constant.

**An explicit sufficient drift, not a new root.** One can fix the curvature tolerance in §4 without computing the waves. For $0<u\le1/2$, differentiating the log odds twice bounds $|S''(u)|$ by $5e^2 u^{-4}e^{-1/u}\le1280/e^2<200$; reflect for $u>1/2$. The radial Hessian of $f$ then has entries bounded by $200+2/17<201$. For $|m|\le1$,
$$
|b|\le2|m|,\quad |b_\alpha|\le4|m|,\quad
|b_{\alpha\beta}|\le402|m|,\quad |b_{t\alpha}|\le400|m|.
$$
Thus $K,O,\theta$ cost at most $4|m|$ per entry and $NK,N\theta$ at most $1204|m|$. In (16) the normal, mixed and spatial costs are bounded respectively by $(1204+144)|m|$, $4\cdot402|m|$, $(1204+96+16)|m|$. In the moving frame (18) differs from the unshifted conformal correction in its own frame by at most $12|\omega'||m|$ per entry. Throughout $-2<t<122$ this gives a frame difference below $1700|m|$ for $m\ne0$. Converting both slots to coordinates costs at most $(1+|b|)^2\le9$; converting the unshifted diagonal as if it too were in the moving frame costs at most $a^2F(|b|+b^2)$ extra. Since $\Omega<1.002$, the scaled coordinate difference is at most $16000|m|$ per entry.

Thus $\delta=10^{-12}$ suffices for the $a^2/32$ budget. Taking $\mu=5\times10^{-13}$, $\rho=5\times10^{-17}$ and then the actual finite gradient bound in (12) is one analytical specialization of the construction. It still has **existential** $h,\epsilon$, not a computed signal strength or the particular choice extracted from a comparator.

### 5.5. Joint amplitude and derivative test

Use the $j$-normal frame at launch, where $\Omega=1$, and physical coordinates $t_{\rm phys}=Lt$, $x_{\rm phys}=Lx$. At $A$ the dimensionless probe velocity has magnitude $\epsilon/(eL)$, and the second spatial derivative of that velocity has magnitude $2\epsilon/(e\rho^2L^3)$ by the Taylor expansion of (3). The local canonical field increment is $M_*\sqrt F$ times a probe increment. For the nonzero central velocity the relative test is
$$
\ell_P^2\frac{|\partial_{x_{\rm phys}}^2\partial_{t_{\rm phys}}\psi|}
{|\partial_{t_{\rm phys}}\psi|}=\frac{2}{(\rho\mathscr L)^2}.
$$
To impose a common tolerance $\zeta>0$ on this ratio, the two absolute launch derivatives in Planck units, the off Einstein normal curvature throughout the slab and the two operational contractions in (19) with unit time component, take
$$
\mathscr L\ge\max\left\{
\sqrt{\frac{3a^2}{0.879^4\zeta}},
\sqrt{\frac{16\mu^2+8\mu/35}{\zeta}},
\frac{\epsilon}{e\zeta},
\left(\frac{2\epsilon}{e\rho^2\zeta}\right)^{1/3},
\frac{\sqrt{2/\zeta}}{\rho}\right\}.
\tag{21}
$$
The linear null term matters even when the quadratic density is tiny. For $\zeta=0.01$ the relative test alone needs $\mathscr L>1.96\times10^{12}$ for any joint witness and $>6.28\times10^{13}$ for the recipe; the explicit small drift above needs $\mathscr L\ge\sqrt{200}/(5\times10^{-17})$. At fixed witness all listed tests can hold together by rescaling $L$. At fixed $L$ decreasing $\mu$ can spoil resolution. The selector's outer taper is only $L/(190+\sqrt{190^2-1})$ wide.

There is a different verdict for a **uniform pointwise relative** test. No ratio is assigned at a zero. Even approaching the edge from inside, with $u=1-d_A^2/\rho^2\downarrow0$ along a diameter, $v''/v=(u')^2/u^4-2(u')^2/u^3+u''/u^2$ diverges (primes here differentiate in $d_A$). Thus neither setting survives that stronger requirement at any finite $L$. Smoothness bounds fixed absolute derivative orders on the slab for this construction, not relative derivatives near all zeros, target interactions, or a quantum effective expansion.

### 5.6. Cuts, complete metrics and the sign obstruction

There is no spatial diamond cut. The temporal coordinate has timelike gradient. The speed bound of §3 on compact time intervals gives a spatial endpoint at any finite interior limiting time, hence Cauchy slices and global hyperbolicity on the slab and on the natural all-time metrics (1), (3). For the point axis $x=-100+t+m_s I(t)$ every subinterval saturates $\Delta x\le\Delta t+m_s\Delta I$, strictly impossible for timelike competitors. Thus it is achronal. Locally along it $x-m_s I(t)$ flattens $j_{m_s}$ wherever the pulse acts. The null affine elements are $dt$ for $j$ and $\Omega^2dt$ for $g$. Both slab cuts truncate the line at finite affine parameter; the slab is incomplete and smoothly extendible. In the natural continuation the line is complete in both directions.

**Causal completeness of the metrics** requires more. On any compact time interval the geodesic equation bounds $|d\log(dt/d\lambda)/dt|$ by a connection bound times a bound for squared coordinate speed including time. Together with the spatial endpoint this prevents causal geodesics ending there: velocities stay bounded with $dt/d\lambda$ bounded away from zero, and the smooth ODE continues. On either tail the shift vanishes. For scale $A_{\rm tail}=1$ or $\Omega$, conserved spatial momentum $\mathbf P_{\rm tail}$ gives
$$
d\lambda/dt=A_{\rm tail}^2/\sqrt{|\mathbf P_{\rm tail}|^2+\kappa A_{\rm tail}^2},
$$
with $\kappa=1$ for unit timelike, $0$ for null (nonzero momentum). The scale is bounded below by a positive constant, so both tail integrals diverge. For these smooth time-oriented globally hyperbolic, timelike complete metrics, [7, Theorem 1] now gives **$C^0$ inextendibility**. This is not an assertion about spacelike completeness or an all-time coupled development.

**Loss of the source sign.** At $t=123.25$, put $\Omega=1-at(1-p_*)$, $\Omega'=a(p_*-1+tv_*)$, $\Omega''=a(2v_*+td_*)$. The bounds in §5.4 give $\Omega>0.87$, $|\Omega'|<0.25$, $\Omega''>1$. For either setting,
$$
G[g](k_+,k_+)=4(\Omega'/\Omega)^2-2\Omega''/\Omega<0.
$$
No positive kinetic source of the form in §5.2 can support these continued metrics, even changing the fields. Separately, at $t>124$ outside the trimmed fields the metric is flat but $H=H_0^{\rm mat}\ne0$, so the prescribed fields fail (4) directly.

On the entire complete axis $G[j]$ vanishes locally. For $k_{\rm aff}=\Omega^{-2}(N+e_1)$, $d\lambda=\Omega^2dt$, (18) gives
$$
\int_{\mathbb R}G[g](k_{\rm aff},k_{\rm aff})\,d\lambda
=\left[-2\Omega'/\Omega^3\right]_{-\infty}^{+\infty}
-2\int_{\mathbb R}\frac{(\Omega')^2}{\Omega^4}\,dt<0.
$$
The boundary term vanishes and the integral converges by the linear past and constant future. This is an average on the continuation, not on the loaded slab or with a realized positive source.

There is also a **restricted continuation obstruction**. Retain the flat future base and its full null cones, so the metric there is a smooth positive conformal multiple of that base, possibly spatially dependent. Along the continued flat ray use $t$ as base affine parameter and let $U_{\rm inv}$ be the reciprocal conformal factor on it. Null convergence gives $2U_{\rm inv}''/U_{\rm inv}\ge0$ by (18) in its conformal form. Matching the slab at 121 forces
$$
U_{\rm inv}(t)\ge\frac{1}{0.879}+\frac{a(t-121)}{0.879^2},\qquad
\int_{121}^{\infty} U_{\rm inv}^{-2}\,dt\le\frac{0.879^3}{a}=679.151439 .
$$
Thus even off, the ray cannot remain complete **within that future chart** with that sign and normalization. This neither rules out a further extension beyond the chart nor excludes other continuations changing the cones.

**If the whole launch slice stays Cauchy**, one can dispense with the future cone ansatz. On that slice take the compact round sphere $r=2000$ in either Einstein metric. At launch the shift vanishes in a neighborhood and $\Omega=1$. Its area is $4\pi\Omega^2r^2$ in chart units; the future null normals $\partial_t\pm\partial_r$ give logarithmic area expansions $2(-a\pm1/2000)<0$. With the averaged mean curvature vector $\mathbf H_{\rm sph}$ of [12, Remark 1.2(b)], its pairing with each normal is minus half the corresponding expansion, hence positive. The sphere is trapped and achronal if the slice remains Cauchy. By [12, Theorem 1.1 and Remark 1.2(a)], any time-oriented $C^2$ continuation with pointwise null convergence, a noncompact Cauchy surface and this sphere still achronal is **future null incomplete**. This conclusion does not apply to the sign-changing continuation above, to an arbitrary extension without those global hypotheses, or to the operational launch metric.

### 5.7. Relation to earlier results

Nashed and Nojiri [2, v2 §II (3), §III (14)–(22)] reconstruct a single geometry using four coordinate scalars, a $+A_{(ij)}\partial\phi^{(i)}\cdot\partial\phi^{(j)}/2-V$ term and four multipliers. Their (15) fixes each gradient contraction relative to an inverse diagonal entry; these entries are nonzero here since $|b|<1$. Equations (16)–(18) eliminate the trace, (19) identifies scalar and coordinate values and (20) specializes to vanishing multipliers. In (16)'s normalization, $2\mathcal G=M_*^2G$ and $V=0$ give $A=-M_*^2\operatorname{Ric}$. This agrees with the **minus** covariant-metric variation in v2 (3); v1 (3) printed a plus. The opposite coefficient signs accompany opposite action conventions, not opposite physical kinetic energies. We do not use their constrained fluctuation argument (21)–(22). Here the selector plateau and equality of wave gradients outside its influence permit one unconstrained positive law for four prepared configurations.

Bär [3, §1.1, Definition 5.1, Theorems 5.3 and 5.6, Corollary 5.4 (12)] gives more than a support heuristic. In the smooth globally hyperbolic $j_m$, the five rows $(d,V,Z)$ of §2 have symmetric principal matrices with Euclidean fiber metric; the least symbol eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$ is positive on the timelike covector cone containing $dt$. All initial rows vanish for a difference and the sole forcing is $-P$ in the second row. If it vanished in the true causal past at strictly intermediate times, Theorem 5.3 with base zero would give zero slice energy in that past on every earlier positive slice. Approach the tip through interior points to contradict a nonzero value. Integrating the speed bound then gives (2). This stronger causal-past argument uses the energy estimate, not just the closed supports in (12). Theorem 5.6 gives smooth existence for smooth data on a spacelike Cauchy slice; the gradient defect $Z-\nabla d$ stays zero by homogeneous transport. The independent proof in §2 serves the joint formal construction, not a new propagation principle.

Alcubierre [4, (2)–(10), (18)–(19)] uses a moving center, ADM shift $-v_s f$ and a tanh profile. The cross-term sign and Eulerian normal agree with (1); his extrinsic curvature is $-K$ in our notation, and his density is stress, including $1/(8\pi)$ for $G_{\rm N}=1$, rather than $G[j]$. Here the cutoff is stationary and the pulse finite. Low [5, (2.2), Theorem 2.4, text after Corollary 2.5 and §4 Corollary 4.1] fixes causal matter equations and compares maximal developments with agreement outside the decision region $J^+(p)\cap\Sigma$. The printed constraint sources are normal density and projected momentum, not complete scalar Cauchy data: reflections can preserve them. Switching here fails the localized **field-data** comparison; changing polarity leaves the metric unchanged. We prove no theorem on maximal developments.

This is one finite-slab reconstruction, distinct from stationary wall trace tests or cosmological residual classifications. Changing the action, prescribing a reader, or importing a complete vacuum prehistory would change the comparison. No apparatus, autonomous intervention or detector conclusion follows from such alternatives.

## 6. Formal scope and reproducibility

The locator map uses the numbered lines of [6]. The root is `Mission.positive_realized`; `Mission.one` in the same file is an intermediate conditional theorem. The definition of `Inputs` is **proved inhabited** for the selected tuple, not an assumption of the final theorem. The independent linear existence conjunct is not a nonlinear Cauchy theorem.

| Claim | `Challenge.lean` | `src/Main.lean` proof anchors |
|---|---|---|
| Pulse, projected motion, sample, coordinate tensors, prescribed law | 8–135 | same definitions; `base_actual` 1341, `trace_contract` 6839, `ric_symm` 6874 |
| Arbitrary-pair forcing comparison | 140–147, 199 | `gap_flux` 227, `current_law` 582, `weight_flux` 678, `cap_close` 793, `intrinsicComparison` 866 |
| Arbitrary real drift, smooth compact velocity | 200–204 | `exterior` 3073, `globalize` 3183, `prepare` 3429, `modes` 3786, `derivative_estimates` 3981, `mode_limit` 4055, `op_bound` 4930, `sol_of_sequence` 5352, `invert` 5574, `derive` 5969, `reconstruct` 6025, `wave` 6126 |
| Unsigned fields including plateau and radial identity | 152–177, 205–212 | `liftSmooth` 2131, `radialPDE` 2267, `H_sample` 2307, `flatInputs` 2363, `angularWave` 2682, `angularPlateau` 2772, `conformal` 2873, `seed` 2914, `PulseRoot.complete` 6137 |
| Loading, signs, common matrix positivity | 181–185, 213–216, 219–226 | `local_common` 1021, `ld_split` 1417, `loaded_all` 1494, `compact_inputs` 6520, `small_shift` 6913, `coercive` 6951, `entry_bound` 7026, `adaptive` 7097, `PulsePositive.realized` 7125 |
| Clock, arrival, transfer and lower estimate | 217–218, 227–240 | `uniform_pull` 1164, `tr_no_source` 1611, `transfer` 1626, `co_channel` 1666, `one` 1840, `signal` 6068, `clock` 6096, final assembly 7170–7238 |

The earlier [8, Challenge 266–310, Main 1842–1960] proves comparison independently but assumes `Inputs` and positive magnitudes for its mission part. The definitions from `Pulse` through `Loaded` agree modulo comments and whitespace. Its example of changing an arbitrary extension without changing the slab is not nonuniqueness on the slab. Its illustrative parameters are not the positivity witness. In [6] `PulseRoot.wave` constructs the cutoff wave, `complete` supplies the inputs, and `realized` chooses one small drift, trims the fields and fixes the pair before `positive_realized` invokes the conditional lemma. The general mixed bound is not re-exported by this root. Neither receipt certifies (15)–(21), the rider, metric extensions, or a detector.

| Project / root | Ordered evidence: attempt → plain receipt | SHA-256: frozen challenge, then submitted Main |
|---|---|---|
| `intrinsic-causal-mission` / `Mission.one` | 195 error, 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`<br>`c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| `positive-pulse-realization` / `Mission.positive_realized` | 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`<br>`95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

**Evidence boundary.** Attempts are the historical sequence reported in [9, 10], not public failed-submission files. Each exported plain receipt records accepted, exit 0, `nanoda` and `lean-default`. The corresponding `comparator.json` compares `Challenge` against `Main` for that root only, allowing `propext`, `Classical.choice`, `Quot.sound`. The `sorry` in a challenge is a specification hole, not its proof. Both toolchains are Lean `v4.35.0`. The two manifests have identical package records for Mathlib and eight transitive dependencies. Mathlib `inputRev` is `v4.35.0`, but the Lake request, resolved `rev` and reported export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`. This explains the different pin forms, not the contents of a historical build cache. The manifest warning still needs reconciliation in a clean replay [11].

**Ordered record.** The public [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) precedes the [first draft and both reports](https://github.com/benbromhead/alcubierre_metric/tree/a1d557c745da75adde325e13337354989fd598c7/research/papers), which entered the public history together. At the [pinned public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research), both projects' seven exported inputs, `SHA256SUMS` and `receipts.json` matched the local exports byte for byte by SHA-256. Each input matched its receipt map. The public draft and report hashes also matched:

| Before this revision | SHA-256 |
|---|---|
| R21 v1 | `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc` |
| Correctness [9] | `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6` |
| Physical relevance [10] | `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14` |

This revision distinguishes launch, response and rider (§§1–3, 5.1; M1, M3), normalizations and notation (§§1–5; M4, P5), on-shell matter and costs (§§5.2–5.5; M2, P1, P3), continuation (§5.6; P2), prior results (§5.7; M5, P4) and evidence (§6; M6, P6–7). The two archived runnable calculations [9, 10] check particular metric jets, not every point or this revision's new axial and sufficient bounds. Both reports requested revision; neither clears these bytes. Public static inputs are not independent replay. The full internal attempt history and historical checkouts are not replayable from these exports. No new proof job is claimed. Separate correctness and physical-relevance checks with independent calculations on the same revised digest, independent clean replay with actual dependency checkouts and warning reconciliation, and **human QFT-on-curved-spacetime specialist review before submission** remain required.

## References

1. Mathlib, [SmoothTransition, definitions of `expNegInvGlue` and `Real.smoothTransition`](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
2. G. G. L. Nashed and S. Nojiri, [General geometry realized by four-scalar model and application to $f(Q)$ gravity](https://arxiv.org/html/2402.12860v2#S3), v2 §III (14)–(22); §II (3) in [v2](https://arxiv.org/html/2402.12860v2#S2.E3) and [v1](https://arxiv.org/html/2402.12860v1#S2.E3).
3. C. Bär, [Green-hyperbolic operators on globally hyperbolic spacetimes](https://arxiv.org/pdf/1310.0738v2#page=19), §1.1, §§5.1–5.5, especially [Theorem 5.3](https://arxiv.org/pdf/1310.0738v2#page=20).
4. M. Alcubierre, [The warp drive: hyper-fast travel within general relativity](https://arxiv.org/pdf/gr-qc/0009013#page=4), pp. 4–5, 8.
5. R. J. Low, [Speed limits in general relativity](https://arxiv.org/pdf/gr-qc/9812067v1#page=5), §§2, 4.
6. [Positive pulse specification](../proofs/positive-pulse-realization/Challenge.lean#L198-L240), [proof](../proofs/positive-pulse-realization/src/Main.lean#L7170-L7238), [receipt 177 and input hashes](../proofs/positive-pulse-realization/receipts.json), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [Lake request](../proofs/positive-pulse-realization/lakefile.toml), [toolchain](../proofs/positive-pulse-realization/lean-toolchain), [comparator](../proofs/positive-pulse-realization/comparator.json).
7. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/html/1704.00353v4#S1), Theorem 1.
8. [Intrinsic comparison specification](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [proof](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960), [receipt 162 and input hashes](../proofs/intrinsic-causal-mission/receipts.json), [manifest](../proofs/intrinsic-causal-mission/lake-manifest.json), [Lake request](../proofs/intrinsic-causal-mission/lakefile.toml), [toolchain](../proofs/intrinsic-causal-mission/lean-toolchain), [comparator](../proofs/intrinsic-causal-mission/comparator.json).
9. [Correctness report on v1](positive-pulse-realization.review.md), “Additional necessary bounds” and [coordinate-jet calculation](positive-pulse-realization.review.md#independent-runnable-calculation).
10. [Physical relevance report on v1](positive-pulse-realization.review2.md), “How small is this witness?”, “What happens at the cuts?” and [independent calculation](positive-pulse-realization.review2.md#attached-independent-calculation).
11. [Archive procedure and provenance limits](../proofs.md#what-the-archive-establishes).
12. M. Kunzinger, R. Steinbauer and J. A. Vickers, [The Penrose singularity theorem in regularity $C^{1,1}$](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1), Theorem 1.1 and Remark 1.2(a)–(b).
