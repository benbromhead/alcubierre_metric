# Rigidity for a Lorentz-invariant jet inequality on the real line

**Abstract.** Let $p=p_0>0$ on the whole affine line, with $\dot Q=p^2$ and $\dot p_j=p^2p_{j+1}$ for $0\le j\le3$. For arbitrary real $\alpha,\beta$ the pointwise sign $N\ge0$ and joint bound $\max(|\alpha R|,|\beta u|,|\beta v|)\le c$ force $p_1=p_2=0$ for **$c\le3/11$ in the recorded Lean theorem**. Analytically, controlling $|\beta\theta|$ at both ends and correcting the expansion gives $15/26$, or **$429/743$** with a changed exponent. These tests impose no separate bounds on curvature derivatives. Nonconstant products attain $3/4$; the sharp general threshold is unknown. A **separate** sufficient bound $94/125$ requires, for $\beta\ne0$, an extra end condition met by a finite total null integral on the end selected by $\operatorname{sgn}\beta$. On the products that integral is $-\infty$ on variable-argument chords; constant-argument exterior lines have zero contraction.

For the **pure Euler** term ($\alpha=0,\ \beta\ne0$), every nonconstant solution has upper affine mean of the total contraction at most $-1/(8\beta^2)$ on that end, without a ceiling. The minimum spectral cost is **1 over the class of proper argument images** and **$3/2$ when $Q$ is onto**. For $\beta>0$ both admit residual dominant energy (DEC). For $\beta<0$ residual weak energy (WEC) raises the proper-image minimum to **2**. Either **DEC for $\beta<0$ or strong energy (SEC) for $\beta>0$** raises it to **4** and gives the sharp upper mean **$-2/\beta^2$** in normalization (10). These strengthened tests exclude nonconstant full-axis profiles. Each proper-image minimum requires the entire half-axis of the corresponding sign, not an arbitrary prescribed interval.

The geometric sign concerns the residual $E=G-T^Q$ for $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ in (8), **without independent traceless stress**. It needs one unbroken variable-argument null chord complete in both directions in a single chart with one single-valued profile. Completeness of an extension does not suffice. WEC, DEC and SEC test the full residual at the chord events. The dimensionless ceilings do not require sub-Planckian curvature or slow variation. None of the nonconstant witnesses satisfying the chord and sign hypotheses passes the joint $10^{-2}$ test of §3.4.

Under either pressure condition of cost four, **without a ceiling**, saturation along selected durations from a fixed start forces mean-square convergence of the oriented Ricci eigenvalues but need not control even the mean of the slope $U=pp'$. Saturation for **all** large durations controls the slope through power two. Even then the affine residual mean can converge to **any value in $[384,+\infty]$** in units $(8|\beta|)^{-2}$; only powers through $2/3$ of that contraction have automatic mean convergence. The sharpness examples are smooth complete metrics of unbounded curvature. Separate bounded examples of cost $16/3$ distinguish subsequential, full-mean and pointwise convergence.

On the positive exterior, in units $8\beta=1$, suppose the full total and residual means are $-128$ and $384+e_f$ with finite $e_f\ge0$. For the compensated scalar split the possible **limits** of the separate $H^{(1)}_{kk}/48$ mean are exactly $[512+e_f/2,512+e_f]$. A limit need not exist. Even at zero excess, stopping inside smooth transitions can give both infinite extremes. The distinction comes from the endpoint derivative of scalar curvature.

**Scope · A08e · v11.** Mathematical companion to [flat Friedmann rigidity v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md) (A08a) and [Track B v10.1](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L802-L942), §6. Only the two assertions in §1 are the target of the jet receipts. The larger ranges (§2), geometry, signed thresholds, means and excursions (§3) and extra end test (§4) are analytical. None establishes a quantum state, spacetime splitting or a general averaged-energy result.

| Symbols here | Meaning |
|---|---|
| $q_{\rm phys},q,Q,\ell,s$ | Minkowski square, profile argument, its jet value, normalized affine variable, normalized straight parameter (all length squared); $q=q_{\rm phys}$ unless explicitly oriented |
| $\varepsilon_E,\ell_{\rm phys}$ | Physical Euler sign and original affine variable; after (11) through §3.10 orient by $q=\varepsilon_E q_{\rm phys}$ and $\ell=\varepsilon_E\ell_{\rm phys}$ |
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
| $L,K,w,D_*,\epsilon$ | Example length, $L^{-2}$, product sign $\operatorname{sgn}q_{\rm phys}$ (not the slope $w_q$), coefficient scale and independent tolerance |
| $\mathcal C,\omega_S,n_{\rm fac},C_s$ | Curvature field under test, unit sphere point, curved factor dimension, independent traceless integration constant (excluded in (8)) |
| $T^{\rm src},r_\alpha,\ell_P,\zeta$ | Unconverted source stress, ratio $\alpha/\beta$, Planck length and finite action coefficient in §3.4 |
| $n_s,n_M,n_D,n_v$ | Real scalar, Majorana, Dirac and vector counts |
| $\phi,\mathcal V,p_-$ | Canonical residual scalar, its potential and the §3.6 profile limit at negative infinity |
| $b_E,\mu_E,d_r,d_t,\rho_E,P_E$ | Euler inverse squared length, lower bound for oriented $m$, radial and tangential mixed entries for positive sign, physical density and pressure |
| $a_E,P_a,I_a,J_a,C_a,D_a$ | Smoothing variable, cumulative mass, first positive-part moment, $-pp''$ in the transition, two tail constants (§3.6) |
| $Q_q,Q_{\rm grav},\mathcal T,f_{\rm shift}$ | Assigned field term, finite gravitational term, field plus residual and shifted multiplier in the scalar comparison only |
| $B_E,L_w,a_c,A_c$ | $-\kappa/2$, its comparison expression, clipping weight and bounded primitive in §3.7 |
| $s_E,S,\langle\cdot\rangle_S$ | Positive duration in (11), duration in scaled units and corresponding normalized affine average |
| $P_c,Z_c,W_c$ | Slope primitive, signed endpoint quantity and weighted square in (18) |
| $\mathcal D,k_h,h_b,d_b,\chi,r_\perp$ | Occupied affine set, smoothing kernel, dilation, smoothed occupation divided by four, log radius and proper normal coordinate in §§3.8–3.9 |
| $\gamma_p,\mathcal A_{\gamma_p}$ | Positive moment order and slope primitive (19) |
| $a_f,h_f,\tau_f,I_f,\delta_f$ | Excursion control, departure duration, unit ramp parameter, integrated deficit and flight cutoff |
| $w_o,m_o,w_i,m_i$ | Values of $w_q,m$ after departure and at entry to the pressure-equality return |
| $c_w,J_f,M_f,K_f,Y_f$ | $w_q(1-w_q)$, return invariant, peak $m$ and two functions of $m$ in (21) |
| $b_f,L_j,e_f,P_f,s_{\rm fac}$ | Growth exponent on the central arc, product waiting time, target excess of the residual mean, accumulated excess over 384 and signed square of the rescaled factor velocity |
| $P_g,z_w,g_w,\Delta_j$ | Algebraic part of the finite projection, twice the slope minus one, log slope odds and integrated residual excess of excursion group $j$ |
| $\Pi,h_j,a_H,b_g,C_g$ | Unit step, shrinking departure time, constant-slope control, flight scale and flight cost coefficient |
| $w_\infty,c_\infty,z_\infty,A_g,D_g,K_g$ | Limiting outward slope, its $c_w,z_w$, outward and return half-cost coefficients, full cost coefficient |
| $d_g,\nu_g,H_g,L_g,W_g$ | Switch duration factor and exponent, rational curvature factor, limiting algebraic mean and critical half-width |
| $r,P,\xi,\gamma,\Phi$ | Real argument, bounded profile, scalar correction, auxiliary coefficient and unmodified flux (§4) |
| $g_s,\Psi_s,y_0,z_0,V_0,M_d,V_d$ | Slope weight, modified flux, $\beta(u,v,U)/c$ and $\beta(m,U)/f$ in the end test |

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

The amplitude test already constrains profile derivatives: at $Q=0$ it requires $|12\beta pp_1|\le c$. And $N\ge0$ is itself a differential inequality. The separate curvature-variation test in §3.4 is not a premise.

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

Here $|e\sigma\theta|\le(\sigma^2+\theta^2)/2$. By Cauchy–Schwarz,

$$
 Z^2\le \bigl(1+(2-e)^2\bigr)\cdot(\sigma^2+\theta^2)
 \le10(\sigma^2+\theta^2).
$$

Since $T\ge0$, it follows that $\dot Z\le-Z^2/20$.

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

For $c<1/2$ the smaller closed square stays clear of that corner; so does the attainable set if $\alpha=0$ ($f=1$) or $\beta=0$ ($y=z=0$). Compactness gives $\mathcal P\ge d_{\rm half}(\sigma^2+\theta^2)$ for a constant $d_{\rm half}>0$. Now

$$
 Y^2\le f^{-4/3}\bigl(1+(2-e)^2\bigr)\cdot(\sigma^2+\theta^2).
$$

Thus (7a) gives $\dot Y\le-\delta Y^2$ for some $\delta>0$. The two-ended argument above forces $Y=0$.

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

**Changing just the exponent (analytical corollary).** The identities through (7d) hold for constant $d,\nu$ wherever $f>0$; (7c) used no numerical ceiling. Keep $d=3$. For $c\le429/743$, $f\ge600/743$, $F\ge28/743$ and $B_c\le143/200$. Enclose by (7e) at this new radius: the same twelve normalized vertices apply. In the calculation above replace `Qr(5, 7)` by `Qr(143, 200)`. The minimum for $\nu=12/5$ becomes $-749997529/250000000000$; this defeats the enclosure, not rigidity. Now replace `Qr(12, 5)` by `Qr(73, 30)`. The minimum is
$$
 \frac{259202907551}{144000000000000}>0
$$
at the same normalized lower crease vertex. The trace is at most $73/30+2+(5/6+1/4+6\cdot371/1000)143/200<7$. The convexity and two-ended comparison therefore give the same conclusion through **$429/743$**. This [exponent adjustment](../../logs/20261229T090002Z.md#new-findings-from-the-two-reports) needs neither an integral nor a coefficient ratio. It bounds the expansion only after multiplication by $\beta$: with zero coefficients and the sign removed, $p=2+\sin(q^2)$ has both affine ends infinite but $U=4q$ at $q^2=2\pi j$ for positive integers $j$.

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

In particular the transported **residual** sign is exactly $N\ge0$, not $\kappa\ge0$; reversing the tangent changes neither sign. Wherever $G_{kk}<0\le E_{kk}$, (10) gives $T^Q_{kk}\le G_{kk}<0$. This compares one projection, not tensor norms. With $x$ a length and $\ell$ a length squared, $k$ has inverse length units: these contractions have inverse fourth-power units, unlike the inverse-square orthonormal components of (8).

**Chord convention throughout.** All jet contractions, integrals and means using (10) refer to $b\ne0$. For $b=0$, $q_{\rm phys}$ is constant; both the Ricci formula and (9) vanish on the null tangent, so all three contractions are zero regardless of $N$. Such lines exist in the exterior but not inside a timelike cone, since a timelike position vector has spacelike orthogonal complement. They cannot supply $\dot Q=p^2$.

Suppose the positive integral in (10) diverges towards **each end of that interval**, with no break or continuation outside the chart. Then $\ell$ ranges over $\mathbb R$ and the chain rule gives all five laws (2). The three amplitude bounds and $E_{kk}\ge0$ along the chord imply constancy there by §1 for $c\le3/11$, or analytically by §2 through $c=429/743$. Only **now** is $Q=p^2\ell+Q_0$ onto, so every real argument is sampled. Single-valuedness forces the same constant $\psi$ throughout the domain. A straight chord is achronal there because a timelike shortcut would also be one in Minkowski space. This does not prove achronality in arbitrary extensions, absence of holes elsewhere, global hyperbolicity or completeness of other geodesics. Minkowski space minus a point off the chord illustrates the distinction.

Single-valuedness matters for this **along-chord** test. On all Minkowski coordinates set the inverse factor to one plus a smooth nonnegative nonzero bump in $-2<q<-1$ on the past timelike sheet only, and to one elsewhere. The line $(t,t-1,0,0)$ has $q=1-2t$, covers every argument, yet misses the bump completely. All line tests hold there with zero curvature. With $\alpha=\beta=0$ the global sign fails: somewhere on the bump its second $q$ derivative is negative.

### 3.3. Domain and amplitude tests

All computations here are exact, not sampled extrema. Write $L>0$ for a length scale; use unit lengths where omitted.

* **One end only.** On $\ell>0$, $Q=-1/\ell$, $p=1/\ell$, $p_1=-1$, $p_2=p_3=p_4=0$ give $m=X=N=0$, $f=F=1$ even at $c=0$. On $\ell<0$ use the same $Q$ and $p=-1/\ell$, $p_1=1$. The profiles $\psi=|q|$ on the separate cones are flat by inversion $x\mapsto x/q$. They extend isometrically into Minkowski space, with all three tensors zero and chords still achronal. This does not continue the nonconstant jets through $\ell=0$.
* **Sign removed.** With $\alpha=\beta=0$ and $\psi=2+\sin q$ on all Minkowski coordinates, $c=0$ works for the amplitudes and $f=F=1$, but $N=-2\psi\sin q$ changes sign. All null geodesics are complete and achronal since $1\le\psi\le3$ makes the affine measures comparable and the cones are unchanged. In fact for any geodesic with affine parameter $\tau$, velocity $V=dx/d\tau$ and constant $s_g=g(V,V)$, the connection gives $d(V/\psi^2)/d\tau=-2s_g(\psi'/\psi)x$. The system for $(x,V/\psi^2)$ has at most linear growth in its Euclidean norm since $\psi^2,\psi'/\psi$ are bounded. Thus every geodesic continues through finite times; the same proof works for the sheet bump.
* **Extension test.** Null completeness alone excludes a proper connected same-dimensional $C^2$ isometric extension. In a connected extension, reachability by finite chains of short null geodesic segments is an equivalence relation with open classes: choose four independent local null directions and vary the four successive travel times about zero. The endpoint differential is invertible. Thus a chain from inside could reach outside, impossible by uniqueness and completeness. Even without completeness a first exit requires a null geodesic with finite affine endpoint at a regular point.
* **A complete constant-$q$ line.** On $\psi=1+q/(4L^2)>0$ set $K=L^{-2}$, $\alpha=\beta=L^2/48$. Then $(R,u,v)=(12,3,3)K$, the three amplitudes are $(1/4,1/16,1/16)$, $f=11/12$, $F=7/8$, $N=0$. Lines $x=sn$ through zero have $b=0$ and are complete. Every **maximal** variable-$q$ chord in this patch ranges over $-4L^2<q<\infty$. The affine primitive $-4L^2/\psi$ gives infinite distance to the lower end but finite distance to the upper end; a subchord $0<q<L^2$ has two finite ends. The map $(x/\psi,L(1-q/(4L^2))/\psi)$ embeds the patch in the radius-$L$ de Sitter hyperboloid, with last coordinate greater than $-L$. On the full extension $G=-3Kg$, $T^Q=-3\beta K^2g$, $E=-3K(1-\beta K)g$, so the residual sign survives. The ambient position vector of a geodesic satisfies the linear equation $d^2x_{\rm amb}/d\tau^2=-K s_g x_{\rm amb}$, giving full geodesic completeness and hence inextendibility. On the conformal cylinder $(-\pi/2,\pi/2)\times S^3$ each finite null segment travels a great-circle distance less than $\pi$, hence minimizes and stays achronal. This extension does not repair the chart hypothesis.
* **Nilpotent part.** At a nonvertex null point $q=0$, set $\psi=1-q^2/2+q^3/6$, $\alpha=\beta=1$. Then $R=u=v=0$, $f=F=1$, yet $\mathrm{Ric}=-8J\ne0$, $N=30$ and $\kappa=-2$. In fact $R=-72q+48q^2+O(q^3)$, so $R_q=-72$, $R_{qq}=96$, $\nabla^2R=-144g+384J$ at zero. For $|q|\le10^{-3}$, substitution gives $|p-1|<10^{-6}$, $|p_1|\le0.0010005$, $|p_2|\le1.001$, hence $|m|,|X|<0.00101$. Thus $|R|<0.073$, $|u|,|v|<0.025$, $f>0.975$, $F>0.967$ and $N/p=32p^2+(2-40X)p_2>29$. A thinner slab meets any positive amplitude allowance. Both variable-$q$ ends in the slab are artificial finite-affine cuts.
* **Natural polynomial extension.** There is one simple negative root $q_-$; the minimum for $q\ge0$ is $1/3$ at $q=2$. On the positive component $q>q_-$ the lower end has infinite affine length but $N/p\to2(q_--1)<0$. At $+\infty$, $p\sim q^3/6$ and $R\sim-4q^5$, so the upper end is at finite affine distance with unbounded curvature. Constant-$q$ lines are complete. All chords remain achronal. By the extension test no finite null exit can lead to a regular point: this larger domain is incomplete but $C^2$ inextendible, and the residual sign has been lost.
* **Relaxing the amplitude.** On either sign domain $w=\operatorname{sgn}q_{\rm phys}=\pm1$ (one connected component at a time), set $\psi=\sqrt{|q|}/L$, $(\alpha,\beta)=wL^2(1,3)/8$. Then $Q=wL^2\exp(w\ell/L^2)$, $p_1=w/(2L^2p)$, $p_2=-1/(4L^4p^3)$, $m=-X=w/(4L^2)$, $(R,u,v)=w(6,2,0)/L^2$. Thus $f=8\beta m=3/4$, $F=N=0$ by (4), $\kappa=-1/(2L^4)$, and the amplitudes are $(3/4,3/4,0)$. This is a complete real-line jet, **not** a profile smooth on all real $q$. Writing $x=\sqrt{|q|}\,\omega$ yields $L^2[w\,d(\log(\sqrt{|q|}/L))^2+ds_\omega^2]$ with $\eta(\omega,\omega)=w$: time times $H^3$ or space times $\mathrm{dS}_3$. Both products are geodesically complete by the separated equations and the hyperquadric calculation, hence inextendible. Their null chords are achronal by the domain argument.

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

In [2] use $n_M=2n_D$ for Dirac counting and replace $-18$ by $+12$; their third tensor is the negative of ours. These vector weights correspond respectively to zeta/point splitting and dimensional regularization [3]. With $T^{\rm src}_{ab}=-2(\sqrt{-g})^{-1}\delta S/\delta g^{ab}$, adding $+\hbar\zeta\int\sqrt{-g}\,R^2$ to the Lorentzian source action adds $2\hbar\zeta H^{(1)}$ before conversion by [2] (2.13a). Thus $\Delta\alpha/\ell_P^2=-96\pi\zeta$, $\Delta\beta=0$. A nonempty list gives $\beta>0$, excluding the negative product tuning.

For one scalar the scalar test alone permits $|R|\ell_P^2\le360\pi c$, hence up to $1080\pi/11$ in §1 or $2700\pi/13$ at $15/26$. These are not bounds below the Planck scale. The de Sitter choice then has $L^2/\ell_P^2=2/(15\pi)$, $R\ell_P^2=90\pi$. The $w=+1$ product matches the coefficient ratio with $(n_s,n_v)=(58,1)$ in [1] or $(13,1)$ in [2], no fermions, giving $L^2/\ell_P^2=8/(9\pi)$ or $5/(9\pi)$ and $R\ell_P^2=27\pi/4$ or $54\pi/5$, respectively. Replicating the fields scales $L^2$ but leaves the amplitude $3/4$. Trace matching neither fixes a traceless state contribution nor constructs a Hadamard state.

For a **separate** simultaneous test retain (3), fix a smooth unit timelike observer and use Euclidean component norms in locally adapted orthonormal frames. The sums agree under spatial rotations on overlaps, not under general boosts. With $D_*=\max(|\alpha|,|\beta|)$ impose, for example,

$$
 D_*\|\mathrm{Riem}\|\le\epsilon,\qquad
 D_*^{j/2}\|\nabla^j\mathcal C\|\le\epsilon^j\|\mathcal C\|,\quad
 \mathcal C\in\{R,\mathrm{Riem}\},\quad j=1,2,\quad 0<\epsilon\ll1 .
$$

This demands variation lengths $(\|\mathcal C\|/\|\nabla^j\mathcal C\|)^{1/j}$ at least $\sqrt{D_*}/\epsilon$ where defined, without dividing at zeros. For $D_*=0$ these extra inequalities are vacuous. Use the conformal Cartesian observer on the chart except for the product tests. On $\mathbb R\times H^3$ use the unit time direction; on $\mathbb R\times\mathrm{dS}_3$ use the global observer $L^{-1}\partial_{t_{\rm dS}}$ in the factor metric $L^2(-dt_{\rm dS}^2+\cosh^2 t_{\rm dS}\,d\Omega_2^2)$. Use angular legs locally only: a global angular pair would trivialize $TS^2$. Equivalently at a unit sphere point $\omega_S$, split each Cartesian basis vector of $\mathbb R^3$ into normal and tangential parts. Send the normal coefficient to the unit radial leg and divide the tangential part by $L\cosh t_{\rm dS}$. This preserves dot products and gives three global mixed spatial legs.

Flat cases pass. De Sitter and the products have parallel curvature, hence infinite variation lengths for nonzero curvature. Counting $2n_{\rm fac}(n_{\rm fac}-1)$ nonzero components of magnitude $K$ in factor dimension $n_{\rm fac}=4,3$ gives respective amplitudes $\sqrt{24}D_*K$ and $\sqrt{12}D_*K$. At the stated tunings these are $\sqrt{24}/48$ and $3\sqrt{12}/8$; neither passes at $\epsilon=10^{-2}$. These frame norms are minimal: contracting with Lorentzian signs instead gives the same squared values in the adapted frames and cannot exceed the unsigned sum in any frame. Decreasing $K$ at fixed coefficients lets de Sitter pass arbitrarily small positive cuts, still missing the chord.

**A sufficient component test even on a cut.** In these unsigned norms,

$$
 |R|\le\sqrt6\,\|\mathrm{Riem}\|,\qquad
 \max(|u|,|v|)\le\|\mathrm{Ric}\|\le\sqrt3\,\|\mathrm{Riem}\|.
$$

The double trace counts six sectional entries twice with signs, while the squared norm contains four copies of each square. Apply Cauchy–Schwarz. Each Ricci entry sums at most three signed components; the ordered index sets used for different entries are disjoint. Raising one index preserves the norm, which bounds spectral radius even for the nilpotent example of §3.3. Thus $D_*\|\mathrm{Riem}\|\le429/(743\sqrt6)$ along the whole chord supplies all three bounds of §2 without derivative control. The converse fails at the cone. This implication still needs the residual sign and §3.2 chord hypotheses for rigidity, even when $D_*=0$.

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
| Pure Euler product at cost 1, positive / negative $\beta$ | NNNN | NNNN | YYYN / YNNY |
| Pure Euler full-axis example §3.6, positive / negative $\beta$ | NNNN | NNNN | YYYN / YNNY |
| Pure Euler negative $\beta$ product at cost 2 (§3.7) | NNNN | NNNN | YYNY |
| Pure Euler products at cost 4, either sign (§3.7) | NNNN | NNNN | YYYY |
| Sparse departures (§3.8), exterior / cone | NNNN | NNNN | YYNY / YYYY |
| Excursions including flights (§§3.9–3.10), exterior / cone | NNNN | NNNN | YNNY / YYYN |
| Holds or fixed departures without flights (§3.10), exterior | NNNN | NNNN | YYNY |
| Replacing the prescription by an unspecified state | metric dependent | ???? | ???? |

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

The exclusion matters even for the simultaneous test. On a product $p^4/q^2=L^{-4}$, so the addition in radial-first mixed indices is $(C_s/4)H^{(3)}$. The summed coefficient $\alpha+\beta$ in the model becomes $\alpha+\beta-C_s/4$. Choosing $C_s=4(\alpha+\beta)-2wL^2$ restores the tuned residual while the original spectral and adapted curvature costs go to zero at fixed $\alpha,\beta$ as $L$ increases. This changes (9): the extra term is not measured by those costs and (1) no longer tests the new residual. The total integral on a variable-argument chord is still $-\infty$. No state is supplied; all four conditions for an unspecified state remain unknown.

### 3.5. Pure Euler: a sign barrier and a sharp affine mean

**Proposition (analytical).** Assume (2), $N\ge0$, $\alpha=0$ and $\beta\ne0$. Select the end $\ell\to+\infty$ for $\beta>0$ and $\ell\to-\infty$ for $\beta<0$, not necessarily the physical future. Either $p$ is constant or, for each fixed $\ell_0$,
$$
 \limsup_{s_E\to\infty}\frac1{s_E}
 \int_0^{s_E}\kappa(\ell_0+\operatorname{sgn}(\beta)\tau)\thinspace d\tau
 \le -\frac1{8\beta^2}.
 \tag{11}
$$
No slope, spectral or integrability bound is used. This is an upper mean in the normalization (10), not a claim of convergence of the mean. In particular an ordinary finite integral on that end suffices for rigidity. We give the [barrier argument](../../logs/20261230T060002Z.md#a-sign-barrier-for-the-pure-euler-jets) because the case where the coefficient of $\kappa$ vanishes cannot be treated by division.

**Orientation.** Let $\varepsilon_E=\operatorname{sgn}\beta$ for the physical coefficient in (11). Until the end of §3.10 use $q=\varepsilon_E q_{\rm phys}$ and $\ell=\varepsilon_E\ell_{\rm phys}$, with affine origins matched. For negative sign the jet transformation is $Q(\ell)=-Q_{\rm phys}(-\ell)$, $p_j(\ell)=(-1)^jp_{j,\rm phys}(-\ell)$ and both coefficients change sign. This negates $m,X,R,u,v,U,\lambda$ but preserves $N,\kappa,f,F,w_q$ and the bounds at corresponding arguments. It is not a spacetime isometry. The oriented Euler coefficient is $|\beta|$; sign conditions on $\beta$ always refer to the physical coefficient. At **positive oriented** $q$ the physical normal is spacelike for positive sign and timelike for negative sign: the product sign of §3.3 is $w=\varepsilon_E$, not the sign of oriented $q$.

Put $b_E=1/(8|\beta|)$; $H=p^2$, $U=pp'$, $w_q=qU/H$ as in §2. The increasing argument $q=Q$ has open interval image with $\int dq/H$ divergent at both ends. We have
$$
 m=U(1-w_q),\quad F=1-m/b_E,\quad N=2Fpp'',\quad
 (F^2)'=-(1-2w_q)N/b_E,\quad \dot w_q=m+X .
 \tag{12}
$$
Indeed $m'=(1-2w_q)pp''$. If $F>0$ throughout then $p$ is convex. Any nonzero tangent gives a positive linear lower support growing toward one end; the integral of its inverse square is finite there, even for a finite argument end. This forces constancy and also covers $\alpha=\beta=0$.

**Once $F\le0$, it cannot become positive to the right.** First, at every point with $F\le0$ we have $m\ge b_E$ and in fact $U>0$. Otherwise $U<0$, $w_q>1$, $q<0$. On the component $w_q>1$, $F^2$ is nondecreasing, so $F\le0$ persists to the left: an earlier zero forces zero further left. There is no interior left endpoint with $w_q=1$ since $m\ge b_E$. Integrating $(\log p)'=w_q/q<1/q$ back from $q_0$ gives $p(q)\ge p(q_0)|q/q_0|$, contradicting past affine divergence. Thus $U>0$ and $w_q<1$ at every nonpositive point.

Any later component of $F>0$ would start at an interior zero with $w_q\ge1/2$; otherwise (12) makes $F^2$ nonincreasing just to its right. At that zero $q>0$, $p'>0$. On the component $p''\ge0$, and
$$
 q w_q'=w_q(1-w_q)+q^2p''/p
$$
prevents crossing $1/2$ downwards. Now $F^2$ cannot decrease to zero, so the component reaches the upper end. The positive tangent again contradicts affine divergence.

**Mean.** For a nonconstant solution there is consequently a tail with $F\le0$, $p'>0$, $p''\le0$. For the last assertion use $N\ge0$ where $F<0$, continuity at its limit points, and $m'=0$ inside zero intervals: wherever $p''\ne0$ there, $w_q=1/2$ locally, hence $p\propto\sqrt q$ and $p''<0$. The upper end must be $+\infty$ since $p$ increases. On the part with $q>0$,
$$
 0<w_q<1,\qquad m=(H/q)w_q(1-w_q)\ge b_E .
$$
More generally let $m\ge\mu_E>0$ there. Then $H\ge4\mu_E q$ and $(q/H)^{\displaystyle\cdot}=1-2w_q$, so the affine mean of $w_q$ tends to $1/2$. Also $U\ge\mu_E/(1-w_q)$ and $-\kappa/2=U^2-\dot U\ge0$. On **$0<w_q<1$**, the tangent $16w_q-4$ to $(1-w_q)^{-2}$ at $1/2$ lies below the function and is at most 12. Thus even $\min(U^2,12\mu_E^2)$ dominates $\mu_E^2(16w_q-4)$. To control the endpoint term take a bounded primitive $A_E^*$ on **$U\ge\mu_E$** of $a_E^*(U)=\min(1,12\mu_E^2/U^2)$. Hence
$$
 -\kappa/2\ \ge\ a_E^*(U)(U^2-\dot U)
 \ \ge\ \mu_E^2[4+16(w_q-1/2)]-\frac{d}{d\ell}A_E^*(U).
$$
The two boundary terms from $q/H$ and $A_E^*$ are bounded. Averaging gives an upper mean $-8\mu_E^2$, proving (11) with $\mu_E=b_E$. Reflection preserves positive integration measure. The product $H=4b_E q$ on $(0,\infty)$ has $m=b_E$, $U=2b_E$, $F=N=0$, $\kappa=-8b_E^2$ identically. Here $L^2=2|\beta|$, **not** the mixed tuning of §3.3.

**First contact over proper images.** Minimize the cost $\sup_\ell\max(|\beta u|,|\beta v|)$ over nonconstant solutions with $Q(\mathbb R)\subsetneq\mathbb R$, not on each fixed interval. Bounded images are already excluded by the infinite oriented upper end. Restore $|\beta u|,|\beta v|\le c$. On the positive tail, if $m\ge\mu_E$ and $c\le8|\beta|\mu_E$, then
$$
 u=8m+4\dot w_q\le8\mu_E,\qquad \dot w_q\le2(\mu_E-m)\le0 .
 \tag{13}
$$
The mean of $w_q$ forces $w_q\downarrow1/2$ (allowing equality). Thus both $H/q$ and $w_q(1-w_q)$ are nondecreasing: $(H/q)'=H(2w_q-1)/q^2$. So $m$ is nondecreasing, and any $m>\mu_E$ would force a strictly negative upper bound for $\dot w_q$ forever. Thus $m=\mu_E$, $w_q=1/2$, $H=4\mu_E q$.

For $c\le1$ use $\mu_E=b_E$. At any zero of $F$ the upper bound on $u$ gives $X\le-b_E$, so $q\ne0$ and at positive $q$ we have $p''<0$. This excludes adjacent $F>0$ there. The nonpositive branch therefore fills the positive part of the image, and (13) applies starting anywhere in it. A finite positive lower endpoint contradicts divergence of $\int dq/(4b_E q)$ there; crossing zero contradicts positivity. The entire oriented image is $(0,\infty)$. Thus below 1 only constants are possible, and at 1 every nonconstant solution is the displayed product up to affine origin. It has $(u,v)=(8b_E,0)$, exactly cost 1. The equality is for the **profile on the sampled interval**, not for a unique spacetime domain.

### 3.6. Full argument: cost 3/2 and a smooth dominant-energy example

**Necessity.** If $Q$ is onto and $c<3/2$, at $q=0$ we have $X=0$ and $12m=u<12b_E$, so $F>0$. The barrier excludes any earlier $F\le0$. At a first zero to the right, $u<12b_E$ gives $X<0$, contrary to $p''\ge0$ from the positive-coupling side. Convexity now gives constancy. This argument uses the passage through zero that the cost-one product avoids.

**Pressure dictionary.** From here through §3.10 measure lengths in $\sqrt{8|\beta|}$, so $b_E=1$, $f=1$ and $|\beta|=1/8$. Mixed curvature and stress entries are in units $b_E$, contractions (10) in units $b_E^2$. For $q\ne0$ the oriented radial Ricci eigenvalue is $v$, the triple tangential one $u$. By (8) the positive-sign radial entries of $G,H^{(3)}$ are $-12m,(v-3u)^2/12=48m^2$ respectively. Subtracting tangential from radial entries in $E$ gives $(v-u)F$, so the positive-sign mixed residual entries are
$$
 d_r=6m(m-2),\qquad d_t=d_r-8X(1-m).
 \tag{14}
$$
For **physical $\beta<0$** put $q_{\rm phys}=-q$ and $p_{\rm phys}(q_{\rm phys})=p(-q_{\rm phys})$. The Ricci entries reverse, the quadratic entries do not, and the coefficient changes sign. Thus physical residual entries are $-d_r,-d_t$ and the radial direction switches causal type. This transports the null sign, **not** the WEC. At $q=0$ use (9) and the full tensor, not a diagonalization assumption.

**Attainment on all Minkowski coordinates.** Here is a family realizing the [full-axis threshold](../../logs/20261230T060002Z.md#a-sharp-full-argument-threshold-and-a-smooth-dec-chart). Set $p(0)=1$. For $q=-t_E<0$ prescribe
$$
 p'(-t_E)=(1+z_E)^{-2},\qquad z_E=2t_E\exp[-1/(8t_E)] .
$$
Since $1+z_E\ge3/4+2t_E$, the integral of the slope is at most $2/3$, hence $1/3\le p\le1$. The jets match $1+q$ to every order at zero. Moreover
$$
 0<t_E p''/p'=\frac{2z_E(1+1/(8t_E))}{1+z_E}<2
$$
because $z_E/(8t_E)<1$. Thus $m'>0$, $0<m<1$ and $-2m<X<0$ (use $m=U+t_E(p')^2$). Consequently $N\ge0$, $|u|,|v|\le12$ and $0<R\le48$.

For $q\ge0$ use any smooth probability density supported in $[5/4,4/3]$ and positive inside, for example normalize $\exp[-1/((a_E-5/4)(4/3-a_E))]$ there and set zero elsewhere. With expectation over $a_E$, set
$$
 H=(1+q)^2-\mathbb E[(q-a_E)_+^2],\qquad
 U=1+q-\mathbb E[(q-a_E)_+],\qquad p=\sqrt H .
$$
This is a smoothing integral, not a state average. Twice differentiating $H$ gives $2(1-P_a)$ with $P_a=\Pr(a_E<q)$ smooth, so all joins are smooth. Through $5/4$ we have $p=1+q$, $m=1$, $F=X=0$, $u=v=12$, $R=48$.

* On $[5/4,4/3]$ write $I_a=\mathbb E[(q-a_E)_+]$ and $J_a=-pp''=U^2/H-1+P_a$. We have $I_a\le P_a/12$, $\mathbb E[(q-a_E)_+^2]\le I_a/12$, hence $U^2\le H\le(1+q)^2$ by expansion. Thus $25P_a/27\le J_a\le P_a$, using $2I_a/(1+q)\le2P_a/27$. Since $9/4\le U\le7/3$ and $(9/4)^2\le H\le(7/3)^2$, $1/2<w_q<1$. Then $0\le m'=(2w_q-1)J_a\le P_a$, $1\le m\le1+P_a/12$ and $F\le0$, $N\ge0$. Substitution of $X=-qJ_a$ gives $u=12m-4qJ_a\le12$, $-4\le v\le u$ and $0<R=48m-24qJ_a\le48$.
* For $q\ge4/3$ put $C_a=1+\mathbb E a_E$, $D_a=\mathbb E a_E^2-1>0$. Then $U=C_a$, $H=2C_a q-D_a$, $m=C_a-qC_a^2/H\uparrow C_a/2\le7/6$ and $X=m-C_a<0$. Thus $N\ge0$, $u=16m-4C_a\le4C_a$, $-4\le v=12(2m-C_a)\le u$, $0<R=24(3m-C_a)\le28$.

The proved maxima are **$c=3/2$ and $R=48$**, and $\inf F=1-C_a/2<0$ is not attained. No uniqueness at this full-axis cost is asserted. For physical positive sign on $q>0$ the radial direction is spacelike and $d_t\le d_r<0$: density $-d_t$ dominates all pressures $d_r,d_t,d_t$. On $q<0$ the radial direction is timelike and
$$
 0\le d_t-d_r\le16m(1-m)\le12m(2-m)=-2d_r .
$$
Again DEC holds. At zero the matched jets give $E=-6g$, as on the plateau, where SEC fails. In the reflected example $E=+6g$ there, excluding WEC and DEC. It passes SEC: NEC holds, and the density plus the sum of pressures is $d_r-3d_t>0$ on oriented $q>0$, $-d_r-d_t\ge0$ on oriented $q<0$. Extend by continuity. For either sign a negative $\kappa$ on the linear tail defeats all four tests for $G$ and $T^Q$ by (10).

**Geometry and rates.** The full chart is globally hyperbolic with achronal null lines by conformality. Constant-argument lines are complete; the others cover $\mathbb R$ in argument, with both affine integrals divergent by bounded $H$ on the negative side and linear $H$ on the positive tail. Thus §3.3 excludes a connected proper $C^2$ extension. In fact every geodesic is complete: for affine velocity $V$ and $s_g=g(V,V)$ the connection in §3.3 gives conserved bivector $x\wedge V/H$. Its signed square $J_g$ gives

$$
 J_g=\frac{q_{\rm phys}\eta(V,V)-\eta(x,V)^2}{H^2},\qquad
 \left(\frac{dq_{\rm phys}}{d\tau}\right)^2
 =4\bigl(s_g q_{\rm phys}H-J_g H^2\bigr).
$$

Since $H=O(1+|q_{\rm phys}|)$ for either sign, the right side grows at most quadratically. On a finite affine interval $q_{\rm phys}$ stays bounded, so the system for $x,V/H$ in §3.3 has bounded linear coefficients and continues. Cutting a variable chord at finite argument instead gives a finite affine end.

Here $\kappa=-2C_a^2$ on the linear tail; $p''=O(|q|^{-3})$ at $-\infty$ makes the other tail integral finite. Thus on a variable-argument chord the total integral diverges to $-\infty$, although the selected-end mean is finite. At oriented $q=4/3$ we have $R'=72C_a^2D_a/H^2$. For $\beta>0$ take coordinate time zero and spatial radius $\sqrt{4/3}$; for $\beta<0$ take **spatial origin and time $\pm\sqrt{4/3}$**, since $q_{\rm phys}=-4/3$. The only nonzero Cartesian derivative is respectively spatial (along the radius) or temporal. In either case the unsigned relative gradient is

$$
 \sqrt{|\beta|}\,\frac{\|\nabla R_{\rm phys}\|}{|R_{\rm phys}|}
 =2\sqrt{|\beta|qH}\,\frac{R'}{R}
 =\frac{144\sqrt{|\beta|q}\,C_a^2D_a}{H^{3/2}R}>0.4
$$

by $C_a\ge9/4$, $D_a\ge9/16$, $H\le(7/3)^2$ and $R\le28$. Even the first derivative fails the $10^{-2}$ test. The plateau alone costs $\sqrt{24}/2$ in the component test (constant sectional curvature of magnitude 4). On all Euler equality products $H=4m q$, curvature is parallel but the adapted component cost is $\sqrt{12}\,m/2$. Neither construction meets simultaneous small amplitude and slow variation.

**Source limits.** For positive sign, $n_s$ scalars alone give $\beta=n_s\ell_P^2/(360\pi)$; cancel their box coefficient with $\zeta=n_s/(34560\pi^2)$ in §3.4. The plateau has $R=6/\beta$, so even $|R|\ell_P^2<1$ requires $n_s\ge6786$; increasing the count does not lower $c$. In the corresponding [Track B v8 split](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L45-L51) the assigned field term is $Q_q=-\beta H^{(1)}/6-\beta H^{(3)}$, $Q_{\rm grav}=\beta H^{(1)}/6$, $\mathcal T=E+Q_q=G-Q_{\rm grav}$. Thus
$$
 \mathcal T_{kk}=f_{\rm shift}\kappa-\beta\ddot R/3,\qquad f_{\rm shift}=1+\beta R/3 .
$$
On the linear tail $R=12C_a+O(q^{-1})$ with rational remainder; applying $H D$ twice still gives $O(q^{-1})$ for its second affine derivative. The limiting contractions of $E,\mathcal T,Q_q,Q_{\rm grav}$ are $-2C_a^2$ times $1-C_a/2,1+C_a/2,C_a,-C_a/2$, respectively. Thus $\mathcal T,Q_q$ fail all four tests and integrate to $-\infty$ there. The finite term also fails all four, but on **$q<0$**: $R,\kappa>0$ there and $\dot R=0$ at both boundaries (as a limit at $-\infty$). The explicit slope has a power expansion in $1/|q|$ starting at $1/(4q^2)$, so $R=O(|q|^{-2})$, $\dot R,\kappa=O(|q|^{-3})$. Consequently, integrating from $q=-\infty$ to zero,

$$
 \int Q_{{\rm grav},kk}\,d\ell
 =\frac{\beta}{3}\int(\ddot R-R\kappa)\,d\ell
 =-\frac{\beta}{3}\int R\kappa\,d\ell<0 .
$$

This finite negative integral implies pointwise failure somewhere. The split does not construct a state.

**Regularity of a scalar realization ($\beta>0$).** No finite canonical multiplet with positive kinetic metric and regular, locally Lipschitz radial evolution can realize this residual. On the open plateau all null contractions vanish. They are sums of squares, and null vectors span, so the fields are constant at critical data. On adjacent positive-$q$ slices the tangential null vectors still saturate and span each Lorentzian slice. The fields are therefore radial there. At $q=5/4$ the radial principal coefficient $4qH$ is nonzero, so ODE uniqueness continues the constant data, contradicting $N>0$ just inside the transition.

With a **continuous but non-Lipschitz force**, one canonical scalar does work. Use §3.4 with $\phi(0)=0$, $\phi'=\sqrt N/p$ and $\mathcal V(\phi(q))=-A_E-2qN$. By the strict signs above $N>0$ off $[0,5/4]$. This plateau maps to one field value with $\mathcal V(0)=6$; the two moving parts have disjoint field images. At distance $r_0$ from either join let $M_0$ bound $|N''|$ within $2r_0$ of the join, taking the supremum. Then $|N'|\le M_0r_0$. For $M_0>0$ a Taylor step $-N'/M_0$ stays inside, so nonnegativity gives $|N'|^2\le2M_0N$. Since $M_0\to0$, $(\sqrt N)'\to0$ from the moving side. Thus $\phi$ is $C^2$. Off the plateau conservation gives

$$
 \mathcal V_{,\phi}=\Box\phi=4qH\phi''+8(H-qU)\phi'.
$$

Both limits are zero at the joins. Continuity and the mean value theorem in field space give a $C^1$ potential there, and the equation holds also on the plateau. As $t_E=-q\to\infty$, $p\to p_->0$ and the slope expansion gives $\phi'\sim t_E^{-3/2}/\sqrt{p_-}$, $\phi''=O(t_E^{-5/2})$. Both $\mathcal V$ and $\Box\phi$ tend to zero, so extension by zero below the finite lower field limit is $C^1$. At $+\infty$, $q\phi'\to\sqrt{(C_a/2-1)/2}>0$; there is no finite upper limit. The force cannot be locally Lipschitz at zero by the preceding uniqueness argument. This realizes only $E$, not $T^Q$, and gives no well-posedness claim.

### 3.7. Signed pressure tests and a sharper mean

**Proposition (analytical).** Keep (8)–(10), $\alpha=0$, $\beta\ne0$, one single-valued profile and one unbroken variable-argument chord complete both ways in the chart. Impose the indicated condition on the full residual at its events. Each row forces constancy if $Q$ is onto, without a spectral bound. For nonconstant solutions the minima are over **all proper images**; the upper bounds on the mean in (11) require **no** amplitude ceiling.

| Physical sign and residual condition | Minimum cost | Oriented profile at minimum in §3.6 units | Sharp upper mean in (10) |
|---|---|---|---|
| $\beta<0$, WEC | 2 | $H=8q$ | $-1/(2\beta^2)$ |
| $\beta<0$, DEC | 4 | $H=16q$ | $-2/\beta^2$ |
| $\beta>0$, SEC | 4 | $H=16q$ | $-2/\beta^2$ |

**Branches.** Each condition implies the null sign. At $F=0$ we have $m=1$ and $N=2Fpp''=0$, removing the dyad even on the cone. The physical tensor is $+6g$ for negative sign, violating WEC, and $-6g$ for positive sign, violating SEC. By continuity and §3.5 a nonconstant solution has $F<0$ **everywhere**. Then $p'>0$ and $p''\le0$. A positive concave function lies below its positive-slope tangent, so cannot extend to $q=-\infty$.

On the positive part of the oriented image, for **negative** sign the physical radial direction is timelike. With density $\rho_E$ and common pressure $P_E$, (14) gives
$$
 \rho_E=d_r=6m(m-2),\qquad P_E=-d_t=-\rho_E+8X(1-m).
 \tag{15}
$$
Since $m>1$, WEC forces $m\ge2$. Thus (11)'s argument gives upper mean $-32$ in these units. If $c\le2$, (13) applies with $\mu_E=2$ throughout the positive part, forcing $H=8q$.

**The common pressure inequality.** Negative-sign DEC adds $P_E\le\rho_E$, i.e. $d_r+d_t\ge0$. For **positive** sign the radial direction is spacelike, with density $-d_t$ and pressures $d_r,d_t,d_t$. Here SEC adds exactly $d_r+d_t\ge0$ to the null inequality $d_r\ge d_t$. Together they imply $d_r\ge0$, hence again $m\ge2$. It is the pressure inequality that agrees, not WEC under reflection. In either case $12m(m-2)\ge-8X(m-1)$, so
$$
 \dot w_q=m+X\ge\frac{m(4-m)}{2(m-1)},\qquad
 8c\ge u=8m+4\dot w_q\ge\frac{6m^2}{m-1}.
$$
The last function increases strictly for $m>2$. If $c\le4$ then $m\le4$, so $w_q$ is nondecreasing and its affine mean forces $w_q\le1/2$. Now $m'=(1-2w_q)pp''\le0$. Any value below 4 keeps $\dot w_q$ bounded below by a positive constant thereafter, impossible. Thus $m=4$ and $\dot w_q=0$ by the upper and lower bounds. The mean gives $w_q=1/2$, so $H=16q$.

**Sharp mean without the ceiling.** For the two cost-four rows take the positive oriented tail. Put $B_E=-\kappa/2=U^2-\dot U=(U/w_q)(m-\dot w_q)\ge0$. The lower bound for $\dot w_q$ exceeds or equals $2(4-m)/3$ by $(m-4)^2/[6(m-1)]$; also $-\dot w_q\le m/2$. Since $0<w_q<1$,

$$
 U=\frac{m}{1-w_q}\ge4w_qm\ge16w_q-6w_q\dot w_q .
$$

Squaring via $(U-8)^2\ge0$ gives

$$
 U^2\ge16U-64\ge256w_q-64-96w_q\dot w_q=:L_w .
\tag{16}
$$

We cannot discard an unbounded endpoint $U$. On $U\ge2$ use $a_c(U)=\min(1,10000/U^2)$ with bounded primitive $A_c(U)=\int_2^U a_c(r)\,dr$. Then

$$
 B_E+\frac{d}{d\ell}A_c(U)=a_c U^2+(1-a_c)B_E\ge L_w .
$$

Through $U=100$ this is (16). Above 100 the first term supplies 10000. For $100<U<200$, $L_w\le192+96\cdot100<10000$ since $-\dot w_q\le U/2$. For $U\ge200$ only 192 is needed if $\dot w_q\ge0$; otherwise the second term supplies at least $(3/4)(U/w_q)(-\dot w_q)\ge96w_q(-\dot w_q)$. On any such tail segment, writing $\Delta$ for final minus initial, integrate using $(q/H)^{\displaystyle\cdot}=1-2w_q$:

$$
 \int B_E\thinspace d\ell\ge64\thinspace\Delta\ell
 -128\thinspace\Delta(q/H)-48\thinspace\Delta(w_q^2)-\Delta A_c(U).
\tag{17}
$$

All three errors are bounded since $0<q/H\le1/8$. A fixed initial segment does not affect the mean. Thus the upper mean is at most $-128$ in these units, or $-128 b_E^2=-2/\beta^2$ in (10), with **positive** measure on either selected end. Mean equality is a different question from first spectral contact (§3.8).

**Attainment.** In each row positivity and affine divergence at the lower end force the entire oriented image $(0,\infty)$ at minimum cost. Take a timelike cone for negative sign or the spacelike exterior for positive sign, $H=4m q$ with $m=2$ or 4 as indicated. These are the complete products of §3.3, now with $u_{\rm phys}=8\varepsilon_E m$, $v_{\rm phys}=0$, $F=1-m$, $\kappa=-8m^2$, attaining the stated costs and means. For negative sign the pairs $(\rho_E,P_E)$ at $m=1,2,4$ are $(-6,6),(0,16),(48,48)$: SEC throughout but DEC only at four. For positive sign $m=4$ gives $(d_r,d_t)=(48,-48)$, passing all four tests, unlike $E=-6g$ at cost one. In each case $G,T^Q$ fail all four by (10).

For the open static stiff product ($\beta<0$, $m=4$), set the spatial curvature sign to $-1$, pressure-to-density ratio to one and rescaled coupling to $|\beta|$ in Li–Wu–Yu [14, (2.7), (2.11)–(2.15)]. The radius squared is $|\beta|/2$ and the density on the **right side of the normalized Friedmann equation** is $6/|\beta|$, i.e. $1/16$ and $48$ respectively in §3.6 units. Below (2.3) they define stress with prefactor $-1/\sqrt{-g}$ in the inverse-metric variation, versus $-2/\sqrt{-g}$ in §3.4 before conversion. This compares equation sources, not densities derived from the same unconverted matter action. Neither stability nor a free-field prescription transfers.

The [open-slice estimates](../../logs/20261229T120003Z.md#sharp-gaps-on-complete-open-slices) use a different clock: with $\chi=\tfrac12\log q$ in the scaled units, $|d\ell|=2(q/H)|d\chi|$, twice the open FRW photon measure $(q/H)|d\chi|$. The latter contraction and mean are four times ours.

### 3.8. What saturation forces, and what it does not

Keep **either cost-four pressure hypothesis** of §3.7 on a nonconstant solution, not the cost ceiling. Start at $\ell=0$ anywhere on the positive oriented tail of the variable-argument chord. Write $\langle\cdot\rangle_S$ for averaging with positive measure $d\ell/S$ on $[0,S]$. Work along any sequence $S\to\infty$. Here convergence in measure means that the fraction of this interval outside each fixed tolerance tends to zero; all mean norms use the same probability measure.

**Concentration.** Suppose $\langle\kappa\rangle_S\to-128$, or equivalently $\langle B_E\rangle_S\to64$. Then $B_E\to64$ in mean absolute error and $(m,X,u,v,R)\to(4,-4,32,0,96)$ in mean square. In particular the assertion applies on a subsequence attaining the sharp upper mean, without presuming that the mean exists on the whole end.

Indeed the nonnegative gap $B_E+\dot A_c-L_w$ has vanishing mean by the bounded errors in (17). It is at least 208 for $U>100$ by the two estimates above (for $U\ge200$ the margin is at least $10000-192$). For $U\le100$ the gap equals

$$
 (U-8)^2+16U(1-2w_q)^2+16w_q\bigl[4(m-4)+6\dot w_q\bigr].
$$

The bracket is at least $(m-4)^2/(m-1)$ by the pressure inequality. Discarding the high set of vanishing fraction gives $U\to8$, $w_q\to1/2$ in measure, hence $m\to4$. Restricting to $w_q>1/4$ gives convergence of the bracket to zero in measure, so $\dot w_q\to0$. Consequently $\lambda=w_q/U\to1/16$ and $B_E=(m-\dot w_q)/\lambda\to64$ in measure. Since $B_E\ge0$, truncation at 64 and convergence of its mean give mean absolute convergence: the mean shortfall tends to zero by boundedness, hence so does the mean excess.

**A one-sided endpoint estimate.** Define $P_c(t_c)=-(1-t_c)^2(1+2t_c)/6$ on $[0,1]$, so $P_c'(t_c)=t_c(1-t_c)$. Put $Z_c=P_c(w_q)/\lambda\le0$. Then

$$
 W_c:=\frac{(1-w_q)^2(1+2w_q^2)}{6\lambda^2}
 =w_q(1-w_q)B_E+\dot Z_c .
 \tag{18}
$$

Indeed the right side is $m^2-P_c(w_q)(1-2w_q)/\lambda^2$ since $m=w_q(1-w_q)/\lambda$. Thus $\langle W_c\rangle_S\le\langle B_E\rangle_S/4-Z_c(0)/S$. Now $W_c\to16$ in measure, and this upper bound tends to 16, so the same truncation proves mean absolute convergence. The key bounded multiplier is

$$
 m^2=\frac{6w_q^2}{1+2w_q^2}\cdot W_c .
$$

It tends to one in measure, whence $m^2\to16$ in mean absolute error and $m\to4$ in mean square. Also $|\dot w_q|\le m$ by §3.7 and $X\le0$. Truncating $\dot w_q^2$ at 16 costs at most the mean absolute error of $m^2$; the bounded part tends to zero in mean. Thus $X=\dot w_q-m$ and $(u,v,R)=(8m+4\dot w_q,12\dot w_q,24(m+\dot w_q))$ have the asserted mean-square limits.

**Which slope moments transfer?** This corrects the [preliminary primitive calculation](../../logs/20261231T120002Z.md#pressure-tails-without-a-curvature-ceiling): $U=w_q/\lambda$, **not** $(1-w_q)/\lambda$. The multiplier from $W_c$ to $U^2$ is unbounded near $w_q=1$. On saturating durations, for $0<\gamma_p\le2$,
$$
 \big\langle |U^{\gamma_p}-8^{\gamma_p}|\big\rangle_S\longrightarrow0
 \quad\Longleftrightarrow\quad
 \begin{cases}
 \text{no further condition},&0<\gamma_p<1,\\
 \log U(S)=o(S),&\gamma_p=1,\\
 U(S)^{\gamma_p-1}=o(S),&1<\gamma_p\le2 .
 \end{cases}
$$
Indeed let $\mathcal A_{\gamma_p}(U)=U^{\gamma_p-1}/(\gamma_p-1)$ except at one, where it is $\log U$. Since $\dot U=U^2-B_E$,
$$
 \langle U^{\gamma_p}\rangle_S
 =\langle B_E U^{\gamma_p-2}\rangle_S+
 \frac{\mathcal A_{\gamma_p}(U(S))-\mathcal A_{\gamma_p}(U(0))}{S}.
 \tag{19}
$$
The multiplier of $B_E$ is bounded since $U\ge2$ and tends to $8^{\gamma_p-2}$ in measure. Subtracting $64U^{\gamma_p-2}$ inside the first mean costs $o(1)$, so that mean tends to $8^{\gamma_p}$. Truncating $U^{\gamma_p}$ at its limit in measure proves the equivalence. At power two this is equivalent to mean-square convergence of $U$ to 8 by $(U-8)^2\le |U^2-64|$ and Cauchy–Schwarz. Conversely, even without assuming saturation, that mean-square convergence implies saturation by (19), $U(S)>0$ and (17).

For saturation along **all** durations the square condition follows: for any fixed $\delta>0$ some $s'\in[S,(1+\delta)S]$ has $U(s')\le9$ by convergence in measure at the later duration. Then $\dot U\ge-B_E$ gives $U(S)\le9+\int_S^{(1+\delta)S} B_E\thinspace d\ell=9+64\delta S+o(S)$. Let $\delta$ decrease to zero after taking the upper limit. A uniform spectral bound also suffices by (7c), even on subsequences. Without either control §3.9 shows why observing just before the return is different.

**Tensor limits.** Products of the mean-square convergent quantities converge in mean absolute error by Cauchy–Schwarz. In radial, tangential order, (14) gives $(48,-48)$ for the oriented residual, and $(v-R/2,u-R/2)$ gives $(-48,-16)$ for the oriented Einstein tensor. The net Euler term thus tends to $(-96,32)$. Multiply all three pairs and the linear Ricci limits by $\varepsilon_E$ for physical entries, interchanging the causal role of the normal on reflection. Both $3u^2+v^2$ and the conformally flat curvature square $2(3u^2+v^2)-R^2/3$ tend to 3072 in mean absolute error. These conclusions concern algebraic entries, not arbitrary boosts, the separately assigned Hessian term, or the residual contraction in a varying affine frame.

**Moving projections.** In (10) the residual and the negative of the model contraction are
$$
 T=E_{kk}=2(m-1)B_E,\qquad -T^Q_{kk}=2mB_E.
$$
They tend in measure to 384 and 512 respectively. For either, **powers through $2/3$ converge in mean absolute error**, even on saturating subsequences. Indeed $(m-1)^{2/3}\to3^{2/3}$ in $L^3$ and $B_E^{2/3}\to64^{2/3}$ in $L^{3/2}$ by $|x^{2/3}-y^{2/3}|\le |x-y|^{2/3}$ for nonnegative arguments. Apply Hölder to the product, likewise with $m$ replacing $m-1$; smaller positive powers follow by the same power inequality and Jensen. This does not give convergence of $\langle T\rangle_S$, only $\liminf\langle T\rangle_S\ge384$ by truncation. In contrast, $|\kappa|=2B_E$ converges in mean absolute error. All three power thresholds are sharp (§3.9).

**Sparse departures.** The [following construction](../../logs/20261231T110003Z.md#sparse-departures-from-the-stiff-product) separates mean saturation from pointwise convergence and from equality in the pressure inequality. For a union $\mathcal D$ of occupied intervals in $[0,\infty)$ with arbitrarily long intervals and gaps, fix $h_b\ge1$ and set on the whole affine line

$$
 k_h(t_b)=\frac{\operatorname{sech}^2(t_b/h_b)}{2h_b},\qquad
 d_b=\tfrac14 k_h*\mathbf1_{\mathcal D},\qquad
 \lambda=(1-d_b)/16 .
$$

This unit-mass kernel gives $0<d_b<1/4$, $|\dot d_b|\le2d_b/h_b$, $|\ddot d_b|\le4d_b/h_b^2$ by differentiation; the bounds also hold with $d_b$ on the right replaced by $1/4-d_b$ by convolving the complement. Set $q(0)=1$, $\dot{\log q}=1/\lambda$, $H=q/\lambda$. Since $3/64<\lambda<1/16$, the argument covers $(0,\infty)$ with both affine ends infinite. The smooth inverse defines a single profile $p=\sqrt H$. Differentiation yields

$$
 w_q=\frac{1-\dot\lambda}{2},\qquad
 U=\frac{w_q}{\lambda},\qquad m=\frac{1-\dot\lambda^2}{4\lambda},\qquad X=\dot w_q-m .
$$

In particular $\dot\lambda^2\le d_b^2/64$, $4+3d_b<m\le4/(1-d_b)$, $|\dot w_q|\le\min(d_b,1/4-d_b)/8$. Hence $X<0$, $\kappa=2X/\lambda<-128$ and $\dot w_q>m(4-m)/(2(m-1))$. The sign and pressure tests are strict in the variable direction. The gap $16/3-4/(1-d_b)=16(1/4-d_b)/(3(1-d_b))$ dominates $|\dot w_q|$. Thus $u/8=m+\dot w_q/2<16/3$, $|v|/8\le3/64$ and $|R|<128$. Centers of long occupied intervals approach $d_b=1/4$ with both derivatives vanishing, by the kernel tails. The exact spectral and scalar suprema are therefore **$16/3$ and 128**, $f=1$, $\inf F=-13/3$ (unattained).

**Which means occur?** With $U=(1-\dot\lambda)/(2\lambda)$, the identity $\kappa=2\dot U-2U^2$ gives

$$
 -\kappa= \frac{1+\dot\lambda^2}{2\lambda^2}
 +\frac{d}{d\ell}\left(\frac{\dot\lambda}{\lambda}\right).
$$

The boundary quantity is bounded. The first term exceeds 128 by $128(2d_b-d_b^2+\dot\lambda^2)/(1-d_b)^2$, between $128d_b$ and $512d_b$. The integral of $d_b$ on $[0,S]$ differs from $|\mathcal D\cap[0,S]|/4$ by at most $\int |t_b|k_h(t_b)\thinspace dt_b/2$: translating the averaging interval changes at most twice the translation length in measure. Thus saturation along any durations is equivalent **in this family** to occupied fraction tending to zero along them. A sharp upper mean requires zero lower density; convergence to the sharp mean requires zero upper density.

On a block of constant indicator $i=0,1$, the errors in $d_b$ from $i/4$ and in its first two derivatives from zero decay as $O(\exp(-2a_b/h_b))$ at distance $a_b$ from the nearer edge. Thus replacing $\kappa$ by $-128/(1-i/4)^2$ costs bounded integral error per block at fixed dilation. For $o(S)$ switches this gives

$$
 \langle\kappa\rangle_S=-128-\frac{896}{9}\frac{|\mathcal D\cap[0,S]|}{S}+o(1).
$$

* For the union of $[j^3,j^3+j]$, integers $j\ge2$, the occupied fraction vanishes. The mean converges to $-128$, but occupied and gap centers approach different scalar curvatures, 128 and 96 in oriented units.
* For alternating occupied and empty blocks of lengths $2^{2^j}$, $j=1,2,\ldots$, starting at zero, each dominates all its predecessors. By continuity the subsequential means fill exactly $[-2048/9,-128]$. In either example the variable-chord total integral diverges negatively; the physical exterior also admits zero-contraction constant-argument lines.

**Geometry and stress of both schedules.** Take the entire exterior for $\beta>0$ or one entire timelike cone for $\beta<0$. The metrics are respectively $\lambda(d\chi^2+g_{\mathrm{dS}_3})$ and $\lambda(-d\chi^2+g_{\mathbb H^3})$ with unit factors. The unscaled products have Cauchy slices at constant de Sitter time or constant $\chi$: on bounded time intervals causal spatial speeds are bounded in a complete reference spatial metric. Conformal rescaling preserves this property and the chart argument gives achronality. Along each geodesic, $\lambda$ times the projected factor velocity is parallel in the factor metric by the warped metric equations. Its constant signed norm and the conserved full norm bound the normal speed since $\lambda$ stays between positive constants. The factor geodesic runs at parameter rate $1/\lambda$, also bounded. Both factors are complete, so all geodesics continue and §3.3 excludes a proper connected $C^2$ extension. A cut at finite positive argument loses an affine end and extends back into this geometry.

Here $d_r>0$, $d_t=-2m^2-4m+8\dot w_q(m-1)<0$, $d_r+d_t>0$. Thus in NEC/WEC/DEC/SEC order the residual is **YYNY** outside (radial pressure exceeds density) and **YYYY** inside. Both $G,T^Q$ are **NNNN** by (10). A canonical residual scalar exists: set $dr_\perp=\sqrt\lambda\thinspace d\chi$, $d\phi/dr_\perp=\sqrt{d_r-d_t}$ and $\mathcal V=\mp(d_r+d_t)/2$ (minus outside, plus inside). The derivative is bounded and bounded away from zero, so $r_\perp,\phi$ range over the whole line. Substitution gives the stated physical entries and conservation supplies the scalar equation. Neither this realization nor a trace match realizes the prescribed field tensor.

For positive sign the compensated scalar assignment of §3.6 gives $\sup|R_{\rm phys}|\ell_P^2=5760\pi/n_s$, requiring $n_s\ge18096$ for a supremum strictly below one; negative sign is not supplied by those fields. The spectral cost alone excludes the joint test, however slow the transitions. In adapted frames, normal differentiation is $2\sqrt\lambda\thinspace d/d\ell$. The $j$th affine derivatives of $d_b$ are uniformly $O(h_b^{-j})$ by integrability of the corresponding kernel derivatives. The curvature entries depend algebraically on $m,X$; the only frame mixing relevant to their tangential derivatives is the normal projection of the slice connection, proportional to $d\log\sqrt\lambda/dr_\perp=O(h_b^{-1})$ by the warped metric. Thus first and second curvature derivatives are $O(h_b^{-1})$ and $O(h_b^{-2})$, while $|R|$ stays bounded below. This slows variation without reducing amplitude and is not uniform over boosts. No general classification of pressure-equality cycles or of their separate finite counterterms, no stability statement and no state construction are used here.

**Separate allocation on the sparse exterior.** For the positive compensated scalar split of §3.6, $Q_{\rm grav}=H^{(1)}/48$ is **YYNY**, whereas $Q_q,\mathcal T$ are **NNNN**. Here are bounds to include the Hessian in that test. The third and fourth kernel derivatives divided by the kernel, after multiplying by the corresponding powers of $h_b$, are $16x-24x^3$ and $16-120x^2+120x^4$ for $x=\tanh(t_b/h_b)$, bounded in modulus by 8 and 16. With the complement estimate, $|\lambda^{(j)}|\le2^j/128$ for affine derivatives of orders 1–4. Differentiating $4\lambda m=1-\dot\lambda^2$ twice gives $|\dot m|<1.8$, $|\ddot m|<4.8$; hence $|\dot R|<45$, $|\ddot R|<117$ from $R=24(m-\ddot\lambda/2)$. The mixed radial and slice Hessian entries $4\lambda\ddot R+2\dot\lambda\dot R$ and $2\dot\lambda\dot R$ have magnitudes below 31 and 2. By (8) the slice entry of $48Q_{\rm grav}$ is $-R^2/6+2Rv/3$ minus twice the radial and four times the slice Hessian; the sum of radial and slice entries is $R^2/3-4Rv/3$ minus twice the radial and ten times the slice Hessian. With $96<R<128$, $|v|\le3/16$ the former is negative and the latter positive. Thus radial pressure exceeds positive density, and subtracting this tensor from $T^Q,G$ preserves their negative null tests. This is not an all-phase test on a pressure-equality cycle.

### 3.9. Smooth flights and returns: sharpness without a ceiling

Keep the hypotheses, units and averaging convention of §3.8. We construct profiles on the **whole** oriented interval $(0,\infty)$, using the same excursion with different product waits. One schedule has saturating samples but $\langle U\rangle_S\to\infty$ on those samples. Others saturate for **all** durations but give any prescribed closed interval in $[384,+\infty]$ as the cluster set of $\langle T\rangle_S$, including a singleton. The mechanism is that a linear flight has zero total contraction, whereas recovering the initial profile slope costs much more in the moving residual projection than in the total.

**One excursion.** Start on the exact product $(w_q,m)=(1/2,4)$, with $(B_E,T)=(64,384)$. Use a smooth control $0\le a_f\le1$:
$$
 X=-a_f\frac{3m(m-2)}{2(m-1)},\qquad
 \dot w_q=m+X,\quad
 \dot m=(2w_q-1)B_E,\quad
 \lambda=\frac{c_w}{m},\quad c_w=w_q(1-w_q),\quad B_E=-X/\lambda .
 \tag{20}
$$
This parametrizes exactly the allowed $X$ for $m>2$ under §3.7. Differentiating gives $\dot\lambda=1-2w_q$. Only $0<w_q<1$, $m>2$ will be used.

1. Depart from $a_f=1$ by decreasing smoothly to zero over a fixed short affine time $h_f$. Use the square of a smooth nonnegative step flat at both ends, strictly decreasing inside (for instance, square the normalized remaining integral of $\exp[-1/(\tau_f(1-\tau_f))]$ on the unit interval). Write $I_f(\tau_f)=\int_0^{\tau_f}(1-a_f)\,d\tau_f$ in rescaled ramp time. The smooth system on a compact neighborhood of the product gives uniformly $w_q=1/2+4h_f I_f+O(h_f^2)$, $B_E=64a_f+O(h_f)$ by one integration and substitution. Thus the exit has $w_o>1/2$ and
   $$
   m_o=4+512h_f^2\int_0^1 a_f I_f\thinspace d\tau_f+O(h_f^3)>4 .
   $$
   The integral is strictly positive. Fix this ramp once, independently of the cutoff below.
2. Fly at $a_f=0$ to $w_q=1-\delta_f$ for small $\delta_f>0$. Here $m=m_o$, $\dot w_q=m_o$, $X=B_E=T=0$. In bounded affine time the terminal slope reaches $m_o/\delta_f$, with
   $$
   \int_{\rm flight} U\thinspace d\ell=\log\frac{1-w_o}{\delta_f}.
   $$
   This large slope is not a curvature divergence on the flight.
3. Reverse the step from zero to one over time $\delta_f^2$. While $\delta_f/2\le1-w_q\le2\delta_f$ and $m$ stays in a fixed compact neighborhood of $m_o$ in $(4,\infty)$, $\dot w_q=O(1)$ and $B_E,\dot m,T=O(\delta_f^{-1})$. Integration precludes a first exit for small $\delta_f$. Thus $1-w_i=\delta_f+O(\delta_f^2)$, $m_i=m_o+O(\delta_f)$ at entry to the return; both integrated contractions on this ramp are $O(\delta_f)$.
4. Continue at $a_f=1$. By (20)
   $$
   J_f=m(m-2)\lambda^3=\frac{(m-2)c_w^3}{m^2}
   \quad\text{is constant},\qquad
   -\dot w_q=\frac{m(m-4)}{2(m-1)} .
   $$
   Indeed the logarithmic derivative of $m(m-2)$ is $-3\dot\lambda/\lambda$. Until $w_q=1/2$, $m$ increases from $m_i$, bounded by $1/(64J_f)$, and $-\dot w_q$ stays bounded below by a positive constant independent of $\delta_f$. Thus the solution reaches half slope in bounded time, at a maximum $M_f$ with $64J_f M_f^2=M_f-2$. Here $J_f\asymp\delta_f^3$ and $M_f\asymp\delta_f^{-3}$; $\asymp$ denotes two-sided bounds by fixed positive multiples. Reflect the entire path about this time by reversing affine time and the control history, keeping $m$ and replacing $w_q$ by $1-w_q$. This preserves (20). Uniqueness on the constant-control neighborhood of the turn and flat matching elsewhere give a smooth return to the product.

**Failure at the observation time.** Keep the product throughout the past. Before excursion $j$ wait on it for time $L_j$ greater than $j$ times one plus the preceding elapsed time and integrated $B_E$. Choose $\delta_f=\exp(-L_j^2)$, and observe at the end of step 2, **before** the short ramp and return. All previous costs are finite at each recursion. The duration $S_j\sim L_j$ has $\langle B_E\rangle_{S_j}\to64$, but the flight alone contributes $L_j^2+O(1)$ to integrated $U$. Jensen gives divergent means for every power at least one. This is one smooth profile, not a different trial profile for each observation. Its upper mean of $\kappa$ is sharp by (17); it need not have a limiting mean.

**Cost of a whole excursion.** To control arbitrary stops, integrate the equality arc including its reflection in decreasing $w_q$, without changing variables through a stationary value of $m$. Write
$$
 K_f=\frac{c_w^3}{J_f}=\frac{m^2}{m-2},\qquad Y_f=\frac{m(m-2)}{m-4}.
$$
The positive densities of integrated $B_E,T$ against $|dw_q|$ are $3Y_f/c_w$ and $6(m-1)Y_f/c_w$. Exact division gives
$$
 Y_f-K_f=\frac{4m}{(m-4)(m-2)},\qquad
 (m-1)Y_f-K_f^2+3K_f=\frac{4m(m+2)}{(m-4)(m-2)^2}.
 \tag{21}
$$
Both remainders are uniformly $O(1/K_f)$ since $m_i$ stays strictly above four. Their integral errors are $O(J_f\int_{1-w_i}^{w_i}c_w^{-4}\,dw_q)=O(1)$. Extending the leading integrals to $[0,1]$ costs $O(\delta_f^3/J_f+\delta_f^6/J_f^2)=O(1)$. Since $\int_0^1 c_w^2\,dw_q=1/30$ and $\int_0^1 c_w^5\,dw_q=1/2772$, adding the bounded ramp and flight costs gives
$$
 \int_{\rm excursion}B_E\thinspace d\ell=\frac1{10J_f}+O(1),\qquad
 \int_{\rm excursion}T\thinspace d\ell=\frac1{462J_f^2}-\frac3{5J_f}+O(1).
 \tag{22}
$$
Here $J_f$ is the **actual** invariant after the short ramp. The leading costs divided by $M_f,M_f^2$ respectively tend to $32/5,2048/231$; by symmetry the half-return constants are $16/5,1024/231$. In particular the preceding observation schedule has unbounded mean $B_E$ at returns.

**No higher powers even with a full limit.** Now choose the cutoff before each wait so that $M_f$ exceeds $j$ times one plus all preceding time and both integrated costs. Wait $L_j=M_f\log M_f$. The excursion contributes $O(M_f)$ to integrated $|B_E-64|$, even if stopped anywhere; while waiting the accumulated error stays fixed. Thus $\langle B_E\rangle_S\to64$ for all durations. On $1/2\le w_q\le3/4$ of the equality return, (21)'s $K_f$ gives $m\asymp M_f$, $\lambda\asymp1/M_f$; the time there is comparable to $1/M_f$. Both $U=m/(1-w_q)$ and $u=6m^2/(m-1)$ have order $M_f$, while $B_E\asymp M_f^2$ and $T,-T^Q_{kk}\asymp M_f^3$. At the turn the duration is asymptotic to $L_j$. A quantity of order $M_f^{b_f}$ on this subarc contributes at least a constant times $M_f^{b_f\gamma_p-2}/\log M_f$ to the mean of its absolute $\gamma_p$ power. Thus no improvement above two for $U,m,u$, one for $|\kappa|$, or $2/3$ for $T,|T^Q_{kk}|$ is automatic. In particular $\langle T\rangle_S$ has upper limit infinity and lower limit 384, the latter by truncation and the ends of waits.

**All residual mean limits and cluster intervals.** For a different schedule let $\delta_f=1/j$ from a sufficiently large integer onward. Use $J_{f,j}$ for the resulting invariant, known before waiting because the departure data are fixed. For target excess $e_f\in[0,+\infty]$ over 384 choose
$$
 L_j=
 \begin{cases}
 j^6\log j,&e_f=0,\\
 1/(462e_f J_{f,j}^2),&0<e_f<\infty,\\
 j^5,&e_f=+\infty .
 \end{cases}
$$
Write $P_f(S)=\int_0^S(T-384)\,d\ell$. A completed wait and excursion add $L_j+O(1)$ to duration and $1/(462J_{f,j}^2)+O(j^3)\asymp j^6$ to $P_f$ by (22). Through $n$ cycles, even alternating between two fixed targets, duration is at least of order $n^6$, whereas integrated $|B_E-64|$ is $O(n^4)$, including a partial next cycle. Thus full saturation persists.

To include infinite targets, use $P_f/(S+P_f)$ at large times. On completed cycles this is a weighted average of the individual cycle ratios, with positive weights equal to increments of $S+P_f$ after discarding a fixed prefix. Each ratio approaches $e_f/(1+e_f)$ for its schedule, interpreted as 1 at infinity. The accumulated denominator is at least of order $n^7$ by the projection cost. An unfinished cycle changes numerator and denominator by at most $O(n^6\log n)$ by positivity of $T$ and the wait bound, hence changes the ratio by $o(1)$. This proves the claimed full limits for a fixed target. For two distinct targets alternate blocks, extending block number $j_b$ until the cumulative ratio is within $1/j_b$ of its target, possible by the fixed-target result from any finite prefix. Weighted averaging excludes limits outside the two endpoints; continuity gives all intervening values. Undo the ratio and add 384. These are exactly the possible nonempty closed cluster intervals, since the running mean is continuous and its lower limit is at least 384. By (10) the corresponding model means are obtained by subtracting the residual means from $-128$ in the limit. None of these total integrals is finite.

**Profile and spacetime.** In all schedules the waits prevent finite accumulation. Solve $\dot{\log q}=1/\lambda$, $q(0)=1$, and set $H=q/\lambda$, $p=\sqrt H$. Since $0<\lambda\le1/8$ on the whole affine line, $q$ covers $(0,\infty)$ with a smooth inverse. Then $H'=2w_q/\lambda=2U$ and $qpp''=qU'-qU^2/H=\dot w_q-m=X$. This realizes (20) by one smooth profile. Use the whole exterior or one reflected timelike cone as in §3.8. Every maximal variable chord covers this argument range and is complete, and exterior constant-argument lines remain complete. All are achronal by flat cones; the same conformal product Cauchy slices work. An interior cut at finite positive argument removes an affine end and extends back to this metric.

Unlike the sparse case $\inf\lambda=0$. Nevertheless $dr_\perp=\sqrt\lambda\,d\chi=d\ell/(2\sqrt\lambda)$ has infinite length both ways. In the warped metric, if the constant signed squared norm of the parallel rescaled factor velocity is $s_{\rm fac}$, the full geodesic norm is $\varepsilon_E(dr_\perp/d\tau)^2+s_{\rm fac}/\lambda$ in affine parameter $\tau$. Thus normal speed has a common bound on the exact product intervals $\lambda=1/16$, which have infinite total normal length each way. No geodesic can escape across them in finite parameter. On compact normal ranges $\lambda$ is bounded below, normal speed and acceleration are bounded and the complete factor geodesic runs at bounded parameter rate $1/\lambda$. This proves full geodesic completeness; §3.3 separately excludes a proper connected same-dimensional $C^2$ extension.

**Stress and scales.** The pressure tests hold by (20), but the flights have $d_t=d_r=6m_o(m_o-2)>0$. This defeats exterior WEC and cone SEC, giving respectively **YNNY** and **YYYN** for $E$. Both $G,T^Q$ are **NNNN** already on the waits. For the positive compensated split, $Q_q,\mathcal T$ fail NEC there as $Q_{{\rm grav},kk}=(\ddot R-R\kappa)/24=512$. On the short return ramp $R=48m+24X$ drops by an amount bounded away from zero starting with $\dot R=0$, so somewhere $\ddot R$ is negative of magnitude at least a constant times $\delta_f^{-4}$. Since $R\kappa=O(\delta_f^{-1})$, $Q_{\rm grav}$ fails NEC too. Thus all three separate tests are **NNNN**, without a corresponding negative-sign field prescription.

For either sign a canonical scalar can realize the residual alone: take
$$
 \frac{d\phi}{dr_\perp}=\sqrt{12a_f m(m-2)},\qquad
 \mathcal V=\mp6m(m-2)(1-a_f)
$$
(minus outside). Substitution gives (14) with the physical reflection. The squared control construction makes the field smooth and increasing off the flights. Each flight collapses to one field value with constant potential; moving intervals have disjoint interiors in field space. On them conservation gives $\mathcal V_{,\phi}=\Box\phi$, tending to zero at each join by flat matching. The mean value theorem gives a single $C^1$ potential. Product waits give unbounded field range both ways and no finite accumulation of joins. A locally Lipschitz force at a flight would forbid departure by uniqueness. This is neither a well-posedness result nor a state realization.

Here $f=1$ and $\inf F=-\infty$. On the equality arc $R=12m(m+2)/(m-1)$, so $R\sim12M_f$ at the turn and $u/8$ is unbounded. For the positive compensated scalar prescription $|R_{\rm phys}|\ell_P^2=45\pi |R|/n_s$, unbounded at every fixed finite count. The adapted relative derivatives fail independently. Since $\partial_{r_\perp}m=2(1-2w_q)X/\sqrt\lambda$, at $w_q=3/4$ on return, $m/M_f\to27/64$, $\lambda M_f\to4/9$, and $|\partial_{r_\perp}R|/R\sim9\sqrt{M_f}/4$. At the turn $\partial_{r_\perp}^2m=-8X(m+X)\sim-6M_f^2$, so $\partial_{r_\perp}^2R/R\sim-6M_f$. Normal curves are geodesics, so these give component lower tests for §3.4 after multiplying the absolute ratios by $1/\sqrt8$ and $1/8$, respectively. They are not estimates of extrema. The examples therefore fail the simultaneous $10^{-2}$ test, not just a proposed transfer of moments.

### 3.10. The separate finite term at arbitrary stopping times

**Theorem (analytical).** Take the positive exterior, $\alpha=0$, $8\beta=1$, with the smooth profile, fixed subtraction (8), residual SEC and complete variable-argument chord of §3.7. Use a nonconstant solution and the fixed start and positive affine measure of §3.8. Suppose, **through all real durations** $S\to\infty$,
$$
 \langle B_E\rangle_S\longrightarrow64,\qquad
 \langle T\rangle_S\longrightarrow384+e_f,\qquad 0\le e_f<\infty .
$$
Thus the total mean tends to $-128$. For the scalar allocation in §3.6, $Q_{\rm grav}=H^{(1)}/48$. Define $P_g=RB_E/12$. The following interval bounds the algebraic mean in the limit:
$$
 512+e_f/2\ \le\ \liminf_{S\to\infty}\langle P_g\rangle_S
 \ \le\ \limsup_{S\to\infty}\langle P_g\rangle_S\ \le\ 512+e_f .
 \tag{23}
$$
The mean of $Q_{{\rm grav},kk}$ converges **if and only if** $\langle P_g\rangle_S$ converges and $\dot R(S)=o(S)$. Its possible limits are exactly the interval (23). That interval does **not** bound all its cluster values: for every such $e_f$, examples have both infinite extremes. No spectral or derivative ceiling is imposed.

**The boundary.** The affine Hessian in (8) gives the exact identity
$$
 \langle Q_{{\rm grav},kk}\rangle_S
 =\langle P_g\rangle_S+\frac{\dot R(S)-\dot R(0)}{24S}.
 \tag{24}
$$
Here $T=2(m-1)B_E$, $R=24(m+\dot w_q)$, $\dot m=z_w B_E$ and $z_w=2w_q-1$. With $m\ge2$ and $-3m(m-2)/(2(m-1))\le X\le0$,
$$
 P_g-T/2=(3m+1+2X)B_E\ge(4+3/(m-1))B_E,\qquad
 0\le P_g\le4T .
$$
The bounded multiplier in the lower estimate tends to five in measure; by §3.8 the mean absolute error of $B_E$ from 64 vanishes. This gives the lower correction $320$ in (23).

For the upper estimate put $g_w=\log(w_q/(1-w_q))$. Since $\dot g_w=\dot w_q/c_w$ and $B_E=m(m-\dot w_q)/c_w$,
$$
 P_g-T-2B_E=2\dot w_q B_E
 =2\frac{d}{d\ell}(m^2g_w)-4mz_wB_Eg_w-2m\dot w_q^2/c_w .
 \tag{25}
$$
The two subtracted terms are nonnegative since $z_wg_w\ge0$. But $m^2g_w$ need not be bounded by the pressure test. First integrate to stops where $(w_q,m)$ is in a small closed box about $(1/2,4)$ inside $(0,1)\times(2,\infty)$. There the endpoint error is bounded. For every large $S$ there is such a stop at $S+o(S)$ **at or after** $S$: by §3.8 the length outside the box up to $2S$ is $o(S)$. The integral of $P_g$ is nondecreasing, so the bound at the later stop implies (23) at every stop.

In a slightly larger compact interior box the pressure inequalities bound both velocities. Hence a fixed positive length of time after each of these visits stays in that larger box. There $R$ is bounded, so the mean value theorem supplies a stop with bounded $\dot R$ in this interval. Moving from $S$ to that stop changes the integral of $P_g$ by $o(S)$: it costs at most four times the integral of $T$ over the difference, which is $o(S)$ by the **full finite** residual limit. Therefore every cluster value of the algebraic mean recurs for (24). This rules out a limit at either infinity. A single limit in (24) forces the same limit in (23), and then the boundary condition follows by subtraction. The converse is immediate. Neither selected saturating durations nor a zero derivative at the ends of whole excursions would justify this argument.

**Attaining the upper endpoint.** We give the construction for $e_f>0$; the exact product already realizes $e_f=0$. Work with (20), keeping the product throughout the past. Write $\Pi$ for a fixed smooth nondecreasing step from zero to one, constant near both ends of $[0,1]$, evaluated at fractional time $\tau_f$ on each ramp. A blend from one control to another uses weights $1-\Pi,\Pi$. Start excursion $j$ at the product for all sufficiently large integers $j$. Define
$$
 h_j=j^{-1/4},\qquad a_H(m)=\frac{2(m-1)}{3(m-2)} .
$$
Blend $a_f$ from 1 to $2/3$ in time $h_j$, then from $2/3$ to $a_H(m)$ in another $h_j$. On the first ramp the displacement from the product is bounded by a constant times the integral of $1-a_f$, by local Lipschitz continuity and Grönwall. Monotonicity bounds this by $O(h_j)(1-a_f)$, so $\dot w_q=(4+O(h_j))(1-a_f)$ and $\dot m\ge0$. On the second ramp $\dot w_q=(1-\Pi)m/(m-1)$ exactly. Throughout, $w_q-1/2=O(h_j)$ and then $m-4=O(h_j^2)$ by $\dot m=z_w B_E$. Thus $2/3\le a_H(m)\le1$ and the two leading slope velocities $4\Pi/3,4(1-\Pi)/3$ give exit $z_w\sim8h_j/3$.

Now use $a_H(m)$ to hold that slope until $m=j$, before the pole of $\dot m=z_w m^2/c_w$. This takes $O(1/h_j)$ time. On the hold $P_g=T+2B_E$, and with $m_{\rm exit}$ the ramp exit,
$$
 \int B_E\,d\ell=\frac{j-m_{\rm exit}}{z_w},\qquad
 \int T\,d\ell=\frac{(j-1)^2-(m_{\rm exit}-1)^2}{z_w}.
$$
Blend the feedback to 1 in time $j^{-3/2}$. In a fixed interior slope box with $j/2\le m\le2j$, the velocities are $O(j),O(j^2)$, respectively. The changes are $O(j^{-1/2})=o(h_j)$ and $O(j^{1/2})=o(j)$, precluding first exit. Return at $a_f=1$ to half slope and reflect as in §3.9. The actual post-switch invariant $J_f\asymp1/j$ on the large root gives $m\asymp j$ and $-\dot w_q\asymp j$ down to the turn, a time $O(h_j/j)$. The high switches and central arc cost $O(j^{3/2}+h_jj^2)$ for $T$, and a factor $O(1/j)$ less for $B_E$.

Let $\Delta_j$ denote $\int(T-384)\,d\ell$ over the whole excursion (or group of excursions below), **excluding** the wait. The two holds therefore give
$$
 \Delta_j\sim(3/4)j^{9/4},\qquad
 \int(P_g-512)\,d\ell\sim\Delta_j,\qquad
 \int |B_E-64|\,d\ell=O(j^{5/4}).
 \tag{26}
$$
Here and below positivity and $P_g\le4T$ bound the absolute integrated errors for $T,P_g$ on any partial excursion by $O(\Delta_j)$, since excursion duration is $o(\Delta_j)$. For the boundary put
$$
 H_g(m)=m(m-2)/(m-1)=m-1-1/(m-1),\qquad R=48m-36a_f H_g(m).
$$
Thus $|\dot R|=O(j^{5/2})$ throughout: the high blend has step rate $O(j^{3/2})$, the feedback derivative in $m$ is $O(m^{-2})$, and $|\dot m|=O(j^2)$ or less. The two departure ramps only require $O(1/h_j)$.

Precede each excursion by a product wait $L_j=\Delta_j/e_f$, computable from the same initial data before waiting. These waits are eventually positive. Time through cycle $j$ is of order $j^{13/4}$, including stops anywhere in the last cycle. Integrated absolute $B_E$ error is $O(j^{9/4})$ cumulatively. The wait contributes no excess, the total non-wait duration is negligible, and even one unfinished cycle changes each integrated excess and the elapsed time by at most $O(j^{9/4})$. Equations (24) and (26) now give both net limits and the separate limit $512+e_f$.

**Lower endpoint and interpolation.** For the §3.9 flight with cutoff $\delta_f\to0$, the excursion excess is asymptotic to $1/(462J_f^2)$ by (22). The excess of $P_g$ is asymptotic to half that: on equality $P_g-T/2=(4+3/(m-1))B_E$, and elsewhere $m$ is bounded. Thus the error after subtracting half the excess is $O(1/J_f)$. Also $|\dot R|=O(J_f^{-2})$ throughout. On equality use $m\le c_w^3/J_f$, $B_E=O(c_w^5/J_f^2)$ and bounded $dR/dm$; on the short ramp use $|\dot a_f|=O(\delta_f^{-2})$ and $|\dot m|=O(\delta_f^{-1})$. In particular for the **original** $\delta_f=1/j$ schedule of §3.9 with fixed positive finite excess, the derivative is $O(j^6)$ against time of order $j^7$, and summing the $O(j^3)$ errors gives the separate limit $512+e_f/2$ even at partial stops.

To combine costs of comparable size use $\delta_f=b_g j^{-3/8}$ with $b_g>0$. The post-ramp invariant is asymptotic to $(m_o-2)b_g^3 j^{-9/8}/m_o^2$. Hence the flight excursion has excess asymptotic to $C_g b_g^{-6}j^{9/4}$, $C_g=m_o^4/[462(m_o-2)^2]$, integrated $B_E$ cost $O(j^{9/8})$ and derivative bound $O(j^{9/4})$. Use one hold excursion and one flight excursion per cycle with $L_j=\Delta_j/e_f$ based on their **combined** excess. The same partial-cycle estimates apply. The separate limit is
$$
 512+e_f\frac{3/4+C_g b_g^{-6}/2}{3/4+C_g b_g^{-6}} .
$$
Varying $b_g$ covers the open interval. The two constructions alone supply its endpoints.

**Why there need not be a separate limit.** For a different family, take just the first departure ramp above with a **fixed** short duration. Its exit has $w_q>1/2,m>4$ by the positive slope and then positive $\dot m$ on a subinterval. Continue at $a_f=2/3$. Here $\dot w_q=m/(m-1)$ and $dm/dw_q=z_w m(m-2)/c_w$, so $(1-2/m)c_w^2$ is constant. The uncut leg would meet a pole in finite time at a slope $w_\infty$ strictly between the exit and one: $c_\infty=w_\infty(1-w_\infty)$ is the square root of the invariant. Cut instead at $m=j$, where $w_q=w_\infty+O(1/j)$ since $z_\infty=2w_\infty-1>0$.

Switch to equality with $a_f=(2+\Pi)/3$ over time $d_g j^{-\nu_g}$, $d_g>0$, $\nu_g>1$ fixed. On a compact interior slope interval about $w_\infty$ with $j/2\le m\le2j$ the changes are $O(j^{1-\nu_g}),O(j^{2-\nu_g})$ by the same velocity bounds. This closes the box; the second estimate is small **relative to** $j$. On the equality return $jJ_f\to c_\infty^3$, and $m/j=c_w^3/c_\infty^3+o(1)$ uniformly down to half slope by the large root. Reflect as before. Each excursion has bounded duration.

For the clock define
$$
 A_g=1/z_\infty,\qquad
 D_g=\frac{6}{c_\infty^6}\int_{1/2}^{w_\infty}[r_w(1-r_w)]^5\,dr_w,\qquad
 K_g=2(A_g+D_g).
$$
After the fixed ramp the outward integrals use $B_E\,d\ell=dm/z_w$, $T\,d\ell=d[(m-1)^2]/z_w$; their ratios to $j,j^2$ both tend to $A_g$ by convergence of the bounded weight. The switch costs $O(j^{2-\nu_g}),O(j^{3-\nu_g})$, respectively. On the return the densities in (21) give $O(j)$ for integrated $B_E$ and $D_gj^2+o(j^2)$ for integrated $T$ by uniform convergence after division by $j^2$. Outward $P_g=T+O(B_E)$, on return $P_g=T/2+O(B_E)$. Including the mirror,
$$
 \Delta_j\sim K_gj^2,\qquad
 \int(P_g-512)\,d\ell\sim(2A_g+D_g)j^2,\qquad
 \int|B_E-64|\,d\ell=O(j).
 \tag{27}
$$
For positive $e_f$ use **recalibrated** waits $\Delta_j/e_f$ for the chosen switches. For zero use $j^3$. Summing (27), with $O(j^2)$ possible excess in any partial excursion, gives the required net means and
$$
 \langle P_g\rangle_S\to L_g=512+e_f(2A_g+D_g)/K_g,\qquad
 S\sim
 \begin{cases}
 K_gj^3/(3e_f),&e_f>0,\\
 j^4/4,&e_f=0
 \end{cases}
$$
throughout excursion $j$. A partial wait adds no excess and has negligible relative duration in either case.

Away from the switches $\dot R=O(j^2)$. On the first switch the uniform estimate is
$$
 \dot R=-\frac{12}{d_g}j^{\nu_g}H_g(j)\Pi'(\tau_f)+O(j^2).
 \tag{28}
$$
Indeed the term $(48-36a_f H_g'(m))\dot m$ is $O(j^2)$, and replacing $H_g(m)$ by $H_g(j)$ costs $O(j^{\nu_g}j^{2-\nu_g})$. Replacing it instead by $j$ would lose order $j^{\nu_g}$ where $\Pi'>0$, **not** $O(j^2)$ for $\nu_g>2$. The reflected switch reverses the derivative.

It follows from (24) that the critical exponent and critical half-width are
$$
 (\nu_{\rm crit},W_g)=
 \begin{cases}
 (2,\ 3e_f\max\Pi'/(2d_gK_g)),&e_f>0,\\
 (3,\ 2\max\Pi'/d_g),&e_f=0 .
 \end{cases}
 \tag{29}
$$
Below the critical exponent the separate mean tends to $L_g$. At equality the cluster set is exactly $[L_g-W_g,L_g+W_g]$: the uniform remainder divided by $S$ vanishes, and the continuous derivative of the step ranges from zero to its maximum, with both signs supplied by reflection. Any positive half-width is possible. Above criticality a fixed fractional position with positive step derivative and its mirror give lower and upper limits $-\infty,+\infty$. In particular the zero-excess singleton in (23) does not preclude this behavior. This completes the proof.

**What the allocation means.** When (24) has limit $L_g$ (or any other finite limit in place of $L_g$), the means of $\mathcal T_{kk}$ and $Q_{q,kk}$ tend to $-128-L_g$ and $-512-e_f-L_g$, respectively, by the exact split. With both infinite extremes in (24) each has both extremes as well. These are running means, not finite improper ANEC integrals. In Urban–Olum [15, (28)–(32)] the scalar constants are $-1/(5760\pi^2)$ and minus twice that, with tensors $-H^{(3)},H^{(1)}$ in our conventions. At zero initial flat stress, conversion by $8\pi G_{\rm N}$ with $\hbar$ restored gives the equal positive coefficients of the **assigned** $Q_q$, not the compensated net tensor. The Hessian discarded before [15, (33)] is an affine derivative after null projection. Their compact deformation and lower bound in (5)–(7) are not assumptions here; the boundary in (24) must be tested in this clock. This comparison neither selects a state nor proves transport of its renormalized stress.

**Geometry, signs and scales of the constructions.** All controls join smoothly, with no finite accumulation. As in §3.9, $\dot{\log q}=1/\lambda\ge8$ gives one smooth profile on $(0,\infty)$ and the product past and infinite aggregate product waits preclude finite-parameter escape in the full warped metric. The uncut exterior is globally hyperbolic, the maximal null chords complete and achronal, and the spacetime geodesically complete and $C^2$ inextendible in the sense of §3.3. A finite positive argument cut instead loses a variable-chord end and extends back. This is not continuation of the uncut solution through a missing cone.

For the schedules without flights $m\ge4$, $2/3\le a_f\le1$ and $d_t=(1-2a_f)d_r$ with $d_r>0$. The exterior residual is **YYNY**: density $(2a_f-1)d_r$ is less than radial pressure where $a_f<1$. With flights it is **YNNY**. The exact product alone gives **YYYY**. The scalar realization of §3.9 without flights has proper derivative bounded below by a positive constant and full field range, so inversion gives a smooth autonomous potential for each schedule, not a common potential. The flight joins retain only the $C^1$ guarantee. Neither realizes the field assignment.

In all these examples $G,T^Q,Q_q,\mathcal T$ are **NNNN** already on the product. There $Q_{\rm grav}$ has density 32 and radial pressure 96, hence **YYNY** on the product alone. It is **NNNN** on every excursion schedule here: §3.9 covers flights. In the other switches $R$ falls by $12j+o(j)$ (from $24j+o(j)$ to $12j+o(j)$), starting with $|\dot R|=O(j^2)$. For duration $d_g j^{-\nu_g}$, or $j^{-3/2}$ after a hold, the initial linear change is $o(j)$. Taylor's theorem forces negative $\ddot R$ somewhere of magnitude at least a constant times $j$ divided by duration squared, dominating $RB_E=O(j^3)$. No general pointwise sign of this finite term is inferred from (23).

The product has $f=1,F=-3$, cost four and parallel curvature. In all unbounded schedules $f=1,\inf F=-\infty$, while $\min f_{\rm shift}=5$ since $R\ge12m(m+2)/(m-1)\ge96$ for $m\ge4$, with equality on the waits. At the turns $u/8$ and $45\pi R/n_s$ diverge for every finite positive scalar count. On the equality return $|\partial_{r_\perp}R|/R$ has order $\sqrt j$ at fixed $1/2<w_q<w_\infty$ for (27), and order $j^{1/4}$ just after the high switch of (26), since $|\partial_{r_\perp}m|=2|z_w X|/\sqrt\lambda$ and there $z_w\asymp j^{-1/4}$ for the hold construction. The turn ratio $\partial_{r_\perp}^2 R/R\sim-6M_f$ of §3.9 applies to both. These are lower tests, not sampled maxima. With the same $1/\sqrt8,1/8$ factors both relative cuts fail as well as amplitude; none passes the joint test.

**Adding exterior DEC.** If DEC also holds on a whole positive tail, it forces $d_r+d_t\le0$, hence equality by SEC. Then even subsequential total saturation forces the exact product **on that tail**. Indeed the equality evolution is smooth at $m=2$, where uniqueness would force $m=2,\dot w_q=2$ indefinitely until the slope leaves $(0,1)$, impossible. For $m>2$ the two factors of $J_f=(m-2)c_w^3/m^2$ vanish at their respective boundaries and each has one strict maximum. The joint maximum $1/512$ gives the product. Each smaller positive level is a compact oval: the two roots in $m$ join at $m=4$ at the two extreme slopes. The velocity is nonzero there and everywhere on the oval, so the motion is periodic. Over a period $\dot\lambda=1-2w_q$ and the inequality before (16) give mean $U\ge8$, with distinct $U=2m$ at the two half-slope crossings. Thus the mean of $B_E=U^2-\dot U$ is strictly above 64. This argument does not constrain an earlier smooth excursion, transfer exterior DEC to the reflected problem or classify the separate finite tensor on general equality cycles.

## 4. Comparisons and limits

**Shared proof, different reduction.** [A08a v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L61-L303) (1), (7)–(9) uses the same tensor signs but a cubic in the Hubble parameter and one coefficient in both quadratic terms. Its recorded $9/11$ test and strict positive-coupling test for $\beta\ge0$, and its analytical extension of the latter to all signs, concern the full flat Friedmann chart with global residual NEC and a two-sided complete null geodesic. Its §4.1 gives universal staticity under those chart premises alone exactly for $\alpha=0$ or $\beta+9\alpha\le0$. Even its zero-box conclusion **does not transfer**: §3.6 covers all arguments, not a full flat Friedmann slicing. The flat null Ricci coefficient uses the Hubble square, not our $8m$ correction. Here (5) depends explicitly on $Q$, with $h-e=-8\beta X/f$ generally nonzero. The specific step is cancellation with simultaneous bounds on $A,B$, not a new focusing principle. The [plane proof](../proofs/anec-small-plane/src/Main.lean) already contains `riccati_weight` and `comp_kernel` (lines 11 and 89; [receipts 88/95](../proofs/anec-small-plane/receipts.json)). Its lines 11–181 recur in the Lorentz proof at 22–192, not via an import. The formal specialization has weight one and kernel parameter $4m$, not the analytical reweightings (7a) or (7d).

**Focusing.** The same ansatz appears with opposite signature, argument $-q$ and a minimally coupled scalar in [4]. In [5] Lemma 1 the premise is a **two-sided complete background null geodesic** in a spacetime with zero null curvature. If the rescaling preserves null convergence, its Weyl factor is constant along that geodesic or decays at least as fast as the reciprocal affine parameter at one end. Lemma 2 uses bounds on the factor or its reciprocal to transfer completeness. Here only the rescaled chord has to be complete. For $\alpha=0$ the sign $T=F\kappa\ge0$ gives null convergence where $F>0$ (in particular throughout the range of §2), not on the nonpositive branch of §3.5. At $\beta=0$, $Z=2\theta+(\log f)^{\displaystyle\cdot}$ matches the horizon expansion plus entropy derivative of [6], with area expansion $2\theta$ and entropy factor $f$, not their horizon assumptions.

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

### What a condition on one end adds (analytical)

**Conditional proposition.** Assume (2)–(3), now with $c\le94/125$. For $\beta\ne0$ select the end as in (11). If that argument end is infinite, require $H/|q|\to0$ there; at a finite argument end impose nothing extra. Then $p$ is constant. In particular it suffices that the integral of $\kappa$ on the selected half-line, truncated with **positive** measure, does not tend to $-\infty$. At $\beta=0$ no extra condition is needed by (7) with $e=h=0$ and $f\ge281/375$. This [one-ended test](../../logs/20261230T050002Z.md#a-one-sided-test-for-the-total-integral) still requires **both affine ends**. It does not assert an unconditional improvement across the $3/4$ product obstruction.

**From integral to rate.** For nonzero $\beta$, (7c) bounds $U$ and $H'=2U$. On finite affine intervals (4) gives
$$
 \int_{\ell_1}^{\ell_2}\kappa\,d\ell=2[U(\ell_2)-U(\ell_1)]-2\int_{\ell_1}^{\ell_2}U^2\,d\ell .
$$
Thus nondivergence to $-\infty$ forces $U\in L^2$ on the end. At an infinite argument end $H/|q|$ is bounded by bounded slope. At a finite one $H$ has a limit, necessarily zero by affine divergence, and bounded slope again bounds $H/|q|$ even at an endpoint zero. Therefore $\dot U=U^2+(H/q)X$ is bounded on the tail. A Lipschitz square-integrable function tends to zero, else disjoint intervals of fixed width give infinite square integral. The boundary term thus converges: the half-integral is finite exactly for $U\in L^2$ there, not necessarily absolutely. If both qualify the integral is $-2\int_{\mathbb R}U^2\,d\ell$. At infinite argument averaging $H'=2U$ gives the required rate.

**A strictly increasing flux wherever $U\ne0$.** We can suppose $c>0$, since (7c) handles zero. The unmodified flux $\Phi=-HW$ agrees with the expression above on the argument image. It has
$$
 D\Phi=HN+[6-2\alpha R-\beta(4u-2v)]U^2 .
$$
The elementary lower bound $6-8c$ for the bracket loses strictness at $3/4$. For the [larger conditional range](../../logs/20261230T050002Z.md#passing-the-product-cost-with-a-finite-integral) take a $C^1$ function $g_s$ of slope $w_q$ equal to $1/20$ for $w_q\le0$, then $1/20+4w_q^4$ through $3/5$. Continue from that value with derivative $16(3/5)^3(13-20w_q)$ through $13/20$, then constantly. The derivatives match at all three joins; $0<g_s\le1637/2500<4/5$ and $0\le w_q g_s'\le3$, with $g_s'$ differentiating in slope only. Put
$$
 (y_0,z_0,V_0)=\beta(u,v,U)/c,\qquad
 \Psi_s=\Phi-\beta q g_s(w_q)U^3 .
$$
By (7c) $|V_0|\le371/1000$. Also $24(1-w_q)V_0=3y_0-z_0$, $H Dw_q=v/12$ and $qDU=U+X-m$. Thus
$$
 D(qg_s U^3)=U^2\{g_s[4U+3(X-m)]+w_qg_s'v/12\}
$$
even at zero slope. In $D\Psi_s=HN+[6-8c+c\,\Delta_s]U^2$ this gives
$$
\begin{aligned}
 \Delta_s={}&2(1-\alpha R/c)+4(1-y_0)+2(1+z_0)\\
 &+g_s[(3y_0-2z_0)/4-4V_0]-w_qg_s'z_0/12\\
 \ge{}&g_s(5/4-4V_0)+w_qg_s'/12+3(1-y_0)+(1+z_0).
\end{aligned}
$$
Indeed at fixed $V_0,w_q$ the coefficients of $1-y_0,1+z_0$ are $4-3g_s/4$, $2-g_s/2-w_qg_s'/12$. The following bounds prove $\Delta_s\ge11/500$.

* At $w_q\le0$, $V_0\le1/6$, giving $7/240$.
* On $[0,11/20]$ use $V_0\le1/[6(1-w_q)]$. After subtracting $11/500$ and multiplying by $1-w_q$, a lower polynomial is $43/6000-81w_q/2000+11w_q^4/3-19w_q^5/3$. Its degree-five Bernstein coefficients on the three intervals cut by $0,1/5,2/5,551/1000$ have respective minima $93/50000,109/37500,3497664183731/3000000000000000$. To reproduce, for each $[l,r_b]$ expand at $w_q=l+(r_b-l)x$ in powers of $x$ with coefficients $a_i$, then take $\min_{0\le j\le5}\sum_{i=0}^j a_i\binom ji/\binom5i$. The basis is nonnegative and sums to one.
* On $[11/20,3/5]$ substitute $V_0\le371/1000$. The first two terms in the lower bound then give an increasing affine function of $w_q^4$ starting at $1479509/60000000$.
* Through $[3/5,1]$ the last two terms sum to $4-24(1-w_q)V_0\ge4-24(2/5)(371/1000)$, more than $11/500$ plus the possible loss $(4\cdot371/1000-5/4)4/5$. Above one, either $V_0\le0$ and the first term suffices, or the last two terms exceed four.

Consequently $D\Psi_s\ge HN+(17/31250)U^2$. If $\Psi_s$ is not identically zero, orient by the reflection of §3.5 if needed: it preserves $w_q$, negates $\Psi_s$ and carries the selected end to the one for the new sign of $\beta$. Monotonicity gives $\Psi_s\ge a_0>0$ on a future tail in this orientation. At a finite upper argument end $qU^3=HU(U-m)\to0$, so $\Phi\ge a_0/2$ eventually. Then $\dot f=(2f-8\beta m)U-\Phi/H$ contradicts bounded $f$ on the infinite affine tail.

**Either sign at positive infinity.** Take $d=8/3$ in (7d) and $M_d=\beta m/f,\ V_d=\beta U/f$. Then $e_d=8(2M_d+V_d)/3$, $h_d=16(M_d+V_d)/3$, $B_c\le282/281$.

* For $\beta<0$, this need not be the selected end. But $m=U-qU^2/H\le U$, so $V_d\le M_d$. With the coarse outer estimate of §2 the rectangle $[-1/6,1/6]\times[-5/12,1/6]$ scaled by $282/281$ encloses $(M_d,V_d)$. At $\nu=3/2$ the four determinants $\nu(2-h_d)-[\nu(2-e_d)-2]^2/4$ in increasing coordinate order, second varying first, are $(1156587,727571,1440843,22195)/315844$. Hence uniform positive definiteness by matrix affinity.
* For $\beta>0$ the rate at this selected end gives $U\to0$ by $U^2=(H/q)(U-m)$. Both coefficient magnitudes have limsup at most $(8/9)(282/281)<1$. Use $\nu=1$ for uniform positivity.

As $f$ is bounded above and away from zero, (7d) now gives $\dot Y_d\le-\delta Y_d^2$ on the tail with $\delta>0$. Future affine divergence excludes $Y_d<0$ there. Thus
$$
 0\le HW_d=-\Psi_s+(d-g_s)\beta qU^3,\qquad 0<d-g_s\le8/3.
$$
So $U$ has the sign of $\beta$ and $|U|\ge(3a_0/(8|\beta|q))^{1/3}$. For negative sign, integration of $H'=2U$ makes $H$ negative. For positive sign it makes $H\to\infty$, but $Y_d\ge0$ gives $\sigma\ge(2-e_d)U\ge U/2=(\log H)^{\displaystyle\cdot}/4$, contradicting bounded $\log f$. Therefore $\Psi_s\equiv0$, forcing $U=0$ and both vanishing jets. Only derivatives of the flux were compared; no continuity of $p_4$ was used.

This argument uses $f$, not a positive floor for $F$ (the elementary bound here is $F\ge-19/75$). The end hypothesis excludes the mixed products because $H/|q|$ is constant on their infinite argument end, which is the selected one. For $\alpha=0$, §3.5 removes the cost restriction on the finite-integral implication altogether. The [signed-ratio estimates and shifted throat tests](lorentz-jet-rigidity.review11.md#4-separate-earlier-analytical-evidence) instead restrict coefficients or change the model and boundary data. They are not inputs to these uniform fixed-prescription statements; in particular an optimal local coefficient pair need not specify a unique traceless addition or any admissible state.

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

**Boundaries of the later revisions.** [Reports 6 and 7](../../logs/20261228T180002Z.md#lorentz-jet-review) concerned v4, `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd`, whose analytical proposition stopped at $1/2$. The correlated proof (7c)–(7e) entered in v5, `edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803`, the target of [correctness report 8](lorentz-jet-rigidity.review8.md) and [physics report 9](lorentz-jet-rigidity.review9.md). The [v5 record](../../logs/20261229T090002Z.md#the-v5-changes) distinguishes later estimates from the reviewed text. [V6](../../logs/20261230T050002Z.md#lorentz-jet-review), `4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98`, retained $15/26$; [correctness 10](lorentz-jet-rigidity.review10.md) and [physics 11](lorentz-jet-rigidity.review11.md) treated the exponent and one-end tests as separate evidence. V7 incorporates those analytical arguments and the later [Euler results and additional checks](../../logs/20261230T060002Z.md#additional-analytical-checks). The two earlier journal checks of the barrier and full-axis construction did **not** include the negative-sign pressure thresholds. No independent pair is attributed to v2, and no earlier reports cover this revision. No change to any proof target.

**V7 and v8.** The [public order through v6](../../logs/20261230T200002Z.md#revision-order) continues with [v7](https://github.com/benbromhead/alcubierre_metric/blob/d0b025bdb53bd3eb5a35ee3da88d78b043f2a987/research/papers/lorentz-jet-rigidity.md) `75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63`. [Correctness 12](lorentz-jet-rigidity.review12.md) and [physics 13](lorentz-jet-rigidity.review13.md) addressed v7 and separately the [pressure comparison](../../logs/20261230T200002Z.md#a-pressure-equality-with-two-geometric-readings) and [mean estimate](../../logs/20261230T200002Z.md#a-sharp-mean-without-a-spectral-cap). V8 incorporates those two arguments, the [component and scalar tests](../../logs/20261230T200002Z.md#results-from-the-new-reviews) and [join and end checks](../../logs/20261230T210003Z.md#two-different-departures-from-one-scalar-plateau). These analytical additions have no comparator receipt. Agent checks are not peer review.

**Comparison versions (SHA-256).** V7 compared [Track B v6](https://github.com/benbromhead/alcubierre_metric/blob/948046548d4e0aee42ba8b875cc4566f4e695267/research/papers/non-frw-anec-counterexamples.md) `27b568b424d14708008a7add9dfd10c979bb311f8de6525554726021dec29160` and [flat v7](https://github.com/benbromhead/alcubierre_metric/blob/979b70976319c055552c98a42d8d966e92d48b0c/research/papers/flat-frw-rigidity.md) `a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8`. V8 compared [flat v8](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#L265-L295) `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485`.

[Track B v7](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md#L746-L879) `4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab` §6.1 distinguishes the $3/11$ target, reproduced $1/2$ proof, $429/743$ comparison to **R17 v7**, and separate $3/4$ proof assuming $\kappa\in L^1$ on the whole line. That premise suffices for the selected-end test, not conversely as a general integrability condition. It also distinguishes the reflected axis event and pressure dual from the stronger mean in §3.7 here. Its $U_J=-\theta_L$ gives the **difference** in (7e); its model and residual $Q,D$ are our $T^Q,E$. Its §6.2 tests scalar derivative components with $10^{-2}$ at both orders, not §3.4's scalar and Riemann norms with $\epsilon^j$ and an extra Riemann ceiling. Its more general Euler discussion does not assume a transported profile and is not decided by §§3.5–3.7. No review transfers.

**V9 comparison record.** [Correctness 14](lorentz-jet-rigidity.review14.md) and [physics 15](lorentz-jet-rigidity.review15.md) treated [v8](../../logs/20261231T110003Z.md#lorentz-jet-review) `1de26af26f636ae96af600d204175abf7134b2e1346aafb544c27c4f64a8a19a`, not §3.8 of this revision. The [block and gap calculations](../../logs/20261231T110003Z.md#equality-and-the-sharp-cost) and the [primitive proposal](../../logs/20261231T120002Z.md#pressure-tails-without-a-curvature-ceiling) are analytical evidence, not formal receipts; (18) and its endpoint qualification supersede the proposed identification with $U^2$.

V9 compared [flat v9](https://github.com/benbromhead/alcubierre_metric/blob/d0459c5da6a5ce618d99aa06524edab1b7606063/research/papers/flat-frw-rigidity.md) `ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18`. [Correctness 16](lorentz-jet-rigidity.review16.md) and [physics 17](lorentz-jet-rigidity.review17.md) address [jet v9](https://github.com/benbromhead/alcubierre_metric/blob/2aa7f8c2388a49eafea437186ce1d9122a5cb8de/research/papers/lorentz-jet-rigidity.md) `35a534408d86ab62bcd6f7d0a3c802d5dbe7fbd6f9f079c02acfb629e7b7268e`. They separately considered the [endpoint and excursion argument](../../logs/20270101T030003Z.md#which-moments-of-the-slope-survive). The strict ramp exit is in report 16 §2; report 17 §3 distinguishes moving contractions and tests the stress split. The [power thresholds](../../logs/20270101T030003Z.md#stress-along-the-moving-null-vector), [slope-coordinate calculation and schedules](../../logs/20270101T040003Z.md#the-cost-of-returning-in-slope-coordinates) are additional analytical evidence. V10 uses a slower zero-excess wait than $j^7$ to control every partial cycle by the accumulated projection mass. No prior review or formal receipt covers this revision. The separate all-phase finite-term classification on pressure-equality cycles is not used.

**V10 interfaces.** V10 §4 used [flat v10](https://github.com/benbromhead/alcubierre_metric/blob/650302db608e8cbc4367c6bd7c6086d5d2a3084e/research/papers/flat-frw-rigidity.md#L57-L299) `a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095`, §§1, 3, 4–4.1. [Track B v9](https://github.com/benbromhead/alcubierre_metric/blob/f94a22c48ce5f30381ffa5f513979ed7e3b7fd0f/research/papers/non-frw-anec-counterexamples.md#L47-L53) `874b93c3015d0fb91a7c6025b6142089c34cce49726b79bfd82dfa50d4699293` retains §3.6's split at lines 47–53. Its [§6.1 lines 857, 859, 889, 899](https://github.com/benbromhead/alcubierre_metric/blob/f94a22c48ce5f30381ffa5f513979ed7e3b7fd0f/research/papers/non-frw-anec-counterexamples.md#L857-L899) already pin [jet v8 at cbb01ab](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/lorentz-jet-rigidity.md), identical in digest to the targets below.

**Historical reverse mapping.** [Track B v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a` is the source used by jet v9. Its [version row 1095](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L1095) and [§6.1 reverse links](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L813-L855) refer to **jet v8**, not the same line numbers here:

| Track B v8 line | Jet v8 target | Scope |
|---|---|---|
| 813 | [311–316](https://github.com/benbromhead/alcubierre_metric/blob/9374a5de45859da32f10fd788e8276fa37fa0a51/research/papers/lorentz-jet-rigidity.md#L311-L316) | Changed exponent and $429/743$ |
| 815 | [693–744](https://github.com/benbromhead/alcubierre_metric/blob/9374a5de45859da32f10fd788e8276fa37fa0a51/research/papers/lorentz-jet-rigidity.md#L693-L744) | Whole-line absolute integrability at $3/4$ versus selected-end test at $94/125$ |
| 845 | [469–653](https://github.com/benbromhead/alcubierre_metric/blob/9374a5de45859da32f10fd788e8276fa37fa0a51/research/papers/lorentz-jet-rigidity.md#L469-L653) | Physical sign, orientation and proper images |
| 855 | [538–549](https://github.com/benbromhead/alcubierre_metric/blob/9374a5de45859da32f10fd788e8276fa37fa0a51/research/papers/lorentz-jet-rigidity.md#L538-L549) | Full-axis smoothing moments |

Neither whole-line result needs the pressure sequel. Track B v8 [§6.2](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L884-L890) uses the same scalar component tolerance at both derivative orders, unlike §3.4. At scalar zeros both require vanishing scalar derivatives through order two for positive coefficient scale, without division. These are digest-specific comparisons, not approvals of either sibling.

**V11 evidence boundary.** [Jet v10](https://github.com/benbromhead/alcubierre_metric/blob/100927b4a2e2f7e32cbd5838f62994e286e72677/research/papers/lorentz-jet-rigidity.md) `5e35d4ed3c2e4b91f640d1d06ae4c3e812a50dce7f1cbeeecc073041a74b4315` is the target of [correctness 18](lorentz-jet-rigidity.review18.md) and [physics 19](lorentz-jet-rigidity.review19.md). The [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) agrees in order and digest with the [v1–9 trail](../../logs/20270101T180003Z.md#revision-trail) followed by v10. At the [v10 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/100927b4a2e2f7e32cbd5838f62994e286e72677/research/proofs) the same 27 files match the exports, including all 21 receipt input hashes. Compact JSON of the nine manifest-order `[name,rev]` pairs hashes to `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b` in each project. This checks the public documents, not the historical executions.

Section 3.10 develops [the moving departure](../../logs/20270101T180003Z.md#smooth-residuals-without-a-resting-field), reports 18 §3 and 19 §4, the [corrected interval analysis](../../logs/20270101T190003Z.md#L1-L45) and [zero-excess countertest](../../logs/20270101T190003Z.md#separate-mean-disposition). Equation (28) supersedes the [earlier switch remainder](../../logs/20270101T180003Z.md#the-mean-of-the-finite-term). The separate journal checks in [Track B correctness §7](non-frw-anec-counterexamples.review17.md#L149-L159) and [physics §9](non-frw-anec-counterexamples.review18.md#L352-L378) are not reviews of this text. No receipt covers §3.10. The full classification of finite-term signs around equality cycles, state and transport questions, and any generalization to other allocations remain separate.

**V11 interfaces.** [Flat v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L275-L303) `19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee` distinguishes residual NEC from WEC or DEC in its coefficient theorem. [Track B v10.1](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L806-L833) `0f72a52ee50210d904814e2d20d933fe00130bd64375d153ac9ffaabdb556aee` (26)–(28) matches §1. Take its [lines 47–53](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L47-L53) with assigned box coefficient equal to $\beta$ and net $\alpha=0$ for (24); the integrated simplification there is conditional on a vanishing boundary. Its [lines 864, 866, 896, 906](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L864-L906) preserve the four **jet v8** targets in the table. The whole-line absolute-integrability test and [scalar component diagnostic](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L936-L942) are still distinct from our selected-end and simultaneous norm tests.

**Math source.** Parse dollar-delimited TeX before Markdown escapes or emphasis, including in tables. The product estimates following (7) and (7a) use explicit multiplication. Equations (11) and (17) use named spacing commands and (16) needs no alignment row escape. A Markdown-only preview is not a mathematical rendering; final publication typesetting remains unchecked.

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
2. Gao, Anderson and Link, [arXiv:2308.11040v1](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9, 14–15, (2.13a,b), (4.1)–(4.3).
3. Hawking, Hertog and Reall, [hep-th/0010232v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10), (2.13), (2.15)–(2.18), (2.27)–(2.28).
4. Afanasev and Katanaev, [Eur. Phys. J. C 86, 826](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3).
5. Folkestad and Hernández-Cuenca, [arXiv:2106.09037v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.2).
6. Jacobson, Kang and Myers, [gr-qc/9503020v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27).
7. Woolgar and Wylie, [arXiv:1707.09058v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and following paragraph, (4.7), §5 proof after Lemma 5.2.
8. Nakayama, [arXiv:1211.4628v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion of (11)–(13), (16)–(18).
9. Parker and Simon, [gr-qc/9211002v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11).
10. Santos et al., [arXiv:0708.0411v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3, (3), (6)–(9).
11. J. Z. Simon, [Phys. Rev. D 41, 3720 (1990), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end of §V and §VI.
12. J. Z. Simon, [Phys. Rev. D 45, 1953 (1992), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (6)–(9), (30)–(38).
13. Unchecked full equations (publisher PDFs inaccessible): [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271) and [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X).
14. Li, Wu and Yu, [arXiv:2004.02080v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5, stress definition below (2.3), (2.7), (2.11)–(2.15), open static background.
15. Urban and Olum, [arXiv:0910.5925v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8, (5)–(7), (28)–(35), in particular the boundary step between (32) and (33).
