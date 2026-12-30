# Global open Friedmann bounces with $\alpha,\beta<0$ in the tensor law and a positive cosmological constant

## Abstract

We solve the unreduced fourth-order open Friedmann–Robertson–Walker (FRW) equation $G+\Lambda g=T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ globally for every $\alpha,\beta<0$. For $r=\beta/\alpha>0$ the tuned solution has $\Lambda|\alpha|=3r$ and a quartic minimum of radius $\sqrt{-\alpha}$. A first integral prevents recollapse. We obtain exponential lower bounds on the radius and limiting Hubble rates at both ends. The solution is nonperturbative: $|\alpha R(0)|=6$, $|\alpha\ddot R(0)/R(0)|=1+2r$, and the metric derivative and null coefficient start at $-1$ and $-1-2r$ and cross zero. The full hyperbolic spacetime is geodesically complete and $C^0$-inextendible. On a complete achronal null line the total source has an absolutely convergent, negative affine integral. The sign follows from the open FRW obstruction of Burwig and Easson; the contribution here is existence for the prescribed source.

The Lean 4 record covers the chart counterexamples by a tuned construction. Analytically, for every $r>0$ and prescribed $d=\Lambda|\alpha|/3>0$ we obtain a quartic bounce, a relatively open set of displaced homogeneous data with one simple bounce, and three-turn solutions arbitrarily near the quartic data. The residual is exactly $-\Lambda g$. A complete single-bounce solution attains the sharp **upper** bound $-\sqrt{4rd+r/(1+r)}$ on the null coefficient at a turn. No turn passes simultaneous unit bounds on curvature and relative scalar derivatives in the active coupling units. A different mixed scalar–Ricci amplitude has unattained turn infimum $12/11$ as the parameters vary.

The required Euler sign is opposite to that in the four-dimensional conformal collider class specified in §6.2, even after finite $R^2$ shifts. On the same geometry a different coefficient triple can match the vacuum trace only on an explicit $\cosh$ family with $0<r<1$. A positive Euler coefficient then requires negative radiation in the residual. With a nonnegative matched cosmological constant, a positive common lower bound on both alternative coefficients of the curvature equations and a negative affine integral of the local term can coexist only for $1/5<r<1/2$. Neither of the two open radiation prescriptions compared here pays the required cost. No quantum state is constructed.

## 1. The existence question

In an open Friedmann–Robertson–Walker (FRW) universe, the Einstein tensor has a simple affine null average. In the normalization $d\lambda=a\,dt$, when the boundary term vanishes and the integral converges, it is

$$
-2\int_{\mathbb R}\left(\frac{H^2}{a}+\frac{1}{a^3}\right)dt,
\qquad H=\frac{\dot a}{a}.
$$

Burwig and Easson [1, v2, p. 2, theorem and (6)] consider nonstatic, null-complete models with bounded curvature invariants. With complete spatial slices, positive $C^2$ scale factor on $\mathbb R$ and both affine ends complete, [2, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)] gives an independent-endpoint lower-limit obstruction without assuming absolute convergence. Reading off the Einstein tensor of a chosen scale factor thus answers a different question from ours: **does a prescribed curvature source with only a cosmological-constant residual admit such a global solution?** Smooth local evolution through a minimum does not control either end or integrability.

Mamaev and Mostepanenko [3, pp. 10–11, (1)–(6), (12)–(15), (18)] use $+---$, conformal time and a negative source sign in (2). They remove the fourth derivatives by finite renormalization after (5) and retain an open-space contribution with comoving density proportional to $a^{-4}$ ($J_{00}=a^{-2}$). Their expanding branch (15) approaches Milne expansion. Gao, Anderson and Link [5, (2.1), §III, (4.1)–(4.6)] include a radiation-free exact **closed** de Sitter solution as well as order reduction. The four-sphere continuation of Hawking, Hertog and Reall [14, (2.27)–(2.28)] likewise gives closed de Sitter; an open slicing of that geometry has $X=H^2-a^{-2}>0$ and cannot turn. Here we keep the fourth derivatives and curvature $-1$, with neither an independent radiation term nor asymptotic matching. Constants in our estimates can depend on the couplings. The primary equations of [4, 11–13, 17] remain unchecked; we draw no comparison or priority inference from their abstracts.

This archived companion gives the detailed ODE proof behind [the FRW synthesis, §5.2, Theorem 6](frw-anec-classification.md). We study the negative Euler quadrant. The positive Euler comparison in §§6.7–6.9 keeps the geometry fixed: even a match to the scalar radiation coefficient of [3] with the fourth derivatives removed requires an **added** cosmological constant. This is neither a classification of open radiation solutions nor a semiclassical existence claim.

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
| $p_T,\ U_T,\ y_T,\ N_T$ | Initial turn values of $p,U$, their ratio $p_T/U_T$, and $\tfrac12\log(U_T/U_b)$ |
| $\Delta_r,\ z_a,\ w_a,\ Z_a,\ B_a$ | $1/(2K_r)$, $a/\sigma$, $dz_a/ds$, $z_a^2$, $A+\Delta_r$ |
| $K,\ K_*,\ B_T$ | Frame Hessian tuple in §3, propagator bound in §6.1, mixed turn amplitude in §6.3 |
| $\mathcal W,\ \mathcal J$ | Scaled Euler density divided by 24, $D(D+E)$; first-tensor part $2hA'-AE$ of $L$ |
| $\kappa,\ U_c,\ N_c,\ Z_c$ | In the exceptional family: squared limiting dimensionless rate, central $U$, their sum, $\operatorname{sech}^2(\sqrt\kappa\,s)$ |
| $\widetilde\alpha,\widetilde\beta,\widetilde\Lambda;\ \bar\alpha,\bar\beta,\bar d$ | Alternative dimensional constants; $\widetilde\alpha/\sigma^2,\widetilde\beta/\sigma^2,\widetilde\Lambda\sigma^2/3$ in the **original** units |
| $C_{\rm rad},\ \omega$ | Signed coefficient of $a^{-4}$ in geometric density; $\widetilde\alpha/\widetilde\beta$ for $\widetilde\beta>0$ |
| $t_B,\ \bar m,\ m_{\rm both}$ | $\bar\beta/(1-r)$, $\max(\lvert\bar\alpha\rvert,\bar\beta)$, greatest common lower bound on the alternative metric derivative and null coefficient |
| $I[\cdot],\ \mathcal C$ | Affine null integral along §5's line; radiation cost $-C_{\rm rad}/\widetilde\beta$ |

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

There is a qualification for conserved higher spins [7, p. 10, after (3.24)]. With infinitely many such currents the analytic argument for (3.24) need not apply. In the higher-spin case the authors instead invoke free-field three-point structures under finite central charge, uniqueness of the stress tensor and cluster decomposition. We retain those hypotheses there. The structures need not count actual species, and this is not a sign claim for arbitrary matter.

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
We used the negative sign in (17). Equality holds at $p=\sqrt{(1+4K_rd)/(4K_r r)}$, $U=p+1/(2K_r)$, $h=0$, with arbitrary $q$. These data give a local solution by smoothness of (8). Section 6.5 proves global attainment for the choice $q=0$; neither global continuation for arbitrary $q$ nor a minimum along an orbit follows from this optimization.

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

**Attainment for every $r,d>0$.** Write $\Delta_r=1/(2K_r)$. Use the symmetric data
$$
p_T=p(0)=\frac{2K_rU_b-1}{2\sqrt{K_r r}},\qquad
U_T=U(0)=p_T+\Delta_r,\qquad h(0)=q(0)=0 .
$$
Since $rp_T^2=d+1/(4K_r)$, these give $L=d$ and $F_{\rm eff}(0)=-2rp_T=-\sqrt{4rd+r/K_r}$. The question is whether $h$ stays positive until $U=U_b$. A hit with $h>0$ suffices: $U'=-2hU<0$ then gives strict entry into (14) a little later.

Put $z_a=e^\ell$, $Z_a=z_a^2$, $y_T=p_T/U_T$. We have $p_T>\Delta_r$, hence $1/2<y_T<1$. Since $U_b=\Delta_r+\sqrt{r/K_r}\,p_T$, the required increase of $\log z_a$ is
$$
N_T=\tfrac12\log(U_T/U_b)
=-\tfrac12\log\!\left(1-(1-\sqrt{r/K_r})y_T\right)
\le \frac{y_T}{4}\log(1+1/r).
$$
The inequality bounds the convex function of $y_T$ by its chord on $[0,1]$.

There is no finite-time escape while expanding up to the hit. Indeed $U_b\le U\le U_T$, so (10) bounds $V$ above on bounded $s$-intervals. By the first line of (9),
$$
p^2+h^2+rh^4/3\le h\max(V,0)+K_r U_T^2 .
$$
This bounds $h,p$ without assuming $V>0$. Now (10) bounds $V$ below too, and its definition bounds $q$. The bounds on $U$ control $\ell$. Finite conformal intervals here also have finite cosmic length since $ds=z_a\,d\eta$ and $Z_a\le1/U_b<K_r$.

**Conformal comparison.** Take $w_a=dz_a/ds$. Then $(\log z_a)_\eta=w_a$, and
$$
(w_a)_\eta=z_a^2(p+h^2),\qquad
(w_a)_{\eta\eta}=z_a^3(q+4hp+2h^3).
$$
In particular $w_a(0)=(w_a)_{\eta\eta}(0)=0$ and $(w_a)_\eta(0)=y_T$. Subtract the terms displayed below to define $I_a$:
$$
\begin{aligned}
(w_a)_{\eta\eta}
 &=\left[2(r-1)-z_a^2+\tfrac23(3-r)w_a^2\right]w_a+I_a,\\
(I_a)_\eta&=2d\,z_a^4+(1+w_a^2)z_a^2,\qquad I_a(0)=0 .
\end{aligned}\tag{20}
$$
For the second line differentiate the first, using $z_a^{-4}(w_a)_{\eta\eta\eta}=q'+7hq+4p^2+18h^2p+6h^4$. Substitution of (7) gives $z_a^{-4}(I_a)_\eta=2L+U+h^2+q'-F$ even off shell. Thus (20) holds through the turn without dividing by $w_a$. In particular $I_a$ increases.

* For $1/12\le r\le3$, the bracket in (20) is at least $r-3\ge-3$. While expanding, $(w_a)_{\eta\eta}+3w_a\ge0$. The sine kernel in variation of constants is nonnegative up to $\pi/\sqrt3$, giving $w_a\ge y_T\sin(\sqrt3\eta)/\sqrt3$ up to the hit, a first zero or that time. This excludes an earlier zero. The comparison integral through that half-period is $2y_T/3>N_T$ since $\log13<8/3$. Thus the hit occurs strictly before the comparison zero. This argument works for **any** symmetric simple minimum in this ratio range with $N_T<2y_T/3$.
* For $r\ge3$, stop also at a first $w_a=1$. The bracket is at least $(r-3)(1-2w_a^2/3)\ge0$. Hence $(w_a)_\eta\ge y_T$ and $\eta\le2w_a$. Also $(I_a)_\eta\le2d/U_b^2+2/U_b=2K_r$, so $(w_a)_{\eta\eta}\le6K_r w_a$. Multiply by $2(w_a)_\eta$ and integrate to obtain $(w_a)_\eta^2\le1+6K_r w_a^2$. Reaching one would cost at least
$$
\int_0^1\frac{v\,dv}{\sqrt{1+6K_r v^2}}
=\frac1{1+\sqrt{1+6K_r}}>\frac1{4r}>N_T .
$$
Here $(4r-1)^2-(1+6K_r)=16r^2-14r-6>0$, and $\log(1+1/r)<1/r$. Thus the hit precedes that stop and occurs in finite time by $w_a\ge y_T\eta$.

**Small ratios, $0<r\le1/12$.** Use $s$ instead and put $B_a=A+\Delta_r$. The trace (15) and the radius identity give
$$
\begin{aligned}
 B_a''+3hB_a'+(1+2rD)B_a
 &=2d+\Delta_r+2rD(D+\Delta_r),\\
 Z_a''&=2+2AZ_a .
\end{aligned}
$$
The first right side is at least $2d+\Delta_r-r\Delta_r^2/2>0$. Initially $B_a=B_a'=0$, so $B_a''>0$. Until $Z_a=1/U_b$ or $s=T_b:=\pi/(3\sqrt{U_b})$, continue the bounds $0\le B_a\le6U_b$, $h\ge0$, which hold initially since $p_T>0$. Then $Z_a''\ge2-Z_a/K_r>1$, keeping $h=Z_a'/(2Z_a)>0$ after zero. Also
$$
-U_T\le D\le3U_b,\qquad U_T\le\sqrt{K_r/r}\,U_b :
$$
the lower bound follows from expansion, the upper barrier from $D'=2h(A-2D)$, and the last inequality from the formula for $U_b$ in terms of $p_T$.

For the upper bound use $B_a''+3hB_a'=2d-A+2rD(D-A)$. Since $d/U_b^2<K_r$, $\Delta_r/U_b^2<K_r/2$ and $\Delta_r/U_b<1/2$, division by $U_b^2$ bounds the right side above by
$$
\begin{cases}
9K_r/2+12\sqrt{rK_r}\le39/8+\sqrt{13}<9,&D\le0,\\
5K_r/2+18r+3r<9,&D\ge0 .
\end{cases}
$$
In the first case use $A\le6U_b$ in $-DA$, in the second $A\ge-\Delta_r$. Integrating with kernel $\exp(-3\int_v^s h)\le1$ and then integrating once more gives $B_a\le9U_b^2s^2/2\le\pi^2U_b/2<6U_b$.

If $B_a$ first returned to zero at $s_2\le T_b$, it would have a positive interior maximum $B_m$ at some $s_1$ on $[0,s_2]$. The positive forcing gives $B_a''+3hB_a'\ge-(1+6rU_b)B_m$ there. Using the same kernel from $s_1$ with $B_a'(s_1)=0$ gives
$$
 B_a(s_2)\ge B_m\left[1-(1+6rU_b)T_b^2/2\right]>0,
 \qquad (1+6rU_b)T_b^2/2\le19\pi^2/216<1 .
$$
Thus neither bound can be lost. Finally $Z_a''+Z_a/K_r\ge2$. If the hit had not occurred by $T_b$, the nonnegative sine kernel would give, for $x_b=T_b/\sqrt{K_r}<\pi/3$,
$$
 Z_a(T_b)\ge Z_a(0)\cos x_b+2K_r(1-\cos x_b)>1/U_b .
$$
Indeed $2(1-\cos x_b)\ge9x_b^2/\pi^2$ by concavity of sine on $[0,\pi/6]$, and the first summand is positive. This contradiction proves the transverse hit also for small ratios.

At the maximizing turn $f=r/K_r>0$ despite $F_{\rm eff}<0$. We have $A=-\Delta_r$, $\dot R=0$, $A''=-F_{\rm eff}E$ there, so
$$
\mathcal M|R|=3m_r/K_r\ge3/2,\qquad
\mathcal M|\ddot R/R|=2K_r m_r(-F_{\rm eff})(p_T+U_T)
=2m_r(1+4K_r d+rp_T)>2m_r .
$$
The turn is neither small nor slowly varying. The continuation uses $q(0)=0$, not all local optimizing data.

**Unattained mixed-amplitude infimum.** Over all $r,d>0$ and turns, even restricting to complete single-bounce solutions, $\inf B_T=12/11$. To prove the lower bound set $y_T=p/U$, $m_T=\max(3|y_T|,|y_T-2|)$, $T_T=\max(6|1-y_T|,r m_T)$. Equation (17) gives $U(1+r-y_T^2)=1+d/U>1$, so
$$
 B_T=UT_T>\frac{T_T}{1+r-y_T^2}.
$$
For $|y_T|\ge1$ the fraction is at least three. For $-1<y_T<1$ its reciprocal satisfies
$$
\frac{1+r-y_T^2}{T_T}\le\frac{1+y_T}{6}+\frac1{m_T}\le\frac{11}{12}.
$$
Indeed $m_T=2-y_T$ up to $1/2$, then $3y_T$; the sum increases up to $1/2$ and has derivative $1/6-1/(3y_T^2)<0$ thereafter. Strictness for $B_T$ uses $d>0$. At $r=2$, choose $p(0)=U(0)/2$ with $(11/4)U(0)^2-U(0)=d$. Then $B_T=3U(0)\to12/11$ as $d\downarrow0$.

In fact the same conformal comparison gives continuation for **every** $d>0$ on this second data curve. Here $y_T=1/2$, and the positive roots give
$$
1<\frac{U_T}{U_b}
=\frac{12}{11}\frac{1+\sqrt{1+11d}}{1+\sqrt{1+12d}}
<\frac{12}{11},\qquad
N_T<\tfrac12\log(12/11)<\tfrac13=\frac{2y_T}{3}.
\tag{21}
$$
Thus the $r=2$ sine comparison after (20) gives strict entry. There is no need to continue an orbit at zero constant.

At these turns $f=1-U$, $F_{\rm eff}=1-5U$, $\dot R=0$ and
$$
\mathcal M|R|=6U\longrightarrow24/11,\qquad
\mathcal M|\ddot R/R|=6(5U-1)\longrightarrow54/11.
$$
Thus (19) still fails. The limiting mixed amplitude is not a supremum estimate along an orbit.

**Common conclusions.** In both constructions (14) now gives the entire expanding end. Reversal gives the contracting end and a unique simple minimum. The positive radius floor, exponential tails and bounded $H,Y$ give all §5 conclusions, including absolute convergence, full geodesic completeness and $C^0$-inextendibility. Table 1's verdicts apply by the same minimum and positive-level arguments. The lower estimates in (18) use $U(0)$ in place of $U_b$, with $C_P$ bounding the compact part and the two tails. Both coefficients have attained minima since both limiting values exceed their turn values. The sharp ceiling at the turn need not locate either minimum.

**Trace test.** Put $\mathcal W=D(A-D)=\sigma^4 E_4/24$. The short sign test of §6.2 does not work uniformly: at a symmetric optimizing turn, $D''=2pE$ and $A''=-F_{\rm eff}E$ give
$$
\mathcal W''/E=4pU-U-2d=(4-2r)p^2+(2/K_r-1)p,
$$
which is **positive** for $0<r\le1$, as is $A''$. Instead use the classification below. At its exceptional minimum (22) requires $U-p=1/K_r$, twice the optimizer's offset $\Delta_r$. This rules out a second trace triple even locally at an optimizing turn with arbitrary $q$. The mixed-amplitude construction has $r=2$, outside (22).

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
Here $\mathcal M=\sigma^2$; centrally $\mathcal M|R|=6/(1+r)>3$, $\dot R=0$, $\mathcal M|\ddot R/R|=8\kappa^2>1$. These follow from $A(0)=-1/(1+r)$ and $A''(0)=2\kappa N_c$. The full $\cosh$ orbit and both §6.5 examples have scalar zeros **between** the turn and each tail, not at the center. The global first-derivative obstruction in §6.3 therefore applies separately.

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

**Alternative scales.** Throughout the rest of §6 take $\widetilde\beta>0$ and $\widetilde\Lambda\ge0$ on the full orbit (22). With (16) applied to the alternative coefficients, (25) gives
$$
\frac{\sigma^2}{\ell_{\rm P}^2}=\frac{N_E(1-\omega)}{360\pi(1-r)},\qquad
\ell_{\rm P}^2 H_\infty^2=\frac{180\pi}{N_E(1-\omega)},\qquad
\ell_{\rm P}^2\widetilde\Lambda=\frac{270\pi(1-2\omega)}{N_E(1-\omega)^2}.
$$
One unshifted Maxwell field with weight $-18$ gives $\ell_{\rm P}^2 H_\infty^2=9\pi/4$. Multiplying the field content at fixed $\omega$ lowers the Planck curvature but does not improve the following active-unit tests.

Set $t_B=\bar\beta/(1-r)=1/(1-\omega)\in(0,2]$ and $\bar m=\max(|\bar\alpha|,\bar\beta)\ge(1-r)/2$ by (23). In (19) use the alternative squared length $\sigma^2\bar m$. Centrally the scalar amplitude is $6\bar m/K_r$, $\dot R=0$, and the relative second derivative is $8\bar m\kappa^2\ge1/(1-r)>1$. Even if the central amplitude passes, $A=2\kappa-N_c Z_c$ ranges from $-1/K_r$ to the larger positive limit $2\kappa$. Thus $\sup\sigma^2\bar m|R|=12\bar m\kappa\ge3$. In the mixed test of §6.3 the limiting Ricci eigenvalues are $3\kappa/\sigma^2$, so the end alone costs
$$
\max(12|\bar\alpha|\kappa,3\bar\beta\kappa)
=\max(6|t_B-1|,3t_B/2)\ge6/5
$$
by intersection at $t_B=4/5$. Also $E=N_cZ_c$, $|Z_c'|=2\sqrt\kappa\,Z_c\sqrt{1-Z_c}$ and $Z_c''=2\kappa Z_c(2-3Z_c)$. The absolute maxima occur at $Z_c=2/3$ and $1$, respectively. The exact global $Y$ ratios are therefore
$$
 D_1=\frac{4\sqrt{\bar m\kappa}}{3\sqrt3},\qquad D_2=2\bar m\kappa\ge1/2 .
$$
For the original law on (22) replace $\bar m$ by one. Neither assignment gives a simultaneously small and slowly varying example.

### 6.8. A common coupling floor and the affine integral

Now **fix** (22), including $\sigma$, and vary the alternative law and its matched constant. The alternative metric derivative and null coefficient are
$$
\begin{aligned}
\widetilde f&=1-4\bar\alpha\kappa+2\bar\alpha N_c Z_c,\\
\widetilde F_{\rm eff}&=1-(4\bar\alpha+2\bar\beta)\kappa+2(\bar\alpha+\bar\beta)N_c Z_c .
\end{aligned}
$$
Each infimum is its constant term plus the smaller of zero and the slope in $Z_c$; a positive slope gives an unattained tail infimum. At the center $\widetilde F_{\rm eff}$ exceeds $\widetilde f$ by $2\bar\beta U_c$. At infinity their limits are $3(1-t_B)$ and $3-2t_B$, respectively. The greatest lower bound common to both on the whole orbit is therefore
$$
m_{\rm both}=\min\left\{\frac{3r-1+2\bar\beta}{K_r},\,3(1-t_B)\right\}.
\tag{26}
$$
The two entries increase and decrease strictly with $t_B$. Their intersection at $t_B=4/(5+r)$, or $\omega=-K_r/4$, gives the maximum $3K_r/(5+r)$. For instance the unshifted $-18$ Maxwell ratio $\omega=-9/31$ is optimal at $r=5/31$. This optimization neither fixes the field content nor proves stability. Zero box coefficient means $t_B=1$: the null coefficient tends to zero and there is no positive common floor.

**Table 2.** Alternative split on (22). As in Table 1, “no” means failure somewhere. Write $\widetilde T^Q$ for (1) with alternative couplings, and $T_{\rm rad}$ for the term with density $C_{\rm rad}/a^4$.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Total $G$ | no | no | no | no |
| $-\widetilde\Lambda g$ | saturated | yes | yes | only if zero |
| $T_{\rm rad}$ | no | no | no | no |
| Residual $G-\widetilde T^Q$ | no | no | no | no |
| Local term $\widetilde T^Q$ | no | no | no | no |
| $\widetilde T^Q+T_{\rm rad}$ | no | no | no | no |
| $-\widetilde\beta H^{(3)}$ | no | no | no | no |
| $-\widetilde\alpha H^{(1)}/6$, $\bar\alpha<0$ | no | no | no | no |
| Same, $\bar\alpha=0$ | saturated | yes | yes | yes |
| Same, $\bar\alpha>0$, $r>1/3$ | no | no | no | no |
| Same, $\bar\alpha>0$, $r\le1/3$ | yes | yes | yes | no |
| Independent quantum-state stress | unknown | unknown | unknown | unknown |

Indeed the scaled null sum $\sigma^2(\rho+P)$ is $-2E$ for $G$, $-4(1-r)(\bar\beta+r)E^2$ for the residual, and their difference for the local term. The latter and its third correction (null sum $-4\bar\beta DE$ in scaled units) are negative late. The first correction has scaled density $3\bar\alpha(2\kappa E-rE^2)$ and scaled null sum $4\bar\alpha E(\kappa-rE)$ by $\mathcal J$ and conservation. For $\bar\alpha<0$ the null sum is negative late. For $\bar\alpha>0$ it is negative centrally if $r>1/3$ since $rN_c/\kappa=4r/K_r$. Otherwise $0\le\rho+P\le2\rho$ but $\sigma^2(\rho+3P)=-6\bar\alpha r E^2<0$ for this positive coefficient.

**Which integral is negative?** Let $I[B]=\int B(k,k)\,d\lambda$ on the line in §5. For an isotropic tensor the null sum has weight $dt/a=\sqrt{U_c Z_c}\,ds$. Since $E=N_cZ_c$, the quadratic and linear $E$ moments have ratio $3N_c/4$: integrate the derivative of $\tanh v\,\operatorname{sech}^3 v$ over $\mathbb R$. Thus
$$
\frac{I[\widetilde T^Q]}{I[G]}
=1-\tfrac32(1-r)(\bar\beta+r)N_c
=\frac{1-2r-3\bar\beta}{K_r},\qquad I[G]<0 .
\tag{27}
$$
All matched unshifted lists in (16) have $\omega\ge-9/31$ by Euler-weighted averaging, hence $t_B\ge31/40$. The ratio is then negative: the local term has **positive** integral despite failing NEC late. Reassigning the radiation to that term changes the model. Its new null contraction and integral equal the total's, and the remaining residual is just cosmological.

Allowing finite shifts, (26)–(27) give an exact window for $I[\widetilde T^Q]<0$ and $m_{\rm both}>0$:
$$
\frac15<r<\frac12,\qquad
\max\{0,(1-3r)/2\}<\bar\beta<(1-2r)/3 .
\tag{28}
$$
The upper bound already gives $t_B<1$; the interval is nonempty precisely in the displayed range of $r$. At $r=1/3,\ \bar\beta=1/12$ the floor is $1/8$ and the ratio $1/16$. Throughout (28), $m_{\rm both}<(5r-1)/(3K_r)<1/3$, with supremum $1/3$ approached for $\bar\beta=(1-2r)/6$, $r\uparrow1/2$. Neither the residual NEC failure nor the scale obstructions disappear.

### 6.9. Conditional comparison with open radiation

**Normalizing the coefficients.** Mamaev and Mostepanenko [3, pp. 10–11, (4)–(5), normalization after (10), (12)] remove the first tensor. Write $(u_M,v_M)$ for their numerical $(\alpha_\sigma,\gamma_\sigma)$, not our couplings. Their rescaled radius squared is $180\pi a^2/G_{\rm N}$ and $(d\log a/d\eta)^2-1=a^2X$. Thus their massless open equation (12) becomes
$$
3X=3\widetilde\beta X^2+C_{\rm rad}/a^4,\qquad
(\widetilde\beta,C_{\rm rad})=\frac{G_{\rm N}}{180\pi}(u_M,v_M).
$$
The pairs $(1,-6)$ and $(11/2,-51/2)$ give $\mathcal C=-C_{\rm rad}/\widetilde\beta=6$ and $51/11$, respectively. These are the normalizations of a complex scalar (two real scalars in (16)) and a Dirac spinor. **Scan caution:** unlike the scalar prefactor in (6), the spinor prefactor in (8) on p. 11 appears as $11/(960\pi^2)$ without the corresponding $a^{-2}$. The comparison uses (12), not division of (8) as printed or a presumed correction to it. An authoritative resolution of that discrepancy is unchecked.

There is a separate scalar normalization check. In $+---$ signature [18, pp. 11–12, 14, (65), (74), (83)–(84)] give the hyperbolic-minus-Bunch–Davies stress for a massless conformal scalar in de Sitter, then the Milne limit with Minkowski stress set to zero. For three spatial dimensions the comoving density difference is $-1/(480\pi^2a^4)$ per real scalar. In Milne [19, pp. 2–4, (1)–(4), (6)–(8)] the same value is the infinite inverse-temperature limit of the conformal thermal state, not the Minkowski value at inverse temperature $2\pi$. Multiplication by $8\pi G_{\rm N}$ gives $C_{\rm rad}=-6\ell_{\rm P}^2/(360\pi)$ per real scalar. These are comoving densities, not a comparison of mixed time components across signatures.

**Intersection with (25).** With $\widetilde\alpha=0$, (25) requires $\mathcal C=48/(3-r)^2$. The scalar value six matches only at $r=3-2\sqrt2$, with an **added** $\widetilde\Lambda=3/(4\widetilde\beta)>0$. Indeed $\widetilde\beta(X-1/(2\widetilde\beta))^2=2\widetilde\beta/a^4$ then, and (22) takes the lower root since $X<0$ at the turn. This is not the zero-constant Milne-asymptotic solution of [3]. The spinor value $51/11<16/3$ misses the entire trace-matching range. Assuming additive constants for $n_s$ real scalars and $n_D$ Dirac fields, the cost $(6n_s+51n_D)/(n_s+11n_D)$ of a nonempty list is at most six and exceeds $16/3$ exactly when $2n_s>23n_D$. Equality does not suffice.

If an independent finite term is allowed while keeping the scalar radiation cost six, solving (25) gives
$$
\omega=\frac{6r-r^2-1}{8r},\qquad
1-2\omega=\frac{(1-r)^2}{4r}>0,\qquad
\zeta=\frac{n_s(1-\omega)}{34560\pi^2}
$$
for a pure scalar list in the full Lorentzian convention (16). This is a choice of net coefficient, not a change of state by renormalization. Even with this freedom, (28) would require
$$
\mathcal C=\frac{48(1-r)}{(3-r)^2}\left(1+\frac r{\bar\beta}\right)
>\frac{48(1-r^2)}{(1-2r)(3-r)^2}>\frac{480}{49}.
$$
The first inequality uses the upper bound on $\bar\beta$; both $(1-r^2)/(1-2r)$ and $(3-r)^{-2}$ increase from $r=1/5$ on this interval. For example the cost at the point following (28) is $45/2$. Neither prescription nor a positive Euler-weighted mixture of them supplies the required cost.

This excludes only these numbers from the joint window, **not** negative state radiation in general. A state comparison would require a regular state on this finite conformal-time slab, transformation of its renormalized stress with the same local terms and subtraction prescription, and a check of fluctuations and backreaction. None is obtained here. Varying the constant and radiation independently in a zero-box law leaves the trace-matching problem: our bounds are not sign-transition claims at either fixed radius or fixed radiation in that larger family.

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

**Revision limits.** The [first report](open-vacuum-bounce.review.md) and draft entered the recorded history at `09bb91e`; [correctness](open-vacuum-bounce.review2.md) and [physics](open-vacuum-bounce.review3.md) reports at `73387c7` also address the original (`1e4a20e6`). The proof backfill `8c403a4` preceded the second draft `fdf8f32` (`2961811d`). The [next correctness](open-vacuum-bounce.review4.md) and [physics](open-vacuum-bounce.review5.md) reports address v3 (`6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`). Reports [6](open-vacuum-bounce.review6.md) and [7](open-vacuum-bounce.review7.md) address v4 (`271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`); [8](open-vacuum-bounce.review8.md) and [9](open-vacuum-bounce.review9.md) address v5 (`5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f`), not this v6.

The [analytical record](../../logs/20261228T060002Z.md#bounce-review) traces the prescribed-constant construction to the first report and the later turn, asymptotic, trace and cutoff refinements to subsequent analyses. Sections 6.5–6.9 develop the [two sharpness arguments](../../logs/20261228T200002Z.md), [exceptional family](../../logs/20261228T200002Z.md#trace-tests-beyond-the-quartic-solution), [radiation cost](../../logs/20261228T210002Z.md#open-radiation-cost) and [all-ratio continuation, common floor and radiation comparisons](../../logs/20261229T110003Z.md). Equation (21) applies the conformal comparison also to the mixed-amplitude curve. The separate zero-box problems [at fixed radius](../../logs/20261229T120003Z.md#an-open-bounce-where-the-model-average-changes-sign) and [at fixed radiation](../../logs/20261229T120003Z.md#holding-radiation-fixed) are outside this companion. None of §6 extends the formal certificate (5) or claims priority for a $\cosh$ ansatz.

The [replay guide](../proofs.md) describes the historical manifest warning and scope of the unsigned receipt extracts. The original dependency cache, raw verification logs and ordered pre-export changes are internal-only, not replayable from this bundle. Public inputs do not establish independent clean replay. Neither earlier agent reports nor comparator verdicts replace fresh checks on the same text and human specialist review in quantum field theory on curved spacetime.

## References

1. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/pdf/2510.13971v2), *Phys. Rev. D* **113**, 083530 (2026), [published text, p. 083530-2, theorem, footnote 1 and (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2).
2. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965v2 (2026), §§2–3 and Appendix C.
3. S. G. Mamaev and V. M. Mostepanenko, [Isotropic cosmological models determined by vacuum quantum effects](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), *Sov. Phys. JETP* **51**, 9–13 (1980). Scan pp. 10–11, (1)–(6), (8), (10), (12)–(15), (18); the expanding solution in (18) grows as $e^\eta$, hence linearly in proper time since $dt=a\,d\eta$.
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
18. A. A. Saharian, T. A. Petrosyan and V. S. Torosyan, [Mean field squared and energy-momentum tensor for the hyperbolic vacuum in dS spacetime](https://arxiv.org/pdf/2110.06662v2), arXiv:2110.06662v2, pp. 11–12, 14.
19. S. Emelyanov, [Local thermal observables in spatially open FRW spaces](https://arxiv.org/pdf/1406.3360v2), arXiv:1406.3360v2, pp. 2–4.
