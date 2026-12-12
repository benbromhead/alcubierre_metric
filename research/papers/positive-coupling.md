# Negative achronal null averages with positive effective coupling in a conformal-anomaly model

## Abstract

Consider the four-dimensional Einstein equation with a conserved residual tensor $S_{\rm cl}=G-T^Q$ (called the classical part in the formal laws) and the local curvature stress $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$. We construct closed Friedmann–Robertson–Walker solutions on an open-hemisphere chart (whose full $\mathbb R\times S^3$ extension is geodesically complete) for every $\alpha<0$ and $10|\alpha|\leq\beta\leq28|\alpha|$. The residual tensor obeys the weak energy condition (and analytically the dominant energy condition); at every point the Schouten tensor has a rank-at-most-one remainder $P=\mu g+d\,w\otimes w$ with positive null-Ricci coefficient $F=1-\alpha R/3-4\beta\mu>0$ and positive scalar coefficient $f=1-\alpha R/3>0$. Nevertheless a complete achronal null geodesic has a finite, strictly negative integral of the **total** null energy. Three rational deformations of a hyperbolic cosine suffice. Their conformal lifetimes are strictly less than $\pi$, which gives both achronality and the sign of the integral; 876 exact rational polynomial inequalities certify the residual-WEC and coupling conditions. These witnesses lie deep in the nonperturbative regime without order reduction: across all three families $0.006575\le\min F<0.040$, $1.069<\max(2|\beta|X)\le1.20$, and $|\beta R(0)|>6.77$. Reversing both couplings gives static examples with anti-de Sitter slices, a non-unitary Euler sign ($\beta<0$), and residual null, but not weak, energy condition. The results concern a specified local stress law, not the realization of that law by a quantum state.

## 1. The question

A positive coefficient in front of the null Ricci tensor might seem to prevent ordinary matter from supporting a negative null average. There is a reason to expect this in a theory with only an $R^2$ correction. On an affine null geodesic one then has $S_{\rm cl}(k,k)=f R_{kk}-d^2 f/d\ell^2$. Dividing by positive $f$ and integrating produces a nonnegative square, apart from an endpoint term. The second curvature tensor in the conformal-anomaly model changes the coefficient of $R_{kk}$ **without** changing the differentiated scalar. We show by construction that this difference matters even when neither coefficient passes through zero.

The question is motivated by the self-consistent achronal averaged null energy condition (ANEC) of Graham and Olum [1, Condition 1], following Flanagan and Wald's perturbative backreaction analysis [12] (see also Kontou and Olum [13] for first-order curved-spacetime proofs from quantum inequalities). Graham and Olum emphasize the full source in Einstein's equation and restrict the physical conjecture to the domain of semiclassical gravity. Violations for conformally coupled fields on prescribed conformally flat backgrounds are known [2]. Anomaly-induced bouncing and nonsingular solutions have a long history beginning with Starobinsky [14] and continuing, for example, in Cesar e Silva and Shapiro [3]; Gao, Anderson and Link [4] analyze backreaction and order reduction in closed cosmologies, including conformally invariant fields with and without classical radiation. In pure metric $f(R)$ gravity (the $\beta=0$ limit here), Jordan-frame positivity $f>0$ controls null focusing up to the single-coefficient Hessian term [15, 8]; the $H^{(3)}$ term breaks that structure by shifting the null-Ricci coefficient from $f$ to $F$. A bounce alone need not violate ANEC, and a complete ray in a closed universe need not be achronal. Burwig and Easson [5, Eq. (2.6) and Theorem 3] give the FRW affine integral identity and closed-universe convergence criteria. The positive spatial-curvature term in that identity allows either sign.

Our contribution is an explicit interval of couplings for which a single construction meets the field equation, the residual energy inequalities, two pointwise positivity tests and the global null-line test simultaneously. We use the FRW identity and the established geometric correspondence between closed cosmologies and anti-de Sitter-sliced domain walls [6]. In the static construction we reverse both curvature coefficients, transfer the interval certificate and exhibit the complete achronal ray directly. The reversal changes the sign of the Euler term in the trace, a distinction that matters for comparison with free fields. The residual tensor $S_{\rm cl}=G-T^Q$ is reconstructed from the metric without prescribing a matter action or an equation of state. We neither impose order reduction nor infer a semiclassical regime from the two positivity tests.

## 2. Model and statements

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

There is no causal-type restriction on $w$ (null and zero covectors are allowed). Thus $\mathcal A_F$ restricts to metrics whose Schouten tensor has a pointwise rank-at-most-one remainder after subtracting $\mu g$; it is not a generic effective-coupling test for arbitrary spacetimes. Write $\mathcal A_+=\mathcal A_F\wedge(\forall x,\ f(x)>0)$. The term *positive effective coupling* refers only to (2). To see its meaning, write $R_{ab}=m g_{ab}+n w_a w_b$ with $m=2\mu+R/6$, $n=2d$ (so the corresponding mixed Ricci eigenvalue is $2\mu+R/6$, not $\mu$ itself—a distinction worth noting alongside the informal docstring gloss in `Challenge.lean`). Since $n w^2=R-4m$, contraction of $R_a{}^c R_{cb}$ against a null vector twice gives $(R-2m)R_{kk}$. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$ and along an affinely parametrized null geodesic

$$
S_{\rm cl}(k,k)=F R_{kk}-\frac{d^2 f}{d\ell^2}.
\tag{3}
$$

The scalar $\mu$ in (2) is unique: the difference of two rank-at-most-one tensors cannot be a nonzero multiple of a rank-four metric. But (2) only supplies pointwise witnesses, with no differentiability assumption on them. Where $F$ is differentiable along the ray, as in both examples, affine derivatives satisfy

$$
\frac{f''}{F}=\left(\frac{f'}{F}\right)'+\frac{f'F'}{F^2}.
$$

For $F=f>0$ the product becomes $(f'/f)^2$; for distinct coefficients it has no fixed sign from positivity alone. Compare the integration by parts for a nonminimally coupled classical scalar in Barceló and Visser [8, Section 2.3, Eqs. (2.8)–(2.11)]. Neither proof below differentiates a general witness to (2).

Let $\mathsf M(\mathcal T,\mathcal A)$ assert that for every chart metric as above, every $S\in\mathcal T(g)$ satisfying $G=S$ and $\mathcal A$, and every affinely parametrized null geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nonzero tangent $k$, achronality and $S(k,k)\in L^1(d\ell)$ imply

$$
\mathcal I=\int_{\mathbb R}S(k,k)\,d\ell\ \geq\ 0.
$$

Achronality excludes any absolutely continuous curve joining two points of the image that is future directed and timelike almost everywhere. Completeness here is that of the designated affine geodesic, not a requirement on all geodesics in the chart.

**Theorem 1 (closed FRW).** For every $\alpha<0$ and $10(-\alpha)\leq\beta\leq28(-\alpha)$,

$$
\neg\mathsf M(\mathcal T_W,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_W,\mathcal A_F),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

A single witness suffices for the three assertions at each pair of couplings. It is the open-hemisphere chart of a closed FRW universe. The same ray is achronal in the entire round-slice universe.

**Theorem 2 (static mirror).** For every $\alpha>0$ and $10\alpha\leq-\beta\leq28\alpha$,

$$
\neg\mathsf M(\mathcal T_N,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

Here the slices normal to a distinguished spatial direction are Poincaré patches of three-dimensional anti-de Sitter space. The classical source in this construction fails the WEC.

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

The residual WEC is equivalent to $\rho\geq0$ and $N\geq0$: for $v=(v^t,\mathbf v)$ causal the contraction is $\rho((v^t)^2-a^2|\mathbf v|_\gamma^2)+N a^2|\mathbf v|_\gamma^2$. Since $\beta>0$ and $X>0$, the remaining test $F>0$ also gives $f>0$. These are the three inequalities to be certified.

## 4. Three scale factors and an exact sign certificate

### 4.1. Parameters and lifetime

Write $r=\beta/|\alpha|$. Select any row containing $r$ in Table 1. The polynomial is $q(x)=1000+\sum_{j=1}^5 q_j x^j$. The tuples $(K,q_1,\dots,q_5,s_0,s_1)$ in Table 1 and the subdivision cuts in Table 2 are supplied rational witnesses certified by the finite check below, not claimed optimal profiles. The integers $s_0,s_1$ specify two endpoints, not the values of a single scale used over the whole row.

**Table 1.** Rational data for the closed model.

| $[r_0,r_1]$ | $K$ | $(q_1,q_2,q_3,q_4,q_5)$ | $(s_0,s_1)$ | $L/\pi$ |
|:--|--:|:--|:--|:--|
| $[10,14]$ | 680 | $(-820,485,-446,289,-129)$ | $(2631,1813)$ | $174023/174080$ |
| $[14,20]$ | 760 | $(-558,223,-195,109,-57)$ | $(2229,1517)$ | $194423/194560$ |
| $[20,28]$ | 821 | $(-388,101,-88,38,-24)$ | $(1759,1238)$ | $52535/52544$ |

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

The sign tests can be reproduced with univariate polynomial arithmetic over $\mathbb Q$. In this subsection $Q=q(T^2)$, a prime means $d/dT$, and $D=(1-T^2)d/dT=c^{-1}d/dt$. Define

$$
\begin{aligned}
h&=TQ-(1-T^2)Q',& h_2&=(1-T^2)(Qh'-Q'h),\\
J&=(1-T^2)Q^4/K^2,& X_0&=h^2+J,\\
Y_0&=h_2-J,& W_0&=Y_0+2X_0,\\
W_1&=(1-T^2)(QW_0'-2Q'W_0),&
W_2&=(1-T^2)(QW_1'-3Q'W_1).
\end{aligned}
$$

For example $H/c=h/Q$ by logarithmic differentiation of (6), $\dot H/c^2=h_2/Q^2$, and $U/c^2=J/Q^2$. Hence $X/c^2=X_0/Q^2$, $Y/c^2=Y_0/Q^2$ and $D^j(W/c^2)=W_j/Q^{2+j}$ for $0\leq j\leq2$. Clearing denominators in (4) gives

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

The explicit factor in $N$ is important: the null energy of the classical fluid tends to zero in both tails. There is no uniform strictly positive lower bound on $N$.

### 4.3. Finite rational inequalities

For a polynomial $P(x)=\sum_{i=0}^d p_i x^i$ on $[l,u]$, let $b_k$ be the coefficient of $z^k$ in

$$
(1+z)^d P\left(\frac{l+uz}{1+z}\right)
=\sum_{i=0}^d p_i(l+uz)^i(1+z)^{d-i}.
\tag{10}
$$

Nonnegative coefficients imply $P\geq0$ on $[l,u]$: substitute $z=(x-l)/(u-x)$ and use continuity at $u$. Equivalently the certificate is the identity $(u-l)^d P(x)=\sum_k b_k(x-l)^k(u-x)^{d-k}$.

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
        for (P,d,cuts) in [(PN,41,Ncuts),(PF-epsilon,21,Fcuts),(Prho,42,[])]:
            p[j] = coeff(P,T,2*j) for j = 0,...,d
            for consecutive l,u in [0] + cuts + [1]:
                for k = 0,...,d:
                    b = 0
                    for j = 0,...,d:
                        for v = max(0,k-d+j),...,min(j,k):
                            b += p[j]*binom(j,v)*l^(j-v)*u^v*binom(d-j,k-v)
                    assert b >= 0
```

The innermost sum expands the right side of (10). For example at the right end of the first unsplit $P_F-\epsilon$ test the leading coefficient is $379^2(1-4A_0-2B_0)-3082019/250$, since $Q(1)=379$, $h(1)=Q(1)$ and $Y_0(1)=0$. In all there are $10\cdot42+9\cdot22+6\cdot43=876$ coefficient comparisons. This compressed certificate specifies every summand of each comparison.

All expressions in (8) are affine in $(A,B)$ at fixed $x$. Thus (5) extends $P_N,P_\rho\geq0$ and $P_F\geq2000$ from the endpoints to every ratio in the row. From (9) and $Q\leq1000$ we obtain, everywhere,

$$
\rho\geq0,\qquad N\geq0,\qquad f>F\geq\frac1{500}.
\tag{11}
$$

**Analytic scale and energy-condition diagnostics (not part of the Lean certificates).** The offsets $\epsilon$ in Table 2 are convenient numerator margins (the raw polynomial minima across the six endpoints satisfy $\min P_F>4978.7$, $\min P_N>6.898\times10^8$, and $\min P_\rho=456127914228267/10000$ at $x=1$). Exact rational Bernstein checks on the six endpoint polynomials and affinity in $(A,B)$ further give, across all three rows and all interpolants,

$$
0.006575\le\min F<0.040,\qquad 1.069<\max(2|\beta|X)\le1.20,\qquad |\beta R(0)|>6.77,
$$

with central relative variation $|\beta|\,|R''(0)/R(0)|\in(0.11,0.16)$. In particular, none of these profiles satisfies $F\ge1/2$ or a weak-field / slow-variation bound; whether $F\ge1/2$ admits a counterexample remains open. For the residual fluid, exact polynomial positivity likewise verifies the tail-sharp density floor $\rho/c^2\ge3(1-B)\ge1.9446$ (no uniform dimensionful floor as $c\to0$) and $2P_\rho-(1-x)P_N\ge0$, i.e. $\rho-p\ge0$. Together with $N=\rho+p\ge0$, this proves the closed residual dominant energy condition (DEC), $\rho\ge|p|$. Since $N\to0$ and $\rho\to3c^2(1-B)>0$ at infinity, $\rho+3p\to-6c^2(1-B)<0$, so the closed residual strong energy condition (SEC) fails.

## 5. The complete achronal ray and its average

Represent the open hemisphere by $p=(p_0,\mathbf p)=(1,\mathbf y)/\sqrt{1+|\mathbf y|^2}$ for $\mathbf y\in\mathbb R^3$. The round metric is $dp\cdot dp$ there. With $D_0=\cos\eta+p_0>0$, set

$$
\phi=\frac{(\sin\eta,\mathbf p)}{D_0},\qquad \Omega=aD_0.
$$

Differentiating and using $p\cdot dp=0$ gives $\phi^*g_{\rm Mink}=D_0^{-2}(-d\eta^2+dp\cdot dp)$. This proves the required chart conformal representation. The metric in $(t,\mathbf y)$ is smooth and Lorentzian, with $g^{00}=-1$.

Take the great circle $p(\eta)=(\cos\eta,\sin\eta,0,0)$, or $\mathbf y=(\tan\eta,0,0)$. It stays in the chart because $L<\pi$. It has unit round speed, so $(\eta,p(\eta))$ is an affine null geodesic of the product $-d\eta^2+\gamma$. For the conformally related metric the affine parameter is

$$
\ell(t)=\int_0^t a(v)\,dv,\qquad d\ell=a^2 d\eta.
\tag{12}
$$

Indeed for a null tangent $V$ affine before rescaling, its acceleration after rescaling is $2V(\log a)V$, canceled by replacing $V$ by $a^{-2}V$. The positive lower bound on $a$ makes (12) a diffeomorphism of $\mathbb R$ onto $\mathbb R$; $k^t=1/a$ never vanishes.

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

Since $L<\pi$, the tangent is bounded on the closed interval and the boundary term vanishes. Equality would force $v=C\cos\eta$, impossible because $v$ is positive inside and vanishes at endpoints where $\cos\eta>0$. Thus $\mathcal I<0$. This proves the first assertion of Theorem 1; dropping the test on $f$ and weakening WEC to NEC gives the other two.

The mechanism is visible in (4). Since $\dot W/a$ vanishes at the ends, integration gives $\int N\,dt/a=-2\int YF\,dt/a\geq0$. In contrast (13) says $\int Y\,dt/a>0$. In particular $Y$ must change sign: a pointwise argument based on $Y$ having one sign could not produce these examples.

**Chart versus extension.** The full $\mathbb R\times S^3$ metric is conformal to the product of an open interval and a compact round sphere. Each conformal-time slice is Cauchy: a causal curve ending at an interior time has a limiting spatial point by the unit speed bound and can be extended. Also, along any affine causal geodesic, $E=a^2|dp/d\ell|_\gamma$ is constant by the spatial geodesic equation, and $(dt/d\ell)^2=\kappa+E^2/a^2$, with $\kappa=-g(k,k)\geq0$. The lower bound on $a$ bounds the velocities; a finite affine endpoint would lie over a compact time interval and a compact sphere with bounded tangent, so the smooth geodesic equation extends it. These are properties of the extension. The hemisphere chart itself admits rays reaching its equator at finite affine parameter, for example by starting sufficiently near the equator. The chart theorem does not impose global hyperbolicity or null completeness of the entire chart.

## 6. The static mirror

In the Einstein–scalar correspondence of Skenderis and Townsend [6, Eqs. (2)–(4)], exchanging the timelike and spacelike normal reverses the slice curvature and the scalar potential. Grisa and Pujolàs [7, Eq. (2.2)] include anti-de Sitter three-slices in their domain-wall ansatz but exclude them from their horizon argument [7, Section 3.1, note 6]; Pujolàs [10, Eqs. (2), (24)–(30), note 6] treats subcritical AdS-sliced anomaly walls with a boundary-dependent Casimir term and no finite $R^2$ term. Nakayama [9, Eq. (2) and Eqs. (15)–(18)] studies an anomaly-corrected warp equation with classical NEC, flat slices and the $\Box R$ term removed by a counterterm. Here the slices have negative curvature and the $\Box R$ term is retained, with no Casimir boundary prescription. Rather than transform a scalar potential, we show that simultaneous reversal of $\alpha$ and $\beta$ preserves the two coupling tests and the residual null inequality, and then check the affine average on the static chart. Because this reversal forces the non-unitary sign $\beta<0$ and violates residual WEC, this section functions as a sign-transfer test of the local law rather than a standalone physical model.

Fix the parameters of Theorem 2. Use (6) for the **opposite** pair $(-\alpha,-\beta)$, writing the profile as $b(s)$, and put

$$
g_s=ds^2+b(s)^2\widehat\gamma,\qquad
\widehat\gamma=dw^2+e^{-2w}(-d\tau^2+dz^2).
\tag{14}
$$

All four coordinates are real, ordered $(\tau,s,w,z)$, with $g_s^{00}=-e^{2w}/b^2$. The substitution $y=e^w$ gives $\widehat\gamma=y^{-2}(-d\tau^2+dy^2+dz^2)$ of sectional curvature $-1$. In this section $H,U,X,Y,W$ are formed from $b$ using $s$ in place of $t$. A subscript $c$ refers to the closed solution with coefficients $(-\alpha,-\beta)$ and the same profile.

### 6.1. Curvature and classical source

Now $\Gamma^s_{ij}=-H g_{s,ij}$ for slice indices, while $\Gamma^i_{sj}=H\delta^i_j$. With $\operatorname{Ric}(\widehat\gamma)=-2\widehat\gamma$ this gives

$$
R_{ss}=-3(X+Y),\qquad R_{ij}=-(3X+Y)g_{s,ij},\qquad
R_s=-6W,\qquad P_s=-\tfrac X2 g_s-Y\,ds\otimes ds.
$$

Here $R_s$ denotes scalar curvature. Both $R$ and the Schouten coefficient $\mu$ therefore change sign. Simultaneously reversing the couplings gives $f_s=f_c$ and $F_s=F_c$, so (11) applies.

The static Einstein tensor has $G_{ss}=3X$. The $ss$ component of $H^{(1)}$ is $-6H\,dR_s/ds+R_s^2/2-2R_s R_{ss}$, the negative of the closed $tt$ component. The same reversal holds for $H^{(3)}_{ss}=3X^2$: the inverse metric in the normal direction changes sign, $R_{ss}$ stays fixed, and the squared Ricci norm is unchanged. Thus $S_{{\rm cl},ss}=\rho_c$. For a null vector $k$, $R_{kk}=-2Y(k^s)^2$ and

$$
\nabla^2 f_s(k,k)=(f_s''-H f_s')(k^s)^2,
$$

where the derivatives are in $s$. Indeed the slice Hessian is $H f_s' g_{s,ij}$ and the slice part of the null norm is $-(k^s)^2$. By (3), $S_{\rm cl}(k,k)=N_c(k^s)^2$. Slice isotropy then fixes the entire tensor:

$$
S_{\rm cl}=\rho_c\,ds^2-p_c\,b^2\widehat\gamma.
\tag{15}
$$

Its normal divergence is $\rho_c'+3H(\rho_c+p_c)=0$, and its tangential divergence vanishes by slice isotropy. This proves conservation and residual NEC. A unit timelike vector tangent to the slice measures energy density $p_c$, not $\rho_c$, while the principal pressures are $(\rho_c,-p_c,-p_c)$. As $|s|\to\infty$, $H\to\pm c$, $Y\to0$, and derivatives of $W$ tend to zero by the factor $1-T^2$ in $D$. Equation (4) gives $p_c\to-3c^2(1-B)<0$, since the closed-model $B$ in (5) is less than one. Thus this is not a WEC (or DEC) mirror. By contrast, its SEC reduces to $N_c\ge0$ and $\rho_c-p_c\ge0$, both of which hold analytically by Section 4.3.

### 6.2. The null line in the static chart

Let $\eta(s)=\int_0^s dv/b(v)$. With $y=e^w$ and $(\xi,\zeta)=(y\cos\eta,y\sin\eta)$, direct differentiation gives

$$
g_s=\frac{b^2}{y^2}(-d\tau^2+d\xi^2+d\zeta^2+dz^2).
$$

This is a smooth conformal representation on the whole chart, mapping to the open spatial sector $|\eta|<L/2$. Take

$$
\tau=\tan\eta(s),\qquad w=-\log\cos\eta(s),\qquad z=0.
$$

Its image is the straight Minkowski null segment $\xi=1$, $\zeta=\tau$, $z=0$. Any future-directed timelike competitor would map to a Minkowski timelike curve between null-separated points, impossible by integrating the strict spatial speed bound. The affine parameter after conformal rescaling satisfies

$$
d\ell=(b/y)^2 d\tau=b^2 d\eta=b\,ds.
$$

It ranges over $\mathbb R$ and $k^s=1/b$. Thus $G_{kk}=-2Y/b^2$, giving exactly the absolutely convergent negative integral (13) with $b,s$ in place of $a,t$. This proves Theorem 2.

The sector is not globally hyperbolic. For instance, in the flat coordinates the causal diamond between $(\tau,\xi,\zeta,z)=(-2,1,0,0)$ and $(2,1,0,0)$ contains $(0,1/n,0,0)$ for every positive integer $n$, with no convergent subsequence in the sector. No boundary condition at an anti-de Sitter boundary is part of the matter law.

## 7. Scope and formal certificates

The two signs of $\beta$ have different interpretations. Restoring $\hbar=c_{\rm light}=1$ and $\ell_{\rm P}^2=G_{\rm N}$, the conformally flat trace dictionary for $(n_s,n_D,n_v)$ real conformal scalars, Dirac fermions (half weight for Majorana) and vectors is [7, Eqs. (3.1)–(3.9); 4, Eqs. (4.1)–(4.3); 11, Eqs. (2.3)–(2.11)]

$$
(\alpha,\beta)=\frac{\ell_{\rm P}^2}{360\pi}(n_s+6n_D+\nu n_v,\ n_s+11n_D+62n_v)+(\Delta\alpha,0),
$$

where $\Delta\alpha$ is the shift from a finite local $R^2$ counterterm and the scheme-dependent vector coefficient is $\nu=-18$ in [7] versus $\nu=+12$ in [4] (explicitly contrasted in [11, after Eq. (2.8)]). Every nonempty free-field list has $\beta>0$, and $\Delta\alpha$ cannot reverse the Euler coefficient. For twelve real conformal scalars and one vector, with no fermions and $\Delta\alpha=0$, the two schemes give numerators $(-6,74)$ and $(24,74)$ in units of $\ell_{\rm P}^2/(360\pi)$. The first matches the trace inside Theorem 1 at $\beta/|\alpha|=37/3$; the second lies outside Theorem 1 unless shifted by $\Delta\alpha$. Even for $m$ copies of $(12,0,1)$ in the first scheme, (5) gives $u=2044287/98150000$, hence $c^2\ell_{\rm P}^2=60\pi u/m\approx3.93/m$ and $R(0)\ell_{\rm P}^2\approx113.1/m$: one copy is trans-Planckian, and replicating $m$ leaves the dimensionless obstructions $2|\beta|X$, $|\beta R(0)|$, and $|\beta||R''(0)/R(0)|$ unchanged. Moreover, a **trace** match neither determines a traceless state-dependent stress [7, Eq. (3.2)] nor establishes a Hadamard state realizing (1). Theorem 2 instead needs $\beta<0$, which neither changing the multiplicities nor shifting the finite $R^2$ term can produce.

Table 3 summarizes the global pointwise energy conditions across the constructions (analytic assessment; only residual WEC in Theorem 1 and residual NEC in Theorem 2 are formally certified). Entries report whether the condition holds everywhere (**yes**) or fails at some point (**no**).

**Table 3.** Pointwise energy conditions (analytic; energy conditions of any unconstructed quantum state remain unknown).

| Geometry and tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Closed residual $S_{\rm cl}=G-T^Q$ | yes | yes | yes | no |
| Static residual $S_{\rm cl}=G-T^Q$ | yes | no | no | yes |
| Either total $G=S$ | no | no | no | no |
| Either local term $T^Q$ | no | no | no | no |

A negative total null integral forces a point with $G(k,k)<0$, hence $T^Q(k,k)\le G(k,k)<0$ by residual NEC, defeating NEC (and thus WEC, DEC and SEC) for both $G$ and $T^Q$.

The range $[10,28]$ is a sufficient interval, not a threshold. Positivity of $F$ and $f$ does not mean a perturbatively small correction: at either closed-model end $2\beta X\to2B>1/2$ by Table 1 and (5), in the interior $\max(2|\beta|X)>1.069$ while $\min F<0.040$, and $|\beta R(0)|>6.77$. The constructions do not identify a Hadamard state, a dynamical model of the residual fluid or a regime in which other corrections can be neglected. They do not establish stability or impose order reduction. In particular a counterexample to $\mathsf M$ for (1) is not by itself a counterexample to the physical conjecture in [1].

The following local Lean 4 certificate records identify the chart statements. The frozen statements, proofs, dependency pins and comparator receipts are archived in `research/proofs/anec-effective-coupling-wide/` and `research/proofs/anec-effective-coupling-static-wide/` within this repository; the run numbers are local verification records, not independent replays, publication identifiers or links to an external public archive. The hashes are SHA-256, in the order `Challenge.lean`, `src/Main.lean`.

- **Theorem 1:** `anec-effective-coupling-wide`, declaration `MasterConjecture.effective_coupling_wide`. Plain 120 and paranoid 121: accepted, exit code 0.

  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  ```

- **Theorem 2:** `anec-effective-coupling-static-wide`, declaration `MasterConjecture.effective_coupling_static_wide`. Plain 123 and paranoid 128: accepted, exit code 0.

  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  ```

Both records list only `propext`, `Classical.choice`, `Quot.sound` as axioms. The paranoid records list `nanoda`, `lean-default`, `leanchecker-paranoid`, `lean4lean`, `con-leche` and `con-ron`. The formal conclusions are the quantified negations in Section 2. The analytic scale bounds, residual DEC / static SEC checks, geometric discussion of the full spherical extension, failure of the static WEC and physical interpretation of the model are separate from those conclusions.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/abs/0705.3193), arXiv:0705.3193 (2007), Sections I and III.
2. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/abs/0910.5925), arXiv:0910.5925 (2009).
3. W. Cesar e Silva and I. L. Shapiro, [Bounce and stability in the early cosmology with anomaly-induced corrections](https://arxiv.org/abs/2012.10554), arXiv:2012.10554 (2020).
4. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), *Phys. Rev. D* **108**, 105011 (2023), arXiv:2308.11040.
5. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/abs/2605.18965v2), arXiv:2605.18965v2 (2026), Sections 2 and 4.
6. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/abs/hep-th/0602260), arXiv:hep-th/0602260 (2006).
7. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/abs/0712.2786), *JHEP* **0806**, 059 (2008), arXiv:0712.2786.
8. C. Barceló and M. Visser, [Scalar fields, energy conditions, and traversable wormholes](https://arxiv.org/abs/gr-qc/0003025), arXiv:gr-qc/0003025 (2000).
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/abs/1211.4628), arXiv:1211.4628 (2012).
10. O. Pujolàs, [Strongly Coupled Radiation from Moving Mirrors and Holography in the Karch-Randall model](https://arxiv.org/abs/0809.0005), *JHEP* **0812**, 057 (2008), arXiv:0809.0005.
11. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/abs/hep-th/0010232), *Phys. Rev. D* **63**, 083504 (2001), arXiv:hep-th/0010232.
12. É. É. Flanagan and R. M. Wald, [Does backreaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/abs/gr-qc/9602052), *Phys. Rev. D* **54**, 6233–6283 (1996), arXiv:gr-qc/9602052.
13. E.-A. Kontou and K. D. Olum, [Proof of the averaged null energy condition in a classical curved spacetime using a null-projected quantum inequality](https://arxiv.org/abs/1507.00297), *Phys. Rev. D* **92**, 124009 (2015), arXiv:1507.00297.
14. A. A. Starobinsky, A new type of isotropic cosmological models without singularity, *Phys. Lett. B* **91**, 99–102 (1980).
15. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Phys. Rev. D* **76**, 083513 (2007), arXiv:0708.0411.
