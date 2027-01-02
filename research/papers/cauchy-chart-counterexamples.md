# Negative achronal null averages in three non-Friedmann Cauchy charts

A07i · A07h.1 · A07l · R20 · Version 12

## Abstract

For the four-dimensional local law $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, we construct three Cauchy charts on $\mathbb R^4$ where the residual $D=G-Q$ satisfies a pointwise energy condition but the **effective total** $G$ has a strictly negative, absolutely convergent integral on a complete achronal null geodesic. For $\alpha<0$, $r=\beta/|\alpha|\ge1$, a throat of minimum de Sitter slice radius $3\sqrt{|\alpha|}/(4\sqrt2)$ gives residual WEC with $|\alpha R(0)|=32/3$ and $|\beta R^x{}_x(0)|=16r$. Analytically, its residual satisfies DEC everywhere exactly for $r\ge r_*$, with $8.450481829<r_*<8.450481834$.

Two waves use the same restricted conformal domain. At $\alpha=0$, $\beta<0$ the AdS wave gives residual NEC but not WEC; $|\beta\lambda_{\rm Ric}|=3/2$ on the pulse despite unbounded frame components. The natural full continuation loses residual NEC. For $\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$, a shifted cosh wave gives residual WEC even on the full conformal Minkowski domain. Its simple Ricci amplitude is $3\beta/(4\alpha+2\beta)>9/11$ everywhere and $R\to-\infty$ at both transverse ends. Each wave has a sheet of complete achronal lines. All three original charts extend, and each also has incomplete null geodesics. Restoring the full de Sitter slices instead gives a geodesically complete, $C^0$-inextendible throat on $\mathbb R^2\times S^2$. The full shifted wave is $C^2$-inextendible but has both incomplete null and incomplete timelike geodesics.

Each example fails both the $9/11$ amplitude ceiling and a $10^{-2}$ relative scalar-Hessian test. No choice of orthonormal frame restores the global derivative bound. On the shifted wave both tests fail **at every event**. Every globally hyperbolic open cut of either fixed wave retaining a **two-sided complete** null line with changing pulse coordinate must sample the entire static transition in the AdS case (hence still fail both tests) and arbitrarily large curvature in both transverse directions in the shifted case. With residual NEC on such an AdS cut the union of these lines is achronal and locally contained in a null plane. The sharp central coordinate width about the reference axis is $3^{1/4}\log^2 2$. A separate restricted product, not a recut of this wave, gives residual WEC at the same coefficients.

A different test asks whether the scalar curvature, Ricci spectrum and absolute principal stresses are strictly below one in Planck units. On the uncapped throat with $n_0$ conformal scalars and a tuned finite $R^2$ term, the exact global condition for all six tensors of the split is $n_0>\max(5760\pi r,44800r^2/9)$. The assigned vacuum density at the neck sets the stress bound. At $r=9$, $n_0=360000$, both curvatures and all residual principal stresses pass, yet this density is $-28/25$. The bound is analytical, prescription dependent and not a bound over boosted observers.

In a specified conformal-scalar prescription the throat crossing has **negative** vacuum average but **positive** average after adding the residual. In a separate vector comparison at $r=31/9$, changing the box weight from $-18$ to $+12$ with a compensating finite term reverses the assigned sum from negative to positive without changing the species, geometry or law. On the shifted wave in the scalar prescription the total, vacuum and sum satisfy NEC at exactly the same events. Along every complete line with changing pulse coordinate their tangent contractions are all positive at one point and all negative at another. Yet the sum's **average** on the sheet changes from positive at every offset to both signs as $\alpha/(\beta-\alpha)$ crosses a threshold in $(1/160,7/200)$, with one zero offset at threshold. At $\beta=4\alpha>0$ both signs occur on lines with positive finite-action curvature coefficient, yet dividing the integrand by that coefficient gives a negative integral on both. These are analytic results for a subtracted tensor, interpreted as a matter sum only under the state and source assumptions below. We do not establish a controlled violation of semiclassical achronal ANEC.

## 1. Statement and conventions

Use signature $(-+++)$, $8\pi G_{\rm N}=1$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$ and $R_{bd}=R^c{}_{bcd}$. The common notation is:

| Symbol | Meaning |
|---|---|
| $g,\eta$ | physical metric of the model and Minkowski metric, respectively |
| $\Omega,\phi$ | positive conformal multiplier and map into Minkowski space |
| $R,G,\Box$ | scalar curvature, Einstein tensor, $\nabla^a\nabla_a$ |
| $\alpha,\beta$ | signed coefficients of dimension length squared |
| $Q,D$ | prescribed local tensor and residual $G-Q$ |
| $M,J_R$ | mixed Ricci endomorphism and mixed Hessian of $R$ |
| $\lambda,k$ | affine parameter and tangent of the distinguished null line |
| $\mathcal I[\mathcal T]$ | integral of $\mathcal T(k,k)$ in $d\lambda$ on the line in question |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | curvature-normalized vacuum term, finite gravitational term on the right, and subtracted tensor $G-Q_{\rm grav}$ in §4.4 |
| $a_q,Q_q,Q_{{\rm fin},q},\mathcal M_q,f_q$ | field box coefficient, assigned field, remaining finite term on the right, residual plus assigned field and subtracted null coefficient in (20) |
| $V,n,\lambda_{\rm Ric}$ | test vector, null test vector and real mixed Ricci eigenvalue |
| $f,F$ | $1-\alpha R/3$ and the algebraic null Ricci factor when the Schouten restriction in §4 holds |
| $f_{\rm shift}$ | coefficient $1+(\beta-\alpha)R/3$ after moving only the finite term of (17) to the left |
| $c$ | common pointwise upper bound on $\lvert\alpha R\rvert$ and every $\lvert\beta\lambda_{\rm Ric}\rvert$ |
| $B_*$ | larger of $\lvert\alpha\rvert,\lvert\beta\rvert$, used in the derivative test |
| $x,\tau,T,\zeta$ | throat proper normal coordinate, planar time, global slice time and conformal normal coordinate |
| $y_P,z_P$ | planar spatial coordinates on the de Sitter slices |
| $\lambda_\Pi,p_\zeta,\mathbf P_\perp$ | affine parameter of the throat's conformal product, its normal velocity and conserved planar momentum |
| $A,r,\mu,b$ | $-\alpha,\beta/A,\sqrt{8/A}$ and de Sitter slice radius in (2) |
| $E,p;\ E_{\rm phys},p_{\rm phys}$ | throat residual slice-observer density and normal pressure in curvature units and physical units, respectively |
| $C_c,p_c$ | additional traceless tensor and its constant normal-pressure coefficient in $p_c/b^4$ |
| $\mathscr P_T,\mathbf g_T,\mathbf h_T,\mathbf c_T$ | pair of principal entries scaled by $32b^4/(AS)$ and its values on $G,AH^{(1)}/6,AH^{(3)}$ in §4.4 |
| $\iota,W_T$ | $1/r$ and the comparison polynomial for the six-tensor bound |
| $M_{\rm cap},B_{\rm cap},C_{\rm cap}$ | positive branch moments of the different capped profile in §5 |
| $u_T,g_1,L_T,K_T$ | $\mu x,\sqrt{E+p},\partial_{u_T}\log g_1,\partial_{u_T}\log b$ in the endpoint test |
| $K,u,X,Y$ | $b'/b,b^{-2},K^2-u,K'+u$ in the proper normal coordinate |
| $w,Z,S$ | $\log\cosh(\mu x),3/2+w,e^{-2w}$ in the throat |
| $\widehat E,\widehat p,\mathcal N[\mathcal T]$ | throat density, pressure and mixed normal-minus-slice difference of $\mathcal T$ (first two for $D$), all divided by $AS/b^4$ |
| $t,z,\xi,y$ | Cartesian wave time, longitudinal and two transverse coordinates |
| $s,v,\sigma,u_0$ | wave null pair, lens time and unrestricted transverse chart coordinate |
| $m_y,U_{\rm in},\mathcal E_{\rm in}$ | wave slope $dy/ds$, incident value of $U$ and incident observer energy for the clock of (9) |
| $l_w,\hat\lambda,\mathcal E$ | changing-$s$ flat line tangent with $ds(l_w)=1$, unit-incident-energy affine clock and energy in the $U\partial_t$ observer field |
| $\tau_g,\mathcal E_g$ | proper time and conserved static energy per unit mass on the escaping timelike geodesic of §3.4 |
| $\xi_c,s_c,K_w$ | $\log2$, $3^{-1/4}$ and the closed source of the excluded causal sets in §3.5 |
| $\mathcal O_w,\xi_0,\varepsilon_w,a_w$ | open wave subdomain, offset of a retained line, short null step and half-span in $s$ in §3.5 |
| $\tilde v,V_w$ | translated parameters along the AdS and wall null generators, respectively; not necessarily null level functions |
| $h,T_0,U$ | common pulse, smooth transverse step and inverse wave conformal factor |
| $L,B_0,\xi_*,\xi_{\rm int}$ | AdS background radius, static profile, flat join and integration variable in (10) |
| $\kappa,\delta$ | inverse length of the shifted cosh profile and $\beta-3\alpha$ |
| $\chi,\ell,Z_D,b_D,t_D$ | shifted argument, its differential, $U^2,\kappa^2,\tanh\chi$ in (12) |
| $N_D,\rho_D$ | coefficient of $\ell^2$ and residual density in (14) |
| $a_D,d_D,y_D,z_h,J_D$ | $\alpha/\beta,\ 1-3a_D,\ Z_D/b_D,\ \sinh^2\chi,\ t_Dh''$ on (12) |
| $e_D,\rho_\circ,A_\circ,W_\circ,P_n$ | unit covector along $\ell$, three stress coefficients in (17a) and squared transverse null slope in (17b) |
| $y_{\rm sum},y_{\rm res}$ | upper DEC endpoints in $y_D$ for $\mathcal M$ and $D$ on the $J_D\ge0$ side of (17a) |
| $\vartheta,\vartheta_c,m_j$ | $\alpha/(\beta-\alpha)$, its transition value and weighted moments of $\sinh^2\chi$ for (18) |
| $\psi,\mathcal V;\ \Phi,V_{\rm phys}$ | reconstructed minimally coupled classical scalar and potential in curvature units and physical units, respectively |
| $\ell_P,\alpha_0,n_0,n_D,n_1$ | Planck length, finite gravitational coupling, real scalar, Dirac and vector counts in (16) |
| $\tau_F,a,H,K_F$ | Friedmann proper time, scale factor, expansion rate and spatial curvature parameter in the comparisons |
| $\Omega_{\rm fl}$ | A09b's flat scalar `Om`, not the conformal multiplier |
| $m_P,v_P,u_P,C_P,E_P$ | restricted product's flat metric, axis parameter, inverse conformal factor, axis constant and shifted mixed Schouten tensor in §5 |

Define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23RR_{ab}+(\tfrac14R^2-\tfrac12R_{cd}R^{cd})g_{ab},\\
Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad G=D+Q. \tag{1}
\end{aligned}
$$

The metric is smooth with $g^{00}<0$ and has a single global representation $g=\Omega^2\phi^*\eta$ with smooth $\Omega>0$ and smooth $\phi$; neither uniqueness nor surjectivity is required. The field equation holds componentwise; $G,D$ are smooth, symmetric and covariantly conserved. We require $D(V,V)\ge0$ for all null vectors (NEC), or all causal vectors (WEC), everywhere. We reconstruct $D$ from the geometry; no independent matter equation or state is assumed. In our allocation the finite $R^2$ term belongs to gravity, so we exclude it from matter stress even when written on the right of (1). Section 4.4 compares assignments at fixed net law.

`CauchyTime` means that any locally absolutely continuous curve on $\mathbb R$, causal with positive time derivative almost everywhere, has a future endpoint in the chart if its coordinate time is bounded above, and a past endpoint if bounded below. Thus inextendible causal curves cross every time level once. Achronality excludes any absolutely continuous future timelike connection, timelike almost everywhere, between two points of the line. Completeness in the assertion below concerns **that line**, with nonvanishing tangent on the whole affine axis.

**Theorem.** In each row there is such a Cauchy chart and such an achronal null geodesic with $G(k,k)\in L^1(d\lambda)$ and $\int_{\mathbb R}G(k,k)\,d\lambda<0$.

| Result | Coefficients | Residual condition |
|---|---|---|
| A07i | $\alpha<0,\ \beta\ge-\alpha$ | WEC, hence NEC |
| A07h.1 | $\alpha=0,\ \beta<0$ | NEC |
| A07l (G1, G2) | $\alpha\ge0,\ \beta>0,\ 15\alpha^2\le\beta^2+\alpha\beta$ | WEC and NEC |

The last row includes the entire positive $\beta$ axis at $\alpha=0$ and, for $\alpha>0$, the closed range $\beta/\alpha\ge(\sqrt{61}-1)/2$, not just $\beta/\alpha>9/2$. It says nothing about WEC at the **negative** $\beta$ corner. This is a set of counterexamples, not a classification.

**Common tensor check.** To reproduce the reductions, form the mixed matrices $M=g^{-1}\mathrm{Ric}$ and $J_R=g^{-1}\nabla^2R$, with $R=\operatorname{tr}M$. In each case below substitute in

$$
g^{-1}D=\beta M^2+\big[1-(\alpha+2\beta)R/3\big]M+\alpha J_R/3+
\left[-R/2+\alpha(R^2/4-\operatorname{tr}J_R)/3+
\beta(R^2/4-\operatorname{tr}M^2/2)\right]I .
$$

This follows by collecting (1); the square is matrix multiplication, not componentwise squaring. Keeping the null part of $M$ is essential.

## 2. A spacelike normal and de Sitter slices (A07i)

Set $A=-\alpha$, $r=\beta/A\ge1$, $\mu=\sqrt{8/A}$ and

$$
g=dx^2+b^2[-d\tau^2+e^{2\tau}(dy_P^2+dz_P^2)],\qquad
b(x)=\frac{3/2+\log\cosh(\mu x)}{\mu}. \tag{2}
$$

**Reduction.** Write $K=b'/b$, $u=b^{-2}$, $X=K^2-u$, $Y=K'+u$, primes denoting $x$ derivatives. For slice indices $i,j$, the cross Christoffels are $\Gamma^x_{ij}=-Kg_{ij}$ and $\Gamma^i_{xj}=K\delta^i_j$; the unit slice has Ricci tensor twice its metric. Thus the normal and slice mixed Ricci eigenvalues are $-3(X+Y)$ and $-3X-Y$, and $R=-6(2X+Y)$. The corresponding Hessian entries of $R$ are $R''$ and $KR'$. Inserting these diagonal entries in (1), with $X'=2KY$ and $u'=-2Ku$, gives

$$
\begin{aligned}
D&=p\,dx^2-E(g-dx^2),\\
p&=3X+3rAX^2-3A(6K^2Y+2KY'-Y^2+2uY),\\
p+E&=Y(-2-4rAX-16Au)+A(2Y''+6KY'+12Y^2). \tag{3}
\end{aligned}
$$

For a component check, the mixed normal entry of $H^{(3)}$ is $3X^2$. Its normal-minus-slice difference is $-4XY$, while that of $H^{(1)}$ is $2(R''-KR')+4RY$. These differences compute $p+E$, not $p-E$.

Differentiation gives $p'=-3K(p+E)$, the only nontrivial conservation equation. The slice observer density is **$E$**, not $p$: $D(V,V)=-E g(V,V)+(p+E)(V^x)^2$. It is the causal role of the normal that changes from cosmology, not a rule of opposite Ricci signs: at $Z=3$ below the two eigenvalues are $-9S/b^2$ and $-S/b^2$.

**Sign certificate.** Put $w=\log\cosh(\mu x)$, $Z=3/2+w$, $S=e^{-2w}$. Then $X=-S/b^2$, $Y=(Z+1)S/b^2$. Divide both $p$ and $E$ by the positive $AS/b^4$. The resulting expressions are

$$
\begin{aligned}
\widehat p&=3[7Z^2/8-1+rS+(1-S)(3Z^2-2Z-3)],\\
\widehat E&=P(w)+S[B(w)+(r-1)(4Z+1)],\\
P(w)&=31w^3/4+27w^2+331w/16-121/16,\\
B(w)&=-12w^3-43w^2-32w+49/4. \tag{4}
\end{aligned}
$$

The first line is positive for $Z\ge3/2$. It suffices to bound the second at $r=1$. If $B\ge0$, monotonicity gives $w\le7/25$ and $S\ge(1-w)^2$. Expanding $P+(1-w)^2B$ gives a lower bound $75/16-573w/16+241w^2/4+43w^3$ since $199/4-19w-12w^2\ge43$. Replace $w^3$ by its tangent $3w_0^2w-2w_0^3$ at $w_0=6/25$; the resulting upward quadratic has negative discriminant. If $B<0$, then $w\ge27/100$ and $S\le(1+w+w^2/2)^{-2}$. All eight coefficients of $P(1+w+w^2/2)^2+B$ in powers of $w-27/100$ are positive by expansion. This proves WEC without a sampled minimum.

**Chart and line.** Let $\zeta(x)=\int_0^x b^{-1}dx$. Since $b(0)\le b\le b(0)+|x|$, $\zeta$ ranges over $\mathbb R$. The Minkowski map $(e^{-\tau}\cosh\zeta,e^{-\tau}\sinh\zeta,y_P,z_P)$ has multiplier $\Omega=b e^\tau$. On future causal curves $|d\zeta|\le d\tau$ and $|dy_P|,|dz_P|\le e^{-\tau}d\tau$, proving the two endpoint conditions. Set $\tau=\zeta$, $y_P=z_P=0$, $d\lambda=b\,dx$. The product metric $g/b^2$ makes this a null geodesic affine in $\zeta$; rescaling gives the displayed affine parameter on all of $\mathbb R$. Strict $|d\zeta|<d\tau$ excludes a timelike shortcut. Equation (3)'s Ricci entries give

$$
G(k,k)=-2Y/b^2,\qquad \int G(k,k)\,d\lambda=-2\int_{\mathbb R}Y/b\,dx<0. \tag{5}
$$

Exponential decay of $S$ gives absolute convergence.

**Which lines are complete?** Use future affine parameter $\lambda_\Pi$ for the product $g/b^2$. Translation in $\zeta,y_P,z_P$ gives constants $p_\zeta=d\zeta/d\lambda_\Pi$ and $\mathbf P_\perp=e^{2\tau}d(y_P,z_P)/d\lambda_\Pi$. Then
$$
\left(\frac{d\tau}{d\lambda_\Pi}\right)^2
=p_\zeta^2+|\mathbf P_\perp|^2e^{-2\tau},\qquad
d\lambda=b^2d\lambda_\Pi .
$$
For $\mathbf P_\perp\ne0$ the past product length from $\tau_0$ is at most $e^{\tau_0}/|\mathbf P_\perp|$. Thus $\zeta$ stays bounded there and so does $b$, giving finite physical affine length too. For zero momentum, $p_\zeta\ne0$ by nonvanishing of the tangent, and $\tau$ and $\zeta$ are linear on the whole product axis. The positive floor on $b$ gives completeness. Hence exactly the comoving crossings, with **either** sign of normal velocity, survive in the planar chart.

**Beyond the chart (analytic comparison only).** Extend the planar patch to full $\mathrm{dS}_3$. On $\mathbb R\times\mathrm{dS}_3$ the same local signs hold. In global slice time $T$ the conformal product is $d\zeta^2-dT^2+\cosh^2T\,d\Omega_2^2$. The map $e^\zeta n_H$, with $n_H$ the unit spacelike hyperboloid position, embeds it conformally in Minkowski space. Bounded time gives endpoints by the speed bounds and compactness of the sphere. The selected line has fixed angle and $T=\zeta$; strict $|d\zeta|<dT$ still excludes shortcuts. In fact **all** null geodesics are achronal since their images are portions of straight null lines. They have linear $\zeta$ in the product and complete de Sitter projections (hyperboloid geodesics satisfy a constant-coefficient linear equation); $b^2\ge b(0)^2$ preserves infinite affine length. The extension has spherical directions, not the original single $\mathbb R^4$ chart. We return to inextendibility in §3.4.

On either domain $dx/d\lambda=p_\zeta/b$. For each slice-isotropic tensor in (1) or (17) its null contraction is the mixed normal-minus-slice difference times $p_\zeta^2/b^2$. On a crossing $d\lambda=b\,dx/p_\zeta$, so every integral below scales by $|p_\zeta|$ from (5)'s normalization, including when the limits reverse. The additional complete $p_\zeta=0$ lines of the full fiber give identically zero contractions.

In fact the **full-slice metric** is geodesically complete. With arbitrary affine parameter $\lambda_g$, reparametrize the de Sitter projection by $d\lambda_H/d\lambda_g=b^{-2}$. The cross Christoffels above make it a de Sitter geodesic, of constant signed squared speed $C_H$. With constant spacetime squared speed $\varepsilon_g$,
$$
(dx/d\lambda_g)^2=\varepsilon_g-C_H/b^2,\qquad d^2x/d\lambda_g^2=C_H b'/b^3 .
$$
On a finite affine interval the positive floor on $b$ bounds both normal speed and the change of $\lambda_H$. The smooth normal ODE continues, and the complete fiber geodesic continues with it. This argument uses the full hyperboloid, not the planar patch or a spatial hemisphere.

This **full-slice spacetime is $C^0$-inextendible**. It is smooth and time-oriented by increasing $T$. The speed bounds $|d\zeta/dT|\le1$ and $|d\mathbf n/dT|\le1/\cosh T$ for the sphere direction $\mathbf n$ give interior limits at bounded time, hence Cauchy levels and global hyperbolicity. The affine continuation above includes **timelike** geodesics in both directions. Thus Galloway, Ling and Sbierski [12, Theorem 1, p. 1; conventions on pp. 4, 8] exclude a **smooth isometric embedding** onto a proper open subset of a connected, time-orientable manifold of the same dimension with continuous Lorentzian metric. Neither a single complete crossing nor null completeness alone would suffice.

Here and in §3.4 regularity refers to the target metric, not the embedding; properness refers to the image being a strict subset, not to a proper map. Allowing a connected non-time-orientable target does not change the conclusion. Its double cover of choices of future cone is connected (a splitting would supply a time orientation). The source future cone selects a lift, smooth because locally it selects one sheet. Projection recovers the original embedding, so the lift is still an embedding with open image, omitting both lifts of any omitted point. The pulled-back metric has the same local regularity, giving the excluded time-orientable extension.

## 3. Two waves on one Cauchy domain

### 3.1. Domain and common line argument

Write $s=t+z$, $v=(t-z)/2$ and $\eta=-2ds\,dv+d\xi^2+dy^2$. In this section all coordinate values and dimensional constants are numerical values in a fixed length unit; e.g. a unit of $\xi$ is one chart unit, not a fixed proper distance. Put $g=U^{-2}\eta$ for $U(s,\xi)>0$. Define $J(\varpi)=e^{-1/\varpi}$ for $\varpi>0$ and zero otherwise, $\theta(\varpi)=J(\varpi)/(J(\varpi)+J(1-\varpi))$, and $h(s)=J(1-s^2)$. These functions are smooth, including the joins. The nontrivial pulse and step are not analytic at their support or transition edges.

Use the caps

$$
\begin{aligned}
q(s)&=\theta(2s+3)/2,\qquad d(s,\xi)=J(1-q(s)e^\xi)/6,\\
C(s,d)&=\frac{2d}{2d+2(s+2)+\sqrt{4(s+2)^2+d^2}},\\
h_+(s,\xi)&=C(s,d(s,\xi)),\qquad h_-(s,\xi)=-h_+(-s,\xi).
\end{aligned}\tag{6}
$$

Take $h_-<v<h_+$. If $d=0$ then $s>-3/2$, so the denominator is positive even there. Since at least one of $q(s),q(-s)$ equals $1/2$, the gap is positive exactly when $2q(s)q(-s)e^\xi<1$. In particular $|s|\le1$ forces $\xi<\log2$, whereas $|s|\ge3/2$ places no upper bound on $\xi$. From unrestricted coordinates $(\sigma,s,u_0,y)$ set

$$
\xi=u_0-\log(1+2q(s)q(-s)e^{u_0}),\qquad
v=h_-+\frac{h_+-h_-}{1+e^{s-\sigma}}. \tag{7}
$$

This is a diffeomorphism onto a proper open subset, not a proper map into all Minkowski space. The inverse has $u_0=\xi-\log(1-2q(s)q(-s)e^\xi)$ and $\sigma=s+\log[(v-h_-)/(h_+-v)]$.

For the cap slopes, $C_s+2d C_d^2\le0$: with $j=2(s+2)$, $m_c=\sqrt{j^2+d^2}$ and $a_c=m_c+j$, this reduces for $d>0$ to $2j^2a_c\le m_c(2d+a_c)^2$. For $j\ge0$ use $a_c\ge2j$; for $j<0$ use $a_c=d^2/(m_c-j)$. Also $C_d d_s\le0$ since $d_s$ can be nonzero only for $j>0$, and $d_\xi^2\le4d$ by $e^{1/\varpi}\ge\varpi^{-4}/24$ at $\varpi=1-qe^\xi>0$. Thus $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le0$.

On future causal curves $ds,dv\ge0$, $d\xi^2+dy^2\le2ds\,dv$. Completing the square shows that both $v-h_\pm$ are nondecreasing. Then $d\sigma$ is positive on every nonzero future causal vector, including those with $ds=0$, so it is a timelike covector. If $\sigma$ stays bounded above toward the future, $s$ and the log ratio are separately bounded there. Since $|v|\le1$, transverse variation on each segment is at most $\sqrt{2\Delta s\Delta v}$ by Cauchy–Schwarz. All coordinates thus have finite limits. The lower clearance cannot decrease and the ratio bound prevents the upper clearance from vanishing, so the limit is interior. Reverse time for the past. This proves `CauchyTime` for either positive smooth profile below.

For every fixed $\xi<\log2,y$ the whole line $v=0$ lies inside. It remains achronal even in the full conformal Minkowski domain, since a timelike curve must change $v$ strictly. On that line $d\lambda=U^{-2}ds$ by null conformal rescaling. For both profiles $U$ is bounded above and away from zero on each such line, constant outside the pulse, and nonconstant on it. The lines therefore are complete. The Christoffels and Ricci tensor for both computations are

$$
\Gamma^a_{bc}=-(\delta^a_b U_c+\delta^a_c U_b-\eta_{bc}\eta^{ad}U_d)/U,\qquad
R_{ab}=2U_{ab}/U+\eta_{ab}\big(U_{\xi\xi}/U-3U_\xi^2/U^2\big).
\tag{8}
$$

Here subscripts on $U$ denote ordinary derivatives. In particular, by compact support of $U_s$,

$$
\int G(k,k)\,d\lambda=2\int_{\mathbb R}U U_{ss}\,ds
=-2\int_{\mathbb R}U_s^2\,ds<0. \tag{9}
$$

The integrand is absolutely integrable before the integration by parts. The certified axis in Minkowski coordinates is $\xi=y=v=0$. Analytically, the two labels $(\xi,y)$ give **all** complete null images in either lens; their union is a three-dimensional sheet, not an open tube. Indeed $U\ge1$ in (10) and $U\ge\kappa$ in (12), so a finite interval of flat affine parameter costs finite physical affine length. Completeness requires an entire straight flat line. Bounded $v$ forces constant $v$, hence constant $\xi,y$ by nullity. Since $h_+\to0$ as $s\to+\infty$ and $h_-\to0$ as $s\to-\infty$, this constant is zero. The remaining restriction is exactly $\xi<\log2$. No uniform upper bound on $U$ over the lens was used.

### 3.2. The AdS corner: a cut needed for the sign (A07h.1)

For $\alpha=0$, $\beta<0$, take

$$
\begin{aligned}
L&=\sqrt{-2\beta},\quad T_0(\xi)=\theta(\xi-\log2),\quad \xi_*=1+\log2,\\
B_0(\xi)&=1+L^{-1}\int_\xi^{\xi_*}(1-T_0(\xi_{\rm int}))\,d\xi_{\rm int},\qquad U=h+B_0\ge1 .
\end{aligned}\tag{10}
$$

Equation (9) is $-2\int h'^2 ds$ independently of transverse offset. In (8), $R=6UB_0''-12B_0'^2$ and

$$
M=(UB_0''-3B_0'^2)I+2U(B_0''\partial_\xi\otimes d\xi-h''\partial_v\otimes ds).
$$

The last summand in parentheses squares to zero and annihilates the transverse projector. With $m_B=UB_0''-3B_0'^2$, the mixed polynomial in §1 acts on the nilpotent part with multiplier $1+\beta(2m_B-2R/3)$, and on the transverse difference with multiplier $1+\beta(2m_B+2UB_0''-2R/3)$. Lowering the index gives

$$
D(n,n)=-4\beta h''B_0''(n^s)^2+
\frac{2+4\beta B_0'^2}{U}[h''(n^s)^2+B_0''(n^\xi)^2]. \tag{11}
$$

For $\xi<\log2$ we have $B_0'=-1/L$, $B_0''=0$, and both terms vanish. In fact $D=3g/(2L^2)$, with **negative** observer density. Elsewhere in the lens $h''=0$, $B_0''=T_0'/L\ge0$, and $2+4\beta B_0'^2=2[1-(1-T_0)^2]\ge0$. This proves NEC. On the static side put $p_\xi=D^\xi{}_\xi=3B_0'^2+3\beta B_0'^4$ and $N_\xi=p_\xi-D^y{}_y=2UB_0''(1-L^2B_0'^2)$. Then $\partial_\xi p_\xi=3(B_0'/U)N_\xi$, proving conservation there; the constant metric multiple is conserved on the wave side. Smoothness covers the interfaces.

Crossing a cap does not itself destroy NEC. The larger open domain $\{\xi<\log2\}\cup\{|s|>1\}$ with unrestricted $v,y$ preserves it by (11), but is not globally hyperbolic. Points $(s,v,\xi,y)=(0,0,\xi_j,0)$ with $0<\xi_j\uparrow\log2$ lie by straight timelike segments in the diamond from $(-1/2,-1,0,0)$ to $(1/2,1,0,0)$ and have no limit there. On the other hand, at $s=0$ and **every** $\xi>\log2$, (11) gives

$$
D(\partial_s,\partial_s)=h''(0)[2L^2 B_0''+2(1-L^2 B_0'^2)/U]<0.
$$

Indeed $h''(0)=-2/e$ and $T_0>0$. The full smooth continuation loses NEC immediately across this central cut.

The full domain is globally hyperbolic by conformal equivalence to Minkowski space. Its $v=0$ lines at **every** finite transverse offset are still complete and achronal, with the same integral, even though the sign required of $D$ fails. The local horizon continuation in §3.4 does not establish achronality in a further spacetime. Nor does the failure of this continuation give a general WEC obstruction at these coefficients.

### 3.3. The shifted cosh wave: no cut needed for the sign (A07l)

For the third row set

$$
\kappa^2=(4\alpha+2\beta)^{-1},\quad \kappa>0,\quad
\chi=\xi+h(s),\quad \ell=d\chi,\quad U=\kappa\cosh\chi,\quad
Z_D=U^2,\quad b_D=\kappa^2,\quad t_D=\tanh\chi . \tag{12}
$$

The term “de Sitter wave” labels the project, not a claim of constant de Sitter curvature. The full profile is smooth and strictly positive for all finite coordinates. Now $U_s=\kappa\sinh(\xi+h)h'$; even when $\xi+h$ vanishes somewhere, it cannot vanish throughout an interval where $h$ varies. Thus (9) still holds, but its magnitude depends on $\xi$.

**Reduction.** Use $\eta^{-1}(\ell,\ell)=1$, $\eta^{-1}(\ell,ds)=\eta^{-1}(ds,ds)=0$. In symmetric tensor expressions write $\ell^2=\ell\otimes\ell$ and likewise for $ds^2$. Since $U_{ab}/U=\ell_a\ell_b+t_D h''(ds)_a(ds)_b$, equation (8) gives

$$
\mathrm{Ric}=(3b_D-2Z_D)g+2\ell^2+2t_D h''ds^2,\qquad
R=12b_D-6Z_D. \tag{13}
$$

For a function of $\chi$ alone the Hessian, by (8), is

$$
\nabla^2 R=(R_{\chi\chi}+2t_D R_\chi)\ell^2+
R_\chi h''ds^2-t_D R_\chi\eta,\qquad
R_\chi=-12Z_D t_D,\quad R_{\chi\chi}=12b_D-24Z_D .
$$

Thus $\Box R=-12b_D Z_D$. To square $M$ in §1, the raised $\ell^2$ squares to $Z_D$ times itself and annihilates the raised $ds^2$, which squares to zero. The coefficient of $ds^2$ in $D$ reduces to $2t_D h''[1-(4\alpha+2\beta)b_D]=0$. With $\delta=\beta-3\alpha$ the remaining components are

$$
\begin{aligned}
D&=N_D\ell^2-\rho_D g,\\
N_D&=4\delta Z_D+12\alpha b_D,\\
\rho_D&=\delta Z_D^2-6\alpha b_D Z_D+3(4\alpha+\beta)b_D^2 .
\end{aligned}\tag{14}
$$

For a conservation check, $\Box\chi=-2Z_D t_D$ and $\nabla^a\chi\,\nabla_a\ell=\tfrac12 dZ_D$, so $\nabla^aD_{ab}=0$ is precisely $d\rho_D=Z_D\,dN_D-\tfrac12 N_D\,dZ_D$.

**Signs.** The hypotheses imply $\delta>0$: $0<\beta\le3\alpha$ would give $\beta^2+\alpha\beta\le12\alpha^2<15\alpha^2$. Hence $N_D>0$ and

$$
\delta\rho_D=(\delta Z_D-3\alpha b_D)^2+
3b_D^2(\beta^2+\alpha\beta-15\alpha^2)\ge0. \tag{15}
$$

This proves WEC, including equality in the coefficient bound, on **all** of $\mathbb R^4$ in the Minkowski coordinates, before (7). At the positive-$\alpha$ threshold the density can vanish at $Z_D=3\alpha b_D/\delta$. For $3<\beta/\alpha<(\sqrt{61}-1)/2$ that vertex is still attained and has negative density; a timelike vector orthogonal to $\ell$ detects it. This is a limit of this profile, not a general obstruction. The full domain is itself globally hyperbolic, with Cauchy time $t$, because the causal structure is Minkowski's. It has the complete achronal lines of (9) for every finite $\xi,y$ at $v=0$. It is the lens pullback, not this stronger domain statement, that appears in the root.

### 3.4. Extensions and transverse ends

Each lens is null incomplete: a ray varying $v$ at fixed $s,\xi,y$ hits a cap at finite affine distance since $U$ is constant on it. Both metrics continue smoothly there. Full conformal Minkowski space has no caps, but this does not imply null completeness.

In fact **no timelike observer in either lens** has infinite proper time both ways. On a future timelike path both $s,v$ increase strictly. If $s$ ranged from $-\infty$ to $+\infty$, the cap limits would require the past limit of $v$ to be nonnegative and the future limit nonpositive. Thus on at least one tail $s$ has finite variation. So does $v$, and the proper time there is at most $\sqrt{2\Delta s\Delta v}/\inf U$ by Cauchy–Schwarz. This applies to accelerated paths too; it is not an obstruction on the full domains.

* In (10) the negative transverse end has $U\sim-\xi/L$, and the positive end has $U=1+h(s)$. The flat null line $\xi=s,\ v=s/2,\ y=0$ costs finite affine length $\int U^{-2}ds$ toward $-\infty$. In its past tail $h=0$, so $Y_0=LB_0=\mathrm{const}-\xi$ gives the exact Poincaré AdS metric. The finite affine length here is not a scalar-curvature singularity. For example, in the AdS hyperboloid coordinates $W=L^2/Y_0$, $Z^\mu=L(t,z,y)/Y_0$, $W'=(Y_0^2-t^2+z^2+y^2)/Y_0$, one has $-WW'+\eta_{\mu\nu}Z^\mu Z^\nu=-L^2$ with induced metric from $-dW\,dW'+\eta_{\mu\nu}dZ^\mu dZ^\nu$. The ray limits to $W=0$, $Z^0=-L$, $Z^1=Z^2=0$ and finite $W'$. A small hyperboloid neighborhood on the $W>0$ side has $s=L(Z^0+Z^1)/W<-1$ and $\xi<\log2$, so one can continue locally across that horizon. This does not restore the lost global sign of (11).
* In (12) both ends have exponentially growing $U$. The same flat null line is incomplete at **both** ends, with $R\to-\infty$. In fact every finite-affine escape of a null geodesic in the full domain has this divergence. Its image is a straight Minkowski null line, extendible at any finite Minkowski parameter. With constant $\xi$, bounded $h$ makes its physical affine length infinite in each direction. Otherwise $|\xi|\to\infty$ and (13) applies. The formal name of the wave therefore does not imply regular de Sitter ends.

Thus on either full domain a two-sided complete null image has constant $\xi$ (a nonconstant one reaches the negative end). Apart from the $\partial_v$ generators, the possibilities are $dy/ds=m_y$, $dv/ds=m_y^2/2$ for arbitrary constant $m_y$ and arbitrary intercepts. All are achronal straight null images and complete since $U$ is bounded on each. For the $s$-changing lines (9) and, in the shifted case, (18) are unchanged with $d\lambda=U^{-2}ds$: $d\chi=h'ds$ at fixed $\xi$ and the metric terms drop out. The $\partial_v$ generators give zero contractions for (1) and, where applicable, (17).

**One end is not enough.** In (10) the opposite tail of the example above, $(s,v,\xi,y)=(s,s/2,s,0)$ for $s\ge2$, is a future-complete achronal null **ray** with changing $\xi$: $s>\xi_*$, so $U=1$ and $s$ is affine. It survives even on the open cut $s>1$. This cut has residual NEC by (11) with $h''=0$, and is globally hyperbolic: monotonicity of $s$ keeps ambient causal diamonds between its points inside, and strong causality is inherited. No two-sided complete line with changing $s$ survives there, since it would have to cover the whole flat line.

**Observer normalization.** Through one fixed incoming event ($s<-1$) of the full wave, vary $m_y$ at fixed $\xi$. For the clock of (9) the tangent and energy measured by $o_{\rm in}=U_{\rm in}\partial_t$ there are
$$
 k=U_{\rm in}^2(\partial_s+m_y\partial_y+\tfrac12m_y^2\partial_v),
 \qquad \mathcal E_{\rm in}=-g(k,o_{\rm in})
 =\tfrac12 U_{\rm in}(1+m_y^2)
$$
since $t=s/2+v$. Replacing $k$ by $k/\mathcal E_{\rm in}$ multiplies $d\lambda$ by $\mathcal E_{\rm in}$. Thus the unit-energy integral is the raw integral **divided once** by $\mathcal E_{\rm in}$. Its ratio to the untilted value, when nonzero, is $1/(1+m_y^2)$: there is no uniform nonzero magnitude even at fixed offset. This holds also with a fixed scalar weight along the image depending only on $s,\xi$. The extra slopes cannot stay inside the bounded-$v$ lens.

In either wave put $l_w=\partial_s+m_y\partial_y+(m_y^2/2)\partial_v$. With $d\hat\lambda=\mathcal E_{\rm in}U^{-2}ds$ the observer **field** $U\partial_t$ measures
$$
 \mathcal E=-g(U^2l_w/\mathcal E_{\rm in},U\partial_t)=U/U_{\rm in},
 \qquad
 \mathcal I_{\hat\lambda}[G]
 =-2\int_{\mathbb R}\left(\frac{d\log\mathcal E}{d\hat\lambda}\right)^2d\hat\lambda .
$$
Indeed the derivative is $UU_s/\mathcal E_{\rm in}$, giving (9) divided by $\mathcal E_{\rm in}$. The frequency returns to its incident value even though the integral is negative. These are local comparisons at successive events, not measurements by one freely falling observer or a point-dependent rescaling of an affine tangent. The separate [timelike shooting problem](../../logs/20261230T140002Z.md#checks-on-the-incoming-analytical-leads) selects an orbit in the **full** shifted wave and tests $G$ on its unit velocity at the pulse center. It does not measure this frequency or an affine average. We use neither a projected trapping estimate outside its strip nor a numerical transition for that orbit.

**Regularity of possible extensions (analytic argument).** An isometric embedding **onto a proper open subset** of a connected $C^2$ Lorentzian spacetime of the same dimension would allow a null geodesic segment to leave the subset at finite affine parameter. No properness of the map is assumed. Indeed, reachability by finite broken null geodesics is an equivalence relation with open classes: near each point choose four independent null directions in a local orthonormal frame, then compose the four short geodesic steps with signed affine times. The connection is $C^1$, so the map of step times to endpoints is $C^1$. Its derivative at zero has those directions as columns, and the inverse function theorem gives a neighborhood. Connectedness gives one class. On a finite chain from inside to outside take the first exit; the last interior segment is the required null geodesic.

Consequently the null-complete full-slice extension of §2 has no such extension, and neither does the full domain of (12), since its escaping segment would have divergent scalar curvature at a regular point. The latter is **$C^2$-inextendible but null incomplete**. None of the original charts is inextendible.

**Timelike escape in the full shifted wave.** Start at $z=0$, $s=t>1$, $\xi>0$ with zero $z,y$ momenta. In this static region $U=\kappa\cosh\xi$. With dots denoting proper-time derivatives in $\tau_g$, translation symmetry keeps $z,y$ fixed and $\mathcal E_g=\dot t/U^2$ constant. Choose $\mathcal E_g>1/\kappa$ and the outgoing unit timelike tangent. Normalization gives
$$
 \dot\xi=U\sqrt{\mathcal E_g^2U^2-1},\qquad
 \Delta\tau_g=\int_{\xi_{\rm start}}^\infty
 \frac{d\xi}{U\sqrt{\mathcal E_g^2U^2-1}}<\infty .
$$
Indeed $\dot s=\dot t>0$ keeps the geodesic in the static region, the positive branch never turns, and the integrand is asymptotic to $4e^{-2\xi}/(\mathcal E_g\kappa^2)$. The escape has $R\to-\infty$ by (13), not a regular cap exit. Thus the timelike-completeness hypothesis of [12, Theorem 1] **fails** here. Neither this failure nor the broken-null argument decides $C^0$-extendibility of the full wave.

### 3.5. What a globally hyperbolic cut must retain

**Proposition (fixed profiles, analytic).** Let $\mathcal O_w$ be an open globally hyperbolic subdomain of the full conformal Minkowski space of (10) or (12), with the metric unchanged. If it contains a two-sided complete null geodesic with changing $s$, then for **every compact interval** of $\xi$ its projection onto $(s,\xi)$ contains that entire interval at each sufficiently large $|s|$. In particular the static transition of (10) cannot be removed, nor can either high-curvature end of (12). The conclusion concerns points of the domain, not the range along a single geodesic.

**Diamond argument.** If two points are joined by a future causal path **inside** $\mathcal O_w$, their whole flat causal diamond lies inside. Indeed, take any point of the flat diamond and the two straight causal legs through it. Parametrize this route and the original one by the same Minkowski time, discarding any pauses. Interpolate their spatial coordinates linearly at each time. The unit speed *bound* is convex, so all interpolants are future causal in the ambient space. Parameters for which the entire path is inside form an open subset of $[0,1]$ by openness and compactness of the time interval. They form a closed subset too: such paths lie in the one **intrinsic** causal diamond of the endpoints, compact by global hyperbolicity and therefore closed in the Hausdorff ambient space. Every point of a limiting path belongs to that compact set. Connectedness proves the assertion. We have not assumed causal convexity for pairs without an intrinsic route.

By the positive lower bound on $U$ a two-sided complete image in a cut must still be an entire flat line: neither end can stop at finite flat parameter. Nonconstant $\xi$ would then reach $-\infty$ at one end, at finite physical affine cost by §3.4. For a line $y=y_0+m_y s$, $v=v_0+m_y^2s/2$, set
$$
 y'=y-y_0-m_y s,\qquad
 v'=v-v_0-m_y(y-y_0)+m_y^2s/2 .
$$
This preserves $\eta,s,\xi$ and hence $U$, sending the line to $y'=v'=0,\ \xi=\xi_0$. Use the primed coordinates, suppressing primes. Openness gives a short segment $|v|\le\varepsilon_w$ at $s=y=0,\ \xi=\xi_0$ with $\varepsilon_w>0$. For every $a_w>0$ follow the line from $s=-2a_w$ to zero and then that segment to $v=\varepsilon_w$. In $(s,v,\xi,y)$ order the diamond contains
$$
 (-a_w,\varepsilon_w/2,\xi_0+\Delta\xi,0),
 \qquad |\Delta\xi|\le\sqrt{a_w\varepsilon_w}.
$$
Each leg has squared displacement $-a_w\varepsilon_w+(\Delta\xi)^2\le0$. Starting at $v=-\varepsilon_w$ and following the line to $s=2a_w$ gives the same interval at $s=a_w,\ v=-\varepsilon_w/2$. These are actual transverse segments, of unbounded width as $a_w$ increases. Taking $a_w>1$ puts them outside the pulse. This proves the proposition, including tilted lines.

**Additional restriction for (10).** If $D$ obeys NEC on $\mathcal O_w$, each retained changing-$s$ line must have $\xi<\log2$ by (11) at zero and openness. In fact the **union** of all such complete lines is achronal in $\mathcal O_w$. Suppose a timelike path inside joined a point on one to a point on another. Denote its endpoint differences by $\Delta s,\Delta v,\Delta y$ and the two offsets by $\xi_1,\xi_2$. Then
$$
 d_{\rm spare}=\Delta v-\frac{(\Delta y)^2}{2\Delta s}>0
$$
by flat timelike separation. Extend the route back along the first line to $s=-a_w$ and forward along the second to $s=a_w$, for arbitrarily large $a_w$. Keep $y(s)$ linear between the original endpoints and equal to the respective lines outside that interval. Of the total $v$ increment, $\tfrac12\int_{-a_w}^{a_w}(dy/ds)^2ds$ uses all but $d_{\rm spare}$, because each line has $dv/ds=m_y^2/2$ with its own slope. Instead of the original $\xi$ path, interpolate linearly from $\xi_1$ to any fixed $\xi_{\rm bad}>\log2$ at $s=0$ and then linearly to $\xi_2$. This costs
$$
 \tfrac12\int_{-a_w}^{a_w}(d\xi/ds)^2ds
 =\frac{(\xi_{\rm bad}-\xi_1)^2+(\xi_{\rm bad}-\xi_2)^2}{2a_w}<d_{\rm spare}
$$
for large $a_w$. Choosing $dv/ds$ to be half the sum of the squared transverse speeds plus the remaining increment spread uniformly gives a flat causal route with the **extended** endpoints. The diamond argument puts its forbidden central point inside, a contradiction. Since every open ball contains timelike related points, not even a family with varying slopes can fill an open set. This is compatible with the sheet in §3.1. The assertion does not concern $\partial_v$ lines, whose total contraction is zero.

In fact the union lies **locally in one null plane**. Rotate a reference line as above. Around any point on it choose two nearby events in the cut timelike before and after that point, and take a small neighborhood between them in the intrinsic chronological sense. Any event there with $v>0$ is timelike from a sufficiently early reference-line point in flat space. The latter has an internal route along the line and on to the upper neighbor. Its diamond therefore puts the two timelike legs through the event inside the cut. By achronality the event cannot lie on another retained line. Use the lower neighbor for $v<0$. A retained line meeting this neighborhood thus has $v=0$ on a segment and hence everywhere, with zero rotated slope. The offsets need not agree. Second countability gives a countable cover by such neighborhoods, not a proof of one global supporting plane.

**Sharp aperture for (10).** Put $\xi_c=\log2$, $s_c=3^{-1/4}$. In (11) the coefficient of $h''(n^s)^2$ is strictly positive for $\xi>\xi_c$, zero otherwise, and the transverse term is nonnegative. Since $h''=2(3s^4-1)h/(1-s^2)^4$ inside the pulse, NEC fails exactly at $|s|<s_c,\ \xi>\xi_c$ (test $\partial_s$). An open NEC cut must avoid the closure of this region, though the boundary itself passes the pointwise test.

In the rotated coordinates of a retained line $\gamma$ at $\xi_0<\xi_c$, any $(s,v,\xi,y)\in I^+_{\mathcal O_w}(\gamma)$ has $v>0$ and, for $s\ge-s_c$, must satisfy
$$
 \xi<\xi_c,\qquad 2v(s+s_c)<(\xi_c-\xi)^2 .
$$
At $s=-s_c$ this follows from the closure restriction. For $s>-s_c$, if $2v(s+s_c)>(\xi_c-\xi)_+^2$, a forbidden point with the same $y$, $s$ coordinate just above $-s_c$, $\xi$ coordinate just inside the nearest forbidden transverse range and small positive $v$ lies strictly before the event. It lies strictly after a sufficiently early point of $\gamma$ since the available $s$ span is unbounded. The extended endpoints already have an internal route by the chronological hypothesis, contradicting the diamond argument. Equality is excluded by slightly increasing $v$ in the open chronological future. Reflect $(s,v)$ for the past.

Both envelopes are sharp on a **single** cut. In the ambient flat coordinates remove the causal future and past of
$$
 K_w=\{(s,0,\xi,y): |s|\le s_c,\ \xi\ge\xi_c\}
$$
and take the component containing $\gamma$. The two causal sets are closed: for converging endpoints the source $s,v$ are bounded and causality bounds the transverse displacement, giving a converging source subsequence in $K_w$. The complement is causally convex by transitivity; ambient compact diamonds and strong causality give global hyperbolicity on each component. Equal $v$ forces equal transverse position on a causal path, so $\gamma$ survives. Vertical null segments remove the entire forbidden region. For $v>0$ only the future of $K_w$ matters: the maximum available $s$ span is $s+s_c$ and the minimum squared transverse cost is $(\xi_c-\xi)_+^2$ if $s\ge-s_c$; there is no source for $s<-s_c$. Every surviving positive-$v$ event is timelike from a sufficiently early point of $\gamma$, hence in the same component by causal convexity. The past is symmetric.

In particular at $s=y=0,\ \xi=\xi_0$ the **connected** $v$ interval containing zero has width at most $(\xi_c-\xi_0)^2/s_c$, attained by this cut. Each nonzero height in that interval is chronologically related to the line: follow two nonparallel null legs and round the corner inside the open set. The axis width $3^{1/4}\log^2 2$ is a coordinate width, not proper length or the width of (6). These bounds concern the chronological regions, not disconnected pieces of an arbitrary fibre.

Any **proper** open cut still has finite affine exits by §3.4 applied in its smooth ambient space, while both full spaces are themselves null incomplete. These are not obstructions to changing the metric or gluing in a different region. No state on an arbitrary cut is inferred from this argument.

## 4. Energy conditions and scales

### 4.1. Global signs and possible matter

Entries are in order NEC/WEC/DEC/SEC. A failure means at least one point and direction. DEC asks for future causal or zero energy flux for future timelike observers; SEC tests the trace-reversed tensor on timelike vectors. The DEC and SEC tests are analytic additions.

| Chart | $G$ | $Q$ | $D$ |
|---|---|---|---|
| Throat (2), planar and full slices | no/no/no/no | no/no/no/no | yes/yes/iff $r\ge r_*$ /no |
| AdS corner lens (10), also the larger sign-preserving domain of §3.2 | no/no/no/no | no/no/no/no | yes/no/no/no |
| AdS corner (10), full conformal domain | no/no/no/no | no/no/no/no | no/no/no/no |
| Shifted cosh lens (12), also its full domain | no/no/no/no | no/no/no/no | yes/yes/no/no |

On each original chart a negative total average and residual NEC give $Q(k,k)\le G(k,k)<0$ somewhere, excluding all four conditions for both $G$ and $Q$ (SEC implies NEC by a timelike limit). These failures persist in every enlargement; the full corner loses even residual NEC by (11). For a residual with density $\rho$ and principal pressures $(p_\perp,-\rho,-\rho)$ satisfying WEC, DEC is equivalent to $p_\perp\le\rho$ and SEC to $p_\perp\ge\rho$.

* In (3) these variables are $E,p$. For every fixed $r$, $\widehat E$ grows cubically and $\widehat p$ quadratically in the tail, excluding SEC. The DEC maximum is off center, as shown below.
* In (10) the negative wave density rules out WEC and DEC. Static SEC requires $2p_\xi\ge N_\xi$. As $\xi\uparrow\xi_*$, $B_0''/B_0'^2\to\infty$ by the explicit step, so this fails. These points are in the lens for $s>3/2$ and suitable $v<0$.
* In (14) the principal pressure is $p_\perp=Z_D N_D-\rho_D$. At $\chi=0$, $Z_DN_D-2\rho_D=-(4\beta+6\alpha)b_D^2<0$, excluding SEC. As $\xi\to-\infty$ the same difference grows as $2\delta Z_D^2>0$, excluding DEC. Both tests are available inside the lens.

These residual tests persist on the cuts of §3.5. For (10), if NEC survives then the retained line sees the negative density, and a forced static segment crosses the SEC failure next to $\xi_*$. For (12) the segments include $\chi=0$ and arbitrarily large $|\chi|$. The negative total on the retained line excludes all four conditions for $G$ and, when residual NEC holds, for $Q$ as well.

**Why the qualifier on $Q$ matters.** Keep the metric (10) but reflect the **cut only**: evaluate the cap graphs (6) at $\xi_*+\xi_c-\xi$. Flat reflection preserves the causal argument of §3.1. The new lens requires $\xi>\xi_*$ during $|s|\le1$, so $B_0=1$ there and (8), (11) give $G=D=2h''ds^2/U$, $Q=0$. At every fixed $\xi>\xi_*,y$ the $v=0$ line is complete and achronal with negative integral (9). Both $G$ and $D$ therefore fail all four global conditions. Off the pulse, subtracting the static entries of §3.2 from $G$ gives
$$
 Q^\xi{}_\xi=\tfrac32 L^2 B_0'^4,\qquad
 Q^\xi{}_\xi-Q^y{}_y=2L^2 U B_0'^2 B_0''\ge0 .
$$
Thus $Q$ **passes NEC** on the reflected cut. Its density is negative on the linear side, excluding WEC and DEC; the difference exceeds twice the pressure near $\xi_*$ since $B_0''/B_0'^2\to\infty$, excluding SEC. Both static regions occur in the tails. This is a countertest to dropping residual NEC, not another witness for §1.

**Sharp throat DEC test (analytic, not a root clause).** By (4) and $p>0$ it remains to check $E-p\ge0$. An independent way to collect the difference is to differentiate the pressure alone: $K=w'/Z$ and conservation give $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\,d\widehat p/dw$, also at zero by continuity. Hence

$$
\begin{aligned}
\widehat E-\widehat p&=4S(1+w)[r-d_*(w)],&
d_*(w)&=1-\frac{e^{2w}P_*+Q_*}{128(1+w)},\\
P_*&=248w^3+492w^2-262w-407,&
Q_*&=-384w^3-1088w^2-352w+368 .
\end{aligned}
$$

Thus $r_*=\max_{w\ge0}d_*(w)$, with equality allowed. The neck alone gives $4(r-1)-39/32$ for the normalized difference, whereas $w=1/2$ gives $-12+(6r-10)/e$. For example $r=2$ passes the first test and fails the second. To locate the true maximum, differentiate:

$$
\begin{aligned}
A_*&=-128(1+w)^2d_*'=e^{2w}C_*-D_*,\\
C_*&=496w^4+1976w^3+1696w^2-354w-669,\\
D_*&=768w^3+2240w^2+2176w+720 .
\end{aligned}
$$

The first four Taylor coefficients of $A_*$ are $-1389,-3868,-2590,3000$. For degree $j\ge4$ the coefficient times $j!/2^j$ is at least $424j(j-1)-177j-669>0$, dropping positive cubic and quartic contributions. Hence $A_*/w^2$ increases strictly from $-\infty$ to $+\infty$ for $w>0$. Its unique zero is the maximizer.

Here is a rational enclosure, not a sampled extremum. Set $l_*=0.7294867957$, $u_*=0.7294867958$, $T_{20}(w)=\sum_{j=0}^{20}(2w)^j/j!$ and $T_+(w)=T_{20}(w)+(16/210)(2w)^{20}/20!$. These bound $e^{2w}$ below and above on that interval: the first omitted ratio is at most $1.46/21$, the following ones at most $1.46/22$. Substitution in $C_*[T_{20},T_+]-D_*$ at the two endpoints ($C_*>0$) gives respectively $(-9,-8)10^{-8}$ and $(2.60,2.61)10^{-6}$ as enclosing intervals. Both $P_*,Q_*$ are negative there, the former increasing and the latter decreasing. The following bounds give the quoted decimals by rational arithmetic:

$$
8.450481829<
1+\frac{-T_{20}(l_*)P_*(u_*)-Q_*(l_*)}{128(1+u_*)}
\le r_*\le
1+\frac{-T_+(u_*)P_*(l_*)-Q_*(u_*)}{128(1+l_*)}
<8.450481834 .
$$

**A restricted matter test.** For (3) one can reconstruct a minimally coupled canonical scalar with $\psi'(x)=g_1=\sqrt{E+p}>0$ and $\mathcal V(\psi(x))=(E-p)/2$. Conservation yields $\psi''+3K\psi'=\mathcal V_{,\psi}$. The potential is smooth on the attained open interval, but at its two finite endpoints it admits a $C^2$ and **no $C^3$** continuation.

Indeed, fix $r$ and let $u_T=\mu x\to+\infty$. The leading cubic in (4) gives
$$
g_1=\mu^2\sqrt{31A/4}\,e^{-w}w^{-1/2}(1+O(w^{-1})),\quad
L_T=-1-\frac1{2w}+O(w^{-2}),\quad K_T=\frac1w+O(w^{-2}).
$$
Here $L_T,K_T$ are the logarithmic derivatives of $g_1,b$ in $u_T$. After removing the leading factor the expression for $g_1$ is analytic in $1/w,S$ near zero; $w_{u_T}=\sqrt{1-S}$, so both logarithmic derivatives have derivatives $O(w^{-2})$. The field gap $\psi_+-\psi\sim g_1/\mu$ follows by integration or l'Hôpital. Differentiating $\mathcal V_{,\psi}=\mu g_1(L_T+3K_T)$ gives
$$
\mathcal V_{,\psi\psi}/\mu^2
=L_T^2+\partial_{u_T}L_T+3K_T L_T+3\partial_{u_T}K_T
=1-2/w+O(w^{-2}).
$$
Reflect $x$ for the other end. Both $\mathcal V$ and $\mathcal V_{,\psi}$ tend to zero, so attaching $\mu^2(\psi-\psi_\pm)^2/2$ outside matches through order two. The difference quotient of the second derivative diverges in magnitude since $1/w$ dominates the field gap. For a single canonical scalar the rank-one part $(E+p)dx^2$ fixes the gradient up to sign, so translating or reflecting the field cannot cure this defect.

For (14) take $d\psi/d\chi=\sqrt{N_D}$; conservation implies the scalar equation since $d\psi$ never vanishes. Now

$$
\mathcal V=\rho_D-Z_D N_D/2
=-\delta Z_D^2-12\alpha b_D Z_D+3(4\alpha+\beta)b_D^2 .
$$

With $\psi(0)=0$, integration of $\sqrt{N_D}\sim2\sqrt\delta\,\kappa\cosh\chi$ gives $\psi\sim2\sqrt\delta\,\operatorname{sgn}(\chi)\sqrt{Z_D}$ at the two ends. Thus the field covers $\mathbb R$ and $\mathcal V\sim-\psi^4/(16\delta)$ is unbounded below. Restoring physical units as in §4.3,
$$
\Phi=\frac{\psi}{\sqrt{8\pi G_{\rm N}}},\qquad
V_{\rm phys}(\Phi)=\frac{\mathcal V(\sqrt{8\pi G_{\rm N}}\Phi)}{8\pi G_{\rm N}}
\sim-\frac{\pi G_{\rm N}}{2\delta}\Phi^4 .
$$
For the scalar counts of (17), $\delta=\beta$ at $\alpha=0$ and $\delta=\beta/4$ at $\beta=4\alpha>0$. The dimensionless coefficients of $\Phi^4$ are respectively $-180\pi^2/n_0$ and $-720\pi^2/n_0$. No continuation can repair this tail. These inverse classical sources realize $D$ alone, not the conformal quantum fields of (17); no stability is inferred.

For (10) a **single** smooth canonical scalar with a smooth potential obeying its Klein–Gordon equation cannot supply the whole residual. In a neighborhood spanning $\xi_*$ at $s>3/2$ inside the lens, null directions tangent to constant $\xi$ have zero residual contraction. Their contractions with $d\psi$ must vanish since a canonical null stress is a square. They span the tangent three-plane, hence locally $\psi=\psi(\xi)$. In the flat tail the entire gradient vanishes and the constant value is critical for $\mathcal V$. The regular equation $B_0^2\psi''-2B_0 B_0'\psi'=\mathcal V'(\psi)$ with that value and zero derivative at $\xi_*$ has only the constant continuation locally, contradicting $N_\xi>0$ immediately to the left. This excludes neither more general matter nor other metrics at those coefficients.

### 4.2. Effective factors, amplitudes and derivatives

The restricted Schouten test used in the companion results requires $\mathcal P=(\mathrm{Ric}-Rg/6)/2=\nu g+d_0\,\omega^2$ at each point for a covector $\omega$. Then $F=f-4\beta\nu$ and $D(n,n)=F R_{nn}-(\nabla^2 f)(n,n)$ by (1). This definition does not divide by $R_{nn}$. It is not a propagator, ghost or stability test.

**Throat.** Here $\nu=-X/2$, so

$$
f=1-16(Z-1)S/Z^2,\qquad F=1-16(Z-1+r)S/Z^2 .
$$

Both minima occur at the throat by differentiation: $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Both tend to one, hence change sign. We have $R(0)=-32/(3A)$, $|\beta R^x{}_x(0)|=16r$, $R''(0)=16\mu^4/9$ in proper distance and width $\mu^{-1}=\sqrt{A/8}$. Thus $A|R''(0)/R(0)|=32/3$, or $32r/3$ with the larger coefficient $B_*$.

**AdS corner.** Here $f=1$ and $F=1-L^2B_0'^2$ on the lens, minimum zero. On the wave $R=-12/L^2$ and all mixed Ricci eigenvalues are $-3/L^2$, so $|\beta\lambda_{\rm Ric}|=3/2$. The spectrum misses the null term. The pulse has $h(0)=e^{-1}$, $h''(0)=-2/e$; its half-width and the transverse step width are one chart unit. In the unit frame $e_0=U\partial_t$ the pulse contributes $W_0=2Uh''$ to $\mathrm{Ric}(e_0,e_0)$, unbounded as $\xi\to-\infty$ at $s=0$. There $e_0(e_0 W_0)/W_0=6U^2-2U/e$ in inverse squared chart units. This is a frame-component rate, not an invariant norm. The local sampling length for one coordinate unit scales as $1/U$.

**Shifted cosh.** Here $f=1-4\alpha b_D+2\alpha Z_D$ has minimum $1-2\alpha b_D$. In (13) the mixed eigenvalues are $3b_D$ and $3b_D-2Z_D$ (triple). For $t_D h''\ne0$ the Schouten tensor is a metric multiple plus **two** independent terms $\ell^2+t_D h''ds^2$. No other metric multiple leaves rank at most one: the triple eigenvalue fixes that multiple. Thus no global scalar $F$ of the restricted kind exists. Instead the algebraic part $D+\nabla^2 f$ has two null-contraction factors:

$$
(D+\nabla^2 f)(n,n)=2F_\ell\,\ell(n)^2+2F_s t_D h''(n^s)^2,\qquad
F_\ell=f+2\beta(Z_D-b_D),\quad F_s=f-2\beta b_D=2\alpha Z_D .
$$

Their algebraic minima are $1-2\alpha b_D$ and $2\alpha b_D$, respectively, at $Z_D=b_D$ (continue the coefficients through zero contractions). In particular $F_s=0$ for $\alpha=0$. The transverse proper scale near $\chi=0$ is $\kappa^{-1}$ per chart unit. At the ends $|\nabla R|/|R|=12 Z_D^{3/2}|t_D|/|12b_D-6Z_D|\sim2\sqrt{Z_D}$, using the spacelike norm away from zeros of $R$. The spectrum itself is unbounded there.

**Joint test.** We borrow the amplitude ceiling from [flat FRW rigidity, theorem and (4)](flat-frw-rigidity.md#L100-L112), not as a cutoff from Graham and Olum [6, pp. 2–3, Condition 1]. We add a separate numerical derivative tolerance and require, everywhere and simultaneously,
$$
c\le9/11,\qquad
B_*|(\nabla^2R)(e_i,e_j)|\le10^{-2}|R|\quad\text{for every }i,j,\qquad
B_*=\max(|\alpha|,|\beta|).
$$
Use the diagonal orthonormal frame of (2) and the $U$-scaled Cartesian frame of the waves. This component test corresponds to relative second-derivative lengths at least $10\sqrt{B_*}$ where defined, and requires a zero Hessian at zeros of $R$. It is not a boost-independent curvature norm.

The throat fails both tests at $x=0$. For (12) the simple amplitude $3\beta b_D>9/11$ is equivalent to $5\beta>12\alpha$, implied by $\beta>3\alpha$. The derivative test also fails **at every event**. Indeed $B_*=\beta$, $y_D=Z_D/b_D\ge1$, $R=6b_D(2-y_D)$, and §3.3 gives $(\nabla^2 R)(U\partial_\xi,U\partial_\xi)=Z_D(24b_D-36Z_D)$. For $y_D\ne2$ the relative cost is
$$
\frac{\beta|(\nabla^2 R)(U\partial_\xi,U\partial_\xi)|}{|R|}
=2\beta b_D\frac{y_D(3y_D-2)}{|2-y_D|}
\ge 2\beta b_D>\frac35 ,
$$
since $3y_D-2\ge|2-y_D|$ and $\beta>3\alpha$.

Changing frames cannot restore the test. In **any** orthonormal frame the absolute trace is at most four times the largest absolute diagonal entry. Using $\Box R=-12b_D^2 y_D$ from §3.3 gives, for $y_D\ne2$,
$$
\frac{\beta\max_i|(\nabla^2R)(e_i,e_i)|}{|R|}
\ge\frac{\beta|\Box R|}{4|R|}
=\frac{\beta b_D}{2}\frac{y_D}{|2-y_D|}
\ge\frac{\beta b_D}{2}>\frac3{20}.
$$
At $y_D=2$ the transverse entry is $-96b_D^2$ and the trace is $-24b_D^2$, so the zero rule fails in every frame as well. This obstruction needs no line or global hyperbolicity; §3.5 is needed to force both unbounded ends in a cut.

In (10) the AdS pulse fails the spectral test but has constant $R$; the frame rate above is not a derivative of $R$. The **static transition** defeats the Hessian test by itself. Fix $s>3/2$. For all $\log2\le\xi\le\xi_*$ one can take $v$ at the cap midpoint; the components are independent of $v$. In the static metric $B_0\partial_\xi$ is a geodesic unit field by (8), so with $d\varrho=d\xi/B_0$ its Hessian component is
$$
R_{\varrho\varrho}=B_0^2R_{\xi\xi}+B_0B_0'R_\xi .
$$
This is a component at each point, not a second derivative along a moving cap. Any uniform $|R_{\varrho\varrho}|\le C_1|R|$ with finite $C_1$ would propagate the flat-end data $R=R_\varrho=0$ backwards across the finite interval: integrate the pair $(R_\varrho,R_{\varrho\varrho})$ and apply Grönwall to $|R|+|R_\varrho|$. But $R=-12/L^2$ at $\log2$.

More explicitly, set $\epsilon=\xi_*-\xi\downarrow0$. Then $1-T_0=e^{-1/\epsilon}$ times a smooth factor tending to $e$. Since $B_0'=-(1-T_0)/L$, $R=6B_0B_0''-12B_0'^2$ is $e^{-1/\epsilon}\epsilon^{-2}$ times a smooth factor tending to $6e/L$. Differentiation gives $R_{\varrho\varrho}/R\sim\epsilon^{-4}$ in chart units. This is a property of this join, not of every corner metric.

In fact **no frame field** can restore either remaining global test on the Hessian. At the neck of (2), $K=0$ gives $\Box R=R''$, so in every orthonormal frame
$$
 B_*\max_i|(\nabla^2 R)(e_i,e_i)|/|R|\ \ge\ B_*|\Box R|/(4|R|)=8r/3 .
$$
On the static side of (10), the trace from (8) is $\Box R=B_0^2R_{\xi\xi}-2B_0B_0'R_\xi$. The same smooth factor above gives $R_\xi/R\sim-\epsilon^{-2}$ and $R_{\xi\xi}/R\sim\epsilon^{-4}$, hence $\Box R/R\sim\epsilon^{-4}$. The lower bound $B_*|\Box R|/(4|R|)$ diverges on approach to the join, not at the flat endpoint itself. These are failures **somewhere in every frame**, not the every-event assertion for (12).

**Consequences of §3.5.** For (10), a single forced static segment can run from below $\log2$ to beyond $\xi_*$. It contains the $3/2$ spectral amplitude, the zero of $F$ on the AdS side and the divergent relative Hessian on the transition. By openness the cut contains a neighborhood of the flat join, so the single-scalar uniqueness obstruction in §4.1 persists. This does not require arbitrarily large frame components **during** the pulse in every cut. For (12), the segments have $\chi=\xi$ and cover every finite value, including $Z_D=2b_D$ and the minima of the algebraic factors. Along sequences in either direction $R\to-\infty$, the relative derivative length shrinks to zero and the reconstructed potential tends to $-\infty$. Restricting to a globally hyperbolic neighborhood of a favorable complete line cannot remove these failures; the proof does not require that a particular escaping ray of the full space survive.

Thus each example fails both tests. Relaxing the derivative tolerance cannot rescue the joint test at this ceiling. Conversely, even passing the named scalar-Hessian diagnostic would not bound boosted components, derivatives of the full curvature tensor or higher orders of an effective expansion: on the AdS pulse $\nabla^2 R=0$ despite the varying null block. No general derivative-only exclusion follows.

### 4.3. Field dictionary and Planck scales

Restore gravitational units by dividing curvature-normalized stress by $8\pi G_{\rm N}$. Set the speed of light and $\hbar$ to one, $\ell_P^2=G_{\rm N}$. In conformally flat metrics $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$, with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$. In the prescription of Carlson et al. [5, pp. 12–13, (2.5), (2.7)–(2.15)], for counts $(n_0,n_D,n_1)$ of real conformal scalars, Dirac fields and vectors, the local coefficients are

$$
\frac{\alpha}{\ell_P^2}=\frac{n_0+6n_D+12n_1}{360\pi}-48\pi\alpha_0,\qquad
\frac{\beta}{\ell_P^2}=\frac{n_0+11n_D+62n_1}{360\pi}. \tag{16}
$$

Their $+\alpha_0H^{(1)}$ is on the stress side before multiplication by $8\pi G_{\rm N}$; their $+3H^4$ density is our $-H^{(3)}_{tt}$ for flat Friedmann expansion rate $H$. Their evaluation is in the conformal vacuum on flat Robertson–Walker backgrounds, not these charts. In Grisa–Pujolàs [1, pp. 10–11, (3.4), (3.6)–(3.9)] the trace coefficients of $\Box R$ and $-E_4$ correspond respectively to $\alpha/(8\pi G_{\rm N})$ and $\beta/(16\pi G_{\rm N})$. Their Majorana count is $N_{1/2}=2n_D$. The vector weight **$-18$ is in (3.8)** instead of $+12$ in (16), equivalent to increasing $\alpha_0$ by $n_1/(576\pi^2)$ at fixed counts. The Euler weight is unchanged. Equation (3.9) is their supersymmetric specialization with zero box coefficient before a finite $R^2$ shift.

The shift just described **emulates** the change of vector prescription. To keep the same effective $\alpha$ when moving from $+12$ to $-18$, instead **decrease** $\alpha_0$ by $n_1/(576\pi^2)$. In [5, (2.9a), (2.10)–(2.15)] the action contains $\alpha_0 R^2/2$ under the volume integral. Their effective coefficients in (2.15) are not our $\alpha,\beta$.

* For $n_0>0$ scalars alone and $r\ge1$, take $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, i.e. $n_0/(8640\pi^2)$ at $r=1$. Then $A=n_0\ell_P^2/(360\pi r)$, $b(0)^2/\ell_P^2=n_0/(1280\pi r)$ and $\mu^{-2}/\ell_P^2=n_0/(2880\pi r)$. At the neck $|R|\ell_P^2=3840\pi r/n_0$ and $|R^x{}_x|\ell_P^2=5760\pi r/n_0$. Getting both below one there needs $n_0>5760\pi r$; this local test does not reduce the dimensionless derivative ratio in §4.2.
* The corner has $L/\ell_P=\sqrt{2|\beta|/\ell_P^2}$ and $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the wave. Its negative $\beta$ cannot come from these nonnegative counts.
* For the shifted cosh example with $n_0>0$ scalars alone, $\beta=n_0\ell_P^2/(360\pi)$ and $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. At $\alpha=0$ this gives $\kappa^{-2}/\ell_P^2=n_0/(180\pi)$ and $R\ell_P^2=1080\pi/n_0$ at $\chi=0$. At $\beta=4\alpha$ the tuning is $n_0/(23040\pi^2)$, the squared scale is $n_0/(120\pi)$ in Planck units and the central scalar is $720\pi/n_0$ in inverse Planck units. No finite multiplicity makes either transverse end uniformly sub-Planckian.

**Small curvature need not mean small stress at the same event.** At the throat neck, (4) with $w=0$ gives $(\widehat E,\widehat p)=(7r-37/16,3r+93/32)$. Restore the factor $A/b(0)^4=1024/(81A)$ and divide by $8\pi G_{\rm N}$. For the scalar-only throat tuning above,
$$
\ell_P^4(E_{\rm phys},p_{\rm phys})=
\frac{5120r}{9n_0}\left(7r-\frac{37}{16},\,3r+\frac{93}{32}\right).
$$
At fixed $r$ these stresses and the two neck curvatures in Planck units all decrease as $1/n_0$. Instead take integers $j\to\infty$ with $r=j^2$, $n_0=j^3$, retuning $\alpha_0$ as above. The curvature magnitudes are then $3840\pi/j,5760\pi/j$, both below one for $j>5760\pi$, while the density and normal pressure grow linearly in $j$. The residual satisfies DEC everywhere for these $j$ by §4.1, yet the neck Hessian cost is $32j^2/3$. This compares different field counts and couplings, not stability at fixed parameters or an upper bound on species.

**Exact global test for the residual alone (analytic).** Use the uncapped metric (2), on either the planar or full slices, $r\ge1$, and the scalar-only tuning above. Test $\ell_P^2|R|$, every $\ell_P^2|\lambda_{\rm Ric}|$ and $\ell_P^4$ times every absolute physical principal density and pressure of $D$. All are strictly below one everywhere **if and only if**
$$
 n_0>\max\left\{5760\pi r,\ \frac{5120r}{9}\left(7r-\frac{37}{16}\right)\right\}. \tag{16a}
$$
This does not test the separately assigned vacuum, finite term or sum.

Indeed the normal and slice Ricci entries are $-3ZS/b^2,(2-Z)S/b^2$ and $R=-6(Z-1)S/b^2$. The spectral radius is $3ZS/b^2$, strictly decreasing in $w$. The scalar magnitude also decreases since its logarithmic derivative is $1/(Z-1)-2-2/Z<0$. For the residual the tangential pressures equal $-E$. The positive normal pressure decreases by $dp/dw=-3(p+E)/Z$ from conservation. The nonnegative density too has its **unique maximum in $w$ at zero**, but need not decrease monotonically.

To see the last assertion, the physical shape factor multiplying (4), relative to its neck value, is $S/(1+2w/3)^4$. At $r=1$ the density bound reduces to
$$
 \tfrac{75}{16}(1+2w/3)^4 e^{2w}-P(w)\ \ge\ S B(w).
$$
The left starts $49/4+(19/16)w+(159/8)w^2+(973/18)w^3$ with positive higher coefficients. The right is at most $49/4$ by (4). The coefficient of $r-1$ in the shaped density is $(7+4w)e^{-4w}/(1+2w/3)^4$, strictly decreasing. This proves the maximum for all $r\ge1$. Yet at $r=1,w=1/2$, $\partial_w\widehat E-(2+4/Z)\widehat E=23/2+12/e>0$.

Thus it suffices to compare the neck values. **At the neck** normal pressure exceeds density only for $r<167/128$, where its count requirement is weaker than the Ricci one. This gives (16a); the controlling entry changes at $(81\pi/8+37/16)/7\simeq4.87445$. These are **principal** entries: a unit timelike observer sees $D(V,V)=E+(p+E)(V^x)^2$ in curvature units, unbounded under normal boosts even at a fixed event.

### 4.4. State transport, stress and the finite term

**Which tensor?** For $n_0>0$ free massless conformally coupled real scalars alone, take $\beta=n_0\ell_P^2/(360\pi)$ and the finite coupling in §4.3. In curvature units the split we test is
$$
\begin{aligned}
Q_{\rm vac}&=-\beta(H^{(1)}/6+H^{(3)}),&
Q_{\rm grav}&=(\beta-\alpha)H^{(1)}/6,\\
Q&=Q_{\rm vac}+Q_{\rm grav},&
\mathcal M&=G-Q_{\rm grav}=D+Q_{\rm vac}.
\end{aligned}\tag{17}
$$
The subtraction is an identity of local tensors. To call $\mathcal M$ a matter sum requires **both** a realization of $D$ (for example the inverse classical scalar of §4.1) and the indicated renormalized quantum stress. We assign the finite term to the gravitational action [5, (2.9a)–(2.12)]. Hawking, Hertog and Reall [13, p. 8, immediately after (2.11)] explicitly allow either action and choose **matter**. This allocation is a convention, not a choice of quantum state. None of (17) with this field content applies to $\beta<0$.

**Exact joint Planck bound on the uncapped throat (analytic).** Keep the geometry and tuning of (16a), the prescription (17) and no extra traceless term. Include all six tensors $G,D,Q,Q_{\rm vac},Q_{\rm grav},\mathcal M$, converting each to stress by division by $8\pi G_{\rm N}$. The largest absolute principal entry over these tensors and the whole geometry, multiplied by $\ell_P^4$, is
$$
 \frac{44800r^2}{9n_0}.
$$
It is attained **only at the neck**, by the negative assigned vacuum density and the two tangential pressures equal to its negative. This is one maximum across the six, not a location claim for each tensor separately. Including the same two curvature tests as in (16a), the exact strict condition becomes
$$
 n_0>\max\left\{5760\pi r,\ \frac{44800r^2}{9}\right\},\qquad
 r_{\rm switch}=\frac{81\pi}{70}\simeq3.63527 .
$$
At the switch the requirements tie. In either count test equality of the count with the threshold fails the strict test; allowing unit values replaces $>$ by $\ge$ because the extrema are attained.

**Derivation.** Write $\mathscr P_T[\mathcal T]$ for $32b^4/(AS)$ times the curvature-unit pair (negative mixed slice entry, mixed normal entry). For $D$ this is $32(\widehat E,\widehat p)$. Put
$$
 \mathbf g_T=\mathscr P_T[G],\qquad
 \mathbf h_T=\mathscr P_T[AH^{(1)}/6],\qquad
 \mathbf c_T=\mathscr P_T[AH^{(3)}].
$$
Each entry is a polynomial in $w$ plus $S$ times another polynomial. The rows give their coefficients in increasing powers through degree three:

| Pair and entry | Polynomial | Multiplier of $S$ |
|---|---|---|
| $\mathbf g_T$, density | $(-18,-42,-32,-8)$ | $(0,0,0,0)$ |
| $\mathbf g_T$, pressure | $(-27,-36,-12,0)$ | $(0,0,0,0)$ |
| $\mathbf h_T$, density | $(224,-704,-896,-256)$ | $(-168,1152,1376,384)$ |
| $\mathbf h_T$, pressure | $(-192,-960,-384,0)$ | $(72,672,288,0)$ |
| $\mathbf c_T$, density | $(0,0,0,0)$ | $(224,128,0,0)$ |
| $\mathbf c_T$, pressure | $(0,0,0,0)$ | $(96,0,0,0)$ |

To reproduce directly from (1), use $\mu^{-1}$ as length unit, so $b=Z$, $A=8$. Take the two Ricci entries from §4.3, with $R$ their trace counting three slice directions. Use $(1-S)R_{ww}+S R_w$ and $(1-S)R_w/Z$ for the corresponding mixed Hessian entries. For each direction take its entries $m,j$ in $M,J_R$ and form
$$
 m-R/2,\quad
 \tfrac86(2j-2\operatorname{tr}J_R+R^2/2-2Rm),\quad
 8(m^2-2Rm/3+R^2/4-\operatorname{tr}(M^2)/2).
$$
Multiply by $4Z^4/S$, negate the slice row only and expand at $Z=3/2+w$, using $S_w=-2S$ before collecting. In particular $\mathbf g_T-\mathbf h_T+r\mathbf c_T$ gives the two rows of (4) times 32.

Divide $\mathscr P_T$ by $r$ and set $\iota=1/r$. In the stated order the six pairs are
$$
\begin{aligned}
 &\iota\mathbf g_T,\quad \iota(\mathbf g_T-\mathbf h_T)+\mathbf c_T,\quad
 \iota\mathbf h_T-\mathbf c_T,\\
 &-\mathbf h_T-\mathbf c_T,\quad (1+\iota)\mathbf h_T,\quad
 \iota\mathbf g_T-(1+\iota)\mathbf h_T .
\end{aligned}
$$
The **plus** sign on the fifth pair is for the finite term on the right: $\beta-\alpha=(r+1)A$. The vacuum density entry at zero is $-280$. To bound all entries it suffices by affinity to take $\iota=0,1$; zero is a limiting polynomial test, not an extra choice of coefficients.

For any resulting entry $\sum_{i=0}^3(a_i+S d_i)w^i$, multiply the shaped comparison by $(1+2w/3)^4 e^{4w}$. We need
$$
 \left|e^{2w}\sum_i a_i w^i+\sum_i d_i w^i\right|
 \le e^{4w}W_T(w),\qquad W_T(w)=280(1+2w/3)^4 .
$$
Here is a finite coefficient check. Over the 24 entries, the maxima of $|a_i|$ are $(466,1920,1792,512)$. For $j=0,1,2,3$, the maxima of
$$
 \left| j!d_j+\sum_{i=0}^j a_i 2^{j-i}\frac{j!}{(j-i)!}\right|
$$
are $(280,1870,9600,35328)$ by the six rows above. Only the vacuum density reaches 280 at degree zero. At degrees $j\ge4$ each exponential contribution fits strictly, since $|a_i|<280\binom4i(2/3)^i2^{4-i}$ for $0\le i\le3$. For the low degrees divide both sides by 32: the absolute Taylor coefficient bounds are $35/4,935/16,150,184$, while the right starts $35/4,175/3,560/3$ and its cubic exceeds 184. Only the sum density at $\iota=1$ exceeds the linear allowance; its constant and linear terms are $-65/16,-935/16$. The slack through degree two is at least
$$
 75/16-(5/48)w+(110/3)w^2>0 .
$$
This proves strictness for $w>0$ and the stated equality case at zero. Restoring the physical factor from §4.3 gives $(5120r/(9n_0))\,r(280/32)$ as claimed.

**Countertest.** At $r=9$, (16a) requires $n_0>\max(51840\pi,310720)$, whereas the six-tensor test requires $n_0>403200$. With $360000$ scalars the residual even satisfies DEC globally. Its neck density is $971/1125$ in Planck units, but the assigned vacuum density is $-28/25$. More generally $n_0=4500r^2$ for integers $r\ge9$ passes (16a) with both curvature maxima tending to zero while the vacuum magnitude stays $448/405$. These comparisons retune the finite action. Neither count test controls the amplitude and derivative costs in §4.2, fluctuations, or a different assignment such as (20).

**Domains for state transport.** Start with the Minkowski vacuum on the appropriate flat domain, then transport by the identity to $g=\Omega^2\eta$ there, taking compatible orientations. For (12) the full domain is Minkowski space, $\Omega=1/U$. The lens is causally convex in it: between endpoints in the lens, the two monotone cap differences of §3.1 retain the required strict signs. Thus the full state can also be restricted to the lens.

For (2) use **the full-slice map** of §2, not an identification of the whole throat with all Minkowski space. With ambient coordinates $(X^0,\mathbf X)=e^\zeta(\sinh T,\cosh T\,\mathbf n)$, $\mathbf n\in S^2$, the image is
$$
\mathcal O=\{|\mathbf X|>|X^0|\},\qquad
\Omega=b\,e^{-\zeta}.
$$
Indeed the flat metric pulls back to $e^{2\zeta}$ times the conformal product of §2. Increasing $T$ is future directed. The exterior is globally hyperbolic by that product argument and causally convex in Minkowski space: a future causal curve entering $J^+(0)$ cannot end in $\mathcal O$, and one reaching $J^-(0)$ cannot have begun there. Restrict the flat vacuum to $\mathcal O$ **before** transport. The expanding planar patch is the further cut $X^0+X^3>0$ after choosing the polar axis ($n_H^0+n_H^3=e^\tau$); this cut too is causally convex by monotonicity. The state on the planar chart below means this restriction, not a second vacuum chosen with the time-reversing flat coordinates of (2)'s planar calculation.

On these open globally hyperbolic domains, restriction respects the causal propagator: compact tests can be extended by zero, and causal convexity preserves the advanced and retarded support conditions, hence the fundamental solutions by uniqueness. The identity conformal map on each domain is onto, with smooth positive multiplier at every point. With the two volume measures,
$$
W_g(P_1,P_2)=\Omega(P_1)^{-1}\Omega(P_2)^{-1} W_\eta(P_1,P_2)
$$
amounts to smearing $W_\eta$ with $\Omega^3$ times each physical test function, preserving positivity. Pinamonti [9, pp. 3–4, Definitions 1.1–1.2 and CLoc; pp. 6–9, (1)–(3), Lemmas 2.1–2.4] gives the intertwining for $-\Box+R/6$, causal propagator and microlocal spectrum (field weight one, test weight three). This yields a Hadamard candidate on the indicated domains. It is neither an extension through a missing boundary nor a stress-renormalization theorem.

**Stress prescription.** With zero flat vacuum stress, use the mixed transformation of Urban and Olum [4, p. 7, (28)–(32)] **before** dropping derivatives, projecting or expanding. Their $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ give $8\pi G_{\rm N}\langle\mathsf T\rangle_g=Q_{\rm vac}$ in (17). We use this as a local prescription: near any point a compactly supported cutoff times $\log\Omega$ extends smoothly by zero to Minkowski space, and exponentiation gives a positive full-space factor agreeing locally. The transported two-point functions agree on that neighborhood, as do the metric jets, hence so does a local point-split stress with the same finite terms. No global bound or compact-support condition on the actual multiplier follows. In particular we are **not** applying the excited-state construction with [4, (5)–(7)] or inferring stress from the trace. The throat does not force the independent state constant of [1, (3.3)] to vanish; the chosen flat input supplies no such extra term.

**Shifted wave: pointwise regions for six tensors.** On (12) put
$$
 a_D=\alpha/\beta,\quad d_D=1-3a_D>0,\quad
 y_D=Z_D/b_D=1+z_h,\quad z_h=\sinh^2\chi,\quad J_D=t_Dh'',\quad
 e_D=\ell/\sqrt{Z_D}.
$$
The spacelike unit covector $e_D$ is orthogonal to the null covector $ds$. Write
$$
 \mathcal T=\beta b_D^2(-\rho_\circ g+A_\circ e_D^2)+W_\circ ds^2 .
 \tag{17a}
$$
Here $\rho_\circ$ describes the part without null dust, not necessarily a rest-frame density of $\mathcal T$. The coefficients are:

| $\mathcal T$ | $\rho_\circ$ | $A_\circ$ | $W_\circ$ |
|---|---|---|---|
| $G$ | $(2+4a_D)(3-y_D)$ | $(4+8a_D)y_D$ | $2J_D$ |
| $D$ | $d_Dy_D^2-6a_Dy_D+3+12a_D$ | $4y_D(d_Dy_D+3a_D)$ | $0$ |
| $Q=G-D$ | $5a_D-(4-8a_D)z_h-d_Dz_h^2$ | $4y_D(2a_D-d_Dz_h)$ | $2J_D$ |
| $Q_{\rm vac}$ | $3+2y_D^2$ | $8y_D^2$ | $12\beta b_DJ_D$ |
| $\mathcal M$ | $6+12a_D-6a_Dy_D+3(1-a_D)y_D^2$ | $12y_D[a_D+(1-a_D)y_D]$ | $12\beta b_DJ_D$ |
| $Q_{\rm grav}=G-\mathcal M$ | $\rho_\circ[G]-\rho_\circ[\mathcal M]$ | $-4(1-a_D)y_D(3y_D-1)$ | $(2-12\beta b_D)J_D$ |

For reproduction, (13)–(14) give the first two rows using $1/(\beta b_D)=2+4a_D$. In the basis $(g,e_D^2,ds^2)$ the Hessian of §3.3 has coefficients
$$
 (12Z_D(Z_D-b_D),\ (36b_D-48Z_D)Z_D,\ -12Z_DJ_D).
$$
Using $\Box R=-12b_D Z_D$ in (1) gives the coefficients of $H^{(1)}$ as
$$
 (18Z_D^2+12b_D Z_D,\ (24b_D-72Z_D)Z_D,\ -48b_DJ_D).
$$
Multiply by $(\beta-\alpha)/6$ for the last row and subtract in (17) to get the others. In particular the null coefficient of $\mathcal M$ uses $2+8(\beta-\alpha)b_D=12\beta b_D$, not a cancellation of its null block.

The pointwise tests are **NEC iff $A_\circ,W_\circ\ge0$**; given NEC, **WEC iff $\rho_\circ\ge0$, DEC iff $2\rho_\circ\ge A_\circ$, SEC iff $2\rho_\circ\le A_\circ$**. Indeed normalize a nonvertical null vector by $ds(n)=1$: $d\xi(n),dy(n)$ are free, so $e_D(n)$ can be zero or arbitrarily large. Vertical null contractions vanish. Positive null dust preserves all four conditions. Conversely in a frame with $e_D$ spatial, boosts in the orthogonal Lorentzian three-plane can scale $ds$ arbitrarily close to zero while fixing $e_D$ and $g$. Each condition is closed and invariant under such boosts, hence must hold for the dust-free limit with pressures $A_\circ-\rho_\circ,-\rho_\circ,-\rho_\circ$ in the indicated units. This proves necessity without assuming a timelike eigenvector for the full tensor.

* For $G,Q_{\rm vac},\mathcal M$ the common NEC region is $J_D\ge0$. Within it the last two pass WEC; $G$ requires $y_D\le3$. DEC for these three, respectively, requires and suffices that
  $$
   y_D\le3/2,\qquad y_D^2\le3/2,\qquad
   (1-a_D)y_D^2+4a_Dy_D\le2+4a_D .
  $$
  Reverse each inequality for SEC, still requiring NEC.
* $D$ has WEC everywhere by (15); DEC is $d_Dy_D^2+12a_Dy_D\le3+12a_D$, reversed for SEC, with no condition on $J_D$.
* $Q$ requires **both** $J_D\ge0$ and $z_h\le2a_D/d_D$ for NEC. There test WEC by its displayed density, DEC by $a_D-(2+2a_D)z_h+d_Dz_h^2\ge0$ (half the difference $2\rho_\circ-A_\circ$), SEC by the reverse. For $a_D>0$ both density and DEC polynomial decrease strictly up to the NEC endpoint, where the density is $-3a_D(1+a_D)/d_D$. Both start positive and the DEC zero comes first since $A_\circ>0$ before that endpoint. For $a_D=0$ only $\chi=0$ passes NEC and $Q$ then vanishes.
* $Q_{\rm grav}$ fails **all four at every event** since $A_\circ<0$. Its null contractions are nonpositive for $J_D\ge0$ and have both signs for $J_D<0$.

**Simultaneous tests.** Consider exactly $G,D,Q,Q_{\rm vac},\mathcal M$ on (12) in (17), excluding $Q_{\rm grav}$, which defeats any six-way test. The common NEC region is just that of $Q$. On it, the model WEC test already implies all five WEC tests: $\rho_\circ[Q]$ decreases for $z_h\ge0$ and is $33a_D-12<0$ at $z_h=2$, so its nonnegative region has $y_D<3$. Equivalently, $G=D+Q$ and $\mathcal M=D+Q_{\rm vac}$, and nonnegative sums preserve WEC.

For $J_D\ge0$ let $y_{\rm sum},y_{\rm res}$ denote the upper DEC endpoints for $\mathcal M,D$ in the preceding inequalities. Then the endpoints for field, sum, total and residual obey
$$
 \sqrt{3/2}<y_{\rm sum}<3/2<y_{\rm res}<2 .
$$
The two increasing left-minus-right polynomials take values $-1/2+a_D(4\sqrt{3/2}-11/2),(1-a_D)/4$ at the first two bracketing arguments for the sum and $-3(1+a_D)/4,1$ at the last two for the residual. The model DEC region lies strictly below $y_D=6/5$: if $z_h=1/5$ is in its NEC interval the decreasing DEC polynomial there is $(12a_D-9)/25<0$; otherwise the interval ends sooner. Hence **all five satisfy DEC iff $Q$ does**, including the zero tensor at $a_D=z_h=0$.

Reversing the four endpoint tests, common SEC is equivalent to
$$
 J_D\ge0,\qquad y_{\rm res}\le y_D\le (1-a_D)/d_D .
$$
Indeed the last endpoint is the NEC cutoff of $Q$ and above $y_{\rm res}$ its DEC polynomial is already negative wherever NEC holds. The residual polynomial at the cutoff is $(25a_D^2+7a_D-2)/d_D$. Thus common SEC occurs somewhere iff $a_D\ge(\sqrt{249}-7)/50$, including a single allowed $y_D$ at equality. Every $y_D\ge1$ can be realized on a static tail of the lens with $J_D=0$. These are pointwise intersections, not global conditions or average signs.

**Direction versus tangent.** Put $P_n=\ell(n)^2=(d\xi(n)+h')^2$ at $ds(n)=1$. The table gives
$$
 \frac{G(n,n)}2=P_n+J_D,\qquad
 \frac{\mathcal M(n,n)}{12\beta b_D}=[1+(1-a_D)z_h]P_n+J_D,\qquad
 \frac{Q_{\rm vac}(n,n)}{12\beta b_D}=\tfrac23 y_D P_n+J_D .
 \tag{17b}
$$
For $J_D<0$ all three are negative exactly when $P_n<-J_D/[1+(1-a_D)z_h]$: the sum has the largest slope coefficient, tied with the total at $z_h=0$; the vacuum and total exchange order at $z_h=1/2$. The test $n=\partial_s-h'\partial_\xi+(h'^2/2)\partial_v$ sets $P_n=0$ but need not be the line tangent.

On **every** complete changing-$s$ line use instead $n=l_w$, so $P_n=h'^2$; the physical tangent $k=Z_Dl_w$ multiplies all three contractions by $Z_D^2$. They are simultaneously positive at $s=s_c$, where $h''=0$ but $h'\ne0$. They are simultaneously negative at zero for $\xi>-1/e$. For $\xi\le-1/e$ take $s\to1^-$: $t_D\to\tanh\xi<0$, $h''>0$, the slope coefficients stay bounded for that offset and $h'^2/h''=2s^2h/(3s^4-1)\to0$. Thus even a cut retaining just one such line retains both tests. These are local tensor statements, not state assignments on every cut.

The **original model term** is different:
$$
 Q(l_w,l_w)=[8\alpha b_D-4\delta(Z_D-b_D)]h'^2+2J_D .
$$
It is negative at each negative total test since $D$ satisfies NEC. It also takes a positive value except precisely at $\alpha=0,\ \xi=-h(s_c)$. For $\xi>0$ use the inner edge and for $\xi<-1/e$ the center. At $\xi=0$ near the edge, $t_D\sim h$, $h'^2/h''\sim h$, and the possibly negative part of the bracket is $O(h^2)$. At $\xi=-1/e$ near zero, $\chi\sim-s^2/e$ gives a positive term of order $s^2$ against a possible negative contribution of order $s^6$. At intermediate offsets take the unique $0<s<1$ with $\chi=0$. For $\alpha>0$ the bracket is then positive; otherwise the derivative of the contraction is $2h'h''$, giving a sign change unless $s=s_c$. In that exceptional case $\chi$ and $h''$ have opposite weak signs throughout the pulse and the bracket is nonpositive. None of these pointwise distinctions changes $\mathcal I[Q]\le\mathcal I[G]<0$.

**Shifted wave: three averages.** Write $\mathcal I[\mathcal T]=\int\mathcal T(k,k)\,d\lambda$. On every fixed-offset line in (9), $dR/d\lambda$ vanishes outside the pulse, and $H^{(1)}(k,k)=2\,d^2R/d\lambda^2-2RG(k,k)$. Using (13), integration by parts and $(4\alpha+2\beta)b_D=1$ gives
$$
\begin{aligned}
\int RG(k,k)\,d\lambda
&=2\int (12b_D-6U^2)UU_{ss}\,ds
=\int(36Z_D-24b_D)U_s^2\,ds,\\
\mathcal I[\mathcal M]
&=\mathcal I[G]+\frac{\beta-\alpha}{3}\int RG(k,k)\,d\lambda\\
&=12\int\big[(\beta-\alpha)(Z_D-b_D)-\alpha b_D\big]U_s^2\,ds .
\end{aligned}\tag{18}
$$
These contractions have compact support in $s$. The effective total (9) is always negative. Since $\beta>\alpha$, the finite term has negative integral too.

* At $\alpha=0$, $\mathcal I[\mathcal M]>0$ on every such line: $U_s^2=(Z_D-b_D)h'^2$ is positive on an open set. The **vacuum alone** need not have this sign. In fact throughout the allowed sector, subtracting $\mathcal I[D]=\int N_D Z_D h'^2\,ds$ by (14) from (18) gives
  $$
  \mathcal I[Q_{\rm vac}]=4\beta b_D^2\int(2z_h^2-2z_h-1)h'^2\,ds,\qquad z_h=\sinh^2\chi .
  $$
  Here $U_s^2=b_D z_h h'^2$ and $Z_D=b_D(1+z_h)$; all explicit $\alpha$ terms cancel. This integral is negative at $\xi=0$, where $0\le z_h<1/2$, and positive at $\xi=-2$, where $|\chi|>3/2$ gives $z_h>9/4$.
* At $\beta=4\alpha>0$, within the theorem's sector, the **matter-sum** bracket in (18) is $\alpha b_D(3\sinh^2\chi-1)$. Its sign switches at $|\chi|=\operatorname{arsinh}(1/\sqrt3)=\tfrac12\log3$. Since $1/e<\tfrac12\log3<1-1/e$, the integral is negative at $\xi=0$ and positive at $\xi=-1$. Both signs occur at **one fixed tuning**. Changing the tuning from $\alpha=0$ also changes the metric scale; it is not a reassignment of the same observable at fixed geometry.

In fact at $\beta=4\alpha>0$ a whole band has **negative vacuum average and positive sum average**: take $15/16\le-\xi\le19/20$. Then $9/16<|\chi|\le19/20$, so $1/3<z_h<1.21$. For the lower bound use $\sinh x\ge x+x^3/6$ at $9/16$; for the upper use $x+x^3/6+x^5/[120(1-x^2/42)]<1.10$ at $19/20$, bounding the remaining series geometrically. Thus $2z_h^2-2z_h-1<0$ but $z_h(3z_h-1)>0$. Also $f_{\rm shift}=(3-z_h)/2>0.895$ throughout. All these offsets occur in the lens, not necessarily in every cut.

**Which complete lines see each sign?** For the $s$-changing lines of §§3.1, 3.4, average with probability weight $h'^2ds/\int h'^2ds$ and put $z_h=\sinh^2(\xi+h)$, $m_j(\xi)=\langle z_h^j\rangle$. Since $U_s^2=b_D z_h h'^2$, (18) gives
$$
\frac{\mathcal I[\mathcal M]}{12(\beta-\alpha)b_D^2\int h'^2ds}
=m_2-\vartheta m_1,\qquad
\vartheta=\frac{\alpha}{\beta-\alpha},\qquad
\vartheta_c=\min_{\xi\in\mathbb R}\frac{m_2}{m_1}.
$$
The continuous quotient is at least $m_1>0$ by variance and nonconstancy, and diverges at both ends. Testing $\xi=-1/(2e)$ gives $\vartheta_c<\sinh^2(1/(2e))<7/200$ (use $1/(2e)<5/27$ and $\sinh x\le x/(1-x^2/6)$ there). No minimizer is lost to the lens: $\xi\ge\log2$ gives $m_1\ge9/16$.

For uniqueness, $m_1\ge\langle(\xi+h)^2\rangle\ge\operatorname{Var}(h)$. On $0<s<1$ set $q_h=s^2/(1-s^2)$, so $h=e^{-1-q_h}$ and $h'^2ds=2e^{-2-2q_h}\sqrt{q_h}(1+q_h)^{3/2}dq_h$. Bound the last power between $1+3q_h/2$ and $1+3q_h/2+3q_h^2/8$ by its positive decreasing second derivative. Use the lower polynomial in the unnormalized squared deviation **before minimizing over the center**, the upper in the mass. By symmetry and integration of $q_h^{j+1/2}e^{-a_h q_h}$ via $\Gamma(j+3/2)a_h^{-j-3/2}$,
$$
\operatorname{Var}(h)\ge e^{-2}\frac{L_4^*-(L_3^*)^2/L_2^*}{U_2^*}>\frac1{160},
\qquad L_j^*=j^{-3/2}(1+9/(4j)),\quad U_2^*=2^{-3/2}(1+9/8+45/128).
$$
Indeed $e<11/4$, $L_2^*>3/4$, $(L_3^*)^2=49/432$, $L_4^*=25/128$, $U_2^*<9/10$. Now $J_c=m_2-\vartheta_c m_1\ge0$ and differentiation in $\xi$ gives
$$
J_c''=16J_c+12(1+\vartheta_c)m_1-2\vartheta_c>0 .
$$
Hence at threshold there is **one zero offset**, not one geodesic. Below it the sum averages positively at every offset; above it both signs occur even in the lens, since the far negative tail still gives a positive average. We make no count of zeros above threshold or of vacuum zeros. The full-domain $\partial_v$ generators remain separate zeros. These bounds use no sampled minimum. A different cut need not retain every offset as a **complete line**, even though §3.5 forces every offset somewhere on its static tails.

**Throat: a separate pointwise subtraction.** For a slice-isotropic tensor $\mathcal T$ write $\mathcal N[\mathcal T]$ for its mixed normal entry minus a mixed slice entry, divided by $AS/b^4$. Thus $\mathcal T(n,n)=(AS/b^4)\mathcal N[\mathcal T]\thinspace (n^x)^2$. Put
$$
N_G=\mathcal N[G]=-(Z+1)Z^2/4,\qquad
N_{\rm th}=\mathcal N[G-AH^{(1)}/6]=(\widehat p+\widehat E)|_{r=0}.
$$
The last evaluation is polynomial substitution, **not** an application of the wedge theorem at $r=0$. Since $\alpha=-A$ and $\beta=rA$, (17) gives
$$
\mathcal N[\mathcal M]=(1+r)N_{\rm th}-rN_G .
$$

To compute $N_{\rm th}$ directly from (3), use $w'^2=\mu^2(1-S)$, $w''=\mu^2S$ and $Y=\mu^2S(Z+1)/Z^2$. Define $j_1=Z-2(Z+1)^2$, $j_2=Z\,dj_1/dZ-(2Z+3)j_1$. Then $Y_w=\mu^2S j_1/Z^3$, $Y_{ww}=\mu^2S j_2/Z^4$, so
$$
\begin{aligned}
N_{\rm th}
&=N_G-16(Z+1)+2[(1-S)j_2+SZj_1]+6(1-S)j_1+12S(Z+1)^2,\\
32N_{\rm th}
&=-77+1586w+1236w^2+248w^3\\
&\quad+S(96-1824w-1664w^2-384w^3).
\end{aligned}\tag{19}
$$
Independently, (4) at zero parameter gives $32\widehat p=165+924w+372w^2-S(72+672w+288w^2)$. The two linear coefficients from $32\widehat E$ are $662,-1152$, so the sums are $1586,-1824$.

The Taylor series of $32e^{2w}N_{\rm th}$ starts with $19-392w+2590w^2+(16216/3)w^3$. The quadratic has discriminant $-43176$, and for $j\ge4$ the coefficient times $j!/2^j$ is at least $793j-77>0$. Hence $N_{\rm th}>0$ for $w\ge0$. Since $N_G<0$, $\mathcal M$ satisfies NEC, strictly in every crossing direction. With the normalization of (5),
$$
\mathcal I[\mathcal M]=\int_{\mathbb R}\frac{AS}{b^5}\big[(1+r)N_{\rm th}-rN_G\big]\,dx>0 .
$$
Exponential decay gives absolute convergence for each term, including the separate terms of (17). In particular $\mathcal I[Q_{\rm grav}]=\mathcal I[G]-\mathcal I[\mathcal M]<0$.

**Vacuum alone on the crossing.** The Hessian integrates to zero since $dR/d\lambda\to0$ at both ends. The differences in §2 give $H^{(3)}(k,k)=2XG(k,k)$, and $R/3-2X=-2(Z-2)S/b^2$. Thus
$$
\mathcal I[Q_{\rm vac}]
=\beta\int (R/3-2X)G(k,k)\,d\lambda
=4\beta\mu^4\int_{\mathbb R}\frac{Z+1}{Z^5}(Z-2)S^2\,du_T .
$$
Replacing the decreasing factor $(Z+1)/Z^5$ by $3/32$, its value at $Z=2$, increases the integrand on both sides of the sign change. Since $2w=\log(1+\sinh^2 u_T)\le\sinh^2 u_T$,
$$
\int (Z-2)S^2\,du_T\le\tfrac12\int(S-2S^2)\,du_T
=\tfrac12(2-8/3)=-1/3
$$
by $S=\operatorname{sech}^2u_T$. Thus $\mathcal I[Q_{\rm vac}]\le-\beta\mu^4/8<0$, in contrast to the positive integral of $D+Q_{\rm vac}$.

At the neck $N_{\rm th}=19/32$, $N_G=-45/32$ and $\mathcal N[AH^{(3)}]=4(Z+1)S=10$. Thus $\mathcal N[Q_{\rm grav}]=-2(1+r)$ and $\mathcal N[Q_{\rm vac}]=-8r$. The normalized observer density of $\mathcal M$ is $(1+r)(-37/16)-r(-9/16)=-(37+28r)/16$ there. In the tail its normalized normal pressure minus density is asymptotic to $-(31+32r)w^3/4$: the $r=0$ tensor contributes $-31w^3/4$ and the Einstein tensor contributes $+w^3/4$ before the two weights. Hence even this NEC-positive sum fails WEC, DEC and SEC.

**Sensitivity to a traceless term.** With slice symmetry, tracelessness requires normal pressure three times the density. Conservation then gives the extra field term $C_c$ with pressure $p_c/b^4$ and density $p_c/(3b^4)$ [1, p. 9, (3.3) and following equation]. At fixed geometry and finite coupling the compensating source becomes $D-C_c$, leaving $\mathcal M$ unchanged. By (4), $p,E=o(b^{-4})$. For $p_c>0$ the new normal null sum is eventually negative, excluding all four conditions. For $p_c<0$ the source retains NEC and WEC, but its pressure approaches three times its positive density, excluding DEC; SEC holds exactly if $2|p_c|/3\ge\sup_x b^4(E-p)$. Thus **no nonzero change preserves residual DEC**, even for $r\ge r_*$. The term $C_c$ itself passes NEC/WEC/SEC but not DEC for $p_c>0$, and fails all four for $p_c<0$. This tests a conserved freedom, not existence of another state; the tables use $p_c=0$.

**Same vectors and same throat, opposite assigned sums.** Now vary the allocation, not the net law. Define
$$
 Q_q=-a_q H^{(1)}/6-\beta H^{(3)},\qquad
 Q_{{\rm fin},q}=Q-Q_q=(a_q-\alpha)H^{(1)}/6,\qquad
 \mathcal M_q=D+Q_q=G-Q_{{\rm fin},q} .
 \tag{20}
$$
Use $n_1>0$ vectors alone. Hawking, Hertog and Reall [13, p. 7, (2.3)–(2.9)] distinguish $-18$ (zeta or point splitting) from $+12$ (dimensional regularization) in the box weight, with Euler weight 62 in both. We use their **trace weights**, not their Euclidean state or counterterm normalization. In (16)'s half-action convention $\alpha=a_q-48\pi\ell_P^2\alpha_0$. Starting at $-18$ and zero finite term gives
$$
 A=\frac{n_1\ell_P^2}{20\pi},\qquad r=\frac{31}{9},\qquad
 \frac{b(0)^2}{\ell_P^2}=\frac{9n_1}{640\pi}.
$$
The switch to $+12$ increases $a_q$ by $n_1\ell_P^2/(12\pi)$; **increase** $\alpha_0$ to $n_1/(576\pi^2)$ to cancel it. This is the reverse direction of the compensation in §4.3. Fix $n_1,\alpha,\beta,g,D$ and the affine crossing. By (19),
$$
 \mathcal N[\mathcal M_q]=(1+a_q/A)N_{\rm th}-(a_q/A)N_G .
$$

| Box weight | $a_q/A$ | $\mathcal N[\mathcal M_q]$ | Normalized sum at the neck | Signs of the crossing integrals of $G,Q_q,Q_{{\rm fin},q},\mathcal M_q$ |
|---|---|---|---|---|
| $-18$ | $-1$ | $N_G$ | $-45/32$ | negative, negative, zero, negative |
| $+12$ | $2/3$ | $(5N_{\rm th}-2N_G)/3$ | $185/96$ | negative, negative, negative, positive |

The **sum** reverses sign pointwise in every crossing direction, since $N_G<0<N_{\rm th}$. The first field is $Q$; the second is a convex combination of the scalar polynomial $Q_{\rm vac}$ at the same $\beta$ and $-\beta H^{(3)}$, with weights $6/31,25/31$. Both constituents have negative integrals by the vacuum estimate and $H^{(3)}(k,k)=2XG(k,k)>0$. The finite term is the difference between total and sum. All these averages vanish on the additional full-slice lines with $p_\zeta=0$.

The negative **field integral** does not imply a negative contraction throughout. In the $+12$ row,
$$
 \mathcal N[Q_q]=\tfrac23(N_{\rm th}-N_G)-4r(Z+1)S .
$$
At the neck this is $4/3-10r<0$, whereas (19) gives $\mathcal N[Q_q]\sim16w^3/3>0$ in both far tails. The actual contraction tends to zero from above there: multiply by $ASp_\zeta^2/b^6$ as in §2.

Globally $D$ passes NEC/WEC but not DEC/SEC at $31/9$; $G,Q$ and either assigned field fail all four. In the first row the finite term vanishes (passes all four) and the sum is $G$. In the second the finite term fails all four and the sum passes only NEC: replace $r$ **only in the sum's weights** after (19) by $2/3$, giving normalized density $-167/48$ at the neck and negative pressure minus density in the tails. The coefficient $f_q=1+(a_q-\alpha)R/3$ in the subtracted null equation has minimum one in the first row and $1-160/27$ in the second. The Planck-unit neck curvatures are $640\pi/(3n_1)$ and $320\pi/n_1$ in absolute value; both are below one iff $n_1>320\pi$. This leaves $32/3,16r$ and the derivative ratio $32r/3$ unchanged. The comparison does **not** construct a Maxwell state, change a measured flux or demonstrate a controlled semiclassical regime. The signs of actual quantum matter without a specified realization remain unknown.

**Global pointwise tests for (17).** Entries follow §4.1 in order NEC/WEC/DEC/SEC. The vacuum and matter labels are conditional on the prescription above. A negative null contraction or integral suffices to exclude all four tests.

| Geometry | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|
| (2), planar restriction and full slices | no/no/no/no | no/no/no/no | yes/no/no/no |
| (12), lens and full domain | no/no/no/no | no/no/no/no | no/no/no/no |
| (10), negative $\beta$ | unavailable | unavailable | unavailable |

For (10) the separate physical signs are undetermined, not violations inferred from $G$. The table is restricted to (17), not arbitrary field contents or schemes. Moving the finite term to the left gives $f_{\rm shift}=1+(\beta-\alpha)R/3$ multiplying $R_{nn}$ before the Hessian. Its minimum for (2) is $1-32(1+r)/9<0$ and it tends to one at both ends. For (12) it is unbounded below at both ends. Yet at $\beta=4\alpha>0$ it equals $2-\cosh^2\chi/2$: on the negative-average $\xi=0$ line it exceeds one, and on the positive-average $\xi=-1$ line its minimum is $2-\cosh^2(1)/2>0.809$ (the cosh series through degree eight with a geometric tail gives $\cosh1<1.5431$). Neither line crosses zero in this coefficient. This is not a global floor, a measurement of Newton's constant or a stability test.

**Dividing changes the average.** On a complete changing-$s$ line of (12) suppose $f_{\rm shift}>0$ along the entire line. It is constant off the pulse, so has a positive linewise minimum. With primes now affine, (17) gives $\mathcal M(k,k)=f_{\rm shift}G(k,k)-f_{\rm shift}''$. Since $(\log f_{\rm shift})'$ is compactly supported,
$$
 \int_{\mathbb R}\frac{\mathcal M(k,k)}{f_{\rm shift}}\,d\lambda
 =\mathcal I[G]-\int_{\mathbb R}\big[(\log f_{\rm shift})'\big]^2\,d\lambda<0 .
$$
In particular the positive unweighted example at $\xi=-1,\ \beta=4\alpha$ and the entire band $15/16\le-\xi\le19/20$ at that tuning become negative **with the weight**, not by changing the affine normalization. There is no division through a zero and no inference of pointwise positivity. In every cut of §3.5 for (12), $f_{\rm shift}$ is positive at $\chi=0$ but tends to $-\infty$ on the forced static ends, so even the favorable linewise tests cannot give a global positive floor. This calculation is not a splitting theorem.

The [non-Friedmann synthesis R24 v8, §§4.2–4.3](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/non-frw-anec-counterexamples.md#L497-L610) also gives the fixed-offset clock conversion, the opposite-sign band, the polynomial (19) and conditional scalar transport. Its [§7.1](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/non-frw-anec-counterexamples.md#L947-L981) compares the compensated assignments of (20) for both throat and cap. [R24 v9, §7.1](https://github.com/benbromhead/alcubierre_metric/blob/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers/non-frw-anec-counterexamples.md#L1035-L1044) likewise distinguishes the reversal of the sum from the unchanged signs of the field and total integrals. The choice in (17) is $a_q=\beta$. In contrast, unshifted pure vectors with weight $+12$ in (16) give $\beta/\alpha=31/6$ in the shifted-wave sector. There the finite term is zero (passes all four tests), the assigned field is $Q$ and the sum is $G$ (both fail all four globally). This numerical match does not identify a Maxwell state.

## 5. Relation to other results

At the throat the simple Ricci eigendirection is spacelike. The AdS pulse has a nonzero nilpotent part where $h''\ne0$. The shifted cosh metric has a spacelike simple direction and generally also a nilpotent part. None has the scalar or timelike-simple Ricci form of a Friedmann metric.

**Closest slicing comparisons.** Grisa and Pujolàs [1, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10)] already have the de Sitter slicing, finite-width conservation law $p'+3K(p+E)=0$ and a quadratic pressure term. Their horizon regularity argument removes an independent traceless stress proportional to $b^{-4}$; our positive minimum does not enforce that choice. Their cutoff warning on p. 10 is for negative-state-constant bounces neglecting the anomaly, not a bound proved for (2). Their supersymmetric prescription differs from our tunable negative $\alpha$.

Bachelot [8, §VII, pp. 29–31, (VII.2)–(VII.7)] considers the **Lorentzian Hawking wormhole** on $\mathbb R^2\times S^2$, not just a planar patch. Reverse his $(+---)$ line-element sign and restore a radius $a_H>0$. His proper radial variable and $\operatorname{arsinh}$ coordinate then give exactly the full-slice form of §2 with $b_H(x)=\sqrt{x^2+a_H^2}$ and $\zeta_H=\operatorname{arsinh}(x/a_H)$. He gives conformal flatness, zero scalar curvature and a negative null contraction using $\bar T=\bar R\bar g/2-\overline{\mathrm{Ric}}$. To compare without importing curvature signs, in our convention $X=-a_H^2/b_H^4$, $Y=2a_H^2/b_H^4$, hence $R=0$ and $G(k,k)=-4a_H^2/b_H^6$ with the affine normalization of (5). The crossing line is again complete and achronal. But $D(k,k)=(1+2\beta X)G(k,k)<0$ far out on either end for **any fixed** coefficients. Both throats are smooth, positive and asymptotically linear, but his algebraic tail fails residual NEC; the exponentially small $S$ and its derivatives in (2)–(4) allow WEC. Mehdizadeh, Ziaie and Lobo [2, pp. 3–4, (5)] instead use a static spherical Morris–Thorne metric; its areal-radius shape function is not $b$.

**Waves.** On the AdS side of (10) put $Y_0=LU=C_0(s)-\xi$ and $v=\tilde v-C_0'Y_0+\tfrac12\int C_0'^2ds$. Then the metric is $L^2Y_0^{-2}(-2ds\,d\tilde v+dY_0^2+dy^2+2C_0''Y_0 ds^2)$. The vector $\partial_{\tilde v}$ is null but $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$ need not vanish. This is the AdS wave form of Ayón-Beato and Hassaïne [3, p. 5, (16)–(20)] with their profile $-2C_0''Y_0$, without their nonminimal scalar field equations.

For (12), instead put $v=V_w-h'\chi+\tfrac12\int h'^2ds$, $dr_w=d\chi/U$ and $e^{A_w}=1/U$. The mixed term from $d\xi=d\chi-h'ds$ cancels, leaving
$$
g=dr_w^2+e^{2A_w}(-2ds\,dV_w+dy^2+H_w ds^2),\qquad H_w=2\chi h''.
$$
This is the wall-wave form of Chamblin and Gibbons [10, pp. 1–2, (2.1)–(2.4), (3.1)–(3.2)] with their $u=s$, $v_{\rm CG}=2V_w$ and dimension four. They keep the wall scalar dependent only on $r_w$ and require a homogeneous wave equation. Here $\partial_{r_w}=U\partial_\chi$ and the $y$ Laplacian vanishes, so their operator gives $H_{w,r_wr_w}+3A_{w,r_w}H_{w,r_w}=-4Z_Dt_Dh''$, generally nonzero. What matters in (14) is the cancellation by the extra local tensor, not new wave coordinates.

Urban and Olum [4, pp. 7–8, (28)–(35), (37)–(38); p. 10, §V] obtain anomalous violation on prescribed backgrounds. Their curvature expressions agree with (8) for $\log\Omega=-\log U$. Unlike their exact transformation used in §4.4, their localized example uses a small deformation. They do not impose our all-direction residual test or solve the backreaction equation.

**Map to companion results.** The point of separating these three examples from the Friedmann reductions is the spacelike normal and the null dependence, not a claim of priority for the geometries.

| Result | Hypotheses and comparison |
|---|---|
| [A08a flat rigidity](flat-frw-rigidity.md), (3)–(6) | In flat FRW, a two-sided complete nonzero null geodesic and global residual NEC force constant scale factor if either $c\le9/11$ (the common ceiling in §1) or $\beta\ge0$ and $F_{\rm flat}=f-2\beta H^2>0$ everywhere. Lowercase $f>0$ alone does not substitute for this test. |
| [A07d closed rigidity](closed-frw-rigidity.md), theorem | On the closed conformal strip, $\alpha\le0$, residual NEC, strict calibration $(2\beta+4\alpha)\Xi<3$ and vanishing boundary quantity at both ends give the cosine inverse scale factor. |
| [A09b v10 scalar kernels](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/frw-classification.md#L105-L181), §2 I–II | Write $H=\dot a/a$, $X_F=H^2+K_F/a^2$, $Y_F=\dot H-K_F/a^2$ with dots in $\tau_F$. I: for $\alpha>0$ and arbitrary $\beta,K_F$, require $f-2\beta X_F>0$ and residual NEC **only where** $Y_F>0$; then $Y_F\le0$ everywhere. II: independently, in the flat case **global** residual NEC and $\beta+9\alpha\le0$ make $\Omega_{\rm fl}$ (`Om`, defined just before (5), whose derivative is the first identity in (5)) nonincreasing. Constancy implies $H=0$; monotonicity alone is not rigidity. Both use the stated scalar evolution identities on the whole proper-time axis, without a null completeness premise. |
| [A01 unrestricted classification](anomaly-classification.md), [A02 small curvature](small-curvature.md), §§7.2–7.5, 8 | A01 drops Cauchy time. A02's [root](../proofs/anec-wgh-full/Challenge.lean) gives residual NEC for every $c>0$ when $\alpha<0,\ \beta>3\lvert\alpha\rvert/4$, including the entire A07i wedge. Its **analytic** scalar plus null dust gives DEC, hence WEC, not SEC or slow variation. A07i adds a **certified WEC witness with a spacelike-normal throat**, not the first analytic WEC example or a smallness result. Our waves reuse the lens, not A02's exponential profile. |
| G3, [open FRW root](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) | For $\alpha<0,\ 0\le\beta<-\alpha$, a horospheric open bounce $a(\tau_F)=a_0\cosh(\omega_0\tau_F)$, $\omega_0^2=1/(\beta-\alpha)$, $a_0^{-2}=5/[2(-\alpha-\beta)]$, gives residual WEC, hence global NEC, and a negative total average. The first null endpoint coefficient in [Main, lines 2088–2093](../proofs/anec-m2gh-wec-gap/src/Main.lean#L2088) vanishes at $\beta=0$; the denominator excludes $\beta=-\alpha$, covered by A07i. This is not a fourth non-Friedmann chart. |
| [A03 positive coupling](positive-coupling.md), [A04 open bounce](open-vacuum-bounce.md) | The closed examples keep both effective factors $f,F$ positive on $10\le\beta/\lvert\alpha\rvert\le28$ with $\alpha<0$. The open negative pair admits a tuned cosmological-constant residual $-\Lambda g$, $\Lambda=-3\beta/\alpha^2$. |

**Different pulse, different cuts.** [A02 / R11 v10, §7.5](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L725-L800) uses an exponential pulse variable proportional to $e^\xi h(s)$ in our coordinates. Its exterior is flat. At $\beta/|\alpha|=31/6-10^{-4}$, pulse amplitude $0.0008$ and ceiling $0.01$, the $-18$ vector assignment gives both signs of the **sum integral** on one sheet; switching to $+12$ with a compensating finite term at fixed net law gives a negative integral at every offset there. The assigned field alone averages negatively in both. Neither assignment is (17) or a vector state construction. The single zero offset for the first assignment is not the minimum defining $\vartheta_c$.

In [A02 v10 §7.4](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L639-L684) the relative transverse second derivative in $|\alpha|$ units still tends to one on the left. In contrast, shrinking the pulse on the original and tilted cuts makes **absolute** curvature derivatives through any fixed finite order uniformly small in frames transported along future causal paths with bounded initial boost. This does not cover arbitrary paths or cuts. On the sharp causal-shadow cut below even the unboosted initial Ricci component is unbounded along $v=-1/8,\ \xi=s^2/(1-s^2),\ s\uparrow1$: these are different starting events, not one observer.

At the two optimized amplitudes for $c=0.01$, $r=1,31/9$ in [A02 v10 §7.1](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L423-L466) the amplitude ceiling forces $\xi<\log2+s^2/(1-s^2)$ for $|s|<1$ on the axis component. Deleting both causal shadows of the excluded points at $v=0$ attains the sharp connected central width of about $1.951676$ (rounded), not the NEC width of §3.5. A02's alternative tilted cut, analytical in [§7.3](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L556-L594) but not in its root, uses the straight lines
$$
 \xi=\tfrac12-r_{\rm cut}+s\,m_{\rm cut},\qquad
 v=-r_{\rm cut}m_{\rm cut}+s\,m_{\rm cut}^2/2,
 \qquad r_{\rm cut}>0,\quad |m_{\rm cut}|<1/8
$$
at fixed $y$. Here $|s|\le1$ gives $\xi<5/8<\log2$, and the flat tails cost infinite affine length. To see why this really is a globally hyperbolic open cut, set $P_{\rm cut}=(s,v,\xi-1/2)$ and $q_{\rm cut}=(\xi-1/2)^2-2sv=r_{\rm cut}^2$. The slope solves $v-m_{\rm cut}(\xi-1/2)+s\,m_{\rm cut}^2/2=0$ with positive derivative in the unknown, $r_{\rm cut}$. This selects a unique smooth root, also at $s=0$.

On future causal paths $s+v$, $(s+v)/q_{\rm cut}$ and $-m_{\rm cut}$ are nondecreasing. For the second quantity, inversion $P_{\rm cut}\mapsto P_{\rm cut}/q_{\rm cut}$ acts on the projected causal tangent by positive scaling and reflection in a spacelike vector. For the third, $-r_{\rm cut}dm_{\rm cut}=dv-m_{\rm cut}d\xi+m_{\rm cut}^2ds/2\ge0$. A bounded sum $s+v+(s+v)/q_{\rm cut}-\operatorname{artanh}(8m_{\rm cut})$ toward either end bounds each corresponding summand there. The first gives a finite ambient limit; the second excludes a nonzero null limit of $P_{\rm cut}$, and the origin cannot be causally related to a spacelike point in projection. The third keeps the slope interior. Thus the limit is in the chart, and the sum is a Cauchy time (strict by its first term). Crucially the nonzero tilts change **$\xi$**, not just $y$. They are incomplete in our two profiles by §3.4. The tilted **image** is open, not the complete directions at a point: a nonzero $y$ slope makes $q_{\rm cut}$ eventually negative.

In [A02 v10 §7.5](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L802-L806) the fixed-offset calculation uses its §6 chart clock; the tilted comparison multiplies that affine parameter by $\sqrt{|\alpha|}(1+m_{\rm cut}^2)/2$ for unit incident energy, dividing the average once. At $r_{\rm cut}=2.34$ the two tilts $0,0.12$ have the same central $\xi$ but **different** central $v=-2.34m_{\rm cut}$; aligning them by translation is an ambient operation, not a symmetry of the cut. This is not the fixed-event $y$ tilt of §3.4. In fact [A02 v10, §7.3](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L610-L612) allows at most one complete null direction per event on globally hyperbolic residual-NEC cuts of that exponential pulse. Conversely, the achronal-union argument for (10) in §3.5 uses constant $\xi$ on **every retained two-sided complete null line** with changing $s$, not just those in the original lens. The future ray in §3.4 shows why both ends matter.

The [mirror root](../proofs/anec-wgh-mirror/Challenge.lean) instead has $\alpha>0,\ \beta<-3\alpha/2$ and **residual NEC** at arbitrarily small positive amplitude ceilings. Its [different transverse profile](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/small-curvature.md#L853-L944) at $\beta=-2\alpha$ and pulse parameter $10^{-18}$ gives analytical residual DEC but not SEC. It fails the relative test and does not admit the exponential example's one canonical scalar plus nonnegative null dust on any active open set. Neither the DEC calculation nor the source obstruction is a clause of the mirror root or a result for (10).

**Conditional versus global signs.** For precision, $\Omega_{\rm fl}=a^{-3}[-2\alpha\ddot H-12\alpha H\dot H+2H-(4\beta/3+12\alpha)H^3]$. At $\alpha=\beta=0$, $a=e^{-\tau_F}$ gives zero residual null contraction and $\Omega_{\rm fl}=-2e^{3\tau_F}$, but A09b's second quantity `Qf` is $e^{3\tau_F}$ and **increases**. Part I's conditional signs are not Part II's global hypothesis: in the flat case $H=-\tau_F^3,\ a=\exp(-\tau_F^4/4),\ \alpha=1,\ \beta=-9$ gives $Y_F\le0$ identically, yet the residual null coefficient at zero is $2\alpha\,d^3 H/d\tau_F^3=-12$ by [A09b v10, §2 II](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/frw-classification.md#L160-L181). By (5) there, $\dot\Omega_{\rm fl}(0)=12$. Even the coefficient inequality in II does not repair that missing premise.

The **separate flat splitting comparison** in [A09b v10, §5.4](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/frw-classification.md#L1115-L1121) assumes smooth full $\mathbb R^3$ slices on the whole time axis, $\beta=0$, global $f>0$ and global residual NEC, and one two-sided complete nonzero null geodesic. The conformal-time interval times full Euclidean space is globally hyperbolic. All null geodesics share the affine primitive $d\lambda=a\,d\tau_F$ up to normalization, so both affine ends diverge for every null geodesic. The full Euclidean projections minimize on every segment and hence supply a null line. A selected complete line in an incomplete chart would not suffice. For that normalization put $\Theta=2H/a$, $v_f=d\log f/d\lambda$. The flat null equation gives
$$
\frac{d}{d\lambda}(\Theta+v_f)=-D(k,k)/f-\Theta^2/2-v_f^2\le-(\Theta+v_f)^2/3 .
$$
A negative sum persists to the future and its reciprocal increases at least at rate $1/3$, impossible on that entire tail. A positive sum similarly fails to the past. Thus the sum vanishes identically and the equality forces $\Theta=v_f=0$. This direct argument assumes neither a weighted splitting theorem nor divergence of $\int f\,d\lambda$ from positivity alone. It does not apply to our non-Friedmann charts.

**The cap is not an extension.** The [R22 v9 capped geometry, (2)–(4)](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L94-L128) supplies a different null-complete chart in the wedge, with a cap on one side and an exactly flat exterior on the other. At the neck of (2) the simple spacelike Ricci eigendirection determines the normal up to sign; the sectional curvature of its orthogonal leaves determines $1/b^2$. Hence any local isometry there preserves the radius and the vanishing of its normal derivative. The constant-curvature regions of R22 have no such simple direction. In its **active** layers (descending visit to the cutoff through the turn to final exit, not the earlier ascending pure cap) the only stationary radius is at dimensionless radius $3/2$ by R22 (3)–(4). With the profile there equal to one and its derivative $-801/400$, the squared slice radius times $R$ is $6+3(3/2)(-801/400)=-2409/800$, not $-3$ as in (2). This excludes even a neck-neighborhood identification independently of scale; the respective $|\alpha R|$ are $803/75$ and $32/3$.

For [R22 v9 §5.1](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L247-L325) use $a_q$ as in (20). On **each active branch** its own moments $C_{\rm cap}>B_{\rm cap}>M_{\rm cap}>0$ give the following contributions. Use the absolute Jacobian also on descent; the affine derivative of $R$ vanishes at the turn and pure joins. Sum both branches and multiply by the common positive crossing factor of R22 (9).
$$
\begin{aligned}
 G &: -M_{\rm cap}, & D &: B_{\rm cap}-M_{\rm cap}+rC_{\rm cap},\\
 Q &: -B_{\rm cap}-rC_{\rm cap}, & Q_q &: (a_q/A)B_{\rm cap}-rC_{\rm cap},\\
 Q_{{\rm fin},q} &: -(1+a_q/A)B_{\rm cap}, &
 \mathcal M_q &: (1+a_q/A)B_{\rm cap}-M_{\rm cap}.
\end{aligned}
$$
For $0\le a_q\le\beta$ the residual and conditional matter sum average positively and the other four negatively. On constant-invariant lines all six contractions vanish. In [R22 v9 §5.4](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L716-L718) the vector switch of (20) changes the sum from $-M_{\rm cap}$ to $5B_{\rm cap}/3-M_{\rm cap}>0$ on each branch. Field and effective total integrals stay negative; the finite term changes from zero to $-5B_{\rm cap}/3$.

A different comparison **holds the assignment fixed**. With two Dirac fields and one vector of box weight $-18$, take $(a_q,\beta,A)=(-6,84,6000/647)$ in units $\ell_P^2/(360\pi)$, so $a_q/A=-0.647$ and $r=9.058$. In [R22 v9 §6.1](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L738-L768) the throat moments are per half, not per cap branch. Using its [directed bounds](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L811-L846), the sum contribution on each cap arm exceeds $.353(1.544070)-.543966=.00109071$, whereas on each throat half it is below $.353(.38496539)-.13600413=-.00011134733$. The positive normalization factors differ. Thus the **conditional sum** changes sign across geometries, not the field or effective total, both negative on both crossings. The cap's positive sum integral does not imply its pointwise NEC.

These comparisons do not identify sources or transfer the Planck tests of §§4.3–4.4. R22's [all-null-data root](../proofs/anec-wedge-bag/Challenge.lean#L267) uses `A_complete`, not the `A_gh` predicate of our theorem. Even at $r=8.5$, above our sharp DEC threshold, [R22 v9 §5.3](https://github.com/benbromhead/alcubierre_metric/blob/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers/null-complete-bag.md#L485-L487) finds residual DEC for dimensionless cap curvature $10^{-6}$ but not $1/50000$; the intermediate regime $8.43<r<8.6$ is only partly classified there. The extension of (2) in §2 restores its **own** full slices.

**The negative Euler ray: a different WEC chart.** The [Friedmann synthesis R23 v8, Table 2a](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/frw-anec-classification.md#L123-L133) distinguishes (10) from the [restricted product, §3.3](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/frw-anec-classification.md#L388-L414) (A07k.7–8). For $\alpha=0,\beta<0$ the latter gives an **analytical Cauchy WEC counterexample**, not a WEC upgrade of the AdS wave. In fact no open recut of (10) retaining a complete changing-$s$ line can have WEC: NEC forces its constant offset below $\xi_c$ at $s=0$, where the density is negative. The product instead has an inverse conformal factor depending on **both** null coordinates and the transverse pair. Its complete line need not extend to infinite flat affine parameter.

Here are the key comparisons, using the product's normalization $\beta=-1$ (scale the metric by $|\beta|$ for the general case). On its straight axis, with flat parameter $0<v_P<1$, the inverse factor is $u_P=C_Pv_P(1-v_P)$, $C_P=1/2+3\sqrt2/4$. The affine measure $dv_P/u_P^2$ diverges separately at both ends, the axis is achronal by flat null separation and $2\int_0^1 u_P u_P''\,dv_P=-2C_P^2/3$ is absolutely convergent. The uniform floor on $U$ used in §3.5 is absent.

For the residual test let $m_P$ be the product's background Minkowski metric and $E_P=g^{-1}\mathcal P+I/4=u_Pm_P^{-1}\partial^2u_P+(1/4-|du_P|_{m_P}^2/2)I$. Substitution in (1) gives
$$
 g^{-1}D=4[(\operatorname{tr}E_P)E_P-E_P^2-e_2(E_P)I]+3I/4,\qquad
 2e_2(E_P)=(\operatorname{tr}E_P)^2-\operatorname{tr}(E_P^2).
$$
The [uniform estimate](../../logs/20261229T120003Z.md#a-null-block-check-of-the-restricted-product) matters: strict axis signs alone do not justify a fixed neighborhood of the noncompact line. On a normalized vertex section the boost times the radial scale is bounded by a constant times distance to the vertex. Near the degenerate null direction the reflected factor gives a positive first-order correction to the vanishing null entry; the loss from eliminating transverse entries is quadratic. With **sufficiently narrow** chronological diamonds at both ends this gives WEC. The trace $3-8e_2(E_P)>0$ then gives SEC, but the transverse pressure exceeds the density near an axis end, excluding DEC. Both $G,Q$ fail all four tests by the negative average and residual NEC. The transverse Ricci amplitude at the midpoint is $C_P(2+15\sqrt2/4)>11$, ruling out our joint test without a derivative estimate.

The diamonds form a causally convex open region with compact ambient diamonds. In the chart argument of §3.3 the star-shaped spatial projection is diffeomorphic to $\mathbb R^3$; each inextendible vertical interval meets a spacelike Cauchy surface once. The smooth temporal splitting [11, p. 2, Theorem 1.1] applies by global hyperbolicity; the projection argument, **not** that theorem alone, gives the spatial topology. A transverse null exit reaches a regular cut in finite affine time. Neither all-null completeness, inextendibility, a physical field split for negative $\beta$ nor a general classification follows.

The result concerns a specified local law, not the physical conjecture of Graham and Olum [6, pp. 2–3, Condition 1 and discussion], which requires ordinary and induced stresses in a self-consistent semiclassical regime well below Planck curvature. Their (1) prints strict positivity; the formal implication here tests nonnegativity. Strict negativity on the selected line distinguishes neither convention, but zero on other lines would. We do not reduce order as in Parker and Simon [7, §2, pp. 9–11 following (2.9), (2.10)–(2.13)]: scaling the coefficients to zero at fixed ratios makes characteristic curvatures diverge rather than giving a regular perturbation of a fixed background. There is no inference about propulsion or causal shortcuts from conformal flatness.

## 6. Formal scope and reproducibility

All four `Challenge.lean` files share lines 1–221. In `MasterConjecture`, lines 19–64 specify (1); 103–134 give the affine line on all of $\mathbb R$, nonzero null tangent, absolutely continuous timelike exclusion and integral; 158–191 give the smooth Lorentzian metric with timelike coordinate differential, conserved stress, componentwise equation and `MC`, including integrability of the **total** contraction. Lines 199–221 impose residual NEC and a single conformal pullback, without surjectivity. For the wedge, shifted cosh and G3, lines 225–237 give causal-vector WEC and `T_anomW`, 247–265 the causal predicate and both `CauchyTime` endpoint tests (`A_gh`). The corner uses lines 242–260 for the latter and `T_anom 0 β` for NEC. No root assumes amplitude or derivative control.

In particular, the exact A07l conclusion under the three inequalities in §1 is `¬ MC (T_anomW α β) A_gh ∧ ¬ MC (T_anom α β) A_gh`. The two conjuncts use the same witness. The wedge and G3 roots state the WEC negation only; NEC follows by inclusion. The corner root states only the NEC negation. The following links are to the repository export, with statement and proof root lines respectively.

| Project and root (namespace `MasterConjecture`) | Submission → receipts | SHA-256: `Challenge.lean`, then `src/Main.lean` |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/Challenge.lean#L270) / [m2gh_wedge](../proofs/anec-m2gh-wedge/src/Main.lean#L2451) | 198 → [164 plain, 184 paranoid](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d`<br>`4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/Challenge.lean#L269) / [corner_nec_gh](../proofs/anec-corner-nec-gh/src/Main.lean#L3918) | 200 → [166 plain, 185 paranoid](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c`<br>`9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) / [m2gh_wec_gap](../proofs/anec-m2gh-wec-gap/src/Main.lean#L2078) | 201 → [170 plain, 171 paranoid](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824`<br>`ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440` |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/Challenge.lean#L273) / [m2gh_ds_wave](../proofs/anec-m2gh-dswave/src/Main.lean#L4446) | 207 → [176 plain, 186 paranoid](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde`<br>`cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1` |

**Proof map.** In the wedge `Main`, see `aU` (1149), `mir` (1387), `SclM_eq`, `ein_mir_mem_anomW`, `cauchyTime_mir`, `EU_nonneg`, `clause_wedge` (1724–2450). In corner / shifted cosh respectively, `hp_ach` (2076/2126), `φW` (2357/2407), `cauchyTime_W` (2848/2898) and `ΓW_anec` (3352/3402) implement the common lens and axis. Corner `Bw` (3714) is (10) since `Pw` has derivative $T_0-1$; `scl_null`, `nec_C`, `axisOK_C` are at 3771, 3833, 3879. Shifted cosh `wD` (3618) is $-\log U$; `ellD`, `ND`, `LD` (3852–3861) are $\ell,N_D,-\rho_D/Z_D$. See `SclD_comp` (4249), `ND_LD_sign` (4285), `wec_D` (4317), `axisOK_D` (4404). G3 uses `cauchyTime_horo` (1878) and `horo_family_wec_gh` (2049). The extensions, additional sheet, matter tests, DEC/SEC and scale calculations are analytic comparisons, not clauses of the roots.

**Reproducing the tensor calculations.** In the wedge `SclM_eq` swaps the normal and slice roles: the density is `pO` with both coefficient inputs negated. In (14) `LD` multiplies $\eta$, not $g$. The §1 mixed polynomial keeps the Jordan part. Independent [covariant](cauchy-chart-counterexamples.review6.md#independent-runnable-calculation) and [mixed](cauchy-chart-counterexamples.review5.md#reproducible-calculation) matrix checks start with curvature data. The [fourth-order jet calculation](cauchy-chart-counterexamples.review7.md#6-independent-runnable-calculation) and [independent metric calculation](cauchy-chart-counterexamples.review8.md#metric-to-residual) start from metric data; the [affine comparison](cauchy-chart-counterexamples.review8.md#affine-split) tests (18). The linked calculations include inputs and outputs. Finite jets and quadrature are not global estimates. To reproduce (19) by exact polynomial interpolation, keep $S$ formal after differentiation, use $Z=3/2+w$ and evaluate the first line and (4) at $w=0,1,2,3$ for each of $S=0,1$. Both sides are at most cubic in $w$ and affine in $S$, so those eight rational evaluations suffice; they are not samples of physical points. The second line of (19) corrects the linear terms in the [earlier proposed subtraction](cauchy-chart-counterexamples.review8.md#what-the-conformal-state-actually-yields).

The [v5 correctness calculation, §§7–8](cauchy-chart-counterexamples.review9.md#7-separate-journal-only-stress-tests-neither-part-of-v5-nor-lean) and [physics calculation, §§2–4, 7](cauchy-chart-counterexamples.review10.md#2-stress-sources-and-scales) independently recover the coefficients in (19). The endpoint test, offset threshold and uniqueness, crossing vacuum bound and state sensitivity above are analytic, not new comparator results. The moment searches in those reports are diagnostics only.

**Scope of additional evidence.** The separate [plane](../proofs/anec-corner-plane/Challenge.lean#L22) and [symmetric](../proofs/anec-corner-sym/Challenge.lean#L17) corner statements concern inequalities and one-variable endpoint or trapping tests. The [interface statement](../proofs/anec-corner-interface/Challenge.lean#L58) includes algebra, a cubic sign test with bounded fourth-order remainder and conditional umbilicity identities. A finite-order leading term cannot be assumed at the flat joins of (10). None states a spacetime WEC classification or is needed here.

For the separate product, [`CornerCert.corner_cert`](../proofs/anec-corner-cert/Challenge.lean#L31-L57) ([proof](../proofs/anec-corner-cert/src/Main.lean#L134), [receipts 352/355](../proofs/anec-corner-cert/receipts.json)) gives scalar axis, horizon and model inequalities, an integral and reciprocal-square nonintegrability on the **whole** interval. The two end tests, identification of the tensor, uniform estimates, SEC/DEC and Cauchy chart in §5 are analytical, not a four-dimensional WEC receipt.

**Public inputs and order.** At [immutable revision 7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) the public tree entries match the exported bytes of all 36 files: per project `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `SHA256SUMS` and `receipts.json`. Compare each Git blob ID by hashing `blob `, the decimal byte count, a NUL and the exact bytes with SHA-1; the SHA-256 pairs in the table instead hash the raw bytes.

At [revision ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) the four directory tree IDs are unchanged and all nine files for **each** of the three ancillary projects also match their exports. The additional plain/paranoid pairs [234/248](../proofs/anec-corner-plane/receipts.json), [250/257](../proofs/anec-corner-sym/receipts.json) and [266/267](../proofs/anec-corner-interface/receipts.json) report acceptance with exit 0 for their own statement and solution hashes. Their availability does not verify the geometric reductions motivating those tests.

For the four chart projects each project's seven input hashes agree with the receipt metadata; the eight records report acceptance and exit 0 for the indicated statement/proof pairs. Plain runs list `nanoda` and `lean-default`; paranoid additionally lists `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Each configuration compares `Challenge` against `Main` for the single named theorem, enables nanoda and permits only `propext`, `Classical.choice`, `Quot.sound`. The statement files contain proof holes by design, not the submitted proofs. The [archive](../proofs/README.md) specifies Lean `v4.35.0`; Mathlib's manifest `inputRev` is `v4.35.0`, and its resolved revision, Lake pin and reported export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. All eight transitive revision pins agree across the four manifests.

The [recorded internal order](cauchy-chart-counterexamples.review8.md#formal-scope-and-provenance) is wedge, corner, G3, shifted wave for creation, proved submission and plain acceptance; paranoid finishes were G3, wedge, corner, shifted wave. Public directory histories start with a [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), followed by a [receipt update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) for the three non-Friedmann projects. This does not authenticate pre-backfill statement revisions, proof drafts, individual attempts or attribution. The [earlier revision comparison](cauchy-chart-counterexamples.review7.md#1-requests-and-revision-disposition) distinguishes recovery of the first manuscript from the public [second](https://github.com/benbromhead/alcubierre_metric/blob/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers/cauchy-chart-counterexamples.md), [third](https://github.com/benbromhead/alcubierre_metric/blob/a1d557c745da75adde325e13337354989fd598c7/research/papers/cauchy-chart-counterexamples.md) and subsequent [fourth](https://github.com/benbromhead/alcubierre_metric/blob/c1b15f5dd0b1aaac657c7525dc271480b9021e8b/research/papers/cauchy-chart-counterexamples.md) versions. Agent reports apply only to their original digests.

The public manuscript history continues with [v5](https://github.com/benbromhead/alcubierre_metric/blob/e0714ad1301925b98e731e61104ae0c256fc931a/research/papers/cauchy-chart-counterexamples.md), [v6](https://github.com/benbromhead/alcubierre_metric/blob/fd14648b72d3605e8a319e1df41c29136680832e/research/papers/cauchy-chart-counterexamples.md) and [v7](https://github.com/benbromhead/alcubierre_metric/blob/e640c8110542f4a87ad062d74f95a08e31eb96a5/research/papers/cauchy-chart-counterexamples.md). The [v5 record](../../logs/20261228T110002Z.md#cauchy-chart-review) binds reports 9–10 to `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5`; the [v6 record](../../logs/20261229T020002Z.md#cauchy-chart-review) binds reports 11–12 to `5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3`; the [v7 record](../../logs/20261229T220002Z.md#cauchy-chart-review) binds reports 13–14 to `e5a502844497a2cbeb02e4409139382be2be88827f7e2b1396e2f3d81600b5f2`. The [v8 record](../../logs/20261230T130002Z.md#cauchy-chart-review) binds reports 15–16 to [v8](https://github.com/benbromhead/alcubierre_metric/blob/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/papers/cauchy-chart-counterexamples.md) `d6c474055ddca6370a8f8cfd910b84dbcdbbab8c4f0a77fa5797d9b7c5f456c6`. The [v9 record](../../logs/20261231T040002Z.md#cauchy-chart-review) binds reports 17–18 to [v9](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/cauchy-chart-counterexamples.md) `20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403`. None reviews this revision.

The [v8 public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs) matches the nine exported blobs per project for the four roots above and the separate corner certificate. Their transitive revisions agree with [Mathlib’s resolved manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). Pre-backfill proof drafts and attempts remain internal-only where recorded, otherwise unavailable; that sequence is not publicly replayable.

The [v10 record](../../logs/20261231T200004Z.md#cauchy-chart-review) binds [correctness 19](cauchy-chart-counterexamples.review19.md) and [physics 20](cauchy-chart-counterexamples.review20.md) to [v10](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md) `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd`. Both distinguish the one-sided ray in §3.4; the former gives the transverse estimate in §4.2, the latter the embedding convention and §4.3 neck comparison. The [trace estimate](../../logs/20261231T200004Z.md#what-the-new-tests-rule-out) and these refinements are analytical, outside the comparator statements.

The [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/70115021407ca2fe25ea69b602308cf72bdfece2/research/papers/cauchy-chart-counterexamples.md) of the [public v11 revision](https://github.com/benbromhead/alcubierre_metric/commit/9443518cef22d995c357e6f40ddbd3c869c381eb) retains that v10 digest. At v11 the manuscript SHA-256 is `236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2`; [correctness 21](cauchy-chart-counterexamples.review21.md) and [physics 22](cauchy-chart-counterexamples.review22.md) match that target, with report digests `f93a12c5c01dde812b06d1a2995d8a64ec97b12aa233aef3bcd630ab26d6a5bc` and `aeee49f33cd1a91893b27d8e535bb667b2f159d962b511245f26632bdedfbc35`. Neither report reviews v12. At v11 and the [§5 comparison snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1b88a664e3eb4698080826048881fd823fdd6fc6/research/proofs) the same nine blobs per project for the four chart roots and `anec-corner-cert` match the exports.

The reflected cut and trace arguments in §§4.1–4.2 follow report 21 §§3–4. The [residual extrema](../../logs/20270101T110003Z.md#the-uncapped-throat) were checked separately in report 21 §6 and report 22 §3; the latter also gives the vacuum countertest. The [six-tensor bound](../../logs/20270101T110003Z.md#which-stress-sets-the-scale) and [subsequent reduction](../../logs/20270101T120003Z.md#from-residual-bounds-to-a-joint-stress-bound) came after those reviews. The coefficient calculation in §4.4 is analytical, not an additional comparator clause or a conclusion about the cap.

**Analytic provenance.** Compare the [full-fiber argument](../anec/round2/m2gh.md#L328), [planar-line test](../../logs/20261229T020002Z.md#the-throat-beyond-one-crossing), [diamond and weighted tests](cauchy-chart-counterexamples.review12.md#4-cuts-extensions-and-an-obstruction-to-trimming-the-bad-ends), [independent cut discussion](../../logs/20261229T030002Z.md#cauchy-chart-checks) and [observer conversion](../../logs/20261229T100002Z.md#what-a-new-cut-cannot-retain). The interval and two-line arguments in §3.5 and the arbitrary-offset null test in §4.4 are analytic, not new proof submissions. The stronger moment counts and linewise estimates discussed separately in the [offset analysis](../../logs/20261229T020002Z.md#how-many-matter-sign-changes) are not needed or asserted here.

For the additional analytic arguments see the [sharp aperture and tangent signs](../../logs/20261229T220002Z.md#the-sharp-ads-cut), [local plane, proper time and exceptional model term](cauchy-chart-counterexamples.review13.md#2-domains-completeness-and-the-new-proposition), [observer and band comparisons](cauchy-chart-counterexamples.review14.md#1-what-the-cut-and-the-clock-change) and [six-tensor regions](../../logs/20261229T230002Z.md#pointwise-regions-for-the-six-stresses). The observer field in §3.4 is not a boundary-value problem for complete timelike geodesics; no numerical transition for such geodesics is asserted. For the [five-tensor inequalities](../../logs/20261230T130002Z.md#a-simultaneous-energy-test-on-the-shifted-wave), [WEC implication and fixed-vector comparison](../../logs/20261230T130002Z.md#what-the-new-wave-reviews-add) and [full-slice application of Theorem 1](../../logs/20261230T140002Z.md#incoming-chart-and-pulse-checks), the derivations above are analytical, not additions to the exported statements.

The [static timelike countertest](cauchy-chart-counterexamples.review17.md#3-mathematical-attacks-on-the-three-charts) isolates an [earlier escape](../../logs/20261229T220002Z.md#timelike-lines-on-the-full-profile). The [field tail test](cauchy-chart-counterexamples.review18.md#2-which-quantity-is-negative) concerns (20), not a vector state. Both are analytical.

**Source limits.** The original equations in [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) and [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) remain unchecked. Metadata or an erratum cannot settle their conventions or historical overlap. No conclusion here relies on them.

**Limits.** Public source availability and matching receipts are not a clean replay, a certification of the discovery process or verification of the analytic refinements or state interpretation. The [replay limitations](../proofs.md) include a historical manifest warning; matching pins do not reconstruct historical package contents, binaries or caches. Submission requires independent pinned replay with package contents, checker versions and the warning reconciled, separate correctness and physical-relevance reviews with independent calculations on the **same manuscript digest**, and review by a **human specialist in quantum field theory on curved spacetime**.

### 6.1. From the three metrics to the residual

Run the entire shell block on standard input (Node.js v24.20.0, no packages or project files). It forms the connection from the metric, contracts the curvature, differentiates its trace twice and assembles $12q\,g^{-1}D$ from (1). Here $q$ is a **constant clearing factor local to the code**, with both input coefficients and the target covariant residual multiplied by $q$. The independent targets are the Ricci matrices of §§2–3 and the residuals in (4), (11) with its metric part restored, and (14). The code checks every component, not just contractions on the axis. It differentiates the computed mixed residual for the divergence, before imposing join values.

* In order $(u_T,\tau,y_P,z_P)$ use length unit $\mu^{-1}$, hence $\mu=1$, $A=8$, $\beta=8r$. The letters `z,t,e` denote $Z,\tanh u_T,e^\tau$; $W=2w$ and `E4` is $4E$. There is no division by $b'$ at the neck. The planar calculation is local on the full maximally symmetric fiber as well.
* In order $(s,v,\xi,y)$, `u` is $U$ and `h,j,k,m,n` are the first through fifth derivatives of the pulse. For (10), `l` is $L$ and `f,b,c,d,o` are the first through fifth derivatives of $B_0$. The metric coefficient in $D$ is $p_\xi-N_\xi$ with $U$ as in (10), even on the overlap: the additional null matrix has zero trace and annihilates the transverse projector. At $\xi_c$ all derivatives from order two on vanish and $B_0'=-1/L$; at $\xi_*$ all positive-order derivatives vanish. Thus on the left join $g^{-1}D=3I/(2L^2)$; on the right only $(g^{-1}D)^v{}_s=-2Uh''$ can remain, zero on the static lens side. Neither check assumes a vanishing pulse in the continuation.
* In (12) `t` is $t_D$, `a` is $\alpha$, and `b` is $b_D=U^2(1-t_D^2)$. The code checks $dq=0$ for $q=2b_D$, and uses $q\beta=1-4\alpha b_D$. At either pulse edge on either wave all positive-order pulse jets vanish. These substitutions follow from the flat exponential in §3.1. They test exactly the matching tensors; the independent jet identities cover the interiors and simultaneous joins too. The cap graphs and (7) only restrict and reparametrize the smooth tensors, not splice metrics.

Monomials are sorted strings of letters; uppercase letters are reciprocals, and coefficients are exact integers. The comparisons require positive $Z,e^\tau,U,L,b_D$ where used. This is a local symbolic reduction, not a smoothness, sign, global-causality or comparator check.

```sh
node --input-type=module - <<'JS'
const I=[0,1,2,3], vec=f=>I.map(f), mat=f=>vec(i=>vec(j=>f(i,j)))
// Sparse integer Laurent polynomials. U,Z,E denote inverses of u,z,e.
const poly=x=>x instanceof Map ? x : new Map(x===0?[]:
  [typeof x==='string'?[x,1n]:['',BigInt(x)]])
function put(p,m,c){ c+=(p.get(m)??0n); if(c)p.set(m,c); else p.delete(m) }
function add(...xs){const p=new Map; for(const x of xs)for(const [m,c] of poly(x))put(p,m,c); return p}
function mul(...xs){let p=poly(1); for(const x of xs){const t=new Map
  for(const [m,c] of p)for(const [n,d] of poly(x)){
    let k=[...m+n].sort().join('')
    for(const j of 'uzel')while(k.includes(j)&&k.includes(j.toUpperCase()))
      k=k.replace(j,'').replace(j.toUpperCase(),'')
    put(t,k,c*d)
  } p=t
} return p}
const sub=(x,y)=>add(x,mul(-1,y)), sq=x=>mul(x,x), sum=f=>add(...vec(f))
function half(x){const p=new Map; for(const [m,c] of x){if(c%2n)throw Error(m); put(p,m,c/2n)} return p}
function run(name,ds,g,inv,q,alpha,beta,R0,ric,D){
  // alpha,beta,D are scaled by q, a constant under the coordinate derivations.
  function d(i,x){const p=new Map
    for(const [m,c] of poly(x))for(let j=0;j<m.length;j++){
      const a=m[j].toLowerCase(), v=ds[i]?.[a]; if(!v)continue
      const rest=m.slice(0,j)+m.slice(j+1)
      const t=a===m[j]?mul(c,rest,v):mul(-c,rest,sq(m[j]),v)
      for(const [k,h] of t)put(p,k,h)
    } return p
  }
  function zero(x){if(x.size){console.log(x);throw Error(name)}}
  const prod=(A,B)=>mat((i,j)=>sum(k=>mul(A[i][k],B[k][j])))
  const tr=A=>sum(i=>A[i][i]), eye=(i,j)=>Number(i===j)
  const test=(A,B)=>I.forEach(i=>I.forEach(j=>zero(sub(A[i][j],B[i][j]))))
  test(prod(inv,g),mat(eye)); I.forEach(i=>zero(d(i,q)))
  const C=vec(k=>mat((i,j)=>half(sum(l=>mul(inv[k][l],add(
    d(i,g[l][j]),d(j,g[l][i]),mul(-1,d(l,g[i][j]))))))))
  const Ric=mat((i,j)=>sum(k=>add(sub(d(k,C[k][i][j]),d(j,C[k][i][k])),
    sum(l=>sub(mul(C[k][k][l],C[l][i][j]),mul(C[k][j][l],C[l][i][k]))))))
  test(Ric,ric)
  const M=prod(inv,Ric), R=tr(M), M2=prod(M,M); zero(sub(R,R0))
  const J=prod(inv,mat((i,j)=>sub(d(i,d(j,R)),sum(k=>mul(C[k][i][j],d(k,R))))))
  const box=tr(J), rr=tr(M2)
  const out=mat((i,j)=>{const a=M[i][j], b=eye(i,j)
    const h1=add(mul(4,J[i][j]),mul(-4,b,box),mul(b,sq(R)),mul(-4,R,a))
    const h3=add(mul(12,M2[i][j]),mul(-8,R,a),mul(b,3,sq(R)),mul(-6,b,rr))
    return add(mul(12,q,a),mul(-6,q,b,R),mul(alpha,h1),mul(beta,h3))
  })
  test(prod(g,out),mat((i,j)=>mul(12,D[i][j])))
  for(const j of I)zero(sum(i=>add(d(i,out[i][j]),sum(k=>sub(
    mul(C[i][i][k],out[k][j]),mul(C[k][i][j],out[i][k]))))))
  console.log(name, 'Ric 16, scalar 1, residual 16, divergence 4: exact')
  return (label,values,target)=>{
    for(const i of I)for(const j of I){
      const x=sub(out[i][j],mul(12,target[i][j]))
      const y=add(...[...x].map(([m,c])=>mul(c,...[...m].map(k=>values[k]??k))))
      zero(y)
    }
    console.log(label, 'mixed residual 16: exact')
  }
}
const diag=(...v)=>mat((i,j)=>i===j?v[i]:0)
{
  const z='z', t='t', r='r', S=sub(1,sq(t)), W=add(mul(2,z),-3), P=mul(S,'Z','Z','Z','Z')
  const g=diag(1,mul(-1,z,z),sq(mul(z,'e')),sq(mul(z,'e')))
  const inv=diag(1,mul(-1,'Z','Z'),sq(mul('Z','E')),sq(mul('Z','E')))
  const X=mul(-1,S,'Z','Z'), Y=mul(add(z,1),S,'Z','Z')
  const ric=mat((i,j)=>mul(g[i][j],add(mul(-3,X),mul(i?-1:-3,Y))))
  const p=mul(3,P,add(mul(7,z,z),-8,mul(8,r,S),mul(8,t,t,add(mul(3,z,z),mul(-2,z),-3))))
  const E4=mul(P,add(mul(31,W,W,W),mul(216,W,W),mul(331,W),-242,
    mul(S,add(mul(-48,W,W,W),mul(-344,W,W),mul(-512,W),392,mul(32,sub(r,1),add(mul(4,z),1))))))
  run('throat',[{z:t,t:S},{e:'e'}],g,inv,4,-32,mul(32,r),
    mul(-6,add(mul(2,X),Y)),ric,mat((i,j)=>mul(g[i][j],i?mul(-1,E4):mul(4,p))))
}
const u='u', h='h', j='j', Z=sq(u), L2=sq('l'), a='a'
const eta=mat((i,k)=>i+k===1?-1:i===k&&i>1?1:0)
const g=mat((i,k)=>mul(eta[i][k],'U','U')), inv=mat((i,k)=>mul(eta[i][k],Z))
const ds={h:j,j:'k',k:'m',m:'n'}, edge={h:0,j:0,k:0,m:0,n:0}
{
  const f='f', b='b', N=mul(2,u,b,sub(1,mul(L2,f,f)))
  const p2=add(mul(6,f,f),mul(-3,L2,f,f,f,f))
  const ric=mat((i,k)=>add(mul(g[i][k],sub(mul(u,b),mul(3,f,f))),
    i===k&&i===0?mul(2,'U',j):0,i===k&&i===2?mul(2,'U',b):0))
  const D2=mat((i,k)=>add(mul(g[i][k],sub(p2,mul(2,N))),
    i===k&&i===2?mul(2,N,'U','U'):0,
    i===k&&i===0?mul(4,j,add(mul(L2,b),mul('U',sub(1,mul(L2,f,f))))):0))
  const at=run('AdS',[{...ds,u:h},{},{u:f,f:b,b:'c',c:'d',d:'o'}],g,inv,2,0,mul(-1,L2),
    sub(mul(6,u,b),mul(12,f,f)),ric,D2)
  const m=sub(p2,mul(2,N)), c=mul(3,'L','L'), flat={b:0,c:0,d:0,o:0}
  at('AdS s=+/-1',edge,diag(m,m,p2,m))
  at('AdS left',{...flat,f:mul(-1,'L')},diag(c,c,c,c))
  at('AdS right',{...flat,f:0},mat((i,k)=>i===1&&k===0?mul(-4,u,j):0))
}
{
  const t='t', S=sub(1,sq(t)), b=mul(Z,S), q=mul(2,b), beta=sub(1,mul(4,a,b))
  const ell=[h,0,1,0], delta=sub(beta,mul(3,q,a))
  const N=add(mul(4,delta,Z),mul(12,q,a,b))
  const rho=add(mul(delta,Z,Z),mul(-6,q,a,b,Z),mul(3,add(mul(4,q,a),beta),b,b))
  const ric=mat((i,k)=>add(mul(g[i][k],sub(mul(3,b),mul(2,Z))),
    mul(2,ell[i],ell[k]),i===k&&i===0?mul(2,t,j):0))
  const D=mat((i,k)=>sub(mul(N,ell[i],ell[k]),mul(rho,g[i][k])))
  const at=run('shift',[{...ds,u:mul(u,t,h),t:mul(S,h)},{},{u:mul(u,t),t:S}],g,inv,
    q,mul(q,a),beta,sub(mul(12,b),mul(6,Z)),ric,D)
  const m=mul(-1,rho)
  at('shift s=+/-1',edge,diag(m,m,add(m,mul(Z,N)),m))
}
JS
```

Observed output:

```text
throat Ric 16, scalar 1, residual 16, divergence 4: exact
AdS Ric 16, scalar 1, residual 16, divergence 4: exact
AdS s=+/-1 mixed residual 16: exact
AdS left mixed residual 16: exact
AdS right mixed residual 16: exact
shift Ric 16, scalar 1, residual 16, divergence 4: exact
shift s=+/-1 mixed residual 16: exact
```


## References

1. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3#page=5).
2. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/pdf/2509.04049v2#page=3).
3. E. Ayón-Beato and M. Hassaïne, [Higher-dimensional AdS waves and pp-waves with conformally related sources](https://arxiv.org/pdf/hep-th/0612068v1#page=5).
4. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2#page=7).
5. E. D. Carlson et al., [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699v5#page=12).
6. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
7. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1#page=9).
8. A. Bachelot, [Waves in the Witten Bubble of Nothing and the Hawking Wormhole](https://arxiv.org/pdf/1601.03682v3#page=30).
9. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2#page=8).
10. A. Chamblin and G. W. Gibbons, [Supergravity on the Brane](https://arxiv.org/pdf/hep-th/9909130v3#page=2).
11. A. N. Bernal and M. Sánchez, [Smoothness of time functions and the metric splitting of globally hyperbolic spacetimes](https://arxiv.org/pdf/gr-qc/0401112#page=2).
12. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353v4#page=1).
13. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4#page=7).
