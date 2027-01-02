# One positive kinetic law for a pulsed shift and four signed loadings

## Abstract

One positive six-scalar kinetic law admits two shift settings and both signs of a probe on $(-1,121)\times\mathbb R^3$. Four material fields equal the coordinates. A selector and a probe start at zero with disjoint velocity supports; only the probe's **launch velocity** is required to be radial. The proof constructs the waves and encodes both curvature profiles and both unsigned probe gradients in a single material matrix, positive on the whole target. For conformal slope $-10^{-3}$, drift $\mu>0$, packet radius $\rho=\mu/10^4$ and one existential positive pair $h,\epsilon$ fixed before either sign, the on reading at $120-\mu$ has magnitude at least $\epsilon e^{-4/3}\rho^2/1920$. The off reading vanishes from launch through $120-\mu/2$.

Analytically, every joint tuple requires $\mu<7.2\times10^{-8}$ and on-point magnitude below $5.05\times10^{-29}$ in these field units. The entrywise curvature budget requires $\mu<2.25\times10^{-9}$. With the specified selector extension and final trim, the common-bound recipe (12) limits the magnitude to below $4.72\times10^{-36}$ because of a derivative **outside** the slab. Separate bounds permit $h=10^{-22}$ and $\epsilon=10^{-5}$ for $0<\mu\le1.9\times10^{-12}$. At $\mu=5\times10^{-13}$ this gives a point magnitude between $3.43\times10^{-42}$ and $1.92\times10^{-41}$.

For this drift, a pulse of $3\times10^{17}$ operational Planck times gives launch radius 15 Planck lengths. Both example laws pass the listed amplitude and central derivative tests at 1%, but fail an additional field-space curvature test at inverse launch radius. The maximum **absolute sectional curvature** over target planes at each point of the launch ball is the larger of the absolute time–radial curvature and a tilted-plane magnitude. At $8\times10^{17}$ and $6\times10^{34}$ Planck times respectively the common and separate examples pass two sampled planes yet fail on another shell (about 3.65% and 2.37%). At $1.7\times10^{18}$ and $10^{35}$ respectively they pass throughout the ball **at launch**, yet a spatial plane at its center gives about 19.46% and 17.89% at $t=\rho\sqrt{4/5}$. Increasing the durations to $8\times10^{18}$ and $4.4\times10^{35}$ suffices on every plane over the same ball for $|t|\le\rho$. This is not a whole-slab or quantum validity test. Uniform relative derivative tests still fail near the edges.

Without a physical radius or target-curvature constraint the on-point supremum over joint laws at each drift has order $\mu^2$. Imposing the 1% amplitude, central derivative and all-plane curvature tests gives sharp order $\mu^3$ at each fixed launch radius above $\sqrt{800\pi/3}$ Planck lengths; at or below this floor no positive loading works. The order holds for the launch and short-cylinder tests alike, but at radius 40 the limiting optimal $\epsilon/\rho$ falls from about $2.14\times10^{-6}$ to $2.58\times10^{-7}$. As the radius approaches the floor the cylinder optimum vanishes like the square root of the excess curvature budget. Its first relative correction changes sign if only $0\le t\le\rho$ is tested. The reading orders hold also for nonnegative normalized averages in a shrinking chart aperture of radius $\rho/4$.

For a fixed smooth operational-time average in $119.5<T<120.5$ within radius $0.1$ of the receiver, the on-minus-off difference is $O(\epsilon\mu^4)$. This order is sharp, but averaging can erase the setting difference without erasing polarity. For a window equal to $T+\sin(20\pi T)$ over both packets, one spatial probability measure cancelling along drifts tending to zero needs outer radius at least $0.05$. Equality requires exactly a boundary-sphere law with uniform longitudinal projection, not necessarily spherical symmetry. For one prescribed $0<\mu<7.2\times10^{-8}$ the minimum instead lies in $(0.0249978,0.024998)$. Only a forward point mass attains it; smooth densities approach it. A new reading at that point at the on packet center cannot return to the receiver by time 120. These refinements are analytical, not formal theorem outputs.

The specified selector already shows the setting at the receiver by time 11, before the shift begins at 100. The Einstein-frame exterior has infinite integrated energy and the specified causally complete metric continuation loses null convergence. The earlier probe value is neither a detector output nor a passenger arrival.

## 1. Statement and conventions

Use $(-+++)$, $R^k{}_{ij\iota}=\partial_j\Gamma^k_{i\iota}-\partial_\iota\Gamma^k_{ij}+\Gamma^k_{j\kappa}\Gamma^\kappa_{i\iota}-\Gamma^k_{\iota\kappa}\Gamma^\kappa_{ij}$ and $\operatorname{Ric}_{i\iota}=R^k{}_{ik\iota}$. Coordinates and field values are dimensionless; §5 restores units. Spatial norms are Euclidean. The marks are fixed in these coordinates, not in an asymptotic reference frame.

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
| $i,j,k,\iota,\kappa$; $\alpha,\beta$; $e_\alpha$ | spacetime indices $0,\ldots,3$; spatial indices $1,2,3$; spatial coordinate basis |
| $\eta,\nabla_\perp,\Delta_\perp$ | $j_0$, $(\partial_y,\partial_z)$ and $\partial_y^2+\partial_z^2$ |
| $w,J,\mathcal D,R$ | intermediate time, scalar drift increment, accumulated path drift and nonnegative launch-ball radius |
| $X_{\rm L},\delta_{\rm L},\delta_{\rm R},\mathcal C,W$ | moving left endpoint coordinate, positive left and right overshoots, squared-distance gap and weight (§2) |
| $S,v,\gamma,\tau$ | smooth step, unsigned radial launch velocity, selector gate and time window |
| $l,\varpi,\nu$ | integer Sobolev grade, radial integration variable and averaging variable in (8) |
| $T,\mathbf X,t_+,\delta_{\rm obs}$ | sample time and position, on point time $120-\mu$ and aperture radius |
| $\Pi,\mathfrak c_n,\mathfrak w,Z_{\mathfrak w},\mathfrak J_\rho,\Delta_{\mathfrak w}$ | packet kernel and moments, fixed time weight and its integral, scaled time reading and polarity-corrected setting difference (§5.8) |
| $\mathbf y,\mathfrak p,\mathsf k,\mathfrak A_\rho$ | displacement from $B$, its probability law, angular frequency and packet cosine moment (§5.9) |
| $R_{\rm sh},R_\star,\mathsf u$ | averaging sphere radius, first zero radius and longitudinal direction cosine |
| $\mathfrak G,\mathfrak H$ | entire sinc series in the squared argument and its spatial average along the axis |
| $d_\pm,\mathfrak f,\mathsf R,\mathfrak q_\mu,\mathsf R_\mu$ | on/off distances, oscillatory factor, trial aperture radius, forward mean slope and first contact radius (§§5.8–5.9) |
| $\delta,C,t_c$ | sufficient drift tolerance, whole-target first-derivative bound and selector taper time |
| $A_v,M_v,\mathcal I_v$ | odd radial integrand in (8), maximum of its absolute derivative and dimensionless point integral in §5.4 |
| $y_b,t_b,c_b$ | ordinate, time and seed-cap midpoint for the final-trim test |
| $\widetilde q,\widetilde u_s,\mathcal Y_s,M$ | pre-trim selector and probes, probe derivative rows and shift derivative bound in §5.4 |
| $\lambda_{\rm w},E_{\lambda_{\rm w}},\lambda$ | spatial derivative weight, weighted energy norm and geodesic affine parameter |
| $K,O,\theta,\omega$ | normal deformation, frame rotation, $\operatorname{tr}K$ and $\log\Omega$ |
| $\mathcal H,\mathcal P,T_E,\mathcal B_E$ | full target matrix, kinetic pullback, Einstein-frame kinetic stress and specified Einstein residual |
| $L,\ell_P,M_*,\mathscr L,\zeta,E_\psi$ | chart length unit, Planck length, reduced Planck mass, $L/\ell_P$, dimensionless tolerance and launch probe energy |
| $v_{\rm h},v_{\rm h,x},D_{\rm h}$ | unsigned launch speed at the forward half-radius point, its axial derivative and the material time entry there |
| $\mathcal K,\mathcal K_{ij},\Xi_{ij},\mathcal K_{\max}$ | dimensionless target sectional curvature, its material coordinate samples, their canonical tests at inverse radius and maximum absolute curvature over the launch ball and all planes |
| $P_{\rm L},\mathscr B,\delta_{\rm K},k_{\rm L}$ | physical launch radius in Planck lengths, 1% curvature budget, excess over $1/3$ and loading ratio $\epsilon/\rho$ |
| $w_{\rm g},T_{\rm g},E_0,E_r,E_\perp$ | auxiliary graph coordinate, rescaled material time and unit target vectors along material time, radius and a transverse or probe direction |
| $D_{\rm L},b_{\rm L},c_{\rm L},d_{\rm L}$ | launch material time entry, spatial curvature magnitude, common normal curvature magnitude and mixed second fundamental form magnitude in (21c) |
| $z_v,W_v,z_{\rm pk},W_{\rm pk},Z_v$ | reciprocal packet argument (§5.4), scaled launch gradient, its maximizing argument and maximum, and maximum of $vW_v$ |
| $k_0,\lambda_{\rm K},\lambda_0,C_{\rm tilt},\nu_{\rm K},\vartheta_{\rm K}$ | limiting mixed-plane ratio at the floor, limiting scaled excess, crossover value, tilted correction, second-order budget coefficient and trial relative slope in (21g–h) |
| $\theta_{\rm c},\mathbf r_{\rm c},\varsigma,\mathcal K_{\rm c}$ | packet-scaled time and offset from $A$, sign of the selected center time, maximum absolute sectional curvature on the tested cylinder |
| $J_{\rm c},z_{\rm c},M_{\rm c},\theta_*,V_{\rm c}$ | scaled odd packet function, reciprocal argument, peak absolute second derivative, positive peak time and first derivative there |
| $\mathbf l_{\rm c},\mathbf p_{\rm c},G_{\rm c},\alpha_{\rm g},B_{\rm c},\mathsf S_{\rm c}$ | angular vector, graph gradient, unscaled induced metric, normalizing factor, scaled Hessian and scaled shape matrix in (21i) |
| $k_{\rm c},C_{\rm c},Q_{\rm c},b_{\rm c}$ | leading cylinder loading ratio, first correction magnitude, center gradient coefficient and its product with $k_{\rm c}^2$ |
| $X_{\rm c},T_{\rm c}$ | normalized signed spatial and time eigenvalues at a center in (21m) |

A `Pulse` is a smooth nondecreasing $I$ equal to 0 for $t\le100$ and 1 for $t\ge101$, and a smooth $f$ on the real line valued in $[0,1]$ on nonnegative radii, equal to 1 for $0\le r\le17$ and 0 from 18. No monotonicity of $f$ is required. Put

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
3. **Joint realization [6, Challenge 205–240].** There exists one tuple (3) with the data below, $h,\epsilon,F>0$ and $H$ of (11) positive definite at every $(p,c)$. It satisfies (4) for **all four** sign pairs, the launch and mark calibrations, the clock identity (14), the two point minima and off-ball exclusion in §3, (9), both strict on signs, the **lower** bound in (10) and off silence for $0\le t\le120-\mu/2$. Neither a wave nor positivity is assumed. The packet construction, general path bound and choice (12) explain the proof; the upper bound, response infima, finite aperture, numerical loading, scale tests and physical conclusions are not clauses of this root.

For the third part use $E(u)=e^{-1/u}$ for $u>0$ and zero otherwise, and $S(u)=E(u)/(E(u)+E(1-u))$ [1]. Set

$$
\begin{aligned}
I(t)&=S(t-100),& f(r)&=1-S(r-17),\\
\Omega(t)&=1-atS(124-t),& a&=1/1000,\\
v(\varpi)&=E(1-\varpi^2/\rho^2),&\rho&=\mu/10000,\\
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

Indeed $N_mV=\operatorname{div} Z-b_xV-P$ and $N_m Z=\nabla V-Z_1\nabla b$. At time $0\le w\le T$ let $\mathcal I_w$ be the segment from $\mathbf X-m(I(T)-I(w))e_1$ to $\mathbf X$. With $[u]_+=\max(u,0)$ put

$$
\begin{aligned}
X_{\rm L}(w)&=X_1-m(I(T)-I(w)),&
\delta_{\rm L}&=[X_{\rm L}-Y_1]_+,\qquad \delta_{\rm R}=[Y_1-X_1]_+,\\
\mathcal C&=(T-w)^2-\operatorname{dist}(\mathbf Y,\mathcal I_w)^2,&
W&=[\mathcal C]_+^2 .
\end{aligned}
$$

The squared distance is $\delta_{\rm L}^2+\delta_{\rm R}^2+\sum_{\alpha=2}^3(Y_\alpha-X_\alpha)^2$ since $X_{\rm L}\le X_1$. Along $N_m=\partial_w+b\partial_{Y_1}$ we have $N_m X_{\rm L}=mI'(w)$, $N_m Y_1=b$, $N_m X_1=0$. Thus the **active positive distances** have derivatives $mI'(w)-b$ on the left and $b$ on the right, both nonnegative by the pulse bounds. The signs $b-mI'(w),-b$ belong to the inward signed offsets $Y_1-X_{\rm L},X_1-Y_1$, not to these distances [30, §1; 31, §1; 32]. An inactive distance is locally zero off the switch. At a switch we differentiate the square, not the positive part: $([u]_+^2)'=2[u]_+$ even at zero. Hence everywhere, including for a collapsed segment,

$$
N_m\mathcal C=-2(T-w)-2\delta_{\rm L}(mI'(w)-b)-2\delta_{\rm R}b
\le-2(T-w).
\tag{5a}
$$

Since the two overshoots cannot both be positive, $|\nabla_{\mathbf Y}\mathcal C|=2\operatorname{dist}(\mathbf Y,\mathcal I_w)<2(T-w)$ when $\mathcal C>0$. There $|VZ|\le\mathcal E$ gives
$dW(\mathcal J)=2\mathcal C(\mathcal E N_m\mathcal C-VZ\cdot\nabla_{\mathbf Y}\mathcal C)\le0$.
Elsewhere $dW=0$ by the same squared positive-part rule [6, Main 193–231, 678–708].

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

Here $\mathbf n_{\rm sph}$ is a unit direction. At $t=0$ the displacement is zero and the velocity is $V_a$. Use polar axis $y$. For $t\ne0$, $(\Delta-\partial_t^2)(t V_a(\mathbf x+t\mathbf n_{\rm sph}))=t^{-1}\Delta_{\mathbb S^2}V_a(\mathbf x+t\mathbf n_{\rm sph})$; the polar boundary term vanishes by the sine factor and the azimuthal terms cancel by periodicity. Smooth differentiation covers $t=0$. On the slab $\Omega''=0$, so the density wave operator on $q$ is $\Omega D_0(\Omega q)$. On the specified plateau $r+t<165$; the radial cutoff is one throughout the integral. The angular average **times $t$** reduces to $[P_a(y+t)-P_a(y-t)]/2=1-at$ since $y+t>56$, $y-t<-56$. Thus a free, spatially separated seed produces the required constant region.

**Flat packet.** Before the support trim of §4 define $A_v(\varpi)=\varpi v(|\varpi|)$ and

$$
U(t,\mathbf x)=\frac12\int_{-1}^1 A_v(t+\nu d_A)\,d\nu.
\tag{8}
$$

The integrand uses a smooth odd function. The result is even in $d_A$ and lifts smoothly through the center: for a smooth even profile $Q$, $Q_{\varpi}/\varpi=\int_0^1 Q_{\varpi\varpi}(t,\nu\varpi)\,d\nu$ extends smoothly and evenly, so spatial differentiation can be iterated. Multiplication by $2d_A$ gives a difference of values of the even primitive of $A_v$ at $t\pm d_A$. This proves the radial wave equation off the center and then everywhere by continuity. Oddness gives zero displacement; integrating $A_v'$ gives initial velocity $v(d_A)$. Use $u_-=U$ and construct $u_+$ by (6). Equation (8) remains valid on the slab, not for the final trimmed $U$ at all times. Subscripts $+,-$ on the probes refer to setting, **not** probe polarity.

**Transfer, not a global translation.** Compare $u_s$ with $U(t,\mathbf x-m_s I(t)e_1)$. The latter has the same data and solves (1) with spatial cutoff replaced by 1, by the chain rule. A difference at $(T,B)$ through time 120 would, by (2), force a nonzero cutoff residual of this translate at $(w,x,y,z)$. Local agreement of the two operators requires such a point to have $100\le w\le101$ and $r\ge17$. The flat integral is zero on an open neighborhood outside its forward reach. Thus, with $\Delta_{\rm in}=m_s I(w)$, one must have

$$
(x+100-\Delta_{\rm in})^2+y^2+z^2\le(w+\rho)^2,\qquad
(20-x-J)^2+y^2+z^2\le(T-w)^2.
$$

But $\Delta_{\rm in},J\le1$, $\rho<1/2$ imply $-1\le x\le5/2$ and $y^2+z^2\le400-(33/2)^2$. Hence $r^2\le134<17^2$, a contradiction. The receiver equality follows without assuming any receiver-specific mismatch principle. For $0<t\le120$, write $d_s(t)=120-m_s I(t)>0$. Then

$$
\psi(t,B)=\frac{\sigma\epsilon}{2d_s(t)}
\int_{|d_s(t)-t|}^{d_s(t)+t} \varpi v(\varpi)\,d\varpi.\tag{9}
$$

At $t=0$ use the data, not a quotient involving time. At the on point time $t_+=120-\mu$, $d_+(t_+)=t_+$. Integrate over $[0,\rho/2]$, where $v\ge e^{-4/3}$, and use $2t_+\le240$. Conversely $v\le e^{-1}$ and the integral stops contributing at $\rho$. Thus on setting

$$
\frac{\epsilon e^{-4/3}\rho^2}{1920}\le\sigma\psi(t_+,B)
\le\frac{\epsilon e^{-1}\rho^2}{4(120-\mu)}.
\tag{10}
$$

Only the lower inequality is in [6]. The formal sample uses $t/(2d_s t)$, canceled only for $t,d_s>0$. From launch, the off reading at $B$ stays zero through $120-\mu/2$: for positive times in that interval the lower limit exceeds $\rho$. In either setting (9) gives the **infimum** of nonzero response times $t\ge0$ as $120-m_s-\rho$. Contact has zero value; $v>0$ in the interior gives nonzero values immediately afterwards. These mark claims do not cover negative times. In particular $u_+$ is not radial about $A$: at $t_+$ it is nonzero at $B$ but zero at $(-220,0,0)$, also at distance 120 from $A$, by local agreement with $u_-$ there (§4).

**Finite aperture (analytical) [13, §5; 14, §4; 15].** For $0\le\delta_{\rm obs}\le\mu$ consider the closed region
$$
\mathcal A_{\rm obs}=\{(T,\mathbf X): |T-t_+|+\|\mathbf X-B\|\le\delta_{\rm obs}\}.
$$
Here $118\le T\le120$. A mismatch would give the same incoming inequality and a witness $\mathbf Y=(x,y,z)$ with
$$
\|B-\mathbf Y-Je_1\|\le\|B-\mathbf X\|+T-w\le t_++\delta_{\rm obs}-w\le120-w.
$$
The preceding $r^2\le134$ contradiction therefore applies even on the boundary. Since $I(T)=1$, (9) holds there with $t=T$ and distance $d_{s,\mathbf X}=\|\mathbf X-A-m_s e_1\|$ in place of $d_s(t)$. This distance is positive and the upper integration endpoint exceeds $\rho$. Thus $\sigma\psi>0$ exactly when $|d_{s,\mathbf X}-T|<\rho$. On, $|d_{+,\mathbf X}-T|\le\delta_{\rm obs}$; off, $d_{-,\mathbf X}-T\ge\mu-\delta_{\rm obs}$. Both bounds are attained at $(t_++\delta_{\rm obs},B)$. Consequently:

- The on reading has strict signed positivity **everywhere** iff $\delta_{\rm obs}<\rho$. At equality the last point has zero reading.
- The off reading vanishes **everywhere** iff $\delta_{\rm obs}\le\mu-\rho$. Equality gives zero at contact, whereas the full radius $\mu$ includes a nonzero off reading.

If $\delta_{\rm obs}\le\rho/4$, then $d_{+,\mathbf X}\le120$. Integrating just over $[\rho/4,\rho/2]$, with first moment $3\rho^2/32$ before weighting by $v$, gives for any nonnegative probability measure $\mathfrak m$ supported in $\mathcal A_{\rm obs}$
$$
\sigma\int\psi_{\rm on}\,d\mathfrak m\ \ge\ \frac{\epsilon e^{-4/3}\rho^2}{2560},
\qquad \int\psi_{\rm off}\,d\mathfrak m=0.\tag{10a}
$$
Here the subscripts select the setting at fixed polarity. For the same measure the on readings of the two polarities differ by at least twice the bound. At radius zero a point mass works, not a smooth normalized volume density. The sharp thresholds concern pointwise statements throughout the aperture, not necessary conditions on a particular average. No signed-weight, detector or noise model is assumed.

**Independent arrival test.** For $R\ge0$, `Mixed` uses continuous longitudinal position, transverse radius and cumulative drift $\mathcal D$ starting at zero drift. The projected endpoints are in the closed launch ball of radius $R$ about $A$ and at $B$, respectively. On every subinterval $0\le\Delta\mathcal D\le m\Delta I$, with upper equality on core intervals. The projected displacement minus $\Delta\mathcal D\,e_1$ has norm at most the elapsed time. `arrivals` additionally requires $\mathcal D'=b_m$ along the path at interior times.

**For $m\ge0$**, actual future causal curves with these endpoints project to such paths: integrate $|d\mathbf x/dt-b_m e_1|\le1$ with $\mathcal D(t)=\int_0^t b_m(w,\mathbf x(w))\,dw$ and use the reverse triangle inequality on transverse radii. This does not turn (2) into a path construction. Nor does the real-drift wave existence clause extend this projection to negative drift. For $m=-1/2$ the axial curve $x=-100+t-I(t)/2$ stays in the core during the pulse, is null and arrives at $120.5$. But `Mixed` would require $0\le\Delta\mathcal D\le-1/2$ on $[100,101]$ [16, §2].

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

Estimate (13) explains simultaneous `PosDef`, even off the loaded graphs. On the slab $0.879<\Omega<1.001$, so $F$ has infimum $1/1.001^2$ there. The full matrix has minimum eigenvalue $h$ for this recipe, attained in the selector direction, since $h\le a^2/32<a^2/(2\cdot1.001^2)$. Over the **whole target** the infimum is zero: $F\to0$ as $t\to-\infty$. The formal argument requires no numerical $\delta$ or $C$. Section 5.4 bounds both analytically for a specified extension. There is no uniform positive lower guarantee for $\mu$ or $\epsilon$.

## 5. What the four solutions imply

Except for the marked clock and data clauses, this section gives analytical consequences and limitations, not additional verified roots.

### 5.1. The observer, the decision and the rider

Both operational metrics equal Minkowski on the launch slice and at each mark for all time. At fixed setting the velocities at $A$ are $\pm\epsilon/e$. The probe sign changes the Cauchy data only inside the launch ball. It changes a signed scalar reading but neither the quadratic stress nor the geometry. A stress-only reader cannot distinguish the two signs. This ideal binary choice is not an intervention after an identical past.

Changing **setting** reverses the selector velocity even at $(0,20,0)$ in space, over 100 units from $A$ and only $20\sqrt2$ light-travel units from $B$ before the pulse. The two settings share the launch stress by (4), but not the full scalar data. For the seed (7) we can say more than causal accessibility [17, §2]. At $B$ every averaging sphere for $0\le t<121$ lies within radius $20+t<141$, where the radial taper is one. The final trim is one there too. Integration in polar cosine about the $y$ axis gives
$$
\Omega q(t,B)=\tfrac12[P_a(t)-P_a(-t)]=(1-at)S(t-10),
\qquad \chi(t,B)=s S(t-10).
$$
Thus the selector distinguishes the settings for $10<t<11$ and equals $s$ from 11 to the cut. At $A$ the same formula holds at least through time 89 since $100+89=189$. This uses the chosen seed, not just the `Inputs` plateau, and gives no advance reading of the probe polarity. Neither the selector switch nor the two precomputed profiles in the action implement a late command confined to the sender. No independent clock synchronization, prelaunch round trip, vacuum reference experiment, polarity-sensitive detector or noise margin is provided.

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
Here $d\omega^2=d\omega\otimes d\omega$; the Hessian blocks are $\omega'',0,-\omega' K$ and $\Box_{j_m}\omega=-\omega''-\theta\omega'$. The normal correction is $-3\omega''-\theta\omega'$, the mixed correction zero. In the affine band the spatial correction is $2\omega'K+(a^2/\Omega^2+\theta\omega')\mathrm{Id}$. To recover coordinate entries substitute $\partial_t=N-b e_1$ **before** taking differences of matrices for different shifts. Independent coordinate-jet calculations for specific events are archived in [9, 10]; [13, §7; 14, §6] give runnable polynomial comparisons of all 16 entries of (16)–(18) for general shift jets and time-only scale. Two further reproducible reductions use coordinate differentiation [16, §8] and the orthonormal-frame brackets including the commutator term [17, §7]. They separate terms linear in second derivatives from terms quadratic in first derivatives by polarization, not by fitting at the wall samples.

At $t=100.5$, $(x,y,z)=(0,17.5,0)$, the on values are $b=\mu$, $b_x=0$, $b_y=-4\mu$, $\Delta_\perp b=-8\mu/35$. For $k_+=N+e_1$,
$$
G[j_\mu]_{NN}=-4\mu^2,\qquad
G[j_\mu](k_+,k_+)=-16\mu^2-8\mu/35,\qquad
G[g_\mu](k_+,k_+)=4a^2/\Omega^2-16\mu^2-8\mu/35>0.
\tag{19}
$$
The same vector is null for both metrics; for the Einstein unit-time normalization divide the last expression by $\Omega^2$. Strict positivity follows from (4) and invertible $d\Phi$; dropping the quadratic cost gives only $\mu<35a^2/(2\Omega^2)<2.17\times10^{-5}$, weaker than §5.4. These are exact local values, not global extrema. Operational null convergence fails pointwise, not necessarily in average.

For the specified fields define the residual $\mathcal B_E=G[g]-T_E/M_*^2$, with contractions and stress taken in $g$.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $T_E$ and each of the three kinetic block stresses in $g$, slab and evaluated off shell on the continuation | yes | yes | yes | yes |
| $G[g_0],G[g_\mu]$, slab | yes | yes | yes | yes |
| $G[j_0]$, slab and natural continuation | yes | yes | yes | yes |
| $G[j_\mu]$, slab and natural continuation | no | no | no | no |
| $G[g_0],G[g_\mu]$, natural all-time continuation (§5.6) | no | no | no | no |
| $\mathcal B_E$, either loaded slab (identically zero) | yes | yes | yes | yes |
| $\mathcal B_E$, prescribed fields on either natural continuation | no | no | no | no |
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
The last bound uses the rational estimates above and $0.899<o<1$. First $\mu<1/2$ and positivity imply $\mu<a^2/5.9<2\times10^{-7}$, then $B_{\rm w}>13.89$. Any joint witness requires $\mu B_{\rm w}<a^2$; the §4 curvature budget requires $\mu B_{\rm w}\le a^2/32$. The following strict ceilings use these two drift tests and the separate loading tests below. They are not sufficient conditions.

| Scope | Drift $\mu$ | Radius $\rho$ | On magnitude at $t_+,B$ |
|---|---:|---:|---:|
| Every joint tuple of [6], off-packet test | $7.2\times10^{-8}$ | $7.2\times10^{-12}$ | $5.05\times10^{-29}$ |
| §4 entry budget and (12), using only the launch data of (7) for the selector test | $2.25\times10^{-9}$ | $2.25\times10^{-13}$ | $3.14\times10^{-33}$ |
| Same recipe, (7) at all times before the §4 trim, origin test | $2.25\times10^{-9}$ | $2.25\times10^{-13}$ | $1.13\times10^{-35}$ |
| Same recipe and extension, final-trim test | $2.25\times10^{-9}$ | $2.25\times10^{-13}$ | $4.72\times10^{-36}$ |

**Exact off-packet test [16, §4; 19; 20].** For every joint tuple, flat comparison identifies $u_-$ with $U$ through time 120. Equation (8) follows on this strip from the same data and flat equation, including at $d_A=0$ by continuity; we never differentiate a zero-radius quotient. Let brackets denote uniform averaging in $\nu\in[-1,1]$ and put $J_v=A_v'(t+\nu d_A)$. Then $U_t=\langle J_v\rangle$, $U_{d_A}=\langle\nu J_v\rangle$. Projection onto the orthonormal pair $1,\sqrt3\nu$ gives
$$
U_t^2+3|\nabla U|^2\le\langle J_v^2\rangle\le M_v^2,\qquad M_v=\|A_v'\|_\infty .
$$
The gradient vanishes at the center. For $|\varpi|<\rho$ put $z_v=(1-\varpi^2/\rho^2)^{-1}$. Then $A_v'=(1+2z_v-2z_v^2)e^{-z_v}$, whose derivative in $z_v$ is $(2z_v^2-6z_v+1)e^{-z_v}$. The sole interior stationary point $z_0=(3+\sqrt7)/2$ gives
$$
M_v=(2z_0^2-2z_0-1)e^{-z_0}>0.5522>1/e,
$$
larger than both endpoint magnitudes. Indeed $2.822875<z_0<2.822876$ and $e^{2.822876}<16.826$ by summing through degree 14 and bounding the tail by term 15 divided by $1-2.822876/16$. Equality in the norm bound occurs at $A$, $t=\rho\sqrt{1-1/z_0}$. The earlier center test $z_v=3$ gives $-11e^{-3}$, not the extremum.

Conjugating by the inverse square root of $a^2\operatorname{diag}(3,1,1,1)$ shows that subtracting $\epsilon^2dU^2$ alone leaves a positive definite matrix throughout $0\le t\le120$ **iff** $\epsilon M_v<\sqrt3 a$. The scaled off material block in (4) subtracts also $h\Omega^2dq^2$. Thus $\epsilon<\sqrt3 a/M_v<0.003137$ is **necessary**, not sufficient for that block, much less for the joint law.

Substitution $u=1-\varpi^2/\rho^2$ in (9) gives
$$
|\psi(t_+,B)|=\frac{\epsilon\rho^2\mathcal I_v}{4(120-\mu)},\qquad
\mathcal I_v=\int_0^1 e^{-1/u}\,du<0.14887 .
$$
For a reproducible upper bound use the increasing integrand's right sum with 500 cells. At endpoint $n/500$ bound the exponential by the reciprocal of the degree-14 Taylor sum for $e^{500/n}$, then round **up**. In integer arithmetic set
$$
Q_{\rm sum}(n)=\sum_{p'=0}^{14}\frac{14!}{p'!}500^{p'} n^{14-p'},\qquad
\sum_{n=1}^{500}\left\lceil\frac{10^{12}\,14!\,n^{14}}{Q_{\rm sum}(n)}\right\rceil
=74432024105890 .
$$
Divide by $500\cdot10^{12}$; this bounds the integral, not just a quadrature approximation. With $\rho<7.2\times10^{-12}$ and $120-\mu>119.99$ this gives the first row. It is the off rank-one test that is sharp, not the joint point ceiling.

**Launch versus whole-target cost [13, §3; 15].** At launch at $A$, $H_{00}>0$ forces $(\epsilon/e)^2<3a^2$. For (12), the selector velocity from (7) at spatial $(0,10.5,0)$ gives $C\ge2(1-10.5a)-a/2=1.9785$, hence $h<6.36\times10^{-9}$ and $\epsilon<8\times10^{-5}$. Neither uses the selector's later evolution.

Now fix (7) also outside the required strip and use exactly the trim in §4. At the spatial origin near $t_c=\sqrt{190^2-1/2}$, $\Omega$ and the trim are one. Every sphere direction sees the same factor $S(190^2-t^2)$; the mean of $P_a'$ over polar cosine is $[P_a(t)-P_a(-t)]/(2t)=(1-at)/t$. Therefore
$$
q(t,0)=(1-at)S(190^2-t^2),\qquad
|q_t(t_c,0)|=a/2+4t_c(1-at_c)>615,
$$
since $189.99<t_c<190$. The time window $\tau$ in (11) does **not** multiply the gradient subtractions [6, Challenge 106–119; Main 2721–23, 2912, 6443–44]. Thus even the weighted selector bound needs $C>615$ here. Equation (12) gives
$$
h<\frac{10^{-6}}{32(1+615^2)}<8.27\times10^{-14},\qquad \epsilon<2.875\times10^{-7}.
$$
This gives the origin row using (10), $e>2.71$ and $120-\mu>119$. It is not a slab restriction: the exported conclusion does not fix $q$ near $t_c$ or require (12).

**Final-trim test [17, §4; 18; 19].** At $(0,y_b,0)$ in space, set $y_b=332.6$ and $t_b=\sqrt{500^2-1/2-y_b^2}$. Near this time $\Omega=1$. In (7) use the ordinate $\upsilon=y_b+t\cos\vartheta$ on the averaging sphere. Set $d_b(t)=y_b-t$ and $c_b(t)=(190^2+y_b^2-t^2-1/2)/(2y_b)$. Then
$$
\widetilde q=\tfrac12\int_{d_b(t)}^{y_b+t}P_a'(\upsilon)
 S\big(\tfrac12+2y_b(c_b(t)-\upsilon)\big)\,d\upsilon
=1-\tfrac a2(c_b(t)-d_b(t)).
$$
Indeed $373.33<t_b<373.34$, $d_b(t_b)<-11$ and $11.04<c_b(t_b)<11.05$. The taper transition of half-width $1/(4y_b)$ is strictly inside the integration interval and above 11, where $P_a'=-a$. Reflection $S(u)+S(1-u)=1$ makes its integral equal to that for a sharp step at the midpoint. These inequalities persist locally. At **fixed** $y_b$, $\partial_t\widetilde q=a(t/y_b-1)/2$. The final trim has value $1/2$ and derivative $-4t_b$ at the event. Since $\widetilde q>0.9739$ and $0<\partial_t\widetilde q<0.0002$ there,
$$
|q_t|=4t_b\widetilde q-\tfrac12\partial_t\widetilde q>1454 .
$$
This sample strengthens the $1430$ test of [17], not an estimate of a global maximum. Even without tying the loadings, $H_{00}>0$ there requires $h<3a^2/1454^2<1.42\times10^{-12}$ since $\tau=0$. Under (12), $C>1454$ forces $h<1.479\times10^{-14}$ and $\epsilon<1.216\times10^{-7}$; (10) with $e>2.718$, $120-\mu>119.99$ gives the final row. These costs depend on the specified extension and trim. Enlarging $C$ in (12) lowers both loadings.

At the second transverse point the two probes vanish locally: the backward enclosure misses the launch support since $d_A>t+\mu+\rho$ (compare to $t\,v(d_A)$ in (2)). There $\partial_cH(p,0)=2(\mathcal R_\mu-\mathcal R_0)$ despite zero derivative on the graphs. In canonical selector units the derivative is divided by $M_*\sqrt h$ and can grow without bound at fixed drift as $C$ increases. Large $L$ alone does not imply weak target interactions. The coefficient floor is not a lower bound on Newton's constant.

**An explicit sufficient drift, not a new root.** One can fix the curvature tolerance in §4 without computing the waves. For $0<u\le1/2$, differentiating the log odds twice bounds $|S''(u)|$ by $5e^2 u^{-4}e^{-1/u}\le1280/e^2<200$; reflect for $u>1/2$. The radial Hessian of $f$ then has entries bounded by $200+2/17<201$. For $|m|\le1$,
$$
|b|\le2|m|,\quad |b_\alpha|\le4|m|,\quad
|b_{\alpha\beta}|\le402|m|,\quad |b_{t\alpha}|\le400|m|.
$$
Thus $K,O,\theta$ cost at most $4|m|$ per entry and $NK,N\theta$ at most $1204|m|$. In (16) the normal, mixed and spatial costs are bounded respectively by $(1204+144)|m|$, $4\cdot402|m|$, $(1204+96+16)|m|$. In the moving frame (18) differs from the unshifted conformal correction in its own frame by at most $12|\omega'||m|$ per entry. Throughout $-2<t<122$ this gives a frame difference below $1700|m|$ for $m\ne0$. Converting both slots to coordinates costs at most $(1+|b|)^2\le9$; converting the unshifted diagonal as if it too were in the moving frame costs at most $a^2F(|b|+b^2)$ extra. Since $\Omega<1.002$, the scaled coordinate difference is at most $16000|m|$ per entry.

Thus $\delta=10^{-12}$ suffices for the $a^2/32$ budget. The other branch of the minimum in §4 is $1/3$. This gives the example $\mu=5\times10^{-13}$ and $\rho=5\times10^{-17}$, with scaled curvature cost at most $8\times10^{-9}$. More generally we can take **any** $0<\mu\le1.9\times10^{-12}$ directly, without the half-tolerance rule, since $16000\mu\le3.04\times10^{-8}<a^2/32$.

**A weighted wave estimate (analytical) [16, §6; 17, §5; 18].** Compactness alone gives no number for $C$. For this interval of drifts choose the pre-trim selector $\widetilde q$ by (7) on all of $\mathbb R^4$. Choose $\widetilde u_s$ to solve the homogeneous linear equations **for all time before trimming**, rather than taking the time extension of §2. No claim about arbitrary extensions or the gradients extracted by [6] is needed.

For $m=m_s$ use the five rows
$$
N_m\widetilde u_s=V_s,\quad N_m V_s=\operatorname{div} Z_s-b_xV_s,\quad
N_m Z_s=\nabla V_s-(\nabla b)(Z_s)_1,\qquad b=b_m,
$$
with initial rows $(0,v(d_A),0)$. The symmetric principal symbol has least eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|>0$ on the timelike covector cone containing $dt$. The smooth all-time $j_m$ has spacelike Cauchy slices by bounded speed (§5.6). Thus [3, Definition 5.1, Corollaries 5.4–5.5 and Theorem 5.6] give a unique smooth solution supported in the causal reach of the compact data, spatially bounded on each bounded time strip. The defect $Z_s-\nabla\widetilde u_s$ satisfies homogeneous transport with right side $-(\nabla b)((Z_s)_1-\partial_x\widetilde u_s)$, hence vanishes. This proves the scalar equation, and uniqueness identifies the off solution with (8). Only the **linear** waves have been continued this way.

All spatial partials of $b$ of orders one through three cost at most $M=10^{-6}$ on the unit pulse and vanish outside it. To check third order, set $\Lambda(u)=-1/u+1/(1-u)$ for $0<u<1$. For $u\le1/2$, the first three derivative magnitudes are at most $2u^{-2},2u^{-3},12u^{-4}$. Differentiating $S'=S(1-S)\Lambda'$ twice gives the factors $1-6S+6S^2$, $3(1-2S)$ and $1$ on $(\Lambda')^3,\Lambda'\Lambda'',\Lambda'''$ inside the common $S(1-S)$. Hence
$$
|S'''|\le(8+12u+12u^2)e^{2-1/u}u^{-6}
\le17\cdot6^6/e^4<20000
$$
on the lower half and by reflection throughout. The third radial composition derivatives cost at most $20000+3\cdot200/17+6\cdot2/17^2$, using $|\partial_{\alpha\beta}r|\le1/r$ and third partials bounded by $6/r^2$ on the wall. Multiply by $2\mu$.

Write $\mathcal Y_s=(V_s,Z_s)$ and put $\lambda_{\rm w}=\rho/4$. For each setting define
$$
E_{\lambda_{\rm w}}^2=
\sum_{|\mathbf d|\le2}\lambda_{\rm w}^{2|\mathbf d|}
 \|\partial_{\mathbf x}^{\mathbf d}\mathcal Y_s\|_{L^2(\mathbb R^3)}^2 .
$$
There are ten spatial multi-indices. In the differentiated energy the free couplings cancel by integration by parts, with no boundary term by the support bound. Uncommuted advection costs at most $M E_{\lambda_{\rm w}}^2/2$ in $\tfrac12|(E_{\lambda_{\rm w}}^2)'|$. If $j_{\rm hit}\ge1$ derivatives hit $b$ in a transport commutator, at most $|\mathbf d|+1-j_{\rm hit}$ remain on the state. After weighting that row the spare factor $\lambda_{\rm w}^{j_{\rm hit}-1}$ is at most one. Total binomial weight is at most three per multi-index. The order-zero map $(V_s,Z_s)\mapsto-(b_xV_s,\nabla b\,(Z_s)_1)$ and its coefficient derivatives through order two have operator norm at most $\sqrt3 M$ by orthogonality of the outputs. Here the spare factor is $\lambda_{\rm w}^{j_{\rm hit}}\le1$ and total weight at most four. Cauchy–Schwarz over the ten indices gives, during the unit pulse,
$$
\tfrac12|(E_{\lambda_{\rm w}}^2)'|\le
[1/2+\sqrt{10}(3+4\sqrt3)]M E_{\lambda_{\rm w}}^2
\le33M E_{\lambda_{\rm w}}^2 .
$$
Outside the pulse the energy is constant. Initially only $V_s$ contributes. For $u=1-d_A^2/\rho^2>0$, use $|1-2u|\le1$ and $\sup_{x>0}x^n e^{-x}=(n/e)^n$ for $n>0$. The chain rule bounds $v$, $\rho|\partial_\alpha v|$, $\rho^2|\partial_{\alpha\beta}v|$ by $1/e$, $2(2/e)^2<1.1$, $4(4/e)^4+2(2/e)^2<20$, respectively, including the smooth edge. Thus at all times
$$
E_{\lambda_{\rm w}}\le e^{33M}\rho^{3/2}
 \sqrt{(4\pi/3)[e^{-2}+3(1.1/4)^2+6(20/16)^2]}<6.4\rho^{3/2}.
$$
For unitary spatial Fourier transform the squared weight dominates $(1+\lambda_{\rm w}^2|\boldsymbol\xi|^2)^2/2$. For displacement alone the gradient rows through first order give weight $|\boldsymbol\xi|^2(1+\lambda_{\rm w}^2|\boldsymbol\xi|^2)$. Their reciprocals integrate over frequency space to $2\pi^2/\lambda_{\rm w}^3$ and $2\pi^2/\lambda_{\rm w}$, respectively; the second singularity is integrable in three dimensions and compact spatial support excludes a constant mode. Inversion and Cauchy–Schwarz give
$$
\|\mathcal Y_s\|_\infty\le\frac{E_{\lambda_{\rm w}}}{2\sqrt\pi\,\lambda_{\rm w}^{3/2}}<15,\qquad
\|\widetilde u_s\|_\infty\le\frac{E_{\lambda_{\rm w}}}{2\sqrt{\pi\lambda_{\rm w}}}<4\rho .
$$
Since $\partial_t\widetilde u_s=V_s-b(Z_s)_1$ and each §4 trim derivative costs at most $2\cdot2\cdot500=2000$, every trimmed probe first partial costs less than $15(1+2\mu)+8000\rho<17$. This is uniform in the stated drift interval, not a uniform estimate of higher derivatives.

On the seed support, only one of the two steps in $P_a$ can contribute, so $|P_a'|\le3$, $|P_a''|\le300$. The outer taper has first partials bounded by $2\cdot380$. Thus $|V_a|\le3$, $|\partial_\alpha V_a|\le2580$. Differentiating (7) on $|t|\le500$ gives
$$
|\Omega\widetilde q|\le1500,\qquad
|\partial_i(\Omega\widetilde q)|\le3+500\sqrt3\cdot2580.
$$
Here $0.876\le\Omega\le1.5$ and $|\Omega'|\le0.249$ by (3). The quotient and product rules bound both $|\partial_i q|$ and $|\Omega\partial_i q|$ after trimming by
$$
1.5\left[\frac{3+500\sqrt3\cdot2580}{0.876}
+\frac{1500}{0.876}\left(\frac{0.249}{0.876}+2000\right)\right]<10^7.
$$
Outside the trim support the derivatives vanish. The trim is one on the required plateau and wherever the slab fields can be nonzero (§4).

**Two sufficient laws, not two settings.** The same bounds therefore cover the earlier, very conservative choice in (12) [13, §5; 14, §4; 15]:
$$
C=10^{18},\quad h=\frac{10^{-6}}{32(1+10^{36})}\simeq3.125\times10^{-44},
\quad\epsilon=\sqrt h\simeq1.768\times10^{-22}.\tag{20a}
$$
Instead, take separate loadings
$$
h=10^{-22},\qquad \epsilon=10^{-5}.\tag{20b}
$$
In (11) after scaling by $\Omega^2$, the curvature, selector and convex probe terms cost at most $16000\mu\le3.04\times10^{-8}$, $h(10^7)^2=10^{-8}$ and $\epsilon^2\,17^2=2.89\times10^{-8}$ per entry, respectively. Each is below $a^2/32$, so the quadratic-form estimate (13) applies directly. This is not an invocation of a common-$C$ lemma with two different constants. The two squares cancel separately on the graphs; [6, Challenge 112–119, 205–216] does not require $h=\epsilon^2$. In both examples the full matrix minimum on the slab is $h$ and its whole-target infimum is zero. Each law is fixed before the signs; changing the loading or drift changes the law.

At $\mu=5\times10^{-13}$, $\rho=5\times10^{-17}$, (10) and (10a) give these **analytical** bounds without sampling either solution:

| Choice | Lower point magnitude | Upper point magnitude | Lower signed average in the $\rho/4$ aperture |
|---|---:|---:|---:|
| (20a) | $6.06\times10^{-59}$ | $3.39\times10^{-58}$ | $4.54\times10^{-59}$ |
| (20b) | $3.43\times10^{-42}$ | $1.92\times10^{-41}$ | $2.57\times10^{-42}$ |

For outward bounds use $1.7677<10^{22}\epsilon<1.7678$ in (20a), $e>2.718$, $e^{4/3}<3.794$ (sum through degree ten and bound the tail by $9/8$ times term eleven). For identical unsigned data and drift, point magnitude scales exactly with $\epsilon$. Relative to **recipe (12)** the origin test alone gives a gain above 34 for (20b); the specified final trim gives a gain above 82 since $10^{-5}/(1.216\times10^{-7})>82$. These comparisons do **not** follow from the bare equality $h=\epsilon^2$ and positivity: at the origin the time entry alone would only require $\epsilon<\sqrt3 a/615$.

**Unconstrained sharp order [16, §6; 17, §5; 18].** Fix (3). At each $0<\mu\le1.9\times10^{-12}$ take the supremum of the absolute on-point value over joint tuples at that drift, without a physical radius or target-curvature constraint. It is $\Theta(\mu^2)$ as $\mu\downarrow0$. The same order holds for the supremum of $|\int\psi_{\rm on}\,d\mathfrak m|$, uniformly for any nonnegative unit mass $\mathfrak m$ supported in the closed $\rho/4$ aperture. The measure may vary with drift. Indeed (20b) and (10a) give the lower constant $10^{-5}e^{-4/3}/2560$ times $\rho^2$, including for a point mass at $(t_+,B)$. For every tuple, $\epsilon/e<\sqrt3 a$ at launch and $d_{+,\mathbf X}\ge120-\mu-\rho/4>119$ throughout this aperture, so (9) there bounds the magnitude by $\sqrt3 a\,\rho^2/(4\cdot119)$. Use $\rho=\mu/10^4$. This is not a sharp constant, a claim of attainment, a lower bound for every tuple, a fixed-law limit or a result for a nonshrinking detector.

### 5.5. Joint amplitude, derivative and target-curvature tests

Use the $j$-normal frame at launch, where $\Omega=1$, and physical coordinates $t_{\rm phys}=Lt$, $x_{\rm phys}=Lx$. At $A$ the physical time derivative of the dimensionless probe has magnitude $\epsilon/(eL)$, and the second spatial derivative of that velocity has magnitude $2\epsilon/(e\rho^2L^3)$ by the Taylor expansion of (3). The local canonical field increment is $M_*\sqrt F$ times a probe increment. For the nonzero central velocity the relative test is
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

**One scale for (21).** With $\mu=5\times10^{-13}$ and $\mathscr L=3\times10^{17}$, $\rho\mathscr L=15$ and the central ratio is $2/225<0.01$ for both (20a) and (20b). The off normal curvature is below $6\times10^{-41}$ throughout the slab and the two operational samples below $1.3\times10^{-48}$ in magnitude. The two absolute launch derivatives in (21) are below $2.2\times10^{-40}$ and $2\times10^{-42}$ for (20a), or $1.23\times10^{-23}$ and $1.10\times10^{-25}$ for (20b), in the indicated Planck units. The operational point gap is $150000$ Planck times. The radius $\rho/4$ in (10a) corresponds to $3.75$ Planck lengths in the local operational space-time coordinates with $c_{\rm light}=1$. Holding central resolution fixed as $\mu\downarrow0$ requires $\mathscr L$ at least of order $1/\mu$. None of this supplies a response mechanism.

**Launch energy of the probe alone [24, §2; 25].** At launch $F=\Omega=1$ and the probe has zero spatial gradient. Its normal density is $M_*^2\epsilon^2v(d_A)^2/(2L^2)$. Integrate against $4\pi L^3\rho^3 u^2du$ with $u=d_A/\rho$ to obtain

$$
\ell_P E_\psi=\frac{\epsilon^2\mathscr L\rho^3}{4}
\int_0^1 u^2 e^{-2/(1-u^2)}\,du
\le\frac{\epsilon^2\mathscr L\rho^3}{12e^2}.
$$

At the same scale for (20b) the ceiling is below $4.23\times10^{-44}$; midpoint sums with 1024 and 4096 equal cells give about $7.17\times10^{-45}$ in Planck energy units. This is not extra total energy: (11) subtracts the same probe square from the material block at launch. Nor is it a conserved charge, a particle count or a detection threshold.

**Curvature of the kinetic law [36, §§3, 7; 37; 38].** Positive eigenvalues and small spacetime curvature need not make the target nearly flat. Evaluate $\mathcal H$ at the common launch value over $A+(\rho/2)e_1$, where $\chi=\psi=0$. Use the material coordinate directions $t,x,y,z$ at **fixed auxiliary fields**, not the tangent vectors of the loaded graph. In (7) the selector vanishes in a neighborhood because the seed vanishes for $|y|<10$. The two probes agree with $U$ there before loading and the shifts vanish. Thus (11) locally gives
$$
H=F\big[a^2\operatorname{diag}(3,1,1,1)-\epsilon^2dU^2\big].
$$
The constant-auxiliary slices are totally geodesic here: block diagonality and independence of $H$ from both auxiliary coordinates give zero auxiliary Christoffel components for two material indices. Consequently the following intrinsic calculation in $H$ gives the corresponding sectional curvatures of the full six-dimensional target.

At launch $U$ and all purely spatial derivatives vanish; $U_{tt}=\Delta U=0$. By (3),
$$
U_t=v_{\rm h}=e^{-4/3},\qquad U_{tx}=v_{\rm h,x}=-16v_{\rm h}/(9\rho),
\qquad H_{tt}=D_{\rm h}=3a^2-\epsilon^2v_{\rm h}^2>0 .
$$
The other mixed second derivatives vanish. Write $\Gamma^H_{ij}$ for the material connection vector and commas for partial derivatives. With §1 signs the sectional numerator for distinct $i,j$ (no summation) is
$$
H_{ij,ij}-\tfrac12(H_{ii,jj}+H_{jj,ii})
+H(\Gamma^H_{ij},\Gamma^H_{ij})-H(\Gamma^H_{ii},\Gamma^H_{jj}).
$$
For $t,x$ the derivative terms sum to $\epsilon^2v_{\rm h,x}^2-3a^4$: the $U_t U_{txx}$ terms cancel and $F''(0)=6a^2$. Since $F'(0)=2a$, in the material basis
$$
\Gamma^H_{tx}=(-\epsilon^2v_{\rm h}v_{\rm h,x}/D_{\rm h},a,0,0),\quad
\Gamma^H_{tt}=(a,0,0,0),\quad
\Gamma^H_{xx}=\Gamma^H_{yy}=\Gamma^H_{zz}=(-a^3/D_{\rm h},0,0,0).
$$
The connection terms therefore add $\epsilon^4v_{\rm h}^2v_{\rm h,x}^2/D_{\rm h}+2a^4$. For $y,z$ the derivative terms and $\Gamma^H_{yz}$ vanish, leaving $-a^6/D_{\rm h}$. Dividing by the respective squared areas $a^2D_{\rm h}$ and $a^4$ gives
$$
\mathcal K_{tx}=\frac{3\epsilon^2v_{\rm h,x}^2}{D_{\rm h}^2}-\frac{a^2}{D_{\rm h}},
\qquad
\mathcal K_{yz}=-\frac{a^2}{D_{\rm h}} .
\tag{21a}
$$

The kinetic metric in physical field units is $M_*^2\mathcal H$, so its sectional curvature is $\mathcal K_{ij}/M_*^2$ in inverse mass squared. Choose the inverse physical launch radius $1/(\rho L)$ as a momentum scale. The **additional** dimensionless test, not part of (21), is
$$
\Xi_{ij}=\frac{|\mathcal K_{ij}|}{M_*^2(\rho L)^2}
=\frac{8\pi|\mathcal K_{ij}|}{(\rho\mathscr L)^2}\le\zeta .
\tag{21b}
$$
Even tuning the positive term in $\mathcal K_{tx}$ cannot remove the spatial obstruction: $|\mathcal K_{yz}|>1/3$ for every nonzero loading here. Testing both planes at 1% necessarily requires $\rho\mathscr L>\sqrt{800\pi/3}\simeq28.94405$, irrespective of $h$. This is not a sufficient radius for the mixed plane.

For $\rho=5\times10^{-17}$ the first four columns of values below are rounded samples at $\mathscr L=3\times10^{17}$. The last column suffices for (21) and (21b) at 1% **on the two sampled planes only**. Both replacements fail elsewhere in the launch ball.

| Law | $\mathcal K_{tx}$ | $\mathcal K_{yz}$ | $\Xi_{tx}$ | $\Xi_{yz}$ | Two-sample $\mathscr L$ |
|---|---:|---:|---:|---:|---:|
| (20a) | $0.581675$ | $-0.333333$ | $0.064974$ | $0.037234$ | $8\times10^{17}$ |
| (20b) | $2.92804\times10^{33}$ | $-0.333334$ | $3.27065\times10^{32}$ | $0.037234$ | $6\times10^{34}$ |

Indeed $0.26359<v_{\rm h}<0.26360$ by the exponential series through degree ten with the tail bound in §5.4. Substituting in (21a) gives $|\mathcal K_{yz}|<0.334$ for both and $|\mathcal K_{tx}|<0.583,\,2.94\times10^{33}$ respectively. The replacement radii are $40$ and $3\times10^{18}$ Planck lengths, so the larger test is below $0.0092$ and $0.0083$ respectively. Every ratio in (21) decreases with $\mathscr L$; $6\times10^{34}$ works for either law. The launch energy instead grows linearly with $\mathscr L$ at fixed tuple. For (20b) its ceiling at this larger scale is below $8.46\times10^{-27}$ Planck energies.

At fixed $a,\epsilon$ in either sufficient family, $D_{\rm h}$ is constant and the first term of (21a) grows as $\rho^{-2}$. Thus as $\mu\downarrow0$, keeping (21b) even on these planes requires $\mathscr L$ of order at least $\rho^{-2}$, not merely the $\rho^{-1}$ central resolution scale.

**All target planes over the launch ball [40, §3; 41, §3; 42].** Consider $t=0$, $d_A\le\rho$, including the edge. Here and below the planes are in the full six-dimensional target at the common launch values, not in spacetime or in the tangent space to a loaded graph. The same local form of $H$ holds for **any** joint tuple: $\Omega q$ has zero flat data on the open strip $|y|<10$, and the two unsigned probes have identical flat data. Local flat uniqueness in both time directions gives the required germs around this ball. Thus the selector is a flat product line with metric $h\,d\chi^2$. The other five directions, **including the probe**, have metric
$$
F\big[3a^2dt^2+a^2d\mathbf x^2+d\psi^2-\epsilon^2dU^2\big].
$$
Use the spacelike graph $w_{\rm g}=\epsilon U(t,\mathbf x)$ in the auxiliary metric obtained by replacing $-\epsilon^2dU^2$ by $-dw_{\rm g}^2$. This adds no physical field. At launch write $v=v(d_A)$ and set
$$
D_{\rm L}=3a^2-\epsilon^2v^2>0,\qquad
b_{\rm L}=\frac{a^2}{D_{\rm L}}=\frac13+c_{\rm L}^2,\qquad
c_{\rm L}=\frac{\epsilon v}{\sqrt{3D_{\rm L}}},\qquad
d_{\rm L}=\frac{\sqrt3\,\epsilon|\nabla v|}{D_{\rm L}} .
\tag{21c}
$$

For a direct reduction let $T_{\rm g}=\sqrt3(1-at)$ and rescale the three spatial coordinates by $a$. The auxiliary metric becomes $3/T_{\rm g}^2$ times a flat metric with **spacelike** $T_{\rm g}$ and one negative direction $w_{\rm g}$. In these coordinates its connection is
$$
\Gamma^{\mathsf I}_{\mathsf J\mathsf K}=-\big(\delta^{\mathsf I}_{\mathsf J}\delta^0_{\mathsf K}+\delta^{\mathsf I}_{\mathsf K}\delta^0_{\mathsf J}-
 \delta^{\mathsf I}_0\,\eta^{\rm g}_{\mathsf J\mathsf K}\big)/T_{\rm g},
$$
where the capital indices run over the six auxiliary coordinates, $0$ denotes $T_{\rm g}$ and $\eta^{\rm g}$ is the flat diagonal metric. Substitution in §1 gives curvature $-1/3$ on every spacelike plane (the lowered curvature is $-1/3$ times the antisymmetrized metric product).

In the original coordinates the graph's timelike unit normal at launch has only $(t,w_{\rm g})$ components $(\epsilon v/(\sqrt3 a\sqrt{D_{\rm L}}),\sqrt3 a/\sqrt{D_{\rm L}})$. Pair the ambient covariant derivative of the graph tangents with that normal. The flat part gives $-\sqrt3 a\epsilon\,\partial_i\partial_j U/\sqrt{D_{\rm L}}$, extending $U$ independently of the probe. The conformal correction is minus the induced metric times the normal derivative of $-\log\Omega$, namely $-c_{\rm L}$ times that metric. Only the time–radial pair of second partials survives: $U_{tt}=\Delta U=0$, $U_{t\alpha}=\partial_\alpha v$. In unit directions $E_0,E_r$ divide the mixed entry by $a\sqrt{D_{\rm L}}$ to obtain magnitude $d_{\rm L}$.

The principal coefficients are therefore $-c_{\rm L}\pm d_{\rm L}$ on $(E_0\pm E_r)/\sqrt2$ (outward radius), and $-c_{\rm L}$ on the two transverse directions and the probe. The Gauss equation **subtracts** the product of two principal coefficients because the normal is timelike. In the principal wedge basis the curvature operator is diagonal:

| Plane | Sectional curvature $\mathcal K$ |
|---|---:|
| Contains the selector direction | $0$ |
| Two of the three transverse or probe directions | $-b_{\rm L}$ |
| $(E_0\pm E_r)/\sqrt2$ with any one of those directions $E_\perp$ | $-b_{\rm L}\pm c_{\rm L}d_{\rm L}$ |
| $E_0,E_r$ | $d_{\rm L}^2-b_{\rm L}$ |

At zero gradient the radial choice does not matter. Each eigenvalue occurs on a simple unit wedge, and any unit plane gives a convex combination with squared wedge components. Since $d_{\rm L}^2\ge0$, the exact all-plane test at 1% is
$$
\begin{aligned}
P_{\rm L}&=\rho\mathscr L,\qquad \mathscr B=P_{\rm L}^2/(800\pi),\\
\mathcal K_{\max}
&=\max_{0\le d_A\le\rho}\max\{b_{\rm L}+c_{\rm L}d_{\rm L},\,d_{\rm L}^2-b_{\rm L}\}
\ \le\ \mathscr B .
\end{aligned}
\tag{21d}
$$
The tilted wedges matter: the two coordinate sections in (21a) see neither the off-diagonal coupling nor its most negative eigenvalue. For reproducible coordinate checks see [40, §7; 41, §6]. Both order the probe before the selector and compare all $15^2$ bivector entries on each of three example jets. Those examples are not the general proof above.

**Counterexamples to the sampled scales and sufficient replacements [40–43].** Write $z_v=(1-d_A^2/\rho^2)^{-1}$ inside the ball. The scaled gradient
$$
W_v(z_v)=\rho|\nabla v|=2z_v^{3/2}\sqrt{z_v-1}\,e^{-z_v}
$$
vanishes at the center and extends by zero at the edge. Its unique maximum $W_{\rm pk}\simeq0.79842975$ is at $z_{\rm pk}=(3+\sqrt3)/2$, by $3/z_v+1/(z_v-1)=2$. This need not maximize (21d), since $D_{\rm L}$ varies. For the example drift use **only a lower bound** from the time–radial plane there. For an upper bound take $D_{\min}=3a^2-\epsilon^2/e^2$ and $d_{\rm up}=\sqrt3\,\epsilon W_{\rm pk}/(\rho D_{\min})$. Then
$$
\left.(d_{\rm L}^2-b_{\rm L})\right|_{z_{\rm pk}}
\ \le\ \mathcal K_{\max}\ \le\
\max\left\{\frac{a^2}{D_{\min}}+\frac{\epsilon\,d_{\rm up}}{e\sqrt{3D_{\min}}},
 d_{\rm up}^2-\frac13\right\}.
$$

| Law at $\rho=5\times10^{-17}$ | Mixed test at $z_{\rm pk}$ using two-sample $\mathscr L$ | Outward bounds for $\mathcal K_{\max}$ | Sufficient $\mathscr L$ for (21) and (21d) |
|---|---:|---:|---:|
| (20a) | $>0.0364$ | $(2.32287,2.32288)$ | $1.7\times10^{18}$ |
| (20b) | $>0.0237$ | $(8.49987,8.49995)\times10^{33}$ | $10^{35}$ |

To reproduce the bounds, use the exact $\epsilon^2$ from (20a–b), $1.73205080756887<\sqrt3<1.73205080756888$ and $3.14159<\pi<3.14160$. For $e^{z_v}$ at $1,z_{\rm pk}$ sum through degree 26, adding twice term 27 for an upper bound (the remaining ratios are below $2.37/28$), then reciprocate. For the mixed test multiply the lower curvature bound by $8\pi/P_{\rm L}^2$ at $P_{\rm L}=40,3\times10^{18}$ respectively. The final column instead gives $P_{\rm L}=85,5\times10^{18}$: the upper bounds give tests below $0.0081,0.0086$ respectively. These are sufficient, not least, scales; the exact least scale for (21d) is $\sqrt{800\pi\mathcal K_{\max}}/\rho$. The original (21) already holds at the smaller scales. With fixed positive loading in either family the upper bound also gives sufficiency of order $\rho^{-2}$ for $\mathscr L$ as the drift shrinks.

**Fixed physical radius: a different supremum [40, §3; 41, §3; 42, 43].** Now prescribe a finite $P_{\rm L}>0$ and take $\mathscr L=P_{\rm L}/\rho$. At each drift use the joint tuples of §5.4 subject also to (21) at 1% and (21d), **not** the uniform relative edge tests below. These constraints on the varying laws are analytical, not clauses of [6]. Write $k_{\rm L}=\epsilon/\rho$ and $\delta_{\rm K}=\mathscr B-1/3$. Since $b_{\rm L}-1/3=\epsilon^2v^2/(3D_{\rm L})$, (21d) is exactly the pair of inequalities throughout the ball
$$
\begin{aligned}
3k_{\rm L}^2 W_v^2&\le\mathscr B D_{\rm L}^2+a^2D_{\rm L},\\
\frac{k_{\rm L}^2\rho\,v W_v}{D_{\rm L}^{3/2}}+
\frac{k_{\rm L}^2\rho^2 v^2}{3D_{\rm L}}&\le\delta_{\rm K}.
\end{aligned}
\tag{21e}
$$
For $\delta_{\rm K}\le0$ even the center excludes positive loading. For **fixed** $\mathscr B>1/3$,
$$
\lim_{\mu\downarrow0}\sup k_{\rm L}=\frac{a^2\sqrt{3\mathscr B+1}}{W_{\rm pk}},
\qquad
\lim_{\mu\downarrow0}\frac{\sup|\psi_{\rm on}(t_+,B)|}{\mu^3}
=\frac{\mathcal I_v}{480\cdot10^{12}}\,
\frac{a^2\sqrt{3\mathscr B+1}}{W_{\rm pk}} .
\tag{21f}
$$
Indeed the first inequality at $z_{\rm pk}$ and $D_{\rm L}\le3a^2$ give the upper ratio directly. For any fixed positive ratio strictly below that bound, $D_{\rm L}=3a^2+O(\rho^2)$ uniformly, so the first inequality has strict slack eventually and the left side of the second tends uniformly to zero. Keep $h=10^{-22}$ and the unsigned fields of (20b), reduce $\epsilon$ to $k_{\rm L}\rho$, and rebuild (11) **before** choosing either sign. The probe subtraction only shrinks; (13), the slab minimum $h$ and exact cancellation persist. In (21) the relative term is $2/P_{\rm L}^2<0.01$ and the other tests tend to zero. This proves the lower limit without assuming attainment. The point integral in §5.4 gives the second limit since $\rho^3=\mu^3/10^{12}$. By (10a) and the pointwise upper estimate $\epsilon\rho^2/(4e\cdot119)$ in the same aperture, the supremum for every nonnegative unit average there is uniformly $\Theta(\mu^3)$ as well. No single fixed material law along the limit is asserted.

For example, at $P_{\rm L}=40$ and $\rho=5\times10^{-17}$, (20a) fails (21d) but the rebuilt law with $h=10^{-22}$ and $k_{\rm L}=10^{-6}$ works: $\epsilon=5\times10^{-23}$, $D_{\rm L}>2.99\times10^{-6}$ and $W_v<0.8$ give $d_{\rm L}^2<0.22$ and $b_{\rm L}+c_{\rm L}d_{\rm L}<0.335<\mathscr B$. Equation (21) holds by the smaller loading and larger scale than (20b) at radius 15. The point magnitude lies between $1.71\times10^{-59}$ and $9.6\times10^{-59}$ by (10).

**Approaching the floor [42–44].** The fixed-budget limit is not uniform down to $\mathscr B=1/3$. Allow $P_{\rm L}$ to vary with drift, with $0<\delta_{\rm K}\le1$. Uniformly for sufficiently small $\rho$,
$$
\sup\epsilon=\Theta\!\left(\min\{\rho,\sqrt{\rho\delta_{\rm K}}\}\right).
$$
The mixed inequality bounds $k_{\rm L}$ uniformly; the tilted one at any fixed shell with $vW_v>0$ gives $k_{\rm L}^2=O(\delta_{\rm K}/\rho)$. Conversely a sufficiently small constant times $\min(1,\sqrt{\delta_{\rm K}/\rho})$ for $k_{\rm L}$ makes $D_{\rm L}\ge2a^2$, keeps the first cost strictly below budget and fits both terms of the second simultaneously. The preceding construction and (21) work uniformly. Thus the point supremum has this loading order times $\rho^2$.

More precisely, if $\delta_{\rm K}/\rho\to\lambda_{\rm K}\in(0,\infty)$, then
$$
\lim_{\mu\downarrow0}\sup k_{\rm L}
=\min\left\{k_0,\sqrt{\frac{3\sqrt3 a^3\lambda_{\rm K}}{Z_v}}\right\},
\qquad k_0=\frac{\sqrt2\,a^2}{W_{\rm pk}},\qquad
Z_v=\max(vW_v)=\frac{3\sqrt3}{2}e^{-3}.
\tag{21g}
$$
Indeed the logarithmic derivative for $vW_v$ gives $3/z_v+1/(z_v-1)=4$, with unique interior solution $3/2$. Divide the tilted inequality by $\rho$ and take the two shell maxima in the uniform limit $D_{\rm L}\to3a^2$. Every strictly smaller positive ratio again works eventually.

There is a finer comparison **only** at the crossing. Set $\lambda_0=k_0^2Z_v/(3\sqrt3 a^3)$ and $C_{\rm tilt}=k_0^2e^{-3}/(9a^2)$. For fixed real $\nu_{\rm K}$ assume $\delta_{\rm K}=\lambda_0\rho+\nu_{\rm K}\rho^2+o(\rho^2)$. Then
$$
\frac{\sup k_{\rm L}}{k_0}
=1+\rho\min\left\{\frac{3\lambda_0}{4},
\frac{\nu_{\rm K}-C_{\rm tilt}}{2\lambda_0}\right\}+o(\rho).
\tag{21h}
$$
To see this, try $k_{\rm L}/k_0=1+\vartheta_{\rm K}\rho$ with fixed real slope. The maximum of $d_{\rm L}^2-b_{\rm L}$ is $1/3+(4\vartheta_{\rm K}/3)\rho+O(\rho^2)$ since the denominator changes only at second order and the leading positive term peaks at $2/3$. The maximum of the second left side of (21e), **divided by $\rho$**, is $\lambda_0+(2\vartheta_{\rm K}\lambda_0+C_{\rm tilt})\rho+o(\rho)$. In fact the leading term peaks uniquely at $z_v=3/2$, where $v^2=e^{-3}$. On the compact radius-fraction interval both expansions are uniform before taking maxima. Maximizers converge to the unique leading maximizer in each case; comparing the perturbed values there and at their own maximizers gives the stated first-order corrections. Every slope below the smaller threshold is feasible eventually; every slope above it fails. Larger ratios cannot restore feasibility, since both left sides of (21e) increase weakly and the first right side decreases as $k_{\rm L}$ increases while $D_{\rm L}>0$. This squeezes the supremum. At $\nu_{\rm K}=0$ the tilted slope is $-a/9$, not the positive mixed slope. Equality of slopes does not decide higher-order contact.

The all-plane bounds (21d–h) test the **launch ball at time zero**. Both the scale $1/(\rho L)$ and the tolerance are choices, not a derived cutoff or a bound on every wave number of a smooth compact packet. For comparison, [45, pp. 2–3, (20)–(23)] uses a plus scalar kinetic term and the same curvature derivative order. With massless particles and linearly realized gauge symmetry, the four-scalar amplitude pairs two curvature components with different momentum invariants. It does not give a 1% criterion on this time-dependent gravitational background. We compute no scattering amplitude or quantum consistency bound.

**The first packet time [47, §2; 48, §3; 49, 50].** Keep (21) and the **fixed inverse launch radius** in (21b), but require every target plane at the loaded values over $d_A\le\rho$ for $|t|\le\rho$, or just $0\le t\le\rho$. Denote the maximum absolute sectional curvature on the chosen cylinder by $\mathcal K_{\rm c}$; the test is $\mathcal K_{\rm c}\le\mathscr B$. It is the same for all four sign choices. Indeed $|y|+|t|\le2\rho<10$, so the flat uniqueness argument above gives $q=0$ and both unsigned probes equal to (8) on a neighborhood, even to the past. Thus the selector still splits off and the auxiliary graph applies. This does not follow just from knowing the metric at time zero.

Put $\theta_{\rm c}=t/\rho$, $\mathbf r_{\rm c}=(\mathbf x-A)/\rho$, $J_{\rm c}(u)=uE(1-u^2)$. Use brackets for uniform probability on the unit sphere, with direction $\mathbf n_{\rm sph}$; inside them evaluate $J_{\rm c}$ and its derivatives at $\theta_{\rm c}+\mathbf n_{\rm sph}\cdot\mathbf r_{\rm c}$. By the uniform polar cosine in (8), $U=\rho\langle J_{\rm c}\rangle$. Use Euclidean base coordinates $(\sqrt3 at,a(\mathbf x-A),\psi)$ before graph subtraction. With $\mathrm{Id}$ the five-dimensional identity set
$$
\begin{aligned}
\mathbf l_{\rm c}&=(1/\sqrt3,\mathbf n_{\rm sph},0),&
\mathbf p_{\rm c}&=(\epsilon/a)\langle J_{\rm c}'\mathbf l_{\rm c}\rangle,\\
G_{\rm c}&=\mathrm{Id}-\mathbf p_{\rm c}\mathbf p_{\rm c}^{\top},&
\alpha_{\rm g}^2&=1-|\mathbf p_{\rm c}|^2,\quad \alpha_{\rm g}>0,\\
B_{\rm c}&=3\langle J_{\rm c}''\mathbf l_{\rm c}\mathbf l_{\rm c}^{\top}\rangle,\\
\mathsf S_{\rm c}&=\alpha_{\rm g}^{-1}\left[
 (1-a\rho\theta_{\rm c})G_{\rm c}^{-1/2} B_{\rm c} G_{\rm c}^{-1/2}
 +a\rho\langle J_{\rm c}'\rangle\mathrm{Id}\right].
\end{aligned}\tag{21i}
$$
The actual principal coefficients are the eigenvalues of $-k_{\rm L}\mathsf S_{\rm c}/(3a^2)$. Indeed $\epsilon U$ has gradient $\mathbf p_{\rm c}$ and Hessian $k_{\rm L}B_{\rm c}/(3a^2)$ in these axes. Positivity gives $G_{\rm c}>0$. The flat normal is $(\mathbf p_{\rm c},1)/\alpha_{\rm g}$; multiply it by $\Omega$ and use tangent frame $\Omega G_{\rm c}^{-1/2}$ for the conformal metric. The flat Hessian then contributes with factor $-\Omega/\alpha_{\rm g}$. The normal derivative of $-\log\Omega$ is $\epsilon\langle J_{\rm c}'\rangle/(3a\alpha_{\rm g})$, subtracted on the diagonal. As at launch, subtract each pair product from $-1/3$ and include zero for the selector.

At $\mathbf x=A$ the angular moments give three equal spatial principal coefficients
$$
-\frac{k_{\rm L}}{3a^2}
\frac{(1-a\rho\theta_{\rm c})J_{\rm c}''(\theta_{\rm c})+a\rho J_{\rm c}'(\theta_{\rm c})}
{\sqrt{1-\epsilon^2 J_{\rm c}'(\theta_{\rm c})^2/(3a^2)}} .
\tag{21j}
$$
For $\theta_{\rm c}=\sqrt{4/5}$ the derivatives are $J_{\rm c}''=42\sqrt{500}\,e^{-5}>6.3$ and $J_{\rm c}'=-39e^{-5}$. The numerator of the fraction exceeds 6. Any spatial pair there therefore gives $|\mathcal K|>1/3+4k_{\rm L}^2/a^4$. All three launch passes fail already at this **future** event.

| Law at $\rho=5\times10^{-17}$ | Launch pass $\mathscr L$ | Center $8\pi\lvert\mathcal K\rvert/P_{\rm L}^2$ (rounded) | Increased $\mathscr L$ | Upper bound for $8\pi\mathcal K_{\rm c}/P_{\rm L}^2$ there |
|---|---:|---:|---:|---:|
| (20a) | $1.7\times10^{18}$ | $0.19462$ | $8\times10^{18}$ | $0.0091$ |
| (20b) | $10^{35}$ | $0.17891$ | $4.4\times10^{35}$ | $0.0095$ |
| Rebuilt $k_{\rm L}=10^{-6}$ | $8\times10^{17}$ | $0.07512$ | $2.4\times10^{18}$ | $0.0086$ |

The center entries are **samples**, not maxima. The simpler lower bound just proved gives ratios above $0.175,0.160,0.068$ respectively at $P_{\rm L}=85,5\times10^{18},40$. To reproduce the sufficient column, let $M_{\rm c}=\max|J_{\rm c}''|$. For $0<u<1$, $z_{\rm c}=(1-u^2)^{-1}$ gives
$$
J_{\rm c}''(u)=W_v(z_{\rm c})(2z_{\rm c}^2-6z_{\rm c}+1).
$$
Its stationary polynomial $-4z_{\rm c}^4+32z_{\rm c}^3-64z_{\rm c}^2+36z_{\rm c}-3$ changes sign in each of $(0,0.5),(0.5,1),(1.83780,1.83781),(5.2936002,5.2936003)$. Thus all roots are simple and just the last two enter. The first admissible magnitude is below $2.38$; the last gives $6.4107<M_{\rm c}<6.411$ at $\theta_*\simeq0.900607$, with $V_{\rm c}=J_{\rm c}'(\theta_*)\simeq-0.223337$. End values vanish; oddness gives the opposite extremum. For the brackets use endpoint bounds on each factor and the exponential series through degree 32 with twice term 33 for the upper tail allowance on $[0,5.294]$. The same procedure at $z_0$ of §5.4 gives $\max|J_{\rm c}'|=M_v<0.553$.

Now $3\langle\mathbf l_{\rm c}\mathbf l_{\rm c}^{\top}\rangle=\operatorname{diag}(1,1,1,1,0)$. Hence $\|B_{\rm c}\|_{\rm op}\le M_{\rm c}$ by testing quadratic forms, and $|\mathbf p_{\rm c}|\le0.553\epsilon/(\sqrt3 a)$ by Cauchy–Schwarz. Since $G_{\rm c}\ge\alpha_{\rm g}^2\mathrm{Id}$, whenever $\alpha_0=\sqrt{1-0.553^2\epsilon^2/(3a^2)}>0$,
$$
\mathcal K_{\rm c}\le\frac13+
\left(\frac{(1+a\rho)k_{\rm L}M_{\rm c}}{3a^2\alpha_0^3}
+\frac{0.553\epsilon}{3a\alpha_0}\right)^2 .
\tag{21k}
$$
Use $1+a\rho<1.000001$, the exact loadings and the preceding bounds on $\pi$ at the increased radii $400,2.2\times10^{19},120$. This proves sufficiency on the **two-sided** cylinder; (21) only improves. No least duration or control beyond this cylinder follows from the table.

**Optimal loading on the cylinders [49–52].** Take the same supremum over joint tuples as in (21f) with the stronger curvature test. Allow $0<\delta_{\rm K}\le\delta_{\max}$ for any fixed finite $\delta_{\max}$. At or below zero even launch fails. Uniformly as $\rho\downarrow0$,
$$
\sup k_{\rm L}=k_{\rm c}(1+O(\rho)),\qquad
k_{\rm c}=\frac{3a^2\sqrt{\delta_{\rm K}}}{M_{\rm c}} .
\tag{21l}
$$
Indeed (21e) first bounds $k_{\rm L}$ uniformly. Then $\alpha_0=1+O(\rho^2)$, and (21j) at $\theta_*$ and (21k) squeeze $\mathcal K_{\rm c}-1/3$ to $(k_{\rm L}M_{\rm c}/(3a^2))^2(1+O(\rho))$. The error is **relative to the excess**, even when the budget approaches the floor. A trial $k_{\rm c}(1-\text{const.}\,\rho)$ with a sufficiently large fixed constant works: reduce the loading of (20b) to $\rho k_{\rm L}$ and rebuild (11) before both signs, as for (21f). Positivity, the slab minimum $h$ and (21) persist uniformly since $P_{\rm L}>\sqrt{800\pi/3}$. This construction also applies to the smaller adjustments below.

At $P_{\rm L}=40$, $k_{\rm c}\simeq2.57713\times10^{-7}$, versus $2.13648\times10^{-6}$ in (21f). Multiply the supremum by $\rho^3\mathcal I_v/[4(120-\mu)]$ for the point supremum. Its order $\rho^3\sqrt{\delta_{\rm K}}$ holds uniformly for the nonnegative normalized averages in (10a) by the same upper and lower estimates as in (21f). For $\delta_{\rm K}$ proportional to $\rho$ this gives order $\rho^{7/2}$, not the launch-only $\rho^3$.

**Which time and plane matter?** At first order the negative-time center imposes the tighter bound when available. Write $\varsigma=+1$ for the future-only test and $-1$ for the two-sided test. This is not a field sign. Define
$$
 C_{\rm c}=a(\theta_*-V_{\rm c}/M_{\rm c})>0,\quad
 Q_{\rm c}=V_{\rm c}^2/(3a^2),\qquad b_{\rm c}=Q_{\rm c}k_{\rm c}^2 .
$$
The relative correction is $+\varsigma C_{\rm c}\rho$, with $C_{\rm c}\simeq0.000935445$. To go beyond first order we must compare products, not just square the largest principal magnitude.

For either eligible center $(\theta_{\rm c},\mathbf r_{\rm c})=(\pm\theta_*,0)$, use its own time sign $\varsigma$ provisionally. At that center multiply $\mathsf S_{\rm c}$ by $\varsigma/M_{\rm c}$. With $\alpha_*=\sqrt{1-Q_{\rm c}k_{\rm L}^2\rho^2}$ its three spatial eigenvalues and one time eigenvalue are respectively
$$
 X_{\rm c}=\frac{1-\varsigma C_{\rm c}\rho}{\alpha_*},\qquad
 T_{\rm c}=X_{\rm c}+(1-\varsigma a\theta_*\rho)(\alpha_*^{-3}-\alpha_*^{-1}).
\tag{21m}
$$
Only the time axis sees both inverse metric factors in (21i). Thus $T_{\rm c}>X_{\rm c}>0$ for small $\rho$ and positive loading; the largest product here is $T_{\rm c}X_{\rm c}$, not $X_{\rm c}^2$.

We justify using these centers to cubic order without presuming the exact maximizer stays there.

1. At leading order $\mathsf S_{\rm c}=B_{\rm c}+O(\rho)$ uniformly. Equality in the norm bound for $B_{\rm c}$ requires a material unit direction $\mathbf d$ and $J_{\rm c}''$ of constant sign and magnitude $M_{\rm c}$ almost everywhere under the weight $(\mathbf d\cdot\mathbf l_{\rm c})^2$. The weight is positive off a spherical null set. A nonzero offset samples an interval, so only the stated centers qualify. Outside fixed small neighborhoods compactness gives a strict norm gap. Within each, all four signed material eigenvalues are positive and bounded away from zero, while the decoupled probe eigenvalue is $O(\rho)$. Thus the two largest signed material eigenvalues determine the largest absolute curvature there: their product adds to $1/3$ in magnitude, whereas products involving the probe are smaller and selector wedges give zero.
2. At the center the signed material Rayleigh quotient of $B_{\rm c}$ has zero gradient since $J_{\rm c}'''=0$. Its second derivative in a unit scaled displacement $(v_0,\mathbf v_1)$ is
   $$
   3\varsigma J_{\rm c}^{(4)}(\varsigma\theta_*)
   \left\langle(\mathbf d\cdot\mathbf l_{\rm c})^2
   (v_0+\mathbf n_{\rm sph}\cdot\mathbf v_1)^2\right\rangle .
   $$
   The prefactor is negative by simplicity of the critical root. Neither affine factor vanishes on an open patch, so compactness in both unit vectors bounds this derivative strictly below zero uniformly. The order-$\rho$ perturbation $a(-\theta_{\rm c}B_{\rm c}+\langle J_{\rm c}'\rangle\mathrm{Id})$ has **zero material gradient** there as a function of the scaled event: the time derivatives cancel and $\langle\mathbf n_{\rm sph}\rangle=0$. The remaining terms in (21i) are $O(k_{\rm L}^2\rho^2)$ with two event derivatives, since $\mathbf p_{\rm c}=O(k_{\rm L}\rho)$ with these derivatives and the matrix functions are smooth near identity.
3. Consequently in a fixed sufficiently small neighborhood the signed material quadratic form of $\mathsf S_{\rm c}$ is bounded above by its center form plus $O(k_{\rm L}^4\rho^4)\mathrm{Id}$. Indeed a linear error with slope $O(k_{\rm L}^2\rho^2)$ against uniform quadratic loss has at most this gain. By the variational principle the same upper error holds for **each** ordered eigenvalue, without dividing by the closing gap. Testing the center gives the reverse bound for the maximum product. The two center products differ at first order by (21m), favoring negative time on the two-sided cylinder. Restore the selected sign convention above.

Thus
$$
\begin{aligned}
\frac{3a^2\sqrt{\mathcal K_{\rm c}-1/3}}{k_{\rm L}M_{\rm c}}
 &=\sqrt{T_{\rm c}X_{\rm c}}+O(k_{\rm L}^4\rho^4)\\
 &=1-\varsigma C_{\rm c}\rho+Q_{\rm c}k_{\rm L}^2\rho^2
 \left[1-\tfrac12\varsigma(C_{\rm c}+a\theta_*)\rho\right]+O(\rho^4).
\end{aligned}
$$
For the second line use $\alpha_*^{-3}-\alpha_*^{-1}=Q_{\rm c}k_{\rm L}^2\rho^2/\alpha_*^3$. Multiply by $k_{\rm L}/k_{\rm c}$ and set the resulting expression equal to one to invert the boundary. The quadratic term now contains $(k_{\rm L}/k_{\rm c})^3$, contributing $3\varsigma C_{\rm c} b_{\rm c}$ at cubic order. This gives
$$
\begin{aligned}
\frac{\sup k_{\rm L}}{k_{\rm c}}
={}&1+\varsigma C_{\rm c}\rho+(C_{\rm c}^2-b_{\rm c})\rho^2\\
&+\varsigma\left[C_{\rm c}^3-\tfrac12(7C_{\rm c}-a\theta_*)b_{\rm c}\right]\rho^3
 +O(\rho^4).
\end{aligned}\tag{21n}
$$
Indeed by (21l) it suffices to bracket the supremum in relative ratios between $1/2$ and 2. The displayed polynomial test there has derivative $1+O(\rho)$ in the ratio and uniform $O(\rho^4)$ value error. Shifting the proposed ratio by sufficiently large fixed multiples of $\pm\rho^4$ therefore excludes all ratios above the upper bracket and permits the lower by rebuilding. This argument needs no monotonicity of the maximizing event and no positive lower bound on the slack.

The quadratic coefficient changes sign at $\delta_{\rm K}=M_{\rm c}^2 C_{\rm c}^2/(3a^2 V_{\rm c}^2)\simeq240.33446$ ($P_{\rm L}\simeq777.73$); the cubic changes sign earlier, at $2C_{\rm c}/(7C_{\rm c}-a\theta_*)$ times that slack ($P_{\rm L}\simeq448.26$). These are coefficient comparisons, not finite-drift thresholds. The displacement estimate does not determine a fourth coefficient.

**Two edge failures [14, §2; 15].** For a uniform pointwise relative test assign no ratio at zeros. Even approaching the packet edge from inside, with $u=1-d_A^2/\rho^2\downarrow0$ along a diameter, $v''/v=(u')^2/u^4-2(u')^2/u^3+u''/u^2$ diverges (primes here differentiate in $d_A$). Thus neither setting survives this stronger requirement at any finite $L$.

There is a distinct geometric failure for the on operational normal contraction. Fix $100<t<101$ and take $x=z=0$, $17<y<18$, $u=18-y$. From (17) and reflection,
$$
\mathcal W=G[j_\mu](N,N)=-[\mu I'(t)S'(u)]^2/4,\qquad
(\log|\mathcal W|)'=2[\Lambda''/\Lambda'+(1-2S)\Lambda'] ,
$$
now differentiating in $u$. Since $\Lambda'=u^{-2}+(1-u)^{-2}$ and $S$ is flat at zero, this logarithmic derivative is $2/u^2+O(u^{-1})$ and its derivative is $O(u^{-3})$ by the same formula. Thus $\partial_y^2\mathcal W/\mathcal W\sim4/u^4$ from inside. Multiplication by $\mathscr L^{-2}$ cannot bound this relative test uniformly. It concerns a scalar formed in the specified operational frame, not the realized Einstein stress. Smoothness and the support bounds control fixed absolute derivative orders on the slab, not relative derivatives near all zeros, target interactions or a quantum effective expansion.

### 5.6. Cuts, complete metrics and the sign obstruction

There is no spatial diamond cut. The temporal coordinate has timelike gradient. The speed bound of §3 on compact time intervals gives a spatial endpoint at any finite interior limiting time, hence Cauchy slices and global hyperbolicity on the slab and on the natural all-time metrics (1), (3). For the point axis $x=-100+t+m_s I(t)$ every subinterval saturates $\Delta x\le\Delta t+m_s\Delta I$, strictly impossible for timelike competitors. Thus it is achronal. Locally along it $x-m_s I(t)$ flattens $j_{m_s}$ wherever the pulse acts. The null affine elements are $dt$ for $j$ and $\Omega^2dt$ for $g$. Both slab cuts truncate the line at finite affine parameter; the slab is incomplete and smoothly extendible. In the natural continuation the line is complete in both directions.

**Causal completeness of the metrics** requires more. On any compact time interval the geodesic equation bounds $|d\log(dt/d\lambda)/dt|$ by a connection bound times a bound for squared coordinate speed including time. Together with the spatial endpoint this prevents causal geodesics ending there: velocities stay bounded with $dt/d\lambda$ bounded away from zero, and the smooth ODE continues. On either tail the shift vanishes. For scale $A_{\rm tail}=1$ or $\Omega$, conserved spatial momentum $\mathbf P_{\rm tail}$ gives
$$
d\lambda/dt=A_{\rm tail}^2/\sqrt{|\mathbf P_{\rm tail}|^2+\kappa_{\rm tail} A_{\rm tail}^2},
$$
with $\kappa_{\rm tail}=1$ for unit timelike, $0$ for null (nonzero momentum). The scale is bounded below by a positive constant, so both tail integrals diverge. For these smooth time-oriented globally hyperbolic, timelike complete metrics, [7, Theorem 1] now gives **$C^0$ inextendibility** into a larger spacetime of the same dimension. This is not an assertion about spacelike completeness or an all-time coupled development.

**Loss of the source sign.** At $t=123.25$, put $\Omega=1-at(1-p_*)$, $\Omega'=a(p_*-1+tv_*)$, $\Omega''=a(2v_*+td_*)$. The bounds in §5.4 give $\Omega>0.87$, $|\Omega'|<0.25$, $\Omega''>1$. For either setting,
$$
G[g](k_+,k_+)=4(\Omega'/\Omega)^2-2\Omega''/\Omega<0.
$$
At this event the specified residual obeys $\mathcal B_E(k_+,k_+)\le G[g](k_+,k_+)<0$ by the off-shell kinetic NEC. This proves its four negative verdicts in §5.3. No positive kinetic source of the form in §5.2 can support these continued metrics, even changing the fields. Separately, at $t>124$ outside the trimmed fields the metric is flat but $H=H_0^{\rm mat}\ne0$, so the prescribed fields fail (4) directly.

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

**If the whole launch slice stays Cauchy**, one can dispense with the future cone ansatz. On that slice take the compact round sphere $r=2000$ in either Einstein metric. At launch the shift vanishes in a neighborhood and $\Omega=1$. Its area is $4\pi\Omega^2r^2$ in chart units; the future null normals $\partial_t\pm\partial_r$ give logarithmic area expansions $2(-a\pm1/2000)<0$. With the averaged mean curvature vector $\mathbf H_{\rm sph}$ of [12, Remark 1.2(b)], its pairing with each normal is minus half the corresponding expansion, hence positive. The sphere is trapped and achronal if the slice remains Cauchy. The curvature operator and Ricci contraction in [12, §1] both reverse sign relative to §1 here, so the Ricci tensor agrees. By [12, Theorem 1.1 and Remark 1.2(a)], any time-oriented $C^2$ continuation with pointwise null convergence, a noncompact Cauchy surface and this sphere still achronal is **future null incomplete**. This need not be the axial ray. The conclusion does not apply to the sign-changing continuation above, to an arbitrary extension without those global hypotheses, or to the operational launch metric.

### 5.7. Relation to earlier results

**Unconstrained reconstruction is prior work.** Vasilić [21, end of §I, §II (1)–(6)] uses $(-+++)$ and the curvature order of §1: the first derivative term in $R^k{}_{ij\iota}$ is $+\partial_j\Gamma^k_{i\iota}$. The sign of Ricci also agrees, as seen from his $R_{00}=-3\ddot a_{\rm cos}/a_{\rm cos}$ for the cosmic-time scale factor $a_{\rm cos}$ following (10). His (1) prescribes the Ricci components of one chosen metric. Equations (2)–(3) replace the coordinates in those components by four scalars and pull the resulting target tensor back by their gradients. His (5) is the gravity-minus-kinetic action of §5.2 restricted to that material sector, with $1/\kappa=M_*^2$ and **no multipliers**. On the identity solution (6) the scalar Jacobian has determinant one. In this invertible sector contracted Bianchi already gives his four scalar equations (4). Our use of (15) needs the two auxiliary equations first, but the inference for the remaining four equations is the same.

The distinction here is simultaneous: a positive matrix at **all** material and selector arguments, two shift geometries selected with zero selector force, and two signed probes per setting with their gradient squares accounted for in one law. Prescribing one Ricci target does not by itself give these properties. We use neither the later potential and cosmological specialization [21, (7)–(14)] nor a perturbative stability conclusion. This comparison makes no priority claim for the combined result.

Nashed and Nojiri [2, v2 §II (3), §III (14)–(22)] reconstruct a single geometry using four coordinate scalars, a $+\mathsf A_{(ij)}\partial\phi^{(i)}\cdot\partial\phi^{(j)}/2-\mathsf V$ term and four multipliers. Their (15) fixes each gradient contraction relative to an inverse diagonal entry; these entries are nonzero here since $|b|<1$. Set the multipliers to zero in their (16) before tracing and identifying scalar and coordinate values. With $2\mathcal G=M_*^2G$ and $\mathsf V=0$ this gives $\mathsf A=-M_*^2\operatorname{Ric}$ as in their (20), without dividing by any off-diagonal entry in (19). This agrees with the **minus** covariant-metric variation in v2 (3); v1 (3) printed a plus. The opposite coefficient signs accompany opposite action conventions, not opposite physical kinetic energies. We do not use their constrained fluctuation argument (21)–(22). Here the selector plateau and equality of wave gradients outside its influence permit one unconstrained positive law for four prepared configurations.

Bär [3, §1.1, Definition 5.1, Theorems 5.3 and 5.6, Corollary 5.4 (12)] gives more than a support heuristic. In the smooth globally hyperbolic $j_m$, the five rows $(d,V,Z)$ of §2 have symmetric principal matrices with Euclidean fiber metric; the least symbol eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$ is positive on the timelike covector cone containing $dt$. All initial rows vanish for a difference and the sole forcing is $-P$ in the second row. If it vanished in the true causal past at strictly intermediate times, Theorem 5.3 with base zero would give zero slice energy in that past on every earlier positive slice. Approach the tip through interior points to contradict a nonzero value. Integrating the speed bound then gives (2). This stronger causal-past argument uses the energy estimate, not just the closed supports in (12). Theorem 5.6 gives smooth existence for smooth data on a spacelike Cauchy slice; the gradient defect $Z-\nabla d$ stays zero by homogeneous transport. The independent proof in §2 serves the joint formal construction, not a new propagation principle.

Alcubierre [4, (2)–(10), (18)–(19)] uses a moving center and an ADM shift equal to minus its velocity times a tanh profile. The cross-term sign and Eulerian normal agree with (1); his extrinsic curvature is $-K$ in our notation, and his density is stress, including $1/(8\pi)$ for $G_{\rm N}=1$, rather than $G[j]$. Here the cutoff is stationary and the pulse finite. Low [5, (2.2)–(2.3), Theorem 2.4, text after Corollary 2.5 and §4 Corollary 4.1] fixes causal matter equations and compares maximal developments with agreement outside the decision region $J^+(p)\cap\Sigma$. The printed constraint sources are normal density and projected momentum, not complete scalar Cauchy data: reflections can preserve them. Switching here fails the localized **field-data** comparison for a decision confined near the sender at launch; changing polarity leaves the metric unchanged. We prove no theorem on maximal developments.

This is one finite-slab reconstruction, distinct from stationary wall trace tests or cosmological residual classifications. Changing the action, prescribing a reader, or importing a complete vacuum prehistory would change the comparison. No apparatus, autonomous intervention or detector conclusion follows from such alternatives.

### 5.8. What a fixed time window loses

The aperture in (10a) shrinks with $\mu$. Instead keep the same smooth time weight in both settings, at every mark and for every drift [22]. The following comparison is analytical, including the part **past time 120**.

**Transfer to a common cylinder.** Take $0<\mu\le0.01$ (ample by §5.4), $\|\mathbf X-B\|\le0.1$, $119.5\le T\le120.5$. Both `Comparison` and `Inputs.kirchhoff` in [6, Challenge 140–177] stop at 120. But the proof of (5) still gives (2): $T<121$ keeps the moving support off the box sides of half-width $121+m_s$, and the zero-data, damping and tip arguments are unchanged. Compare $u_s$ directly with the uniform translate of the **untrimmed** integral (8), which has the same data and solves the uniform equation. A discrepancy requires a cutoff residual at $100\le w\le101$, $\|\mathbf Y\|\ge17$. As in §3, incoming support and outgoing reach give
$$
\|\mathbf Y-A-m_s I(w)e_1\|\le w+\rho,\qquad
\|B-\mathbf Y-Je_1\|\le120.6-w,\qquad 0\le J\le m_s .
$$
Even using $m_s\le1$, $\rho<1/2$ gives $-1.6\le Y_1\le2.5$, $20-Y_1-J\ge16.5$, hence $\|\mathbf Y\|^2\le2.5^2+20.6^2-16.5^2=158.36<17^2$. Thus with $d_{s,\mathbf X}=\|\mathbf X-A-m_s e_1\|$ and $119.89\le d_{s,\mathbf X}\le120.1$, rescaling the radial integral gives
$$
\sigma\psi_s(T,\mathbf X)=\frac{\epsilon\rho^2}{d_{s,\mathbf X}}\Pi((T-d_{s,\mathbf X})/\rho),\qquad
\Pi(\xi)=\tfrac12\int_{\min(|\xi|,1)}^1 u E(1-u^2)\,du .
\tag{22}
$$

**Polarity versus setting.** Let $\mathfrak w\ge0$ be smooth, nonzero and supported inside the time interval, $Z_{\mathfrak w}=\int\mathfrak w\,dT$. At these stationary exterior marks operational proper time has increment $L\,dT$, so $L$ cancels in the normalized average. Fixed windows here are in chart units, not fixed physical durations if $L$ varies. At fixed polarity set
$$
\begin{aligned}
\bar\psi_s&=\frac{\int\mathfrak w\psi_s\,dT}{Z_{\mathfrak w}},&
\Delta_{\mathfrak w}&=\sigma(\bar\psi_+-\bar\psi_-),\\
\sigma\bar\psi_s&=\frac{\epsilon\rho^3}{Z_{\mathfrak w}}\mathfrak J_\rho(d_{s,\mathbf X}),&
\mathfrak J_\rho(D)&=\frac1D\int_{-1}^1\Pi(\xi)\mathfrak w(D+\rho\xi)\,d\xi .
\end{aligned}
\tag{23}
$$
By symmetry and exchanging integrals the moments $\mathfrak c_n=\int_{-1}^1\xi^n\Pi(\xi)\,d\xi$ vanish for odd $n$ and equal $\int_0^1u^{n+2}E(1-u^2)\,du/(n+1)$ for even $n$. Multiply a smooth nonnegative cutoff equal to one on $[119.8,120.2]$ by $1,T,T^2$ in turn. Both entire packets fit on that plateau. The three scaled readings are
$$
\mathfrak c_0/D,\qquad \mathfrak c_0,\qquad \mathfrak c_0D+\rho^2\mathfrak c_2/D.
$$
All retain the polarity, with magnitudes of order $\epsilon\rho^3$. But $\Delta_{\mathfrak w}$ is respectively **positive, zero, negative**, since $\mathfrak c_2<\mathfrak c_0/3$ and
$0.99\mu< d_{-,\mathbf X} - d_{+,\mathbf X}=\mu[2(X_1+100)-\mu]/(d_{-,\mathbf X}+d_{+,\mathbf X})\le\mu$.
This survives any common spatial probability average. Cancellation already occurs at each mark: the $T$ moment of the flat velocity solution integrates the launch velocity over space divided by $4\pi$, by polar coordinates about the translated mark. Compare [23, §2.2 (5)–(7)]: displacement data with zero velocity give the **time derivative** of time times spherical mean, unlike (8). The transfer, not the classical mean identity, needs the cutoff argument.

**The clock matters [24, §3; 25].** Keep the chart weight equal to $T$ on the plateau but average with Einstein proper time $L(1-aT)\,dT$. This changes the measure, not the argument of the weight. The effective plateau weight is $T-aT^2$. With $d_\pm=d_{\pm,\mathbf X}$, the polarity-corrected contrast is now

$$
\frac{a\epsilon\rho^3(d_- - d_+)}
     {\int \mathfrak w(T)(1-aT)\,dT}
\left(\mathfrak c_0-\frac{\rho^2\mathfrak c_2}{d_+d_-}\right)>0 .
$$

The common normalization is positive. Thus the linear cancellation is specific to the operational measure used in (23) and below.

**Sharp order.** Uniformly on this distance range,
$$
|\mathfrak J_\rho'|\le\mathfrak c_0\big(\|\mathfrak w'\|_\infty/119+\|\mathfrak w\|_\infty/119^2\big).
$$
Thus $\Delta_{\mathfrak w}=O_{\mathfrak w}(\epsilon\rho^3\mu)$, with matching absolute order for the first and third windows. The launch ceiling and (20b) give an $O_{\mathfrak w}(\mu^4)$ bound over all tuples and matching examples **as the law varies**. At $B$ for the first window, $Z_{\mathfrak w}\Delta_{\mathfrak w}/(\epsilon\mu^4)\to\mathfrak c_0/(120^2\,10^{12})$. Midpoint sums with 512 and 2048 cells in the even-moment formula give $\mathfrak c_0\simeq0.03510074$, $\mathfrak c_2\simeq0.00392060$ (illustrations only). At $\mu=5\times10^{-13}$ with (20b), the normalized difference is below $1.36\times10^{-71}$ throughout the ball by $\mathfrak c_0<1/(3e)$ and $Z_{\mathfrak w}\ge0.4$ for this first window.

**Where cancellation is rigid.** Suppose $\Delta_{\mathfrak w}/(\epsilon\rho^3)=o(\mu)$ pointwise at every mark in the open ball as $\mu\downarrow0$. Differentiation under (23) gives $\mathfrak J_\rho'(D)\to\mathfrak c_0(\mathfrak w(D)/D)'$ uniformly. On the longitudinal diameter $d_{-,\mathbf X}=D$, $d_{+,\mathbf X}=D-\mu$ for every $119.9<D<120.1$. The mean value theorem therefore forces $\mathfrak w(T)$ to be proportional to $T$ throughout this interval. Conversely that form gives exact cancellation on each compact sub-ball for sufficiently small drift, since both packets then stay inside the interval. This is not uniqueness from a single spatial average.

At $B$ alone set $D=120$. Subtract $\mathfrak w(D)T/D$ locally, leaving the contrast numerator unchanged. If the remainder first has a nonzero Taylor coefficient $a_n$ at order $n\ge1$, uniform expansion on $|\xi|\le1$ gives
$$
\frac{Z_{\mathfrak w}\Delta_{\mathfrak w}}{\epsilon\rho^3}
=\frac{a_n\mu^n}{D}\int_{-1}^1\Pi(\xi)
\left[(-1+\xi/10^4)^n-(\xi/10^4)^n\right]d\xi+O(\mu^{n+1}).
$$
The first base is negative and strictly larger in modulus. The integral thus has sign $(-1)^n$. Adding either sign of a sufficiently small multiple of $(T-D)^n$ to $T$ before applying the cutoff realizes either sign at order $\epsilon\mu^{n+3}$. A flat remainder gives decay beyond every power after scaling, **not necessarily equality**. Add instead $E((T-D)^2)$ only for $T>D$, zero otherwise. The on packet misses this smooth addition; the off packet overlaps it on a half interval. Hence $0<-\Delta_{\mathfrak w}\le\epsilon\rho^3\mathfrak c_0 e^{-1/\rho^2}/(DZ_{\mathfrak w})$.

### 5.9. How large must a cancelling spatial aperture be?

Use the same operational window at all marks and drifts: multiply the cutoff in §5.8 by $T+\sin(\mathsf k T)$, $\mathsf k=20\pi$. It is nonnegative and strictly positive over both packets. Average $\Delta_{\mathfrak w}(B+\mathbf y)$ against a Borel probability $\mathfrak p$ on displacements $\|\mathbf y\|\le0.1$, common to the two settings. The outer radius is the maximum of $\|\mathbf y\|$ on its support. We use only (22)–(23) for $0<\mu\le0.01$, not existence of joint laws throughout that interval.

**Sharp support statement [25, 26].** If one fixed $\mathfrak p$ gives zero average contrast for a sequence of positive drifts tending to zero, its outer radius is at least $R_\star=\pi/\mathsf k=0.05$. At that radius the cancelling laws are exactly those concentrated on the sphere with $\mathsf u=y_1/R_\star$ uniform on $[-1,1]$. They cancel at every drift in the stated range. For smooth volume densities the same radius is an unattained infimum. In contrast, cancellation at one prescribed drift is possible strictly inside this radius.

**The spatial factor.** By evenness in (23),

$$
\mathfrak J_\rho(D)=\mathfrak c_0+\mathfrak A_\rho\frac{\sin(\mathsf k D)}{D},
\qquad
\mathfrak A_\rho=\int_{-1}^1\Pi(\xi)\cos(\mathsf k\rho\xi)\,d\xi>0 .
\tag{24}
$$

Indeed $\mathsf k\rho\le20\pi\,10^{-6}$. At $B$ the scaled contrast is $-\mathfrak A_\rho\sin(\mathsf k\mu)/(120-\mu)<0$ since $\mathsf k\,120$ is a multiple of $2\pi$. Both signed readings retain the chosen polarity, even after any of the spatial averages below.

Write $\operatorname{sinc}(x)=\sin(x)/x$ with value one at zero. For a uniform probability on a sphere of radius $R_{\rm sh}>0$ whose center is at distance $D>0$ from the translated source, the squared distance on the sphere is $D^2+R_{\rm sh}^2+2DR_{\rm sh}\mathsf u$ with $\mathsf u$ uniform on $[-1,1]$. Substitution of the distance $\varpi$ gives the mean of the oscillatory factor:

$$
\frac{1}{2DR_{\rm sh}}\int_{|D-R_{\rm sh}|}^{D+R_{\rm sh}}\sin(\mathsf k\varpi)\,d\varpi
=\frac{\sin(\mathsf kD)}D\operatorname{sinc}(\mathsf k R_{\rm sh}).
\tag{25}
$$

Use continuity at zero. Only the oscillatory term solves the spatial Helmholtz equation $(\Delta+\mathsf k^2)u=0$, smoothly even at the source. This is the classical three-dimensional spherical multiplier [27, §1 (1), (4)–(5)], not the division in (2) there, which fails at a zero. We vary the source along one axis with a weighted aperture, not a domain over all congruent copies as in [28, Example 2.3].

**Smooth examples.** Convolve the uniform sphere about zero with a smooth radial probability density supported on the closed ball of radius $0.005$, positive in its interior. The resulting density is smooth and nonnegative. For $R_{\rm sh}=0.04,0.05,0.06$ it is positive exactly on the open annulus $|\|\mathbf y\|-R_{\rm sh}|<0.005$: precisely there a cap of positive area meets the open bump. Its closed support fits within radius $0.065$. Applying (25) twice by spherical decomposition and Fubini multiplies the center contrast by $\operatorname{sinc}(\mathsf k R_{\rm sh})$ times the bump average of $\operatorname{sinc}(\mathsf k\|\mathbf y\|)$, the latter strictly positive. The three contrasts are therefore **negative, zero, positive**, respectively, with no quadrature needed.

More generally, for any permitted outer bound above $R_\star$, place smooth radial unit densities in two thin open annuli within the bound, just below and just above $R_\star$. Their sinc averages have opposite signs. Mix in inverse proportion to the absolute averages: by (25) this single density cancels for every drift. Radial symmetry was used for these constructions, not for the lower bound.

**Necessity without symmetry.** Define

$$
\mathfrak G(\mathsf z)=\sum_{n=0}^\infty\frac{(-\mathsf z)^n}{(2n+1)!},
\qquad
\mathfrak H(D)=\int\mathfrak G\!\left(\mathsf k^2(D^2+2D y_1+\|\mathbf y\|^2)\right)d\mathfrak p(\mathbf y).
\tag{26}
$$

For real $D$ the integrand is $\operatorname{sinc}(\mathsf k\|D e_1+\mathbf y\|)$. By (23)–(24) the averaged contrast equals

$$
\frac{\epsilon\rho^3\mathsf k\mathfrak A_\rho}{Z_{\mathfrak w}}
\left[\mathfrak H(120-\mu)-\mathfrak H(120)\right].
$$

All prefactors are positive. The series converges uniformly for bounded complex $D$ and all allowed $\mathbf y$, so $\mathfrak H$ is entire. Exact cancellations accumulating at zero drift force $\mathfrak H$ constant by the identity theorem. This continues a function of distance, **not** the physical transfer region. For real $D>0.1$ its magnitude is at most $1/[\mathsf k(D-0.1)]$, so it vanishes identically. In particular

$$
0=\mathfrak H(0)=\int\operatorname{sinc}(\mathsf k\|\mathbf y\|)\,d\mathfrak p(\mathbf y).
$$

The integrand is positive inside $R_\star$ and zero on its sphere. If the radius is at most $R_\star$, all mass must therefore lie on that sphere. This rules out every volume density at equality.

**Which boundary measures work?** On the sphere (26) sees only $\mathsf u=y_1/R_\star$. The uniform law of $\mathsf u$ suffices by (25). To prove necessity, expand at $D=0$ about the argument $\mathsf k^2R_\star^2=\pi^2$. The coefficient of $D^n$ in the integrand is a polynomial of degree at most $n$ in $\mathsf u$. Only taking the linear increment $2\mathsf k^2 R_\star D\mathsf u$ in all $n$ factors can produce $\mathsf u^n$, with coefficient

$$
(2\mathsf k^2R_\star)^n\,\mathfrak G^{(n)}(\pi^2)/n! .
$$

This coefficient is nonzero for every $n\ge1$. The series gives $4\mathsf z\mathfrak G''+6\mathfrak G'+\mathfrak G=0$. Differentiating $n$ times and putting $\mathfrak g_n=(-1)^n\mathfrak G^{(n)}$ yields, on the positive real axis,

$$
\left(\mathsf z^{n+3/2}\mathfrak g_{n+1}\right)'
=\tfrac14\mathsf z^{n+1/2}\mathfrak g_n .
\tag{27}
$$

The weighted term vanishes at zero. Since $\mathfrak g_0>0$ on $[0,\pi^2)$, integration gives $\mathfrak g_n>0$ on $(0,\pi^2]$ for every $n\ge1$. Now compare the zero function $\mathfrak H$ with the one from uniform $\mathsf u$. Mass fixes the zeroth moment and each successive coefficient fixes the next moment. Polynomials are dense in the continuous functions on $[-1,1]$, so the projected laws agree. Azimuth is unrestricted: even a fixed azimuth with uniform $\mathsf u$ works.

**One prescribed drift: a construction on the wider range.** For any one $0<\mu\le0.01$ a mixture chosen for that drift cancels within radius $0.026$. The derivative of $\mathfrak f(D)=\sin(\mathsf kD)/D$ has numerator $\mathsf kD\cos(\mathsf kD)-\sin(\mathsf kD)$ over $D^2$. It is positive on $[120-\mu,120]$ and negative on $[119.9745-\mu,119.9745]$. Relative to $120\mathsf k$ the phases lie in $[-0.2\pi,0]$ and $[-0.71\pi,-0.51\pi]$, respectively; in the second interval $\mathsf kD|\cos(\mathsf kD)|\ge119\mathsf k\sin(0.01\pi)>200$. Thus (24) gives strictly opposite contrasts at displacements $0$ and $-0.0255e_1$. By continuity, small smooth probability bumps about these points, each of radius less than $0.0005$, retain the signs. Mixing inversely to their absolute contrasts gives zero. No such fixed mixture works along drifts tending to zero.

**Sharp one-drift radius [30, §2; 31, §4; 32].** Now fix $0<\mu<7.2\times10^{-8}$, necessary for a joint tuple but not asserted sufficient. The minimum outer radius for cancellation is the first positive zero $\mathsf R_\mu$ of the forward mean slope

$$
\mathfrak q_\mu(\mathsf R)
=\frac{\mathfrak f(120+\mathsf R)-\mathfrak f(120+\mathsf R-\mu)}{\mu}
=\int_0^1\mathfrak f'(120+\mathsf R-u\mu)\,du .
\tag{28}
$$

It satisfies $0.0249978<\mathsf R_\mu<0.024998$. The unique minimizing probability is the point mass at $\mathsf R_\mu e_1$. For smooth volume densities $\mathsf R_\mu$ is the infimum, not a minimum.

To locate the zero, write $D=120+\xi$ locally. On $-0.025\le\xi\le0$ the derivative is positive by the signs of sine and cosine. On $0\le\xi\le0.0249$ use $\mathsf kD\cos(\mathsf k\xi)\ge120\mathsf k\sin(0.0001\mathsf k)>1$. On $0.0248\le\xi\le0.025$ we have strict concavity:

$$
D^3\mathfrak f''(D)=(2-\mathsf k^2D^2)\sin(\mathsf k\xi)-2\mathsf kD\cos(\mathsf k\xi)<0.
$$

Thus (28) is positive through $0.0249$ and strictly decreasing from there to $0.025$. For the narrow bracket set $\vartheta=\mathsf k(0.025-\xi)$, so the derivative numerator is $\mathsf kD\sin\vartheta-\cos\vartheta$. At $\mathsf R=0.0249978$, **throughout** the interval in (28), $2.2\times10^{-6}\le\vartheta/\mathsf k<2.272\times10^{-6}$, giving $\mathsf kD\sin\vartheta>1.04$. At $\mathsf R=0.024998$, $0<\vartheta/\mathsf k<2.072\times10^{-6}$ gives $\mathsf kD\sin\vartheta<0.982$ and $\cos\vartheta>0.999$. These bounds use $3.14159<\pi<3.14160$, $\vartheta-\vartheta^3/6\le\sin\vartheta\le\vartheta$ and $1-\vartheta^2/2\le\cos\vartheta\le1$. This proves the bracket and uniqueness there.

**Why off-axis support cannot improve the radius.** For $\|\mathbf y\|\le\mathsf R\le0.024998$ put $d_-=\|120e_1+\mathbf y\|$, $d_+=\|(120-\mu)e_1+\mathbf y\|$. Then $119.975<d_+<d_-$ and $d_- -d_+\le\mu$. By (23)–(24) the sign of the point contrast is the **opposite** of the sign of

$$
\frac{\mathfrak f(d_-)-\mathfrak f(d_+)}{d_- -d_+}
=\int_0^1\mathfrak f'\big((1-u)d_-+u d_+\big)\,du .
\tag{29}
$$

If $d_-\le120.0249$ this is positive. Otherwise $d_+>120.0248$ and both chords lie in the strictly concave interval. The two triangle inequalities give

$$
(1-u)d_-+u d_+\le120+\mathsf R-u\mu\qquad(0\le u\le1),
$$

strict throughout unless $\mathbf y=\mathsf R e_1$. Since $\mathfrak f'$ decreases there, (29) is at least (28), strictly greater away from that tip. It is the **normalized** slopes that compare: the two distance drops need not be equal. Below $\mathsf R_\mu$ every contrast is negative. At equality all are negative except the zero at the forward tip, forcing the stated point mass by nonnegativity. For every larger allowed bound choose a forward point strictly between contact and the lesser of that bound and $0.024998$. Its contrast is positive, while the center's is negative. Small smooth unit bumps about these points retain the signs and fit strictly inside the bound. Mixing as above proves the smooth infimum. The aperture may depend on $\mu$, unlike the single probability in (26).

**Causal return [31, §4].** At the forward contact the on packet center occurs at $120-\mu+\mathsf R_\mu$. The shift has ended everywhere, so a new local result from that event needs at least another $\mathsf R_\mu$ to reach $B$ in either metric. The earliest null return is $120-\mu+2\mathsf R_\mu>120$. At the example drift, bisection of (28) gives $\mathsf R_\mu\simeq0.02499788958$, about $7.50\times10^{15}$ operational Planck lengths at $\mathscr L=3\times10^{17}$, not the $3.75$ of (10a). For stable evaluation, multiply (28) by $(120+\mathsf R)(120+\mathsf R-\mu)$ and use the sine addition formulas. With $\vartheta_0=\mathsf k(\mathsf R-\mu/2)$ and $\vartheta_1=\mathsf k\mu/2$ the result is
$\mathsf k(120+\mathsf R-\mu/2)\cos\vartheta_0\operatorname{sinc}(\vartheta_1)-\sin\vartheta_0\cos\vartheta_1$.
The decimal illustrates the proved bracket.

This delay is not confined to the singular minimizer. Every cancelling probability within radius $0.024998$ must give positive mass to $d_->120.0249$ by (29). There $\|\mathbf y\|>0.0249$ and $d_+>120.0249-\mu$, so even a null return from the local on packet center takes until after $120.0498-\mu$. The radius restriction matters [35, §2; 36, §4]: a rear axial point $\mathbf y=-0.0255e_1$ and the center have opposite contrasts by (29)'s secant identity and the derivative signs, yet their on-center null returns both occur at $120-\mu$ (zero travel at the center). This bounds collection of **new** local readings in the stated small aperture, not precomputation from known data. A spatial average is not a detector or an earlier readout at its nominal center.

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

The earlier [8, Challenge 266–310, Main 1842–1960] proves comparison independently but assumes `Inputs` and positive magnitudes for its mission part. The definitions from `Pulse` through `Loaded` agree modulo comments and whitespace. Its example of changing an arbitrary extension without changing the slab is not nonuniqueness on the slab. Its illustrative parameters are not the positivity witness. In [6] `PulseRoot.wave` constructs the cutoff wave, `complete` supplies the inputs, and `realized` chooses one small drift, trims the fields and fixes the pair before `positive_realized` invokes the conditional lemma. `PulseJoint.μ` (Main 4242–72) is a cap, not the final drift. `compact_inputs` (6520ff.) preserves slab germs, not a specified exterior profile in its conclusion. The general mixed bound is not re-exported by this root. Neither receipt certifies (10a), the early selector formula, (15)–(29) including numerical loadings, launch energy, clock reweighting, spatial cancellation and return limits, the sharp-order or upper bounds, the rider, metric extensions or a detector.

| Project / root | Reported attempts [37] → exported plain receipt [8, 6] | SHA-256: frozen challenge, then submitted Main |
|---|---|---|
| `intrinsic-causal-mission` / `Mission.one` | 195 check error, 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`<br>`c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| `positive-pulse-realization` / `Mission.positive_realized` | 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`<br>`95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

**Internal attempt history.** The v1 reports [9, lines 120–123; 10, lines 95–100] give outcomes, not operation types [35, §4; 36, §6]. The 31 December 2026 internal reconciliation [37, lines 209–219] reports the following attempt records for **12 December 2026 UTC**: 195 at 07:18:23.223 was a check with one error, not a rejected submission or comparator verdict; 196 at 07:19:19.921 and 208 at 08:48:04.821 were lemma submissions recorded as proved, preceding verifications 162 and 177 respectively. These are reported attempt times, not comparator times. The hash given there for the lesson at 195 is not a hash of the failed source. Neither exported receipt lists attempts or independently establishes these labels.

**Public verification records.** Each exported plain receipt records accepted, exit 0, `nanoda` and `lean-default`. The corresponding `comparator.json` compares `Challenge` against `Main` for that root only, allowing `propext`, `Classical.choice`, `Quot.sound`. The `sorry` in a challenge is a specification hole, not its proof. Both toolchains are Lean `v4.35.0`. The two manifests have identical package records for Mathlib and eight transitive dependencies.

**Manifest warning [11, 32, 34].** Both Lake files request Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Both manifests give that resolved `rev` but `inputRev` is `v4.35.0`. The public Mathlib tag and both reported export heads agree with the commit. In Lean 4.35.0, Lake's `validateManifest` compares the request with **`inputRev`**, not `rev`; `materializeDeps` calls it before applying overrides. The different strings thus suffice to trigger the git-revision warning even with identical resolutions. This explains the warning mechanism, not which dependency trees or cached objects the original comparators used. Both receipts report matching build sidecars and run-file configurations, not a historical inventory of imported files.

**Ordered record.** The public [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) contains both Challenge/Main pairs above. Its direct child added [v1 and both first reports](https://github.com/benbromhead/alcubierre_metric/tree/a1d557c745da75adde325e13337354989fd598c7/research/papers) together. The [snapshot examined in the v2 reports](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research) still had v1; its direct child contains [v2 and both second reports](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439/research/papers). The next [manuscript revision, v3](https://github.com/benbromhead/alcubierre_metric/tree/39b544fb5eb94667673eef753e96070ec3c9559d/research/papers) includes all six reports. At the [v3 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/39b544fb5eb94667673eef753e96070ec3c9559d/research/proofs) the seven inputs, `SHA256SUMS` and `receipts.json` for each project matched the local exports by SHA-256. Each input matched both its checksum and receipt map. Full resolved pins are in [6, 8] and tabulated in [16, §7]. Receipt file hashes are `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70` (162) and `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce` (177).

| Before this revision | SHA-256 |
|---|---|
| R21 v1 | `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc` |
| Correctness [9] | `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6` |
| Physical relevance [10] | `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14` |
| R21 v2 | `f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b` |
| Correctness [13] | `904e9723e1da9416ddbd6f6d7aae6407ccb495c2eb6e4ec0d2bfe2bfe1612bf8` |
| Physical relevance [14] | `4bc41c86a84a08b39ec0d105f6db2f7ce4021e88a28f3ee2d80a71ce2b0ced49` |
| R21 v3 | `939c8f749dc31a66d266e2c33c00bb84009ae1f65a7710eeb26467333257ef71` |
| Correctness [16] | `7d6ddb1f59f602b68e87a2f50fa90548e84ae8c596cf9f24b9b969c86096097f` |
| Physical relevance [17] | `8bf861782b58353f140aba56893b4c0fba718f4057c99c42df3d3aa4cf0fe2df` |
| [R21 v4](https://github.com/benbromhead/alcubierre_metric/blob/e86e4b11cb4846e64c6e32d6ac19fa8003974573/research/papers/positive-pulse-realization.md) | `0929bb01ef70c825f8803fffd84ba81369fe2097b597ad4c29962864f3d47cdf` |
| [R21 v5](https://github.com/benbromhead/alcubierre_metric/blob/87deb2858f9a479ec35da9af662084abfcc28e51/research/papers/positive-pulse-realization.md) | `8b9dbe44f9723e4ccfc7d168f10221327b5e434bfcfd81ac746ac318b76306c8` |
| Correctness [29] | `bfb4c2020ab12f178a215c3aba6ed01600447edce2e26f4a7e40aadbb10acb86` |
| Physical relevance [24] | `2cbd4bac8b7bf86491d96749436701c59039812a59a06314d5d0797b632aa00e` |
| [R21 v6](https://github.com/benbromhead/alcubierre_metric/blob/d0988fe5a26e1124ba2783f45167aae438bcd5f2/research/papers/positive-pulse-realization.md) | `0e823e30e2a19ec1fe6e65b4c645314400e27ff1da97424baa06f92625fe40e1` |
| Correctness [30] | `0ff66c083e32e0073ff4ae0eeb1d1b160005298d0154a7b0d5ab687aa336f808` |
| Physical relevance [31] | `e2cffd2d07691ebec89265da9f6f3d4f694f7ced841338953f2a07bf54eba409` |
| [R21 v7](https://github.com/benbromhead/alcubierre_metric/blob/bb2b9a669f047d98537fd69a1c664a0b3a091d0c/research/papers/positive-pulse-realization.md) | `f0b4004bce5d8b263eaab5f76d43bbfc816131315fac63223362c9008599b4c2` |
| Correctness [35] | `698235a55dcb67dc7db339da1a07a5cdafb9b9f35531b1b96e324fa89e4e7e39` |
| Physical relevance [36] | `8c1c6f60af3d6176290628a61fe16376a10f21df5065e2853e8ede66933a3662` |
| [R21 v8](https://github.com/benbromhead/alcubierre_metric/blob/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85/research/papers/positive-pulse-realization.md) | `bddbaf85d87ff993d898a6a8776b5c884763ac9110a776b2adef9bc2df9b9535` |
| Correctness [40] | `cc615afd2bc50f23dd206a6e5be31d59d63a6dd4304ff7d400ea8ff6a664b450` |
| Physical relevance [41] | `c2c46491662c4498c811555e43ff2f40b9708f35ade377d625cd051a5740e7d0` |
| [R21 v9](https://github.com/benbromhead/alcubierre_metric/blob/861f6210099fe295dfac4dc439baa490b6e6c58f/research/papers/positive-pulse-realization.md) | `dc897aa55952c35a7b31fad955520557ac50b8884bd4ab4d3c78afeebcaa95c2` |
| Correctness [47] | `d9482c20cb7745f020727de9e07ac67857dec415a16bacafedee441cb517de85` |
| Physical relevance [48] | `d2dbcf0d9c445c5a61159797e709ece4c6c2a387f47f3804e2a1dc45e548871e` |

Both v1 reports requested revision. V2 separated launch, response and rider, added the axial and sufficient curvature bounds, and distinguished slab matter from continued metrics. Its reports [13, 14] accepted the scoped claims but retained the release hold. V3 incorporated the aperture and common loading estimates, including the origin lower bound $|q_t(t_c,0)|>615$ on the selector taper derivative [15]. The v2 physics report [14, §4, line 84] bounded the taper slope for a sufficient upper estimate but did not assess this lower bound [47, §6]. On v3, [16] requested a projection qualifier and [17] a substantive prior-art revision. Both separately examined the weighted estimate and independent loadings in [18], not then in the manuscript. Their checks do not cover the full later sharpenings [19, 20] or constitute peer review of this revision.

V4 qualified the projection, added the unconstrained precedent [21], early selector test, sharper loading limits and independent budgets. The [v4 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/e86e4b11cb4846e64c6e32d6ac19fa8003974573/research/proofs) matches both local seven-input sets, checksum lists and receipts. The interrupted v4 assignments supplied no report pair [22].

The [v5 commit](https://github.com/benbromhead/alcubierre_metric/commit/87deb2858f9a479ec35da9af662084abfcc28e51) added §5.8 and both reports [29, 24] together; its [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/47f542b5936472302697d843e210745c5939722a/research/papers/positive-pulse-realization.md) still has v4. All eight reports and both [v5 proof exports](https://github.com/benbromhead/alcubierre_metric/tree/87deb2858f9a479ec35da9af662084abfcc28e51/research/proofs) match the local files by SHA-256, including both seven-input sets against their checksum and receipt maps. The v5 reports supported the scoped result but held release. They examined the shell examples separately, not the sharp support and equality proof. V6 incorporates the clock comparison and §5.9 analytically [25, 26]; neither root changes.

The [v6 commit](https://github.com/benbromhead/alcubierre_metric/commit/d0988fe5a26e1124ba2783f45167aae438bcd5f2) added reports 9 and 10 [30, 31] with the revision; its [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/9865df7e8861ef06a5f0b32b9e6d41a6251be8c8/research/papers/positive-pulse-realization.md) still carries v5. The public comparison [33] records matching v6 and all ten report hashes. At the [v6 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/d0988fe5a26e1124ba2783f45167aae438bcd5f2/research/proofs) both public checksum lists and receipt maps agree with the respective seven local input hashes. The v6 reports include independent frame reductions [30, §5; 31, §7]. They supported the fixed-aperture result and separately examined the one-drift argument, not then part of v6. They disagreed on the signs of the active distances. V7 follows [30, §1] in (5a), correcting the interpretation in [31, §1] without altering either report. It adds the component estimate in §5.5 and the one-drift proof and return constraint in §5.9. Neither root changes.

The [v7 commit](https://github.com/benbromhead/alcubierre_metric/commit/bb2b9a669f047d98537fd69a1c664a0b3a091d0c) contains reports 11 and 12 [35, 36]; its [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-pulse-realization.md) has v6. The reports' public checks ended at v6. The later comparison [38] covers v7, its pair and parent. Public bytes at v7 match all twelve report hashes above. In the [v7 proof exports](https://github.com/benbromhead/alcubierre_metric/tree/bb2b9a669f047d98537fd69a1c664a0b3a091d0c/research/proofs), all seven inputs per project match both checksum and receipt maps, the two receipt hashes are unchanged, and all nine resolved revisions match public commit metadata. The path record [39] gives seven manuscript revisions; each immediate parent from v2 through v7 carries the preceding manuscript digest.

Both v7 agent reports independently support (5a) and the restricted return bound, include coordinate reductions [35, §5; 36, §7] and question the attribution of attempt types. V8 separates that history from receipt evidence, makes the return restriction explicit and adds the analytical target tests (21a–b) from [36–38]. Neither root changes.

The [v8 commit](https://github.com/benbromhead/alcubierre_metric/commit/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85) added reports 13 and 14 [40, 41] with the manuscript. Their publication checks stopped at v7. The [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-pulse-realization.md) still has v7. The pinned path history [46] gives the eight revisions above in order; from v2 onward each parent carries the preceding digest. The public v8 manuscript and all fourteen reports match the table. At the [v8 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85/research/proofs) both nine-file exports match the local files, each seven-input set agrees with its checksum and receipt maps, and all nine resolved revisions match public commit metadata [6, 8, 43]. This establishes availability and static agreement, not the historical build environment.

Both v8 agent reports supported the two sampled tests and the restricted return claim but held submission. They separately identified the failure away from the sampled shell and derived the constrained point limit [40, §3; 41, §3]. V9 adds the analytical all-plane reduction, sufficient scales and constrained optimization in §5.5. The shrinking-margin and crossing analyses [42–44] go beyond those reports. Neither root nor either receipt changes. No result on two-stream collection or spectral optimization is presumed.

The [v9 commit](https://github.com/benbromhead/alcubierre_metric/commit/861f6210099fe295dfac4dc439baa490b6e6c58f) added reports 15 and 16 [47, 48] with the manuscript; their public checks stopped at v8. Its [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/f6debd56fc4667d680a0d9dd74a1f84bb477129e/research/papers/positive-pulse-realization.md) still carries v8. The pinned path [53] gives the nine manuscript revisions in table order; each parent from v2 onward carries the preceding digest. Public v9 bytes match the manuscript and all sixteen report hashes above [50]. Both [v9 proof exports](https://github.com/benbromhead/alcubierre_metric/tree/861f6210099fe295dfac4dc439baa490b6e6c58f/research/proofs) match the nine local files per project, including the seven inputs against both checksum and receipt maps. All nine resolved revisions match public commit metadata. This checks availability, not historical use.

Both v9 agent reports supported (21c–h) but held release. Their independent coordinate calculations [47, §7; 48, §7] include spacetime Ricci and full launch target arrays. They separately tested the future center and leading cylinder optimum [47, §2; 48, §3]. The sufficient cylinder scales and the higher-order comparison in (21m–n) use further analytical work [49–52], not those reports' verdicts or either comparator.

**Submission remains on hold.** Public static inputs through v9 are not independent replay. The failed check's source and full diagnostic, historical build and checker logs, actual dependency checkouts, overrides and caches are internal-only or unavailable, not replayable from these exports. No new proof job or publication of this candidate is claimed. Require public byte and history checks through the release candidate, separate correctness and physical-relevance assessments with independently run, attached calculations on the same revised digest including (21i–n), and a separately authorized clean replay of both exact roots recording dependency checkouts, overrides, checker versions, configurations, logs, exit records and warning reconciliation. A clean run cannot by itself identify historical imports. **Human QFT-on-curved-spacetime specialist review of the exact candidate before submission**, including the physical status of the launch and short-cylinder tests, a dated decision and disposition of objections remain required.

## References

1. Mathlib, [SmoothTransition, definitions of `expNegInvGlue` and `Real.smoothTransition`](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
2. G. G. L. Nashed and S. Nojiri, [General geometry realized by four-scalar model and application to $f(Q)$ gravity](https://arxiv.org/html/2402.12860v2#S3), v2 §III (14)–(22); §II (3) in [v2](https://arxiv.org/html/2402.12860v2#S2.E3) and [v1](https://arxiv.org/html/2402.12860v1#S2.E3).
3. C. Bär, [Green-hyperbolic operators on globally hyperbolic spacetimes](https://arxiv.org/pdf/1310.0738v2#page=19), v2 §1.1, pp. 19–23: Definition 5.1, Example 5.2, [Theorem 5.3](https://arxiv.org/pdf/1310.0738v2#page=20), Corollaries 5.4 (12), 5.5 and [Theorem 5.6](https://arxiv.org/pdf/1310.0738v2#page=23).
4. M. Alcubierre, [The warp drive: hyper-fast travel within general relativity](https://arxiv.org/pdf/gr-qc/0009013#page=4), pp. 4–5, 8.
5. R. J. Low, [Speed limits in general relativity](https://arxiv.org/pdf/gr-qc/9812067v1#page=5), §§2, 4.
6. [Positive pulse specification](../proofs/positive-pulse-realization/Challenge.lean#L198-L240), [proof](../proofs/positive-pulse-realization/src/Main.lean#L7170-L7238), [receipt 177 and input hashes](../proofs/positive-pulse-realization/receipts.json), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [Lake request](../proofs/positive-pulse-realization/lakefile.toml), [toolchain](../proofs/positive-pulse-realization/lean-toolchain), [comparator](../proofs/positive-pulse-realization/comparator.json).
7. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/html/1704.00353v4#S1), Theorem 1.
8. [Intrinsic comparison specification](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [proof](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960), [receipt 162 and input hashes](../proofs/intrinsic-causal-mission/receipts.json), [manifest](../proofs/intrinsic-causal-mission/lake-manifest.json), [Lake request](../proofs/intrinsic-causal-mission/lakefile.toml), [toolchain](../proofs/intrinsic-causal-mission/lean-toolchain), [comparator](../proofs/intrinsic-causal-mission/comparator.json).
9. [Correctness report on v1](positive-pulse-realization.review.md), “Additional necessary bounds” and [coordinate-jet calculation](positive-pulse-realization.review.md#independent-runnable-calculation).
10. [Physical relevance report on v1](positive-pulse-realization.review2.md), “How small is this witness?”, “What happens at the cuts?” and [independent calculation](positive-pulse-realization.review2.md#attached-independent-calculation).
11. [Archive procedure and provenance limits](../proofs.md#what-the-archive-establishes).
12. M. Kunzinger, R. Steinbauer and J. A. Vickers, [The Penrose singularity theorem in regularity $C^{1,1}$](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1), Theorem 1.1 and Remark 1.2(a)–(b).
13. [Correctness report on v2](positive-pulse-realization.review3.md), §§3, 5–7: selector taper, aperture, gradient bounds, public sources and [polynomial check](positive-pulse-realization.review3.md#7-independent-reproducible-calculation).
14. [Physical relevance report on v2](positive-pulse-realization.review4.md), §§1–2, 4–6: residuals, operational edge, finite sampling, all-time linear waves and [coordinate check](positive-pulse-realization.review4.md#6-independently-executed-calculation).
15. [Analytical notes and revision record, 28 December 2026](../../logs/20261228T080002Z.md), “Receiver resolution”, “Explicit example and its limitations”, “Wall resolution”, “Selector cost” and “Positive pulse review” (P12t.8, .11–13; R21v2E1–2).
16. [Correctness report on v3](positive-pulse-realization.review5.md), §§2, 4, 6–8: projection, center test, weighted estimate, static provenance and [coordinate reduction](positive-pulse-realization.review5.md#8-independently-executed-calculation).
17. [Physical relevance report on v3](positive-pulse-realization.review6.md), §§1–5, 7: prior art, early selector, trim, independent loadings and [frame reduction](positive-pulse-realization.review6.md#7-independent-runnable-calculation).
18. [Separate loading budgets](../../logs/20261228T230002Z.md#separate-loading-budgets), P12t.14–15a; [selector and receiver](../../logs/20261228T230002Z.md#selector-and-receiver), P12t.16–17; [center and drift tests](../../logs/20261228T230002Z.md#center-and-drift-tests), P12t.18–19.
19. [Off packet maximum](../../logs/20261229T000002Z.md#off-packet-maximum), P12t.18a, and preceding final-trim calculation.
20. [Pulse bound recheck](../../logs/20261229T010002Z.md#pulse-bound-recheck), independent integer sums for P12t.18a.
21. M. Vasilić, [Geometric sigma model of the Universe](https://arxiv.org/pdf/1507.03093v6#page=3), v6, pp. 3–5, end of §I and §II (1)–(6); [pp. 5–6, (7)–(14) and Ricci components following (10)](https://arxiv.org/pdf/1507.03093v6#page=5).
22. [Fixed windows and the v4 review record](../../logs/20261229T140002Z.md#reading-a-pulse-without-shrinking-the-receiver), P12t.20–21b and “Pulse disposition”; [rigidity and central jets](../../logs/20261229T190002Z.md#L54-L74), P12t.22–23a.
23. P. Kuchment and L. Kunyansky, [Mathematics of Photoacoustic and Thermoacoustic Tomography](https://arxiv.org/html/0912.2022v1#S2.SS2), v1 §2.2 (5)–(7), homogeneous three-dimensional displacement problem.
24. [Physical relevance report on v5](positive-pulse-realization.review8.md), §§2–3, 5, 7: probe energy, clock, shell support, public record and [coordinate calculation](positive-pulse-realization.review8.md#7-independent-runnable-calculation).
25. [Spatial averages](../../logs/20261230T100002Z.md#a-spatial-average-can-erase-a-nonlinear-time-test), P12t.24–24c; [probe energy and clock choice](../../logs/20261230T100002Z.md#probe-energy-and-clock-choice), P12t.25–26; [v5 disposition](../../logs/20261230T100002Z.md#pulse-review).
26. [Receiver support without symmetry](../../logs/20261230T110002Z.md#receiver-support-without-symmetry), P12t.24d–24f; [public order through v5](../../logs/20261230T110002Z.md#intake-and-pulse-history).
27. N. Kuznetsov, [Metaharmonic functions: mean flux theorem, its converse and related properties](https://arxiv.org/html/2004.03433v1#S1.E4), v1 §1 (1)–(5).
28. P.-Z. Kow, S. Larson, M. Salo and H. Shahgholian, [Quadrature domains for the Helmholtz equation with applications to non-scattering phenomena](https://arxiv.org/html/2204.13934v2#S2.Thmthm3), v2 §2, Example 2.3.
29. [Correctness report on v5](positive-pulse-realization.review7.md), §§3–5: windows, shell support, public record and [polynomial calculation](positive-pulse-realization.review7.md#5-independent-runnable-calculation).
30. [Correctness report on v6](positive-pulse-realization.review9.md), §§1–2, 4–5: moving weight, normalized chords, provenance and [frame calculation](positive-pulse-realization.review9.md#5-independent-calculation).
31. [Physical relevance report on v6](positive-pulse-realization.review10.md), §§1–2, 4, 6–7: sign discrepancy, component energy, forward contact and return, [frame calculation](positive-pulse-realization.review10.md#7-independent-runnable-calculation).
32. [One prescribed drift](../../logs/20261231T010002Z.md#one-prescribed-drift), P12t.24g–h; [return and release evidence](../../logs/20261231T010002Z.md#receiver-findings-and-handoff), P12t.24i; [overshoot signs](../../logs/20261231T010002Z.md#rechecks-on-v6), P12t.27.
33. [Public pulse history and preceding sign and contact checks](../../logs/20261231T020002Z.md#L77-L83); [manuscript path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-pulse-realization.md).
34. [Lean 4.35.0 tag](https://api.github.com/repos/leanprover/lean4/git/ref/tags/v4.35.0), [Lake, `Resolve.lean` lines 566–581, 599–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613); [Mathlib 4.35.0 tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0).
35. [Correctness report on v7](positive-pulse-realization.review11.md), §§1–2, 4–5: overshoots, return restriction, attempt evidence and [coordinate reduction](positive-pulse-realization.review11.md#5-independent-runnable-calculation).
36. [Physical relevance report on v7](positive-pulse-realization.review12.md), §§1, 3–4, 6–7: target plane, return restriction, attempt evidence and [coordinate reduction](positive-pulse-realization.review12.md#7-independent-calculation).
37. Internal record, 31 December 2026, 16:00:03 UTC: [target-space calculation](../../logs/20261231T160003Z.md#L100-L110), [operation evidence for the pulse](../../logs/20261231T160003Z.md#L209-L219) and [v7 decision](../../logs/20261231T160003Z.md#L232-L278).
38. [Pulse rechecks, 31 December 2026, 17:00:03 UTC](../../logs/20261231T170003Z.md#L75-L90), public v7 and parent comparison, spatial and mixed target planes.
39. [Public manuscript revisions and immediate parents through v7](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=bb2b9a669f047d98537fd69a1c664a0b3a091d0c&path=research/papers/positive-pulse-realization.md).
40. [Correctness report on v8](positive-pulse-realization.review13.md), §§3, 6–7: sampled planes, separate constrained limit, public history and [coordinate calculation](positive-pulse-realization.review13.md#7-independent-runnable-calculation).
41. [Physical relevance report on v8](positive-pulse-realization.review14.md), §§3, 5–6: target wedges, sufficient replacement scales, fixed radius and [coordinate calculation](positive-pulse-realization.review14.md#6-independent-runnable-calculation).
42. [All target planes over the packet](../../logs/20270101T080003Z.md#all-target-planes-over-the-packet), P12t.30b–c; [constrained loading](../../logs/20270101T080003Z.md#the-optimal-loading-with-a-radius-constraint), P12t.31–31b; [attempt trail](../../logs/20270101T080003Z.md#publication-and-attempt-trail) and [v8 disposition](../../logs/20270101T080003Z.md#pulse-review).
43. [Public v8 comparison and receipt limits](../../logs/20270101T090003Z.md#L12-L20); [pulse radius and loading](../../logs/20270101T090003Z.md#pulse-radius-and-loading), P12t.30b–31c, including the moving-budget check.
44. [Pulse crossover](../../logs/20270101T100003Z.md#pulse-crossover), P12t.31c, second-order budget check.
45. A. Helset, E. E. Jenkins and A. V. Manohar, [Geometry in Scattering Amplitudes](https://arxiv.org/pdf/2210.08000v2#page=1), v2 p. 1 (1), [p. 2 opening assumptions and (20)–(21)](https://arxiv.org/pdf/2210.08000v2#page=2), [p. 3 (22)–(23)](https://arxiv.org/pdf/2210.08000v2#page=3).
46. [Public manuscript revisions and immediate parents through v8](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85&path=research/papers/positive-pulse-realization.md).
47. [Correctness report on v9](positive-pulse-realization.review15.md), §§1–2, 6–7: launch optimum, cylinder test, taper history and [coordinate calculation](positive-pulse-realization.review15.md#7-independent-runnable-calculation).
48. [Physical relevance report on v9](positive-pulse-realization.review16.md), §§2–3, 6–7: launch and cylinder scales, public evidence and [coordinate calculation](positive-pulse-realization.review16.md#7-independent-runnable-calculation).
49. [The first packet time](../../logs/20270101T230003Z.md#the-first-packet-time), P12t.32–33a; [v9 disposition](../../logs/20270101T230003Z.md#pulse-review).
50. [Public v9 comparison](../../logs/20270102T000003Z.md#L11), [cylinder bounds](../../logs/20270102T000003Z.md#from-launch-to-a-packet-time) and [localization and quadratic correction](../../logs/20270102T000003Z.md#which-time-and-plane-set-the-correction), P12t.32–35.
51. [Center comparison and cubic correction](../../logs/20270102T010003Z.md#L218-L234), P12t.34–36.
52. [Cubic inversion recheck](../../logs/20270102T020003Z.md#L216), P12t.36.
53. [Public manuscript revisions and immediate parents through v9](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=861f6210099fe295dfac4dc439baa490b6e6c58f&path=research/papers/positive-pulse-realization.md).
