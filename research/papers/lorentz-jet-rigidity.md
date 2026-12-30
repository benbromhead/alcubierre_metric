# Rigidity for a Lorentz-invariant jet inequality on the real line

**Abstract.** Let $p=p_0>0$ on the whole real line, with $\dot Q=p^2$ and $\dot p_j=p^2p_{j+1}$ for $0\le j\le3$. For arbitrary real $\alpha,\beta$, the pointwise sign $N\ge0$ and joint spectral bound $\max(|\alpha R|,|\beta u|,|\beta v|)\le c$ force $p_1=p_2=0$ everywhere for **$c\le15/26$**. The Lean result covers **$c\le3/11$**. The stronger proof uses the spectral bounds and two divergent affine ends to control the coefficient-weighted expansion $|\beta\theta|$ even on a proper argument interval. A second correction gives a uniformly positive quadratic form through the endpoint. The cut is dimensionless, not a requirement of sub-Planckian curvature. No derivative bound is assumed; the fourth-jet coefficient vanishes where $\alpha Q=0$.

Geometrically the sign concerns the residual $G-T^Q$ for the prescribed local model $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ of (8), **without independent traceless stress**. The application needs one unbroken variable-$q$ null chord complete in both directions in a single chart with a single-valued profile. Completeness of an extension does not suffice. Nonconstant products attain $c=3/4$ with zero residual null contraction but nonintegrable negative total contraction. The sharp general threshold is unknown.

**Scope · A08e · v6.** Mathematical companion to [flat Friedmann rigidity](flat-frw-rigidity.md) (A08a) and [Track B](non-frw-anec-counterexamples.md), §6. Only the two assertions in §1 are the target of the jet receipts. The stronger bound in §2, the metric reduction and the examples are separate arguments, not a change to either companion or a result about quantum states, splitting or general averaged energy.

| Symbols here | Meaning |
|---|---|
| $q,Q,\ell,s$ | Minkowski square, its jet value, normalized affine variable, straight chord parameter after normalization (all length squared) |
| $p,p_j,D$ | Dimensionless inverse conformal factor, jets of dimension length$^{-2j}$, $p^{-2}d/d\ell$ |
| $m,X,R,u,v$ | Two combinations in (1), scalar and two mixed Ricci eigenvalues (inverse length squared) |
| $\alpha,\beta,c$ | Coefficients of dimension length squared; dimensionless ceiling |
| $f,F$ | Differentiated multiplier and coefficient of the null Ricci term, respectively |
| $\theta,\kappa,N,T$ | Half expansion (inverse length squared); normalized Ricci contraction, residual polynomial and normalized residual contraction $p^2N$ (each inverse length to the fourth power) |
| $A,B,W,Z,\sigma,e,h$ | Product coefficients, corrected numerator, quotient, logarithmic rate and two normalized coefficients in §2 |
| $Y,y,z,\mathcal P$ | Reweighted expansion, two normalized Ricci values and quadratic form in §2 |
| $\lambda,a,d_{\rm half}$ | $Q/p^2$, its reciprocal where defined, and a coercivity constant for the half-range proof |
| $H,U,\rho_q,q_*,b_q,w_q,V_q$ | Square $p^2$, product $pp_1$, log radius, reference argument magnitude, normalized square, slope and signed radial eigenvalue in the second proof |
| $x_d,d,\nu,t,B_c$ | $Q\theta/p^2$, second correction coefficient, exponent, normalized expansion and box radius in (7c)–(7e) |
| $W_d,Y_d,e_d,h_d$ | Second corrected numerator, its reweighting, mixed and diagonal corrections in (7d) |
| $g,\eta,\psi,J,n,b,k$ | Conformal and flat metrics, profile, Minkowski-lowered position square, straight tangent, chord slope and affine tangent |
| $G,T^Q,E,A_E$ | Einstein tensor (effective total), prescribed local model, residual $G-T^Q$ and its metric coefficient; superscript $Q$ is a label |
| $L,K,w,D_*,\epsilon$ | Example length, $L^{-2}$, sign of $q$ on products, coefficient scale and independent tolerance |
| $\mathcal C,\omega_S,n_{\rm fac},C_s$ | Curvature field under test, unit sphere point, curved factor dimension, independent traceless integration constant (excluded in (8)) |
| $r,P,\xi,\gamma,\Phi$ | Real argument, bounded profile, scalar correction, auxiliary coefficient and flux in §4 only |

Dots here always differentiate in $\ell$, not cosmic time. Primes on a profile denote $q$ derivatives. In Track B's §6 notation $(q,Q,p,\ell,N)$ read $(q_{\rm L},Q_{\rm jet},p_0,\ell_{\rm jet},N_L)$; neither $X$ nor $m$ is the Friedmann variable of the same name.

## 1. The two assertions

Let $\alpha,\beta,c\in\mathbb R$ and let $Q,p,p_1,p_2,p_3,p_4:\mathbb R\to\mathbb R$. A dot denotes differentiation in $\ell\in\mathbb R$; the subscripts are **not** $\ell$-derivatives. Define

$$
\begin{aligned}
 m&=pp_1-Qp_1^2, & X&=Qpp_2,\\
 R&=48m+24X, & u&=12m+4X,\qquad v=12m+12X,\\
 N&=8\alpha Qp^3p_4+32\alpha p^3p_3
     +p\big[2+16(\alpha-\beta)m-40\alpha X\big]p_2 .
\end{aligned}
\tag{1}
$$

**Theorem (`LorentzClass.lorentz_class_rigid`).** The following statements hold jointly.

1. For every such choice of parameters and functions, suppose $c\le 3/11$ and, everywhere on $\mathbb R$,

   $$
   p>0,\qquad \dot Q=p^2,\qquad \dot p_j=p^2p_{j+1}\quad(0\le j\le3,\ p_0=p),
   \tag{2}
   $$

   $$
   |\alpha|\,|R|\le c,\qquad |\beta|\,|u|\le c,\qquad
   |\beta|\,|v|\le c,\qquad N\ge0 .
   \tag{3}
   $$

   Then $p_1(\ell)=0$ and $p_2(\ell)=0$ for every $\ell$.

2. For every $\alpha,\beta,c$ with $c\ge0$, evaluate (1) at $Q(\ell)=\ell$, $p=1$, $p_1=p_2=p_3=p_4=0$. Then everywhere $\dot Q=1^2$, $|\alpha|\,|R|\le c$ and $N\ge0$.

The derivatives in (2) are required to exist pointwise. No continuity of $p_4$, surjectivity of $Q$, endpoint data or integral hypothesis is imposed. Clause 1 does not assume $c\ge0$ separately: (3) implies it. Clause 2 lists exactly three checks on fixed functions, not an existential quantifier over all the hypotheses of clause 1.

## 2. Proof

**The two coefficients.** Use the derivation $D=p^{-2}d/d\ell$, so $DQ=1$ and $Dp_j=p_{j+1}$ for $0\le j\le3$. Set

$$
 f=1-\alpha R/3=1-16\alpha m-8\alpha X,\quad F=f-8\beta m,\quad
 \theta=-pp_1,\quad \kappa=2p^3p_2,\quad T=p^2N .
$$

The product rule gives

$$
 Dm=(p-2Qp_1)p_2,\qquad DX=(p+Qp_1)p_2+Qpp_3,
$$

and hence

$$
\begin{aligned}
 Df&=-8\alpha\big[3(p-Qp_1)p_2+Qpp_3\big],\\
 D(p^2Df)&=-8\alpha\big[3p(2m-X)p_2+4p^3p_3+Qp^3p_4\big].
\end{aligned}
$$

Subtracting the last expression from $2(f-8\beta m)pp_2$ gives exactly $N$. Since $\dot f=p^2Df$, we obtain

$$
 \dot\theta=-\theta^2-\kappa/2,\qquad
 \ddot f=(f-8\beta m)\kappa-T .
 \tag{4}
$$

Thus $\ddot f$ contains $(f-8\beta m)\kappa$, whereas differentiating $2f\theta$ produces $-f\kappa$. The remainder $-8\beta m\kappa$ has no prescribed sign.

**The compensating product.** The formula for $Dm$ implies

$$
 \theta\dot m=-p^3p_1(p-2Qp_1)p_2=-m\kappa/2+X\theta^2 .
$$

With $B=2m$ and $A=2(m-X)$, the first equation of (4) therefore gives

$$
 \boxed{\displaystyle (\theta B)^{\displaystyle\cdot}=-2m\kappa-A\theta^2.}
 \tag{5}
$$

This is the step specific to (1)–(2). The derivative of the correction $-4\beta\theta B$ cancels the entire remainder, leaving only a multiple of $\theta^2$. Indeed,

$$
 W=\dot f+2f\theta-4\beta\theta B,\qquad
 \dot W=-T-2f\theta^2+2\theta\dot f+4\beta A\theta^2 .
 \tag{6}
$$

**Bounds.** From $8X=v-u$ and $24m=3u-v$ we get

$$
 |\beta X|\le c/4,\qquad |\beta m|\le c/6,\qquad
 |\beta(m-X)|\le5c/12 .
$$

Consequently

$$
 f\ge1-c/3\ge10/11,\qquad
 |4\beta B|\le4c/3,\qquad |4\beta A|\le10c/3\le1-c/3 .
$$

The last comparison is where $c\le3/11$ enters. Also $F\ge1-5c/3\ge6/11$. These are lower bounds, not optimal minima; on the resulting constant profiles $f=F=1$. There is no minimum nonzero coupling required. Write

$$
 \sigma=\dot f/f,\qquad e=4\beta B/f,\qquad h=4\beta A/f,
 \qquad Z=W/f=\sigma+(2-e)\theta .
$$

We have $|e|\le2/5\le1$ and $|h|\le1$. By (6),

$$
 \dot Z=-T/f-\sigma^2-(2-h)\theta^2+e\sigma\theta
 \le -T/f-\tfrac12(\sigma^2+\theta^2).
 \tag{7}
$$

Here $|e\sigma\theta|\le(\sigma^2+\theta^2)/2$. Cauchy–Schwarz gives $Z^2\le [1+(2-e)^2]\,(\sigma^2+\theta^2)\le10(\sigma^2+\theta^2)$. Since $T\ge0$, it follows that $\dot Z\le-Z^2/20$.

**Both ends of the line.** Thus $Z$ is nonincreasing. If $Z(\ell_0)<0$, it stays negative to the right. There $(1/Z)^{\displaystyle\cdot}\ge1/20$, so by the mean value theorem

$$
 1/Z(\ell)\ge 1/Z(\ell_0)+(\ell-\ell_0)/20
 \qquad(\ell>\ell_0),
$$

impossible for large $\ell$. If $Z(\ell_0)>0$, it stays positive to the left, where the reversed comparison gives a negative upper bound for $1/Z$ sufficiently far to the left. Hence $Z\equiv0$. Returning to (7) gives $\theta=\sigma=T=0$, and (4) gives $\kappa=0$. As $p>0$, the definitions of $\theta$ and $\kappa$ prove clause 1.

**Clause 2 and full nonvacuity.** The identity map has derivative one, and the stated constants give $m=X=R=N=0$, proving the three claims. For the full hypotheses, observe separately that $1>0$, all four remaining derivatives in (2) vanish with their right sides, and $u=v=0$. This witnesses clause 1's assumptions for **every** $0\le c\le3/11$ and every $\alpha,\beta$. For $c>3/11$ clause 2 still holds but does not supply the missing upper bound. Note also that by (2), the conclusion $p_1\equiv0$ implies $p$ is constant and $Q(\ell)=p^2\ell+Q_0$ is onto $\mathbb R$ as a consequence, not an input. This completes the proof.

**Scope of this proof.** The expression for $\dot f$ uses only differentiable jets through $p_3$; the argument uses the mean value theorem, not integration of $p_4$. Its coefficient in $N$ is $8\alpha Qp^3$, zero at $Q=0$ even for nonzero $\alpha$. The proof of §1 never divides by $Q$. If strict positivity is weakened to nonnegativity, $p=Q=0$, $p_1=1$ and all higher jets zero defeat rigidity.

### Analytical extension through one half

**Proposition (not in the receipts).** Clause 1 of §1 holds with $c\le3/11$ replaced by $c\le1/2$ and no other change.

The [first report](lorentz-jet-rigidity.review.md) already improves the unweighted estimate: for $t_0=c/(3-c)$ one has $|e|\le4t_0$, $|h|\le10t_0$. At $c=9/20$ the quadratic form in (7) before estimation has determinant at least $2-10t_0-4t_0^2=32/289$ and trace at most $3+10t_0$. To reach $1/2$ we use the [reweighting for the strict range](lorentz-jet-rigidity.review5.md#4-limits-of-the-interpretation) and then exclude the [exceptional tail](../../logs/20261228T060002Z.md#a08e9--the-degenerate-corner-at-one-half) by a pointwise limit argument.

**The form.** Throughout this proof $5/6\le f\le7/6$ and $F\ge1-5c/3\ge1/6$. Set
$$
 Y=W f^{-5/3}=f^{-2/3}[\sigma+(2-e)\theta],\qquad
 y=\beta u/f,\quad z=\beta v/f .
$$
Then $e=y-z/3$, $h=2y-4z/3$. Differentiating with (6) gives
$$
 -f^{2/3}\dot Y=T/f+\mathcal P,\qquad
 \mathcal P=\tfrac53\sigma^2+\tfrac{4-5e}{3}\sigma\theta+(2-h)\theta^2 .
 \tag{7a}
$$
Indeed the weight subtracts $(5/3)\sigma Z$ from $\dot W/f$. On $|y|,|z|\le c/(1-c/3)\le3/5$ the symmetric matrix of $\mathcal P$ is affine in $(y,z)$. Its first pivot is $5/3$ and its determinant is $5(2-h)/3-(4-5e)^2/36$. In the order $(5y,5z)=(3,3),(3,-3),(-3,3),(-3,-3)$ the determinants are $23/9,0,44/9,3$. Convex combinations give positive semidefiniteness everywhere and definiteness except at $(3/5,-3/5)$, where $e=4/5$, $h=2$ and $\mathcal P=5\sigma^2/3$. Thus $Y$ is nonincreasing.

For $c<1/2$ the smaller closed square stays clear of that corner; so does the attainable set if $\alpha=0$ ($f=1$) or $\beta=0$ ($y=z=0$). Compactness gives $\mathcal P\ge d_{\rm half}(\sigma^2+\theta^2)$ for a constant $d_{\rm half}>0$. Since $Y^2\le f^{-4/3}[1+(2-e)^2]\,(\sigma^2+\theta^2)$, (7a) gives $\dot Y\le-\delta Y^2$ for some $\delta>0$. The two-ended argument above forces $Y=0$.

**Control on both tails.** It remains to treat $c=1/2$, $\alpha\beta\ne0$. Now $m,X$ are bounded. With $\lambda=Q/p^2$,
$$
 m=-\theta-\lambda\theta^2,\qquad
 \dot\lambda=1+2\lambda\theta,\qquad \dot\lambda^2=1-4\lambda m .
$$
Choose $\rho>0$ so that $4\rho\sup|m|\le3/4$. On each connected component of $|\lambda|<\rho$ the continuous derivative has fixed sign and magnitude at least $1/2$. The mean value theorem bounds the component length by $4\rho$. Both endpoints are therefore finite and in the domain of $\lambda$; their values must be opposite strip boundaries by continuity and strict monotonicity. Each visit crosses $Q=0$, possible at most once since $\dot Q>0$.

Consequently on both sufficiently distant tails $a=1/\lambda$ exists and $|a|\le1/\rho$. There
$$
 \theta^2=-a(m+\theta),\qquad
 \dot\theta=-\theta^2-aX,\qquad \dot m=(a+2\theta)X .
 \tag{7b}
$$
The last two identities follow from (4) and $Dm$ since $p^3p_2=aX$. The first bounds $|\theta|$ by a quadratic inequality, so $\dot\theta,\dot m$ are bounded as well.

**Exclusion of the corner.** If $Y$ is ever negative take the future tail; if ever positive take the past tail. On the selected tail monotonicity keeps $Y$ away from zero. Its limit $Y_*$ is finite: otherwise
$\sigma=f^{2/3}Y-(2-e)\theta$ would eventually have fixed sign and magnitude at least one (in fixed units), contradicting boundedness of $\log f$ by the mean value theorem.

In particular $\sigma$ is bounded, hence so is $\dot f$. The functions $f,m,\theta$ are Lipschitz on the tail, and so is $X=(1-f-16\alpha m)/(8\alpha)$. Therefore $y,z,e,h$ are bounded and uniformly continuous there. The same holds for $Y$ by continuity and its finite limit, hence for $\sigma$ by the preceding formula, and for $\mathcal P$. For any finite interval $[l_1,l_2]$ in this tail,
$$
 (7/6)^{-2/3}\int_{l_1}^{l_2}\mathcal P\,d\ell\le Y(l_1)-Y(l_2).
$$
This follows by adding a primitive of the continuous left integrand to $Y$ and applying the mean value theorem, **not** by integrating $T$ or assuming continuity of $p_4$. Thus $\mathcal P\to0$: otherwise uniform continuity gives intervals of fixed positive width arbitrarily far out with $\mathcal P$ bounded below by a fixed positive number, contradicting the limit of $Y$.

Every cluster point of the bounded tuple $(f,y,z,\sigma,\theta)$ at this end has $\mathcal P=0$ and $Y=Y_*\ne0$. Positive definiteness away from the corner would give $\sigma=\theta=0$, so each limit must be at the corner with $\sigma=0$. Saturation of $|\beta u|\le1/2$ together with $f\ge5/6$ forces $f=5/6$. Thus the cluster point is unique, and
$$
 \theta\longrightarrow t_*=\tfrac56(5/6)^{2/3}Y_*\ne0,\qquad
 m\longrightarrow m_*,\quad X\longrightarrow X_*,\qquad
 \beta m_*=\tfrac1{12},\quad \beta X_*=-\tfrac18 .
$$
Here we used $2-e=6/5$ and inverted (1). By (7b) and bounded $a$, $m_*+t_*$ cannot vanish. Hence $a\to a_*=-t_*^2/(m_*+t_*)$. Both derivatives in (7b) now have limits, necessarily zero since the functions converge at an infinite end. As $X_*\ne0$, this gives $a_*=-2t_*$ and $X_*=t_*/2$. The algebraic identity then gives $m_*=-t_*/2$, contradicting $\beta(m_*+X_*)=-1/24$.

Thus in every case $Y\equiv0$. By (7a), $\mathcal P=0$ pointwise. Even at the corner this forces $\sigma=0$, and $Y=0$ then gives $\theta=0$ because $2-e=6/5$ there. Equations (2) and (4) give $p_1=p_2=0$. This proves the proposition independently of the next argument. It is the proof used in Track B §6.1.

### A second correction through 15/26

**Proposition (analytical).** Clause 1 of §1 holds with $c\le15/26$ instead of $c\le3/11$. We prove it directly from (1)–(6), using the [expansion estimate](../../logs/20261228T180002Z.md#a-log-radius-barrier) and [correlated bounds](lorentz-jet-rigidity.review6.md#3-separate-analytical-evidence-not-in-v4-or-any-receipt). No end rate or upper bound on $p$ is added.

**The outer end on each side.** Use $q=Q$ as coordinate on its open image. Write $H=p^2$, $U=pp_1=-\theta$. Thus $H'=2U$, $qU'-U=X-m$, $qU^2=H(U-m)$, and $\int dq/H$ diverges at each end. Suppose first $c>0,\ \beta\ne0$. For any nonzero argument move outwards in $|q|$ on that side. Since
$$
 |(U/q)'|\le 5c/(12|\beta|q^2),
$$
$U/q$ has a finite limit there. At infinity a nonzero limit would also be the limit of $H/q^2$ by integrating $2U$; this contradicts positivity or affine divergence. At a finite outer end $H'$ has a finite limit, so $H$ has a limit, necessarily zero by affine divergence. Then $qU^2=H(U-m)$ forces $U\to0$. Integrating back from the zero limit of $U/q$ gives $|\beta U|\le5c/12$ on either side; use $U=m$ at zero.

Take $q_*>0$ in units of length squared and set
$$
 \rho_q=\log(|q|/q_*),\qquad b_q=\frac{|\beta|H}{c|q|},\quad
 w_q=\frac{qU}{H},\qquad V_q=\operatorname{sgn}(q)|\beta|v/c .
$$
With differentiation in $\rho_q$ equal to $qD$,
$$
 b_q w_q(1-w_q)=\operatorname{sgn}(q)|\beta|m/c,\qquad
 \frac{d\log b_q}{d\rho_q}=2w_q-1,\qquad
 \frac{dw_q}{d\rho_q}=\frac{V_q}{12b_q}.
$$
For $w_q\le1/2$ this gives $b_q|w_q|\le1/3$. Starting above $1/2$, follow the increasing $b_q$ to the first hit of $1/2$, or the outer end. The derivative of $b_q^{-1}-12(w_q-1/2)^2$ is $-(2w_q-1)(1+V_q)/b_q\le0$. At a hit $b_q\le2/3$ by the bound on $m$. Without a hit a finite outer end is impossible since $H$ would tend to zero. At infinity $b_q\le5/6$ by $b_qw_q=|\beta U|/c$ on this branch. The nonnegative log derivative has finite integral, so along a sequence $w_q\to1/2$ and the limiting $b_q$ is again at most $2/3$. Hence at the starting point
$$
 b_q^{-1}\ge 12w_q^2-12w_q+9/2\qquad(w_q>1/2).
$$

Consequently
$$
 |\beta U|\le (371/1000)c,\qquad
 |\beta(U+m/2)|\le(223/500)c . \tag{7c}
$$
Below half slope use $1/3+1/12$ for the second estimate. Above it divide $w_q$ and $|w_q(3-w_q)|/2$ by the quadratic lower bound. The first quotient peaks at $\sqrt{3/8}$ with value $1/(6\sqrt6-12)<371/1000$. For the second, both quadratics $446(12w_q^2-12w_q+9/2)\pm500w_q(3-w_q)$ have positive leading coefficient and negative discriminant. Continuity includes zero argument. At $\beta=0$ (7c) is immediate; at $c=0,\beta\ne0$ the outer-end argument gives $U=0$ directly.

**A uniformly coercive form.** For $x_d=Q\theta/p^2$ one has $x_d\theta=-m-\theta$, $\dot x_d=-m-X$ and $x_d\dot\theta=-x_d\theta^2-\theta X$, without dividing by $Q$. Thus $-(x_d\theta^2)^{\displaystyle\cdot}=(-m-2\theta+3X)\theta^2$. Put $d=3,\ \nu=12/5$, $t=\beta\theta/f$ and
$$
 W_d=W-d\beta x_d\theta^2,\quad Y_d=W_df^{-\nu},\quad
 e_d=(8-d)\beta m/f-dt,\quad
 h_d=[(8-d)m+(3d-8)X]\beta/f-2dt .
$$
Now $W_d/f=\sigma+(2-e_d)\theta$. Substitution in (6) gives
$$
 -f^{\nu-1}\dot Y_d=T/f+\nu\sigma^2+
 [\nu(2-e_d)-2]\sigma\theta+(2-h_d)\theta^2. \tag{7d}
$$
Here $21/26\le f\le31/26$ and $F\ge1/26$ are sufficient bounds before rigidity. In the earlier coordinates $y,z$ one has $\beta m/f=(3y-z)/24$, $\beta X/f=(z-y)/8$. With $B_c=c/(1-c/3)\le5/7$, (7c) yields
$$
 |y|,|z|\le B_c,\qquad |t|\le371B_c/1000,\qquad
 |t-(3y-z)/48|\le223B_c/500. \tag{7e}
$$
Use the enclosing polytope at $B_c=5/7$. In coordinates $(\hat y,\hat z,\hat t)=(7/5)(y,z,t)$, the lower surface is the maximum of $-371/1000$ and $(3\hat y-\hat z)/48-223/500$. Its crease $3\hat y-\hat z=18/5$ meets the square at $(1,-3/5),(13/15,-1)$. These two lifts and the four corner lifts exhaust its vertices; the top six are their negatives. The first pivot is positive. Here is the full determinant check in Python 3 with exact rationals (`python3 -`):

```python
from fractions import Fraction as Qr
from itertools import product

base = [*product((-1, 1), repeat=2), (1, Qr(-3, 5)), (Qr(13, 15), -1)]
def determinant(a, b, sign):
    lo = max(-Qr(371, 1000), (3*a-b)*Qr(1, 48)-Qr(223, 500))
    y, z, t = (sign*Qr(5, 7)*i for i in (a, b, lo))
    m, X = (3*y-z)/24, (z-y)/8
    e, h, nu = 5*m-3*t, 5*m+X-6*t, Qr(12, 5)
    return nu*(2-h) - (nu*(2-e)-2)**2/4

print(min(determinant(a, b, sign) for a, b in base for sign in (-1, 1)))
```

The minimum over these twelve vertices is $29279/12250000$, attained at $(\hat y,\hat z,\hat t)=(1,-3/5,-371/1000)$. Since $|h_d|\le(5/6+1/4+6\cdot371/1000)5/7$, the trace is below seven. Thus at every vertex the smaller eigenvalue is at least $29279/(7\cdot12250000)$. The **matrix**, not the determinant, is affine, so the same lower bound holds throughout (7e) by convex combination of quadratic forms. Since $Y_d=f^{1-\nu}[\sigma+(2-e_d)\theta]$ with bounded coefficients, (7d) implies $\dot Y_d\le-\delta Y_d^2$ for some $\delta>0$. The two-ended reciprocal comparison forces $Y_d=0$, and then $\theta=0$ by the positive form. Equations (2) give $p_1=p_2=0$. This proof stops at $15/26$; it does not locate the sharp threshold or rule out larger sufficient ceilings.

## 3. From a metric to the jets (analytical)

### 3.1. Tensor and sign conventions

In an open Minkowski domain let $g=\psi(q)^{-2}\eta$, $\eta=\operatorname{diag}(-1,1,1,1)$, $q=\eta(x,x)$, with **one single-valued smooth positive function** $\psi$ of $q$ throughout. Evaluate (1) at $Q=q$, $p_j=\psi^{(j)}(q)$. Use A08a (1): $\mathrm{Ric}_{bd}=R^a{}_{bad}$ with derivative terms $\partial_a\Gamma^a_{bd}-\partial_d\Gamma^a_{ba}$, $\Box=\nabla^a\nabla_a$, $G=\mathrm{Ric}-Rg/2$. In curvature units adopt the following **additional** full-tensor convention, with no added metric term:

$$
\begin{aligned}
 H^{(1)}&=2\nabla^2R-2g\Box R+\tfrac12gR^2-2R\,\mathrm{Ric},\\
 H^{(3)}&=\mathrm{Ric}\,g^{-1}\mathrm{Ric}-\tfrac23R\,\mathrm{Ric}
 -\tfrac12g\,\mathrm{Ric}_{ab}\mathrm{Ric}^{ab}+\tfrac14gR^2,\\
 T^Q&=-\tfrac{\alpha}{6}H^{(1)}-\beta H^{(3)},\qquad E=G-T^Q .
\end{aligned}
\tag{8}
$$

The residual $E$ is not identified with realized matter. With $x_a=\eta_{ab}x^b$, $J_{ab}=x_ax_b$, the conformal connection is
$\Gamma^a_{bd}=(\eta_{bd}\partial^a\psi-\delta^a_b\partial_d\psi-\delta^a_d\partial_b\psi)/\psi$, raising the partial with $\eta$. Thus

$$
\begin{aligned}
 \mathrm{Ric}_{ab}
 &=2\psi^{-1}\partial_a\partial_b\psi+
 \eta_{ab}(\psi^{-1}\Box_\eta\psi-3\psi^{-2}|d\psi|_\eta^2)\\
 &=u g_{ab}+8(\psi''/\psi)J_{ab},
\end{aligned}
$$

since $\partial_aq=2x_a$, $\Box_\eta\psi=8\psi'+4q\psi''$, $|d\psi|_\eta^2=4q(\psi')^2$. Raising one index on the extra term gives a rank-at-most-one operator of trace $8X$ whose square equals $8X$ times itself. The mixed characteristic polynomial is $(\mu-u)^3(\mu-v)$, trace $R$, without assuming diagonalizability.

For a null vector $n$ put $b=2\eta(x,n)$. The quadratic bracket in $H^{(3)}_{nn}$ is $(2u+8X-2R/3)\mathrm{Ric}_{nn}=-8m\,\mathrm{Ric}_{nn}$. Since $\mathrm{Ric}_{nn}=2b^2\psi''/\psi$ and $\nabla^2 f(n,n)=b^2(f''+2\psi'f'/\psi)$, (8) yields

$$
 E_{nn}=F\,\mathrm{Ric}_{nn}-\nabla^2 f(n,n)
 =\frac{b^2}{\psi^2}\big[2F\psi\psi''-(\psi^2 f')'\big]
 =\frac{b^2}{\psi^2}N .
\tag{9}
$$

### 3.2. Exactly when one chord suffices

Take one unbroken straight null chord $x=x_0+sn$ on an open interval in this chart. Then $b=2\eta(x_0,n)$ is constant. If $b\ne0$, replace $n$ by $n/b$ and rescale the interval accordingly, reversing orientation if necessary. Now $q=q_0+s$. The connection gives $\nabla_n n=-2(\psi'/\psi)n$, so $k=dx/d\ell=p^2n$ is affine. Along this chord,

$$
 d\ell=\frac{ds}{\psi(q_0+s)^2},\qquad
 G_{kk}=\mathrm{Ric}_{kk}=\kappa,\qquad
 E_{kk}=T=p^2N,\qquad T^Q_{kk}=\kappa-T .
\tag{10}
$$

In particular the transported **residual** sign is exactly $N\ge0$, not $\kappa\ge0$; reversing the tangent changes neither sign. Wherever $G_{kk}<0\le E_{kk}$, (10) gives $T^Q_{kk}\le G_{kk}<0$. This compares one projection, not tensor norms. With $x$ a length and $\ell$ a length squared, $k$ has inverse length units: these contractions have inverse fourth-power units, unlike the inverse-square orthonormal components of (8). If $b=0$, $q$ is constant and (9) vanishes independently of $N$; one cannot impose $\dot Q=p^2$ this way.

Suppose the positive integral in (10) diverges towards **each end of that interval**, with no break or continuation outside the chart. Then $\ell$ ranges over $\mathbb R$ and the chain rule gives all five laws (2). The three amplitude bounds and $E_{kk}\ge0$ along the chord imply constancy there by §1 for $c\le3/11$, or analytically by §2 through $c=15/26$. Only **now** is $Q=p^2\ell+Q_0$ onto, so every real argument is sampled. Single-valuedness forces the same constant $\psi$ throughout the domain. A straight chord is achronal there because a timelike shortcut would also be one in Minkowski space. This does not prove achronality in arbitrary extensions, absence of holes elsewhere, global hyperbolicity or completeness of other geodesics. Minkowski space minus a point off the chord illustrates the distinction.

Single-valuedness matters for this **along-chord** test. On all Minkowski coordinates set the inverse factor to one plus a smooth nonnegative nonzero bump in $-2<q<-1$ on the past timelike sheet only, and to one elsewhere. The line $(t,t-1,0,0)$ has $q=1-2t$, covers every argument, yet misses the bump completely. All line tests hold there with zero curvature. With $\alpha=\beta=0$ the global sign fails: somewhere on the bump its second $q$ derivative is negative.

### 3.3. Domain and amplitude tests

All computations here are exact, not sampled extrema. Write $L>0$ for a length scale; use unit lengths where omitted.

* **One end only.** On $\ell>0$, $Q=-1/\ell$, $p=1/\ell$, $p_1=-1$, $p_2=p_3=p_4=0$ give $m=X=N=0$, $f=F=1$ even at $c=0$. On $\ell<0$ use the same $Q$ and $p=-1/\ell$, $p_1=1$. The profiles $\psi=|q|$ on the separate cones are flat by inversion $x\mapsto x/q$. They extend isometrically into Minkowski space, with all three tensors zero and chords still achronal. This does not continue the nonconstant jets through $\ell=0$.
* **Sign removed.** With $\alpha=\beta=0$ and $\psi=2+\sin q$ on all Minkowski coordinates, $c=0$ works for the amplitudes and $f=F=1$, but $N=-2\psi\sin q$ changes sign. All null geodesics are complete and achronal since $1\le\psi\le3$ makes the affine measures comparable and the cones are unchanged. In fact for any geodesic with affine parameter $\tau$, velocity $V=dx/d\tau$ and constant $s_g=g(V,V)$, the connection gives $d(V/\psi^2)/d\tau=-2s_g(\psi'/\psi)x$. The system for $(x,V/\psi^2)$ has at most linear growth in its Euclidean norm since $\psi^2,\psi'/\psi$ are bounded. Thus every geodesic continues through finite times; the same proof works for the sheet bump.
* **Extension test.** Null completeness alone excludes a proper connected same-dimensional $C^2$ isometric extension. In a connected extension, reachability by finite chains of short null geodesic segments is an equivalence relation with open classes: choose four independent local null directions and vary the four successive travel times about zero. The endpoint differential is invertible. Thus a chain from inside could reach outside, impossible by uniqueness and completeness. Even without completeness a first exit requires a null geodesic with finite affine endpoint at a regular point.
* **A complete constant-$q$ line.** On $\psi=1+q/(4L^2)>0$ set $K=L^{-2}$, $\alpha=\beta=L^2/48$. Then $(R,u,v)=(12,3,3)K$, the three amplitudes are $(1/4,1/16,1/16)$, $f=11/12$, $F=7/8$, $N=0$. Lines $x=sn$ through zero have $b=0$ and are complete. Every **maximal** variable-$q$ chord in this patch ranges over $-4L^2<q<\infty$. The affine primitive $-4L^2/\psi$ gives infinite distance to the lower end but finite distance to the upper end; a subchord $0<q<L^2$ has two finite ends. The map $(x/\psi,L(1-q/(4L^2))/\psi)$ embeds the patch in the radius-$L$ de Sitter hyperboloid, with last coordinate greater than $-L$. On the full extension $G=-3Kg$, $T^Q=-3\beta K^2g$, $E=-3K(1-\beta K)g$, so the residual sign survives. The ambient position vector of a geodesic satisfies the linear equation $d^2x_{\rm amb}/d\tau^2=-K s_g x_{\rm amb}$, giving full geodesic completeness and hence inextendibility. On the conformal cylinder $(-\pi/2,\pi/2)\times S^3$ each finite null segment travels a great-circle distance less than $\pi$, hence minimizes and stays achronal. This extension does not repair the chart hypothesis.
* **Nilpotent part.** At a nonvertex null point $q=0$, set $\psi=1-q^2/2+q^3/6$, $\alpha=\beta=1$. Then $R=u=v=0$, $f=F=1$, yet $\mathrm{Ric}=-8J\ne0$, $N=30$ and $\kappa=-2$. In fact $R=-72q+48q^2+O(q^3)$, so $R_q=-72$, $R_{qq}=96$, $\nabla^2R=-144g+384J$ at zero. For $|q|\le10^{-3}$, substitution gives $|p-1|<10^{-6}$, $|p_1|\le0.0010005$, $|p_2|\le1.001$, hence $|m|,|X|<0.00101$. Thus $|R|<0.073$, $|u|,|v|<0.025$, $f>0.975$, $F>0.967$ and $N/p=32p^2+(2-40X)p_2>29$. A thinner slab meets any positive amplitude allowance. Both variable-$q$ ends in the slab are artificial finite-affine cuts.
* **Natural polynomial extension.** There is one simple negative root $q_-$; the minimum for $q\ge0$ is $1/3$ at $q=2$. On the positive component $q>q_-$ the lower end has infinite affine length but $N/p\to2(q_--1)<0$. At $+\infty$, $p\sim q^3/6$ and $R\sim-4q^5$, so the upper end is at finite affine distance with unbounded curvature. Constant-$q$ lines are complete. All chords remain achronal. By the extension test no finite null exit can lead to a regular point: this larger domain is incomplete but $C^2$ inextendible, and the residual sign has been lost.
* **Relaxing the amplitude.** On either sign domain $w=\operatorname{sgn}q=\pm1$ (one connected component at a time), set $\psi=\sqrt{|q|}/L$, $(\alpha,\beta)=wL^2(1,3)/8$. Then $Q=wL^2\exp(w\ell/L^2)$, $p_1=w/(2L^2p)$, $p_2=-1/(4L^4p^3)$, $m=-X=w/(4L^2)$, $(R,u,v)=w(6,2,0)/L^2$. Thus $f=8\beta m=3/4$, $F=N=0$ by (4), $\kappa=-1/(2L^4)$, and the amplitudes are $(3/4,3/4,0)$. This is a complete real-line jet, **not** a profile smooth on all real $q$. Writing $x=\sqrt{|q|}\,\omega$ yields $L^2[w\,d(\log(\sqrt{|q|}/L))^2+ds_\omega^2]$ with $\eta(\omega,\omega)=w$: time times $H^3$ or space times $\mathrm{dS}_3$. Both products are geodesically complete by the separated equations and the hyperquadric calculation, hence inextendible. Their null chords are achronal by the domain argument.

**Polynomial coupling minima.** Substituting in $f=1-16m-8X$, $F=f-8m$ gives ascending coefficients $(1,24,-16,4,-4,4/3)$ and $(1,32,-20,8,-26/3,8/3)$. Both derivatives are positive for $q<0$ term by term and exceed $23$ on $[0,10^{-3}]$ by bounding the negative terms. Thus the closed slab minima at $-10^{-3}$ are respectively
$$
 \frac{731987996996999}{750000000000000},\qquad
 \frac{362992496996749}{375000000000000}
$$
(unattained infima on the open slab). On $q>q_-$ the infima are $1-16m(q_-)$ and $1-24m(q_-)$, negative and unattained since $X(q_-)=0$ and $q_-<-11/10$. To check the competing half-line, for either coefficient list $(a_i)$ expand on $[0,3]$ in the nonnegative basis $\binom5j(q/3)^j(1-q/3)^{5-j}$ summing to one. The least coefficients $\min_{0\le j\le5}\sum_{i=0}^j3^ia_i\binom ji/\binom5i$ are $-247/5,-421/5$, above the respective values $-4356581/75000,-2150789/25000$ at $-11/10$. Both expansions in $q-3$ have all coefficients positive.

**Exact threshold on these products only.** For arbitrary coefficients on the same profiles, $f$ is constant and $T=F\kappa$ with $F=1-2w(\alpha+\beta)/L^2$. As $\kappa<0$, the residual NEC needs $w(\alpha+\beta)\ge L^2/2$. But (3) gives $|\alpha|\le cL^2/6$, $|\beta|\le cL^2/2$, so $L^2/2\le2cL^2/3$. The tuning above attains the resulting $c\ge3/4$. This is not a lower bound for all nonconstant jets. On each normalized variable-$q$ line $G_{kk}=-1/(2L^4)$ integrates to $-\infty$, not a finite negative value. Constant-$q$ lines have zero contraction. Neither product furnishes an $L^1$ counterexample to Track B §1.

### 3.4. Physical dictionary and joint tests

In units with light speed one, $\ell_P^2=G_{\rm N}\hbar$, physical stresses are multiplied by $8\pi G_{\rm N}$ in (8). On a conformally flat metric $\mathcal E_4=2R^2/3-2\mathrm{Ric}_{ab}\mathrm{Ric}^{ab}$ is the Euler density; tracing (8) gives $\alpha\Box R-\beta\mathcal E_4/2$ for $T^Q$. Matching the free conformal trace in [1], without an additional finite $R^2$ term, gives for real scalars, Majorana fermions and vectors

$$
 \frac{(\alpha,\beta)}{\ell_P^2}
 =\frac{(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)}{360\pi}.
$$

In [2] use $n_M=2n_D$ for Dirac counting and replace $-18$ by $+12$; their third tensor is the negative of ours. These vector weights correspond respectively to zeta/point splitting and dimensional regularization [3]. With $T_{ab}=-2(\sqrt{-g})^{-1}\delta S/\delta g^{ab}$, adding $+\hbar\zeta\int\sqrt{-g}\,R^2$ to the Lorentzian source action adds $2\hbar\zeta H^{(1)}$ before conversion by [2] (2.13a). Thus $\Delta\alpha/\ell_P^2=-96\pi\zeta$, $\Delta\beta=0$. A nonempty list gives $\beta>0$, excluding the negative product tuning.

For one scalar the scalar test alone permits $|R|\ell_P^2\le360\pi c$, hence up to $1080\pi/11$ in §1 or $2700\pi/13$ at $15/26$. These are not bounds below the Planck scale. The de Sitter choice then has $L^2/\ell_P^2=2/(15\pi)$, $R\ell_P^2=90\pi$. The $w=+1$ product matches the coefficient ratio with $(n_s,n_v)=(58,1)$ in [1] or $(13,1)$ in [2], no fermions, giving $L^2/\ell_P^2=8/(9\pi)$ or $5/(9\pi)$ and $R\ell_P^2=27\pi/4$ or $54\pi/5$, respectively. Replicating the fields scales $L^2$ but leaves the amplitude $3/4$. Trace matching neither fixes a traceless state contribution nor constructs a Hadamard state.

For a **separate** simultaneous test retain (3), fix a smooth unit timelike observer and use Euclidean component norms in locally adapted orthonormal frames. The sums agree under spatial rotations on overlaps, not under general boosts. With $D_*=\max(|\alpha|,|\beta|)$ impose, for example,

$$
 D_*\|\mathrm{Riem}\|\le\epsilon,\qquad
 D_*^{j/2}\|\nabla^j\mathcal C\|\le\epsilon^j\|\mathcal C\|,\quad
 \mathcal C\in\{R,\mathrm{Riem}\},\quad j=1,2,\quad 0<\epsilon\ll1 .
$$

This demands variation lengths $(\|\mathcal C\|/\|\nabla^j\mathcal C\|)^{1/j}$ at least $\sqrt{D_*}/\epsilon$ where defined, without dividing at zeros. For $D_*=0$ these extra inequalities are vacuous. Use the conformal Cartesian observer on the chart except for the product tests. On $\mathbb R\times H^3$ use the unit time direction; on $\mathbb R\times\mathrm{dS}_3$ use the global observer $L^{-1}\partial_{t_{\rm dS}}$ in the factor metric $L^2(-dt_{\rm dS}^2+\cosh^2 t_{\rm dS}\,d\Omega_2^2)$. Use angular legs locally only: a global angular pair would trivialize $TS^2$. Equivalently at a unit sphere point $\omega_S$, split each Cartesian basis vector of $\mathbb R^3$ into normal and tangential parts. Send the normal coefficient to the unit radial leg and divide the tangential part by $L\cosh t_{\rm dS}$. This preserves dot products and gives three global mixed spatial legs.

Flat cases pass. De Sitter and the products have parallel curvature, hence infinite variation lengths for nonzero curvature. Counting $2n_{\rm fac}(n_{\rm fac}-1)$ nonzero components of magnitude $K$ in factor dimension $n_{\rm fac}=4,3$ gives respective amplitudes $\sqrt{24}D_*K$ and $\sqrt{12}D_*K$. At the stated tunings these are $\sqrt{24}/48$ and $3\sqrt{12}/8$; neither passes at $\epsilon=10^{-2}$. These frame norms are minimal: contracting with Lorentzian signs instead gives the same squared values in the adapted frames and cannot exceed the unsigned sum in any frame. Decreasing $K$ at fixed coefficients lets de Sitter pass arbitrarily small positive cuts, still missing the chord.

**Full orbits versus cuts.** In the conformal Cartesian frame a uniform finite curvature ceiling with $D_*>0$ bounds $\mathrm{Ric}_{00}=-u+8pp_2x_0^2$. On a whole noncompact orbit at fixed $q$, including a nonvertex null cone, boosts make $x_0^2$ unbounded, forcing $p_2=0$. With this coverage at every argument the profile is affine; if nonconstant, the primitive $-1/(p_1p)$ diverges at at most one end. This exclusion needs no residual sign but does not follow on arbitrary cuts or single chords. The Cartesian test fails uniformly on the products and the full polynomial slab, however thin; changing observers does not change parallelism.

**Distinct product minima.** The residual NEC implies $L^2/2\le w(\alpha+\beta)\le2D_*$, hence component cost at least $\sqrt{12}/4$. Equality in the coefficient bound requires $\alpha=\beta=wL^2/4$, giving $f=1/2,F=0$ and spectral cost $3/2$, not $3/4$. For $w=+1$ one scalar then gives $L^2/\ell_P^2=1/(90\pi)$. More generally for $\beta>0$ and $r_\alpha=\alpha/\beta>-1$ the positive product minimizes the ceiling $\max(6|\alpha|,2\beta)/L^2$ at the largest allowed $L^2=2\beta(1+r_\alpha)$, giving $\max(3|r_\alpha|,1)/(1+r_\alpha)$. Ratios at or below $-1$ cannot meet that sign test.

Indeed (8) with parallel Ricci gives $H^{(1)}/6=H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$ in radial-first mixed indices. Both traces vanish and $T^Q=-(\alpha+\beta)H^{(3)}$. Thus $\beta>0$ excludes the stated negative pair but a counterterm shifting $\alpha$ to $-L^2/2-\beta$ reproduces its summed tensor at $|\alpha R|=3+6\beta/L^2>3$. The table below is unchanged for this shift and for the positive equal pair. The two **weighted** pieces each violate NEC at the original tunings; after the negative-product shift the first still does, but the third has density $3\beta K^2$ and pressures $\beta K^2$, satisfying all four tests. This algebra does not select a state.

At the nilpotent point $dR=-144x_a\,dx^a\ne0$ violates the relative test, and boosts can make Ricci components arbitrarily large at zero spectral amplitude. Indeed, for $D_*>0$ one scalar zero forces $R\equiv0$ on a connected domain under this test: along any compact smooth path $\gamma_0$, $|(R\circ\gamma_0)'|\le(\epsilon/\sqrt{D_*})\|\gamma_0'\|\,|R\circ\gamma_0|$ in dual frame norms, so apply Grönwall. This is a restrictive joint test, not an assumed effective-theory criterion. It cannot restore nonconstant jets under §2; the general small-and-slow spacetime question remains open here.

**Energy conditions under (8).** Entries in order NEC/WEC/DEC/SEC: Y holds, N fails, ? not determined. Except for the point test these are domain-wide conditions, so one violation suffices. A negative null contraction also defeats the other three by continuity and their timelike tests.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only all-null residual sign specified, no full tensor data | ???? | ???? | Y??? |
| Constant witness, inverted patches and their flat extension | YYYY | YYYY | YYYY |
| Sine profile or sheet bump, zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and extension | YYYN | YYYN | YYYN |
| Nilpotent point or sufficiently thin slab | NNNN | NNNN | YNNY |
| Entire positive polynomial component | NNNN | NNNN | NNNN |
| Product $w=-1$ | NNNN | NNNN | YNNY |
| Product $w=+1$ | NNNN | NNNN | YYYN |

At the nilpotent point $G=-8J$, $T^Q=-144g-128J$, $E=144g+120J$. Boosts make $J$ arbitrarily small on timelike unit vectors, defeating residual WEC. More generally, (8)–(9) and the trace give
$$
 E=A_Eg+4NJ/p^2,\quad A_E=\tfrac14\operatorname{tr}_g E-qN,\qquad
 \operatorname{tr}_g E=-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2).
$$
The trace-reversed metric coefficient is $-A_E-2qN$, strictly negative near zero by continuity, proving SEC on a sufficiently thin slab. On the tuned products $E=-3w g/(2L^2)$. For **both** signs $G_{kk}=T^Q_{kk}=-1/(2L^4)<0$ on a normalized variable-$q$ chord. For $w=+1$ the radial direction is spacelike: the mixed radial and tangential eigenvalues of $L^2G$ are $-3,-1$, so the density plus radial pressure is $1-3<0$. This corrects the positive-cone $G,T^Q$ entries in the [earlier physics report](lorentz-jet-rigidity.review3.md).

**Local realization versus state choice.** For a radial tensor $A_0g+B_0J/p^2$, contracting the connection in §3.1 gives divergence
$[2A_0'+2qB_0'+(5-6qp_1/p)B_0]x_b$.
For $E$ this vanishes: $G$ is conserved by Bianchi, the Hessian commutator cancels the Ricci derivative terms in $H^{(1)}$, and $\nabla_a\mathrm{Ric}_{bc}-\nabla_b\mathrm{Ric}_{ac}=(g_{bc}\partial_aR-g_{ac}\partial_bR)/6$ by conformal flatness gives conservation of $H^{(3)}$. Where $N>0$ on the slab choose $\phi'=\sqrt N/p$ and $\mathcal V(\phi(q))=-A_E-2qN$. Then $|d\phi|_g^2=4qN$ and the canonical scalar tensor $d\phi\otimes d\phi-(|d\phi|_g^2/2+\mathcal V)g$ equals the residual. Monotonicity defines the potential on the field image. Conservation yields $\Box\phi=\mathcal V_{,\phi}$ off the vertex and then there by continuity. This realization cannot continue into $N<0$.

It is not a realization of $T^Q$. Even within radial tensors, a traceless conserved addition to the model has $A_0=-qB_0/4$, so $q(B_0/p^4)'+3B_0/p^4=0$ and $B_0=C_s p^4/q^3$ separately on each sign interval. Smoothness through a nonvertex null cone forces $C_s=0$ there; the separate products have no such constraint. Conservation does not show that any chosen addition comes from a quantum state.

The exclusion matters even for the simultaneous test. On a product $p^4/q^2=L^{-4}$, so the addition in radial-first mixed indices is $(C_s/4)H^{(3)}$. The summed coefficient $\alpha+\beta$ in the model becomes $\alpha+\beta-C_s/4$. Choosing $C_s=4(\alpha+\beta)-2wL^2$ restores the tuned residual while the original spectral and adapted curvature costs go to zero at fixed $\alpha,\beta$ as $L$ increases. This changes (9): the extra term is not measured by those costs and (1) no longer tests the new residual. The total integral is still nonfinite. No state is supplied; all four conditions for an unspecified state remain unknown.

## 4. Comparisons and limits

**Shared proof, different reduction.** [A08a v6.1](flat-frw-rigidity.md) (1), (7)–(9) uses the same tensor signs but a cubic in the Hubble parameter and one coefficient in both quadratic terms. Its recorded $9/11$ test and strict positive-coupling test for $\beta\ge0$, and its analytical extension of the latter to all signs, concern the full flat Friedmann chart with global residual NEC and a two-sided complete null geodesic. Its null Ricci coefficient uses the Hubble square, not our $8m$ correction. Here (5) depends explicitly on $Q$, with $h-e=-8\beta X/f$ generally nonzero. The specific step is cancellation with simultaneous bounds on $A,B$, not a new focusing principle. The [plane proof](../proofs/anec-small-plane/src/Main.lean) already contains `riccati_weight` and `comp_kernel` (lines 11 and 89; [receipts 88/95](../proofs/anec-small-plane/receipts.json)). Its lines 11–181 recur in the Lorentz proof at 22–192, not via an import. The formal specialization has weight one and kernel parameter $4m$, not the analytical reweightings (7a) or (7d).

**Focusing.** The same ansatz appears with opposite signature, argument $-q$ and a minimally coupled scalar in [4]. In [5] Lemma 1 the premise is a **two-sided complete background null geodesic** in a spacetime with zero null curvature. If the rescaling preserves null convergence, its Weyl factor is constant along that geodesic or decays at least as fast as the reciprocal affine parameter at one end. Lemma 2 uses bounds on the factor or its reciprocal to transfer completeness. Here only the rescaled chord has to be complete; $\alpha=0$ recovers convergence since $T=F\kappa$ and $F>0$ in our rigidity range. At $\beta=0$, $Z=2\theta+(\log f)^{\displaystyle\cdot}$ matches the horizon expansion plus entropy derivative of [6], with area expansion $2\theta$ and entropy factor $f$, not their horizon assumptions.

For the Bakry–Émery potential $\varphi=-\log f$ and synthetic dimension five in four dimensions, [7] (1.1) gives

$$
 \mathrm{Ric}^{5}_{\varphi}(k,k)=\kappa+\ddot\varphi-\dot\varphi^2
 =\kappa-\ddot f/f=(T+8\beta m\kappa)/f .
$$

This is a curvature, not the expansion $Z$. Its sign follows at $\beta=0$; the extra term is not controlled in sign in general before (5). **Printed statement versus proof:** [7] Theorem 1.6(i) requires a null-geodesically complete spacetime, a null line and global null curvature-dimension inequality. Its printed weighted-completeness proviso does **not** include finite five. The paragraph immediately following contemplates removing that assumption for finite dimensions above the spacetime dimension; §5's proof actually uses it to obtain completeness of the conformally changed metric before applying Theorem 5.1. By Definition 1.3 and (4.7), the new null measure here is $e^{-2\varphi/(4-2)}d\ell=f\,d\ell$.

Before rigidity, $f\ge1-c/3$ and $F\ge1-5c/3$ give respective lower bounds $(10/11,6/11)$ through $3/11$, $(5/6,1/6)$ through $1/2$ and $(21/26,1/26)$ through $15/26$. Only the first entry weights the measure. Even in the last range $\int f\,d\ell\ge(21/26)\int d\ell$ on every finite segment, so both weighted ends diverge on this chord. Global weighted completeness would follow from a global floor and ordinary null completeness. One chord supplies neither the global assumptions nor a splitting argument.

**Dynamics.** Nakayama [8] uses non-anomalous positivity in a spatial warp and removes the derivative anomaly by a counterterm. Here no such removal or perturbative order reduction is made. Parker–Simon [9] substitute lower-order radiation Friedmann equations with cosmological term through first order in $\hbar$, dividing by nonzero scale-factor velocity at (3.8). Santos et al. [10] distinguish the Hessian contribution to Jordan-frame focusing from the perfect-fluid sign (opposite fluid signature). In [3] the Euclidean trace and conservation combination (2.13), (2.15)–(2.18) allow a radiation integration constant; (2.27)–(2.28) continue to closed de Sitter, not to a complete variable-$q$ stereographic chord. We use neither the printed factor in (2.14) nor a Lorentzian source sign inferred from the Euclidean counterterm.

The two single-author Simon papers make different points. In 1990 [11, p. 3730], quantum origin alone does not mandate perturbative constraints; requiring corrections to remain small does. Such constraints exclude branches without a Taylor expansion, and the vacuum $R^2$ discussion explicitly allows for a change with matter. In 1992 [12, (6)–(9), (32)–(38)] Simon **selects** perturbatively expandable solutions in a first-order semiclassical Friedmann problem. For closed matterless data with $\Lambda>0$ the reduced equation has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$, with $\gamma_S$ his third coefficient on the left, not an identification of our $\beta$. Neither comparison turns the exact jet inequality into an order-reduced field equation. In particular the tuned product radius squared scales with $\hbar$ at fixed field counts and $G_{\rm N}$, not to a fixed nonzero classical radius. The earlier cosmology equations listed in [13] remain unchecked. No historical priority claim is made.

**The later bounded-flux lemma is separate.** In [A08e.2](../proofs/anec-small-lorentz-rigid/Challenge.lean) rename its `F,e,g,Φ` to $P,\xi,\gamma,\Phi$ on a whole real argument $r$ (subscript $r$ denotes ordinary differentiation). It assumes pointwise differentiability of $P,\xi,\Phi$, $0<P\le M$, bounded $|\xi|,|\gamma|,|PP_r|$, and

$$
 \Phi=P^3((2+\gamma)P_r-P\xi_r),\qquad
 \Phi_r\ge\delta_*P^2P_r^2,\qquad \delta_*>0 .
$$

Both $\int_0^r P^{-2}$ as $r\to+\infty$ and $\int_r^0 P^{-2}$ as $r\to-\infty$ must tend to $+\infty$ (automatic from the ceiling on this full line). The conclusion is $P_r\equiv0$.

For the [bounded-profile application](../anec/round2/small16.md) §9.3 take $r=q$, not $\ell$, and assume (3) for a smooth positive bounded $P=\psi$ on **all** real $q$, $\beta\ne0$. Set $\xi=-\alpha R/3$, $\gamma=2\xi-8\beta m$; then $|\xi|\le c/3$, $|\gamma|\le2c$. Differentiating the flux and using $m_rP_r-mP_{rr}=-rP_r^2P_{rr}$ gives
$$
 P^2N-\Phi_r=[-6+2\alpha R+\beta(4u-2v)]P^2P_r^2 .
$$
By (3) and $R=3u+v$ this supplies $\delta_*=6-c\min(8,6+8|\alpha/\beta|)>0$ for the **strict** cutoff $c<6/\min(8,6+8|\alpha/\beta|)$. The remaining derivative bound follows directly: $U_0=PP_r$ satisfies $r(U_0)_r-U_0=X-m$, so $|(U_0/r)_r|\le5c/(12|\beta|r^2)$ off zero. Each infinite-end limit of $U_0/r$ exists and must vanish, since a nonzero limit would give quadratic growth or eventual negativity of $P^2$ via $(P^2)_r=2U_0$. Integrating back from either end gives $|\beta U_0|\le5c/12$, including zero by continuity.

This reduction is analytical, not part of either root. In [the later summary](../../logs/025-corner-and-smallness-refinements.md) the gradient square $4qP_r^2$ is not our $N$. Neither §1 nor (7a) assumes a bounded profile, full $Q$ range or a flux inequality. The products have a proper $Q$ range and unbounded profile.

## 5. Formal record and reproducibility

**A08e.** [Challenge](../proofs/anec-small-lorentz/Challenge.lean) → [Main](../proofs/anec-small-lorentz/src/Main.lean) → [receipts](../proofs/anec-small-lorentz/receipts.json). The exported definitions `mL, XL, NL` (lines 9–18) are (1); Challenge 36–56 equals Main 215–235, root `LorentzClass.lorentz_class_rigid`. Five `HasDerivAt` assumptions, positivity, the upper cutoff, three absolute bounds and the residual sign give simultaneous pointwise vanishing. The second conjunct checks only the three fixed-function claims in §1, despite the source comment. Main 238–285 supplies the derivatives, `f1` instantiated by $p^2\,\mathrm{dfL}=\dot f$; 286–334 bounds and specializes the plane kernel, taking the onto primitive of **one**, not of $p^2$. The witness follows at 335–340. The `sorry` at Challenge 57 belongs to the specification; Main imports Mathlib, not Challenge.

| Project and binding | SHA-256, statement then proof |
|---|---|
| Plane helper source · reported submission 132 → [88 plain, 95 paranoid](../proofs/anec-small-plane/receipts.json) | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| A08e · reported submission 183 → 144 plain, 145 paranoid | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| A08e.2 · `LorentzRigid.lorentz_rigid`, Challenge 12–23 = [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) 80–91 · [reported submission 254](../../logs/028-new-root-bindings.md) → [223, 224, 225, 227, 230, 232 plain; 245 paranoid](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

The listed records say `accepted`, exit 0, with matching pairs. The [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) matches all 27 exported files across the jet, plane and flux projects, including Challenges, proofs, Statements, receipts, checksums, configurations and build inputs. The [jet](../proofs/anec-small-lorentz/comparator.json), [plane](../proofs/anec-small-plane/comparator.json) and [flux](../proofs/anec-small-lorentz-rigid/comparator.json) configurations each select a single target, Nanoda and permitted axioms `propext`, `Classical.choice`, `Quot.sound`. All use Lean `v4.35.0` and the same nine resolved [package pins](../proofs/anec-small-lorentz/lake-manifest.json). Mathlib `inputRev` is `v4.35.0`; resolved revision, Lake request and export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. This does not reconstruct historical dependencies or caches. The [correctness report](lorentz-jet-rigidity.review2.md) reports zero errors/sorries on submission 183 and historical manifest warnings. See the [replay instructions](../proofs.md); the raw run logs, exact historical comparator environment and pre-backfill history are not supplied. The historical runs are **internal-only, not replayable as run from these exports**. No independent clean replay is claimed.

**Revision order.** The [earliest inspected public draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) hashes to `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10`. It and report 1 are present together at `6d93a11`; their within-revision order is unknown. Reports [1](lorentz-jet-rigidity.review.md), [2](lorentz-jet-rigidity.review2.md), [3](lorentz-jet-rigidity.review3.md) all address **that** draft ([bindings](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md)). The [subsequent revision](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44` is the [constituent cited by Track B](../../logs/029-draft-and-request-reconciliation.md). Reports [4](lorentz-jet-rigidity.review4.md) and [5](lorentz-jet-rigidity.review5.md) address [v3](../../logs/20261228T050002Z.md#lorentz-jet-review), `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c`. Their analytical tests inform §§2–4; neither reviewed the endpoint proof here. No review transfers: separate correctness and physics checks of this digest, clean replay and human QFT-on-curved-spacetime review remain necessary before submission.

**Ancillary evidence, not proof inputs.** [Small6 §0, item 1](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/small6.md) matches the original SHA-256 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3`. Its domain is the entire inverse image of an interval of $q$ containing zero; only with that additional domain specification does surjectivity in §3.2 force the chart to be all Minkowski space. The [audit including H9](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/audit-G.md#L98-L101) now hashes to `9f51da970cefcf42961b1112da032a72004162112956707b87765a274bd0eb39`; its first 101 lines including final LF recover the earlier `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`. H9 separates the one-dimensional proof from computer algebra and the hand bridge.

**Boundaries of the later revisions.** [Reports 6 and 7](../../logs/20261228T180002Z.md#lorentz-jet-review) concerned v4, `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd`, whose analytical proposition stopped at $1/2$. The correlated proof (7c)–(7e) entered in v5, `edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803`, the target of [correctness report 8](lorentz-jet-rigidity.review8.md) and [physics report 9](lorentz-jet-rigidity.review9.md). The [v5 record](../../logs/20261229T090002Z.md#the-v5-changes) distinguishes later estimates from the reviewed text. This v6 retains the same two analytical ranges and the same formal targets. Neither the separate end-rate and coefficient-ratio arguments nor the finite-argument throat calculations are premises here. No independent pair is attributed to v2, and the v5 reports do not review v6.

**Comparison versions (SHA-256; relative links follow live files).** [Track B v5](non-frw-anec-counterexamples.md) `814701f2c5a48426be6af79a8c413390e8261d3a4dccafd3c6e27202364ed87b` supersedes the v4 comparison in reports 8–9. Its abstract, §1.3, §6.1 and Appendix A distinguish the $3/11$ jet target, the reproduced $1/2$ proof and the $15/26$ comparison to **R17 v5**. Under the opening dictionary $U=-\theta_L$ there, so the second estimate in (7c) uses $-\theta_L+m_L/2$, giving the **difference** in (7e). Their model and residual $Q,D$ are our $T^Q,E$, not the argument and derivation here. Their §6.2 tests scalar derivative components with $10^{-2}$ at both orders, not §3.4's scalar and Riemann norms with $\epsilon^j$ and an extra Riemann ceiling. The [flat comparison](flat-frw-rigidity.md) in §4 is v6.1, `c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814`. These bindings identify comparisons only; neither manuscript inherits review of the other.

### Reproducing the tensor reduction

Python 3 with SymPy, run as `python3 -` with this block on stdin. It contracts the connection in Cartesian coordinates, differentiates the resulting trace and checks the non-metric coefficient of (8) against (1). Subtracting a multiple of $g$ leaves all null projections unchanged. The expected result is `identities hold` if all symbolic assertions pass; this is a check recipe, not a comparator receipt or a numerical scan.

```python
import sympy as S
x = S.symbols("x0:4")
jet = S.symbols("p0:5")
p, d, j, h3, h4 = jet
a, bta = S.symbols("alpha beta")
I = range(4)
eta = S.diag(-1, 1, 1, 1)
y = eta * S.Matrix(x)
q = sum(x[i]*y[i] for i in I)
g = eta/p**2
gi = eta*p**2
def dx(z, i):
    return S.diff(z, x[i]) + 2*y[i]*sum(
        jet[t+1]*S.diff(z, jet[t]) for t in I)
def gamma(k, i, l):
    return (eta[i,l]*2*x[k] - 2*int(k == i)*y[l]
            - 2*int(k == l)*y[i])*d/p
def ric(i, l):
    return S.cancel(sum(dx(gamma(k,i,l), k) - dx(gamma(k,i,k), l)
        + sum(gamma(k,k,t)*gamma(t,i,l) - gamma(k,l,t)*gamma(t,i,k)
              for t in I) for k in I))
C = S.Matrix(4, 4, lambda i,l: ric(int(i), int(l)))
R = S.expand((gi*C).trace())
m, X = p*d-q*d**2, q*p*j
assert S.expand(R-48*m-24*X) == 0
def zero(A):
    return all(S.cancel(z) == 0 for z in A)
assert zero(C-(12*m+4*X)*g-8*j/p*y*y.T)
f = 1-a*R/3
df = [dx(f,i) for i in I]
H = S.Matrix([[dx(df[l],i)-sum(gamma(k,i,l)*df[k] for k in I)
               for l in I] for i in I])
N = 8*a*q*p**3*h4+32*a*p**3*h3+p*(2+16*(a-bta)*m-40*a*X)*j
A = f*C-H+bta*(C*gi*C-2*R*C/3)-4*N/p**2*y*y.T
assert zero(A-g*(gi*A).trace()/4)
print("identities hold")
```

## References

1. Grisa and Pujolàs, [arXiv:0712.2786v3](https://arxiv.org/pdf/0712.2786v3), (3.4)–(3.9), including the finite-term discussion.
2. Gao, Anderson and Link, [arXiv:2308.11040](https://arxiv.org/pdf/2308.11040), (2.13), (4.2)–(4.3).
3. Hawking, Hertog and Reall, [hep-th/0010232v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10), (2.13), (2.15)–(2.18), (2.27)–(2.28).
4. Afanasev and Katanaev, [Eur. Phys. J. C 86, 826](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3).
5. Folkestad and Hernández-Cuenca, [arXiv:2106.09037v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.2).
6. Jacobson, Kang and Myers, [gr-qc/9503020v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27).
7. Woolgar and Wylie, [arXiv:1707.09058v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and following paragraph, (4.7), §5 proof after Lemma 5.2.
8. Nakayama, [arXiv:1211.4628v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion of (11)–(13), (16)–(18).
9. Parker and Simon, [gr-qc/9211002v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11).
10. Santos et al., [arXiv:0708.0411](https://arxiv.org/pdf/0708.0411), (3), (6)–(9).
11. J. Z. Simon, [Phys. Rev. D 41, 3720 (1990), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI.
12. J. Z. Simon, [Phys. Rev. D 45, 1953 (1992), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (6)–(9), (30)–(38).
13. Unchecked full equations (publisher PDFs inaccessible): [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271) and [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X).
