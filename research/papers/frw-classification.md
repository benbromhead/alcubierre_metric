# When does a residual null energy condition force null convergence in Friedmann cosmology?

**Abstract.** In a four-dimensional Friedmann metric let $Y=\dot H-k/a^2$, and write $D=G-T^Q$ for the residual in a prescribed, unreduced local curvature law. On the entire cosmic-time axis, for $\alpha>0$ and arbitrary $k,\beta$, the signs $F>0$ (coefficient of null Ricci curvature) and $N=\rho+p\ge0$ (residual null energy condition) **required only at times with $Y>0$** imply $Y\le0$ everywhere. Neither a uniform coupling floor nor geodesic completeness is assumed. Independently, **global** $N_0\ge0$ and $\beta+9\alpha\le0$ suffice for flat monotonicity of $\Omega$; constancy then forces staticity. These two scalar statements are the comparison target. We give the extra end argument for complete flat data with integrable total null contraction and distinguish the flat chart amplitude certificate $9/11$ from analytical sufficiency through $144/73$.

For $\alpha<0$ the closed and sign-reversed spatial examples cover $7\le\beta/|\alpha|\le28$ in **closed-side** notation, in two separate chart records. Their complete achronal lines have negative, absolutely convergent total averages. The closed examples admit a canonical scalar residual. For the original $10$–$28$ profiles, $C\Xi(0)>27/5$, $0.0065\le\inf F<0.04$, joint curvature amplitude $A>1.8$ and normalized first and second proper-time derivative norms of $Y$ exceed $0.24$ and $0.15$. We check the wider range separately. Extension, scale and matter arguments are analytical, not claims about a quantum state or a controlled perturbative solution.

[Exact A09b challenge](#frozen-statement) · [Proof and scope](#2-the-two-scalar-statements-and-their-proof) · [Internal evidence and replay limits](#6-evidence-and-replay-limits)

## 1. The common null projection

Use signature $(-+++)$, $R_{bd}=R^a{}_{bad}$ with derivative terms $\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}$ in $R^a{}_{bcd}$, and $8\pi G_{\rm N}=1$. Write $G$ for the Einstein tensor. With $\Box=\nabla^a\nabla_a$ define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23RR_{ab}-\tfrac12g_{ab}R_{cd}R^{cd}+\tfrac14g_{ab}R^2,\\
T^Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad S=G,\qquad D=G-T^Q .
\end{aligned}
$$

$S$ is total; $D$ is the **residual tensor**, not an identified matter system. Both must be smooth, symmetric and conserved in the chart applications. For $g=-dt^2+a^2\gamma_k$ with spatial sectional curvature $k$ in $\gamma_k$, set

$$
H=\dot a/a,\quad X=H^2+k/a^2,\quad Y=\dot H-k/a^2,\quad U=Y+2X,
\quad f=1-2\alpha U,\quad F=f-2\beta X .
$$

**Reduction (analytic).** The mixed Christoffel symbols $\Gamma^t_{ij}=Hg_{ij}$, $\Gamma^i_{tj}=H\delta^i_j$ and $\mathrm{Ric}(\gamma_k)=2k\gamma_k$ give Ricci endomorphism eigenvalues $3(X+Y),3X+Y$ (the latter triple), $R=6U$ and Schouten tensor $Xg/2-Y\,dt^2$. Thus $f=1-\alpha R/3$. In the chart test $P=\mu g+d_P\,\omega\otimes\omega$ for the Schouten tensor, $\mu=X/2$ is unique since the difference of two rank-one remainders cannot be a nonzero multiple of a rank-four metric and $F=f-4\beta\mu$. For null $l$, subtracting the two eigenvalues and their squares gives $G_{ll}=R_{ll}=-2Y(l^t)^2$ and $H^{(3)}_{ll}=-2XR_{ll}$. Since $\nabla_i\nabla_jR=-H\dot Rg_{ij}$,

$$
\boxed{D_{ll}=F R_{ll}-\nabla^2 f(l,l)=N(l^t)^2.}\tag{1}
$$

Here $\rho=D_{tt}$ and $p$ is its isotropic pressure. Substitution of $H^{(1)}_{tt}=-6H\dot R+18YU$, $H^{(3)}_{tt}=-3X^2$ gives

$$
\begin{aligned}
\rho&=3X-3\beta X^2+\alpha(3YU-6H\dot U),\\
N=\rho+p&=-2YF+2\alpha(\ddot U-H\dot U)\\
&=-2YF+2\alpha\{\ddot Y+3H\dot Y+4Y(Y+k/a^2-H^2)\} .\tag{2}
\end{aligned}
$$

Indeed $\dot X=2HY$, $\dot U=\dot Y+4HY$; these identities also give $\dot\rho+3HN=0$ without dividing by $H$. Spatial conservation follows by symmetry; $G$ is conserved by Bianchi. Thus residual NEC is $N\ge0$, total NEC is $Y\le0$. The obstacle to inferring the latter algebraically is that (1) differentiates **$f$, not $F$**.

Here $P=(\mathrm{Ric}-Rg/6)/2$. The pointwise decomposition, not merely an eigenvalue multiplicity, is the chart test; we never differentiate its witnesses. The $\alpha$ remainder in the conservation equation is $3\alpha U(\dot Y+4HY-\dot U)$. In particular (2) applies through a bounce.

**Notation.** All profile data, including the ratio $\chi$, are given on the cosmological side before sign reversal. The following key applies to the prose, not local variable names inside the frozen statement.

| Symbols | Meaning |
|---|---|
| $G=S,T^Q,D$ | Total, prescribed local term and residual; no default matter identification |
| $k,a,t,H$ | Reference sectional curvature, scale factor, cosmic proper time, logarithmic rate |
| $X,Y,U$ | $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$ |
| $R,\lambda_i,P,\mu$ | Scalar curvature, mixed Ricci eigenvalues, Schouten tensor, its metric coefficient |
| $f,F,\rho,p,N$ | Scalar derivative $1-\alpha R/3$, null coupling, residual density, pressure and sum |
| $P_0,r,E,w$ | $a^4Y$, $\dot U/a$, $U/2$, $Ha$ |
| $x,N_0,\Omega,Q$ | Positive inverse-scale variable up to normalization, flat residual sum and Part II quantities |
| $\ell,l,\mathcal I$ | Normalized affine parameter, tangent and total null integral |
| $\eta,L,v,u,T$ | Conformal time, strip length, $1/a$, $dv/d\eta$, $\tan\eta$ |
| $W,C,\Xi,B$ | Closed calibration data in (6) |
| $\chi,K,q,\sigma,\xi$ | $\beta/\lvert\alpha\rvert$, row constant, polynomial, rate, $\tanh^2(\sigma t)$ |
| $u_*,b_*$ | Paired dimensionless couplings $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $A,D_j$ | Joint curvature amplitude and relative normal-derivative norms (§5) |

## 2. The two scalar statements and their proof

**Theorem (A09b, `FRWRigid.frw_rigidity_kernels`).** All functions in each part are real-valued on $\mathbb R$. Dots mean ordinary pointwise derivatives everywhere, not additional continuity of the highest derivative. The two parts are independently quantified.

**I.** Let $\alpha>0$, $\beta,k\in\mathbb R$. Take $a,H,Y,Y_1,Y_2$ with

$$
a>0,\qquad \dot a=Ha,\qquad \dot H=Y+k/a^2,\qquad \dot Y=Y_1,\qquad \dot Y_1=Y_2.
$$

Use `Feff` for $F$ above and `Ncl` for the last line of (2) with $Y_1,Y_2$ in place of $\dot Y,\ddot Y$. Assume, at every $t$,

$$
Y(t)>0\ \Longrightarrow\ F(t)>0\ \text{and}\ N(t)\ge0 .\tag{3}
$$

Then $Y\le0$ everywhere. In particular neither sign in (3) is asserted on the resulting solution.

**Proof.** Put

$$
P_0=a^4Y,\qquad r=(Y_1+4HY)/a,\qquad E=X+Y/2,\qquad w=Ha.
$$

The product rule gives a chain of identities:

$$
\dot P_0=a^5r,\qquad 2\alpha a\dot r=N+2YF,\qquad
\dot E=ar/2,\qquad \dot w=a(E+Y/2).\tag{4}
$$

Suppose $Y(t_0)>0$. We can take $r(t_0)\ge0$: replacing the functions by $(a,-H,Y,-Y_1,Y_2)$ evaluated at $-t$ preserves the equations, $F,N$ and (3), but reverses $r$. On the positive component of $Y$ to the right of $t_0$, (3) gives $\dot r>0$, so $P_0\ge P_0(t_0)=:p_*>0$. A finite right endpoint would still have $P_0\ge p_*$ by continuity, impossible. Thus on the entire future half-line $Y>0$, and after any fixed $t_1>t_0$ we have $r\ge c:=r(t_1)>0$.

It matters that $X$ may be negative. If $E$ stayed negative after $t_1$, then $k<0$ and $p_*\le a^4Y<2(-k)a^2$. This bounds $a$ away from zero, so $\dot E\ge ca/2$ has a positive constant lower bound, a contradiction. Hence eventually $E\ge0$ and stays so. Now

$$
\dot w\ge P_0/(2a^3)>0.
$$

If $w$ never became positive, $a$ would be nonincreasing and this lower bound would be uniformly positive. Choose $t_2\ge t_1$ after which $E\ge0$ and $w>0$, including at $t_2$.

Choose $b=\min\{c/6,(P_0w/a^6)(t_2)\}>0$. Then

$$
(P_0 w-ba^6)^{\displaystyle\cdot}=a^5w(r-6b)+P_0\dot w\ge0,
$$

so $P_0w\ge ba^6$ and $w\dot w\ge ba^3/2$. Next take $d=\min\{3b/8,(w^3/a^4)(t_2)\}>0$. Since

$$
(w^3-da^4)^{\displaystyle\cdot}=w(3w\dot w-4da^3)\ge0,
$$

we have $w^3\ge da^4$. Consequently $(a^{-1/3})^{\displaystyle\cdot}\le-d^{1/3}/3$, impossible for a positive function on an infinite half-line. All derivative comparisons use the mean value theorem on compact intervals. This proves I.

**II.** Independently let $\alpha,\beta\in\mathbb R$ and $x,H,H_1,H_2,H_3$ satisfy $x>0$, $\dot x=-Hx$, $\dot H=H_1$, $\dot H_1=H_2$, $\dot H_2=H_3$. Define, in order, `Nflat`, `Om` and `Qf`:

$$
\begin{aligned}
N_0&=-2H_1+4\beta H^2H_1+\alpha(12H_1^2+6HH_2+2H_3),\\
\Omega&=x^3[-2\alpha H_2-12\alpha HH_1+2H-(4\beta/3+12\alpha)H^3],\\
Q&=x^3[1+3\alpha(H_1+9H^2/2)].
\end{aligned}
$$

Then, without sign assumptions on the coefficients,

$$
\dot\Omega=x^3[-N_0-6H^2+4(\beta+9\alpha)H^4],\qquad
\dot Q=-\tfrac32\Omega+(117\alpha/2+2\beta)(\dot x)^3.\tag{5}
$$

If $\beta+9\alpha\le0$ and $N_0\ge0$ everywhere, $\Omega$ is nonincreasing and **if** $\Omega(t)=\Omega(0)$ for all $t$, **then** $H\equiv0$.

**Proof.** Differentiation of $x^3\mathcal B$ amounts to multiplying $\dot{\mathcal B}-3H\mathcal B$ by $x^3$. For the first bracket the $\alpha H^2H_1$ terms cancel, leaving $-12\alpha H_1^2-6\alpha HH_2-2\alpha H_3$ in addition to $2H_1-4\beta H^2H_1-6H^2+(4\beta+36\alpha)H^4$. The second gives $3\alpha H_2+18\alpha HH_1-3H-81\alpha H^3/2$, as in (5) since $(\dot x)^3=-H^3x^3$. Under the two signs, $\dot\Omega\le-6x^3H^2\le0$, proving both conclusions. For $k=0$, $x=1/a$, (2) gives $N_0=N$. No equality of endpoint limits, constancy of $\Omega$, or complete-geodesic rigidity is deduced by this clause.

**Why (3) cannot replace the global premise of II (analytic).** The conditional hypothesis (3) of Part I does **not** suffice for Part II's monotonicity: take $k=0$, $\alpha=1$, $\beta=-9$, $a=e^{-t^4/4}$, $x=1/a$, $H=-t^3$. Then $Y=-3t^2\le0$ and $F=1+6t^2+14t^6>0$ everywhere, so (3) holds vacuously; yet $N_0(0)=-12$ gives $\dot\Omega(0)=12>0$, while $N_0(1)=246$ gives $\dot\Omega(1)=-252e^{3/4}<0$, refuting monotonicity in either direction. The global premise is **sufficient, not necessary**: (5) gives the exact test $N_0\ge-6H^2+4(\beta+9\alpha)H^4$. With $\alpha=\beta=0$, $H=2+\sin t$ and $x=\exp(-2t+\cos t)$ one has $N_0(0)=-2$ yet $\dot\Omega<0$. Nor do the signs imply constancy: $H=h>0$, $x=e^{-ht}$, $\alpha=\beta=0$ give $N_0=0$ but $\Omega=2hx^3$. Finally, the whole axis in I cannot simply be dropped: on $|t|<1/2$ with $k=\beta=0$, $\alpha=1/4$, $a=e^{t^2/2}$, $H=t$, one has $Y=1>0$, $F=1/2-t^2>0$, and $N=1>0$.

## 3. What the signs classify

The geometry in this section is analytic, not part of A09b. A nonzero null tangent with affine parameter $s_a$ satisfies $(a\,dt/ds_a)_{,s_a}=0$ by the time geodesic equation. Normalize $d\ell=a\,dt=a^2d\eta$ with $d\eta=dt/a$. A two-sided complete null geodesic visits all cosmic times and requires both integrals of $a\,dt$ to diverge. A **null line** here is such a geodesic with achronal image: no two of its points admit an absolutely continuous, future timelike almost-everywhere connection. The chart ANEC test requires $G_{ll}\in L^1(d\ell)$ for $l=d/d\ell$ and asks whether $\mathcal I=\int G_{ll}\,d\ell\ge0$. Part I gives pointwise nonnegativity before these qualifications. For $\alpha=0$ the same implication follows directly from $N=-2YF$.

**Consequences of $Y\le0$ on the whole cosmic axis.**

* **Open, $k<0$.** No such positive scale factor exists. Since $\dot H\le k/a^2<0$, reverse time if necessary to have $H(t_0)>0$. To the past $H\ge H(t_0)$, hence $a\to0$ exponentially or faster. There $\dot X=2HY\le0$, so $\dot a^2\ge -k+X(t_0)a^2\ge-k/2$ far enough back. Positive speed bounded away from zero contradicts positivity on the infinite past.
* **Flat.** $H$ is nonincreasing. Any positive value makes $\int a\,dt$ finite to the past by the same exponential estimate; any negative value does so to the future. Thus one complete null geodesic forces $H=0$. Whole cosmic time alone does not: $a=e^{ht}$, $h>0$, has $Y=0$ but finite past affine length. This expanding patch embeds in global de Sitter: on $-Z_0^2+\sum_{i=1}^4 Z_i^2=h^{-2}$ use $Z_0+Z_4=e^{ht}/h$, $Z_i=e^{ht}y_i$ for $1\le i\le3$ and solve for $Z_0-Z_4$. Incompleteness here is not a curvature singularity.
* **Closed, normalized to $k=1$.** On the full round sphere a null line forces conformal duration $L\le\pi$: the spatial projection has unit speed in $\eta$, and an arc longer than $\pi$ admits a timelike shortcut by the spherical distance bound. Center the interval at zero and set $v=1/a$. Then $v'=-H$, $Y=-v(v''+v)$ with primes in $\eta$. As a function of $z=\tan\eta$, $v/\cos\eta$ has derivative $v'\cos\eta+v\sin\eta$, nondecreasing since its $\eta$ derivative is $(v''+v)\cos\eta\ge0$. For $L<\pi$, $\int d\eta/v=\infty$ at each end supplies sequences with $v\to0$ there; convexity between them contradicts positivity. For $L=\pi$ a positive slope anywhere would force at least linear growth to the right, bounding $v$ away from zero there; a negative slope does the same to the left. Both contradict infinite cosmic time. Thus $v=h\cos\eta$, $h>0$, the closed de Sitter profile. This uses the full sphere for the shortcut, not an arbitrary subchart.

### 3.1. Flat chart and the missing endpoint step

Assume here smooth $a>0$ on $\mathbb R$, the law (1)–(2), global residual NEC and one two-sided complete null geodesic. For full Euclidean slices [A08a](flat-frw-rigidity.md) gives **constant $a$** if either $\beta\ge0$ and $F>0$ everywhere, or $A\le9/11$ for any signs. No achronality or integral hypothesis enters these staticity clauses. Their overlap is substantial. If $A\le c$ and $\beta\ne0$, the spatial eigenvalue gives $\dot H\le c/|\beta|-3H^2$, hence $3|\beta|H^2\le c$: exceeding equilibrium makes $-H$ blow up by quadratic comparison forward, or after time reversal. Thus $F\ge1-c$ (also at $\beta=0$). This does not follow from a pointwise algebraic estimate alone.

**Flat half-plane, analytical extension of II.** Instead assume $\beta+9\alpha\le0$ and $\int |\dot H|\,dt/a<\infty$, precisely absolute integrability of the total contraction up to a factor two. Then $H=0$, without a sign on $F$. Here is an end argument so that the extra conclusion is not attributed to the comparator. Set $x=1/a$, $g_0=Hx=-\dot x$. Then $dg_0/d\ell=x^2\dot H-g_0^2$, with integrable forcing. Thus $g_0\to0$ at each end: toward the future subtract the primitive of the forcing to get a decreasing function. A limit $-\infty$ would give finite-time blow-up by comparison with minus one quarter of its square once the bounded primitive is negligible. A finite limit implies $\int g_0^2\,d\ell<\infty$ on that tail and hence zero limiting value. Reverse time for the other end.

If $\Omega$ is nonzero somewhere, reflection (which reverses $\Omega$) and translation put $\Omega(0)<0$ with $|\dot x|$ sufficiently small thereafter. By (5), for some $\delta>0$ and $t\ge0$,
$$
Q(t)\ge Q(0)+\delta t+9\int_0^t(t-y)x(y)\dot x(y)^2\,dy,
\qquad Q=x^3-3\alpha x^2\ddot x+\tfrac{33}2\alpha x\dot x^2.
$$
Indeed the cubic error can be made smaller than half the initial positive contribution from $-3\Omega/2$. Put $d_L=t+L_0$, $L_0\ge1$, $z_0=x^{3/2}$ and $I_L=\int_0^\infty d_L^{-5}x^3\,dt$. Since $\dot x$ is bounded, $x=O(1+t)$. Integrate with weight $d_L^{-5}$. The double integral including its coefficient becomes $\frac13\int d_L^{-3}\dot z_0^2\ge\frac43 I_L-\frac23L_0^{-4}z_0(0)^2$ by expanding $\int d_L^{-3}(\dot z_0-2z_0/d_L)^2$. In the expression for $Q$, integrate $x^2\ddot x$ by parts; the absolute error from $I_L$ is bounded by a constant times $L_0^{-5}+\int d_L^{-5}(x+x^2/d_L)\,dt$, at most $I_L/6+O(L_0^{-4})$ since $x/d_L$ is bounded. All upper boundary terms vanish. This contradicts the additional $\delta/(12L_0^3)$ from the linear term for large $L_0$. Thus $\Omega=0$ and II applies. This rules out an integrable flat counterexample in particular for $\alpha,\beta<0$; without integrability this endpoint argument does not apply.

### 3.2. How far the amplitude argument goes

The following are analytical bounds from the [flat chart analysis](../../DISCOVERIES.md#flat-chart-amplitude-bounds), [joint estimate](../../DISCOVERIES.md#joint-flat-chart-bound) and [method limit](../../DISCOVERIES.md#limit-of-the-flat-chart-test), not changes to the $9/11$ statement. Keep the first sentence of §3.1, without assuming integrability.

* For $\alpha\le0$, bounded $H$ and $\beta H^2\le3/2$ suffice. Put $P_H(y)=-2y+4\beta y^3/3$ and $\Psi=P_H(H)+2\alpha\ddot H+6\alpha H\dot H$. Then $\dot\Psi=N-6\alpha\dot H^2\ge0$. Averages against translates of a smooth nonnegative unit bump supported in $(0,1)$ are bounded by integrating derivatives off $H,H^2$. Preceding and following averages bound $\Psi$ itself. For $\alpha<0$, $\dot H\in L^2$, so on unit translates escaping to an end where the initial values converge to $h_c$, the profiles converge uniformly to $h_c$ by Cauchy–Schwarz. The limiting average is $P_H(h_c)$; at $\alpha=0$ this is immediate without averaging. Since $h_cP_H(h_c)\le0$, a positive future limit forces all future cluster values strictly negative and thus a finite affine tail; similarly a negative past limit is impossible. Both limits are zero. Thus $H$ is constant (at $\alpha=0$ use discreteness of the polynomial zeros), hence zero. Any finite $A$ works for $\beta\le0$, and $A\le9/2$ works for $\beta>0$: use the spatial bound above or $12|\alpha|H^2\le A$ by the same scalar comparison if $\alpha\ne0$. At the origin use $N=-2\dot H$.
* For $\alpha>0,\beta\le0$, $A<3$ gives $F\ge f>0$, so I applies.
* For $\alpha,\beta>0$, take $c=144/73$ and $A\le c$. Write $b_0=1-c/3$, $T_0=c/(3b_0)=48/25$, $M_0=4T_0/3$, $K_0=\min(1,\beta/(4\alpha))$, $r_0=\min(1,5/(8K_0))$. Set $h_0=4\beta H^2/(3M_0 f)$, $v_0=4\beta\dot H/(3M_0 f)$, $y_0=b_0/f$. The bounds above give $0\le h_0\le K_0$ and the normal eigenvalue gives $v_0+h_0\le y_0\le1$.

For this last case take $V_0=(\dot f+2Hf-4r_0\beta H^3/3)/(af^2)$. Differentiation gives $-f\,dV_0/d\ell=N/(a^2 f)$ plus a quadratic form in $(\partial_\ell\log f,H/a)$ with entries $2,1-r_0M_0h_0,2-r_0M_0h_0-3M_0(1-r_0)v_0$ (middle entry off diagonal). Its determinant is $3-r_0^2M_0^2h_0^2-6M_0(1-r_0)v_0$, at least $11/25$ if $v_0\le0$ or $K_0\le5/8$. Otherwise $(1+T_0)y_0=1+(2\alpha T_0/\beta)(v_0+2h_0)$ gives
$$
v_0\le\min\left(2K_0-2h_0,\frac{1+(T_0/K_0-1-T_0)h_0}{1+T_0-T_0/(2K_0)}\right).
$$
For $K_0=1$ the first bound follows instead from $v_0+h_0\le1$. Concavity on each segment reduces the determinant test to $h_0=0,K_0,2K_0-1$. At zero the subtraction is at most $144/49$, at $K_0$ at most $64/25$, and at the junction the determinant times $25K_0^2$ is $27/64-3j/4+(587+768j)j^2>0$ for $j=K_0-7/8\ge-1/4$. Bounded entries and $0<b_0\le f\le1+c/3$ give uniform coercivity. Hence $dV_0/d\ell\le-\delta_0 V_0^2$ for some $\delta_0>0$. On a whole affine line the reciprocal comparison forces $V_0=0$, then $H=0$.

Thus $144/73$ supersedes the earlier analytical $9/7$ and strict $c<1.88582$ tests. At $189/95$ only a **method** fails: for $\beta=7\alpha/2>0$, replace $r_0$ and the exponent $2$ of $f$ in the multiplier by constants $r_m\in[0,1],s_m>0$. In the form for $-f^{s_m-1}dV_0/d\ell$, test $(H^2,\dot H)=(0,c/(3\beta)),(c/(4\beta),c/(12\beta))$ with $c=189/95$. Writing $j_m=s_m(1-r_m)$, the determinants are $d_0=3-(s_m-2)^2-252j_m/59$ and $d_1=s_m/32-[(s_m+63j_m-64)/64]^2$. Then $4096d_1+472d_0+(s_m+63j_m-48)^2=8[-7+20(s_m-2)-59(s_m-2)^2]<0$. Strict failure persists on scaling the jets slightly inward and perturbing the zero speed; $\ddot H,\dddot H$ can then set the form direction and $N=0$. This is no continuation theorem for those jets.

**Strictness.** Take $a=\sqrt{\cosh(2ht)}$, $h>0$, $4\alpha h^2=1$, $\beta=0$. Here $H=h\tanh(2ht)$, $Y=2h^2\operatorname{sech}^2(2ht)>0$, $R=12h^2$, $F=f=0$, $D=-3h^2 g$. Straight conformal null lines are achronal and complete since $a\ge1$, and $-2\int Y\,dt/a$ is finite and negative. Thus replacing $F>0$ by $F\ge0$ fails.

For an upper bound on the infimum over nonstatic solutions, [A08a](flat-frw-rigidity.md) gives $a=\cosh^{2/3} t$, $\alpha=1/2,\beta=9/8$. Substitution gives $Y=2\operatorname{sech}^2t/3$, $F=(3-11\tanh^2t)/9$, $D=-2g/3$, $A=8/3$. The same line argument works. The infimum therefore lies in $[144/73,8/3]$, with attainment undecided.

### 3.3. Comparison map

Unless explicitly conditional, all FRW tests below use smooth positive profiles on the whole cosmic axis and global residual NEC. A line includes achronality; a complete ray here means a nonzero null geodesic complete in both affine directions. Chart counterexamples have integrable total contraction.

| Model | Additional conditions | Result |
|---|---|---|
| Flat | Complete ray; $\beta\ge0,F>0$ everywhere **or** $A\le9/11$ | Static (chart records); §3.2 analytically extends the amplitude test through $144/73$. |
| Flat | Complete ray, $\beta+9\alpha\le0$, integrable total contraction | Static by §3.1; no $F$ test. |
| Any spatial curvature | $\alpha>0$, only (3) needed; $\alpha=0$ algebraically | $Y\le0$; open impossible, flat static with a complete ray, round closed de Sitter with a line. |
| Unit closed, $\alpha\le0$ | Line; strict calibration and both limits of §4 | Cosine; regular ends suffice for the limits, not generally the sign. |
| Closed, $\alpha<0$ | $7\le\chi\le28$; residual WEC, $f>F>0$ | Negative on a line; extendible hemisphere and, analytically, globally hyperbolic complete sphere. No half-unit floor in these rows. |
| Spatial wall, reversed coefficients | Same profile, residual NEC, $f>F>0$ | Negative on a line; natural complete extension not globally hyperbolic. Not a temporal FRW example. |
| *[A01](anomaly-classification.md) (sibling)* | Unrestricted conformally flat chart model, residual NEC, no extra coupling/amplitude cap | Universal achronal ANEC holds **iff** $\alpha=\beta=0$; some witnesses are extendible or non-FRW. |
| *[A02](small-curvature.md) (sibling)* | Extendible non-FRW Cauchy chart, $\alpha<0$, $\beta>3\lvert\alpha\rvert/4$, arbitrary $c>0$ | Negative ANEC with $\lvert\alpha R\rvert,\lvert\beta\lambda\rvert\le c$ (amplitude only; fails slow variation). |
| *[A04](open-vacuum-bounce.md) (sibling)* | Open FRW ($k=-1$), every $\alpha,\beta<0$, pure residual $-\Lambda g$ ($\Lambda=-3\beta/\alpha^2>0$) | Global bounce with Cauchy time and negative ANEC (outside free conformal-field $\beta>0$ sign). |

The last three rows locate distinct sibling results, not inputs to the proofs here. In particular the small-amplitude cut drops homogeneity; it does not evade §3.2 in a flat FRW chart. The growth and decay conditions on non-FRW conformal factors in the [separate analysis](non-frw-anec-counterexamples.md) are not automatic from amplitude control.

**Limits of this map.** In the negative-$\alpha$, negative-$\beta$ corner distinguish flat staticity with the end condition above (or bounded $H$) from the unbounded, nonintegrable case. Likewise for closed lines (6) settles that corner with its limits, not arbitrary irregular ends. For $\alpha<0,\beta>0$, regular closed WEC excludes violations through $\chi=2.49$ (§4); absent extra restrictions the gaps up to $7$ and beyond $28$ are not classified here. The [register](../../DISCOVERIES.md) reports separate computer-assisted vacuum enclosures at $17/5,69/20,7/2,18/5,15/4,19/5,4$ (A03b–c), not a proved interval or independently reproduced here. Positivity versus $F\ge1/2$, and the joint small-and-slow question outside the rigidity hypotheses, remain distinct. No claim about stationary propulsion metrics is involved.

## 4. Where the closed examples cross the rigidity bound

The same $r$ as in (4) occurs in [A07d](closed-frw-rigidity.md). On $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$, allow endpoints at the poles. With four successive derivatives of $v$ on the interior, put

$$
\begin{aligned}
u&=v',\quad T=\tan\eta,\quad W=u+vT,\quad C=2\beta+4\alpha,\\
\Xi&=(u-vT)^2+2v^2T^2+6v^2,\qquad r=v^2Y'-4vuY,\\
B&=2\alpha r+2vW-2C[vu^3/3+v^3u+(T^3/3+T)v^4].
\end{aligned}
$$

Here $X=u^2+v^2$, $Y=-v(v''+v)$ and $N=-2YF+2\alpha r'$. Differentiating $vW$ gives $W^2-Y$ and differentiating the bracket gives $W^2\Xi/3-XY$. Hence

$$
B'=N+\tfrac23(3-C\Xi)W^2-4\alpha Y^2.\tag{6}
$$

For $\alpha\le0$, global $N\ge0$, $C\Xi<3$ (automatic for $\beta\le-2\alpha$), and **both one-sided limits of $B$ zero**, monotonicity forces $B=0$, then $W=0$ and $v=h\cos\eta$. No positivity of $v$ is required in that scalar statement. A shorter positive cosine still works unless $v\to0$ is required at an interior end. For $v>0$ on the entire cosmic axis the cosine needs the full strip.

**Regular ends and a second test.** Suppose $v>0$ tends to zero at both ends with $H,Y,\dot Y$ bounded. Then $v$ vanishes at least linearly in endpoint distance in the sense $v=O(\mathrm{distance})$, so $vT$ is bounded even at a pole and $B,r\to0$. With $S_X=\sup X$, integrating $|(\arcsin(v/\sqrt{S_X+\epsilon}))'|\le1$ from the nearer pole side and taking $\epsilon\downarrow0$ gives $v^2(1+T^2)\le S_X$. Hence $|u|,|vT|\le\sqrt{S_X-v^2}$ and $\Xi\le6S_X$.

[A07j](../proofs/anec-m2-gh-7/Challenge.lean) allows any real $s_H$. Set $a_H=-\alpha\ge0$, $B_H=B+4a_Hs_H v^2W^2T$. Directly using $W'=TW-Y/v$ on positive profiles gives
$$
\begin{aligned}
B_H'&=N+2W^2 Q_H+4a_H(Y-s_HvWT)^2,\\
Q_H&=1-(2C-2a_Hs_H)v^2-(2C-2a_Hs_H(1-s_H))v^2T^2\\
&\quad +(4C/3+4a_Hs_H)vWT-CW^2/3.
\end{aligned}
$$
Thus $Q_H>0$ with both $B_H$ limits zero and global $N\ge0$ also suffices. Regular ends give these limits, not the sign. Here is one analytical use, not a chart receipt. For $\beta>a_H>0$ and residual WEC, $S_X\le1/(\beta-a_H)$. At finite maxima with $H=0$, use $YU=(Y+X)^2-X^2$ in (2). At other maxima $Y=0$, $H\dot Y\le0$. For a supremum at infinity, maximize $X-\epsilon\sqrt{1+t^2}$ and let $\epsilon\downarrow0$: $X\to S_X$, $\dot X\to0$, $\ddot X\le\epsilon$, and $v\to0$ implies $H^2\to S_X>0$. Thus $Y\to0$ and $\limsup H\dot U\le0$, giving the same bound.

In particular regular WEC excludes a noncosine through $\chi=2.49$. For $\chi\le2$ use (6). Otherwise take $s_H=9/20$, $c_H=C/a_H=2\chi-4$, $d_H=6s_H-2s_H^2-c_H>0$. Completing the square in $vT$ gives $Q_H\ge1-a_H X\max(2c_H-2s_H,c_H/3+(c_H/3+2s_H)^2/d_H)$. Both entries are convex on $[0,0.98]$, strictly below $1+c_H/2=\chi-1$ at both ends (the second reaches $34817/23670<1.49$ at the right). This proves strict positivity. If additionally $S_X\le1/\beta$, the second A07j bound at $s_H=1/2$ gives positivity for $41/16\le\chi<17/6$ since $C\ge9a_H/8$ and $(2C-a_H/2)S_X<1$; between $2.49$ and $41/16$ use the preceding square bound with $s_H=1/2$ and compare to $\chi$ at $c_H=0.98,9/8$. This uses the explicit $S_X$ bound; a maximum at $H=0$ does not automatically supply it.

### 4.1. Two sets of witnesses

Take the following original [A03 rows](positive-coupling.md#41-parameters-and-lifetime) and, separately, the two degree-seven [A03f rows](../proofs/anec-effective-coupling-wide2/src/Lemmas/). For each row let $q(\xi)=1000+\sum q_i\xi^i$. Intersect the segment joining $(u_i,\chi_i u_i)$ at the two listed endpoints with $b_*=\chi u_*$; this uniquely determines the pair since $u_i>0$. Set $\sigma=\sqrt{u_*/|\alpha|}$ and $a=K\cosh(\sigma t)/(\sigma q(\xi))$. For $z=\arcsin(\tanh(\sigma t))$, $d\eta=q(\sin^2z)dz/K$, giving $L/\pi=\sum_{i\ge0} q_i\binom{2i}i/(4^iK)$ with $q_0=1000$. Center $\eta$ at the bounce.

| Range of $\chi$ | $K$ | $(q_1,\ldots)$ | $10^5(u_{\rm left},u_{\rm right})$ | $L/\pi$ |
|---|---:|---|---|---|
| $[10,14]$ | 680 | $(-820,485,-446,289,-129)$ | $(2631,1813)$ | $174023/174080$ |
| $[14,20]$ | 760 | $(-558,223,-195,109,-57)$ | $(2229,1517)$ | $194423/194560$ |
| $[20,28]$ | 821 | $(-388,101,-88,38,-24)$ | $(1759,1238)$ | $52535/52544$ |
| $[7,17/2]$ | 616 | $(-1080,868,-980,1035,-1008,669,-235)$ | $(3282,2609)$ | $1261335/1261568$ |
| $[17/2,10]$ | 615 | $(-1069,817,-890,898,-850,550,-194)$ | $(2674,2212)$ | $628277/629760$ |

Section 5 proves $100\le q\le1001$, $f>F>0$ and residual DEC by separate rational checks. These profiles have regular ends, $L<\pi$ and $a\ge K/(1001\sigma)$. The designated great circle $(\cos\eta,\sin\eta,0,0)$ stays inside the first-coordinate-positive hemisphere. Its affine parameter covers $\mathbb R$; bounded $Y$ and finite $L$ give absolute integrability. With the normalization of §3,

$$
\mathcal I=-2\int Y\,d\eta=2\int(v^2-u^2)\,d\eta=-2\int W^2\,d\eta<0.
$$

The boundary terms $vu,v^2T$ vanish; equality would give a positive cosine vanishing at interior ends. Also $\int N\,d\eta=-2\int FY\,d\eta\ge0$ so $Y$ changes sign. Integrating (6) now identifies exactly why $F>0$ does not replace the calibration bound:

$$
\sup C\Xi\ \ge\ \frac{\int C\Xi W^2}{\int W^2}
=3+\frac{\tfrac32\int N+6|\alpha|\int Y^2}{\int W^2}
\ \ge\ 3+\frac{3|\alpha|\,|\mathcal I|}{L}>3 .\tag{7}
$$

All integrals in (7) use $d\eta$; the last step is Cauchy–Schwarz with $\int Y=\int W^2$. At the even center $u=T=0$,
$$
 C\Xi(0)=12(b_*-2u_*)(1000/K)^2.
$$
The minima of $b_*-2u_*$ on the original three segments are $0.21048,0.26748,0.31662$, respectively, giving **$C\Xi(0)>27/5$**. For the two new segments the minima are $0.16410,0.17381$, giving **$C\Xi(0)>5$**, not the same uniform $27/5$ bound. Neither test gives a sharp threshold in $\chi$.

### 4.2. The two natural extensions

**Domains.** For any two points of the designated geodesic, their conformal separation is $<L<\pi$ and equals their full round distance. A timelike competitor would have strictly smaller spatial length, impossible even outside the hemisphere. Other geodesics in the chart can reach the omitted equator in finite affine time. On the natural $\mathbb R\times S^3$ extension the same local tensor signs hold everywhere by isotropy. Slices are Cauchy by the unit conformal speed bound and compactness. Along any geodesic with affine parameter $s_a$ the spatial momentum norm $J=a^2|d\mathbf p/ds_a|_\gamma$ is constant by the spatial equation and $(dt/ds_a)^2=J^2/a^2-g(\dot\Gamma,\dot\Gamma)$. The lower bound for $a$ bounds both speeds, so at a finite affine end position and tangent stay in a compact set and the geodesic equation continues. This proves completeness of that extension, not of the chart. In particular it excludes a proper smooth connected isometric extension of the full sphere spacetime: a short geodesic in a convex normal neighborhood from inside to a boundary point would contradict completeness. These are analytic statements, not formal full-sphere, low-regularity extension or general inextendibility results.

For clarity, choose an initial point arbitrarily near the equator and direct a great circle normally outward at an interior time: the cut occurs in an arbitrarily short conformal interval, with bounded $a$ there. Diamonds near the cut are noncompact (take two events on one nearby comoving worldline separated by more than twice its distance to the cut). The hemisphere has a single Minkowski pullback: with polar angle $\zeta<\pi/2$, use coordinates $(\sin\eta,\sin\zeta\,\mathbf n)/(\cos\eta+\cos\zeta)$ and conformal factor $a(\cos\eta+\cos\zeta)$. The same premise is not asserted globally on the extension. For the two full flat cosh powers in §3 the conserved-speed argument also applies: bounded Euclidean speed bounds position on finite intervals. These full models are geodesically complete, smoothly inextendible and globally hyperbolic by the conformal slab description and completeness of Euclidean space.

**Spatial mirror.** Use $ds^2+b(s)^2y^{-2}(-d\tau^2+dy^2+dz_m^2)$, $y>0$, $b(s)=a(s)$, reversing both coefficients. To reproduce the signs for either normal write $g=\epsilon\,dn^2+a(n)^2\gamma_{-\epsilon k}$ with $\epsilon=-1,+1$ and coefficients $(-\epsilon\alpha,-\epsilon\beta)$. Dots here differentiate the common profile in $n=t$ or $s$. From $\Gamma^n_{ij}=-\epsilon H g_{ij}$, $\Gamma^i_{nj}=H\delta^i_j$ the mixed Ricci entries are $-3\epsilon(X+Y),-\epsilon(3X+Y)$, $R=-6\epsilon U$, $\mu=-\epsilon X/2$. The mixed Hessian entries of $R$ are $-6\ddot U,-6H\dot U$. For each Ricci/Hessian pair $(\lambda,m)$ form
$$
\lambda-R/2-\epsilon\left[\tfrac\alpha6(2m-2\Box R+R^2/2-2R\lambda)+\beta(\lambda^2-2R\lambda/3-\operatorname{tr}(\mathrm{Ric}^2)/2+R^2/4)\right],
$$
using multiplicities $(1,3)$ in both traces. This gives $\epsilon\rho,-\epsilon p$, respectively; conservation reduces to the same equation. The actual $f,F$ are unchanged. In particular $G_{ll}=-2Y(l^s)^2$ and $D_{ll}=N(l^s)^2$ in the wall.

With $d\eta=ds/b$ centered at zero, the wall is conformal by factor $b/y$ to the Minkowski sector with spatial coordinates $(y\cos\eta,y\sin\eta,z_m)$. The line $\tau=\tan\eta,y=\sec\eta,z_m=0$ is straight and achronal; $d\ell=(b/y)^2d\tau=b\,ds$ gives completeness and the same integral. Separately $s=0$ is totally geodesic since $\dot b(0)=0$. There $\tau=y,z_m=0$ reaches the Poincaré horizon at infinity in finite affine length proportional to $\int_1^\infty y^{-2}dy$. A diamond based at $y=1$ with time separation greater than two can instead approach the missing timelike boundary $y=0$.

Extend the fiber to the universal cover of unit $\mathrm{AdS}_3$. In the quadric of signature $--++$ use coordinates $((1+y^2+z_m^2-\tau^2)/(2y),\tau/y,z_m/y,(1-y^2-z_m^2+\tau^2)/(2y))$. The designated projection is $(\cos\eta,\sin\eta,0,0)$. In global coordinates $(\sec\zeta\cos T_g,\sec\zeta\sin T_g,\tan\zeta\cos\varphi,\tan\zeta\sin\varphi)$, $T_g$ unwrapped, the extended metric is conformal to
$$
-dT_g^2+d\zeta^2+\sin^2\zeta\,d\varphi^2+\cos^2\zeta\,d\eta^2.
$$
The spatial metric pulls back from the unit sphere by $(\sin\zeta\cos\varphi,\sin\zeta\sin\varphi,\cos\zeta\cos\eta,\cos\zeta\sin\eta)$. At $\zeta=0,T_g=\eta$, every segment still realizes round distance, excluding timelike shortcuts. Fiber symmetry transfers the signs. The extension remains non-globally-hyperbolic: at fixed $s$, a diamond between central events separated by more than $\pi$ approaches $\zeta=\pi/2$.

For affine parameter $\lambda_g$, $b^2 d\mathbf p/d\lambda_g$ is fiber-parallel with constant **signed** squared norm $J_m$. Hence $(ds/d\lambda_g)^2=g(\Gamma',\Gamma')-J_m/b^2$ (here prime is affine). Both normal speed and the fiber reparametrization rate $b^{-2}$ are bounded. The fiber geodesic in that parameter extends for all values because the quadric equation is $Z''=J_m Z$ in ambient coordinates and lifts to the cover. At a finite affine end the base and fiber parameters thus converge, velocities remain in a compact set and the geodesic continues. As on the sphere this proves smooth same-dimensional inextendibility of the **extension** only.

## 5. Energy conditions and physical limits

### 5.1. A joint diagnostic and reproducible bounds

In the comoving frame, or using proper normal distance in the mirror, define
$$
A=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|),\qquad
D_j=|\alpha|^{j/2}\|\partial_t^jY\|_\infty/\|Y\|_\infty,\quad j=1,2.
$$
Use the profile $Y$ on either side. We assign zero variation to $Y\equiv0$ by convention; otherwise these ratios are for finite nonzero denominator, not division at a pointwise zero. At $\alpha=0$ the derivative scale degenerates, not evidence of slow variation. For $\beta\ne0$ the analogous ratios on its length scale multiply $D_j$ by $|\beta/\alpha|^{j/2}$ when $\alpha\ne0$. Illustrate simultaneous smallness by $A\le9/11$, $D_1,D_2\le1/10$; this is not a validity theorem. The following are **bounds**, not fitted extrema. The $X$ column uses the closed profile. Absolute products and $F$ agree with the mirror.

| Range | $\inf F$ | $\sup 2\lvert\beta\rvert X$ | $\sup\lvert\alpha R\rvert$ | $A$ | $D_1,D_2$ |
|---|---|---|---|---|---|
| Original $10$–$28$ | $[0.0065,0.04)$ | $(1.06,1.20]$ | $\le0.77$ | $(1.8,2.1]$ | $>0.24,>0.15$ |
| Widening $7$–$10$ | $[0.01,0.09)$ | $(1.22,1.30]$ | $\le1.20$ | $(2,2.3]$ | $>0.30,>0.37$ |

**Finite rational certificate.** These checks reconstruct the witnesses, not the search for them or a claim of optimality. Hats divide $X,Y,U,\rho,N$ by $\sigma^2$; set $e=1-\xi$, $h_q=q-2e q_\xi$, and differentiate in $\tau_q=\sigma t$. Then $H/\sigma=\tanh(\tau_q)h_q/q$ and
$$
\widehat X=\xi h_q^2/q^2+e q^2/K^2,\qquad
\widehat Y=e[h_q/q+2\xi(h_q/q)_\xi]-e q^2/K^2.
$$
Use $\widehat U=\widehat Y+2\widehat X$. For any rational function $P_q(\xi)$, use $\partial_{\tau_q}P_q=\tanh(\tau_q)J_q$, $J_q=2e(P_q)_\xi$, and $\partial_{\tau_q}^2P_q=eJ_q+2\xi e(J_q)_\xi$. Substitute into (2) with $\alpha,\beta,H,U$ replaced by $-u_*,b_*,H/\sigma,\widehat U$ and the corresponding scaled $X,Y$ and derivatives. In particular $F=1+2u_*\widehat U-2b_*\widehat X$.

Here is the full comparison list. Put $m_Y=\widehat Y(0)$, $L_n=3(\widehat X+\widehat Y)$, $L_t=3\widehat X+\widehat Y$. Let $F_-,X_+,R_+,A_+$ denote the lower and three upper endpoints from the appropriate row of the bounds table. At **each paired endpoint** the following polynomials have nonnegative Bernstein coefficients on every eighth $[i/8,(i+1)/8]$, $0\le i<8$:

* $q-100,1001-q$;
* $q^2$ times each of $m_Y\pm\widehat Y$, $F-F_-$, $X_+-2b_*\widehat X$, $\widehat U$, $R_+-6u_*\widehat U$, $L_n,L_t,A_+-b_*L_n,A_+-b_*L_t$;
* $q^4$ times each of $\widehat N/e-10^{-6}$, $\widehat\rho-19/10$, $2\widehat\rho-\widehat N-3$. Cancel $e$ exactly first: the numerator of $\widehat N$ vanishes at $1$.

For replication, expand each polynomial after substitution $\xi=(i+y)/8$ as $\sum_{j=0}^d c_j y^j$; for $k_B=0,\ldots,d$ test $\sum_{j=0}^{k_B}c_j\binom{k_B}j/\binom dj\ge0$ with rational arithmetic. The Bernstein basis is nonnegative and sums to one. For strict opposite endpoints evaluate $F,2b_*\widehat X$ at $\xi=27/100$ and $b_*L_n$ at zero. For the two strict derivative thresholds $d_1^*,d_2^*$ in the table, test $u_*\xi J_q^2>(d_1^*m_Y)^2$ at $4/25$ and $u_*|J_q(0)|>d_2^*m_Y$ with $P_q=\widehat Y$. Here $m_Y>0$ by substitution, and the two-sided test above gives $\|Y\|_\infty=\sigma^2m_Y$. All comparisons are affine in the paired couplings, including the squared test; independent rectangular bounds would not suffice. As a check on rounding, the last original endpoint gives $D_2\ge u_*|J_q(0)|/m_Y\simeq0.15054$, not a measured maximum. Thus neither set meets a half-unit floor or the joint test. No result about other examples follows.

For static flat space $A=D_1=D_2=0,F=1$. Closed cosine and flat exponential have $A=h^2\max(12|\alpha|,3|\beta|)$, $F=1-(4\alpha+2\beta)h^2$, zero variation and vanishing total null contraction. The flat $F=0$ and $8/3$ witnesses respectively have $A=3,8/3$ and $\inf F=0,-8/9$. Differentiating their squared hyperbolic secants gives $(D_1,D_2)=(4/(3\sqrt3),2)$ and $(4/(3\sqrt6),1)$. Thus neither is a small, slow counterexample.

### 5.2. Tensor tests and realization

For type I with density $e_T$ and pressures $p_i$, NEC requires $e_T+p_i\ge0$, WEC adds $e_T\ge0$, DEC requires $e_T\ge|p_i|$, SEC adds $e_T+\sum_i p_i\ge0$ to NEC. Entries are global in **NEC/WEC/DEC/SEC** order: 1 holds, 0 fails somewhere, ? unestablished. Write $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$ for a positive multiple of $-dg$.

| Geometry | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat | 1111 | 1111 | 1111 |
| Cosine or exponential, $h>0$ | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Both flat cosh powers | 0000 | 1110 | 0000 |
| All five closed rows | 0000 | 1110 | 0000 |
| Their spatial mirrors | 0000 | 1001 | 0000 |
| §2, $H=t$ on its short interval | 0000 | 1101 | 0000 |
| §2, $H=-t^3$ | 1100 | 0000 | 0000 |
| §2, $H=2+\sin t$ | 0000 | 0000 | 1111 |
| General solution of I alone | 1??? | ???? | ???? |

On de Sitter $D=-3h^2(1-\beta h^2)g$, $T^Q=-3\beta h^4g$. Negative total integral implies pointwise NEC failure somewhere for $G$ and also for $T^Q=G-D$ when $D$ satisfies NEC. In the closed rows $N\to0$, $\rho\to3\sigma^2(1-b_*)>0$, so SEC fails despite $\rho-p=2\rho-N\ge3\sigma^2$. Mirror density is $p$, pressures $(\rho,-p,-p)$; the density becomes negative but the SEC sum is $\rho-p$. The general row reports what the sign conclusion alone supplies, not a failure test. The §2 controls are not negative-average witnesses. For $H=t$, $\rho=3/4-3t^2/2$, $N=1$, so $2\rho<N$ near the cuts. For $H=-t^3$, total density and null sum are $3t^6,6t^2$; DEC fails near zero, SEC at large times, residual NEC fails at zero and local-term NEC at one. The sinusoidal example has $T^Q=0$.

**Realization for these rows only.** In absorbed units a canonical minimal scalar has tensor $d\phi\otimes d\phi-g[(\nabla\phi)^2/2+V_\phi]$. Set $\dot\phi=\sqrt N$, $V_\phi(\phi(t))=\rho-N/2$. The strict bound $N\ge10^{-6}\sigma^2(1-\xi)$ at finite time makes this smooth and single valued. Conservation yields $\ddot\phi+3H\dot\phi+dV_\phi/d\phi=0$. Through the finite field endpoints, $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ is positive analytic in $\xi=\sin^2 z$; extend it and $V_\phi$ periodically in $z$. Its integral defines a globally invertible field coordinate. For the wall take the same normal derivative and potential $-V_\phi$, giving $D_{ss}=\rho,D_{ij}=-p g_{ij}$ and the spacelike scalar equation. Constant cosmological stresses require only constant potentials. This reconstruction selects a potential for each profile, not one prescribed theory for all, and realizes no quantum term.

### 5.3. Scheme before scale

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, the absorbed stress is $8\pi G_N$ times physical stress; $\alpha,\beta$ have dimension length squared. Tracing gives $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$, $E_4=2R^2/3-2R_{ab}R^{ab}$ here. For real conformal scalars, Majorana fermions and vectors, respectively, the trace coefficients $8\pi G_N(d,2a_E)$ of [12] give
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).
$$
Zero shift denotes that prescription. With $T_{ab}=-2\delta S_{\rm matter}/(\sqrt{-g}\,\delta g^{ab})$, adding $\kappa\int\sqrt{-g}R^2$ to the matter action adds $\kappa H^{(1)}$ before absorption, i.e. $\Delta\alpha=-48\pi G_N\kappa$; transferring terms between sides requires the corresponding gravitational adjustment. One real scalar gives equal positive entries before shifts. No nonempty such list realizes the negative Euler sign of the wall. [13] counts Dirac fields ($n_M/2$) and contrasts vector weights $-18,+12$. For $n$ copies of $(12,0,1)$ the per-copy numerators are $(-6,74)$ versus $(24,74)$; the latter needs $\Delta\alpha=-n\ell_P^2/(12\pi)$ to match the former. At $\chi=37/3$, $u_*=2044287/98150000$, $b_*\simeq0.25688$, so
$$
 H_\infty^2\ell_P^2=60\pi u_*/n\simeq3.926/n,\qquad
 R(0)\ell_P^2=360\pi u_*[2.64+(1000/680)^2]/n\simeq113.13/n.
$$
Thus one copy is super-Planckian; even reducing the central scalar below one in Planck units needs $n\ge114$. Neither the dimensionless derivatives nor the amplitude or $F$ changes with multiplicity at fixed profile. The trace leaves an isotropic radiation freedom proportional to $a^{-4}$ by conservation. [14] gives a closer conformal-vacuum tensor comparison in the $+12$ convention, not a state choice here.

For $\beta=0$ the gravitational function $\mathcal L(R)=R-\alpha R^2/6$ has derivative $f$. Then $\operatorname{tr}D=-R-\alpha\Box R$; at $\alpha\ne0$ the homogeneous trace equation has mass squared $-1/\alpha$. This is a sign comparison only. Positive $R$ is not positive $Y$ (de Sitter has $R>0,Y=0$), and one unshifted scalar has $\beta\ne0$. Removing $\alpha$ on the unchanged closed profiles gives $F(0)=1-2b_*(1000/K)^2<0$ by the endpoint pairs; it is **not** reduction of order [14–15]. Neither stability, omitted terms, stress fluctuations nor semiclassical self-consistency [16] are controlled.

### 5.4. Geometric comparisons and primary sources

**Direct flat argument.** For smooth full flat $\mathbb R^3$ slices on the whole cosmic axis, $\beta=0$, **global** $f>0,N\ge0$ and one two-sided complete null geodesic, all null geodesics are complete by the common affine primitive, and straight conformal lines are achronal. Set $\psi=-\log f$. At synthetic dimension five, $\mathrm{Ric}^5_\psi(l,l)=R_{ll}-\nabla^2 f(l,l)/f=D_{ll}/f\ge0$. For nonzero $\beta$ add $2\beta X R_{ll}/f$ to the last expression; it has no fixed sign. The printed hypothesis in [1] does not require weighted completeness at $5>4$, but the next paragraph and the conformal proof raise precisely this issue. The proof step would use divergence of $\int f\,d\ell$ at both ends, not supplied by positivity alone. We do not rely on that reading. With $\theta=2H/a$, $v_f=\partial_\ell\log f$, $Z_f=\theta+v_f$ as in [2], (1) gives
$$
 \partial_\ell Z_f=-N/(a^2 f)-\theta^2/2-v_f^2\le-Z_f^2/3.
$$
A negative value persists to the future and $1/Z_f$ increases at least at rate $1/3$, impossible there; a positive value fails to the past. Thus $Z_f=0$, then $\theta=v_f=0$. This needs no floor or weighted completeness. It is neither (5) nor a proof of I from the weaker signs (3).

**Numbered references and scope.** Equation and theorem locations refer to the linked versions.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), (1.1), Theorem 1.6(i) and following paragraph, (4.5), Lemma 4.2(2) at (4.7), proof before (5.4): their weight function is our $\psi$.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), (25)–(26) and following null contraction: horizon entropy expansion with positive derivative of the action and matter NEC.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), (2.6), Theorem 1, (3.4)–(3.5): complete flat/open slices, both affine tails, total Einstein integral with boundary term and independent endpoints, not a residual sign.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1: Bianchi I null convergence along the complete generator **and** some transverse direction in the momentum kernel at each time. Isotropy supplies both after I, not from residual NEC alone.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3), §5.2, Fig. 6: square de Sitter versus tall spherical diagrams.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2), Corollary 1: global hyperbolicity, compact Cauchy surface, null completeness, geometric convergence and null genericity; de Sitter fails genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1), Theorem 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line joining conformal infinities; conclusion an **open subset** of de Sitter containing a Cauchy surface.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), Theorem 1: connected complete zero-null-curvature base, bounded $C^2$ logarithmic rescaling (here $\log(\cos\eta/v)$ on the full strip) and rescaled geometric convergence imply constant rescaling. Different from residual calibration.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), (4) and following paragraph: curvature and potential reversal in the Einstein–scalar wall correspondence.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2), (10), (22), (24)–(25): AdS slices and an interval-dependent Casimir term, not fixed here.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1), counterterm discussion on p. 4 and (16)–(18): spatial warp with derivative anomaly removed. We retain that sector; no claim of a published error.
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9) and following counterterm discussion: state separation, Euler sign and Majorana counting.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.9), (2.13)–(2.16): scheme choice and Euclidean closed-slice radiation constant; their dimensionless counterterm is not our $\alpha$.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (3.2a–d), (4.1)–(4.3): same first tensor, opposite third with compensating sign, $+12$ vector weight, conformal vacuum plus radiation; reduction substitutes lower-order dynamics.
15. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.6)–(3.11): radiation and cosmological constant to first order, division by nonzero speed at (3.8). No numerical correction or journal-version equivalence assumed.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1: self-consistent semiclassical solutions, not arbitrary conserved splits.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(8), (15a): metric Jordan-frame Hessian term and separate inequalities, opposite displayed flat scalar sign. Part I makes no separate Hessian sign assumption.

**Unchecked historical comparisons.** Publisher full equations were unavailable here for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) and Simon [1990](https://doi.org/10.1103/PhysRevD.41.3720) and [1992](https://doi.org/10.1103/PhysRevD.45.1953). Metadata and abstracts are not evidence for their equations; no priority conclusion is drawn.

## 6. Evidence and replay limits

**Local verification records and exported archive.** The [frozen statement below](#frozen-statement) is followed here in §2: definitions at lines 10–29, clause I at 39–47, clause II at 48–61, matching [`research/proofs/anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) byte-for-byte. The exported [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) has the same definitions and theorem type; `forward` starts at 73, `alpha_pos_kernel_aux` at 428, `flat_kernel` at 478 and the conjunction at 578. Submission **187** in [`anec-frw-rigidity-kernels`](../proofs/anec-frw-rigidity-kernels/) records `propext`, `Classical.choice` and `Quot.sound`. Both local comparator records **#150** (plain) and **#152** (paranoid) in [`receipts.json`](../proofs/anec-frw-rigidity-kernels/receipts.json) report `accepted`, exit **0**. SHA-256 of the frozen text and of the exported `src/Main.lean` match both records:

| A09b file | SHA-256 |
|---|---|
| [`Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` |
| [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) | `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |

**Read-only provenance.** Compare the [pinned proof archive](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs), beginning with the [target](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean), then the [proof](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean). Public directory blob identifiers matched all 99 corresponding exported files across the eight projects below. The source/configuration SHA-256 maps match the exports, and the challenge and Main digests agree with each listed accepted exit-zero record. The roots' proposition texts occur in their Main files. These are **input and record comparisons**, not kernel replay. The local A09b chronology on 2026-12-12 UTC is creation 06:13:09, proved attempt 187 at 06:13:37, comparator finishes 06:14:28 and 06:16:59 (seconds truncated). The public export begins at backfill; this is not a public pre-proof timestamp for the challenge.

| Scope | Export (target / proof / record) | Plain / paranoid |
|---|---|---|
| A09b scalar conjunction | [Challenge](../proofs/anec-frw-rigidity-kernels/Challenge.lean) / [Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) / [receipts](../proofs/anec-frw-rigidity-kernels/receipts.json) | 150 / 152 |
| A08a amplitude, clauses 1–3 | [Challenge](../proofs/anec-small-curvature/Challenge.lean) / [Main](../proofs/anec-small-curvature/src/Main.lean) / [receipts](../proofs/anec-small-curvature/receipts.json) | 79 / 91 |
| A08a coupling, clauses 1–4 | [Challenge](../proofs/anec-effective-coupling/Challenge.lean) / [Main](../proofs/anec-effective-coupling/src/Main.lean) / [receipts](../proofs/anec-effective-coupling/receipts.json) | 57 / 58, 60 |
| A07d strict calibration | [Challenge](../proofs/anec-m2-gh-6/Challenge.lean) / [Main](../proofs/anec-m2-gh-6/src/Main.lean) / [receipts](../proofs/anec-m2-gh-6/receipts.json) | 146 / 148 |
| A07j shifted calibration | [Challenge](../proofs/anec-m2-gh-7/Challenge.lean) / [Main](../proofs/anec-m2-gh-7/src/Main.lean) / [receipts](../proofs/anec-m2-gh-7/receipts.json) | 160 / 167 |
| A03 closed chart, 10–28 | [Challenge](../proofs/anec-effective-coupling-wide/Challenge.lean) / [Main](../proofs/anec-effective-coupling-wide/src/Main.lean) / [receipts](../proofs/anec-effective-coupling-wide/receipts.json) | 120 / 121 |
| A03 spatial chart, 10–28 | [Challenge](../proofs/anec-effective-coupling-static-wide/Challenge.lean) / [Main](../proofs/anec-effective-coupling-static-wide/src/Main.lean) / [receipts](../proofs/anec-effective-coupling-static-wide/receipts.json) | 123 / 128 |
| A03f both charts, 7–10 | [Challenge](../proofs/anec-effective-coupling-wide2/Challenge.lean) / [Main](../proofs/anec-effective-coupling-wide2/src/Main.lean) / [receipts](../proofs/anec-effective-coupling-wide2/receipts.json) | 155 / 161 |

**Scope audit.** A08a staticity (small-curvature target 291–305, effective-coupling 277–285) includes the chart law and field equation but not achronality or integrability. A07d 49–72 and A07j 62–95 have interior derivative data and two limits, not spacetime completeness. In A03, Challenge 48–64, 103–134, 158–237 and 246–262 specify the tensor signs, nonzero tangent, geodesic on all real affine parameters, absolutely continuous timelike competitors, integrable **total** contraction, smooth Lorentzian chart on $\mathbb R^4$ with timelike coordinate-time gradient, smooth conserved split, componentwise field equation, a single smooth positive conformal pullback and pointwise Schouten test. The roots negate universal chart implications: closed WEC with $f,F>0$, WEC with $F>0$, NEC with $F>0$; spatial NEC with both tests or just $F>0$. They do not assert full extensions, matter reconstruction or the sharper bounds in §5. A03f uses a **different** 603-line Main (witnesses at 285, 352, 425, 492) importing 27 modules through `Lemmas.W2PbLayer`. Records 155 and 161 bind that split solution, **not** failed monolithic attempt 177. Its successful submission trail is missing; a separate axiom inspection is not that missing submission.

All eight specify Lean `v4.35.0`, `autoImplicit` and `relaxedAutoImplicit` false. The [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) resolves the same nine package revisions across the eight exports; Mathlib `inputRev` is `v4.35.0` while [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) requests `56a005855ea17e0b0958f73ec801ae140b0a1679`, the resolved `rev`. This distinction is consistent with the recorded stale-manifest warning, not proof of historical checkout contents. [Comparator configuration](../proofs/anec-frw-rigidity-kernels/comparator.json) names `Challenge` and `Main`, `FRWRigid.frw_rigidity_kernels`, enables nanoda and permits only the three axioms above. A09b plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. See [replay procedure and limitations](../proofs.md): preserve `SHA256SUMS` and the frozen manifest, restore the pinned dependencies without re-resolution, and compare both modes, declaration, axioms and exit codes. Updating the manifest would be a different experiment. Raw historical logs, package and checker builds, complete ordered pre-export history and independent clean replay are not established by the summaries. Internal-only history is not publicly replayable.

The [first](frw-classification.review.md), [correctness](frw-classification.review2.md) and [physical](frw-classification.review3.md) reports concern `0be3e735…`, before the `6e2bf001…` revision. Their objection to the earlier abstract was substantive (§2); their verdicts do not attach to this revision. See the [attribution and request register](../../DISCOVERIES.md) for the separate contributions to the kernels, flat estimates and closed profiles. The later [broader comparison](frw-anec-classification.md) is not another verification of this result. Independent human review in quantum field theory on curved spacetime remains required before submission.

## Frozen statement

<details>
<summary>A09b · exact Challenge.lean (UTF-8, LF, including the final newline)</summary>

The final proof hole belongs to the comparison target, not to the submitted proof.

```lean
import Mathlib

open Set

noncomputable section
namespace FRWRigid

/-- Effective coupling on FRW_k: `F = 1 - 2β X - 2α (Y + 2X)`, `X = H² + k/a²`,
`Y = Ḣ - k/a²` (`R = 6(Y + 2X)`, Schouten slice eigenvalue `X/2`). -/
def Feff (α β k : ℝ) (a H Y : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + k / a t ^ 2) - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2))

/-- `(ρ + p)` of the classical part on FRW_k:
`N = -2 Y F + 2α (Ÿ + 3 H Ẏ + 4 Y (Ḣ - H²))`, `Ḣ = Y + k/a²`. -/
def Ncl (α β k : ℝ) (a H Y Y1 Y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * Y t * Feff α β k a H Y t
    + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2))

/-- `(ρ + p)` of the classical part on flat FRW in terms of `H` and its derivatives. -/
def Nflat (α β : ℝ) (H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * H1 t + 4 * β * H t ^ 2 * H1 t + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t)

/-- The monotone quantity `Ω` of flat FRW (`x = 1/a`). -/
def Om (α β : ℝ) (x H H1 H2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  (-2 * α * H2 t - 12 * α * H t * H1 t + 2 * H t - (4 * β / 3 + 12 * α) * H t ^ 3) * x t ^ 3

/-- The companion quantity `Q = x³ (1 + 3α (Ḣ + (9/2) H²))`. -/
def Qf (α : ℝ) (x H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  x t ^ 3 * (1 + 3 * α * (H1 t + 9 / 2 * H t ^ 2))

/-- **β-independent rigidity kernels for the trace-anomaly law on FRW.**
(1) FRW_k, any real `k`, `α > 0`, any `β`: scale factor `a > 0` on all of `ℝ`, `H = ȧ/a`,
`Y = Ḣ - k/a²` (on a null vector `R_kk = -2 Y (k^t)²`). If at every time with `Y > 0` the
effective coupling `F` is positive and `N = (ρ + p)_cl ≥ 0`, then `Y ≤ 0` at all times.
(2) Flat FRW, `x = 1/a`: `Ω' = -N x³ - 6 H² x³ + 4(β + 9α) H⁴ x³`,
`Q' = -(3/2) Ω + (117α/2 + 2β) ẋ³`; if `β + 9α ≤ 0` and `N ≥ 0` then `Ω` is nonincreasing, and
`Ω` constant forces `H ≡ 0`. -/
theorem frw_rigidity_kernels :
    (∀ (α β k : ℝ), 0 < α → ∀ (a H Y Y1 Y2 : ℝ → ℝ),
      (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, HasDerivAt H (Y t + k / a t ^ 2) t) →
      (∀ t, HasDerivAt Y (Y1 t) t) →
      (∀ t, HasDerivAt Y1 (Y2 t) t) →
      (∀ t, 0 < Y t → 0 < Feff α β k a H Y t) →
      (∀ t, 0 < Y t → 0 ≤ Ncl α β k a H Y Y1 Y2 t) →
      ∀ t, Y t ≤ 0) ∧
    (∀ (α β : ℝ) (x H H1 H2 H3 : ℝ → ℝ),
      (∀ t, 0 < x t) →
      (∀ t, HasDerivAt x (-(H t * x t)) t) →
      (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) →
      (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t) ∧
      (∀ t, HasDerivAt (Qf α x H H1)
        (-(3 / 2) * Om α β x H H1 H2 t + (117 * α / 2 + 2 * β) * (-(H t * x t)) ^ 3) t) ∧
      (β + 9 * α ≤ 0 → (∀ t, 0 ≤ Nflat α β H H1 H2 H3 t) →
        Antitone (Om α β x H H1 H2) ∧
        ((∀ t, Om α β x H H1 H2 t = Om α β x H H1 H2 0) → ∀ t, H t = 0))) := by
  sorry

end FRWRigid
```

</details>
