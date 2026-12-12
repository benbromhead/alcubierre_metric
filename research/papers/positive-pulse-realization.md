# One positive kinetic law for a pulsed shift and four signed loadings

## Abstract

Can a reconstruction that encodes one geometry accommodate two settings and both signs of a probe **without changing its coefficients**? We construct a smooth six-scalar kinetic law in a four-dimensional coordinate model on $-1<t<121$, with all of $\mathbb R^3$ as space. Four material coordinates equal the chart coordinates. A transverse selector and a radial probe start with zero displacement and disjoint velocity supports. The two shifts are zero and $\mu I'(t)f(r)$, with $I$ rising from 0 to 1 over $[100,101]$ and $f$ falling from 1 to 0 over $[17,18]$. For $a=10^{-3}$, one sufficiently small $0<\mu\le1$, packet radius $\rho=\mu/10^4$ and one jointly chosen positive loading pair $h,\epsilon$, the material matrix is positive definite at **all** target arguments. The signed field at the receiver has magnitude at least $\epsilon e^{-4/3}\rho^2/1920$ on setting at $120-\mu$; off setting it vanishes through $120-\mu/2$. These are scalar values, not detector outputs. The proof constructs the unsigned waves, establishes finite propagation independently of them, and puts **both** curvature profiles and wave gradients into the law. The result concerns coordinate Ricci and two wave equations, not arbitrary interventions, a global coupled development or new fundamental matter.

## 1. Statement and conventions

Use $(-+++)$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$ and $R_{bd}=R^a{}_{bad}$. Coordinates and field values are dimensionless; §5 restores units. Spatial norms are Euclidean. The marks are fixed in these coordinates, not in an asymptotic reference frame.

| Symbol | Meaning |
|---|---|
| $p=(t,\mathbf x)$, $\mathbf x=(x,y,z)$, $r$ | chart point, spatial position and $\lVert\mathbf x\rVert$ |
| $A,B,d_A$ | spatial marks $(-100,0,0),(20,0,0)$ and distance to $A$ |
| $I,f,m,b_m$ | cumulative pulse, radial cutoff, drift parameter and $m I'(t)f(r)$ |
| $s,\sigma$ | signs in $\{-1,+1\}$: setting (off/on) and probe polarity |
| $\mu,m_s,\rho$ | positive shift amplitude, $(1+s)\mu/2$ and packet radius |
| $a,\Omega,F$ | positive slope magnitude, conformal scale and $\Omega^{-2}$ |
| $j_m,g_m,\mathcal R_m,G[\cdot]$ | operational metric, Einstein metric, $\operatorname{Ric}(g_m)$ and Einstein tensor operator |
| $\Phi,q,\chi,u_s,U,\psi$ | material map, unsigned and signed selector, unsigned probe, flat reference and signed probe |
| $H,c,h,\epsilon$ | material block, selector argument, selector weight and probe loading magnitude |
| $D_m,N_m$ | divergence wave operator of $j_m$ and $\partial_t+b_m\partial_x$ |
| $L,\ell_P,M_*$ | chart length unit, Planck length and reduced Planck mass |

A `Pulse` is a smooth nondecreasing $I$ equal to 0 for $t\le100$ and 1 for $t\ge101$, and a smooth $f$ valued in $[0,1]$ on nonnegative radii, equal to 1 through radius 17 and 0 from 18. No monotonicity of $f$ is required. Put

$$
\begin{aligned}
j_m&=-dt^2+(dx-b_mdt)^2+dy^2+dz^2,\\
g_m&=\Omega^2j_m,\quad D_m w=\partial_i(j_m^{ij}\partial_j w)
=-\partial_t(N_m w)+\Delta w-\partial_x(b_m N_m w).
\end{aligned}\tag{1}
$$

Here $i,j$ range over the four coordinates. Inverting the $t,x$ block gives entries $-1,-b_m,1-b_m^2$ in the upper triangle, with $\det j_m=-1$. Thus $\sqrt{-\det g_m}\,g_m^{-1}=\Omega^2 j_m^{-1}$. These elementary metric identifications explain the arrays used in the statement.

**Theorem (P12t, coordinate version).** There are three conjuncts, with separate quantifiers.

1. **Comparison.** For every pulse and $m\ge0$, if two smooth functions on $\mathbb R^4$ have equal values and equal time derivatives at $t=0$ but differ at $(T,\mathbf X)$, $0<T\le120$, then their $D_m$ outputs differ at some $(w,\mathbf Y)$ with
   $$
   0<w<T,\qquad \lVert\mathbf X-\mathbf Y-J e_1\rVert\le T-w,\qquad 0\le J\le m(I(T)-I(w)).\tag{2}
   $$
   Here $e_1$ points in the $x$ direction. This is an enclosure, not an assertion of a causal path realizing that $J$.
2. **Existence.** For every pulse, every **real** $m$ and every compactly supported smooth spatial velocity, there is a smooth function on $\mathbb R^4$ with that velocity and zero displacement at $t=0$ solving $D_m w_0=0$ on the open slab $-1<t<121$. No equation is required of its extension outside the slab.
3. **Joint realization.** There is a single tuple described below with the stated initial data, positive coefficients, four loaded identities (4), arrival comparisons and readings (9)–(10). Neither a wave nor a positive matrix is an existence assumption in this conjunct. It is not a statement for all pulses, drift amplitudes or loadings.

For the third part use $E(u)=e^{-1/u}$ for $u>0$ and zero otherwise, and $S(u)=E(u)/(E(u)+E(1-u))$ [1]. Set

$$
\begin{aligned}
I(t)&=S(t-100),& f(r)&=1-S(r-17),\\
\Omega(t)&=1-atS(124-t),& a&=1/1000,\\
v(d)&=E(1-d^2/\rho^2),&\rho&=\mu/10000,\\
\gamma(c)&=S(c+1/2),&\tau(t)&=S(t+2)S(122-t).
\end{aligned}\tag{3}
$$

In particular $123a<1/4$, $\Omega>0$ everywhere, $\Omega=1-at$ on $[-3,123]$, $0<\rho<\mu/2$, $0<\mu\le1$ and $\mu I'<1$. The unsigned fields $q,u_s,U$ are smooth. All start at zero. The velocities of $u_s,U$ are $v(d_A)$; $U$ is flat on the slab in the sense $D_0U=0$, and has the radial representation in §3. The selector velocity vanishes if $|y|<10$ or $r>190$ and is $-a$ at $(x,y,z)=(0,20,0)$. On $99<t<122$, $r<43$ one has $q=1$. On the slab $D_{m_s}u_s=0$ and $\partial_i(\Omega^2 j_0^{ij}\partial_jq)=0$.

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

**Why a cutoff wave exists.** The uniform translation used later need not solve the cutoff equation outside the core. The proof instead constructs a solution. Choose $R_0>18$ enclosing the data, periodize on a cube of half-width $H_0=R_0+124$, and use spatial Fourier modes $k\in\mathbb Z^3$, frequencies $\xi_k=\pi k/H_0$. Coefficients of the data and cutoff decay faster than any power, by sampling the Fourier transforms of smooth compactly supported functions. For the projection $P_n$ to $|k|_\infty\le n$, solve the finite linear system

$$
\partial_t W_n=V_n-P_n(b\partial_xW_n),\qquad
\partial_t V_n=\Delta W_n-\partial_x P_n(bV_n),\tag{6}
$$

with zero displacement and projected velocity. Products use convolution, not pointwise multiplication of coefficient arrays. Include $Z_n=\nabla W_n$ as three exact derived rows. The free derivative couplings between $V_n$ and $Z_n$ cancel in the real energy pairing. Differentiating the first equation gives the transport of $Z_n$ plus $-(\nabla b)(Z_n)_1$ under projection; this step uses the gradient constraint. The symmetric part of transport is controlled by derivatives of $b$, since the spatial differentiation multiplier is skew-adjoint and multiplication by the real cutoff is self-adjoint.

More explicitly, weight the five rows by $(1+|\xi_k|^2)^{j/2}$ in $\ell^2$, denoting the norm by $\|\cdot\|_j$. Commuting spatial derivatives through multiplication puts a derivative on the coefficient for every commutator. Summability of its differentiated Fourier coefficients then gives, for the unprojected row operator $\mathcal A(t)$, a quadratic-form bound $|2\langle Y,\mathcal A Y\rangle_j|\le K_j\|Y\|_j^2$ and a **one-derivative loss** $\|\mathcal A Y\|_j\le C_j\|Y\|_{j+1}$. Projection commutes with the weights. The tail inequality $\|(1-P_n)Y\|_j\le C_*\|Y\|_{j+1}/(n+1)$ applied to the evolution therefore needs a uniform $j+2$ estimate. The energy bound in both time directions supplies it. Comparing two cutoffs as forced unprojected evolutions gives a uniform $O_j((n+1)^{-1})$ error to the limit on $[-123,123]$ in each grade, with constants depending on the fixed data, pulse, box and drift. This is not a uniform sharp-wall or shrinking-packet rate.

The limits have summable mode bounds after every polynomial weight (use higher grades). These bounds pass convolution and time differentiation through the series, first in the two modal equations and then inductively for higher time derivatives. Fourier inversion recovers the initial velocity and cutoff; taking the real part gives the required periodic solution. To remove the periodic copies, the annulus $R_0<r<2H_0-R_0$ has flat operator and zero initial velocity. For $-2<t<122$, $R_0+|t|<r<H_0$, the flat comparison cone stays in that annulus. Compare with time times the periodically extended velocity, which has identical initial data globally and vanishes locally there. Dilation of all coordinates by the query time reduces a nonzero time to time one, including time reversal. This proves vanishing in a collar before extending by zero at $r=H_0$. A smooth time cutoff equals one on the requested slab and vanishes outside $(-2,122)$. Support was recovered **after** taking the limit, not attributed to a Fourier projection.

## 3. Preparing the unsigned fields and comparing the readings

**Selector.** Let $P_a(y)=S(y-10)(1-ay)-S(-y-10)(1+ay)$ and $V_a(\mathbf x)=P_a'(y)S(190^2-r^2)$. Before the final support trim, take

$$
\Omega q=\frac{t}{4\pi}\int_{\mathbb S^2}V_a(\mathbf x+t\omega)\,d\omega.\tag{7}
$$

At $t=0$ the displacement is zero and the velocity is $V_a$. To check the flat wave equation, write the sphere with polar axis $y$. For $t\ne0$ the difference $(\Delta-\partial_t^2)(t V_a(\mathbf x+t\omega))$ is $t^{-1}\Delta_{\mathbb S^2}V_a(\mathbf x+t\omega)$; the polar boundary term vanishes by the sine factor and the azimuthal terms cancel by periodicity. Smooth differentiation covers $t=0$. On the slab $\Omega''=0$, so the density wave operator on $q$ is $\Omega D_0(\Omega q)$. On the specified plateau $r+t<165$; the radial cutoff is one throughout the integral. The angular average reduces to $[P_a(y+t)-P_a(y-t)]/2=1-at$ since $y+t>56$, $y-t<-56$. Thus a *free*, spatially separated seed produces the entire required constant region, rather than prescribing it at the switch.

**Flat packet.** Define $A_v(l)=l v(|l|)$ and

$$
U(t,\mathbf x)=\frac12\int_{-1}^1 A_v(t+\lambda d_A)\,d\lambda.
\tag{8}
$$

The integrand uses a smooth odd function. The result is even in the radial argument $d_A$ and lifts smoothly through the center: for any smooth even radial profile $K$, $K_r/r=\int_0^1 K_{rr}(t,\lambda r)\,d\lambda$ extends smoothly and evenly, so spatial differentiation can be iterated. Multiplication by $2d_A$ gives a difference of values of the even primitive of $A_v$ at $t\pm d_A$. This proves the radial wave equation off the center and then everywhere by continuity. Oddness gives zero displacement; integrating $A_v'$ gives initial velocity $v(d_A)$. Use $u_-=U$ and construct $u_+$ by (6). Here and below a subscript $+$ or $-$ on $u$ denotes the setting, **not** probe polarity.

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

The upper estimate is an elementary supplement. Off setting the lower integration limit exceeds $\rho$ through $120-\mu/2$. In fact (9) gives first nonzero **infima** $120-m_s-\rho$, with zero value at contact, not a jump there. Positivity immediately after contact uses $v>0$ inside its support. The off silence is a statement at $B$, not throughout a spacetime diamond.

**Independent arrival test.** `Mixed` uses continuous longitudinal position, nonnegative transverse radius and cumulative drift starting at zero. The initial projected point lies in the closed radius-$R$ ball about $A$, the final point is $B$. On every subinterval the drift increment lies between zero and $m\Delta I$, with equality to the upper bound on intervals inside the core. The projected displacement after subtracting the longitudinal drift has norm at most the elapsed time. `arrivals` additionally fixes the derivative of the drift to the actual $b_m$ along the path at interior times. The first-coordinate inequality gives $T\ge120-R-m$ for $0\le m\le\mu$. At $R=0$ the axis path $x=-100+t+mI(t)$ with drift $mI(t)$ attains the bound: throughout the pulse it stays in the core. The two least times are therefore $120-\mu,120$. No off arrival from the radius-$\rho$ ball occurs through $120-\mu/2<120-\rho$. This projection argument and the field comparison prove different assertions. The data do not consist of a point source.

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

**Simultaneous positivity.** In $-2<t<122$ the unshifted connection is $\Gamma^k_{ij}=(\Omega'/\Omega)(\delta_i^0\delta_j^k+\delta_j^0\delta_i^k+\eta_{ij}\delta_0^k)$ with $\eta=j_0$. Its Ricci components are $-3(\Omega'/\Omega)'$ and $[(\Omega'/\Omega)'+2(\Omega'/\Omega)^2]\delta_{ij}$ in the temporal and spatial blocks, respectively, hence $\mathcal R_0=H_0^{\rm mat}$ there. For both shifts $\Gamma^k_{ik}=4\partial_i\log\Omega$; taking the antisymmetric part of Ricci leaves a commuting mixed derivative. This checks symmetry as well as the off diagonal entries of the background.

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

The auxiliary estimate (13) explains why the formal conclusion `PosDef` is simultaneous, even off the loaded graphs. On the slab $0.879<\Omega<1.001$, so $F$ has infimum $1/1.001^2$ there, and the full matrix has a floor $\min\{a^2/(2\cdot1.001^2),h,1/1.001^2\}=h$ for this witness, attained on the selector direction. Over the **whole target** the infimum is zero: $F\to0$ as $t\to-\infty$. Neither $\delta$ nor $C$ was evaluated numerically. The bound on $\epsilon$ from above is $10^{-3}/\sqrt{32}$; there is no specified positive numerical lower bound for it or for $\mu$. Choosing a larger loading after seeing the wave is not licensed by the theorem.

## 5. Physical interpretation and checks outside the root

**Calibration and control.** Both $j_{m_s}$ equal Minkowski at each mark for all times and on the entire launch slice. The two probe velocities at $A$ are $\pm\epsilon/e$; the selector sign is prepared elsewhere on that slice. A change of setting is not a command issued at $A$. The clock integral proved in the root is

$$
\int_{120-\mu}^{120}\Omega(t)\,dt=\mu(1-120a+a\mu/2)>0.\tag{14}
$$

For the fixed marks, $dt$ and $\Omega dt$ are the respective proper-time increments of (1) and its conformal rescaling in chart units. Equation (14) compares intervals on a specified coordinate calibration; it does not synchronize physical clocks or supply a prelaunch round trip of duration 240. The marks are outside the shift but **inside** the prepared system. Comparing to the off setting is not removing apparatus while holding an asymptotic exterior fixed. At fixed setting, reflection $\psi\mapsto-\psi$ leaves the quadratic source unchanged. A signed scalar evaluation uses information that a stress-only instrument would lack. The distinct proposal to vary waveform while compensating material velocity in a different action [7, P12q] is not an intervention proved here. Nor do the separate finite-apparatus scale hierarchies, detector estimates or exterior comparisons of [7, P12l–s] apply to (12).

**Tensor dictionary.** The following are algebraic consistency checks, not additional comparator conclusions. In $c_{\rm light}=\hbar=1$ units, $\ell_P^2=G_{\rm N}$ and $M_*^2=(8\pi G_{\rm N})^{-1}$. The conventional interpretation would use the density $M_*^2\sqrt{-g}\,[R[g]-g^{ij}\mathcal P_{ij}]/2$, with $\mathcal P=H_{\alpha\beta}(\Phi,\chi)d\Phi^\alpha\otimes d\Phi^\beta+h\,d\chi^2+F(\Phi^0)d\psi^2$ and material indices $\alpha,\beta=0,\ldots,3$. Thus $T_E/M_*^2=\mathcal P-\tfrac12 g\operatorname{tr}_g\mathcal P$ and (4) corresponds to $G[g]=T_E/M_*^2$. There are four material scalars and two additional real scalars, no potential, no cosmological term and no quantum stress or curvature counterterm in this dictionary. This is **not** a count of six free conformal species in a trace anomaly. No renormalization prescription or quantum state has been supplied. The register's material-equation proposal uses a Bianchi argument with invertible $d\Phi$ and must include the material derivative of $F$ multiplying the probe kinetic contraction. That argument is not a clause of (4); we do not use it to claim a full matter evolution.

For clarity, the following pointwise tests concern the entire slab; “no” means failure somewhere. They are not a promotion of a separate energy-condition result.

| Tensor in its indicated metric | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G[g_{m_s}]$ or the above $T_E$, either setting | yes | yes | yes | yes |
| $G[j_0]$ | yes | yes | yes | yes |
| $G[j_\mu]$ | no | no | no | no |
| Separate operational matter stress without a specified split | undetermined | undetermined | undetermined | undetermined |

For the first row diagonalize the positive target at the event. Each kinetic square gives nonnegative null stress and trace-reversed timelike contraction; the observer density is half the sum of the squared time and space derivatives, bounding the magnitude of their product flux. Sum in the future causal cone. The off operational tensor is zero. For a reproducible check of the third row use the $j_m$ frame $(N_m,e_i)$ with spatial $e_i=\partial_i$, $b=b_m$, $K_{ij}=(b_i\delta_{j1}+b_j\delta_{i1})/2$, $O_{ij}=K_{ij}-b_i\delta_{j1}$. The commutator $[N_m,e_i]=-b_i e_1$ gives $\nabla_iN_m=K_{ij}e_j$, $\nabla_i e_j=K_{ij}N_m$, $\nabla_{N_m}e_i=O_{ij}e_j$, $\nabla_{N_m}N_m=0$. Hence the normal, mixed and spatial Ricci entries are $-N_m\operatorname{tr}K-\operatorname{tr}(K^2)$, $\partial_j K_{ji}-\partial_i\operatorname{tr}K$, and $N_m K+KO-OK+(\operatorname{tr}K)K$. In particular

$$
G[j_m](N_m,N_m)=-|\nabla_\perp b|^2/4,\qquad
G[j_m](N_m\pm e_1,N_m\pm e_1)=-|\nabla_\perp b|^2\pm\Delta_\perp b.
$$

At $t=100.5$, $\mathbf x=(0,17.5,0)$ one has $S'(1/2)=2$, $S''(1/2)=0$, $b=\mu$, $b_y=-4\mu$ and $\Delta_\perp b=-4\mu/17.5$ on setting. The plus null contraction is strictly negative, enough to exclude all four conditions by continuity to the null cone. This is an exact evaluation, not a sampled minimum. Confusing $G[j]$ with the kinetic stress for $g$ would reverse the conclusion. No residual obtained by subtracting an unrelated model term from $G[j]$ is identified with matter here.

**Units and derivative cost.** With physical metric $L^2 g_m$ or $L^2j_m$, lengths and times scale by $L$, frame curvature by $L^{-2}$ and a physical stress scale by $M_*^2/L^2$. Thus the on-wall operational normal contraction in Planck curvature units is $-4\mu^2(\ell_P/L)^2$; the off Einstein normal contraction is $3a^2\Omega^{-4}(\ell_P/L)^2$. A pulse lasts $L$ in operational time and the packet radius is $\rho L$. The launch derivative of the dimensionless probe has magnitude $\epsilon/(eL)$ at the center; the canonically normalized local field there has the extra factor $M_*$ since $F(0)=1$. The spatial second derivative of the initial velocity along a diameter at the center has magnitude $2\epsilon/(e\rho^2 L^3)$. The half-unit temporal and radial midpoint tests give $\partial_y b=-4\mu$ in chart units, while the selector's outer taper runs from $\sqrt{190^2-1}$ to 190. Small shift does not imply slow packet variation. For instance, for a dimensionless tolerance $\eta>0$, controlling **both** the displayed wall curvature and the displayed third derivative in Planck units requires $L/\ell_P\ge\max\{2\mu/\sqrt\eta,(2\epsilon/(e\rho^2\eta))^{1/3}\}$. Even this only controls the two tests; resolving a packet on lengths large compared with $\ell_P$ independently requires $L/\ell_P\gg1/\rho$. No uniform higher-derivative, low-energy effective-theory or noise margin follows from (13).

**Domain and extension.** A causal curve parametrized by $t$ obeys $|d\mathbf x/dt-b_m e_1|\le1$. Bounded speed on compact time intervals gives endpoints at any finite interior time limit, hence Cauchy slices on the slab and also for the natural all-time metrics (1), (3). The axis path above extends by the same formula to all times. It saturates $\Delta x\le\Delta t+m\Delta I$ on every subinterval, strictly impossible for a timelike competitor when $m\ge0$. Near the path the shifted coordinate $x-mI(t)$ flattens $j_m$ throughout the pulse, so it is a null geodesic with $t$ affine for $j_m$ and affine increment proportional to $\Omega^2dt$ for $g_m$. Both lengths to the slab cuts are finite; the slab is extendible, not a complete spacetime. The same line stays achronal and has infinite two-sided affine length in the natural metric extensions. This does not prove inextendibility or global coupled existence. Indeed, for $t>124$ sufficiently far outside the trimmed fields, both metrics are flat but $H=H_0^{\rm mat}\ne0$: the prescribed extension fails (4). No spatial diamond cut or vacuum exterior is part of the theorem.

**Relation to prior work.** Nashed and Nojiri [2, §III, (14)–(22)] give a more general *single-geometry* reconstruction. Their (14) has $+A_{(ij)}\partial\phi^{(i)}\cdot\partial\phi^{(j)}/2-V$ and four multipliers; (15) normalizes the individual gradient contractions against the specified inverse diagonal components. Equations (16)–(18) eliminate the trace, (19) identifies fields with coordinates and (20) sets the multipliers to zero on the reconstructed solution. In the normalization of the metric equation (16), taking $2\mathcal G=M_*^2G$ and $V=0$ in (20) yields $A=-M_*^2\operatorname{Ric}$, the **opposite coefficient sign** to the positive block in our negative kinetic term. Their (21)–(22) discuss suppressing fluctuations by constraints and initial or boundary conditions, not positivity of an unconstrained joint block. We do not rely on their perturbation argument. Equation (11) instead fixes both geometries, two unsigned wave gradients and a loading magnitude in advance; the local selector plateau and overlap equality are what let the same function work. Neither reconstruction alone nor positivity implies dynamical stability.

Bär [3, Definition 5.1, Corollary 5.4 (12), Theorem 5.6] treats smooth first-order symmetric hyperbolic systems on globally hyperbolic backgrounds with smooth spacelike Cauchy surface. In the five-row reduction above the principal speeds are transport and transport plus or minus unit wave speed; the symbol for a covector $(\xi_0,\boldsymbol\xi)$ has least eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$, positive on the timelike covector cone containing $dt$. This explains the standard PDE context. The cited support inclusion uses causal futures of **supports**, whereas (2) supplies a strictly intermediate nonzero residual in a possibly larger projected region. The proof here uses neither an assumed evolution theorem nor the inference that a point in the enclosure must be causally reachable.

Alcubierre [4, (2)–(8), (18)–(19)] uses a moving center, ADM shift $-v_s f$ and a tanh profile. Equation (1) has the same sign convention for the cross term, but a stationary cutoff and a finite pulse; no spacecraft trajectory is inferred. Low [5, (2.2), §4, Corollary 4.1] compares developments with a localized decision and unchanged complementary data for fixed causal matter equations. Our selector data differ outside the probe ball when switching settings. The earlier coordinate reading therefore does not establish an earlier response to a decision confined to the sender. There is no priority claim. A human specialist in quantum field theory on curved spacetime would be required before drawing any semiclassical interpretation.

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

The earlier [8, Challenge 266–310, Main 1842–1960] proves comparison independently but assumes `Inputs` and positive magnitudes for its mission part. Its definitions through `Loaded` agree after removing comments and whitespace. It also demonstrates that slab agreement need not imply agreement of arbitrary smooth extensions; this is not nonuniqueness on the slab. Its illustrative parameters in the challenge comments are not the positivity witness. The independent internal scope check recorded under R21 concerns the auxiliary statement only, not a second kernel run or physical validation. The material, energy-condition and intervention discussions in [7] do not extend either receipt.

| Project / root | Ordered evidence: attempt → plain receipt | SHA-256: frozen challenge, then submitted Main |
|---|---|---|
| `intrinsic-causal-mission` / `Mission.one` | 195 error, 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`<br>`c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| `positive-pulse-realization` / `Mission.positive_realized` | 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`<br>`95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

Both frozen challenges were intact. Hashing the paginated project sources matched the receipt pairs; the seven local exported inputs per project also matched their receipt maps. The `sorry` in each *challenge* is a specification hole, not the submitted proof. Both records report accepted, exit 0, `nanoda` and `lean-default`, with `propext`, `Classical.choice`, `Quot.sound`. The exported `comparator.json` files target `Challenge` versus `Main` for the respective named root. The local bundles include Lean `v4.35.0`, a Lake request for Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, and manifests resolving that revision plus eight matching transitive pins. The Mathlib `inputRev` is `v4.35.0`; the recorded export HEAD matches the resolved commit. The historical manifest warning is not evidence of a different resolved commit, nor does export-time agreement attest every historical build input. See the [archive procedure](../proofs.md). Local backfill and ordered internal records are not a verified public revision history. **Internal evidence with local replay inputs; public availability and independent replay unverified.** No verification job was run for this paper.

## References

1. Mathlib, [SmoothTransition, definitions of `expNegInvGlue` and `Real.smoothTransition`](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
2. G. G. L. Nashed and S. Nojiri, [General geometry realized by four-scalar model and application to $f(Q)$ gravity](https://arxiv.org/html/2402.12860v1#S3), §III.
3. C. Bär, [Green-hyperbolic operators on globally hyperbolic spacetimes](https://arxiv.org/pdf/1310.0738v2#page=19), §§5.1, 5.3, 5.5.
4. M. Alcubierre, [The warp drive: hyper-fast travel within general relativity](https://arxiv.org/pdf/gr-qc/0009013#page=4), pp. 4–5, 8.
5. R. J. Low, [Speed limits in general relativity](https://arxiv.org/pdf/gr-qc/9812067v1#page=5), §§2, 4.
6. [Positive pulse specification](../proofs/positive-pulse-realization/Challenge.lean), [proof](../proofs/positive-pulse-realization/src/Main.lean), [receipt 177 and input hashes](../proofs/positive-pulse-realization/receipts.json), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [comparator](../proofs/positive-pulse-realization/comparator.json).
7. [Discovery register](../../DISCOVERIES.md), P12l–s and “Pulse sources and interventions”.
8. [Intrinsic comparison specification](../proofs/intrinsic-causal-mission/Challenge.lean), [proof](../proofs/intrinsic-causal-mission/src/Main.lean), [receipt 162 and input hashes](../proofs/intrinsic-causal-mission/receipts.json).
