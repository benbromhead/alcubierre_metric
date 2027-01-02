# When does a residual null energy condition force null convergence in Friedmann cosmology?

## Abstract

For a four-dimensional Friedmann metric write $Y=\dot H-k/a^2$ and $D=G-T^Q$ for the residual of a prescribed, unreduced local curvature law. On the whole cosmic-time axis **I**: for $\alpha>0$ and arbitrary $k,\beta$, the signs $F>0$ (null Ricci coefficient) and $N=\rho+p\ge0$ (residual null energy condition), required **only where $Y>0$**, imply $Y\le0$ everywhere. No uniform floor or completeness assumption is needed. Independently **II**: for flat data, **global residual NEC** $N_0\ge0$ together with $\beta+9\alpha\le0$ makes $\Omega$ nonincreasing; constancy then forces staticity. These are the scalar comparison clauses, not an endpoint theorem.

On full Euclidean slices with smooth positive scale on the whole axis, **global residual NEC** and one two-sided complete null geodesic, the chart test $A\le9/11$ forces staticity for any coefficients. Without an amplitude bound, a separate analytical argument forces staticity universally exactly for $\alpha=0$ or $\beta+9\alpha\le0$. With global residual WEC or DEC the universal region is instead $\alpha\le0$ or $\beta+9\alpha\le0$. No rate bound or integrability premise enters. Outside the respective regions there are nonstatic examples with a complete achronal line of finite negative total average.

For every $\alpha,\beta>0$ one may take **zero residual** and strictly positive expansion (family A). On A, $A\ge3$ and both variation tests on $\sqrt\alpha$ fail separately: $D_1>.154$, $D_2\ge1/8$, improving to $D_1>.2845$, $D_2\ge1/2$ for $\beta/\alpha\ge100$. For one matched unshifted conformal scalar, $A=12$, $\inf F=-5$ and $.8<-\sqrt\alpha\,\mathcal I<1$ with unit comoving energy in the past limit. The prior interval state theorem does not imply small corrections. A compensated vector allocation has positive whole-line integral at both $\beta/\alpha=4,9$, yet passes every past-portion test only at the first of these two ratios. The remaining gravitational action derivative changes sign in **both** cases (§5.3). This is a comparison of local terms, not a vector state.

Instead, from $H(0)=\dot H(0)=\ddot H(0)=0$ prescribe a **smooth**, nonzero, nonnegative integrable residual null sum, not a fixed matter law. The density is negative after onset on each active outward half-axis, and $A>3$. The separate derivative exclusions on A do not extend to these profiles: one example has $D_1\le.08,D_2\le.0016$ but $A=1.2\times10^{13}$. At vanishing drive mass the translated active end approaches A through two rate derivatives; narrow peaks can still change $D_2$.

Varying both coefficients and nonstatic full flat profiles under the global residual NEC and completeness hypotheses above, the analytical amplitude infimum satisfies $261/127<c_{\rm flat}<2.47975$. The upper witness III has limiting coupling $\inf F=-.76230742$ and $D_2>1.14429$. With $a(0)=1$, assigning positive radiation of density $C_r/a^4$ to the model destroys the original polynomial bounce's residual NEC, even after rescaling. The modified speed A08a.15 admits $C_r/h^2$ up to at least $80,30,2$ parts per million at coefficient scales $1,40000/40001,80000/80003$, respectively; these are sufficient, not optimal. The reconstructed scalar potential's endpoint curvature changes from $1.697951h^2$ on the original to $2h^2$ on these modified examples, where $h$ is the limiting expansion rate. The split comparison does not enter the infimum.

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
| $c_{\rm flat},c,T_0,b_0,k_m,K_0$ | Flat amplitude infimum, trial bound, $c/(3-c)$, $1-c/3$, $\beta/(4\alpha)$ and its cap at one (§3.2) |
| $h_0,v_0,y_0,n_m,q_m,t_m,Z_m$ | Normalized squared rate, rate derivative, $b_0/f$, $h_0/y_0$, $2K_0-1$, excess and upper speed factor |
| $V_m,g_m,s_m,P_m,p_m,\mathcal J_m$ | Multiplier, integrating factor, logarithmic slope, cubic correction, its two band parameters |
| $\sigma_m,\theta_m,B_m,L_m,W_m$ | Affine log derivative of $f$, $H/a$, speed coefficient, edge denominator and $T_0(1+q_m)$ |
| $t_\pm,p_N,d_N,E_N,h_N,M_N,H_+$ | Outward onsets, $\dot H,-\rho/3$, energy, limiting rate, full drive mass and rate ceiling (§3.1) |
| $x_N,L_N,y_N,u_N,P_N,z_N$ | Slow example: scaled time, width, scaled hyperbolic tangent, its squared fraction, forcing polynomial and angle |
| $m_N,\lambda_N,C_N,h_*,s_N,\zeta_N$ | Active-side mass, growth exponent, weighted mass, reference rate, time shift and translated time |
| $H_A,a_A,g_N,P_{\rm pk}$ | Phase-fixed A rate and scale, $\alpha H_A'''$ and limiting drive height |
| $x,N_0,\Omega,Q$ | Positive inverse-scale variable up to normalization, flat residual sum and Part II quantities |
| $\ell,l,\mathcal I,\ell_o,a_o$ | Chart affine parameter, tangent, geometric total integral, unit-energy parameter and observer's scale factor |
| $\eta,L,v,u,T$ | Conformal time, strip length, $1/a$, $dv/d\eta$, $\tan\eta$ |
| $W,C,\Xi,B$ | Closed calibration data in (6) |
| $\chi,K,q,\sigma,\xi$ | $\beta/\lvert\alpha\rvert$, row constant, polynomial, rate, $\tanh^2(\sigma t)$ |
| $u_*,b_*$ | Paired dimensionless couplings $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $A,D_j$ | Joint curvature amplitude and relative normal-derivative norms (§5) |
| $z,e$ | Profile angle $\arcsin(\tanh(\sigma t))$ and $1-\xi$ |
| $a_H,S_X,B_H,Q_H$ | $-\alpha$, $\sup X$, shifted calibration and its bracket (§4) |
| $\epsilon,n,s$ | Normal signature, normal coordinate, wall proper distance |
| $\phi,V,\Phi$ | Absorbed canonical scalar, cosmological potential, physical scalar |
| $y_b,g_b,w_b,r_b,P_b$ | Squared normalized rate, speed, reduced null sum, scaled density and dimensionless scalar-curvature product $\alpha R$ (§3.2) |
| $P_{b,0},L_b,E_b,\lambda_b,h$ | Speed factor, two reference products, common rescaling, positive limiting expansion rate |
| $\tau_A,\partial_A,y_A,p_A,u_A$ | $t/\sqrt\beta$, its derivative operator, signed rate $\sqrt\beta H$ on competitors, $\partial_A y_A$, positive square root of $y_A$ only on family A |
| $\mathcal E_A,m_A,M_A,C_A,K_A,V_A,z_A,m_z,J_A,W_A,r_A$ | Orbit energy, speed bound, speed norm, first derivative bound, $\sqrt{\chi_b}$, squared speed envelope divided by $\chi_b$, peak argument and height of its square root, integral of that root, squared rising speed, $\beta\rho/3$ |
| $\partial_\circ,h_\circ,g_\circ,v_\circ,m_\circ,d_\circ,Z_\circ,M_{\circ,j},J_\circ$ | On A: $\sqrt\alpha\,\partial_t$, scaled rate, speed, speed/rate, speed norm, comparison slope, log scale, weighted rate moments, $-\sqrt\alpha\,\mathcal I$ (§5.3) |
| $Q_1,Q_3,\omega_\circ,c_\circ,f_g$ | Box and Euler terms, assigned box coefficient divided by $\beta$, assigned multiplier of $Q_1$, remaining gravitational action derivative |
| $W_\circ,s_\circ,S_\circ,Y_\circ,L_\circ,B_{\rm past},R_*,R_{\rm line}$ | On A: reciprocal scale, $\partial_\circ y_A$, $s_\circ^2/y_A$, first terminal height, past total and Euler integrals in units $-2/\sqrt\beta$, maximal past and whole-line Euler shares |
| $x_c,\delta_c,l_c,Z_c$ | Cosine squared, distortion, profile factor and derivative polynomial in the signed closed test |
| $G_{\rm N},\ell_P,\kappa$ | Newton constant, Planck length, coefficient of the full matter-action addition |
| $n_s,n_M,n_v,m_c$ | Numbers of real scalars, Majorana fields, vectors and identical copies of a field list |
| $C_r,\gamma_r,C_*$ | Transferred radiation constant (area for unit round slices, inverse area for dimensionless flat $a$), closed $C_r\sigma^2$, largest NEC-compatible constant (§5.3) |
| $d_f,d_{\rm list},\omega_f,A_f,B_\omega$ | Time-dependent denominator in §3.1, first numerator per field list, signed flat frequency (twice the limiting rate), $\alpha\omega_f^2,\beta\omega_f^2$ |
| $y_J,w_J,\lambda_J$ | Reduced round radiation contribution to $X$, its ratio to $h^2$, and $\beta h^2$ in the Casimir comparison |
| $b_9,J_f,\Psi,P_H$ | $\beta+9\alpha$, $a^3\Omega$, monotone negative-$\alpha$ primitive and its polynomial part |
| $s_f,u_f,v_f,n_f,p_f$ | Rescaled future time, rate, rate derivative, residual sum and logarithmic primitive derivative in §3.1 |
| $E_f,R_f,I_f$ | Rescaled energy, $-J_f/\Psi$, integrated logarithmic growth of $-\Omega$ |
| $\nu_b,\chi_b,z_b$ | Reciprocal of the flat cosh exponent, $\beta/\alpha$ for positive $\alpha$, angle with $H=h\sin z_b$ |
| $c_b,J_r,w_r^{\rm fl}$ | Flat $C_r/h^2$, $a^4(1-y_b)$ and changed flat reduced null sum |
| $T_b^{\rm rad},D_b^{\rm rad},n_b$ | Pointwise flat transfer ceiling in $h^2$ units, its derivative divided by $3J_r/2$, changed null sum in $h^2$ units |
| $p_e,w_e,q_e,u_e,\gamma_e,k_e$ | Endpoint speed factor and reduced sum, $\sqrt{1-y_b}$, normalized field distance, fractional exponent offset and radiation coefficient |
| $z_c,\Pi_c,L_d,d_{\rm sl}$ | Signed-strip sine, threshold quotient, divided difference and excess above threshold (§5.3) |
| $t_d,W_d,A_d,D_d,k_d$ | $z_c^2$, speed factor, force numerator factor, signed curvature test and normalized reversing curvature at the turn |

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

The geometry in this section is analytic, not part of A09b. A nonzero null tangent with affine parameter $s_a$ satisfies $(a\,dt/ds_a)_{,s_a}=0$ by the time geodesic equation. Normalize $d\ell=a\,dt=a^2d\eta$ with $d\eta=dt/a$. A two-sided complete null geodesic visits all cosmic times and requires both integrals of $a\,dt$ to diverge. A **null line** here is such a geodesic with achronal image: no two of its points admit an absolutely continuous, future timelike almost-everywhere connection. The chart ANEC test requires $G_{ll}\in L^1(d\ell)$ for $l=d/d\ell$ and asks whether $\mathcal I=\int G_{ll}\,d\ell=-2\int Y\,d\eta\ge0$. Its sign, not its magnitude, is invariant: a comoving observer at $t_o$ measures $-g(\partial_t,l)=1/a_o$, $a_o=a(t_o)$, so unit energy there requires $\ell_o=\ell/a_o$ (§5.3). Part I gives pointwise nonnegativity before these qualifications. For $\alpha=0$ the same implication follows directly from $N=-2YF$.

**Consequences of $Y\le0$ on the whole cosmic axis.**

* **Open, $k<0$.** No such positive scale factor exists. Since $\dot H\le k/a^2<0$, reverse time if necessary to have $H(t_0)>0$. To the past $H\ge H(t_0)$, hence $a\to0$ exponentially or faster. There $\dot X=2HY\le0$, so $\dot a^2\ge -k+X(t_0)a^2\ge-k/2$ far enough back. Positive speed bounded away from zero contradicts positivity on the infinite past.
* **Flat.** $H$ is nonincreasing. Any positive value makes $\int a\,dt$ finite to the past by the same exponential estimate; any negative value does so to the future. Thus one complete null geodesic forces $H=0$. Whole cosmic time alone does not: $a=e^{ht}$, $h>0$, has $Y=0$ but finite past affine length. This expanding patch embeds in global de Sitter: on $-Z_0^2+\sum_{i=1}^4 Z_i^2=h^{-2}$ use $Z_0+Z_4=e^{ht}/h$, $Z_i=e^{ht}y_i$ for $1\le i\le3$ and solve for $Z_0-Z_4$. Incompleteness here is not a curvature singularity.
* **Closed, normalized to $k=1$.** On the full round sphere a null line forces conformal duration $L\le\pi$: the spatial projection has unit speed in $\eta$, and an arc longer than $\pi$ admits a timelike shortcut by the spherical distance bound. Center the interval at zero and set $v=1/a$. Then $v'=-H$, $Y=-v(v''+v)$ with primes in $\eta$. As a function of $T=\tan\eta$, $v/\cos\eta$ has derivative $v'\cos\eta+v\sin\eta$, nondecreasing since its $\eta$ derivative is $(v''+v)\cos\eta\ge0$. For $L<\pi$, $\int d\eta/v=\infty$ at each end supplies sequences with $v\to0$ there; convexity between them contradicts positivity. For $L=\pi$ a positive slope anywhere would force at least linear growth to the right, bounding $v$ away from zero there; a negative slope does the same to the left. Both contradict infinite cosmic time. Thus $v=h\cos\eta$, $h>0$, the closed de Sitter profile. This uses the full sphere for the shortcut, not an arbitrary subchart.

**Comparison.** For flat/open complete slices [3] retains the $H/a$ boundary term and distinguishes a joint lower limit from an existing independent-endpoint integral of **total** stress. In Bianchi I [4] needs null convergence on the complete generator and in some transverse momentum-kernel direction at every time. Flat isotropy supplies both after I, not from residual NEC alone. The square versus tall diagrams in [5] and the compact-Cauchy-surface result [6] concern geometric focusing; de Sitter lacks the null genericity required in [6]. The vacuum theorem [7] assumes a line between conformal infinities and gives an **open subset** containing a Cauchy surface. On the full strip, [8] applies to rescalings of complete de Sitter with bounded logarithm $\log(\cos\eta/v)$ of class $C^2$ and rescaled geometric convergence. None of these hypotheses substitutes for the two residual calibrations of §4.

### 3.1. Flat chart and the missing endpoint step

Assume here smooth $a>0$ on $\mathbb R$, full Euclidean spatial slices, the law (1)–(2), global residual NEC and one two-sided complete null geodesic. For full Euclidean slices [A08a](flat-frw-rigidity.md) gives **constant $a$** if either $\beta\ge0$ and $F>0$ everywhere, or $A\le9/11$ for any signs. No achronality or integral hypothesis enters these staticity clauses. Their overlap is substantial. If $A\le c$ and $\beta\ne0$, the spatial eigenvalue gives $\dot H\le c/|\beta|-3H^2$, hence $3|\beta|H^2\le c$: exceeding equilibrium makes $-H$ blow up by quadratic comparison forward, or after time reversal. Thus $F\ge1-c$ (also at $\beta=0$). This does not follow from a pointwise algebraic estimate alone.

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

#### Removing the extra end assumptions (analytical)

In fact, under the opening hypotheses of §3.1, every profile is static **if and only if** $\alpha=0$ or $b_9:=\beta+9\alpha\le0$. This is the [whole-axis comparison A08a.23, .26–28](../../logs/20261229T080002Z.md#a-whole-axis-classification-without-an-integral-assumption), not an enlargement of II or of a chart receipt. We give the end proof because the unbounded, nonintegrable case cannot be discarded by fiat. Work in fixed units. At $\alpha=0$ clip $H$ to $[-r_f,r_f]$ for $r_f>0$ so small that $1-2\beta H^2>0$ there. The clip is locally absolutely continuous with nonpositive derivative almost everywhere by (2). A nonzero value costs an affine tail as in §3.

For $\alpha\ne0$, $b_9\le0$, if $\Omega$ is not identically zero, orient time so that on a future half-line $\Omega\le-\varepsilon_f<0$ by (5) and oddness under reversal. Thus
$$
J_f=a^3\Omega=2H-4b_9 H^3/3-2\alpha(\dot H+3H^2)^{\displaystyle\cdot}\le-\varepsilon_f a^3.
$$
Whenever $H\to0$, translated averages of $J_f$ against a fixed smooth nonnegative unit bump on $(0,1)$ tend to zero: move derivatives off $H,H^2$. This contradicts any positive lower bound on $a$ on that tail.

*Positive $\alpha$.* Where $H\ge0$ on the oriented future tail, $B_f=\dot H+3H^2$ satisfies $\dot B_f\ge c_f a^3+H/\alpha$, $c_f=\varepsilon_f/(2\alpha)>0$. At a nonnegative interior local maximum there, $\dot B_f=\ddot H\le0$, impossible. Nor can $H$ stay nonnegative: then $B_f$ eventually becomes positive and $b_f=a^3$ satisfies $\dot b_f\ge0$, $\ddot b_f=3B_f b_f>0$, $\dddot b_f\ge3c_f b_f^2$. Each doubling from $b_{f,0}$ takes at most $(2/(c_f b_{f,0}))^{1/3}$, summable over doublings. A return to nonnegative values between negatives would produce the forbidden maximum. Hence $z_f=-H>0$ eventually and $\liminf z_f=0$ by completeness. Along a sequence tending to infinity $z_f,\dot z_f\to0$ and $\ddot z_f\ge0$: take local minima tending to zero, or a final nonincreasing tail (otherwise rises after successively lower values give such minima). In the latter case $-\dot z_f$ is integrable, so use upward crossings of negative derivative levels tending to zero, or stationary points of the monotone function.

Now $\rho/3=z_f^2-\beta z_f^4+\alpha(\dot z_f^2+6z_f^2\dot z_f-2z_f\ddot z_f)$ has nonpositive limsup there. Since $\dot\rho=3z_fN\ge0$, $\rho\le0$ on the tail. Thus $(\dot z_f-3z_f^2/2)^{\displaystyle\cdot}\ge z_f/(2\alpha)$ since $\beta\le0$. This increasing primitive stays negative or there is a quadratic blow-up. Its finite increase gives $\int z_f\,dt<\infty$, and its lower bound gives $\dot z_f\ge3z_f^2/2-\mathrm{const}$, excluding large $z_f$ by the same blow-up test. Hence $\dot z_f$ is bounded, $z_f\to0$ and $a$ stays bounded below, the contradiction above.

*Negative $\alpha$.* Put $a_H=-\alpha>0$, $P_H(H)=-2H+4\beta H^3/3$ and $\Psi=P_H(H)-2a_H(\ddot H+3H\dot H)$. Then $\dot\Psi=N+6a_H\dot H^2\ge0$. For a finite future limit, $\dot H\in L^2$ makes oscillations on translated unit intervals tend to zero. Were $|H|$ unbounded along initial points, the corresponding bump means of $P_H$ would diverge in magnitude like its leading term, whereas the derivative terms have means $o(1+|H|)$ by subtracting the initial $H,H^2$ before integrating by parts. Thus $H$ is bounded. Its cluster set is connected and lies in one finite level set of $P_H$ by the same means, so $H$ converges. Bounded means of $J_f$ and bounded unit ratios of $a$ force $a$ bounded above. The limiting rate must be zero by this bound and affine completeness, so $\Psi\uparrow0$.

Eventually $d_f=2-4\beta H^2/3\ge1$, so $H\ge-2a_H(\ddot H+3H\dot H)/d_f$. Here $\dot H+3H^2/2$ is bounded by its bounded unit means and bounded derivative. The displayed lower bound has integrals bounded below: the $H\dot H/d_f$ term has a bounded primitive, and integrating $\ddot H/d_f$ by parts costs bounded boundary values and $O(\int\dot H^2dt)$. Thus $a$ is bounded below, again impossible.

It remains to exclude $\Psi\to+\infty$. From $\Psi\ge1$ onward let $ds_f=\Psi^{1/3}dt$, starting at zero. This axis is infinite. Use primes here for $s_f$ derivatives, $\delta_f=1/(2a_H)$ and
$$
(u_f,v_f,n_f)=(H\Psi^{-1/3},\dot H\Psi^{-2/3},N\Psi^{-4/3}),\quad p_f=(\log\Psi)'=n_f+6a_Hv_f^2.
$$
Direct differentiation gives
$$
\begin{aligned}
u_f'&=v_f-p_fu_f/3,\\
v_f'&=-3u_fv_f+2\beta u_f^3/(3a_H)-u_f\Psi^{-2/3}/a_H-\delta_f-2p_fv_f/3,\\
E_f&=v_f^2/2-\beta u_f^4/(6a_H)+\delta_f(u_f^2\Psi^{-2/3}+u_f),\qquad E_f'=\delta_f u_fn_f-4p_f E_f/3,\\
R_f&=-J_f/\Psi=1-6a_Hu_f(v_f+2u_f^2)>0,\\
I_f'&=(\log(-\Omega))'=(n_f+6u_f^2\Psi^{-2/3}-4b_9u_f^4)/R_f\ge n_f/R_f,\qquad I_f(0)=0.
\end{aligned}
$$
In the energy derivative $-3u_fv_f^2+\delta_f u_f p_f=\delta_f u_fn_f$. Where $u_f>0$, $R_f>0$ bounds $u_f'\le1/(6a_Hu_f)-2u_f^2$, so the positive part stays bounded. As $0\le n_f\le p_f$, $E_f$ stays bounded above. Hence $v_f^2=O(1+u_f^4)$ and $R_f=O(1+|u_f|^3)$. Moreover $(u_f^2)'\le2u_fv_f-4a_Hu_f^2v_f^2\le1/(4a_H)$, so growth is at most polynomial.

On $u_f>0$ we also have $E_f\ge v_f^2/8$: $2E_f\ge v_f^2-3u_f^4+u_f/a_H$ since $\beta\le9a_H$. For $12a_Hu_f^3\le1$ this suffices; otherwise at the upper bound $v_f=1/(6a_Hu_f)-2u_f^2<0$ the right side is $(u_f^2+1/(6a_Hu_f))^2\ge v_f^2/4$, and the comparison persists for larger $v_f^2$. Denote integration over $u_f>0$ in $[0,s_f]$ by $\int_+$. There $R_f$ is bounded, so $\int_+ n_f=O(I_f)$. Integrating the derivative of $\max(E_f,0)$ globally (nonpositive where $u_f\le0$) gives $\int_+v_f^4=O(1+I_f)$. Thus
$$
3\int_+u_f\le O(1)+\int_+p_f=O(1+I_f+\sqrt{s_f(1+I_f)}).
$$
Indeed $(\log R_f)'=I_f'+3u_f-p_f$. The primitive $\mathbf1_{\{u_f>0\}}\log R_f$ is locally Lipschitz: on a compact interval $R_f$ is positive, the derivative on positive components is bounded, and at their internal boundaries $R_f=1$, so the zero extensions agree even across accumulating components. Its derivative is zero almost everywhere on the complement. Thus $\int_+(\log R_f)'$ is a single endpoint difference, bounded above since the initial value is fixed and $R_f$ is bounded above on positive components.

Every sufficiently late unit interval has $\int(|u_f|+I_f')\ge c_1>0$. Otherwise $u_f\to0$ uniformly on the latter halves of a sequence by the upper derivative bound on $u_f^2$ (a large value persists backwards). There $v_f,R_f$ are bounded, $\int n_f\to0$, and $\int p_f,\int|v_f'|$ stay bounded by the equations. Integrating $v_f^2=v_fu_f'+v_fp_fu_f/3$ by parts gives $\int v_f^2\to0$, including the boundary term. Thus on these translated half intervals $v_f'\to0$ distributionally, yet its equation tends to $-\delta_f$ since $\int p_f\to0$. This is impossible even at $b_9=0$.

Finally $a\,dt/ds_f=(R_f/(-\Omega))^{1/3}$. At each late $s_f$ with $I_f\ge\epsilon_1 s_f$, this decays exponentially up to a polynomial. Otherwise $\int|u_f|\ge(c_1-\epsilon_1)s_f-O(1)$, so with origin translated,
$$
\log(a/a(0))=2\int_+u_f-\int|u_f|
\le[-c_1+\epsilon_1+C_1(\epsilon_1+\sqrt{\epsilon_1})]s_f+O(1+\sqrt{s_f}).
$$
Here $C_1$ comes from the positive-set estimate **before** choosing the cutoff. Fix $\epsilon_1>0$ so the bracket is below $-c_1/2$. Since $\Psi\ge1$, this also gives exponential decay of the affine integrand. The bounds are pointwise, even under arbitrary switching, so the affine tail is finite, the last contradiction. Thus $\Omega=0$ and II applies.

#### Converse and density

For $\alpha\ne0,b_9>0$ take $H=h\tanh(\nu_b ht)$, $a=\cosh^{1/\nu_b}(\nu_b ht)$, $h>0$, $\nu_b$ near three with $\alpha(3-\nu_b)>0$. With $y_b=(H/h)^2$, the affine function $N/(2\dot H)$ has endpoint values
$$
-1+2\alpha h^2\nu_b(3-\nu_b),\qquad -1+2h^2[\beta+\alpha\nu_b(2\nu_b-3)].
$$
Both are positive for sufficiently large $h$. This gives the other direction with complete achronal lines and $-2\int\dot H\,dt/a$ finite and negative (§4.2); no WEC premise. By contrast for $\alpha<0,\beta>0$ global $\rho\ge0$ forces $\beta H^2\le1$. At a strict excess orient time to make $y_f=|H|$ initially nondecreasing. While $y_f'\ge0$ in this orientation, (2) gives $y_f''+3y_f y_f'\ge d_1 y_f^3$, $d_1=(\beta-y_f(0)^{-2})/(2a_H)>0$ (the other drag sign only strengthens this). At a stationary point $y_f''>0$, maintaining growth. For $k_1>0$ small with $k_1(3+2k_1)<d_1$, the derivative of $y_f'-k_1y_f^2$ is uniformly positive while this difference is nonpositive. Eventual $y_f'\ge k_1y_f^2$ is impossible. Thus with NEC the bounded-rate argument of §3.2 proves staticity. This and the preceding wedge settle residual WEC for $\alpha\le0$ [analytically](../../logs/20261229T080002Z.md#wec-outside-the-power-family).

#### The exact flat WEC and DEC regions

Under the full flat hypotheses of §3.1, replace global residual NEC by global residual WEC or DEC. Either forces staticity for **every** allowed profile precisely when
$$
\alpha\le0\qquad\text{or}\qquad\beta+9\alpha\le0 .
$$
The forward exclusions follow above and from the bounded-rate proof below. Here are the converses, with no requirement of nonzero density, a bounce, or positive $F$. They are analytical; see [the flat companion §5.2](flat-frw-rigidity.md#52-a-non-power-bounce-and-a-smaller-amplitude).

For $\alpha>0$, $-9<\chi_b=\beta/\alpha<0$, use the strict powers above with $3/2<\nu_b<3$ chosen sufficiently close to three. The exponent of $\cosh(\nu_b ht)$ is $1/\nu_b$. Let $w_b=N/(2\dot H)$ be the positive affine function of $y_b$, $r_b=\rho/h^2$ and $g_b=\nu_b(1-y_b)$. Conservation gives $r_b'=-3w_b$ by continuity through the bounce. Hence
$$
(r_b-g_bw_b)'=(\nu_b-3)w_b-\nu_b(1-y_b)w_b'.
$$
If $w_b'\ge0$ the minimum is at one; if $w_b'<0$ the gap is concave since its second derivative is $(2\nu_b-3)w_b'$. Its endpoint values at zero and one are $\nu_b[1+\alpha h^2\nu_b(2\nu_b-3)]$ and $3(1-\beta h^2)$, both positive. This is DEC; the positive tail density excludes SEC. At $\chi_b=0$ use the $F=0$ half power of §3.2.

**Every positive ratio.** For $\alpha,\beta>0$ use [family A](../anec/round1/frw.md#L21-L22), not the radiation bounce A′; compare [the original existence argument](../anec/round1/verify-frw.md#L48-L49). Spatial curvature is zero; the coefficient ratio there is $\alpha/\beta=1/\chi_b>0$. Write $\tau_A=t/\sqrt\beta$, $\partial_A=d/d\tau_A$, $y_A=\sqrt\beta H=u_A^2$, $p_A=\partial_A y_A$. From (2),
$$
\frac{\beta\rho}{3}=y_A^2(1-y_A^2)+\frac{p_A^2-6y_A^2p_A-2y_A\partial_Ap_A}{\chi_b}
=u_A^4(1-u_A^4)-\frac{4u_A^3}{\chi_b}(\partial_A^2u_A+3u_A^2\partial_A u_A).
$$
The substitution and damped sextic equation are already in Mukherjee et al. [25, p. 4 (7), p. 6 (15)], not just their special solution of §5.1 below. With $K_3=\beta,-6K_1=\alpha>0$ in their notation, put $H=\varphi_A^2$ in cosmic time. Then $2H\ddot H-\dot H^2=4\varphi_A^3\ddot\varphi_A$. Division on $\varphi_A>0$ gives drag $3\varphi_A^2\dot\varphi_A$ and potential $-\varphi_A^2/(8\alpha)+\beta\varphi_A^6/(24\alpha)$, not a matter reconstruction of $D$. Rescale $u_A=\beta^{1/4}\varphi_A$ and solve the resulting equation for **all** positive ratios:
$$
\partial_A^2u_A+3u_A^2\partial_Au_A=\chi_b u_A(1-u_A^4)/4,\qquad
\mathcal E_A=\tfrac12(\partial_Au_A)^2+\chi_b(u_A^6-3u_A^2)/24 .
$$
The origin is a hyperbolic saddle, with eigenvalues $\pm\sqrt{\chi_b}/2$. Its positive unstable arm leaves zero exponentially as time increases from $-\infty$, with $\partial_Au_A/u_A\to\sqrt{\chi_b}/2$. Since $\partial_A\mathcal E_A=-3u_A^2(\partial_Au_A)^2$, energy is strictly negative at every finite time. After any such time its negative sublevel traps the arm in a compact subset of $0<u_A<3^{1/4}$ with bounded velocity, giving global continuation. The future limit set is invariant and has constant energy, hence zero velocity. The only invariant point there is $(u_A,\partial_Au_A)=(1,0)$. Thus $y_A\to1$, $p_A\to0$; no monotonicity is assumed. Because $H>0$, conservation gives $N=0$ everywhere: **$D=0$**, not just zero density.

Past exponential decay permits $a(-\infty)=1$; $a\ge1$ and future growth is at least exponential. The full flat continuation and Cauchy arguments of §4.2 apply. Straight null projections minimize on every segment, both affine tails diverge and bounded $p_A$ with its past decay gives absolute convergence. As $H/a$ vanishes at both ends,
$$
\mathcal I=-2\int_{\mathbb R}\dot H\,dt/a=-2\int_{\mathbb R}H^2\,dt/a<0 .
$$
This orbit argument does not identify a state producing $G=T^Q$; see the separate scalar theorem [27] in §5.3. A positive radiation transfer to the model would immediately violate residual NEC. Restricting the spatial chart can lose completeness; quotienting need not preserve the line. For instance the past conformal duration is infinite, so on a compact flat quotient a segment longer than the spatial diameter admits a timelike shortcut.

#### What zero initial jets do and do not fix

On full flat slices with $\alpha,\beta>0$, fix $a(0)=1$, $H(0)=\dot H(0)=\ddot H(0)=0$. Prescribe **the sum** $N(t)$, not $\rho$ or an equation of state. For smooth $N\ge0$ integrable in cosmic time, there is a unique global solution. If $N\equiv0$ it is Minkowski, with three zero null integrals, $A=D_1=D_2=0$ and $F=1$. Family A approaches zero jets only at infinite past time. In contrast, even an arbitrarily weak nonzero smooth compact pulse produces a nonstatic complete example with residual NEC **but not WEC**. Here is the [forced comparison A08a.42](../../logs/20270101T020003Z.md#prescribing-the-residual-null-sum), analytical and separate from the zero-residual orbit.

Restrict the drive to each **outward** half-axis first. Define
$$
 t_\pm=\inf\{r\ge0:N(\pm r)>0\},\qquad \inf\varnothing=+\infty .
$$
A side is active exactly when its onset is finite. Global support intersected with the half-axis would give a wrong answer: $N(t)=\exp(t-1/t^2)$ for $t<0$, zero otherwise, touches zero in global support but leaves the whole future static. Mere integrability would also allow a discontinuous step, impossible for the smooth law (2).

Use increasing outward time on each side, replacing $H(t),N(t)$ by $-H(-t),N(-t)$ on the past side. Put $p_N=\dot H$, $d_N=-\rho/3$. By (2),
$$
 \ddot p_N+3H\dot p_N+(6p_N-1/\alpha+2\beta H^2/\alpha)p_N=N/(2\alpha),
 \qquad \dot d_N=HN .
$$
The regular system gives local uniqueness and Minkowski evolution up to $t_\pm$, forever on an inactive side. Just after a finite onset $p_N>0$: freeze the coefficients along the solution. The homogeneous kernel with zero displacement and unit velocity at the integration time has positive time derivative near the onset diagonal by continuity. Every interval immediately to the right of onset contains a subinterval of positive input. Thus convolution with $N/(2\alpha)$ is strictly positive there, even for flat contact. Hence $H,d_N>0$ immediately, and while $H>0$, $d_N$ cannot decrease. Another zero of $H$ would give $d_N=-\alpha p_N^2\le0$, impossible.

For continuation use the first expression below also at onset. The second follows by eliminating $\ddot H$ from the density:
$$
 E_N=\alpha(\ddot H+3H\dot H)-H+2\beta H^3/3
 =\frac{\alpha p_N^2+d_N}{2H}-H/2+\beta H^3/6,\qquad
 \dot E_N=N/2-3\alpha p_N^2 .
$$
Let $M_N=\|N\|_1$ on the full axis and $H_+$ be the largest positive root of $\beta H_+^3-3H_+=3M_N$. Since $E_N\le M_N/2$, the cubic gives $H\le H_+$ outwards. Multiplying by $2H$ gives the [explicit bounds](frw-classification.review19.md#2-reduction-quantifiers-and-continuation)
$$
 \alpha p_N^2+d_N\le H(M_N+H),\qquad
 F\ge 1-2\sqrt{\alpha H_+(M_N+H_+)}-(4\alpha+2\beta)H_+^2.
$$
After any active time $d_N$ thus bounds $H$ away from zero. Both $p_N,\dot p_N$ are bounded by the two energy formulas, ruling out finite escape. The cubic also bounds $E_N$ below, so $p_N\in L^2$, $E_N$ converges and $d_N\uparrow d_{N,\infty}\in(0,\infty)$. Bounded $\dot p_N$ gives $p_N\to0$. The second expression now confines the connected cluster set of $H$ to a finite level set, so $H\to h_N>0$. By the first expression $\dot p_N$ has a limit, necessarily zero. Consequently
$$
 \beta h_N^4-h_N^2=d_{N,\infty},\qquad
 A\ge\max(12\alpha,3\beta)h_N^2>3,\qquad
 \inf F\le1-(4\alpha+2\beta)h_N^2<-1-4\alpha/\beta .
$$
These are tail tests, not extrema. For nonzero input $D_1=\sqrt\alpha\|\dot p_N\|_\infty/\|p_N\|_\infty$ is finite; $D_2=\alpha\|\ddot p_N\|_\infty/\|p_N\|_\infty$ is finite exactly for bounded $N$ by the regular equation. Neither length rescues the joint cut.

The scale floor one gives completeness, Cauchy slices, smooth inextendibility and straight achronal lines as in §4.2. Ends are static or grow at least exponentially outwards. For nonzero input, $H/a$ vanishes at both ends, so in unit frequency at zero the absolutely convergent total integral is $-2\int H^2dt/a<0$, the residual integral $\int Ndt/a>0$ and the model integral still more negative than the total. The initial rise violates total and model NEC; $\rho<0$ after onset but $3N-2\rho\ge0$. A delayed pulse is **not** a perturbation at fixed matter law: a smooth unforced canonical scalar at rest throughout the static interval would stay at its critical point by uniqueness. No state or stability conclusion follows.

**Slow variation without small amplitude.** The separate failures of $D_1,D_2$ on A are not a theorem for forced data. In [this countertest](frw-classification.review20.md#2-forced-continuation-and-a-countertest-for-slowness) take $\alpha=\beta>0$, $x_N=t/\sqrt\alpha$, $L_N\ge6$, $y_N=L_N\tanh(x_N/L_N)$, $u_N=y_N^2/L_N^2$ and $\sqrt\alpha H=y_N^3$. The three zero initial data hold. Differentiating $y_N^3$ in $x_N$ gives successively
$$
 3y_N^2(1-u_N),\quad 6y_N(1-u_N)(1-2u_N),\quad
 6(1-u_N)(1-9u_N+10u_N^2).
$$
Thus (2) prescribes a smooth integrable drive $\alpha N=6(1-u_N)P_N$ with
$$
 P_N=2(1-9u_N+10u_N^2)-y_N^2+6y_N^4(4-5u_N)+2y_N^8 .
$$
For $u_N\le1/2$ this is at least $2-1.5y_N^2+9y_N^4>0$; otherwise $y_N^2\ge18$ and $2y_N^8>3+y_N^2+6y_N^4$. This is **not** a delayed pulse. A canonical scalar is possible here: with $z_N=\arcsin(\tanh(x_N/L_N))$, extend $d\phi/dz_N=L_N\sqrt{6P_N}$ and $V=\rho-N/2<0$ analytically and periodically in $z_N$ by $y_N=L_N\sin z_N$. The primitive of the positive derivative is strictly increasing onto $\mathbb R$, not periodic; inversion and conservation give the scalar equation. The potential depends on the chosen profile.

The first derivative has maximum $3L_N^2/4$, the next two absolute bounds $6L_N,12$. Also $3y_N^2(1-u_N)+y_N^6\le L_N^6$ by $3u_N(1-u_N)\le L_N^4(1-u_N^3)$. Substitution and the limiting ends give
$$
 D_1\le8/L_N,\qquad D_2\le16/L_N^2,\qquad A=12L_N^6,\qquad \inf F=1-6L_N^6 .
$$
At $L_N=100$ both variation cuts pass on both equal lengths while amplitude fails. Matching the coefficients of $n_s$ unshifted scalars in (11) gives $\ell_P^2\sup R=4320\pi L_N^6/n_s$, not a state realization.

#### Which small drives approach family A?

Fix $\alpha,\beta>0$. On **one active outward side**, let $m_N=\int_0^\infty N\,dt\downarrow0$, allowing the shape, support and peak to vary. The [small-mass argument](../../logs/20270101T130003Z.md#weak-forcing-without-a-fixed-shape) uses the growing mode, not just the total mass. For a fixed rate $h_*>0$ put
$$
 \lambda_N=1/\sqrt\alpha,\qquad C_N=\tfrac14\int_0^\infty e^{-\lambda_N r}N(r)\,dr,\qquad
 s_N=\lambda_N^{-1}\log(h_*/C_N),\qquad \zeta_N=t-s_N .
$$
Then $s_N\to\infty$. In translated time the rate and its first two derivatives converge uniformly to those of A with $H_A(\zeta_N)\sim h_*e^{\lambda_N\zeta_N}$ at the past end (extend the initial zero jets by zero to $t<0$). The scale converges locally uniformly to $a_A$ with $a_A(-\infty)=1$.

Indeed the linearized rate from rest is $\tfrac12\int_0^t[\cosh(\lambda_N(t-r))-1]N(r)\,dr$. Its jet through order two is $O(C_N e^{\lambda_N t})$ and differs from $C_N e^{\lambda_N t}(1,\lambda_N,\lambda_N^2)$ by $O(m_N)$ uniformly: even the omitted future integral has a bounded translated kernel. The regular first-order system for the triple has linear exponents $0,\pm\lambda_N$ and quadratic remainder near zero. Under the bound $B_N C_N e^{\lambda_N t}$ for the triple, convolution of that remainder with the linear propagator costs $O(B_N^2 C_N^2e^{2\lambda_N t})$. Taking $B_N$ large, then $C_Ne^{\lambda_N t}\le\delta_N$ for a sufficiently small **fixed** $\delta_N>0$, closes the bound by continuity independently of the drive shape.

On compact translated intervals in this early region, subtract the forcing primitive from the last entry: its oscillation is at most $m_N/(2\alpha)$ and the remaining derivatives are bounded. Every subsequential limit therefore solves the unforced system with the specified growing term and $O(e^{2\lambda_N\zeta_N})$ remainder. A has that expansion by the smooth unstable arm at the saddle (or integrate its quadratic rate remainder from the past). Such a solution is unique: propagate a difference from $-L'$ to a fixed early time. The amplification is $O(e^{\lambda_N L'})$ by variation of constants and Grönwall, since the perturbation of the linearization is integrable there, while the initial difference is $O(e^{-2\lambda_N L'})$. Continuous dependence with $L^1$ forcing gives convergence on every later compact interval. The early envelope fixes the integration constant for $\log a$.

For the late tail use $E_N(t)\le E_N(s_N+L')+m_N/2$ for $t\ge s_N+L'$, **not** monotonicity. First send $m_N\to0$, then $L'\to\infty$. The upper bound approaches the unique minimum of $-H/2+\beta H^3/6$ on $H\ge0$, at $1/\sqrt\beta$. The two nonnegative terms divided by $2H$ in the energy then confine $H,\dot H$ uniformly near $1/\sqrt\beta,0$; its regular expression does the same for $\ddot H$ near zero. Together with the early bound this proves the asserted uniform convergence, hence convergence of the side's $A,\inf F,D_1$. At unit frequency at zero its total integral tends to $-2\int_{\mathbb R}H_A^2\,dt/a_A$: the early tail through $s_N-L'$ costs $O(e^{-2\lambda_N L'})$, the late tail at most $2\sup H/a(s_N+L')$ by differentiating $1/a$ (use the cubic ceiling with the side mass). The residual integral lies in $(0,m_N]$. For two active sides tending to zero mass use separate shifts and add two copies; an inactive side contributes zero. Changing the observer or alternating the number of active sides need not preserve that limit.

**Peak sensitivity.** In contrast, $\alpha H'''=g_N(\zeta_N)+N/2+o(1)$ uniformly on the side by the regular equation, where $g_N=\alpha H_A'''$. For $\|N\|_\infty\to P_{\rm pk}\in(0,\infty)$ the [range of possible limits](../../logs/20270101T140003Z.md#a-fixed-peak-at-a-moving-phase) of the side's $D_2$ is
$$
 \frac{1}{\|H_A'\|_\infty}
 \left[\max(\|g_N\|_\infty,P_{\rm pk}/2+\min g_N),\
       \max(\|g_N\|_\infty,P_{\rm pk}/2+\max g_N)\right].
$$
Indeed $g_N$ tends to zero at both ends and takes both signs since $H_A''$ is nonconstant with equal end limits. On any fixed translated interval near an extremum there are points of vanishingly small drive by the mass bound. This and near-peak points give the lower bound; nonnegativity gives the upper. For attainment, in fixed units start with a smooth bump of mass $\delta$ and height $O(\delta)$ inside $(1,2)$. Add a peak of height $P_{\rm pk}$ and width $\delta^2$ at its shift plus a fixed phase. The added weighted mass relative to the first is $O(\delta^2)$, so the shift changes by $o(1)$. On the peak the background tends uniformly to its phase value; the absolute maximum over added values in $[0,P_{\rm pk}/2]$ occurs at an endpoint. Vary the phase to fill the interval. For vanishing peak one recovers A's $D_2$; an unboundedly growing peak forces divergence. At $(\alpha,\beta)=(1,9/4)$, translating the prior orbit [25, (8)–(9)] gives $H_A'=\operatorname{sech}^2(t/2)/6$, $\min g_N=-1/12,\max g_N=1/36$. A unit limiting peak allows $[5/2,19/6]$, not A's $1/2$. These limits concern prescribed drives, not a fixed matter system.

### 3.2. How far the amplitude argument goes

The following are analytical bounds from the [flat chart analysis](flat-frw-rigidity.md#41-two-end-arguments) and [joint estimate and method limit](flat-frw-rigidity.md#42-joint-bound-for-positive-coefficients), not changes to the $9/11$ statement. Keep the first sentence of §3.1, without assuming integrability.

* For $\alpha\le0$, bounded $H$ and $\beta H^2\le3/2$ suffice. Put $P_H(y)=-2y+4\beta y^3/3$ and $\Psi=P_H(H)+2\alpha\ddot H+6\alpha H\dot H$. Then $\dot\Psi=N-6\alpha\dot H^2\ge0$. Averages against translates of a smooth nonnegative unit bump supported in $(0,1)$ are bounded by integrating derivatives off $H,H^2$. Preceding and following averages bound $\Psi$ itself. For $\alpha<0$, $\dot H\in L^2$, so on unit translates escaping to an end where the initial values converge to $h_c$, the profiles converge uniformly to $h_c$ by Cauchy–Schwarz. The limiting average is $P_H(h_c)$; at $\alpha=0$ this is immediate without averaging. Since $h_cP_H(h_c)\le0$, a positive future limit forces all future cluster values strictly negative and thus a finite affine tail; similarly a negative past limit is impossible. Both limits are zero. Thus $H$ is constant (at $\alpha=0$ use discreteness of the polynomial zeros), hence zero. Any finite $A$ works for $\beta\le0$, and $A\le9/2$ works for $\beta>0$: use the spatial bound above or $12|\alpha|H^2\le A$ by the same scalar comparison if $\alpha\ne0$. At the origin use $N=-2\dot H$.
* For $\alpha>0,\beta\le0$, $A<3$ gives $F\ge f>0$, so I applies.

**Joint exclusion for positive coefficients.** Write $c_{\rm flat}$ for the infimum of §5.1's $A$ over **both** real coefficients and nonstatic smooth positive full flat profiles on $\mathbb R$ with global residual NEC and one two-sided complete null geodesic, for (2) without extra radiation. No $F$ or integrability premise. The two bullets leave only $\alpha,\beta>0$ near the lower bound. We give the [five-band comparison A08a.18q](../../logs/20270101T210003Z.md#a-variable-cubic-correction-on-five-bands) with the [domain qualification](../../logs/20270101T210003Z.md#journal-clarifications-and-independent-tests).

Suppose $A\le c=3T_0/(1+T_0)$, $T_0=87/40$. Put $b_0=1-c/3$, $k_m=\beta/(4\alpha)$, $K_0=\min(k_m,1)$ and
$$
 h_0=\frac{\beta H^2}{T_0 f},\qquad v_0=\frac{\beta\dot H}{T_0 f},\qquad y_0=\frac{b_0}{f}.
$$
Here $b_0\le f\le1+c/3$. The whole-axis bounds $12\alpha H^2,3\beta H^2\le c$, the time eigenvalue and the definition of $f$ give respectively
$$
 0\le h_0\le K_0y_0,\qquad |h_0+v_0|\le y_0\le1,\qquad
 2h_0+v_0=\frac{2k_m}{T_0}[(1+T_0)y_0-1].
$$
Write $n_m=h_0/y_0$, $q_m=2K_0-1$. Vary the cubic coefficient with $H^2$ and the denominator with $f$:
$$
 V_m=\frac{\dot f+2Hf-\beta H^3(1-P_m)}{a g_m(f)},\qquad
 P_m=p_m+\mathcal J_m(q_m-n_m),\qquad s_m=\frac{fg_m'(f)}{g_m(f)}.
$$
The constants $p_m,\mathcal J_m$ depend only on the band. Since $n_m=\beta H^2/(T_0 b_0)$, the numerator derivative is $-N+3H\dot f+\beta H^2\dot H B_m$, $B_m=1+3P_m-2\mathcal J_m n_m$, also at $H=0$. Thus $-(g_m/f)dV_m/d\ell$ is $N/(a^2 f)$ plus a quadratic form in $(\sigma_m,\theta_m)=(\partial_\ell\log f,H/a)$ with matrix
$$
 \begin{pmatrix}
 s_m & \tfrac12\{s_m[2-T_0h_0(1-P_m)]-2\}\\
 \tfrac12\{s_m[2-T_0h_0(1-P_m)]-2\} & 2-T_0[h_0(1-P_m)+v_0B_m]
 \end{pmatrix}.
$$

For $k_m\le5/8$ use $p_m=-1/3,\mathcal J_m=0$, $g_m(f)=f^{7/2}$, so $B_m=0$. The determinant $2v_m-1-v_m^2/4$, $v_m=(7/2)(2-4T_0h_0/3)$, is concave in $h_0$ with values $3/4,839/4096$ at $0,5/8$.

For $k_m>5/8$ set
$$
 t_m=\max\{0,(2h_0+v_0)/y_0-1\},\quad Z_m=1+t_m-2n_m,\qquad
 L_m=1+q_m+T_0(q_m-t_m).
$$
Then $0\le t_m\le q_m$, $t_m\le n_m\le K_0$, $v_0\le y_0 Z_m$ and $y_0\le(1+q_m)/L_m$. Indeed $t_m\le n_m$ by the time bound. For $k_m\le1$ the identity for $2h_0+v_0$ and $y_0\le1$ give $t_m\le q_m$; for $k_m>1$ use $n_m\le1=q_m$. For the last inequality use $2h_0+v_0\le y_0(1+t_m)$ and replace $k_m$ by $K_0$ in the identity when its bracket is nonnegative; otherwise $y_0<b_0$ suffices.

Choose the positive integrating factor $g_m$ by $g_m(1)=1$ and
$$
 s_m=[1-T_0 y_0t_m(1-p_m)/2]^{-1}.
$$
This means integrating $s_m(f)/f$ for $\log g_m$, **not** taking $f^{s_m(f)}$. For the definition away from attained values, use $y_0=b_0/f$ and replace $y_0t_m$ by
$$
 \min\{q_m,\max(0,2k_m[(1+T_0)y_0-1]/T_0-y_0)\}.
$$
This clips the **product**, agrees on the trajectory and gives a continuous slope on $f>0$ with positive reciprocal by the table. Only $[b_0,1+c/3]$ is needed. Clipping $t_m$ alone would not control the product for $y_0>1$.

The mixed matrix entry becomes $-s_m T_0y_0[n_m(1-P_m)-t_m(1-p_m)]/2$. Since $B_m>0$, replacing $v_0$ by $y_0 Z_m$ decreases the last diagonal weakly. For fixed $q_m,t_m,n_m$ its Schur complement after eliminating $s_m$ is affine in $y_0$ minus a nonnegative multiple of $y_0^2/[1-T_0y_0t_m(1-p_m)/2]$, hence concave on $[0,(1+q_m)/L_m]$. At zero it is 2. At the other end multiply by $L_m^2/s_m$ and set $W_m=T_0(1+q_m)$. It suffices to prove positivity of
$$
 \big[2L_m-W_m\{n_m(1-P_m)+Z_m B_m\}\big]
 \big[L_m-W_mt_m(1-p_m)/2\big]
 -\tfrac14 W_m^2\big[n_m(1-P_m)-t_m(1-p_m)\big]^2 .
$$

**Exact finite check.** The next two bounds after the parameters use $y_0t_m\le q_m$ and $n_m\le(1+q_m)/2$, then band endpoints. For the last two columns let the first unit variable interpolate the $q_m$ band, put $t_m=q_m$ times the second and $n_m=t_m+(K_0-t_m)$ times the third (i.e. interpolate from $t_m$ to $K_0$). Expand the last display in ordinary powers on that cube. For degrees $d=(6,4,4)$ the Bernstein coefficient at index $i$ is the sum over monomials of multi-index $j\le i$ of their rational coefficients times $\prod_{r=1}^3\binom{i_r}{j_r}/\binom{d_r}{j_r}$. This gives the following minima over all 175 controls per band, **not** sampled values.

| $100q_m$ | $100p_m$ | $100\mathcal J_m$ | Lower $1/s_m$ | Lower $B_m$ | Least control | Index |
|---|---:|---:|---:|---:|---:|---|
| 25–45 | $-3$ | 16 | $79351/160000$ | $53/100$ | $74307883493219/1024000000000000$ | $(6,4,4)$ |
| 45–60 | 4 | 30 | $467/1250$ | $7/16$ | $400343/9765625$ | $(6,4,4)$ |
| 60–75 | 6 | 26 | $3733/16000$ | $76/125$ | $7013831/390625000$ | $(0,4,0)$ |
| 75–85 | 7 | 24 | $22453/160000$ | $7/10$ | $58433236457/6400000000000$ | $(6,4,0)$ |
| 85–100 | 26 | 2 | $781/4000$ | $3477/2000$ | $862233175321/12800000000000$ | $(0,4,0)$ |

Use either choice at a shared endpoint. On the compact ranges the form controls $\sigma_m^2+\theta_m^2$ uniformly. Since $g_m/f$ and its inverse are bounded and $(g_m/f)V_m=\sigma_m+[2-T_0 h_0(1-P_m)]\theta_m$, we have $dV_m/d\ell\le-\delta_0 V_m^2$ for some $\delta_0>0$. Reciprocal comparison on both complete affine tails forces $V_m=0$, then $H=0$. The strict margins on the finitely many compact bands persist for a common small increase of $T_0$. The other signs have room to $3$ or $9/2$. Thus **$c_{\rm flat}>261/127$**, not just exclusion of an attained minimum.

**Why change the multiplier?** This subsumes the analytical $9/7$, $144/73$, [constant-parameter bands](frw-classification.review19.md#3-amplitude-attack) and [one-middle-band test](../../logs/20270101T200003Z.md#a-larger-explicit-flat-bound). At $189/95$ only the **constant** method fails: for $\beta=7\alpha/2>0$ test the form above with $P_m=1-4r_m/3$, constant $r_m\in[0,1],s_m>0$ and $\mathcal J_m=0$, at $(H^2,\dot H)=(0,c/(3\beta)),(c/(4\beta),c/(12\beta))$ with $c=189/95$. Writing $j_m=s_m(1-r_m)$, the determinants are $d_0=3-(s_m-2)^2-252j_m/59$ and $d_1=s_m/32-[(s_m+63j_m-64)/64]^2$. Then $4096d_1+472d_0+(s_m+63j_m-48)^2=8[-7+20(s_m-2)-59(s_m-2)^2]<0$. Strict failure persists on scaling the jets slightly inward and perturbing the zero speed; $\ddot H,\dddot H$ can then set the form direction and $N=0$. This is no continuation theorem for those jets.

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

**First two modified speeds and the v5 bracket.** In units with $H_\infty=h>0$, use $y_b=(H/h)^2$, $\dot H=h^2 g_b(y_b)$, $g_b=(1-y_b)P_{b,0}$, $a(0)=1$, $H(0)=0$. In the formulas above replace $\alpha,\beta$ by $(\alpha h^2,\beta h^2)=\lambda_b(L_b,E_b)$, so $w_b=N/(2h^2g_b)$ and $r_b=\rho/h^2$. The original row uses $h=1$ in its chosen units. In the table, polynomial lists are ascending through degree five, followed by the degree-twenty coefficient; all omitted terms vanish.

| Flow | $1000P_{b,0}$ | $(L_b,E_b)$ | $\lambda_b$ tested | Lower test for $w_b$ at $\lambda_b=1$ |
|---|---|---|---|---|
| Original | $(1790,146,103,63,66,75;0)$ | $(33/160,297/640)$ | $1,1000/1001$ | $1/1000$ |
| [A08a.12](../../logs/20261228T170002Z.md#flat-amplitude-bounds) | $(1790,146,103,63,66,75;-243)$ | $\tfrac{999}{1000}(33/160,297/640)$ | $1$ | $1/20000$ |
| [A08a.15](../../logs/20261228T170002Z.md#L236) | $(1745,134,93,92,-35,181;-210)$ | $(20632,47454)/10^5$ | $1,40000/40001$ | $1/40000$ |

Here is a finite check independent of the profile search. For each reference pair ($\lambda_b=1$) apply §5.1 with $y_b=(i+y)/64$, $0\le i<64$. Strictly positive coefficients result for $P_{b,0}-3/2$, $P_{b,0}'+4.86$, $w_b$ minus the last column, $r_b-3/2$, $r_b-g_bw_b-1$, $-1-g_b'$, $3+g_b'$; also for $3E_bg_b(0)-6L_b(g_b+2y_b)$ **only in the two modified rows**. One can compute $w_b=-r_b'/3$ directly by polynomial differentiation. At a common scaling the new $w_b$ is $\lambda_b w_b|_{1}-(1-\lambda_b)>0$, and $r_b-g_bw_b$ interpolates with $3y_b+g_b$ at zero scale. Thus DEC persists. The same simple zeros give a whole-axis bounce, $a\ge1$, $\int\dot H\,dt=2h$, complete achronal lines and finite negative total integral. The full geodesic and Cauchy arguments of §4.2 apply unchanged.

All products scale by $\lambda_b$. The scaled original gives the intervening comparison ([synthesis §4.1, lower proof and (24)](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L528-L575)) $2313/1171<c_{\rm flat}<2493/1001$. In the modified rows the two spectral suprema are $3\lambda_b E_bg_b(0)$ and $3\lambda_b E_b$ by the slope tests. Now it is the **central time product** that attains $A$, giving $2.489523609375$ and $2.4842169\lambda_b$, respectively. In particular
$$
\boxed{2349/1183<c_{\rm flat}\le2.4842169\,(40000/40001)<2.48416.}
$$
This uses the later candidate bounds only via the matrix and polynomial tests just given, not by attributing them to the [earlier review](../../logs/20261228T210002Z.md#L316) or to A09b. Sharpness and attainment of the infimum remain open. The tail changes affect radiation tolerance (§5.3).

**A smaller explicit upper test.** With the same A08a.15 speed, $\lambda_b=80000/80003$ and $10^7/10000383$ give $A=2258379/909125$ and $8280723/3333461$, respectively. For these smaller scales use **256** cells: the unscaled $w_b$ has lower controls above $.00003837487$, so both new sums remain positive. The previous potential interpolation still works. In particular the last strict margins permit a further small decrease, as in the [flat companion](flat-frw-rigidity.md#52-a-non-power-bounce-and-a-smaller-amplitude).

For [speed III, A08a.24](../../logs/20261229T080002Z.md#new-quantitative-checks) use the same equations and the following ascending coefficients of $10^6 P_{b,0}$:

```text
1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,
-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,
-93687420,-100000000,60627397,100000000,-67402102
```

Here $P_{b,0}(1)=2$. At $(\alpha h^2,\beta h^2)=(.20431,.47254)$, 64 cells certify $P_{b,0}>1.749$, $-2.321<g_b'<-1.600$, $w_b>.00000243$, $r_b-g_bw_b>1.58$ and the scalar product below $2.4798$. At $y_b=.878$ the scalar product exceeds $2.47977595$, greater than the largest time product $2.47975902642$. Instead of relying on a numerical optimum, take a nearby **distinct rational pair** $(.20430778,.47253815)$, not a common rescaling. The same density gap holds; on 1024 cells the least controls of $w_b$, $2P_{b,0}w_b$ and $2.47975-6(.20430778)(g_b+2y_b)$ exceed $3.86\cdot10^{-8},1.76\cdot10^{-7},5.10\cdot10^{-7}$ respectively. The time and spatial products are bounded by $3(.47253815)g_b(0)=2.47974931813245$ and $3(.47253815)$ by the slope tests. Both pairs thus give complete DEC witnesses as above, proving
$$
\boxed{261/127<c_{\rm flat}<2.47975.}
$$
The [fixed-speed optimization](../../logs/20261229T080002Z.md#minimizing-the-three-products) minimizes $A$ over **both coefficients at fixed speed** with $w_b\ge0$. At fixed $h$ the geometric scalar and spectral suprema are separately finite and positive. Thus any feasible budget confines the coefficients to a compact rectangle; the constraints are closed and the minimum exists. It is positive since the zero pair gives $w_b=-1$. Strict slack on the compact $y_b$ interval would persist under a small common decrease of both products, contradicting minimality. Hence at a minimizing pair $w_b=0$ somewhere. Even contact only at $y_b=1$ excludes positive transfer by (13): for these $P_{b,0}(1)=2$ speeds $J_r$ has a finite positive limit (§5.3). This does not assert attainment or contact for $c_{\rm flat}$.

**Nonzero residuals, $\alpha>0$.** For $0\le\chi_b\le9/4$ take $(\nu_b,\alpha h^2)=(2,1/4)$; for $9/4\le\chi_b\le9/2$ take $(3/2,2/9)$. The first endpoint of $N/(2\dot H)$ vanishes and the second is nonnegative in each range. The gap calculation in §3.1 still gives DEC since $\beta h^2\le1$. For $9/2\le\chi_b\le617/100$ take the [different speed A08a.30](../../logs/20261229T080002Z.md#wec-outside-the-power-family)
$$
1000P_{b,0}=1800+520y_b+200y_b^2+35y_b^3+300y_b^4-955y_b^6,\qquad \beta h^2=.999,\qquad \alpha h^2=.999/\chi_b.
$$
With 64 cells $P_{b,0}\ge1.8$, $-2.34<g_b'\le-1.28$. At the two endpoints $w_b>.01980720,.00129539$ respectively, $r_b-g_bw_b\ge.003$, and $3(.999)g_b(0)-6\alpha h^2(g_b+2y_b)>2.63$. Interpolate in $\alpha h^2$, **not** in $\chi_b$. This gives residual DEC with $A=5.3946$, not a general WEC boundary. Changing $.999$ to $.995$ at $\chi_b=49/8$ gives $w_b(.446)<-.000911$ by substitution.

#### Fixed positive ratio versus free coefficients

For clarity, the [large-ratio comparison](../../logs/20261230T080002Z.md#second-term-in-the-flat-curvature-cost) is a separate analytical limit. Fix $\alpha,\beta>0$ and write $K_A=\sqrt{\chi_b}$, $V_A(\zeta)=\zeta^2-\zeta^4/3$, $z_A=\sqrt{3/2}$, $m_z=\sqrt{V_A(z_A)}=\sqrt3/2$ and $J_A(\zeta)=\int_0^\zeta\sqrt{V_A}=1-(1-\zeta^2/3)^{3/2}$. For any one of global residual NEC, WEC or DEC, over nonstatic profiles with the other full flat premises of §3.1,
$$
\inf_{\text{fixed ratio}} A=3K_A m_z+9(1-\sqrt2)+O(K_A^{-1})\qquad(K_A\to\infty).
$$
The common coefficient scale drops out in $\tau_A$. Matching these two terms does not make A a finite-ratio minimizer. The [separate positive-load comparison](../../logs/20261230T150002Z.md#comparing-first-visits) varies the residual; its optimization is not used here. For $N=0$ the regular equation is $\partial_A^3y_A=K_A^2(1-2y_A^2)p_A-6p_A^2-3y_A\partial_Ap_A$. Initial data $(y_A,p_A,\partial_Ap_A)=(0,d_A,0)$ give constant $r_A=d_A^2/K_A^2$; setting $d_A=0$ at a finite time yields the static solution by uniqueness, not the unstable arm of A.

For the lower bound use $y_A=\sqrt\beta H$, now signed, $p_A=\partial_A y_A$, $r_A=\beta\rho/3$. It suffices to treat $A\le3K_A m_z+10$, so $p_A\le K_A m_z+10/3$ by the normal eigenvalue. From (2),
$$
\partial_A r_A=-y_A\beta N,\qquad
\partial_A(a^3\partial_Ap_A)\ge a^3p_A[K_A^2(1-2y_A^2)-6p_A].
$$
The right side is positive on rises with $0\le y_A\le1/2$ for large $K_A$. Orient to have some positive rate. It must be approached from arbitrarily small positive values or the past affine length is finite. Between small values and their first doubling there are rises. At a transverse crossing of zero with $p_A>0$, choose the orientation with $\partial_Ap_A\ge0$ there: reversal negates $y_A$ and $\partial_Ap_A$ but preserves $p_A$. **Start just after the crossing**, at arbitrarily small $s_A=y_A>0$: strict increase of $a^3\partial_Ap_A$ gives $\partial_Ap_A>0$ even if it vanished at the crossing. Otherwise trace each selected rise back: it starts with zero speed or has finite integrated speed on an infinite past interval. Earlier smaller speeds and the mean value theorem again give arbitrarily small positive $s_A$ with $p_A>0,\partial_Ap_A\ge0$. From each start the rise reaches $1/2$, since its speed cannot decrease before that hit. We integrate only from $s_A>0$, never through the singular endpoint.

On this rise use $\zeta=y_A$, $W_A(\zeta)=p_A^2$ and view $p_A,r_A$ as functions of $\zeta$. The density identity gives
$$
\left(\frac{W_A-K_A^2V_A}{\zeta}\right)'=-6p_A-K_A^2r_A/\zeta^2 .
$$
As $r_A$ is nonincreasing and $K_A^2 r_A(s_A)\le K_A^2(s_A^2-s_A^4)+W_A(s_A)$, integration gives
$$
W_A(\zeta)\ge W_A(s_A)+K_A^2[(\zeta-s_A)^2-\zeta^4/3+4\zeta s_A^3/3-s_A^4]
-6\zeta\int_{s_A}^\zeta p_A .
$$
The speed cap leaves a uniformly positive lower bound on $[1/2,z_A]$ for large $K_A$ and small $s_A$, excluding a stall before $z_A$. Integrating **backwards** from $W_A(z_A)\le K_A^2m_z^2+O(K_A)$ gives
$$
W_A(\zeta)\le K_A^2V_A(\zeta)+O(K_A\zeta)+W_A(s_A)+K_A^2s_A^2,\qquad s_A\le\zeta\le z_A .
$$
Indeed the density integral costs at most $K_A^2\max(r_A(s_A),0)$ and the speed integral costs $O(K_A\zeta)$, with constants independent of the rise. Since $\sqrt{V_A}\ge\zeta/\sqrt2$, this bounds $p_A$ by $K_A\sqrt{V_A}+O(1)+\sqrt{W_A(s_A)}+K_As_A$. Insert this in the forward inequality, using $W_A(s_A)-6z_A^2\sqrt{W_A(s_A)}\ge-9z_A^4$. Send $s_A\downarrow0$ at fixed $K_A$; the supremum over hits of $z_A$ has $W_A\ge K_A^2m_z^2-6z_AK_A J_A(z_A)-O(1)$. The normal product $3(p_A+z_A^2)$ gives the lower correction $3[z_A^2-3z_AJ_A(z_A)/m_z]=9(1-\sqrt2)$.

Family A gives the matching upper bound. Its energy gives $p_A^2\le K_A^2 V_A(y_A)$ and, at any repeated rate, the first visit has greatest absolute speed. On the first rise $W_A=K_A^2 V_A-6\zeta\int_0^\zeta p_A$ since $p_A\sim K_A\zeta$ at zero. Up to $z_A+1/10$ the loss is at most $3K_A\zeta^3$, preventing any stop and giving $p_A=K_A\sqrt{V_A}+O(\zeta^2)$ uniformly. Near $z_A$ substitution and a square-root expansion give
$$
p_A+\zeta^2=K_A\sqrt{V_A}+\zeta^2-3\zeta J_A/\sqrt{V_A}+O(K_A^{-1}).
$$
The leading profile has a nondegenerate maximum there. A quadratic loss times $K_A$ against a bounded derivative of the correction allows at most $O(K_A^{-1})$ improvement over the value at $z_A$. Outside that neighborhood $\sqrt{V_A}$ has a fixed gap, and later negative speeds cannot increase the absolute normal product beyond its first-visit bound. The other products $|p_A+3y_A^2|$ and $6|p_A+2y_A^2|/K_A^2$ are smaller in supremum for large $K_A$. This proves the limit without sampling the orbit.

### 3.3. Comparison map

Unless explicitly conditional, the FRW tests use smooth positive profiles on the whole cosmic axis and global residual NEC. A line includes achronality and two-sided affine completeness; a two-sided complete null geodesic need not be achronal. Tangents are nonzero. Negative rows assert **existence**, with integrable total contraction, not a sign forced by the inequalities.

| Model | Additional conditions | Result |
|---|---|---|
| Full flat | Two-sided complete null geodesic; $\beta\ge0,F>0$ everywhere **or** $A\le9/11$ | Static (chart records). Analytically $F>0$ suffices for either sign of $\beta$ by I, the wedge below and the chart test. For amplitude alone §3.2 gives $261/127<c_{\rm flat}<2.47975$. |
| Full flat | Two-sided complete null geodesic; $\alpha=0$ or $\beta+9\alpha\le0$ | Static analytically (§3.1), including unbounded-rate candidates; no $F$ or integral premise. Outside this set there exist nonstatic powers with negative total average. |
| Full flat, global residual WEC **or** DEC | Two-sided complete null geodesic | Universal staticity exactly for $\alpha\le0$ or $\beta+9\alpha\le0$ (§3.1). Outside: negative total average with DEC, including $D=0$ at every positive $\chi_b$ for $\alpha>0$. The $617/100$ endpoint concerns only one nonzero-density recipe. |
| Flat transfer diagnostic, not a fixed-law premise | At fixed geometry assign $C_r/a^4$ to the model, $C_r\ge0$ | Original non-power: no positive allowance. A08a.15: sufficient $10^6 C_r/h^2$ ceilings $80,30,2,.2$ at scales $1,40000/40001,80000/80003,10^7/10000383$. Endpoint $V_{\phi\phi}/h^2$: original $1.697951$, modified $2$ (§5.3). |
| Any spatial curvature | $\alpha\ge0$, **both inequalities in (3), also at $\alpha=0$**, no global sign needed | $Y\le0$ by I or algebraically at zero; open impossible, flat static with a two-sided complete null geodesic, round closed de Sitter with a line. |
| Unit closed, $\alpha\le0$ | Full round line or given strip of §4; $C\Xi<3$ and both $B$ limits zero, **or** $Q_H>0$ and both $B_H$ limits zero | Cosine; regular ends suffice for the limits, not generally the sign. |
| Unit closed, $\alpha<0,\beta>0$ | Whole cosmic axis and full round slices, line or $L\le\pi$; residual WEC and $\chi\le17/6$, **or** residual NEC, $A\le9/11$ and $\chi\le51/2$ | Cosine (§4, analytical, endpoints included, end control derived). |
| Unit closed, $\alpha<0$, $C>0$ | Full round line, $F\ge1/2$ everywhere | Cosine (§4, analytical, no regular-end assumption). |
| Closed, $\alpha<0$ | Each $7\le\chi\le28$ | There exists a residual-DEC example with $f>F>0$ and negative average on a line; extendible hemisphere and, analytically, globally hyperbolic complete sphere. |
| Spatial wall, $(\alpha_{\rm wall},\beta_{\rm wall})=(-\alpha,-\beta)$ | Each preceding pair in closed notation | There exists a residual-NEC example with $f>F>0$ and negative average on a line; complete extension not globally hyperbolic. Not temporal FRW. |
| *[A01](anomaly-classification.md) (sibling)* | Unrestricted conformally flat chart model, residual NEC, no extra coupling/amplitude cap | Universal achronal ANEC holds **iff** $\alpha=\beta=0$; some witnesses are extendible or non-FRW. |
| *[A02](small-curvature.md) (sibling)* | Extendible non-FRW Cauchy chart, $\alpha<0$, $\beta>3\lvert\alpha\rvert/4$, arbitrary $c>0$ | Negative ANEC with $\lvert\alpha R\rvert,\lvert\beta\lambda\rvert\le c$ (amplitude only; this recipe fails [A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) for relative $R$ variation, not an FRW $Y$ test). |
| *[A04](open-vacuum-bounce.md) (sibling)* | Open FRW ($k=-1$), every $\alpha,\beta<0$, pure residual $-\Lambda g$ ($\Lambda=-3\beta/\alpha^2>0$) | Global bounce with Cauchy time and negative ANEC (outside free conformal-field $\beta>0$ sign). |

The last three rows locate distinct sibling results, not inputs to the proofs here. In particular the small-amplitude cut drops homogeneity; it does not evade §3.2 in a flat FRW chart. In A02, on the length $\sqrt{|\alpha|}$, the signed ratios $|\alpha|g^{-1}(dR,dR)/R^2$, $|\alpha|\Box R/R$ and the two corresponding transverse frame derivative ratios tend to **one** along its specified tail at every positive pulse amplitude. Absolute fixed-order derivatives can nevertheless be small. There is no preferred FRW $Y$ there, nor a failure theorem for other recipes. The growth and decay conditions on non-FRW conformal factors in the [separate analysis](non-frw-anec-counterexamples.md) are not automatic from amplitude control.

**Limits of this map.** The flat end proof is not a closed-strip argument: for closed lines with $C\le0$, (6) still needs its boundary control, supplied for instance by bounded $X$ when $\alpha<0$. For $\alpha<0,\beta>0$, the whole-axis round WEC exclusion through $17/6$ is not an NEC-only result. For WEC with $F>0$, the interval $(17/6,7)$ is not classified here. For $D=-\Lambda g$, $\Lambda>0$, [A03b](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25) reports computer-assisted enclosures at $7/2,18/5,15/4,19/5,4$; [A03c](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40) reports reruns and adds $69/20,17/5$, with [conservative floors](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L16) $F\ge0.325,0.385$ respectively. These are isolated rays, not an interval, a Lean result or an independent replay here. Beyond the finite recipes, [A03i](positive-coupling.md#61-beyond-the-finite-table-computer-assisted-not-a-lean-root) gives a separate computer-assisted varying-shape construction starting at $16573167/592000<28$; it has no common positive $F$ floor and fails amplitude smallness. Neither that continuation nor the [broader coefficient map](frw-anec-classification.md) is an extra A09b clause. No claim about stationary propulsion metrics is involved.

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

**When the end data follow ([closed companion §§3.1–2](closed-frw-rigidity.md#31-automatic-end-control-analytical)).** On the whole cosmic axis with full unit round slices, $L\le\pi$, $\alpha=-a_H<0$ and global $N\ge0$, finite $S_X$ suffices. Lipschitz continuity and infinite cosmic time give $v\to0$. Equation (2) bounds $\ddot Y+3H\dot Y$ above by $-6Y^2+[(CX-1)/a_H+4(H^2-v^2)]Y$, uniformly bounded above. The signed unit means of $Y=\dot H-v^2$ are bounded. Take mean-value points in $[t-3,t-2]$ and $[t-1,t]$, then a point between them with bounded $|\dot Y|$. Integrating the upper derivative bound for $a^3\dot Y$ forward, using bounded scale ratios, bounds $\dot Y(t)$ above. Reflection gives the lower bound; unit means now bound $Y$. Thus the regular-end tests apply.

Finite $A$ bounds $U$ above by some $M>0$, so $\dot H\le M-2H^2$ bounds $H$ by whole-axis comparison. The log derivative of $v$ is then bounded in cosmic time, so $\int v\,dt\le\pi$ bounds $v$. Alternatively for $\beta>0$, global $\rho\ge0$ alone gives $\beta S_X\le1$ as follows. At $X\ge X_0>1/\beta$, if $Y\ge0$ orient to expansion. Then (2) gives
$$
2H\dot U\ge YU+(\beta-1/X_0)X^2/a_H\ge c_2 U^2
$$
for some $c_2>0$. Thus $H>0$, $\dot X\ge0$, and $\dot Y=\dot U>0$ at $Y=0$, preserving this region. Since $H\le\sqrt{U/2}$, $U$ blows up in finite time. Therefore $Y<0$ throughout the excess. Orient instead to contraction: $X,v$ cannot decrease before a turn $H=0$, which finite conformal height forces. At each such turn $v^2\ge X_0$; on either side $v''+v>0$ in the excess gives $v\ge v_{\rm turn}\cos d$ at conformal distance $d$ by the sine kernel. For fixed $0<d_*<\arccos((\beta X_0)^{-1/2})$ this prevents exit through $d_*$ and excludes an earlier endpoint by infinite cosmic time. Such turns therefore lie in a compact interior set and attain a global maximum of $X$ there (every excess at least $X_0$ leads to such a turn). The two-point argument forces a cosine with negative density, impossible. This supplies end control in **both** inclusive tests, not merely on a presupposed regular strip. The same shifted estimate gives the smaller cap $A\le3/4$ for all positive $\chi$; [sharper sufficient floors](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) are not necessary-floor results.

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

With $d\eta=ds/b$ centered at zero, the wall is conformal by factor $b/y$ to the Minkowski sector with spatial coordinates $(y\cos\eta,y\sin\eta,z_m)$. The line $\tau=\tan\eta,y=\sec\eta,z_m=0$ is straight and achronal; $d\ell=(b/y)^2d\tau=b\,ds$ gives completeness and the same geometric integral. The static unit observer $(y/b)\partial_\tau$ measures $(b/y)l^\tau=y/b$, so at the center $y=1$ the unit-energy tangent is $b(0)l$. Separately $s=0$ is totally geodesic since $\dot b(0)=0$. There $\tau=y,z_m=0$ reaches the Poincaré horizon at infinity in finite affine length proportional to $\int_1^\infty y^{-2}dy$. A diamond based at $y=1$ with time separation greater than two can instead approach the missing timelike boundary $y=0$.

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

For static flat space $A=D_1=D_2=0,F=1$. Closed cosine and flat exponential have $A=h^2\max(12|\alpha|,3|\beta|)$, $F=1-(4\alpha+2\beta)h^2$, zero variation and vanishing total null contraction. The flat powers with exponents $1/2,2/3$ respectively have $A=3,8/3$ and $\inf F=0,-8/9$. Differentiating their squared hyperbolic secants gives $(D_1,D_2)=(4/(3\sqrt3),2)$ and $(4/(3\sqrt6),1)$ on $\sqrt{|\alpha|}$. The $\sqrt{|\beta|}$ length is inactive for the first; for the second it gives $(2/\sqrt6,9/4)$. The original non-power bounce at reference coefficients has $2.4929<A<2.493$, $\inf F=F(1)=-241/320$ in the $y_b$ variable, and $\|Y\|_\infty=g_b(0)$. Testing $y_b=1/4$ and zero gives $D_1^2\ge\alpha[g_b(1/4)g_b'(1/4)/g_b(0)]^2>0.34$ and $D_2\ge2\alpha|g_b(0)g_b'(0)|=1.2138885$. None passes the joint test. All these full flat bounces have $a\ge1$, so the continuation and Cauchy arguments of §4.2 apply.

For the first three speed rows of §3.2, $-3<g_b'<-1$ and $E_b>L_b$ give $\inf F=1-\lambda_b(4L_b+2E_b)$ at the limiting ends, not a finite-time minimum. In row order the subtracted factors before scaling are $1.753125,1.751371875,1.77436$. The denominator of $D_j$ is $h^2 g_b(0)$. Testing at $y_b=1/4$ gives $D_1^2\ge\lambda_b L_b[g_b(1/4)g_b'(1/4)/g_b(0)]^2>0.32\lambda_b$. At zero, $D_2\ge2\lambda_b L_b g_b(0)|g_b'(0)|$, namely $\lambda_b$ times $1.2138885,1.2126746115,1.1600115048$. The larger $\beta$ scale worsens both. No scaled or modified comparator passes either the amplitude or variation cut.

For speed III the same formulas give $\inf F=-.76232,-.76230742$ in pair order, $D_1^2>.31957$ at the quarter test and $D_2>1.14429$ at the center. For A08a.30 they give $-1.886\le\inf F<-1.645$, $D_1^2>.227$, $D_2>.746$. For general powers in §3.1 use $\dot H=\nu_b h^2(1-y_b)$: the three products are absolute values of affine functions before taking maxima, giving
$$
 A=h^2\max(6|\alpha|\max(2,\nu_b),3|\beta|\max(1,\nu_b)),\quad
 \inf F=1-h^2\max(2\alpha\nu_b,4\alpha+2\beta),
$$
$$
 (D_1,D_2)=(4\nu_b h\sqrt{|\alpha|}/(3\sqrt3),2\nu_b^2 h^2|\alpha|).
$$
Thus the strict large-$h$ counterexamples fail both cuts (take $h$ sufficiently large); the two further fixed-power WEC choices already fail amplitude. All these witnesses use full Euclidean slices, not compact quotients.

**Family A has positive coefficients but does not have $F>0$ globally.** From $\mathcal E_A<0$, $|p_A|\le\sqrt{\chi_b}\,y_A\sqrt{1-y_A^2/3}\le m_A=\sqrt{3\chi_b}/2$ and $y_A^2<3$. Hence
$$
\max(3,12/\chi_b)\le A\le\max(3(m_A+3),6(m_A+6)/\chi_b),\qquad
-5-(2m_A+12)/\chi_b\le\inf F\le-1-4/\chi_b .
$$
The right coupling bound is a **limit**, not necessarily the infimum. By (11) the limiting $H^2\ell_P^2$ for matched counts is $360\pi/(n_s+11n_M/2+62n_v)$ and the limiting Planck scalar is twelve times that. For the derivative diagnostics let $M_A=\|p_A\|_\infty$. Then
$$
\partial_Ap_A=p_A^2/(2y_A)-3y_Ap_A+\chi_b y_A(1-y_A^2)/2,\quad
M_A\ge\min(\chi_b/16,\sqrt{3\chi_b}/8).
$$
Indeed if $M_A<\chi_b/16$, then $\partial_Ap_A\ge3\chi_b y_A/16$ up to the first hit of $1/2$; multiply by $2p_A>0$ and integrate. Since $|p_A/y_A|\le\sqrt{\chi_b}$, this equation and its derivative bound the first and second derivatives of $p_A$ by $C_A=\sqrt3(3\chi_b/2+3m_A)$ and $(\sqrt{\chi_b}+3\sqrt3)C_A+9\chi_b m_A/2+3m_A^2$, respectively. Divide by $M_A$ for the $\sqrt\beta$ ratios and multiply by $\chi_b^{-j/2}$ for $D_j$. These upper bounds alone do not disprove slow variation; amplitude already excludes the joint cut.

**Lower tests on A alone.** For $K_A=\sqrt{\chi_b}\ge10$ the first rise in §3.2 obeys $p_A\le K_A y_A$, hence $p_A^2\ge K_A^2 V_A(y_A)-3K_A y_A^3$. This is strictly positive through $y_A=1/\sqrt2$ away from zero and bounded below on compact positive subintervals, so the hit occurs in finite time from any smaller positive rate on the rise. There the speed equation and these two bounds give
$$
 p_A^2\ge5K_A^2/12-3K_A/(2\sqrt2),\qquad
 \partial_A p_A\ge K_A^2\sqrt2/3-9K_A/4.
$$
Since $M_A\le\sqrt3 K_A/2$, at the hit
$$
 p_A/M_A\ge\sqrt{5/9-\sqrt2/10}>.6435,\qquad
 D_1\ge\frac{\partial_Ap_A}{K_A M_A}
 \ge\frac2{\sqrt3}\left(\frac{\sqrt2}3-\frac9{40}\right)>.2845 .
$$
The forward Taylor lower parabola with second derivative $-\|\partial_A^2p_A\|_\infty$ cannot exceed $M_A$. Its maximum gives $2(M_A-p_A)\|\partial_A^2p_A\|_\infty\ge(\partial_Ap_A)^2$, hence $D_2>.2845^2/[2(1-.6435)]>.1135$. Both variation caps fail even on $\sqrt\alpha$; on $\sqrt\beta$ multiply by $K_A^j$. The [all-ratio comparison](#family-a-variation-and-affine-moments) improves the second bound here to $1/2$. These are analytical bounds, not estimates for arbitrary competitors.

At $\chi_b=9/4$, $y_A=(1+e^{-3\tau_A/2})^{-1}$ solves the equation. Here $p_A=(3/8)\operatorname{sech}^2(3\tau_A/4)$ gives ratios $1/\sqrt3,9/8$ on $\sqrt\beta$, hence $D_1=2/(3\sqrt3),D_2=1/2$ on $\sqrt\alpha$; the product polynomials give $A=16/3,\inf F=-25/9$. This orbit already occurs in [25, (7)–(9)]: in their $8\pi G_{\rm N}=1$ equation multiply (7) by $K_3$ and set $\beta=K_3,\alpha=-6K_1$, with $K_1=-2K_3/27$. Translate time and normalize the past scale to one in (8). For an arbitrary positive additive constant in the parentheses differentiate (8) directly; the displayed derivative numerators in (9) specialize to constant one. Their (4) also displays a factor two on the first Ricci contraction. The match is to the Friedmann component (7) and orbit, not a tensor or stability dictionary.

The cut $H=t$ has $A=9/4$, $\inf F=1/4$ and constant $Y$; both affine ends are finite, and although the metric extends by the same formula, $F=1/2-t^2$ eventually loses its sign. In contrast, $H=-t^3$ has $\inf F=1$ but unbounded curvature and undefined relative norms. Zero-coefficient controls have $F=1$, $A=0$ and no active derivative length. They do not supply small, slow negative lines with residual NEC.

### 5.2. Tensor tests and realization

For type I with density $e_T$ and pressures $p_i$, NEC requires $e_T+p_i\ge0$, WEC adds $e_T\ge0$, DEC requires $e_T\ge|p_i|$, SEC adds $e_T+\sum_i p_i\ge0$ to NEC. Entries are global in **NEC/WEC/DEC/SEC** order: 1 holds, 0 fails somewhere, ? unestablished. Write $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$ for a positive multiple of $-dg$.

| Geometry | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat | 1111 | 1111 | 1111 |
| Cosine or exponential, rate magnitude $h>0$ | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein static comparison (§5.3), $d_s=(\alpha+\beta)/a^2$ | 1111 | $([2d_s\le1],[2d_s\le1],[2d_s\le1],[d_s\le0])$ | four copies of $[d_s\ge0]$ |
| Family A of §3.1, every $\alpha,\beta>0$ | 0000 | 1111 | 0000 |
| §3.1, prescribed nonzero smooth integrable $N\ge0$ from zero jets, $\alpha,\beta>0$ | 0000 | 1001 | 0000 |
| Both zero-sum flat cosh powers and all polynomial bounce rows (including rescalings) of §3.2 | 0000 | 1110 | 0000 |
| Outer Casimir orbit, **unreduced** one-scalar comparison of §5.3 | 1110 | 1110 | 1110 |
| §3.1, $a=\cosh t$ at zero coefficients | 0000 | 0000 | 1111 |
| All five closed rows | 0000 | 1110 | 0000 |
| Their spatial mirrors | 0000 | 1001 | 0000 |
| §2, $H=t$ on its short interval | 0000 | 1101 | 0000 |
| §2, $H=-t^3$ | 1100 | 0000 | 0000 |
| §2, $H=2+\sin t$ | 0000 | 0000 | 1111 |
| Smooth FRW under I alone, whole cosmic axis | 11?? | ???? | ???? |

On de Sitter $D=-3h^2(1-\beta h^2)g$, $T^Q=-3\beta h^4g$. A negative total integral gives $G_{ll}<0$ somewhere, and there $T^Q_{ll}=G_{ll}-D_{ll}\le G_{ll}<0$ under residual NEC. This compares contractions, not tensor norms. In the closed rows $N\to0$, $\rho\to3\sigma^2(1-b_*)>0$, so SEC fails despite $\rho-p=2\rho-N\ge3\sigma^2$. Mirror density is $p$, pressures $(\rho,-p,-p)$; the density becomes negative but the SEC sum is $\rho-p$. In the polynomial bounce rows $r_b\ge g_bw_b$ gives DEC, and $N\to0$ with positive density excludes SEC. Family A instead has $D$ identically zero. The zero-coefficient $\cosh$ and sinusoidal controls have $G=D$ failing NEC and $T^Q=0$.

For the other §3.1 and §3.2 powers with residual NEC the total and model are 0000. Use §3.2's polynomials with $g_b=\nu_b(1-y_b)$ and actual products $\alpha h^2,\beta h^2$. The residual entries are exactly $1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$: conservation gives $r_b'=-3w_b\le0$, and the two minima use just endpoints and any interior vertex of a quadratic on $[0,1]$. In particular density is not assumed for the large-$h$ converse. No scalar reconstruction across an interior zero is implicit in these tests.

**Why WEC is guaranteed in the last row.** Part I gives $-2Y\ge0$; §3 also excludes $k<0$, so $G_{tt}=3X\ge0$. This uses a whole-axis FRW metric, not just a local sign or a tensor conclusion in Lean. For $H=-t^3$ the total density and null sum are $3t^6,6t^2$; DEC fails near zero, SEC at large times, residual NEC fails at zero and local-term NEC at one. Conversely Minkowski passes every test. Thus the last row's question marks denote genuine variation, not universal violations. Separately, on the $H=t$ cut, $\rho=3/4-3t^2/2$, $N=1$, so $2\rho<N$ near the cuts but $3N-2\rho>0$. Unspecified quantum states have **unknown** NEC/WEC/DEC/SEC, not the entries for the prescribed $T^Q$.

**Profile-by-profile realization.** In absorbed units a canonical minimal scalar has tensor $d\phi\otimes d\phi-g[(\nabla\phi)^2/2+V(\phi)]$. On the five closed profiles set $\dot\phi=\sqrt N$, $V(\phi(t))=\rho-N/2$. Strict $N\ge10^{-6}\sigma^2(1-\xi)>0$ at finite time makes this single valued. Conservation yields $\ddot\phi+3H\dot\phi+dV/d\phi=0$. Through the finite field endpoints, $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ is positive analytic in $\xi=\sin^2 z$; extend **this derivative** and the potential values periodically in $z$. The derivative is bounded below by $10^{-3}$, so its primitive is a globally invertible field coordinate, not a periodic field. For the wall take the same normal derivative and potential $-V$, giving $D_{ss}=\rho,D_{ij}=-p g_{ij}$ and $\Box\phi=d(-V)/d\phi$. For the polynomial bounces of §3.2 at **zero transfer** put $H=h\sin z_b$, $P_{b,0}=g_b(y_b)/(1-y_b)$ with the removable factor cancelled. Then $d\phi/dz_b=\sqrt{2w_b/P_{b,0}}$ and $V=h^2(r_b-g_bw_b)$ extend by the same argument. Constant cosmological stresses need only constant fields and potentials. The physical variables are $\Phi=\phi/\sqrt{8\pi G_{\rm N}}$ and $V_{\rm phys}=V/(8\pi G_{\rm N})$. These are separate classical potentials, not one preassigned theory or a realization of $T^Q$.

### 5.3. Scheme before scale

**Observer units.** Restore $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$; multiply physical stresses by $8\pi G_{\rm N}$. The bare $\ell$ has units of length for dimensionless flat $a$, but area for unit round slices or the mirror; $\mathcal I$ then has units of inverse length or inverse area, respectively. In §3 the tangent gains $a_o$ and the measure loses it, so the physical total integral at unit energy is $a_o\mathcal I/(8\pi G_{\rm N})$, or $b(0)\mathcal I/(8\pi G_{\rm N})$ for the central wall observer (§4.2). Both have units of inverse length cubed. **Action and trace.** Both coefficients have dimensions of length squared. The traces of $H^{(1)},H^{(3)}$ are $-6\Box R,E_4/2$, respectively, so in conformal flatness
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
Here $n_M/2$ is the equivalent Dirac count. [13] distinguishes point splitting or zeta regularization ($-18$) from dimensional regularization ($+12$); its Euclidean counterterm parameter is not $\kappa$. One unshifted scalar gives equal positive entries. No nonempty list with nonnegative counts gives the mirror's negative $\beta$. For $m_c$ copies of either list below, the local offset from the second pair to the first is $\Delta\alpha=-m_c\ell_P^2/(12\pi)$, i.e. $\kappa=m_c/(1152\pi^2)$ in (10).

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

For the flat $2/3$ power and first two speed rows, $\beta/\alpha=9/4$ matches $(28,0,1)$ with $+12$ or $(82,0,1)$ with $-18$, giving numerators $(40,90)$ or $(64,144)$. For the first list $\alpha=m_c\ell_P^2/(9\pi)$. Thus $m_c\ell_P^2(H_\infty^2,\sup R)$ is $(2\pi,24\pi)$ for the power and has first coordinate $297\pi\lambda_b/160$ and second in $9\pi\lambda_b(2.4929,2.493)$ for the original speed. For either modified row with positive first numerator $d_{\rm list}$ per copy,
$$
m_c h^2\ell_P^2=360\pi\lambda_b L_b/d_{\rm list},\qquad
12m_c h^2\ell_P^2\le m_c\ell_P^2\sup R<360\pi\lambda_b\,3E_bg_b(0)/d_{\rm list} .
$$
The lower bound is the tail; the upper is the scalar test in §3.2. For A08a.15, $E_b/L_b=23727/10316$ matches, for example, $(354868,0,13411)$ with $+12$ or $(1066678,0,13411)$ with $-18$, giving $m_c h^2\ell_P^2=(0.000144,0.00009)\pi\lambda_b$, respectively. No nonempty list realizes the $F=0$ power's $\beta=0$. These are coefficient matches, not state constructions or evidence for a large-species approximation.

For the two speed III pairs, scalars alone with a finite shift give $n_s h^2\ell_P^2=360\pi\beta h^2$ and $h^2\Delta\alpha=-.26823,-.26823037$ respectively. More generally this scalar-only matching rule uses $h^2\Delta\alpha=(\alpha-\beta)h^2$ for positive $\beta$. In A08a.30, $\chi_b=31/6$ matches pure vectors with $+12$ and no shift: $h^2\ell_P^2=.999(360\pi)/(62n_v)$, super-Planckian at one vector. The large-$h$ powers with negative $\beta$ have no such free-field matching. Changing multiplicity at fixed products does not cure the joint test.

**A prior flat scalar state theorem.** Gottschalk–Rothe–Siemssen [27] treat the unreduced semiclassical equation on flat $\mathbb R^3$ slices, with the same signature but the opposite wave operator. In their notation take unit field strength (their gravitational coupling is $8\pi G_{\rm N}$, not our action coefficient $\kappa$), zero mass, curvature coupling $1/6$ and vanishing moment tower. In [27, (19)–(21)] this gives $k_2=0$, $k_4=6/(8\pi G_{\rm N})$ and
$$
 \alpha=\frac{k_1}{k_4}=\frac{12(3c_3+c_4)+1/(480\pi^2)}{k_4},\qquad
 \beta=\frac{k_3}{2k_4}=\frac1{480\pi^2 k_4}.
$$
Indeed the bracket multiplying $k_1$ in (21), divided by $a^2$, is $H\ddot H+3H^2\dot H-\dot H^2/2$. Multiplication of that constraint by $-2/(k_4a^2)$ gives exactly $\rho/3=0$ in (2), with no radiation constant. Their (19) gives $U-\alpha(\ddot U+3H\dot U)-2\beta H^2(\dot H+H^2)=0$, i.e. $\operatorname{tr}D=0$. Their (23) checks $H^2=0$ or $1/\beta$ for constant rate. Thus $3c_3+c_4=0$ matches one unshifted scalar in (11), $\alpha=\beta=\ell_P^2/(360\pi)$; the general shift from this value is $\Delta\alpha=16\pi G_{\rm N}(3c_3+c_4)$, corresponding to $\kappa=-(3c_3+c_4)/6$ in (10).

For $a(0)>0$ and three prescribed derivatives, [27, Theorem 1(i)–(iii)] requires $k_2\log(\lambda_0a(0))-k_1\ne0$, here $k_1\ne0$. It gives a unique solution on an interval about zero, propagation of (21) if imposed initially, and a massless Hadamard state with zero moments on the solution interval. Family A at matched coefficients supplies such constrained data at every finite slice; its **whole-axis continuation** comes from §3.1, not a global existence estimate in [27]. In applying the proof on pp. 9–10 to an infinite past, choose two finite earlier times for the smooth switch from a constant scale to the given solution, not fractions of $-\infty$. The Minkowski vacuum data belong **before** the switch (the $t_f$ in the vacuum sentence on p. 10 should be read against the preceding flat region defined using $t_i$). The proof transports forward on the auxiliary metric and back from the common region on the actual metric. We do not independently verify the quantum propagation. For **one unshifted scalar** $H_\infty^2\ell_P^2=360\pi$; the [bounds below](#family-a-variation-and-affine-moments) give $A=12$, $\inf F=-5$ and $.8<-\sqrt\alpha\,\mathcal I<1$.

**Conditional finite product, not a multiplet theorem in [27].** Fix $n_s\ge1$ independent identical free conformal massless real fields. Use [27, (1)–(3), (8)–(10)] for **one** field with unit commutator normalization and auxiliary gravitational coupling $8\pi n_sG_{\rm N}$. Keep the same one-field point splitting, subtraction scales and zero finite shifts independently of that coupling; assume additive renormalized stress with no further common local term. At fixed geometry and state the coupling multiplies the stress in (1) of [27]; it does not enter their field equation or those subtraction formulas. Take centered copies of the resulting state on **that same solution interval and geometry**. The product two-point matrix has the one-field function on the diagonal and zero off diagonal, so subtracting the diagonal parametrix leaves the corresponding smooth remainder. Then
$$
 8\pi G_{\rm N}\sum_{i=1}^{n_s}\langle T_i\rangle_{\rm ren}
 =8\pi n_sG_{\rm N}\langle T_1\rangle_{\rm ren}=G .
$$
This conditional mean equation uses $\alpha=\beta=n_s\ell_P^2/(360\pi)$, not a rescaled field. A whole-line statement requires the state on the entire continued solution, not unrelated states on overlapping intervals. With that continuation each copy contributes the same negative integral and has the total's 0000 code. The past-normalized geometric integral scales as $n_s^{-1/2}$ and $\ell_P^2\sup R=4320\pi/n_s$, but $A=12$, $\inf F=-5$ and the two failed variation tests are unchanged. Neither small fluctuations, a justified large-species cutoff nor perturbative branch selection follows. Condition 1 of [16, pp. 2–3] concerns a valid semiclassical description and the full source; neither field counting nor our illustrative cuts decide it. There is no such inference for arbitrary lists, subtractions, walls or closed charts.

**Closed vacuum comparison.** [14, (2.13a,b), (4.1)–(4.3)] uses the same first tensor and the **opposite** third tensor with a compensating plus sign. Thus its closed Robertson–Walker conformal-vacuum formula, without its separately displayed classical radiation, agrees at the **tensor** level with our $+12$ law after absorption. There are two different uses of (10). To describe an **already chosen** negative net $\alpha$ from the $-18$ column in the $+12$ subtraction, the $+30$ per vector in the vacuum coefficient must be offset by $-30$ in the remaining local contribution, in the units of (11). This keeps the same net equation. Starting instead from the **unshifted** $+12$ law and adding the full $\kappa I_2$ above without compensation changes the net equation to the first column; it is not a relabeling. A vacuum subtraction change acts on the full tensor. The trace alone would not select this comparison. For example on the Einstein static universe $Y=-X=-a^{-2}$, so $T^Q_{tt}=3(\alpha+\beta)/a^4$. Per vector that is 132 versus 222 in units $\ell_P^2/(360\pi a^4)$. Holding the first vacuum number fixed while replacing the local term would produce a spurious $-90$ offset; shifting both leaves their difference unchanged. In [13] after (2.16) the vacuum integration constant is $\alpha_{\rm HHR}/2$ in that convention, not universally zero. No independent global state construction, restriction to the chart, fluctuation estimate or wall boundary prescription follows.

**Same tensor, different branch test.** For the full cosine $a=\cosh(ht)/h$, $X=h^2$, $Y=0$ and $H^{(1)}=0$. With $D=-\Lambda g$ this gives $3h^2(1-\beta h^2)=\Lambda$. In [14, (4.4)–(4.6b) and the next paragraph], their constant $H$ is our $h$, not $\dot a/a$, and $\beta=8\pi G_{\rm N}\beta_q$ in restored units. At positive $\beta$ with real roots, $h^2=(1\pm\sqrt{1-4\beta\Lambda/3})/(2\beta)$. They reject the plus branch because it diverges as $\beta_q\to0$ at fixed source. The minus branch tends to $\Lambda/3$. Neither this selection nor an expansion in the coefficients is imposed on our profiles. In particular $F>0$ tests a coefficient, not that limit.

For the static comparison the model is traceless radiation, and the residual has $(\rho,p)=a^{-2}(3-3d_s,-1-d_s)$, giving the tests in §5.2. Here $A=a^{-2}\max(6|\alpha|,2|\beta|)$, $D_j=0$ and $F=1-2d_s$. A large radius permits joint smallness, but $Y<0$ and a full-sphere null geodesic loses achronality beyond the antipode.

**A specified reference is additional input.** For a sufficiently regular homogeneous isotropic state of one conformally coupled massless scalar on auxiliary closed $C^4$ FLRW, [23, Proposition 3.1] has $I=-H^{(1)}$, the same $H^{(3)}$, and after absorption $\alpha=8\pi G_{\rm N}\gamma$, $\beta=G_{\rm N}/(360\pi)$, $C_r=8\pi G_{\rm N}C_\omega$. The modes $e^{-ik_{\rm mode}\eta}/\sqrt{2k_{\rm mode}}$ in (119) set the zero of the state term. Theorem 5.2 uses **tuned** $\gamma=0$, the upper branch with $0<960\pi^2C_\omega<1$ and future conformal duration $L_+\le\chi_0$, the stellar angular radius. Its geodesic starts at the center on the initial slice: a negative half-average, not a two-sided full-sphere state theorem. Compare the [separate geometric continuation](closed-frw-rigidity.md#43-a-positive-radiation-comparison-on-a-different-domain). Neither supplies the negative transfer below.

**A reduced positive Casimir load is different again.** With one scalar [26, (4.1), (4.4)–(4.5)] uses energy $1/(240a)$ on volume $2\pi^2a^3$, not an extra oscillator quantum. Set $y_J=G_{\rm N}/(180\pi a^4)$, $h=1/L_{\rm dS}$, $\lambda_J=G_{\rm N}h^2/(360\pi)\in(0,1/8)$. The nonstatic outer branch has
$$
a^2=\frac{1+\sqrt{1-8\lambda_J}\cosh(2ht)}{2h^2},\qquad
X=h^2+y_J,\quad Y=-2y_J,\quad U=2h^2 .
$$
It is complete, Cauchy sliced and smoothly inextendible by §4.2, but its scale is strictly smaller than $\cosh(ht)/h$; thus $L>\pi$ and **no null line** survives on the full sphere. The reduced sources are positive radiation (1111) and positive cosmological density (1110), with $G$ itself 1110. Inserting this *fixed orbit* into the distinct unreduced prescription gives $T^Q_{tt}=3\beta h^4+6(\beta+2\alpha)h^2 y_J+3\beta y_J^2$. For $\beta\ne0$ no constant plus radiation can remove the $a^{-8}$ term; compare [26, (4.13)–(4.15)].

For the unshifted scalar coefficients $\alpha=\beta=G_{\rm N}/(360\pi)$ let $w_J=y_J/h^2$, whose central maximum is $(1-\sqrt{1-8\lambda_J})/(1+\sqrt{1-8\lambda_J})<1$. The model null sum is $8\beta y_J(3h^2+y_J)$, leaving $N=4y_J[1-2\lambda_J(3+w_J)]>0$. Twice density minus null sum in $h^2$ units is respectively $6+2w_J$, $\lambda_J(6+12w_J-2w_J^2)$ and $6(1-\lambda_J)+2(1-6\lambda_J)w_J+2\lambda_J w_J^2$ for total, model and residual. All are positive; positive limiting densities exclude SEC. Here $A=12\lambda_J$, $\inf F=1-2\lambda_J(3+\max w_J)$ and $D_1\le4\sqrt{\lambda_J}$, $D_2\le20\lambda_J$ by $\dot y_J=-4Hy_J$, $|H|\le h$, $|\dot H|\le h^2$ (differentiate the scale above). Thus at $\lambda_J=10^{-8}$ the joint cut passes with $A=1.2\cdot10^{-7}$, $D_1\le.0004$, $D_2\le2\cdot10^{-7}$, but $G_{ll}>0$. This comparison is not an unreduced state construction.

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
For both modifications and III the integrand extends analytically. To bound it set $Q_b=(P_{b,0}-2)/(1-y_b)$, a polynomial, so $(\log J_r)'=-Q_b/P_{b,0}$. Where $Q_b>0$ the denominator exceeds two. For each of the 64 equal cells take the positive part of the largest Bernstein coefficient of $Q_b$, sum and divide by $128$. This bounds $-\log J_r$ above by $.157,.102,.398$ respectively for A08a.12, A08a.15 and III. Hence $J_r>4/5,4/5,3/5$ respectively. The following are **sufficient** nonnegative allowances, not estimates obtained by scaling an allowance. Use §5.1 for the third column at the specified actual pair; $C_*/h^2=\frac34\min(2P_{b,0}w_bJ_r)$ including both endpoints. The common factor $.999$ in A08a.12 is already in its reference pair.

| Speed | $\lambda_b$ or III pair | Strict lower test on $2P_{b,0}w_b$ | Cells | Sufficient $10^6c_b$, $c_b=C_r/h^2$ |
|---|---:|---:|---:|---:|
| A08a.12 | 1 | .000256 | 256 | 150 |
| A08a.15 | 1 | .000146 | 256 | 80 |
| A08a.15 | $40000/40001$ | .00005094 | 256 | 30 |
| A08a.15 | $80000/80003$ | .000003378 | 256 | 2 |
| A08a.15 | $10^7/10000383$ | .00000033406 | 256 | .2 |
| III | first | .00001461 | 64 | 6 |
| III | second | .000000176 | 1024 | .075 |

These strengthen the v5 reference allowances $3/400000,3/640000$ and include the [independent scaled test](frw-classification.review9.md#3-transfer-and-the-improved-flat-witness) $9/1600000$ at $40000/40001$; compare the [stronger sufficient bounds](frw-classification.review8.md#3-strengthened-flat-bound-and-radiation) and [subsequent scalings](../../logs/20261229T040002Z.md#stronger-sufficient-allowances). The distinction matters: for A08a.15 the same 64-cell sum for $-Q_b$, divided by $64(1.745)$ instead, bounds $\log J_r<.121$, hence $J_r<1.14$. At $y_b=662583/2^{20}$ direct evaluation of $3P_{b,0}w_b/2$ gives upper bounds $39,2.61,.322$ millionths for the three reduced scales respectively. Thus **each preceding A08a.15 allowance fails at the next scale**. The [separate contact calculations](../../logs/20261229T080002Z.md#sharp-radiation-allowances) concern optimization at fixed pair, not the infimum over profiles.

For the **tabulated transfers on A08a.12, A08a.15 and III only**, $w_r^{\rm fl}=w_b-2c_b/(3P_{b,0}J_r)$ is positive up to $y_b=1$ although $N_r\to0$. The normalized density becomes $r_b-c_b/a^4$; its derivative is $-3w_r^{\rm fl}$ and the potential loses only $h^2c_b/(3a^4)$ against a margin $>h^2$. Thus the changed residual is 1110, total and changed model 0000. The angular derivative of the field and the potential values in §5.2 extend analytically and periodically with the new reduced quantities. At an endpoint $(V/h^2)'=(P_{b,0}(1)-3)w_r^{\rm fl}(1)$ in $y_b$, $d^2 y_b/dz_b^2=-2$ and $(d\phi/dz_b)^2=2w_r^{\rm fl}/P_{b,0}$. Consequently
$$
 V_{\phi\phi}/h^2=P_{b,0}(1)[3-P_{b,0}(1)]
$$
is $1.697951$ on the original flow (zero transfer), $2$ on both modifications and III, and $2.09$ on A08a.30 at zero transfer. This is **not** a spectrum or even a lower bound in the interior. With $V_b=r_b-g_bw_b$ and zero transfer the interior expression is $(2y_b g_b/w_b)[V_b''+V_b'(1/y_b+g_b'/g_b-w_b'/w_b)/2]$. For A08a.15 at $\lambda_b=10^7/10000383$ and $y_b=678486463/2^{30}$ this gives $V_{\phi\phi}/h^2\simeq-5987301.888464$, a single [sample](../../logs/20261229T080002Z.md#L177-L181). Multiplying by $(.000144,.00009)\pi\lambda_b$ gives $m_c\ell_P^2 V_{\phi\phi}\simeq-2708.488,-1692.805$ in the $+12,-18$ list order above; $m_c$ counts **copies of a list**, not individual scalars. At III's second pair and $y_b=877907208/2^{30}$ the same substitution gives $-22840383<V_{\phi\phi}/h^2<-22840382$ with $w_b\simeq4.876\cdot10^{-8}$. The shifted scalar list above gives $n_s\ell_P^2V_{\phi\phi}\simeq-1.221\cdot10^{10}$. Neither sample is an extremum claim, a cutoff, or a coupled stability test.

**At saturation on III.** The following [fixed-pair contact tests](../../logs/20261230T000002Z.md#positive-slack-for-speed-iii) are distinct from coefficient minimization. Write
$$
T_b^{\rm rad}=\tfrac32 J_rP_{b,0}w_b,\quad
D_b^{\rm rad}=(P_{b,0}w_b)'-Q_b w_b,\quad
(T_b^{\rm rad})'=\tfrac32 J_r D_b^{\rm rad},\quad
n_b=N_r/h^2=\frac{4(1-y_b)}{3J_r}(T_b^{\rm rad}-c_b).
$$
For the two III pairs in order,
$$
10^6 C_*/h^2\in(19.01275,19.01280),\qquad
10^6 C_*/h^2\in(.1672234,.1672242).
$$
Through equality the signs remain 1110 for the changed residual (the potential still loses at most $h^2 c_b/3$), 0000 for total and changed model. Above the ceiling the changed residual fails NEC at finite time.

Here are reproducible bounds. Bisect the Bernstein controls of $D_b^{\rm rad}$, dropping single-sign cells. No bisection boundary is a root; at depth 22 there are 14 surviving cells per pair, each with one sign variation and opposite endpoint signs, hence a unique simple zero by Descartes after the interval-to-half-line substitution. In zero-based cells $3429329,3429325$ respectively the controls of $10^6(3P_{b,0}w_b/2)$ lie in $(17.46866340,17.4686648)$ and $(.15364256,.15364294)$; on every other retained cell and at the two endpoints they exceed $51,22$ respectively. Use $J_r>3/5$ there. On 64 cells $|1-P_{b,0}/2|<.129$, $|Q_b|<12.14$. Integrating $-(Q_b/2)\sum_{i=0}^{12}(1-P_{b,0}/2)^i$ from zero to the two winning midpoints gives $.084702612309,.084702863043$ rounded. The geometric-series error is below $2\cdot10^{-11}$ and moving within the cell costs at most $7/2^{23}$. Thus allow $10^{-6}$ on each logarithm and exponentiate through degree 17 with error $3/18!$ to obtain the enclosures.

At either ceiling the positive-time contact is a double zero of $n_b$. For a finite collection of homogeneous canonical scalars with smooth potential all velocities there would vanish. Differentiating the field equation once gives jerk equal to $-3H$ times acceleration there. Thus $d^3n_b/d(ht)^3=-9\sqrt{y_b}\,d^2n_b/d(ht)^2$ at the contact. Using $dy_b/d(ht)=2\sqrt{y_b}g_b$ requires
$$
2y_bg_b(D_b^{\rm rad})''+(5y_b-4y_bP_{b,0}+3g_b+6y_bg_b')(D_b^{\rm rad})'=0.
$$
On the two winning cells Bernstein controls give $(D_b^{\rm rad})'>9.74$ and the left side inside $(575.002,575.010)$ and $(574.969,574.977)$ respectively. Thus saturation does **not** give such a smooth turn. This test does not exclude general matter systems.

**Positive transfer and field endpoints.** A different obstruction holds even below saturation. Suppose $P_{b,0},w_b$ are real analytic near one, $0<p_e=P_{b,0}(1)<2$, $w_e=w_b(1)>0$, and $c_b>0$. Put $q_e=\sqrt{1-y_b}$, $\gamma_e=4/p_e-2$ and $u_e=|\phi-\phi_{\rm end}|/\sqrt{2w_e/p_e}$. As $d\log a/dq_e=-1/(q_eP_{b,0})$, we have $c_b/a^4=k_e q_e^{2+\gamma_e}A_e(q_e^2)$ with $k_e>0$, $A_e$ analytic and $A_e(0)=1$. Locally on either arm
$$
(du_e/dq_e)^2=\frac{p_e}{w_e P_{b,0} y_b}
\left(w_b-\frac{2k_e q_e^{\gamma_e}A_e(q_e^2)}{3P_{b,0}}\right).
$$
Taking the positive square root and integrating gives $u_e=q_e B_e(q_e^2,q_e^{\gamma_e})$ with analytic $B_e$, constant term one and coefficient of its second argument $-k_e/[3p_e w_e(1+\gamma_e)]$. The inverse is $q_e=u_e b_e(u_e^2,u_e^{\gamma_e})$: solve $1=b_e B_e(u_e^2 b_e^2,u_e^{\gamma_e}b_e^{\gamma_e})$ near $b_e=1$ by the analytic implicit function theorem with independent arguments. Before inversion the increment of $V/h^2$ is an analytic function of $q_e^2$ starting with $(3-p_e)w_eq_e^2$, minus $c_b/(3a^4)$. Hence after inversion it is analytic in $u_e^2$ plus $u_e^{4/p_e}$ times an analytic function of $u_e^2,u_e^{\gamma_e}$ with constant term
$$
\frac{k_e}{3}\left[\frac{2(3-p_e)}{p_e(1+\gamma_e)}-1\right]=\frac{k_e(2-p_e)}{3(4-p_e)}>0 .
$$
Thus the single-field potential extends analytically across that endpoint for integral $4/p_e$; otherwise precisely $\lfloor4/p_e\rfloor$ continuous derivatives extend. Indeed differentiating the second term $j$ times costs at most $O(u_e^{-j})$ relative to the leading power, and the nonzero fractional coefficient forbids the next Taylor order. This [local criterion](../../logs/20261230T000002Z.md#a-general-endpoint-test) makes no assertion about interior turns or multifield completions.

For A08a.30, $p_e=19/10$. On 64 cells the positive-part sum of upper controls for $(P_{b,0}-p_e)/(1-y_b)$ divided by 128 is below $.434$. It bounds the loss of $\log J_r$ since loss occurs only at $P_{b,0}>2$. Thus $J_r>1/2$, $T_b^{\rm rad}>.00174$ by §3.2. For $0<c_b\le.001$ the gap $.003$ loses at most $.001/3$, so the changed residual remains 1110, total and changed model 0000. But $V/h^2$ has the fractional term $k_e u_e^{40/19}/63$: the endpoint curvature remains $2.09h^2$ while a $C^3$ single-field extension is impossible.

**Flat signed control (distinct from the tuned zero-floor power).** On the Euclidean cover set $a=\sqrt{\cosh(\omega_f t)}$ with frequency $\omega_f>0$ and limiting rate $\omega_f/2$, $x_f=\tanh^2(\omega_f t)$, $A_f=\alpha\omega_f^2$, $B_\omega=\beta\omega_f^2$, $d_t=-4C_r/(3\omega_f^2)-1+A_f$. Then $R=3\omega_f^2$, $N_r/\omega_f^2=(1-x_f)(d_t+B_\omega x_f/2)$ and $\rho_r/\omega_f^2=3[1+d_t(1-x_f)-B_\omega x_f^2/4]/4$. Thus changed NEC iff $d_t\ge\max(0,-B_\omega/2)$. At $-C_r\ge\omega_f^2$ and $m_f=\max(|A_f|,|B_\omega|)\le.001$, $G,D$ and changed model are 0000, changed residual 1110. Indeed $d_t>.33$, $\rho_r-N_r/2>0$ by substitution and the tail excludes SEC. The §4.2 complete-line argument applies, $A=\max(3|A_f|,3|B_\omega|/2)$, $\inf F=1-A_f-\max(0,B_\omega)/2$ and the larger active length (when present) gives ratios $4\sqrt{m_f}/(3\sqrt3),2m_f$, passing the joint cut **only with changed NEC**.

The original model in $\omega_f^2$ units has sum $-(1-x_f)(A_f+B_\omega x_f/2)$ and density $-3A_f(1-x_f)/4+3B_\omega x_f^2/16$. Hence NEC iff $A_f\le0,2A_f+B_\omega\le0$; WEC and DEC each iff NEC and $B_\omega\ge0$ (tail density and twice density minus sum); SEC iff $A_f,B_\omega\le0$ by the SEC sum $-3A_f(1-x_f)/2-3B_\omega x_f(4-3x_f)/8$ and NEC. This [signed control](../../logs/20261229T040002Z.md#further-transfer-checks) does not transport achronality to compact quotients or produce a negative-energy state.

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

Thus $G,D$ and the **changed model** are each 0000 at the level of global tests, the changed residual 1110. The **original model** is 1111 at the zero pair and **0000 for every nonzero pair**. In fact without any small-product restriction its sum is $-2Y-N=8\delta_c h^4x_c^2(\alpha T_a+\beta T_b)$. After division, the limit at zero requires $20\alpha+10\beta\ge0$, while $x_c=1$ requires $\beta\le(4-6\delta_c)\alpha/(1+\delta_c)$. These force $\alpha\ge0$. At $5/6$, $T_c=T_b=0$ and $Z_c=(40/3)(1+25\delta_c/36)^3>0$, forcing $\alpha\le0$, hence also $\beta=0$. A strictly negative limiting quotient entails a finite-time violation. At the zero pair the model vanishes identically. This [three-point test](../../logs/20261229T040002Z.md#what-the-signed-test-does-not-leave-free) classifies a prescribed tensor, not an unspecified state.

In the zero-coefficient average-only control, $G=D$, changed residual and changed model each fail NEC somewhere, hence are 0000; $A=0$, $F=1$ and both derivative scales are inactive. The original global residual premise fails even when the half-floor and smallness tests hold. This is not an available state by trace matching: **if** the reference on the static cylinder is a ground state and the integrated difference equals the Hamiltonian expectation above its ground energy in that same prescription, a homogeneous negative difference contradicts the lower bound. Neither identification follows from conservation. No negative-radiation state or fixed-law exception is claimed.

#### At the signed closed threshold

We separate the [turn and strict-slack limit](../../logs/20261229T070002Z.md#a-scalar-that-turns-rather-than-crossing) from the flat transfers. Keep $0<\delta_c\le10^{-3}$ and $h^2\max(|\alpha|,|\beta|,\ell_P^2)\le10^{-6}$; here $|C_r|h^2$ can vary independently. With $z_c=\sin\eta$, $x_c=1-z_c^2$ let
$$
\Pi_c=(T_c+\alpha h^2T_a+\beta h^2T_b)/l_c^4,\quad
L_d=\frac{\Pi_c(1)-\Pi_c(x_c)}{1-x_c},\quad d_{\rm sl}=|C_r|h^2/(6\delta_c)-\Pi_c(1).
$$
The removable value is $L_d(1)=\partial_c\Pi_c(1)>0$. Then
$$
N_r=8\delta_c h^2 x_c^2 l_c^4(d_{\rm sl}+z_c^2 L_d),\qquad \dot z_c=h x_c l_c.
$$
For $d_{\rm sl}>0$ choose $d\phi/dz_c=l_c\sqrt{8\delta_c(d_{\rm sl}+z_c^2 L_d)}$, positive analytic through both ends. This includes the strict small example above. At equality use instead the **signed** velocity $\dot\phi=h\sqrt{8\delta_c}\,z_c x_c l_c^2\sqrt{L_d}$, i.e. $\partial_c\phi=-l_c\sqrt{2\delta_c L_d}$. It is $\partial_c\phi$, not the velocity, that never vanishes. Both ends approach the same field value. In either case $V=\rho_r-N_r/2$ is single-valued analytic on the attained interval and through its endpoints by inversion, with smooth extension possible. The scalar equation holds through the turn by continuity. For $d_{\rm sl}\ge0$ the changed residual has NEC. In this small-coefficient regime the same polynomial bounds in (2) give $\rho>2.99h^2$ and $|N|<.1h^2$, and (13) increases both density and $\rho-N/2$ for negative transfer, so DEC holds as well; the positive limiting density excludes SEC. The total and changed model fail NEC at the center. The small upper bound on $N_r$ above was for the specified small example, not arbitrary excess radiation.

At equality the potential is strictly convex **on this field interval**. To see the margins, use the submultiplicative norm $\|Q_c\|_2=\sum_j|[x_c^j]Q_c|2^j$. Write $d_Z=l_c^2[1+5\delta_c x_c(1-x_c)]$; direct expansion gives $Z_c=24x_c[(14-16x_c)d_Z+4x_c(1-x_c)\partial_c d_Z]$. Then $\|l_c-1\|_2\le.004$, $\|d_Z\|_2\le1.004^2(1.03)$, $\|\partial_c d_Z\|_2\le3\|d_Z\|_2$ by degree, giving $\|Z_c\|_2\le48(46+120)1.004^2(1.03)<8273$. Also $\|\bar X\|_2<1.106$, $\|\bar U\|_2<2.484$ by the polynomials above. Hence
$$
\|\Pi_c-(6x_c-5)\|_2\le17[(1+2\cdot10^{-6}(1.106+2.484))/.996^3-1]+10^{-6}(8273)/(4\cdot.996^4)<.22.
$$
The divided difference sends $x_c^j$ to $1+\cdots+x_c^{j-1}$ for $j>0$. Its value and first two derivatives on $[0,1]$ are bounded by $j,j(j-1)/2,j(j-1)(j-2)/3$, respectively, each at most $2^j$. Thus $|L_d-6|,|L_d'|,|L_d''|<.22$, primes now in $x_c$. Put
$$
B_d=1+4\delta_c(1-x_c)x_c^2/l_c-(1-x_c)x_cL_d'/L_d.
$$
Substitution of the signed velocity into the scalar equation gives $V_\phi=-h^2\sqrt{8\delta_c}\,x_c l_c^3\sqrt{L_d} B_d$, so
$$
\frac{V_{\phi\phi}}{2h^2}=l_c^2[(1+3x_c l_c'/l_c+x_c L_d'/(2L_d))B_d+x_cB_d'].
$$
The logarithmic derivative of $L_d$ and its derivative have magnitudes below $.039,.041$ respectively. Hence $|B_d-1|<.014$, $|B_d'|<.054$, $|3x_c l_c'/l_c+x_cL_d'/(2L_d)|<.026$. These imply $1.8<V_{\phi\phi}/h^2<2.2$, with value two at $x_c=0$.

By contrast for $d_{\rm sl}>0$ let $l_1=1+\delta_c$. The $z_c^2$ coefficient of the velocity divided by its central value is $-1-4\delta_c/l_1+L_d(1)/(2d_{\rm sl})$. Differentiating the scalar equation at the center where $\ddot\phi=H=0$ yields
$$
 V_{\phi\phi}(\phi(0))=-h^2 l_1^2[1+4\delta_c/l_1+L_d(1)/d_{\rm sl}]\longrightarrow-\infty\quad(d_{\rm sl}\downarrow0).
$$
The monotone limit has $|z_c|$ instead of $z_c$ in the velocity. The two half-potentials meet with opposite nonzero slopes since $B_d(1)=1$. This singular limit is not an obstruction to the **reversing** reconstruction, nor a statement about coupled stability or a source for the transferred radiation.

A signed square root through a closed bounce is not new. Easson [22, (B23)–(B31)] uses $\dot\phi=H$ for a quadratic Einstein–scalar toy profile and finds $a_{\rm bounce}^2 V_{\phi\phi}=-3$ at the turn. Here the scalar realizes the **reassigned residual**, the reversing potential is convex throughout its field interval and the strict-slack limit is singular.

**Where convexity changes.** Fix the geometry and coefficients as above. For sufficiently small $d_{\rm sl}>0$ the monotone potential has exactly two inflections on the traversed field interval. To see the [width law](../../logs/20261230T000002Z.md#where-the-curvature-changes-sign), put $t_d=z_c^2$, $W_d=d_{\rm sl}+t_d L_d$, now evaluating $x_c=1-t_d$ and using subscripts $t_d$ for total differentiation. Define
$$
A_d=x_c^2l_c^3(W_d)_{t_d}+x_c l_c^2(1+5\delta_c x_c^2)W_d .
$$
The scalar equation gives $V_\phi=-h^2\sqrt{8\delta_c}\,z_c A_d/\sqrt{W_d}$ on both arms. Differentiating with the positive field derivative gives
$$
D_d=-l_c W_d^2V_{\phi\phi}/h^2
=d_{\rm sl}A_d+t_d[2(A_d)_{t_d}W_d-t_d A_d(L_d)_{t_d}].
$$
The right side is analytic through $(t_d,d_{\rm sl})=(0,0)$. At zero slack and $t_d>0$ it equals $-t_d^2 l_c L_d^2 V_{\phi\phi}^{\rm rev}/h^2$; the negative arm differs by field reflection, which preserves the second derivative. Put $k_d=V_{\phi\phi}^{\rm rev}(\phi(0))/h^2>0$. At the origin the slack derivative of $D_d$ is $l_1^3 L_d(1)$ and its second $t_d$ derivative is $-2l_1 L_d(1)^2 k_d$. Hence strict concavity persists near zero, with positive central value at positive slack; on the remaining compact interval $D_d$ stays negative. There is exactly one simple positive root in $t_d$. Balancing the two leading terms gives
$$
|z_c|_{\rm inflection}\sim\sqrt{l_1}\,[k_dL_d(1)]^{-1/4}d_{\rm sl}^{1/4}.
$$
This is a width in $z_c$, not proper time or field distance. It controls neither perturbations nor potentials off the traversed interval.

#### Family A: variation and affine moments

Return to the expanding arm of §3.1 alone: full Euclidean slices, $\alpha,\beta>0$, $D=0$, no extra load and $a(-\infty)=1$. Thus the chart tangent has unit comoving energy **in the past limit**, not at a finite observation time. The following estimates are analytical. Compare the [two-length argument](../../logs/20261231T060002Z.md#a-derivative-obstruction-at-every-positive-ratio), [flat companion §5.3](flat-frw-rigidity.md#53-joint-diagnostic-and-energy-conditions) and [synthesis §4.1](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L598-L621). Here $D_j$ always uses $\sqrt\alpha$, not the larger of the two lengths.

**First visits.** Set $\partial_\circ=\sqrt\alpha\,\partial_t$, $h_\circ=\sqrt\alpha H=y_A/K_A$ (not the oscillator coordinate $u_A$), $g_\circ=\partial_\circ h_\circ=p_A/K_A^2$, $v_\circ=g_\circ/h_\circ$, $m_\circ=\|g_\circ\|_\infty$. The density and null equations (2) give
$$
 2\partial_\circ g_\circ=h_\circ(v_\circ^2+1-K_A^2h_\circ^2-6g_\circ),\qquad
 \partial_\circ^2g_\circ+3h_\circ\partial_\circ g_\circ
 =(1-2K_A^2h_\circ^2-6g_\circ)g_\circ .
$$
At the past saddle $v_\circ\to1$. Energy gives $v_\circ^2\le1-K_A^2h_\circ^2/3$, $K_A m_\circ\le\sqrt3/2$. At fixed positive height the kinetic energy is proportional to $g_\circ^2/h_\circ$. Later visits are strictly slower in absolute value; a first turning height, if any, cannot be revisited or exceeded. Indeed a first zero below $1/K_A$ would have positive acceleration, and at $1/K_A$ would be the equilibrium by uniqueness. As both limiting speeds vanish, the absolute maximum occurs at a positive speed on the first rise, where $6m_\circ=v_\circ^2+1-K_A^2h_\circ^2\le2$.

For a trial slope $d_\circ$ put $b_\circ=1-d_\circ h_\circ$, $w_\circ=v_\circ^2-b_\circ^2$. On the rise, while $b_\circ>0$,
$$
 h_\circ\frac{dw_\circ}{dh_\circ}
 +\left(1+\frac{6h_\circ}{v_\circ+b_\circ}\right)w_\circ
 =(d_\circ^2-K_A^2)h_\circ^2+(4d_\circ-6)h_\circ b_\circ .
$$
After division by $h_\circ$ the integrating factor is asymptotic to a positive multiple of $h_\circ$ at zero, so the initial product vanishes. For $d_\circ=\max(3/2,K_A)$ this gives $v_\circ\ge b_\circ$, excluding even an asymptotic stall below $1/d_\circ$. When $K_A\le3/2$ the trial slope $K_A$ instead gives $v_\circ\le1-K_Ah_\circ$. This excludes finite arrival at equilibrium; the entire history then rises. Both comparisons are strict inside their positive ranges for $K_A<3/2$.

**Which derivative test fails?** At $h_\circ=1/(4d_\circ)$ with the maximum choice of slope, $v_\circ\ge3/4$ and $K_Ah_\circ\le1/4$. The quadratic for $\partial_\circ g_\circ/h_\circ$ increases in $v_\circ$ there. Thus
$$
 D_1=\frac{\|\partial_\circ g_\circ\|_\infty}{m_\circ}
 \ge\frac{3/4-9/(16d_\circ)}{4d_\circ m_\circ}
 \ge\frac{\sqrt3}{8}-\frac1{16}>.154 .
$$
Use $m_\circ\le1/3$ through $d_\circ=3\sqrt3/2$, then $d_\circ m_\circ\le\sqrt3/2$; the resulting bounds decrease and increase respectively to either side of the join. For $K_A\ge3/2$, probing $h_\circ=1/(2K_A)$ gives $K_A m_\circ\ge1/4$. At the speed maximum,
$$
 D_2\ge-\partial_\circ^2g_\circ/m_\circ
 =v_\circ^2+K_A^2h_\circ^2\ge2K_A m_\circ\ge1/2 .
$$
For $K_A\le3/2$, at $h_\circ=1/3$ one has $v_\circ\ge1/2$, $m_\circ\ge1/6$ and
$$
 -3\partial_\circ^2g_\circ
 =5v_\circ^2/2-2v_\circ+1/2+(2v_\circ-1/2)K_A^2/9\ge1/8 .
$$
Since $3m_\circ\le1$, $D_2\ge1/8$. Thus both caps fail separately at every positive ratio on $\sqrt\alpha$.

In this last range $0<K_Ah_\circ<1$. For $h_\circ\le1$ both terms in the difference defining $\partial_\circ g_\circ$ are between zero and one. The forcing in the second equation has magnitude at most one since $0\le g_\circ\le1/3$. Above one, if reached, $(\partial_\circ+3h_\circ)(1/h_\circ)=3-g_\circ/h_\circ^2>1$ bounds $|\partial_\circ g_\circ|$ by $1/h_\circ$ by comparison from one. Thus globally $|\partial_\circ g_\circ|\le1$ and $|\partial_\circ^2g_\circ|\le4$. On $\sqrt\beta$ the ratios $K_A^jD_j$ are at most $6K_A,24K_A^2$, both $\le.1$ for $K_A\le1/60$. But $A\ge12/K_A^2\ge43200$ there. Changing the length alone does not give simultaneous control.

**Exact small-ratio cost.** For $K_A\le3/2$, $g_\circ\le h_\circ(1-K_A h_\circ)$ bounds $g_\circ+jh_\circ^2$ by $h_\circ+(j-K_A)h_\circ^2$, increasing up to $1/K_A$ for $j=1,2,3$. The scalar and both Ricci products therefore have suprema $12/K_A^2,3,3$ respectively. Also $1-F=2(g_\circ+2h_\circ^2)+2K_A^2 h_\circ^2$. The future limits give $A=12/K_A^2$, $\inf F=-1-4/K_A^2$. Here the sign changes from $F\to1$ in the past; a limiting infimum need not be attained.

Write $J_\circ=-\sqrt\alpha\,\mathcal I$. In this monotone range $d\log a/dh_\circ=1/v_\circ$, so $1/a\ge(1-3h_\circ/2)^{2/3}$ up to $2/3$ and $1/a\le(1-K_A h_\circ)^{1/K_A}$ up to $1/K_A$. Integrating gives
$$
 \frac45\le J_\circ=2\int_0^{1/K_A}\frac{dh_\circ}{a(h_\circ)}
 \le\frac{2}{1+K_A}.
$$
Both bounds are strict below $3/2$; at equality [25]'s normalized orbit gives $\mathcal I=-6/(5\sqrt\beta)$. The integral over the rising graph is not the full answer after a turn.

**A clock that survives turns.** At *every* positive ratio set $Z_\circ=\log a\in(0,\infty)$, so $dh_\circ/dZ_\circ=v_\circ$ even when $g_\circ$ changes sign. Use $\langle\cdot\rangle=\int_0^\infty(\cdot)e^{-Z_\circ}dZ_\circ$, $M_{\circ,j}=\langle h_\circ^j\rangle$, $B_\circ=\langle h_\circ v_\circ^2\rangle$. These are rate moments, unrelated to the quantum tower in [27]. By §3.1, with both $H/a$ terms zero as in [3, (2.6)], $J_\circ=2M_{\circ,1}$. The density equation reads $2h_\circ\,dv_\circ/dZ_\circ=1-v_\circ^2-6h_\circ v_\circ-K_A^2h_\circ^2$. Integrate the derivatives of $2h_\circ v_\circ$, $2h_\circ^2v_\circ$ and $h_\circ v_\circ^2$ against this weight. Each weighted primitive vanishes at both ends by boundedness and $h_\circ(0+)=0$; $h_\circ\,dv_\circ/dZ_\circ$ is bounded. Using $\langle h_\circ^jv_\circ\rangle=M_{\circ,j+1}/(j+1)$ for $j\ge0$ gives
$$
\begin{aligned}
 (K_A^2+4)M_{\circ,2}&=1+\langle v_\circ^2\rangle,\\
 (K_A^2+8/3)M_{\circ,3}&=M_{\circ,1}+3B_\circ,\\
 7B_\circ&=M_{\circ,1}-K_A^2 M_{\circ,3}/3.
\end{aligned}
$$
Thus [the cubic ratio](../../logs/20261231T070003Z.md#the-expanding-flat-orbit) is $R_\circ:=M_{\circ,3}/M_{\circ,1}=15/(12K_A^2+28)$. Strict Jensen and Cauchy–Schwarz for the nonconstant positive rate give $M_{\circ,1}^2<R_\circ$ and $M_{\circ,2}<M_{\circ,1}\sqrt{R_\circ}$. The nonnegative variance of $v_\circ-h_\circ/2$ gives $(K_A^2+15/4)M_{\circ,2}\ge1+M_{\circ,1}^2/4$. Solving the quadratic inequality with $C_\circ=(K_A^2+15/4)\sqrt{R_\circ}$ yields
$$
 \frac4{C_\circ+\sqrt{C_\circ^2-1}}<J_\circ<2\sqrt{R_\circ}.
$$
In particular the bounding functions for $-\sqrt\beta\,\mathcal I=K_AJ_\circ$ tend to $4/\sqrt5$ and $\sqrt5$, respectively. These inequalities alone do not determine a limit; the [separate averaging argument](../../logs/20261231T100002Z.md#averaging-at-the-singular-end) is not needed here.

**Signed contributions, not a state assignment.** On this orbit write $Q_1=-\alpha H^{(1)}/6$, $Q_3=-\beta H^{(3)}$ and $\mathcal I(Q_i)=\int (Q_i)_{ll}\,d\ell$. Then $G=Q_1+Q_3$. The Euler null sum is $-4\beta H^2\dot H$, so $\mathcal I(Q_3)=-(4\beta/3)\int H^4\,dt/a$ since $H^3/a$ vanishes at both ends. Absolute convergence follows from bounded $H$ and §3.1. Changing to $Z_\circ$ gives the [fractions](../../logs/20261231T070003Z.md#a-sign-change-at-a-fixed-field-list)
$$
 \frac{\mathcal I(Q_3)}{\mathcal I}
 =\frac{2K_A^2R_\circ}{3}=\frac{5\chi_b}{6\chi_b+14},\qquad
 \frac{\mathcal I(Q_1)}{\mathcal I}=\frac{\chi_b+14}{6\chi_b+14}.
$$
Both integrals are negative. Assigning the Euler term and a box coefficient $\omega_\circ\beta$ to one side, compensating on the other to keep (1) fixed, gives $Q_3+\omega_\circ\chi_b Q_1$. Its integral is positive exactly when $\omega_\circ<-5/(\chi_b+14)$. For the vector ratios $-18/62$ and $12/62$ in (11) this means $\chi_b>29/9$ and never, respectively, not two different net equations. Constant affine rescaling leaves the fractions unchanged.

No such allocation restores pointwise NEC. The rise passes $\beta H^2=1/2$ with $\dot H>0$ before any possible turn. There $Q_3$ alone has the negative total null sum and $Q_1$ has zero null sum. On either side of that level the latter changes sign, so every nonzero multiple fails NEC somewhere. In §5.2 order the assigned tensor, $Q_3$ and any nonzero multiple of $Q_1$ each give 0000; a zero multiple gives 1111. These are local curvature tensors, not identified Maxwell stresses. The argument requires strict expansion at every finite time: at a flat zero of $H$ with $D=0$, (2) forces $\dot H=0$ for $\alpha\ne0$, not a regular log-scale clock. No transfer to a stopped, loaded or thermal solution is implied.

#### First peak versus whole line

Keep **only** family A with the normalization above. For the portion from the infinite past to a finite observation time $t_o$, put $W_\circ=1/a$ and
$$
 L_\circ=\int_{-\infty}^{t_o} W_\circ\,dy_A,\qquad
 B_{\rm past}=\int_{-\infty}^{t_o}2y_A^2 W_\circ\,dy_A .
$$
These oriented integrals times $-2/\sqrt\beta$ give the total and Euler integrals. Each is strictly positive **before** multiplication, by parts with primitives $y_A,2y_A^3/3$ and $-\dot W_\circ>0$. In particular retain the finite boundary term as in [3, (2.6)]. Comoving unit energy multiplies both physical integrals by the same positive conversion factor $a_o/(8\pi G_{\rm N})$ relative to geometric units.

**Maximum past Euler share.** Let $Y_\circ$ be the terminal height of the first rise of $y_A$, and $R_*$ the terminal ratio $B_{\rm past}/L_\circ$. For $K_A\le3/2$ take future limits: the rise is monotone, $Y_\circ=1$. Above $3/2$ there is a finite peak above one. Indeed in the $\partial_\circ$ clock the linearization of the $u_A$ equation at one has trace $-3/K_A$, determinant one. In real rotation and dilation coordinates the angular speed tends in magnitude to $\sqrt{1-9/(4K_A^2)}>0$, so the orbit crosses equilibrium height repeatedly. Energy loss excludes a return to the first peak.

On the rise the share increases strictly from zero, being the running mean of $2y_A^2$ against $W_\circ\,dy_A$. Since the weight decreases strictly, its terminal mean is less than the unweighted $2Y_\circ^2/3$. Thus the convex cubic $P_\circ(y)=2y^3/3-R_*y$ has its unique maximum on $[0,Y_\circ]$ at $Y_\circ$, with positive value. After a finite peak, integrate $W_\circ\,d[P_\circ(y_A)-P_\circ(Y_\circ)]$ from the peak to the observation time. The boundary term is nonpositive and the integral against $-\dot W_\circ$ strictly negative, also for the infinite endpoint. Hence **no later portion starting in the infinite past** attains $R_*$. In particular
$$
 R_{\rm line}=\frac{5\chi_b}{6\chi_b+14}
 \begin{cases}
 =R_* & (K_A\le3/2),\\
 <R_* & (K_A>3/2).
 \end{cases}
$$

Write $c_\circ=\omega_\circ\chi_b$. The assigned $Q_3+c_\circ Q_1$ divided by the negative total **in the integrated comparison** has ratio $c_\circ+(1-c_\circ)B_{\rm past}/L_\circ$. The far past forces $c_\circ\le0$ for nonnegativity of every past integral. The exact test is therefore
$$
 R_*<1\quad\text{and}\quad c_\circ\le-\frac{R_*}{1-R_*}.
$$
The whole line alone replaces $R_*$ by $R_{\rm line}$, requiring only $c_\circ\le-5\chi_b/(\chi_b+14)$. The past test is strictly stronger after overshoot. It is not the complete-line ANEC.

**Two vector comparisons.** With the lower vector weight of (11), $c_\circ=-9\chi_b/31$. At $K_A=2,3$ both whole-line assigned integrals are positive. The past test compares $R_*$ with $36/67,81/112$, respectively. The first passes every past portion; the second already fails at its first peak. The following rational bounds establish the distinction without fitting a transition or assuming a connected pass set.

On the rise set $s_\circ=\partial_\circ y_A=p_A/K_A$, $S_\circ=s_\circ^2/y_A$. Then
$$
 \frac{dS_\circ}{dy_A}=1-y_A^2-\frac6{K_A}\sqrt{y_A S_\circ},\qquad
 \frac{d\log W_\circ}{dy_A}=-\frac{y_A}{K_A s_\circ}.
$$
Here is a reproducible integer enclosure. Use $m=12000$ panels per unit height and represent $S_\circ,s_\circ,W_\circ$ in units $m^{-3},m^{-2},10^{-12}$ respectively, locally in this calculation. Start the intervals for $S_\circ,W_\circ$ at $[0,0],[10^{12},10^{12}]$. On panel $[i,i+1]/m$ let $[l_i,h_i]$ be the incoming scaled $S_\circ$ bounds. For either endpoint $z_i$ compute
$$
\begin{aligned}
 A_i&=m^2-i^2,\qquad b_i(z_i)=1+\left\lfloor\sqrt{(i+1)(z_i+\max(A_i,0))}\right\rfloor,\\
 d_i(z_i)&=A_i-2i-1-\left\lceil6b_i(z_i)/K_A\right\rceil,\qquad
 a_i(z_i)=\left\lfloor\sqrt{i\max(0,z_i+\min(d_i(z_i),0))}\right\rfloor .
\end{aligned}
$$
The undamped term bounds the partial rise by $\max(A_i,0)$, giving the upper speed $b_i$, hence lower full increment $d_i$ and partial drop at most $\max(-d_i,0)$. This gives the lower speed $a_i$. Apply these bounds to the two endpoint solutions **separately**: order is preserved since the right side for $S_\circ$ decreases in $S_\circ$ (continue the square root with its positive part). Update to
$$
 [l_i+d_i(l_i),\ h_i+A_i-\lfloor6a_i(h_i)/K_A\rfloor].
$$
Stop **before** a panel with $i>0$ and $l_i+\min(d_i(l_i),0)\le0$. On accepted panels multiply the lower and upper weight bounds respectively by
$$
 1-\frac{i+1}{K_A a_i(l_i)},\qquad
 \frac1{1+i/(K_A b_i(h_i))}
$$
and round out to integers. These follow from $1-x\le e^{-x}\le1/(1+x)$ for $x\ge0$. On panel zero replace the lower factor by $1-2/(K_A m)$: $s_\circ\le y_A$ gives $S_\circ\ge y_A-y_A^3/3-3y_A^2/K_A\ge y_A/4$ there.

Bound the weight throughout each accepted panel by its new lower and old upper bound. Multiply by the exact integrals of $1,2y_A^2$ on the panel and sum without rounding. At the stop $i>m$; since $dS_\circ/dy_A\le1-y_A^2$, the peak is at most $j/m$ for $j=i+\lceil h_i/(i^2-m^2)\rceil$. Include $[i,j]/m$ with weight between zero and the last upper bound. Outward division gives:

| $K_A$ | $i$ | $j$ | $R_*$ enclosure |
|---:|---:|---:|---|
| 2 | 12471 | 12476 | $[.53309,.53490]$ |
| 3 | 13880 | 13884 | $[.73988,.74161]$ |
| 4 | 14955 | 14959 | $[.90117,.90291]$ |
| 5 | 15754 | 15757 | $[1.02815,1.02968]$ |

This [first-peak comparison](../../logs/20261231T220003Z.md#past-rays-on-the-expanding-flat-solution) changes the endpoint, not the net equation, observer convention or pointwise NEC failure. The last two rows serve the following independent sign test.

**What remains on the gravitational side?** If $Q_3+c_\circ Q_1$ is assigned to the source, the left side is $G-(1-c_\circ)Q_1$. By (9) its metric action in Einstein normalization has function $R-(1-c_\circ)\alpha R^2/6$. On A the [action derivative](frw-classification.review20.md#3-assigned-fractions-and-the-remaining-action) obeys
$$
 f_g=1-(1-c_\circ)\alpha R/3,\qquad
 f_g(-\infty)=1,\qquad f_g(+\infty)=1-4(1-c_\circ)/\chi_b .
$$
This is neither the net $f$ nor the null coefficient $F$ in general. With the lower vector weight the late value is $-5/31-4/\chi_b$, namely **$-36/31$ at four and $-169/279$ at nine**. Thus even the vector comparison passing every past portion loses positivity.

In fact **every constant allocation on A passing all past portions** has a sign change of $f_g$. Whole-line nonnegativity alone gives $f_g(+\infty)\le(\chi_b-14)(\chi_b+4)/[\chi_b(\chi_b+14)]$, strictly negative below $\chi_b=14$. Above or at 14 there is a finite first peak, where $\dot H=0$ and the past test gives
$$
 f_g\le1-\frac{4Y_\circ^2}{K_A^2(1-R_*)}.
$$
To compare peaks take $K_2>K_1>3/2$ as two values of $K_A$, and index the rising $S_\circ,s_\circ,W_\circ$ accordingly. In the common height variable $y_A$, the difference $S_2-S_1$ satisfies a linear equation with left coefficient $6y_A/[K_2(s_1+s_2)]$ and positive right side $6s_1(1/K_1-1/K_2)$. The coefficient is bounded at zero since $s_i/y_A\to1$; at a finite peak above one the squared speed has a simple zero, so the coefficient is integrable even for coincident peaks. Hence the difference stays strictly positive up to the first endpoint, and the higher ratio reaches a higher peak. Also $W_2/W_1$ increases strictly by the logarithmic derivative. Its positive covariance with $2y_A^2$ under the first weight increases the terminal mean on the common rise, and the extra height increases it further. Thus $R_*$ increases with $K_A$ here.

For $\sqrt{14}\le K_A\le4$, the row at three gives $Y_\circ>1.15$ and $R_*>.739$, so $K_A^2(1-R_*)<16(.261)<4(1.15)^2$. From four to five use $25(.1)<4$ by the row at four; from five onwards $R_*>1$ precludes a pass. Continuity from the past proves the sign change in every passing case. This tests a specified action split, not stability, a connected vector window, or a realized Maxwell state.

#### Perturbative scope

**Order and source restrictions.** At $\beta=0$ the action function $\mathcal L(R)=R-\alpha R^2/6$ has derivative $f$ and $\operatorname{tr}D=-R-\alpha\Box R$. For $\alpha\ne0$ the operator has mass parameter squared $-1/\alpha$ **with trace source fixed**, not an independent spectrum for arbitrary residuals. [17] uses a Jordan-frame Hessian and separate inequalities, with opposite displayed flat scalar sign; I needs no separate Hessian sign. Positive $R$ does not imply $Y>0$. Deleting $\alpha$ on the unchanged closed profiles gives $F(0)=1-2b_*(1000/K)^2<0$ by the endpoint pairs. This is **not** order reduction: [14–15] substitute lower-order dynamics. In [15, after (3.5)] the closed radiation reference already absorbs a vacuum contribution of order $\hbar$; it cannot simply be identified with **additional** radiation in [14]. Moreover [15, (3.8)] divides by nonzero $\dot a$, not available at the turn. We use no numerical correction from the differing forcing signs in the preprint's (3.12) and (3.14); [journal equivalence](https://doi.org/10.1103/PhysRevD.47.1339) is unchecked.

Simon [18–20] distinguishes small corrections from solving a truncated equation without branch selection. At the level of [20, (9)] the derivative bracket equals $2H\dot U-YU$, the last square $X^2$, so dividing our density equation with $D=-\Lambda g$ by three gives $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ in his coefficient notation. His unreduced closed branch (10) at $\Lambda=0$ has $h^2=1/\beta$; his **perturbatively expandable, matterless** reduction (32)–(38) gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, hence no such branch at zero $\Lambda$. Our reconstructed scalars do not meet that matter hypothesis, and $\sigma^2=u_*/|\alpha|$ diverges at fixed shape as coefficients go to zero. Neither a regular perturbation of a fixed history nor semiclassical self-consistency well below Planck curvature [16] follows.

**Why this identifies only [20, (9)].** The dictionary is conditional on the displayed component in the linked scan, not an authenticated equivalence of editions or actions. On a unit static cylinder, $R=6$, $R_{ab}R^{ab}=12$, and all time curvatures and curvature derivatives vanish. Reading the expanded tensors [20, p. 1954, (3)–(5)] literally gives $tt$ entries $-18,-6,+3$. Their (6)–(7) divided by three therefore give $1-\Lambda/3-6\alpha_S-2\beta_S+\gamma_S$ on the left, while (9) gives $1-\Lambda/3-6\alpha_S-6\beta_S+\gamma_S$. This off-shell discrepancy in the second coefficient is not an overall sign. Also the expanded second tensor in [20, (4)] and [15, v1 p. 7 (2.4)] has a single final curvature contraction. Its trace in our convention is $R_{ab}R^{ab}-2\Box R$, not the $-2\Box R$ implied by the conformally flat one-third identity stated after [15, (2.4)]. The ratio of true variations follows because $R_{ab}R^{ab}-R^2/3$ is half the Weyl square minus half the Euler density, with vanishing compactly supported first variation there. We use the expanded first tensor and (9) **of this paper** for the action sign. No full variational dictionary, journal correction or derivation of all field equations by differentiating a single constraint at a static point is inferred. The derivative bracket vanishes on de Sitter, so this issue does not change the branch comparison made from [20, (9)] itself.

### 5.4. Geometric comparisons and primary sources

**Direct flat argument.** For smooth full flat $\mathbb R^3$ slices on the whole cosmic axis, $\beta=0$, **global** $f>0,N\ge0$ and one two-sided complete nonzero null geodesic, the common affine primitive diverges at **both** ends for every null geodesic. Full Euclidean space supplies every straight projection for the whole conformal interval; each is minimizing on every segment. Thus the spacetime is null complete and has a null line. These global signs and geometric hypotheses are not supplied by (3). Set $\psi=-\log f$. At synthetic dimension five, $\mathrm{Ric}^5_\psi(l,l)=R_{ll}-\nabla^2 f(l,l)/f=D_{ll}/f\ge0$. For nonzero $\beta$ add $2\beta X R_{ll}/f$ to the last expression; it has no fixed sign. The printed hypothesis in [1] does not require weighted completeness at $5>4$, but the next paragraph and the conformal proof raise precisely this issue. The proof step would use divergence of $\int f\,d\ell$ at both ends, not supplied by positivity alone. We do not rely on that reading. With $\theta=2H/a$, $v_{\log}=\partial_\ell\log f$, $Z_f=\theta+v_{\log}$ as in [2], (1) gives
$$
 \partial_\ell Z_f=-N/(a^2 f)-\theta^2/2-v_{\log}^2\le-Z_f^2/3.
$$
Indeed $3(\theta^2/2+v_{\log}^2)-Z_f^2=(\theta-2v_{\log})^2/2$. A negative value persists to the future and $1/Z_f$ increases at least at rate $1/3$, impossible there; a positive value fails to the past. Thus $Z_f=0$, then $\theta=v_{\log}=0$. This needs no floor or weighted completeness. It does not use (5), and it cannot replace I under the weaker signs (3).

**Later finite-excess proof.** Ling–Ohanyan–Woolgar [24, Theorem 3.1(i)] give a different elliptic argument. Their **excess** is $m=N_{\rm syn}-4=1$ here, and their weight is $\psi=-\log f$. In [24, (1.1)] the gradient square cancels, leaving $\mathrm{Ric}-\nabla^2 f/f$. Under the full flat hypotheses above, $\beta=0$ and the **global** signs give their weighted null condition in every direction. Ordinary null completeness of the spacetime and a null line are both available; global hyperbolicity, used in the support argument before the authors discuss localization, follows from the full Euclidean slices and the conformal speed bound.

For the support estimate [24, Lemma 3.4(i)] write $t_{\rm aff}$ for their forward affine parameter, $r_{\rm aff}$ for their support distance and $\theta_\psi$ for their modified expansion $\theta_f$. For finite $m>0$ the instruction before (3.8) replaces the printed $x_f$ by $\theta_f$ in **both (3.8) and (3.9)**. On the negative interval [24, (2.8)] gives, in four spacetime dimensions,
$$
 \partial_{t_{\rm aff}}(1/\theta_\psi)\ge1/(4+m-2),\qquad
 \partial_{s_{\rm aff}}(1/\theta_\psi)\le-1/(4+m-2),
 \quad s_{\rm aff}=r_{\rm aff}-\delta-t_{\rm aff}.
$$
The second inequality is [24, (3.8)], in the backward parameter defined before (3.4). Integrating from $s_{\rm aff}=0$ to $r_{\rm aff}-\delta$ gives (3.9) in forward arguments:
$$
 1/\theta_\psi(0)-1/\theta_\psi(r_{\rm aff}-\delta)
 \le-(r_{\rm aff}-\delta)/(4+m-2).
$$
The subtracted reciprocal is negative. Letting $\delta\downarrow0$ yields (3.10), $\theta_\psi(0)\ge-3/r_{\rm aff}$ here, using ordinary affine length, not the weighted integral. No sign reversal of the printed backward inequality is needed.

Their theorem places the line in a smooth closed achronal totally geodesic null hypersurface with weight constant on each generator. Here that makes $f$ constant through all cosmic times, and (1) then gives null convergence and §3 staticity. This compares hypotheses and conclusions, not an independent check of every maximum-principle step. Our direct calculation does not construct a hypersurface; a complete generator alone in an incomplete cut does not supply the splitting hypotheses.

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
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), p. 9 (2.13a,b), p. 12 (3.2a–d), pp. 14–16 (4.1)–(4.6b) and next paragraph: same first tensor, opposite third with compensating sign, $+12$ vector weight, conformal vacuum plus radiation; reduction substitutes lower-order dynamics.
15. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 7, 11, 13–16, (2.3)–(2.6), (2.10)–(2.13), §§3.1–2 (3.5)–(3.15): perturbative branches, radiation and cosmological constant to first order, division by nonzero speed at (3.8).
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3, Condition 1: self-consistent semiclassical solutions, not arbitrary conserved splits.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3, (6)–(8), (15a): metric Jordan-frame Hessian term and separate inequalities, opposite displayed flat scalar sign. Part I makes no separate Hessian sign assumption.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end §V and §VI: perturbative constraints for genuinely small corrections; the vacuum $R^2$ reasoning need not survive adding matter.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), pp. 3313–14, (18)–(24), (26)–(29) and following discussion: linearized flat-vacuum perturbative modes, explicitly qualified for a cosmological constant, not stability of a curved FRW history.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (1)–(10) and [pp. 1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5) (30)–(38): Friedmann component and first-order matterless reduction.
21. [Anderson I, erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), *Phys. Rev. D* **28**, 2695 (1983), **lower** notice, (3.3) and second paragraph following it. The integral starts at the beginning of the universe. Among asymptotically classical solutions the correction confines finite probability to the time-symmetric bounce, which exists for **his** $\beta/\alpha>3$. This probability is not ANEC; the unchecked coefficient conventions of the main paper preclude identifying the ratio with $\chi$.

22. [Easson, v2](https://arxiv.org/pdf/2604.27103v2#page=13), Appendix B, pp. 13–14 (B22)–(B31): the smooth reversing branch of a quadratic Einstein–scalar example.
23. [Kontou–Meda, v1](https://arxiv.org/pdf/2612.37425v1#page=19), (69a), pp. 19–22, Proposition 3.1 (90)–(96), (111)–(119), pp. 37–40 (186)–(210), Theorem 5.2: state reference versus the stellar half-line.
24. [Ling–Ohanyan–Woolgar, v1](https://arxiv.org/pdf/2510.26675v1#page=9), pp. 2, 7 (1.1), (2.8); pp. 9–12, Theorem 3.1(i), Lemma 3.4(i), reversal before (3.4), (3.8)–(3.11): finite positive excess and ordinary affine completeness.
25. [Mukherjee–Paul–Maharaj–Beesham, v1](https://arxiv.org/pdf/gr-qc/0505103v1#page=3), pp. 3–4 (4), (7)–(9) and parameter choice following (9); [p. 6 (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=6): flat Friedmann equation, special solution at $\chi_b=9/4$ and the squared-variable reduction with sextic potential.
26. [Jalalzadeh, v1](https://arxiv.org/pdf/2612.15761v1#page=9), PDF pp. 9–12 (4.1)–(4.5), (4.9)–(4.15) and following paragraph: reduced canonical model, not a solution with the dynamical anomaly restored.
27. [Gottschalk–Rothe–Siemssen, v2](https://arxiv.org/pdf/2112.15050v2#page=9), pp. 3–6 (1)–(3), (8)–(10); pp. 8–10 (18)–(23), Theorem 1(i)–(iii) and proof: flat massless scalar, zero moments, interval solution and Hadamard existence.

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

**Coordinate dictionary for §4.2.** In the exported [hemisphere metric](../proofs/anec-effective-coupling-wide/src/Main.lean#L4475) take $t=x_0$, $s_i=\tanh x_i$, $c_i=\operatorname{sech}x_i$ for $i=1,2,3$. The round inclusion $(c_1c_2c_3,s_1,c_1s_2,c_1c_2s_3)$ has positive first coordinate; its diagonal metric factors are $\prod_{j=1}^i c_j^2$. The [line](../proofs/anec-effective-coupling-wide/src/Main.lean#L5647) has $x_1=\operatorname{arsinh}(\tan\eta)$ and $x_2=x_3=0$, hence projects to $(\cos\eta,\sin\eta,0,0)$. In the [wall metric](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3066) use $(\tau,s,y,z_m)=(x_0,x_1,\exp x_2,x_3)$. The third coordinate is $\log y$, **not** $y$: $dy/y=dx_2$, and [the line](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3882) has $x_2=-\log\cos\eta$, so $y=\sec\eta$. These maps identify the cuts, not a global chart on either extension.

All eight specify Lean `v4.35.0`, `autoImplicit` and `relaxedAutoImplicit` false. The [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) resolves the same nine package revisions across the eight exports; Mathlib `inputRev` is `v4.35.0` while [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) requests `56a005855ea17e0b0958f73ec801ae140b0a1679`, the resolved `rev`. This distinction is consistent with the recorded stale-manifest warning, not proof of historical checkout contents. [Comparator configuration](../proofs/anec-frw-rigidity-kernels/comparator.json) names `Challenge` and `Main`, `FRWRigid.frw_rigidity_kernels`, enables nanoda and permits only the three axioms above. A09b plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. See [replay procedure and limitations](../proofs.md): preserve `SHA256SUMS` and the frozen manifest, restore the pinned dependencies without re-resolution, and compare both modes, declaration, axioms and exit codes. Updating the manifest would be a different experiment. Raw historical logs, package and checker builds, complete ordered pre-export history and independent clean replay are not established by the summaries. Internal-only history is not publicly replayable.

**Chronology.** On 2026-12-12 UTC the recorded comparator finishes (06:14:28, 06:16:59) precede the [first manuscript's embedded statement](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md#L243) at 07:22:02. That fence already matches the target including final LF. The [target](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) first appear together **as separate files** in their path histories at 09:11:40. The ten [paper commits](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) through [v10](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md) (2027-01-01 13:23:09 UTC) retain that same fence; see the [ordered first nine](frw-classification.review19.md#7-public-records-and-dispositions) and [revision ledger](../../logs/20261231T220003Z.md#previous-frw-evidence). Commit times establish neither actual public availability at those times nor a pre-proof freeze.

**Review boundary.** The [correctness](frw-classification.review19.md#8-independent-executable-calculation) and [physics](frw-classification.review20.md#8-independent-executable-calculation) calculations concern v10 SHA-256 `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`, not **v11**. See the [v10 closeout](../../logs/20270101T130003Z.md#current-pair-and-actions) and [attribution register](../../DISCOVERIES.md#discovery-attribution). The end arguments, five-band and transfer bounds, extensions, forced evolution and small-mass limits, field tests, peak enclosures and remaining-action test are analytical, not comparator results. This is a supporting proof of the kernels and their limits, not another verification of the [broader synthesis](frw-anec-classification.md). Before submission require same-revision correctness and physics review, authenticated source and proof histories, independent clean replay and human specialist review in quantum field theory on curved spacetime, including state continuation, subtraction, action split, branch choice and validity. No agent assessment supplies the human review.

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
