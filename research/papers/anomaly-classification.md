# Achronal null energy in a local conformal-anomaly model: classification of the coefficient plane

## Abstract

Consider the Einstein equation on a conformally flat Lorentzian chart, with a source equal to a conserved classical tensor obeying the null energy condition plus a prescribed linear combination of two local anomaly tensors. For which real coefficients must the **total** source have nonnegative integral on every complete achronal null geodesic on which its null contraction is integrable? We prove that both coefficients must vanish, and that this suffices. For every other pair we construct a solution with a strictly negative, absolutely convergent integral. A common warped-product calculation pairs expanding and contracting cosmologies with static metrics: the classical null inequality changes by reversing both anomaly coefficients, while the total null contraction retains its sign. Flat slices cover the complement of two lines in coefficient space. A round hemisphere and an anti-de Sitter slicing cover the missing rays. The result concerns an exact local tensor law with unrestricted conserved classical null-energy sources, not a prescription for quantum states or for selecting low-curvature solutions.

## 1. The question and its scope

In a self-consistent energy condition the tensor being averaged must source the very metric that determines the null geodesic. Graham and Olum [1, Condition 1] proposed an achronal version of this principle for semiclassical gravity, with the domain of validity of that theory explicitly in view. Here we ask a narrower mathematical question about a specified local curvature law, but we allow **all** its solutions in the chart class below. This second choice matters: no additional criterion selects a perturbative branch, bounds the curvature, or restricts the global causal structure beyond the stated hypotheses.

The distinction between the total and classical sources makes the problem nontrivial. Prescribing a metric fixes the total source by the Einstein equation. It also fixes the only possible classical tensor after the anomaly term is subtracted. To obtain a counterexample one must make this difference nonnegative in **every** null direction at **every** point, while the original tensor has a negative average on a complete achronal ray. We solve these two sign problems simultaneously.

### 1.1. Conventions and statement

Work in units $8\pi G_{\rm N}=1$ on $\mathbb R^4$ with coordinates $(t,x,y,z)$. A spacetime is a smooth metric $g$ of signature $(-,+,+,+)$ with $g^{00}<0$ everywhere. The future timelike cone is selected by $dt>0$. Write $m=\operatorname{diag}(-1,1,1,1)$. The conformal-flatness hypothesis used here is the existence of **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive function $\Omega$ on the chart such that

$$
g=\Omega^2\phi^*m.
$$

There is no requirement that $\phi$ be onto Minkowski space. Nondegeneracy forces its differential to be invertible pointwise.

Our curvature convention is

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd}.
$$

Let $R=g^{ab}R_{ab}$, $G_{ab}=R_{ab}-Rg_{ab}/2$ and $\Box=\nabla^a\nabla_a$. Define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R
 +\tfrac12 g_{ab}R^2-2R R_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 R R_{ab}
 -\tfrac12 R_{cd}R^{cd}g_{ab}+\tfrac14 R^2g_{ab},\\
T^Q_{ab}[\alpha,\beta;g]&=-\tfrac{\alpha}{6} H^{(1)}_{ab}-\beta H^{(3)}_{ab}.
\end{aligned}
\tag{1}
$$

Both $\alpha$ and $\beta$ range independently over $\mathbb R$. Equation (1) defines the model. For comparison, the tensors $\bar I$ and $\bar H$ of Urban and Olum [3, Eqs. (28)–(32)] are respectively $H^{(1)}$ and $-H^{(3)}$ on the transformed metric. Thus their local terms correspond algebraically to $\alpha=\gamma_{\rm UO}$ and $\beta=-2\beta_{\rm UO}$, before any overall change of units. We do not identify arbitrary coefficients with field content or the entire stress tensor of a state.

The two coefficients have different renormalization status. Tracing (1) in four dimensions gives

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad
\operatorname{tr}_g H^{(3)}=\tfrac13 R^2-R_{ab}R^{ab}.
$$

For vanishing Weyl tensor, $R_{abcd}R^{abcd}=2R_{ab}R^{ab}-R^2/3$. Thus with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$,

$$
\operatorname{tr}_g T^Q=\alpha\Box R-\tfrac{\beta}{2}E_4.
$$

A finite local $R^2$ counterterm can shift the $\Box R$ coefficient, not the Euler coefficient [9, §3; 10, §2]. Indeed, for a compactly supported infinitesimal Weyl rescaling $\delta g_{ab}=2\sigma g_{ab}$, one has $\delta R=-2\sigma R-6\Box\sigma$. The variation of $\sqrt{-g}\,R^2$ is then $-12\sqrt{-g}\,R\Box\sigma$, giving $-12\sigma\Box R$ against the volume measure after integration by parts. Here each pair specifies a fixed split of the field equation. Changing $\alpha$ without a compensating change elsewhere changes the tensor tested for the classical NEC; the theorem is not an assertion of scheme independence.

A stress tensor is smooth, symmetric and covariantly conserved, $\nabla^a S_{ab}=0$. The law $\mathcal T_{\alpha,\beta}(g)$ requires conformal flatness as above and admits stress tensors $S$ of the form

$$
S=S_{\rm cl}+T^Q[\alpha,\beta;g],\qquad
S_{\rm cl}(v,v)\ge 0\quad\text{whenever }g(v,v)=0,
\tag{2}
$$

where $S_{\rm cl}$ is itself a stress tensor. The inequality in (2) is the pointwise null energy condition (NEC). The adjective *classical* imposes no equation of state or underlying field equations beyond these requirements. The field equation for the pair $(g,S)$ is $G_{ab}=S_{ab}$ in all components throughout the chart.

A null line here means a geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with affine parameter $\lambda$, nowhere zero null tangent $k=d\Gamma/d\lambda$, and achronal image. More precisely, no absolutely continuous curve on a nondegenerate compact interval with $dt/ds>0$ and $g(dc/ds,dc/ds)<0$ almost everywhere can have both endpoints in the image. Only the chosen geodesic must be complete. Define $\mathcal P(\alpha,\beta)$ to be the assertion that for **every** spacetime $g$, **every** $S\in\mathcal T_{\alpha,\beta}(g)$ satisfying the field equation and **every** such null line,

$$
S(k,k)\in L^1(\mathbb R,d\lambda)
\quad\Longrightarrow\quad
\mathcal I(S,\Gamma):=\int_{\mathbb R} S(k,k)\,d\lambda\ge 0.
\tag{3}
$$

All contractions along a curve are evaluated at its points. This form of the averaged null energy condition (ANEC) does not assign a verdict to a nonintegrable contraction, even one with improper integral $-\infty$.

**Theorem 1 (coefficient classification).** For all $\alpha,\beta\in\mathbb R$,

$$
\boxed{\mathcal P(\alpha,\beta)\quad\Longleftrightarrow\quad
\alpha=0\ \text{and}\ \beta=0.}
$$

In fact, at every nonzero pair there is a witness for which $S(k,k)<0$ at every finite affine parameter and $\int_{\mathbb R}|S(k,k)|\,d\lambda<\infty$.

### 1.2. Relation to earlier results

Flanagan and Wald [2] studied backreaction perturbatively about Minkowski space, using reduction of order and, for positivity results, transverse averaging. Urban and Olum [3, §III] exhibited anomalous ANEC violation on prescribed conformally flat backgrounds. Our condition uses an unsmeared affine integral and the unreduced equation, and tests the residual source $G-T^Q$ rather than just the sign of the quantum term. Conversely, we do not construct a state whose renormalized stress realizes (1).

Bounces with quantum backreaction are longstanding examples. Anderson [4] studied spatially flat cosmologies with classical radiation and late-time classical asymptotics; Gao, Anderson and Link [5] studied initially contracting closed models and order reduction. Independently of a matter decomposition, Burwig and Easson [6, 7] established an affine-ANEC obstruction in complete nonstatic flat and open Friedmann–Robertson–Walker (FRW) cosmologies. In particular, the negative total integral for our flat cosmological profiles is not the classification problem. It is the compatibility of that sign with (2) for specified coefficients that needs proof.

The pairing of flat or closed cosmologies with Minkowski- or anti-de Sitter-sliced domain walls has a precedent in the Einstein–scalar correspondence of Skenderis and Townsend [8, Eqs. (2)–(6)]. Here the sign change concerns two local curvature coefficients in an inequality, not a scalar potential.

**The static plane calculation.** Nakayama [9, PDF Eqs. (2), (6)–(7)] considered the same metric $dr^2+e^{2f(r)}(-dt^2+dy^2+dz^2)$, writing $A(r)$ for our $f=\log w$. His tensor $I$ is $H^{(1)}$, and his mixed-component difference is

$$
I^t{}_t-I^r{}_r=12P_f,\qquad
P_f=f^{(4)}+3f'f'''+6(f'')^2.
$$

The radial null vector $\partial_r+e^{-f}\partial_t$ gives the **opposite** difference, $I^r{}_r-I^t{}_t$. Thus the $H^{(1)}$ contribution to the classical null contraction is $-2\alpha P_f$. After setting the $\Box R$ coefficient $b'$ to zero by a counterterm, Nakayama's Eq. (16) gives the non-anomalous source difference

$$
T^r{}_r-T^t{}_t=-\bigl(2+4a(f')^2\bigr)f''.
$$

This agrees with our static flat reduction $N=-(2+4\beta(f')^2)f''-2\alpha P_f$ at $\alpha=0$, with $a$ in the slot of $\beta$ (Sections 2 and 4). The match is between **reduced equations only**. In particular, [9, Eq. (10)] writes $+aE_4$ in the trace, whereas (1) gives $-\beta E_4/2$. Also, [9, Eqs. (11)–(12)] uses $\bar H=-H^{(3)}$ on the transformed metric. With $\varepsilon=-1$ and $j=0$, the calculation in Lemma 2 gives $\bar H^r{}_r-\bar H^t{}_t=4(f')^2 f''$. Thus $2a(\bar H^r{}_r-\bar H^t{}_t)$ evaluates to $8a(f')^2 f''$, rather than the $4a(f')^2 f''$ displayed in [9, Eq. (15)]. We use (1) throughout, without inferring a field-content normalization from Eq. (16) of [9].

Nakayama obtains monotonicity of a modified holographic $c$-function [9, Eqs. (17)–(18)] under his flow and counterterm assumptions. Our flat static profiles instead have $f'$ of both signs. We retain the higher-derivative coefficient as a free parameter and ask for the affine integral on a complete achronal null line. The contribution here is the full coefficient cover with the residual NEC and the global checks on those lines, not the individual geometries, the static differential polynomial or the negative FRW averages.

## 2. A common calculation for four geometries

Use a sign $\varepsilon\in\{1,-1\}$ and a slice index $j\in\{0,1\}$. Write

$$
g=-\varepsilon\,dr^2+w(r)^2\gamma,\qquad
(A,B)=(\varepsilon\alpha,\varepsilon\beta),
\tag{4}
$$

where $w$ is smooth and positive. For $\varepsilon=1$ take $r=t$ and a Riemannian three-metric $\gamma$ on $(x,y,z)$; for $\varepsilon=-1$ take $r=x$ and a Lorentzian three-metric $\gamma$ on $(t,y,z)$. Its sectional curvature is $\varepsilon j$. Thus changing the sign in (4) switches the causal type of the base **and** reverses any nonzero slice curvature. The four slices will be given explicitly in Section 3.

Primes denote $d/dr$. Set

$$
H=\frac{w'}{w},\qquad u=\frac{j}{w^2},\qquad X=H^2+u,
\qquad Y=H'-u,\qquad F=2X+Y.
\tag{5}
$$

In particular $u'=-2Hu$, $X'=2HY$ and $F'=4HY+Y'$. Our prescription for the sources is

$$
S=G,\qquad S_{\rm cl}=G+\tfrac{\alpha}{6}H^{(1)}+\beta H^{(3)}.
\tag{6}
$$

It enforces the field equation and decomposition identically. The differential conservation and null inequalities are separate conditions.

**Lemma 2 (signed reduction).** Both tensors in (6) are smooth, symmetric and conserved. For every null vector $v$,

$$
\begin{aligned}
S(v,v)&=-2Y(v^r)^2,\\
S_{\rm cl}(v,v)&=N(v^r)^2,\\
N&=-2Y+2A\bigl(F''-HF'+2FY\bigr)+4BXY.
\end{aligned}
\tag{7}
$$

Thus the classical NEC is exactly $N\ge0$ everywhere. In contrast, strict negativity of the total contraction in directions with $v^r\ne0$ is exactly $Y>0$, independent of the sign choice in (4).

*Proof.* Use $i,k,l,p$ as fibre indices in the connection and curvature formulas. Apart from symmetry in the lower indices, the only possibly nonzero connection coefficients are

$$
\Gamma^r_{il}=\varepsilon H g_{il},\qquad
\Gamma^i_{rl}=H\delta^i_l,\qquad
\Gamma^i_{kl}=\bar\Gamma^i_{kl}(\gamma).
$$

Inserting these into the curvature definition gives

$$
\begin{aligned}
R^r{}_{irl}&=\varepsilon(H'+H^2)g_{il},\\
R^k{}_{ipl}&=\bar R^k{}_{ipl}
 +\varepsilon H^2(\delta^k_p g_{il}-\delta^k_l g_{ip}).
\end{aligned}
$$

Components with just one base index vanish by $\bar\nabla\gamma=0$. Since $\bar R^k{}_{ipl}=\varepsilon j(\delta^k_p\gamma_{il}-\delta^k_l\gamma_{ip})$, contraction yields

$$
R_{rr}=-3(X+Y),\qquad R_{il}=\varepsilon(3X+Y)g_{il},
\qquad R_{ri}=0,\qquad R=6\varepsilon F.
\tag{8}
$$

For a scalar $f(r)$ the Hessian blocks are $f''$ and $-\varepsilon H f'g_{il}$, with mixed block zero; $\Box f=-\varepsilon(f''+3Hf')$. A null vector satisfies $g_{il}v^iv^l=\varepsilon(v^r)^2$. Hence $R_{ab}v^av^b=-2Y(v^r)^2$ and $(\nabla^2 f)(v,v)=(f''-Hf')(v^r)^2$. This proves the first line of (7) and gives the $H^{(1)}$ contribution, including the $+2FY$ term. For $H^{(3)}$ the coefficient of $(v^r)^2$ in $R_a{}^cR_{cb}v^av^b$ is

$$
\varepsilon\bigl[-9(X+Y)^2+(3X+Y)^2\bigr].
$$

The term $-2RR_{ab}/3$ adds $8\varepsilon FY$ to this coefficient, leaving $4\varepsilon XY$. All multiples of $g$ drop out. This proves (7). At each point a null vector with $v^r=1$ exists: take a fibre vector of $\gamma$-norm squared $\varepsilon/w^2$. Null vectors tangent to a Lorentzian fibre merely saturate the inequality.

For conservation, write a tensor of this block form as $P=qg+n\,dr^2$, with $P_{rr}=p=-\varepsilon q+n$. Here $p$ denotes a coordinate component, not necessarily a pressure. The connection above gives

$$
\nabla^a P_{ai}=0,\qquad \nabla^aP_{ar}=-\varepsilon(p'+3Hn).
\tag{9}
$$

In fact, in the base component the derivative of $qg$ gives $q'$, while the divergence of $n\,dr^2$ gives $-\varepsilon(n'+3Hn)$ since $\Box r=-3\varepsilon H$ and $\nabla_{\partial_r}dr=0$. For $G$ we have $p=3X$, $n=-2Y$, so (9) vanishes. For $S_{\rm cl}$, $n=N$ and

$$
p=3X+A(3FY-6HF')-3BX^2.
\tag{10}
$$

Indeed, the $rr$ component of $H^{(1)}$ is $-6HR'-\varepsilon R^2/2+6R(X+Y)$; that of $H^{(3)}$ is $-3\varepsilon X^2$, using $R_{ab}R^{ab}=9(X+Y)^2+3(3X+Y)^2$ in (1). These give (10). The $B$ terms in $p'+3HN$ cancel since $X'=2HY$. The coefficient of $A$ is

$$
\begin{aligned}
&(3FY-6HF')'+6H(F''-HF'+2FY)\\
&\qquad=3F(Y'+4HY)+(3Y-6H'-6H^2)F'\\
&\qquad=3FF'-3FF'=0,
\end{aligned}
$$

because $H'+H^2=X+Y$. Smoothness and symmetry follow directly from the formulas. No division by $H$ was used, so the computation includes the centre of a bounce. $\square$

## 3. The charts and their null lines

We now realize the four choices in (4) on the whole coordinate domain $\mathbb R^4$. Put

$$
\theta(r)=\int_0^r\frac{ds}{w(s)},\qquad
\lambda(r)=\int_0^r w(s)\,ds.
\tag{11}
$$

Throughout this section assume $w\ge w_*>0$; when $j=1$ also assume $|\theta(r)|<\pi/2$ for all $r$. The profiles below will satisfy these bounds. We use $r=r(\lambda)$, the smooth inverse of the second function in (11). It exists on the whole real line because $\lambda'>0$ and $|\lambda(r)|\ge w_*|r|$.

### 3.1. Slices and conformal maps

**Flat slices.** For $(\varepsilon,j)=(1,0)$ use $\gamma=dx^2+dy^2+dz^2$; for $(-1,0)$ use $\gamma=-dt^2+dy^2+dz^2$. The conformal maps are, respectively,

$$
\phi=(\theta(t),x,y,z),\qquad \phi=(t,\theta(x),y,z),
$$

with $\Omega=w(r)$ in both cases. The metrics are the spatially flat FRW metric and the static plane metric $dx^2+w(x)^2(-dt^2+dy^2+dz^2)$.

**Round slices, $(1,1)$.** Write $(x_1,x_2,x_3)=(x,y,z)$, $s_i=1/\cosh x_i$ and $T_i=\tanh x_i$. The map

$$
U=(-T_1,-s_1T_2,-s_1s_2T_3,s_1s_2s_3)
$$

parametrizes the open hemisphere $U_4>0$ of the unit $3$-sphere. Indeed $T_i^2+s_i^2=1$, and one recovers the $T_i$ in order from the first three coordinates by dividing out the preceding positive $s_i$. Its round metric, of sectional curvature $+1$, is

$$
\gamma=dU\cdot dU=s_1^2\,dx^2+s_1^2s_2^2\,dy^2+s_1^2s_2^2s_3^2\,dz^2.
$$

To see the diagonal form, each step $U=(-T_i,s_i V)$ with $V\cdot V=1$ contributes $s_i^2(dx_i^2+dV\cdot dV)$. The full spacetime uses this open chart, not an identification of $\mathbb R^3$ with the entire sphere.

Set $D=\cos\theta+U_4>0$, $P=(\sin\theta,U_1,U_2,U_3)$ and

$$
\phi=P/D,\qquad \Omega=wD.
$$

Since $m(P,P)=D(\cos\theta-U_4)$, the quotient rule for quadratic forms gives

$$
\begin{aligned}
D^2\phi^*m
 &=m(dP,dP)-d(\cos\theta-U_4)\,dD\\
 &=-d\theta^2+dU\cdot dU.
\end{aligned}
$$

Multiplying by $w^2$ verifies the required conformal representation.

**Anti-de Sitter slices, $(-1,1)$.** Use the Poincaré patch metric

$$
\gamma=dy^2+e^{-2y}(-dt^2+dz^2),\qquad
 g=dx^2+w(x)^2\gamma.
$$

Its three-dimensional sectional curvature is $-1$: the mixed and fibre curvature formulas preceding (8), applied with base $y$, sign $-1$, flat two-dimensional fibre and warp $e^{-y}$, both give $-1$. Take

$$
\phi=(t,e^y\cos\theta,e^y\sin\theta,z),\qquad \Omega=w e^{-y}.
$$

The two middle coordinates contribute $e^{2y}(dy^2+d\theta^2)$ to $\phi^*m$, proving the identity. All four metrics are smooth, diagonal with one negative time entry and three positive entries, and have $g^{00}<0$. Every conformal factor and map above is smooth throughout its chart.

### 3.2. Affine geodesics and achronality

Let $q(\theta)$ be a fibre geodesic of constant squared speed $\varepsilon$ in $\gamma$. Combine $r(\lambda)$ with $q(\theta(r(\lambda)))$ in the coordinate order of (4). With dots denoting $d/d\lambda$,

$$
\dot r=1/w,\qquad \dot\theta=1/w^2,\qquad
 g(k,k)=-\varepsilon/w^2+w^2\varepsilon/w^4=0.
$$

The base geodesic equation is $\ddot r+H/w^2=0$; the fibre equation reduces to $\ddot\theta+2H\dot r\dot\theta=0$ since $q$ is a geodesic. Both follow by differentiation. In particular, the affine tangent never vanishes. The following choices, written directly in the order $(t,x,y,z)$ with $\theta=\theta(r)$, give the desired curves:

$$
\begin{array}{c|l}
(\varepsilon,j)&\Gamma(\lambda)\\ \hline
(1,0)&(r,\theta,0,0)\\
(-1,0)&(\theta,r,0,0)\\
(1,1)&(r,\operatorname{arsinh}(\tan\theta),0,0)\\
(-1,1)&(\tan\theta,r,-\log\cos\theta,0).
\end{array}
\tag{12}
$$

The first two fibre curves are straight. The third traces $U=(-\sin\theta,0,0,\cos\theta)$, a unit-speed great circle arc. In the fourth, writing subscripts for $\theta$ derivatives, $t_\theta=\sec^2\theta$, $y_\theta=\tan\theta$. Thus $y_\theta^2-e^{-2y}t_\theta^2=-1$, and the two nontrivial fibre equations are

$$
t_{\theta\theta}-2y_\theta t_\theta=0,\qquad
y_{\theta\theta}-e^{-2y}t_\theta^2=0.
$$

This verifies all four choices. The angle bound keeps the last two in their charts at every finite $\lambda$.

The images of (12) under their respective conformal maps are

$$
(\theta,\theta,0,0),\quad(\theta,\theta,0,0),\quad
\tfrac12(\tan\theta,-\tan\theta,0,0),\quad
(\tan\theta,1,\tan\theta,0).
$$

Each lies on a single Minkowski null line. All four maps preserve the time orientation: $\partial_t$ is timelike and its image has positive time component. In the round case that component is $(1+U_4\cos\theta)/(w D^2)>0$; in the other cases it is $1$ or $1/w$. Since the differential takes timelike vectors to timelike vectors, it takes the entire future cone to the future cone.

For an absolutely continuous timelike competitor on a compact interval, composition with $\phi$ is absolutely continuous and the chain rule holds almost everywhere, by smoothness on a neighbourhood of the compact image. Writing its image as $(T,\mathbf X)$, one has $T'>|\mathbf X'|$ almost everywhere. Integration gives $\Delta T>|\Delta\mathbf X|$, impossible for two points on any one of the displayed null lines. This proves achronality with the full class of competitors in (3).

Finally, (7) and (11) give

$$
S(k,k)=-\frac{2Y}{w^2},\qquad
\mathcal I=-2\int_{\mathbb R}\frac{Y(r)}{w(r)}\,dr.
\tag{13}
$$

The change of variables is first valid on compact intervals. In both constructions $Y>0$, and the evaluations below establish absolute convergence on the whole line.

## 4. Flat slices: the two open regions

For $j=0$ choose positive rates $h,\mu$ and put

$$
w(r)=\cosh(\mu r)^{h/\mu},\qquad
T=\tanh(\mu r),\qquad \xi=T^2.
$$

Then $w\ge1$, $H=hT$ and $Y=H'=h\mu(1-\xi)>0$. From $dT=\mu(1-T^2)\,dr$, (13) becomes

$$
\mathcal I=-2h\int_{-1}^1(1-T^2)^{h/(2\mu)}\,dT,
\qquad -4h<\mathcal I<0.
\tag{14}
$$

To test the classical NEC, note that $F=H'+2H^2$ gives

$$
F''-HF'+2FY=H'''+3HH''+6(H')^2.
$$

Using $H''=-2\mu T H'$ and $H'''=2\mu^2(3\xi-1)H'$ in (7) gives

$$
\begin{aligned}
N&=Y\big[(1-\xi)L_0+\xi L_1\big],\\
L_0&=-2+4A\mu(3h-\mu),\\
L_1&=-2+4Bh^2+4A\mu(2\mu-3h).
\end{aligned}
\tag{15}
$$

As $\xi$ ranges over $[0,1)$, nonnegativity is equivalent to $L_0,L_1\ge0$; a negative limiting endpoint would already give negative values at finite $r$.

**Lemma 3.** Positive $h,\mu$ satisfying (15) with both endpoints nonnegative exist exactly when

$$
A\ne0,\qquad d:=B+9A>0.
\tag{16}
$$

*Proof.* Put $p=\mu/h>0$. Necessity follows from $A p(3-p)>0$, $B+A p(2p-3)>0$ and the identity

$$
d-\big[B+A p(2p-3)\big]=A(3-p)(2p+3)>0.
$$

Conversely, given (16), choose

$$
\begin{array}{c|cc}
 &s&p\\ \hline
 A>0&d/(18A+d)&3-s\\
 A<0&d/(d-22A)&3+s
\end{array}
\qquad
U_0=4|A|s,\qquad h=1+\frac{1}{U_0}+\frac{1}{d},\qquad \mu=ph.
\tag{17}
$$

In both cases $0<s<1$ and $p>2$. Hence $L_0+2=U_0 p h^2>2$ since $h\ge1$ and $U_0h\ge1$. For $A>0$,

$$
B+A p(2p-3)=d-9As+2As^2>d/2
$$

because $18As=d(1-s)<d$. For $A<0$ the same expression is

$$
d-9|A|s-2|A|s^2\ge d-11|A|s>d/2,
$$

using $22|A|s=d(1-s)<d$. Thus $L_1+2>2dh^2\ge2$. This proves sufficiency. $\square$

For $\alpha\ne0$ the cosmological sign therefore covers $\beta+9\alpha>0$ and the static sign covers $\beta+9\alpha<0$. For the latter the pair used in (17) is $(-\alpha,-\beta)$, but the tensor in the spacetime is still (1) at the requested $(\alpha,\beta)$. The two missing lines are genuine failures of this **profile** test, not conclusions about the whole model.

## 5. Curved slices: closing both exceptional lines

For $j=1$ choose $w_0,c>0$ with $C:=c^2>K:=w_0^{-2}$ and let

$$
w(r)=w_0\cosh(cr),\qquad T=\tanh(cr),\qquad \xi=T^2.
$$

The two parameters in (11) are now explicit:

$$
\theta(r)=\frac{\arctan(\sinh(cr))}{w_0 c},\qquad
\lambda(r)=\frac{w_0}{c}\sinh(cr).
$$

In particular $w\ge w_0$ and $|\theta|<\pi/(2w_0 c)<\pi/2$. Thus even the round ray fits inside a single open hemisphere for its entire affine life. Here

$$
H=cT,\quad u=K(1-\xi),\quad X=K+(C-K)\xi,
\quad Y=(C-K)(1-\xi)>0.
$$

Equation (13) gives the same value for both signs of the base:

$$
\mathcal I=-\frac{2(C-K)}{cw_0}\int_{-1}^1\sqrt{1-T^2}\,dT
=-\frac{\pi(C-K)}{cw_0}<0.
\tag{18}
$$

Equality $C=K$ would instead give $Y=0$, the reason for the strict separation of the two scales.

For the classical term, $X+Y=C$ implies $F=C+X$, $F'=2HY$ and $Y'=-2HY$. Consequently

$$
\frac{F''-HF'+2FY}{Y}
=2H'-6H^2+2(C+X)
=2\big[(2C+K)-(3C+K)\xi\big].
$$

The null inequality is again affine after dividing by $Y$:

$$
\begin{aligned}
N/Y&=(1-\xi)M_0+\xi M_1,\\
M_0&=-2+4K(A+B)+8AC,\\
M_1&=-2+4C(B-A).
\end{aligned}
\tag{19}
$$

Take $C=2K$. The conditions $M_0,M_1\ge0$ now read

$$
2K(B+5A)\ge1,\qquad 4K(B-A)\ge1.
$$

For every pair with $B+5A>0$ and $B>A$, an explicit simultaneous choice is

$$
K=\frac{1}{2(B+5A)}+\frac{1}{4(B-A)},\qquad
w_0=K^{-1/2},\qquad c=\sqrt{2K}.
\tag{20}
$$

Indeed the respective left sides are $1+(B+5A)/(2(B-A))$ and $1+2(B-A)/(B+5A)$, both greater than one. For $\varepsilon=1$ this yields the region $\beta>\alpha$, $\beta+5\alpha>0$; for $\varepsilon=-1$ it yields $\beta<\alpha$, $\beta+5\alpha<0$. We need only these sufficient regions, not an optimization over all curved profiles.

### Completion of the proof of Theorem 1

For clarity, the four sufficient sets and the parameters to use are

$$
\begin{array}{c|c|l}
(\varepsilon,j)&\text{parameters}&\text{conditions on }(\alpha,\beta)\\ \hline
(1,0)&(17)&\alpha\ne0,\quad \beta+9\alpha>0\\
(-1,0)&(17)&\alpha\ne0,\quad \beta+9\alpha<0\\
(1,1)&(20)&\beta>\alpha,\quad \beta+5\alpha>0\\
(-1,1)&(20)&\beta<\alpha,\quad \beta+5\alpha<0.
\end{array}
$$

If $\alpha=0$ and $\beta\ne0$, the sign of $\beta$ chooses the third or fourth row. If $\alpha\ne0$ but $\beta=-9\alpha$, the quantities $\beta-\alpha=-10\alpha$ and $\beta+5\alpha=-4\alpha$ have the same nonzero sign, again selecting one of those rows. All other nonzero pairs fall in the first two rows. Lemma 2 and the endpoint checks establish (2) in the entire chart. Section 3 supplies the complete achronal null geodesic, and (14) or (18) disproves (3) with an absolutely integrable contraction.

At the origin (1) vanishes identically. Every admitted total stress is then the classical stress and is pointwise nonnegative on null tangents. Integration proves (3). The case is nonvacuous, for instance on Minkowski space with zero source and a straight null line. $\square$

**Scale dependence of the choices.** The rates in (17) and (20) can become large near a boundary of a sufficient region. This is not necessary near any *nonzero* pair. For example, the following alternative choices are homogeneous under positive rescaling of both coefficients and use no small differences in denominators:

- If $|\beta|\le6|\alpha|$ away from the origin, take $\varepsilon=\operatorname{sgn}\alpha$, $j=0$, $p=\mu/h=8/3$ and $h^2=3/|\alpha|$. Then $A=|\alpha|$, $Ap(3-p)=8A/9$ and $B+Ap(2p-3)=B+56A/9\ge2A/9$. In (15) this gives $L_0+2=32/3$ and $L_1+2\ge8/3$.
- If $|\beta|>6|\alpha|$, take $\varepsilon=\operatorname{sgn}\beta$, $j=1$, $K=4/|\beta|$ and $C=2K$. Then $B=|\beta|$, $B+5A>B/6$ and $B-A>5B/6$. In (19) this gives $M_0+2>8/3$ and $M_1+2>80/3$.

These bounds ensure the same signs including on the dividing rays. They do not give uniform curvature control as the pair tends to the origin.

## 6. What changes under restrictions?

**Spatially flat cosmology alone.** The line $\alpha=0$ illustrates the role of the geometry particularly sharply. For any smooth positive $w(t)$ on the spatially flat FRW chart, if $\alpha=0$ and a complete null geodesic exists, the law forces $H\equiv0$. To see this, (7) reduces to

$$
(4\beta H^2-2)H'\ge0.
$$

For $\beta\le0$ this implies $H'\le0$ at once. If $\beta>0$, put $b=1/\sqrt{2\beta}$. On $-b<H<b$ we have $H'\le0$, so $H$ cannot cross any two levels in this interval upwards: between the last visit to the lower level and the first subsequent visit to the upper one, the mean value theorem would give a positive derivative. Thus $H(t_0)\ge b$ forces $H\ge b$ throughout the past of $t_0$, while $H(t_0)\le-b$ forces $H\le-b$ throughout its future. In the first case $w(t)\le w(t_0)e^{b(t-t_0)}$ for $t\le t_0$; in the second $w(t)\le w(t_0)e^{-b(t-t_0)}$ for $t\ge t_0$.

Either estimate makes $\int w\,dt$ finite at one end. But the time equation for **any** affine null geodesic here is $\ddot t+H\dot t^2=0$, by nullity and the connection in Section 2. Hence $w(t)\dot t$ is a nonzero constant: $\dot t=0$ would force zero tangent. The function $\int_0^{t(\lambda)}w(s)\,ds$ must therefore be affine with nonzero slope on $\mathbb R$, impossible if bounded at either end of the time axis. This excludes $|H|\ge b$ when $\beta>0$, proving $H'\le0$ for all $\beta$.

Now $H(t_0)>0$ bounds $H$ below by $H(t_0)$ throughout the past, and $H(t_0)<0$ bounds it above by $H(t_0)$ throughout the future. The same exponential estimates with $|H(t_0)|$ in place of $b$ exclude both possibilities. Thus $w$ is constant and the total null contraction vanishes. The result for $\alpha=0$, $\beta\ne0$ in Theorem 1 cannot be obtained by changing only the spatially flat scale factor.

**Global and matter assumptions.** The static examples do not provide globally hyperbolic counterexamples. Their conformal images are a spatial slab and a spatial wedge in Minkowski space, with unrestricted time. For the slab the width is finite because $w(r)\ge 2^{-h/\mu}e^{h|r|}$; the wedge has opening $\pi/(w_0c)<\pi$. In each case the conformal coordinates are one-to-one, and a bounded spatial segment can approach an omitted face. Place the tips of a causal diamond at the interior end of this segment at times $\pm T$ with $T$ greater than its length. The diamond contains a sequence at time zero approaching the omitted face, hence is not compact. The round example likewise uses an open hemisphere rather than a maximal spacetime. A classification with extra global hypotheses does not follow from this cover.

The classical energy density need not be nonnegative. For instance on the flat cosmological profile at $r=0$, (10) gives $S_{\rm cl}(\partial_t,\partial_t)=3\alpha h^2\mu^2$, negative when $\alpha<0$ even though (15) can hold. Neither a stronger energy law nor a fixed radiation or vacuum source can therefore be substituted in this proof. Nothing here establishes admissibility under order reduction, positivity of an effective coupling, small curvature, dynamical stability, or realization by a Hadamard state. In particular the theorem is not a disproof of a general quantum-field-theoretic version of the conjecture in [1].

## 7. Formal certificate

The equivalence of Theorem 1 is the first conjunct of the Lean 4 / Mathlib declaration `MasterConjecture.m2_iff` in project `anec-m2-iff`. In the locked notation this conjunct is

```lean
∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)
```

Here `A_true` imposes no additional predicate, and `MC` includes the integrability premise of (3). The local certificate record identifies the following files by SHA-256:

- `Challenge.lean`: `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`
- `src/Main.lean`: `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`

Comparator records **67** (plain) and **71** (paranoid) both report acceptance with exit code zero for these hashes. The recorded axiom dependencies are `propext`, `Classical.choice` and `Quot.sound`. These identifiers give provenance, not public download locations. The certificate concerns the formal statement; the common signed calculation, integral evaluations and scope comparisons above are given as mathematical arguments in their own right.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/html/0705.3193v2), *Physical Review D* **76**, 064001 (2007).
2. E. E. Flanagan and R. M. Wald, [Does back reaction enforce the averaged null energy condition in semiclassical gravity?](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.54.6233), *Physical Review D* **54**, 6233 (1996).
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/html/0910.5925v2), arXiv:0910.5925.
4. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.28.271), *Physical Review D* **28**, 271 (1983).
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), arXiv:2308.11040.
6. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://journals.aps.org/prd/abstract/10.1103/mn3v-myzc), *Physical Review D* **113**, 083530 (2026).
7. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/html/2605.18965), arXiv:2605.18965, especially §2 and Theorem 1.
8. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260), arXiv:hep-th/0602260.
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628), arXiv:1211.4628, especially pp. 3–5.
10. M. Asorey, E. V. Gorbar and I. L. Shapiro, [Universality and Ambiguities of the Conformal Anomaly](https://arxiv.org/pdf/hep-th/0307187), arXiv:hep-th/0307187, §2, Eqs. (12)–(15).
