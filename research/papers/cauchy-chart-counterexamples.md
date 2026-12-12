# Negative achronal null averages in three non-Friedmann Cauchy charts

Version 3

## Abstract

For the four-dimensional local law $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, we construct Cauchy charts on $\mathbb R^4$ where the residual $D=G-Q$ satisfies a pointwise energy condition but the **total** tensor $G$ has a strictly negative, absolutely convergent average on a complete achronal null geodesic. For $\alpha<0$, $\beta\ge|\alpha|$, a throat of minimum de Sitter slice radius $3\sqrt{|\alpha|}/(4\sqrt2)$ gives residual WEC with $|\alpha R(0)|=32/3$ and $|\beta R^x{}_x(0)|=16\beta/|\alpha|$. Two waves use the same restricted conformal domain. At $\alpha=0$, $\beta<0$, the AdS wave gives residual NEC but not WEC; $|\beta\lambda_{\rm Ric}|=3/2$ on the pulse despite unbounded frame components. For $\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$, a shifted cosh profile gives residual WEC even on the whole conformal Minkowski domain. Its simple Ricci eigenvalue is $3/(4\alpha+2\beta)$, but the scalar curvature diverges to $-\infty$ at both transverse ends. All three certified charts extend and have incomplete null geodesics off the selected line. These are mathematical counterexamples for a local tensor law, not weak-curvature solutions or a realization by quantum fields.

## 1. Statement and conventions

Use signature $(-+++)$, $8\pi G_{\rm N}=1$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$ and $R_{bd}=R^c{}_{bcd}$. The common notation is:

| Symbol | Meaning |
|---|---|
| $g,\eta$ | physical metric of the model and Minkowski metric, respectively |
| $R,G,\Box$ | scalar curvature, Einstein tensor, $\nabla^a\nabla_a$ |
| $\alpha,\beta$ | signed coefficients of dimension length squared |
| $Q,D$ | prescribed local tensor and reconstructed residual, respectively |
| $\lambda,k$ | affine parameter and tangent of the distinguished null line |
| $V,n,\lambda_{\rm Ric}$ | test vector, null test vector and real mixed Ricci eigenvalue |
| $f,F$ | $1-\alpha R/3$ and the algebraic null Ricci factor when the Schouten restriction in §4 holds |
| $c$ | common pointwise upper bound on $\lvert\alpha R\rvert$ and every $\lvert\beta\lambda_{\rm Ric}\rvert$ |
| $x,\tau,T,\zeta$ | throat proper normal coordinate, planar time, global slice time and conformal normal coordinate |
| $s,v,\tilde v,\xi,\sigma$ | wave null coordinates, shifted second null coordinate, transverse coordinate and lens time |
| $h,T_0,U$ | common pulse, smooth transverse step and inverse wave conformal factor |
| $L,\kappa$ | AdS background radius and inverse length for the shifted cosh profile |

Define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23RR_{ab}+(\tfrac14R^2-\tfrac12R_{cd}R^{cd})g_{ab},\\
Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad G=D+Q. \tag{1}
\end{aligned}
$$

The metric is smooth with $g^{00}<0$ and has one representation $g=\Omega^2\phi^*\eta$ with smooth $\Omega>0$ and smooth $\phi$. The field equation holds componentwise; $G,D$ are smooth, symmetric and covariantly conserved. We require $D(V,V)\ge0$ for all null vectors (NEC), or all causal vectors (WEC), everywhere. No matter equation of motion is assumed for $D$.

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
g=dx^2+b^2[-d\tau^2+e^{2\tau}(dy^2+dz^2)],\qquad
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

Differentiation gives $p'=-3K(p+E)$, the only nontrivial conservation equation. The observer density is **$E$**, not $p$: $D(V,V)=-E g(V,V)+(p+E)(V^x)^2$. This is why a sign test for a cosmology with timelike normal cannot simply be copied.

**Sign certificate.** Put $w=\log\cosh(\mu x)$, $Z=3/2+w$, $S=e^{-2w}$. Then $X=-S/b^2$, $Y=(Z+1)S/b^2$. Divide both $p$ and $E$ by the positive $AS/b^4$. The resulting expressions are

$$
\begin{aligned}
\widehat p&=3[7Z^2/8-1+rS+(1-S)(3Z^2-2Z-3)],\\
\widehat E&=P(w)+S[B(w)+(r-1)(4Z+1)],\\
P(w)&=31w^3/4+27w^2+331w/16-121/16,\\
B(w)&=-12w^3-43w^2-32w+49/4. \tag{4}
\end{aligned}
$$

The first line is positive for $Z\ge3/2$. It suffices to bound the second at $r=1$. If $B\ge0$, monotonicity gives $w\le7/25$ and $S\ge(1-w)^2$. Expanding $P+(1-w)^2B$ gives a lower bound $75/16-573w/16+241w^2/4+43w^3$ since $199/4-19w-12w^2\ge43$. Replace $w^3$ by its tangent $3a^2w-2a^3$ at $a=6/25$; the resulting upward quadratic has negative discriminant. If $B<0$, then $w\ge27/100$ and $S\le(1+w+w^2/2)^{-2}$. All eight coefficients of $P(1+w+w^2/2)^2+B$ in powers of $w-27/100$ are positive by expansion. This proves WEC without a sampled minimum.

**Chart and line.** Let $\zeta(x)=\int_0^x b^{-1}dx$. Since $b(0)\le b\le b(0)+|x|$, $\zeta$ ranges over $\mathbb R$. The Minkowski map $(e^{-\tau}\cosh\zeta,e^{-\tau}\sinh\zeta,y,z)$ has multiplier $\Omega=b e^\tau$. On causal curves $|d\zeta|\le d\tau$ and $|dy|,|dz|\le e^{-\tau}d\tau$, proving the two endpoint conditions. Set $\tau=\zeta$, $y=z=0$, $d\lambda=b\,dx$. The product metric $g/b^2$ makes this a null geodesic affine in $\zeta$; rescaling gives the displayed affine parameter on all of $\mathbb R$. Strict $|d\zeta|<d\tau$ excludes a timelike shortcut. Equation (3)'s Ricci entries give

$$
G(k,k)=-2Y/b^2,\qquad \int G(k,k)\,d\lambda=-2\int_{\mathbb R}Y/b\,dx<0. \tag{5}
$$

Exponential decay of $S$ gives absolute convergence.

**Beyond the chart (analytic comparison only).** A null geodesic of a planar slice at fixed $x$ has zero normal acceleration, yet finite past affine length proportional to $\int_{-\infty}^0 e^\tau d\tau$. Extend the planar patch to full $\mathrm{dS}_3$. On $\mathbb R\times\mathrm{dS}_3$ the same local signs hold. In global slice time $T$ the conformal product is $d\zeta^2-dT^2+\cosh^2T\,d\Omega_2^2$. The map $e^\zeta n_H$, with $n_H$ the unit spacelike hyperboloid position, embeds it conformally in Minkowski space. Bounded time gives endpoints by the speed bounds and compactness of the sphere. The selected line has fixed angle and $T=\zeta$; strict $|d\zeta|<dT$ still excludes shortcuts. Product null geodesics have linear $\zeta$ and complete de Sitter projections (hyperboloid geodesics satisfy a constant-coefficient linear equation); $b^2\ge b(0)^2$ preserves infinite affine length. This proves null completeness, not by itself completeness of every causal type. The extension has spherical directions, not the original single $\mathbb R^4$ chart. We return to inextendibility in §3.4.

## 3. Two waves on one Cauchy domain

### 3.1. Domain and common line argument

Write $s=t+z$, $v=(t-z)/2$ and $\eta=-2ds\,dv+d\xi^2+dy^2$. In this section all coordinate values and dimensional constants are numerical values in a fixed length unit; e.g. a unit of $\xi$ is one chart unit, not a fixed proper distance. Put $g=U^{-2}\eta$ for $U(s,\xi)>0$. Define $J(a)=e^{-1/a}$ for $a>0$ and zero otherwise, $\theta(a)=J(a)/(J(a)+J(1-a))$, and $h(s)=J(1-s^2)$. These functions are smooth, including the joins. The nontrivial pulse and step are not analytic at their support or transition edges.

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

For the cap slopes, $C_s+2d C_d^2\le0$: with $j=2(s+2)$, $m_c=\sqrt{j^2+d^2}$ and $a_c=m_c+j$, this reduces for $d>0$ to $2j^2a_c\le m_c(2d+a_c)^2$. For $j\ge0$ use $a_c\ge2j$; for $j<0$ use $a_c=d^2/(m_c-j)$. Also $C_d d_s\le0$ since $d_s$ can be nonzero only for $j>0$, and $d_\xi^2\le4d$ by $e^{1/a}\ge a^{-4}/24$ at $a=1-qe^\xi>0$. Thus $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le0$.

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

The integrand is absolutely integrable before the integration by parts. The certified axis is $\xi=y=v=0$; the rest of the sheet is a direct consequence of the same calculation.

### 3.2. The AdS corner: a cut needed for the sign (A07h.1)

For $\alpha=0$, $\beta<0$, take

$$
\begin{aligned}
L&=\sqrt{-2\beta},\quad T_0(\xi)=\theta(\xi-\log2),\quad \xi_*=1+\log2,\\
B_0(\xi)&=1+L^{-1}\int_\xi^{\xi_*}(1-T_0(u))\,du,\qquad U=h+B_0\ge1 .
\end{aligned}\tag{10}
$$

Equation (9) is $-2\int h'^2 ds$ independently of transverse offset. In (8), $R=6UB_0''-12B_0'^2$ and

$$
M=(UB_0''-3B_0'^2)I+2U(B_0''\partial_\xi\otimes d\xi-h''\partial_v\otimes ds).
$$

The last summand in parentheses squares to zero and annihilates the transverse projector. Applying §1 gives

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

* In (10) the negative transverse end has $U\sim-\xi/L$, and the positive end has $U=1+h(s)$. The flat null line $\xi=s,\ v=s/2,\ y=0$ costs finite affine length $\int U^{-2}ds$ toward $-\infty$. In its past tail $h=0$, so $Y_0=LB_0=\mathrm{const}-\xi$ gives the exact Poincaré AdS metric. The finite affine length here is not a scalar-curvature singularity. For example, in the AdS hyperboloid coordinates $W=L^2/Y_0$, $Z^\mu=L(t,z,y)/Y_0$, $W'=(Y_0^2-t^2+z^2+y^2)/Y_0$, one has $-WW'+\eta_{\mu\nu}Z^\mu Z^\nu=-L^2$ with induced metric from $-dW\,dW'+\eta_{\mu\nu}dZ^\mu dZ^\nu$. The ray limits to $W=0$, $Z^0=-L$, $Z^1=Z^2=0$ and finite $W'$. A small hyperboloid neighborhood on the $W>0$ side has $s=L(Z^0+Z^1)/W<-1$ and $\xi<\log2$, so one can continue locally across that horizon. This does not restore the lost global sign of (11).
* In (12) both ends have exponentially growing $U$. The same flat null line is incomplete at **both** ends, with $R\to-\infty$. In fact every finite-affine escape of a null geodesic in the full domain has this divergence. Its image is a straight Minkowski null line, extendible at any finite Minkowski parameter. With constant $\xi$, bounded $h$ makes its physical affine length infinite in each direction. Otherwise $|\xi|\to\infty$ and (13) applies. The formal name of the wave therefore does not imply regular de Sitter ends.

**Regularity of possible extensions (analytic argument).** A proper isometric embedding as an open subset of a connected $C^2$ Lorentzian spacetime of the same dimension would allow a null geodesic segment to leave the subset at finite affine parameter. Indeed, reachability by finite broken null geodesics is an equivalence relation with open classes: near each point choose four independent smooth-in-frame null directions in a local orthonormal frame, then compose the four short geodesic steps with signed affine times. The derivative at zero has those directions as columns, so the inverse function theorem gives a neighborhood. Connectedness gives one class. On a path from inside to outside take the first exit; the last interior segment is the required null geodesic. Consequently the null-complete full-slice extension of §2 has no such extension, and neither does the full domain of (12), since its escaping segment would have divergent scalar curvature at a regular point. The latter is **inextendible in this regularity class but null incomplete**. This argument does not address lower regularity, nor make any of the three original charts inextendible.

## 4. Energy conditions and scales

### 4.1. Global signs and possible matter

Entries are in order NEC/WEC/DEC/SEC. A failure means at least one point and direction. DEC asks for future causal or zero energy flux for future timelike observers; SEC tests the trace-reversed tensor on timelike vectors. The DEC and SEC tests are analytic additions.

| Chart | $G$ | $Q$ | $D$ |
|---|---|---|---|
| Throat (2) | no/no/no/no | no/no/no/no | yes/yes/partly undetermined/no |
| AdS corner lens (10) | no/no/no/no | no/no/no/no | yes/no/no/no |
| Shifted cosh lens (12), also its full domain | no/no/no/no | no/no/no/no | yes/yes/no/no |

A negative total average and residual NEC give $Q(k,k)\le G(k,k)<0$ somewhere, excluding all four conditions for both $G$ and $Q$. For a residual with density $\rho$ and principal pressures $(p_\perp,-\rho,-\rho)$ satisfying WEC, DEC requires $p_\perp\le\rho$ and SEC requires $p_\perp\ge\rho$.

* In (3) these variables are $E,p$. At the throat $\widehat E-\widehat p=4(r-1)-39/32$, ruling out DEC at least for $1\le r<167/128$; for larger $r$ its global status is not decided here. For every fixed $r$, $\widehat E$ grows cubically and $\widehat p$ quadratically in the tail, excluding SEC.
* In (10) the negative wave density rules out WEC and DEC. Static SEC requires $2p_\xi\ge N_\xi$. As $\xi\uparrow\xi_*$, $B_0''/B_0'^2\to\infty$ by the explicit step, so this fails. These points are in the lens for $s>3/2$ and suitable $v<0$.
* In (14) the principal pressure is $p_\perp=Z_D N_D-\rho_D$. At $\chi=0$, $Z_DN_D-2\rho_D=-(4\beta+6\alpha)b_D^2<0$, excluding SEC. As $\xi\to-\infty$ the same difference grows as $2\delta Z_D^2>0$, excluding DEC. Both tests are available inside the lens.

**A restricted matter test.** For (3) one can reconstruct a minimally coupled canonical scalar with $\psi'(x)=\sqrt{E+p}$ and potential $\mathcal V(\psi(x))=(E-p)/2$. The derivative is strictly positive, so the potential is smooth on the attained open field interval. Conservation yields $\psi''+3K\psi'=\mathcal V'(\psi)$. Likewise (14) admits $d\psi/d\chi=\sqrt{N_D}$ and $\mathcal V=\rho_D-Z_D N_D/2$; conservation implies its scalar equation since $d\psi$ never vanishes. These are inverse constructions, not independently selected matter models or states for $Q$.

For (10) a **single** smooth canonical scalar with a smooth potential obeying its Klein–Gordon equation cannot supply the whole residual. In a neighborhood spanning $\xi_*$ at $s>3/2$ inside the lens, null directions tangent to constant $\xi$ have zero residual contraction. Their contractions with $d\psi$ must vanish since a canonical null stress is a square. They span the tangent three-plane, hence locally $\psi=\psi(\xi)$. In the flat tail the entire gradient vanishes and the constant value is critical for $\mathcal V$. The regular equation $B_0^2\psi''-2B_0 B_0'\psi'=\mathcal V'(\psi)$ with that value and zero derivative at $\xi_*$ has only the constant continuation locally, contradicting $N_\xi>0$ immediately to the left. This excludes neither more general matter nor other metrics at those coefficients.

### 4.2. Effective factors, amplitudes and derivatives

The restricted Schouten test used in the companion results requires $\mathcal P=(\mathrm{Ric}-Rg/6)/2=\nu g+d_0\,\omega^2$ at each point for a covector $\omega$. Then $F=f-4\beta\nu$ and $D(n,n)=F R_{nn}-(\nabla^2 f)(n,n)$ by (1). This definition does not divide by $R_{nn}$. It is not a propagator, ghost or stability test.

**Throat.** Here $\nu=-X/2$, so

$$
f=1-16(Z-1)S/Z^2,\qquad F=1-16(Z-1+r)S/Z^2 .
$$

Both minima occur at the throat by differentiation: $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Both tend to one, hence change sign. We have $R(0)=-32/(3A)$, $|\beta R^x{}_x(0)|=16r$, $R''(0)=16\mu^4/9$ in proper distance and width $\mu^{-1}=\sqrt{A/8}$. Thus $A|R''(0)/R(0)|=32/3$.

**AdS corner.** Here $f=1$ and $F=1-L^2B_0'^2$ on the lens, minimum zero. On the wave $R=-12/L^2$ and all mixed Ricci eigenvalues are $-3/L^2$, so $|\beta\lambda_{\rm Ric}|=3/2$. The spectrum misses the null term. The pulse has $h(0)=e^{-1}$, $h''(0)=-2/e$; its half-width and the transverse step width are one chart unit. In the unit frame $e_0=U\partial_t$ the pulse contributes $W_0=2Uh''$ to $\mathrm{Ric}(e_0,e_0)$, unbounded as $\xi\to-\infty$ at $s=0$. There $e_0(e_0 W_0)/W_0=6U^2-2U/e$ in inverse squared chart units. This is a frame-component rate, not an invariant norm. The local sampling length for one coordinate unit scales as $1/U$.

**Shifted cosh.** Here $f=1-4\alpha b_D+2\alpha Z_D$ has minimum $1-2\alpha b_D$. In (13) the mixed eigenvalues are $3b_D$ and $3b_D-2Z_D$ (triple). For $t_D h''\ne0$ the Schouten tensor is a metric multiple plus **two** independent terms $\ell^2+t_D h''ds^2$. No other metric multiple leaves rank at most one: the triple eigenvalue fixes that multiple. Thus no global scalar $F$ of the restricted kind exists. Instead the algebraic part $D+\nabla^2 f$ has two null-contraction factors:

$$
(D+\nabla^2 f)(n,n)=2F_\ell\,\ell(n)^2+2F_s t_D h''(n^s)^2,\qquad
F_\ell=f+2\beta(Z_D-b_D),\quad F_s=f-2\beta b_D=2\alpha Z_D .
$$

Their algebraic minima are $1-2\alpha b_D$ and $2\alpha b_D$, respectively, at $Z_D=b_D$ (continue the coefficients through zero contractions). In particular $F_s=0$ for $\alpha=0$. The transverse proper scale near $\chi=0$ is $\kappa^{-1}$ per chart unit. At the ends $|\nabla R|/|R|=12 Z_D^{3/2}|t_D|/|12b_D-6Z_D|\sim2\sqrt{Z_D}$, using the spacelike norm away from zeros of $R$. The spectrum itself is unbounded there.

For a simultaneous test one could demand $c\le9/11$ and, for instance, small $B_*|(\nabla^2 R)(e_i,e_j)|/|R|$ in a specified orthonormal frame wherever $R\ne0$, with $B_*=\max(|\alpha|,|\beta|)$ and the corresponding numerator required to vanish at zeros. **None** survives even the amplitude part, independently of the derivative cutoff. There is no derivative-only impossibility claim. These are analytic values and asymptotics, not sampled extrema.

### 4.3. Field dictionary and Planck scales

Restore gravitational units by dividing curvature-normalized stress by $8\pi G_{\rm N}$. Set the speed of light and $\hbar$ to one, $\ell_P^2=G_{\rm N}$. In conformally flat metrics $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$, with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$. In the prescription of Carlson et al. [5, pp. 12–13, (2.5), (2.7)–(2.15)], for counts $(n_0,n_D,n_1)$ of real conformal scalars, Dirac fields and vectors, the local coefficients are

$$
\frac{\alpha}{\ell_P^2}=\frac{n_0+6n_D+12n_1}{360\pi}-48\pi\alpha_0,\qquad
\frac{\beta}{\ell_P^2}=\frac{n_0+11n_D+62n_1}{360\pi}. \tag{16}
$$

Their $+\alpha_0H^{(1)}$ is on the stress side before multiplication by $8\pi G_{\rm N}$; their $+3H^4$ density is our $-H^{(3)}_{tt}$ for flat Friedmann expansion rate $H$. Their evaluation is in the conformal vacuum on flat Robertson–Walker backgrounds, not these charts. In Grisa–Pujolàs [1, pp. 10–11, (3.4), (3.6)–(3.9)] the trace coefficients of $\Box R$ and $-E_4$ correspond respectively to $\alpha/(8\pi G_{\rm N})$ and $\beta/(16\pi G_{\rm N})$. Their Majorana count is $N_{1/2}=2n_D$. The vector weight **$-18$ is in (3.8)** instead of $+12$ in (16), equivalent to increasing $\alpha_0$ by $n_1/(576\pi^2)$ at fixed counts. The Euler weight is unchanged. Equation (3.9) is their supersymmetric specialization with zero box coefficient before a finite $R^2$ shift.

* For $n_0$ scalars alone at $r=1$, take $\alpha_0=n_0/(8640\pi^2)$. Then $A=n_0\ell_P^2/(360\pi)$, $b(0)^2/\ell_P^2=n_0/(1280\pi)$, $\mu^{-2}/\ell_P^2=n_0/(2880\pi)$ and $|R(0)|\ell_P^2=3840\pi/n_0$. Even getting below one at the center needs $n_0>3840\pi$, without reducing the derivative ratio in §4.2.
* The corner has $L/\ell_P=\sqrt{2|\beta|/\ell_P^2}$ and $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the wave. Its negative $\beta$ cannot come from these nonnegative counts.
* For the shifted cosh example one may tune $\alpha_0=n_0/(17280\pi^2)$ for $n_0>0$ scalars alone, giving $\alpha=0$, $\beta=n_0\ell_P^2/(360\pi)$. Then $\kappa^{-2}/\ell_P^2=n_0/(180\pi)$ and at $\chi=0$, $R\ell_P^2=1080\pi/n_0$. No finite multiplicity makes either transverse end uniformly sub-Planckian.

These matches supply neither a Hadamard state with stress $Q$ nor control of omitted terms or of perturbations.

## 5. Relation to other results

At the throat the simple Ricci eigendirection is spacelike. The AdS pulse has a nonzero nilpotent part where $h''\ne0$. The shifted cosh metric has a spacelike simple direction and generally also a nilpotent part. None has the scalar or timelike-simple Ricci form of a Friedmann metric.

**Closest slicing comparisons.** Grisa and Pujolàs [1, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10)] already have the de Sitter slicing, finite-width conservation law $p'+3K(p+E)=0$ and a quadratic pressure term. Their horizon regularity argument removes an independent traceless stress proportional to $b^{-4}$; our positive minimum does not enforce that choice. Their cutoff warning on p. 10 is for negative-state-constant bounces neglecting the anomaly, not a bound proved for (2). Their supersymmetric prescription differs from our tunable negative $\alpha$.

Bachelot [8, §VII, pp. 29–31, (VII.2)–(VII.7)] considers the **Lorentzian Hawking wormhole** on $\mathbb R^2\times S^2$, not just a planar patch. Reverse his $(+---)$ line-element sign and restore a radius $a_H>0$. His proper radial variable and $\operatorname{arsinh}$ coordinate then give exactly the full-slice form of §2 with $b_H(x)=\sqrt{x^2+a_H^2}$ and $\zeta_H=\operatorname{arsinh}(x/a_H)$. He gives conformal flatness, zero scalar curvature and a negative null contraction using $\bar T=\bar R\bar g/2-\overline{\mathrm{Ric}}$. To compare without importing curvature signs, in our convention $X=-a_H^2/b_H^4$, $Y=2a_H^2/b_H^4$, hence $R=0$ and $G(k,k)=-4a_H^2/b_H^6$ with the affine normalization of (5). The crossing line is again complete and achronal. But $D(k,k)=(1+2\beta X)G(k,k)<0$ far out on either end for **any fixed** coefficients. Both throats are smooth, positive and asymptotically linear, but his algebraic tail fails residual NEC; the exponentially small $S$ and its derivatives in (2)–(4) allow WEC. Mehdizadeh, Ziaie and Lobo [2, pp. 3–4, (5)] instead use a static spherical Morris–Thorne metric; its areal-radius shape function is not $b$.

**Waves.** On the AdS side of (10) put $Y_0=LU=C_0(s)-\xi$ and $v=\tilde v-C_0'Y_0+\tfrac12\int C_0'^2ds$. Then the metric is $L^2Y_0^{-2}(-2ds\,d\tilde v+dY_0^2+dy^2+2C_0''Y_0 ds^2)$. This is the AdS wave form of Ayón-Beato and Hassaïne [3, p. 5, (16)–(20)] with their profile $-2C_0''Y_0$, without their nonminimal scalar field equations. Urban and Olum [4, §III (28)–(32), (37)–(38); §V] give anomalous violation on prescribed backgrounds: their $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$, giving our local weights $\gamma_{\rm UO},-2\beta_{\rm UO}$ before the gravitational factor. Their small localized deformation does not impose our all-direction residual test.

**Map to companion results.** The point of separating these three examples from the Friedmann reductions is the spacelike normal and the null dependence, not a claim of priority for the geometries.

| Result | Hypotheses and comparison |
|---|---|
| [A08a flat rigidity](flat-frw-rigidity.md), (3)–(6) | In flat FRW, a two-sided complete null geodesic and residual NEC force constant scale factor if either $c\le9/11$ (the common ceiling in §1) or $\beta\ge0$ and $F_{\rm flat}=f-2\beta H^2>0$ everywhere. Lowercase $f>0$ alone does not substitute for this test. |
| [A07d closed rigidity](closed-frw-rigidity.md), [A09b scalar kernels](frw-classification.md) | The closed cosine result needs strip, endpoint and calibration hypotheses. The positive-$\alpha$ implication and flat monotonicity argument with residual NEC use Friedmann variables. |
| [A01 unrestricted classification](anomaly-classification.md), [A02 small curvature](small-curvature.md) | A01 drops Cauchy time. A02 already covers the **entire A07i wedge for NEC**, even with arbitrarily small $c>0$, since $\alpha<0,\ \beta>3\lvert\alpha\rvert/4$ suffices. A07i adds **WEC**, not smallness. The waves reuse A02's lens, not its profile. |
| G3, [open FRW root](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) | For $\alpha<0,\ 0\le\beta<-\alpha$, a horospheric open bounce $a(t)=a_0\cosh(\omega_0 t)$, $\omega_0^2=1/(\beta-\alpha)$, $a_0^{-2}=5/[2(-\alpha-\beta)]$, gives the WEC chart negation. The edge $\beta=-\alpha$ belongs to A07i. G3 is a separate Friedmann result, not a fourth non-Friedmann chart. |
| [A03 positive coupling](positive-coupling.md), [A04 open bounce](open-vacuum-bounce.md) | The closed examples keep both effective factors $f,F$ positive on $10\le\beta/\lvert\alpha\rvert\le28$ with $\alpha<0$. The open negative pair admits a tuned cosmological-constant residual $-\Lambda g$, $\Lambda=-3\beta/\alpha^2$. |

The result concerns a specified local law, not the physical conjecture of Graham and Olum [6, pp. 2–3, Condition 1 and discussion], which requires ordinary and induced stresses in a self-consistent semiclassical regime well below Planck curvature. We do not reduce order as in Parker and Simon [7, §2, pp. 9–11 following (2.9), (2.10)–(2.13)]: scaling the coefficients to zero at fixed ratios makes characteristic curvatures diverge rather than giving a regular perturbation of a fixed background. There is no inference about propulsion or causal shortcuts from conformal flatness.

## 6. Formal scope and reproducibility

All four `Challenge.lean` files share lines 1–221. In `MasterConjecture`, lines 19–64 specify (1); 103–134 give the affine line on all of $\mathbb R$, nonzero null tangent, absolutely continuous timelike exclusion and integral; 158–191 give the smooth Lorentzian metric with timelike coordinate differential, conserved stress, componentwise equation and `MC`, including integrability of the **total** contraction. Lines 199–221 impose residual NEC and a single conformal pullback, without surjectivity. For the wedge, shifted cosh and G3, lines 225–237 give causal-vector WEC and `T_anomW`, 247–265 the causal predicate and both `CauchyTime` endpoint tests (`A_gh`). The corner uses lines 242–260 for the latter and `T_anom 0 β` for NEC. No root assumes amplitude or derivative control.

In particular, the exact A07l conclusion under the three inequalities in §1 is `¬ MC (T_anomW α β) A_gh ∧ ¬ MC (T_anom α β) A_gh`. The two conjuncts use the same witness. The wedge and G3 roots state the WEC negation only; NEC follows by inclusion. The corner root states only the NEC negation. The following links are to the repository export, with statement and proof root lines respectively.

| Project and root (namespace `MasterConjecture`) | Submission → receipts | SHA-256: `Challenge.lean`, then `src/Main.lean` |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/Challenge.lean#L270) / [m2gh_wedge](../proofs/anec-m2gh-wedge/src/Main.lean#L2451) | 198 → [164 plain](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d`<br>`4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/Challenge.lean#L269) / [corner_nec_gh](../proofs/anec-corner-nec-gh/src/Main.lean#L3918) | 200 → [166 plain](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c`<br>`9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) / [m2gh_wec_gap](../proofs/anec-m2gh-wec-gap/src/Main.lean#L2078) | 201 → [170 plain, 171 paranoid](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824`<br>`ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440` |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/Challenge.lean#L273) / [m2gh_ds_wave](../proofs/anec-m2gh-dswave/src/Main.lean#L4446) | 207 → [176 plain](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde`<br>`cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1` |

**Proof map.** In the wedge `Main`, see `aU` (1149), `mir` (1387), `SclM_eq`, `ein_mir_mem_anomW`, `cauchyTime_mir`, `EU_nonneg`, `clause_wedge` (1724–2450). In corner / shifted cosh respectively, `hp_ach` (2076/2126), `φW` (2357/2407), `cauchyTime_W` (2848/2898) and `ΓW_anec` (3352/3402) implement the common lens and axis. Corner `Bw` (3714) is (10) since `Pw` has derivative $T_0-1$; `scl_null`, `nec_C`, `axisOK_C` are at 3771, 3833, 3879. Shifted cosh `wD` (3618) is $-\log U$; `ellD`, `ND`, `LD` (3852–3861) are $\ell,N_D,-\rho_D/Z_D$. See `SclD_comp` (4249), `ND_LD_sign` (4285), `wec_D` (4317), `axisOK_D` (4404). G3 uses `cauchyTime_horo` (1878) and `horo_family_wec_gh` (2049). The extensions, additional sheet, matter tests, DEC/SEC and scale calculations are analytic comparisons, not clauses of the roots.

**Evidence and order.** The recorded creation → submission → finish times on 12 December 2026 (UTC, seconds truncated) are 07:35:28 → 07:36:07 → 07:37:48 for 164; 07:44:59 → 07:46:00 → 07:48:20 for 166; 08:19:15 → 08:19:46 → 08:21:20 and 08:27:17 for 170/171; 08:36:30 → 08:37:44 → 08:39:33 for 176. Reported internal chronology: wedge proposal 1556–57, task 299, checks 1577/1584 and 1625; corner 1489–91, task 334, checks 1620/1643; task 337, G3 and shifted cosh checks 1705/1728. These reports do not independently authenticate the order of internal discussions. The [revision register](../../DISCOVERIES.md) records v1 (`becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4`) then v2 (`8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0`); v3 adds A07l and the G3 comparison.

The complete paginated statement and Main texts, with display numbers removed and terminal LF restored, hash to the pairs above. The challenges were intact. The five records report acceptance, exit 0; plain runs list `nanoda` and `lean-default`. Each exported `comparator.json` specifies `Challenge` versus `Main`, the named root, `enable_nanoda` and permitted axioms `propext`, `Classical.choice`, `Quot.sound`. The [archive](../proofs/README.md) includes Lean `v4.35.0`, resolved manifests and [replay instructions and limitations](../proofs.md). Mathlib's manifest `inputRev` is `v4.35.0`; its resolved revision, Lake pin and recorded export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. The four manifests agree on transitive revisions. This does not verify historical build caches or remove the historical manifest warning.

These are local exports and recorded comparator results, not an independent replay or a verification of the pipeline. At the [public snapshot checked](https://github.com/benbromhead/alcubierre_metric/tree/899f25485cbeac8072c2596927489be03e62fe7b/research) the exact proof bundle and an ordered public history of statement and proof revisions were not established. The internal history is not publicly replayable from that snapshot; a later backfill is not an original revision chain. No fresh comparator run is claimed. Independent replay and human specialist review in quantum field theory on curved spacetime remain necessary before submission.

## References

1. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3#page=5).
2. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/pdf/2509.04049v2#page=3).
3. E. Ayón-Beato and M. Hassaïne, [Higher-dimensional AdS waves and pp-waves with conformally related sources](https://arxiv.org/pdf/hep-th/0612068v1#page=5).
4. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2#page=7).
5. E. D. Carlson et al., [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699v5#page=12).
6. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
7. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1#page=9).
8. A. Bachelot, [Waves in the Witten Bubble of Nothing and the Hawking Wormhole](https://arxiv.org/pdf/1601.03682v3#page=30).
