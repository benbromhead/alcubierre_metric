# Rigidity for a fourth-order Lorentz-invariant jet inequality on the real line

**Abstract.** We consider a positive profile transported by $\dot Q=p^2$ and a fourth-order differential inequality motivated by a conformal factor depending on the Minkowski quadratic form. For arbitrary real coefficients $\alpha,\beta$, three pointwise bounds with common upper bound $c\le 3/11$ force the first two profile jets to vanish on the whole real line. The difficulty is that the coefficient of the second jet differs from the function being differentiated twice. A product identity for $2m\theta$, where $m=pp_1-Qp_1^2$ and $\theta=-pp_1$, cancels the difference without estimating any curvature derivative. The theorem and its Lean verification concern real functions only.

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
 f=1-\alpha R/3=1-16\alpha m-8\alpha X,\quad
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

The last comparison is where $c\le3/11$ enters. No division by either parameter is needed. Write

$$
 \sigma=\dot f/f,\qquad e=4\beta B/f,\qquad h=4\beta A/f,
 \qquad Z=W/f=\sigma+(2-e)\theta .
$$

We have $|e|\le1$ and $h\le1$. By (6),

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

**Clause 2 and full nonvacuity.** The identity map has derivative one, and the stated constants give $m=X=R=N=0$, proving the three claims. For the full hypotheses, observe separately that $1>0$, all four remaining derivatives in (2) vanish with their right sides, and $u=v=0$. This witnesses clause 1's assumptions for **every** $0\le c\le3/11$ and every $\alpha,\beta$. For $c>3/11$ clause 2 still holds but does not supply the missing upper bound. This completes the proof.

The domain matters. On $\ell>0$, take $Q=-1/\ell$, $p=1/\ell$, $p_1=-1$ and $p_2=p_3=p_4=0$. Then (2) holds and $m=X=N=0$, so even $c=0$ works on this half-line, yet $p_1\ne0$. The threshold in the theorem is sufficient; no optimality is asserted.

## 3. Why these polynomials? A local illustration outside the theorem

Consider $g=\psi(q)^{-2}\eta$ in four dimensions, $\eta=\operatorname{diag}(-1,1,1,1)$, $q=\eta(x,x)$, with $\psi>0$ smooth. Here only, take $Q=q$, $p_j=\psi^{(j)}(q)$ and primes in $q$. Put $x_a=\eta_{ab}x^b$. In the convention

$$
 \mathrm{Ric}_{ab}=2\psi^{-1}\partial_a\partial_b\psi+
 \eta_{ab}\big(\psi^{-1}\Box_\eta\psi-3\psi^{-2}|d\psi|_\eta^2\big),
$$

substitution of $\partial_a q=2x_a$ and $\partial_a\partial_b q=2\eta_{ab}$ yields

$$
 \mathrm{Ric}_{ab}=u g_{ab}+8(\psi''/\psi)x_ax_b .
$$

The rank-one summand with an index raised has trace $8X$ and squares to $8X$ times itself. Thus the characteristic polynomial of $g^{-1}\mathrm{Ric}$ is $(z-u)^3(z-v)$ and its trace is $R$. This does not require diagonalizability at $q=0$.

For a null vector $n$, let $b=2\eta(x,n)$. To illustrate the sign convention, define just the null projection

$$
 E_{nn}= f\,\mathrm{Ric}_{nn}-\nabla_g^2 f(n,n)
 +\beta\big[(\mathrm{Ric}\,g^{-1}\mathrm{Ric})_{nn}-\tfrac23R\,\mathrm{Ric}_{nn}\big].
$$

The bracket is $(2u+8X-2R/3)\mathrm{Ric}_{nn}=-8m\,\mathrm{Ric}_{nn}$. Also $\mathrm{Ric}_{nn}=2b^2\psi''/\psi$ and the conformal connection gives $\nabla_g^2 f(n,n)=b^2(f''+2\psi'f'/\psi)$. Hence

$$
 E_{nn}=\frac{b^2}{\psi^2}\big[2(f-8\beta m)\psi\psi''-(\psi^2 f')'\big]
       =\frac{b^2}{\psi^2}N .
$$

For $b=0$ this projection gives no sign information about $N$. The calculation is local and is not part of the Lean result. The theorem starts with (2)–(3) on $\mathbb R$; it neither constructs a complete geodesic nor proves a global spacetime rigidity or averaged energy statement.

## 4. Relation to focusing and anomaly calculations

The ansatz itself occurs, with opposite signature and a minimally coupled scalar, in [Afanasev and Katanaev, *Lorentz-invariant cosmologies and black holes*, Eq. (2)](https://doi.org/10.1140/epjc/s10052-026-16100-5). [Folkestad and Hernández-Cuenca, *Conformal Rigidity from Focusing*, Lemma 1](https://arxiv.org/pdf/2106.09037v1) treat a complete geodesic of a zero-null-curvature background and the null curvature condition after rescaling. Here $T\ge0$ is not an assumption that $\kappa\ge0$. When $\alpha=0$, (4) does recover that sign since $1-8\beta m\ge1-4c/3>0$.

When $\beta=0$, $Z=2\theta+(\log f)^{\displaystyle\cdot}$ is the form of the generalized expansion in [Jacobson, Kang and Myers, Eqs. (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020v1), with area expansion $2\theta$ and entropy multiplier $f$. [Nakayama, Eqs. (16)–(18)](https://arxiv.org/pdf/1211.4628v1) uses positivity of the non-anomalous matter contribution for a warped geometry after removing the $\Box R$ anomaly by a counterterm. Here the fourth-order term remains.

The [flat Friedmann calculation](flat-frw-rigidity.md#3-one-corrected-expansion-two-estimates) uses a cubic in the Hubble parameter. In contrast, (5) uses $Q$ explicitly through $m$ and leaves a distinct coefficient $A=2(m-X)$ after differentiation. The point in the mixed case $\alpha\beta\ne0$ is this cancellation together with the simultaneous control of $A$ and $B$ by (3). The reciprocal argument and the abstract compensated focusing estimate are reused, not separate contributions.

## 5. Formal record (A08e)

Project `anec-small-lorentz`, root `LorentzClass.lorentz_class_rigid`. The frozen statement is at `Challenge.lean:36–56`; the submitted theorem begins at `src/Main.lean:215`. It instantiates `comp_kernel` and `riccati_weight` from the plane calculation with weight one. The following SHA-256 digests identify the exact revisions:

* `Challenge.lean`: `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`
* `src/Main.lean`: `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6`

Submission **183** records zero errors and zero sorries; the reported axioms are `propext`, `Classical.choice`, `Quot.sound`. Plain **144** and paranoid **145** both record `accepted`, exit code `0`, for this pair of digests. The `sorry` warning is for the frozen statement. Both logs warn that the Mathlib revision differed from the manifest. These are existing local receipts, not a fresh replay or a reproducible dependency lock.

The ancillary derivation and statement audit are `small6.md` §0.1 and `audit-G.md` §H9 (SHA-256 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3` and `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`, respectively). Neither expands the checked statement beyond §1.
