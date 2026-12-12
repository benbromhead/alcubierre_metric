# Negative achronal null averages in two non-Friedmann Cauchy charts

## Abstract

For the four-dimensional local model $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$, we ask whether a pointwise energy condition on the residual $D=G-Q$ forces a nonnegative affine average of the **total** tensor $G$ on a complete achronal null geodesic. We give two counterexamples with a Cauchy time coordinate on $\mathbb R^4$. For $\alpha<0$ and $\beta\ge|\alpha|$, a throat of minimum de Sitter slice radius $3\sqrt{|\alpha|}/(4\sqrt2)$ gives residual WEC with $|\beta R^x{}_x(0)|=16\beta/|\alpha|$. For $\alpha=0$ and $\beta<0$, a wave of background AdS radius $\sqrt{-2\beta}$ in a restricted conformal domain gives residual NEC but not WEC. Its mixed Ricci eigenvalues have magnitude $3/(2|\beta|)$ on the pulse; frame components are not uniformly bounded. Both averages converge absolutely. Both charts admit extensions and have other incomplete null geodesics. The results concern the residual signs and global chart conditions, not new metric ansätze, weak-curvature solutions or a realization by quantum fields.

## 1. Statement and conventions

Use signature $(-+++)$, $8\pi G_{\rm N}=1$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$ and $R_{bd}=R^c{}_{bcd}$. The common notation is:

| Symbol | Meaning |
|---|---|
| $g,\eta$ | physical metric of the model and Minkowski metric, respectively |
| $R,G,\Box$ | scalar curvature, Einstein tensor, $\nabla^a\nabla_a$ |
| $\alpha,\beta$ | signed coefficients of dimension length squared |
| $Q,D$ | prescribed local tensor and reconstructed residual, respectively |
| $\lambda,k$ | affine parameter and tangent of the distinguished null line |
| $f,F$ | $1-\alpha R/3$ and the algebraic null Ricci coefficient defined in §4 |
| $V,\lambda_{\rm Ric}$ | test vector and mixed Ricci eigenvalue, not the coordinate $v$ or affine parameter |
| $x,\tau,T$ (§2) | proper normal distance, planar time and global slice time |
| $x,v,\tau,T_0$ (§3) | transverse Minkowski coordinate, null coordinate, lens time and smooth step |

Define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23RR_{ab}+(\tfrac14R^2-\tfrac12R_{cd}R^{cd})g_{ab},\\
Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad G=D+Q. \tag{1}
\end{aligned}
$$

The metric is smooth with $g^{00}<0$ and has one representation $g=\Omega^2\phi^*\eta$ with smooth $\Omega>0$ and smooth $\phi$. The field equation holds componentwise; $G,D$ are smooth, symmetric and covariantly conserved. We require $D(V,V)\ge0$ for all null vectors (NEC), or all causal vectors (WEC), everywhere. No matter equation of motion is supplied for $D$.

`CauchyTime` means that any locally absolutely continuous curve on $\mathbb R$, causal with positive time derivative almost everywhere, has a future endpoint in the chart if its coordinate time is bounded above, and a past endpoint if bounded below. Thus inextendible causal curves cross every time level once. Achronality excludes any absolutely continuous future timelike connection, timelike almost everywhere, between two points of the line. Completeness in the assertion below concerns **that line**, with nonvanishing tangent on the whole affine axis.

**Theorem.** In each row there is such a Cauchy chart and such an achronal null geodesic with $G(k,k)\in L^1(d\lambda)$ and $\int_{\mathbb R}G(k,k)\,d\lambda<0$.

| Result | Coefficients | Residual condition |
|---|---|---|
| A07i | $\alpha<0,\ \beta\ge-\alpha$ | WEC, hence NEC |
| A07h.1 | $\alpha=0,\ \beta<0$ | NEC |

These are two negations of a universal implication, not a classification. In particular the second row does not settle the corresponding WEC question.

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

**Beyond the chart (analytic comparison only).** At fixed $x$ a null geodesic in the planar de Sitter slice reaches $\tau=-\infty$ in finite past affine length proportional to $\int_{-\infty}^0 e^\tau d\tau$. The planar patch extends to full $\mathrm{dS}_3$. On $\mathbb R\times\mathrm{dS}_3$ the same local calculation holds. In global slice time $T$ the conformal product is $d\zeta^2-dT^2+\cosh^2T\,d\Omega_2^2$: bounded time gives endpoints by the speed bounds and compactness of the sphere. Product null geodesics have linear $\zeta$ and complete de Sitter geodesic projections (hyperboloid geodesics satisfy a constant-coefficient linear equation); $b^2\ge b(0)^2$ preserves infinite affine length. The map $e^\zeta n$, with $n$ the unit spacelike hyperboloid position, maps the product conformally into Minkowski space, preserving achronality of the straight null images. This extension has spherical directions, not the original single $\mathbb R^4$ chart. Neither its maximality nor an all-null-complete replacement chart is part of the theorem.

## 3. A wave and a causal domain cut (A07h.1)

Use Minkowski coordinates $s=t+z$, $v=(t-z)/2$, $x,y$, so $\eta=-2ds\,dv+dx^2+dy^2$. Measure lengths in a fixed chart unit for the following profiles. Put $L=\sqrt{-2\beta}$ in these units, $J(a)=e^{-1/a}$ for $a>0$ and zero otherwise, and $\theta(a)=J(a)/(J(a)+J(1-a))$. Define

$$
\begin{aligned}
h(s)&=J(1-s^2),\quad T_0(x)=\theta(x-\log2),\quad x_*=1+\log2,\\
B_0(x)&=1+L^{-1}\int_x^{x_*}(1-T_0(\xi))\,d\xi,\\
U&=h+B_0\ge1,\qquad g=U^{-2}\eta. \tag{6}
\end{aligned}
$$

We use only a lens in which **either** $x<\log2$ **or** $|s|\ge1$. This restriction matters for the residual, not for the sign of the integral.

**Reduction.** The Christoffels are $-(\delta^a_b U_c+\delta^a_c U_b-\eta_{bc}\eta^{ad}U_d)/U$, so

$$
R_{ab}=2U_{ab}/U+\eta_{ab}(B_0''/U-3B_0'^2/U^2),\qquad R=6UB_0''-12B_0'^2.
$$

For a null vector $n$, the Hessian part has only $ss$ and $xx$ entries; squaring with $\eta^{-1}$ leaves only the $xx$ square. Substitution in $G+\beta H^{(3)}$ gives

$$
D(n,n)=-4\beta h''B_0''(n^s)^2+
\frac{2+4\beta B_0'^2}{U}[h''(n^s)^2+B_0''(n^x)^2]. \tag{7}
$$

On the wave side $B_0'=-1/L$, $B_0''=0$, and both terms vanish; indeed $D=3g/(2L^2)$, with **negative** observer density. Elsewhere in the lens $h''=0$, $B_0''=T_0'/L\ge0$, and $2+4\beta B_0'^2=2[1-(1-T_0)^2]\ge0$. Conservation also follows directly: on the static side $D^x{}_x=3B_0'^2+3\beta B_0'^4$ and $D^x{}_x-D^y{}_y=2UB_0''(1-L^2B_0'^2)$, so $\partial_x D^x{}_x=3(B_0'/U)(D^x{}_x-D^y{}_y)$; on the wave side the metric multiple is constant. Smoothness covers the interfaces.

**Reproducing the chart.** Define the upper and lower caps by

$$
\begin{aligned}
q(s)&=\theta(2s+3)/2,\quad d(s,x)=J(1-q(s)e^x)/6,\\
C(s,d)&=\frac{2d}{2d+2(s+2)+\sqrt{4(s+2)^2+d^2}},\\
h_+(s,x)&=C(s,d(s,x)),\qquad h_-(s,x)=-h_+(-s,x).
\end{aligned}
$$

Take $h_-<v<h_+$. The denominator is positive on the indicated arguments. The gap is positive exactly when $2q(s)q(-s)e^x<1$ (at least one $q$ equals $1/2$). For $|s|\le1$ both equal $1/2$, giving the required cut. From unrestricted coordinates $(\tau,s,\xi,y)$ set

$$
x=\xi-\log(1+2q(s)q(-s)e^\xi),\qquad
v=h_-+\frac{h_+-h_-}{1+e^{s-\tau}}. \tag{8}
$$

Both steps are smoothly invertible onto the indicated ranges. Direct differentiation gives $C_s+2d C_d^2\le0$, $C_d d_s\le0$ and $d_x^2\le4d$ (for $a=1-qe^x>0$ use $e^{1/a}\ge a^{-4}/24$). Hence $2\partial_s h_\pm+(\partial_xh_\pm)^2\le0$. Along future causal curves $ds,dv\ge0$, $dx^2+dy^2\le2ds\,dv$, so both $v-h_\pm$ are nondecreasing by completing the square. The inverse time $\tau=s+\log[(v-h_-)/(h_+-v)]$ increases strictly on nonzero future causal vectors, including $ds=0$. If bounded above toward the future, $s$ and the log ratio are separately bounded there; $|v|\le1$ and the causal speed inequality give finite coordinate limits. The lower clearance $v-h_-$ cannot decrease, and the ratio bound prevents the upper clearance from vanishing. Thus the limit is interior. Reverse time for the past. This proves the endpoint property without treating a finite-width timelike tube as a Cauchy domain.

**Axis and extension test.** The entire line $v=x=y=0$ is inside. It remains achronal even in the full conformal Minkowski extension. With $d\lambda=U(s,0)^{-2}ds$, bounded positive $U$ on the axis gives completeness. Compact support of $h'$ gives absolute convergence and

$$
\int G(k,k)\,d\lambda=2\int U(s,0)h''(s)\,ds=-2\int h'(s)^2\,ds<0. \tag{9}
$$

In fact every fixed $x<\log2,y$ with $v=0$ gives a complete achronal line with the same integral: $U$ is bounded on each line and the constant offset drops out of (9). Crossing a cap need not destroy NEC. The larger open domain $\{x<\log2\}\cup\{|s|>1\}$ with unrestricted $v,y$ preserves it by (7), but is not globally hyperbolic. Points $(s,v,x,y)=(0,0,x_j,0)$ with $0<x_j\uparrow\log2$ lie by straight timelike segments in the diamond from $(-1/2,-1,0,0)$ to $(1/2,1,0,0)$ and have no limit there.

A line at fixed $s,x,y$ varying $v$ hits a cap at finite affine distance. The smooth metric (6) exists beyond it, but at $s=0$, every $x>\log2$, (7) on $\partial_s$ gives $h''(0)[2L^2 B_0''+2(1-L^2 B_0'^2)/U]<0$. The full extension therefore loses residual NEC. It is not null complete either: along a flat null ray with $s$ and $x$ both decreasing linearly toward $-\infty$, $U$ grows linearly and $\int U^{-2} |ds|$ converges. No inextendibility or no-extension theorem follows.

## 4. Energy conditions and scales

The following are global tests, in order NEC/WEC/DEC/SEC; a failure means at least one point and direction. The DEC and SEC checks are analytic additions, not clauses of the formal roots.

| Chart | $G$ | $Q$ | $D$ |
|---|---|---|---|
| Throat | no/no/no/no | no/no/no/no | yes/yes/undetermined in general/no |
| Lens | no/no/no/no | no/no/no/no | yes/no/no/no |

A negative total average and residual NEC imply pointwise NEC failure somewhere for both $G$ and $Q$, excluding the other three conditions. For (3) the principal pressures are $(p,-E,-E)$, so DEC requires $p\le E$ and SEC requires $p\ge E$. At $r=1,w=0$, $(\widehat p,\widehat E)=(189/32,75/16)$ violates DEC. For every fixed $r$, $\widehat E$ grows cubically and $\widehat p$ quadratically, excluding SEC. On the static side of (6), put $p_x=D^x{}_x$ and $N_x=p_x-D^y{}_y$. SEC requires $2p_x\ge N_x$. As $x\uparrow x_*$, $B_0''/B_0'^2\to\infty$ by the explicit smooth step, so this fails. These points lie in the lens for $s>3/2$ and suitable $v<0$.

Define $F$ here by $D(n,n)=F R_{nn}-(\nabla^2 f)(n,n)$ in the indicated reductions, continuing the algebraic expression through zeros of $R_{nn}$. For (2), $F=f+2\beta X$ by the two Ricci eigenvalues. Explicitly

$$
f=1-16(Z-1)S/Z^2,\qquad F=1-16(Z-1+r)S/Z^2.
$$

Both minima occur at the throat by differentiation: $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Here $R(0)=-32/(3A)$, $|\beta R^x{}_x(0)|=16r$, and $R''(0)=16\mu^4/9$ along proper distance. The width is $\mu^{-1}$, so even $A|R''(0)/R(0)|=32/3$. For the lens, $f=1$ and (7) gives $F=1-L^2B_0'^2$ on the domain, minimum zero. On the wave $R=-12/L^2$ and every mixed Ricci eigenvalue is $-3/L^2$, so $|\beta\lambda_{\rm Ric}|=3/2$. The eigenvalues miss the null component: $h(0)=e^{-1}$, $h''(0)=-2/e$, the pulse half-width and transverse transition width are one chart unit, and the pulse contributes $2Uh''$ to $\mathrm{Ric}(U\partial_t,U\partial_t)$, unbounded as $x\to-\infty$ at $s=0$. The local orthonormal derivative $U\partial_t$ resolves a coordinate unit on scale $1/U$. Neither example survives simultaneous small amplitude and slow variation in coefficient units: the amplitude test $|\alpha R|,|\beta\lambda_{\rm Ric}|\le9/11$ alone already excludes both. No sampled extrema enter these comparisons.

**Field dictionary, not a state construction.** In $c=\hbar=1$ units let $\ell_P^2=G_{\rm N}$. Tracing (1) on conformally flat metrics gives $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$ with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$. In the prescription of [5, pp. 12–13, (2.5), (2.8)–(2.15)], for counts $(n_0,n_D,n_1)$ of real conformal scalars, Dirac fields and vectors, the local coefficient comparison is

$$
\frac{\alpha}{\ell_P^2}=\frac{n_0+6n_D+12n_1}{360\pi}-48\pi\alpha_0,\qquad
\frac{\beta}{\ell_P^2}=\frac{n_0+11n_D+62n_1}{360\pi}.
$$

Here $+\alpha_0H^{(1)}$ is on their stress side, before multiplication by $8\pi G_{\rm N}$; their positive $3H^4$ density corresponds to our $-H^{(3)}_{tt}$. A finite $R^2$ change shifts the first coefficient, not the second. Their calculation uses flat Robertson–Walker states, not either of our charts. For $n$ scalars and $r=1$ choose $\alpha_0=n/(8640\pi^2)$, giving $A=n\ell_P^2/(360\pi)$, $b(0)/\ell_P=3\sqrt{n/(360\pi)}/(4\sqrt2)$ and $|R(0)|\ell_P^2=3840\pi/n$. Large multiplicity does not reduce the dimensionless derivative ratio above. The lens has $L/\ell_P=\sqrt{2|\beta|/\ell_P^2}$ but its negative $\beta$ cannot come from these counts. Neither field content nor a counterterm supplies the missing residual matter model, a Hadamard state, order reduction, stability or control of omitted terms. Thus even sub-Planckian scalar curvature here requires $n>3840\pi$. The vector contribution to the first numerator is instead $-18$ in [1, (3.3)–(3.5)], equivalent to increasing $\alpha_0$ by $n_1/(576\pi^2)$ at fixed counts. The Euler coefficient is unchanged. The vanishing of $F$ on the wave and its sign change across the throat profile exclude strict positivity; neither test determines a propagating Newton coupling or stability.

## 5. Relation to other results

At the throat the simple Ricci eigendirection is spacelike. On the pulse where $h''\ne0$ the mixed Ricci tensor has a nonzero nilpotent part. Neither has the scalar or timelike-simple Ricci form of a Friedmann metric.

Grisa and Pujolàs [1, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10)] already give this slicing, finite-width conservation law and a quadratic pressure term. Their horizon regularity argument removes an independent traceless contribution proportional to $b^{-4}$; our positive minimum does not enforce that choice. They discuss horizonless bounces and cutoff limitations (p. 10), and choose a vanishing box coefficient for their supersymmetric model, unlike our tunable negative $\alpha$. Our claim is the residual sign and complete-line implication failure, not a new wall geometry. Mehdizadeh, Ziaie and Lobo [2, pp. 3–4, (5)] use a static spherical Morris–Thorne metric; its shape function is not $b$ in (2). Ayón-Beato and Hassaïne [3, p. 5, (16)–(18)] study AdS waves coupled to a nonminimally coupled scalar. Indeed on the wave side put $Y_0=LU=c(s)-x$ and $v=V-c'Y_0+\tfrac12\int c'^2ds$; the metric becomes $L^2Y_0^{-2}(-2ds\,dV+dY_0^2+dy^2+2c''Y_0ds^2)$, of their form, without their matter assumption. Urban and Olum [4, §III (28)–(32), (37)–(38); §V] give anomalous violation on prescribed backgrounds: their $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$, so before restoring gravitational units the local coefficients here are $\gamma_{\rm UO},-2\beta_{\rm UO}$. Their small localized deformation does not impose our all-direction residual test. We identified no equivalent conjunction of signs, parameter range and chart hypotheses in these comparisons. The contribution is closing two gaps in Cauchy-chart coverage, not the geometries or the conformal integration by parts.

| Companion results | Boundary of the comparison |
|---|---|
| [A08a flat rigidity](flat-frw-rigidity.md) | A two-sided complete null geodesic and residual NEC force a constant flat scale factor under the amplitude test $c\le9/11$ or $\beta\ge0,F_{\rm flat}=f-2\beta H^2>0$ everywhere ($H$ the Hubble rate). Neither chart here is flat FRW. |
| [A07d closed rigidity](closed-frw-rigidity.md), [A09b scalar kernels](frw-classification.md) | The closed cosine conclusion needs strip, endpoint and calibration hypotheses. The positive-$\alpha$ scalar implication and flat monotonicity identity concern Friedmann variables, not a spacelike normal or a null pulse. |
| [A01 unrestricted classification](anomaly-classification.md), [A02 small curvature](small-curvature.md) | Dropping Cauchy time changes the admissible witnesses. A02 instead controls amplitudes for $\alpha<0,\beta>3\lvert\alpha\rvert/4$ under NEC; the lens here reuses its domain, not its profile. |
| [A03 positive coupling](positive-coupling.md), [A04 open bounce](open-vacuum-bounce.md) | The closed examples keep both effective factors $f,F$ positive on $10\le\beta/\lvert\alpha\rvert\le28$ with $\alpha<0$; the open negative pair admits a cosmological-constant residual. Neither is needed here. |

There is no inference about propulsion, causal shortcuts or a physical semiclassical ANEC conjecture. Unlike [6, Condition 1], we do not impose a self-consistent quantum state in a sub-Planckian regime. Nor do we reduce order as in [7, §2 after (2.9)]: scaling the coefficients to zero at fixed ratios makes the characteristic curvatures diverge, not a regular perturbation of a fixed background.

## 6. Formal scope and reproducibility

Both internal statements use `MasterConjecture.MC` with `A_gh`. `Challenge.lean` lines 48–64, 103–134 and 158–221 specify (1), the line, the total integral and residual NEC law. The wedge adds `T_anomW` at 235–237 and the root at 270–271; the corner root at 269 uses `T_anom 0 β`, not an amplitude bound. Submitted `src/Main.lean` anchors: wedge `SclM_eq`, `ein_mir_mem_anomW`, `cauchyTime_mir`, `EU_nonneg`, `clause_wedge` (1724–2450); corner `hp_ach`, `φW`, `ΓW_anec`, `scl_null`, `nec_C`, `axisOK_C` (2076 onward). The comparator concerns the chart negations, not extensions, field interpretations or additional tests in §4. The Cauchy predicate and its use are at wedge 258–265 and corner 253–260 in the challenges; the submitted roots begin at Main lines 2451 and 3918 respectively.

| Internal project / root in `MasterConjecture` | Submission → plain receipt | SHA-256: frozen `Challenge.lean`, then submitted `src/Main.lean` |
|---|---|---|
| `anec-m2gh-wedge` / `m2gh_wedge` | 198 → 164 | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d`<br>`4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| `anec-corner-nec-gh` / `corner_nec_gh` | 200 → 166 | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c`<br>`9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |

Internal provenance: M2Open 1556, task 299, AuditH 1577/1584 before lock and 1625 after acceptance; Ripple 1489–1491, Wgh task 334, AuditH 1620 on the corner statement. Both challenges were intact; independent hashing of the retrieved challenge texts and submitted modules matched the listed receipts. Both records report acceptance, exit 0, `nanoda` and `lean-default`, with `propext`, `Classical.choice`, `Quot.sound`. Both declare Lean `v4.35.0` and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. No public bundle of these exact sources, receipts and ordered revisions was identified; resolved manifests and `comparator.json` were unavailable through the status interface. **Internal evidence only, not publicly replayable.** No new verification run is claimed. Hold submission for independent human review by a QFT-on-curved-spacetime specialist.

## References

1. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786#page=5).
2. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/pdf/2509.04049#page=3).
3. E. Ayón-Beato and M. Hassaïne, [Higher-dimensional AdS waves and pp-waves with conformally related sources](https://arxiv.org/pdf/hep-th/0612068#page=5).
4. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925#page=7).
5. E. D. Carlson et al., [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699#page=12).
6. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
7. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1#page=9).
