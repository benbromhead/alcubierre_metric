# Rigidity of complete flat Friedmann charts with a prescribed local curvature stress

**Abstract.** On $\mathbb R\times\mathbb R^3$ with smooth positive scale factor, assume one two-sided complete affine null geodesic **in the flat chart** and the null energy condition everywhere on the residual $G-T^Q$, with $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ and no additional radiation. The chart is Minkowski if $c_*=\sup_{t,i}\max(|\alpha R|,|\beta\lambda_i|)\le9/11$ for the mixed Ricci eigenvalues, or if $\beta\ge0$ and $F=1-\alpha R/3-2\beta H^2>0$. These are the two recorded Lean chart results. The first bound gives $F\ge2/11$; the expanding de Sitter patch can pass both tests but lacks the past affine end. Analytically, $F\ge0$ suffices at **positive** $\beta$, and bounded $H$ suffices if $\beta+9\alpha\le0$. No total-integral premise is needed. Varying **both real coefficients and all nonstatic profiles** under the initial hypotheses, we obtain
$$
 117819/59273<c_{\rm flat}:=\inf c_*<8280723/3333461
 \qquad (1.98773\ldots,\ 2.48412\ldots).
$$
A complete polynomial flow beats the power-of-cosh minimum $8/3$ with a canonical scalar residual and finite negative total null average. Its upper-comparison example has $\inf F<-0.77$ and second derivative ratio above $1.15$ even on the shorter coefficient length, not the $0.1$ variation regime. A fixed **negative** radiation addition can instead allow arbitrarily small amplitudes and slow variation; this changes the law. The results concern a prescribed unreduced stress, not stability or the existence of such a negative quantum source.

**Scope · v5.** Flat argument for the [FRW comparison §3](frw-classification.md#32-how-far-the-amplitude-argument-goes) and [Track A §4.1](frw-anec-classification.md#41-complete-flat-frw-rigidity-for-both-signs-of-alpha-and-the-flat-monotone-kernel-a08a--a09b-part-ii), not a separate classification. Sections 1–3 give the common reduction and chart arguments. The weak-sign result, §§4–6 and all improved bounds are analytical; §7 identifies the evidence. The total null average vanishes in the rigidity cases because the metric is Minkowski.

| Symbols | Meaning |
|---|---|
| $G=S,T^Q,S_{\rm cl}$ | Total, prescribed local term, residual (called $D$ in the synthesis) |
| $t,a,H,U$ | Cosmic time, scale factor, $\dot a/a$, $\dot H+2H^2$ |
| $A,B,R,P$ | Time and spatial Ricci eigenvalues, scalar curvature, Schouten tensor |
| $\rho,p,N$ | Residual density, pressure, sum |
| $f,F,c_*,c,c_{\rm flat}$ | Scalar $1-\alpha R/3$, null Ricci coefficient, joint amplitude, its ceiling, nonstatic infimum |
| $\ell,k,\theta,\sigma$ | Normalized affine parameter, tangent, $(\log a)'$, $(\log f)'$ |
| $W,m,Z,Q$ | Cubic correction numerator, cubic weight, corrected expansion and quadratic form (8)–(9) |
| $\Psi,J,\Omega,b_9$ | Primitive (12), numerator and weighted quantity (13), $\beta+9\alpha$ |
| $b,T,M,K$ | §4.2 floor for $f$, $c/(3-c)$, $4T/3$, capped coefficient ratio |
| $r,s_m,V,\Delta,\xi,\zeta,y$ | Cubic fraction, exponent, multiplier, determinant, normalized $H^2,\dot H$ and $b/f$ in §4.2 |
| $D_K,z_m,v_m,Z_K,p_K,J_K$ | Envelope denominator, $rM$, $s_m(2-z_m\xi)$, $Kz_m$, junction values of $Kv_m,K^2\Delta$ |
| $h,\tau,\nu,u,\widehat\alpha,\widehat\beta$ | Inverse time, $ht$, power, $\tanh\tau$, $\alpha h^2,\beta h^2$ |
| $\delta_b,y_b,x,P_b,g_b,p_b$ | Power excess above $9/8$, flow rate $H/h$, its square, speed factor, speed, reference scalar product |
| $L,E,\lambda_b,w_b,r_b$ | Reference hatted coefficients, common rescaling, reference null and density profiles |
| $z_b,\phi,\mathcal V$ | Angular parameter, canonical field and its potential |
| $D_j^{(\gamma)},D_{\max},D_j$ | Variation on coefficient $\gamma$, largest absolute coefficient, variation on its length |
| $C_r,c_r,J_r,Q_b$ | Absorbed radiation constant, $C_r/h^2$, $a^4(1-x)$, modified-flow quotient $(P_b-2)/(1-x)$ |
| $w_\lambda,r_\lambda,w_r,r_r$ | Scaled null and density profiles, then their transferred counterparts |
| $X_p,d_r,m_p$ | Squared hyperbolic tangent, shifted central sign parameter and largest absolute hatted coefficient in §5.4 |
| $n_s,n_M,n_v,\chi_{\rm vec},\kappa$ | Real scalar, Majorana, vector counts, vector weight and full source-action coefficient |
| $X_c,Y_c,\eta,\chi_c,\omega_c$ | Closed $H^2+1/a^2,\dot H-1/a^2$, conformal time, $\beta/\lvert\alpha\rvert$, $2\chi_c-4$ |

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

Any two representations in (3) must have the same $\mu$: otherwise their difference expresses a rank-four tensor as a difference of two tensors of rank at most one. Thus $\mu=H^2/2$, proving (5) even when $\dot H=0$. The repeated **Ricci** eigenvalue is $2\mu+R/6=B$, not $\mu$; no derivative of a rank-one decomposition is needed.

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

**What if the effective coefficient vanishes? (Analytical.)** Keep $\beta\ge0$ but assume only $F\ge0$. The zero set to examine first is that of **$f$**, not $F$. Since $0\le F\le f$, (6) gives
$$
 (\dot f/a)^{\displaystyle\cdot}\le 2|\dot H|f/a .
$$
At a zero of $f$ its derivative also vanishes. Integrating twice on an adjacent interval of length $d$ to the right gives
$\max f\le d^2(\max a)\max(|\dot H|/a)\max f$ there. The factor is less than one for short intervals, and time reversal gives the left side. Thus the zero set is open and closed. If $f>0$, (10) still applies with $0\le m\le2/3$ and gives $Z=0$ by the same reciprocal argument. Even if $F=0$, $Q=(\sigma-m\theta/2)^2+(2-m-m^2/4)\theta^2$ has last coefficient at least $11/9$. Hence $H=0$, in fact $F=1$.

If $f\equiv0$ and $\beta>0$, then $H=0$, contradicting $f=0$. At $\beta=0$ this escape requires $\alpha\ne0$ and $\dot H=1/(2\alpha)-2H^2$. Separation gives a tangent pole for negative $\alpha$. For positive $\alpha$ the equilibria $\pm1/(2\sqrt\alpha)$ lose an affine end, exterior coth solutions have a finite pole and the interior orbit gives precisely $a=a_0\sqrt{\cosh((t-t_0)/\sqrt\alpha)}$, $a_0>0$. Section 5.1 verifies this complete exception: $F$ vanishes **everywhere**, not at isolated points. This [weak-sign argument](flat-frw-rigidity.review7.md#1-new-requests-and-independent-analytical-deductions) is not part of the strict chart record.

## 4. How far does amplitude control go?

Keep (1)–(2), **global** $N\ge0$ and both infinite affine ends throughout. Set $c_*=\sup_t\max(|\alpha R|,|\beta A|,|\beta B|)$. The rows below suffice for staticity. Staticity itself gives both metric tests ($c_*=0,F=1$) and bounded $H$; it does not require any coefficient sign. The constants are not asserted sharp. The extensions are analytical, not stronger readings of the two chart records.

| Coefficients | Sufficient extra hypothesis |
|---|---|
| All signs | $c_*\le117819/59273$ |
| $\beta>0$ | $F\ge0$; at $\beta=0$ see the one exceptional family in §3 |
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

The overlap at $9/11$ is about **metric tests before imposing all the premises**. For instance the exponential with $(\alpha h^2,\beta h^2)=(1/10,1/20)$ has $F=1/2$ but $c_*=6/5$; its stresses are as in §5.3 since $H^{(1)}=0$. Once the rigidity hypotheses hold, both conclusions describe the same constant metrics.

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

**The joint envelope.** First take $c=144/73$, so $b=25/73,T=48/25,M=64/25$. Choose $s_m=2,r=\min(1,5/(8K))$. The determinant in (14) is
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
**A uniform gap.** Thus $21/1600$ is a common determinant floor. The [first improvement](flat-frw-rigidity.review4.md#1-changes-required-and-bounds) keeps $s_m,r$ fixed for each $K$ and increases $M$ to $513/200$, i.e. $c=4617/2339$. Recompute the normalized variables at the new ceiling. For $K>5/8,\zeta>0$ the second line above has decreasing intercept $1/[1+T(1-1/(2K))]$ and the same join with the first. It bounds the envelope on the left of the join, the fixed first line on the right. Thus the **upper envelope**, not necessarily the physical jet set, contracts. At the same normalized point the two nonnegative subtractions from 3 increase by factors $(513/512)^2$ and $513/512$. Hence
$$
\Delta\ge3-(513/512)^2(3-21/1600)=606549/419430400>0.
$$
For $K\le5/8$ or $\zeta\le0$ simply use $3-(5M/8)^2$.

**A larger gap by evaluating the join again.** At arbitrary nearby $M$, $T=3M/4$, the same envelope proof gives only three losses $3-\Delta$ to check when $K>5/8,\zeta>0$:
$$
\frac{6M(K-5/8)}{(1+T)K-T/2},\qquad
\left(\frac{5M(2K-1)}{8K}\right)^2+
12M(1-5/(8K))(1-K),\qquad (5M/8)^2.
$$
The first increases in $K$ since $5(1+T)/8-T/2>0$. Put $M=257/100$, i.e. $c=2313/1171$. At $K=1$ the first is $9M/(4+3M/2)<3$; the last is also strictly below 3 and covers the discarded cases. At the join, with the same $j=K-7/8$,
$$
\begin{aligned}
25600K^2\Delta
 &=76800K^2-66049(2K-1)^2-789504K(K-5/8)(1-K)\\
 &=951/16-2067j+(602108+789504j)j^2\\
 &\ge951/16-2067^2/(4\cdot404732)>56 .
\end{aligned}
$$
Here $j\ge-1/4$. All three losses are continuous on the compact $5/8\le K\le1$ and in $M$ near this value. Their strict margins therefore persist for a **common** small increase in $M$, hence in $c=9M/(4+3M)$.

**A coefficient-dependent exponent.** We can do better without differentiating a variable exponent. Fix $s_m,r$ as functions of the **constant coefficients**, not of the orbit. Put $z_m=rM$, $v_m=s_m(2-z_m\xi)$. The general determinant from (14) is
$$
 \Delta=2v_m-1-v_m^2/4-3s_m(M-z_m)\zeta .
$$
For comparison, the [two intermediate tests](frw-classification.md#32-how-far-the-amplitude-argument-goes) use $(M,s_m)=(323/125,2),(261/100,9/4)$, giving $c=2907/1469,2349/1183$ respectively. Both take $z_m=M$ through $K=2/3$, then $3-7K/5$ and $5/2-3K/4$ respectively. The proof below supersedes both, including the [second proposal](flat-frw-rigidity.review6.md#1-new-requests-and-analytical-results-outside-the-draft).

Take [the refined multiplier](../../logs/20261229T040002Z.md#L59) with
$$
 M=13091/5000,\qquad c=9M/(4+3M)=117819/59273.
$$
For $K\le2/3$ choose $s_m=9/4$, $z_m=M$. Then $.57<v_m\le 9/2$ and the $\zeta$ term vanishes. For $2/3\le K\le1$ put
$$
 D_K=1+T-T/(2K),\qquad
 z_m=M+10^{-6}-\frac{4s_m-1-s_m^2}{3s_m}D_K,\qquad Z_K=Kz_m .
$$
Use the following exponents, allowing either choice at a join. For the envelope junction $(2K-1,2-2K)$ write
$$
 p_K=s_m[2K-Z_K(2K-1)],\qquad
 J_K=2p_KK-K^2-p_K^2/4-3s_mK(MK-Z_K)(2-2K).
$$
These are polynomials since $KD_K$ is affine. The last four columns give **strict lower bounds** on the Bernstein coefficients of the indicated polynomials, not samples.

| $K$ interval | $s_m$ | $Z_K$ | $MK-Z_K$ | $s_m(2-Z_K)-67/125$ | $J_K$ |
|---|---:|---:|---:|---:|---:|
| $[2/3,.867]$ | $5/2$ | 1.381 | .364 | .244 | .004728 |
| $[.867,.877]$ | $231/100$ | 1.604 | .665 | .345 | .00003045 |
| $[.877,1]$ | $9/4$ | 1.592 | .703 | .013 | .002257 |

**Exact check used here and in §5.** Treat every finite decimal as rational. For each polynomial of actual degree $d$ on $[l_0,l_1]$ use $n=16$ equal cells here. For each $i=0,\ldots,n-1$, expand
$$
 p_{\rm test}\big(l_0+(l_1-l_0)(i+u_B)/n\big)=\sum_{k=0}^d a_k u_B^k,\qquad
 B_j=\sum_{k=0}^j a_k\binom jk/\binom dk,\quad 0\le j\le d .
$$
Compare each $B_j$ with the table entry. Equivalently convert once on the entire interval and bisect four times: form successive rows of adjacent pairwise means, taking the left edge top to bottom and right edge bottom to top for the two child lists. The Bernstein basis is nonnegative and sums to one. For example the middle row's least junction control lies between $.0000304597$ and $.0000304598$.

It follows that $0<z_m<M$ on the three rows, $4-2\sqrt3<67/125<v_m\le5<4+2\sqrt3$. Thus $\Delta>0$ for $\zeta\le0$ and at the right vertex. For $\zeta>0$ the same two upper lines derived above apply ($D_K>0$); the determinant decreases with $\zeta$ and is concave on each segment. At the left vertex $D_K\Delta(0,1/D_K)=3s_m10^{-6}$ by construction. At the junction $K^2\Delta=J_K>0$. This proves a uniform margin which persists for a common small increase of $M$ by continuity separately on the finitely many closed branches. This argument gives no specified larger endpoint: for example at $M=2.61829,K=.877,s_m=2.31$ the junction determinant is negative by substitution.

The form has bounded entries by (4), (11) and $f\ge b>0$. Its determinant floor and bounded trace bound the least eigenvalue away from zero. Thus the form controls $\sigma^2+\theta^2$, hence $V^2=f^{2-2s_m}[\sigma+(2-z_m\xi)\theta]^2$. Using also $f\le1+c/3$, (14) gives $V'\le-\delta V^2$ for some constant $\delta>0$. Section 3 forces $V=0$, then $\theta=0$. For $\alpha>0,\beta\le0$ the $F$ test applies since $c<3$; for $\alpha\le0$ use (11) and §4.1 since $c<9/2$, treating the origin separately. This proves $c_{\rm flat}>117819/59273$, not just a weak lower bound.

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
For each fixed pair of constants one determinant is strictly negative. Scale both jets slightly inward and perturb the first to $H^2>0$; strict failure persists. Then $\ddot H$ can set $\sigma/\theta$ freely. Since $2\alpha\ne0$, (6) with $N=0$ is a smooth equation solved for $\dddot H$; local existence realizes these data with strict amplitude slack on a short interval. This [two-jet obstruction](flat-frw-rigidity.review4.md#1-changes-required-and-bounds) rules out pointwise semidefiniteness for this constant-parameter family. It does not produce a global solution or rule out a different argument.

## 5. Witnesses, scales and domains

**Affine ends versus extensions.** All null geodesics in (2) have the same end test by §3: their spatial momenta are constant and in conformal time they are straight unit-speed lines on the entire slab. No future timelike competitor can join two points on such a line: its spatial displacement is strictly less than the conformal duration by integration. Constant $a$ gives complete achronal instances, with all tensors zero.

In contrast $a=e^{ht}$, $h>0$, has $\ell=(e^{ht}-1)/h$. The missing past end is a chart cut, not a singularity: on the de Sitter hyperboloid $-Z_0^2+\sum_{i=1}^4Z_i^2=h^{-2}$ take $Z_0+Z_4=a/h$, $Z_i=ax_i$ for $i=1,2,3$. This covers only $Z_0+Z_4>0$. The full hyperboloid preserves all constant-curvature tensors and both invariant tests. Its closed scale factor $h^{-1}\cosh(ht)$ gives conformal duration $\pi$; finite null arcs are shorter than the antipodal cut, hence achronal. Ambient geodesic acceleration is a constant multiple of position, giving completeness, but not a global flat slicing.

### 5.1. The power family and its minimizers

For $a=\cosh^\nu(ht)$, $h,\nu>0$, $H=\nu hu$, $\dot H=\nu h^2(1-u^2)$, (6) gives
$$
\frac{N}{2\dot H}=-1+(6\nu-2)\widehat\alpha+
[2\widehat\beta\nu^2+(6-12\nu)\widehat\alpha]u^2 .
\tag{15}
$$
Both affine ends diverge since $a\ge1$. The total integral $-2\int\dot H\,dt/a$ is finite and negative (at $\nu=1$, $-\pi h$). For $\nu>1/3$ the central sign requires $\widehat\alpha\ge1/(6\nu-2)$; hence by the scalar limit $c_*\ge12\nu^2/(6\nu-2)\ge8/3$, equality in the last inequality only at $\nu=2/3$. The center fails at $1/3$. Below $1/3$ it forces $\widehat\alpha<0$; the tail requires $2\widehat\beta\nu^2\ge1+(6\nu-4)\widehat\alpha>1$, hence $3\widehat\beta\nu>9/2$ at the center.

At $\nu=2/3$, $(\widehat\alpha,\widehat\beta)=(1/2,9/8)$, (15) vanishes and (6) gives $\rho=2h^2/3$. The signed products in (4) are $2+2u^2/3,\,9/4-3u^2/4,\,3(1+u^2)/4$, and $F=(3-11u^2)/9$. The family minimum is attained, although the scalar supremum and coupling infimum are limits. The separate power $\nu=1/2,(1,0)$ has $R=3h^2$ and $f=F=0$: weak positivity cannot replace strict positivity.

Equality in the power bound fixes $\nu=2/3,\widehat\alpha=1/2$, **not** $\widehat\beta$. Write $\widehat\beta=9/8+\delta_b$. The tail NEC and central time eigenvalue require $0\le\delta_b\le5/24$. Conversely this interval suffices: both spectral products above scale by $1+8\delta_b/9$, and
$$
N/(2\dot H)=8\delta_b u^2/9,\qquad
\rho/h^2=2/3-16\delta_b u^4/27,\qquad
\inf F=-8(1+\delta_b)/9.
$$
Thus $N/h^2\le8\delta_b/27$, $2\rho>N$ and the strong condition fails at the center.

The [canonical residual](flat-frw-rigidity.review7.md#1-new-requests-and-independent-analytical-deductions) for this entire interval is
$$
 \phi=\sqrt{32\delta_b/27}\operatorname{sech}\tau,\qquad
 \mathcal V(\phi)/h^2=2/3-16\delta_b/27+\phi^2/2 .
$$
Indeed $\dot\phi=-hu\phi$, $\dot\phi^2=N$, and $\dot\phi^2/2+\mathcal V=\rho$. The velocity **reverses** for $\delta_b>0$; using the positive square root on both sides would give a cusp. Directly $\ddot\phi+3H\dot\phi=h^2[(2u^2-1)-2u^2]\phi=-h^2\phi$ even at the turn. The potential curvature is $h^2$; at $\delta_b=0$ this is one choice for a constant field, not a mass fixed by vacuum stress.

The [other power optimization, A01i](../../logs/20261228T140002Z.md#flat-extremizers) uses reciprocal exponent $p_0=1/\nu$ and limiting rate $\nu h$. Its amplitude is $\max(|\alpha|,|\beta|)\sup|R|$, **not** (4). Its second cost is the supremum of a pointwise ratio: $4h^2\max(|\alpha|,|\beta|)$, twice the ratio of norms below. Its minimum amplitude $6/[p_0(3-p_0)]$ at $p_0=1+\sqrt{2/3}$ and the different unit-derivative-budget optimum therefore do not improve the present bounds.

### 5.2. A non-power bounce and a smaller amplitude

Use a common rescaling of **both** coefficients, $(\widehat\alpha,\widehat\beta)=\lambda_b(L,E)$, and
$$
 y_b=H/h,\quad x=y_b^2,\quad g_b=(1-x)P_b(x),\qquad
 \frac{dy_b}{d\tau}=g_b,\quad \frac{d\log a}{d\tau}=y_b,\quad
 y_b(0)=0,\quad a(0)=1 .
$$
Lists give the coefficients of $1000P_b$ in degrees $0$ through $5$, then $20$; omitted entries vanish. A change of speed changes the metric, whereas a common scaling changes only the split.

| Flow | $1000P_b$ | Reference $(L,E)$ | $\lambda_b$ |
|---|---|---|---|
| [Original](flat-frw-rigidity.review5.md#1-new-items-and-their-effect-on-the-physics) | $(1790,146,103,63,66,75;0)$ | $(33/160,297/640)$ | $[1000/1001,1]$ |
| [.12](../../logs/20261228T170002Z.md#L25) | $(1790,146,103,63,66,75;-243)$ | $(999/1000)(33/160,297/640)$ | $1$ |
| [.15](flat-frw-rigidity.review6.md#1-new-requests-and-analytical-results-outside-the-draft) | $(1745,134,93,92,-35,181;-210)$ | $(20632,47454)/100000$ | $[10000000/10000383,1]$ |

In particular .12 already includes $999/1000$ in its **reference** pair. The .15 interval includes $40000/40001$ of the FRW comparison and [$80000/80003$](../../logs/20261229T040002Z.md#L75); its left endpoint is a further analytical tightening here.

The simple speed zeros at $\pm1$ give infinite travel times by separation. Uniqueness makes the solution odd in $y_b$ and even in $a$, with $a\ge1$. Subtracting the simple pole of $1/g_b(y_b^2)$ at either end leaves a bounded integrand. Thus $1-x$ is asymptotic to a positive constant times $e^{-2P_b(1)|\tau|}$, and $a$ to a positive constant times $e^{|\tau|}$ since $1-|y_b|$ is integrable there. A cosh power normalized by its limiting rate would have constant $P_b$. Here the total integral is $-2h\int_{-1}^1dy_b/a$, finite and strictly negative.

For $\lambda_b=1$ define $w_b=N/(2h^2g_b)$ and $r_b=\rho/h^2$. In the next formulas subscripts $x$ mean ordinary polynomial derivatives. Using $\dot H=h^2g_b$, $\ddot H=2h^3 y_b g_b g_{b,x}$ in (6) gives
$$
\begin{aligned}
 w_b&=-1+2Ex+L[6g_b+6xg_{b,x}+2g_bg_{b,x}
        +4x(g_{b,x}^2+g_bg_{b,xx})],\\
 r_b&=3[x-Ex^2+L(g_b^2-6xg_b-4xg_bg_{b,x})].
\end{aligned}
$$
For the scaled pair, by linearity the corresponding polynomials are
$$
 w_\lambda=\lambda_b w_b-(1-\lambda_b),\qquad
 r_\lambda=\lambda_b r_b+3(1-\lambda_b)x .
$$

**Reproducible bounds on the continuum.** Put $g_0=g_b(0)$ and $g_{\tau\tau}=2g_b[g_bg_{b,x}+2x(g_{b,x}^2+g_bg_{b,xx})]$. Use the §4.2 rational test on $[0,1]$, **64 cells** (six bisections), at reference coefficients. One may construct $r_b$ first and differentiate: $-r_{b,x}/3=w_b$ identically, also at zero. The following are strict lower bounds on the least controls, with the final column used **only** on the modified rows:

| Flow | $P_b$ | $w_b$ | $r_b-3/2$ | $r_b-g_bw_b-1$ | $-1-g_{b,x}$ | $3+g_{b,x}$ | $3Eg_0-6L(g_b+2x)$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Original | 1.78 | .00123 | .10 | .60 | .64 | .75 | — |
| .12 | 1.78 | .00006658 | .10 | .60 | .64 | .86 | .00113 |
| .15 | 1.74 | .00003759642 | .07 | .57 | .61 | .905 | .00000001566 |

For each row the controls of $4g_0^2-4xg_b^2g_{b,x}^2,\ 8g_0+g_{\tau\tau},\ 8g_0-g_{\tau\tau}$ exceed $6,3,10$ respectively. For .15 only, refine $w_b$ to **256 cells**: the least control lies in $(.0000383748,.0000383749)$. Thus $w_b>383/10^7$ and $w_\lambda=\lambda_b(w_b+1)-1>0$ even at the new left endpoint. The other rows have strict slack by the table. Moreover $r_\lambda-g_bw_\lambda=\lambda_b(r_b-g_bw_b)+(1-\lambda_b)(3x+g_b)>1$ since $3x+g_b$ increases from $g_0>1$. This gives strict residual NEC at finite times, WEC and DEC. Since $N\to0$ but $r_\lambda\to3(1-\lambda_b E)>0$, SEC fails in both tails.

**Which product dominates?** The reference spectral products $3E(g_b+x),E(g_b+3x)$ are nonnegative and have suprema $3Eg_0$ at the center and $3E$ at the limit, by the slope tests. On the original row these are $2.492015625,1.3921875$. Its scalar product $p_b=6L(g_b+2x)$ satisfies
$$
 p_{b,xx}=\tfrac{99}{80}(-0.086-0.240x+0.036x^2+0.180x^3-2.25x^4)<-1/10
$$
since $x^3,x^2\le x$. At $x_0=87/100$ direct substitution gives $2.49296<p_b(x_0)<2.492964$ and $|p_{b,x}(x_0)|<0.00032$. Completing the square in the quadratic upper tangent gives
$$
 2.4929<p_b(x_0)\le\max p_b
 \le p_b(x_0)+5p_{b,x}(x_0)^2<2.493 .
$$
Thus the original is **scalar-dominated**. On both modified rows $p_b<3Eg_0$ throughout by the last control column, so the **time eigenvalue** now attains the cost. All three products scale by $\lambda_b$. On each row $F_x=-2\lambda_b[L(g_{b,x}+2)+E]<0$ since $E>L$; $\inf F=1-\lambda_b(4L+2E)$ is an end limit, not attained. The costs on .15 in decreasing order of scale are
$$
 2.4842169,\quad 2.4842169\,(40000/40001),\quad
 2258379/909125,\quad 8280723/3333461
$$
at $1,40000/40001,80000/80003,10000000/10000383$ respectively. Strict uniform slack in $w_\lambda$ and the density gap permits a further small decrease of the last scale while the same central cost decreases. Thus, with §4.2,
$$
 \boxed{\quad 117819/59273<c_{\rm flat}<8280723/3333461\quad}.
$$
The strict upper inequality uses continuity, **not** a claim that the last displayed example has a cost below its own value. No transfer enters the infimum; neither attainment nor sharpness is established.

**Scalar realization and its endpoints.** Let $y_b=\sin z_b$ on $|z_b|<\pi/2$. Define on the **entire** real $z_b$-axis
$$
 \frac{d\phi}{dz_b}=\sqrt{2w_\lambda/P_b},\qquad
 \phi(0)=0,\qquad \mathcal V(\phi(z_b))=h^2(r_\lambda-g_bw_\lambda),
 \qquad x=\sin^2 z_b .
$$
The field derivative is smooth, periodic and bounded away from zero, so $\phi$ is a diffeomorphism onto $\mathbb R$; no field identification is imposed. The potential is smooth and positive beyond both finite limiting field values. On the physical interval $\dot z_b=h\cos z_b\,P_b$, so $\dot\phi^2=N$ and $\dot\phi^2/2+\mathcal V=\rho$. Conservation gives $\ddot\phi+3H\dot\phi+d\mathcal V/d\phi=0$ because $\dot\phi>0$ at every finite time. In fact $r_{\lambda,x}=-3w_\lambda$ by conservation away from the center, hence polynomially everywhere. At either endpoint $x=1$ the potential is stationary with
$$
 \frac{d^2\mathcal V}{d\phi^2}=h^2P_b(1)[3-P_b(1)]>0
$$
by $g_{b,x}(1)=-P_b(1)$ and $d^2x/dz_b^2=-2$. In units of $h^2$ this is $1.697951$ on the original ($P_b(1)=2.243$) and $2$ on .12 and .15 ($P_b(1)=2$), independent of common scaling. This realizes only the residual, not a state generating $T^Q$, and is not a spectrum of coupled perturbations.

**Completeness versus maximality.** The flat powers, all three polynomial flows and the constant chart are geodesically complete for **all** causal types. Conserved spatial momentum and the norm equation bound coordinate velocities on finite affine intervals since $a$ is bounded below; hence position and velocity stay in compact sets there and smooth continuation applies. They and full de Sitter have no proper connected smooth same-dimensional isometric extension: a short geodesic in a convex normal neighborhood from inside to a boundary point would contradict completeness. No low-regularity conclusion is needed.

### 5.3. Joint diagnostic and energy conditions

For $\gamma=\alpha,\beta$ or $D_{\max}=\max(|\alpha|,|\beta|)$ use
$$
 D_j^{(\gamma)}=|\gamma|^{j/2}\|\partial_t^j\dot H\|_\infty/\|\dot H\|_\infty,
 \qquad D_j=D_j^{(D_{\max})},\qquad j=1,2.
$$
Assign zero to the identically zero profile. Otherwise require a finite nonzero denominator; a zero coefficient supplies no variation length. This distinguishes the [single-length comparison](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds) from the simultaneous test on both active lengths. For powers the ratios are $4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2$ since $\max|u(1-u^2)|=2/(3\sqrt3)$ and $\max|(1-u^2)(1-3u^2)|=1$.

For each flow $\|\dot H\|_\infty=h^2g_0$. The derivative certificates of §5.2 bound $(D_1^{(\alpha)})^2<4L\lambda_b$ and $D_2^{(\alpha)}<8L\lambda_b$. The table gives lower tests from $4Lxg_b^2g_{b,x}^2/g_0^2$ at $x=1/4$ and $2Lg_0|g_{b,x}(0)|$ at zero. The first number is rounded down, the second is exact there. They are not asserted extrema.

| Flow | $c_*/\lambda_b$ | $(1-\inf F)/\lambda_b$ | $(D_1^{(\alpha)})^2/\lambda_b$ | $D_2^{(\alpha)}/\lambda_b$ |
|---|---|---:|---:|---:|
| Original | $(2.4929,2.493)$ | 1.753125 | $>.341$ | $\ge1.2138885$ |
| .12 | $2.489523609375$ | 1.751371875 | $>.3406$ | $\ge1.2126746115$ |
| .15 | $2.4842169$ | 1.77436 | $>.3254$ | $\ge1.1600115048$ |

Multiply the **unsquared** first and second ratios by $\sqrt{E/L},E/L$ respectively for the largest length: $E/L=9/4$ on the first two rows but $47454/20632$ on the last. Simultaneous $c_*\le9/11,D_1,D_2\le1/10$ leaves only the constant complete solution under our premises. The exponential passes the numerical tests at the parameters below but fails completeness; its closed extension uses $Y_c=0$, not $\dot H$, as profile. The diagnostic measures comoving variation, not all boosted derivatives or perturbative control.

Entries are global **NEC/WEC/DEC/SEC** in order, 1 holds, 0 fails somewhere, ? undetermined. For isotropic sources NEC tests density plus pressure; WEC adds nonnegative density, DEC requires density at least absolute pressure, SEC adds density plus three pressures nonnegative to NEC.

| Profile; $(\widehat\alpha,\widehat\beta)$ | $c_*;\inf F$ | $(D_1^{(\alpha)},D_2^{(\alpha)})$ | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|---|---|
| Constant; any | $0;1$ | $(0,0)$ | 1111 | 1111 | 1111 |
| Exponential; $(1/20,1/20)$ | $3/5;7/10$ | $(0,0)$ | 1110 | 1110 | 1110 |
| $\nu=1/2$; $(1,0)$ | $3;0$ | $(4/(3\sqrt3),2)$ | 0000 | 1110 | 0000 |
| $\nu=2/3$; $(1/2,9/8+\delta_b)$ as above | $8/3;-8(1+\delta_b)/9$ | $(4/(3\sqrt6),1)$ | 0000 | 1110 | 0000 |
| All three polynomial flows; $\lambda_b(L,E)$ | row-specific values above | bounds above | 0000 | 1110 | 0000 |
| $\nu=1$; $(1/2,1)$ | $6;-3$ | $(4/(3\sqrt6),1)$ | 0000 | 1111 | 0000 |
| $\nu=1$; $(0,0)$, NEC premise dropped | $0;1$ | no scale | 0000 | 0000 | 1111 |
| Residual NEC alone, before rigidity | unspecified | unspecified | ???? | 1??? | ???? |

For the exponential $G,S_{\rm cl},T^Q$ equal $-h^2g$ times $3,57/20,3/20$ respectively, also on its extension. The first two powers (at $\delta_b=0$ for the second) have vacuum residuals $-\rho g$ with $\rho/h^2=3/4,2/3$; the $\nu=1$ nonzero pair gives radiation $\rho/h^2=3(1-u^2)^2/2$, $p=\rho/3$, $F=-3u^2$. These are simple source realizations, not generic consequences of NEC. On each bounce $\dot H>0$, so the total and hence, whenever $N\ge0$, the local term violate NEC.

### 5.4. Changing the split and restoring units

At fixed metric a conserved homogeneous isotropic trace-free transfer of density $C_r/a^4$ from the residual into the model changes
$$
 (\rho,N)\longmapsto(\rho-C_r/a^4,\ N-4C_r/(3a^4)).
$$
Call the new tensors $S_{{\rm cl},r}$ and $T^Q_r$; the total is unchanged. Radiation by itself is 1111 for $C_r\ge0$, 0000 for $C_r<0$. New NEC implies old for $C_r\ge0$, so the rigidity conclusions survive that implication (indeed a strictly positive transfer is incompatible with a vanishing original residual). Any positive transfer breaks NEC at an original zero of $N$, including the exponential and the center of **every** power minimizer. The unit radiation power permits exactly $0\le c_r=C_r/h^2\le3/2$ among nonnegative transfers: $G,S_{{\rm cl},r},T^Q_r$ remain 0000, 1111, 0000, with zero residual at equality. On the original polynomial flow $a^4N\to0$ since $2P_b(1)=4.486>4$, so even strict NEC at finite times leaves **zero** positive allowance.

**Modified flows.** On .12 and .15 put $J_r=a^4(1-x)$, $Q_b=(P_b-2)/(1-x)$. The latter is a polynomial since $P_b(1)=2$. On either branch $d\log a/dx=1/(2g_b)$, hence
$$
 \log J_r(x)=-\int_0^x Q_b(v)/P_b(v)\,dv,\qquad
 w_r=w_\lambda-\frac{2c_r}{3P_bJ_r},\qquad
 r_r=r_\lambda-\frac{c_r(1-x)}{J_r}.
$$
In particular $J_r$ extends positively and analytically across one. Where $Q_b>0$ we have $P_b\ge2$. Thus $-\log J_r\le\frac12\sum_{i\ge0}\max(0,[x^i]Q_b)/(i+1)$; use partial sums of coefficients of $P_b-2$ for $[x^i]Q_b$. The two bounds, respectively $2025299083/10346336000$ and $550250163/3695120000$, are below $1/5$, so $J_r>4/5$. This [integral bound](../../logs/20261229T040002Z.md#L251) improves the earlier $3/5$ argument for .12.

Apply §4.2 on $[0,1]$ with **256 cells** to $2P_bw_\lambda$. The last column gives **sufficient**, not optimal, inclusive ceilings for $c_r\ge0$, each strictly below $3/5$ times the lower control bound. In particular the .12 allowance includes $1/12500$ and the .15 allowances cannot be copied between scales.

| Flow | $\lambda_b$ | All controls exceed | $c_r$ through |
|---|---:|---:|---:|
| .12 | $1$ | .00025661 | $3/20000$ |
| .15 | $1$ | .00014607 | $8/100000$ |
| .15 | $40000/40001$ | .00005094 | $3/100000$ |
| .15 | $80000/80003$ | .000003378 | $1/500000$ |
| .15 | $10000000/10000383$ | .000000334 | $1/5000000$ |

Hence $2P_bJ_rw_\lambda>4c_r/3$ uniformly through $x=1$. It is **$w_r$**, not $N_r=2h^2g_bw_r$, that remains positive at the endpoints. The density gap $r_r-g_bw_r$ loses only $c_r/(3a^4)$. Thus $G,S_{{\rm cl},r},T^Q_r$ are 0000, 1110, 0000: the limiting density is positive but $N_r\to0$. Moreover $(a^{-4})_x=-2/(P_bJ_r)$, so $r_{r,x}=-3w_r$. Substitution of $w_r,r_r$ in the entire-angle construction of §5.2 gives a smooth scalar with positive potential for **each split**. At $x=1$ the potential profile derivative is $(P_b(1)-3)w_r(1)$ in $h^2$ units. Thus its endpoint mass squared stays $2h^2$.

**Negative transfer is a different problem.** At zero coefficients no fixed negative amount repairs both tails of the $\nu=1$ power since $a^4\dot H$ is unbounded. For $\nu=1/2$ it equals $h^2/2$, so $C_r=-3h^2/4$ at zero coefficients gives exactly vacuum residual of density $3h^2/4$ (0000, 1110, 0000 for total, changed residual and changed model; no active length). This geometry and negative radiation already occur with compact flat slices in [18]. We use the Euclidean cover for achronality; it does not inherit a compact-space state by assumption.

More generally [fix $C_r<0$ and any coefficients](../../logs/20261228T170002Z.md#L84) on $a=\sqrt{\cosh(ht)}$ with $a(0)=1$. Put $X_p=u^2$, $d_r=-4c_r/3-1+\widehat\alpha$. Then $a^{-4}=1-X_p$, $R=3h^2$, $F=1-\widehat\alpha-\widehat\beta X_p/2$. Equation (6) yields
$$
 N_r/h^2=(1-X_p)(d_r+\widehat\beta X_p/2),\qquad
 \rho_r/h^2=3/4+3d_r(1-X_p)/4-3\widehat\beta X_p^2/16 .
$$
NEC is equivalent to $d_r\ge\max(0,-\widehat\beta/2)$, using the limiting sign at one. Take $h^2\le |C_r|$ and $m_p=\max(|\widehat\alpha|,|\widehat\beta|)\le10^{-3}$. Then $d_r>.33$, $2\rho_r/h^2-N_r/h^2=3/2+d_r(1-X_p)/2-\widehat\beta(4X_p-X_p^2)/8>1$. The changed triple is 0000, 1110, 0000 by the tails and the negative total null sum. A canonical scalar follows from $\sin z_b=u$, $d\phi/dz_b=\sqrt{d_r+\widehat\beta X_p/2}$ and $\mathcal V=\rho_r-N_r/2$ with the same entire-angle continuation; conservation gives its equation. At $X_p=1$, $\partial_{X_p}\mathcal V=-h^2(d_r+\widehat\beta/2)/4$, so $\mathcal V_{\phi\phi}=h^2/2$ at both limiting field values in this strict regime. The original residual fails NEC centrally (0000). The **original model** has null sum and density in $h^2$ units
$$
 -(1-X_p)(\widehat\alpha+\widehat\beta X_p/2),\qquad
 -3\widehat\alpha(1-X_p)/4+3\widehat\beta X_p^2/16 .
$$
Thus its NEC is equivalent to $\alpha\le0,\ 2\alpha+\beta\le0$. Given NEC, WEC and DEC each hold iff $\beta\ge0$ (limiting density; density minus pressure is $-\,\widehat\alpha(1-X_p)/2+\widehat\beta X_p(4-X_p)/8$). SEC holds iff $\alpha,\beta\le0$ by the center and limiting signs and the nonnegative combination $-3\widehat\alpha(1-X_p)/2-3\widehat\beta X_p(4-3X_p)/8$ in that case.

Here $c_*=\max(3|\widehat\alpha|,3|\widehat\beta|/2)$, $\inf F=1-\widehat\alpha-\max(\widehat\beta,0)/2\ge.9985$, and for $m_p>0$ the largest-length ratios $4\sqrt{m_p}/(3\sqrt3),2m_p$ both fall below $0.1$. They can tend to zero even for fixed nonzero coefficients of both kinds. The geometry retains its completeness and negative finite total average; the normalized addition $|C_r|/h^2$ need not be small. This is **not** a counterexample to (1) or a construction of a negative-energy state.

**Units and trace.** Restore $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiplying physical stress by $8\pi G_N$. Both coefficients have units of length squared. On conformally flat metrics $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$ with $E_4=2R^2/3-2R_{ab}R^{ab}$. Matching only this trace [1,2] gives
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+3n_M+\chi_{\rm vec} n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).
\tag{16}
$$
Count real conformal scalars, Majorana fermions (two per Dirac) and vectors. The quoted point-splitting/zeta prescription has $\chi_{\rm vec}=-18$, the dimensional one $+12$. A Lorentzian **source** action $+\kappa\int\sqrt{-g}R^2$ contributes $2\kappa H^{(1)}$ before absorbing $8\pi G_N$ because the inverse-metric variation of the integral is $-\sqrt{-g}H^{(1)}$ [12]. Thus $\Delta\alpha=-96\pi G_N\kappa$ (half that for a half coefficient), as in [the revised comparison §5.3](frw-classification.md#53-scheme-before-scale). An uncompensated change of subtraction changes the law; it is not the radiation transfer above. The trace fixes neither $C_r$ nor a state.

A nonempty spectrum in (16) gives $\beta>0$ even after this shift, excluding the $(1,0)$ power. With no shift, negative $\alpha$ requires the $-18$ convention and $\beta/|\alpha|\ge62/18=31/9$; a lone such vector has $\beta+9\alpha<0$. For $n_s$ scalars alone the exponential requires $h^2\ell_P^2=18\pi/n_s$ with no shift, so $R\ell_P^2=216\pi/n_s$. For the vacuum optimizer and radiation power respectively one needs $h^2\ell_P^2=(405,360)\pi/n_s$ and $\Delta\alpha\,h^2=(-5/8,-1/2)$; the corresponding $\sup R\ell_P^2$ are $(2160,4320)\pi/n_s$. For the flow the scalar-only values are $h^2\ell_P^2=(2673/16)\lambda_b\pi/n_s$ and $\Delta\alpha\,h^2=-33\lambda_b/128$.

More generally with scalars only, $h^2\ell_P^2=360\pi\widehat\beta/n_s$, $h^2\Delta\alpha=\widehat\alpha-\widehat\beta$. Thus the preceding flow values refer to the **original**; multiply both by $999/1000$ for .12. For .15 they are $170.8344\lambda_b\pi/n_s,-.26822\lambda_b$. Use $\sup R\,\ell_P^2=h^2\ell_P^2\max_{[0,1]}6(g_b+2x)$, **not** $c_*/|\alpha|$ in Planck units when the time product dominates. This maximum is at least 12 and at most $c_*/(\lambda_b L)$, strictly below that upper bound on the modified flows. The scalar field and potential in physical units are $\phi/\sqrt{8\pi G_N}$ and $\mathcal V/(8\pi G_N)$; their mass squared in Planck units is the quoted multiple of $h^2\ell_P^2$.

Unshifted trace examples, in the order $\chi_{\rm vec}=-18,+12$:

* One vector plus $82,28$ scalars gives ratio $9/4$ (original, .12 and vacuum optimizer); $98,38$ gives 2 (radiation). For $n_c$ copies of the former mixtures the original has $h^2\ell_P^2=(297/256,297/160)\lambda_b\pi/n_c$; multiply by $999/1000$ for .12. One copy is not sub-Planckian.
* For .15 the triples $(n_s,n_M,n_v)=(1066678,0,13411),(354868,0,13411)$ give $E/L$ and $h^2\ell_P^2=(.00009,.000144)\lambda_b\pi$ from (16). These small rates require large lists. For the negative-transfer example one unshifted real scalar already has $m_p=h^2\ell_P^2/(360\pi)$, $\sup R\,\ell_P^2=3h^2\ell_P^2$; this says nothing about the origin of $C_r$.

Increasing multiplicity at fixed hatted coefficients lowers Planck curvature, not $c_*$ or the variation ratios. Neither a loop-error estimate nor a choice between branches follows from (16).

### 5.5. A conditional scalar state prescription

Trace matching by itself leaves the radiation constant free. For **one massless conformally coupled real scalar**, take the Minkowski vacuum distribution restricted to the conformal slab of (2), multiplied by $a(\eta)^{-1}a(\eta')^{-1}$ at the two arguments. The open slab is causally convex and globally hyperbolic, not a cavity with reflecting ends. Conformal transport of the field equation and commutator and the wavefront condition [15] give a homogeneous isotropic Hadamard state; positivity follows by rescaling the test functions. This does not assert anomaly-free transformation of the stress.

Assume the same germ-local, conserved coincidence prescription on every such chart, with zero Minkowski vacuum value and no unfixed metric or Einstein terms. Specifically use the local symmetric two-point subtraction and conserved improvement of [16] (its improvement parameter $4/[2(4+2)]=1/3$, no external potential), with finite gravitational terms fixed so the physical trace is $-E_4/(5760\pi^2)+d_R\Box R$. This trace match is a **hypothesis** about renormalization, consistent with [1,2,14]; it requires $\alpha=8\pi G_N d_R$, $\beta=G_N/(360\pi)$. The difference of absorbed expectation and (1)'s local tensor is isotropic, conserved and traceless, hence has pressure one third its density and density constant times $a^{-4}$.

Why is this constant zero here? Around any interior conformal time keep $\log a$ unchanged on a smaller interval and continue it by a smooth cutoff to zero on the entire remaining far past and future of an auxiliary conformal axis. Use the same rescaled Minkowski two-point function. In the auxiliary flat past the difference vanishes, so conservation and trace make it vanish throughout. Near the chosen time the metrics and two-point distributions agree, hence so do the local coincidence limits and finite terms. This [locality argument](flat-frw-rigidity.review7.md#1-new-requests-and-independent-analytical-deductions) determines the **full** tensor conditional on the prescription, not on a falloff condition at a conformal boundary.

For a controlled change of state add both Minkowski frequency signs with weight $n(k_p)d^3\mathbf k/[(2\pi)^3\,2k_p]$, $k_p=|\mathbf k|$, before rescaling. A nonnegative smooth radial occupation compactly supported away from zero gives a smooth positive symmetric bisolution, preserving the commutator and Hadamard singularity. In the flat past the improvement differentiates a constant coincidence value; the two signs give density $\int_0^\infty k_p^3n(k_p)\,dk_p/(2\pi^2)$. The same argument yields $C_r$ equal to $8\pi G_N$ times that density, hence **nonnegative**, not the negative transfer of §5.4. For $C_r\ne0$ this is a changed law. Neither a vector state nor the joint gravitational subtraction is validated by integer counts. The classical canonical residual field is not one of these quantum fields; an unspecified state's energy conditions remain ????.

## 6. Comparison and primary sources

**Which premise changes?** [Closed calibration §§1–3](closed-frw-rigidity.md) uses $v_c=1/a>0$ on a conformal strip in $(-\pi/2,\pi/2)$, $\alpha\le0$, global residual NEC, two zero limits of its boundary quantity and $(2\beta+4\alpha)\Xi<3$, automatic for $\beta\le-2\alpha$. With $u_c=dv_c/d\eta$, $\Xi=(u_c-v_c\tan\eta)^2+2v_c^2\tan^2\eta+6v_c^2$. The conclusion is a cosine, possibly time-cut de Sitter, not staticity. The equality extension is analytical; A07j uses a separate shifted test. In particular, on the **whole** cosmic axis with global residual NEC, full unit sphere, conformal duration at most $\pi$, $\alpha<0$ and $2\beta+4\alpha>0$, the [half-unit floor](frw-classification.md#4-where-the-closed-examples-cross-the-rigidity-bound) $F=1-\alpha R/3-2\beta X_c\ge1/2$ suffices for a cosine. The [later analytical end and shifted estimates](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) for positive $\beta/|\alpha|$ exclude noncosines through $17/6$ with residual WEC or $51/2$ with $c_*\le9/11$ and residual NEC in that whole-axis strip setting. Neither is a flat bound.

More precisely [the closed v5 comparison](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) needs no additional end regularity for those whole-axis tests. For $\chi_c=\beta/|\alpha|>0$ it also gives the all-ratio amplitude test $c_*\le3/4$ with **closed** Ricci entries $3(X_c+Y_c),3X_c+Y_c$ and $R=6(Y_c+2X_c)$. For $\omega_c=2\chi_c-4>0$ a sufficient $F$ floor is $(18+14\omega_c)/(99-4\omega_c)$ through $\omega_c=9/8$ and $(2\omega_c-1)/(4\omega_c-1)$ above it, both below $1/2$. Thus a half floor is not an open question **in this setting**. Positive $F$ and residual WEC alone are not classified throughout $17/6<\chi_c<7$. Do not remove the strip, duration, sign or fixed-law conditions.

The [five closed families §§4–5](frw-classification.md#41-two-sets-of-witnesses) drop flatness. A finite affine escape to the equator is possible in the hemisphere, but on the full sphere every finite line segment is shorter than the antipodal cut. The same homogeneous signs persist, and conserved spatial momentum norm and a lower bound on $a$ give all-geodesic completeness, hence smooth inextendibility as in §5.2. In $G,S_{\rm cl},T^Q$ order the signs are 0000, 1110, 0000. For $\alpha<0$ and ratios $7$–$10$, $10$–$28$, respectively, their enclosures are $0.01\le\inf F<0.09$, $0.0065\le\inf F<0.04$, with amplitudes above 2 and 1.8. The $\alpha$-length derivative pairs on $Y_c$ exceed $(.30,.37),(.24,.15)$ respectively. Neither regime passes the joint test or a half-unit floor. These are not bounds for a varying family outside those five recipes.

[A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) drops homogeneity: $\alpha<0,\beta>3|\alpha|/4$ permits arbitrarily small amplitudes in an extendible Cauchy chart, with complete lines only on a sheet. Its relative scalar-curvature gradient, wave and transverse frame ratios tend to one, **not** a statement about FRW $D_j$. In the natural continuation the transverse cubic $2x_p^3-12x_p^2+15x_p-6$ in the pulse parameter decreases from $-1$ on $[1,2]$; a small null tilt preserves the negative sign. The opposite wedge $\alpha>0,\beta<-3\alpha/2$ has a [public A02c chart root](../proofs/anec-wgh-mirror/Challenge.lean) for arbitrarily small amplitudes and Cauchy time. For the [small mirror lens](non-frw-anec-counterexamples.md#L338-L351) the normalized wave and transverse Hessian ratios approach $-1$, and the transverse pressure excess becomes negative at the first cosine zero of the ambient continuation. Both cuts have proper open images, not proper maps. The small-profile assignments 0000, 1110, 0000 include **analytical** residual DEC and SEC failure, not additional clauses of the mirror root. The corresponding natural extensions fail all four tests for each tensor; failure of these extensions says nothing about all possible completions.

The separate [A08x.9 scalar lemma](../proofs/anec-small-u-line/Challenge.lean) requires a whole coordinate line, positive lower comparison, coercive second derivative and divergent affine weights at both ends. Neither these nor additional decay/growth controls in [non-FRW arguments](non-frw-anec-counterexamples.md) follow just from amplitude. In the flat component of the common map, full Euclidean slices already give global hyperbolicity (bounded conformal time bounds spatial travel). Adding residual WEC or DEC does not eliminate §5.2; adding strict positive coupling does for those coefficients. The uncontrolled negative corner of §4.1 and the sharp all-sign amplitude remain open here.

**Weighted splitting.** For $\beta=0$, $f>0$, the horizon expansion in [3] becomes $Z=2\theta+(\log f)'$ for transverse area proportional to $a^2$. With weight $\psi=-\log f$, dimension four and synthetic dimension five, [4] gives $\mathrm{Ric}^5_\psi(k,k)=R_{kk}-f''/f=N/(a^2 f)$. Global signs, all null geodesics complete and a null line are available by §5. Theorem 1.6(i) as printed does not add weighted completeness at five, but the following paragraph discusses removing it and the conformal proof invokes it. That step uses divergence of $\int f\,d\ell$ at **both** ends, immediate under a positive floor, not a consequence of pointwise positivity alone as a weight condition. With this extra control constancy along a generator reduces the problem to ordinary focusing. Without it (9) gives $Z'\le-Z^2/3$ directly. For $\beta\ne0$ the weighted expression has the extra $2\beta H^2 R_{kk}/f$ of uncontrolled sign wherever $f>0$.

**An equation-specific comparison, not a tensor dictionary.** For the printed homogeneous equation [8, 1992 (9)] with no particles, dividing our density equation with residual $-\Lambda g$ by three gives the same flat derivative bracket $2H\dot U-\dot H U$ and last square $H^4$ for $\alpha=6(\alpha_S+\beta_S),\ \beta=-\gamma_S$. This identification cannot simply be read back into the displayed tensors. On a unit static cylinder, $R=6$, $R_{ab}R^{ab}=12$, and curvature derivatives and time curvature vanish. The three printed $tt$ components [8, (3)–(5)] are $-18,-6,+3$. Thus (6)–(7) divided by three give $1-\Lambda/3-6\alpha_S-2\beta_S+\gamma_S$, whereas (9) gives $-6\beta_S$ in place of $-2\beta_S$. This is an off-shell comparison with unchanged coefficient symbols, not a solution assumption.

There is a second check. The last term of the second tensor as printed in [8, (4)] and [9, (2.4)] is $-R^{cd}R_{cadb}$. Its full trace is then $R_{ab}R^{ab}-2\Box R$, inconsistent in general with one third of the first tensor's trace $-6\Box R$. The one-third variation identity stated in [9] follows on conformally flat four-geometries because $R_{ab}R^{ab}-R^2/3=(C_{abcd}C^{abcd}-E_4)/2$ has zero first variation for compactly supported variations there ($C_{abcd}$ is Weyl). Doubling that contraction removes the extra trace but cannot alter the static time test where the contraction vanishes. These [two diagnostics](../../logs/20261228T150002Z.md#a-tensor-check-on-the-branch-comparison) do not identify authorial intent or a published correction. Neither affects our use of (1).

**Numbered references.** Comparisons concern the indicated versions, not priority.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9): separate state term, Euler sign, Majorana weights in (16); no import of their wall state.
2. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac counts, both vector choices. Pole regularity fixes their radiation constant to half their dimensionless counterterm parameter; the four-sphere continues to closed de Sitter, not a complete flat patch.
3. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27): horizon expansion with positive entropy density, not the independent cubic correction.
4. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, Lemma 4.2(2) at (4.7), §5 proof before (5.4): see the qualification above.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), Theorem 1, (3.4)–(3.5): complete flat/open slices, both affine ends, joint lower limit versus an existing **total** integral. We assume neither total sign nor integrability.
6. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1: convergence along a complete generator and in a transverse momentum-kernel direction at each time; both reduce to $\dot H\le0$, not our residual sign.
7. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(8), (15a): metric Jordan equation, opposite flat scalar sign and separate matter and Hessian signs. With our conventions at $\beta=0$ the action polynomial is $R-\alpha R^2/6$ with derivative $f$; we do not assume the Hessian sign.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI: perturbatively small corrections, with a matter caveat. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (3)–(9), (30)–(38): the comparison above uses (9) alone. For closed matterless data with $\Lambda>0$, (32)–(38) select the expandable branch with $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order. Use the hyperbolic cosine in (38) against (30), not the cosine printed in (31). This does not select our unrestricted solutions.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), p. 7 (2.3)–(2.6), pp. 13–16 (3.4)–(3.15): opposite third-tensor time component, radiation and $\Lambda$, first-order substitution with division by nonzero $\dot a$ at (3.8). We retain derivatives through turning points. The minus on the correction in (3.12) would persist upon insertion of (3.13), unlike the plus in (3.14); we use neither sign. [Journal version](https://doi.org/10.1103/PhysRevD.47.1339) unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), pp. 438–441, (1)–(2), scales after (2), (7) and following zero: with opposite signature $R_*=-R$, $(R_*)^0{}_0=-A$, the local coefficient $1-R_*/(3M_S^2)+(R_*-2(R_*)^0{}_0)/(3H_S^2)$ becomes $F$ for $\alpha=-M_S^{-2},\beta=H_S^{-2}$ since $R-2A=6H^2$. Here $M_S,H_S$ denote the source's mass scales, not the expansion rate. The perturbation equation also has nonlocal terms; no stability criterion follows.
11. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1 and discussion before Lemma 1: self-consistent semiclassical **total** stress on a complete achronal geodesic at sub-Planckian curvature, not any prescribed decomposition.
12. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9, 14–16, (2.13a,b), (4.1)–(4.6b) and following paragraph: negative inverse-metric variation for the first tensor, reversed third with compensating sign, $+12$ convention. Their closed conformal vacuum plus separate radiation is a prescription. In the no-radiation de Sitter problem they reject the root diverging when quantum effects vanish. No such branch condition is implicit in $F>0$.
13. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), lower entry p. 2695: (3.3) starts when the universe begins; only the time-symmetric bounce among the asymptotically classical solutions has finite probability, with their ratio above three. This is not our null integral or a conversion of their ratio.
14. [Herzog–Huang, accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (1)–(2), (5)–(11), discussion of total derivatives, (21)–(23): Weyl-flat vacuum normalized in flat space, total derivative removed. The four-dimensional bracket is $2H^{(3)}$; $a_4=1/360$ gives $-H^{(3)}/(2880\pi^2)$ before absorption, not a choice of all finite terms.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Definitions 1.1–1.2, Lemmas 2.1, 2.3–2.4 and Propositions 3.1–3.2: conformal embeddings, field weight one and test weight three, propagator and microlocal spectrum, not a renormalized-stress law.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), (2)–(4), (10), Theorem 2.1 (18)–(23), especially (a),(b),(e): smooth globally hyperbolic setting, local subtraction, conservation without external potential, geometric conformal trace and massless vacuum normalization for every subtraction length.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), (69a), (88)–(90), Proposition 3.1 (92)–(95), (111)–(119): sufficiently regular homogeneous isotropic massless conformal scalar on **closed** FLRW. Their $I=-H^{(1)}$ and (92) give $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$ and $C_r=8\pi G_N C_\omega$. They select the reference modes at (119); neither a flat existence theorem nor arbitrary signed state freedom follows.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), Case B (11)–(12), (18)–(24): take $n=3$, source exponent four and de Sitter radius $2/h$. The negative density coefficient after absorption is $-3h^2/4$ with compact flat sections, distinct from the full spatial cover and the nonzero-coefficient split test.

**Unchecked originals.** Full equations were unavailable for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) (publisher PDFs denied), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (metadata only). No inference from abstracts.

## 7. Formal scope and chronology

The two chart roots use the curvature and stress signs of (1), the conformal pullback, all sixteen field equations and an existential conserved NEC residual `Scl`, not prescribed radiation. See [definitions 19–64](../proofs/anec-effective-coupling/Challenge.lean#L19), [103–134](../proofs/anec-effective-coupling/Challenge.lean#L103), [158–221](../proofs/anec-effective-coupling/Challenge.lean#L158). `MC` requires achronality and integrability and concludes nonnegativity. The staticity clauses need neither; equality follows from the vanishing tensor. Only the indicated conjuncts support the theorem here. SHA-256 pairs are frozen Challenge then submitted Main.

* `MasterConjecture.effective_coupling_rung`, [Challenge 277–285](../proofs/anec-effective-coupling/Challenge.lean#L277), [Main 1538](../proofs/anec-effective-coupling/src/Main.lean#L1538), [configuration](../proofs/anec-effective-coupling/comparator.json), [receipts](../proofs/anec-effective-coupling/receipts.json): clauses 2–4, coupling equivalence, `MC` and rigidity for $\beta\ge0$ (sign needed for the latter two). Submission 70 → plain 57 → paranoid 58, 60.
  * `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`
  * `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc`
* `MasterConjecture.small_curvature_rung`, [Challenge 291–305](../proofs/anec-small-curvature/Challenge.lean#L291), [Main 1422](../proofs/anec-small-curvature/src/Main.lean#L1422), [configuration](../proofs/anec-small-curvature/comparator.json), [receipts](../proofs/anec-small-curvature/receipts.json): clauses 1–3, spectral equivalence, rigidity and `MC` at $c\le9/11$ (no ceiling restriction for equivalence). Submission 122 → plain 79 → paranoid 91.
  * `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`
  * `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec`

The five chart records report accepted, exit 0, run-file configuration and matching build sidecar. The submission numbers and failed attempts are internal chronology, not authenticated by the accepted-only exports. The [coupling kernel](../proofs/anec-effective-coupling/src/Main.lean#L871) and [small kernel](../proofs/anec-small-curvature/src/Main.lean#L894) use cosmic-time weights $11a/36,a/20$ respectively; the latter's auxiliary cubic factor $H^2/3$ is not the Ricci eigenvalue $B$. Compare the [Schouten predicate](../proofs/anec-effective-coupling/Challenge.lean#L230), [spectral predicate](../proofs/anec-small-curvature/Challenge.lean#L230) and [guarded tail clause](../proofs/anec-effective-coupling/Challenge.lean#L293).

In particular [effective clause 5](../proofs/anec-effective-coupling/Challenge.lean#L286) is **`MC` at $\alpha=0$ on admissible metrics**, not all-metric Minkowski rigidity. At $\alpha=\beta=0$ the exponential is admissible with unit multiplier, Schouten proportional to the metric and vacuum-type residual $-3h^2g$, yet it has nonzero curvature and no two-sided complete null geodesic. Its total, residual and model are 1110, 1110, 1111; $c_*=0$, $F=1$, no active length. Clause 8 separately assumes $\beta\le0$, positive $f$ and both eventual signs. The [earlier synthesis table](frw-anec-classification.md#L733) is not the frozen statement.

Companion records (Challenge → Main SHA-256 prefixes; plain / paranoid, accepted exit zero):

* [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) → [Main 578](../proofs/anec-frw-rigidity-kernels/src/Main.lean#L578) `7073ea57295c` → `163415add80a`, [150 / 152](../proofs/anec-frw-rigidity-kernels/receipts.json): scalar conditional signs I; II includes (13), monotonicity under global signs and the constant case, not the end proofs.
* [A02c](../proofs/anec-wgh-mirror/Challenge.lean) → [Main 4435](../proofs/anec-wgh-mirror/src/Main.lean#L4435) `080fc447c952` → `b0a682bc5780`, [374 / 376](../proofs/anec-wgh-mirror/receipts.json): negated `MC` with `A_small` and `A_gh` in the strict wedge, not DEC, all-null completeness or the slow test.
* [A08x.9](../proofs/anec-small-u-line/Challenge.lean#L10) → [Main 10](../proofs/anec-small-u-line/src/Main.lean#L10) `465d6d68836d` → `01d7a81261c9`, [345 / 346](../proofs/anec-small-u-line/receipts.json): scalar line implication only.

The [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) matches all five exports on the seven receipt-map inputs and the receipts themselves. Root statements through the proof delimiter agree modulo line comments and whitespace. Comparator targets name the respective `Challenge` and `Main` theorem, with Nanoda enabled and permitted axioms `Classical.choice`, `Quot.sound`, `propext`; an allowed list is not an independent proof audit. Lean `v4.35.0`; the [coupling](../proofs/anec-effective-coupling/lake-manifest.json) and [amplitude](../proofs/anec-small-curvature/lake-manifest.json) manifests give the same nine resolved revisions as the companion exports. Mathlib `inputRev` is the version tag despite the Lake commit request and historical warning; both resolved revision and export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`.

The other resolved revision prefixes in those manifests are plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Public source and receipt hashes bind inputs, not independent checker builds or the historical sequence of private submissions.

**Public order (UTC).** On 12 December 2026: [05:42 v1 and first report](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) (`8ad66b1d`) → [08:25 reports 2–3](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) on v1 → [09:11 both chart statements and proofs backfilled together](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) → [19:14 v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/flat-frw-rigidity.md) (`d1d02bde`, no matching review pair identified). On 13 December [07:27 v3](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d` precedes the [19:54 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers) containing v3 and reports [4](flat-frw-rigidity.review4.md) and [5](flat-frw-rigidity.review5.md).

**Which range belongs to which text?** The [early note](../../logs/042-hourly-findings-posts-38723926.md#new-flat-chart-bounds) used $[4617/2339,2.493)$; the earlier FRW comparison (`02662d37bf56`) and Track A (`3ad5d4b8f3b6`) already gave the **open** $(4617/2339,2.493)$ by continuity. The [v4 review pair](flat-frw-rigidity.review6.md) ([physics](flat-frw-rigidity.review7.md)) concerns `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`, with $(2313/1171,2493/1001)$, not the stronger proposals in those reports. [FRW comparison v5](frw-classification.md#32-how-far-the-amplitude-argument-goes) uses $(2349/1183,2.48416)$; the [later estimates](../../logs/20261229T040002Z.md#L59) give the lower comparison here and the .15 example of cost $2258379/909125$. Sections 4.2 and 5.2 give the current proofs and the additional scaling. None of these revisions changes the chart ceiling in the Lean record.

The [earlier correctness report](flat-frw-rigidity.review2.md#3-r1-and-s12--formal-boundary) records failed attempts 67–69 before 70 and 101, 104, 109, 112, 116, 119 before 122. Pre-backfill order and raw runs remain internal-only, not publicly replayable as historical executions. See [fresh replay procedure and limits](../proofs.md). The public snapshot cited above does not supply this v5 manuscript or its review history. No independent replay, certification of the new estimates by these roots, transfer of earlier agent reviews to v5 or human approval is claimed. Human QFT-on-curved-spacetime review remains required.
