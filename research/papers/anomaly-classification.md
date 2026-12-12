# Achronal null energy in a local conformal-anomaly model: classification of the coefficient plane

## Abstract

Consider the Einstein equation on a conformally flat Lorentzian chart, with total source $G$ split into a conserved residual tensor $S_{\rm res}=G-T^Q$ obeying the pointwise null energy condition plus a prescribed local conformal-anomaly tensor $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$. For which real coefficients $(\alpha,\beta)$ must the **total** source have nonnegative integral on every complete achronal null geodesic on which its null contraction is integrable? We prove that $\alpha=\beta=0$ is both necessary and sufficient. For every other pair we construct an explicit solution with a strictly negative, absolutely convergent integral. A common warped-product calculation pairs expanding/contracting cosmologies with static warped metrics: the residual null inequality changes by reversing both anomaly coefficients, while the total null contraction retains its sign. Flat slices cover the complement of two lines in coefficient space; a round open hemisphere and an anti-de Sitter Poincaré slicing cover the missing rays. Every witness in the constructed cover lies in the strong-curvature regime relative to the anomaly scale—for example, on the curved $\alpha=0$ branch $\lvert\beta R\rvert$ ranges over $[27/2,18)$ (supremum $18$, unattained), on the scale-homogeneous cover $\sup\lvert\alpha R\rvert=48$ (flat) and $\sup\lvert\beta R\rvert=96$ (curved), and the effective null-Ricci coupling becomes negative somewhere on every strict witness. Moreover, the static charts are not globally hyperbolic and the round chart is an open hemisphere (though the full-sphere extension is globally hyperbolic and $C^0$-inextendible analytically). The result is an exact classification for an unrestricted local curvature law, not a physical disproof of semiclassical achronal ANEC or a construction of quantum states or realized matter.

## 1. The question and its scope

In a self-consistent energy condition the tensor being averaged must source the very metric that determines the null geodesic. Graham and Olum [1, Condition 1] proposed an achronal version of this principle for semiclassical gravity, with the domain of validity of that theory explicitly in view. Here we ask a narrower mathematical question about a specified local curvature law, but we allow **all** its solutions in the chart class below. This second choice matters: no additional criterion selects a perturbative branch, bounds the curvature, or restricts the global causal structure beyond the stated hypotheses.

The distinction between the total and residual sources makes the problem nontrivial. Prescribing a metric fixes the total source $G$ by the Einstein equation. It also fixes the only possible residual tensor $S_{\rm res}=G-T^Q$ after the anomaly term is subtracted. To obtain a counterexample one must make this difference nonnegative in **every** null direction at **every** point, while the original tensor has a negative average on a complete achronal ray. We solve these two sign problems simultaneously.

### 1.1. Conventions, notation, and statement

Work in units $8\pi G_{\rm N}=1$ on $\mathbb R^4$ with coordinates $(t,x,y,z)$. To avoid symbol collisions across sections and companion papers, we collect the main notation below:

| Symbol | Meaning |
| --- | --- |
| $g,m$ | Lorentzian metric on $\mathbb R^4$ and Minkowski metric $\operatorname{diag}(-1,1,1,1)$ |
| $\alpha,\beta$ | anomaly coefficients (dimension length squared); signed pair $(A,B)=(\varepsilon\alpha,\varepsilon\beta)$ |
| $T^Q,S,S_{\rm res}$ | local anomaly tensor (1), total stress $G$, and conserved residual tensor $G-T^Q$ |
| $\varepsilon,j$ | base sign ($\varepsilon=1$ cosmological, $-1$ static) and slice index ($j=0$ flat, $1$ curved) |
| $w,H,u,X,Y,F$ | warp factor and warped-product invariants (5); note $R=6\varepsilon F$ ($F$ is not the effective coupling) |
| $\Pi,N$ | residual base component $(S_{\rm res})_{rr}$ in (10) and null coefficient in (7) |
| $f_R,J$ | scalar-sector coupling $1-\alpha R/3=1-2AF$ and effective null-Ricci coupling $f_R-2BX$ |
| $p,\nu$ | flat rate ratio $\mu/h$ in §4; inverse variation length ($\mu$ flat, $c$ curved) |
| $\theta,\lambda,k$ | conformal base parameter, affine parameter (11), and null tangent $d\Gamma/d\lambda$ |

A spacetime is a smooth metric $g$ of signature $(-,+,+,+)$ with $g^{00}<0$ everywhere. The future timelike cone is selected by $dt>0$. The conformal-flatness hypothesis used here is the existence of **one** smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and one smooth positive function $\Omega$ on the chart such that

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

Both $\alpha$ and $\beta$ range independently over $\mathbb R$. Equation (1) defines the model, whose local tensor structure on conformally flat backgrounds originates in the conformal-anomaly calculations of Brown and Cassidy [11]. For comparison, the tensors $\bar I$ and $\bar H$ of Urban and Olum [3, Eqs. (28)–(32)] are respectively $H^{(1)}$ and $-H^{(3)}$ on the transformed metric. Thus their local terms correspond algebraically to $\alpha=\gamma_{\rm UO}$ and $\beta=-2\beta_{\rm UO}$, before any overall change of units. We do not identify arbitrary coefficients with field content or the entire stress tensor of a state.

The two coefficients have different renormalization status. Tracing (1) in four dimensions gives

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad
\operatorname{tr}_g H^{(3)}=\tfrac13 R^2-R_{ab}R^{ab}.
$$

For vanishing Weyl tensor, $R_{abcd}R^{abcd}=2R_{ab}R^{ab}-R^2/3$. Thus with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$,

$$
\operatorname{tr}_g T^Q=\alpha\Box R-\tfrac{\beta}{2}E_4.
$$

**Field-content dictionary and scheme dependence.** Restoring $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=\hbar G_{\rm N}$, and multiplying the physical renormalized trace anomaly by $\kappa=8\pi G_{\rm N}$ puts (1) into Einstein units. For $N_s$ real conformally coupled scalars, $N_D$ massless Dirac fermions, and $N_v$ Maxwell vectors in the conformal vacuum [3, 5, 12], matching the trace coefficients gives

$$
\alpha=\frac{\ell_{\rm P}^2}{360\pi}(N_s+6N_D+vN_v)+\Delta\alpha,\qquad
\beta=\frac{\ell_{\rm P}^2}{360\pi}(N_s+11N_D+62N_v),
$$

where $v=+12$ in dimensional regularization and $v=-18$ in zeta-function or point-splitting regularization [12], and $\Delta\alpha\in\mathbb R$ represents the arbitrary finite local $R^2$ counterterm [9, §3; 10, §2]. Indeed, for a compactly supported infinitesimal Weyl rescaling $\delta g_{ab}=2\sigma g_{ab}$, one has $\delta R=-2\sigma R-6\Box\sigma$; the variation of $\sqrt{-g}\,R^2$ is then $-12\sqrt{-g}\,R\Box\sigma$, giving $-12\sigma\Box R$ against the volume measure after integration by parts (the opposite sign in [10, §2, Eqs. (12)–(15)] reflects their negative Weyl derivative). Thus a finite counterterm can shift $\alpha$ (including tuning $\alpha=0$), whereas standard free conformal fields always give $\beta>0$. Here each pair $(\alpha,\beta)\in\mathbb R^2$ specifies a fixed split of the field equation: changing $\alpha$ without a compensating change elsewhere changes the residual tensor tested for NEC, so the theorem is not an assertion of scheme independence.

A stress tensor is smooth, symmetric and covariantly conserved, $\nabla^a S_{ab}=0$. The law $\mathcal T_{\alpha,\beta}(g)$ requires conformal flatness as above and admits stress tensors $S$ of the form

$$
S=S_{\rm res}+T^Q[\alpha,\beta;g],\qquad
S_{\rm res}(v,v)\ge 0\quad\text{whenever }g(v,v)=0,
\tag{2}
$$

where $S_{\rm res}$ is itself a stress tensor (referred to in the formal specification as `Scl`, a label for the residual remainder rather than an assumed physical matter system). The inequality in (2) is the pointwise null energy condition (NEC) on the **residual tensor** $S_{\rm res}=G-T^Q$; it imposes no equation of state, microscopic Lagrangian, or underlying field equations beyond conservation, symmetry, and smoothness. The field equation for the pair $(g,S)$ is $G_{ab}=S_{ab}$ in all components throughout the chart.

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

Flanagan and Wald [2] studied backreaction perturbatively about Minkowski space, using reduction of order and, for positivity results, transverse averaging; see Kontou and Sanders [13] for a broader review of energy conditions in general relativity and QFT, including the status of achronal ANEC. Urban and Olum [3, §III] exhibited anomalous ANEC violation on prescribed conformally flat backgrounds. Our condition uses an unsmeared affine integral and the unreduced equation, and tests the residual source $G-T^Q$ rather than just the sign of the quantum term. Conversely, we do not construct a state whose renormalized stress realizes (1).

Anomaly-driven cosmological models and bounces have a long history, beginning with Fischetti, Hartle, and Hu [14] and Starobinsky [15] (see also Anderson [4] and Gao, Anderson, and Link [5] for flat and closed models with classical radiation and order reduction, and Hawking, Hertog, and Reall [12] for closed-slice anomaly cosmology, whose continued de Sitter bounce has $cw_0=1$ and therefore $Y=0$ rather than our strict $Y>0$ sign). For perturbative semiclassical gravity, Simon [16] and Parker and Simon [17] showed that restricting to perturbatively expandable solutions reduces the fourth-order equations to second order and excludes nonperturbative high-curvature branches; our classification intentionally omits order reduction in order to characterize the exact fourth-order law (1)–(2). Similarly, Jordan-frame energy-condition analyses of $f(R)$ gravity such as Santos et al. [18] separate matter from effective focusing under $f_R>0$, a condition that fails on our flat witnesses (Section 6). Independently of a matter decomposition, Burwig and Easson [6, 7] established an affine-ANEC obstruction in complete nonstatic flat and open Friedmann–Robertson–Walker (FRW) cosmologies. In particular, the negative total integral for our flat cosmological profiles is not the classification problem. It is the compatibility of that sign with (2) for specified coefficients that needs proof.

The pairing of flat or closed cosmologies with Minkowski- or anti-de Sitter-sliced domain walls has a precedent in the Einstein–scalar correspondence of Skenderis and Townsend [8, Eqs. (2)–(6)]. Here the sign change concerns two local curvature coefficients in an inequality, not a scalar potential.

**The static plane calculation.** Nakayama [9, PDF Eqs. (2), (6)–(7)] considered the same metric $dr^2+e^{2f(r)}(-dt^2+dy^2+dz^2)$, writing $A(r)$ for our $f=\log w$. His tensor $I$ is $H^{(1)}$, and his mixed-component difference is

$$
I^t{}_t-I^r{}_r=12P_f,\qquad
P_f=f^{(4)}+3f'f'''+6(f'')^2.
$$

The radial null vector $\partial_r+e^{-f}\partial_t$ gives the **opposite** difference, $I^r{}_r-I^t{}_t$. Thus the $H^{(1)}$ contribution to the residual null contraction is $-2\alpha P_f$. After setting the $\Box R$ coefficient $b'$ to zero by a counterterm, Nakayama's Eq. (16) gives the non-anomalous source difference

$$
T^r{}_r-T^t{}_t=-\bigl(2+4a(f')^2\bigr)f''.
$$

This agrees with our static flat reduction $N=-(2+4\beta(f')^2)f''-2\alpha P_f$ at $\alpha=0$, with $a$ in the slot of $\beta$ (Sections 2 and 4). The match is strictly between **displayed reduced equations**, not a universal field-content normalization: in our conventions (1) has trace $-\beta E_4/2$ (vs. $+aE_4$ in [9, Eq. (10)]), and with $\bar H=-H^{(3)}$ Lemma 2 gives $\bar H^r{}_r-\bar H^t{}_t=4(f')^2f''$ (so a prefactor $2a$ would yield $8a(f')^2f''$ rather than $4a(f')^2f''$). We therefore work strictly from (1) throughout without inferring a normalization from [9, Eqs. (15)–(16)] or alleging an error in [9].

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
S=G,\qquad S_{\rm res}=G+\tfrac{\alpha}{6}H^{(1)}+\beta H^{(3)}.
\tag{6}
$$

It enforces the field equation and decomposition identically. The differential conservation and null inequalities are separate conditions.

**Lemma 2 (signed reduction).** Both tensors in (6) are smooth, symmetric and conserved. For every null vector $v$,

$$
\begin{aligned}
S(v,v)&=-2Y(v^r)^2,\\
S_{\rm res}(v,v)&=N(v^r)^2,\\
N&=-2Y+2A\bigl(F''-HF'+2FY\bigr)+4BXY.
\end{aligned}
\tag{7}
$$

Thus the residual NEC is exactly $N\ge0$ everywhere. In contrast, strict negativity of the total contraction in directions with $v^r\ne0$ is exactly $Y>0$, independent of the sign choice in (4).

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

For conservation, write a tensor of this block form as $P=q_0 g+n\,dr^2$, with $\Pi:=P_{rr}=-\varepsilon q_0+n$. Here $\Pi$ denotes a coordinate component (equal to energy density when $\varepsilon=1$ and radial pressure when $\varepsilon=-1$). The connection above gives

$$
\nabla^a P_{ai}=0,\qquad \nabla^aP_{ar}=-\varepsilon(\Pi'+3Hn).
\tag{9}
$$

In fact, in the base component the derivative of $q_0 g$ gives $q_0'$, while the divergence of $n\,dr^2$ gives $-\varepsilon(n'+3Hn)$ since $\Box r=-3\varepsilon H$ and $\nabla_{\partial_r}dr=0$. For $G$ we have $\Pi=3X$, $n=-2Y$, so (9) vanishes. For $S_{\rm res}$, $n=N$ and

$$
\Pi=3X+A(3FY-6HF')-3BX^2.
\tag{10}
$$

Indeed, the $rr$ component of $H^{(1)}$ is $-6HR'-\varepsilon R^2/2+6R(X+Y)$; that of $H^{(3)}$ is $-3\varepsilon X^2$, using $R_{ab}R^{ab}=9(X+Y)^2+3(3X+Y)^2$ in (1). These give (10). The $B$ terms in $\Pi'+3HN$ cancel since $X'=2HY$. The coefficient of $A$ is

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

To test the residual NEC, note that $F=H'+2H^2$ gives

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

For the residual term, $X+Y=C$ implies $F=C+X$, $F'=2HY$ and $Y'=-2HY$. Consequently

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

At the origin (1) vanishes identically. Every admitted total stress is then the residual stress and is pointwise nonnegative on null tangents. Integration proves (3). The case is nonvacuous, for instance on Minkowski space with zero source and a straight null line. $\square$

**Scale dependence of the choices (analytical).** The rates in (17) and (20) can become large near a boundary of a sufficient region, and (17) adds a dimensionless $1$ to inverse-length-squared terms (implicitly fixing a length unit). This is not necessary near any *nonzero* pair. For example, the following alternative choices are homogeneous under positive rescaling of both coefficients and use no small differences in denominators:

- If $|\beta|\le6|\alpha|$ away from the origin, take $\varepsilon=\operatorname{sgn}\alpha$, $j=0$, $p=\mu/h=8/3$ and $h^2=3/|\alpha|$. Then $A=|\alpha|$, $Ap(3-p)=8A/9$ and $B+Ap(2p-3)=B+56A/9\ge2A/9$. In (15) this gives $L_0+2=32/3$ and $L_1+2\ge8/3$.
- If $|\beta|>6|\alpha|$, take $\varepsilon=\operatorname{sgn}\beta$, $j=1$, $K=4/|\beta|$ and $C=2K$. Then $B=|\beta|$, $B+5A>B/6$ and $B-A>5B/6$. In (19) this gives $M_0+2>8/3$ and $M_1+2>80/3$.

These bounds ensure the same signs including on the dividing rays. They do not give uniform curvature control as the pair tends to the origin.

## 6. Regime, global extensions, and restrictions (analytical)

All results in this section are analytical scope analyses of the cover in Sections 2–5 and are outside the formal certificate of Section 7.

**Curvature scales, variation rates, and coupling sign.** By (8), $|R|=6F$, which equals $6h^2[p+(2-p)\xi]$ on flat slices and $6K(3+\xi)$ on curved slices with $C=2K$. Writing $D:=\max(|\alpha|,|\beta|)$ (dimension length squared) and $\nu\in\{\mu,c\}$ for the inverse variation length along the unit base direction, one has $|Y''(0)|/Y(0)=2\nu^2$. Every recipe in Sections 4–5 sits in the strong-curvature, rapid-variation regime relative to $D$:

- On the curved $\alpha=0$ recipe (20), $K=3/(4|\beta|)$ and $|\beta R|=\frac92(3+\xi)\in[27/2,18)$: the value $18$ is an **unattained supremum** as $|r|\to\infty$, not a maximum. Here $|\beta|c^2=3/2$, $f_R=1$, and $J=1-2BX\in(-2,-1/2]$.
- On the scale-homogeneous cover of Section 5, the flat branch has $|\alpha R|=48-12\xi\in(36,48]$, $|\alpha|\mu^2=64/3$, and $\inf f_R=-15$ (with $\inf J=-17$ at $\alpha=\beta>0$); the curved branch has $|\beta R|=24(3+\xi)\in[72,96)$ and $|\beta|c^2=8$.
- For **every** recipe in (17), (20), or Section 5, both $D\sup|R|$ and $2D\nu^2$ exceed $1$: in (15), $Ap(3-p)h^2\ge1/2$ forces $Dh^2\ge2/9$ for $A>0$ and $B+Ap(2p-3)\le D$ forces $Dh^2\ge1/2$ for $A<0$ (both with $p>2$, giving $D\sup|R|>8/3$ and $2D\mu^2>16/9$); in (20), $B>0$ and $A/B\in(-1/5,1)$ give $D=B$ and $DK\ge(7+2\sqrt{10})/24>0.555$ (so $D\sup|R|=24DK>13.3$ and $2Dc^2=4DK>2.22$); and on the curved Section 5 branch $DK=4$ gives $D\sup|R|=96$ and $2Dc^2=16$. (Even for arbitrary $C>K$ in (19), $C(B-A)\ge1/2$ still forces $DC\ge1/4$ and $D\sup|R|=12DC\ge3$.)
- Using the field-content dictionary of Section 1.1 with $\alpha$ tuned to $0$ by a finite counterterm, (20) gives $\sup\ell_{\rm P}^2|R|=6480\pi/(N_s+11N_D+62N_v)$. Large species multiplicity lowers the curvature in Planck units without reducing the dimensionless anomaly-unit ratio $|\beta R|$ or making the higher-derivative terms perturbative.
- Moreover, along the null line (12), equation (7) rewrites as

$$
\frac{N}{w^2}=J\,R_{kk}-\frac{d^2 f_R}{d\lambda^2},\qquad
f_R:=1-\frac{\alpha}{3}R=1-2AF,\qquad J:=f_R-2BX,
$$

since $df_R/d\lambda=-2AF'/w$ and $R_{kk}=-2Y/w^2$. On every displayed profile $df_R/d\lambda\to0$ at both ends and all terms are integrable; because $R_{kk}<0$ and $N>0$ everywhere, integrating over $\mathbb R$ forces $J<0$ somewhere on **every** strict witness in the cover. This obstructs importing these witnesses into a positive-coupling subclass, without asserting a stability theorem.

**Spatially flat cosmology alone.** The line $\alpha=0$ illustrates the role of the geometry particularly sharply. For any smooth positive $w(t)$ on the spatially flat FRW chart, if $\alpha=0$ and a complete null geodesic exists, the law forces $H\equiv0$. To see this, (7) reduces to

$$
(4\beta H^2-2)H'\ge0.
$$

For $\beta\le0$ this implies $H'\le0$ at once. If $\beta>0$, put $b=1/\sqrt{2\beta}$. On $-b<H<b$ we have $H'\le0$, so $H$ cannot cross any two levels in this interval upwards: between the last visit to the lower level and the first subsequent visit to the upper one, the mean value theorem would give a positive derivative. Thus $H(t_0)\ge b$ forces $H\ge b$ throughout the past of $t_0$, while $H(t_0)\le-b$ forces $H\le-b$ throughout its future. In the first case $w(t)\le w(t_0)e^{b(t-t_0)}$ for $t\le t_0$; in the second $w(t)\le w(t_0)e^{-b(t-t_0)}$ for $t\ge t_0$.

Either estimate makes $\int w\,dt$ finite at one end. But the time equation for **any** affine null geodesic here is $\ddot t+H\dot t^2=0$, by nullity and the connection in Section 2. Hence $w(t)\dot t$ is a nonzero constant: $\dot t=0$ would force zero tangent. The function $\int_0^{t(\lambda)}w(s)\,ds$ must therefore be affine with nonzero slope on $\mathbb R$, impossible if bounded at either end of the time axis. This excludes $|H|\ge b$ when $\beta>0$, proving $H'\le0$ for all $\beta$.

Now $H(t_0)>0$ bounds $H$ below by $H(t_0)$ throughout the past, and $H(t_0)<0$ bounds it above by $H(t_0)$ throughout the future. The same exponential estimates with $|H(t_0)|$ in place of $b$ exclude both possibilities. Thus $w$ is constant and the total null contraction vanishes. The result for $\alpha=0$, $\beta\ne0$ in Theorem 1 cannot be obtained by changing only the spatially flat scale factor.

**Global hyperbolicity, full-sphere extension, and static throats.** The four certified charts behave differently under global causal and extension tests:

- *Flat cosmology $(1,0)$ and full round extension $\mathbb R\times S^3$:* The certified round chart in Section 3.1 uses an open hemisphere $U_4>0$, which is extendible and loses off-axis geodesics at the equator in finite affine time (with noncompact causal diamonds accumulating there). Passing analytically to the full round spatial extension $\mathbb R\times S^3$ preserves all local tensor identities and energy conditions by homogeneity. On both the flat cosmology and $\mathbb R\times S^3$, complete spatial slices and finite conformal speed make cosmic time a Cauchy function, hence both are globally hyperbolic. On $\mathbb R\times S^3$, every segment of the great-circle null line has conformal duration $\Delta\theta<\pi/(cw_0)<\pi$, equal to its spherical distance below the antipodal cut; any absolutely continuous timelike competitor would have strictly smaller spatial length, preserving achronality globally. Moreover, for any geodesic of $g=-dt^2+w(t)^2\gamma$ on a complete spatial slice, $w^2$ times the spatial velocity is parallel along the projection with constant norm $L$, so $\dot t^2=L^2/w^2-g(\dot\Gamma,\dot\Gamma)$ stays bounded by $w\ge w_*>0$, yielding completeness for all causal types (timelike, null, and spacelike). By Galloway, Ling, and Sbierski [19, Theorem 1], timelike completeness and global hyperbolicity imply **$C^0$-inextendibility** for both full cosmologies. This full-sphere extension is analytical and is **not** the single certified chart of Section 7.
- *Static flat slab $(-1,0)$ and AdS-sliced static throat $(-1,1)$:* Neither static chart is globally hyperbolic. Their conformal images are a finite-width spatial slab (since $w(r)\ge 2^{-h/\mu}e^{h|r|}$) and a spatial wedge of opening $\pi/(w_0 c)<\pi$ in Minkowski space, with unrestricted time. A bounded spatial segment approaching an omitted face yields a causal diamond containing a sequence at time zero approaching that face, hence not compact. The two static cases also differ in completeness: the flat static slab is already geodesically complete (via fibre parameter $d\tau/d\lambda=w^{-2}$, conserved fibre squared speed $J_f$, and bounded $\dot r^2=g(\dot\Gamma,\dot\Gamma)-J_f/w^2$), hence smoothly inextendible, whereas the Poincaré AdS$_3$ fibre in Section 3.1 is null-incomplete (at fixed $r$, a fibre null line $t=e^y$ reaches $e^y=\infty$ in finite affine parameter $\int d(e^y)/(e^y)^2$). Replacing the Poincaré patch analytically by the universal cover $\widetilde{\mathrm{AdS}}_3$ restores geodesic completeness (hence smooth inextendibility) and preserves achronality of the distinguished line (since the optical distance across the global AdS slice between endpoints separated by $\Delta\theta<\pi$ is at least $|\Delta\theta|$), while noncompact diamonds still persist at the conformal boundary; $C^0$-inextendibility of the complete static models is unchecked. Consequently, a classification with global hyperbolicity imposed across the whole $(\alpha,\beta)$ plane does not follow from this cover.

**Residual versus total energy conditions.** Because $Y>0$ and $N\ge0$ on all four witness families, both the total tensor $G$ (null coefficient $-2Y<0$) and the anomaly tensor $T^Q=G-S_{\rm res}$ (null coefficient $-2Y-N<0$) violate NEC, WEC, DEC, and SEC at every point of every nonzero-parameter witness; at the Minkowski zero-source control all three tensors satisfy all four conditions. For the **residual tensor** $S_{\rm res}$, orthonormal density and principal pressures are $(\Pi;\,N-\Pi,N-\Pi,N-\Pi)$ for $\varepsilon=1$ and $(N-\Pi;\,\Pi,\Pi-N,\Pi-N)$ for $\varepsilon=-1$. Given $N\ge0$, WEC/DEC/SEC reduce to global nonnegativity of the quadratics in $\xi\in[0,1)$: $(\Pi,\,2\Pi-N,\,3N-2\Pi)$ for $\varepsilon=1$, and $(N-\Pi,\,N-2\Pi,\,2\Pi-N)$ for $\varepsilon=-1$. These signs are parameter-dependent:

| Representative witness ($S_{\rm res}$, global) | NEC | WEC | DEC | SEC |
| --- | :---: | :---: | :---: | :---: |
| Total $G$ or anomaly $T^Q$ (all four witness families) | fails | fails | fails | fails |
| Flat homogeneous (§5, $A=B=3,h^2=1,p=8/3$), cosmo or static | holds | fails | fails | fails |
| Flat homogeneous (§5, $A=3,B=0,h^2=1,p=8/3$), cosmo / static | holds | holds / fails | holds / fails | fails / holds |
| Curved (20) at $\alpha=0$ ($A=0,B=3/4,K=1$), cosmo / static | holds | fails / holds | fails / fails | holds / fails |
| Curved (20) at $\beta=-9\alpha$ or §5 curved ($A=0,B=4,K=1$), cosmo / static | holds | fails / holds | fails / holds | holds / fails |

In particular, on the flat cosmological profile at $r=0$, (10) gives $S_{\rm res}(\partial_t,\partial_t)=3\alpha h^2\mu^2$, negative whenever $\alpha<0$. On any strict witness ($N>0$), one can formally reconstruct an engineered canonical scalar field $\psi'=\sqrt{N}$ with potential $V(\psi(r))=\varepsilon(\Pi-N/2)$ reproducing the blocks of $S_{\rm res}$ via (9), but this solution-dependent potential need not be positive, universal, or stable. Neither a stronger energy condition, a fixed radiation or vacuum source, order reduction, positive effective coupling, small curvature, dynamical stability, nor realization by a Hadamard quantum state is established here. In particular, Theorem 1 is not a disproof of a general quantum-field-theoretic version of the conjecture in [1].

## 7. Formal certificate and verification boundaries

The equivalence of Theorem 1 is the first conjunct of the Lean 4 / Mathlib declaration `MasterConjecture.m2_iff` in project [`anec-m2-iff`](../proofs/anec-m2-iff/). In the locked notation of [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean) this conjunct is

```lean
∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)
```

Here `A_true` imposes no additional admissibility predicate, `T_anom` encodes (1)–(2) on conformally flat $\mathbb R^4$ charts, and `MC` includes the integrability premise of (3). The remaining conjuncts of `m2_iff` concern a partial WEC restriction (`T_anomW`) and are not part of Theorem 1. The repository proof archive records the following SHA-256 digests and local comparator receipts ([`receipts.json`](../proofs/anec-m2-iff/receipts.json)):

- [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean): `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`
- [`src/Main.lean`](../proofs/anec-m2-iff/src/Main.lean): `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`

Local comparator records **67** (plain) and **71** (paranoid) both report acceptance with exit code zero (Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, axioms `propext`, `Classical.choice`, `Quot.sound`); replay instructions and provenance limits are documented in [`research/proofs.md`](../proofs.md). No independent third-party replay is claimed here, and human specialist review in quantum field theory on curved spacetime remains outstanding. **Formal versus analytical boundary:** the Lean theorem certifies the biconditional of Theorem 1 (existential failure of `MC` for $(\alpha,\beta)\ne(0,0)$ and truth at $(0,0)$); the unified signed reduction, strict pointwise negativity, closed-form integral evaluations (14) and (18), Lemma 3 necessity, the scale-homogeneous cover of Section 5, and all regime, rigidity, global-extension, and energy-condition analyses in Section 6 are mathematical arguments outside that certificate.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/html/0705.3193v2), *Physical Review D* **76**, 064001 (2007).
2. É. É. Flanagan and R. M. Wald, [Does back reaction enforce the averaged null energy condition in semiclassical gravity?](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.54.6233), *Physical Review D* **54**, 6233 (1996).
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/html/0910.5925v2), *Physical Review D* **81**, 024039 (2010), arXiv:0910.5925.
4. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.28.271), *Physical Review D* **28**, 271 (1983).
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/abs/2308.11040), arXiv:2308.11040.
6. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://journals.aps.org/prd/abstract/10.1103/mn3v-myzc), *Physical Review D* **113**, 083530 (2026), arXiv:2510.13971.
7. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/html/2605.18965), arXiv:2605.18965, especially §2 and Theorem 1.
8. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260), arXiv:hep-th/0602260.
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628), arXiv:1211.4628, especially pp. 3–5.
10. M. Asorey, E. V. Gorbar and I. L. Shapiro, [Universality and Ambiguities of the Conformal Anomaly](https://arxiv.org/pdf/hep-th/0307187), arXiv:hep-th/0307187, §2, Eqs. (12)–(15).
11. L. S. Brown and J. P. Cassidy, [Stress tensors and their trace anomalies in conformally flat space-time](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.16.1712), *Physical Review D* **16**, 1712 (1977).
12. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/abs/hep-th/0010232), *Physical Review D* **63**, 083504 (2001), arXiv:hep-th/0010232.
13. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Classical and Quantum Gravity* **37**, 193001 (2020), arXiv:2003.01815.
14. M. V. Fischetti, J. B. Hartle and B. L. Hu, [Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.20.1757), *Physical Review D* **20**, 1757 (1979).
15. A. A. Starobinsky, [A new type of isotropic cosmological models without singularity](https://doi.org/10.1016/0370-2693(80)90670-X), *Physics Letters B* **91**, 99 (1980).
16. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.41.3720), *Physical Review D* **41**, 3720 (1990).
17. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Physical Review D* **47**, 1339 (1993), arXiv:gr-qc/9211002.
18. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Physical Review D* **76**, 083513 (2007), arXiv:0708.0411.
19. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Communications in Mathematical Physics* **359**, 937 (2018), arXiv:1704.00353.
