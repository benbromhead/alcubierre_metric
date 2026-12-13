# Achronal null energy in a local conformal-anomaly model: classification of the coefficient plane

## Abstract

On a conformally flat $\mathbb R^4$ chart, prescribe $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ and require the conserved residual $G-T^Q$ to obey the pointwise null energy condition. We show that the **total** source $G$ has nonnegative affine integral on every complete achronal null geodesic with integrable contraction, for every admitted solution, exactly when $\alpha=\beta=0$. At any other pair the contraction can be strictly negative everywhere on such a line and absolutely integrable. Reversing the causal type of a warped base reverses both coefficients in the residual inequality. Flat cosmologies and static planes then cover all but two lines in coefficient space; an open round hemisphere and a static anti-de Sitter patch supply the missing rays.

Only the chosen geodesic must be complete. The static charts are not globally hyperbolic; the full round extension is globally hyperbolic but is not the chart in the theorem. The examples are not perturbatively small. On the curved $\alpha=0$ construction (20), $\lvert\beta R\rvert\in[27/2,18)$, the relative second derivative of the Ricci splitting in units of $\lvert\beta\rvert$ has supremum $6$, and the null-Ricci multiplier has infimum $-2$ even though the scalar action derivative is $1$. Every recipe fails both scale tests and has negative null-Ricci multiplier somewhere. This is an exact local-law classification, not a quantum-state construction or a disproof of semiclassical achronal ANEC.

## 1. The question and its scope

In a self-consistent energy condition the tensor being averaged must source the very metric that determines the null geodesic. Graham and Olum [1, Condition 1] proposed an achronal version of this principle for semiclassical gravity, with the domain of validity of that theory explicitly in view. Here we ask a narrower mathematical question about a specified local curvature law, but we allow **all** its solutions in the chart class below. This second choice matters: no additional criterion selects a perturbative branch, bounds the curvature, or restricts the global causal structure beyond the stated hypotheses.

The distinction between the total and residual sources makes the problem nontrivial. Prescribing a metric fixes the total source $G$ by the Einstein equation. It also fixes the only possible residual tensor $S_{\rm res}=G-T^Q$ after the anomaly term is subtracted. To obtain a counterexample one must make this difference nonnegative in **every** null direction at **every** point, while the original tensor has a negative average on a complete achronal ray. We solve these two sign problems simultaneously.

### 1.1. Conventions, notation, and statement

Use Einstein units for stress (absorb $8\pi G_{\rm N}$) on $\mathbb R^4$ with coordinates $(t,x,y,z)$. The [FRW synthesis, §§1–4](frw-classification.md) compares more restrictive cosmological hypotheses. Here the additional static sign and the global chart constructions are essential to the full-plane question.

| Symbol | Meaning |
| --- | --- |
| $g,m$ | Lorentzian metric on $\mathbb R^4$ and Minkowski metric $\operatorname{diag}(-1,1,1,1)$ |
| $\alpha,\beta$ | anomaly coefficients (dimension length squared); signed pair $(A,B)=(\varepsilon\alpha,\varepsilon\beta)$ |
| $T^Q,S,S_{\rm res}$ | local anomaly tensor (1), total stress $G$, and conserved residual tensor $G-T^Q$ |
| $\varepsilon,j$ | base sign ($\varepsilon=1$ cosmological, $-1$ static) and slice index ($j=0$ flat, $1$ curved) |
| $w,H,u,X,Y,F$ | warp factor and warped-product invariants (5); note $R=6\varepsilon F$ ($F$ is not the effective coupling) |
| $\Pi,N$ | residual base component $(S_{\rm res})_{rr}$ in (10) and null coefficient in (7) |
| $f_R,J$ | scalar-sector coupling $1-\alpha R/3=1-2AF$ and effective null-Ricci coupling $f_R-2BX$ |
| $h,\mu,p$ | flat asymptotic rate, transition rate and ratio $\mu/h$ |
| $K,C$ | curved inverse squared central radius $w_0^{-2}$ and squared rate $c^2$ |
| $\nu,\xi$ | inverse variation length ($\mu$ flat, $c$ curved) and $\tanh^2(\nu r)$ |
| $\ell_{\rm P},\kappa,D_\star$ | Planck length, $8\pi G_{\rm N}$ and $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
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

Both coefficients range independently over $\mathbb R$. Equation (1) defines the model. The tensors $\bar I$ and $\bar H$ in Urban and Olum [3, (28)–(32)] are respectively $H^{(1)}$ and $-H^{(3)}$ on the transformed metric. Their local terms correspond to $\alpha=\gamma_{\rm UO}$ and $\beta=-2\beta_{\rm UO}$ before changing units, both $1/(2880\pi^2)$ for one real conformal scalar. This comparison does not identify (1) with the entire stress tensor of a state.

The two coefficients have different renormalization status. Tracing (1) in four dimensions gives

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad
\operatorname{tr}_g H^{(3)}=\tfrac13 R^2-R_{ab}R^{ab}.
$$

For vanishing Weyl tensor, $R_{abcd}R^{abcd}=2R_{ab}R^{ab}-R^2/3$. Thus with $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$,

$$
\operatorname{tr}_g T^Q=\alpha\Box R-\tfrac{\beta}{2}E_4.
$$

**Field counts and finite terms.** Take $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$. In Hawking, Hertog and Reall [12, (2.3)–(2.9)] the physical trace on a conformally flat background is $d_{\rm HHR}\Box R-a_{\rm HHR} E_4$. Matching $(\kappa d_{\rm HHR},2\kappa a_{\rm HHR})$ for $N_s$ real conformal scalars, $N_D$ massless Dirac fermions (two Majorana fields per Dirac field) and $N_v$ Maxwell vectors gives, allowing a shift,

$$
\alpha=\frac{\ell_{\rm P}^2}{360\pi}(N_s+6N_D+vN_v)+\Delta\alpha,\qquad
\beta=\frac{\ell_{\rm P}^2}{360\pi}(N_s+11N_D+62N_v),
$$

where $v=+12$ or $-18$ in the dimensional or zeta/point-splitting prescriptions **quoted in** [12, after (2.8)], not universal regulator rules. Gao, Anderson and Link [5, (2.13a,b), (4.1)–(4.3)] use $+12$, the same first tensor and the opposite third tensor with compensating sign; their closed cosmological state split allows an additional radiation term. No nonempty such list gives $\beta\le0$.

Fix the Lorentzian matter-side convention $T^{\rm phys}_{ab}=-2(\delta W/\delta g^{ab})/\sqrt{-g}$. For $I_2=\int\sqrt{-g}\,R^2\,d^4x$, variation and integration by parts give

$$
\frac{1}{\sqrt{-g}}\frac{\delta I_2}{\delta g^{ab}}
=2RR_{ab}-\tfrac12 g_{ab}R^2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}.
$$

Thus $W\mapsto W+\eta I_2$ adds $2\eta H^{(1)}$ before absorption:
$\Delta\alpha=-12\kappa\eta=-96\pi G_{\rm N}\eta$, $\Delta\beta=0$. For the half-coefficient action $\eta I_2/2$ this shift halves. Independently, under $\delta g_{ab}=2\sigma g_{ab}$ with compact support, $\delta R=-2\sigma R-6\Box\sigma$ gives $\delta I_2=-12\int\sqrt{-g}\,\sigma\Box R\,d^4x$. Compare the **negative** Weyl derivative in [10, (12)–(15)]; we do not import the sign of a Euclidean action coefficient from [12].

At fixed $\eta$, switching $+12\to-18$ lowers $\alpha$ by $G_{\rm N}N_v/(12\pi)$. Increasing $\eta$ by $N_v/(1152\pi^2)$ emulates that change at fixed prescription; **decreasing** it by this amount compensates the switch at fixed $\alpha$. Moving a finite term across the field equation requires the corresponding gravitational adjustment. The theorem fixes the split: changing $\alpha$ alone changes the residual being tested.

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

Flanagan and Wald [2, §I.C, especially (1.9)–(1.10)] study reduced perturbations about Minkowski space and transverse smearing; (3) is unsmeared and unreduced. Urban and Olum [3, §III, (37)–(42)] exhibit a negative anomalous average on a prescribed background, not a test of $G-T^Q$. For general context see the review [13]. The primary equations in the historical papers [4, 11, 14–16] were inaccessible in this comparison and remain unchecked; we draw no priority or detailed matching conclusion from them.

Parker and Simon [17, (3.5)–(3.11)] reduce a radiation and cosmological-constant equation to first order in $\hbar$, explicitly dividing by the scale-factor velocity in deriving (3.8). We retain the full derivatives even at zero velocity. The closed de Sitter continuation in [12, (2.27)–(2.28)] has $cw_0=1$, hence $Y=0$, unlike §5. Santos et al. [18, (6)–(10)] distinguish matter from effective focusing by dividing by the action derivative. For $\beta=0$ moving (1) to the left gives the metric Lagrangian $R-\alpha R^2/6$ with derivative $f_R$. Division requires a nonzero derivative, and preserving inequality signs requires positivity. In §4's recipes $f_R>1$ for signed $A<0$, whereas $A>0$ gives a negative centre value. With $\beta\ne0$ the null multiplier is instead $J$ (§6).

For the spatially flat Friedmann–Robertson–Walker (FRW) examples the negative **total** average agrees with Burwig and Easson [6, (3)–(5); 7, Theorem 1, (3.4)–(3.5)]. These nonstatic cosmologies have bounded curvature, complete Euclidean slices and two-sided null completeness; [7] treats independent endpoint limits without our $L^1$ premise. Indeed $H/w\to0$ here, so (13) gives $-2\int H^2/w\,dr$ by parts. The additional question is compatibility with (2).

The pairing of flat or closed cosmologies with Minkowski- or anti-de Sitter-sliced domain walls has a precedent in the Einstein–scalar correspondence of Skenderis and Townsend [8, (2)–(6)]. Here the sign change concerns two local curvature coefficients in an inequality, not a scalar potential.

**The static plane calculation.** Nakayama [9, PDF Eqs. (2), (6)–(7)] considered the same metric $dr^2+e^{2f(r)}(-dt^2+dy^2+dz^2)$, writing $A(r)$ for our $f=\log w$. His tensor $I$ is $H^{(1)}$, and his mixed-component difference is

$$
I^t{}_t-I^r{}_r=12P_f,\qquad
P_f=f^{(4)}+3f'f'''+6(f'')^2.
$$

The radial null vector $\partial_r+e^{-f}\partial_t$ gives the **opposite** difference, $I^r{}_r-I^t{}_t$. Thus the $H^{(1)}$ contribution to the residual null contraction is $-2\alpha P_f$. After setting the $\Box R$ coefficient $b'$ to zero by a counterterm, Nakayama's Eq. (16) gives the non-anomalous source difference

$$
T^r{}_r-T^t{}_t=-\bigl(2+4a(f')^2\bigr)f''.
$$

This agrees with our static flat reduction $N=-(2+4\beta(f')^2)f''-2\alpha P_f$ at $\alpha=0$ with $a$ in the slot of $\beta$. This is only a match of **reduced equations**. Matching the displayed trace $+aE_4$ [9, (10)] to $-\beta E_4/2$ would give $\beta=-2a$; matching a local $2a\bar H$ with $\bar H=-H^{(3)}$ [9, (11)–(12)] would give $\beta=2a$. We neither infer a common normalization nor propose a correction to [9, (15)]. All signs below follow from (1).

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

*Proof.* Use $i,b,l,d$ as fibre indices in the connection and curvature formulas. Apart from symmetry in the lower indices, the only possibly nonzero connection coefficients are

$$
\Gamma^r_{il}=\varepsilon H g_{il},\qquad
\Gamma^i_{rl}=H\delta^i_l,\qquad
\Gamma^i_{bl}=\bar\Gamma^i_{bl}(\gamma).
$$

Inserting these into the curvature definition gives

$$
\begin{aligned}
R^r{}_{irl}&=\varepsilon(H'+H^2)g_{il},\\
R^b{}_{idl}&=\bar R^b{}_{idl}
 +\varepsilon H^2(\delta^b_d g_{il}-\delta^b_l g_{id}).
\end{aligned}
$$

Components with just one base index vanish by $\bar\nabla\gamma=0$. Since $\bar R^b{}_{idl}=\varepsilon j(\delta^b_d\gamma_{il}-\delta^b_l\gamma_{id})$, contraction yields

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

Conversely, given (16), fix a length unit $\ell>0$ (for example $\ell=\ell_{\rm P}$). Use

$$
\begin{array}{c|cc}
 &s&p\\ \hline
 A>0&d/(18A+d)&3-s\\
 A<0&d/(d-22A)&3+s
\end{array}
\qquad
U_0=4|A|s,\quad h=\ell^{-1}\left(1+\frac{\ell^2}{U_0}+\frac{\ell^2}{d}\right),\quad \mu=ph.
\tag{17}
$$

Thus the numerical prescription $1+1/(U_0/\ell^2)+1/(d/\ell^2)$ gives $h\ell$, not $h^2$. In both cases $0<s<1$ and $2<p<4$. Since $h>\ell^{-1}$ and $h>\ell/U_0,\ell/d$, both $U_0h^2$ and $dh^2$ exceed one. Hence $L_0+2=U_0 p h^2>2$. For $A>0$,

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

**Scale dependence of the choices (analytical).** The rates in (17) and (20) can become large near a boundary of a sufficient region. This is not necessary near any *nonzero* pair. The following alternative cover needs no reference unit $\ell$ and uses no small differences in denominators. Rescaling both coefficients by the same positive factor rescales all rates by its inverse square root:

- If $|\beta|\le6|\alpha|$ away from the origin, take $\varepsilon=\operatorname{sgn}\alpha$, $j=0$, $p=\mu/h=8/3$ and $h^2=3/|\alpha|$. Then $A=|\alpha|$, $Ap(3-p)=8A/9$ and $B+Ap(2p-3)=B+56A/9\ge2A/9$. In (15) this gives $L_0+2=32/3$ and $L_1+2\ge8/3$.
- If $|\beta|>6|\alpha|$, take $\varepsilon=\operatorname{sgn}\beta$, $j=1$, $K=4/|\beta|$ and $C=2K$. Then $B=|\beta|$, $B+5A>B/6$ and $B-A>5B/6$. In (19) this gives $M_0+2>8/3$ and $M_1+2>80/3$.

These bounds ensure the same signs including on the dividing rays. They do not give uniform curvature control as the pair tends to the origin.

## 6. Regime, global extensions, and restrictions (analytical)

These are analytical results about the examples, not additional conclusions of the Lean statement in §7.

### 6.1. Joint scale test and coupling signs

Use the unit geodesic base direction $\partial_r$ and $D_\star=\max(|\alpha|,|\beta|)$. The two sectional curvatures from §2 give $R_{abcd}R^{abcd}=12[(X+Y)^2+X^2]$; $2Y$ is the absolute mixed Ricci eigenvalue splitting on the witnesses. As a diagnostic, require **both**

$$
D_\star\sup |R|<1,\qquad D_\star\sup |Y''/Y|<1.
$$

The second test compares derivatives along that direction, not arbitrary boosted components. Equivalently bound $D_\star|Y''|\le\delta Y$ everywhere for some $\delta<1$, requiring $Y''=0$ at any zero. Here $Y>0$ at finite $r$ and $Y''/Y=2\nu^2(3\xi-1)$, so the absolute supremum is $4\nu^2$, twice the central magnitude. There is no evaluation at infinity. These cutoffs are illustrative, not a criterion for semiclassical validity.

By (8), $|R|=6F$ with $F=h^2[p+(2-p)\xi]$ flat and $F=K(3+\xi)$ curved at $C=2K$. Both $f_R$ and $J$ are affine in $\xi$; their infima are the smaller of the centre and limiting end values. A strict minimum only at $\xi=1$ in the closed interval is not attained on the chart.

| Recipe family | $\sup\lvert R\rvert$ | $\nu^2$ | $J(0)$ | $\lim_{\lvert r\rvert\to\infty}J$ |
| --- | --- | --- | --- | --- |
| Flat | $6h^2\max(p,2)$ | $p^2h^2$ | $1-2Aph^2$ | $1-(4A+2B)h^2$ |
| Curved, $C=2K$ | $24K$ | $2K$ | $1-(6A+2B)K$ | $1-(8A+4B)K$ |

For $f_R$ omit just the displayed $B$ terms at **fixed geometry**. In (17) with $A>0$, (15) implies $2Aph^2\ge1/(3-p)>1$; for $A<0$, $f_R>1$ everywhere. A zero of either multiplier is tested by linear interpolation on $[0,1)$, not by division. For example, the homogeneous curved choice $A/B=1/28$ gives $f_R=(1-2\xi)/7$ and a finite zero at $\xi=1/2$. On the flat $A<0$ recipe $J$ starts positive yet must become negative by the integral below.

- In (17), $2<p<4$ and $2|A|p|3-p|h^2\ge1$, hence $D_\star\sup |R|>3$ and $4D_\star\mu^2>4$. In (20), $B>0$ and $-1/5<A/B<1$ give $D_\star=B$. Writing $a_\star=A/B$, one has $BK=1/[2(1+5a_\star)]+1/[4(1-a_\star)]\ge(7+2\sqrt{10})/24$ by Cauchy–Schwarz with denominators $1+5a_\star,5(1-a_\star)$. Both $24BK$ and $8BK$ exceed one. Even for arbitrary $C>K$ in (19), $C(B-A)\ge1/2$ forces $D_\star C\ge1/4$ and $D_\star\sup |R|=12D_\star C\ge3$.
- For (20) with $\alpha=0$, $K=3/(4|\beta|)$, so $|\beta R|=\frac92(3+\xi)\in[27/2,18)$: **18 is an unattained supremum**. Here $4|\beta|c^2=6$, $f_R=1$ and $J\in(-2,-1/2]$.
- The homogeneous flat choice gives $|\alpha R|=48-12\xi$, $4|\alpha|\mu^2=256/3$, $\min f_R=-15$ and, for equal positive coefficients, $\inf J=-17$. The homogeneous curved choice gives $|\beta R|=24(3+\xi)\in[72,96)$ and $4|\beta|c^2=32$. Thus none of the recipes passes even one of the two tests.
- For nonempty counts in §1.1 write $n_E=N_s+11N_D+62N_v$. With $\alpha$ tuned to zero, (20) gives $(\ell_{\rm P}^2\sup|R|,\ell_{\rm P}^2\sup|Y''/Y|)=(18,6)360\pi/n_E$. Both are below one only for $n_E>6480\pi$. For $N_s$ scalars alone without the shift the homogeneous flat pair is $(48,256/3)360\pi/N_s$. More generally multiply each coefficient-scaled diagnostic by $\ell_{\rm P}^2/D_\star$ to obtain its Planck value. Large multiplicity does not lower the anomaly-scaled ratios on these fixed-ratio branches.

There is also a sign obstruction independent of the chosen cutoff. On (12), with $R_{kk}=R_{ab}k^ak^b=-2Y/w^2$, (7) gives

$$
\frac{N}{w^2}=J R_{kk}-\frac{d^2f_R}{d\lambda^2},\qquad
\frac{df_R}{d\lambda}=-\frac{2AF'}{w},\qquad J=f_R-2BX.
$$

The derivative vanishes at both ends; $J$ and $N/Y$ are bounded, so (13) gives absolute integrability of all terms. Integrating yields $\int J R_{kk}\,d\lambda=\int N/w^2\,d\lambda>0$. Thus $J<0$ somewhere on every strict recipe. This is not necessarily a zero crossing, a measurement of Newton's constant or a stability test.

### 6.2. Spatially flat cosmology alone

The line $\alpha=0$ illustrates the role of the geometry. For any smooth positive $w(t)$ on the spatially flat FRW chart, if $\alpha=0$ and a complete null geodesic exists, the law forces $H\equiv0$. To see this, (7) reduces to

$$
(4\beta H^2-2)H'\ge0.
$$

For $\beta\le0$ this implies $H'\le0$ at once. If $\beta>0$, put $b=1/\sqrt{2\beta}$. On $-b<H<b$ we have $H'\le0$, so $H$ cannot cross any two levels in this interval upwards: between the last visit to the lower level and the first subsequent visit to the upper one, the mean value theorem would give a positive derivative. Thus $H(t_0)\ge b$ forces $H\ge b$ throughout the past of $t_0$, while $H(t_0)\le-b$ forces $H\le-b$ throughout its future. In the first case $w(t)\le w(t_0)e^{b(t-t_0)}$ for $t\le t_0$; in the second $w(t)\le w(t_0)e^{-b(t-t_0)}$ for $t\ge t_0$.

Either estimate makes $\int w\,dt$ finite at one end. But the time equation for **any** affine null geodesic here is $\ddot t+H\dot t^2=0$, by nullity and the connection in Section 2. Hence $w(t)\dot t$ is a nonzero constant: $\dot t=0$ would force zero tangent. The function $\int_0^{t(\lambda)}w(s)\,ds$ must therefore be affine with nonzero slope on $\mathbb R$, impossible if bounded at either end of the time axis. This excludes $|H|\ge b$ when $\beta>0$, proving $H'\le0$ for all $\beta$.

Now $H(t_0)>0$ bounds $H$ below by $H(t_0)$ throughout the past, and $H(t_0)<0$ bounds it above by $H(t_0)$ throughout the future. The same exponential estimates with $|H(t_0)|$ in place of $b$ exclude both possibilities. Thus $w$ is constant and the total null contraction vanishes. The result for $\alpha=0$, $\beta\ne0$ in Theorem 1 cannot be obtained by changing only the spatially flat scale factor.

### 6.3. Chart boundaries and natural extensions

**Cosmologies.** The round chart cuts the spatial sphere at the equator. A point sufficiently close to that face can reach it along an outward null ray during a compact cosmic-time interval, hence in finite affine time. A small causal diamond between two events at the same nearby spatial point can contain a sequence approaching the omitted equator: choose half the conformal time separation larger than the distance to the face. Thus the chart is incomplete and not globally hyperbolic despite (12).

On $\mathbb R\times S^3$ the same great-circle ray is achronal. Each segment has $\Delta\theta<\pi/(cw_0)<\pi$, equal to its spherical distance below the antipodal cut. An absolutely continuous timelike shortcut would have spatial length strictly less than that distance. In both this extension and the Euclidean-slice cosmology, a causal curve has spatial speed at most one in conformal time. A finite interior endpoint in time would give a spatial limit by completeness, hence continuation. Cosmic time slices are therefore Cauchy.

**Static charts.** The flat conformal image is a finite-width spatial slab since $w(r)\ge2^{-h/\mu}e^{h|r|}$. The curved image is a spatial wedge of opening $\pi/(cw_0)<\pi$. Both have unrestricted time, so the omitted-face diamond argument applies to both. But finite optical distance does not imply finite affine time. The flat slab is complete as shown below. In the curved chart, at fixed $r,z$, a fibre null geodesic $t=e^y$ reaches $e^y=\infty$ in finite affine parameter proportional to $\int^\infty d(e^y)/(e^y)^2$; nullity cancels the base acceleration.

Extend that fibre to the universal cover of unit $\mathrm{AdS}_3$. In global coordinates its metric is $\sec^2\rho(-d\tau^2+d\rho^2+\sin^2\rho\,d\varphi^2)$, $0\le\rho<\pi/2$, $\tau\in\mathbb R$. To see the embedding, write $Z=e^y$ and on the unit quadric in signature $(-,-,+,+)$ take

$$
Q=\left(\frac{1+Z^2+z^2-t^2}{2Z},\frac tZ,\frac zZ,
\frac{1-Z^2-z^2+t^2}{2Z}\right)
=(\sec\rho\cos\tau,\sec\rho\sin\tau,\tan\rho\cos\varphi,\tan\rho\sin\varphi).
$$

Differentiation recovers both fibre metrics. The patch $Q_1+Q_4>0$ lifts with $\tau=0$ at the centre event of (12); the ray has $\rho=0,\tau=\theta$. Dividing the extended spacetime metric by $w^2\sec^2\rho$ leaves $-d\tau^2$ plus the spatial metric

$$
d\rho^2+\sin^2\rho\,d\varphi^2+\cos^2\rho\,d\theta^2.
$$

This is the pullback from the unit sphere under $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$. Spatial paths between ray endpoints have length at least their spherical distance $|\Delta\theta|<\pi$, excluding timelike shortcuts even after extension. Diamonds still accumulate at $\rho=\pi/2$ at fixed $\theta$, so global hyperbolicity fails.

**Completeness and inextendibility.** Both natural extensions preserve (7)–(10) and every local energy test by constant slice curvature; neither extension is assumed in Theorem 1. For any geodesic of constant squared speed $E$, reparametrize its fibre by $d\sigma_f/d\lambda=w^{-2}$. The fibre equation gives a geodesic of $\gamma$ with constant squared speed $E_f$, and

$$
-\varepsilon\dot r^2=E-E_f/w^2,\qquad \ddot r=-\varepsilon HE_f/w^2.
$$

With $w\ge w_*>0$, both $\dot r$ and $\dot\sigma_f$ stay bounded. Over finite parameter intervals the base stays in a compact interval, so the base acceleration stays bounded, and a complete fibre geodesic has position and velocity limits at any finite fibre parameter. Hence the geodesic continues. This applies to every causal type for the two flat models and both extensions: the quadric geodesic equation $d^2Q/d\sigma_f^2=E_f Q$ has global solutions which lift to the cover.

These complete models have no proper smooth extension: a convex normal neighbourhood at a boundary point would supply a geodesic exiting in finite parameter. For the smooth, time-oriented, globally hyperbolic full cosmologies, timelike completeness also implies $C^0$-inextendibility [19, Theorem 1]. Continuous inextendibility of the complete static models remains unchecked. This cover does not classify the plane under global hyperbolicity.

### 6.4. Energy conditions and a scalar reconstruction

For any admitted solution, $T^Q_{kk}=G_{kk}-(S_{\rm res})_{kk}\le G_{kk}$, so $|T^Q_{kk}|\ge|G_{kk}|$ wherever $G_{kk}<0$. This compares one contraction, not tensor norms. On the witnesses the null coefficients of $G$ and $T^Q$ are $-2Y$ and $-2Y-N$; a crossing null direction exists at every point. Thus each violates NEC and hence also the weak, dominant and strong energy conditions (WEC, DEC, SEC) at every point. Static fibre-null saturation does not suffice. At the Minkowski control all three zero tensors pass all four tests.

For the residual the orthonormal density and principal pressures are $(\Pi;N-\Pi,N-\Pi,N-\Pi)$ cosmologically and $(N-\Pi;\Pi,\Pi-N,\Pi-N)$ statically. Given $N\ge0$, the WEC, DEC and SEC tests, respectively, are nonnegativity of

$$
(\Pi,\ 2\Pi-N,\ 3N-2\Pi)\quad\text{or}\quad
(N-\Pi,\ N-2\Pi,\ 2\Pi-N).
$$

Here DEC implies WEC. To decide **any** recipe, including curved overlaps, put $z_\star=1-\xi$, $N=n_1z_\star+n_2z_\star^2$ from (15) or (19), and $h_\infty=h$ flat or $c$ curved. Integrating (9) with the end value from (10) gives

$$
\Pi=3h_\infty^2(1-Bh_\infty^2)+
\frac{3h_\infty}{2\nu}(n_1z_\star+n_2z_\star^2/2).
$$

For each test quadratic $a_2\xi^2+a_1\xi+a_0$, check $0,1$ and also $-a_1/(2a_2)$ if $a_2>0$ and the vertex is interior. A negative limit already fails at finite $r$. These are exact global tests, not samples.

For flat rows define $b_\star=Bh^2$, $\Pi_0=3Ah^4p^2$, $N_0=h^2pL_0$. Entries below are necessary and sufficient for the **residual** on the indicated recipes, not a classification over arbitrary solutions.

| Recipe | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| Flat (17) or homogeneous, cosmology | yes | $b_\star\le1$ | $b_\star\le1$ | $b_\star\ge1$ and $3N_0\ge2\Pi_0$ |
| Flat (17) or homogeneous, static | yes | $b_\star\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b_\star\le1$ |
| Curved (20), $A=0$, cosmology / static | yes / yes | no / yes | no / no | yes / no |
| Curved (20), $B=-9A$, or homogeneous curved, cosmology / static | yes / yes | no / yes | no / yes | yes / no |

Indeed for the positive affine bracket $L=(1-\xi)L_0+\xi L_1$ in (15), $\Pi_\xi=-3h^2L/2$ and $N=h^2p(1-\xi)L$. Both $3N-2\Pi$ and $N-\Pi$ are concave if $L$ increases, decreasing otherwise ($p>2$). For $A<0$, $\Pi$ starts negative and decreases. For $A>0$, $p<3$ and $2\Pi_0-N_0=h^2p[2+(4p-6)Ah^2p]>0$; $2\Pi-N$ is concave if $L$ decreases, decreasing otherwise. These endpoint checks give the flat rows. At $A=0$ in (20), $\Pi/K=3/4-3\xi/2-9\xi^2/4$ and $N/K=(1-\xi)(1+3\xi)$, so $(N-\Pi)/K=1/4+7\xi/2-3\xi^2/4>0$ but $(N-2\Pi)(0)<0$. In the last row $\Pi(0)/K=3(1+3AK-BK)<0$ (respectively $AK=-3/20,BK=27/20$ or $|AK|<2/3,BK=4$) and $\Pi$ decreases.

**What can be realized?** All explicit choices have strictly positive brackets even at the limiting endpoint. Define $\psi'=\sqrt N$ and $V(\psi(r))=\varepsilon(\Pi-N/2)$. Then

$$
d\psi\otimes d\psi-g\big[(\nabla\psi)^2/2+V\big]
=N\,dr^2+\varepsilon(N-\Pi)g=S_{\rm res}.
$$

Since $\psi'\ne0$, (9) yields $V_{,\psi}=-\varepsilon(\psi''+3H\psi')=\Box\psi$. Inversion gives a smooth potential on the open field range. At either end, $N$ is $e^{-2\nu|r|}$ times an analytic function of $e^{-2\nu|r|}$ positive at zero. Consequently $\psi$ has a finite limit and differs from it by an analytic function of $e^{-\nu|r|}$ with nonzero linear term. The potential thus extends smoothly past both limits. This constructs an engineered canonical scalar **for the residual of each profile**, not a fixed universal potential, a stability result, a source for $T^Q$ or a compatible Hadamard state. It does not refute [1].

## 7. Formal certificate and verification boundaries

The equivalence of Theorem 1 is the first conjunct of the Lean 4 / Mathlib declaration `MasterConjecture.m2_iff` in project [`anec-m2-iff`](../proofs/anec-m2-iff/). In the locked notation of [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean) this conjunct is

```lean
∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)
```

Here `A_true` imposes no additional admissibility predicate, `T_anom` encodes (1)–(2) on conformally flat $\mathbb R^4$ charts, and `MC` includes the integrability premise of (3). The remaining conjuncts of `m2_iff` concern a partial WEC restriction (`T_anomW`) and are not part of Theorem 1. The repository proof archive records the following SHA-256 digests and local comparator receipts ([`receipts.json`](../proofs/anec-m2-iff/receipts.json)):

- [`Challenge.lean`](../proofs/anec-m2-iff/Challenge.lean): `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`
- [`src/Main.lean`](../proofs/anec-m2-iff/src/Main.lean): `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`

**Definition map.** In `Challenge.lean`, lines 13–64 define the four coordinates, partial derivatives, connection, Riemann and Ricci contractions, Hessian, box and (1). Lines 103–134 require the affine equations on all reals, nonzero null velocity, componentwise absolutely continuous competitors with the strict inequalities almost everywhere, and the whole-line integral. Lines 154–173 impose smoothness, pointwise congruence to Minkowski signature, timelike $dt$, symmetry and conservation. Lines 181–221 give all sixteen equations, the universal quantifiers and `Integrable` premise, trivial admissibility, the all-null test, one map with factor evaluated on the **domain**, and both stress requirements. The target at 253–258 contains a `sorry`; the separate solution at `src/Main.lean` 6094–6114 proves the first conjunct via `clause_N1`, `clause_A3`, `clause_H3` and `MC_anom_zero`.

**Evidence in order.** The local receipts report acceptance, exit zero, on 11 December 2026 UTC: plain **67** (21:57) then paranoid **71** (22:05). The [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) backfilled statement and solution together on 12 December, not a public statement-first record. The [toolchain](../proofs/anec-m2-iff/lean-toolchain) is Lean `v4.35.0`; the [Lake request](../proofs/anec-m2-iff/lakefile.toml), [resolved manifest](../proofs/anec-m2-iff/lake-manifest.json) and exported Mathlib HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`, although `inputRev` is `v4.35.0`. The [comparator configuration](../proofs/anec-m2-iff/comparator.json) permits `propext`, `Classical.choice`, `Quot.sound`. See [replay instructions and limits](../proofs.md): the export does not authenticate historical caches or resolve the historical manifest warning. No independent clean replay is claimed.

The [first report](anomaly-classification.review.md) identifies a prior draft `52415e1b`, not a separate public revision in the [file history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md). The [first public text](https://github.com/benbromhead/alcubierre_metric/blob/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/anomaly-classification.md) was already `a0352f9f`, reviewed in [report 2](anomaly-classification.review2.md), [report 3](anomaly-classification.review3.md) and [report 4](anomaly-classification.review4.md). The [next revision](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/anomaly-classification.md) was `fd5c12dc`, the predecessor of this text. No earlier verdict transfers. Separate correctness and physical assessments on matching bytes and human QFT-on-curved-spacetime review are required before submission.

**Scope.** Only the biconditional is claimed here from the first conjunct. The unified signed reduction, strict pointwise negativity, evaluations (14) and (18), Lemma 3 necessity, homogeneous alternative and §6 (including both extensions) are analytical arguments, not additional receipt claims.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2), *Physical Review D* **76**, 064001 (2007), Condition 1 and §III.
2. É. É. Flanagan and R. M. Wald, [Does back reaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/pdf/gr-qc/9602052v2), *Physical Review D* **54**, 6233 (1996).
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2), *Physical Review D* **81**, 024039 (2010).
4. P. Anderson, [Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.28.271), *Physical Review D* **28**, 271 (1983).
5. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/pdf/2308.11040v1), arXiv:2308.11040.
6. N. L. Burwig and D. A. Easson, [Open case for a closed universe](https://arxiv.org/pdf/2510.13971v2), arXiv:2510.13971.
7. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965.
8. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260v2), arXiv:hep-th/0602260.
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628v1), arXiv:1211.4628, PDF equation numbers.
10. M. Asorey, E. V. Gorbar and I. L. Shapiro, [Universality and Ambiguities of the Conformal Anomaly](https://arxiv.org/pdf/hep-th/0307187), arXiv:hep-th/0307187, §2, Eqs. (12)–(15).
11. L. S. Brown and J. P. Cassidy, [Stress tensors and their trace anomalies in conformally flat space-time](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.16.1712), *Physical Review D* **16**, 1712 (1977).
12. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232), *Physical Review D* **63**, 083504 (2001).
13. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Classical and Quantum Gravity* **37**, 193001 (2020), arXiv:2003.01815.
14. M. V. Fischetti, J. B. Hartle and B. L. Hu, [Quantum effects in the early universe. I. Influence of trace anomalies on homogeneous, isotropic, classical geometries](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.20.1757), *Physical Review D* **20**, 1757 (1979).
15. A. A. Starobinsky, [A new type of isotropic cosmological models without singularity](https://doi.org/10.1016/0370-2693(80)90670-X), *Physics Letters B* **91**, 99 (1980).
16. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.41.3720), *Physical Review D* **41**, 3720 (1990).
17. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/pdf/gr-qc/9211002v1), *Physical Review D* **47**, 1339 (1993).
18. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/pdf/0708.0411v2), *Physical Review D* **76**, 083513 (2007).
19. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353v4), *Communications in Mathematical Physics* **359**, 937 (2018).
