# Rigidity of complete flat Friedmann charts with a prescribed local curvature stress

**Abstract.** On $\mathbb R\times\mathbb R^3$ with smooth positive scale factor, assume one two-sided complete affine null geodesic **in the flat chart** and the null energy condition everywhere on the residual $G-T^Q$, where $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$. Then the scale factor is constant if $c_*=\sup\max(|\alpha R|,|\beta\lambda_i|)\le9/11$ for the mixed Ricci eigenvalues, or if $\beta\ge0$ and $F=1-\alpha R/3-2\beta H^2>0$. These are the two chart results with local Lean records. The first bound gives $F\ge2/11$; the expanding de Sitter patch can pass both tests but lacks the past affine end. By hand we extend the all-sign bound to $144/73$ and prove rigidity for bounded $H$ throughout $\beta+9\alpha\le0$, without assuming integrable total null energy. The least possible nonstatic amplitude (infimum) is between $144/73$ and $8/3$; the latter is optimal among positive powers of cosh, not known globally. These bounces fail a joint amplitude and slow-variation test. This is an unreduced tensor law, not a quantum-state or stability theorem.

**Scope · v3.** Flat argument for the [FRW synthesis](frw-classification.md) and [Track A](frw-anec-classification.md). §§1–3 prove the chart statements; §§4–6 give analytical extensions, tests and comparisons; §7 identifies the evidence. The total null average vanishes in the rigidity cases because the metric is Minkowski.

| Symbols | Meaning |
|---|---|
| $G=S,T^Q,S_{\rm cl}$ | Total, prescribed local term, residual (called $D$ in the synthesis) |
| $t,a,H,U$ | Cosmic time, scale factor, $\dot a/a$, $\dot H+2H^2$ |
| $A,B,R,P$ | Time and spatial Ricci eigenvalues, scalar curvature, Schouten tensor |
| $\rho,p,N$ | Residual density, pressure, sum |
| $f,F,c_*,c$ | Scalar $1-\alpha R/3$, null Ricci coefficient, joint amplitude, its ceiling |
| $\ell,k,\theta,\sigma$ | Normalized affine parameter, tangent, $(\log a)'$, $(\log f)'$ |
| $W,m,Z,Q$ | Cubic correction numerator, cubic weight, corrected expansion and quadratic form (8)–(9) |
| $r,s_m,V,\Delta$ | Fraction of cubic retained, exponent, multiplier and determinant in §4 |
| $h,\nu,u,\widehat\alpha,\widehat\beta$ | Inverse time, power, $\tanh(ht)$, $\alpha h^2,\beta h^2$ |

## 1. The model and the two tests

For a complete flat Friedmann cosmology, a nonnegative average of the **total** null energy is already a strong restriction. The question here is whether one can force staticity by imposing positivity only on what remains **after subtracting** a curvature stress. In particular, the subtraction contains a second derivative of scalar curvature whose sign is not controlled by either test below.

Use $8\pi G_{\rm N}=1$, signature $(-+++)$ and

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd},\qquad \Box=\nabla^a\nabla_a.
$$

Write $R=g^{ab}R_{ab}$ and $G_{ab}=R_{ab}-Rg_{ab}/2$. For constants $\alpha,\beta\in\mathbb R$, set

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_b R-2g_{ab}\Box R+\tfrac12 g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 RR_{ab}
              -\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14 g_{ab}R^2,\\
T^Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad
G=S=S_{\rm cl}+T^Q .
\end{aligned}
\tag{1}
$$

The last equality holds in every component. Both tensors $S$ and $S_{\rm cl}=G-T^Q$ are smooth, symmetric and covariantly conserved. Here $S_{\rm cl}$ is the **residual stress tensor** (named `Scl` in the formalization); no physical matter realization or equation of state is prescribed. The residual null energy condition (NEC) is $S_{\rm cl}(v,v)\ge0$ at every point for every null $v$. Equation (1) defines the full local stress used here, not just its trace. It is not order reduced, and no realization by a quantum state is assumed.

Work on $\mathbb R\times\mathbb R^3$ with

$$
g=-dt^2+a(t)^2d\mathbf x^2,\qquad a\in C^\infty(\mathbb R),\quad a>0,
\qquad H=\dot a/a .
\tag{2}
$$

Dots denote cosmic-time derivatives. This is a smooth Lorentzian chart with $g^{tt}=-1$. The map $(t,\mathbf x)\mapsto(\int_0^t a(s)^{-1}ds,\mathbf x)$ realizes $g$ as $a^2$ times a pullback of the Minkowski metric; the conformal time need not range over $\mathbb R$.

The following tests depend only on the metric. Put $f=1-\alpha R/3$.

* **Scalar and spectral bound $\mathcal A_{\rm small}(c)$.** At every point, $|\alpha|\,|R|\le c$ and $|\beta|\,|\lambda|\le c$ for each **real** $\lambda$ such that $R_{ab}v^b=\lambda g_{ab}v^b$ for some nonzero real $v$.
* **Positive effective coupling $\mathcal A_F$.** At each point there exist real $\mu,d$ and a covector $w$ such that the Schouten tensor satisfies

$$
P_{ab}:=\tfrac12(R_{ab}-Rg_{ab}/6)=\mu g_{ab}+d w_a w_b,
\qquad f-4\beta\mu>0.
\tag{3}
$$

There is no restriction on the causal type of $w$. The spectral bound is not a bound on curvature derivatives or on components in arbitrary frames. In a general Lorentzian metric it would not even detect the size of a nilpotent Ricci operator. In (2) the operator is diagonal.

**Theorem (flat FRW rigidity).** Suppose (1)–(2) and the residual NEC hold and there is a two-sided complete affine null geodesic in the chart (defined on all of $\mathbb R$ with nowhere zero tangent). Each of the following hypotheses suffices for $\dot a\equiv0$:

1. $\mathcal A_{\rm small}(c)$ for $c\le9/11$, with arbitrary $\alpha,\beta$;
2. $\mathcal A_F$ with $\beta\ge0$, with arbitrary $\alpha$.

In the first case the test is exactly the three inequalities

$$
 |\alpha|\,|6(\dot H+2H^2)|\le c,\qquad
 |\beta|\,|3(\dot H+H^2)|\le c,\qquad
 |\beta|\,|\dot H+3H^2|\le c
\tag{4}
$$

at all times. In the second it is exactly

$$
 F:=f-2\beta H^2=1-2\alpha(\dot H+2H^2)-2\beta H^2>0
\tag{5}
$$

at all times, with no uniform positive lower bound required. These equivalences hold independently of the field equation.

In either case $S=0$. In particular on every complete achronal null geodesic with affine tangent $k$, the averaged null energy condition (ANEC) holds with equality:

$$
 \int_{\mathbb R} S(k,k)\,d\ell=0 .
$$

Here achronal means that no two points of the image can be joined by an absolutely continuous curve that is future directed and timelike almost everywhere. Neither achronality nor $S(k,k)\in L^1(d\ell)$ is a premise of the rigidity assertion.

## 2. Tensor reduction

The [exact metric-to-tensor calculation](flat-frw-rigidity.review2.md#5-attached-independent-calculation) uses standard-library rational Laurent arithmetic. It forms the connection, Ricci tensor and Hessian from (2), tests all sixteen components of (1) against (6), and checks conservation and (8). Its `J,K,T,L,M` are $\dot H,\ddot H,\dddot H,\alpha,\beta$; its `B` is $F$.

The only nonzero Christoffel symbols up to symmetry are $\Gamma^t_{ij}=Hg_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$, with spatial indices $i,j$. Substitution gives $R_{tt}=-3\dot H-3H^2$, $R_{ti}=0$ and $R_{ij}=\partial_t(Hg_{ij})+H^2g_{ij}=(\dot H+3H^2)g_{ij}$. Thus, writing

$$
 A=3(\dot H+H^2),\qquad B=\dot H+3H^2,\qquad U=\dot H+2H^2,
$$

we have $R^a{}_b=\operatorname{diag}(A,B,B,B)$, $R=A+3B=6U$, $G_{tt}=3H^2$ and $G_{ij}=-(2\dot H+3H^2)g_{ij}$. This proves (4), including when $A=B$. Moreover

$$
 P=\tfrac12 H^2g-\dot H\,dt\otimes dt .
$$

Any two representations in (3) must have the same $\mu$: otherwise their difference expresses a rank-four tensor as a difference of two tensors of rank at most one. Thus $\mu=H^2/2$, proving (5) even when $\dot H=0$.

For null $v$, $g_{ij}v^iv^j=(v^t)^2$. Hence $R_{vv}=(B-A)(v^t)^2=-2\dot H(v^t)^2$ and

$$
 H^{(3)}_{vv}=\big[B^2-A^2-\tfrac23 R(B-A)\big](v^t)^2
             =-2H^2 R_{vv} .
$$

The spatial Hessian of $R$ is $-H\dot Rg_{ij}$, so $H^{(1)}_{vv}=2(\ddot R-H\dot R)(v^t)^2-2R R_{vv}$. In particular the residual null projection is $F R_{vv}-\nabla^2 f(v,v)$: the coefficient multiplying Ricci is **not** the scalar being differentiated when $\beta H^2\ne0$.

For completeness, $\Box R=-\ddot R-3H\dot R$ and $R_{cd}R^{cd}=A^2+3B^2$ give

$$
\begin{aligned}
H^{(1)}_{tt}&=-6H\dot R-R^2/2+2RA=-6H\dot R+18U\dot H,\\
H^{(3)}_{tt}&=-A^2+\tfrac23 RA+\tfrac12(A^2+3B^2)-R^2/4=-3H^4.
\end{aligned}
$$

All mixed time-space components vanish and the spatial parts are isotropic. Consequently $S_{\rm cl}=G-T^Q=\rho\,dt^2+p\,a^2 d\mathbf x^2$, where

$$
\begin{aligned}
 \rho&=3H^2-3\beta H^4+\alpha(3U\dot H-6H\dot U),\\
 N:=\rho+p&=-2\dot H F-\ddot f+H\dot f\\
 &=-2\dot H+4\beta H^2\dot H
   +\alpha(12\dot H^2+6H\ddot H+2\dddot H).
\end{aligned}
\tag{6}
$$

The conservation equation $\dot\rho+3HN=0$ follows by substitution: the terms independent of $\alpha$ cancel, and its coefficient is $3U(\ddot H+4H\dot H-\dot U)=0$. The spatial divergence equations hold by homogeneity, and $S=G$ is conserved by the Bianchi identity. No division by $H$ is needed. The imposed sign is exactly $N\ge0$, since $S_{\rm cl}(v,v)=N(v^t)^2$. In contrast $S(v,v)=-2\dot H(v^t)^2$.

## 3. One corrected expansion, two estimates

Let $s$ be the given affine parameter. The time geodesic equation and nullity give

$$
 \frac{d^2t}{ds^2}=-H a^2\left|\frac{d\mathbf x}{ds}\right|^2
 =-H\left(\frac{dt}{ds}\right)^2,
 \qquad a(t)\frac{dt}{ds}=q
$$

for a constant $q\ne0$; otherwise the tangent vanishes. Thus $\ell(t)=\int_0^t a(u)\,du$ equals $qs+\text{constant}$ along the geodesic. Completeness makes $\ell:\mathbb R\to\mathbb R$ onto, and $a>0$ makes it strictly increasing with smooth inverse. We may therefore use $\ell$ as affine parameter on the whole line and write $' = a^{-1}d/dt$. With $k=d\Gamma/d\ell$ and $\theta=H/a=(\log a)'$,

$$
 R_{kk}=-2(\theta'+\theta^2)=-2\dot H/a^2,
 \qquad N/a^2=F R_{kk}-f''.
\tag{7}
$$

For $\beta=0$ and $f>0$, the derivative of $2\theta+f'/f$ cancels the Ricci term in (7). For general $\beta$, the extra term in (6) is $4\beta H^2\dot H$, a cosmic-time derivative. This determines the cubic subtraction in

$$
 W=\dot f+2H f-\tfrac{4\beta}{3}H^3,
 \qquad \dot W=\ddot f+2F\dot H+2H\dot f=-N+3H\dot f .
\tag{8}
$$

Where $f>0$ put

$$
 \sigma=\frac{f'}{f},\qquad m=\frac{4\beta H^2}{3f},\qquad
 Z=\frac{W}{af}=\sigma+(2-m)\theta .
$$

Differentiating the quotient using (8) gives the exact affine identity

$$
\begin{aligned}
 Z'&=-\frac{N}{a^2 f}+3\theta\sigma-(\theta+\sigma)Z
     =-\frac{N}{a^2 f}-Q,\\
 Q&=\sigma^2-m\sigma\theta+(2-m)\theta^2 .
\end{aligned}
\tag{9}
$$

**Scalar and spectral bound.** The hypotheses imply $c\ge0$. Since $B-A/3=2H^2$, (4) gives $2|\beta|H^2\le c+c/3$. Thus

$$
 f\ge1-c/3\ge8/11,\qquad
 |m|\le\frac{8c}{9-3c}\le1 .
$$

Neither $F>0$ nor a sign choice for $\beta$ was used. The mixed term obeys $|m\sigma\theta|\le(\sigma^2+\theta^2)/2$, while $1\le2-m\le3$. Consequently

$$
 Q\ge\tfrac12(\sigma^2+\theta^2),\qquad
 Z^2\le[1+(2-m)^2](\sigma^2+\theta^2)\le10(\sigma^2+\theta^2).
$$

Equation (9) yields $Z'\le-Z^2/20$, including at $c=9/11$.

**Positive effective coupling.** Now $f=F+2\beta H^2>0$ and $0\le m<2/3$ since $2-3m=2F/f$. Completing the square in (9) gives

$$
 Q-\frac{11}{36}Z^2
 =\frac{25}{36}\left(\sigma-\frac{22+7m}{25}\theta\right)^2
  +\frac{3}{25}(1+m)(2-3m)\theta^2 .
\tag{10}
$$

Thus $Z'\le-(11/36)Z^2$. The last coefficient in (10) is strictly positive at each finite time; no control of its limit is needed.

**Conclusion.** In both cases $Z$ is differentiable on $\mathbb R$ and $Z'\le-\delta Z^2$ for a constant $\delta>0$. Hence $Z$ is nonincreasing. If $Z(\ell_0)<0$, then it stays negative to the right, where $(1/Z)'\ge\delta$ forces $1/Z$ to become positive in finite affine time. If $Z(\ell_0)>0$, the same inequality integrated to the left forces $1/Z$ to become negative while $Z$ remains positive. Both are impossible. Thus $Z\equiv0$, and (9) forces $Q=0$ since both terms on its right are nonpositive. The first estimate or (10) now implies $\theta=0$ everywhere. Surjectivity and invertibility of the affine change of variable give $H\equiv0$ on the entire cosmic-time axis. A constant spatial rescaling identifies (2) with Minkowski space, so (1) gives $S=T^Q=S_{\rm cl}=0$. This proves the theorem.

## 4. How far does amplitude control go?

Keep (1)–(2), **global** $N\ge0$ and both infinite affine ends throughout. Set $c_*=\sup_t\max(|\alpha R|,|\beta A|,|\beta B|)$. These are sufficient conditions for staticity, not necessary tests on the metric. The results below are analytical, not stronger readings of the two chart records.

| Coefficients | Sufficient extra hypothesis |
|---|---|
| All signs | $c_*\le144/73$ |
| $\alpha>0,\ \beta\le0$ | $c_*<3$, or $F>0$ without an amplitude bound |
| $\alpha\le0$ | Bounded $H$ and $\beta H^2\le3/2$ (in particular $c_*\le9/2$ for $\beta>0$) |
| $\beta+9\alpha\le0$ | Bounded $H$ (in particular any finite $c_*$ off the origin), **or** $\int\lvert\dot H\rvert\,dt/a<\infty$ by the distinct [end argument in §3.1](frw-classification.md#31-flat-chart-and-the-missing-endpoint-step) |
| $\beta\ge0$ or $\alpha\ge0$ | $F>0$; §3 for $\beta\ge0$, [A09b I](frw-classification.md#2-the-two-scalar-statements-and-their-proof) for $\alpha>0$, algebra at $\alpha=0$ |

**Whole-axis comparison.** If $c_*\le c<\infty$, then
$$
3|\beta|H^2\le c,\qquad 12|\alpha|H^2\le c,\qquad F\ge1-c.
\tag{11}
$$
Indeed the spatial and scalar bounds give $\dot H\le c/|\beta|-3H^2$ and $\dot H\le c/(6|\alpha|)-2H^2$, omitting zero denominators. For $\dot H\le d(b^2-H^2)$ with $d>0,b\ge0$, exceeding $b$ backward or falling below $-b$ forward produces $y>b$ with rate at least $d(y^2-b^2)$ in that direction. The reciprocal rate has finite integral to infinity, impossible on the whole cosmic axis. Thus for $\beta\ge0$ test 2 covers test 1 at $9/11$. This uses neither affine completeness nor NEC.

For $\alpha>0$, A09b I needs $F>0,N\ge0$ **only where** $\dot H>0$. Here is the flat proof. If $\dot H>0$ somewhere, reverse time if needed so $\dot U/a\ge0$ there. While $\dot H>0$, (6) gives $2\alpha a(\dot U/a)^{\displaystyle\cdot}=N+2F\dot H>0$ and $(a^4\dot H)^{\displaystyle\cdot}=a^4\dot U$. Thus the positive component persists forever to the right and eventually $\dot U/a\ge d_0>0$. If $H\le0$ throughout that tail, $a$ is nonincreasing and $a^4\dot H$ bounded below by a positive constant, impossible. Once $H>0$, $(a^4\dot H)\dot a\ge d_1a^6$: choose $0<6d_1\le d_0$ small enough for the initial inequality and differentiate, using $\ddot a>0$. Then $\dot a\ddot a\ge d_1a^3$, hence $\dot a^3\ge d_2a^4$ eventually by integration with $d_2>0$, contradicting positivity of $a^{-1/3}$ on an infinite future. Thus $\dot H\le0$. The same follows at $\alpha=0$ from $N=-2F\dot H$. A nonincreasing $H$ with a positive value gives a finite past affine end by exponential comparison, a negative value a finite future end. For $\beta\le0,c_*<3$, $F\ge f>0$ as required.

### 4.1. Two end arguments

For $\alpha\le0$ put
$$
P_H(z)=-2z+\tfrac43\beta z^3,\quad
\Psi=P_H(H)+2\alpha\ddot H+3\alpha(H^2)^{\displaystyle\cdot},\qquad
\dot\Psi=N-6\alpha\dot H^2\ge0 .
\tag{12}
$$
Suppose $H$ bounded. Average against translates of a nonnegative smooth unit-mass bump supported in $(0,1)$. Integration by parts onto the bump bounds the averages of $\Psi$; preceding and following averages sandwich its values. Thus both end limits are finite. For $\alpha<0$, (12) gives $\dot H\in L^2(dt)$. Whenever $H(t_j)\to z$ at one end, $H(t_j+\cdot)\to z$ uniformly on $[0,1]$ by Cauchy–Schwarz. Averaging again gives $\Psi(\pm\infty)=P_H(z)$ since bump derivatives integrate to zero. This limit identity is immediate at $\alpha=0$. Each end cluster set of $H$ is connected (nested compact closures of tail images) and contained in a finite polynomial level set, so $H$ has limits. Completeness requires its past limit nonpositive and future limit nonnegative. If $\beta H^2\le3/2$, then $zP_H(z)\le0$ on the range, so $\Psi(-\infty)\ge0\ge\Psi(+\infty)$. Monotonicity forces equality and constant $H$ by (12) or discreteness at $\alpha=0$. Completeness forces zero. At the origin simply use $N=-2\dot H$.

**Additional bounded-rate consequence of A09b II (hand argument).** Let $b_9=\beta+9\alpha\le0$. Direct differentiation, as in the [scalar statement, lines 48–61](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L48), gives
$$
J=2H-\tfrac43 b_9H^3-2\alpha(\dot H+3H^2)^{\displaystyle\cdot},\qquad
\Omega=a^{-3}J,\qquad
\dot\Omega=a^{-3}(-N-6H^2+4b_9H^4)\le0 .
\tag{13}
$$
This uses **global** residual NEC. The record gives staticity for *constant* $\Omega$, not constancy from completeness. We prove that extra step for bounded $H$. At $\alpha=0$ use $\beta\le0$ and $F\ge1$. Otherwise average **$J$**, not $\Omega$, as in (12): transfer the derivatives of $H,H^2$ to the bump to bound these averages. If $\Omega(t)>0$ the preceding average of $J=a^3\Omega$ is at least $e^{-3\|H\|_\infty}J(t)$, and if negative use the following average for the reverse inequality. Thus $J$ and hence $(\dot H+3H^2)^{\displaystyle\cdot}$ are bounded. Its primitive $\dot H+3H^2$ has bounded unit averages, so is bounded too. Hence $\dot H,\ddot H$ are bounded.

If $\Omega$ is not identically zero, reverse time if needed ($\Omega$ changes sign) to have $\Omega\le-\epsilon<0$ on a future tail. Then $J\le-\epsilon a^3$, so $a$ is bounded above there.

* For $\alpha<0$, (12) gives a future limit of $H$, necessarily zero by completeness and the upper bound on $a$. Hence $\Psi\le0$ with future limit zero. On a late tail $L_H=2-4\beta H^2/3\ge1$. From (12),
  $$
  H\ge(2\alpha\ddot H+6\alpha H\dot H)/L_H .
  $$
  The right side has integrals from a fixed late time bounded below: the second term is an exact derivative of a bounded function of $H$; integrate the first by parts, using bounded $\dot H$ and $\int\dot H^2dt<\infty$. Thus $a$ stays bounded away from zero. This contradicts $J\le-\epsilon a^3$ since translated averages of $J$ tend to zero by $H\to0$.
* For $\alpha>0$, $H$ cannot have a nonnegative local maximum since $J<0$ would give $\ddot H>0$ there. Nor can $H\ge0$ on a final tail: $a$ would be bounded below, so $(\dot H+3H^2)^{\displaystyle\cdot}$ would have a positive lower bound. Consequently $H<0$ eventually (any intervening nonnegative excursion between negative values has a maximum). Set $z=-H>0$. Completeness gives $\liminf z=0$. Along a sequence there with $z\to0$ also $\dot z\to0$ by bounded $\ddot z$ and positivity (Taylor's inequality on either side). Thus $\rho\to0$ along it by (6). Since $\dot\rho=3zN\ge0$, $\rho\le0$ on that tail. Substitution gives
  $$
  0\ge\rho/3=z^2-\beta z^4+\alpha(\dot z^2+6z^2\dot z-2z\ddot z),
  \qquad (\dot z-3z^2/2)^{\displaystyle\cdot}\ge z/(2\alpha)
  $$
  since $\beta\le0$. The bounded primitive gives $\int z\,dt<\infty$, so $a$ is bounded below and $z\to0$ by bounded $\dot z$. Again the translated averages of $J$ contradict its strict negative upper bound.

This proves the bounded-rate row. It does **not** settle unbounded, nonintegrable ends for $\alpha,\beta<0$ even assuming $F>0$. Clause 8 of the effective-coupling root instead requires $f>0$ and eventually $\dot a\ge0$ in the future, $\dot a\le0$ in the past.

### 4.2. Joint bound for positive coefficients

For $0\le c<3$, (11) gives $|m|\le M=4c/(9-3c)$, so (9) works through $9/7$. Differentiating $Z/f$ instead gives the form $Q+\sigma Z=2(\sigma+(1-m)\theta/2)^2+(3-m^2)\theta^2/2$, sufficient for $c<9\sqrt3/(4+3\sqrt3)$. These intermediate bounds and the [partial cubic argument](../../DISCOVERIES.md#flat-chart-amplitude-bounds) are superseded by the following [joint estimate](../../DISCOVERIES.md#joint-flat-chart-bound).

Take $\alpha,\beta>0$, $0<c<3$, $b=1-c/3$, $T=(1-b)/b$, $M=4T/3$, $K=\min(1,\beta/(4\alpha))$. Put
$$
\xi=m/M,\qquad \zeta=4\beta\dot H/(3Mf),\qquad y=b/f .
$$
Then $0\le\xi\le K$ by (11), and $\zeta+\xi\le y\le1$ by the time eigenvalue. For constants $0\le r\le1,s_m>0$, take $V=(\dot f+2Hf-4r\beta H^3/3)/(af^{s_m})$. The numerator derivative adds $4(1-r)\beta H^2\dot H$ to (8), giving
$$
-f^{s_m-1}V'=\frac{N}{a^2 f}+s_m\sigma^2+[s_m(2-rM\xi)-2]\sigma\theta+
[2-rM\xi-3M(1-r)\zeta]\theta^2 .
\tag{14}
$$
For comparison, ignoring the ratio and using only $\zeta\le1-\xi$, the determinant is concave in $\xi\in[0,1]$ along that line. Strict positivity at both ends is equivalent to
$$
3(1-r)M<4-s_m-1/s_m,\quad 4-2\sqrt3<s_m(2-rM)<4+2\sqrt3.
$$
Hence $3M<10-s_m-(1+3(4-2\sqrt3))/s_m$. The supremum $M_*=(10-2\sqrt{1+3(4-2\sqrt3)})/3$ follows by taking $s_m=\sqrt{1+3(4-2\sqrt3)}$ and $3(1-r)M_*=4-s_m-1/s_m$: both lower margins are strict below $M_*$ and $2s_m<4+2\sqrt3$. This optimizes only the separate estimate ($c<9M_* /(4+3M_*)$).

Now use the fixed ceiling $c=144/73$, so $b=25/73,T=48/25,M=64/25$. Choose $s_m=2,r=\min(1,5/(8K))$. The determinant in (14) is
$$
\Delta=3-r^2M^2\xi^2-6M(1-r)\zeta .
$$
For $K\le5/8$ or $\zeta\le0$, $\Delta\ge11/25$. Otherwise
$$
(1+T)y=1+(2\alpha T/\beta)(\zeta+2\xi)\le1+(T/(2K))(\zeta+2\xi).
$$
For $K<1$ this is equality, giving $\zeta+2\xi\le2K$; at $K=1$ use $\zeta+\xi\le1,\xi\le1$ instead. Thus
$$
\zeta\le\min\left(2K-2\xi,\frac{1+(T/K-1-T)\xi}{1+T-T/(2K)}\right).
$$
The denominator is positive. The worst determinant lies on this upper boundary and is concave along each segment. At $\xi=0$ the subtraction from 3 is $6M(K-5/8)/((1+T)K-T/2)$, increasing to $144/49$; at $\xi=K$ it is $64/25$. At the join $(2K-1,2-2K)$, putting $j=K-7/8\in[-1/4,1/8]$ gives
$$
25K^2\Delta=768K^3-1429K^2+736K-64
=27/64-3j/4+(587+768j)j^2\ge21/64 .
$$
The entries are bounded by (4), (11) and $f\ge b$. The form therefore controls $\sigma^2+\theta^2$ uniformly, hence $V^2=f^{-2}[\sigma+(2-rM\xi)\theta]^2$. As $f\le1+c/3$, (14) gives $V'\le-\delta V^2$ for some constant $\delta>0$. The argument of §3 forces $V=0$, then $\theta=0$. Together with §4.1 and the $F$ test for $\alpha>0,\beta\le0$, this proves the all-sign bound.

**A limit of this method, not a counterexample.** At $c=189/95$, $\beta=7\alpha/2>0$, test $(H^2,\dot H)=(0,c/(3\beta)),(c/(4\beta),c/(12\beta))$. The three products in (4) divided by $c$ are $(4/7,1,1/3)$ and $(1,1,5/6)$, with $(\xi,\zeta)=(0,32/59),(3/4,1/4)$. For $x_m=s_m(1-r)$ the determinants are
$$
\Delta_0=3-(s_m-2)^2-252x_m/59,\qquad
\Delta_1=s_m/32-[(s_m+63x_m-64)/64]^2 .
$$
Indeed
$$
4096\Delta_1+472\Delta_0+(s_m+63x_m-48)^2
=8[-7+20(s_m-2)-59(s_m-2)^2]<0 .
$$
For each fixed pair of constants one determinant is strictly negative. Scale both jets slightly inward and perturb the first to $H^2>0$; strict failure persists. Then $\ddot H$ can set $\sigma/\theta$ freely, and $\dddot H$ can set $N=0$ by (6). This [two-jet obstruction](../../DISCOVERIES.md#limit-of-the-flat-chart-test) rules out pointwise semidefiniteness over the allowed data for this family of multipliers. It does not produce a global solution or rule out a different argument.

## 5. Witnesses, scales and domains

**Affine ends versus extensions.** All null geodesics in (2) have the same end test by §3: their spatial momenta are constant and in conformal time they are straight unit-speed lines on the entire slab. No future timelike competitor can join two points on such a line: its spatial displacement is strictly less than the conformal duration by integration. Constant $a$ gives complete achronal instances, with all tensors zero.

In contrast $a=e^{ht}$, $h>0$, has $\ell=(e^{ht}-1)/h$. The missing past end is a chart cut, not a singularity: on the de Sitter hyperboloid $-Z_0^2+\sum_{i=1}^4Z_i^2=h^{-2}$ take $Z_0+Z_4=a/h$, $Z_i=ax_i$ for $i=1,2,3$. This covers only $Z_0+Z_4>0$. The full hyperboloid preserves all constant-curvature tensors and both invariant tests. Its closed scale factor $h^{-1}\cosh(ht)$ gives conformal duration $\pi$; finite null arcs are shorter than the antipodal cut, hence achronal. Ambient geodesic acceleration is a constant multiple of position, giving completeness, but not a global flat slicing.

**Power family.** For $a=\cosh^\nu(ht)$, $h,\nu>0$, $H=\nu hu$, $\dot H=\nu h^2(1-u^2)$, (6) gives
$$
\frac{N}{2\dot H}=-1+(6\nu-2)\widehat\alpha+
[2\widehat\beta\nu^2+(6-12\nu)\widehat\alpha]u^2 .
\tag{15}
$$
Both affine ends diverge since $a\ge1$. The total integral $-2\int\dot H\,dt/a$ is finite and negative (at $\nu=1$, $-\pi h$). For $\nu>1/3$ the central sign requires $\widehat\alpha\ge1/(6\nu-2)$; hence by the scalar limit $c_*\ge12\nu^2/(6\nu-2)\ge8/3$, equality in the last inequality only at $\nu=2/3$. The center fails at $1/3$. Below $1/3$ it forces $\widehat\alpha<0$; the tail requires $2\widehat\beta\nu^2\ge1+(6\nu-4)\widehat\alpha>1$, hence $3\widehat\beta\nu>9/2$ at the center.

At $\nu=2/3$, $(\widehat\alpha,\widehat\beta)=(1/2,9/8)$, (15) vanishes and (6) gives $\rho=2h^2/3$. The signed products in (4) are $2+2u^2/3,\,9/4-3u^2/4,\,3(1+u^2)/4$, and $F=(3-11u^2)/9$. Thus the family minimum is attained, although the extremal scalar amplitude and coupling infimum are limits. Every nonstatic example under the common premises has $c_*>144/73$; the infimum could still equal that lower endpoint. At $\nu=1/2,(1,0)$, $R=3h^2$ and $f=F=0$: weak positivity cannot replace strict positivity.

The flat powers and constant chart are geodesically complete for **all** causal types: conserved spatial momentum and the norm equation bound coordinate velocities on finite affine intervals since $a$ is bounded below. Smooth continuation then applies. They and full de Sitter have no proper connected smooth isometric spacetime extension: a short geodesic in a convex normal neighborhood from inside to a boundary point would contradict completeness. No low-regularity conclusion is needed.

**Joint diagnostic and energy conditions.** As in [the synthesis §5.1](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds), take
$$
D_j=|\alpha|^{j/2}\|\partial_t^j\dot H\|_\infty/\|\dot H\|_\infty,\quad j=1,2,
$$
zero for $\dot H\equiv0$, undefined as a scale test for nonzero profiles at $\alpha=0$. On the $\beta$ length replace $\alpha$ by $\beta$. For the powers, the ratios are $4\sqrt{|\widehat\alpha|}/(3\sqrt3),2|\widehat\alpha|$ since $\max|u(1-u^2)|=2/(3\sqrt3)$ and $\max|(1-u^2)(1-3u^2)|=1$. These are proved suprema, not samples. Simultaneous $c_*\le9/11,D_1,D_2\le1/10$ leaves only the constant complete solution under our premises. The exponential passes the numerical tests but fails completeness. The diagnostic measures comoving variation, not all boosted derivatives or perturbative control.

Entries are global **NEC/WEC/DEC/SEC** in order, 1 holds, 0 fails somewhere, ? undetermined. For isotropic sources NEC tests density plus pressure; WEC adds nonnegative density, DEC requires density at least absolute pressure, SEC adds density plus three pressures nonnegative to NEC.

| Profile; $(\widehat\alpha,\widehat\beta)$ | $c_*;\inf F$ | $(D_1,D_2)$ | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|---|---|
| Constant; any | $0;1$ | $(0,0)$ | 1111 | 1111 | 1111 |
| Exponential; $(1/20,1/20)$ | $3/5;7/10$ | $(0,0)$ | 1110 | 1110 | 1110 |
| $\nu=1/2$; $(1,0)$ | $3;0$ | $(4/(3\sqrt3),2)$ | 0000 | 1110 | 0000 |
| $\nu=2/3$; $(1/2,9/8)$ | $8/3;-8/9$ | $(4/(3\sqrt6),1)$ | 0000 | 1110 | 0000 |
| $\nu=1$; $(1/2,1)$ | $6;-3$ | $(4/(3\sqrt6),1)$ | 0000 | 1111 | 0000 |
| $\nu=1$; $(0,0)$, NEC premise dropped | $0;1$ | no scale | 0000 | 0000 | 1111 |

For the exponential $G,S_{\rm cl},T^Q$ equal $-h^2g$ times $3,57/20,3/20$ respectively, also on its extension. The first two powers have vacuum residuals $-\rho g$ with $\rho/h^2=3/4,2/3$; the third has radiation $\rho/h^2=3(1-u^2)^2/2$, $p=\rho/3$, $F=-3u^2$. These are simple source realizations, not generic consequences of NEC. Since $\dot H>0$, the total and hence, whenever $N\ge0$, the local term violate NEC. Without a solution or additional hypotheses the residual sign alone does not specify its other three conditions or those of the subtracted term.

**Units and trace.** Restore $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiplying physical stress by $8\pi G_N$. Both coefficients have units of length squared. On conformally flat metrics $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$ with $E_4=2R^2/3-2R_{ab}R^{ab}$. Matching only this trace [1,2] gives
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).
\tag{16}
$$
Count real conformal scalars, Majorana fermions (two per Dirac) and vectors. The quoted point-splitting/zeta prescription has $\chi=-18$, the dimensional one $+12$. A Lorentzian **source** action $+\kappa\int\sqrt{-g}R^2$ contributes $2\kappa H^{(1)}$ before absorbing $8\pi G_N$ because the inverse-metric variation of the integral is $-\sqrt{-g}H^{(1)}$. Thus $\Delta\alpha=-96\pi G_N\kappa$ (half that for a half coefficient). A change of subtraction changes the residual sign test unless compensated. A conserved homogeneous isotropic trace-free difference has density proportional to $a^{-4}$; its constant and a quantum state are not determined by the trace.

A nonempty spectrum gives $\beta>0$, excluding the $(1,0)$ power. For $n_s$ scalars alone the exponential requires $h^2\ell_P^2=18\pi/n_s$ with no shift, so $R\ell_P^2=216\pi/n_s$. For the optimizing and radiation powers respectively one needs $h^2\ell_P^2=(405,360)\pi/n_s$ and $\Delta\alpha\,h^2=(-5/8,-1/2)$; the corresponding $\sup R\ell_P^2$ are $(2160,4320)\pi/n_s$. One copy is not sub-Planckian. Increasing multiplicity at fixed hatted coefficients lowers Planck curvature, not $c_*$ or the derivative ratios.

## 6. Comparison and primary sources

**Which premise changes?** [Closed calibration §§1–3](closed-frw-rigidity.md) uses $v_c=1/a>0$ on a conformal strip in $(-\pi/2,\pi/2)$, $\alpha\le0$, global residual NEC, two zero limits of its boundary quantity and $(2\beta+4\alpha)\Xi<3$, automatic for $\beta\le-2\alpha$. With $u_c=dv_c/d\eta$, $\Xi=(u_c-v_c\tan\eta)^2+2v_c^2\tan^2\eta+6v_c^2$. The conclusion is a cosine, possibly time-cut de Sitter, not staticity. The equality extension is analytical; A07j uses a separate shifted test. The [closed examples §§4–5](frw-classification.md#4-where-the-closed-examples-cross-the-rigidity-bound) at $\alpha<0$, $7\le\beta/|\alpha|\le28$ drop flatness. Their hemisphere cuts extend to complete round slices with achronal lines; $G,S_{\rm cl},T^Q$ have respectively 0000, 1110, 0000. The two ranges $7$–$10$, $10$–$28$ have respectively $0.01\le\inf F<0.09$, $0.0065\le\inf F<0.04$ with $H^2$ replaced in $F$ by $H^2+1/a^2$. Their amplitudes exceed 2 and 1.8 respectively; neither passes the joint test or a half-unit floor.

[A02 §7](small-curvature.md#7-scope-analytical-limits-and-relation-to-other-results) drops homogeneity: $\alpha<0,\beta>3|\alpha|/4$ permits arbitrarily small amplitudes in an extendible Cauchy chart, with complete lines only on a sheet. Its relative transverse second derivative tends to one, and in the natural continuation the residual null test becomes negative (the transverse polynomial at $C=0$ there is negative, surviving a small null tilt). Its 0000, 1110, 0000 classification includes **analytical**, not certified, residual DEC. The [A02c register entry](../../DISCOVERIES.md#amplitude-and-coupling-boundaries) reports the opposite wedge $\alpha>0,\beta<-3\alpha/2$ on a two-sided lens, again amplitude only. Its #374 bundle was unavailable here: internal-only, not publicly replayable from this snapshot. On the reported assumptions negative total average and residual NEC give 0000, 1???, 0000; neither slow variation nor admissibility of an extension follows. The separate [A08x.9 scalar lemma](../proofs/anec-small-u-line/Challenge.lean) requires a whole coordinate line, positive lower comparison, coercive second derivative and divergent affine weights at both ends. Neither these nor additional decay/growth controls in [non-FRW arguments](non-frw-anec-counterexamples.md) follow just from amplitude.

**Weighted splitting.** For $\beta=0$, $f>0$, the horizon expansion in [3] becomes $Z=2\theta+(\log f)'$ for transverse area proportional to $a^2$. With weight $\psi=-\log f$, dimension four and synthetic dimension five, [4] gives $\mathrm{Ric}^5_\psi(k,k)=R_{kk}-f''/f=N/(a^2 f)$. Global signs, all null geodesics complete and a null line are available by §5. Theorem 1.6(i) as printed does not add weighted completeness at five, but the following paragraph discusses removing it and the conformal proof invokes it. That step uses divergence of $\int f\,d\ell$ at **both** ends, immediate under a positive floor, not a consequence of pointwise positivity alone as a weight condition. With this extra control constancy along a generator reduces the problem to ordinary focusing. Without it (9) gives $Z'\le-Z^2/3$ directly. For $\beta\ne0$ the weighted expression has the extra $2\beta H^2 R_{kk}/f$ of uncontrolled sign wherever $f>0$.

**Numbered references.** Comparisons concern the indicated versions, not priority.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9): separate state term, Euler sign, Majorana weights in (16); no import of their wall state.
2. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac counts, both vector choices. Pole regularity fixes their radiation constant to half their dimensionless counterterm parameter; the four-sphere continues to closed de Sitter, not a complete flat patch.
3. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27): horizon expansion with positive entropy density, not the independent cubic correction.
4. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, Lemma 4.2(2) at (4.7), §5 proof before (5.4): see the qualification above.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), Theorem 1, (3.4)–(3.5): complete flat/open slices, both affine ends, joint lower limit versus an existing **total** integral. We assume neither total sign nor integrability.
6. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1: convergence along a complete generator and in a transverse momentum-kernel direction at each time; both reduce to $\dot H\le0$, not our residual sign.
7. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(8): metric Jordan equation and separate matter and derivative signs. With our conventions at $\beta=0$ the action polynomial is $R-\alpha R^2/6$ with derivative $f$; we do not assume the Hessian sign.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI, distinguishes a quantum origin from an imposed small correction. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (6)–(9), (30)–(38): matching the particle-free homogeneous (9) gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. For closed matterless data with $\Lambda>0$, the expandable branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order. This does not select our unrestricted solutions.
9. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.4)–(3.11): opposite third-tensor time component, radiation and $\Lambda$, first-order substitution with division by nonzero $\dot a$ at (3.8). We retain derivatives through turning points. Journal-version sign comparison unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), pp. 438–441, (1)–(2), scales after (2), (7) and following zero: with opposite signature $R_*=-R$, $(R_*)^0{}_0=-A$, the local coefficient $1-R_*/(3M_S^2)+(R_*-2(R_*)^0{}_0)/(3H_S^2)$ becomes $F$ for $\alpha=-M_S^{-2},\beta=H_S^{-2}$ since $R-2A=6H^2$. Here $M_S,H_S$ denote the source's mass scales, not the expansion rate. The perturbation equation also has nonlocal terms; no stability criterion follows.
11. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1 and following discussion: self-consistent semiclassical **total** stress on a complete achronal geodesic, not any prescribed decomposition.

**Unchecked originals.** Full equations were unavailable for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) (publisher PDFs denied), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (metadata only). No inference from abstracts.

## 7. Formal scope and chronology

The two chart roots use the curvature and stress signs of (1), the conformal pullback, all sixteen field equations and an existential conserved NEC residual `Scl`, not prescribed radiation. See [definitions 19–64](../proofs/anec-effective-coupling/Challenge.lean#L19), [103–134](../proofs/anec-effective-coupling/Challenge.lean#L103), [158–221](../proofs/anec-effective-coupling/Challenge.lean#L158). `MC` requires achronality and integrability and concludes nonnegativity. The staticity clauses need neither; equality follows from the vanishing tensor. Only the indicated conjuncts support the theorem here. SHA-256 pairs are frozen Challenge then submitted Main.

* `MasterConjecture.effective_coupling_rung`, [Challenge 277–285](../proofs/anec-effective-coupling/Challenge.lean#L277), [Main 1538](../proofs/anec-effective-coupling/src/Main.lean#L1538), [configuration](../proofs/anec-effective-coupling/comparator.json), [receipts](../proofs/anec-effective-coupling/receipts.json): clauses 2–4, coupling equivalence, `MC` and rigidity for $\beta\ge0$ (sign needed for the latter two). Submission 70 → plain 57 → paranoid 58, 60.
  * `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`
  * `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc`
* `MasterConjecture.small_curvature_rung`, [Challenge 291–305](../proofs/anec-small-curvature/Challenge.lean#L291), [Main 1422](../proofs/anec-small-curvature/src/Main.lean#L1422), [configuration](../proofs/anec-small-curvature/comparator.json), [receipts](../proofs/anec-small-curvature/receipts.json): clauses 1–3, spectral equivalence, rigidity and `MC` at $c\le9/11$ (no ceiling restriction for equivalence). Submission 122 → plain 79 → paranoid 91.
  * `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`
  * `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec`

All five records report accepted, exit 0, run-file configuration and matching build sidecar. Permitted axioms: `Classical.choice`, `Quot.sound`, `propext`. The [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) matches both local exports on the seven receipt-map inputs per project and receipts themselves. Lean `v4.35.0`; [coupling](../proofs/anec-effective-coupling/lake-manifest.json) and [amplitude](../proofs/anec-small-curvature/lake-manifest.json) manifests include transitive revisions. Mathlib `inputRev` is the version tag despite the Lake commit request and historical warning; both resolved revision and export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`.

Public snapshots show [v1 and first report](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) (`8ad66b1d`), [reports 2–3](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) on v1, [Challenge and Main backfilled together](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), then [v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/flat-frw-rigidity.md) (`d1d02bde597990f001c47ac56a50622a5d762f7263babb6770aa447fb9402601`). The [earlier correctness report](flat-frw-rigidity.review2.md#3-r1-and-s12--formal-boundary) records failed attempts before the two successful submissions. The pre-backfill sequence and raw runs are internal-only, not publicly replayable as historical executions. See [fresh replay procedure and limits](../proofs.md). No independent replay, certification of §§4–6 by these roots, transfer of earlier reviews to v3 or human approval is claimed. Human QFT-on-curved-spacetime review remains required.
