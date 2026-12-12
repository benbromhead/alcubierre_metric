# Global open Friedmann bounces for negative curvature-squared coefficients and a positive cosmological constant

## Abstract

We construct a global smooth open Friedmann–Robertson–Walker solution of the unreduced fourth-order local tensor equation $G+\Lambda g=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ for every $\alpha<0$ and $\beta<0$, with residual tensor $G-T^Q=-\Lambda g$ and tuned cosmological constant $\Lambda=-3\beta/\alpha^2$ ($\Lambda|\alpha|=3r$, $r=\beta/\alpha>0$). The scale factor has a strict quartic minimum at $\sqrt{-\alpha}$ and grows at least exponentially in both time directions. A first integral and a differential inequality for an auxiliary quantity prevent recollapse and finite-time blow-up, and bound the Hubble rate away from zero outside a compact time interval. The bounce lies in a nonperturbative, sign-changing-coupling regime: $|\alpha R(0)|=6$, $|\alpha|\,|\ddot R(0)/R(0)|=2r+1$, and both effective gravitational couplings $f=1-\alpha R/3$ and $F_{\rm eff}=f-2\beta X$ cross zero ($f(0)=-1$, $F_{\rm eff}(0)=-1-2r$). The resulting Cauchy chart (analytically geodesically complete and $C^0$-inextendible) contains a complete achronal null geodesic on which the total source has an absolutely convergent, strictly negative affine integral. The sign is the known open-universe obstruction of Burwig and Easson; global fourth-order ODE existence and uniform estimates for this prescribed tensor law are the main result. A Lean 4 theorem certifies the corresponding chart-level counterexamples, including global ODE existence. The sign of $\beta$ is opposite to the ordinary unitary conformal-field sign and cannot be reversed by a finite $R^2$ counterterm; the construction is a result about a higher-derivative model, not a realization by a quantum state.

## 1. The existence question

In an open Friedmann–Robertson–Walker (FRW) universe, the Einstein tensor has a simple affine null average. In the normalization $d\lambda=a\,dt$, when the boundary term vanishes and the integral converges, it is

$$
-2\int_{\mathbb R}\left(\frac{H^2}{a}+\frac{1}{a^3}\right)dt,
\qquad H=\frac{\dot a}{a}.
$$

Burwig and Easson [1, 2] give the curvature obstruction, including a theorem for independent endpoints that does not require these regularity assumptions at infinity [2, Theorem 1]. Specifying a scale factor and reading off its Einstein tensor therefore readily gives examples with negative average. This leaves a different question: **does a prescribed local curvature source, with no classical fluid other than a cosmological constant, admit a global solution in this class?** In particular, an interval of smooth evolution through a minimum of $a$ does not suffice. Both affine ends, absolute integrability and the causal character of the entire line must be controlled.

Open cosmologies driven by vacuum effects have a long history following Starobinsky's nonsingular trace-anomaly models [11] and Fischetti, Hartle and Hu [12]. Mamaev and Mostepanenko [3, Eqs. (4)–(5), (12)–(15), (18)] removed the fourth-derivative term by finite renormalization and retained an open-space contribution with energy density proportional to $a^{-4}$. Their expanding branch (15) has a positive minimum and approaches Milne expansion. Anderson [4] studied backreaction with classical radiation, spatial curvature and a cosmological constant, finding time-symmetric bounces for certain parameter choices; Azuma and Wada [13] classified spatially flat cosmological solutions with a cosmological constant and conformal-field backreaction. Gao, Anderson and Link [5] studied order reduction and bounces in closed models with positive cosmological constant. Here we retain the full fourth-order equation, include no independent radiation term, take spatial curvature $-1$, and impose no asymptotic matching condition. A single initial-value construction covers every positive ratio $\beta/\alpha$ in the negative quadrant. The constants in the estimates can depend on that ratio.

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

In (4) the tensor is evaluated along $\Gamma$. The order of quantifiers in (2) matters: $\Lambda$ is **chosen**, not prescribed independently of the couplings.

### The chart-level implication

We spell out the predicates in the formal statement. A spacetime is a smooth Lorentzian metric on the single chart $\mathbb R^4$ with $g^{00}<0$ and $x^0=t$. Conformal flatness here requires a smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and a smooth positive function $\Omega$ on the domain such that $g=\Omega^2\phi^*\eta_{\rm M}$, where $\eta_{\rm M}$ is Minkowski space's metric. Surjectivity onto Minkowski space is not required.

A future causal curve has locally absolutely continuous components, with $t'>0$ and $g(c',c')\le0$ almost everywhere; timelike means strict inequality. The predicate $A_{\rm gh}$ requires every such causal curve on $\mathbb R$ with $t$ bounded above to have a future endpoint in the chart, and every one with $t$ bounded below to have a past endpoint. Thus inextendible causal curves cross each time slice exactly once. This is a Cauchy-time condition in the given coordinates, not a characterization of all globally hyperbolic metrics in arbitrary coordinates. Achronality forbids even an absolutely continuous future timelike segment joining two points of the line.

All three matter laws require conformal flatness, a smooth symmetric conserved total source $S$, and a decomposition $S=S_{\rm cl}+T^Q$ with smooth symmetric conserved $S_{\rm cl}$. The null law $\mathcal T_N$ requires $S_{\rm cl}(v,v)\ge0$ for every null $v$; the weak law $\mathcal T_W$ requires this for every causal $v$. The vacuum law $\mathcal T_\Lambda$ retains the weak law and requires $S=-\Lambda g+T^Q$ for some constant $\Lambda\ge0$. These are conditions on the **classical** part, not on the total null contraction.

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

Let $f$ be the vector field in (8). Clamp each coordinate to $[-B-1,B+1]$ by a map $P_B$ and solve $z'=f(P_B z)$ from zero. This field is bounded and globally Lipschitz: $P_B$ is nonexpansive in sup norm and $Df$ is bounded on the compact convex cube. For clarity, a globally Lipschitz field with constant $K$ admits a solution on every successive interval of length $\delta$ with $K\delta<1$: the integral map $z\mapsto z_0+\int_{s_0}^s f(P_B z(v))\,dv$ contracts the complete space of continuous curves there. The same construction works backwards, and uniqueness joins the intervals.

A first hit of the cube boundary before $T$ would be preceded by a solution of the true equation with norm at most $B$, which by continuity excludes the hit. For negative times let $J(h,p,q,\ell)=(-h,p,-q,\ell)$. Since $f(Jz)=-Jf(z)$ and $P_BJ=JP_B$, the curve $Jz(-s)$ solves the same truncated problem. The forward bound applies to it as well. Hence the true problem has a solution on $(-T,T)$ for every $T$. Taking $T=n+1$ and using local Lipschitz uniqueness on overlaps gives a solution on $\mathbb R$. Differentiating (8) inductively gives smoothness. As an **analytic** deduction from local uniqueness (not an exported conjunct of the Lean root (5)), $z(s)=Jz(-s)$, so $h,q$ are odd and $p,\ell$ even, and integrating the leading cubic term $h(s)=((2r+1)/6)s^3+O(s^5)$ gives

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

On a finite time interval $[t_1,t_2]$, the Burwig–Easson identity [2, Eq. (2.6)] follows here from $\frac{d}{dt}(H/a)=(\dot H-H^2)/a$:

$$
-2\int_{t_1}^{t_2}\frac{Y}{a}\,dt
=-2\left[\frac{H}{a}\right]_{t_1}^{t_2}
 -2\int_{t_1}^{t_2}\left(\frac{H^2}{a}+\frac{1}{a^3}\right)dt.
$$

The two endpoint terms vanish independently by (13). The bulk integral is finite and strictly positive before multiplication by $-2$, since $a^{-3}>0$. This proves (4) and hence (5). In particular the violation does not depend on a principal value or on allowing an infinite negative integral. $\square$

**Global completeness and inextendibility (analytic, not part of (5)).** Because $w=e^{-x}$ covers the full upper half-space $\mathbb H^3$ and the conformal product has complete hyperbolic slices with 1-Lipschitz causal projections in conformal time, every constant-$t$ slice is a Cauchy hypersurface in the standard Lorentzian sense. Moreover, for **any** affine geodesic $\Gamma(\lambda)=(t(\lambda),z(\lambda))$ (timelike, null, or spacelike), the spatial geodesic equation makes $a^2 dz/d\lambda$ spatially parallel along $z$ with constant hyperbolic norm $P_0=a^2|dz/d\lambda|_\gamma$, and $(dt/d\lambda)^2=P_0^2/a^2-g(\Gamma',\Gamma')$. Because $a\ge\sigma$, both $|dt/d\lambda|$ and $|dz/d\lambda|_\gamma$ remain uniformly bounded, so on any finite affine interval the curve stays inside a compact time interval times a closed bounded hyperbolic ball with bounded velocity and extends smoothly. Thus all geodesics are complete. Since the metric is smooth, time-oriented, globally hyperbolic and timelike geodesically complete, Theorem 1 of Galloway, Ling and Sbierski [9] implies that the spacetime is $C^0$-inextendible as a four-dimensional Lorentzian manifold.

## 6. Asymptotic rate and physical scope

**Corollary (analytic consequence of the estimates).** The limits of $H$ at the future and past ends are $h_*/\sigma$ and $-h_*/\sigma$, respectively, where

$$
h_*^2=\frac{\sqrt{1+4r^2}-1}{2r},\qquad h_*>0.
$$

*Proof.* On $[1,\infty)$, $U$ decays exponentially. Integrating (10) and using $V\ge0$ shows that $((r-1)U-6p)^2$ is integrable, hence $p\in L^2$. Equation (12) and the definition of $V$ bound $q$; (7) therefore bounds $q'$ as well. Bounded $p'=q$ implies uniform continuity of $p$, so $p\to0$: otherwise disjoint intervals of a common positive length would contribute a fixed positive amount each to its squared integral. Likewise $q\to0$, since bounded $q'$ would turn a sequence with $|q|$ bounded below into intervals of uniform length and fixed sign of $q$ on each, contradicting $p\to0$ by integration. Thus $L=r$ reduces in the limit to $h^2+rh^4\to r$. The left side is strictly increasing as a function of nonnegative $h$, which proves the formula; reflection gives the past end. $\square$

In particular $h_*^2<r$, so the limiting $H^2$ differs from the classical vacuum value $\Lambda/3$ at the same cosmological constant. This corollary is an additional analytic observation, not part of the formal assertion (5).

The anomaly sign can be checked without comparing symbols across conventions. In four dimensions $\operatorname{tr}H^{(1)}=-6\Box R$. On conformally flat metrics $\operatorname{tr}H^{(3)}=R^2/3-R_{ab}R^{ab}=E_4/2$, where $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$. Hence

$$
\operatorname{tr}T^Q=\alpha\Box R-\frac{\beta}{2}E_4.
$$

In the normalization of Herzog and Huang [6, Eqs. (1), (23)], the type-A term is $-a_4 E_4/(4\pi)^2$. Restoring $\hbar=c_{\rm light}=1$ and $\ell_{\rm P}^2=G_{\rm N}$, a positive Euler charge corresponds to $\beta=2(8\pi G_{\rm N})a_4/(4\pi)^2>0$; for $(n_s,n_D,n_v)$ free real conformal scalars, Dirac fermions and vectors, $\beta=\ell_{\rm P}^2(n_s+11n_D+62n_v)/(360\pi)>0$. In particular, for the four-dimensional unitary parity-preserving CFTs with a unique stress tensor covered by [7], the collider bound $a_4/c_4\ge1/3$ and positive stress-tensor normalization $c_4$ give this sign. A finite local $R^2$ counterterm can shift the $\Box R$ coefficient, not reverse the Euler coefficient [6]. The trace obstruction is also visible directly along the orbit: on open FRW, $E_4=24X(X+Y)$, so $E_4(0)=0$ and $\Box R(0)=-6(1+2r)/\sigma^4$ at the bounce, whereas $E_4\to24h_*^4/\sigma^4>0$ and $\Box R\to0$ as $|t|\to\infty$. At fixed $G_{\rm N}$ and $\Lambda$, matching the trace therefore fixes $\beta<0$ first and then $\alpha<0$; neither a traceless state contribution nor a change of $R^2$ scheme can reconcile this orbit with unitary conformal fields.

The obstruction is quantitative as well as sign-dependent. At the tuned bounce,

$$
|\alpha R(0)|=6,\qquad |\beta R(0)|=6r,\qquad \Lambda|\alpha|=3r,\qquad |\alpha|\,\left|\frac{\ddot R(0)}{R(0)}\right|=2r+1,
$$

so neither curvature amplitude nor relative second-derivative variation is small on the coupling scale, even if $|\alpha|\gg\ell_{\rm P}^2$ lowers $|R(0)|\ell_{\rm P}^2=6\ell_{\rm P}^2/|\alpha|$. Denoting the effective gravitational couplings by $f=1-\alpha R/3$ and $F_{\rm eff}=f-2\beta X$ (distinct from the ODE right-hand side $F$ in (7)), one has $f(0)=-1$ and $F_{\rm eff}(0)=-1-2r$, while both approach positive limits as $|t|\to\infty$; both therefore cross zero and cannot be divided by globally. By contrast, in first-order reduction of order [10], substituting the classical vacuum $X_0=\Lambda/3$, $Y_0=0$ gives $H^2=a^{-2}+X_0+\beta X_0^2$, which stays strictly positive for $|\beta|X_0\ll1$. The unreduced fourth-order bounce is thus nonperturbative.

Table 1 summarizes the global pointwise energy conditions (analytic assessment; only the residual cosmological-constant law enters (5)). Entries indicate whether the condition holds everywhere (**yes**) or fails at some event (**no**), together with the value of $\sigma^2(\rho,\rho+P)$ at $t=0$.

**Table 1.** Pointwise energy conditions along the open bounce (analytic).

| Tensor | $\sigma^2(\rho,\rho+P)\big|_{t=0}$ | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|:--|
| Residual $G-T^Q=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $G=S$ | $(-3,-2)$ | no | no | no | no |
| Local term $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-(\alpha/6)H^{(1)}$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |

For $-(\alpha/6)H^{(1)}$, the on-shell null contraction is $\sigma^2(\rho+P)=-2(1+2rD)E$ by (6); since $D$ increases from $-1$ to $h_*^2>0$, there is a point with $D>0$ and $D'=2hE>0$, where the null contraction is strictly negative even when $r\ge1/2$.

**Remark (arbitrary $\Lambda>0$ and homogeneous nearby data; analytic, uncertified).** The tuned relation $\Lambda=3r/\sigma^2$ in (2) fixes the bounce radius to $\sigma$, not the underlying ODE mechanism. For any independently prescribed $d=\Lambda\sigma^2/3>0$, taking $U_b>0$ to solve $(r+1)U_b^2-U_b=d$ with initial data $h=p=q=0$, $\ell(0)=-\tfrac12\log U_b$ gives $L=d$, $q'(0)=2d+U_b>0$, and the factorization $d+U-(r+1)U^2=(U_b-U)((r+1)(U_b+U)-1)\ge(U_b-U)d/U_b$ in (9), so the same continuation and exponential-tail arguments yield a global quartic bounce of minimum radius $\sigma/\sqrt{U_b}$ with limiting rate $h_*^2+rh_*^4=d$. Perturbing to $h=q=0$, $p=\epsilon>0$ with $(r+1)U^2-U=d+\epsilon^2$ and using smooth finite-interval dependence shows that global two-sided bounces (with a simple quadratic minimum) persist on a relatively open neighborhood of constrained homogeneous initial data in $L=d$. This establishes homogeneous persistence only, not stability of the quartic profile or inhomogeneous PDE stability. Neither extension escapes the strong-curvature or negative-coupling regime: for the quartic family $\max(|\alpha|,|\beta|)|R(0)|=6U_b\max(1,r)>3$, $|\alpha||\ddot R(0)/R(0)|=1+2d/U_b>1$, and $F_{\rm eff}(0)=-1-2d/U_b<-1$, and at **any** turning point $h=0$ of $L=d$, $(r+1)U^2=U+p^2+d$ forces $F_{\rm eff}=-rU-d/U-(p-U)^2/U<0$.

The result neither constructs a renormalized quantum stress tensor nor resolves the self-consistent achronal averaged null energy condition of Graham and Olum [8] for semiclassical gravity. It does not establish stability under perturbations or persistence under order reduction. These restrictions matter even though the chart, field equation and affine integral are exact.

## 7. Formal statement and provenance

The Lean 4 project `anec-m2gh-u3-all` records the root `MasterConjecture.m2gh_open_neg_all`. In the `MasterConjecture` namespace its proposition is

```lean
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomL α β) A_gh) ∧
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomW α β) A_gh) ∧
(∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anom α β) A_gh)
```

The three laws are $\mathcal T_\Lambda,\mathcal T_W,\mathcal T_N$ in that order. For each negative pair the theorem refutes each of the three implications separately. Within the proof, `U3Ode.u3_ode_estimates` gives the first integral, positivity, (11) and (12) for arbitrary forward solutions. `U3Ode.exists_true_sol` and `U3Ode.bounce_exists` establish global existence and smooth bounds, not merely estimates conditional on existence. `N_aB`, `R_aB`, `horo_vac`, `open_counter_general` and `bounce_counter_all` connect the ODE to the field equation and the complete achronal line. The exported root (5) does **not** assert the explicit scale factor, its even parity or quartic Taylor coefficient, the exact cosmic-time integral identity (4), completeness of all geodesics, $C^0$-inextendibility, the asymptotic corollary, the energy-condition table, the A15 / open-data remarks, or the field-theory interpretation; those are analytic deductions and context separate from the formal certificate.

The frozen statement, proof, dependency pins and comparator receipts are archived locally in `research/proofs/anec-m2gh-u3-all/` within this repository. The local verification record lists comparator runs **141** (plain) and **142** (paranoid) as accepted with exit code zero. The recorded axioms are `propext`, `Classical.choice` and `Quot.sound`. The SHA-256 identifiers are:

- `Challenge.lean`: `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`
- `src/Main.lean`: `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`

These identifiers specify the locally checked artifacts; they are not independent replays, peer-review approvals or external public archive links.

## References

1. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/abs/2510.13971), *Phys. Rev. D* **113**, 083530 (2026), DOI `10.1103/mn3v-myzc`, arXiv:2510.13971.
2. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965v2 (2026), §§2–3 and Appendix C.
3. S. G. Mamaev and V. M. Mostepanenko, [Isotropic cosmological models determined by vacuum quantum effects](https://www.jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf), *Sov. Phys. JETP* **51**, 9–13 (1980).
4. P. R. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe. II](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.29.615), *Phys. Rev. D* **29**, 615–627 (1984).
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), *Phys. Rev. D* **108**, 105011 (2023), arXiv:2308.11040.
6. C. P. Herzog and K.-W. Huang, [Stress Tensors from Trace Anomalies in Conformal Field Theories](https://arxiv.org/pdf/1301.5002), arXiv:1301.5002 (2013).
7. D. M. Hofman, D. Li, D. Meltzer, D. Poland and F. Rejon-Barrera, [A Proof of the Conformal Collider Bounds](https://arxiv.org/abs/1603.03771), arXiv:1603.03771 (2016).
8. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/abs/0705.3193), arXiv:0705.3193 (2007).
9. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Commun. Math. Phys.* **359**, 937–949 (2018), DOI `10.1007/s00220-017-3019-2`, arXiv:1704.00353.
10. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Phys. Rev. D* **47**, 1339–1355 (1993), arXiv:gr-qc/9211002.
11. A. A. Starobinsky, A new type of isotropic cosmological models without singularity, *Phys. Lett. B* **91**, 99–102 (1980).
12. M. V. Fischetti, J. B. Hartle and B. L. Hu, Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries, *Phys. Rev. D* **20**, 1757–1771 (1979).
13. T. Azuma and S. Wada, Classification of spatially flat cosmological solutions in the presence of the cosmological constant and backreaction of conformally invariant quantum fields, *Prog. Theor. Phys.* **75**, 845–861 (1986).
