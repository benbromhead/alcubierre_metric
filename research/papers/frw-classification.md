# When does a residual null energy condition force null convergence in Friedmann cosmology?

## Abstract

For a four-dimensional Friedmann metric write $Y=\dot H-k/a^2$ and $D=G-T^Q$ for the residual in a prescribed, unreduced local curvature law. On the whole cosmic-time axis, for $\alpha>0$ and arbitrary $k,\beta$, the signs $F>0$ (coefficient of null Ricci curvature) and $N=\rho+p\ge0$ (residual null energy condition), **required only at times with $Y>0$**, imply $Y\le0$ everywhere. No coupling floor or completeness assumption is needed. Independently, for flat data, **global** $N_0\ge0$ and $\beta+9\alpha\le0$ make $\Omega$ nonincreasing; constancy then forces staticity. These are the two scalar comparison clauses. With the latter global signs, one two-sided complete null geodesic and absolutely integrable total null contraction, we prove flat staticity by an additional endpoint argument. For smooth positive full flat models on the whole axis with global residual NEC and one such complete geodesic, the staticity test $A\le9/11$ has a chart record. Varying coefficients and nonstatic profiles, we bound the infimum of $A$ analytically between $2349/1183$ and $2.48416$, strictly. This sharpens the earlier $(2313/1171,2493/1001)$ comparison, not the formal result.

For each $\alpha<0$, $7\le\chi=\beta/|\alpha|\le28$, there exist closed examples and spatial mirrors with **reversed** coefficients $(-\alpha,-\beta)$, positive $F$, residual NEC and a complete achronal null line of strictly negative, absolutely convergent **total** average. Two chart projects cover $10$–$28$ separately; one covers both geometries on $7$–$10$. The hemisphere and wall charts extend. For the original profiles the closed calibration has $C\Xi(0)>27/5$, and $0.0065\le\inf F<0.04$, $1.8<A\le2.1$, $D_1>0.24$, $D_2>0.15$. For the widening the corresponding bounds are $>5$, $0.01\le\inf F<0.09$, $2<A\le2.3$, $D_1>0.30$, $D_2>0.37$. Here $A$ combines scalar and Ricci amplitudes; $D_j$ measures relative variation of $Y$ on the $\sqrt{|\alpha|}$ scale in proper time or proper normal distance. None meets $A\le9/11$ and $D_1,D_2\le0.1$. Conversely, for $\alpha<0$, $C=2\beta+4\alpha>0$, smooth positive scale on the whole cosmic axis, **global** residual NEC and a complete achronal null line on the full unit round model, $F\ge1/2$ everywhere forces de Sitter analytically. The sign is for the prescribed split, not for arbitrary traceless reassignments. Neither the extensions, bounds nor the canonical scalar realizations of the residual establish a quantum state or perturbative control.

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

Here $P=(\mathrm{Ric}-Rg/6)/2$: the corresponding mixed **Ricci** eigenvalue is $2\mu+R/6$, not $\mu$. The pointwise decomposition, not merely an eigenvalue multiplicity, is the chart test; we never differentiate its witnesses. The $\alpha$ remainder in the conservation equation is $3\alpha U(\dot Y+4HY-\dot U)$. In particular (2) applies through a bounce.

**Notation.** All profile data, including the ratio $\chi$, are given on the cosmological side before sign reversal. The following key applies to the prose, not local variable names inside the frozen statement.

| Symbols | Meaning |
|---|---|
| $G=S,T^Q,D$ | Total, prescribed local term and residual; no default matter identification |
| $k,a,t,H$ | Reference sectional curvature, scale factor, cosmic proper time, logarithmic rate |
| $X,Y,U$ | $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$ |
| $R,\lambda_i,P,\mu$ | Scalar curvature, mixed Ricci eigenvalues, Schouten tensor, its metric coefficient |
| $f,F,\rho,p,N$ | Scalar derivative $1-\alpha R/3$, null coupling, residual density, pressure and sum |
| $P_0,r,E,w$ | $a^4Y$, $\dot U/a$, $U/2$, $Ha$ |
| $b_{\rm bar},b$ | First comparison constant in §2, wall scale in §4.2 |
| $c_{\rm flat},M_0,T_0,K_0,h_0,v_0,y_0$ | Infimum of flat $A$ over coefficients and nonstatic profiles; multiplier parameters and normalized jets (§3.2) |
| $r_m,s_m,z_{\rm mult},\Delta_m$ | Cubic fraction, exponent, scaled cubic fraction $r_mM_0$, quadratic determinant |
| $x,N_0,\Omega,Q$ | Positive inverse-scale variable up to normalization, flat residual sum and Part II quantities |
| $\ell,l,\mathcal I$ | Normalized affine parameter, tangent and total null integral |
| $\eta,L,v,u,T$ | Conformal time, strip length, $1/a$, $dv/d\eta$, $\tan\eta$ |
| $W,C,\Xi,B$ | Closed calibration data in (6) |
| $\chi,K,q,\sigma,\xi$ | $\beta/\lvert\alpha\rvert$, row constant, polynomial, rate, $\tanh^2(\sigma t)$ |
| $u_*,b_*$ | Paired dimensionless couplings $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $A,D_j$ | Joint curvature amplitude and relative normal-derivative norms (§5) |
| $z,e$ | Profile angle $\arcsin(\tanh(\sigma t))$ and $1-\xi$ |
| $a_H,S_X,B_H,Q_H$ | $-\alpha$, $\sup X$, shifted calibration and its bracket (§4) |
| $\epsilon,n,s$ | Normal signature, normal coordinate, wall proper distance |
| $\phi,V,\Phi$ | Absorbed canonical scalar, cosmological potential, physical scalar |
| $y_b,g_b,w_b,r_b,P_b$ | Non-power squared normalized rate, speed, reduced null sum, scaled density and scalar product (§3.2) |
| $P_{b,0},L_b,E_b,\lambda_b,h$ | Speed factor, two reference products, common rescaling, positive rate scale |
| $x_c,\delta_c,l_c,Z_c$ | Cosine squared, distortion, profile factor and derivative polynomial in the signed closed test |
| $G_{\rm N},\ell_P,\kappa$ | Newton constant, Planck length, coefficient of the full matter-action addition |
| $n_s,n_M,n_v,m_c$ | Numbers of real scalars, Majorana fields, vectors and identical copies of a field list |
| $C_r,\gamma_r,C_*$ | Transferred radiation constant, closed $C_r\sigma^2$, largest NEC-compatible constant (§5.3) |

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

Choose $b_{\rm bar}=\min\{c/6,(P_0w/a^6)(t_2)\}>0$. Then

$$
(P_0 w-b_{\rm bar}a^6)^{\displaystyle\cdot}=a^5w(r-6b_{\rm bar})+P_0\dot w\ge0,
$$

so $P_0w\ge b_{\rm bar}a^6$ and $w\dot w\ge b_{\rm bar}a^3/2$. Next take $d=\min\{3b_{\rm bar}/8,(w^3/a^4)(t_2)\}>0$. Since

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

The sign conclusion of II concerns $\Omega$, not $Q$: with $\alpha=\beta=0$, $H=-1$ and $x=e^t$, $\Omega=-2e^{3t}$ decreases but $Q=e^{3t}$ increases.

## 3. What the signs classify

The geometry in this section is analytic, not part of A09b. A nonzero null tangent with affine parameter $s_a$ satisfies $(a\,dt/ds_a)_{,s_a}=0$ by the time geodesic equation. Normalize $d\ell=a\,dt=a^2d\eta$ with $d\eta=dt/a$. A two-sided complete null geodesic visits all cosmic times and requires both integrals of $a\,dt$ to diverge. A **null line** here is such a geodesic with achronal image: no two of its points admit an absolutely continuous, future timelike almost-everywhere connection. The chart ANEC test requires $G_{ll}\in L^1(d\ell)$ for $l=d/d\ell$ and asks whether $\mathcal I=\int G_{ll}\,d\ell\ge0$. Part I gives pointwise nonnegativity before these qualifications. For $\alpha=0$ the same implication follows directly from $N=-2YF$.

**Consequences of $Y\le0$ on the whole cosmic axis.**

* **Open, $k<0$.** No such positive scale factor exists. Since $\dot H\le k/a^2<0$, reverse time if necessary to have $H(t_0)>0$. To the past $H\ge H(t_0)$, hence $a\to0$ exponentially or faster. There $\dot X=2HY\le0$, so $\dot a^2\ge -k+X(t_0)a^2\ge-k/2$ far enough back. Positive speed bounded away from zero contradicts positivity on the infinite past.
* **Flat.** $H$ is nonincreasing. Any positive value makes $\int a\,dt$ finite to the past by the same exponential estimate; any negative value does so to the future. Thus one complete null geodesic forces $H=0$. Whole cosmic time alone does not: $a=e^{ht}$, $h>0$, has $Y=0$ but finite past affine length. This expanding patch embeds in global de Sitter: on $-Z_0^2+\sum_{i=1}^4 Z_i^2=h^{-2}$ use $Z_0+Z_4=e^{ht}/h$, $Z_i=e^{ht}y_i$ for $1\le i\le3$ and solve for $Z_0-Z_4$. Incompleteness here is not a curvature singularity.
* **Closed, normalized to $k=1$.** On the full round sphere a null line forces conformal duration $L\le\pi$: the spatial projection has unit speed in $\eta$, and an arc longer than $\pi$ admits a timelike shortcut by the spherical distance bound. Center the interval at zero and set $v=1/a$. Then $v'=-H$, $Y=-v(v''+v)$ with primes in $\eta$. As a function of $T=\tan\eta$, $v/\cos\eta$ has derivative $v'\cos\eta+v\sin\eta$, nondecreasing since its $\eta$ derivative is $(v''+v)\cos\eta\ge0$. For $L<\pi$, $\int d\eta/v=\infty$ at each end supplies sequences with $v\to0$ there; convexity between them contradicts positivity. For $L=\pi$ a positive slope anywhere would force at least linear growth to the right, bounding $v$ away from zero there; a negative slope does the same to the left. Both contradict infinite cosmic time. Thus $v=h\cos\eta$, $h>0$, the closed de Sitter profile. This uses the full sphere for the shortcut, not an arbitrary subchart.

**Comparison.** For flat/open complete slices [3] retains the $H/a$ boundary term and distinguishes a joint lower limit from an existing independent-endpoint integral of **total** stress. In Bianchi I [4] needs null convergence on the complete generator and in some transverse momentum-kernel direction at every time. Flat isotropy supplies both after I, not from residual NEC alone. The square versus tall diagrams in [5] and the compact-Cauchy-surface result [6] concern geometric focusing; de Sitter lacks the null genericity required in [6]. The vacuum theorem [7] assumes a line between conformal infinities and gives an **open subset** containing a Cauchy surface. On the full strip, [8] applies to rescalings of complete de Sitter with bounded logarithm $\log(\cos\eta/v)$ of class $C^2$ and rescaled geometric convergence. None of these hypotheses substitutes for the two residual calibrations of §4.

### 3.1. Flat chart and the missing endpoint step

Assume here smooth $a>0$ on $\mathbb R$, the law (1)–(2), global residual NEC and one two-sided complete null geodesic. For full Euclidean slices [A08a](flat-frw-rigidity.md) gives **constant $a$** if either $\beta\ge0$ and $F>0$ everywhere, or $A\le9/11$ for any signs. No achronality or integral hypothesis enters these staticity clauses. Their overlap is substantial. If $A\le c$ and $\beta\ne0$, the spatial eigenvalue gives $\dot H\le c/|\beta|-3H^2$, hence $3|\beta|H^2\le c$: exceeding equilibrium makes $-H$ blow up by quadratic comparison forward, or after time reversal. Thus $F\ge1-c$ (also at $\beta=0$). This does not follow from a pointwise algebraic estimate alone.

**Flat half-plane, analytical extension of II.** Keep smooth $a>0$ on the whole cosmic axis, (1)–(2), **global** $N=N_0\ge0$ and one two-sided complete nonzero null geodesic, so **both** affine tails $\int a\,dt$ diverge. Replace the preceding coefficient and amplitude tests by $\beta+9\alpha\le0$ and $\int |\dot H|\,dt/a<\infty$, precisely absolute integrability of the total contraction up to a factor two. Then $H=0$, without a sign on $F$. Dropping global NEC would already admit $a=\cosh t$ at zero couplings: the tails diverge and $\operatorname{sech}^3t$ is integrable but $N=-2\operatorname{sech}^2t<0$.

Set $x=1/a$, $g_0=Hx=-\dot x$. Then $dg_0/d\ell=x^2\dot H-g_0^2$, with integrable forcing. Toward the future subtract its bounded primitive to get a decreasing function. A limit $-\infty$ would give finite-time blow-up by comparison with minus one quarter of its square once the primitive is negligible. A finite limit gives a limit of $g_0$ and $\int g_0^2\,d\ell<\infty$ on that tail, hence $g_0\to0$. Reverse time for the other end.

If $\Omega$ is nonzero somewhere, reflection (which reverses $\Omega$) and translation put $\Omega(0)<0$ with $|\dot x|$ sufficiently small thereafter. By (5), for some $\delta>0$ and $t\ge0$,
$$
Q(t)\ge Q(0)+\delta t+9\int_0^t(t-y)x(y)\dot x(y)^2\,dy,
\qquad Q=x^3-3\alpha x^2\ddot x+\tfrac{33}2\alpha x\dot x^2.
$$
Fix a negative upper bound on $\Omega$ before translating far enough to absorb the cubic error by half the resulting positive lower bound on $-3\Omega/2$. Put $d_L=t+L_0$, $L_0\ge1$, $z_0=x^{3/2}$ and $I_L=\int_0^\infty d_L^{-5}x^3\,dt$. Since $\dot x$ is bounded, $x=O(1+t)$. Integrate with weight $d_L^{-5}$. The double integral including its coefficient becomes $\frac13\int d_L^{-3}\dot z_0^2\ge\frac43 I_L-\frac23 L_0^{-4}z_0(0)^2$ by expanding $\int d_L^{-3}(\dot z_0-2z_0/d_L)^2$. In the expression for $Q$, integrate by parts **on finite intervals first**, then let the upper cutoff tend to infinity:
$$
\int_0^\infty d_L^{-5}x^2\ddot x\,dt
=-L_0^{-5}x(0)^2\dot x(0)+\int_0^\infty(5d_L^{-6}x^2\dot x-2d_L^{-5}x\dot x^2)\,dt.
$$
The upper boundary vanishes by linear growth and bounded $\dot x$. Thus the weighted integral of $Q$ differs from $I_L$ by at most a constant times $L_0^{-5}+\int d_L^{-5}(x+x^2/d_L)\,dt$, at most $I_L/6+O(L_0^{-4})$ by bounded $x/d_L$ and absorption into $x^3$. This would give $I_L/6+\delta/(12L_0^3)\le O(L_0^{-4})$, impossible for large $L_0$. Thus $\Omega=0$ and II applies. Without absolute integrability this proof does not apply; for a separate bounded-$H$ alternative under the same half-plane sign, global NEC and both affine tails see [A08a.6, Theorem 2b(2)](frw-anec-classification.md).

### 3.2. How far the amplitude argument goes

The following are analytical bounds from the [flat chart analysis](../../DISCOVERIES.md#flat-chart-amplitude-bounds), [joint estimate](../../DISCOVERIES.md#joint-flat-chart-bound) and [method limit](../../DISCOVERIES.md#limit-of-the-flat-chart-test), not changes to the $9/11$ statement. Keep the first sentence of §3.1, without assuming integrability.

* For $\alpha\le0$, bounded $H$ and $\beta H^2\le3/2$ suffice. Put $P_H(y)=-2y+4\beta y^3/3$ and $\Psi=P_H(H)+2\alpha\ddot H+6\alpha H\dot H$. Then $\dot\Psi=N-6\alpha\dot H^2\ge0$. Averages against translates of a smooth nonnegative unit bump supported in $(0,1)$ are bounded by integrating derivatives off $H,H^2$. Preceding and following averages bound $\Psi$ itself. For $\alpha<0$, $\dot H\in L^2$, so on unit translates escaping to an end where the initial values converge to $h_c$, the profiles converge uniformly to $h_c$ by Cauchy–Schwarz. The limiting average is $P_H(h_c)$; at $\alpha=0$ this is immediate without averaging. Since $h_cP_H(h_c)\le0$, a positive future limit forces all future cluster values strictly negative and thus a finite affine tail; similarly a negative past limit is impossible. Both limits are zero. Thus $H$ is constant (at $\alpha=0$ use discreteness of the polynomial zeros), hence zero. Any finite $A$ works for $\beta\le0$, and $A\le9/2$ works for $\beta>0$: use the spatial bound above or $12|\alpha|H^2\le A$ by the same scalar comparison if $\alpha\ne0$. At the origin use $N=-2\dot H$.
* For $\alpha>0,\beta\le0$, $A<3$ gives $F\ge f>0$, so I applies.
* For $\alpha,\beta>0$, take $c=144/73$ and $A\le c$. Write $b_0=1-c/3$, $T_0=c/(3b_0)=48/25$, $M_0=4T_0/3$, $K_0=\min(1,\beta/(4\alpha))$, $r_0=\min(1,5/(8K_0))$. Set $h_0=4\beta H^2/(3M_0 f)$, $v_0=4\beta\dot H/(3M_0 f)$, $y_0=b_0/f$. The bounds above give $0\le h_0\le K_0$ and the normal eigenvalue gives $v_0+h_0\le y_0\le1$.

For this last case take $V_0=(\dot f+2Hf-4r_0\beta H^3/3)/(af^2)$. Differentiation gives $-f\,dV_0/d\ell=N/(a^2 f)$ plus a quadratic form in $(\partial_\ell\log f,H/a)$ with entries $2,1-r_0M_0h_0,2-r_0M_0h_0-3M_0(1-r_0)v_0$ (middle entry off diagonal). Its determinant is $3-r_0^2M_0^2h_0^2-6M_0(1-r_0)v_0$, at least $11/25$ if $v_0\le0$ or $K_0\le5/8$. Otherwise $(1+T_0)y_0=1+(2\alpha T_0/\beta)(v_0+2h_0)$ gives
$$
v_0\le\min\left(2K_0-2h_0,\frac{1+(T_0/K_0-1-T_0)h_0}{1+T_0-T_0/(2K_0)}\right).
$$
For $K_0=1$ use $v_0+h_0\le1$ and $2\alpha T_0/\beta\le T_0/2$, not equality. Concavity on each segment reduces the determinant test to $h_0=0,K_0,2K_0-1$. At zero the subtraction increases with $K_0$ to $144/49$, at $K_0$ it is at most $64/25$, and at the junction the determinant times $25K_0^2$ is $27/64-3j/4+(587+768j)j^2$ for $-1/4\le j=K_0-7/8\le1/8$. Thus the determinant is at least $21/1600$ throughout.

**Strict improvement ([A08a.7](frw-anec-classification.md), analytical).** Vary $c=9M_0/(4+3M_0)$ and $T_0=3M_0/4$. For $K_0>5/8$ the second upper line has decreasing intercept $1/[1+T_0(1-1/(2K_0))]$ and meets the first at the fixed point $(2K_0-1,2-2K_0)$. Thus the allowed positive-$v_0$ region shrinks as $M_0$ increases. At $M_0=513/200$ the nonnegative subtraction from three increases by a factor at most $(513/512)^2$, giving determinant at least $3-(3-21/1600)(513/512)^2=606549/419430400>0$. The simpler cases $v_0\le0$ or $K_0\le5/8$ cost at most $(64/25)(513/512)^2$. These strict estimates persist a little beyond $c=4617/2339$. The amplitude bounds control both signs of $v_0$, and $0<b_0\le f\le1+c/3$, so the form is uniformly positive definite. Since $fV_0=\partial_\ell\log f+(2-r_0M_0h_0)H/a$, we get $dV_0/d\ell\le-\delta_0 V_0^2$ for some $\delta_0>0$. On a whole affine line reciprocal comparison forces $V_0=0$, then $H=0$.

**Stronger analytical exclusion.** Write $c_{\rm flat}$ for the infimum of §5.1's $A$ over **both** real coefficients and nonstatic smooth positive full flat profiles on $\mathbb R$ with global residual NEC and one two-sided complete null geodesic. No $F$ or integrability premise. The [flat analysis](flat-frw-rigidity.md#42-joint-bound-for-positive-coefficients) improves $4617/2339$ to $2313/1171$ by taking $M_0=257/100$. We give a direct stronger comparison, including the [intermediate multiplier](../../logs/20261228T170002Z.md#flat-amplitude-bounds) and the [later proposed pair](flat-frw-rigidity.review6.md#1-new-requests-and-analytical-results-outside-the-draft). These are separate from the chart records.

Keep $\alpha,\beta>0$, $c=9M_0/(4+3M_0)$, $b_0=1-c/3$, $T_0=3M_0/4$ and the normalized jets above. Take $V_m$ equal to $V_0$ with $r_0$ replaced by $r_m\in[0,1]$ and $f^2$ by $f^{s_m}$, $s_m>0$. Set $z_{\rm mult}=r_mM_0$, $p_m=s_m(2-z_{\rm mult}h_0)$. The numerator derivative is $-N+3H\dot f+4(1-r_m)\beta H^2\dot H$. Hence $-f^{s_m-1}dV_m/d\ell$ is $N/(a^2f)$ plus the form in $(\partial_\ell\log f,H/a)$ with matrix and determinant
$$
\begin{pmatrix}s_m&p_m/2-1\\ p_m/2-1&2-z_{\rm mult}h_0-3(M_0-z_{\rm mult})v_0\end{pmatrix},\qquad
\Delta_m=2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0 .
$$
Choose $z_{\rm mult}=M_0$ for $K_0\le2/3$; above $2/3$ use the indicated function of **coefficients**, constant in time:

| $M_0$ | $s_m$ | $z_{\rm mult}$ above $2/3$ | $c$ | Values of $D_K\Delta_m$ at the left vertex for $K_0=2/3,1$ (upper branch) |
|---|---|---|---|---|
| $323/125$ | $2$ | $3-7K_0/5$ | $2907/1469$ | $2699/2000,3/1000$ |
| $261/100$ | $9/4$ | $5/2-3K_0/4$ | $2349/1183$ | $6593/25600,194/25600$ |

In both rows $0<z_{\rm mult}\le M_0$; bounding $z_{\rm mult}K_0$ by $2M_0/3$ on the first branch and by $8/5,7/4$ respectively on the second gives $11/20\le p_m\le9/2$. Thus $2p_m-1-p_m^2/4>0$, enough for $v_0\le0$ or $K_0\le2/3$. Otherwise the same two upper lines apply: $v_0+h_0\le y_0$ and the formula for $(1+T_0)y_0$ give the second; $y_0\le1$ gives the first for $K_0<1$, while $v_0+h_0\le1$ suffices at one. Only now divide by $D_K=1+T_0-T_0/(2K_0)>0$. The determinant decreases in $v_0$ and is concave along each boundary segment. At $(K_0,0)$ we are done; at $(0,1/D_K)$ its product with $D_K$ is $(4s_m-1-s_m^2)D_K-3s_m(M_0-z_{\rm mult})$, concave in $K_0$ with the tabulated positive endpoint values. At $(2K_0-1,2-2K_0)$ the ascending power coefficients in $K_0$ of $125^2\Delta_m$ and $25600\Delta_m$, respectively, are
$$
(-15750,353250,-855625,647500,-122500),\qquad
(-201316,793116,-1076625,558900,-72900).
$$
Both have strictly positive Bernstein coefficients on each of 16 equal cells of $[2/3,1]$ by §5.1's conversion. The strict margins on each compact branch persist for a common small increase in $M_0$. Since $f^{s_m-1}V_m=\partial_\ell\log f+(2-z_{\rm mult}h_0)H/a$, the same bounded-entry and reciprocal argument applies. The other coefficient signs have room up to $3$ or $9/2$ as above. Hence $c_{\rm flat}>2349/1183$.

Thus $144/73$ supersedes the earlier analytical $9/7$ and strict $c<1.88582$ tests. At $189/95$ only a **method** fails: for $\beta=7\alpha/2>0$, replace $r_0$ and the exponent $2$ of $f$ in the multiplier by constants $r_m\in[0,1],s_m>0$. In the form for $-f^{s_m-1}dV_m/d\ell$, test $(H^2,\dot H)=(0,c/(3\beta)),(c/(4\beta),c/(12\beta))$ with $c=189/95$. Writing $j_m=s_m(1-r_m)$, the determinants are $d_0=3-(s_m-2)^2-252j_m/59$ and $d_1=s_m/32-[(s_m+63j_m-64)/64]^2$. Then $4096d_1+472d_0+(s_m+63j_m-48)^2=8[-7+20(s_m-2)-59(s_m-2)^2]<0$. Strict failure persists on scaling the jets slightly inward and perturbing the zero speed; $\ddot H,\dddot H$ can then set the form direction and $N=0$. This is no continuation theorem for those jets.

**Strictness.** Take $a=\sqrt{\cosh(2ht)}$, $h>0$, $4\alpha h^2=1$, $\beta=0$. Here $H=h\tanh(2ht)$, $Y=2h^2\operatorname{sech}^2(2ht)>0$, $R=12h^2$, $F=f=0$, $D=-3h^2 g$. Straight conformal null lines are achronal and complete since $a\ge1$, and $-2\int Y\,dt/a$ is finite and negative. Thus replacing $F>0$ by $F\ge0$ fails.

For the power witness in [A08a](flat-frw-rigidity.md), $a=\cosh^{2/3}t$, $\alpha=1/2,\beta=9/8$, substitution gives $Y=2\operatorname{sech}^2t/3$, $F=(3-11\tanh^2t)/9$, $D=-2g/3$, $A=8/3$. The same line argument works. This power does not minimize $A$ over all nonstatic solutions.

**Non-power upper bound ([A08a.8](frw-anec-classification.md), analytical).** In units with limiting expansion rate one, take $\alpha=33/160,\ \beta=297/640$, $H(0)=0$, $a(0)=1$, $\dot H=g_b(y_b)$, $y_b=H^2$, with
$$
1000g_b(y_b)=(1-y_b)(1790+146y_b+103y_b^2+63y_b^3+66y_b^4+75y_b^5).
$$
Simple zeros at $H=\pm1$ give a global increasing solution between them. Then $a\ge1$ and $\int\dot H\,dt=2$, giving complete achronal lines with finite negative total integral. With primes on $g_b$ denoting $y_b$ derivatives, (2) gives
$$
\begin{aligned}
w_b=N/(2g_b)&=-1+2\beta y_b+\alpha[6g_b+6y_bg_b'+2g_bg_b'+4y_b((g_b')^2+g_bg_b'')],\\
r_b=\rho&=3[y_b-\beta y_b^2+\alpha(g_b^2-6y_bg_b-4y_bg_bg_b')].
\end{aligned}
$$
To reproduce the bounds use §5.1's Bernstein test on $[0,1]$: $w_b-1/1000$ has positive coefficients on each quarter, and $r_b-3/2,r_b-g_bw_b,-g_b'-1,g_b'+3,-dF/dy_b,-d^2P_b/dy_b^2-1/10$ on the whole interval, where $P_b=6\alpha(g_b+2y_b)$. Thus the two Ricci products peak on the closed parameter interval at $3\beta g_b(0)=2.492015625$ and $3\beta=1.3921875$. At $y_b=87/100$, $2.4929<P_b\le\sup P_b\le P_b+5(dP_b/dy_b)^2<2.493$ by the curvature bound on this polynomial. Thus $4617/2339<c_{\rm flat}<2.493$ was already **strict** in v4. The older upper bound is scalar-dominated, not the central time product.

**Two modified speeds and the current bracket.** In units with $H_\infty=h>0$, use $y_b=(H/h)^2$, $\dot H=h^2 g_b(y_b)$, $g_b=(1-y_b)P_{b,0}$, $a(0)=1$, $H(0)=0$. In the formulas above replace $\alpha,\beta$ by $(\alpha h^2,\beta h^2)=\lambda_b(L_b,E_b)$, so $w_b=N/(2h^2g_b)$ and $r_b=\rho/h^2$. The original row uses $h=1$ in its chosen units. In the table, polynomial lists are ascending through degree five, followed by the degree-twenty coefficient; all omitted terms vanish.

| Flow | $1000P_{b,0}$ | $(L_b,E_b)$ | $\lambda_b$ tested | Lower test for $w_b$ at $\lambda_b=1$ |
|---|---|---|---|---|
| Original | $(1790,146,103,63,66,75;0)$ | $(33/160,297/640)$ | $1,1000/1001$ | $1/1000$ |
| [A08a.12](../../logs/20261228T170002Z.md#flat-amplitude-bounds) | $(1790,146,103,63,66,75;-243)$ | $\tfrac{999}{1000}(33/160,297/640)$ | $1$ | $1/20000$ |
| [A08a.15](../../logs/20261228T170002Z.md#L236) | $(1745,134,93,92,-35,181;-210)$ | $(20632,47454)/10^5$ | $1,40000/40001$ | $1/40000$ |

Here is a finite check independent of the profile search. For each reference pair ($\lambda_b=1$) apply §5.1 with $y_b=(i+y)/64$, $0\le i<64$. Strictly positive coefficients result for $P_{b,0}-3/2$, $P_{b,0}'+4.86$, $w_b$ minus the last column, $r_b-3/2$, $r_b-g_bw_b-1$, $-1-g_b'$, $3+g_b'$; also for $3E_bg_b(0)-6L_b(g_b+2y_b)$ **only in the two modified rows**. One can compute $w_b=-r_b'/3$ directly by polynomial differentiation. At a common scaling the new $w_b$ is $\lambda_b w_b|_{1}-(1-\lambda_b)>0$, and $r_b-g_bw_b$ interpolates with $3y_b+g_b$ at zero scale. Thus DEC persists. The same simple zeros give a whole-axis bounce, $a\ge1$, $\int\dot H\,dt=2h$, complete achronal lines and finite negative total integral. The full geodesic and Cauchy arguments of §4.2 apply unchanged.

All products scale by $\lambda_b$. The scaled original gives the [earlier comparison](frw-anec-classification.md#L405) $2313/1171<c_{\rm flat}<2493/1001$. In the modified rows the two spectral suprema are $3\lambda_b E_bg_b(0)$ and $3\lambda_b E_b$ by the slope tests. Now it is the **central time product** that attains $A$, giving $2.489523609375$ and $2.4842169\lambda_b$, respectively. In particular
$$
\boxed{2349/1183<c_{\rm flat}\le2.4842169\,(40000/40001)<2.48416.}
$$
This uses the later candidate bounds only via the matrix and polynomial tests just given, not by attributing them to the [earlier review](../../logs/20261228T210002Z.md#L316) or to A09b. Sharpness and attainment of the infimum remain open. The tail changes affect radiation tolerance (§5.3).

### 3.3. Comparison map

Unless explicitly conditional, the FRW tests use smooth positive profiles on the whole cosmic axis and global residual NEC. A line includes achronality and two-sided affine completeness; a two-sided complete null geodesic need not be achronal. Tangents are nonzero. Negative rows assert **existence**, with integrable total contraction, not a sign forced by the inequalities.

| Model | Additional conditions | Result |
|---|---|---|
| Full flat | Two-sided complete null geodesic; $\beta\ge0,F>0$ everywhere **or** $A\le9/11$ | Static (chart records); §3.2 extends the test through $2349/1183$ analytically; $2349/1183<c_{\rm flat}<2.48416$, improving $(2313/1171,2493/1001)$. |
| Full flat | Two-sided complete null geodesic, $\beta+9\alpha\le0$, absolutely integrable total contraction | Static by §3.1; no $F$ test. |
| Any spatial curvature | $\alpha\ge0$, **both inequalities in (3), also at $\alpha=0$**, no global sign needed | $Y\le0$ by I or algebraically at zero; open impossible, flat static with a two-sided complete null geodesic, round closed de Sitter with a line. |
| Unit closed, $\alpha\le0$ | Full round line or given strip of §4; $C\Xi<3$ and both $B$ limits zero, **or** $Q_H>0$ and both $B_H$ limits zero | Cosine; regular ends suffice for the limits, not generally the sign. |
| Unit closed, $\alpha<0,\beta>0$ | Full round line or given strip; regular ends; residual WEC and $\chi\le17/6$, **or** residual NEC, $A\le9/11$ and $\chi\le51/2$ | Cosine (§4, analytical, endpoints included). |
| Unit closed, $\alpha<0$, $C>0$ | Full round line, $F\ge1/2$ everywhere | Cosine (§4, analytical, no regular-end assumption). |
| Closed, $\alpha<0$ | Each $7\le\chi\le28$ | There exists a residual-DEC example with $f>F>0$ and negative average on a line; extendible hemisphere and, analytically, globally hyperbolic complete sphere. |
| Spatial wall, $(\alpha_{\rm wall},\beta_{\rm wall})=(-\alpha,-\beta)$ | Each preceding pair in closed notation | There exists a residual-NEC example with $f>F>0$ and negative average on a line; complete extension not globally hyperbolic. Not temporal FRW. |
| *[A01](anomaly-classification.md) (sibling)* | Unrestricted conformally flat chart model, residual NEC, no extra coupling/amplitude cap | Universal achronal ANEC holds **iff** $\alpha=\beta=0$; some witnesses are extendible or non-FRW. |
| *[A02](small-curvature.md) (sibling)* | Extendible non-FRW Cauchy chart, $\alpha<0$, $\beta>3\lvert\alpha\rvert/4$, arbitrary $c>0$ | Negative ANEC with $\lvert\alpha R\rvert,\lvert\beta\lambda\rvert\le c$ (amplitude only; this recipe fails [A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) for relative $R$ variation, not an FRW $Y$ test). |
| *[A04](open-vacuum-bounce.md) (sibling)* | Open FRW ($k=-1$), every $\alpha,\beta<0$, pure residual $-\Lambda g$ ($\Lambda=-3\beta/\alpha^2>0$) | Global bounce with Cauchy time and negative ANEC (outside free conformal-field $\beta>0$ sign). |

The last three rows locate distinct sibling results, not inputs to the proofs here. In particular the small-amplitude cut drops homogeneity; it does not evade §3.2 in a flat FRW chart. In A02, on the length $\sqrt{|\alpha|}$, the signed ratios $|\alpha|g^{-1}(dR,dR)/R^2$, $|\alpha|\Box R/R$ and the two corresponding transverse frame derivative ratios tend to **one** along its specified tail at every positive pulse amplitude. Absolute fixed-order derivatives can nevertheless be small. There is no preferred FRW $Y$ there, nor a failure theorem for other recipes. The growth and decay conditions on non-FRW conformal factors in the [separate analysis](non-frw-anec-counterexamples.md) are not automatic from amplitude control.

**Limits of this map.** In the negative-$\alpha$, negative-$\beta$ corner distinguish flat staticity with the end condition above (or bounded $H$) from the unbounded, nonintegrable case. Likewise for closed lines (6) settles that corner with its limits, not arbitrary irregular ends. For $\alpha<0,\beta>0$ the **regular** closed strip WEC exclusion in §4 strengthens the earlier $2.49$ to $17/6$; this is not an NEC-only exclusion. For WEC with $F>0$, the interval $(17/6,7)$ is not classified here. For $D=-\Lambda g$, $\Lambda>0$, [A03b](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25) reports computer-assisted enclosures at $7/2,18/5,15/4,19/5,4$; [A03c](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40) reports reruns and adds $69/20,17/5$, with [conservative floors](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L16) $F\ge0.325,0.385$ respectively. These are isolated rays, not an interval, a Lean result or an independent replay here. Beyond the finite recipes, [A03i](positive-coupling.md#61-beyond-the-finite-table-computer-assisted-not-a-lean-root) gives a separate computer-assisted varying-shape construction starting at $16573167/592000<28$; it has no common positive $F$ floor and fails amplitude smallness. Neither that continuation nor the [broader coefficient map](frw-anec-classification.md) is an extra A09b clause. No claim about stationary propulsion metrics is involved.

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

**Regular ends and a second test.** Suppose $v>0$ tends to zero at both ends with $H,Y,\dot Y$ bounded. Then $v$ vanishes at least linearly in endpoint distance in the sense $v=O(\mathrm{distance})$, so $vT$ is bounded even at a pole and $B,r\to0$. With $S_X=\sup X$, for $m>\sqrt{S_X}$ integrate $|(\arcsin(v/m))'|\le1$ from the nearer pole side and take $m\downarrow\sqrt{S_X}$. This gives $v^2(1+T^2)\le S_X$. Hence $|u|,|vT|\le\sqrt{S_X-v^2}$ and $\Xi\le6S_X$.

[A07j](../proofs/anec-m2-gh-7/Challenge.lean) allows any real $s_H$. Set $a_H=-\alpha\ge0$, $B_H=B+4a_Hs_H v^2W^2T$. Directly using $W'=TW-Y/v$ on positive profiles gives
$$
\begin{aligned}
B_H'&=N+2W^2 Q_H+4a_H(Y-s_HvWT)^2,\\
Q_H&=1-(2C-2a_Hs_H)v^2-(2C-2a_Hs_H(1-s_H))v^2T^2\\
&\quad +(4C/3+4a_Hs_H)vWT-CW^2/3.
\end{aligned}
$$
Thus $Q_H>0$ with both $B_H$ limits zero and global $N\ge0$ also suffices. Regular ends give these limits, not the sign.

**Regular-strip improvement (analytical).** Take $\alpha=-a_H<0$, $\beta>0$, global residual NEC, a positive smooth profile on the indicated strip with regular ends (on the full round model a line supplies the length restriction). Then **WEC through $\chi=17/6$**, or independently **$A\le9/11$ through $\chi=51/2$**, forces the full cosine. These inclusive bounds use a global equality case, not just pointwise algebra at a bounce. Compare the separate deductions in [R16 correctness §6](closed-frw-rigidity.review4.md) and [physics §6](closed-frw-rigidity.review5.md).

Indeed, $\arcsin(v/m)$ is 1-Lipschitz including the zero endpoints for each $m>\sqrt{S_X}$. Pass to the limit in the **two-point inequality**. If $X=S_X$ at $H=0$, the limiting angle there is $\pi/2$, requiring distance at least $\pi/2$ to each end. Thus the ends are the poles and the peak is at zero. The lower bound from the peak and upper bounds from the endpoints coincide at $\pi/2-|\eta|$ everywhere, proving the cosine.

On a noncosine every attained maximum therefore has $H\ne0$, $Y=0$ and $H\dot U=H\dot Y\le0$ by the first two derivatives of $X$. Otherwise maximize $X-\varepsilon\sqrt{1+t^2}$; cosmic time covers $\mathbb R$ by the endpoint Lipschitz estimate. Comparison with each fixed time gives $X\to S_X$, so maximizers escape compact sets. There $|\dot X|\le\varepsilon$, $\ddot X\le\varepsilon$, $v\to0$, $H^2\to S_X>0$. Hence $Y\to0$ and $\limsup H\dot U\le0$ since $\ddot X=2\dot H Y+2H\dot Y$ and $\dot H$ is bounded. In either case the Ricci eigenvalues give $3\beta S_X\le A$; with WEC, (2) also gives $0\le3S_X(1-\beta S_X)$, hence $\beta S_X\le1$.

For $\chi\le2$ use (6) directly. For $2<\chi<41/16$, $C\Xi\le6CS_X$ is at most $12(1-2/\chi)$ under WEC, or $4A(1-2/\chi)$ under the amplitude test, both strictly below three in their respective cases. This includes the older regular-strip WEC exclusion through $2.49$. For $\chi\ge41/16$ we have $C\ge9a_H/8$. At $s_H=1/2$ expand
$$
\begin{aligned}
Q_H={}&1-(2C-a_H/2)S_X+a_Hv^2/2\\
&+(4C/3-3a_H/2)[S_X-v^2(1+T^2)]\\
&+(2C/3+a_H)(S_X-X)+(C/3+a_H)W^2 .
\end{aligned}
$$
The second and third lines are nonnegative. The product $(2C-a_H/2)S_X=(4-17/(2\chi))\beta S_X$ is at most one through $17/6$ under WEC, or through $51/2$ when $\beta S_X\le3/11$. The term $a_Hv^2/2$ is strictly positive inside even at equality. This contradicts a noncosine by the shifted test. The exported A07j sufficient inequality in clause 5 is **strict** and uses both upper bounds, not this endpoint argument.

**Half-unit floor without regular ends (A09b.7, analytical).** On the whole cosmic axis take $k=1$, $\alpha=-a_H<0$, $C>0$, global $N\ge0$, $F\ge1/2$ and a line on the full round sphere. Then $v=h\cos\eta$ on the full strip. First, $F=1-CX+2a_HY$ gives $2a_HY\ge CX-1/2$. If $CX>1/2$ somewhere, orient time so $H\ge0$ there. Thereafter $\dot H=Y+v^2>0$ and $\dot X=2HY\ge0$ maintain the strict excess, so $\dot H$ has a positive lower bound, eventually $\dot H\ge CH^2/(4a_H)$. Finite-time blowup is impossible. Hence $CS_X\le1/2$ and $Y\ge-1/(4a_H)$.

The line gives $L\le\pi$. Bounded $X$ makes $v$ Lipschitz; both limits are zero by infinite cosmic time, and $vT$ stays bounded. The arcsine estimate still gives $\Xi\le6S_X$, so (6) gives $B'\ge4a_HY^2$. We cannot assume $r\to0$. Instead $B=-2a_Hr+O(v)$ from the displayed formula for $B$. If $B<0$ anywhere, monotonicity gives $r\ge c_r>0$ sufficiently near the left end. There
$$
(Y/v^4)'=r/v^6.
$$
Integrate from $\eta$ to a fixed nearby interior point. On the initial length $v(\eta)/(2\sqrt{S_X})$ one has $v\le2v(\eta)$, so the integral is at least a positive constant times $v(\eta)^{-5}$. It follows that $Y(\eta)\le O(v(\eta)^4)-\mathrm{const}/v(\eta)$, contradicting the lower bound. Reflection $\eta\mapsto-\eta$ reverses $B$, ruling out $B>0$ as well. Thus $B=0$, $Y=0$, and the zero endpoint limits force the full cosine. This is a floor test, not a consequence of mere positivity or a certificate for other chart domains.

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

The spatial comparison matters because both the causal boundary and the energy conditions change. The Einstein–scalar sign correspondence is already explicit in [9]. The AdS-sliced calculation [10] includes an interval-dependent Casimir term and excludes the finite curvature-square addition; our fixed law does not determine such boundary data. The spatial monotonicity argument [11] removes the derivative anomaly rather than retaining it as in (1).

**Spatial mirror.** Use $ds^2+b(s)^2y^{-2}(-d\tau^2+dy^2+dz_m^2)$, $y>0$, $b(s)=a(s)$, reversing both coefficients. To reproduce the signs for either normal write $g=\epsilon\,dn^2+a(n)^2\gamma_{-\epsilon k}$ with $\epsilon=-1,+1$ and coefficients $(-\epsilon\alpha,-\epsilon\beta)$. Dots here differentiate the common profile in $n=t$ or $s$. From $\Gamma^n_{ij}=-\epsilon H g_{ij}$, $\Gamma^i_{nj}=H\delta^i_j$ the mixed Ricci entries are $-3\epsilon(X+Y),-\epsilon(3X+Y)$, $R=-6\epsilon U$, $\mu=-\epsilon X/2$. The mixed Hessian entries of $R$ are $-6\ddot U,-6H\dot U$. For each Ricci/Hessian pair $(\lambda,m_R)$ form
$$
\lambda-R/2-\epsilon\left[\tfrac\alpha6(2m_R-2\Box R+R^2/2-2R\lambda)+\beta(\lambda^2-2R\lambda/3-\operatorname{tr}(\mathrm{Ric}^2)/2+R^2/4)\right],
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
D_j=|\alpha|^{j/2}\|\partial_n^jY\|_\infty/\|Y\|_\infty,\quad n=t\ \text{or}\ s,\quad j=1,2.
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
* $q^4$ times each of $\widehat N/e-10^{-6}$, $\widehat\rho-19/10$, $2\widehat\rho-\widehat N-3$, $\widehat\rho-\widehat N$. Cancel $e$ exactly first: the numerator of $\widehat N$ vanishes at $1$.

For replication, expand each polynomial after substitution $\xi=(i+y)/8$ as $\sum_{j=0}^d c_j y^j$; for $k_B=0,\ldots,d$ test $\sum_{j=0}^{k_B}c_j\binom{k_B}j/\binom dj\ge0$ with rational arithmetic. The Bernstein basis is nonnegative and sums to one. For strict opposite endpoints evaluate $F,2b_*\widehat X$ at $\xi=27/100$ and $b_*L_n$ at zero. For the two strict derivative thresholds $d_1^*,d_2^*$ in the table, test $u_*\xi J_q^2>(d_1^*m_Y)^2$ at $4/25$ and $u_*|J_q(0)|>d_2^*m_Y$ with $P_q=\widehat Y$. Here $m_Y>0$ by substitution, and the two-sided test above gives $\|Y\|_\infty=\sigma^2m_Y$. All comparisons are affine in the paired couplings, including the squared test; independent rectangular bounds would not suffice. As a check on rounding, the last original endpoint gives $D_2\ge u_*|J_q(0)|/m_Y\simeq0.15054$, not a measured maximum. Thus neither set meets a half-unit floor or the joint test. No result about other examples follows.

For the five $q_\xi$ the largest Bernstein coefficients on $[0,1]$ in row order are $-945/2,-407,-661/2,-1603/3,-558$. Thus the minima of $q$ on the **closed polynomial interval** are $379,522,639,269,262$ at one. We need only the displayed sufficient margins on the other cleared polynomials; these checks do not recover the optimizing search.

For static flat space $A=D_1=D_2=0,F=1$. Closed cosine and flat exponential have $A=h^2\max(12|\alpha|,3|\beta|)$, $F=1-(4\alpha+2\beta)h^2$, zero variation and vanishing total null contraction. The flat $F=0$ and $8/3$ witnesses respectively have $A=3,8/3$ and $\inf F=0,-8/9$. Differentiating their squared hyperbolic secants gives $(D_1,D_2)=(4/(3\sqrt3),2)$ and $(4/(3\sqrt6),1)$. The original non-power bounce at reference coefficients has $2.4929<A<2.493$, $\inf F=F(1)=-241/320$ in the $y_b$ variable, and $\|Y\|_\infty=g_b(0)$. Testing $y_b=1/4$ and zero gives $D_1^2\ge\alpha[g_b(1/4)g_b'(1/4)/g_b(0)]^2>0.34$ and $D_2\ge2\alpha|g_b(0)g_b'(0)|=1.2138885$. None passes the joint test. All these full flat bounces have $a\ge1$, so the continuation and Cauchy arguments of §4.2 apply.

For all three speed rows of §3.2, $-3<g_b'<-1$ and $E_b>L_b$ give $\inf F=1-\lambda_b(4L_b+2E_b)$ at the limiting ends, not a finite-time minimum. In row order the subtracted factors before scaling are $1.753125,1.751371875,1.77436$. The denominator of $D_j$ is $h^2 g_b(0)$. Testing at $y_b=1/4$ gives $D_1^2\ge\lambda_b L_b[g_b(1/4)g_b'(1/4)/g_b(0)]^2>0.32\lambda_b$. At zero, $D_2\ge2\lambda_b L_b g_b(0)|g_b'(0)|$, namely $\lambda_b$ times $1.2138885,1.2126746115,1.1600115048$. The larger $\beta$ scale worsens both. No scaled or modified comparator passes either the amplitude or variation cut.

The cut $H=t$ has $A=9/4$, $\inf F=1/4$ and constant $Y$; both affine ends are finite, and although the metric extends by the same formula, $F=1/2-t^2$ eventually loses its sign. In contrast, $H=-t^3$ has $\inf F=1$ but unbounded curvature and undefined relative norms. Zero-coefficient controls have $F=1$, $A=0$ and no active derivative length. They do not supply small, slow negative lines with residual NEC.

### 5.2. Tensor tests and realization

For type I with density $e_T$ and pressures $p_i$, NEC requires $e_T+p_i\ge0$, WEC adds $e_T\ge0$, DEC requires $e_T\ge|p_i|$, SEC adds $e_T+\sum_i p_i\ge0$ to NEC. Entries are global in **NEC/WEC/DEC/SEC** order: 1 holds, 0 fails somewhere, ? unestablished. Write $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$ for a positive multiple of $-dg$.

| Geometry | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat | 1111 | 1111 | 1111 |
| Cosine or exponential, rate magnitude $h>0$ | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein static comparison (§5.3), $d_s=(\alpha+\beta)/a^2$ | 1111 | $([2d_s\le1],[2d_s\le1],[2d_s\le1],[d_s\le0])$ | four copies of $[d_s\ge0]$ |
| Both flat cosh powers and all non-power rows (including rescalings) of §3.2 | 0000 | 1110 | 0000 |
| §3.1, $a=\cosh t$ at zero coefficients | 0000 | 0000 | 1111 |
| All five closed rows | 0000 | 1110 | 0000 |
| Their spatial mirrors | 0000 | 1001 | 0000 |
| §2, $H=t$ on its short interval | 0000 | 1101 | 0000 |
| §2, $H=-t^3$ | 1100 | 0000 | 0000 |
| §2, $H=2+\sin t$ | 0000 | 0000 | 1111 |
| Smooth FRW under I alone, whole cosmic axis | 11?? | ???? | ???? |

On de Sitter $D=-3h^2(1-\beta h^2)g$, $T^Q=-3\beta h^4g$. A negative total integral gives $G_{ll}<0$ somewhere, and there $T^Q_{ll}=G_{ll}-D_{ll}\le G_{ll}<0$ under residual NEC. This compares contractions, not tensor norms. In the closed rows $N\to0$, $\rho\to3\sigma^2(1-b_*)>0$, so SEC fails despite $\rho-p=2\rho-N\ge3\sigma^2$. Mirror density is $p$, pressures $(\rho,-p,-p)$; the density becomes negative but the SEC sum is $\rho-p$. In the non-power rows $r_b\ge g_bw_b$ gives DEC, and $N\to0$ with positive density excludes SEC. The zero-coefficient $\cosh$ and sinusoidal controls have $G=D$ failing NEC and $T^Q=0$.

**Why WEC is guaranteed in the last row.** Part I gives $-2Y\ge0$; §3 also excludes $k<0$, so $G_{tt}=3X\ge0$. This uses a whole-axis FRW metric, not just a local sign or a tensor conclusion in Lean. For $H=-t^3$ the total density and null sum are $3t^6,6t^2$; DEC fails near zero, SEC at large times, residual NEC fails at zero and local-term NEC at one. Conversely Minkowski passes every test. Thus the last row's question marks denote genuine variation, not universal violations. Separately, on the $H=t$ cut, $\rho=3/4-3t^2/2$, $N=1$, so $2\rho<N$ near the cuts but $3N-2\rho>0$. Unspecified quantum states have **unknown** NEC/WEC/DEC/SEC, not the entries for the prescribed $T^Q$.

**Profile-by-profile realization.** In absorbed units a canonical minimal scalar has tensor $d\phi\otimes d\phi-g[(\nabla\phi)^2/2+V(\phi)]$. On the five closed profiles set $\dot\phi=\sqrt N$, $V(\phi(t))=\rho-N/2$. Strict $N\ge10^{-6}\sigma^2(1-\xi)>0$ at finite time makes this single valued. Conservation yields $\ddot\phi+3H\dot\phi+dV/d\phi=0$. Through the finite field endpoints, $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ is positive analytic in $\xi=\sin^2 z$; extend **this derivative** and the potential values periodically in $z$. The derivative is bounded below by $10^{-3}$, so its primitive is a globally invertible field coordinate, not a periodic field. For the wall take the same normal derivative and potential $-V$, giving $D_{ss}=\rho,D_{ij}=-p g_{ij}$ and $\Box\phi=d(-V)/d\phi$. For all non-power flat rows put $H=h\sin z_b$, $P_{b,0}=g_b(y_b)/(1-y_b)$ with the removable factor cancelled. Then $d\phi/dz_b=\sqrt{2w_b/P_{b,0}}$ and $V=h^2(r_b-g_bw_b)$ extend by the same argument. Constant cosmological stresses need only constant fields and potentials. The physical variables are $\Phi=\phi/\sqrt{8\pi G_{\rm N}}$ and $V_{\rm phys}=V/(8\pi G_{\rm N})$. These are separate classical potentials, not one preassigned theory or a realization of $T^Q$.

### 5.3. Scheme before scale

**Action and trace.** Restore $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$; multiply physical stresses by $8\pi G_{\rm N}$. Thus $\alpha,\beta$ have dimensions of length squared. The traces of $H^{(1)},H^{(3)}$ are $-6\Box R,E_4/2$, respectively, so in conformal flatness
$$
\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2,\qquad
E_4=2R^2/3-2R_{ab}R^{ab}=24X(X+Y)\quad\text{on FRW}.\tag{8}
$$
For compactly supported inverse-metric variations, put $I_2=\int\sqrt{-g}R^2\,d^4x$. Integrating the two derivative terms in $\delta R$ by parts gives
$$
\frac1{\sqrt{-g}}\frac{\delta I_2}{\delta g^{ab}}
=2RR_{ab}-\tfrac12g_{ab}R^2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}.\tag{9}
$$
This is minus the first tensor of [14, (2.13a)], **not** its stress normalization. With $T^{\rm phys}_{ab}=-2(\delta S_{\rm matter}/\delta g^{ab})/\sqrt{-g}$, adding the **full** $\kappa I_2$ to the Lorentzian matter action gives
$$
\Delta T^{\rm phys}=2\kappa H^{(1)},\qquad
-\Delta\alpha/6=16\pi G_{\rm N}\kappa,\qquad
\boxed{\Delta\alpha=-96\pi G_{\rm N}\kappa},\qquad \Delta\beta=0.\tag{10}
$$
Independently, $\delta g_{ab}=2\omega_c g_{ab}$ gives $\delta R=-2\omega_c R-6\Box\omega_c$ and $\delta(\kappa I_2)=-12\kappa\int\sqrt{-g}\,\omega_c\Box R\,d^4x$, the same physical trace shift. A mere change of subtraction requires the compensating gravitational adjustment to keep the net equation fixed. Changing the local coefficient at fixed other couplings changes the law.

**Counts and scales.** The trace $-a_E E_4+d_E\Box R$ in [12] gives $8\pi G_{\rm N}(d_E,2a_E)$ before a finite shift. In the two prescriptions of [13–14],
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+3n_M+\nu_v n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0),\qquad
\nu_v=-18\ \text{or}\ +12.\tag{11}
$$
Here $n_M/2$ is the equivalent Dirac count. [13] distinguishes point splitting or zeta regularization ($-18$) from dimensional regularization ($+12$); its Euclidean counterterm parameter is not $\kappa$. One unshifted scalar gives equal positive entries. No nonempty list with nonnegative counts gives the mirror's negative $\beta$. For $m_c$ copies of either list below, changing from the second pair to the first needs $\Delta\alpha=-m_c\ell_P^2/(12\pi)$, i.e. $\kappa=m_c/(1152\pi^2)$ in (10).

| Per-copy $(n_s,n_M,n_v)$ | Numerators $-18$ / $+12$ | $\chi$ after matching | $K,u_*$ | $m_c H_\infty^2\ell_P^2$ | $m_c R(0)\ell_P^2$ |
|---|---|---|---|---:|---:|
| $(12,0,1)$ | $(-6,74)/(24,74)$ | $37/3$ | $680,2044287/98150000$ | $3.9260$ | $113.1314$ |
| $(8,0,1)$ | $(-10,70)/(20,70)$ | $7$ | $616,0.03282$ | $3.7119$ | $129.0690$ |

The last two columns are rounded evaluations, not extrema. With $d_c=6,10$ the absolute first numerator, respectively,
$$
H_\infty^2\ell_P^2=\sigma^2\ell_P^2=\frac{360\pi u_*}{d_c m_c},\qquad
R(0)\ell_P^2=6[1-2q_1/1000+(1000/K)^2]\sigma^2\ell_P^2.\tag{12}
$$
One copy is super-Planckian on these measures. Even reducing the central scalar below one in Planck units requires at least 114 and 130 copies respectively. Multiplicity changes none of $A,D_j,F$ at fixed shape. Positivity of $F$ is not a perturbative kinetic or stability test.

**Which coefficients are sampled?** Without a finite shift, $+12$ never gives $\alpha<0$ for nonnegative counts. For $-18$ with $\alpha<0$ we need vectors, and $\chi\ge62n_v/(18n_v)=31/9>17/6$. Thus the regular-strip WEC exclusion alone rules out **none** of these unshifted negative-$\alpha$ lists. The half-floor theorem imposes a different condition. A freely chosen finite term need not respect the ratio bound.

For the flat $2/3$ power and first two speed rows, $\beta/\alpha=9/4$ matches $(28,0,1)$ with $+12$ or $(82,0,1)$ with $-18$, giving numerators $(40,90)$ or $(64,144)$. For the first list $\alpha=m_c\ell_P^2/(9\pi)$. Thus $m_c\ell_P^2(H_\infty^2,\sup R)$ is $(2\pi,24\pi)$ for the power and has first coordinate $297\pi\lambda_b/160$ and second in $9\pi\lambda_b(2.4929,2.493)$ for the original speed. For either modified row with positive first numerator $d_f$ per copy,
$$
m_c h^2\ell_P^2=360\pi\lambda_b L_b/d_f,\qquad
12m_c h^2\ell_P^2\le m_c\ell_P^2\sup R<360\pi\lambda_b\,3E_bg_b(0)/d_f .
$$
The lower bound is the tail; the upper is the scalar test in §3.2. For the final row, $E_b/L_b=23727/10316$ matches, for example, $(354868,0,13411)$ with $+12$ or $(1066678,0,13411)$ with $-18$, giving $m_c h^2\ell_P^2=(0.000144,0.00009)\pi\lambda_b$, respectively. No nonempty list realizes the $F=0$ power's $\beta=0$. These are coefficient matches, not state constructions or evidence for a large-species approximation.

**Closed vacuum comparison.** [14, (2.13a,b), (4.1)–(4.3)] uses the same first tensor and the **opposite** third tensor with a compensating plus sign. Thus its closed Robertson–Walker conformal-vacuum formula, without its separately displayed classical radiation, agrees at the **tensor** level with our $+12$ law after absorption. For the two lists, matching to $-18$ requires (10) on the full vacuum tensor and consistently fixed net gravitational couplings. The trace alone would not select this comparison. For example on the Einstein static universe $Y=-X=-a^{-2}$, so $T^Q_{tt}=3(\alpha+\beta)/a^4$. Per vector that is 132 versus 222 in units $\ell_P^2/(360\pi a^4)$. Holding the first vacuum number fixed while replacing the local term would produce a spurious $-90$ offset; shifting both leaves their difference unchanged. In [13] after (2.16) the vacuum integration constant is $\alpha_{\rm HHR}/2$ in that convention, not universally zero. No independent global state construction, restriction to the chart, fluctuation estimate or wall boundary prescription follows.

**Same tensor, different branch test.** For the full cosine $a=\cosh(ht)/h$, $X=h^2$, $Y=0$ and $H^{(1)}=0$. With $D=-\Lambda g$ this gives $3h^2(1-\beta h^2)=\Lambda$. In [14, (4.4)–(4.6b) and the next paragraph], their constant $H$ is our $h$, not $\dot a/a$, and $\beta=8\pi G_{\rm N}\beta_q$ in restored units. At positive $\beta$ with real roots, $h^2=(1\pm\sqrt{1-4\beta\Lambda/3})/(2\beta)$. They reject the plus branch because it diverges as $\beta_q\to0$ at fixed source. The minus branch tends to $\Lambda/3$. Neither this selection nor an expansion in the coefficients is imposed on our profiles. In particular $F>0$ tests a coefficient, not that limit.

For the static comparison the model is traceless radiation, and the residual has $(\rho,p)=a^{-2}(3-3d_s,-1-d_s)$, giving the tests in §5.2. Here $A=a^{-2}\max(6|\alpha|,2|\beta|)$, $D_j=0$ and $F=1-2d_s$. A large radius permits joint smallness, but $Y<0$ and a full-sphere null geodesic loses achronality beyond the antipode.

**Transfer at fixed closed geometry ([A03h](positive-coupling.md#64-vacuum-normalization-is-not-an-extra-radiation-budget), analytical).** A homogeneous isotropic conserved difference at fixed trace has pressure one third its density, hence density $C_r/a^4$. Conservation is exact since $\partial_t(C_r/a^4)=-4HC_r/a^4$. With unit round slices $a$ has length and $C_r$ has length squared; with dimensionless flat $a(0)=1$, $C_r$ has inverse length squared. Assigning it to the model **instead of** the residual changes the split, not $G$ or $\mathcal I$:
$$
\rho_r=\rho-C_r/a^4,\quad N_r=N-4C_r/(3a^4),\quad
N_r\ge0\ \text{everywhere}\ \Longleftrightarrow\
C_r\le C_*=\tfrac34\inf_t a^4N.\tag{13}
$$
For $C_r\ge0$, $N_r\ge0$ implies $N\ge0$, so the fixed-law exclusions with unchanged geometric premises still apply. For $C_r<0$ this implication fails: the shift **adds** to the residual null sum, and trace matching cannot restore it. The negative radiation alone fails all four tests; see the signed example below. A positive transfer satisfies all four energy conditions itself and immediately destroys residual NEC on a cosine. On the five noncosines, $\gamma_r=C_r\sigma^2$ gives
$$
N_r/\sigma^2\ge10^{-6}e-\tfrac43\gamma_r(1001/615)^4e^2\qquad(\gamma_r\ge0).\tag{14}
$$
Thus $0\le\gamma_r\le10^{-7}$ preserves strict finite-time NEC and the positive endpoint quotient $N_r/e$; the bounce requires $\gamma_r\le(3/4)\widehat N(0)(K/1000)^4<0.004358$ by all ten paired endpoints and affinity. In particular $0.005$ fails throughout. For any allowed nonnegative transfer, $p_r=p-C_r/(3a^4)\le0$ by §5.1, so residual NEC implies DEC. SEC still fails in the tails; $G$ and the changed model still fail all four by the null comparison. Above threshold the residual fails all four. Reconstructing a new potential for a strictly positive changed sum does **not** preserve a preassigned matter theory.

The threshold itself need not interpolate. For reproducibility set $P_r=q^4\widehat N/e$, a polynomial. Test $10^6 C_*/\beta\ge j_r$ by nonnegativity on $[0,1]$ of
$$
3\cdot10^6 K^4 P_r-4j_r b_* e q^8.\tag{15}
$$
For an absolute bound on $10^9\sigma^2 C_*$ replace $10^6$ by $10^9$ and $b_*$ by one. The following checks use §5.1's Bernstein conversion on equal dyadic cells, with positive coefficients for lower tests and strict negative values at the specified upper-test points.

* In §4.1 row order the **endpoint** floors in parts per million of $\beta$ are $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$. Depth seven suffices. For each floor plus one test $\xi=0$, except at the left endpoints of rows two and three use $117/1024$ and $83/1024$ respectively. Thus $0.4\%$ works throughout four rows, whereas $0.39\%$ fails at the bounce throughout the $K=616$ row, including its side of the seam.
* For the **interpolated** maximum, weight the two endpoint *pointwise fractions* by $1-w_r,w_r$. If the right endpoint has coupling-pair weight $\theta_r$, then $w_r=\theta_r b_{\rm right}/b_*$, not generally $\theta_r$. With $K=760$, $w_r=7381/10000$ ($\chi=1400000/77857$), (15) passes at $8875$ at depth seven. At this weight the ceilings at $\xi=0$ and $2113/20000$ are below $8876$ by direct substitution. The former decreases with $w_r$ and the latter increases, bounding the right and left parts respectively. In every other row both endpoints are below $8876$ at zero except row three, where $83/1024$ works for both. Thus the largest fraction across the five recipes lies strictly between **0.8875% and 0.8876%**, above every endpoint value.
* In absolute units $804467<10^9\min(\sigma^2 C_*)<804468$ and $2853624<10^9\max(\sigma^2 C_*)<2853625$. For the lower tests use all endpoints at depth three and the third row's left endpoint at depth twelve, respectively. For the upper tests use the fourth row's right center, then both endpoints in each row at $\xi=0,2113/20000,203331/2500000,0,0$ respectively. Affinity of each cleared test at fixed threshold covers the intervening pairs.

These [A03h.2–3 comparisons](../../logs/20261228T070002Z.md#exact-check) concern only the five recipes, not optimization over geometries or radiation actually available in a state. The quotient in (13) for the threshold grows without bound in the tails here since $\widehat N/e$ has a positive limit. At the threshold we do not assume a strictly monotone reconstructing scalar.

**Flat tolerance depends on the tail.** For the two zero-sum powers any positive transfer fails immediately. In the original speed row, including its rescaling, $N$ decays with exponential rate $2hP_{b,0}(1)=4.486h$ versus $4h$ for $a^{-4}$: the simple zeros and $w_b(1)>0$ give $C_*=0$. In both modified rows $P_{b,0}(1)=2$ instead. With $J_r=a^4(1-y_b)$, separation on either half of the symmetric bounce gives
$$
\log J_r=\int_0^{y_b}\frac{2/P_{b,0}(q_b)-1}{1-q_b}\,dq_b .
$$
The integrand extends analytically. Where $P_{b,0}\ge2$, $P_{b,0}'\ge-4.86$ bounds it below by $-2.43$; elsewhere it is nonnegative. Hence $J_r\ge\mathrm e^{-2.43}>1/12$ (sum the exponential through degree eight and bound the tail from degree nine by a geometric series of ratio $2.43/10$). At **reference coefficients**, $Na^4/h^2=2P_{b,0}w_bJ_r$ exceeds $1/100000$ and $1/160000$ respectively. Thus $0\le C_r/h^2\le3/400000$ and $0\le C_r/h^2\le3/640000$, respectively, suffice for strict NEC. DEC survives since $\rho-N/2$ loses only $C_r/(3a^4)$ against a margin $>h^2$. The changed residual is 1110 by the positive tail density, the total and changed model 0000 by negative total null sum. The scaled last row also has a positive allowance by compact positivity of its new $w_b$ and $J_r$, **not** the same numerical guarantee by this argument. At the indicated strict bounds, replacing $w_b$ by $w_b-2C_r/(3h^2P_{b,0}J_r)$ and $r_b$ by $r_b-C_r/(h^2a^4)$ preserves the periodic scalar construction. This changes the residual potential, not just its name.

**Signed closed test (analytical, different split).** Here is an explicit failure of the implication from changed NEC to original NEC, including the [pointwise and averaged distinction](../../logs/20261228T150002Z.md#L55). On the full round strip $|\eta|<\pi/2$ set $x_c=\cos^2\eta$, $l_c=1+\delta_c x_c^2$, $v=h\cos\eta\,l_c$, $0<\delta_c\le10^{-3}$, and take $C_r<0$. The simple endpoint zeros give both divergent cosmic and affine tails. Every open-strip null arc has length below $\pi$, so remains minimizing. The positive lower bound on $a$ gives the full Cauchy, geodesic completeness and smooth inextendibility arguments of §4.2. With $W=-4h\delta_c\sin\eta\,x_c^2$, the boundary products vanish and
$$
\mathcal I=-2\int W^2d\eta=-7\pi\delta_c^2 h^2/8.
$$
Here $\int(\cos^8\eta-\cos^{10}\eta)d\eta=7\pi/256$; bounded $Y$ gives absolute convergence. At $\alpha=\beta=0$ the changed residual integral is $\mathcal I+4|C_r|h^4\int x_c^2l_c^4d\eta/3$. Its zero occurs at $|C_r|h^2=21\pi\delta_c^2/(32\int x_c^2l_c^4d\eta)\le7\delta_c^2/4$. Pointwise NEC instead needs $|C_r|h^2\ge6\delta_c/(1+\delta_c)^3$ as shown below. Thus $2\delta_c^2$ for this product gives positive integral but failed NEC.

Fix now arbitrary real $\alpha,\beta$ and any $C_r<0$, with $h^2\max(|\alpha|,|\beta|,|C_r|,\ell_P^2)\le10^{-6}$. Bars divide by $h^2$. Using $H=h\sin\eta(1+5\delta_c x_c^2)$ and writing $\partial_c=d/dx_c$, one obtains
$$
\begin{aligned}
\bar X&=1+(10-8x_c)\delta_c x_c^2+(25-24x_c)\delta_c^2 x_c^4,\\
\bar Y&=4\delta_c x_c^2l_c(6x_c-5),\qquad \bar U=2\bar X+\bar Y,\\
Z_c&=\frac{4x_c(1-x_c)\partial_c J_c+(2-4x_c)J_c}{\delta_c x_c^2},\qquad J_c=x_c l_c^2\partial_c\bar U .
\end{aligned}
$$
Indeed $r'=(v^2U')'=h^4\delta_c x_c^2 Z_c$ in conformal time. The quotient cancels exactly. Set $T_c=l_c(6x_c-5)$, $T_a=-2\bar U T_c-Z_c/4$, $T_b=-2\bar X T_c$. Then (2), (13) give
$$
N_r\ge0\ \text{everywhere}\quad\Longleftrightarrow\quad
|C_r|h^2\ge 6\delta_c\sup_{0<x_c\le1}\frac{T_c+\alpha h^2 T_a+\beta h^2 T_b}{l_c^4} .
$$
For a reproducible monotonicity check, sum absolute power coefficients of $x_c^i\delta_c^j$ weighted by $10^{-3j}$. For $\mathcal D_c T=l_c\partial_c T-4(\partial_c l_c)T$ these sums for $\mathcal D_c T_c-6,\mathcal D_c T_a,\mathcal D_c T_b$ are below $0.055,308,14$. Thus the quotient increases. Since $Z_c(1)=-48(1+\delta_c)^2$, the right side equals
$$
\frac{6\delta_c}{(1+\delta_c)^3}
[1-Ch^2(1+\delta_c)^2+4\alpha h^2(3-2\delta_c)(1+\delta_c)] .
$$
At zero coefficients the same formula needs no scale restriction. For the general small-scale products choose $\delta_c=|C_r|h^2/12$. The bracket differs from one by less than $0.00002$, so $N_r>0$ at finite time, whereas $N<0$ at the center.

For this choice the same coefficient sums for $\bar X,\bar Y,\bar U,Z_c,H\dot U/h^4$ are below $1.019,0.045,2.009,728,0.097$; the last polynomial is $-2x_c(1-x_c)l_c(1+5\delta_c x_c^2)\partial_c\bar U$. With $\bar X\ge1$, (2) and (13) give $\rho_r>2.99h^2$, $N_r<0.1h^2$, $\inf F\ge0.999993$ and $A<1.3\times10^{-5}$. In units $4\delta_c h^2$, $Y$ has norm at least one at the center. Differentiating $6\cos^6\eta-5\cos^4\eta+\delta_c(6\cos^{10}\eta-5\cos^8\eta)$ bounds its first two conformal derivatives by $57,300$. Since $\partial_t=v\partial_\eta$, on either active length $L_c=\sqrt{|\alpha|},\sqrt{|\beta|}$ the ratios are at most $58hL_c,360(hL_c)^2$. Both pass the joint test and tend to zero at fixed coefficients as $h\downarrow0$.

Thus $G,D$ and the **changed model** are each 0000 at the level of global tests, the changed residual 1110. The original $T^Q$ depends on coefficients (1111 at zero coefficients, ???? in general). In the zero-coefficient average-only control, $G=D$, changed residual and changed model each fail NEC somewhere, hence are 0000; $A=0$, $F=1$ and both derivative scales are inactive. The original global residual premise fails even when the half-floor and smallness tests hold. This is not an available state by trace matching: **if** the reference on the static cylinder is a ground state and the integrated difference equals the Hamiltonian expectation above its ground energy in that same prescription, a homogeneous negative difference contradicts the lower bound. Neither identification follows from conservation. No negative-radiation state or fixed-law exception is claimed.

**Order and source restrictions.** At $\beta=0$ the action function $\mathcal L(R)=R-\alpha R^2/6$ has derivative $f$ and $\operatorname{tr}D=-R-\alpha\Box R$. For $\alpha\ne0$ the operator has mass parameter squared $-1/\alpha$ **with trace source fixed**, not an independent spectrum for arbitrary residuals. [17] uses a Jordan-frame Hessian and separate inequalities, with opposite displayed flat scalar sign; I needs no separate Hessian sign. Positive $R$ does not imply $Y>0$. Deleting $\alpha$ on the unchanged closed profiles gives $F(0)=1-2b_*(1000/K)^2<0$ by the endpoint pairs. This is **not** order reduction: [14–15] substitute lower-order dynamics. In [15, after (3.5)] the closed radiation reference already absorbs a vacuum contribution of order $\hbar$; it cannot simply be identified with **additional** radiation in [14]. Moreover [15, (3.8)] divides by nonzero $\dot a$, not available at the turn. We use no numerical correction from the differing forcing signs in the preprint's (3.12) and (3.14); [journal equivalence](https://doi.org/10.1103/PhysRevD.47.1339) is unchecked.

Simon [18–20] distinguishes small corrections from solving a truncated equation without branch selection. At the level of [20, (9)] the derivative bracket equals $2H\dot U-YU$, the last square $X^2$, so dividing our density equation with $D=-\Lambda g$ by three gives $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ in his coefficient notation. His unreduced closed branch (10) at $\Lambda=0$ has $h^2=1/\beta$; his **perturbatively expandable, matterless** reduction (32)–(38) gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, hence no such branch at zero $\Lambda$. Our reconstructed scalars do not meet that matter hypothesis, and $\sigma^2=u_*/|\alpha|$ diverges at fixed shape as coefficients go to zero. Neither a regular perturbation of a fixed history nor semiclassical self-consistency well below Planck curvature [16] follows.

**Why this identifies only [20, (9)].** On a unit static cylinder, $R=6$, $R_{ab}R^{ab}=12$, and all time curvatures and curvature derivatives vanish. The printed tensors [20, p. 1954, (3)–(5)] have $tt$ entries $-18,-6,+3$. Their (6)–(7) divided by three therefore give $1-\Lambda/3-6\alpha_S-2\beta_S+\gamma_S$ on the left, while (9) gives $1-\Lambda/3-6\alpha_S-6\beta_S+\gamma_S$. This off-shell discrepancy in the second coefficient is not an overall sign. Also the expanded second tensor in [20, (4)] and [15, v1 p. 7 (2.4)] has a single final curvature contraction. Its trace in our convention is $R_{ab}R^{ab}-2\Box R$, not the $-2\Box R$ implied by the conformally flat one-third identity stated after [15, (2.4)]. The ratio of true variations follows because $R_{ab}R^{ab}-R^2/3$ is half the Weyl square minus half the Euler density, with vanishing compactly supported first variation there. We use the expanded first tensor and (9) **of this paper** for the action sign. No full variational dictionary, journal correction or derivation of all field equations by differentiating a single constraint at a static point is inferred. The derivative bracket vanishes on de Sitter, so this issue does not change the branch comparison made from [20, (9)] itself.

### 5.4. Geometric comparisons and primary sources

**Direct flat argument.** For smooth full flat $\mathbb R^3$ slices on the whole cosmic axis, $\beta=0$, **global** $f>0,N\ge0$ and one two-sided complete nonzero null geodesic, all null geodesics are complete by the common affine primitive, and straight conformal lines are achronal. Set $\psi=-\log f$. At synthetic dimension five, $\mathrm{Ric}^5_\psi(l,l)=R_{ll}-\nabla^2 f(l,l)/f=D_{ll}/f\ge0$. For nonzero $\beta$ add $2\beta X R_{ll}/f$ to the last expression; it has no fixed sign. The printed hypothesis in [1] does not require weighted completeness at $5>4$, but the next paragraph and the conformal proof raise precisely this issue. The proof step would use divergence of $\int f\,d\ell$ at both ends, not supplied by positivity alone. We do not rely on that reading. With $\theta=2H/a$, $v_f=\partial_\ell\log f$, $Z_f=\theta+v_f$ as in [2], (1) gives
$$
 \partial_\ell Z_f=-N/(a^2 f)-\theta^2/2-v_f^2\le-Z_f^2/3.
$$
Indeed $3(\theta^2/2+v_f^2)-Z_f^2=(\theta-2v_f)^2/2$. A negative value persists to the future and $1/Z_f$ increases at least at rate $1/3$, impossible there; a positive value fails to the past. Thus $Z_f=0$, then $\theta=v_f=0$. This needs no floor or weighted completeness. It is neither (5) nor a proof of I from the weaker signs (3).

**Numbered references and scope.** Equation and theorem locations refer to the linked versions; page numbers for preprints count PDF pages.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), pp. 2, 4, 15–16, 20, (1.1), Theorem 1.6(i) and following paragraph, (4.5), Lemma 4.2(2) at (4.7), proof before (5.4): their weight function is our $\psi$.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15, (25)–(26) and following null contraction: horizon entropy expansion with positive derivative of the action and matter NEC.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), pp. 4–5, (2.6), Theorem 1, (3.4)–(3.5): complete flat/open slices, both affine tails, total Einstein integral with boundary term and independent endpoints, not a residual sign.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), p. 11, §VI Theorem 1: Bianchi I null convergence along the complete generator **and** some transverse direction in the momentum kernel at each time. Isotropy supplies both after I, not from residual NEC alone.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3), p. 16, §5.2, Fig. 6: square de Sitter versus tall spherical diagrams.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2), p. 11, Corollary 1: global hyperbolicity, compact Cauchy surface, null completeness, geometric convergence and null genericity; de Sitter fails genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1), p. 3, Theorem 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line joining conformal infinities; conclusion an **open subset** of de Sitter containing a Cauchy surface.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), p. 6, Theorem 1: connected complete zero-null-curvature base, bounded logarithm of class $C^2$ (here $\log(\cos\eta/v)$ on the full strip) and rescaled geometric convergence imply constant rescaling. Different from residual calibration.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), p. 2, (4) and following paragraph: curvature and potential reversal in the Einstein–scalar wall correspondence.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2), pp. 10, 15, 17, (10), (21)–(22), (24)–(25), note 6: AdS slices and an interval-dependent Casimir term, not fixed here.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1), counterterm discussion on p. 4 and (16)–(18): spatial warp with derivative anomaly removed. We retain that sector; no claim of a published error.
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), pp. 9–11, (3.2), (3.4)–(3.9) and following counterterm discussion: state separation, Euler sign and Majorana counting.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–8, (2.6)–(2.11), (2.13)–(2.16) and following paragraph: scheme choice and Euclidean closed-slice radiation constant; their dimensionless counterterm parameter is not our $\alpha$.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (3.2a–d), (4.1)–(4.6b) and next paragraph (pp. 14–16): same first tensor, opposite third with compensating sign, $+12$ vector weight, conformal vacuum plus radiation; reduction substitutes lower-order dynamics.
15. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 7, 11, 13–16, (2.3)–(2.6), (2.10)–(2.13), §§3.1–2 (3.5)–(3.15): perturbative branches, radiation and cosmological constant to first order, division by nonzero speed at (3.8).
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3, Condition 1: self-consistent semiclassical solutions, not arbitrary conserved splits.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3, (6)–(8), (15a): metric Jordan-frame Hessian term and separate inequalities, opposite displayed flat scalar sign. Part I makes no separate Hessian sign assumption.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end §V and §VI: perturbative constraints for genuinely small corrections; the vacuum $R^2$ reasoning need not survive adding matter.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), pp. 3313–14, (18)–(24), (26)–(29) and following discussion: linearized flat-vacuum perturbative modes, explicitly qualified for a cosmological constant, not stability of a curved FRW history.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (1)–(10) and [pp. 1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5) (30)–(38): Friedmann component and first-order matterless reduction.
21. [Anderson I, erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), *Phys. Rev. D* **28**, 2695 (1983), **lower** notice, (3.3) and second paragraph following it. The integral starts at the beginning of the universe. Among asymptotically classical solutions the correction confines finite probability to the time-symmetric bounce, which exists for **his** $\beta/\alpha>3$. This probability is not ANEC; the unchecked coefficient conventions of the main paper preclude identifying the ratio with $\chi$.

**Unchecked historical comparisons.** Full original equations were unavailable here for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) and [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X). Metadata and abstracts are not evidence for their equations; no priority conclusion is drawn.

## 6. Evidence and replay limits

**Local verification records and exported archive.** The [frozen statement below](#frozen-statement) is followed here in §2: definitions at lines 10–29, clause I at 39–47, clause II at 48–61, matching [`research/proofs/anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) byte-for-byte. The exported [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) has the same definitions and theorem type; `forward` starts at 73, `alpha_pos_kernel_aux` at 428, `flat_kernel` at 478 and the conjunction at 578. **Reported internal history only** (2026-12-12 UTC, seconds truncated): project creation 06:13:09, proved submission attempt **187** at 06:13:37, axiom audit reporting `propext`, `Classical.choice` and `Quot.sound`. Neither the public allowed-axioms list nor the comparator summaries document that submission or its audit. Compare the [historical evidence](../../logs/20261228T130002Z.md#frw-comparison-review) and the [public-source comparison](frw-classification.review6.md#L147). Both local comparator records **#150** (plain) and **#152** (paranoid) in [`receipts.json`](../proofs/anec-frw-rigidity-kernels/receipts.json) report `accepted`, exit **0**. SHA-256 of the frozen text and of the exported `src/Main.lean` match both records:

| A09b file | SHA-256 |
|---|---|
| [`Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` |
| [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) | `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |

**Read-only provenance.** Compare the [pinned proof archive](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs), beginning with the [target](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean), then the [proof](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean). The [previous archive comparison](../../logs/046-review-frw-classification.md) reports matching public blob identifiers for all 99 exported files in the eight projects below; [the v4 audit](frw-classification.review7.md#L148) compares the SHA-256 maps, listed accepted exit-zero records and root propositions. At this pin the public A09b challenge, solution, toolchain, Lake configuration, manifest, comparator, checksums and [receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) also match the local export byte for byte. The two comparator summaries give finish times 06:14:28 and 06:16:59 UTC that day. These are **input and record comparisons**, not kernel replay or a public pre-proof timestamp.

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

**Scope audit.** A08a staticity (small-curvature target 291–305, effective-coupling 277–285) includes the chart law and field equation but not achronality or integrability. A07d 49–72 and A07j 62–95 have interior derivative data and two limits, not spacetime completeness. In A03, Challenge 48–64, 103–134, 158–237 and 246–262 specify the tensor signs, nonzero tangent, geodesic on all real affine parameters, absolutely continuous timelike competitors, integrable **total** contraction, smooth Lorentzian chart on $\mathbb R^4$ with timelike coordinate-time gradient, smooth conserved split, componentwise field equation, a single smooth positive conformal pullback and pointwise Schouten test. The roots negate universal chart implications: closed WEC with $f,F>0$, WEC with $F>0$, NEC with $F>0$; spatial NEC with both tests or just $F>0$. They do not assert full extensions, matter reconstruction or the sharper bounds in §5. A03f uses a **different** 603-line Main (witnesses at 285, 352, 425, 492) importing 27 modules through `Lemmas.W2PbLayer`. Records 155 and 161 bind that split solution, **not** the internally reported failed monolithic attempt 177. Its successful submission trail is missing; a separate axiom inspection is not that missing submission.

All eight specify Lean `v4.35.0`, `autoImplicit` and `relaxedAutoImplicit` false. The [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) resolves the same nine package revisions across the eight exports; Mathlib `inputRev` is `v4.35.0` while [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) requests `56a005855ea17e0b0958f73ec801ae140b0a1679`, the resolved `rev`. This distinction is consistent with the recorded stale-manifest warning, not proof of historical checkout contents. [Comparator configuration](../proofs/anec-frw-rigidity-kernels/comparator.json) names `Challenge` and `Main`, `FRWRigid.frw_rigidity_kernels`, enables nanoda and permits only the three axioms above. A09b plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. See [replay procedure and limitations](../proofs.md): preserve `SHA256SUMS` and the frozen manifest, restore the pinned dependencies without re-resolution, and compare both modes, declaration, axioms and exit codes. Updating the manifest would be a different experiment. Raw historical logs, package and checker builds, complete ordered pre-export history and independent clean replay are not established by the summaries. Internal-only history is not publicly replayable.

**Revision history and hold.** The public [target](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) first appear together in the path histories through the pin (2026-12-12 09:11:40 UTC). This does not authenticate the earlier internal ordering. Paper revisions are distinct from that proof pin. The [first](frw-classification.review.md), [correctness](frw-classification.review2.md) and [physical](frw-classification.review3.md) reports concern [v1 `0be3e735…`](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md), before [v2 `6e2bf001…`](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md); the omitted global sign was substantive (§2). On [v3 `e26a754d…`](https://github.com/benbromhead/alcubierre_metric/blob/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md), both [correctness](frw-classification.review4.md) and [physics](frw-classification.review5.md) required revision, notably for the action factor of two. The [v4 record](../../logs/20261228T130002Z.md#frw-comparison-review), [correctness](frw-classification.review6.md) and [physics](frw-classification.review7.md) reports apply to `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`, not to this **v5**. Neither those reports nor the public proof archive establish public release or review of this revision. See the [attribution register](../../DISCOVERIES.md#discovery-attribution) for separate contributions. This is a supporting proof of the scalar kernels and their limits, not a second comprehensive classification or verification of the [broader synthesis](frw-anec-classification.md). Independent clean replay and human specialist review in quantum field theory on curved spacetime remain mandatory before submission; no agent assessment supplies either.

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
