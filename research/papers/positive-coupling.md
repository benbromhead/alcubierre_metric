# Negative achronal null averages with positive effective coupling in a conformal-anomaly model

Version 6 · Track A · R12

## Abstract

A positive coefficient of null Ricci curvature does not suffice for the achronal averaged null energy condition (ANEC) in the four-dimensional, unreduced local law $G=S_{\rm cl}-(\alpha/6)H^{(1)}-\beta H^{(3)}$. For $\alpha<0$ and $10\le r=\beta/|\alpha|\le28$ we give three closed Friedmann–Robertson–Walker (FRW) profiles with a strictly negative, absolutely convergent **total** integral on a complete achronal null geodesic. The chart is an incomplete open hemisphere; the line remains achronal on the geodesically complete, globally hyperbolic full sphere. The conserved residual $S_{\rm cl}$ obeys dominant energy and admits a reconstructed canonical scalar. Positivity refers to the restricted Schouten form $P=\mu g+d\,w\otimes w$ and the coefficients $f=1-\alpha R/3>F=f-4\beta\mu>0$, not to a measured Newton constant.

On these three profiles $0.006575\le\inf F<0.040$, $1.069<\sup 2\beta(H^2+a^{-2})\le1.20$, the joint curvature amplitude exceeds $1.8$, and $\beta\|\ddot Y\|_\infty/\|Y\|_\infty>3.86$ for $Y=\dot H-a^{-2}$. Twelve real conformal scalars and one Maxwell vector in the $-18$ prescription give a trace match at $r=37/3$ with inverse time scale $c\ell_P\simeq1.9814$ and $R(0)\ell_P^2\simeq113$. Two further profiles cover $[7,10]$. On the five interpolated families the largest additional radiation fraction compatible with residual dominant energy is about $0.887534\%$ of $\beta$; a smooth unforced canonical scalar can approach but not attain it. A varying-profile, computer-assisted construction covers $r\ge28$ with $r\inf F\to9/10$. In contrast, $F\ge1/2$ and global residual null energy force de Sitter for all-time full round models with a null line, $\alpha<0$ and $\beta>2|\alpha|$.

Reversing both signs gives static anti-de Sitter slices for $-\beta/\alpha\ge7$, $\alpha>0$, with residual null but not weak energy and the opposite Euler sign to ordinary free fields. On both branches the examples retain $F\ge1/500$ through a ratio between $455.016$ and $455.017$. The incomplete Poincaré chart extends to a complete, non-globally-hyperbolic spacetime. The recorded Lean conclusions concern chart negations on $[7,28]$ with pointwise positivity and residual weak energy (null for the mirror), not the varying family, quantitative bounds, rigidity comparison, scalar reconstruction or extensions. No quantum-state construction or controlled semiclassical violation is claimed.

## 1. The question

A positive coefficient in front of the null Ricci tensor might seem to prevent ordinary matter from supporting a negative null average. There is a reason to expect this in a theory with only an $R^2$ correction. On an affine null geodesic one then has $S_{\rm cl}(k,k)=f R_{kk}-d^2 f/d\ell^2$. Dividing by positive $f$ and integrating produces a nonnegative square, apart from an endpoint term. The second curvature tensor in the conformal-anomaly model changes the coefficient of $R_{kk}$ **without** changing the differentiated scalar. We show by construction that this difference matters even when neither coefficient passes through zero.

Graham and Olum [1, Condition 1 and following discussion] ask about the **full** source in a self-consistent solution within the domain of semiclassical gravity. Urban and Olum [2, §III, (37)–(42)] prescribe a localized conformal perturbation rather than solve this backreaction problem. Our question is intermediate: impose a particular local stress law exactly and require energy inequalities on the remainder. Even a nonsingular bounce does not settle the question. Spatial curvature contributes positively to the FRW integral [5, (2.6), Theorem 3(b)], and a complete great-circle geodesic need not be achronal. Here one strict inequality, conformal lifetime $L<\pi$, controls both the sign and the cut locus.

This is a technical companion to the [FRW synthesis](frw-anec-classification.md) (v5, SHA-256 prefix `eef5da26`), not a second classification. We use its §4.3 full-round half-floor comparison **only for $C_\star>0$** and compare its §5.1 finite recipes, sharp varying floor (38) and radiation calculation. Neither its wider phase map nor its shifted-cosine tests are premises. We give the rational certificates, locate the best radiation fraction and test whether the residual still admits a canonical scalar. Section 6.6 distinguishes the average of a separately assigned field plus residual from the Einstein average. Appendix A tests the cosmology/domain-wall correspondence [6] with **both** curvature coefficients reversed, including the varying family left unaudited in the synthesis's §5.1 and omitted from its static Table 2b range. The reversal preserves neither the physical Euler sign nor residual weak energy.

## 2. Model and statements

| Notation | Meaning |
|:--|:--|
| $G_{\rm N},\ell_P;\ G=S,T^Q,S_{\rm cl}$ | Newton constant, Planck length; total, specified local and residual tensors, in gravitational units |
| $\alpha,\beta;\ d_{\rm GP},a_{\rm E}$ | Coefficients of dimension length squared; nongravitational trace coefficients of [7] |
| $P,\mu,d,w;\ f,F$ | Schouten tensor, metric coefficient, rank-one weight and covector; scalar and null-Ricci multipliers |
| $t,a;\ s,b;\ \eta,L,\ell,k$ | Closed proper time and scale; static proper distance and warp; conformal coordinate, its width, affine parameter and tangent |
| $H,U,X,Y,W$ | Logarithmic rate, reciprocal scale squared, and curvature combinations in §3 ($W$ is the synthesis's $U$) |
| $\rho,p,N$ | Closed residual density, pressure and sum, also used as profile data for the mirror |
| $c,r,u,A,B$ | Inverse length, $\lvert\beta/\alpha\rvert$, $\lvert\alpha\rvert c^2$, $-u$, $\lvert\beta\rvert c^2$; $A,B$ always use closed signs |
| $K,q,s_i;\ T,x,Q,\mathscr D$ | Profile data and integer endpoint scales; hyperbolic tangent, its square, $q(T^2)$, dimensionless normal derivative |
| $C,\mathcal B,D_j$ | Active coefficient magnitude, joint scalar/spectral amplitude and global variation ratios (§4.5) |
| $\Gamma,k_{\rm prod},\mathcal I;\ v$ | Null line, tangent before conformal rescaling, total affine integral; reciprocal scale |
| $C_\star,\Xi,\mathscr L$ | Signed coefficient combination, angular bound expression and monotone quantity in §5 |
| $\varphi,V;\ n_s,n_D,n_v,\nu,\lambda$ | Reconstructed scalar and potential; scalar, Dirac and vector counts, vector trace weight and full action counterterm coefficient |
| $C_r,C_{r,\max},\delta_*,w_{\rm mix}$ | Extra radiation constant, its residual-NEC ceiling, ceiling divided by $\beta$ and fractional mixing weight (closed branch) |
| $\mathsf z,M_{\rm rad},P_{\rm den},D_{\rm rad},J_{\rm turn}$ | $1-x$, numerator and denominator of the pointwise ceiling in ppm, stationary and scalar-turn polynomials (§6.5) |
| $g_N,n_*,u_*,r_*$ | $a^4N$, saturated residual null sum, profile parameter and ratio at the $1/500$ cutoff |
| $a_q,Q_q,\mathcal M$ | Separately assigned box coefficient, its field tensor at fixed Euler coefficient, and its sum with the residual (§6.6) |

Use signature $(-+++)$, units $8\pi G_{\rm N}=1$, and the convention

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd}.
$$

Write $G_{ab}=R_{ab}-Rg_{ab}/2$, $\Box=\nabla^a\nabla_a$, and set

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_b R-2g_{ab}\Box R
                 +\tfrac12 g_{ab}R^2-2R R_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 R R_{ab}
             -\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14 g_{ab}R^2,\\
T^Q_{ab}&=-\tfrac\alpha6 H^{(1)}_{ab}-\beta H^{(3)}_{ab},
\qquad G_{ab}=S_{ab}=S_{{\rm cl},ab}+T^Q_{ab}.
\end{aligned}
\tag{1}
$$

Here $\alpha,\beta$ are real parameters. Both the total tensor $S=G$ and the **residual tensor** $S_{\rm cl}=G-T^Q$ (called the classical part in the formal statements) must be smooth, symmetric and covariantly conserved. The weak energy condition (WEC) on $S_{\rm cl}$ means nonnegativity on all causal vectors, including null vectors; the null energy condition (NEC) requires this only on null vectors. Denote the laws with these requirements by $\mathcal T_W$ and $\mathcal T_N$, respectively. Both require conformal flatness in the chart sense below.

The chart is $\mathbb R^4$ with a smooth Lorentzian metric, $g^{00}<0$, and the time orientation of increasing $x^0$. We require a smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and smooth positive $\Omega$ with $g=\Omega^2\phi^*g_{\rm Mink}$. In particular, it is not enough just to exhibit a local vanishing Weyl tensor.

The trace fixes the sign convention for comparing (1) with anomaly coefficients. In four dimensions $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-R_{ab}R^{ab}$. Since the Weyl tensor vanishes, the Euler density and trace satisfy

$$
\begin{aligned}
E_4&=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2
=\tfrac23 R^2-2R_{ab}R^{ab},\\
\operatorname{tr}T^Q&=\alpha\Box R-\tfrac{\beta}{2}E_4.
\end{aligned}
$$

Thus in the notation of Grisa and Pujolàs [7, Eqs. (3.1)–(3.9)], with their $\Box R$ and Euler coefficients denoted here by $d_{\rm GP}$ and $a_{\rm E}$ to distinguish them from the rank-one weight $d$ in (2), the trace match is $(\alpha,\beta)=8\pi G_{\rm N}(d_{\rm GP},2a_{\rm E})$ before setting $8\pi G_{\rm N}=1$. A finite $R^2$ counterterm shifts the coefficient of $\Box R$, not that of $E_4$ [7, after Eq. (3.9); 3, after Eq. (14)]. Gao, Anderson and Link [4, Eqs. (2.13) and (4.1)–(4.3)] use the same $H^{(1)}$ but the negative of our $H^{(3)}$. Their $+\beta_q H^{(3)}_{\rm theirs}$ is therefore $-\beta_q H^{(3)}$ in (1), not a negative $\beta$.

Define the Schouten tensor $P$ and the admissibility test $\mathcal A_F$ by

$$
P_{ab}=\tfrac12(R_{ab}-Rg_{ab}/6),\qquad f=1-\tfrac\alpha3 R,
$$

$$
\mathcal A_F:\quad
\text{at every point there exist }\mu,d\in\mathbb R,\ w\text{ a covector, such that }
\quad P=\mu g+d\,w\otimes w,\qquad F=f-4\beta\mu>0.
\tag{2}
$$

There is no causal-type restriction on $w$; null and zero covectors are allowed. This is a rank restriction, not a test on generic metrics. Write $\mathcal A_+=\mathcal A_F\wedge(\forall x,\ f(x)>0)$. To see what positivity means, write $R_{ab}=m g_{ab}+n w_a w_b$ with $m=2\mu+R/6$, $n=2d$. The corresponding mixed Ricci eigenvalue is **$m$, not $\mu$**. Algebraic multiplicity alone would not impose (2) on a Lorentzian operator. Since $n w^2=R-4m$, contraction of $R_a{}^c R_{cb}$ against a null vector twice gives $(R-2m)R_{kk}$. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$ and along an affinely parametrized null geodesic

$$
S_{\rm cl}(k,k)=F R_{kk}-\frac{d^2 f}{d\ell^2}.
\tag{3}
$$

The scalar $\mu$ in (2) is unique: the difference of two rank-at-most-one tensors cannot be a nonzero multiple of a rank-four metric. But (2) only supplies pointwise witnesses, with no differentiability assumption on them. Where $F$ is differentiable along the geodesic, as in both examples, affine derivatives satisfy

$$
\frac{f''}{F}=\left(\frac{f'}{F}\right)'+\frac{f'F'}{F^2}.
$$

For $F=f>0$ the product becomes $(f'/f)^2$; for distinct coefficients it has no fixed sign from positivity alone. Compare the integration by parts for a nonminimally coupled classical scalar in Barceló and Visser [8, Section 2.3, Eqs. (2.8)–(2.11)]. Neither proof below differentiates a general witness to (2).

In **our** convention, inserting the Lagrangian $R-\alpha R^2/6$ in the form of the Jordan-frame metric equation [13, (1)–(2)] gives derivative $f$ and reproduces (3) at $\beta=0$. This compares equations, not signed curvature conventions or action normalizations: for flat FRW their (7) prints $-6H^2(1-q_{\rm dec})$, whereas we have $+6H^2(1-q_{\rm dec})$ with deceleration $q_{\rm dec}=-a\ddot a/\dot a^2$ where defined. The additional focusing inequalities in [13, (3)–(6)] are not our residual energy hypotheses. At $\beta\ne0$ the extra coefficient is independent of the Hessian. An endpoint condition on $f'/F$ would still be needed to discard its boundary term.

Let $\mathsf M(\mathcal T,\mathcal A)$ assert that for every chart metric as above, every $S\in\mathcal T(g)$ satisfying $G=S$ and $\mathcal A$, and every affinely parametrized null geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nonzero tangent $k$, achronality and $S(k,k)\in L^1(d\ell)$ imply

$$
\mathcal I=\int_{\mathbb R}S(k,k)\,d\ell\ \geq\ 0.
$$

Achronality excludes any absolutely continuous curve on a nondegenerate compact interval joining points of the image that is future directed and timelike almost everywhere. We call a two-sided complete achronal affine null geodesic with nowhere-zero tangent a **null line**. Its completeness does not imply completeness of all geodesics in the chart.

**Theorem 1 (closed FRW).** For every $\alpha<0$ and $10(-\alpha)\leq\beta\leq28(-\alpha)$,

$$
\neg\mathsf M(\mathcal T_W,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_W,\mathcal A_F),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

A single witness suffices at each pair. It is the open-hemisphere chart of a closed FRW universe. The same line is achronal in the entire round-slice universe. The quantitative and global refinements below are separate from the three formal negations.

**Theorem 2 (static mirror).** For every $\alpha>0$ and $10\alpha\leq-\beta\leq28\alpha$,

$$
\neg\mathsf M(\mathcal T_N,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

Here the slices normal to a distinguished spatial direction are Poincaré patches of three-dimensional anti-de Sitter space. The residual fails WEC. See Appendix A for the construction and the extension test.

## 3. Reduction to three scalar inequalities

On $g=-dt^2+a(t)^2\gamma$, where $\gamma$ is the unit round metric on $S^3$, put

$$
H=\dot a/a,\quad U=a^{-2},\quad X=H^2+U,\quad Y=\dot H-U,
\quad W=Y+2X.
$$

The mixed time-space Christoffel symbols are $\Gamma^t_{ij}=H g_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$; the purely spatial symbols are those of $\gamma$. Using $\operatorname{Ric}(\gamma)=2\gamma$ gives

$$
R_{tt}=-3(X+Y),\quad R_{ij}=(3X+Y)g_{ij},\quad R=6W,
\qquad P=\tfrac X2 g-Y\,dt\otimes dt.
$$

Therefore $G_{tt}=3X$, $G_{ij}=-(3X+2Y)g_{ij}$, $f=1-2\alpha W$ and $F=f-2\beta X$. Take $S=G$, $S_{\rm cl}=G-T^Q$. These tensors are spatially isotropic; write $S_{\rm cl}=\rho\,dt^2+p\,a^2\gamma$ and $N=\rho+p$. For a null vector $k$, $R_{kk}=-2Y(k^t)^2$ and $\nabla^2R(k,k)=(\ddot R-H\dot R)(k^t)^2$. The latter follows from $\nabla_i\nabla_j R=-H\dot R g_{ij}$. The time components of the curvature stresses are

$$
H^{(1)}_{tt}=-6H\dot R+18YW,\qquad H^{(3)}_{tt}=-3X^2.
$$

Indeed the algebraic part of the first is $-R^2/2+6R(X+Y)$; for the second substitute $R_{cd}R^{cd}=9(X+Y)^2+3(3X+Y)^2$ into (1). Together with (3) this yields

$$
\begin{aligned}
F&=1-2\alpha W-2\beta X,\\
\rho&=3X-3\beta X^2+\alpha(3YW-6H\dot W),\\
N&=-2YF+2\alpha(\ddot W-H\dot W).
\end{aligned}
\tag{4}
$$

The conservation law $\dot\rho+3HN=0$ follows without dividing by $H$: use $\dot X=2HY$ and $\dot W=\dot Y+4HY$. The terms independent of $\alpha$ cancel, and the coefficient of $\alpha$ reduces to $3W(\dot Y+4HY-\dot W)$. Spatial divergence vanishes by spatial isotropy ($S_{{\rm cl},ti}=0$, $\partial_i p=0$, and vanishing comoving acceleration). The total tensor is conserved by the contracted Bianchi identity. Thus the reconstruction solves all components of (1) and both conservation laws, including at a turning point.

The residual WEC is equivalent to $\rho\geq0$ and $N\geq0$: for $V_{\rm test}=(V_{\rm test}^t,\mathbf V_{\rm test})$ causal the contraction is $\rho((V_{\rm test}^t)^2-a^2|\mathbf V_{\rm test}|_\gamma^2)+N a^2|\mathbf V_{\rm test}|_\gamma^2$. Since $\beta>0$ and $X>0$, the remaining test $F>0$ also gives $f>0$. These are the three inequalities to be certified.

## 4. Three scale factors and an exact sign certificate

### 4.1. Parameters and lifetime

Write $r=\beta/|\alpha|$. Select any row containing $r$ in Table 1. The polynomial is $q(x)=1000+\sum_{j=1}^5 q_j x^j$. The tuples $(K,q_1,\dots,q_5,s_0,s_1)$ in Table 1 and the subdivision cuts in Table 2 are supplied rational witnesses certified by the finite check below, not claimed optimal profiles. The integers $s_0,s_1$ specify two endpoints, not the values of a single scale used over the whole row.

**Table 1.** Rational data for the closed model.

| $[r_0,r_1]$ | $K$ | $(q_1,q_2,q_3,q_4,q_5)$ | $(s_0,s_1)$ | $L/\pi$ |
|:--|--:|:--|:--|:--|
| $[10,14]$ | 680 | $(-820,485,-446,289,-129)$ | $(2631,1813)$ | $174023/174080$ |
| $[14,20]$ | 760 | $(-558,223,-195,109,-57)$ | $(2229,1517)$ | $194423/194560$ |
| $[20,28]$ | 821 | $(-388,101,-88,38,-24)$ | $(1759,1238)$ | $52535/52544$ |

**Finding versus checking a profile.** The [original search note, §2](../anec/round2/feff3.md#L32) describes sequential least-squares programming (SLSQP) and continuation in the endpoint ratios. Its sampled objective says $N$, not explicitly $N/(1-T^2)$. The following **variant** uses the latter to resolve the tails. Its seed, grid, objective and rounding are reported in the [later recovery record](../../logs/20261228T070002Z.md#L98); the underlying search calls are not a public restart history.

Set $c=q(0)=1$, with the five free coefficients initially $(-.36,.08,-.06,0,0)$, $K=5/6$, $(u_0,u_1)=(1/67,1/77)$ and margin zero. Maximize a common lower bound for $N/(1-T^2),F,\rho,10(1-L/\pi)$ at both ends, imposing $u_i\ge10^{-4}$ and sampled $q\ge.05$. Use 300 equispaced $T$ from 0 to .98 plus 40 values $1-10^{z_g}$ with $z_g$ equispaced from $-2$ to $-6$; iteration cap 600, tolerance $10^{-12}$. Continue from nearby solutions, round $q,K$ to thousandths before multiplying both by 1000, and round $u_i$ to $10^{-5}$. Sampling cannot certify the tails. Accept a rational candidate only after the height, denominator and full-interval tests below; bisect an inconclusive piece in (10) and reject if a finite certificate is not obtained. Neither rejection nor a failed search proves impossibility.

Let $u_i=s_i/10^5$, $(A_i,B_i)=(-u_i,r_i u_i)$ for $i=0,1$. Choose

$$
\theta=\frac{u_0(r-r_0)}{u_0(r-r_0)+u_1(r_1-r)},\qquad
c^2=\frac{(1-\theta)u_0+\theta u_1}{|\alpha|},\qquad c>0.
$$

The denominator in $\theta$ is strictly positive even at the endpoints. By cross multiplication,

$$
(A,B):=(\alpha c^2,\beta c^2)=(1-\theta)(A_0,B_0)+\theta(A_1,B_1).
\tag{5}
$$

Use $T=\tanh(ct)$, $x=T^2$, and take

$$
a(t)=\frac Kc\,\frac{\cosh(ct)}{q(x)}.
\tag{6}
$$

Throughout $0\leq x\leq1$ one has $180\leq q(x)\leq1000$. For the lower bound group $q_2 x^2+q_3 x^3$ and $q_4 x^4+q_5 x^5$, both nonnegative; for the upper bound group $q_1 x+q_2 x^2$ and $q_3 x^3+q_4 x^4$, both nonpositive. In particular $a$ is smooth, $a\geq K\cosh(ct)/(1000c)$, and $a\to\infty$ at both ends. The origin is a strict minimum.

Define $\eta(t)=\int_0^t a(v)^{-1}dv$. On substituting $T=\sin z$, the total conformal lifetime is

$$
L=\int_{\mathbb R}\frac{dt}{a(t)}
 =\frac1K\int_{-\pi/2}^{\pi/2} q(\sin^2 z)\,dz
 =\frac\pi K\sum_{j=0}^5 q_j\frac{\binom{2j}{j}}{4^j},\qquad q_0=1000.
\tag{7}
$$

The last equality follows by integration by parts for the even powers of sine. It gives the last column of Table 1, in particular $L<\pi$ in each case. Evenness of $a$ gives $|\eta|<L/2$.

### 4.2. Polynomial reduction

The sign tests can be reproduced with univariate polynomial arithmetic over $\mathbb Q$. In this subsection $Q=q(T^2)$, a prime means $d/dT$, and $\mathscr D=(1-T^2)d/dT=c^{-1}d/dt$. Define

$$
\begin{aligned}
h&=TQ-(1-T^2)Q',& h_2&=(1-T^2)(Qh'-Q'h),\\
J&=(1-T^2)Q^4/K^2,& X_0&=h^2+J,\\
Y_0&=h_2-J,& W_0&=Y_0+2X_0,\\
W_1&=(1-T^2)(QW_0'-2Q'W_0),&
W_2&=(1-T^2)(QW_1'-3Q'W_1).
\end{aligned}
$$

For example $H/c=h/Q$ by logarithmic differentiation of (6), $\dot H/c^2=h_2/Q^2$, and $U/c^2=J/Q^2$. Hence $X/c^2=X_0/Q^2$, $Y/c^2=Y_0/Q^2$ and $\mathscr D^j(W/c^2)=W_j/Q^{2+j}$ for $0\leq j\leq2$. Clearing denominators in (4) gives

$$
\begin{aligned}
P_F&=Q^2-2A W_0-2B X_0,\\
P_\rho&=3X_0 Q^2-3B X_0^2+A(3Y_0W_0-6hW_1),\\
P_N&=\frac{-2Y_0P_F+2A(W_2-hW_1)}{1-T^2}.
\end{aligned}
\tag{8}
$$

The division is exact because $Y_0,W_1,W_2$ are divisible by $1-T^2$. All three expressions are even in $T$; below they denote polynomials in $x=T^2$. Their degrees are at most $21,42,41$ respectively: $\deg_T h\leq11$, $\deg_T X_0,\deg_T Y_0,\deg_T W_0\leq42$, and the two differentiations increase the bound by at most $11$ each. In particular

$$
F=P_F/Q^2,\qquad \rho=c^2P_\rho/Q^4,\qquad N=c^2(1-x)P_N/Q^4.
\tag{9}
$$

The explicit factor in $N$ is important: the residual null sum tends to zero in both tails. There is no uniform strictly positive lower bound on $N$.

### 4.3. Finite rational inequalities

For $p_{\rm test}(x)=\sum_{i=0}^{d_{\rm test}}p_i x^i$ on $[x_L,x_R]$, let $b_j$ be the coefficient of $z_b^j$ in

$$
(1+z_b)^{d_{\rm test}}p_{\rm test}\left(\frac{x_L+x_R z_b}{1+z_b}\right)
=\sum_{i=0}^{d_{\rm test}}p_i(x_L+x_R z_b)^i(1+z_b)^{d_{\rm test}-i}.
\tag{10}
$$

Nonnegative coefficients imply $p_{\rm test}\geq0$ on $[x_L,x_R]$: substitute $z_b=(x-x_L)/(x_R-x)$ and use continuity at $x_R$. Equivalently the certificate is the identity $(x_R-x_L)^{d_{\rm test}}p_{\rm test}(x)=\sum_j b_j(x-x_L)^j(x_R-x)^{d_{\rm test}-j}$.

Table 2 gives the rational inequalities for (8). For each row all coefficients in (10) are nonnegative for $P_N$, $P_F-\epsilon$ and $P_\rho$ on the indicated pieces. Each list is a list of interior subdivision points of $[0,1]$; a dash means no subdivision. The value $r_i$ is paired with the indicated endpoint of its own row in Table 1.

**Table 2.** Coefficient certificates. The offset is subtracted from the numerator $P_F$, not from $F$.

| Interval | $i$ | $P_N$ cuts | $P_F-\epsilon$ cuts | $\epsilon$ | $P_\rho$ cuts |
|:--|--:|:--|:--|--:|:--|
| $[10,14]$ | 0 | $1/2,3/4$ | — | $3082019/250$ | — |
| $[10,14]$ | 1 | $1/2$ | $1/2$ | $2489533/1000$ | — |
| $[14,20]$ | 0 | $1/2$ | — | $10101781/1000$ | — |
| $[14,20]$ | 1 | — | $1/2$ | $2920759/1000$ | — |
| $[20,28]$ | 0 | — | — | $451893/50$ | — |
| $[20,28]$ | 1 | — | $1/2$ | $2651573/1000$ | — |

For completeness, the following bounded pseudocode spells out the arithmetic of the table. All divisions of numbers are rational, all powers with exponent zero equal one, and missing coefficients are zero. `coeff` denotes ordinary monomial coefficient extraction. No root isolation, approximate comparison or limit in the number of subdivisions is needed.

```text
for each of the 3 rows of Table 1:
    Q = sum(q[j] * T^(2*j) for j = 0,...,5)
    form h, h2, J, X0, Y0, W0, W1, W2 as in Section 4.2
    for i = 0,1:
        A = -s[i]/100000; B = -r[i]*A
        form PF, Prho, PN by (8), using exact polynomial division
        take epsilon and cuts from Table 2 for this row and i
        for (poly,deg,cuts) in [(PN,41,Ncuts),(PF-epsilon,21,Fcuts),(Prho,42,[])]:
            p[n] = coeff(poly,T,2*n) for n = 0,...,deg
            for consecutive xL,xR in [0] + cuts + [1]:
                for j = 0,...,deg:
                    coeffSum = 0
                    for n = 0,...,deg:
                        for m = max(0,j-deg+n),...,min(n,j):
                            coeffSum += p[n]*binom(n,m)*xL^(n-m)*xR^m*binom(deg-n,j-m)
                    assert coeffSum >= 0
```

The innermost sum expands the right side of (10). For example at the right end of the first unsplit $P_F-\epsilon$ test the leading coefficient is $379^2(1-4A_0-2B_0)-3082019/250$, since $Q(1)=379$, $h(1)=Q(1)$ and $Y_0(1)=0$. In all there are $10\cdot42+9\cdot22+6\cdot43=876$ coefficient comparisons. This compressed certificate specifies every summand of each comparison.

All expressions in (8) are affine in $(A,B)$ at fixed $x$. Thus (5) extends $P_N,P_\rho\geq0$ and $P_F\geq2000$ from the endpoints to every ratio in the row. From (9) and $Q\leq1000$ we obtain, everywhere,

$$
\rho\geq0,\qquad N\geq0,\qquad f>F\geq\frac1{500}.
\tag{11}
$$

### 4.4. Sharper bounds and the separate low-ratio bridge

The next two rows use (5)–(9) with $q$ of degree seven, **not** the 876 comparisons. The degree bounds in (8) become $29,58,57$. The same moment formula through $j=7$ gives the heights. At a shared endpoint either row is allowed; they are different geometries.

| $[r_0,r_1]$ | $K$ | $(q_1,\ldots,q_7)$ | $(s_0,s_1)$ | $L/\pi$ |
|:--|--:|:--|:--|:--|
| $[7,17/2]$ | 616 | $(-1080,868,-980,1035,-1008,669,-235)$ | $(3282,2609)$ | $1261335/1261568$ |
| $[17/2,10]$ | 615 | $(-1069,817,-890,898,-850,550,-194)$ | $(2674,2212)$ | $628277/629760$ |

Here and below **rational checks** mean finite polynomial calculations outside the formal conclusions. Here is a common reproducible test for the supplementary bounds. For each paired endpoint separately, clear positive denominators and expand in $x$ after removing any indicated factors. For a polynomial $\sum a_jx^j$ of degree $m_0$, use normalized coefficients on $[0,1]$:

```text
b[i] = sum(a[j] * binom(i,j)/binom(m0,j) for j = 0,...,i)
check(b, depth):
    if all entries >= 0: return pass
    if depth == 0: return fail
    left = []; right = []
    while b is nonempty:
        append first(b) to left; prepend last(b) to right
        b = [(b[i]+b[i+1])/2 for i = 0,...,len(b)-2]
    return check(left,depth-1) and check(right,depth-1)
```

This is (10) divided by $\binom{m_0}{i}$; adjacent averages restrict to the two half intervals. For strict tests use `> 0` throughout the acceptance line. All decimal cutoffs here are exact rationals. Affinity applies at fixed **$x$**, not at fixed $t$ as $c$ changes.

* For all ten endpoints apply `check` with depth 3 to $q-100,1001-q$, $P_\rho-3(1-B)q^4$, $P_\rho-(1-x)P_N$, $2P_\rho-(1-x)P_N-3q^4$, and $P_N-\lambda_N q^4$, where $\lambda_N=1/200$ for Table 1 and $1/500$ for the two new rows. These pass. Hence
  $$
  \rho/c^2\ge3(1-B)\ge1.9446,\qquad
  \lambda_N(1-x)\le N/c^2\le \rho/c^2,\qquad
  2\rho-N\ge3c^2.
  $$
  The first bound is sharp in each tail, and scaling $c\to0$ precludes an absolute density floor. In particular $-\rho\le p\le0$: residual dominant energy (DEC) holds. Strong energy (SEC) fails since $\rho+3p\to-6c^2(1-B)$.
* For Table 1 only, subtract respectively $4978.757$, $689885673$, $456127914228267/10000$ from $P_F,P_N,P_\rho$ and use depths $11,16,0$. These give lower bounds on the **raw polynomial minima**, not on normalized variables or transformed coefficients. At $K=680$, evaluating $P_F$ on the right at $x=.264156$ gives $<4978.758$, and $P_N$ on the left at $x=.804641$ gives $<689885674$. The left $P_\rho(1)$ attains its stated bound.
* On all five rows test $P_F-F_{\rm lo}q^2$ and $M_{\rm hi}q^2-2BX_0$ to depth 7, with $(F_{\rm lo},M_{\rm hi})=(.006575,1.20)$ for Table 1, $(.01,1.30)$ otherwise. For the opposite inequalities evaluate at the **common** $x=1/4$ on both ends of each row. The results, per interpolant, are
  $$
  \begin{array}{c|cc}
   &\inf F&\sup 2|\beta|X\\\hline
   \text{Table 1}&[.006575,.040)&(1.069,1.20]\\
   \text{degree seven}&[.01,.09)&(1.22,1.30].
  \end{array}
  $$
  Over Table 1 as a whole $\inf F<.006577$ ($K=821,r=28,x=.276$) and $\sup 2\beta X>1.1995$ ($K=680,r=10,x=.229$). These are rational witnesses, not fitted extremizers. No row passes $F\ge1/2$; §5 explains why this failure is necessary in the full round class at these ratios. Omitting $H^{(1)}$ at this fixed geometry makes $1-2\beta X$ negative somewhere; it is not order reduction.

### 4.5. A simultaneous amplitude and variation test

Use the adapted orthonormal frame and proper normal derivative $\partial_\perp=\partial_t$ (or $\partial_s$ in the mirror). Let $C=\max(|\alpha|,|\beta|)=|\beta|$. For mixed Ricci eigenvalues $\lambda_i$ define
$$
\mathcal B=\sup\max\{|\alpha R|,\max_i|\beta\lambda_i|\},\qquad
D_j=C^{j/2}\frac{\|\partial_\perp^jY\|_\infty}{\|Y\|_\infty},\quad j=1,2.
$$
The suprema run over the whole proper normal axis. Use zero for identically zero $Y$, not division at isolated zeros. For example require $\mathcal B\le.1$ and $D_j\le.1^j$ together. The synthesis (§1.2) uses the weaker joint test $\mathcal B\le9/11$, $D_1,D_2\le.1$. These are explicit diagnostics, not universal validity cutoffs. All five rows, including their sign-reversed mirrors, fail **each** bound in both tests:

| Profiles | $\mathcal B$ | $D_1$ | $D_2$ | $C\lvert R(0)\rvert$ |
|:--|:--|:--|:--|:--|
| Table 1 | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ | $>6.77$ |
| Degree seven | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ | $>7.67$ |

To reproduce, set $\bar X=X_0/q^2$, $\bar Y=Y_0/q^2$, $\bar W=W_0/q^2$. Direct endpoint tests give $\bar Y(0)>0$; (10) without splitting gives $|\bar Y|\le\bar Y(0)$ and $0\le\bar W\le\bar W(0)$. For the amplitude bound compare $6u\bar W$, $3B|\bar X+\bar Y|$, $B|3\bar X+\bar Y|$ with the upper endpoint (both signs after clearing; alternatively $|\bar Y|\le\bar Y(0)$ bounds the negative side since $\bar X>0$). Use $3B(\bar X+\bar Y)$ and $6B\bar W$ at zero for the lower tests. For derivatives form $Y_1,Y_2$ by the $W_1,W_2$ recursion with $Y_0$ in place of $W_0$. For the upper limits $d_1,d_2$ in the table, test
$$
d_1^2\bar Y(0)^2 q^6-BY_1^2,\qquad
d_2\bar Y(0)q^4\pm B Y_2
$$
to depth 3. The strict lower tests reverse the corresponding comparisons with lower limits at $T=13/50$ for $D_1$ and $T=0$ for $D_2$ (take absolute value for the latter). These squared or signed tests are affine in $B$. Even using $|\alpha|$ instead of $C$ divides $D_j$ only by $r^{j/2}$, still too large. For Table 1, $.11<C|\partial_\perp^2R(0)/R(0)|<.16$ by substituting $B|W_2(0)|/[q(0)^2W_0(0)]$. Thus the central curvature length is below $3.02\sqrt C$. The use of global norms matters: a small scalar at a point would not imply slow variation.

## 5. The null line and its average

Represent the open hemisphere by $Z=(Z_0,\mathbf Z)=(1,\mathbf y)/\sqrt{1+|\mathbf y|^2}$ for $\mathbf y\in\mathbb R^3$. The round metric is $dZ\cdot dZ$ there. With $D_0=\cos\eta+Z_0>0$, set

$$
\phi=\frac{(\sin\eta,\mathbf Z)}{D_0},\qquad \Omega=aD_0.
$$

Differentiating and using $Z\cdot dZ=0$ gives $\phi^*g_{\rm Mink}=D_0^{-2}(-d\eta^2+dZ\cdot dZ)$. This proves the required chart conformal representation. The metric in $(t,\mathbf y)$ is smooth and Lorentzian, with $g^{00}=-1$.

Take the great circle $Z(\eta)=(\cos\eta,\sin\eta,0,0)$, or $\mathbf y=(\tan\eta,0,0)$. It stays in the chart because $L<\pi$. It has unit round speed, so $(\eta,Z(\eta))$ is an affine null geodesic of the product $-d\eta^2+\gamma$. For the conformally related metric the affine parameter is

$$
\ell(t)=\int_0^t a(v)\,dv,\qquad d\ell=a^2 d\eta.
\tag{12}
$$

Indeed for a null tangent $k_{\rm prod}$ affine before rescaling, its acceleration after rescaling is $2k_{\rm prod}(\log a)k_{\rm prod}$, canceled by taking $k=a^{-2}k_{\rm prod}$. The positive lower bound on $a$ makes (12) a diffeomorphism of $\mathbb R$ onto $\mathbb R$; $k^t=1/a$ never vanishes.

Two points of this curve at conformal times $\eta_1<\eta_2$ have round distance exactly $\eta_2-\eta_1<\pi$. A future-directed absolutely continuous timelike curve between them would have spatial speed strictly smaller than its conformal-time derivative almost everywhere. Its spatial length would therefore be strictly smaller than this distance. This proves achronality, even allowing a competing curve to leave the hemisphere in the full universe.

By (1) the integrand is $G_{kk}=-2Y/a^2$. The functions $H$ and $Y$ are bounded by their rational expressions on $-1\leq T\leq1$ and the lower bound on $Q$. Hence $\int |G_{kk}|\,d\ell\leq2\|Y\|_\infty L$. Put $v(\eta)=1/a(t(\eta))$. It vanishes at both endpoints and $dv/d\eta=-H$. Integrating $\dot H/a=(H/a)^{\displaystyle\cdot}+H^2/a$ with $H/a\to0$ gives the closed FRW identity

$$
\mathcal I=-2\int_{\mathbb R}\frac{Y}{a}\,dt
=2\int_{-L/2}^{L/2}\left(v^2-\left(\frac{dv}{d\eta}\right)^2\right)d\eta.
\tag{13}
$$

Strict negativity follows directly by expanding a square. With $v'=dv/d\eta$ one has

$$
(v'+v\tan\eta)^2=(v')^2-v^2+(v^2\tan\eta)'.
$$

Since $L<\pi$, $\tan\eta$ is bounded on the closed interval and the boundary term vanishes. Equality would force $v=v_0\cos\eta$, impossible because $v$ is positive inside and vanishes at endpoints where $\cos\eta>0$. Thus $\mathcal I<0$. This proves the first assertion of Theorem 1; dropping the test on $f$ and weakening WEC to NEC gives the other two. In [5, Theorem 3(b)] the full round geometry has bounded scalar polynomial curvature invariants by the bounded curvature blocks, and both $\int H^2dt/a$ and $\int dt/a^3$ are finite by the scale floor and finite $L$. That convergence criterion alone does not supply the strict sign.

The mechanism is visible in (4). Since $\dot W/a$ vanishes at the ends, integration gives $\int N\,dt/a=-2\int YF\,dt/a\geq0$. In contrast (13) says $\int Y\,dt/a>0$. In particular $Y$ must change sign: a pointwise argument based on $Y$ having one sign could not produce these examples.

**Chart versus extension.** Other null geodesics starting near the omitted equator reach it in finite affine time. A fixed spatial point at round distance $h_{\rm cut}$ from the equator at conformal times $\pm2h_{\rm cut}$ (choose $2h_{\rm cut}<L/2$) bounds a diamond containing a sequence at time zero tending to the missing equator along the normal arc. Thus the chart is neither complete nor globally hyperbolic. No cut is needed for the tensor signs: by homogeneity they hold on the entire $\mathbb R\times S^3$. There every conformal-time slice is Cauchy, since a causal curve ending at an interior time has a spatial limit by the speed bound and can be extended. Along **any** affine geodesic, $E=a^2|dZ/d\ell|_\gamma$ is constant and $(dt/d\ell)^2=E^2/a^2-g(k,k)$. The floor on $a$ bounds both velocities, even for spacelike geodesics. At a finite endpoint the phase point stays in a compact set, so the smooth geodesic equation continues it. The full smooth time-oriented spacetime is therefore also $C^0$-inextendible by [14, Theorem 1] (global hyperbolicity **and** timelike completeness). This is not a statement about the hemisphere or about a single global conformal chart.

**Why the half-floor matters (analytical).** The [synthesis, §4.3, (28)–(29)](frw-anec-classification.md) gives a stronger comparison than the five failed tests. Let $a>0$ be smooth on all cosmic time with full unit round slices, $\alpha<0$, $C_\star=2\beta+4\alpha>0$, $N\ge0$ and $F\ge1/2$ everywhere. A null line requires $L\le\pi$: its spatial projection traverses the conformal strip, and an arc longer than $\pi$ admits a timelike shortcut. Under these assumptions **only closed de Sitter is possible**, without imposing regularity at conformal infinity.

Indeed $2|\alpha|Y\ge C_\star X-1/2$. If strict excess $C_\star X>1/2$ occurs, orient time so $H\ge0$ there. The inequalities $\dot H=Y+v^2>0$, $\dot X=2HY\ge0$ preserve the excess, forcing at least linear growth of $H$, then $\dot H\ge C_\star H^2/(4|\alpha|)$, impossible on a half-line. Thus $S_X=\sup X\le1/(2C_\star)$. Center conformal time on the strip, let $v=1/a$, $v'=dv/d\eta=-H$ and $T_\eta=\tan\eta$. Bounded $v'$ gives endpoint limits of $v$, both zero since $\int d\eta/v$ diverges at either end. For $m_X>\sqrt{S_X}$, $\arcsin(v/m_X)$ is 1-Lipschitz by $(v')^2+v^2=X$. Measuring from the nearer end and taking $m_X\downarrow\sqrt{S_X}$ yields $v^2\sec^2\eta\le S_X$. Hence
$$
\Xi=(v'-vT_\eta)^2+2v^2T_\eta^2+6v^2
\le2X+4v^2\sec^2\eta\le6S_X.
$$
Set $r_{\rm cl}=v^2Y'-4vv'Y=v\dot W$ and
$$
\mathscr L=2\alpha r_{\rm cl}+2v(v'+vT_\eta)
-2C_\star\left[v(v')^3/3+v^3v'+(T_\eta^3/3+T_\eta)v^4\right].
$$
Differentiate using $Y=-v(v''+v)$, $r_{\rm cl}'=\ddot W-H\dot W$ and (4):
$$
\mathscr L'=N+\tfrac23(3-C_\star\Xi)(v'+vT_\eta)^2+4|\alpha|Y^2\ge4|\alpha|Y^2.
$$
This uses the **nonstrict** bound $C_\star\Xi\le3$. Since $v',vT_\eta$ are bounded, $\mathscr L=2\alpha r_{\rm cl}+O(v)$. If $\mathscr L<0$ anywhere, monotonicity gives $r_{\rm cl}\ge c_0>0$ near the left end. Integrate $(Y/v^4)'=r_{\rm cl}/v^6$ from $\eta$ there to a fixed nearby interior point. Take the first conformal length $v(\eta)/(2\sqrt{S_X})$: $0<S_X<\infty$, the length tends to zero so the segment fits, and $|v'|\le\sqrt{S_X}$ gives $v\le3v(\eta)/2$ throughout it. Thus $Y(\eta)\le O(v^4)-c_1/v$ for some $c_1>0$, contradicting $Y\ge-1/(4|\alpha|)$. Time reflection reverses $\mathscr L$ and excludes positive values too. Thus $Y=0$, and the two zero ends force $L=\pi$, $v=v_0\cos\eta$ and $\mathcal I=0$. This argument does not establish a general half-floor theorem on arbitrary charts, static walls, or at $C_\star\le0$.

## 6. How far the construction goes

### 6.1. Beyond the finite table (computer-assisted, not a Lean root)

Together §§4–5 give $7\le r\le28$, with $F\ge1/500$ and in fact the stronger bounds in §4.4. A fixed dimensionless shape cannot suffice for $r\to\infty$. Otherwise either $B$ has a bounded subsequence, giving in the limit $A=0$, $F\ge0$, $-2YF\ge0$, or along a subsequence $B\to\infty$, giving $F/B\to-2\bar X<0$. In the first case (13) forces a nonempty open set $Y>0$ where $1-2B\bar X=0$. Constancy of $X$ there in end units forces $H=0$ by $\dot X=2HY$, contradicting $Y=-a^{-2}$. This also rules out a finite list of fixed shapes.

For contrast the [large-ratio family, §1](../anec/round2/afgap.md) varies the shape. In (5)–(9) replace the interpolation by
$$
0<u\le37/2000,\quad A=-u,\quad B=(1+11u/5-57u^2/4)/2,\quad
c^2=u/|\alpha|,\quad K=1,\quad q=1+u\,q_a+u^2q_b.
$$
Ascending coefficients of $2000q_a$ and $100q_b$ are $(-7400,16180,-2174,-1880,389)$ and $(-415,668,5020,-2246,-4027)$. Their unscaled means in (7) are $-77617/256000,-193/12800$, so $L<\pi$. The strictly decreasing $B/u$ covers $[16573167/592000,\infty)$, overlapping Table 1.

For a reproducible bivariate check, remove the exact factors first. For each polynomial $p_{\rm test}$ below of $u$-degree $d_u$, form for every $0\le i\le d_u$
$$
\sum_{j=0}^i \frac{\binom{i}{j}}{\binom{d_u}{j}}
 (37/2000)^j [u^j]p_{\rm test}(u,x).
$$
Apply §4.4's strict test in $x$ to these polynomials. The following depths suffice (degrees are in $u,x$):

| $p_{\rm test}$ | degrees | depth |
|:--|:--|--:|
| $q$ | $2,4$ | 0 |
| $P_F/u$ | $9,17$ | 0 |
| $P_\rho,\ P_\rho-(1-x)P_N$ | $18,34$ | 0 |
| $P_N/u^2$ | $16,33$ | 4 |
| $11q^2\pm Y_0/u$ | $7,17$ | 0 |

Thus $f>F>0$ and $0<N<\rho$ at finite time, with the same line proof and residual DEC.

**Sharp coupling floor for each member.** At $x=1$, $\bar X=1$, $\bar Y=0$, so $F_\infty=1+4u-2B=u(9/5+57u/4)$. To locate the infimum, not just prove positivity, form
$$
G_*=\frac{P_F-F_\infty q^2}{u(1-x)}.
$$
The numerator vanishes identically at $u=0$ (then $\bar X=1$) and at $x=1$. After exact division the bidegree is $(9,16)$. Apply the displayed $u$ transform with degree 9, then §4.4's normalized transform with degree 16 in $x$, **without splitting**. The minimum of the $10\cdot17$ coefficients is at indices $(9,16)$:
$$
\frac{4960602824518294153646926749}{3276800000000000000000000000}>\frac32.
$$
An alternative reproduction uses $j_q=q-2(1-x)dq/dx$, $X_0=xj_q^2+(1-x)q^4$ and $Y_0=(1-x)[qj_q+2x(q\,dj_q/dx-j_q\,dq/dx)-q^4]$. Interpolate $[(4u-2B)(X_0-q^2)+2uY_0]/[u(1-x)]$ at $u=1,\ldots,10$ and $x=0,-1,\ldots,-16$ before transforming; those nodes are for polynomial arithmetic only. Thus $F-F_\infty=u(1-x)G_*/q^2>0$ at finite time. The exact infimum $F_\infty$ is approached in both tails but never attained. Since $r=B/u$, $r\inf F\to9/10$; there is no common floor as $r\to\infty$.

Moreover $\mathcal B\ge3B>3/2$ from the ends. The same $u$-coefficient test without splitting gives $Y_1/u>26Q^3$ at $T=2/5$, $Y_2/u>108Q^4$ at $T=0$. Since $\|\bar Y\|_\infty\le11u$, $D_1>26\sqrt B/11$, $D_2>108B/11$. Slow variation in $|\alpha|$ units alone would miss the active scale: $Y/c^2$ is $u$ times a smooth function with nonzero leading profile (central value $-8.78$ after division by $u$), so the two $|\alpha|$-scaled diagnostics tend to zero. This family also fails both joint tests. The coverage $r\ge7$ is sufficient, not a threshold or a general classification below seven.

**Where the floor is lost.** Let $u_*>0$ solve $9u_*/5+57u_*^2/4=1/500$. The floor increases strictly in $u$, while $(B/u)'=-1/(2u^2)-57/8<0$. Thus on this family, including its sign reversal in Appendix A, $F\ge1/500$ holds exactly up to and including
$$
r_*=2+\frac{499}{1000u_*},\qquad 455.016<r_*<455.017.
$$
Indeed $1+4u_*-2B=1/500$; substitution of $499/[1000(r-2)]$ into the floor polynomial gives values above and below $1/500$ at the two displayed rational endpoints. Together with the five finite rows this supplies the floor throughout $[7,r_*]$ for either sign choice. Its loss beyond $r_*$ is not a nonexistence theorem.

### 6.2. Residual matter and energy conditions

There is more than a formal subtraction for these backgrounds. In gravitational units reconstruct a minimally coupled canonical scalar separately for each profile:
$$
\partial_\perp\varphi=\sqrt N,\qquad
V(\varphi)=\rho-N/2\quad\text{(closed)},\qquad
V(\varphi)=-(\rho-N/2)\quad\text{(mirror)}.
$$
The stress $\nabla_a\varphi\nabla_b\varphi-g_{ab}[(\nabla\varphi)^2/2+V]$ then equals the residual in (4) or (15). Strict $N>0$ at finite points makes $\varphi$ monotone, so $V$ is single-valued; divergence gives $(\Box\varphi-V_{,\varphi})\nabla_b\varphi=0$, hence the scalar equation. At either end put $h_{\rm end}=\sqrt{1-x}$. Then $N/c^2=h_{\rm end}^2 P_N/q^4$ with the quotient analytic in $h_{\rm end}^2$ and strictly positive at zero. Since $|\partial_\perp h_{\rm end}|=c h_{\rm end}\sqrt{1-h_{\rm end}^2}$, $d\varphi/dh_{\rm end}$ is regular and nonzero there. The field has finite limits, and the potential extends analytically past each. This is reconstruction, not a single preassigned potential for all ratios or a stability theorem.

For example, writing $\kappa_{\rm end}=P_N(1)/q(1)^4>0$, conservation gives $\rho=\rho_\infty+3c^2\kappa_{\rm end}h_{\rm end}^2/2+O(h_{\rm end}^4)$, while $(\varphi-\varphi_\infty)^2=\kappa_{\rm end}h_{\rm end}^2+O(h_{\rm end}^4)$. Thus $V_{,\varphi\varphi}$ tends to $2c^2$ in the closed model and $-2c^2$ in the mirror.

**Table 3.** Global pointwise conditions for the specified split, including the natural extensions and the varying family on both signs. “No” means fails somewhere. Scalar rows refer to the **original** split. Equality at the radiation ceiling asserts energy conditions only (§6.5).

| Geometry and tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Closed residual or its reconstructed scalar | yes | yes | yes | no |
| Static residual or its reconstructed scalar | yes | no | no | yes |
| Either total $G=S$ | no | no | no | no |
| Either specified $T^Q$ | no | no | no | no |
| Positive radiation alone (§6.4) | yes | yes | yes | yes |
| Closed residual after transfer, $0\le C_r\le C_{r,\max}$ | yes | yes | yes | no |
| Closed residual after transfer, $C_r>C_{r,\max}$ | no | no | no | no |
| Enlarged closed model term, $0\le C_r\le C_{r,\max}$ | no | no | no | no |
| Independent, unspecified quantum state | unknown | unknown | unknown | unknown |

The total has a negative null contraction somewhere by (13), and there $T^Q_{kk}\le G_{kk}<0$. Each of the other three conditions implies NEC by continuity. Closed SEC fails by the negative tail limit of $\rho+3p$; the mirror signs follow from (15).

### 6.3. Free fields, finite subtraction and scales

Take $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, and multiply physical stresses by $8\pi G_{\rm N}$. For real conformal scalars, Dirac fermions and Maxwell vectors in numbers $n_s,n_D,n_v$, [7, (3.4)–(3.9)], [4, (2.13), (4.1)–(4.3)] and [11, (2.3)–(2.9)] give
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+6n_D+\nu n_v,\ n_s+11n_D+62n_v)+(\Delta\alpha,0).
$$
A Majorana fermion counts as half a Dirac field. The vector coefficient is $-18$ in [7], $+12$ in [4]; [11, after (2.8)] contrasts point splitting or zeta regularization with dimensional regularization. For an addition $\lambda\int\sqrt{-g}R^2$ to the matter effective action and $T_{ab}=-2(\delta S_{\rm matter}/\delta g^{ab})/\sqrt{-g}$, (1) and [4, (2.13a)] give $\Delta T_{ab}=2\lambda H^{(1)}_{ab}$ before gravitational rescaling, hence $\Delta\alpha=-12(8\pi G_{\rm N})\lambda$. Changing this subtraction cannot reverse $\beta$.

For $(12,0,1)$ without a further shift the pairs in the displayed units are $(-6,74)$ and $(24,74)$. The first gives $r=37/3$; the second is outside Theorem 1 unless shifted, for example by $-30$ units ($\lambda=1/(1152\pi^2)$). For $m_{\rm copies}$ copies in the first prescription, $u=2044287/98150000$ by (5), so
$$
 c^2\ell_P^2=60\pi u/m_{\rm copies}\simeq3.926/m_{\rm copies},\qquad
 R(0)\ell_P^2=6[2.64+(1000/680)^2]c^2\ell_P^2\simeq113.13/m_{\rm copies}.
$$
One copy gives $a(0)\simeq0.3432\ell_P$ and trans-Planckian scalar curvature on this measure. Replication lowers the curvature in Planck units, not any of the dimensionless obstructions above. Neither prescription with nonnegative multiplicities gives the mirror's $\beta<0$. In [18, pp. 438–439, (1)–(4)] the photon weights are $k_2=62,k_3=-18$ with signature $(+---)$; that perturbation calculation includes nonlocal vacuum polarization, not a stability result for (6). A change of prescription compensated by the opposite renormalized gravitational shift keeps the effective pair fixed. An uncompensated action change instead changes (1).

**Perturbative selection versus the exact law.** Simon [15, p. 3730, §§V–VI] distinguishes quantum origin from the separate requirement of genuinely small corrections. In [16, pp. 3314–15, (26)–(29), §V] the first-order constraint (28) about **flat space with vacuum matter** removes the extra terms in the linearized action, leaving nonnegative quadratic energy. The text after (29) distinguishes nonzero cosmological constant. Neither that argument nor the first-order radiation-plus-$\Lambda$ substitutions of Parker and Simon [12, (3.5)–(3.11), dividing by $\dot a$ at (3.8)] are imposed in (4), which retains all derivatives even at a turn.

The closer comparison is Simon's particle-free, homogeneous, isotropic calculation [17, pp. 1954–55, (6)–(10); pp. 1957–58, (32)–(38)]. With his coefficients subscripted by S, the two brackets in his (9) are $2H\dot W-YW$ and $X^2$ for unit closed curvature. Comparing **only that Friedmann equation** with $\rho/3=\Lambda/3$ in (4) gives $\alpha=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta=-\gamma_{\rm S}$. At $\Lambda=0$ his unreduced (10) has $X=1/\beta$, $Y=0$. His perturbatively expandable matterless branch instead uses $\widetilde\Lambda=\Lambda(1-\gamma_{\rm S}\Lambda/3)$ to first order and the closed cosh in (38). Neither branch is our reconstructed residual. There is no control here of omitted corrections or semiclassical applicability [1].

The leading constraint and its derivatives alone do not select this cosh branch. In unit-radius units, $a\equiv1$, spatial curvature $+1$, $\Lambda=3$ satisfy [17, (32)] and its differentiated versions (33)–(34), yet $2H\dot W-YW=1$, not zero. The static metric fails the leading spatial equation ($G_{ij}+\Lambda g_{ij}=2g_{ij}$). This checks the limitation of differentiating a constraint at zero expansion, not a new vacuum solution. Similarly, in the flat radiation illustration [12, v1 (3.12)–(3.14)], substitution of (3.13) leaves a **minus** before $\tilde\alpha_3/\tilde a_0^6$ in the first-order equation, versus the displayed plus. We use neither sign as a premise; the journal printing is unchecked.

The Friedmann comparison is **not** a tensor or action dictionary. On the off-shell unit static cylinder, $R=6$, $R_{ab}R^{ab}=12$, $R_{tt}=0$ and curvature derivatives vanish. The three printed tensors [17, (3)–(5)] then have time components $-18,-6,+3$. Thus (6)–(7) divided by three give $1-\Lambda/3-6\alpha_{\rm S}-2\beta_{\rm S}+\gamma_{\rm S}$ on the left, whereas (9) gives $-6\beta_{\rm S}$ in place of $-2\beta_{\rm S}$. Separately, tracing the second tensor as printed in [17, (4)] and [12, v1 (2.4)] with a single $-R^{cd}R_{cadb}$ yields $R_{ab}R^{ab}-2\Box R$, not the $-2\Box R$ required by the one-third relation stated after [12, (2.4)]. These are checks of displayed expressions, not a proposed correction or inference about which normalization was used in a calculation. We do not rely on either second tensor.

### 6.4. Vacuum normalization is not an extra radiation budget

A trace match leaves a traceless state term [7, (3.2)]. In the homogeneous isotropic conserved class the difference at fixed trace has pressure one third its density, hence density $C_r/a^4$ by conservation. There is a specific **tensor** comparison: [4, (4.1)–(4.3)] writes closed Robertson–Walker stress as conformal vacuum plus radiation. With their signs converted and zero *extra* radiation, the vacuum formula is (1) in their prescription; a finite shift must transform the whole tensor.

On the Einstein static universe $Y=-X=-a^{-2}$ and (4) gives $T^Q_{tt}=3(\alpha+\beta)/a^4$. In units $\ell_P^2/(360\pi a^4)$ the scalar and Majorana entries are $6,51/2$; the vector gives $132$ versus $222$. The difference $90$ is precisely the local shift; comparing to a fixed $132$ in the second prescription would create a spurious $-90$ radiation offset. A consistent counterterm changes both sides of a vacuum comparison. Neither a separately added Casimir energy nor a universal choice of integration constant follows from the trace. In [11, (2.15)–(2.16) and following text] the vacuum constant equals half **their** dimensionless counterterm parameter; this is not an extra $C_r$. Their (2.27)–(2.28) give closed de Sitter, with $Y=0$, $L=\pi$. We do not establish a globally Hadamard realization with these subtractions on the sphere, its restriction to the chart or boundary data on the static sector.

In particular, Parker and Simon [12, v1 p. 13, immediately after (3.5)] include a nonlocal order-$\hbar$ Casimir contribution in their reference radiation density $\rho_0$ for closed curvature. Their $\rho_0$ cannot simply be identified with the extra radiation in [4, (4.1)]. Without matching both state and subtraction, neither set it to zero by that identification nor add a second vacuum contribution to (1).

For a **changed split** at fixed closed metric move positive radiation from the residual to the model. This is not a term in (1). The new residual has density $\rho-C_r/a^4$ and null sum $N-4C_r/(3a^4)$. The transferred radiation by itself satisfies all four conditions. The old $\rho\ge N$ ensures residual WEC and DEC as long as NEC survives; SEC still fails in the tails. The exact NEC limit is
$$
C_{r,\max}=\tfrac34\inf a^4N,\qquad
\delta_*=\frac{C_{r,\max}}{\beta}
=\inf_{0\le x<1}\frac{3K^4 P_N}{4B(1-x)q^8}.
$$
The quotient diverges at the tails, so each fixed profile has a positive interior-in-time tolerance. The variable family of §6.1 has $\delta_*=O(u^2)$ already by evaluating at zero, so no fixed positive fraction works throughout it.

**Table 4.** Endpoint tolerances, not extrema over interpolants. Each entry $j$ brackets $10^6\delta_*$ strictly between $j$ and $j+1$. The last columns give rational upper-test locations and sufficient depths for the lower test, in left/right order.

| Recipe | Left $j$ | Right $j$ | $x$ | Depth |
|:--|--:|--:|:--|:--|
| $10$–$14$ | 4799 | 5092 | $0,0$ | 2, 1 |
| $14$–$20$ | 8527 | 7070 | $117/1024,0$ | 7, 0 |
| $20$–$28$ | 8111 | 5996 | $83/1024,0$ | 6, 0 |
| $7$–$17/2$ | 3653 | 3627 | $0,0$ | 3, 1 |
| $17/2$–$10$ | 5570 | 6018 | $0,0$ | 2, 0 |

Apply the strict §4.4 check to $3\cdot10^6 K^4 P_N-4jB(1-x)q^8$; at $j+1$ it is negative at the displayed $x$. Thus at the **ten endpoints** $.00080<C_{r,\max}c^2<.002854$ and $.36\%<\delta_*<.853\%$. At fixed fraction this polynomial is affine in $(A,B)$. Consequently **0.4% preserves NEC on every interpolant of four recipes**, whereas **0.39% breaks it throughout the $K=616$ recipe** (both ends fail at $x=0$). In particular the two choices at $17/2$ differ. Do not interpolate the critical fractions themselves: for $K=760$, $\theta=1/2$, $r=30773/1873$, the same test passes at $j=8769$ with depth 6 and fails at $8770$ at $x=1093/10000$. This interior tolerance exceeds **all ten** endpoint values.

**Over all five interpolations (computer-assisted).** At fixed $x$ the pointwise ceiling in parts per million is the affine combination of the endpoint ceilings with right weight $w_{\rm mix}=\theta B_1/B$, not $\theta$. Taking the infimum over $x$ gives a concave function of this weight, not necessarily maximized at an endpoint. The maxima and minima exist: the pole at $1$ is uniform on each compact row by §4.4, so one can minimize over a common compact subinterval.

* The **maximum** of $10^6\delta_*$ lies strictly between $8875$ and $8876$. For the lower bound take $K=760$, $w_{\rm mix}=7381/10000$, i.e. $r=1400000/77857$. Divide the two endpoint test polynomials for $j=8875$ by their respective $B_i$, mix with this weight and use depth 7. For the upper bound the pointwise ceiling at $x=2113/20000$ increases with $w_{\rm mix}$, while that at $x=0$ decreases. Both are below $8876$ at the stated weight by substitution, so the first bounds the left part of the interval and the second the right. For the other rows test both endpoints at $x=0$ except $K=821$, where $83/1024$ works.
* In the **absolute dimensionless** normalization, $10^9 C_{r,\max}c^2$ has minimum in $(804467,804468)$ and maximum in $(2853624,2853625)$. Replace $10^6$ by $10^9$ and $B$ by 1 in the test (not in $P_N$), and use the original $\theta$. The lower check at $804467$ takes depth 3 for all endpoints; $804468$ fails at the right center of $K=616$. The left end of $K=821$ passes $2853624$ at depth 12. For the global upper check use $2853625$ and $x=0,2113/20000,203331/2500000,0,0$ respectively on both ends in Table 4 order.

These enclosures are for the five recipes only. They test NEC; the additional sign $p-C_r/(3a^4)\le0$ gives DEC up to the same threshold. Above it the residual fails all four conditions. While NEC holds the enlarged model term still fails all four, since its null contraction is negative wherever the total one is. These are algebraic margins, not energies inferred for any state.

**Changing shape (§6.1).** Let $J_{\rm rad}(x)=\tfrac34[u^2]P_N(u,x)$. Then $3P_N/(4u^2q^8)$ converges uniformly to $J_{\rm rad}$, with $J_{\rm rad}(1)=654003/10000>0$. After division by $1-x$ the minimizers stay away from $1$ by comparison with the bounded center value. Therefore
$$
.164904282<\lim_{u\downarrow0}\frac{C_{r,\max}c^2}{u^2}
=\min_{0\le x<1}\frac{J_{\rm rad}(x)}{1-x}<.164904283 .
$$
Use §4.4 at depth 18 on $10^9J_{\rm rad}-164904282(1-x)$ and test the next integer at $1618989/12500000$. The limit of $\delta_*/u^2$ is **twice** this value because $B\to1/2$. The asymptote is not a finite-$u$ bound.

### 6.5. Saturating an energy inequality versus realizing a scalar

At every strictly subcritical transfer the new null sum is positive and its leading tail is unchanged: $a^{-4}=O((1-x)^2)$ for fixed profile. Section 6.2 therefore reconstructs a scalar with a new potential. At equality let $g_N=a^4N$, $n_*=a^{-4}(g_N-\min g_N)$. A homogeneous, minimally coupled canonical scalar with a smooth single-valued potential and no exchange must satisfy
$$
n_*=\dot\varphi^2,\qquad \ddot\varphi+3H\dot\varphi+V_{,\varphi}=0.
$$
At a nondegenerate minimum in time, $\dot\varphi=0$, $\ddot\varphi\ne0$ and differentiation gives $\dddot\varphi=-3H\ddot\varphi$. Thus
$$
-9H=\frac{\dddot n_*}{\ddot n_*}
=\frac{\dddot g_N}{\ddot g_N}-12H .
$$
Conservation multiplied out at a turn does **not** by itself imply this condition.

Here is a rational test, including the [corrected exclusion and turn calculation](../../logs/20261228T220002Z.md#which-radiation-transfer-is-optimal) and [independent interval controls](positive-coupling.review7.md#4-radiation-manuscript-results-versus-external-leads). Put $\mathsf z=1-x$, $P_{\rm den}=\mathsf z q^8$, $M_{\rm rad}=750000K^4P_N/B$ and $T_{\rm ppm}=M_{\rm rad}/P_{\rm den}=750000g_N/\beta$. Subscripts $x$ denote differentiation. Define
$$
\begin{aligned}
D_{\rm rad}&=\mathsf z q M_{{\rm rad},x}+(q-8\mathsf z q_x)M_{\rm rad},&
T_{{\rm ppm},x}&=D_{\rm rad}/(\mathsf z^2 q^9),\\
J_{\rm turn}&=2x\mathsf z q D_{{\rm rad},xx}
 +[(3-4x)q-30x\mathsf z q_x]D_{{\rm rad},x}.
\end{aligned}
$$
At a nondegenerate stationary point in $0<x<1$, $g_{N,xxx}/g_{N,xx}=D_{{\rm rad},xx}/D_{{\rm rad},x}+4/\mathsf z-18q_x/q$. Using $\dot x=2c\sqrt x\,\mathsf z$ on the future half and $H=c\sqrt x(1-2\mathsf z q_x/q)$, the necessary condition $\dddot g_N/\ddot g_N=3H$ becomes $J_{\rm turn}=0$.

* **Off-center controls.** Take respectively $K=760$ left, $821$ left and $760$ at $\theta=1/2$. For $x_0=117/1024,83/1024,1093/10000$ respectively, restrict to $[x_0-.002,x_0+.002]$. On its two exterior intervals in $[0,1]$ the polynomial $M_{\rm rad}(x)P_{\rm den}(x_0)-M_{\rm rad}(x_0)P_{\rm den}(x)$ is strictly positive by §4.4 with depth 8. On the indicated interval $D_{{\rm rad},x},J_{\rm turn}>0$ without splitting. Thus a global minimum lies strictly inside, is nondegenerate and obstructs the scalar even though DEC holds.
* **Center controls.** At the other eight endpoints use the same comparison with $x_0=0$, divide exactly by $x$, and test strictly on $[0,1]$ to depth 3. The center alone minimizes and $n_*=t^2$ times a positive even analytic function near zero. Choose the odd signed square root as velocity. The field and potential along the trajectory are even, analytic in $t^2$ and the field has nonzero derivative in $t^2$ there. Invert locally in $t^2$, then use monotonicity on $t>0$ and reflection. The scalar equation extends through zero by continuity and the tails work as before. Thus equality is not universally obstructed.

**Which case controls the optimum?** For $K=760$, $1/r=(1-w_{\rm mix})/14+w_{\rm mix}/20$. At weights $.737,.739$ the respective point tests at $2113/20000,0$ are below 8875. Their slopes and §6.4 confine every maximizer to this weight window. Set $I_x=[.10,.11]$. At both window ends the following strict tests pass after affine restriction to each indicated interval, with no subdivision:

1. $D_{\rm rad}>0$ on $[0,.01]$; $M_{\rm rad}-8876P_{\rm den}>0$ on $[.01,.10]$ and $[.11,1]$. The stronger **8876**, not 8875, excludes a third controlling minimum.
2. On $I_x$, $D_{{\rm rad},x},J_{\rm turn},\partial_{w_{\rm mix}}M_{\rm rad}>0$ and $D_{\rm rad}(.10)<0<D_{\rm rad}(.11)$.

These inequalities persist by affinity. Only the decreasing center value and the strictly increasing minimum on $I_x$ can control the optimum (the positive weight slope is uniform there). Both are continuous. To bracket their crossing use the center comparison polynomial above **without** dividing by $x$: at weight $.738137691947$ it is negative at $.10562681$; at $.738137691948$ it is positive throughout $I_x$ by depth 14. This proves uniqueness within the five recipes. Substituting the weight bounds into the center value and ratio gives
$$
17.981945531<r<17.981945532,\qquad
8875.34147136<10^6\max\delta_*<8875.34147138 .
$$
The simultaneous off-center minimum violates the scalar condition. The best fraction for this scalar class is therefore the **same supremum but not a maximum**. This argument does not exclude interacting or noncanonical sources.

**Conditional normalization check.** Consider only the [scalar-only comparison](../../logs/20261228T230002Z.md#L86-L100), not the scalar/vector list in §6.3. Assume $n_s$ conformal scalars with $\beta=n_sG_{\rm N}/(360\pi)$, a box shift tuned to $-\beta/r$, a reference giving exactly (1), and one unit of additional energy in total on the unit cylinder. Uniform distribution over its volume $2\pi^2$ and traceless conserved transport give $C_r=8\pi G_{\rm N}/(2\pi^2)$, hence $C_r/\beta=1440/n_s$. The optimum above places the first admissible integer at $162248$. At this count the feasible weights in row 760 form a closed interval by affinity. An exact enclosure is
$$
[.738036404,.738143418]\subseteq I_{\rm mix}\subset(.738036403,.738143419).
$$
Test $n_s M_{\rm rad}-1440\cdot10^6P_{\rm den}$ at the two inner weights using strict depths 17 and 8. At the left outer weight and zero weight it is negative at $13845/131072$; at the right outer weight and unit weight it is negative at zero. These tests concern the **assumed increment**, not a lower quantum of expectation value or proof of a reference state. Tuning the ratio changes the effective law; no fixed field theory is optimized here.

### 6.6. Separating a field contribution at fixed coefficients

A different comparison, [the synthesis physics report, §2](frw-anec-classification.review8.md#2-new-findings-on-these-bytes), keeps the geometry and effective law fixed for each example and adds **no** radiation. Assign $Q_q=T^Q[a_q,\beta]$ to the field, leaving $T^Q-Q_q$ as a local curvature term. The residual plus field is $\mathcal M=S_{\rm cl}+Q_q$, not generally $G$. Write $\mathcal I[A_{\rm tens}]$ for (13)'s affine integral with tensor $A_{\rm tens}$. Since $\dot W/a$ vanishes at both ends, (4) gives
$$
\mathcal I[\mathcal M]=\int[-2+4(\alpha-a_q)W]Y\,d\eta,\qquad
\mathcal I[Q_q]=-4\int(a_q W+\beta X)Y\,d\eta .
$$
For these short regular profiles the coefficient of $\beta$ in §5's $\mathscr L'$ identity integrates to zero (the primitive vanishes at both ends), giving $\int XY\,d\eta=\int\Xi(v'+vT_\eta)^2d\eta/3\ge0$. Thus $\int WY\,d\eta>0$ since $Y\not\equiv0$. If $a_q\ge\alpha$, then $\mathcal I[\mathcal M]\le\mathcal I[G]<0$ and $\mathcal I[Q_q]<0$ by residual NEC. Both fail all four conditions.

On the other side take $a_q/\beta=-9/31$ (Maxwell, $-18$), $\alpha/\beta=-1/10$. At the same dimensional $\beta>0$ choose **different** rates $B=\beta c^2=.2631,.2212$ on $K=680,615$ respectively. The following intervals are for $\mathcal I/(\pi c^2)$:

| $K$ | $\mathcal M$ | $Q_q$ |
|:--|:--|:--|
| 680 | $(.00130,.00131)$ | $(-.01588,-.01587)$ |
| 615 | $(-.00794,-.00793)$ | $(-.02953,-.02952)$ |

To reproduce, set $T=\sin z$, $d\eta=q\,dz/K$. The two mean integrands are $P_{\rm int}/(Kq^3)$ with respective numerators
$$
[-2q^2+4(A-a_qc^2)W_0]Y_0,\qquad -4(a_qc^2 W_0+B X_0)Y_0 .
$$
Bound their magnitudes by 100 using §4.4 on $100Kq^3\pm P_{\rm int}$ (depth 8 suffices). Replace $1/q$ in the cube by $\sum_{j=0}^{127}(1-q/551)^j/551$. The multiplier on the true integrand is $(1-(1-q/551)^{128})^3$; $100\le q\le1001$ bounds the mean error by $400(451/551)^{128}<3\cdot10^{-9}$. Use (7)'s moments on the resulting polynomial and widen by this error. At the center the null coefficient of $\mathcal M$ divided by $c^2$ is
$$
N(0)/c^2-4Y_0(0)(a_qc^2 W_0(0)+B X_0(0))/q(0)^4
-2a_qc^2 W_2(0)/q(0)^4,
$$
between $-.73$ and $-.68$ in both cases by substitution. Hence even the positive **average** gives no pointwise NEC: $\mathcal M,Q_q$ both fail NEC, WEC, DEC and SEC on both rows. The difference $T^Q-Q_q$ also fails all four: its null coefficient is the negative of the residual box correction, which changes sign between $x=0$ and $1/2$ by (8) with shape fixed (take the coefficient of $A$). These are signed tensor comparisons, not a Maxwell state construction or a change of the total sign.

## 7. Formal statements, provenance and limits

The [public source snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) contains the following projects. Links give the frozen statement, proof and exported local receipts; numbers are plain / paranoid, accepted with recorded exit 0. Declaration names below are in `MasterConjecture`. Each pair of SHA-256 values is for `Challenge.lean` then `src/Main.lean`. The `sorry` in each frozen statement marks a specification; it is not proof evidence.

* [Closed statement](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) · [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) · [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json): `effective_coupling_wide`, Theorem 1.
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  ```
* [Static statement](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) · [Main 8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) · [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json): `effective_coupling_static_wide`, Theorem 2.
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  ```
* [Bridge statement](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) · [Main 573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) · [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json): `effective_coupling_wide2`, clauses 1–3 and 4–5 respectively give the same closed and static negations on $[7,10]$ with the corresponding signs.
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  ```

The common definitions at lines 19–64 implement (1); 103–134 and 187–191 require an all-real affine geodesic, nowhere-zero null velocity, absolutely continuous timelike competition and integrability of the **total** contraction. Lines 158–182 and 199–237 impose the smooth chart with $g^{00}<0$, all components of the equation, one smooth conformal representation, conservation and the stated causal/null inequalities. Lines 245–262 use the formula (2), not an eigenvalue-multiplicity gloss. `A_F` is pointwise; the stronger conjunct adds pointwise $f>0$. Neither flat FRW nor a prescribed radiation split is assumed. The negations do not quantify an FRW classification or assert a numerical floor, DEC, static WEC failure, extensions, reconstructed fields, state, stability or the infinite interval of §6.1.

**Coordinate dictionary (analytical).** The closed [metric](../proofs/anec-effective-coupling-wide/src/Main.lean#L4475-L4477) and [bridge metric](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean#L291-L293) are diagonal, not the metric of §5 in the same variables. In their spatial coordinates $\xi_i$ put $\sigma_i=\operatorname{sech}\xi_i$, $\tau_i=\tanh\xi_i$. Then
$$
Z=(\sigma_1\sigma_2\sigma_3,\tau_1,\sigma_1\tau_2,\sigma_1\sigma_2\tau_3),
\qquad dZ\cdot dZ=\sum_{i=1}^3\left(\prod_{j\le i}\sigma_j^2\right)d\xi_i^2 .
$$
The diagonal weights follow by differentiating each nested unit circle, using $\sigma_i^2+\tau_i^2=1$. The map $y_i=Z_i/Z_0=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ is globally invertible, successively from $i=3$ down to 1. Thus [`gamH`](../proofs/anec-effective-coupling-wide/src/Main.lean#L5647-L5648) and its [bridge version](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean#L1463-L1464) with $\xi_1=\operatorname{arsinh}(\tan\eta)$, $\xi_2=\xi_3=0$ give exactly §5's line. Reflecting $Z_1$ gives the sign used in the synthesis's Table 4. The [static metric](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3066-L3067) and [`gamA`](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3882-L3883) use Appendix A's coordinates directly. The `qP` polynomials at closed Main 6167, 6850, 7507 and [W2PaDefs](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PaDefs.lean#L15-L16), [W2PbDefs](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PbDefs.lean#L15-L16) are $q(T^2)$, not $q(T)$.

**Evidence order.** In the [recorded chronology](positive-coupling.review5.md#6-formal-and-revision-audit), UTC, 11 December 2026: closed lock 23:51, submission 150 at 23:58, static lock 23:59. On 12 December: closed plain finish 00:02, bridge lock 00:06, closed paranoid 00:13, static failed attempt 152 at 00:22, submission 153 at 00:26, static finishes 00:30 and 01:21, bridge failed attempt 177 at 04:00, bridge finishes 07:11 and 09:29. Submissions 150 and 153 reportedly match their Main files. The [bridge history](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) differs: attempt 177 is an 8,122-line monolith with digest `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`. Comparator receipts 155 and 161 instead bind the **603-line split Main**, importing a chain of 27 `W2` modules. The [contemporaneous account](../anec/round2/feff4.md#L60-L63) reports that the split build passed but the separate submission-stage declaration audit timed out at 300 seconds. There was **no accepted submission record or axiom list from that step**. The historical audit is not publicly replayable; the comparator acceptances are separate evidence.

At the pinned snapshot the public files (9, 9 and 36) include 48 inputs matching the respective `SHA256SUMS` and receipt maps, including the split modules. The projects use `leanprover/lean4:v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` ([Lake pin](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolved revision](../proofs/anec-effective-coupling-wide/lake-manifest.json) and export HEAD), and the same eight resolved transitive revisions. The Mathlib `inputRev` tag `v4.35.0` differs from the requested commit and historical runs reportedly emitted a manifest warning. Each `comparator.json` ([closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json), [bridge](../proofs/anec-effective-coupling-wide2/comparator.json)) compares `Challenge` with `Main` for its one listed target, enables nanoda and permits `propext`, `Classical.choice`, `Quot.sound`. Plain records report nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. See [replay instructions and limitations](../proofs.md). These are public replay inputs and exported local records, not attestations of every historical import, cache or checker binary. No clean independent replay is claimed.

The [first report](positive-coupling.review.md) identifies `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6`, matched internally to the archived write payload, not a first public pin. [Reports 2](positive-coupling.review2.md), [3](positive-coupling.review3.md) and [4](positive-coupling.review4.md) concern `385fd920`. That digest occurs at the [original tree](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23). The [next revision](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and the proof snapshot above contain `1a361122`.

The [backfilled bridge record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) contains only 155 (receipt-file SHA-256 prefix `44f37203`). The [later record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) and pinned snapshot contain 155 and 161 (`f30924c6`), with the same 34 inputs. This is retrospective publication, not a second target, contemporaneous public challenge-first evidence or a complete edit history.

[Correctness 5](positive-coupling.review5.md) and [physics 6](positive-coupling.review6.md) address `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`; [correctness 7](positive-coupling.review7.md) and [physics 8](positive-coupling.review8.md) address v5 `5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c`, not this revision. None constitutes peer review. Independent clean replay and **human specialist review in quantum field theory on curved spacetime** remain outstanding.

The original equations in [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) and the [Parker–Simon journal version](https://doi.org/10.1103/PhysRevD.47.1339) remain unchecked. The later paper [18] and preprint [12] do not replace them. No exhaustive priority claim is made.

## Appendix A. The static mirror

Skenderis and Townsend [6, (2)–(4)] reverse normal signature, slice curvature and scalar potential. Grisa and Pujolàs [7, (2.2), §3.1 n. 6] include anti-de Sitter slices but exclude them from their horizon argument. Pujolàs [10, (2), (16), (18), (23)–(27), n. 6] treats subcritical walls with a Casimir term depending on boundary conditions and conformal width, without the finite $R^2$ term. Nakayama [9, (2), (13), (16)–(18)] uses flat slices and removes the $\Box R$ term. Here we keep that term, reverse **both** curvature coefficients and prescribe no boundary state. This is a sign-transfer test of the local law.

Take $\alpha>0$, $\beta<0$, $r=-\beta/\alpha\ge7$. Use (6) for the **opposite** pair $(-\alpha,-\beta)$, writing the profile as $b(s)$, and put

$$
g_s=ds^2+b(s)^2\widehat\gamma,\qquad
\widehat\gamma=d\omega^2+e^{-2\omega}(-d\tau^2+dz^2).
\tag{14}
$$

All four coordinates are real, ordered $(\tau,s,\omega,z)$, with $g_s^{00}=-e^{2\omega}/b^2$. The substitution $y=e^\omega$ gives $\widehat\gamma=y^{-2}(-d\tau^2+dy^2+dz^2)$ of sectional curvature $-1$. In this section $H,U,X,Y,W$ are formed from $b$ using $s$ in place of $t$. A subscript $c$ refers to the closed solution with coefficients $(-\alpha,-\beta)$ and the same profile. Use Table 1 for Theorem 2, §4.4 for the bridge and §6.1 for the [proposed varying mirror](../anec/round2/afgap.md#L32). The last transfer is analytical on computer-assisted profile inequalities, not part of the chart receipts.

### A.1. Curvature and residual stress

Now $\Gamma^s_{ij}=-H g_{s,ij}$ for slice indices, while $\Gamma^i_{sj}=H\delta^i_j$. With $\operatorname{Ric}(\widehat\gamma)=-2\widehat\gamma$ this gives

$$
R_{ss}=-3(X+Y),\qquad R_{ij}=-(3X+Y)g_{s,ij},\qquad
R_s=-6W,\qquad P_s=-\tfrac X2 g_s-Y\,ds\otimes ds.
$$

Here $R_s$ denotes scalar curvature. Both $R$ and the Schouten coefficient $\mu$ therefore change sign. Simultaneously reversing the couplings gives $f_s=f_c$ and $F_s=F_c$. Thus (11) applies on the finite rows; on the varying family $f_s>F_s>0$ with exactly the infimum and $1/500$ cutoff of §6.1. Both mixed Ricci eigenvalues reverse sign and the proper normal profiles coincide, so $\mathcal B,D_1,D_2$ are unchanged: neither joint cut is passed.

The static Einstein tensor has $G_{ss}=3X$. The $ss$ component of $H^{(1)}$ is $-6H\,dR_s/ds+R_s^2/2-2R_s R_{ss}$, the negative of the closed $tt$ component. The same reversal holds for $H^{(3)}_{ss}=3X^2$: the inverse metric in the normal direction changes sign, $R_{ss}$ stays fixed, and the squared Ricci norm is unchanged. Thus $S_{{\rm cl},ss}=\rho_c$. For a null vector $k$, $R_{kk}=-2Y(k^s)^2$ and

$$
\nabla^2 f_s(k,k)=(f_s''-H f_s')(k^s)^2,
$$

where the derivatives are in $s$. Indeed the slice Hessian is $H f_s' g_{s,ij}$ and the slice part of the null norm is $-(k^s)^2$. By (3), $S_{\rm cl}(k,k)=N_c(k^s)^2$. Slice isotropy then fixes the entire tensor:

$$
S_{\rm cl}=\rho_c\,ds^2-p_c\,b^2\widehat\gamma.
\tag{15}
$$

Its normal divergence is $\rho_c'+3H(\rho_c+p_c)=0$, and its tangential divergence vanishes by slice isotropy. This proves conservation and residual NEC. A unit timelike vector tangent to the slice measures energy density $p_c$, not $\rho_c$, while the principal pressures are $(\rho_c,-p_c,-p_c)$. Equation (4) gives $p_c\to-3c^2(1-B)<0$ in both tails: WEC and DEC fail. SEC reduces to $N_c\ge0$ and $\rho_c-p_c\ge0$, both true by §4.4 or §6.1. On the varying branch $N_c<\rho_c$ even gives $p_c<0$ everywhere. All these profiles have $b$ bounded below by a positive constant times $\cosh(cs)$ and $L<\pi$ by the polynomial bounds and (7); these are precisely the scale and width hypotheses used below.

For a direct component check of both reductions let $e=-1,+1$ be the normal sign and use slice curvature $-e$. With derivatives in proper normal coordinate, substitute the following into (1):
$$
\begin{aligned}
R_{\perp\perp}&=-3(X+Y),&R_{ij}/g_{ij}&=-e(3X+Y),& R&=-6eW,\\
R_{ab}R^{ab}&=9(X+Y)^2+3(3X+Y)^2,&
(\nabla^2R)_{ij}/g_{ij}&=eHR',&\Box R&=e(R''+3HR').
\end{aligned}
$$
The ratios denote slice multipliers, not division by off-diagonal entries. The normal Hessian is $R''$; the Ricci-square tensor has normal entry $eR_{\perp\perp}^2$ and slice multiplier $(3X+Y)^2$. Thus $H^{(1)}_{\perp\perp}=-6HR'-18eYW$, $H^{(3)}_{\perp\perp}=3eX^2$. Using $-e$ times the closed couplings gives residual normal entry $\rho_c$ and slice multiplier $-e p_c$, including the pressure sign in (15).

### A.2. The null line in the static chart

Let $\eta(s)=\int_0^s dv/b(v)$. With $y=e^\omega$ and $(\xi,\zeta)=(y\cos\eta,y\sin\eta)$, direct differentiation gives

$$
g_s=\frac{b^2}{y^2}(-d\tau^2+d\xi^2+d\zeta^2+dz^2).
$$

This is a smooth conformal representation on the whole chart, mapping to the open spatial sector $|\eta|<L/2$. Take

$$
\tau=\tan\eta(s),\qquad \omega=-\log\cos\eta(s),\qquad z=0.
$$

Its image is the straight Minkowski null segment $\xi=1$, $\zeta=\tau$, $z=0$. Any future-directed timelike competitor would map to a Minkowski timelike curve between null-separated points, impossible by integrating the strict spatial speed bound. The affine parameter after conformal rescaling satisfies

$$
d\ell=(b/y)^2 d\tau=b^2 d\eta=b\,ds.
$$

It ranges over $\mathbb R$ and $k^s=1/b$. Thus $G_{kk}=-2Y/b^2$, giving exactly the absolutely convergent negative integral (13) with $b,s$ in place of $a,t$. This proves Theorem 2.

The sector is not globally hyperbolic. For instance, in the flat coordinates the causal diamond between $(\tau,\xi,\zeta,z)=(-2,1,0,0)$ and $(2,1,0,0)$ contains $(0,1/n,0,0)$ for every positive integer $n$, with no convergent subsequence in the sector. No boundary condition at an anti-de Sitter boundary is part of the matter law.

The chart is also incomplete: at $s=0,z=0$ the null fiber geodesic $\tau=y$ reaches the Poincaré horizon $y=\infty$ in affine length proportional to $\int_1^\infty dy/y^2$. This is distinct from the missing $y=0$ boundary in the diamond example.

### A.3. The global fiber

Replace the fiber by the universal cover of $\mathrm{AdS}_3$, not the periodic quadric. Its metric is $\sec^2\chi(-dT_g^2+d\chi^2+\sin^2\chi\,d\psi^2)$, $0\le\chi<\pi/2$. The line has $\chi=0,T_g=\eta$: on the central timelike circle the two timelike embedding coordinates are $(1/y,\tau/y)=(\cos\eta,\sin\eta)$ and the spatial ones vanish. The full optical metric is
$$
-dT_g^2+d\chi^2+\sin^2\chi\,d\psi^2+\cos^2\chi\,d\eta^2.
$$
The spatial part maps isometrically into the unit sphere via $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. Every designated segment realizes round distance $|\Delta\eta|<\pi$, so the strict speed comparison of §5 still excludes shortcuts. Homogeneity of the fiber preserves all local signs. Global hyperbolicity still fails: a diamond at fixed $\eta=0$ between center times $-2,2$ reaches arbitrarily close to $\chi=\pi/2$.

For an arbitrary affine geodesic the fiber path in parameter $d\sigma=d\ell/b^2$ is a fiber geodesic of constant signed squared speed $J_{\rm fib}$. It is complete: on the ambient unit quadric its position obeys $Z_{\rm fib}''=J_{\rm fib}Z_{\rm fib}$ in $\sigma$, whose global solutions lift to the cover. Meanwhile $(ds/d\ell)^2=g(k,k)-J_{\rm fib}/b^2$ and $d^2s/d\ell^2=J_{\rm fib}b'/b^3$. The positive floor bounds both parameter rates and the normal equation continues through finite affine endpoints. This proves completeness of all geodesics and excludes a proper connected same-dimensional $C^2$ isometric extension: a convex normal neighborhood of a boundary point would give a finite geodesic segment exiting the image. Without global hyperbolicity [14] does not give $C^0$-inextendibility here. Neither full extension is asserted by a chart receipt.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2), arXiv:0705.3193v2 (2007), Condition 1.
2. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2), arXiv:0910.5925v2 (2009).
3. W. Cesar e Silva and I. L. Shapiro, [Bounce and stability in the early cosmology with anomaly-induced corrections](https://arxiv.org/pdf/2012.10554v2), arXiv:2012.10554v2 (2020).
4. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/pdf/2308.11040v1), *Phys. Rev. D* **108**, 105011 (2023), arXiv:2308.11040v1.
5. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965v2 (2026), Sections 2 and 4.
6. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260v2), arXiv:hep-th/0602260v2 (2006).
7. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3), *JHEP* **0806**, 059 (2008), arXiv:0712.2786v3.
8. C. Barceló and M. Visser, [Scalar fields, energy conditions, and traversable wormholes](https://arxiv.org/pdf/gr-qc/0003025v2), arXiv:gr-qc/0003025v2 (2000).
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628v1), arXiv:1211.4628v1 (2012).
10. O. Pujolàs, [Strongly Coupled Radiation from Moving Mirrors and Holography in the Karch-Randall model](https://arxiv.org/pdf/0809.0005v2), *JHEP* **0812**, 057 (2008), arXiv:0809.0005v2.
11. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4), *Phys. Rev. D* **63**, 083504 (2001), arXiv:hep-th/0010232v4.
12. L. Parker and J. Z. Simon, [Einstein Equation with Quantum Corrections Reduced to Second Order](https://arxiv.org/pdf/gr-qc/9211002v1), §III.
13. J. Santos, M. J. Rebouças and J. S. Alcaniz, [Energy conditions constraints on a class of $f(R)$ gravity](https://arxiv.org/pdf/0807.2443v2), (1)–(7).
14. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353), Theorem 1.
15. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), *Phys. Rev. D* **41**, 3720 (1990), p. 3730.
16. J. Z. Simon, [Stability of flat space, semiclassical gravity, and higher derivatives](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), *Phys. Rev. D* **43**, 3308 (1991), pp. 3314–15.
17. J. Z. Simon, [No Starobinsky inflation from self-consistent semiclassical gravity](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), *Phys. Rev. D* **45**, 1953 (1992), pp. 1954–55, [1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5).
18. A. A. Starobinskiĭ, [Evolution of small perturbations of isotropic cosmological models with one-loop quantum gravitational corrections](http://jetpletters.ru/ps/1520/article_23236.pdf), *JETP Lett.* **34**, 438 (1981), pp. 438–39.
