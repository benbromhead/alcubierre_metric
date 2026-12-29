# Global open Friedmann bounces with $\alpha,\beta<0$ in the tensor law and a positive cosmological constant

## Abstract

We solve the unreduced fourth-order open Friedmann–Robertson–Walker (FRW) equation $G+\Lambda g=T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ globally for every $\alpha,\beta<0$. For $r=\beta/\alpha>0$ the tuned solution has $\Lambda|\alpha|=3r$ and a quartic minimum of radius $\sqrt{-\alpha}$. A first integral prevents recollapse. We obtain exponential lower bounds on the radius and limiting Hubble rates at both ends. The solution is nonperturbative: $|\alpha R(0)|=6$, $|\alpha\ddot R(0)/R(0)|=1+2r$, and the metric derivative and null coefficient start at $-1$ and $-1-2r$ and cross zero. The full hyperbolic spacetime is geodesically complete and $C^0$-inextendible. On a complete achronal null line the total source has an absolutely convergent, negative affine integral. The sign follows from the open FRW obstruction of Burwig and Easson; the contribution here is existence for the prescribed source.

The Lean 4 record covers the chart counterexamples by a tuned construction. Analytically, for each prescribed $\Lambda>0$ we obtain a quartic bounce, a relatively open set of displaced homogeneous data with one simple bounce, and three-turn solutions arbitrarily near the quartic data. The residual is exactly $-\Lambda g$. No turn passes simultaneous unit bounds on curvature and relative scalar derivatives in the active coupling units. For $r\ge200$ a complete single-bounce solution attains the sharp **upper** bound on the null coefficient at a turn. A different mixed scalar–Ricci amplitude has unattained turn infimum $12/11$ as the parameters vary.

The required Euler sign is incompatible with the anomaly of unitary parity-preserving four-dimensional conformal field theories with a unique stress tensor, even after finite $R^2$ shifts. We distinguish a trace match from a solution of the tensor equation. Within this open vacuum law with a minimum, a different coefficient triple can match the same trace only on an explicit $\cosh$ family with $0<r<1$. Matching a positive Euler coefficient there requires negative radiation in the residual. No quantum state is constructed.

## 1. The existence question

In an open Friedmann–Robertson–Walker (FRW) universe, the Einstein tensor has a simple affine null average. In the normalization $d\lambda=a\,dt$, when the boundary term vanishes and the integral converges, it is

$$
-2\int_{\mathbb R}\left(\frac{H^2}{a}+\frac{1}{a^3}\right)dt,
\qquad H=\frac{\dot a}{a}.
$$

Burwig and Easson [1, v2, p. 2, theorem and (6)] consider nonstatic, null-complete models with bounded curvature invariants. With complete spatial slices, positive $C^2$ scale factor on $\mathbb R$ and both affine ends complete, [2, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)] gives an independent-endpoint lower-limit obstruction without assuming absolute convergence. Reading off the Einstein tensor of a chosen scale factor thus answers a different question from ours: **does a prescribed curvature source with only a cosmological-constant residual admit such a global solution?** Smooth local evolution through a minimum does not control either end or integrability.

Mamaev and Mostepanenko [3, pp. 10–11, (1)–(6), (12)–(15), (18)] use $+---$, conformal time and a negative source sign in (2). They remove the fourth derivatives by finite renormalization after (5) and retain an open-space contribution with comoving density proportional to $a^{-4}$ ($J_{00}=a^{-2}$). Their expanding branch (15) approaches Milne expansion. Gao, Anderson and Link [5, (2.1), §III, (4.1)–(4.6)] include a radiation-free exact **closed** de Sitter solution as well as order reduction. The four-sphere continuation of Hawking, Hertog and Reall [14, (2.27)–(2.28)] likewise gives closed de Sitter; an open slicing of that geometry has $X=H^2-a^{-2}>0$ and cannot turn. Here we keep the fourth derivatives and curvature $-1$, with neither an independent radiation term nor asymptotic matching. Constants in our estimates can depend on the couplings. The primary equations of [4, 11–13, 17] remain unchecked; we draw no comparison or priority inference from their abstracts.

This archived companion gives the detailed ODE proof behind [the FRW synthesis, §5.2, Theorem 6](frw-anec-classification.md). Its scope is the negative Euler quadrant, not a separate classification or a semiclassical existence claim.

## 2. Model and statement

Use $8\pi G_{\mathrm N}=1$, signature $(-+++)$, and

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd}.
$$

Write $G_{ab}=R_{ab}-Rg_{ab}/2$ and $\Box=\nabla^a\nabla_a$. Our signs and normalizations are fixed by

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R
 +\tfrac12 g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23RR_{ab}
 -\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14g_{ab}R^2,\\
T^Q_{ab}&=-\tfrac{\alpha}{6}H^{(1)}_{ab}-\beta H^{(3)}_{ab}.
\end{aligned}\tag{1}
$$

The superscript $Q$ labels a local tensor, not an asserted expectation value. In particular, *vacuum plus $\Lambda$* means precisely that the **residual tensor** $G-T^Q$ (called the classical part in the formal laws below) is $-\Lambda g$. It does not specify a vacuum state of a field theory.

The negative signs refer to the parameters $\alpha,\beta$ of (1), **not** to two negative action coefficients. Moving the first term to the left gives the metric sector $R-\alpha R^2/6$ in Einstein–Hilbert normalization: the $R^2$ coefficient is positive since inverse-metric variation of that invariant gives $-H^{(1)}$ (§6.2). The other tensor is conserved on conformally flat metrics but is not a second local curvature-squared metric variation. We compare the **expanded tensors** in [10, v1, p. 7, (2.3)–(2.5) and following text] and [5, v1, p. 9, (2.13a–b)]: both have our first tensor and the opposite third. The inverse-metric variation printed before the expansion in [10, (2.3)] has a positive prefactor, unlike the explicit minus in [5, (2.13a)]. We use the direct variation below, not that shorthand; this comparison concerns the indicated preprints.

**Notation.** The ODE symbols below are local to this companion. In particular, $U,D,F$ mean the synthesis's $U_s,D_s,\mathcal F_{\rm ode}$, **not** its scalar $R/6$, residual tensor or null coefficient.

| Symbol | Meaning |
|:--|:--|
| $S,\ S_{\rm cl},\ T^Q$ | Total $G$, residual $G-T^Q$, and prescribed local term; $\rho,P$ are comoving density and isotropic pressure |
| $t,\ a,\ H,\ u$ | Cosmic time, radius, $\dot a/a$, $a^{-2}$; dot means $d/dt$ |
| $X,\ Y$ | $H^2-u,\ \dot H+u$; open FRW curvature variables |
| $\sigma,\ r,\ d$ | $\sqrt{-\alpha},\ \beta/\alpha,\ \Lambda\sigma^2/3$; tuned value $d=r$ |
| $s,\ \ell,\ h,\ p,\ q$ | $t/\sigma,\ \log(a/\sigma),\ \ell',\ h',\ p'$; prime on ODE variables means $d/ds$ |
| $U,\ D,\ E,\ A$ | $\sigma^2(u,X,Y,R/6)$ respectively; $U_b$ denotes $U$ at a quartic minimum |
| $L,\ F,\ V$ | Dimensionless residual density divided by three, right side of $q'=F$, auxiliary quantity in (9) |
| $f,\ F_{\rm eff}$ | $1-\alpha R/3,\ f-2\beta X$; metric-action derivative and null-Ricci coefficient |
| $\eta,\ \lambda,\ k$ | Conformal time, affine parameter with $d\lambda=a\,dt$ on the chosen line, its tangent |
| $\ell_{\rm P},\ \mathcal M$ | Planck length and active squared length $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $h_*,\ a_\pm$ | Positive limiting magnitude of $h$ and future/past radius prefactors |
| $\zeta,\ \zeta_E$ | Full Lorentzian and Euclidean $R^2$ counterterm coefficients |
| $K_r,\ m_r,\ z_T$ | $1+r,\ \max(1,r),\ p-U$ at a turn (for $z_T$) |
| $K,\ K_*,\ B_T$ | Frame Hessian tuple in §3, propagator bound in §6.1, mixed turn amplitude in §6.3 |
| $\mathcal W,\ \mathcal J$ | Scaled Euler density divided by 24, $D(D+E)$; first-tensor part $2hA'-AE$ of $L$ |
| $\kappa,\ U_c,\ N_c,\ Z_c$ | In the exceptional family: squared limiting dimensionless rate, central $U$, their sum, $\operatorname{sech}^2(\sqrt\kappa\,s)$ |
| $\widetilde\alpha,\widetilde\beta,\widetilde\Lambda;\ \bar\alpha,\bar\beta,\bar d$ | Alternative dimensional constants; $\widetilde\alpha/\sigma^2,\widetilde\beta/\sigma^2,\widetilde\Lambda\sigma^2/3$ in the **original** units |
| $C_{\rm rad},\ \omega$ | Signed coefficient of $a^{-4}$ in geometric density; $\widetilde\alpha/\widetilde\beta$ for $\widetilde\beta>0$ |

**Theorem 1 (open vacuum bounce).** For every pair of real numbers $\alpha<0$, $\beta<0$, put

$$
\sigma=\sqrt{-\alpha},\qquad r=\frac{\beta}{\alpha}>0,
\qquad \Lambda=\frac{3r}{\sigma^2}=-\frac{3\beta}{\alpha^2}>0.
\tag{2}
$$

There exists a smooth, positive, even scale factor $a$ on $\mathbb R$ for which the metric on $\mathbb R^4$

$$
g=-dt^2+a(t)^2\bigl(dx^2+e^{2x}(dy^2+dz^2)\bigr)
\tag{3}
$$

satisfies all components of $G=S=-\Lambda g+T^Q$. Its unique minimum is $a(0)=\sigma$, with $a(t)-\sigma$ of order four there. It is strictly expanding for $t>0$, with $H$ and $\dot H$ bounded on $\mathbb R$ and $a(t)\ge\sigma\exp(c(|t|/\sigma-1))$ for some $c>0$. The chart is conformally flat and $t$ is a Cauchy time. It contains a complete affinely parametrized achronal null geodesic $\Gamma$, with tangent $k$, such that

$$
S(k,k)\in L^1(\mathbb R,d\lambda),\qquad
\int_{\mathbb R} S(k,k)\,d\lambda
=-2\int_{\mathbb R}\frac{H^2+a^{-2}}{a}\,dt<0.
\tag{4}
$$

In (4) the tensor is evaluated along $\Gamma$. The explicit cosmic-time equality is an **analytic identity**; the exported chart result (5) uses integrability and strict negativity, not this formula. The order of quantifiers in (2) matters: $\Lambda$ is **chosen**, not prescribed independently of the couplings.

### The chart-level implication

We spell out the predicates in the formal statement. A spacetime is a smooth Lorentzian metric on the single chart $\mathbb R^4$ with $g^{00}<0$ and $x^0=t$. Conformal flatness here requires a smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and a smooth positive function $\Omega$ on the domain such that $g=\Omega^2\phi^*\eta_{\rm M}$, where $\eta_{\rm M}$ is Minkowski space's metric. Surjectivity onto Minkowski space is not required.

A future causal curve has locally absolutely continuous components, with $t'>0$ and $g(c',c')\le0$ almost everywhere; timelike means strict inequality. The predicate $A_{\rm gh}$ requires every such causal curve on $\mathbb R$ with $t$ bounded above to have a future endpoint in the chart, and every one with $t$ bounded below to have a past endpoint. Thus inextendible causal curves cross each time slice exactly once. This is a Cauchy-time condition in the given coordinates, not a characterization of all globally hyperbolic metrics in arbitrary coordinates. Achronality forbids even an absolutely continuous future timelike segment joining two points of the line.

All three matter laws require conformal flatness, a smooth symmetric conserved total source $S$, and a decomposition $S=S_{\rm cl}+T^Q$ with smooth symmetric conserved $S_{\rm cl}$. The null law $\mathcal T_N$ requires $S_{\rm cl}(v,v)\ge0$ for every null $v$; the weak law $\mathcal T_W$ requires this for every causal $v$. The vacuum law $\mathcal T_\Lambda$ retains the weak law and requires $S=-\Lambda g+T^Q$ for **some** constant $\Lambda\ge0$. These are conditions on the residual, not on the total null contraction.

Let $\mathrm{MC}(\mathcal T,A)$ assert that for every spacetime $g$, every $S\in\mathcal T(g)$ satisfying $G=S$ and $A(g,S)$, and every affine geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere zero null tangent and achronal image, integrability of $S(k,k)$ implies a nonnegative integral. The precise certified conclusion is

$$
\bigwedge_{j\in\{\Lambda,W,N\}}
\left(\forall\alpha,\beta\in\mathbb R,\quad
\alpha<0\ \Longrightarrow\ \beta<0\ \Longrightarrow
\neg\mathrm{MC}(\mathcal T_j(\alpha,\beta),A_{\rm gh})\right).
\tag{5}
$$

Theorem 1 supplies one witness per pair for all three conjuncts. The proof below first solves the dynamics and then checks the chart and null average.

## 3. Reduction without dividing by the expansion rate

Set $u=a^{-2}$, $X=H^2-u$ and $Y=\dot H+u$. The spatial metric inside parentheses in (3) is the upper half-space metric on $\mathbb H^3$ after $w=e^{-x}$, hence has curvature $-1$. With spatial indices $i,j$, the time-dependent connection terms are $\Gamma^0_{ij}=Hg_{ij}$ and $\Gamma^i_{0j}=H\delta^i_j$; the spatial connection is that of the unit slice. Contracting gives

$$
R_{00}=-3(X+Y),\qquad R_{ij}=(3X+Y)g_{ij},\qquad R=6(2X+Y).
$$

The mixed temporal-spatial components vanish. For a tensor of this isotropic form denote its temporal component by $\rho$ and its spatial coefficient by $P$, so $B_{ij}=P g_{ij}$. For $G$ these data give $\rho=3X$ and $\rho+P=-2Y$. In (1) one uses $\nabla_i\nabla_jR=-H\dot R g_{ij}$, $\Box R=-\ddot R-3H\dot R$ and $R_{ab}R^{ab}=9(X+Y)^2+3(3X+Y)^2$. The resulting pairs are

$$
\begin{aligned}
\rho_1&=-6H\dot R+3RY,&\rho_1+P_1&=2(\ddot R-H\dot R)+4RY,\\
\rho_3&=-3X^2,&\rho_3+P_3&=4XY.
\end{aligned}
$$

In particular it is $G-T^Q=G+(\alpha/6)H^{(1)}+\beta H^{(3)}$ whose density and pressure must be $\Lambda,-\Lambda$. Write these as $\rho_{\rm cl},P_{\rm cl}$ before imposing the equation.

Use dimensionless time $s=t/\sigma$, with primes now denoting $d/ds$, and set

$$
a(t)=\sigma e^{\ell(s)},\quad h=\ell',\quad p=h',\quad q=p',
\quad U=e^{-2\ell},\quad U'=-2hU.
$$

Then $\sigma H=h$, $\sigma^2 X=h^2-U$, $\sigma^2 Y=p+U$ and $\sigma^2R=6A$, where $A=2h^2+p-U$. Writing $D=h^2-U$ and $E=p+U$, substitution gives

$$
\begin{aligned}
\sigma^2\rho_{\rm cl}/3&=D+rD^2+2hA'-AE=:L,\\
-\sigma^2(\rho_{\rm cl}+P_{\rm cl})/2
 &= (1+2rD)E+A''-hA'+2AE=:q'-F.
\end{aligned}\tag{6}
$$

Indeed $A'=4hp+q+2hU$ and $A''=4p^2+4hq+q'+2pU-4h^2U$. Thus the two functions in (6) are

$$
\begin{aligned}
L&=h^2-U+r(h^2-U)^2+U^2+2Uh^2+6h^2p+2hq-p^2,\\
F&=-(1+2r(h^2-U))(p+U)-3hq-6p^2-2pU+2h^2U+2U^2.
\end{aligned}\tag{7}
$$

Solve the smooth autonomous system

$$
(h,p,q,\ell)'=(p,q,F,h),\qquad (h,p,q,\ell)(0)=(0,0,0,0).
\tag{8}
$$

The second equation of (6) then gives $\rho_{\rm cl}+P_{\rm cl}=0$. To see that the first is a constraint propagated by (8), differentiate (7) using $D'=2hE$. The derivatives of $2hq$ and $-p^2$ cancel in their $2pq$ terms, leaving

$$
L'=2h\big[(1+2rD)E-2U^2-2Uh^2+2Up+6p^2+3hq+q'\big]
=2h(q'-F).
$$

Consequently $L=L(0)=-1+r+1=r$. This proves (2) directly from the data. Recovering the evolution by dividing the constraint derivative by $h$ would have been singular at the bounce; (6) gives the evolution there as well.

**Reproducing the tensor reduction.** As a check independent of constraint propagation, work at $\sigma=1$ in the orthonormal coframe $dt,a\,dx,ae^xdy,ae^xdz$. The sectional entries $R_{0i0i}=-(D+E)$ and $R_{ijij}=D$ for $i\ne j$ give $R_{abcd}R^{abcd}=12[(D+E)^2+D^2]$. Let $\epsilon=(-1,1,1,1)$, $b=(-3(D+E),3D+E,3D+E,3D+E)$, $K=(6A'',-6hA',-6hA',-6hA')$, with $j_0=q'$ a **free** jet in $A''$. For each index $i=0,\ldots,3$, without summing that index, form

$$
\begin{aligned}
R&=\epsilon\cdot b,\qquad \Box R=\epsilon\cdot K,\\
\mathcal H_{1i}&=2K_i-2\epsilon_i\Box R+\epsilon_i R^2/2-2Rb_i,\\
\mathcal H_{3i}&=\epsilon_i(b_i^2-b\cdot b/2+R^2/4)-2Rb_i/3,\\
6b_i-3\epsilon_i R-\mathcal H_{1i}-6r\mathcal H_{3i}
&=\begin{cases}18L&i=0,\\-18L-12(j_0-F)&i>0.\end{cases}
\end{aligned}
$$

The dots here are ordinary component sums. This checks (6) off shell, including the time sign in the Ricci square. For an exact finite check substitute the Cartesian grid $h=-2,\ldots,2$, $p=-1,0,1$, $q,j_0=0,1$, $U,r=1,2,3$. The 540 substitutions suffice by interpolation: the separate degrees are at most $(4,2,1,1,2,1)$ in that order. The off-diagonal entries vanish by spatial isotropy. This is a polynomial check conditional on the frame geometry, not a test of a sampled trajectory.

## 4. A priori control and global existence

### Positivity and the finite-time estimate

Fix $r>0$. The following estimates hold for **any** solution of (8) on $[0,T)$, $T>0$. Near zero $h'''(0)=F(0,0,0,1)=2r+1>0$, whereas $h(0)=h'(0)=h''(0)=0$. Thus $h>0$ immediately to the right of zero. Introduce

$$
V=2q+6hp+\bigl(2-2(r-1)U\bigr)h+\frac{4r}{3}h^3,
\qquad C=\frac{(r-1)^2}{6}+4(r+1).
$$

The choice of $V$ has two purposes. Multiplication by $h$ recovers all the terms of $L$ involving $q$ and $h^2p$, while differentiation cancels the $hq$ and $h^2p$ terms from $2F$. More precisely,

$$
\begin{aligned}
hV&=p^2+L+U-(r+1)U^2+h^2+\tfrac r3 h^4\\
  &=p^2+(1-U)\bigl(r+(r+1)U\bigr)+h^2+\tfrac r3 h^4.
\end{aligned}\tag{9}
$$

At a first positive zero of $h$ we would have $\ell=\int_0^s h(v)\,dv>0$ and hence $0<U<1$. The right side of (9) would be strictly positive and the left side zero. By continuity, $h$ stays positive on $(0,T)$, and so do $\ell$ and $V$. In particular $U$ decreases from $1$.

Differentiation, using $q'=F$, gives

$$
\begin{aligned}
V'&=2F+6p^2+6hq+(2-2(r-1)U)p+4(r-1)h^2U+4rh^2p\\
  &=4(r+1)U^2+2(r-1)Up-2U-6p^2\\
  &=CU^2-2U-\tfrac16\bigl((r-1)U-6p\bigr)^2.
\end{aligned}\tag{10}
$$

This square completion does not require $r-1$ to have a fixed sign. Since $V(0)=0$ and $V'\le C$, (9) implies for $0<s<T$

$$
0<V\le Cs,\qquad rh^3\le 3V\le 3Cs,\qquad p^2\le hV\le hCs.
\tag{11}
$$

### Continuation by truncation

Here are explicit bounds that also give a direct global existence construction. For $0<T'\le T<\infty$, let

$$
\begin{aligned}
M&=CT,\qquad B_0=1+3M/r,\qquad B_1=1+B_0M,\\
B_2&=\tfrac12\bigl(5M+6B_0B_1+(2r+4)B_0\bigr),\\
B&=B_0+B_1+B_2+B_0T.
\end{aligned}
$$

Every solution of (8) on $[0,T')$ has sup norm at most $B$ there. Indeed, (11) gives $h\le B_0$ and $|p|\le B_1$ by separating values below and above $1$ in absolute value. Solving for $2q$ in $V$, the terms $V$ and $4rh^3/3$ cost at most $M$ and $4M$, and $|2-2(r-1)U|\le 2r+4$. Thus $|q|\le B_2$. Finally $0\le\ell\le B_0T$. The crucial point is that $B$ uses $T$, not the unknown first exit time.

Let $\Phi$ be the vector field in (8). Clamp each coordinate to $[-B-1,B+1]$ by a map $P_B$ and solve $z'=\Phi(P_B z)$ from zero. This field is bounded and globally Lipschitz: $P_B$ is nonexpansive in sup norm and the derivative of $\Phi$ is bounded on the compact convex cube. For Lipschitz constant $K_{\rm Lip}$ and $K_{\rm Lip}\delta<1$, the integral map $z\mapsto z_0+\int_{s_0}^s\Phi(P_B z(v))\,dv$ contracts the complete space of continuous curves on each successive interval of length $\delta$. The same construction works backwards, and uniqueness joins the intervals.

A first hit of the cube boundary before $T$ would be preceded by a solution of the true equation with norm at most $B$, which by continuity excludes the hit. For negative times let $J(h,p,q,\ell)=(-h,p,-q,\ell)$. Since $\Phi(Jz)=-J\Phi(z)$ and $P_BJ=JP_B$, the curve $Jz(-s)$ solves the same truncated problem. The forward bound applies to it as well. Hence the true problem has a solution on $(-T,T)$ for every $T$. Taking $T=n+1$ and using local Lipschitz uniqueness on overlaps gives a solution on $\mathbb R$. Differentiating (8) inductively gives smoothness. As an **analytic** deduction from local uniqueness (not an exported conjunct of the Lean root (5)), $z(s)=Jz(-s)$, so $h,q$ are odd and $p,\ell$ even, and integrating the leading cubic term $h(s)=((2r+1)/6)s^3+O(s^5)$ gives

$$
a(t)=\sigma\left(1+\frac{2r+1}{24}(t/\sigma)^4+O((t/\sigma)^6)\right).
$$

This is a bounce in the sense of contraction followed by expansion, despite $\ddot a(0)=0$.

### Uniform control on the ends

The finite-time bounds alone do not give the decay of $1/a$. Fix $0<s_0\le s<T$ on any forward solution, and put $U_0=U(s_0)$ and $m=r(1-U_0)>0$. By monotonicity of $U$ and (9), $hV\ge m$. Since $V>0$, (10) now gives

$$
(\log V)'\le\frac{CU^2}{V}\le\frac{CUh}{m}=-\frac{C}{2m}U'.
$$

Integration yields the time-independent estimates

$$
\begin{gathered}
V(s)\le W:=V(s_0)\exp\!\left(\frac{CU_0}{2m}\right),\\
\frac mW\le h(s)\le(3W/r)^{1/3},\qquad p(s)^2\le h(s)W.
\end{gathered}\tag{12}
$$

For the global solution take $s_0=1$ and $c=m/W$. Integrating $h\ge c$ from $1$ and using $\ell\ge0$ on $[0,1]$, then reflecting, gives $\ell(s)\ge c(|s|-1)$ on $\mathbb R$. Equations (11)–(12) and symmetry give constants $C_H,C_P$ with $|h|\le C_H$ and $|p|\le C_P$ everywhere. In physical time,

$$
\begin{aligned}
a(t)&\ge\sigma,\qquad a(t)\ge\sigma e^{-c}e^{c|t|/\sigma},\\
|H|&\le C_H/\sigma,\qquad |Y|\le(C_P+1)/\sigma^2.
\end{aligned}\tag{13}
$$

Thus no assumption about convergence of $H$ or the pointwise sign of $Y$ is needed for the null integral.

## 5. The global chart and the null line

The metric (3) is smooth, Lorentzian and has $g^{00}=-1$. Define conformal time $\eta(t)=\int_0^t a(v)^{-1}\,dv$ and again put $w=e^{-x}$. The map and factor

$$
\phi=(w\sinh\eta,w\cosh\eta,y,z),\qquad \Omega=a/w
$$

satisfy $\phi^*\eta_{\rm M}=-w^2d\eta^2+dw^2+dy^2+dz^2$, proving the required conformal identity globally. The range of $\eta$ is bounded by (13); the chart does not cover an entire Minkowski wedge.

For any future causal curve, with parameter $v$, the metric gives almost everywhere

$$
|dx/dv|\le\sigma^{-1}dt/dv,\qquad
|dy/dv|,\ |dz/dv|\le\sigma^{-1}e^{-x}dt/dv.
$$

If $t$ is bounded above, it has a finite future limit by monotonicity. Integrating the first inequality shows $x$ is Cauchy on that end, so $e^{-x}$ is bounded there. The other two inequalities then give limits for $y,z$. The past argument with a lower time bound is identical after reversing the intervals of integration. This proves $A_{\rm gh}$.

By (6)–(8), the source $S=G$ differs from $T^Q$ by precisely the residual tensor $-\Lambda g$. Both $G$ and $-\Lambda g$ are smooth, symmetric and conserved, by the contracted Bianchi identity and metric compatibility, respectively. Equivalently, for $G$ the time component of conservation reduces to $3\dot X-6HY=0$ and the spatial ones vanish by spatial isotropy (the mixed components vanish, the spatial coefficient depends only on $t$, and comoving worldlines are geodesic). For causal $v$, $-\Lambda g(v,v)\ge0$, with equality on null vectors. This verifies the three law memberships without imposing any pointwise positivity on $G$.

Let $\tau$ be the inverse of $t\mapsto\int_0^t a(v)\,dv$. This map is onto $\mathbb R$ because $a\ge\sigma$, and $\tau'=1/a(\tau)$. Choose

$$
\Gamma(\lambda)=(\tau(\lambda),\eta(\tau(\lambda)),0,0),
\qquad k=(a^{-1},a^{-2},0,0).
$$

The tangent is nonzero and null. Differentiating its first two components in $\lambda$ gives $-H/a^2$ and $-2H/a^3$, canceled by $\Gamma^0_{11}=a^2H$ and $\Gamma^1_{01}=\Gamma^1_{10}=H$ contracted with $k$. The transverse accelerations vanish, proving affine completeness of the indicated geodesic. Along a future timelike segment, $dx/dv<(dt/dv)/a$ almost everywhere, so $\eta(t)-x$ strictly increases by absolute continuity. It vanishes identically on $\Gamma$, proving achronality in the full chart.

Finally $G(k,k)=R_{ab}k^ak^b=-2Y/a^2$. The affine measure is $a\,dt$, so (13) gives

$$
\int_{\mathbb R}|S(k,k)|\,d\lambda
\le \frac{2(C_P+1)e^c}{\sigma^3}\int_{\mathbb R}e^{-c|t|/\sigma}\,dt<\infty.
$$

The bound evaluates to $4(C_P+1)e^c/(c\sigma^2)$. For the **analytic identity** (4), not an exported conjunct of (5), apply Burwig–Easson [2, (2.6)] on $[t_1,t_2]$, or simply use $\frac{d}{dt}(H/a)=(\dot H-H^2)/a$:

$$
-2\int_{t_1}^{t_2}\frac{Y}{a}\,dt
=-2\left[\frac{H}{a}\right]_{t_1}^{t_2}
 -2\int_{t_1}^{t_2}\left(\frac{H^2}{a}+\frac{1}{a^3}\right)dt.
$$

The two endpoint terms vanish independently by (13). The bulk integral is finite and strictly positive before multiplication by $-2$, since $a^{-3}>0$. This proves (4) and hence (5). In particular the violation does not depend on a principal value or on allowing an infinite negative integral. $\square$

**Whole spacetime (analytic, not part of (5)).** There is no spatial excision: $w=e^{-x}$ covers the full upper half-space. In the conformal product, causal projections are 1-Lipschitz in $\eta$; completeness of $\mathbb H^3$ gives an endpoint at every finite interior time limit. Thus every constant-$t$ slice is Cauchy in the usual sense. Equivalently, causal reachability is hyperbolic distance at most the elapsed conformal time, since minimizing arcs exist. Diamonds are closed in a compact time strip times a closed bounded hyperbolic ball. The larger Minkowski wedge extends the **conformal image**, not the metric isometrically.

For any affine geodesic $c_0(\lambda)=(t(\lambda),Z(\lambda))$, the spatial equation says that $a^2dZ/d\lambda$ is parallel along $Z$ in the unit hyperbolic metric $\gamma$. Its norm $P_0$ is constant and $(dt/d\lambda)^2=P_0^2/a^2-g(dc_0/d\lambda,dc_0/d\lambda)$. The floor $a\ge\sigma$ bounds both speeds, including at spacelike turns. On any finite affine interval the position and velocity stay in a compact subset of the tangent bundle, so the geodesic ODE continues. This proves completeness for **all** causal types. Smoothness, time orientation, global hyperbolicity and timelike geodesic completeness now give same-dimensional Lorentzian $C^0$-inextendibility by Galloway, Ling and Sbierski [9, Theorem 1, p. 1].

## 6. Asymptotic rate and physical scope

**Corollary (analytic consequence of the estimates).** The limits of $H$ at the future and past ends are $h_*/\sigma$ and $-h_*/\sigma$, respectively, where

$$
h_*^2=\frac{\sqrt{1+4r^2}-1}{2r},\qquad h_*>0.
$$

*Proof.* On $[1,\infty)$, $U$ decays exponentially. Integrating (10) and using $V\ge0$ shows that $((r-1)U-6p)^2$ is integrable, hence $p\in L^2$. Equation (12) and the definition of $V$ bound $q$; (7) therefore bounds $q'$ as well. Bounded $p'=q$ implies uniform continuity of $p$, so $p\to0$: otherwise disjoint intervals of a common positive length would contribute a fixed positive amount each to its squared integral. Likewise $q\to0$, since bounded $q'$ would turn a sequence with $|q|$ bounded below into intervals of uniform length and fixed sign of $q$ on each, contradicting $p\to0$ by integration. Thus $L=r$ reduces in the limit to $h^2+rh^4\to r$. The left side is strictly increasing as a function of nonnegative $h$, which proves the formula; reflection gives the past end. $\square$

In particular $h_*^2<r$, so the limiting $H^2$ differs from the classical vacuum value $\Lambda/3$ at the same cosmological constant. This corollary is an additional analytic observation, not part of the formal assertion (5).

### 6.1. Prescribing the cosmological constant (A15, analytic only)

Fix $r,d>0$ independently. Keep the vector field (8), but set
$$
U_b=\frac{1+\sqrt{1+4(r+1)d}}{2(r+1)},\qquad
(h,p,q,\ell)(0)=(0,0,0,-\tfrac12\log U_b).
$$
Then $L=(r+1)U_b^2-U_b=d$ initially and hence everywhere. At zero, $q'=2d+U_b>0$. Reversal and uniqueness give a quartic minimum of radius $\sigma/\sqrt{U_b}$, with relative Taylor coefficient $(2d+U_b)/24$ in $s$. Only $d=r$ gives $U_b=1$.

Here is the continuation argument, including initial data not symmetric about a turn. In the expanding orientation, suppose at some $s_0$ that $h>0$ and $0<U_0=U(s_0)<U_b$. Replace the second line of (9) by
$$
hV=p^2+h^2+\tfrac r3 h^4+
 (U_b-U)\big((r+1)(U_b+U)-1\big).
\tag{14}
$$
For $0<U\le U_0$ the last term is at least $m_b=(U_b-U_0)d/U_b>0$. Since $U$ decreases until a first zero of $h$, (14) excludes that zero. Now $0<V\le V(s_0)+CU_b^2(s-s_0)$ by (10); $rh^3\le3V$, $p^2\le hV$ and the coefficient bound $2+2|r-1|U_b$ in $V$ control $h,p,q$ on every finite interval. Integrating $h$ from the finite $\ell(s_0)$ bounds $\ell$, so smooth ODE continuation applies. Moreover
$$
(\log V)'\le CU^2h/m_b\le-CU_bU'/(2m_b).
$$
Thus $V$ is uniformly bounded above and $h$ bounded away from zero. The quartic solution enters this region immediately, and its past does so after reversal by $J$. Both ends are exponential in the lower-bound sense of (13); the argument of the corollary gives $h\to\pm h_*$ with $h_*^2+rh_*^4=d$. The positive radius floor and bounded $H,Y$ give the same §5 conclusions. The argument does not cover $d=0$.

**Which initial data form an open set?** At the quartic datum, $\partial_U L=2(r+1)U_b-1>0$ in coordinates $(h,p,q,U)$. Choose $\delta>0$ small enough that $q'>0$ on $[-\delta,\delta]$ and that the strict entry tests hold at $\delta$ and at the reversal of $-\delta$. By smooth dependence on this compact interval these properties persist on a relative neighborhood in the smooth constraint $L=d$. Thus the ends persist, but the central zero of $h$ need not remain cubic.

To obtain **one simple bounce**, first move to $h=q=0$, $p=\epsilon>0$, $(r+1)U^2-U=d+\epsilon^2$ at $s=0$, with $\epsilon$ small enough to remain in this neighborhood. Now $q(0)=0$ and $q'>0$ give $p\ge\epsilon$ on the entire interval. Shrink around this displaced datum, allowing $h,q$ to vary, so $p>\epsilon/2$ and the entry tests still hold. The signs of $h$ at the two endpoints are opposite, so there is exactly one crossing, with positive slope and hence a quadratic minimum of $a$. There are no turns on the two outer tails by (14). This proves persistence in a relatively open set of homogeneous constrained data, not openness of quartic degeneracy, uniform closeness for all time, or stability under inhomogeneous perturbations.

**Three turns arbitrarily close to the quartic data.** Instead take $p(0)=-\epsilon$, keeping $h(0)=q(0)=0$ and the same adjusted $U$. For all sufficiently small $\epsilon>0$, the two entry tests and $q'>0$ on $[-\delta,\delta]$ still hold. Now $h$ has signs $+,-$ just to the left and right of zero, opposite to its respective endpoint signs. There must be at least three zeros and there cannot be four: repeated Rolle would give $h'''=q'=0$. Since $q$ increases through zero, $p$ strictly decreases to $-\epsilon$ and then strictly increases. The outer crossings therefore have $p>0$ (a zero of $p$ there would be a strict extremum of $h$). They are simple minima of $a$, separated by a simple maximum. Equation (14) excludes further turns. Thus the one-bounce neighborhood cannot be centered on the quartic datum.

**Asymptotic equivalence on the controlled ends.** For each solution above one can strengthen the lower bounds to $a(t)\sim a_\pm e^{h_*|s|}$ as $s\to\pm\infty$, with $0<a_\pm<\infty$. The limit of $h$ alone would not suffice. Orient each end outward by reversal if necessary. Only on a late tail, where $h$ is bounded away from zero, solve (7) at $L=d$ for $q$ and use $(h',p',U')=(p,q,-2hU)$. The displacement $\xi=(h-h_*,p,U)$ tends to zero by the preceding estimates. Its equation is $\xi'=M_*\xi+O(|\xi|^2)$ with
$$
M_*=\begin{pmatrix}
0&1&0\\
-(1+2rh_*^2)&-3h_*&[1+2(r-1)h_*^2]/(2h_*)\\
0&0&-2h_*
\end{pmatrix}.
$$
The eigenvalues are $-2h_*$ and the roots of $\mu^2+3h_*\mu+1+2rh_*^2=0$, all with negative real part. Thus $\|e^{M_*v}\|\le K_* e^{-2\nu v}$ for $v\ge0$ and some $K_*,\nu>0$ (absorb any Jordan polynomial by decreasing $\nu$). Choose a late $s_1$ so the remainder is bounded by $\nu|\xi|/K_*$ thereafter. Variation of constants and Grönwall applied to $e^{2\nu(s-s_1)}|\xi(s)|$ give $|\xi(s)|\le K_*|\xi(s_1)|e^{-\nu(s-s_1)}$. Hence $h-h_*$ is integrable in the outward coordinate and $\ell-h_*|s|$ has finite limits. This argument applies after entry, not to arbitrary initial data or to inhomogeneous perturbations.

### 6.2. Trace at fixed constants and the field dictionary

Tracing (1) gives $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-R_{ab}R^{ab}=E_4/2$ on conformally flat metrics. Here $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2=24X(X+Y)$ by §3. Hence
$$
-R+4\Lambda=\alpha\Box R-\tfrac12\beta E_4.
\tag{15}
$$
On either quartic family the two coefficients are identifiable on the **same geometry**. At either end $U,p,q\to0$ and (7) gives $q'\to0$, so $A',A''\to0$. Thus $\Box R\to0$ but $E_4\to24h_*^4/\sigma^4>0$. At the minimum $X+Y=0$ while $\Box R=-6(2d+U_b)/\sigma^4\ne0$. At fixed renormalized $G_{\rm N},\Lambda$, subtracting two proposed equations (15) first forces equality of $\beta$ at infinity and then equality of $\alpha$ at the minimum. This argument is for the stated trace law, with no additional traceful sources. A traceless state contribution cannot help. Even a trace match would not determine a state: conservation of a homogeneous isotropic traceless difference gives $\dot\rho+4H\rho=0$, leaving an independent radiation constant absent from (1).

**Allowing a different constant $\Lambda$.** Still on the same quartic geometry, use its original $\sigma$ as a fixed unit. Since $p=(2d+U_b)s^2/2+O(s^4)$, $h=O(s^3)$ and $U=U_b+O(s^4)$, we have
$$
\begin{aligned}
\sigma^2(R-R_b)&=3(2d+U_b)s^2+O(s^4),\\
\sigma^4 E_4&=24D(h^2+p)=-12U_b(2d+U_b)s^2+O(s^4),
\end{aligned}
$$
where $R_b=R(0)$. These differences from the central values have opposite signs near zero but are both positive late on the expanding end. They cannot be proportional. Hence $1,R,E_4$ are linearly independent, and so are $1,\Box R,E_4$ by (15) and $\alpha\ne0$. Subtracting any two equations of form (15) now fixes **all three** constants $(\Lambda,\alpha,\beta)$. This does not compare different geometries, add traceful matter or determine $G_{\rm N}$ independently of the rescaled coefficients.

The independence test also works **near** each quartic datum at fixed $r,d$: take the rows $(1,R,E_4)$ at zero, at a small positive time and at a sufficiently late but finite time. The sign comparison makes their determinant nonzero. Compact-time continuous dependence keeps it nonzero on a possibly smaller neighborhood in §6.1, including nonsymmetric displacements. This test alone says nothing about distant simple minima.

For the radiation ambiguity we use $\dot\rho+3H(\rho+P)=0$, hence $d(a^4\rho)/dt=-a^4H(-\rho+3P)$ for any homogeneous isotropic conserved tensor. Compare [14, v4, p. 8, (2.12)–(2.16)]: their Euclidean density convention gives $-\rho+3P$ for the trace. Expanding their $(b^4\rho)'$ in (2.15) requires $3b'/b$ multiplying $\rho+P$, not the printed $3b/b'$ in (2.14). We do not use (2.14) or import a state from the Euclidean problem.

Set $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$. Multiply physical stresses by $8\pi G_{\rm N}$; $\alpha,\beta$ have units of length squared. Herzog and Huang [6, pp. 2, 4, 7, (1)–(2), discussion after (2), (7), (23)] normalize flat-space stress to zero and remove the local $\Box R$ term by scheme choice. Their four-dimensional Euler trace is $-a_4 E_4/(4\pi)^2$ and their tensor bracket in (23) is twice our raised $H^{(3)}$. Consequently $\beta=2(8\pi G_{\rm N})a_4/(4\pi)^2$. For the four-dimensional unitary parity-preserving conformal field theories with a unique stress tensor in [7, pp. 3–4, (1.1); §5; App. C.3, pp. 36–37, after (C.31) and (C.32)], $1/3\le a_4/c_4\le31/18$. The sign uses more than the ratio: $c_4=\pi^4 C_T/40>0$ by positivity of the nonzero stress two-point normalization $C_T$. Thus $\beta>0$.

For $n_s$ real conformal scalars, $n_D$ massless Dirac fermions (half per Weyl or Majorana fermion), and $n_v$ Maxwell fields, write $N_E=n_s+11n_D+62n_v$. Matching [14, (2.3)–(2.9)] gives
$$
(\alpha,\beta)=\frac{\ell_{\rm P}^2}{360\pi}
 (n_s+6n_D+\chi_{\rm vec} n_v,\ N_E)
 +(-96\pi G_{\rm N}\zeta,0).
\tag{16}
$$
The vector weight in the $\Box R$ term is $-18$ in the point-splitting/zeta prescription quoted there and $+12$ in the dimensional prescription. The latter agrees with [5, (2.13a–b), (2.14e), (4.2)–(4.3)] after restoring $8\pi G_{\rm N}$: their first tensor agrees, their third has opposite sign and enters with a plus. This is a coefficient comparison, not transport of their closed-space state.

For clarity, $\zeta$ multiplies the **full** Lorentzian source-action term $+\,\zeta I_2$, $I_2=\int\sqrt{-g}R^2\,d^4x$. Integrating the curvature variation by parts gives $(\delta I_2/\delta g^{ab})/\sqrt{-g}=-H^{(1)}_{ab}$. With physical stress defined by $-2/\sqrt{-g}$ times inverse-metric variation, the shift is $+2\zeta H^{(1)}$, with trace $-12\zeta\Box R$ before gravitational rescaling. A term $+\zeta I_2/2$ instead shifts $\alpha$ by $-48\pi G_{\rm N}\zeta$. Neither changes $\beta$. Transferring a fixed term between sides of the equation is not a change of its net coefficient.

Hawking, Hertog and Reall [14, pp. 6–8, footnote 2, (2.3), (2.9)–(2.11)] instead use a **Euclidean** action. Denote the full coefficient in their (2.9) by $\zeta_E$. Their (2.11) adds $+12\zeta_E$ to the trace-Laplacian coefficient (the denominators are $192\pi^2$ and $16\pi^2$ respectively). Under $t=-i\tau_E$ the volume integral acquires $-i$ and $I_E=-iI_L|_{t=-i\tau_E}$ gives another $-i$, so $\zeta_E=-\zeta$ for this continued term. Thus the shift is $-12\zeta$ in our notation, as in (16) after rescaling. This translates the local term, not the entire bounce into a Euclidean instanton.

No nonempty list in (16) realizes $\beta<0$. Even matching **only the magnitude** $|\beta|=r\sigma^2$ would give $\sigma/\ell_{\rm P}=\sqrt{N_E/(360\pi r)}$ and $\ell_{\rm P}^2(|R_b|,\Lambda)=(2160\pi r U_b,1080\pi rd)/N_E$ on the quartic orbit. For $N_E=r=d=1$ this means $\sigma\simeq0.0297\ell_{\rm P}$ and $|R_b|\ell_{\rm P}^2\simeq6786$. Large $\sigma/\ell_{\rm P}$ can lower Planck curvature without lowering the coupling-scale tests below.

### 6.3. Turning points, coupling bounds and joint tests

The metric sector $R-\alpha R^2/6$ has derivative $f=1+2A$. The coefficient in the residual null projection is instead $F_{\rm eff}=f+2rD$, since (6) reads $F_{\rm eff}E+A''-hA'=0$ on shell. Neither coefficient is the ODE right side $F$. Jordan-frame focusing tests such as [16, (6)–(9), (15a)] assume a positive metric derivative, use the opposite flat FRW scalar sign and do not include this extra Euler tensor. Residual NEC alone is not such a test.

At **any** turn of $L=d$, not just a symmetric minimum,
$$
(1+r)U^2=U+p^2+d,\qquad
F_{\rm eff}=1+2p-2(1+r)U
=-rU-\frac dU-\frac{(p-U)^2}{U}\le-2\sqrt{rd}<0.
\tag{17}
$$
In particular a positive null-coefficient floor is impossible. At a quartic center $f_b=1-2U_b$, $F_{{\rm eff},b}=1-2(1+r)U_b=-1-2d/U_b$. The limits are $1+4h_*^2$ and $1+(4+2r)h_*^2$ respectively. Both coefficients cross zero on each side in the tuned case; for arbitrary $d$ the sign change of $f$ does not follow if $U_b\le1/2$. The ODE never divides by either coefficient.

There is a **sharp upper bound over local turn data** at fixed $r,d$. Put $K_r=1+r$. The positive root in (17) gives $2K_rU-1=\sqrt{1+4K_r(d+p^2)}$. Completing the square gives
$$
K_r F_{\rm eff}^2-r(1+4K_rd)=(2K_r p-(2K_rU-1))^2,
\qquad
F_{\rm eff}\le-\sqrt{4rd+r/K_r}.
$$
We used the negative sign in (17). Equality holds at $p=\sqrt{(1+4K_rd)/(4K_rr)}$, $U=p+1/(2K_r)$, $h=0$, with arbitrary $q$. These data give a local solution by smoothness of (8). Neither global continuation at equality nor a minimum along an orbit follows from this optimization.

For each quartic orbit let $C_P$ bound $|p|$ as in §§4 and 6.1. Since $U\le U_b$ and $h^2\ge0$, the following are **bounds on attained minima**, not identifications of minimizing times:
$$
\begin{aligned}
1-2U_b-2C_P&\le\min f\le1-2U_b,\\
1-2(1+r)U_b-2C_P&\le\min F_{\rm eff}\le1-2(1+r)U_b .
\end{aligned}
\tag{18}
$$
Attainment follows because the limiting values exceed the central ones. For the tuned data one can take $C_P=\sqrt{B_0 M}$ on $[0,1]$ from (11) with $T=1$ and $\sqrt{W(3W/r)^{1/3}}$ on the tail from (12), using the larger bound and reflection. In particular $-1-2r$ is an **upper** bound on the tuned minimum, not a proved lower floor. For the displaced orbits the same lower estimates use $\sup U$ rather than $U_b$, and (17) supplies a negative upper bound on $\min F_{\rm eff}$.

**Simultaneous test.** In the comoving orthonormal frame take $\mathcal M=\sigma^2\max(1,r)$ and require at every time
$$
\mathcal M\max(|R|,\|\mathrm{Riem}\|_{\max})\le\delta_{\rm cut},
\qquad \mathcal M^{j/2}|\partial_t^jR|\le\delta_{\rm cut}|R|,
\quad j=1,2,
\tag{19}
$$
where the frame maximum is $\max(|X|,|X+Y|)$. This is a diagnostic, not an effective-theory theorem; the undivided inequalities apply also at scalar zeros. At a quartic center,
$$
\begin{aligned}
\sigma^2 R_b&=-6U_b,\quad \dot R_b=0,\quad \sigma^4\ddot R_b=6(2d+U_b),\quad \Lambda\sigma^2=3d,\\
\mathcal M|R_b|&=6U_b\max(1,r)>3,\qquad
\sigma^2|\ddot R_b/R_b|=1+2d/U_b>1,\\
|R_b/\ddot R_b|^{1/2}&=\sigma/\sqrt{1+2d/U_b}.
\end{aligned}
$$
Here $U_b>1/(1+r)$. Thus both the amplitude and the second derivative fail even at $\delta_{\rm cut}=1$, with $R_b\ne0$. The tuned values are $|\alpha R_b|=6$, $|\beta R_b|=6r$, $\sigma^2|\ddot R_b/R_b|=1+2r$.

**Unit cutoff at any turn.** Set $m_r=\max(1,r)$ and $z_T=p-U$ at $h=0$. Then $A=z_T$, $E=2U+z_T$ and by (17)
$$
m_r U>\frac{m_r}{1+r}\ge\tfrac12,\qquad
rU=1+2z_T+\frac{z_T^2+d}{U}.
$$
If the scalar amplitude in (19) passes at one, $m_r|z_T|\le1/6$. Hence $m_r E>5/6$ and $-F_{\rm eff}\ge rU>2/3$. At this turn (6) gives $A''=-F_{\rm eff}E$, so $m_r|A''|>5/9>|A|$, contradicting the undivided second-derivative bound even if $A=0$. Thus no turn with $r,d>0$ in this model passes (19) at one, including maxima and the displaced minima. This need not mean that both tests fail separately at each turn.

A **different amplitude test** uses $|\alpha R|$ and the magnitudes of the eigenvalues of $\beta R^a{}_b$. Their maximum at a turn is $B_T=\max(6|z_T|,3r|p|,r|p-2U|)$ by §3. Since $2rU\le r|p|+r|p-2U|\le4B_T/3$ and $2|z_T|\le B_T/3$,
$$
B_T\ge rU-2z_T=1+(z_T^2+d)/U>1.
$$
This is not a bound on the frame maximum in (19).

**Scalar zeros.** On each quartic orbit $R_b<0$ but $R\to12h_*^2/\sigma^2>0$ at both ends. The first-derivative test in (19) alone fails globally for every finite cutoff: by Grönwall in both time directions, $|\dot R|\le(\delta_{\rm cut}/\sqrt{\mathcal M})|R|$ would propagate any zero identically. At $A=0$ we also have $D+E=-D$, so (15) gives $A''+3hA'=2d+2rD^2>0$ while the two undivided derivative tests would require $A'=A''=0$. The nonzero-center obstruction above does not rely on how zeros are treated.

The synthesis also uses global ratios $D_j=\mathcal M^{j/2}\|\partial_t^jY\|_\infty/\|Y\|_\infty$. Since $E=U_b+(2d+U_b)s^2/2+O(s^4)$, the central $Y$ is a strict local minimum. Its relative second derivative uses a **smaller denominator** than the global ratio. It therefore neither determines $D_2$ nor by itself proves a lower bound of that size. The joint exclusion above does not require estimating $D_j$.

**Numerical comparison only.** Classical fixed-step RK4 on (8) in $(h,p,q,\ell)$, recomputing $U=e^{-2\ell}$ at each stage, gives the following grid diagnostics at steps $1/2000$ and $1/4000$ (rounded values agree). At $r=1$, $0\le s\le10$, the sampled maximum of $|E|$ is $1.737$, and replacing suprema by grid maxima gives $(D_1,D_2)\simeq(1.132,3.487)$ using $E'=q-2hU$, $E''=F+(4h^2-2p)U$. The sampled minimum of $F_{\rm eff}$ is $-3$ at zero. At $r=100$, $0\le s\le2$, the sampled minimum of $f$ is about $-15.190$ at $s=0.4485$, not the central $-1$. Maximum sampled $|L-r|$ in the latter case decreases from $1.17\times10^{-7}$ to $7.33\times10^{-9}$. Neither drift nor grid agreement encloses errors or certifies global extrema.

### 6.4. Energy conditions and perturbative scope

**Table 1.** Tuned solution, analytical assessment. “No” means failure somewhere, not everywhere. The null, weak, dominant and strong energy conditions (NEC, WEC, DEC, SEC) for these isotropic tensors require respectively $\rho+P\ge0$; also $\rho\ge0$; $\rho\ge|P|$; and both $\rho+P\ge0$ and $\rho+3P\ge0$.

| Tensor | $\sigma^2(\rho,\rho+P)$ at $t=0$ | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|:--|
| Residual $G-T^Q=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $G=S$ | $(-3,-2)$ | no | no | no | no |
| Local term $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-(\alpha/6)H^{(1)}$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent quantum-state stress | not supplied | unknown | unknown | unknown | unknown |

The first correction has $\sigma^2(\rho+P)=-2(1+2rD)E$ by (6). From $D<0$ at the minimum and $D\to h_*^2>0$, the mean value theorem between two increasing positive levels gives a point with $D>0$ and $D'=2hE>0$ on the expanding side. There the null sum is negative, even if it is nonnegative at the minimum. Both correction multipliers are positive, so the unscaled tensors have the same verdicts. These verdicts extend to §6.1: the residual has $\sigma^2\rho=3d>0$, the total and model have null sum $-2E/\sigma^2$ at a minimum with $E=p+U>0$, and the third-tensor correction has scaled null sum $-4rUE<0$ there. The same positive-level argument applies to the first correction.

Simon [15, p. 3730, §§V–VI] distinguishes exact higher-derivative dynamics from solutions selected by perturbative constraints. In Parker and Simon [10, (3.3)–(3.11), (3.16)–(3.18)] the expanded third tensor is opposite to ours on the left, so $\hbar\alpha_3=-\beta$; the division used to obtain (3.8) assumes $\dot a\ne0$. Instead substitute the classical vacuum directly at **fixed** $\Lambda$: $X_0=\Lambda/3$, $Y_0=0$, $H^{(1)}=0$ and $\rho_3=-3X_0^2$. The first-order reduced equation is $H^2=a^{-2}+X_0+\beta X_0^2$, strictly positive for $|\beta|X_0\ll1$. The tuned $\Lambda$ itself varies with the couplings. The unreduced bounces do not show persistence under order reduction, control of omitted terms, or the existence of a self-consistent quantum state as required for the conjecture of Graham and Olum [8, Condition 1, pp. 2–3].

### 6.5. Sharp turn bounds on complete single-bounce solutions

Both results below are analytic. The optimization is **at a turn**, not over all times. In each construction $h=q=0$ initially and $p>0$. In particular $U(0)>U_b$ by (17), so the expanding-region proof (14) cannot be invoked at the initial time. We prove a short interval of expansion reaching $U<U_b$ first.

**Attainment of the null-coefficient ceiling.** Fix $r\ge200$ and any $d>0$. To attain $F_{\rm eff}=-\sqrt{4rd+r/K_r}$ take
$$
p(0)=\frac{2K_rU_b-1}{2\sqrt{K_rr}},\qquad
U(0)=p(0)+\frac1{2K_r}.
$$
Indeed $rp(0)^2=d+1/(4K_r)$, so these are the equality data of §6.3. Put $\theta=\sqrt{rU_b}\,s$ and
$$
\widehat h=\sqrt{r/U_b}\,h,\quad \widehat p=p/U_b,\quad
\widehat q=q/(\sqrt r\,U_b^{3/2}),\quad \widehat U=U/U_b.
$$
The first three evolution rules are $d\widehat h/d\theta=\widehat p$, $d\widehat p/d\theta=\widehat q$, $d\log\widehat U/d\theta=-2\widehat h/r$. Dividing (7) by $rU_b^2$ gives
$$
\frac{d\widehat q}{d\theta}
=\left[2(\widehat U-\widehat h^2/r)-\frac1{rU_b}\right](\widehat p+\widehat U)
+\frac{-3\widehat h\widehat q-6\widehat p^2-2\widehat p\widehat U+
2\widehat h^2\widehat U/r+2\widehat U^2}{r}.
\tag{20}
$$
As $0<1/U_b<K_r$, the starting slope $\widehat p_0=(1-1/(2K_rU_b))\sqrt{K_r/r}$ lies in $(1/2,1.01)$. Also $\widehat U(0)-1=\widehat p_0(1-\sqrt{r/K_r})<\widehat p_0/(2r)$ by convexity of $(1+x)^{-1/2}$.

Up to $\theta=3/4$ use the box
$$
0\le\widehat h\le3,\quad 1/2\le\widehat p\le4,\quad
0\le\widehat q\le8,\quad .97\le\widehat U\le1.01 .
$$
On this box the right side of (20) is bounded below and above respectively by
$$
\begin{aligned}
[2(.97-9/200)-1.005]\cdot(.5+.97)-(72+96+8.08)/200&=1447/4000>0,\\
2(1.01)(5.01)+2(1.01)(9/200+1.01)/200&<10.2 .
\end{aligned}
$$
Positive derivatives start the two zero components into the box. For $\theta>0$ integration gives $0<\widehat q\le10.2\theta<8$, $\widehat p_0\le\widehat p\le1.01+5.1\theta^2<4$, $\widehat p_0\theta\le\widehat h<4\theta\le3$ and $.97<e^{-6\theta/r}\le\widehat U\le\widehat U(0)<1.01$. These strict improvements and smooth continuation exclude a first exit. The lower bound on $\widehat h$ now yields
$$
\log\widehat U(3/4)<\frac{\widehat p_0}{2r}
 -\frac{\widehat p_0}{r}(3/4)^2=-\frac{\widehat p_0}{16r}<0.
$$
This proves strict entry. The threshold 200 is sufficient, not asserted necessary; the proof takes $q(0)=0$, not arbitrary local equality data.

At this minimum $f=r/K_r>0$ despite $F_{\rm eff}<0$. We have $\dot R=0$ there, but
$$
\mathcal M|R|=3r/K_r>1,\qquad
\mathcal M|\ddot R/R|=2rK_r(-F_{\rm eff})E>1
$$
by $A=-1/(2K_r)$, $A''=-F_{\rm eff}E$, $E>1/(2K_r)$ and $-F_{\rm eff}\ge\sqrt{r/K_r}$. Optimizing the null coefficient does not produce a small, slowly varying witness.

**Unattained mixed-amplitude infimum.** Over all $r,d>0$ and turns, even restricting to complete single-bounce solutions, $\inf B_T=12/11$. To prove the lower bound set $y_T=p/U$, $m_T=\max(3|y_T|,|y_T-2|)$, $T_T=\max(6|1-y_T|,r m_T)$. Equation (17) gives $U(1+r-y_T^2)=1+d/U>1$, so
$$
 B_T=UT_T>\frac{T_T}{1+r-y_T^2}.
$$
For $|y_T|\ge1$ the fraction is at least three. For $-1<y_T<1$ its reciprocal satisfies
$$
\frac{1+r-y_T^2}{T_T}\le\frac{1+y_T}{6}+\frac1{m_T}\le\frac{11}{12}.
$$
Indeed $m_T=2-y_T$ up to $1/2$, then $3y_T$; the sum increases up to $1/2$ and has derivative $1/6-1/(3y_T^2)<0$ thereafter. Strictness for $B_T$ uses $d>0$. At $r=2$, choose $p(0)=U(0)/2$ with $(11/4)U(0)^2-U(0)=d$. Then $B_T=3U(0)\to12/11$ as $d\downarrow0$.

To justify global existence along this approach, use **only a finite interval** at $d=0$. Start at $U=4/11$, $p=2/11$. Until $s=3/4$ or a first hit of $U=1/3$, assume $.16\le p\le.26$. Thus $0\le h\le.26s$, $1/3\le U\le4/11$. With $r=2$ equation (7) becomes
$$
q'+3hq=(6U-1)U+(2U-1)p-6p^2-(4p+2U)h^2.
\tag{21}
$$
The right side is at most $56/121-(3/11)(.16)-6(.16)^2<.27$. The integrating kernel $\exp(-3\int_v^s h)$ is in $(0,1]$ for $0\le v\le s$, so $q\le.27s$ and $p\le2/11+.135s^2<.26$. This improves $p^2$ to at most $(2/11)^2+.44(.135)s^2$ since $4/11+.135(3/4)^2<.44$. Hence the same right side is at least
$$
\frac13-\frac{2/11+.135s^2}{3}
-6\big[(2/11)^2+.44(.135)s^2\big]-(4(.26)+8/11)(.26s)^2
=\frac9{121}-\frac{716193}{1375000}s^2\ge-.53s^2 .
$$
Thus $q\ge-.53s^3/3$ and $p\ge2/11-.53s^4/12>.16$. This closes the bounds and gives continuation to the hit or the time limit. Without a hit we would have $U(3/4)\le(4/11)e^{-.09}<1/3$, since $1+.09+.09^2/2>12/11$. At the hit $U'<0$, so take a slightly later time with $U<1/3$ and $p$ still positive throughout. Compact-time dependence gives $p>0$ up to that time and $U<U_b(d)$ there for all sufficiently small **positive** $d$ on our data curve. No global conclusion at zero constant is needed.

At these turns $f=1-U$, $F_{\rm eff}=1-5U$, $\dot R=0$ and
$$
\mathcal M|R|=6U\longrightarrow24/11,\qquad
\mathcal M|\ddot R/R|=6(5U-1)\longrightarrow54/11.
$$
Thus (19) still fails. The limiting mixed amplitude is not a supremum estimate along an orbit.

**Common conclusions.** In both constructions (14) now gives the entire expanding end. Reversal gives the contracting end and a unique simple minimum. The positive radius floor, exponential tails and bounded $H,Y$ give all §5 conclusions, including absolute convergence, full geodesic completeness and $C^0$-inextendibility. Table 1's verdicts apply by the same minimum and positive-level arguments. The lower estimates in (18) use $U(0)$ in place of $U_b$, with $C_P$ bounding the compact part and the two tails. Both coefficients have attained minima since both limiting values exceed their turn values. The sharp ceiling at the turn need not locate either minimum.

There is also a short trace test for these two examples. Put $\mathcal W=D(A-D)=\sigma^4 E_4/24$. At each symmetric minimum $A<0$, $\mathcal W=-Up<0$, $A'=D'=0$, $A''=-F_{\rm eff}E>0$. Since $D''=2pE$, (17) gives
$$
\mathcal W''=2pE^2+U F_{\rm eff}E=E(4pU-U-2d).
$$
The parenthesis equals $(4-2r)p^2+(2/K_r-1)p<0$ in the first construction and tends to $-12/121$ in the second. The changes of $A,\mathcal W$ from the turn therefore have opposite signs nearby but are both positive late. As in §6.2, even varying the constant cannot change the coefficients of (15) on these geometries.

### 6.6. An exception to trace identification

**Scope.** Take a connected solution of the original vacuum equations (6)–(8) with $r,d>0$, $L=d$, allowing general initial data, and an interior minimum of $a$. Compare only equations of form (15) on this **same** metric, with fixed Einstein normalization, no additional traceful terms, and all three constants allowed to vary. In this class a different triple matches the trace if and only if, up to time translation and restriction, the solution is
$$
\begin{gathered}
0<r<1,\qquad \kappa=\frac1{2(1-r)},\qquad
U_c=\kappa\frac{3-r}{1+r},\qquad d=\kappa+r\kappa^2,\\
Z_c=\operatorname{sech}^2(\sqrt\kappa\,s),\qquad
a(t)=\frac{\sigma}{\sqrt{U_c Z_c}}.
\end{gathered}\tag{22}
$$
This classification concerns trace ambiguity, not all open bounces or all solutions of a trace equation.

**Necessity.** In the original units (15) reads $A''+3hA'=2d-A-2r\mathcal W$. Near the minimum $E=p+U>0$ and $D'=2hE$ is not identically zero: a static interval would have $p=q=0$ and $q'=2d+U>0$. Thus $D$ varies. Constant $A$ would imply constant $\mathcal W$ by the trace, impossible for $\mathcal W=D(A-D)$ with varying $D$. Since $\alpha\ne0$, a second triple would give a nontrivial linear dependence of $1,A,\mathcal W$, necessarily $\mathcal W=\kappa A+\kappa_0$.

Write $y_c=D-\kappa$ and $k_c=\kappa^2+\kappa_0$. Then $y_c E=k_c-y_c^2$. Differentiating gives $(y_c^2-k_c)'=-4h(y_c^2-k_c)$, so
$$
y_c^2-k_c=M_c U^2,\qquad M_c\ne0 .
$$
This holds on the connected interval **without dividing by $y_c$**; zero $M_c$ would make $D$ constant. On a subinterval where $D$ varies and $y_c\ne0$,
$$
A=2\kappa+y_c+k_c/y_c,\qquad E=-y_c+k_c/y_c .
$$
Use subscript $D$ for differentiation of these rational functions. Then
$$
 A''+3hA'=2(E-U)EA_D+4(D+U)E(EA_D)_D+6(D+U)EA_D .
$$
The coefficient of $U$ is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. The remaining terms and the trace right side are rational in $y_c$. If $k_c\ne0$, this would express $U$ as a rational function there. Squaring gives a rational identity with $(y_c^2-k_c)/M_c$, impossible since the latter has simple complex zeros whereas rational squares have even orders. Thus $k_c=0$. The global identity now implies $y_c\ne0$ everywhere, hence $D+E=\kappa$ everywhere.

At the minimum $\kappa=p\ge0$; zero would give $h\equiv0$ by uniqueness for $h'=\kappa-h^2$. Thus $\kappa>0$, and centering there gives $h=\sqrt\kappa\tanh(\sqrt\kappa\,s)$, $U=U_c Z_c$ for some $U_c>0$. With $N_c=\kappa+U_c$,
$$
D=\kappa-N_c Z_c,\quad E=N_c Z_c,\quad A=2\kappa-N_c Z_c,\quad
\mathcal W=\kappa D,\quad
\mathcal J=2hA'-AE=2\kappa N_c Z_c+N_c(U_c-3\kappa)Z_c^2 .
$$
In $L=D+rD^2+\mathcal J$ the linear and quadratic coefficients in $Z_c$ are $N_c[2\kappa(1-r)-1]$ and $N_c[rN_c+U_c-3\kappa]$. Their vanishing and the constant term give (22). Conversely $L=d$ identically there, so $L'=2h(q'-F)$ gives the evolution off the central slice, then continuity gives it there too. The existence of distinct matching traces follows below.

**Geometry and costs.** This is not de Sitter: $D$ varies. The full continuation (22) has a positive floor, exponential ends and bounded $H,Y$. Section 5 applies without a spatial cut. On its complete achronal line the integral is $-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$, by integrating $-2Y/a$ with $\int_{\mathbb R}\operatorname{sech}^3 v\,dv=\pi/2$. Table 1 applies as to §6.5 since $E>0$ and $D$ changes from negative to positive on expansion. Both coefficient minima occur at the center:
$$
\min f=\frac{r-1}{1+r},\qquad \min F_{\rm eff}=-2\kappa .
$$
Here $\mathcal M=\sigma^2$; centrally $\mathcal M|R|=6/(1+r)>3$, $\dot R=0$, $\mathcal M|\ddot R/R|=8\kappa^2>1$. These follow from $A(0)=-1/(1+r)$ and $A''(0)=2\kappa N_c$. The center and both §6.5 examples also have scalar zeros between the turn and the tails, so the global first-derivative obstruction in §6.3 applies separately.

### 6.7. Matching the trace versus paying for radiation

On (22), $A''+3hA'=2\kappa N_c Z_c$. Comparing constants and linear coefficients in $-A+2\bar d=-\bar\alpha(A''+3hA')-2\bar\beta\mathcal W$ gives precisely
$$
\bar\beta-\bar\alpha=1-r,\qquad \bar d=\kappa-\bar\beta\kappa^2 .
\tag{23}
$$
This leaves a free parameter if the constant can change; fixing it fixes both coefficients. In contrast, the residual density computed using (6) is
$$
\frac{\sigma^2}{3}\widetilde\rho_{\rm cl}
=D-\bar\beta D^2-\bar\alpha\mathcal J
=\bar d-(1-r)(\bar\beta+r)N_c^2 Z_c^2.
\tag{24}
$$
Only $\bar\beta=-r,\bar\alpha=-1$ gives a pure cosmological residual. The extra term is conserved radiation with pressure one third of its density, by isotropy and its zero trace. For $\widetilde\beta>0$ its density is **negative**, not a positive-energy realization.

Fix now $\widetilde\alpha,\widetilde\beta$ with $\widetilde\beta>0$, require $\widetilde\Lambda\ge0$, and vary the original parameters subject to (22)–(23). The required scale is $\sigma^2=(\widetilde\beta-\widetilde\alpha)/(1-r)$. Using $a^4=\sigma^4/(U_c Z_c)^2$ in (24) yields
$$
\begin{aligned}
H_\infty^2&=\frac1{2(\widetilde\beta-\widetilde\alpha)},&
\widetilde\Lambda&=\frac{3(\widetilde\beta-2\widetilde\alpha)}
{4(\widetilde\beta-\widetilde\alpha)^2},\\
\widetilde\rho_{\rm cl}&=\widetilde\Lambda+C_{\rm rad}/a^4,&
C_{\rm rad}&=-\frac{48(\widetilde\beta-r\widetilde\alpha)}{(3-r)^2}.
\end{aligned}\tag{25}
$$
Here $H_\infty^2$ is the limiting squared Hubble rate. The factor 48 includes the density factor three and $(N_c/U_c)^2=16/(3-r)^2$. The signed $C_{\rm rad}$ has units of length squared; divide the geometric density by $8\pi G_{\rm N}$ for physical stress. Thus $\omega\le1/2$ is necessary and sufficient for a nonnegative matched constant, whose value must be (25) if specified. The derivative of $(1-r\omega)/(3-r)^2$ is $[2-(3+r)\omega]/(3-r)^3>0$. Consequently the exact range on this branch is
$$
\frac{16}{3}<-\frac{C_{\rm rad}}{\widetilde\beta}<12(1-\omega)
$$
with both endpoints **limiting**, not attained. For a nonempty unshifted field list in (16), $\omega\le1/2$ means $n_s+n_D\le(62-2\chi_{\rm vec})n_v$; scalars alone do not work. A finite counterterm changes this selection through $\widetilde\alpha$, not the sign of the radiation. This cost applies only to the trace matches of (22), not to general open models with radiation.

**Alternative-law checks** ($\widetilde\beta>0$, $\widetilde\Lambda\ge0$). Put $\bar m=\max(|\bar\alpha|,\bar\beta)\ge(1-r)/2$ by (23). In units of $\sigma^2\bar m$ the central scalar amplitude is $6\bar m/(1+r)$ and the relative second derivative is $8\bar m\kappa^2\ge1/(1-r)>1$; $\dot R=0$ there. The simultaneous unit test still fails. For the alternative metric and null coefficients take the two affine functions
$$
1-4\bar\alpha\kappa+2\bar\alpha N_c Z_c,\qquad
1-(4\bar\alpha+2\bar\beta)\kappa+2(\bar\alpha+\bar\beta)N_c Z_c .
$$
Their exact infima are the respective constant terms plus the smaller of zero and the coefficient of $Z_c$; a strictly positive slope gives only a limiting infimum at $Z_c=0$.

The total, negative radiation and combined residual each violate NEC and hence all four conditions. The cosmological term alone saturates NEC and passes WEC and DEC, failing SEC unless zero. For the alternative local tensor the scaled null sum is $-2E+4(1-r)(\bar\beta+r)E^2$, negative late; its third correction gives $-4\bar\beta DE<0$ late. Both fail all four. The first correction has scaled density $3\bar\alpha(2\kappa E-rE^2)$ and scaled null sum $4\bar\alpha E(\kappa-rE)$, by $\mathcal J$ and conservation. If $\bar\alpha<0$ it fails all four late; if zero it passes all four. For $\bar\alpha>0$ it fails all four at the center when $r>1/3$ since $rN_c/\kappa=4r/(1+r)>1$. Otherwise it passes NEC, WEC and DEC ($0\le\rho+P\le2\rho$), but fails SEC since $\sigma^2(\rho+3P)=-6\bar\alpha r E^2<0$. Independent state stress remains unknown in all four tests. No assertion about existence or nonexistence of a quantum state follows.

## 7. Formal statement and provenance

The Lean 4 project `anec-m2gh-u3-all` records the root `MasterConjecture.m2gh_open_neg_all`. In the `MasterConjecture` namespace its proposition is

```lean
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomL α β) A_gh) ∧
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomW α β) A_gh) ∧
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anom α β) A_gh)
```

The three laws are $\mathcal T_\Lambda,\mathcal T_W,\mathcal T_N$ in that order. For each negative pair the theorem refutes each of the three implications separately. Within the proof, `U3Ode.u3_ode_estimates` gives the first integral, positivity, (11) and (12) for arbitrary forward solutions. `U3Ode.exists_true_sol` and `U3Ode.bounce_exists` establish global existence and smooth bounds, not merely estimates conditional on existence. `N_aB`, `R_aB`, `horo_vac`, `open_counter_general` and `bounce_counter_all` connect the ODE to the field equation and the complete achronal line. The exported root (5) does **not** assert the explicit scale factor, its even parity or quartic Taylor coefficient, the exact cosmic-time integral identity (4), completeness of all geodesics, $C^0$-inextendibility, the asymptotic corollary, the energy-condition table, the A15 / open-data remarks, or the field-theory interpretation; those are analytic deductions and context separate from the formal certificate.

**Statement before proof.** The [challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) is a specification, not a proof: lines 48–64 define (1); 103–134 fix the complete line, competitors and integral; 158–191 specify the chart, all-component equation and separate integrability premise; 199–237 and 245–271 give the residual laws, conformal map, endpoints and existential $\Lambda$. Compare lines 279–282 with the [proof](../proofs/anec-m2gh-u3-all/src/Main.lean), lines 3162–3183. In the latter file 1938–1973 define (7)–(8), 2863–2867 state the smooth global bounds at $L=r$, and 3090–3103 use $3r/\sigma^2$, not a free parameter.

The project record orders creation on 2026-12-12 at 04:21:22 UTC, proved submission 181 at 04:22:32, then [comparator receipts](../proofs/anec-m2gh-u3-all/receipts.json) **141** (plain, finished 04:24:15) and **142** (paranoid, 04:31:15), both accepted with exit zero. Both bind these SHA-256 identifiers:

- `Challenge.lean`: `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`
- `src/Main.lean`: `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`

All nine files of the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) matched this checkout byte for byte, including [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and [Statements](../proofs/anec-m2gh-u3-all/src/Statements.lean). The [toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) is Lean 4.35.0. The [Lake file](../proofs/anec-m2gh-u3-all/lakefile.toml), [resolved manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` despite the manifest input tag `v4.35.0`; the manifest pins eight further packages. The [comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only the root above, enables nanoda and permits the recorded `propext`, `Classical.choice` and `Quot.sound`. Both receipts report nanoda and default Lean; 142 additionally reports leanchecker-paranoid, lean4lean, con-leche and con-ron.

**Revision limits.** The [first report](open-vacuum-bounce.review.md) and draft entered the recorded history at `09bb91e`; [correctness](open-vacuum-bounce.review2.md) and [physics](open-vacuum-bounce.review3.md) reports at `73387c7` also address the original (`1e4a20e6`). The proof backfill `8c403a4` preceded the second draft `fdf8f32` (`2961811d`). The [next correctness](open-vacuum-bounce.review4.md) and [physics](open-vacuum-bounce.review5.md) reports address v3 (`6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`). Reports [6](open-vacuum-bounce.review6.md) and [7](open-vacuum-bounce.review7.md) address v4 (`271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`), not this v5.

The [analytical record](../../logs/20261228T060002Z.md#bounce-review) traces the prescribed-constant construction to the first report and the later turn, asymptotic, trace and cutoff refinements to subsequent analyses. Sections 6.5–6.7 develop the [two sharpness arguments](../../logs/20261228T200002Z.md), [second variation and exceptional family](../../logs/20261228T200002Z.md#trace-tests-beyond-the-quartic-solution) and [open radiation cost](../../logs/20261228T210002Z.md#open-radiation-cost). These are analytical results, not new formal targets or claims of priority for a $\cosh$ ansatz. None extends (5).

The [replay guide](../proofs.md) describes the historical manifest warning and scope of the unsigned receipt extracts. The original dependency cache, raw verification logs and ordered pre-export changes are internal-only, not replayable from this bundle. Public inputs do not establish independent clean replay. Neither earlier agent reports nor comparator verdicts replace fresh checks on the same text and human specialist review in quantum field theory on curved spacetime.

## References

1. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/pdf/2510.13971v2), *Phys. Rev. D* **113**, 083530 (2026), [published text, p. 083530-2, theorem, footnote 1 and (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2).
2. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965v2 (2026), §§2–3 and Appendix C.
3. S. G. Mamaev and V. M. Mostepanenko, [Isotropic cosmological models determined by vacuum quantum effects](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), *Sov. Phys. JETP* **51**, 9–13 (1980). Scan pp. 10–11, (1)–(6), (12)–(15), (18); the expanding solution in (18) grows as $e^\eta$, hence linearly in proper time since $dt=a\,d\eta$.
4. P. R. Anderson, Effects of quantum fields on singularities and particle horizons in the early universe. II, *Phys. Rev. D* **29**, 615–627 (1984). Full text unchecked.
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/pdf/2308.11040v1), *Phys. Rev. D* **108**, 105011 (2023).
6. C. P. Herzog and K.-W. Huang, [Stress Tensors from Trace Anomalies in Conformal Field Theories](https://arxiv.org/pdf/1301.5002v3), arXiv:1301.5002v3.
7. D. M. Hofman, D. Li, D. Meltzer, D. Poland and F. Rejon-Barrera, [A Proof of the Conformal Collider Bounds](https://arxiv.org/pdf/1603.03771v2), arXiv:1603.03771v2.
8. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2), arXiv:0705.3193v2.
9. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353v4), *Commun. Math. Phys.* **359**, 937–949 (2018).
10. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1), *Phys. Rev. D* **47**, 1339–1355 (1993).
11. A. A. Starobinsky, A new type of isotropic cosmological models without singularity, *Phys. Lett. B* **91**, 99–102 (1980).
12. M. V. Fischetti, J. B. Hartle and B. L. Hu, Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries, *Phys. Rev. D* **20**, 1757–1771 (1979).
13. T. Azuma and S. Wada, Classification of spatially flat cosmological solutions in the presence of the cosmological constant and backreaction of conformally invariant quantum fields, *Prog. Theor. Phys.* **75**, 845–861 (1986).
14. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4), arXiv:hep-th/0010232v4.
15. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), *Phys. Rev. D* **41**, 3720 (1990).
16. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$ gravity](https://arxiv.org/pdf/0708.0411v2), arXiv:0708.0411v2.
17. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://doi.org/10.1103/PhysRevD.28.271), *Phys. Rev. D* **28**, 271–285 (1983). Full text unchecked.
