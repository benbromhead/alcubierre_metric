# Rigidity for a Lorentz-invariant jet inequality on the real line

**Abstract.** Let $p=p_0>0$ on the whole real line, with $\dot Q=p^2$ and $\dot p_j=p^2p_{j+1}$ for $0\le j\le3$. For arbitrary real $\alpha,\beta$, the pointwise residual sign $N\ge0$ and joint amplitude bound $\max(|\alpha R|,|\beta u|,|\beta v|)\le c\le3/11$ force $p_1=p_2=0$ everywhere. The inequality is fourth order only where $\alpha Q\ne0$. Differentiating $2m\theta$ cancels a sign-indefinite Ricci term without a curvature derivative bound. The Lean statement concerns real functions only. Applying it to a single-valued conformal profile requires an unbroken, variable-$q$ null chord complete in both directions in one chart; completeness of an extension does not suffice. An analytical example at $c=3/4$ shows that the amplitude restriction cannot simply be removed.

**Scope · A08e.** Mathematical companion to [flat Friedmann rigidity](flat-frw-rigidity.md) (A08a) and supporting argument for [Track B](non-frw-anec-counterexamples.md), §6. Only the two assertions in §1 are the target of the local receipts. This is neither a spacetime splitting theorem nor a quantum-state or averaged energy result.

| Symbols here | Meaning |
|---|---|
| $q,Q,\ell,s$ | Minkowski square, its jet value, normalized affine variable, straight chord parameter after normalization (all length squared) |
| $p,p_j,D$ | Dimensionless inverse conformal factor, jets of dimension length$^{-2j}$, $p^{-2}d/d\ell$ |
| $m,X,R,u,v$ | Two combinations in (1), scalar and two mixed Ricci eigenvalues (inverse length squared) |
| $\alpha,\beta,c$ | Coefficients of dimension length squared; dimensionless ceiling |
| $f,F$ | Differentiated multiplier and coefficient of the null Ricci term, respectively |
| $\theta,\kappa,N,T$ | Half expansion, normalized Ricci contraction, residual polynomial, normalized residual contraction $p^2N$ |
| $A,B,W,Z,\sigma,e,h$ | Product coefficients, corrected numerator, quotient, logarithmic rate and two normalized coefficients in §2 |
| $G,T^Q,E$ | Einstein tensor (effective total), prescribed local model, residual $G-T^Q$; the superscript is a label, not the argument $Q$ |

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

Here $|e\sigma\theta|\le(\sigma^2+\theta^2)/2$. Cauchy–Schwarz gives $Z^2\le [1+(2-e)^2](\sigma^2+\theta^2)\le10(\sigma^2+\theta^2)$. Since $T\ge0$, it follows that $\dot Z\le-Z^2/20$.

**Both ends of the line.** Thus $Z$ is nonincreasing. If $Z(\ell_0)<0$, it stays negative to the right. There $(1/Z)^{\displaystyle\cdot}\ge1/20$, so by the mean value theorem

$$
 1/Z(\ell)\ge 1/Z(\ell_0)+(\ell-\ell_0)/20
 \qquad(\ell>\ell_0),
$$

impossible for large $\ell$. If $Z(\ell_0)>0$, it stays positive to the left, where the reversed comparison gives a negative upper bound for $1/Z$ sufficiently far to the left. Hence $Z\equiv0$. Returning to (7) gives $\theta=\sigma=T=0$, and (4) gives $\kappa=0$. As $p>0$, the definitions of $\theta$ and $\kappa$ prove clause 1.

**Clause 2 and full nonvacuity.** The identity map has derivative one, and the stated constants give $m=X=R=N=0$, proving the three claims. For the full hypotheses, observe separately that $1>0$, all four remaining derivatives in (2) vanish with their right sides, and $u=v=0$. This witnesses clause 1's assumptions for **every** $0\le c\le3/11$ and every $\alpha,\beta$. For $c>3/11$ clause 2 still holds but does not supply the missing upper bound. Note also that by (2), the conclusion $p_1\equiv0$ implies $p$ is constant and $Q(\ell)=p^2\ell+Q_0$ is onto $\mathbb R$ as a consequence, not an input. This completes the proof.

**Scope of the proof.** The expression for $\dot f$ uses only differentiable jets through $p_3$; the argument uses the mean value theorem, not integration of $p_4$. Its coefficient in $N$ is $8\alpha Qp^3$, zero at $Q=0$ even for nonzero $\alpha$. No step divides by $Q$. If strict positivity is weakened to nonnegativity, $p=Q=0$, $p_1=1$ and all higher jets zero defeat rigidity.

**Cutoff check (analytical only).** The [first report](lorentz-jet-rigidity.review.md) gives a useful check against interpreting $3/11$ as sharp. For $t=c/(3-c)$, $0\le c<3$, one has $|e|\le4t$, $|h|\le10t$. The form $\sigma^2-e\sigma\theta+(2-h)\theta^2$ has first pivot one, determinant at least $2-10t-4t^2$ and trace at most $3+10t$. At $c=9/20$ the determinant bound is $32/289>0$, so the smallest eigenvalue is uniformly positive. Using $Z^2\le[1+(2+4t)^2](\sigma^2+\theta^2)$ still gives a positive Riccati constant. The failure at $3/4$ below is a different test; neither gives a sharp threshold or modifies §1.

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

since $\partial_aq=2x_a$, $\Box_\eta\psi=8\psi'+4q\psi''$, $|d\psi|_\eta^2=4q(\psi')^2$. Raising one index on the extra term gives a rank-at-most-one operator of trace $8X$ whose square equals $8X$ times itself. The mixed characteristic polynomial is $(z-u)^3(z-v)$, trace $R$, without assuming diagonalizability.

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

In particular the transported **residual** sign is exactly $N\ge0$, not $\kappa\ge0$; reversing the tangent changes neither sign. If $b=0$, $q$ is constant and (9) vanishes independently of $N$; one cannot impose $\dot Q=p^2$ this way.

Suppose the positive integral in (10) diverges towards **each end of that interval**, with no break or continuation outside the chart. Then $\ell$ ranges over $\mathbb R$, the chain rule gives all five laws (2), and the three amplitude bounds and $E_{kk}\ge0$ along the chord suffice for §1 at $c\le3/11$. Hence $p$ is constant there. Only **now** is $Q=p^2\ell+Q_0$ onto, so every real argument is sampled. Single-valuedness forces the same constant $\psi$ throughout the domain. A straight chord is achronal there because a timelike shortcut would also be one in Minkowski space. This does not prove achronality in arbitrary extensions, absence of holes elsewhere, global hyperbolicity or completeness of other geodesics. Minkowski space minus a point off the chord illustrates the distinction.

### 3.3. Domain and amplitude tests

All computations here are exact, not sampled extrema. Write $L>0$ for a length scale; use unit lengths where omitted.

* **One end only.** On $\ell>0$, $Q=-1/\ell$, $p=1/\ell$, $p_1=-1$, $p_2=p_3=p_4=0$ give $m=X=N=0$, $f=F=1$ even at $c=0$. On $\ell<0$ use the same $Q$ and $p=-1/\ell$, $p_1=1$. The profiles $\psi=|q|$ on the separate cones are flat by inversion $x\mapsto x/q$. They extend isometrically into Minkowski space, with all three tensors zero and chords still achronal. This does not continue the nonconstant jets through $\ell=0$.
* **Sign removed.** With $\alpha=\beta=0$ and $\psi=2+\sin q$ on all Minkowski coordinates, $c=0$ works for the amplitudes and $f=F=1$, but $N=-2\psi\sin q$ changes sign. All null geodesics are complete since $1\le\psi\le3$ makes their affine measures comparable to the flat ones. They remain achronal. Null completeness already excludes a proper connected smooth isometric extension: in a connected extension any two points are joined by a finite chain of short null geodesic segments (local null frames and successive geodesic flows give open reachability classes). A chain from inside could never exit, by completeness and uniqueness. No claim about lower regularity is needed.
* **A complete constant-$q$ line.** On $\psi=1+q/(4L^2)>0$ set $K=L^{-2}$, $\alpha=\beta=L^2/48$. Then $(R,u,v)=(12,3,3)K$, the three amplitudes are $(1/4,1/16,1/16)$, $f=11/12$, $F=7/8$, $N=0$. Lines $x=sn$ through zero have $b=0$ and are complete, but every variable-$q$ chord has finite affine distance to $q=+\infty$ and infinite distance to $q=-4L^2$. The map $(x/\psi,L(1-q/(4L^2))/\psi)$ embeds the patch in the radius-$L$ de Sitter hyperboloid. On the full extension $G=-3Kg$, $T^Q=-3\beta K^2g$, $E=-3K(1-\beta K)g$, so the residual sign survives. Ambient geodesics satisfy $Y''=-K g(Y',Y')Y$ with constant speed squared (derivatives here in their own affine parameter), giving full geodesic completeness and hence smooth inextendibility. On the conformal cylinder $(-\pi/2,\pi/2)\times S^3$ each finite null segment travels a great-circle distance less than $\pi$, hence minimizes and stays achronal. This extension does not repair the chart hypothesis.
* **Nilpotent part.** At a nonvertex null point $q=0$, set $\psi=1-q^2/2+q^3/6$, $\alpha=\beta=1$. Then $R=u=v=0$, $f=F=1$, yet $\mathrm{Ric}=-8J\ne0$, $N=30$ and $\kappa=-2$. In fact $R=-72q+48q^2+O(q^3)$, so $R_q=-72$, $R_{qq}=96$, $\nabla^2R=-144g+384J$ at zero. The strict sign and any fixed positive amplitude allowance persist on a sufficiently thin slab $|q|<\delta$; the two ends of a variable-$q$ chord there are at finite affine distance. The polynomial extends smoothly past those cuts. Towards its negative root from above, $N/\psi\to2\psi''<0$, so the residual sign does **not** persist throughout that positive component.
* **Relaxing the amplitude.** On either sign domain $w=\operatorname{sgn}q=\pm1$ (one connected component at a time), set $\psi=\sqrt{|q|}/L$, $(\alpha,\beta)=wL^2(1,3)/8$. Then $Q=wL^2\exp(w\ell/L^2)$, $p_1=w/(2L^2p)$, $p_2=-1/(4L^4p^3)$, $m=-X=w/(4L^2)$, $(R,u,v)=w(6,2,0)/L^2$. Thus $f=8\beta m=3/4$, $F=N=0$ by (4), $\kappa=-1/(2L^4)$, and the maximum amplitude is $3/4$. This is a complete real-line jet, **not** a profile smooth on all real $q$. Writing $x=\sqrt{|q|}\,y$ yields $L^2[w\,d(\log(\sqrt{|q|}/L))^2+ds_y^2]$ with $\eta(y,y)=w$: time times $H^3$ or space times $\mathrm{dS}_3$. Both products are geodesically complete by the separated equations and the hyperquadric calculation, hence smoothly inextendible. Their null chords are achronal by the domain argument. Neither is a small-amplitude witness.

### 3.4. Physical dictionary and joint tests

In units with light speed one, $\ell_P^2=G_{\rm N}\hbar$, physical stresses are multiplied by $8\pi G_{\rm N}$ in (8). On a conformally flat metric $\mathcal E_4=2R^2/3-2\mathrm{Ric}_{ab}\mathrm{Ric}^{ab}$ is the Euler density; tracing (8) gives $\alpha\Box R-\beta\mathcal E_4/2$ for $T^Q$. Matching the free conformal trace in [1], without an additional finite $R^2$ term, gives for real scalars, Majorana fermions and vectors

$$
 \frac{(\alpha,\beta)}{\ell_P^2}
 =\frac{(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)}{360\pi}.
$$

In [2] use $n_M=2n_D$ for Dirac counting and replace $-18$ by $+12$; their third tensor is the negative of ours. A finite $R^2$ shift changes $\alpha$, not $\beta$ [1,3]. Thus a nonempty list gives $\beta>0$. One scalar permits $|R|\ell_P^2$ up to $1080\pi/11$ by the scalar test alone, not necessarily sub-Planckian; the de Sitter choice then has $L^2/\ell_P^2=2/(15\pi)$. The $w=+1$ product matches the coefficient ratio with $(n_s,n_v)=(58,1)$ in [1] or $(13,1)$ in [2], no fermions, giving $L^2/\ell_P^2=8/(9\pi)$ or $5/(9\pi)$ respectively. Replicating the fields scales $L^2$ but leaves the amplitude $3/4$. Trace matching neither fixes a traceless state contribution nor constructs a Hadamard state.

For a **separate** simultaneous test retain (3) and in a specified smooth orthonormal frame impose, for example, with $D_*=\max(|\alpha|,|\beta|)$ and Euclidean component norms,

$$
 D_*\|\mathrm{Riem}\|\le\epsilon,\qquad
 D_*^{j/2}\|\nabla^j U\|\le\epsilon^j\|U\|,\quad
 U\in\{R,\mathrm{Riem}\},\quad j=1,2,\quad 0<\epsilon\ll1 .
$$

This demands variation lengths at least $\sqrt{D_*}/\epsilon$ where the ratios are defined, without dividing at zeros. For $D_*=0$ these extra inequalities are vacuous. Use the conformal Cartesian frame on the chart and product-adapted frames for the products. Flat cases pass; de Sitter and both products have parallel curvature, with component amplitudes $\sqrt{24}D_*K$ and $\sqrt{12}D_*/L^2$ respectively. At fixed coefficients decreasing $K$ lets the de Sitter patch pass arbitrarily small positive cuts, still missing the chord. The products fail (3) at the certified ceiling. At the nilpotent point $dR=-144x_a\,dx^a\ne0$ violates the relative test, and boosts can make the Ricci components arbitrarily large at zero spectral amplitude. Adding derivative tests cannot produce nonconstant examples under §1; the general small-and-slow spacetime question remains open here.

**Energy conditions under (8).** Entries in order NEC/WEC/DEC/SEC: Y holds, N fails, ? not determined. Except for the point test these are domain-wide conditions, so one violation suffices. A negative null contraction also defeats the other three by continuity and their timelike tests.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only all-null residual sign specified, no full tensor data | ???? | ???? | Y??? |
| Constant witness, inverted patches and their flat extension | YYYY | YYYY | YYYY |
| Sine profile, zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and extension | YYYN | YYYN | YYYN |
| Nilpotent point | NNNN | NNNN | YNNY |
| Product $w=-1$ | NNNN | NNNN | YNNY |
| Product $w=+1$ | NNNN | NNNN | YYYN |

At the nilpotent point $G=-8J$, $T^Q=-144g-128J$, $E=144g+120J$. Boosts make $J$ arbitrarily small on timelike unit vectors, defeating residual WEC, while trace reversal gives $-144g+120J$ and SEC. On the products all residual null projections vanish; taking the trace gives $E=-3w g/(2L^2)$. For **both** signs $G_{kk}=T^Q_{kk}=-1/(2L^4)<0$ on a normalized variable-$q$ chord. In particular for $w=+1$ the radial direction is spacelike: the mixed radial and tangential eigenvalues of $L^2G$ are $-3,-1$, so the density plus radial pressure is $1-3<0$. This corrects the positive-cone $G,T^Q$ entries in the [earlier physics report](lorentz-jet-rigidity.review3.md), not its archived text.

## 4. Comparisons and limits

**Shared proof, different reduction.** A08a (8)–(9) uses a cubic in the Hubble parameter and one coefficient in both quadratic terms. Here (5) depends explicitly on $Q$, with $h-e=-8\beta X/f$ generally nonzero. The specific step is cancellation with simultaneous bounds on $A,B$, not a new focusing principle. The [plane proof](../proofs/anec-small-plane/src/Main.lean) already contains `riccati_weight` and `comp_kernel` (lines 11 and 89; [receipts 88/95](../proofs/anec-small-plane/receipts.json)). Its lines 11–181 recur in the Lorentz proof at 22–192, not via an import. Here the weight is one and $\tau=4m$.

**Focusing.** The same ansatz appears with opposite signature, argument $-q$ and a minimally coupled scalar in [4]. In [5] Lemma 1 the complete ray is in the zero-null-curvature **background** and the test is rescaled null convergence. Here only the rescaled chord has to be complete; $\alpha=0$ recovers convergence since $T=F\kappa$ and $F>0$. At $\beta=0$, $Z=2\theta+(\log f)^{\displaystyle\cdot}$ matches the horizon expansion plus entropy derivative of [6], with area expansion $2\theta$ and entropy factor $f$, not their horizon assumptions.

For the Bakry–Émery potential $\varphi=-\log f$ and synthetic dimension five in four dimensions, [7] (1.1) gives

$$
 \mathrm{Ric}^{5}_{\varphi}(k,k)=\kappa+\ddot\varphi-\dot\varphi^2
 =\kappa-\ddot f/f=(T+8\beta m\kappa)/f .
$$

The sign follows at $\beta=0$; the extra term is not controlled in sign in general before (5). **Printed statement versus proof:** [7] Theorem 1.6(i) requires a null-geodesically complete spacetime, a null line and global null curvature-dimension inequality. Its printed weighted-completeness proviso does **not** include finite five. The paragraph immediately following contemplates removing that assumption for finite dimensions above the spacetime dimension; §5's proof actually uses it to obtain completeness of the conformally changed metric before applying Theorem 5.1. By Definition 1.3 and (4.7), the new null measure here is $e^{-2\varphi/(4-2)}d\ell=f\,d\ell$. Our floor $10/11$ guarantees weighted completeness on the given complete chord, and would do so globally if the floor and ordinary null completeness were global. One chord supplies neither the global assumptions nor a splitting argument. The comparison uses no disputed implication.

**Dynamics.** Nakayama [8] uses non-anomalous positivity in a spatial warp and removes the derivative anomaly by a counterterm. Here no such removal or perturbative order reduction is made. In contrast, [9] substitutes lower-order radiation Friedmann equations through first order in $\hbar$; [10] distinguishes the Hessian contribution to Jordan-frame focusing from the perfect-fluid sign (opposite fluid signature); [3] continues a Euclidean solution to closed de Sitter, not to a complete variable-$q$ stereographic chord. No historical priority claim is made. The full equations in Fischetti–Hartle–Hu, Anderson and Simon were unavailable at the publisher endpoints, and only metadata was available there for Starobinsky [11]; those comparisons remain unchecked.

**The later bounded-flux lemma is separate.** In [A08e.2](../proofs/anec-small-lorentz-rigid/Challenge.lean) rename its `F,e,g,Φ` to $P,\xi,\gamma,\Phi$ on a whole real argument $r$ (subscript $r$ denotes ordinary differentiation). It assumes pointwise differentiability of $P,\xi,\Phi$, $0<P\le M$, bounded $|\xi|,|\gamma|,|PP_r|$, and

$$
 \Phi=P^3((2+\gamma)P_r-P\xi_r),\qquad
 \Phi_r\ge\delta_*P^2P_r^2,\qquad \delta_*>0 .
$$

Both $\int_0^r P^{-2}$ as $r\to+\infty$ and $\int_r^0 P^{-2}$ as $r\to-\infty$ must tend to $+\infty$ (automatic from the ceiling on this full line). The conclusion is $P_r\equiv0$. The [later application](../../logs/025-corner-and-smallness-refinements.md) discusses a whole Lorentz chart, bounded profile, completeness, spectral and residual tests, $\beta\ne0$ and **strict** $c<6/\min(8,6+8|\alpha/\beta|)$. That reduction is not part of the flux root or used here. In particular §1 assumes neither a bounded profile nor full $Q$ range nor a flux inequality. The product examples have a proper $Q$ range and unbounded profile.

## 5. Formal record and reproducibility

**A08e.** [Challenge](../proofs/anec-small-lorentz/Challenge.lean) → [Main](../proofs/anec-small-lorentz/src/Main.lean) → [receipts](../proofs/anec-small-lorentz/receipts.json). The exported definitions `mL, XL, NL` (lines 9–18) are (1); Challenge 36–56 equals Main 215–235, root `LorentzClass.lorentz_class_rigid`. Five `HasDerivAt` assumptions, positivity, the upper cutoff, three absolute bounds and the residual sign give simultaneous pointwise vanishing. The second conjunct checks only the three fixed-function claims in §1, despite the source comment. Main 238–285 supplies the derivatives, `f1` instantiated by $p^2\,\mathrm{dfL}=\dot f$; 286–334 bounds and specializes the plane kernel, taking the onto primitive of **one**, not of $p^2$. The witness follows at 335–340. The `sorry` at Challenge 57 belongs to the specification; Main imports Mathlib, not Challenge.

| Project and binding | SHA-256, statement then proof |
|---|---|
| A08e · reported submission 183 → 144 plain, 145 paranoid | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| A08e.2 · `LorentzRigid.lorentz_rigid`, Challenge 12–23 = [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) 80–91 · [reported submission 254](../../logs/028-new-root-bindings.md) → [223, 224, 225, 227, 230, 232 plain; 245 paranoid](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

The listed records say `accepted`, exit 0, with matching pairs. The [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) matches all 27 exported files across the jet, plane and flux projects, including Challenges, proofs, Statements, receipts, checksums, configurations and build inputs. Both [jet](../proofs/anec-small-lorentz/comparator.json) and [flux](../proofs/anec-small-lorentz-rigid/comparator.json) configurations select the respective single target, Nanoda and permitted axioms `propext`, `Classical.choice`, `Quot.sound`. Both use Lean `v4.35.0`; the [manifest](../proofs/anec-small-lorentz/lake-manifest.json) and [flux manifest](../proofs/anec-small-lorentz-rigid/lake-manifest.json) have identical resolved packages. Mathlib `inputRev` is `v4.35.0`; resolved revision, Lake request and export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. This does not reconstruct historical dependencies or caches. The [correctness report](lorentz-jet-rigidity.review2.md) reports zero errors/sorries on submission 183 and historical manifest warnings. Follow the [replay instructions](../proofs.md) in each named project; the raw run logs, exact historical comparator environment and pre-backfill history are not supplied. These are internal verification records, **not independently replayed**.

**Revision order.** The [earliest inspected public draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) hashes to `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10`. It and report 1 are present together at `6d93a11`; their within-revision order is unknown. Reports [1](lorentz-jet-rigidity.review.md), [2](lorentz-jet-rigidity.review2.md), [3](lorentz-jet-rigidity.review3.md) all address **that** draft ([bindings](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md)). The [subsequent revision](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44` is the [constituent cited by Track B](../../logs/029-draft-and-request-reconciliation.md), not this revision. No review transfers: separate correctness and physics checks of the revised digest, clean replay and human QFT-on-curved-spacetime review remain necessary before submission.

**Ancillary evidence, not proof inputs.** [Small6 §0, item 1](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/small6.md) matches the original SHA-256 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3`. Its domain is the entire inverse image of an interval of $q$ containing zero; only with that additional domain specification does surjectivity in §3.2 force the chart to be all Minkowski space. The [audit including H9](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/audit-G.md#L98-L101) now hashes to `9f51da970cefcf42961b1112da032a72004162112956707b87765a274bd0eb39`; its first 101 lines including final LF recover the earlier `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`. H9 separates the one-dimensional proof from computer algebra and the hand bridge.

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
3. Hawking, Hertog and Reall, [hep-th/0010232](https://arxiv.org/pdf/hep-th/0010232), (2.5)–(2.10), (2.14)–(2.18), (2.27)–(2.28).
4. Afanasev and Katanaev, [Eur. Phys. J. C 86, 826](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3).
5. Folkestad and Hernández-Cuenca, [arXiv:2106.09037v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.2).
6. Jacobson, Kang and Myers, [gr-qc/9503020v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27).
7. Woolgar and Wylie, [arXiv:1707.09058v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and following paragraph, (4.7), §5 proof after Lemma 5.2.
8. Nakayama, [arXiv:1211.4628v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion of (11)–(13), (16)–(18).
9. Parker and Simon, [gr-qc/9211002](https://arxiv.org/pdf/gr-qc/9211002), §3.1 (3.5)–(3.11).
10. Santos et al., [arXiv:0708.0411](https://arxiv.org/pdf/0708.0411), (3), (6)–(9).
11. Unchecked full texts: [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271) and [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X), [Simon](https://doi.org/10.1103/PhysRevD.41.3720).
