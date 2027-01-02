# Negative achronal null average with a de Sitter cap and an exactly flat exterior

A07i.4 · R22 · Version 10 · **Submission on hold**

## Abstract

For $\alpha<0$, $r=\beta/|\alpha|\ge1$ and dimensionless cap curvature $0<\epsilon\le\min(1/50000,1/(8r))$, we construct a smooth conformally flat metric on one unrestricted $\mathbb R^4$ chart with Minkowski image $\sigma=|\mathbf x|^2-T^2>-1$. Every nonzero null initial datum gives a two-sided complete affine geodesic. The residual $D=G-Q$ of the prescribed correction $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ obeys WEC everywhere. Yet the **Einstein-side effective total** $G$ has a negative, absolutely convergent integral on every achronal crossing. This filled chart is **not** the full-slice extension of the planar throat in R20.

**Validity limits.** This is an exact fourth-order balance, not a controlled semiclassical solution. At the neck of slice radius $3\sqrt{|\alpha|/8}/2$, the global maxima of $|\alpha R|$ and the absolute $\beta$-scaled mixed Ricci eigenvalues are $803/75$ and $801r/50$. The algebraic null multiplier reaches $-578/225-64r/9$ and the relative normal Hessian times $\beta$ exceeds $10.7r$. Neither small amplitude nor slow variation holds, even for lists passing all the Planck tests below.

With field box coefficient $0\le a_q\le\beta$ and no independent traceless stress, the **assigned field** $Q_q$ averages negatively on crossings, but moving the finite gravitational term left gives a **conditional matter sum** $D+Q_q$ with positive average and global NEC. No real allocation restores its WEC even at the neck. Constant-$\sigma$ lines give zero for all three averages. Residual DEC fails through $r=8.43$, holds from $8.6$, and depends on the cap at $8.5$.

The sharp Planck bound across all six tensors of the split depends on the subtraction. At $r=5$ with tuned conformal scalars, the least counts for strict sub-unit curvature, curvature plus residual principal stresses, and curvature plus **all six** sets of principal stresses are respectively **90,591, 93,010 and 124,914**. At $r=9$ with vector box weight $-18$ and free finite retuning, the last test needs at least 5,062 fields; requiring also a nonnegative conditional crossing integral raises this to 11,309. To realize **both signs** by changing only the cap parameter at fixed assignment, the unique least list is **44 real scalars, 7,541 Dirac fields and 3,787 vectors**. With vector weight $+12$ such a switch is impossible. These are counts in a local law, not quantum state constructions.

A smaller list without Planck cuts illustrates the distinction. Two Dirac fields and one $-18$ vector at $a_q/|\alpha|=-.647$, $r=9.058$ give positive conditional average on the cap and negative on the uncapped throat. A different exact tuning of that list ($9.06934<r<9.070852$) separates two filled caps instead. As in the ratio-nine switch, the caps $\epsilon=10^{-5},2\cdot10^{-5}$ can share a single canonical residual scalar potential and exterior equilibrium. Two is sharp there; without fixing the equilibrium any countable selection, but no continuum, fits one $C^1$ potential. The smooth scalar traverses more than $1.095\sqrt r$ Planck field units. Its force is Hölder of every order below one; locally Lipschitz force is impossible even for a finite canonical multiplet.

The formal result uses an existential cap and tests null completeness and the effective total. The explicit parameter range, allocation, sources, extrema, count bounds, Cauchy time, completeness of all geodesics and inextendibility are analytical conclusions.

## 1. Statement and distinction from the Cauchy example

Use $(-+++)$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$, $R_{bd}=R^c{}_{bcd}$ and $8\pi G_{\rm N}=1$. Write

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23 RR_{ab}+(R^2/4-R_{cd}R^{cd}/2)g_{ab},\\
G&=D+Q,\qquad Q=-\alpha H^{(1)}/6-\beta H^{(3)}. \tag{1}
\end{aligned}
$$

| Symbol | Meaning |
|---|---|
| $g,\eta$ | physical metric and Minkowski metric |
| $G,R,\Box$ | Einstein tensor, scalar curvature, $\nabla^a\nabla_a$ |
| $H^{(1)},H^{(3)}$ | curvature tensors of (1), dimension length to the power $-4$ in an orthonormal frame |
| $\alpha,\beta; A,r,L$ | signed length-squared coefficients; $-\alpha>0$, $\beta/A$, length $\sqrt{A/8}$ |
| $Q,D$ | prescribed tensor and residual $G-Q$; like $G$, inverse length squared in an orthonormal frame |
| $t,X=(T,\mathbf x),\sigma,\mathcal U$ | chart time, Minkowski position, $\eta(X,X)$, conformal image |
| $W,\Omega,\zeta,x,\tau$ | log factor apart from $L$, $L\exp W$, conformal radial coordinate, normal distance in $L$ units, unit-slice time |
| $Z,z,V;z_0,z_c$ | slice curvature radius in $L$ units, independent radius variable, $dZ/dx$; neck and cutoff values |
| $\zeta_1,\zeta_-,\zeta_t,\zeta_2$ | cap overlap point, descending cutoff, active turn, final cutoff in increasing $\zeta$ |
| $\epsilon,\epsilon_0,e$ | dimensionless cap curvature, existential ceiling in the formal construction, potential parameter ($\epsilon$ or zero on the two branches) |
| $J,\theta,S,u_e,u$ | flat cutoff function, step, exponential profile, potential (3), its value at $z$ |
| $w,b,y,l$ | $z-z_0$, $z_c-z$, $-\log S$, $S'/S$ before cutoff |
| $\mathcal R,Y$ | $L^2R$, layer function $u-zu'/2$ (zero on pure regions), dimensionless |
| $m_i,h_i,d_i$ | mixed entries of $\mathrm{Ric},\nabla^2R,D$ multiplied by $L^2,L^4,L^2$ respectively; $i=x,\parallel$ (normal, slice) |
| $E,p,N;\Phi_E,\Phi_N$ | dimensionless residual density, normal pressure and sum **after multiplication by $L^2$**; $z^4 E,z^4 N$ |
| $\Pi,\Delta_D,\chi_i$ | $z^4p$, $2\Phi_E-\Phi_N$, $z^i u^{(i)}$ |
| $\rho_s,t_s,g_s,p_s,q_s,d_s$ | physical slice radius, switch argument, logistic variance and derivative factors in §5.3 |
| $g_+,\rho_N,\rho_*,J_N,K_N$ | minus the scaled Einstein null test, active-layer ratio $\mathcal N_0/g_+$, its minimum and two cleared factors in §5.3 |
| $a_\Phi,j_\Phi$ | coefficients of $S,S^2$ after subtracting the pure term in §3 |
| $T_i,\delta_B,\xi_B,d_B,j_B,c_i^{\rm B}$ | Taylor polynomial for the exponential, comparison margin, Bernstein coordinate, degree and coefficient index, power-basis coefficients |
| $L_b,D_b,P_i,U_i,v_E$ | cleared log slope and derivative combination, cleared pressure and null coefficients in (12), nonnegative argument of the interval exponential $\exp(-v_E)$ |
| $p_1,p_2$ | spacetime arguments of the scalar two-point function |
| $s,n,a_*$ | Minkowski line parameter, its tangent and $\eta(X_0,n)$ |
| $\lambda,k,\ell$ | physical affine parameter, $dX/d\lambda$, formal affine parameter |
| $P,h,C_*$ | rescaled velocity, squared affine speed in $g/L^2$, radial first integral (§4) |
| $f,F,f_g,\nu$ | residual scalar factor, residual null Ricci multiplier, shifted gravitational action derivative, isotropic Schouten coefficient (§5) |
| $\ell_P,\alpha_0,a_q,Q_q$ | Planck length, dimensionless finite action coupling, field box coefficient in length squared, local field term in curvature units |
| $n_0,n_D,n_1,E_4,\mathcal W$ | real conformal scalar, Dirac and vector counts, Euler density, Euler weight $n_0+11n_D+62n_1$ |
| $\kappa,\mathcal T,\mathcal T_0,\mathcal N_0$ | $a_q/A$, shifted sum $D+Q_q$, its value at $\kappa=0$ on the same metric, scaled normal null contraction of $\mathcal T_0$ |
| $v,\mu,M,U_M,B,C$ | absolute radial speed, branch measure, mass, mass bound, scalar and field-comparison moments (§5.1) |
| $d_S,\xi$ | $-l$ before the cutoff; arbitrary tangent vector, null when projecting the field equation |
| $E_\star,p_\star,N_\star,c_\star$ | density, normal pressure and sum in $L^2$ units for the tensor being reconstructed, and its leading coefficient multiplier in §5.3 |
| $\phi,U,\gamma$ | normalized canonical field (or field vector), its dimensionless potential and the Hölder exponent of its gradient |
| $v_c,p_c,U_c,d_\phi,H_\phi$ | limiting absolute speed, pressure and potential at either join, remaining field path length and $\log(1/d_\phi)$ |
| $\lambda_{\rm Ric},K_P$ | physical mixed Ricci eigenvalue, larger of the two global Planck curvature tests |
| $E_{[1]},\Psi_E,A_E,B_E,\mathscr D,t_E$ | fixed-profile density at polynomial parameter one, $z^4E_{[1]}$, two jet combinations in §5.4, $z\,d/dz$, reduced exponent $y/16$ |
| $\rho_{D,\rm phys},p_{D,\rm phys},j$ | physical residual principal density and normal pressure, positive integer indexing retuned theories |
| $v_i,a_i,z_i,t_i$ | speed endpoints, odd-series arguments, upper radii and lower square roots in the excursion bound (§5.3) |
| $I_\epsilon,n_{\rm cap},D_0,d_0$ | occupied scalar interval, number of distinct caps, span of exterior values and excursion lower bound (last two in Planck field units) |
| $j_{\rm ext},j_{\rm Tay},j_{\rm dy}$ | target metric regularity, Taylor order in (15), dyadic exponent in §6.2 |
| $B_*$ | $\max(A,\beta)$, squared length in the variation test |
| $w_T,Z_T,S_T,y_T,g_T,n_T$ | R20 throat comparison only: log cosh, scaled radius, profile, half-line coordinate, Einstein null magnitude and zero-parameter null entry (§6) |
| $\lambda_T,\mu_T,M_T,B_T,C_T$ | throat affine parameter, quarter-weight measure and its three half-crossing moments |
| $P_T,H_T$ | cubic polynomials in the throat DEC test |
| $t_m,a_m,f_m,m_m$ | square-root coordinate, exponent coefficient, divided exponential difference and baseline mass integrand (§6) |
| $Y_0,h_m,\eta_m$ | $Y$ at zero branch parameter, reduced logarithm argument and its series variable (§6) |
| $a_s,P_s,\Theta$ | $u/z^2$, its negative radius derivative and $\theta(z-2)$ in §6.2.1 |
| $I_1,\ldots,I_5$ | five nonnegative integrals in the variation formula (23) |
| $M_\Sigma,B_\Sigma,C_\Sigma,q_c,h_c$ | two-arm moment sums, sum zero in $\kappa$ and field zero in $\kappa/r$ |
| $\epsilon_-,\epsilon_+,\kappa_m$ | comparison cap curvatures and exact midpoint allocation in (24) |
| $\mathcal B,n_f,q_F,t_r$ | assigned box weight, total field count, $a_q/\beta=\kappa/r$, $1/r$ |
| $\mathsf G,\mathsf H,\mathsf C$ | scaled density and normal-pressure pairs for the Einstein, box and Euler tensors (§5.5); subscripts $E,p$ select entries |
| $J_E,K_E,P_E$ | two density numerators and pressure polynomial in §5.5 |
| $a_H,b_H,c_H,d_H$ | positive neck magnitudes of the two entries of $\mathsf H$, then $\mathsf C$ |
| $K_6,H_6,q_V$ | joint principal maximum in Planck units, threshold on Euler weight including curvature, pure-vector value of $q_F$ |
| $h_B,q_{c0},u_B,j_{\rm lat}$ | half-panel width in §6.2.2, limiting sum zero $q_c(0)$, positive ratio bound $.647864/9$, integer lattice index |

Primes denote $d/dz$ (including on $\theta(z-2)$); $W_\sigma,W_{\sigma\sigma}$ refer to the Minkowski invariant. Except for the physical scales and affine normalizations, the coordinates and profile quantities are dimensionless.

**Theorem.** For the coefficients in the abstract there exist a smooth time-oriented Lorentzian chart with one smooth conformal pullback, smooth symmetric conserved $G,D$ satisfying (1) and $D(\xi,\xi)\ge0$ for every causal vector $\xi$, and a complete achronal null geodesic with $G(k,k)\in L^1(d\lambda)$ and $\int G(k,k)\,d\lambda<0$. The chart is null geodesically complete.

The [A07i chart in R20 v10, §2, (2)](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L103-L143) already gives this coefficient range and certified residual WEC with Cauchy time. A fixed-normal null geodesic of its planar de Sitter slice has finite past affine length proportional to $\int_{-\infty}^0\exp(\tau_{\rm planar})\,d\tau_{\rm planar}$. Restoring the full slices gives [its geodesically complete, $C^0$-inextendible extension](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L145-L165) with topology $\mathbb R^2\times S^2$ (see the embedding convention in §4). These are analytical properties of the full-slice spacetime, not of the planar chart. Our filled cap and exactly flat exterior belong to a different metric, **not** another extension of that chart.

**Not even a local identification at the neck.** In our length units R20 has slice radius $\rho_s=L(3/2+\log\cosh x)$ with dimensionless normal distance $x$. Its neck has $u=1$, $u'=-2$ in §3's reduction, since $1-(d(\rho_s/L)/dx)^2=\exp[-2(\rho_s/L-3/2)]$. The mixed Ricci eigenvalue difference is $-2Y/\rho_s^2\ne0$. Thus a local isometry must preserve the simple spacelike eigendirection up to sign and carry its orthogonal leaves to one another. Their intrinsic sectional curvature $1/\rho_s^2$ fixes the radius, so vanishing of its normal derivative is invariant. Neither the constant-curvature cap nor the flat exterior has a simple direction. In the nondegenerate layers (4) allows a stationary radius only at our neck. But there $\rho_s^2R=6u+3zu'=-2409/800$, whereas R20 gives $-3$. This dimensionless obstruction persists under a change of length scale. Neither the extension nor the DEC threshold of R20 transfers.

The [A07i.1 scans](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) at $r=1,27/8,10$ sampled a different interpolation; they prove no interval of signs. The gain is an all-data completeness proof on one unrestricted chart, not a larger coefficient range.

## 2. The cap, throat and flat side

In dimensionless Minkowski coordinates take

$$
\mathcal U=\{\sigma=|\mathbf x|^2-T^2>-1\},\qquad
T=\sqrt{1+|\mathbf x|^2}\tanh t,\qquad g=L^2\exp(2W(\sigma))\eta. \tag{2}
$$

This is a diffeomorphism from unrestricted $(t,\mathbf x)$ onto a proper open subset, not a proper map into all Minkowski space. For $\sigma>0$, set $\zeta=\log(\sigma)/2$ and $Z=\exp(W+\zeta)$. Then $g/L^2=dx^2+Z^2 g_{\mathrm{dS}_3}$ with $dx=Z\,d\zeta$ and unit de Sitter metric $-d\tau^2+\cosh^2\tau\,d\Omega_2^2$, by writing $X=\exp(\zeta)$ times a unit spacelike vector.

Thus the neck's slice radius is $Lz_0$, but its two-spheres have radius $Lz_0\cosh\tau$. This local minimum on the joined layers is not a global lower bound for $LZ$: on the cap $Z\to0$ at the cone. Let $J(q)=\exp(-1/q)$ for $q>0$ and zero otherwise, $\theta(q)=J(q)/(J(q)+J(1-q))$. Set $z_0=3/2$, $z_c=43/2$ and

$$
S(z)=\exp(1/20-2(z-z_0))J(z_c-z),\qquad
u_e(z)=S(z)+e z^2\theta(z-2). \tag{3}
$$

For the existence proof take $\epsilon=\min(\epsilon_0,1/(8r))$ with $0<\epsilon_0\le1/50000$ supplied by §3. The independent estimates of §5.3 allow **any** $0<\epsilon\le\min(1/50000,1/(8r))$; they do not extract the parameter chosen in the formal proof. Start with the exact cap

$$
\exp W=\frac{2}{\sqrt\epsilon(1+\sigma)},\qquad Z=\epsilon^{-1/2}\operatorname{sech}\zeta\quad(\sigma>0).
$$

Keep it through some $\zeta_1>0$ with $Z(\zeta_1)>z_c$, possible since $\epsilon z_c^2<1$. Continue toward the throat with $e=\epsilon$, then outward with $e=0$, using

$$
Z_\zeta=ZV,\qquad V_\zeta=-Zu_e'(Z)/2,\qquad V^2+u_e(Z)=1. \tag{4}
$$

The last equality is preserved by the first two. On the descending cap $V=-\tanh\zeta$, and $u_\epsilon=\epsilon z^2$ near the join. On $z_0<z<z_c$ we have $u_e<1$: below 2 the step vanishes; above it $S\le\exp(-1)$ and $e z_c^2<1/100$. At $z_0$ both potentials equal one with slope $-801/400$. Thus $\int dz/(z\sqrt{1-u_e})$ to the throat is finite. The smooth system turns there with $V_\zeta>0$; switching potentials is smooth because they coincide below 2. Once the outgoing branch reaches $z_c$, $V=1$, so $W=\log Z-\zeta$ is constant. This is an **exactly flat** exterior. The cap formula itself covers $-1<\sigma\le0$; no center or light cone is excised.

**Which visits are active?** Increasing $\zeta$, let $\zeta_-$ be the descending visit to $z_c$, $\zeta_t$ the subsequent turn at $z_0$ and $\zeta_2$ the final visit to $z_c$. Then $\zeta_1<\zeta_-<\zeta_t<\zeta_2$. On $[\zeta_1,\zeta_-]$ the continuation still equals the exact cap by uniqueness in (4). The **active layer** is $\zeta_-<\zeta<\zeta_2$: its incoming branch descends with $e=\epsilon$, its outgoing branch ascends with $e=0$, and both include the common turn. Branch integrals use their closures. Incoming and outgoing here name the order in $\zeta$, not a choice of future time.

Throughout, evaluating (3) at a spacetime point with $z=Z$ and $z_0\le z<z_c$ requires this **active** restriction. The initial pure cap also passes those radii. For example at $\zeta=-\operatorname{arcosh}(1/(z_0\sqrt\epsilon))$ one has $Z=z_0$ but $V=+\sqrt{1-\epsilon z_0^2}$, not zero. On the pure cap with $\sigma>0$ use $1-V^2=\epsilon Z^2$ instead; on the flat exterior use zero. At $\sigma\le0$ use (2) directly, without a de Sitter slice coordinate.

## 3. Tensor reduction and uniform signs

Here is a reproducible reduction using only scalar differentiation. Work in $L$ units, so the coefficients are $(-8,8r)$. On either active branch write $u=u_e(z)$, primes for radius derivatives, and $Y=u-zu'/2$. The mixed Ricci entries normal and tangent to the slices, and the scalar curvature, in these units are

$$
m_x=\frac{3u'}{2z},\qquad m_\parallel=\frac{2u}{z^2}+\frac{u'}{2z},\qquad
\mathcal R=L^2R=m_x+3m_\parallel.
$$

Indeed, $Z_{xx}=-u'/2$ and the cross connections are $\Gamma^x_{i a}=-(V/Z)(g/L^2)_{i a}$, $\Gamma^i_{x a}=(V/Z)\delta^i_a$ for slice indices $i,a$, with slice Ricci twice its unit metric. The two mixed Hessian entries of $\mathcal R$ for $g/L^2$ are $h_x=(1-u)\mathcal R''-u'\mathcal R'/2$, $h_\parallel=(1-u)\mathcal R'/z$. For $i=x,\parallel$ evaluate

$$
\begin{aligned}
d_i={}&m_i-\mathcal R/2-\tfrac86[2h_i-2(h_x+3h_\parallel)+\mathcal R^2/2-2\mathcal Rm_i]\\
&+8r[m_i^2-2\mathcal Rm_i/3+\mathcal R^2/4-(m_x^2+3m_\parallel^2)/2],\\
\Phi_N={}&z^4(d_x-d_\parallel),\qquad \Phi_E=-z^4d_\parallel. \tag{5}
\end{aligned}
$$

Thus $p=d_x$, $E=-d_\parallel$, $D=-E g/L^2+N\,dx^2$. For a check independent of the tangential entry, expand
$$
z^4p=-3uz^2+8(1-u)(3z^2u''+3zu'-12u)+24(r-1)u^2+6(zu')^2,
\qquad 3\Phi_N=4z^4p-z(z^4p)' .
$$
The last identity follows by substitution into (5); multiplying by $V$ gives $dp/dx=-3VN/Z$ even at the turn. On the cap the conformal Ricci formula gives $L^2\mathrm{Ric}=3\epsilon g$ and (1) gives $D=-3\epsilon(1-8r\epsilon)g/L^2$, so there is no spacelike-normal assumption inside the cone. Conservation of $G$ follows from Bianchi.

**Zero extensions.** On both pure regions (including their joins), $G,D,Q$ are multiples of $g$ and $H^{(1)}=0$. Thus all null contractions vanish there, also for the allocations in §5. Extend the layer null coefficients $Y,\Phi_N$ and later $g_+,\mathcal N_0$ by zero there, not the density or pressure in general. This agrees with the pure profiles wherever the slicing exists and uses no division by $\sigma$ on the cone.

**Sign lemma for the profiles (3).** For some common $0<\epsilon_0\le1/50000$, whenever $0\le e\le\epsilon_0$, $r\ge1$, $er\le1/8$ and $z\ge z_0$, one has $\Phi_N,\Phi_E,Y\ge0$, with $Y>0$ for $z<z_c$. This is a statement about the functions of the independent variable $z$, not all visits to a given radius. Applied on the active branches, $E,N\ge0$ make both terms in $D(\xi,\xi)=-E g(\xi,\xi)/L^2+N\,dx(\xi)^2$ nonnegative for causal $\xi$. The pure cap obeys WEC by $8r\epsilon\le1$ and the exterior is zero.

**Proof.** For $z\ge z_c$ the three entries in order are $0,3ez^4(1-8er),0$. Else write $w=z-z_0$, $b=20-w$, $y=2w+w/(20b)$, so $S=\exp(-y)$. First omit the step and substitute $u=S+ez^2$ in (5). For either polynomial $\Phi$ subtract its pure quadratic-profile value $\Phi[ez^2]$ and divide by $S$. The result is $a_\Phi+j_\Phi S$, with $a_\Phi$ affine in $e$ and $j_\Phi$ independent of $e$. To compute these coefficients, replace $S,S',S'',S'''$ by

$$
q\,(1,\,l,\,l^2-2/b^3,\,l^3-6l/b^3-6/b^4),\qquad l=-2-b^{-2},
$$

and take the coefficients of $q,q^2$ in (5). Their slopes in $r$ for $\Phi_N$ are $16ez^2(2-zl),16(2-zl)$, and for $\Phi_E$ are $-16ez^2(1+zl),8(1-2zl)$, all nonnegative. It suffices to test $r=1$ after setting aside the nonnegative pure term.

Write $T_i(y)=\sum_{j_T=0}^i y^{j_T}/j_T!$. Each row bounds $a_\Phi+j_\Phi S$ below by the margin $\delta_B$: use the two indicated endpoints for $S$ by affinity, and both endpoints of the $e$ range in the last row. The exponential bounds follow from Taylor's formula, including $T_4(3)>16$.

| $w$ | $e$ in this calculation | $\delta_B$ | endpoints for $S$ | multipliers for the two tests |
|---|---|---|---|---|
| $[0,1/2]$ | $0$ | 0 | $T_3(-y),1/T_4(y)$ | $b^9,b^{10}T_4(y)$ |
| $[1/2,3/2]$ | $0$ | 1 | $0,1/T_2(y)$ | $b^6,b^8T_2(y)$ |
| $[3/2,20)$ | $0,1/50000$ | 0 | $0,1/16$ | $b^6,b^6$ |

For each endpoint $q$ expand the listed multiplier times $a_\Phi-\delta_B+j_\Phi q$ as a polynomial in $w$. On each interval $[c,d]$ (close the last one **after** clearing denominators), expand at $w=c+(d-c)\xi_B$ as $\sum_{i=0}^{d_B} c_i^{\rm B} \xi_B^i$, using the actual degree. Accept the interval if

$$
\sum_{i=0}^{j_B} c_i^{\rm B}\binom{j_B}{i}/\binom{d_B}{i}\ge0\qquad(0\le j_B\le d_B);
$$

otherwise bisect and repeat on both halves with exact rationals. These are the coefficients in the nonnegative Bernstein basis $\binom{d_B}{j_B}\xi_B^{j_B}(1-\xi_B)^{d_B-j_B}$, not values at sample points. In order $N$ then $E$, lower then upper endpoint within each, the degrees and accepted interval counts are:

| Row | Degrees | Counts |
|---|---|---|
| 1 | 15, 17, 15, 17 | 1, 1, 2, 2 |
| 2 | 9, 13, 9, 13 | 1, 1, 1, 1 |
| 3, $e=0$ | 9, 9, 9, 9 | 7, 7, 7, 9 |
| 3, $e=1/50000$ | 11, 11, 11, 11 | 7, 7, 7, 9 |

Outside $[2,3]$ these are precisely the required branches, and $Y=S(1-zl/2)>0$ before the cutoff. On $[2,3]$ row 2 gives both polynomials at least $S>0$ at $e=0,r=1$; also $Y,u-2zu'>0$. With the actual step restored these four strict inequalities persist at $r=1$ for all sufficiently small $e\ge0$ by compactness and continuity through the third jet. The slopes of (5) in $r$ are $32uY,8u(u-2zu')$, respectively. Thus the same choice works for every $r\ge1$. This proves the lemma without assigning the compactness threshold its upper bound. $\square$

## 4. Complete null data and a negative line

The coefficient of $dt$ in
$$
dT=\sqrt{1+|\mathbf x|^2}\operatorname{sech}^2t\,dt+
\frac{\tanh t}{\sqrt{1+|\mathbf x|^2}}\mathbf x\cdot d\mathbf x
$$
is positive and the spatial coefficient has norm less than one. Thus $dt$ is timelike and agrees with $dT$ on future causal vectors in sign. Smooth coordinate change preserves absolute continuity on compact segments. Integrating $dT>|d\mathbf x|$ almost everywhere on a future timelike curve gives strictly timelike endpoint separation. This excludes shortcuts between points of any Minkowski null line even through the ambient space outside $\mathcal U$.

Every such line $X=X_0+sn$ through $X_0\in\mathcal U$ has $\sigma=\sigma_0+2a_*s$, $a_*=\eta(X_0,n)$. Its intersection with (2) is either the whole line at constant $\sigma$ or a half-line traversing $-1<\sigma<\infty$. Null conformal rescaling gives $d\lambda=L\exp(2W)ds$; take $n=L\exp(2W(\sigma_0))$ times the image of the prescribed initial velocity and choose $\lambda=0$ at $s=0$. At a finite endpoint the affine cost diverges as $\int(1+\sigma)^{-2}d\sigma$. At an infinite endpoint the conformal factor is eventually constant. This proves completeness for **both** time orientations.

Conformal Ricci transformation gives $G(n,n)=-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)$. This vanishes on the cap and flat exterior and everywhere if $a_*=0$ (for example $X_0=0$). In the layers $2\sigma W_\sigma=V-1$ and (4) gives $G(n,n)=-2a_*^2Y/\sigma^2$. Take $X_0=(1/2,1/2,0,0)$ and $n=(-1,1,0,0)$, so $a_*=1$, $\sigma=2s$ and $s>-1/2$. Then $ds=\sigma\,d\zeta$ and $\exp(-2W)=\sigma/Z^2$, hence

$$
\int G(k,k)\,d\lambda=-\frac2L\int_{\zeta_-}^{\zeta_2}\frac{Y}{Z^2}\,d\zeta<0, \tag{6}
$$

where $\zeta_2$ begins the flat exterior. The contraction has compact affine support and is strictly negative near the neck. This proves the theorem. The line runs toward decreasing $T$; reversing it leaves (6) unchanged. In general $|ds|=\sigma\,|d\zeta|/|a_*|$ on a crossing, so its integral equals $|a_*|$ times (6). Completeness for every datum does **not** mean negativity for every line.

The formal normalization in [BagGeo 995–1003](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995) is $ds/d\ell=\exp(-2W_{\rm Lean})$. [BagWb 961–996](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L961) uses $W_{\rm Lean}=W+\log L$ in the chosen units, so $d\ell=L\,d\lambda$ and the formal integral for the same $n$ is (6) divided by $L$.

**Domain checks beyond the root.** Cutting at $\sigma=0$ would lose the line's continuation at finite affine cost. The cap crosses that cone smoothly with unchanged WEC. At $\sigma=-1$ the conformal chart ends, not at a finite-affine null cut. The chart time is analytically Cauchy: on a future causal curve $|d\mathbf x|\le dT$, while each of $T\pm\sqrt{1+|\mathbf x|^2}$ is increasing. If $T\to+\infty$, then $|\mathbf x|\le T+O(1)$ forces $\tanh t\to1$. Otherwise the coordinates converge, and bounded $t$ above keeps the limit off the upper boundary; monotonicity keeps it off the lower one. Reverse time for the past. Thus the same spacetime has Cauchy time, but `A_gh` is **not** a conjunct of the formal conclusion.

The same monotonicity makes $\mathcal U$ causally convex: on a segment between two interior points both signed boundary functions stay between their endpoint values. In particular its causal diamonds coincide with the compact ambient diamonds, and strong causality is inherited. Thus the spacetime is globally hyperbolic.

For **all** geodesics of (2), with dots denoting affine derivatives, put $P=\exp(2W)\dot X$ and $h=\exp(2W)\eta(\dot X,\dot X)$ constant. The geodesic equation gives $\dot P=2hW_\sigma X$ and $d\eta(P,X)/d\lambda_{\rm geo}=h(1+2\sigma W_\sigma)$ for affine parameter $\lambda_{\rm geo}$. Hence
$$
C_*=\eta(P,X)^2-h\sigma\exp(2W)\ \text{is constant},\qquad
\dot\sigma^2=4\exp(-4W)(C_*+h\sigma\exp(2W)).
$$
Thus $|\dot\sigma|=O(1+\sigma)$ near $-1$ and $O(1+\sqrt\sigma)$ at positive infinity. Neither end is attainable in finite parameter. Bounded invariant radius alone would not control boosts, but on a compact $\sigma$ range the linear evolution of $(X,P)$ has bounded coefficients. Grönwall bounds both on finite intervals and smooth ODE continuation applies.

This proves completeness on the spacetime itself. By a $C^{j_{\rm ext}}$ extension we mean a **smooth isometric embedding** onto a proper open subset of a connected smooth paracompact manifold of the same dimension with a $C^{j_{\rm ext}}$ Lorentzian metric. For $j_{\rm ext}=2$ join a nearby interior point to a boundary point in a convex normal neighborhood. Uniqueness identifies that geodesic up to its first exit with the image of a complete intrinsic one, impossible by continuity at the finite exit.

More strongly, our spacetime is smooth, time-oriented, timelike geodesically complete and globally hyperbolic. Thus Galloway–Ling–Sbierski [8, Theorem 1, p. 1; spacetime and extension conventions, pp. 4, 8] excludes a $C^0$ extension with **time-orientable target**. Even if the connected target were not time-orientable, its time-orientation double cover would be connected with the same local metric regularity. The image of our future cone selects a smooth lift of the embedding (locally a choice of sheet). This is still an open isometric embedding and still proper since it misses the fibers over points outside the original image. That too is excluded. Neither argument is an inference from just the certified null-data assertion.

## 5. Energy conditions and scales (analytical)

### 5.1. Which average is negative?

With $\hbar$ and light speed one, $\ell_P^2=G_{\rm N}$; divide curvature-normalized stress by $8\pi G_{\rm N}$ for physical stress. In conformal flatness $\mathrm{tr}\,H^{(1)}=-6\Box R$, $\mathrm{tr}\,H^{(3)}=E_4/2$ with $E_4=\mathrm{Riem}^2-4\mathrm{Ric}^2+R^2$, so $\mathrm{tr}\,Q=\alpha\Box R-\beta E_4/2$. Use the prescription of Carlson et al. [1, pp. 11–13, (2.1), (2.5), (2.7)–(2.15)]:
$$
a_q=\frac{\ell_P^2}{360\pi}(n_0+6n_D+12n_1),\qquad
\beta=\frac{\ell_P^2}{360\pi}(n_0+11n_D+62n_1),\qquad
\alpha=a_q-48\pi\ell_P^2\alpha_0. \tag{7}
$$
Their flat Robertson–Walker conformal-vacuum **density** uses $+3H^4=-H^{(3)}_{tt}$ here ($H$ is the expansion rate). Their action has $\alpha_0R^2/2$, contributing $+\alpha_0H^{(1)}$ on the stress side before normalization. Specifically, multiply their pair in (2.15) by $48\pi\ell_P^2$ and reverse the first sign to get $(\alpha,\beta)$ here. This maps conventions, not a state theorem for the cap.

Keep $D$ and the metric fixed and put $Q_q=-a_qH^{(1)}/6-\beta H^{(3)}$, $\kappa=a_q/A$. Nonnegative species counts in (7) with $\beta>0$ give $0<\kappa\le r$; we include zero as an algebraic endpoint, not a spectrum from (7). The geometric theorem does not require an integer spectrum. Since $\alpha=-A$, the finite gravitational term in $Q$ is $(A+a_q)H^{(1)}/6$. Moving it back to the left gives
$$
\mathcal T:=D+Q_q=G-\frac{A+a_q}{6}H^{(1)},\qquad
\int\mathcal T_{kk}\,d\lambda
=\int[1+(A+a_q)R/3]G_{kk}\,d\lambda. \tag{8}
$$
Indeed $H^{(1)}_{kk}=2\,d^2R/d\lambda^2-2RG_{kk}$ on an affine null line; the first derivative vanishes on both constant-curvature ends. All these contractions vanish on constant-$\sigma$ lines. On crossings they have compact affine support. We now prove that (8) is **strictly positive** for every crossing if $a_q\ge0$.

On each **active** branch use increasing $z$ in the integral, taking the absolute Jacobian even on descent. The boundary term vanishes separately on each branch: $dR/d\lambda=0$ at both pure joins, and also at the turn since $dZ/dx=V=0$ there and $R$ is smooth in $z$. Put
$$
v=\sqrt{1-u},\quad |d\zeta|=\frac{|dz|}{zv},\quad
d\mu=\frac{Y\,dz}{z^3 v},\quad
M=\int_{z_0}^{z_c}d\mu,\qquad B=\int_{z_0}^{z_c}(-AR/3)\,d\mu .
$$
The square-root singularity at the turn is integrable. Contributions outside these layers vanish. Equations (6) and (8) give the shifted average
$$
\frac{2|a_*|}{L}\sum_{\rm in,out}\big[(1+a_q/A)B-M\big]. \tag{9}
$$

**Upper bound per branch.** Since $v'=-u'/(2v)$,
$$
d\mu=d(v/z^2)+(1/v+v)\,dz/z^3 .
$$
The boundary term is $v(z_c)/z_c^2=\sqrt{1-ez_c^2}/z_c^2\le z_c^{-2}$, strictly smaller on entry; the turn contributes zero. Integrating $v/z^3$ costs at most $1/(2z_0^2)=2/9$. For $0<w\le1/2$ the step vanishes, so $v^2\ge1-\exp(-2w)\ge2w/(1+2w)$. Thus $1/v\le(1+w)/\sqrt{2w}$, with integral $7/6$ on this interval. Thereafter $u\le\exp(-1)+z_c^2/50000<7/16$, so $1/v<4/3$. Extending only this last bound to infinity in the integral gives
$$
0<M\le U_M:=\frac4{1849}+\frac29+\frac7{6z_0^3}
+\frac43\int_2^\infty z^{-3}\,dz=\frac{220679}{299538}<0.736732 .
$$

**Lower bound per branch.** Write $d_S=-l=2+b^{-2}$ and suppress the argument $z-2$ of the step. From the scalar curvature in §3,
$$
-AR/3=8\left[\frac{(zd_S-2)S}{z^2}-e(4\theta+z\theta')\right],\qquad
Y=S(1+zd_S/2)-ez^3\theta'/2 .
$$
Use the uniform $Y\ge0$ and $0\le\theta'\le4$ proved in §5.3 independently of these averages. Since $\theta'$ vanishes outside $[2,3]$ in $z$, the subtraction costs at most $128M/50000$. The first term is nonnegative. Keep only $0<w\le1/9$, where the step vanishes, $zd_S-2\ge1$, $Y\ge5S/2$ and $v^2=1-S\le y\le2.01w<(29/20)^2w$. Moreover
$$
-\log\big[S^2(z_0/z)^5\big]=2y+5\log(1+w/z_0)
\le(4.02+10/3)w<15w/2 .
$$
Thus the product is at least $1-15w/2>0$. This gives
$$
B\ge\frac{400}{29z_0^5}
\underbrace{\int_0^{1/9}(1-15w/2)\,\frac{dw}{\sqrt w}}_{2/3-5/27=13/27}
-\frac{128U_M}{50000}>0.872665,\qquad B/M>1.18450 .
$$
The ratio uses the exact bounds, not quadrature or a numerical choice of $\epsilon_0$. This proves the sign of (9) even at $a_q=0$. Removing the shift would require $a_q=-A$, not zero.

**Field term alone.** On a layer $H^{(3)}_{kk}=(m_x/3-m_\parallel)G_{kk}/L^2=-2uG_{kk}/(L^2 z^2)$ by (1). Using the same affine boundary term as in (8), put $C=16\int (u/z^2)\,d\mu$ per branch. Then
$$
\int (Q_q)_{kk}\,d\lambda
=\frac{2|a_*|}{L}\sum_{\rm in,out}(\kappa B-r C),\qquad
\frac{C-B}{8}=\int_{z_0}^{z_c}\frac{(4u+zu')Y}{z^5v}\,dz . \tag{10}
$$
In particular the sign does not follow by subtracting two positive integrals. We prove $C>B$ directly for this cap.

* On the same core $0<w\le1/9$, $4u+zu'=(4-zd_S)S>(3/4)S$ since $zd_S\le(29/18)(2.01)<13/4$. The preceding product and speed estimates give a contribution to $(C-B)/8$ greater than
$$
\frac{(3/4)(5/2)}{(29/20)z_0^5}\,\frac{13}{27}=\frac{5200}{63423}>0.081 .
$$
* Up to $w=9/20$ the remaining contribution is nonnegative since $z\le39/20$, $d_S<2.01$ and the step is zero. Thereafter $v>3/5$: up to $w=1/2$ use $v^2\ge2w/(1+2w)$, then $v>3/4$. Also $4u+zu'\ge(4-zd_S)S$ and $0\le Y\le(1+zd_S/2)S$, including the **actual** step. Thus the negative part of their product is at most $z^2(d_SS)^2/2$, since $(zd_S-4)(1+zd_S/2)\le(zd_S)^2/2$.
* For $b>0$, $d_SS\le (11/4)\exp(-2w)$: maximize $b^{-2}\exp(-1/b)$ at $1/b=2$, use $\exp(1)>8/3$ and $\exp(1/20)\le20/19$. With $v>3/5$ and $\exp(9/5)\ge T_6(9/5)>6$, the entire negative part of the integral in (10) is at most
$$
\frac{(11/4)^2}{2(39/20)^3(3/5)}
\int_{9/20}^\infty\exp(-4w)\,dw
<\frac{(11/4)^2}{2(39/20)^3(3/5)\cdot24}<0.036 .
$$

Keeping the exact bounds, and using $-AR/3\le803/225$ from §5.4 independently of the moments, gives on **each active branch**
$$
C-B>8\left(\frac{5200}{63423}-\frac{75625}{2135484}\right)>0.372605,\qquad
0<B\le\frac{803}{225}U_M,\qquad
\frac CB>1+\frac{4799906927500}{33870831794943}>1.14171 .
$$
The ratio uses an **upper** bound on $B$ in $(C-B)/B$. Thus $C>B>M>0$. Sum the following entries over the two branches and multiply by $2|a_*|/L$ for a crossing. On constant-$\sigma$ lines every contraction in the table vanishes.

| Tensor | Branch contribution | Sign for $0\le\kappa\le r$ |
|---|---|---|
| $G$, effective total | $-M$ | negative |
| $D$, residual | $B-M+rC$ | positive |
| $Q$, prescribed correction | $-B-rC$ | negative |
| $Q_q$, assigned field term | $\kappa B-rC$ | negative |
| $Q-Q_q$, finite gravitational term on the right | $-(1+\kappa)B$ | negative |
| $\mathcal T=D+Q_q$, conditional matter sum | $(1+\kappa)B-M$ | positive |

At fixed metric and residual the zero for the sum is $\kappa=\sum M/\sum B-1\in(-1,-31/200)$ since $(169/200)(1.18450)>1$. The field alone changes sign at $\kappa=r\sum C/\sum B>1.14171r$. Even $\kappa=1.14r$ therefore gives a negative field integral and positive sum, but lies **outside** the species lists in (7). These are algebraic reallocations, not a family of physical states. Interpreting $\mathcal T$ as realized matter requires both a source for $D$ and a state and prescription giving $Q_q$.

### 5.2. Scheme and state assumptions

Grisa–Pujolàs [2, (3.4)–(3.10)] count $2n_D$ Majorana fields and use $-18$ instead of $+12$ per vector in the box coefficient. To **emulate** that lower coefficient within (7), increase $\alpha_0$ by $n_1/(576\pi^2)$. To **keep $\alpha$ fixed** when switching the field prescription from [1] to [2], decrease $\alpha_0$ by the same amount. Their (3.10) specializes to zero box coefficient, unlike (1). Hawking–Hertog–Reall [11, (2.3)–(2.11)] explicitly distinguish the vector prescriptions, Dirac counting and finite shift; their (2.27)–(2.28) continue a spherical instanton to closed de Sitter, not this spatial interpolation.

For a massless conformally coupled real scalar there is a conditional state comparison. Restrict the Minkowski vacuum to the causally convex globally hyperbolic $\mathcal U$ of §4, then transport to $g=\Omega^2\eta$ by
$$
\omega_{2,g}(p_1,p_2)=\frac{\omega_{2,\eta}(p_1,p_2)}{\Omega(p_1)\Omega(p_2)} .
$$
Here $p_1,p_2$ are spacetime points. The identity conformal map preserves time and space orientation with the induced choices. Pinamonti [6, pp. 3–8, Definitions 1.1–1.2, Lemmas 2.1–2.4] gives conformal wave and causal propagator transport (field weight one, test weight three) and preservation of the microlocal spectrum condition. The volume change gives a factor $\Omega^3$ on each compactly supported test smeared against the original distribution, preserving positivity. The factor is smooth and positive on the open domain, not bounded at its missing pole. Use the **local** mixed-tensor transformation of Urban–Olum [7, (28)–(32), Ricci signs (34)–(35)], not the bounded compact deformation assumptions of their (5)–(7). With zero initial renormalized Minkowski stress, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ give $a_q=\beta$ for these scalars after normalization. This candidate supplies neither the finite gravitational term nor a source for $D$. We do not infer a state for spinors or vectors from scalar transport.

**Vacuum precedent.** Urban–Olum [7, §III, pp. 7–8, (37)–(42)] already obtain a negative anomalous vacuum integral on a prescribed conformal deformation. Their log factor is a Gaussian times a polynomial, localized but **not** compactly supported. They discard cubic and higher terms; in their notation the quadratic result is proportional to $\beta_{\rm UO}(ab-2a^2)$, negative for $0<2a<b\ll1$. By contrast their bounded shrinkage differing from unity only on a compact portion of the ray [7, §II, p. 4, (5)–(7)] is for the **excited-state** construction. Neither profile is the cap with its missing pole. The comparison here is an exact sign across the stated coefficient interval, simultaneous with residual WEC and the opposite sign of the shifted sum, not the possibility of a negative vacuum integral by itself.

### 5.3. Pointwise conditions and the residual

Entries are global; “no” requires only one violation. The field row covers **both** prescriptions of §5.2. The sum row uses the threshold proved in (15), including equality. A positive integral in (9) is not a pointwise energy condition.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no through $8.43$; yes from $8.6$; mixed at $8.5$; other intermediate pairs only partly classified below | no |
| $Q_q$ ($\kappa\le r$) | no | no | no | no |
| $Q-Q_q$ ($\kappa>-1$) | no | no | no | no |
| $Q-Q_q$ ($\kappa=-1$, zero) | yes | yes | yes | yes |
| $Q-Q_q$ ($\kappa<-1$) | yes | no | no | no |
| $\mathcal T=D+Q_q$ | iff (15); yes for $\kappa\ge0$ | no | no | no |
| Stress of an independently specified quantum system on this geometry | unknown | unknown | unknown | unknown |

At the neck $G_{kk}<0$ on the crossing and $Q_{kk}\le G_{kk}$. All four conditions imply NEC by continuity. To check $Q_q$ take a null vector with unit normal component and unit timelike slice component in a physical orthonormal frame. Multiply its contraction by $L^2z_0^4$. By (5) the result is
$$
\frac{a_q}{A}\,\frac83 z_0^4\big[\mathcal R(m_x-m_\parallel)-h_x+h_\parallel\big]-32r uY .
$$
At the neck $u=1$, $Y>5/2$, $h_\parallel=0$ and the coefficient of $\kappa$ is $2039221853/128000000<17$ by the jets in §5.4. The contraction is negative for every $\kappa\le r$. The finite term on its own gives $-(1+\kappa)2039221853/128000000$ in the same test.

**Shifted density and pressure.** Put $\mathcal T_0=G-AH^{(1)}/6$, so $\mathcal T=(1+\kappa)\mathcal T_0-\kappa G$. Evaluate (5) with its **polynomial parameter** $r$ set to zero to obtain $\mathcal T_0$, not a new solution with ratio zero. The actual $r$, cap, step and metric do not change. In units $L^2z^4$ let $\mathcal N_0$ be its normal-minus-slice mixed entry; slice symmetry reduces all its null tests to this one, since the contraction equals this coefficient times the squared orthonormal normal component divided by $L^2z^4$.

At the neck, write $\chi_i=z^i u^{(i)}$; then $\chi_1=-2403/800$, $\chi_2=(9/4)[(801/400)^2-1/4000]$. Equation (5) gives $\mathcal N_0=598141853/128000000$, scaled pressure $-3z_0^2-24+6\chi_1^2$ and hence scaled density $-2395148947/128000000$. The corresponding $G$ density is $z_0^2(1+\chi_1)=-14427/3200$. Thus for a physical unit timelike slice vector $e_t$,
$$
L^2z_0^4\,\mathcal T(e_t,e_t)=
-\frac{2395148947+1818068947\kappa}{128000000}<0 . \tag{11}
$$
**Local exclusion for every real allocation.** The density identity (11) holds for all real $\kappa$; its displayed strict sign is for $\kappa\ge0$. In fact, at this one event WEC would require both
$$
\underbrace{\kappa\ge-\frac{598141853}{2039221853}}_{\text{normal null test}}
\quad\text{and}\quad
\underbrace{\kappa\le-\frac{2395148947}{1818068947}}_{\text{slice density}} .
$$
Indeed the scaled Einstein null test is $-2z_0^2Y=-36027/3200$, so the sum's test is $(598141853+2039221853\kappa)/128000000$. These two intervals are disjoint: NEC fails for $\kappa\le-1$ and density is negative for $\kappa\ge-1$. No allocation passes WEC or DEC even at the turn. On the cap $H^{(1)}=0$ and $\mathcal T=G=-3\epsilon g/L^2$, violating SEC for every allocation. The global NEC question is separate.

**Shifted null test: constant-step regions and baseline.** Since $G$ is nonpositive on nulls by §4, it suffices to prove $\mathcal N_0\ge0$. Use §3's pressure identity with $\Pi=z^4p$ evaluated at polynomial parameter zero. For $u=S+ez^2$ before the cutoff define
$$
\begin{aligned}
L_b&=-2b^2-1,\qquad D_b=3z^2(L_b^2-2b)+3zL_b b^2-12b^4,\\
P_1&=-3z^2 b^4+8(1-ez^2)D_b-48ez^2 b^4+24ez^3 L_b b^2,\\
P_2&=-8D_b-24b^4+6z^2 L_b^2 .
\end{aligned}
$$
These are the coefficients of $S,S^2$ in $b^4\Pi$; the pure term is $-3ez^4 b^4$. Its contribution to $\mathcal N_0$ is zero. With $z=z_c-b$ throughout, differentiate **also** the $z$ factors:
$$
U_i=\frac{(4b^2-4zb-izL_b)P_i+zb^2\,dP_i/db}{3}
\quad(i=1,2),\qquad
b^6\mathcal N_0/S=U_1+S U_2 . \tag{12}
$$

For independent replication form $U_1-b^6\delta_B+qU_2$ at each §3 endpoint $q$ for $S$. Multiply by the §3 multiplier **divided by $b^6$**, cancel and take actual degree. Use the same Bernstein formula with strict positivity, bisecting at midpoints. The columns below are lower then upper endpoint; depth zero denotes the whole interval. All input decimals in this proof denote exact rationals.

| $w$ | $e$ in (12) | $\delta_B$ | Degrees | Accepted intervals | Maximum depth |
|---|---|---|---|---|---|
| $[0,1/2]$ | $0$ | $0$ | 15, 17 | 2, 2 | 1 |
| $[1/2,3/2]$ | $0$ | $4z^5$ | 11, 15 | 1, 1 | 0 |
| $[3/2,20)$ | $0$ | $0$ | 9, 9 | 7, 7 | 6 |
| $[3/2,20)$ | $1/50000$ | $0$ | 11, 11 | 7, 7 | 6 |

The last two rows interpolate in $e$ by affinity. This proves the constant-step cases and gives $\mathcal N_0[S]\ge4z^5S$ on $[2,3]$ **only before restoring the step**. At and beyond the cutoff use the pure profile, not division by $S$.

**Shifted null test: restoring the step.** In the following estimates $t_s$ is the step argument, not chart time. Reflection $\theta(1-t_s)=1-\theta(t_s)$ reduces absolute derivative bounds to $0<t_s\le1/2$. Write
$$
g_s=\theta(1-\theta),\quad p_s=t_s^{-2}+(1-t_s)^{-2},\quad
q_s=2t_s^{-3},\quad d_s=6[t_s^{-4}+(1-t_s)^{-4}].
$$
Here $\theta$ denotes the **value** at $t_s$. Differentiating $\theta=[1+\exp(1/t_s-1/(1-t_s))]^{-1}$ gives derivatives
$$
g_s p_s,\quad g_s[\partial_{t_s}p_s+(1-2\theta)p_s^2],\quad
g_s[d_s+3(1-2\theta)p_s\partial_{t_s}p_s+(1-6g_s)p_s^3].
$$
Since $-q_s\le\partial_{t_s}p_s\le0$, $0\le1-2\theta\le1$ and $-1/2\le1-6g_s\le1$, their absolute values are bounded componentwise by
$$
g_s\big(p_s,\ \max(q_s,p_s^2),\
\max(d_s+p_s^3,\ 3p_sq_s+p_s^3/2)\big).
$$

* On $(0,1/4]$, $p_s\le(10/9)t_s^{-2}$, $d_s\le(164/27)t_s^{-4}$ and $g_s\le\exp(4/3-1/t_s)$. For $i=4,5,6$ maximize $\exp(-1/t_s)t_s^{-i}$ at $1/t_s=i$. Thus $g_st_s^{-i}\le i^i/T_{12}(i-4/3)<18,80,440$, respectively. For lower powers use $t_s\le1/4$ with the fourth moment.
* On each successive interval cut by $1/4,27/100,3/10,7/20,1/2$, evaluate the decreasing $p_s,q_s,d_s$ at the left. At the right put $U_s=T_{12}(1/t_s-1/(1-t_s))$. Use $g_s\le U_s/(1+U_s)^2$ throughout, since $U_s\ge1$ and the exponential decreases with $t_s$.
* In order, the five third-derivative bounds are below $836,777,750,677,515$. The first two derivatives are bounded by $4,32$ on all five intervals. Including endpoints by smoothness gives the convenient uniform triple $(4,32,850)$.

To propagate these errors independently of the pressure computation, expand (5):
$$
\begin{aligned}
\mathcal N_0={}&96u^2-72u\chi_1-8u\chi_2+8u\chi_3-(2z^2+128)u\\
 &+12\chi_1^2+4\chi_1\chi_2+(z^2+56)\chi_1+8\chi_2-8\chi_3 . \tag{13}
\end{aligned}
$$
On $2\le z\le3$, $1/22<S<3/8$: use $1\le y<3.05$ and $\exp(3.05)\le T_{12}(3.05)+(3.05)^{13}/[13!(1-3.05/14)]<22$. By the product rule the additions to $(u,\chi_1,\chi_2,\chi_3)$ from $ez^2\theta(z-2)$ have absolute values at most
$$
ez^5(1/8,\ 5/4,\ 81/4,\ 952).
$$
For example the last bound uses $6(4)/z^2+6(32)/z+850$. Along the straight segment between these two jets the absolute entries are at most $(0.4,2,8,32)$: use the jet in §3 with $|l|<2.01$, $b\ge18.5$, $z^i\exp(-2w)\le2^i\exp(-1)$ for $0\le i\le3$, then add the displayed errors. The four absolute partial derivatives of (13) are therefore bounded by $(700,180,16,8)$, using $0\le u<1$ in the last entry. The mean-value estimate gives
$$
\left|\mathcal N_0[u_e]-\mathcal N_0[S]\right|
\le (700/8+180\cdot5/4+16\cdot81/4+8\cdot952)ez^5
\le\frac{3301}{20000}z^5<\frac4{22}z^5 .
$$
This is smaller than the baseline. Null contractions vanish on the cap and flat exterior. Hence $\mathcal T$ satisfies NEC everywhere for $\kappa\ge0$ given $Y\ge0$. The estimate for $\mathcal N_0$ uses only $e\le1/50000$. Below we verify $Y\ge0$ and residual WEC on that entire interval with $8er\le1$, independently of the compactness choice in §3.

**Residual conditions.**

For $D$ the principal pressures in scaled units are $(p,-E,-E)$, so given WEC the dominant and strong tests require $N\le2E$ and $N\ge2E$, respectively. At the neck (5) gives $z_0^4(N-2E)=1284759747/128000000-(8015/250)(r-1)$, excluding DEC below $5388439747/4103680000$ but **not** making that a sufficient threshold. Near the outgoing cutoff both polynomials have leading term $8z^3 S/b^6$ from $-8z^3 S'''$, hence $N/E\to1$ and SEC fails. The exterior is flat with zero residual, excluding any strictly positive global density floor.

**Quantified cap test.** The following are sufficient and exclusion bounds, not a sharp transition curve. Use $\Delta_D=\Phi_N-2\Pi=(-2\Pi-z\Pi')/3$. Expanding gives
$$
\begin{aligned}
\Delta_D={}&-(48+16r)u^2-(24+16r)u\chi_1-8(1-u)(5\chi_2+\chi_3)\\
 &+(4z^2+64)u+\chi_1(z^2+8+4\chi_2),\qquad
\partial_r\Delta_D=-16u(u+\chi_1). \tag{14}
\end{aligned}
$$

Off the switch subtract $6ez^4(1-8er)$ from (14), using $e=0$ below $2$, and divide by $S$ before cutoff. The remainder is affine separately in $S,e$; its $r$ slope is $-16[(1+zl)S+(4+zl)ez^2]\ge0$ on the applicable intervals. The **unsubtracted** pure term has nonpositive slope but is nonnegative under the cap constraint. Test the remainder at $r=17/2$ by §3's strict Bernstein procedure. The following entries give lower then upper endpoint tests; the last interval closes only after clearance.

| $w$ | $e$ | endpoints for $S$ | multipliers | degree / leaves / maximum depth |
|---|---|---|---|---|
| $[0,1/2]$ | $0$ | $T_5(-y),1/T_2(y)$ | $b^{11},b^8T_2(y)$ | 19/1/0, 13/1/0 |
| $[3/2,20)$ | $0$ | $0,1/T_2(y)$ | $b^6,b^8T_2(y)$ | 9/7/6, 13/7/6 |
| $[3/2,20)$ | $1/50000$ | same | same | 11/7/6, 15/7/6 |

On the switch the following interval calculation tests **the actual step** throughout $0\le t_s=z-2\le1$. In each row keep the whole indicated $e$ interval on every cell. Require strictly positive lower bounds for
$$
\Phi_E|_{r=1}=\mathcal N_0+16u(2u-\chi_1)-\Pi|_{r=1},
\qquad -(u+\chi_1),\qquad \Delta_D|_{r=\text{row value}} .
$$

| $e$ interval | $r$ in (14) | accepted cells | maximum dyadic depth |
|---|---|---|---|
| $[0,1/50000]$ | $43/5$ | 854 | 13 |
| $[0,10^{-6}]$ | $17/2$ | 602 | 12 |

Here are reproduction details. Use interval endpoints in multiples of $10^{-18}$, rounding out at each operation; multiply using all four endpoint products. For $0\le v_E\le16$ enclose $\exp(-v_E)$ by
$$
\left(T_{18}(v_E/16)+[0,30\cdot10^{-18}]\right)^{-16}
$$
using Horner evaluation, a positive power then reciprocal ($3/19!<30\cdot10^{-18}$). Start with sixteen equal closed cells; bisect only cells that fail a strict test. Use these operations:

1. Evaluate $S$ with exponent argument $1+2t_s+1/b-1/20$. Reflect the right half of the switch, changing the value to its complement and reversing the second derivative sign. For $0\le t_s\le1/16$ use intervals $[0,1/3000000],[0,1/5000],[-1/10,1/10],[-60,60]$ for $\theta$ through $\theta'''$. Indeed $T_{40}(224/15)>3000000$ and $t_s^{-i}\exp(16/15-1/t_s)$ increases up to $1/16$ for $0\le i\le6$. Multiply that exponential by $1,2t_s^{-2},2t_s^{-3}+4t_s^{-4},12t_s^{-4}+12t_s^{-5}+8t_s^{-6}$ respectively, using the logistic derivatives above. Take limits at zero.
2. Else on the left use $\theta=\exp(-v_E)/(1+\exp(-v_E))$, $v_E=1/t_s-1/(1-t_s)$, and the three displayed logistic derivatives with the **signed** $\partial_{t_s}p_s=2[(1-t_s)^{-3}-t_s^{-3}]$. Add to the baseline scaled jet from §3 the following vector times $ez^2$:
$$
(\theta,\ 2\theta+z\theta',\ 2\theta+4z\theta'+z^2\theta'',\
 z(6\theta'+6z\theta''+z^2\theta''')).
$$
3. Evaluate (13) grouping the jet-difference terms as $8(1-u)(\chi_2-\chi_3)$ and the linear $u$ term as $-2(z^2+64)u$. Use $\Pi|_{r=1}=-3uz^2+24(1-u)(\chi_2+\chi_1-4u)+6\chi_1^2$ and (14). For a point test use the same operations on degenerate input intervals.

Thus $u+\chi_1<0$ on the switch, so $Y>0$, $u-2\chi_1>0$, and the density and DEC tests increase in $r$ there. Also $\Phi_N=\mathcal N_0+32ruY\ge0$. Together with §3 off the switch this proves WEC for the full cap range. With (14) it proves DEC for **every** allowed cap from $r=8.6$ and for **every** allowed $\epsilon\le10^{-6}$ from $r=8.5$. The cap itself obeys DEC even at $8r\epsilon=1$; the exterior is zero.

Conversely at outgoing $(z,e,r)=(89/40,0,843/100)$ the same enclosure gives $-0.016839<\Delta_D<-0.016838$, excluding DEC through $8.43$ regardless of cap. At incoming $(11/5,1/50000,171/20)$ it gives $-0.057442<\Delta_D<-0.057441$. By the slope, at $r=8.5$ this largest cap fails while $\epsilon=10^{-6}$ succeeds. The intermediate pairs are not fully classified here. These are interval inequalities, not a sampled search.

**How far can the shifted NEC be extended?** Keep the geometry fixed and allow a real allocation $\kappa$. On the active layer $g_+=2z^2Y>0$ and $\rho_N=\mathcal N_0/g_+$. The scaled shifted normal null test is $g_+[\rho_N+\kappa(1+\rho_N)]$. On the pure regions $g_+=\mathcal N_0=0$ by §3; the quotient is **undefined** there. For every allowed cap the minimum $\rho_*$ occurs at a **single active radius**, attained once on each of the two active branches, not at the turn. The ascending pure-cap visit does not enter the minimization. Thus globally
$$
\mathcal T\ \text{satisfies NEC}\quad\Longleftrightarrow\quad
\kappa\ge-\frac{\rho_*}{1+\rho_*},\qquad 0.106<\rho_*<0.107 . \tag{15}
$$

To verify localization, on the switch $S>1/21$ since $y<3.01$ and $T_{13}(3.01)+2(3.01)^{14}/14!<21$. The loss estimate above gives $\mathcal N_0>(10679/20000)z^5 S$ and $g_+\le z^2(2+2.01z)S$. The ratio bound increases from $10679/15050>7/10$ at $z=2$. For $3\le z<z_c$ repeat the last two rows of (12)'s Bernstein test subtracting $(7/10)b^6z^2(2-zl)$ from $U_1$; the pure quadratic contributes nothing to $g_+$. The degrees, counts and depths remain unchanged. Thus $\rho_N>7/10$ there too.

On $0\le w\le1/2$ use (12) at $e=0$ and set
$$
J_N=b^6z^2(2-zl)>0,\qquad
\rho_N=(U_1+SU_2)/J_N,\qquad K_N=b^2J_N^2\rho_N'.
$$
Differentiate using $b'=-1$, $S'=lS$ **before** bounding $S$. Both $K_N$ and $b^2K_N'$ are polynomial in $w$ and affine in $S$. Replace $S$ by each of $T_{j_{\rm Tay}}(-y)$ at the adjacent odd/even orders below, clearing with $b^{j_{\rm Tay}}$. In each test the indicated sign holds for all Bernstein coefficients without subdivision (at a point just evaluate).

| Test | Interval or point in $w$ | Orders | Degrees | Sign |
|---|---|---|---|---|
| $b^2K_N'$ | $[0,1/2]$ | 3, 4 | 28, 30 | positive |
| $K_N$ | $0.064$, then $0.065$ | 9, 10 | 38, 40 | negative, then positive |
| $J_N(\rho_N-0.106)$ | $[0.064,0.065]$ | 9, 10 | 27, 29 | positive |
| $J_N(\rho_N-0.107)$ | same | 9, 10 | 27, 29 | negative |

Strict increase of $K_N$ gives exactly one zero and hence the asserted minimum. In contrast, for every $\kappa\ge-31/200$ the **crossing integral** of the sum is positive: $(169/200)(1.18450)>1$ in (9) on each branch. Both $-31/200$ and $-1/10$ violate (15). This sufficient average bound is neither the sharp pointwise threshold nor a prescription for a quantum state.

**Finite term below $-1$.** Here $Q-Q_q=-(1+\kappa)(\mathcal T_0-G)$ is a positive multiple of the difference. This difference obeys NEC since $\mathcal T_0$ does and $G$ is nonpositive on nulls. Its scaled density at the turn is $-1818068947/128000000$ in (11)'s units, so WEC and DEC fail. At the outgoing edge the $-8z^3S'''$ term in the two scaled polynomials for $\mathcal T_0$ dominates the Einstein entries, which involve only $S,S'$. Hence the difference has positive density there with null sum divided by density tending to one, not at least two as required for SEC.

**Classical sources and their regularity.** Consider either the residual $D$ or, **instead**, the whole sum $\mathcal T$ with $\kappa\ge0$. Denote the corresponding scaled entries by $E_\star,p_\star,N_\star=E_\star+p_\star$. On the two active branches $\zeta_-<\zeta<\zeta_2$, including their common turn, $z_0\le z=Z<z_c$ and
$$
z^4N_\star=
\begin{cases}
\mathcal N_0+32ruY & (D),\\
(1+\kappa)\mathcal N_0+\kappa g_+ & (\mathcal T).
\end{cases}
$$
Both expressions are strictly positive there by (12) and the strict switch estimate following (13). On the pure regions $N_\star=0$, **including** the earlier $Z=z_0$ visit of §2. Both pressures obey $\partial_xp_\star=-3VN_\star/Z$ where the slicing exists, by §3 and linearity (the Einstein pressure is $-3u/z^2$ on the layer). The signed NEC equality case in (15) would have additional zeros; it is not included in this reconstruction.

For finitely many minimally coupled canonical scalars with positive Euclidean kinetic metric, put $\phi=\sqrt{8\pi G_{\rm N}}\,\phi_{\rm phys}$ and $U=8\pi G_{\rm N}L^2U_{\rm phys}$. Slice-null contractions are sums of squares. Their vanishing kills each tangential derivative since the slice nulls span the tangent space. The connected slices thus leave only $x$ dependence, with
$$
|\partial_x\phi|^2=N_\star,\qquad U(\phi)=N_\star/2-p_\star,\qquad
\partial_x^2\phi+3(V/Z)\partial_x\phi=\nabla_\phi U .
$$
The first two equalities match the stress; the last is the on-shell equation. On either pure side every null contraction vanishes, so the same sum-of-squares argument in four dimensions forces constant fields, also inside the cone. The equation then makes each endpoint a critical point. For a locally Lipschitz gradient (in particular a smooth potential), ODE uniqueness across the regular flat join would keep the fields constant, contradicting $N_\star>0$ immediately inside. This excludes a class of **forces**, not smooth field profiles.

With a weaker force regularity, **one smooth field suffices**. Integrate $\partial_x\phi=\sqrt{N_\star}$ in increasing $x$, not separately inverting $z$ on the two branches. This gives a single increasing function through the turn. Define $U$ on its image by the stress formula. Then $E_\star=(\partial_x\phi)^2/2+U$, $p_\star=(\partial_x\phi)^2/2-U$, and differentiating the pressure gives the field equation where the speed is positive. For $D$, $2z^4 U=\Delta_D$: failure of DEC there requires negative potential, not negative kinetic energy. For $\mathcal T$, $U=E_\star-N_\star/2<0$ at the neck.

To check the endpoints, take the two visits to $z_c$ bounding the nonconstant layer, with $e=\epsilon$ on entry and $e=0$ on exit. Set $v_c=\sqrt{1-ez_c^2}>0$. For $D$ use $(p_c,c_\star)=(-3e(1-8re),1)$; for $\mathcal T$ use $(-3e,1+\kappa)$. On the layer side $S=\exp(-799/20+2b-1/b)$, $u=ez^2+S$. In §3's $z^4p$ the leading variation is $24(1-ez^2)z^2 S''$; the Einstein pressure has no such derivative. Using $3N_\star=-zp_\star'$ gives
$$
p_\star-p_c=c_\star S b^{-4}\left(24v_c^2/z_c^2+O(b)\right),\qquad
N_\star=c_\star S b^{-6}\left(8v_c^2/z_c+O(b)\right).
$$
The parentheses are smooth up to $b=0$: derivatives of $S$ are Laurent multiples of $S$, and any extra $S$ kills every remaining pole. Thus $\sqrt{N_\star}$ extends smoothly by zero. Extend $\phi$ constantly into the entire cap, including the cone, and into the flat exterior.

The two endpoint **field values** are distinct because the speed is strictly positive throughout the layer. Their **potential values** $U_c=-p_c$ can coincide: for $D$ they are both zero at $8r\epsilon=1$. The remaining field distance $d_\phi$ has $\partial_b d_\phi=\sqrt{N_\star}/|V|$. Comparing with the derivative of $\sqrt S/b$ gives $d_\phi\sim2\sqrt{8c_\star/z_c}\sqrt S/b$, hence $H_\phi=\log(1/d_\phi)\sim1/(2b)$. The smooth factors give $U-U_c\sim N_\star/2$ and $\partial_b U\sim N_\star/(2b^2)>0$ on approach from within. For our increasing field $U_\phi$ is therefore positive near entry and negative near exit. At both joins
$$
\frac{U-U_c}{d_\phi^2H_\phi^4}\longrightarrow 2v_c^2,\qquad
\frac{|U_\phi|}{d_\phi H_\phi^4}\longrightarrow4v_c^2 .
$$
Indeed $U_\phi$ is, up to sign, $\partial_b U/\partial_b d_\phi$, a smooth factor times $\sqrt S\,b^{-5}$. Differentiating once more and dividing by $\partial_b d_\phi$ gives $U_{\phi\phi}=O(b^{-4})=O(H_\phi^4)$. Extend $U$ by its respective endpoint constants outside the finite field interval. Its derivative is continuous and zero at both ends, so the field equation holds there too. Integrating $1+|\log d_\phi|^4$ over an interval of small length $h_\phi$ near an end costs at most $O(h_\phi(1+|\log h_\phi|^4))$, by placing the interval against that end. Hence $U\in C^{1,\gamma}$ for every $0<\gamma<1$, but not $C^{1,1}$. Constant and nonconstant continuations actually share the endpoint data.

Even for multiple fields the path length is $d_\phi$ and the gradient's tangent component has magnitude $|\partial_x U|/\sqrt{N_\star}\sim4v_c^2d_\phi H_\phi^4$. The straight distance $\delta$ to equilibrium is at most $d_\phi$. Since $\delta\log^4(1/\delta)$ increases near zero, a force of order $o(\delta\log^4(1/\delta))$ cannot suffice; return to the equilibrium itself would give zero force. No limiting tangent direction is needed.

**Field excursion for the residual.** A single field cannot reverse at the turn because $N>0$ there. On **each active arm** through radius 2, $u=S$, $2\le d_S<2.003$ and $\mathcal N_0\ge0$, so $z^4N\ge16r S^2(2+zd_S)$. Use $|dx|=|dz|/v$ and integrate in increasing radius on both arms. Since $dv=d_SS\,dz/(2v)$ here,
$$
\ell_P|\Delta\phi_{\rm phys}|
=\frac1{\sqrt{8\pi}}\sum_{\rm in,out}\int_{z_0}^{z_c}\frac{\sqrt N}{v}\,dz
\ \ge\ \frac{16\sqrt r}{\sqrt{8\pi}}\int_0^{0.79}
\frac{\sqrt{2+zd_S}}{d_S z^2}\,dv .
$$
This range is inside the core: $v(2)^2\ge1-\exp(-1)>.79^2$. For $v_i=i/100$, $1\le i\le79$, define the rationals
$$
a_i=\frac{i^2}{20000-i^2},\qquad
z_i=\frac32+\sum_{m=0}^{10}\frac{a_i^{2m+1}}{2m+1}
       +\frac{a_i^{23}}{23(1-a_i^2)},\qquad
t_i=\frac{\lfloor\sqrt{\lfloor10^{20}(2+2z_i)\rfloor}\rfloor}{10^{10}} .
$$
On the whole panel $[v_{i-1},v_i]$ starting with $v_0=0$,
$z-3/2\le-\log(1-v_i^2)/2=\operatorname{arctanh}a_i$. Bounding the odd tail geometrically gives $z\le z_i$. Since $\sqrt{2+2z}/z^2$ decreases, the following is a **lower sum**, not a fit to speeds. By integer square root and rational summation,
$$
\sum_{i=1}^{79}\frac{t_i}{100(2.003)z_i^2}>.34337735407,\qquad
\frac{\ell_P^2|\Delta\phi_{\rm phys}|^2}{r}>
\frac{224}{22}(.34337735407)^2>1.20051789>1.095^2 ,
$$
using $\pi<22/7$. This strengthens the four-panel $1.02\sqrt r$ bound. The earlier pure-cap visit contributes nothing. For a canonical multiplet this bounds **path length**, not the chord. It sets neither an absolute field origin nor a cutoff.

#### 5.3.1. One potential for more than one cap

Fix $G_{\rm N},A,r$ and hence the field and potential units above. Consider the **residual $D$ only**, recomputed on each metric (2)–(4) for $0<\epsilon\le\min(1/50000,1/(8r))$. Require one minimally coupled real scalar with canonical kinetic term, a single $U\in C^1(\mathbb R)$ and classical on-shell profiles, constant on the pure sides as forced above. The field values need not be shared unless specified. Then:

* The possible set of distinct cap curvatures for one potential is **at most countable**. Every prescribed countable subfamily can be accommodated by one potential.
* Fixing also the flat exterior field value allows **at most two** distinct caps, and **any pair** can share it. When $r\ge8.6$ the constructions can use $U\ge0$ everywhere.
* For $n_{\rm cap}\ge3$ distinct caps with flat field values in an interval of length $D_0$ in $\ell_P\phi_{\rm phys}$ units, necessarily
$$
 D_0>(n_{\rm cap}-2)d_0,\qquad d_0=1.095\sqrt r .
$$
Thus for $D_0>0$ the count is at most $1+\lceil D_0/d_0\rceil$; at zero use the separate two-cap bound. This is a necessary packing estimate, not a claim of attainment for positive span.

**Why the intervals cannot overlap in their interiors.** The cap and exterior require stationary points with potential values $3\epsilon(1-8r\epsilon)$ and zero. In particular on $10^{-5}\le\epsilon\le2\cdot10^{-5}$ at $9.06<r<9.08$ the first value increases with derivative $3(1-16r\epsilon)>2.991$. Even the critical values alone exclude a continuous interval of such caps: on a compact field interval, subdivide into equal small pieces and retain those meeting a stationary point. Uniform continuity makes $|U_\phi|$ uniformly small there, so the total length of their images tends to zero. Exhaust the line by compact intervals.

More is forced by the stress. The occupied field interval $I_\epsilon$ has finite, strictly positive length; the field is strictly monotone through the active layer because $|\partial_x\phi|=\sqrt N>0$. Thus on its interior the field is smooth with smooth inverse, and $U$ is smooth by $U=N/2-p$. Immediately inside either endpoint $U_\phi$ is nonzero by the endpoint asymptotics, so the endpoint borders a component of $\{U_\phi\ne0\}$. Moreover its one-sided force difference quotient has magnitude asymptotic to $4v_c^2\log^4(1/d_\phi)$, unbounded. No such endpoint can lie inside **another** occupied interval, where $U$ would be smooth. Two closed intervals of positive length whose interiors meet must therefore coincide.

Identical intervals determine the same cap even outside the strictly increasing range. In the fixed normalized field units, the unordered pair of one-sided limits of $|U_\phi|/(d_\phi H_\phi^4)$ at their endpoints is
$$
 \{4(1-\epsilon z_c^2),\,4\}.
$$
The smaller identifies the entry and determines $\epsilon$, even if both potential values vanish at $8r\epsilon=1$. This argument does not identify different theories by resetting the field scale. Consequently distinct caps have disjoint interiors. Each interior contains a rational, proving countability. With a common exterior endpoint there is room for at most one interval on either side. In a finite collection at most one interval can protrude past each end of the span of the exterior values, since each has an endpoint in that span. The remaining disjoint interiors each have length **strictly greater** than $d_0$ in Planck units by the excursion proof. This proves the strict estimate, including the improvement at positive integral $D_0/d_0$.

**Realization.** For a specified countable selection, translate the reconstructed field intervals successively to the right with gaps of at least one normalized field unit. They are locally finite even if the cap parameters accumulate. Keep the reconstructed potentials on these intervals. In each gap interpolate the two adjacent values with weight $3s_g^2-2s_g^3$, where $s_g$ runs linearly from zero to one. Extend constantly beyond any free outer end. Values and zero first derivatives match, so this defines one $C^1$ potential, locally $C^{1,\gamma}$ for each $0<\gamma<1$. No field equation is changed on the occupied intervals or the constant regions.

For a selected pair, instead translate and, as needed, reflect each field **and its potential** so the flat endpoints coincide at zero and the two interiors lie on opposite sides. Both values and forces at zero vanish. Use constant extensions beyond the two cap ends. Across zero the two Hölder estimates combine by $s^\gamma+t^\gamma\le2^{1-\gamma}(s+t)^\gamma$ for nonnegative distances $s,t$. Hence this common potential is globally $C^{1,\gamma}$ for every $0<\gamma<1$, not $C^{1,1}$. For either construction residual DEC implies $U=(E-p)/2\ge0$ on the occupied intervals and the extensions preserve that sign. These are separate solutions, not one continuation across two backgrounds. The interval argument gives no such restrictions for arbitrary multiplets.

For comparison, Bazeia et al. [12, pp. 1–2, (3), (7), (9)–(11a)] paste a static scalar to constant data in flat $1+1$ dimensions using a power potential. Here the curved normal equation and stress fix the endpoint behavior. With the scalar prescription of §5.2 and the tuning below, the **residual** reconstruction gives a conditional mean-stress balance and classical field equation on this background. Modeling the **sum** instead gives no such decomposition; adding $Q_q$ to that model would count it twice. Neither construction establishes stability, fluctuation control or well-posed semiclassical evolution.

### 5.4. Coupling and simultaneous scale test

For null $\xi$, (1) gives $D(\xi,\xi)=F\operatorname{Ric}(\xi,\xi)-\nabla^2 f(\xi,\xi)$, with $f=1-\alpha R/3$ and $F=f-4\beta\nu$ when the Schouten tensor $(\mathrm{Ric}-Rg/6)/2$ is $\nu g$ plus a term of rank at most one. Here $\nu=u/(2L^2z^2)$ on the layers and $\epsilon/(2L^2)$ on the cap. Thus
$$
f=1+16u/z^2+8u'/z,\qquad f_{\min}=-578/225,\qquad F_{\min}=-578/225-64r/9 .
$$
Both minima occur at the neck. The step adds $32e\theta+8ez\theta'\ge0$ to $f$. For $u=S$ its derivative has the sign of $z^2(d_S^2-2/b^3)-zd_S-4$. For $b\ge1$ use $d_S\le3$, $d_S^2-2/b^3\ge4$; for $b<1$ use $d_S^2-2/b^3-d_S=2+b^{-2}[(b^{-1}-1)^2+2]>0$ and $z>20$. Also $(u/z^2)'=-2Y/z^3\le0$. On the cap $f=1+32\epsilon$ and $F=f-16r\epsilon$; both return to one in the flat region. Neither admits a positive floor. These are algebraic diagnostics, not propagators or a stability test. Compare Lobo–Oliveira [10, p. 1, (1)–(2); pp. 3–4, (19)–(21) and following cases]: their Jordan-frame matter equation has the action derivative multiplying Ricci, not our additional $-4\beta\nu$. They reverse the static throat inequality when that derivative changes sign. A positive-divisor argument cannot be continued through our zero.

In contrast, after moving the finite term left, the curvature part of the gravitational action in units of $1/(16\pi G_{\rm N})$ is $R+8\pi\ell_P^2\alpha_0R^2=R+(A+a_q)R^2/6$. Its derivative and minimum for $\kappa\ge-1$ are
$$
f_g=1+(A+a_q)R/3=1+(1+\kappa)(f-1),\qquad
\min f_g=1-\frac{803}{225}(1+\kappa).
$$
This follows by monotonicity in $f$; the minimum is at the neck (everywhere at $\kappa=-1$). This is the weight in (8), not $F$; it coincides with $f$ as a function only at $\kappa=0$. It first touches zero at $\kappa=-578/803$ and for larger allocations changes sign between neck and exterior. In particular the nonnegative split restores neither a positive gravitational divisor nor a controlled perturbative expansion.

Even a **nonnegative** conditional crossing sum forces $1+\kappa\ge M_\Sigma/B_\Sigma>.352>225/803$ by §6.2.1. Thus the action derivative must change sign in that case. Neither the matter zero nor the field zero is the first loss of a positive divisor.

At the neck $u'=-801/400$, $u''=(801/400)^2-1/4000$, $\mathcal R=-803/600$, $m_x=-801/400$, $\mathcal R_x=0$ and $h_x=\mathcal R_{xx}=-u'\mathcal R'/2=114956761/64000000$. In a slice-adapted orthonormal frame with unit normal $e_x=L^{-1}\partial_x$,
$$
|\alpha R|=803/75,\qquad |\beta R^x{}_x|=801r/50,\qquad
\max(A,\beta)\left|\frac{\nabla^2R(e_x,e_x)}{R}\right|
=\frac{344870283r}{32120000}>10.7r .
$$
The local variation length $|R/\nabla^2R(e_x,e_x)|^{1/2}$ is about $0.3052\sqrt A$. Thus the joint test requiring $|\alpha R|,|\beta\lambda_{\rm Ric}|\le9/11$ for every real mixed Ricci eigenvalue $\lambda_{\rm Ric}$ and $\max(A,\beta)|\nabla^2R(e_i,e_a)|\le0.1|R|$ throughout this frame fails **both** parts already here, hence also for the stricter $10^{-2}$ Hessian tolerance. Moreover on approach to the outgoing flat join, $\mathcal R\sim-3S/(zb^2)$, $S'/S=-2-b^{-2}$ and $V\to1$. Thus $|\mathcal R_x/\mathcal R|\sim b^{-2}$ and $|\mathcal R_{xx}/\mathcal R|\sim b^{-4}$ even before the zero. Absolute derivatives vanish at the join, but no finite global relative tolerance works.

In particular take the [joint test of R24 v8, §6.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L884-L897): both amplitudes at most $10^{-2}$ and, simultaneously, $\sqrt{B_*}|e_iR|, B_*|\nabla^2R(e_i,e_a)|\le10^{-2}|R|$ for all components in fixed normal and orthonormal slice frames, $B_*=\max(A,\beta)$. Use any regular frames in the constant-curvature regions; at zeros impose both inequalities without division. The first derivative vanishes at the turn but fails the test near exit. In fact the undivided first inequality at any finite tolerance would propagate a zero along every compact smooth path by Grönwall, excluding this nonconstant scalar with a flat end. This is not a bound on derivatives of traceless Ricci or a result for absolute components in transported frames.

**Two exact global amplitude tests.** On the baseline $u=S$, $\mathcal R$ increases from $-803/600$ to zero by the derivative test for $f$ above. Also $(d_SS)'=(2/b^3-d_S^2)S<0$ by the same bounds, so $m_x=-3d_SS/(2z)$ increases from $-801/400$ to zero. The slice entry lies between $-d_SS/(2z)\ge-801/1200$ and $2/z^2\le8/9$. Adding the step changes $(\mathcal R,m_x,m_\parallel)$ by
$$
e\left(12\theta+3z\theta',\quad 3\theta+\tfrac32z\theta',\quad 3\theta+\tfrac12z\theta'\right).
$$
These increments are nonnegative and at most $(48,21,9)/50000$ componentwise, since $\theta'\le4$ and is supported on $2\le z\le3$. The step is absent at the neck. The pure cap has entries $(12,3,3)\epsilon$ and the exterior has zero. Thus on the whole spacetime
$$
\max L^2|R|=803/600,\qquad
\max L^2|\lambda_{\rm Ric}|=801/400
$$
where the second maximum includes all mixed eigenvalues. These are attained bounds, not samples or component bounds for arbitrary boosted observers.

With scalars alone, $\alpha_0=0$ gives $\alpha=\beta>0$, outside the wedge. Instead choose $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, giving $L^2/\ell_P^2=n_0/(2880\pi r)$. Globally $|R|\ell_P^2<1$ is equivalent to $n_0>19272\pi r/5$; adding $|\lambda_{\rm Ric}|\ell_P^2<1$ for every eigenvalue requires and suffices to have $n_0>28836\pi r/5$ (at $r=31/9$, at least $62408$ scalars).

**Residual stress is a separate scale.** More generally let $\mathcal W=n_0+11n_D+62n_1>0$ in either vector prescription. This is an Euler weight, not a head count. Set $A=\beta/r$, $\alpha_0=(A+a_q)/(48\pi\ell_P^2)$ in the half-action convention of (7). Then $L^2/\ell_P^2=\mathcal W/(2880\pi r)$ and
$$
K_P:=\ell_P^2\max\{|R|,|\lambda_{\rm Ric}|\}
=\frac{28836\pi r}{5\mathcal W},\qquad
\ell_P^4(\rho_{D,\rm phys},p_{D,\rm phys})
=\frac{\ell_P^2}{8\pi L^2}(E,p)=\frac{360r}{\mathcal W}(E,p),
$$
where the maximum is over spacetime and the entire mixed spectrum. The stress entries are the slice-observer density and normal principal pressure; the two tangential pressures are minus the density. Use the isotropic stress where no normal is preferred. These scales do not bound arbitrary boosts.

On **each active branch** the identity $p'=-3N/z$ from §3 and strict $N>0$ make $p$ decrease with increasing $z$, independently of the direction of traversal. Its outer values are $-3\epsilon(1-8r\epsilon)$ on entry and zero on exit. The former has magnitude at most $3/50000$. At the common turn $u=1$, $\chi_1=-2403/800$ and
$$
z_0^4p=-3z_0^2+24(r-1)+6\chi_1^2=24r+\frac{7483227}{320000}.
$$
Thus $p>9$ there even at $r=1$. The pure regions have the respective outer values. This proves the exact global bound
$$
\ell_P^4\max |p_{D,\rm phys}|=
\frac{360r}{\mathcal W z_0^4}\left(24r+\frac{7483227}{320000}\right). \tag{16}
$$
The term linear in $r$ inside the parentheses cancels against the prescribed correction in $G=D+Q$; it is not an Einstein pressure.

**Density maximum for all $r\ge1$.** At fixed profile, write $E_{[1]}$ for the density at polynomial parameter one. By (5),
$$
E=E_{[1]}+(r-1)\frac{8u(u-2\chi_1)}{z^4}.
$$
Every cap allowed at $r$ is also allowed at one. We show separately that the slope and $E_{[1]}$ are strictly largest on the active neck slice. This does **not** require the density to decrease throughout the layer.

Below 2 the slope is $8S^2(1+2zd_S)/z^4$. Its logarithmic derivative is
$$
-2d_S-4/z+2(d_S+zd_S')/(1+2zd_S)<0
$$
since $d_S'=2/b^3<d_S^2$. The neck slope is $22424/2025>11$. On $[2,3]$ use $u\le0.4$, $|\chi_1|\le2$ from §5.3, giving a slope below one. For $3\le z<z_c$, $S(3)<1/20$ and $zd_SS$ decreases since $d_S^2-d_S'-d_S/z>0$ by the same two $b$ ranges used for $f$. Adding $ez^2$ to $S$ and $2ez^2$ to its scaled first jet gives $u<0.06$, $|\chi_1|<0.5$, again sufficient.

For the value at one, $3z^4E=\Pi-z\Pi'$ by §3. Define
$$
\begin{aligned}
A_E&=-4u+4\chi_1-2\chi_2-\chi_3,\qquad B_E=4\chi_2+6\chi_1-32u,\\
\Psi_E&=z^4E_{[1]}=z^2(u+\chi_1)+8(1-u)A_E+\chi_1B_E .
\end{aligned}
$$
With $\mathscr D=z\,d/dz$, $\mathscr D\chi_i=i\chi_i+\chi_{i+1}$. Thus $\mathscr DA_E=-5\chi_3-\chi_4$ and
$$
\mathscr D\Psi_E=z^2(2u+4\chi_1+\chi_2)
-8[(1-u)(5\chi_3+\chi_4)+\chi_1 A_E]
+(\chi_1+\chi_2)B_E+\chi_1(14\chi_2+4\chi_3-26\chi_1).
$$
At the turn $E_{[1]}=531170117/72000000>7$. The following rational interval bounds isolate it; each panel is **closed**, not a midpoint sample.

| Radius range | Equal panels | Expression enclosed | Strict upper bound |
|---|---:|---|---:|
| $[1.50,1.55]$ | 5 | $z^5E_{[1]}'=\mathscr D\Psi_E-4\Psi_E$ | $-419$ |
| $[1.55,2]$ | 45 | $\Psi_E/z^4$ | $4.45$ |
| $[2,3]$ | 50 | $\Psi_E/z^4$ | $1.86$ |
| $[3,8]$ | 50 | $\Psi_E/z^4$ | $0.72$ |

To reproduce, use exact rational interval operations (all four products; reciprocal by reversed endpoints for positive intervals). Use the displayed groupings, without canceling shared variables across terms.

1. On each panel use the range of the increasing $y=2w+1/b-1/20$. At either endpoint put $t_E=y/16$ and bound $\exp(t_E)$ between $T_{12}(t_E)$ and $T_{12}(t_E)+t_E^{13}/[13!(1-t_E/14)]$ by the geometric tail. Take inverse sixteenth powers, using the upper exponential bound at the right for the lower $S$ and conversely at the left. Round just this $S$ enclosure outward to multiples of $10^{-12}$.
2. Evaluate the §3 baseline jet with this $S$, multiplying derivative $i$ by $z^i$. Only the first row needs $\chi_4=z^4 S(d_S^4-12d_S^2/b^3+24d_S/b^4+12/b^6-24/b^5)$. Here $d_S=-l>0$: the cross term $4(\log S)'(\log S)'''=4(-d_S)(-6/b^4)$ has a **plus** sign in the positive decay rate, equivalently $-24l/b^4$ in the signed slope. For the third row add the product-rule jet in §5.3, step 2, with independent intervals $[0,1],[0,4],[-32,32],[-850,850]$ for $\theta$ through $\theta'''$ and $e\in[0,1/50000]$. In the fourth row add $[0,1/50000]z^2(1,2,2,0)$. In the first two rows add nothing.
3. Substitute into $A_E,B_E,\Psi_E$, then the indicated expression; take the greatest upper endpoint in each row. For an independent grouping one can instead differentiate $\Pi$ twice: $3z^5E'=(-4+5\mathscr D-\mathscr D^2)\Pi$.

From 8 to cutoff, $\exp(1/20-2w)<1/400000$ since $T_{31}(259/20)>420834$. Expand the §3 jet and use $b^{-i}\exp(-1/b)\le i!$ termwise. The four absolute baseline entries through order three are bounded by $(1,4z,48z^2,1832z^3)/400000$. Adding the quadratic jet and using $z\le43/2$ gives absolute bounds $(0.01,0.02,0.08,50)$. Hence $\Psi_E/z^4<0.102$ using $0\le1-u\le1$ and $z^4\ge8^4$. On the pure cap $E=3\epsilon(1-8r\epsilon)\le3/50000$ and the exterior has zero density, including the respective joins. In particular the earlier pure-cap visit to $z_0$ does not maximize. This proves the claim.

At the active turn $z_0^4E=8r(1-2\chi_1)-2395148947/128000000$. Thus exactly
$$
\ell_P^4\max\rho_{D,\rm phys}
=\frac{360r}{\mathcal W}\left(\frac{22424}{2025}r-\frac{2395148947}{648000000}\right). \tag{17}
$$

**Planck threshold with residual stresses only.** Both curvature maxima and every absolute residual principal stress are strictly below one in Planck units if and only if
$$
\mathcal W>360r\max\left\{8\pi\,\frac{801}{400},\quad
\frac{22424}{2025}r-\frac{2395148947}{648000000}\right\}. \tag{18}
$$
Indeed (16) exceeds (17) only below $r=5388439747/4103680000$ by subtraction. Up to that ratio the dimensionless peak pressure increases to less than 11, versus $8\pi(801/400)>50$. Thus no third entry is needed. Comparing maxima does not establish DEC, which compares stress and density **at the same event**.

Equating the two entries in (18) puts the crossover in $(4.87868697,4.87868700)$ using $3.14159265<\pi<3.14159266$. Equality of the entries is harmless, equality of $\mathcal W$ with the threshold is not. At $r=5$ the scalar-only cutoffs are between 90,590 and 90,591 for curvature and between 93,009 and 93,010 for the joint test. Counts 90,591 through 93,009 pass the former but not the latter. At $r=8.5$ the joint minimum is 276,714 scalars, with the opposed DEC outcomes of §5.3 still possible. At $31/9$ curvature controls, giving 62,408 scalars or 1,007 vectors.

Consequently the Planck curvature maxima vanish as $r\to\infty$ iff $\mathcal W/r\to\infty$, whereas both residual principal stress scales vanish iff $\mathcal W/r^2\to\infty$. For integers $j\to\infty$ take $r=j^2$, $n_0=j^3$ scalars alone, retune $\alpha_0$ as above and take any allowed cap. Then $K_P=28836\pi/(5j)\to0$ but (16) and (17) grow as $(5120/3)j$ and $(179392/45)j$, respectively, even though residual DEC holds for $j\ge3$. These are different theories, not an instability at fixed couplings or a species cutoff.

For comparison, **pure vectors only** in the $-18$ prescription of [2] at $\alpha_0=0$ give $a_q=\alpha=-n_1\ell_P^2/(20\pi)$, $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$. The stronger global test is $1602\pi/(5n_1)<1$, or $n_1\ge1007$. Here $\kappa=-1$, so $\mathcal T=G$ and $Q_q=Q$: both fail all four pointwise tests and have negative crossing integrals. The finite term vanishes and passes all four tests trivially. This is not the nonnegative prescription in the table and is not a vector state construction. With $+12$ and the same zero counterterm one has $\alpha>0$ instead.

**Same vector count and geometry, compensated prescription.** Switch instead from $-18$ to $+12$ and simultaneously set $\alpha_0=n_1/(576\pi^2)$. Then $a_q=n_1\ell_P^2/(30\pi)$ and (7) still gives $\alpha=-n_1\ell_P^2/(20\pi)$. Thus $r=31/9$, $L$, the metric and $D$ are unchanged, but $\kappa$ moves from $-1$ to $2/3$. The sum's branch moment changes from $-M$ to $5B/3-M>0$, while the field's changes from $-B-rC$ to $2B/3-rC<0$. The effective total stays at $-M$. The finite term changes from zero to $-5B/3$, and $\min f_g$ from one to $-668/135$. The new split follows the pointwise table in §5.3. This is a change in the assignment of a local term, not a dynamical change of state or a prescription-independent matter violation.

Only the scalar and mixed Ricci spectrum were tested for Planck curvature. Neither large field counts nor a cap radius $L/\sqrt\epsilon\ge\sqrt{50000}L$ soften the coefficient-scale failures. At fixed $r$ the neck curvature diverges as $A\to0$. We solve the exact fourth-order law, not the perturbatively expandable branch selected by Parker–Simon [9, pp. 9–11, discussion after (2.9) and example (2.10)–(2.13)]. Their nonlinear toy reduction still requires branch selection; we do not use their radiation correction. Simon [13, p. 3730, §§V–VI] distinguishes a truncation of a nonlocal theory from quantum corrections for which imposing perturbative constraints is a choice. Our solution does not justify treating the corrections as small. No controlled self-consistent semiclassical system with curvature well below the Planck scale is established. This is not a disproof of Graham–Olum's Condition 1 [3, pp. 2–3].

**Strict versus nonnegative ANEC.** Graham–Olum [3, p. 2, (1)] print $>0$; `MC` requires $\ge0$. A strictly negative effective crossing fails either inequality, but zero passes only the latter. For example $X=(s,s,c_\perp,0)$ with $c_\perp>\exp\zeta_2$ gives a complete achronal generator entirely in the flat exterior, $\sigma=c_\perp^2$. Every integral in §5.1 is zero there and null genericity fails. Thus even a positive shifted average on every crossing is not strict positivity on every generator. Their Condition 1 addresses self-consistent semiclassical systems; neither that premise nor the genericity hypothesis of their Lemma 1 [3, p. 3] follows from our local law.

### 5.5. Sharp principal bound across the six tensors

Fix the same metric and net coefficients as in §5.4. In units of $\ell_P^2/(360\pi)$ let the Euler and assigned box weights be $\mathcal W>0$ and $\mathcal B=n_0+6n_D-18n_1$ or $n_0+6n_D+12n_1$. Thus $q_F=\mathcal B/\mathcal W$, $\kappa=rq_F$, $t_r=1/r$ and
$$
 \alpha_0=\frac{\mathcal W/r+\mathcal B}{17280\pi^2}.
$$
We allow either sign of this finite coefficient and **no extra traceless stress**. The bound works on the full interval $-9/31\le q_F\le1$ containing both lists. It concerns absolute principal entries, not energy densities in arbitrary boosted frames.

Take the largest absolute physical density or principal pressure over spacetime and over $G,D,Q,Q_q,Q-Q_q,\mathcal T$, times $\ell_P^4$. With
$$
 a_H=\frac{1818068947}{648000000},\quad b_H=\frac{3214409}{540000},\qquad
 c_H=\frac{22424}{2025},\quad d_H=\frac{128}{27},
$$
this maximum is exactly
$$
 K_6=\frac{360r^2}{\mathcal W}
 \max\{c_H+q_F a_H,\ c_H-t_r a_H,\ d_H+t_r b_H\}. \tag{18a}
$$
The three entries are attained at the **active neck** by the magnitudes of the assigned field density, model density and model normal pressure respectively, after the common conversion factor. This is not a claim that each of the twelve functions peaks there.

**Reduction.** Form density and normal-pressure pairs $\mathsf G,\mathsf H,\mathsf C$ from $L^2G,(8/6)L^4H^{(1)},8L^4H^{(3)}$, negating the mixed slice entry for density. In the tensor order above the six pairs, multiplied by $L^2/r$ before conversion to physical units, are
$$
 t_r\mathsf G,\quad t_r(\mathsf G-\mathsf H)+\mathsf C,\quad
 t_r\mathsf H-\mathsf C,\quad -q_F\mathsf H-\mathsf C,\quad
 (q_F+t_r)\mathsf H,\quad t_r\mathsf G-(q_F+t_r)\mathsf H . \tag{18b}
$$
In particular the finite term here is on the **right**. Tangential pressures are minus density. The factor converting (18b) to Planck stresses is $360r^2/\mathcal W$ by §5.4. In (5) collect the Einstein, derivative and quadratic terms, using $A_E,B_E$ from §5.4:
$$
\begin{aligned}
 J_E&=8(1-u)A_E+\chi_1 B_E,\qquad K_E=8u(u-2\chi_1),\\
 P_E&=24(1-u)(\chi_2+\chi_1-4u)-24u^2+6\chi_1^2,\\
 \mathsf G&=(u+\chi_1,-3u)/z^2,\quad
 z^4\mathsf H=(K_E-J_E,-P_E),\quad z^4\mathsf C=(K_E,24u^2).
\end{aligned}
$$
For example $z^4 E_{[1]}=z^2(u+\chi_1)+J_E$, **not** $J_E$. At the neck $\mathsf G=(-1603/1800,-4/3)$, $\mathsf H=(a_H,-b_H)$ and $\mathsf C=(c_H,d_H)$. The pure cap has pairs $(3\epsilon,-3\epsilon), (0,0),(-24\epsilon^2,24\epsilon^2)$ respectively; the exterior gives zero.

**Global density bounds.** Here are strict upper bounds in absolute value on closed panels; divide every column by $z^4$. Use the three rational interval steps of §5.4 with the following panel counts and the displayed groupings above. For the step jet add $[0,1/50000]z^2$ times
$$
 (\theta,2\theta+z\theta',2\theta+4z\theta'+z^2\theta'',
 z(6\theta'+6z\theta''+z^2\theta'''))
$$
on $[2,3]$, then use $\theta=1$ and zero derivatives.

| Radius | Panels | $J_E$ | $K_E-J_E$ | $K_E$ | $P_E$ | $2K_E-J_E$ |
|---|---:|---:|---:|---:|---:|---:|
| $[1.50,1.55]$ | 25 | 8.38 | 3.75 | 11.09 | 6.06 | 14.16 |
| $[1.55,2]$ | 225 | 4.75 | 3.81 | 8.19 | 5.81 | 11.95 |
| $[2,3]$ | 100 | 1.83 | 1.67 | .62 | 3.59 | 1.57 |
| $[3,8]$ | 50 | .74 | .74 | .004 | .44 | .73 |

On the first row the respective lower bounds for $(J_E,K_E,2K_E-J_E)/z^4$ are $(4.51,8.16,11.50)$. With **no** division by $z^4$, the corresponding lower bounds after applying $4-\mathscr D$ to the numerators are $(482,440,299)$. For the last bound take twice the second interval minus the first **on each panel**. The formulas are
$$
\begin{aligned}
 \mathscr D J_E&=8[(u-1)(5\chi_3+\chi_4)-\chi_1 A_E]
 +(\chi_1+\chi_2)B_E+\chi_1(14\chi_2+4\chi_3-26\chi_1),\\
 \mathscr D K_E&=8[\chi_1(u-2\chi_1)+u(-\chi_1-2\chi_2)] .
\end{aligned}
$$
Use the positive-decay fourth derivative of §5.4. Thus these three positive quotients decrease there. Beyond 8 the jet box $(.01,.02,.08,50)$ of §5.4 and $0\le1-u\le1$ put all five absolute columns below $.11$. Including the pure regions, the absolute maxima of $\mathsf C_E-\mathsf H_E,\mathsf C_E,\mathsf C_E+\mathsf H_E$ are therefore $c_H-a_H,c_H,c_H+a_H$.

For the model density interpolate between the first two at weights $t_r,1-t_r$, and negate. For the assigned field density interpolate before negation between the first two if $q_F\le0$, and between the last two if $q_F\ge0$. The triangle inequalities are equalities at the neck. This proves the first two entries of (18a).

**Pressure and remaining entries.** At $t_r=0$ the limiting model pressure is bounded in magnitude by $24u^2/z^4\le d_H$. At one use $Q=G-D$ and (16): the bound is $4/3+(d_H+b_H-4/3)$. Affinity gives the third entry of (18a), again attained. By (16)–(17) the absolute residual maxima in (18b) are $d_H+t_r(b_H-4/3)$ for pressure and $c_H-t_r(a_H+1603/1800)$ for density, both smaller than the corresponding model bounds.

Both Einstein entries have magnitude below $1.34$: use $3u/z^2\le4/3$, $(zd_S-1)S/z^2<2.01/z$ below 2 and §5.4's $u,|\chi_1|$ bounds thereafter. The finite and sum entries are at most $1.34+6.06(1+\max(q_F,0))$ in magnitude, field pressure at most $d_H+6.06|q_F|$. Both expressions are strictly below $c_H+q_Fa_H$ at $-9/31,0,1$, hence throughout by piecewise affinity. This proves (18a). In particular pressure can win: for pure $-18$ vectors it wins at one, whereas model density wins at ten, with different tunings.

**Adding both curvature cuts.** Exactly $K_P<1$ and $K_6<1$ is equivalent to
$$
 \mathcal W> H_6(q_F,r):=
 \max\left\{\frac{28836\pi r}{5},\
 360r^2[c_H+a_H\max(q_F,-1/r)]\right\}. \tag{18c}
$$
Pressure could tie or beat model density only for $r\le(b_H+a_H)/(c_H-d_H)<1.383$. There $360(rd_H+b_H)<540(d_H+b_H)<28836\pi/5$, so it never adds a constraint. Equality of weight with the bound fails the strict test.

* For tuned scalars the stress term is $8993748947r^2/1800000$; its crossover with curvature lies between $3.62615$ and $3.62616$. At five the next integer above $124913.17\ldots$ is **124,914**, versus 93,010 for (18). The [uncapped R20 v12 comparison](https://github.com/benbromhead/alcubierre_metric/blob/b0b72d68050e9d8da2f1db1027a6c2d343bb0b61/research/papers/cauchy-chart-counterexamples.md#L607-L618) instead has $5760\pi r$ and $44800r^2/9$; neither coefficient transfers.
* In either prescription separately the least count $n_f=n_0+n_D+n_1$ at fixed $r$ is $1+\lfloor H_6(q_V,r)/62\rfloor$, where $q_V=-9/31$ or $6/31$, respectively. Indeed $q_F$ is an Euler-weighted mean of the ratios $1,6/11,q_V$; vectors simultaneously minimize it and maximize weight per field. The bound is nondecreasing in $q_F$. At nine the respective thresholds before integer rounding are in $(5061.53,5061.54)$ and $(5463.55,5463.56)$ **fields**. This optimization allows retuning across lists and counts each Dirac field once, not once per helicity.
* At nine take 5,200 vectors, $\mathcal W=322400$, with $A=\beta/9$ and the same allowed cap. Going from $-18$ to $+12$ and **increasing** $\alpha_0$ by $5200/(576\pi^2)$ leaves $G,Q,D$ and $K_P<.506$ fixed. But $K_6$ changes from $62763051053/64480000000<1$ (model density) to $1050095221569/999440000000>1$ (assigned field density). The initial finite coupling is negative. The sum goes from failing NEC to passing NEC only; the finite term goes from NEC only to failing all four tests. The residual obeys DEC throughout. This change in the size test is distinct from the integral example at $31/9$.

No count here tests an independently specified quantum stress, fluctuations or a physical cutoff. The coefficient-scale tests in §5.4 still fail for every list. The crossing sign imposes an additional, sometimes much more expensive, constraint (§6.2.2).

## 6. Comparisons and formal record

Grisa–Pujolàs [2, pp. 5, 7, (2.2)–(2.4), (2.11)–(2.12)] already use a maximally symmetric slicing and transverse pressure with precisely the normal conservation law of §3 (their proper coordinate is $Lx$ and their radius is $LZ$). Their (3.2)–(3.3) and following discussion on pp. 9–10 leave a traceless conserved contribution before horizon regularity removes it. Here a slice-symmetric traceless addition with normal pressure $p_{\rm add}$ has three equal mixed slice entries $-p_{\rm add}/3$. Conservation gives $\partial_x(Z^4p_{\rm add})=0$ throughout $\sigma>0$, including both turns of $Z$. The trace of its mixed square is $4p_{\rm add}^2/3$, singular at the filled cone unless the constant vanishes. This argument requires symmetry and regularity, not just the trace. In any case (1) prescribes the tensor. Their reflection-symmetric wall and special zero-box equation are not this asymmetric cap.

Bachelot [4, §I p. 2; §VII, (VII.2)–(VII.7)] gives the Lorentzian Hawking wormhole with de Sitter throat, conformal flatness, crossing light rays and a negative null contraction. Reversing the line-element sign and taking the neck radius to be $L$ gives $Z=\sqrt{1+x^2}$, hence $u=z^{-2}$, $\mathcal R=0$. With our Ricci convention (rather than importing his $\bar R\bar g/2-\overline{\mathrm{Ric}}$), $m_x-m_\parallel=-4/z^4$; the residual null factor $1-16r/z^4$ is positive far out. Residual NEC therefore fails there. His two asymptotically flat ends do not supply the filled chart. Mehdizadeh, Ziaie and Lobo [5, pp. 3–4, (1)–(10)] use a static Morris–Thorne ansatz and set the classical term to zero after (8). Their trace $\tilde\lambda C^2-\tilde\alpha E_4$ has Euler coefficient $8\pi G_{\rm N}\tilde\alpha=\beta/2$ in our units, not our $\alpha$; it does not prescribe our box term or full residual test. No equivalent result was identified in these comparisons; this is not a priority claim.

**Scope within the series.** [R11 v7, §§7.2–7.3](https://github.com/benbromhead/alcubierre_metric/blob/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers/small-curvature.md#L476-L595) already covers this wedge with analytical residual WEC and DEC on a restricted lens ([formal NEC only](https://github.com/benbromhead/alcubierre_metric/blob/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers/small-curvature.md#L1084-L1097)). Its original complete lines fill a sheet; a different cut gives one complete direction per event, not all null data. [R20 v11 §2](https://github.com/benbromhead/alcubierre_metric/blob/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md#L103-L167) retains v10's Cauchy throat and separates its planar crossings from the full-slice extension with the orientation-cover convention of §4. Its [reciprocal comparison](https://github.com/benbromhead/alcubierre_metric/blob/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md#L856-L863) uses R22 v7 and v8, including the two active visits and the dependence of residual DEC on the cap at $r=8.5$. R22 adds the single-chart all-null-data result.

This is a technical companion to [Track B, R24 v8 §5.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L664-L749). Its (25) uses our (9) with $q_{\rm sh}=\kappa$, not the action coefficient called $\kappa$ there. Its [§7.1](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L979-L983) already distinguishes the compensated switch, the pointwise comparison and the two-Dirac average separation. Below we derive the last two comparisons directly, then vary just the filled cap parameter at fixed coefficients. These are analytical results, not additions to either formal statement. No simultaneous small-and-slow counterexample, Friedmann classification, warp application or proof-method result follows.

### 6.1. Two crossings with the same field list

The following signs use no independent traceless load on **either** metric. In particular the throat has no filled cone forcing the integration constant to vanish; setting it to zero there is part of the law being compared. Keep $A,\beta,a_q,\alpha_0$ fixed **between** the geometries. The signed ratio denoted by $q$ in the [average comparison](../../logs/20261231T050002Z.md#separating-two-average-thresholds) is our $\kappa=a_q/A$, not $\kappa/r=a_q/\beta$.

There is a further restriction if one insists on residual DEC on the **uncapped throat**. A nonzero separately conserved slice-symmetric traceless addition would have pressure proportional to $Z_T^{-4}$ and density one third of it. At fixed total and finite term the residual would have to subtract it. The original throat residual from (5) decays exponentially in $Z_T$ times powers. Thus at either far end the new residual would have negative density or positive density with pressure asymptotic to three times that density, both excluding DEC. This is not a uniqueness theorem for general states.

**Throat reduction.** Use $g/L^2=dx^2+Z_T^2g_{\mathrm{dS}_3}$ with full slices, $w_T=\log\cosh x$, $Z_T=3/2+w_T$, $S_T=\exp(-2w_T)$. The physical normal coordinate in [R20 v10 (2)–(5)](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L103-L143) is $Lx$. In the conformal product with normal coordinate $\int_0^x dx/Z_T$, set the global slice time equal to that coordinate and hold the angles fixed. This is a null geodesic and strict domination of normal speed by time speed on timelike curves excludes shortcuts even with the full sphere. Use $d\lambda_T=L Z_T\,dx$, an affine normalization complete at both ends. The full metric also has Cauchy slice time (bounded time bounds normal displacement in the product and the sphere is compact). For arbitrary affine motion the slice projection is a complete de Sitter geodesic in the parameter with derivative $Z_T^{-2}$; its constant squared speed divided by $Z_T^2$ plus the squared normal speed is constant in $g/L^2$. The positive radius floor therefore bounds both parameter change and normal speed on finite intervals, giving continuation and hence §4's inextendibility conclusion. This argument does not apply to the planar patch.

With $y_T=\tanh x$ on the positive half, $S_T=1-y_T^2$, $dy_T=S_Tdx$. In §3 use $u=S_T$ as a function of $z=Z_T$, hence $Y=(Z_T+1)S_T$. The normal component of the null tangent in a physical orthonormal frame is $1/Z_T$. Define
$$
d\mu_T=\frac{Z_T+1}{4Z_T^3}\,dy_T,\qquad
(M_T,B_T,C_T)=\int_0^1
\left(1,\frac{16(Z_T-1)S_T}{Z_T^2},\frac{16S_T}{Z_T^2}\right)d\mu_T .
\tag{19}
$$
The second weight is $-AR/3$ and the third follows from $H^{(3)}_{kk}=-2S_T G_{kk}/(LZ_T)^2$. The affine derivative of $R$ vanishes at the neck by reflection and tends to zero at infinity by exponential decay. Thus (8)–(10) hold with these moments and **factor $8/L$ per half**, since $G_{kk}\,d\lambda_T=-(8/L)d\mu_T$ on this half. Reflect once for the full integral. These moments are finite; the discarded Hessian is absolutely integrable by the same decay. On the cap use **$2|a_*|/L$ per active branch**, no extra factor for the ascending pure cap. In either geometry a positive rescaling of the affine speed scales all integrals by the same factor. Fixed-normal nulls of the full throat, like constant-$\sigma$ cap lines, give zero.

| Contribution before the indicated factor | Effective total $G$ | Field $Q_q$ | Conditional sum $\mathcal T$ |
|---|---:|---:|---:|
| Cap, each active arm | $-M$ | $\kappa B-rC$ | $(1+\kappa)B-M$ |
| Throat, each half | $-M_T$ | $\kappa B_T-rC_T$ | $(1+\kappa)B_T-M_T$ |

**Two Dirac fields and one vector.** Use [2, (3.6)–(3.8)] or [11, (2.6)–(2.8)] with the $-18$ vector subtraction: box and Euler weights $(12-18,22+62)=(-6,84)$. Thus in units $\ell_P^2/(360\pi)$ choose
$$
(a_q,\beta,A)=(-6,84,6000/647),\qquad
\alpha_0=\frac{6000/647-6}{17280\pi^2},\qquad
\kappa=-0.647,\quad r=9.058 .
$$
Only the first three coefficients are in those length-squared units. By the outward bounds of §6.2,
$$
0.353 B-M>0.001090\quad\text{on each active arm},\qquad
0.353 B_T-M_T<-0.000111\quad\text{on each half}.
\tag{20}
$$
The signs survive summation for every allowed cap. The field and effective total are **negative on both crossings**, not just on the throat. In the notation of §5.1 the residual averages positively; the prescribed correction and the finite gravitational term on the right average negatively. The cap's positive sum is not local NEC: its scaled neck null test is below $-5.63$ by (11) and the calculation following it; the throat's is $19+64\kappa=-22.408$ in the normalization below.

For this list **on both spacetimes**, $D$ passes NEC, WEC and DEC but fails SEC. Each of $G,Q,Q_q,Q-Q_q,\mathcal T$ fails all four tests by a negative neck null contraction. All four remain unknown for an independently specified quantum system. The two minima of $f_g$ are $1-803(0.353)/225$ and $1-32(0.353)/9$, both negative: on the throat the second weight in (19) decreases with radius from $32/9$. Thus loss of a positive divisor is neither of the two integral thresholds. On the throat the neck has $A|R|=32/3$, $\beta|R^x{}_x|=16r$ and relative normal Hessian times $B_*$ equal to $32r/3$, directly by differentiating (19)'s curvature. On the cap $1953<K_P<1954$ and $3750<\ell_P^4\max\rho_{D,\rm phys}<3751$ by (17). Copying the list and scaling $\alpha_0,A,\beta$ by the same multiplicity lowers each Planck test inversely, not the coefficient-scale amplitudes or rates.

**Local and residual checks on the throat.** Substitute $(u,\chi_1,\chi_2,\chi_3)=S_T(1,-2Z_T,4Z_T^2,-8Z_T^3)$ in (5), (13), (14). Multiply physical mixed entries by $4L^2Z_T^4/S_T$ (32 times the normalization of [R20 v10 (19)](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L680-L703)). For $G$ and $\mathcal T_0$ respectively the normal-minus-slice differences are $-g_T,n_T$ with
$$
\begin{aligned}
g_T&=8(Z_T+1)Z_T^2,\\
n_T&=-77+1586w_T+1236w_T^2+248w_T^3\\
&\quad+S_T(96-1824w_T-1664w_T^2-384w_T^3).
\end{aligned}
$$
The sum test is $(1+\kappa)n_T+\kappa g_T$; at the neck the $G,Q_q,Q-Q_q$ tests are $-45,64\kappa-320r,-64(1+\kappa)$. Subtract the positive residual null test from the Einstein test for $Q$.

Here is a self-contained sufficient DEC test for all ratios used in the signed lists, not a transfer of the sharp throat threshold. The scaled residual pressure is
$$
165+924w_T+372w_T^2+S_T(96r-72-672w_T-288w_T^2)>0
$$
for $r\ge1$ by $S_T\le1$. The scaled density minus pressure, multiplied by $\exp(2w_T)$, is
$$
\begin{aligned}
&\exp(2w_T)P_T+H_T+128(r-1)(1+w_T),\\
&P_T=-407-262w_T+492w_T^2+248w_T^3,\quad
H_T=368-352w_T-1088w_T^2-384w_T^3 .
\end{aligned}
$$
At $r=9$ its coefficients through degree six in ascending order are
$(985,-404,-1934,-656/3,2578/3,4344/5,24868/45)$.
All higher ones are positive: multiply coefficient $i$ by $i!/2^i$ to get $-407-131i+123i(i-1)+31i(i-1)(i-2)$. For the degree-six truncation the §3 Bernstein coefficients exceed $361,78,75$ respectively on $[0,1/2],[1/2,3/4],[3/4,1]$; in powers of $w_T-1$ all coefficients are positive. Thus the gap is positive for $r\ge9$ everywhere. This proves DEC, WEC and NEC and excludes SEC. On the cap apply §5.3, which needs only $r\ge8.6$ for uniform DEC.

**Different list, pointwise separation only.** For 35 scalars and two $-18$ vectors take $(a_q,\beta,A)=(-1,159,795/76)$ in the same units, $\alpha_0=(795/76-1)/(17280\pi^2)$, $r=76/5$ and $\kappa=-76/795$. On the cap (15) gives NEC for $\mathcal T$ since $(1+\kappa)0.106+\kappa=107/397500>0$. On the throat at $w_T=13/200$ (one radius on two leaves), use $T_9(-2w_T)\le S_T\le T_{10}(-2w_T)$: the sum test lies in $(-0.007225,-0.007224)$. The remaining pointwise entries are as for the three-field list, including failure of WEC, DEC and SEC for the cap sum. Yet the crossing signs $(G,Q_q,\mathcal T)$ are $(-,-,+)$ on **both** by §6.2. This is distinct both from (20) and from changing the subtraction at fixed geometry in §5.4.

### 6.2. Outward crossing bounds

All finite decimals in these enclosures are rationals. First take the cap baseline $e=0$ and put $t_m=\sqrt w$, $a_m=2+1/(20b)$, $y=a_mt_m^2$ and $f_m=(1-S)/y$ continued by one at zero. Then $v=t_m\sqrt{a_m f_m}$. In $dt_m$ the three integrands on $[0,4]$ are
$$
m_m=\frac{(2+zd_S)S}{z^3\sqrt{a_m f_m}},\qquad
m_m\frac{8(zd_S-2)S}{z^2},\qquad
m_m\frac{16S}{z^2}.
\tag{21}
$$
They decrease: $S/\sqrt{f_m}$ decreases since $f_m/S^2=\int_0^1\exp((2-\upsilon)y)\,d\upsilon$ increases, while $a_m$ increases. The logarithmic derivative of $zd_S$ with respect to $\log z$ is at most $1+17.5/64$ since $b\ge4$. For $(zd_S)^2-4$ it is at most $2(9/5)(1+17.5/64)<5$, since $zd_S\ge3$. These bounds are below the corresponding denominator powers. For the throat integrate (19) in $y_T\in[0,1]$ with $Z_T=3/2-\tfrac12\log(1-y_T^2)$, assigning all three integrands zero at 1. They also decrease: for the middle one use $2Z_T/(Z_T^2-1)<5/Z_T$.

Use $65536$ equal panels on **each** interval. The following open intervals enclose the integrals by lower right and upper left sums, **before** cap tail and step. They are not sums rounded to nearest.

| Domain | Mass | Box moment | Euler moment |
|---|---|---|---|
| Baseline through $t_m=4$ | $(.54387917,.54394313)$ | $(1.54449080,1.54471903)$ | $(2.64274451,2.64319925)$ |
| Whole throat half | $(.13600413,.13600697)$ | $(.38495533,.38496539)$ | $(.66088205,.66090215)$ |

**Integer replication.** Use multiples of $10^{-36}$, rounding down for lower and up for upper bounds, with exact integer products before division. All grid nodes and their squares are exact in this unit. Use the following operations; the interval choices may be widened by one unit at exact divisions.

1. In (21) enclose $a_m,d_S$ by flooring and adding one unit for the upper endpoint. Multiply $a_m$ by $w$ for $y$. For $S$, enclose $\exp(y/64)$ by $T_{18}(y/64)+[0,3/19!]$ (argument below one). Evaluate the polynomial by starting at 1 and iterating $1+y\,(\text{previous})/(64i)$ for $i=18,\ldots,1$. Take reciprocal and square six times, rounding out at each step. At zero use $S=f_m=1$ exactly. Else divide $1-S$ by $y$ with opposite endpoints. Use integer square roots on the products of the scaled $a_m,f_m$ endpoints (add one to the upper root). Round $zd_S$ out, then evaluate each displayed quotient with one final division per endpoint, using the enclosed mass integrand in the other two.
2. At $y_T=1$ return three zeros **before** any doubling. At all other throat nodes write $S_T=2^{-j_{\rm dy}}h_m$, $1\le h_m<2$ by repeated doubling. For $h_m$ and 2 evaluate $\log h_m$ with $\eta_m=(h_m-1)/(h_m+1)$:
$$
2\sum_{i=0}^{21}\frac{\eta_m^{2i+1}}{2i+1}+[0,3/3^{45}] .
$$
The remainder bound follows geometrically since $\eta_m\le1/3$. Start the odd powers with the enclosed argument; multiply each by its square (the square of the original argument) with one outward rounding per new power, and round the divisions out. Form $Z_T=(3+j_{\rm dy}\log 2-\log h_m)/2$. Evaluate $(Z_T+1)/(4Z_T^3),4(Z_T^2-1)S_T/Z_T^5,4(Z_T+1)S_T/Z_T^5$ with the upper radius for lower bounds and conversely, using exact rational expressions before rounding.
3. For each column sum lower endpoints at indices $1,\ldots,65536$ and upper at $0,\ldots,65535$. Multiply the integer totals by the mesh and the grid unit and compare to the table by cross multiplication. No decimal logarithm, fitted profile or floating-point error estimate is required.

**Uniform restoration of the incoming arm.** In the baseline tail $16\le w<20$ use §5.1's $d_SS\le(11/4)\exp(-2w)$, $v>3/4$ and $Y_0=S(1+zd_S/2)\le(1+11z/8)\exp(-2w)$. The omitted mass is below $(1+11(17.5)/8)\exp(-32)/(2(17.5)^3(3/4))$; even multiplying by $4.06$ costs less than $10^{-11}$. Indeed on the entire range $z\ge2$ the baseline multipliers are bounded by $11/\exp(1)<4.06$ and $4/\exp(1)<1.48$.

For any allowed $e$, on $z\ge2$ we have $0\le Y\le Y_0$ and $v>3/4$. There the mass is below $(1/8+11/32)(4/3)(.184)<.116$ since $\int_2^{z_c}\exp(-2w)\,dz<.184$. At fixed radius differentiate $Y/(z^3v)$ with respect to $e$. Its integrated absolute derivative is at most
$$
\int_2^{z_c}\left(\frac{\theta'}{2v}+\frac{Y_0}{2zv^3}\right)dz
\le \frac23+\frac{(1/2+11/8)(.184)}{2(3/4)^3}<1.1 .
$$
The two multipliers $-AR/3$ and $16u/z^2$ change by at most $128e,16e$ by §5.1, including the switch. Multiply the mass change by the **old** multiplier bound and the multiplier change by the **new** mass bound. Thus changes in the three columns are bounded by $(1.1,21,6)e$; nothing changes below 2. With the tail this gives, on **each** active branch,
$$
.543856<M<.543966,\qquad 1.544070<B<1.545140,\qquad 2.642624<C<2.643320 .
\tag{22}
$$

**Two thresholds, not two NEC tests.** Divide with opposite endpoints. The zeros below are for the whole crossing: each is a weighted mean of the individual zeros with positive box-moment weights. Both signs go from negative to positive through equality as the indicated variable increases at fixed net law.

| Geometry | Conditional sum zero in $\kappa$ | Assigned field zero in $\kappa/r$ |
|---|---|---|
| Cap | $(-.64803,-.64770)$ | $(1.71028,1.71192)$ |
| Throat | $(-.64672,-.64669)$ | $(1.71673,1.71683)$ |

In particular (20) uses $0.353(1.544070)-.543966$ and $0.353(.38496539)-.13600413$ as strict lower and upper comparisons. The two field zeros instead separate the signs at $\kappa/r=1.714$: positive on the cap and negative on the throat. **This latter allocation is only algebraic**, outside both lists since $|a_q|\le\beta$ term by term. Even there both fields fail all four pointwise conditions by the neck tests. Both sums average positively and pass NEC only: on the throat $\exp(2w_T)n_T$ begins with $19-392w_T+2590w_T^2$ (negative discriminant) and all higher coefficients are positive by expansion. The scaled sum density at the neck is $-74-56\kappa$ and its density exceeds normal pressure in the tail by the positive leading cubic against a quadratic, excluding SEC. The $G,Q,Q-Q_q$ tests remain negative at the neck. For the same $r=9.058$ the residual ledger is unchanged.

**Two discrete minima.** Within nonnegative integer lists in the $-18$ convention, allowing retuning but requiring both residuals to obey DEC, the direction of strict sum separation in (20) forces $0<-\kappa<.64803$ and $r>8.43$ by the cap exclusion. With at most two fields the smallest possible magnitude of a negative box/Euler ratio is $12/73$ (one vector and one Dirac), already too large after multiplication by $r$. Thus the example uses the fewest fields counting multiplicities. Below Euler weight 75 one needs one vector and at most twelve more Euler units; these can cancel at most twelve of its eighteen box units. Even $8.43(6/74)>.64803$. Weight 75 is attained instead by thirteen scalars and one vector, weights $(-5,75)$, $A=5000/647$ in the usual units, $\alpha_0=(5000/647-5)/(17280\pi^2)$ and $r=9.705$ at the same $\kappa$. This gives the same signs, not the same net coefficients as the three-field list. Neither minimum optimizes a Planck-scale or state criterion.

#### 6.2.1. Two filled caps with one residual potential

Now keep the coefficients fixed **between two caps** rather than between a cap and the full-slice throat. The allocation in (20) cannot change the sign between caps. We resolve a much smaller change in the zero of (9) by bounding its derivative, not by differencing rounded moments.

**First variation.** Vary only the incoming $e=\epsilon$, holding the radius integration interval fixed; $e=0$ is a moment limit, not a filled chart. Write $\Theta=\theta(z-2)$, $a_s=u/z^2=S/z^2+e\Theta$ and $P_s=-a_s'=2Y/z^3$. Then $d\mu=P_s\,dz/(2v)$, $-AR/3=-8(4a_s- zP_s)$ and the Euler weight in (10) is $16a_s$. Their combination gives $B+2C=4\int zP_s^2\,dz/v$. Nothing changes below 2, and $v>3/4$ thereafter, so differentiation under the integral is valid throughout $0\le e\le1/50000$. Use dots **here** for $e$ derivatives. With all five integrals over $[2,z_c]$ and $d\Theta=\theta'(z-2)\,dz$,
$$
\begin{aligned}
\dot M&=-I_1+I_2,&
I_1&=\int\frac{d\Theta}{2v},&
I_2&=\int\frac{z^2P_s\Theta}{4v^3}\,dz,\\
\dot C&=-8e/v_c+I_3,&
I_3&=\int\frac{8za_s^2\Theta}{v^3}\,dz,\\
\dot B+2\dot C&=-I_4+I_5,&
I_4&=\int\frac{8zP_s}{v}\,d\Theta,&
I_5&=\int\frac{2z^3P_s^2\Theta}{v^3}\,dz .
\end{aligned}\tag{23}
$$
Indeed $\partial_e(v^{-1})=z^2\Theta/(2v^3)$. In $\dot C$ integrate $-8(a_s\Theta)'/v$ by parts; $(1/v)'=(za_s-z^2P_s/2)/v^3$ cancels the term containing $P_s$. The boundary uses $a_s(z_c)=e$ and **must not** be dropped.

There is also a sign check without quadrature. On $[2.6,2.9]$ one has $S>.060$ and $\Theta>.69$ (use $y<2.804$ and logit at least $5/6$). Thus $\dot C/8>.3(.69)(.060)^2/2.9^3-.00002/.99>0$. On $[2,z_c]$, $u<.378$ and $\int za_s\,dz<\exp(-1)/4+z_c^2/100000<.097$. The boundary derivative is at most $-8$, so $\ddot C\le-8+8(.097)[2(4/3)^3+\tfrac32(.378)(4/3)^5]<-2.46$. This strict concavity concerns the Euler moment alone.

**Directed variation bounds.** The following open enclosures include the full parameter interval and the last half-unit before cutoff. The third column is the resulting derivative, including the boundary in (23).

| Integrals | Bounds in order | Derivative bound |
|---|---|---|
| $I_1,I_2$ | $(.54054264,.54056573),\ (.05473326,.05485393)$ | $-.48584<\dot M<-.48568$ |
| $I_3$ | $(.00319380,.00320330)$ | $.00303<\dot C<.00321$ |
| $I_4,I_5$ | $(1.44400163,1.44592591),\ (.04034060,.04049408)$ | $-1.41200<\dot B<-1.40957$ |

For replication use closed interval arithmetic, outward to multiples of $10^{-18}$ after each operation, with integer square roots rounded down and the upper root increased by one unit. All quantities multiplied or divided below are nonnegative, denominators positive. Sum each column by addition, without rounding to the printed endpoints until the end.

1. On $[2,3],[3,7],[7,16]$ use cell widths $1/32768,1/4096,1/256$ respectively. Use one last cell $[16,43/2]$. Take $z$ over the whole cell and $e\in[0,1/50000]$ independently. For the first three blocks enclose $S$ by endpoint monotonicity and form $d_SS=S(2+1/b^2)$ by intervals. On the last cell use $S\in[0,2\cdot10^{-12}]$, $d_SS\in[0,6\cdot10^{-12}]$ by §5.1's exponential envelope. **Keep** $e$ there.
2. Enclose $\Theta$ by the two endpoint values, using zero and one at and beyond the switch ends. Inside, for $h_s=z-2$ compute $X_s=1/h_s-1/(1-h_s)$ at the exact node. Form $1/(1+\exp(-|X_s|))$; complement this if $X_s>0$. For either exponential $\exp(-x_s)$ (step or profile) use $[0,10^{-18}]$ if $x_s\ge48$. Otherwise apply the recurrence in step 1 of the baseline calculation with order 20 and exact rational argument $x_s/64$, rounding each recurrence result out. Add $[0,10^{-18}]$ before inversion and six squarings: $(3/4)^{21}/(21!(1-3/88))<10^{-18}$ bounds the omitted tail.
3. Form $a_s=S/z^2+e\Theta$, $v=\sqrt{1-S-ez^2\Theta}$. Enclose $P_s$ by $(d_SS+2S/z)/z^2$ minus $[0,4/50000]$ on $[2,3]$, with no subtraction elsewhere, intersecting with $[0,\infty)$ by §3 and §5.3. In $I_1,I_4$ multiply the interval weight by the **endpoint difference** of $\Theta$ (right minus left, lower bound truncated at zero), not a pointwise derivative sample. For the other columns use the cell width. In (23) use $v^3=(vv)v$, $z^3=z(z^2)$ and the full boundary range $8e/\sqrt{1-ez_c^2}$.

For instance the first two columns of integrals give $\dot M\in(-.48583247,-.48568871)$; for $\dot B$ use $-I_4+I_5-2\dot C$ with the boundary retained before final rounding. Combining the derivatives with the baseline sums and $10^{-11}$ tail above sharpens (22) on **either** arm to
$$
 .5438694<M<.5439432,\quad 1.5444624<B<1.5447191,\quad
 2.6427445<C<2.6431994 .
$$

**A fixed allocation.** Use subscript $\Sigma$ for the sum of the two arms. Let $q_c=M_\Sigma/B_\Sigma-1$ and $h_c=C_\Sigma/B_\Sigma$; only entry varies. Opposite endpoints give
$$
 -.647918<q_c<-.647810,\quad 1.71082<h_c<1.71141,\quad
 3.08892<B_\Sigma<3.08944 .
$$
In particular $.353B-M>.001252$ at (20). But at fixed geometry the zero for the conditional sum is $q_c$, not $-.647$. Differentiating both zeros gives
$$
 .00337<\dot q_c=\frac{\dot M-(1+q_c)\dot B}{B_\Sigma}<.00377,\qquad
 .7815<\dot h_c=\frac{\dot C-h_c\dot B}{B_\Sigma}<.7834 .
$$
For the delicate first lower bound even $-.48584+.35208(1.40957)>.00337(3.08944)$. Both zeros increase; only the first is accessible to the signed lists.

Set $\epsilon_-=10^{-5}$, $\epsilon_+=2\cdot10^{-5}$. With **two Dirac species and one vector**, using the $-18$ subtraction and no independent traceless stress, choose once
$$
 \kappa_m=\frac{q_c(\epsilon_-)+q_c(\epsilon_+)}2,\qquad
 (a_q,\beta,A)=(-6,84,-6/\kappa_m),\qquad
 \alpha_0=\frac{-6/\kappa_m-6}{17280\pi^2}. \tag{24}
$$
The triple is in $\ell_P^2/(360\pi)$ units. This uses the exact moments, **not** a rounded prescription. They require neither $r$ nor $L$ to define. Now $\kappa=\kappa_m$ and $9.06934<r=-14\kappa_m<9.070852$, so the entire interval is admissible. In units of $2|a_*|/L$ the conditional crossing integral is $B_\Sigma(\kappa_m-q_c)$. It is positive at $\epsilon_-$, negative at $\epsilon_+$ and vanishes exactly once between them. Both endpoint magnitudes exceed $3.08892(.00337)10^{-5}/2>5.20\cdot10^{-8}$. The derivative bound, **not** subtraction of the two moment boxes, proves this separation.

At every cap in this interval $G,Q,Q_q,Q-Q_q$ average negatively and $D$ positively on crossings. All six contractions vanish on constant-invariant lines. The three-field pointwise ledger of §6.1 persists by the neck tests and $r>8.6$: only $D$ passes NEC, WEC and DEC; all fail SEC. An independently specified quantum stress remains unknown on all four tests. Here $\min f_g=1-803(1+\kappa_m)/225<0$, $1956<K_P<1957$ and $3759<\ell_P^4\max\rho_{D,\rm phys}<3762$ by §5.4 with $\mathcal W=84$. The same neck amplitudes and $>10.7r$ relative Hessian obstruction still apply.

Only the incoming profile and its cap parameter need change in (3); these are different metrics and different residuals, not two cuts of a single solution. **The two endpoint residuals** can use one nonnegative potential and one exterior equilibrium by §5.3.1. One fixed potential cannot supply the entire interpolation; the unique zero between them is a statement about the prescribed tensors, not a continuous solution branch of that common scalar theory. No spinor or vector state or controlled semiclassical regime follows.

For (24) the assigned field sets (18a): $q_F=-1/14>-1/r$ and the pressure candidate is smaller. Substituting the two ratio endpoints gives $3832.93<K_6<3834.21$. This is a bound on the largest magnitude, not on each density from below. The next example shows how to retain the switch while passing the Planck cuts.

#### 6.2.2. Least lists at ratio nine

Fix $r=9$ and require (18c), with free finite tuning when **choosing** the list, then fixed coefficients, subtraction and no other load when **varying** the cap. In the $-18$ convention, the least count for a nonnegative conditional crossing integral is **11,309**, whether required on some or on every allowed cap. The unique least list admitting **both strict signs** at different allowed caps is
$$
 (n_0,n_D,n_1)=(44,7541,3787),\qquad n_f=11372. \tag{25}
$$
The same minimum holds if the two caps must be precisely $\epsilon_-,\epsilon_+$ of (24). In the $+12$ convention every allowed list has $\kappa>0$, so the nonnegative minimum stays at 5,464 and no switch is possible. Counted fields are the assigned list only, not the optional classical scalar.

**Resolving the zero.** At zero incoming parameter the two arms coincide. Write $q_{c0}=M(0)/B(0)-1$ using the baseline moments, not a metric at $\epsilon=0$. The following tighter enclosure is needed because (22) admits spurious integer lists:
$$
 -.6478638990<q_{c0}<-.6478638987,\qquad
 -.6478638991<q_c(\epsilon)<-.6478638232. \tag{26}
$$
The second interval follows from the first by $.00337<\dot q_c<.00377$ on $[0,1/50000]$ in §6.2.1. Only **one** arm varies in this derivative.

Here is a rational replication of the first bound. Integrate the first two columns of (21) on $[0,4]$ with 8,192 equal panels of half-width $h_B=1/4096$. At offsets $(-1,-1/2,0,1/2,1)h_B$ from each center, use positive weights $(7,32,12,32,7)h_B/45$. The rule integrates powers through degree five exactly by symmetry and the moments of orders $0,2,4$. Before truncation error and the omitted tail the two sums lie in
$$
 (.54391115282562,.54391115282563),\qquad
 (1.54460491561628,1.54460491561629).
$$
To reproduce these rational inequalities:

1. Use the grid $t_m=i/8192$, $0\le i\le32768$. Use integers in units $10^{-36}$ as in §6.2. At these nodes $w,z,b$ are exact. Enclose $a_m$, $y=a_m w$ and $zd_S=z(2+b^{-2})$ by rounding out after division and multiplication.
2. For $S$ use §6.2's backward recurrence at $y/64$ through degree **24**, rounding each recurrence out and adding $[0,3/25!]$ before taking the reciprocal and squaring six times. This bounds the exponential tail since $0\le y/64<1$. At zero put $S=f_m=1$; elsewhere divide $1-S$ by $y$ using opposite endpoints. Take integer square roots of the products of the scaled $a_m,f_m$ endpoints, flooring below and adding one unit above. In particular at zero the denominator still contains $\sqrt{a_m}$.
3. Form the first quotient in (21) with one final outward division per endpoint, then the second using the first interval and again one final division. Use exact products, opposite denominator endpoints and integer sums. Equivalently multiply by $2/(45\cdot8192)$ after summing with coefficients $7$ at the ends, $32$ at odd nodes, $12$ at even nonmultiples of four and $14$ at remaining nodes.

For a uniform error proof, on the complex disk of radius $1/20$ about each panel center the change in $w=t_m^2$ is at most $.4025$. Thus $|z|>1.09$, $|b|>3.59$, $|d_S|<2.08$ and $|\Delta y|<.85$ by $dy/dw=d_S$. The real part of $a_m$ exceeds 2, and
$$
 \Re f_m=\Re\int_0^1\exp(-s y)\,ds\ \ge .65\min(1,\exp(-\Re y))
$$
since $|\Im y|<.85$ and $\cos(.85)>.65$. Both factors admit analytic square roots agreeing with the positive ones on the real interval. Hence $|S/\sqrt{f_m}|<\exp(.85)/\sqrt{.65}<3$ and
$$
 |m_m|<3(2/1.09^3+2.08/1.09^2)/\sqrt2<8,\qquad
 \left|8m_m(zd_S-2)S/z^2\right|<64(2.08/1.09+2/1.09^2)2.35<600 .
$$
Cauchy's coefficient bound gives a geometric Taylor remainder from degree six on. The integral and the positive rule each have total mass 4, so the combined error per column is below $4800(20h_B)^6/(1-20h_B)<6.54\cdot10^{-11}$. Add the $10^{-11}$ tail from §6.2. In particular
$$
 .54391115274<M(0)<.54391115291,\qquad
 1.54460491553<B(0)<1.54460491570 .
$$
Dividing with opposite endpoints proves (26). No sign decision below uses a rounded quadrature value.

**One sign.** For the lower vector prescription write
$$
 \mathcal W=11n_f-10n_0+51n_1,\qquad
 \mathcal B=6n_f-5n_0-24n_1,\qquad
 \kappa=9\mathcal B/\mathcal W .
$$
A nonnegative sum needs $\kappa\ge q_c$, hence $\mathcal B/\mathcal W>-u_B$ with $u_B=.647864/9$. Combining the resulting vector bound and (18c) gives
$$
 n_1<\frac{6+11u_B}{24-51u_B}n_f,\qquad
 \mathcal W>29160(c_H-a_H u_B)>317016.29 . \tag{27}
$$
If $n_f\le11308$, then $n_1<3778$ and $\mathcal W\le317015$, impossible. At $(0,7531,3778)$ the weights are $(\mathcal W,\mathcal B)=(317077,-22818)$, $\kappa>-.647673$ and $H_6<317019$, so the sum is strictly positive throughout. Removing one Dirac field leaves $(317066,-22824)$, still passing size but with $\kappa<-.647865$ below the entire zero interval. The curvature requirement alone is below 164,000 Euler units.

**Both signs: a short integer proof.** Any switch requires $\kappa$ inside (26)'s second interval. Suppose $n_f\le11372$. Then (27) gives $n_1<3799.381$, so $317017\le\mathcal W\le318841$. Multiply the narrow window by the weight:
$$
 527< (46+71\kappa)\mathcal W=46\mathcal W+639\mathcal B <533 .
$$
This integer is divisible by five since $\mathcal W-\mathcal B=5n_D+80n_1$. It must be **530**. As $46$ and $639$ are coprime, all solutions have
$$
 (\mathcal W,\mathcal B)=(317789,-22876)+j_{\rm lat}(639,-46),\qquad j_{\rm lat}\in\mathbb Z .
$$
The weight range restricts $j_{\rm lat}$ to $-1,0,1$. At $-1$ the allocation $-9(22830)/317150>-.6478638232$ is excluded. For either remaining weight pair,
$$
 n_D=(\mathcal W-\mathcal B)/5-16n_1,\quad
 n_0=(11\mathcal B-6\mathcal W)/5+114n_1,\quad
 n_f=2\mathcal B-\mathcal W+99n_1.
$$
Thus the least possible vector count is $\lceil(6\mathcal W-11\mathcal B)/570\rceil$ if the resulting Dirac count is nonnegative. At $j_{\rm lat}=0,1$ this gives respectively $(44,7541,3787)$ and $(88,7550,3795)$, totals 11,372 and 11,433. Increasing the vector count increases cost strictly. Only (25) remains.

**Attainment at fixed action.** For (25) set $(a_q,\beta,A)=(-22876,317789,317789/9)$ in $\ell_P^2/(360\pi)$ units, $\alpha_0=(317789/9-22876)/(17280\pi^2)$. We have $.513<K_P<.514$, $.997<K_6<.998$ and $772<\mathcal W-H_6<773$ by (18a)–(18c). Now
$$
 64.5\cdot10^{-9}<\kappa-q_{c0}<64.9\cdot10^{-9},
 \qquad \kappa=-9(22876)/317789 .
$$
By (23) and §6.2.1 the shift $q_c-q_{c0}$ is below $37.7\cdot10^{-9}$ at $\epsilon_-$ and above $67.4\cdot10^{-9}$ at $\epsilon_+$. Hence the conditional crossing integral in units $2|a_*|/L$ goes from positive to negative, each magnitude exceeding $3.08892(67.4-64.9)10^{-9}>7.7\cdot10^{-9}$. Strict increase gives just one zero. The effective total and assigned field stay negative on crossings. Only $D$ passes NEC, WEC and DEC; all six fail SEC, and all four tests remain unknown for an independent quantum source.

By §5.3.1 the two residuals can again share one nonnegative scalar potential and exterior equilibrium. This does not extend to a continuum of solutions in that theory. The Planck stress bound is close to one, $\min f_g<0$ and §5.4 still gives $801r/50=144.18$ and relative Hessian cost above $96.3$. The list is optimal for the stated tests, not for perturbative validity or for a fixed counterterm imposed before choosing the species.

### 6.3. Formal record and limits

**Specification.** [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) lines 278–280 state `MasterConjecture.wedge_bag_acomplete`: for all real $\alpha<0$, $-\alpha\le\beta$, `¬ MC (T_anomW α β) A_complete`. The specification's placeholder is not the proof. Lines 19–64 define (1); 103–134 require an all-real affine line, nonzero null tangent and exclusion of absolutely continuous future timelike curves, timelike almost everywhere. Lines 158–191 impose smooth Lorentz signature, timelike time differential, conservation, all sixteen components of the field equation and integrability of the **effective total** contraction. Lines 209–214 and 225–237 use one positive conformal pullback (no bijectivity requirement) and causal-vector WEC for a conserved residual, not a source equation. Lines 270–272 demand a global affine solution with each specified nonzero null initial velocity, not an extra `IsNull` clause for each solution; metric compatibility and uniqueness propagate nullness and nonvanishing. Lines 243–265 define the unused Cauchy test.

**Proof map.** [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) lines 64–130 choose the cap parameter and assemble [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L1545) (`R1_ok`–`R3_ok`, `reg2`, `bag_kernel`) and [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) (`bag_profile`). [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) reproduces the first 272 specification lines, proves pullback identities and reduces radial curvature, conservation and WEC through line 1736. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L139) supplies (2), `null_complete` (842), `acomplete_gB` (1081) and `achronal_gB` (1182). [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) links the jets (41, 218, 374), signs (449), stress (704), line (759) and scaling (961). The Bernstein replication, extension checks, §5 and literature comparisons are analytical, not further root clauses.

In `BagK1` lines 11–46 the definition of `PhiY` is $Y$, **not** $z^2Y$ as in the comment. `BagWb` 41–49 gives the three layer coefficients $-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2$. Its 759–775 uses precisely §4's crossing with $a_*=1$; §4 explains the normalization change.

The switch in `BagK1` lines 27–36 is exactly (3): see the [resolved Mathlib definitions](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) at lines 40–41 and 147–148. This matters for the derivative bounds, not merely endpoint smoothness.

`Main` imports `BagK1`, `BagC1` and `BagWb`; [Statements](../proofs/anec-wedge-bag/src/Statements.lean) imports only Mathlib. The exported target imports do not establish the contents of the historical default build: the [Lake file](../proofs/anec-wedge-bag/lakefile.toml) also selects `Lemmas.+`. The `BagBase` radial formulas require a globally smooth auxiliary function. [BagWb 666–713](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L666) uses local agreement with a smooth clamped argument strictly above the pole, then passes the tensor identities to the actual metric. This is not an extension through $\sigma=-1$. In particular `member_gB` uses `Ein` as total and `Ein - TQ` as residual; its variable for the clamp is unrelated to our signed allocation.

**Evidence order and credit.** The [attribution record](../../logs/001-discovery-attribution.md#L137) credits M2Open's cap and SmallC's potential (Claude Fable 5.2), then SmallC's signs, BagC1's profile, BagC2's tensors and SmallC's chart and assembly (Claude Opus 5.5). All times below are UTC on 12 December 2026.

* [Kernel 174/175](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) finished at 08:32:35 and 08:36:49. Its solution digest matches `BagK1`, not the full chart.
* The [assembly record](../../logs/015-complete-charts-and-pulse-sources.md#L26) and [recovered chronology](../../logs/20261228T120002Z.md#L21) report stub 335 superseded by assembly 408, and `BagC1` `6dca2c13…` by 09:01:32 replaced by `28e14e76…` by 09:06:53. The latter matches the export. AuditI 1983 at 09:45:27 was a statement audit, followed by reported creation at 09:45:45 and submission 216 at 09:49:19. The receipts do not authenticate these intermediate events.
* A [reported private reconstruction](../../logs/20261229T230002Z.md#recovering-the-profile-predecessor) recovered 49,205 bytes matching the earlier profile digest `6dca2c1393e86849d3549aa591d47da10fcbf92adfbb717dd56aae0f9acfeb4a`. The final `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6` has explicit overlap obligations [at lines 666–668](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L666-L668): the join lies strictly above cutoff and the incoming equations hold on the cap wherever $Z\ge z_c$. The private predecessor is not a public proof of those obligations or an independently authenticated historical build.
* [Plain 188 and paranoid 190](../proofs/anec-wedge-bag/receipts.json) record 09:49:27–09:51:34 and 09:53:20–09:58:09 respectively, both accepted, exit 0. Both bind these SHA-256 values:

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| `src/Main.lean` | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

**Between the two checks.** The [historical inventory comparison, R22v8H1](../../logs/20261231T210003Z.md#L290) reports matching `Main` and five module digests from SmallC at 09:52:42 and AuditI at 09:52:45, also matching `Challenge` and `Statements` in the latter. The extra `src/Lemmas/Init.lean` in both inventories has reported SHA-256 `feb81db4e7fe88dd77ce7c50887e24dd03401271c4169a1b33b47286f67be83d`. The 09:52:55 return reportedly matches one 48-byte comment line including LF, with no declaration or import. It lies outside the exported theorem's import chain (`BagWb` leads via `BagGeo` to `BagBase`), but inside the default Lake glob. These private observations narrow the discrepancy; they neither authenticate the default build nor bind historical dependencies to the reported export revisions. They are not a third receipt.

The [later inventory analysis](../../logs/20270101T120003Z.md#formal-evidence-and-release-gates) reports the complete 432-byte `lakefile.toml` at 09:52:45, matching the export (`3508d411ccee72c5c26f54b9620fdba24e016e25957a52976a1764dc2dff9a8c`). It distinguishes Mathlib module-system warnings in the two truncated status tails from the unresolved manifest warning. Neither absence of earlier diagnostics nor historical binary identity follows. The extra file, earlier profile and between-check observations remain internal-only or missing as original records, not replayable from this inventory.

**Public inputs, not a replay.** At the [v1 inspection snapshot](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) only the kernel was present: the full export was then internal-only and not replayable there. The [later immutable export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag) exposes the exact [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) and [proofs](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src). The fourteen public files, including all five long modules, matched the local archive by SHA-256. All twelve inputs matched both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) and the receipt file's export map; the latter file's SHA-256 is `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. The [proof path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export at 10:22:01, not the original ordered development history.

[Comparator](../proofs/anec-wedge-bag/comparator.json): `Challenge` versus `Main`, only this target, nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound`. The receipts report nanoda and Lean default, with `leanchecker-paranoid`, `lean4lean`, `con-leche` and `con-ron` additionally in 190. The [manifest](../proofs/anec-wedge-bag/lake-manifest.json) (SHA-256 `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`) uses Mathlib input [tag `v4.35.0`](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0); [Lake](../proofs/anec-wedge-bag/lakefile.toml) requests the commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. The tag, resolved revision and reported export HEAD agree. [Lean](../proofs/anec-wedge-bag/lean-toolchain) `v4.35.0` and all eight transitive revisions agree with that commit's [toolchain](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and [manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). The sidecar is **reported** matched. This does not resolve the [historical manifest warning](../proofs.md#what-the-archive-establishes) or authenticate original imports, caches or checker builds.

**Independent replication.** For the analytical check, derive (5) from the two sectional curvatures $u'/(2z)$ and $u/z^2$ in $L$ units. Independently differentiate $\Pi$ with $z\chi_i'=i\chi_i+\chi_{i+1}$ to recover (13). To bypass (12), substitute the §3 jet and the pure quadratic directly in (13), replacing $S$ by a formal amplitude. Evaluate at amplitudes $0,1,-1$: half the difference of the last two values is the linear coefficient, half their sum minus the first is the quadratic coefficient. Multiply both by $b^6$ and compare with $U_1,U_2$. Repeat the exact endpoint and bisection tests, then the five derivative cells and mean-value bound separately. The [earlier integer calculation, §4](null-complete-bag.review3.md#4-independent-runnable-calculation) uses tensor entries instead of pressure; its switch-row encoded margin is eight times $4z^5$. For (9)–(10), use the absolute branch Jacobians, keep the upper endpoint in $M$, and check the two rational estimates for $(C-B)/8$ without fitting an exponential or choosing a step threshold.

For formal replication compare every input's SHA-256 to both exported maps (`SHA256SUMS` digest `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02`); read `Challenge` separately from `Main`. The maps describe the export; each receipt binds only the Challenge/Main pair. Recover dated predecessor sources, raw logs and original dependency and checker builds; resolve the warning. Independent clean plain and paranoid replays must freeze the resolved revisions, not moving branch names, and record toolchain, comparator and checker versions, warnings, axioms, target, hashes and exit statuses. The original run is **not replayable** from public files alone.

The [manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md) is separate: [v1–v3 and paired reports](../../logs/20261229T030002Z.md#cap-receipt-and-revision-chain) have draft SHA-256 prefixes `726fe599`, `92c06feb`, `6b1f88e0`, followed by [v4](https://github.com/benbromhead/alcubierre_metric/blob/9f43a3c3a29bc80174a04e6aff366e041689e723/research/papers/null-complete-bag.md) `c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1`. The [correctness](null-complete-bag.review7.md) and [physics](null-complete-bag.review8.md) reports on v4 do not review v5.

The next [public draft, v5](https://github.com/benbromhead/alcubierre_metric/blob/1a7dcbea716f042e5ad0b18e99ca4cd7452267bf/research/papers/null-complete-bag.md) has SHA-256 `6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378`. Its [correctness](null-complete-bag.review9.md) and [physics](null-complete-bag.review10.md) reports and [decision](../../logs/20261229T230002Z.md#cap-disposition) apply only to v5, not this revision.

The [v6 draft](https://github.com/benbromhead/alcubierre_metric/blob/23efed11a5ea8885d7d9d79652f0952de8f84739/research/papers/null-complete-bag.md) has SHA-256 `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c`. Its [correctness](null-complete-bag.review11.md) and [physics](null-complete-bag.review12.md) reports and [disposition](../../logs/20261230T140002Z.md#cap-disposition) apply only to v6. Their separate checks of the all-ratio density argument did not make it a claim of that draft or its formal result.

The [v7 draft](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md) has SHA-256 `44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5`. The [correctness](null-complete-bag.review13.md) and [physics](null-complete-bag.review14.md) reports and [disposition](../../logs/20261231T050002Z.md#cap-disposition) are on v7 only. The cap origin correction there assigns both 1629 and 1630 to M2Open, before SmallC's potential. The [v1–v6 record](../../logs/20261231T050002Z.md#historical-cap-evidence) gives the earlier digests and paired reports. The R20 v10 and R24 v8 snapshots used above have SHA-256 `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd` and `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a` respectively.

The [v8 draft](https://github.com/benbromhead/alcubierre_metric/blob/583fa652753aaa93a74fe01d6d37de633da25b1e/research/papers/null-complete-bag.md) has SHA-256 `02d83a59b4b71ff0422fd64a401c3df749ebf24a13c1cc7f21fb38f981658bbf`. Its [correctness](null-complete-bag.review15.md) and [physics](null-complete-bag.review16.md) reports and [open disposition](../../logs/20261231T210003Z.md#cap-disposition) do **not** review v9. Their separate first-variation checks concerned a journal calculation, not the v8 manuscript. The R11 v7 and R20 v11 snapshots cited in §6 have SHA-256 `852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0` and `236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2` respectively.

The [v9 draft](https://github.com/benbromhead/alcubierre_metric/blob/c029aa06239d4c87f60cce5e2f13ec87f28a0e32/research/papers/null-complete-bag.md) has SHA-256 `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7`; its immediate parent still carries v8. [Correctness 17](null-complete-bag.review17.md) `324db8116755fea30d5c96cbbf5ecf6874ef621ea2d21253dfa6b2a0116784dd` and [physics 18](null-complete-bag.review18.md) `87e96f7e81b80810446a51b7807b9aab54d9b7be46df546e9dbfefa4d3be251b` concern v9, not v10. See the [individual dispositions](../../logs/20270101T120003Z.md#cap-disposition) and [public history check](../../logs/20270101T130003Z.md#intake-and-public-history). The newer R20 v12 snapshot cited in §5.5 has SHA-256 `5d12ddb48bf4f8ac2c846b793dfbb4cb52ac230563336a6a79d9e8b20d9ace05`. Its [extension](https://github.com/benbromhead/alcubierre_metric/blob/b0b72d68050e9d8da2f1db1027a6c2d343bb0b61/research/papers/cauchy-chart-counterexamples.md#L152-L172) and [comparison](https://github.com/benbromhead/alcubierre_metric/blob/b0b72d68050e9d8da2f1db1027a6c2d343bb0b61/research/papers/cauchy-chart-counterexamples.md#L956-L971) retain the distinction of §1. The [subsequent two-prescription calculation](../../logs/20270102T020003Z.md#a-joint-bound-for-either-field-list) concerns that uncapped metric, not our (18a).

**Analytical contributions and limits.** The [pressure reduction](../../logs/20261228T080002Z.md#L115), [split and cap estimates](../../logs/20261228T120002Z.md#testing-the-whole-cap-range), [neck optimization](../../logs/20261228T130002Z.md#unique-neck-minimum) and [geometric distinction](../../logs/20261229T020002Z.md#L224) are subsequent GPT-6.3 Astra analyses, including BagMath and BagPhysics on the original DEC and split questions, CapCorrectness on the cap-dependent bounds, CapEvidence on uniqueness and ChartPhysical on the neck invariant. The [scalar regularity argument](../../logs/20261229T030002Z.md#a-scalar-at-the-two-joins) is due to the review lead; the [global amplitude and signed-density comparisons](../../logs/20261229T030002Z.md#L128-L130) to CapPhysicalCheck.

For v6, [CapVerifier identified the extra radius visit, both reviewers the local WEC obstruction and CapPhysicist the stress separation](../../logs/20261229T230002Z.md#what-the-two-cap-reports-add). The review leads supplied the vanishing-curvature sequence and [uniform stress argument](../../logs/20261230T000002Z.md#stress-on-the-complete-cap); WaveEvidence supplied the compensated vector comparison. The improved moment estimates use [BarrierCorrect's core and tail split](non-frw-anec-counterexamples.review9.md#4-independent-bag-estimate-and-energy-ledger) and the [lead's signed corollary](../../logs/20261230T060002Z.md#L325); §5.1 also uses that core for the field comparison. These are analytical contributions by GPT-6.3 Astra agents, not part of the formal construction.

For v7 the review leads supplied the [all-ratio maximum](../../logs/20261230T140002Z.md#where-the-cap-stress-is-largest), [joint threshold and relative allocation bound](../../logs/20261230T140002Z.md#a-count-threshold-and-two-independent-split-tests) and [two-geometry comparison](../../logs/20261231T040002Z.md#two-off-neck-contacts). NeckMath and NeckPhysics checked the maximum separately; [NeckPhysics §5](null-complete-bag.review12.md#5-realization-and-both-joins) supplied the shorter excursion estimate. CapRevision supplied v7's interval regrouping, rational throat witness and half-crossing check.

For v8 the four-panel bound comes from [CapPhysicsSeven, A07i.4s.3](null-complete-bag.review14.md#L146-L152). The two integral separations and discrete minima are the [review lead's A07i.4e.5–8](../../logs/20261231T050002Z.md#separating-two-average-thresholds), checked separately by CapMathSeven and CapPhysicsSeven. The [A07i.4e.9 refinement](../../logs/20261231T120002Z.md#tighter-cap-moments) is due to ChartCorrectVIII with an independent monotonicity calculation by the lead. We use that monotonicity with new directed integer sums and a separate sufficient throat DEC bound, not the earlier nearest-rounded diagnostics. These GPT-6.3 Astra analyses are not part of the formal proof and do not extend the source construction to the signed equality case of (15).

For v9, CapPhysicsVIII supplied the [79-panel idea and critical-value obstruction](null-complete-bag.review16.md#L103-L114) (also §6 of that report). The review leads supplied [countability and its converse](../../logs/20261231T210003Z.md#what-a-fixed-source-would-require), the [disjoint-interval estimate](../../logs/20261231T220003Z.md#what-two-caps-can-share) and its [strict refinement](../../logs/20261231T230003Z.md#packing-and-distinct-extensions); BagIntake supplied the two-sided common-equilibrium construction. The [moving-cap comparison](../../logs/20261231T210003Z.md#moving-the-cap-at-fixed-coefficients) is due to the review lead, with the squared-slope reduction obtained independently by [CapMathVIII](null-complete-bag.review15.md#L140-L170) and [CapPhysicsVIII](null-complete-bag.review16.md#L141-L164). CapRevisionIX used the endpoint force coefficients to distinguish even equal critical values over the full allowed range and supplied the directed evaluation of (23).

For v10, the [joint bound and compensated size test](../../logs/20270101T120003Z.md#joint-stress-on-the-filled-cap) originated with the review lead **outside v9**. BagMathIX found the sign defect in the original positive-decay formula and supplied the finite-term ledger below $-1$. BagPhysicsIX corrected the same sign in its separate calculation and gave the divisor and two-cap size checks. The [corrected evidence](../../logs/20270101T120003Z.md#evidence-revision-for-the-joint-bound) supersedes the original prefix `078163c9…` with `f62ea73a…`, not the signed-slope identity in v9. The [baseline refinement and one-sign count](../../logs/20270101T130003Z.md#a-tighter-zero-for-the-crossing), [switching list](../../logs/20270101T140003Z.md#which-field-lists-can-switch-the-cap-average) and [uniqueness](../../logs/20270101T150003Z.md#unique-least-switching-list) came from successive review leads, with a [weight-based recheck](../../logs/20270101T160003Z.md#three-recurring-scope-questions). Section 6.2.2 instead uses directed five-node sums with a complex Taylor bound and a single integer congruence for the minimum. These are analytical GPT-6.3 Astra contributions, not extensions of the formal result or human peer review.

**Source limits.** The original equation pages for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712) and the [published Parker–Simon text](https://doi.org/10.1103/PhysRevD.47.1339) remain unchecked here. For Anderson's erratum [14, p. 2695, lower notice], the [scan comparison](../../logs/20261231T210003Z.md#primary-comparisons) reports strict signs: the withdrawn statement about horizons used a ratio greater than zero, the corrected time-symmetric bounce existence qualifier a ratio greater than three. The lower limit of (3.3) is the beginning of the universe. This clarifies the notice, not the original equation, its coefficient dictionary or the published versus preprint radiation correction. None fixes (1) or (7).

Historical development sources are internal-only or missing. Submission remains on hold pending provenance recovery, resolution of the outstanding source and manifest checks, independent clean replay, separate correctness and physical-relevance reports with independent calculations on the same revision and comparison of their findings, and review by a **human specialist in quantum field theory on curved spacetime**. No human approval is recorded.

## References

1. E. D. Carlson et al., [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699v5#page=12).
2. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3#page=10).
3. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
4. A. Bachelot, [Waves in the Witten Bubble of Nothing and the Hawking Wormhole](https://arxiv.org/pdf/1601.03682v3#page=30).
5. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/pdf/2509.04049v2#page=3).
6. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2#page=6).
7. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2#page=7).
8. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353v4#page=1).
9. L. Parker and J. Z. Simon, [Einstein Equation with Quantum Corrections Reduced to Second Order](https://arxiv.org/pdf/gr-qc/9211002v1#page=9).
10. F. S. N. Lobo and M. A. Oliveira, [Wormhole geometries in $f(R)$ modified theories of gravity](https://arxiv.org/pdf/0909.5539v2#page=1).
11. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4#page=7).
12. D. Bazeia, L. Losano, M. A. Marques and R. Menezes, [Compact Structures in Standard Field Theory](https://arxiv.org/pdf/1404.2493v2#page=2).
13. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), Phys. Rev. D **41**, 3720 (1990).
14. P. Anderson, [Erratum: Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), Phys. Rev. D **28**, 2695 (1983), lower notice.
