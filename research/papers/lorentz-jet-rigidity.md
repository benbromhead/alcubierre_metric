# Rigidity for a fourth-order Lorentz-invariant jet inequality on the real line

**Abstract.** As a companion note to [flat FRW rigidity](flat-frw-rigidity.md) (A08a), we consider a positive real-line profile transported by the jet laws $\dot Q=p^2$, $\dot p_j=p^2p_{j+1}$ ($0\le j\le3$, $p_0=p$) and a fourth-order differential inequality $N\ge0$ motivated by a conformal factor depending on the Minkowski quadratic form. For arbitrary real coefficients $\alpha,\beta$, imposing the jet transport laws, $N\ge0$, and three pointwise spectral/scalar bounds with common upper bound $c\le 3/11$ forces the first two profile jets to vanish on the whole real line. The difficulty is that the coefficient of the second jet differs from the function being differentiated twice. A product identity for $2m\theta$, where $m=pp_1-Qp_1^2$ and $\theta=-pp_1$, cancels the difference without estimating any curvature derivative, reducing the problem to the reused compensated focusing kernel of `anec-small-plane`. The theorem and its Lean verification concern real functions only.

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

**Clause 2 and full nonvacuity.** The identity map has derivative one, and the stated constants give $m=X=R=N=0$, proving the three claims. For the full hypotheses, observe separately that $1>0$, all four remaining derivatives in (2) vanish with their right sides, and $u=v=0$. This witnesses clause 1's assumptions for **every** $0\le c\le3/11$ and every $\alpha,\beta$. For $c>3/11$ clause 2 still holds but does not supply the missing upper bound. Note also that by (2), the conclusion $p_1\equiv0$ implies $p$ is constant and $Q(\ell)=p^2\ell+Q_0$ is onto $\mathbb R$ as a consequence, not an input. This completes the proof.

The domain and sign hypotheses all matter. On $\ell>0$, take $Q=-1/\ell$, $p=1/\ell$, $p_1=-1$ and $p_2=p_3=p_4=0$: then (2) holds and $m=X=N=0$, so even $c=0$ fails on a half-line. Dropping $N\ge0$ fails even on $\mathbb R$ at $c=0$ (for $\alpha=\beta=0$, $\psi(q)=2+\sin q$ gives a complete $\ell=\int_0^q\psi^{-2}ds$ with sign-changing $N$). The threshold $c\le3/11$ in the theorem is sufficient; no optimality is asserted. Analytically (outside the Lean receipt), a nonconstant full-line solution exists at $c=3/4$: taking $Q=-e^{-\ell}$, $p=e^{-\ell/2}$ and the $q$-jets of $\sqrt{-q}$ with $(\alpha,\beta)=(-1/8,-3/8)$ gives $(m,X)=(-1/4,1/4)$, $(R,u,v)=(-6,-2,0)$, $f=8\beta m=3/4$ and $N\equiv0$, yet $p_1\ne0$.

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

For a null vector $n$, let $b=2\eta(x,n)$. To illustrate the sign convention, define just the **residual null projection** (no full stress tensor or matter realization is specified here)

$$
 E_{nn}= f\,\mathrm{Ric}_{nn}-\nabla_g^2 f(n,n)
 +\beta\big[(\mathrm{Ric}\,g^{-1}\mathrm{Ric})_{nn}-\tfrac23R\,\mathrm{Ric}_{nn}\big].
$$

The bracket is $(2u+8X-2R/3)\mathrm{Ric}_{nn}=-8m\,\mathrm{Ric}_{nn}$. Also $\mathrm{Ric}_{nn}=2b^2\psi''/\psi$ and the conformal connection gives $\nabla_g^2 f(n,n)=b^2(f''+2\psi'f'/\psi)$. Hence

$$
 E_{nn}=\frac{b^2}{\psi^2}\big[2(f-8\beta m)\psi\psi''-(\psi^2 f')'\big]
       =\frac{b^2}{\psi^2}N .
$$

Along an unbroken straight null chord $x(\sigma)=x_0+\sigma n$ in an open Minkowski domain with smooth positive $\psi(q)$ and $b=2\eta(x_0,n)\ne0$, rescaling $n$ so that $b=1$ gives $q=q_0+\sigma$; the conformal geodesic affine parameter satisfies $d\sigma/d\ell=\psi(q)^2$, yielding (2) with tangent $k=\psi^2 n$, $\mathrm{Ric}_{kk}=\kappa$ and $E_{kk}=\psi^2 N$. Completeness on $\mathbb R$ therefore requires $\int d\sigma/\psi(q_0+\sigma)^2$ to diverge at **both** ends within the chart.

Two local examples illustrate the gap between (2)–(3) and a general spacetime statement:

* *Incomplete chords and $b=0$:* for the stereographic de Sitter patch $\psi(q)=1+q/(4L^2)>0$, $(R,u,v)=(12,3,3)L^{-2}$ and $E_{nn}=0$; choosing $\alpha=\beta=L^2/48$ satisfies (3) with $c=1/4<3/11$, and the null lines $x=\sigma n$ ($b=0$) are complete, yet every $b\ne0$ chord has finite affine distance to $q=+\infty$. For $b=0$ the projection $E_{nn}=0$ gives no sign information about $N$.
* *Nilpotent Ricci components at $q=0$:* at $q=0$, $x\ne0$, taking $\psi(q)=1-q^2/2+q^3/6$ and $\alpha=\beta=1$ gives $R=u=v=0$ and $N=30>0$, yet $\mathrm{Ric}_{ab}=-8x_ax_b\ne0$ and $\kappa=-2<0$. Thus the spectral bounds (3) do not bound frame components of a nilpotent Ricci part, and $N\ge0$ does not locally imply null convergence $\kappa\ge0$.

The calculations in this section are local and analytical, and are not part of the Lean result. The theorem starts with (2)–(3) on $\mathbb R$; it neither constructs a complete geodesic nor proves a global spacetime rigidity or averaged energy statement.

## 4. Relation to focusing and anomaly calculations

The ansatz itself occurs, with opposite signature and a minimally coupled scalar, in [Afanasev and Katanaev, *Lorentz-invariant cosmologies and black holes*, *Eur. Phys. J. C* 86 (2026) 826, Eq. (2)](https://doi.org/10.1140/epjc/s10052-026-16100-5). [Folkestad and Hernández-Cuenca, *Conformal Rigidity from Focusing*, Lemma 1](https://arxiv.org/pdf/2106.09037v1) treat a complete geodesic of a zero-null-curvature background and the null curvature condition after rescaling (building on null focusing and [Galloway's null splitting theorem](https://arxiv.org/abs/math/9909158)). Here $T\ge0$ is not an assumption that $\kappa\ge0$. When $\alpha=0$, (4) does recover that sign since $1-8\beta m\ge1-4c/3>0$.

When $\beta=0$, $Z=2\theta+(\log f)^{\displaystyle\cdot}$ is the form of the generalized expansion in [Jacobson, Kang and Myers, Eqs. (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020v1), with area expansion $2\theta$ and entropy multiplier $f$. Equivalently, in the Bakry–Émery notation of [Woolgar and Wylie, Eq. (1.1) and Theorem 1.6(i)](https://arxiv.org/pdf/1707.09058) with potential $-\log f$ and synthetic dimension $5$ in dimension $4$, the weighted null curvature contraction is $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$: at $\beta=0$ this recovers nonnegativity (though their global splitting theorem requires global null completeness, a null line and, in its §5 proof, weighted completeness, none of which are assumed at the jet level here), whereas for $\beta\ne0$ the term $8\beta m\kappa/f$ has uncontrolled sign prior to the $2m\theta$ compensation. [Nakayama, Eqs. (16)–(18)](https://arxiv.org/pdf/1211.4628v1) uses positivity of the non-anomalous matter contribution for a warped geometry after removing the $\Box R$ anomaly by a counterterm. Here the fourth-order term remains when $\alpha\ne0$ (and where $Q\ne0$).

This note is a short companion to the [flat Friedmann rigidity paper](flat-frw-rigidity.md#3-one-corrected-expansion-two-estimates) (A08a), which uses a cubic in the Hubble parameter and produces a single normalized coefficient in both quadratic terms. In contrast, (5) uses $Q$ explicitly through $m$ and leaves a distinct coefficient $A=2(m-X)$ after differentiation ($h-e=-8\beta X/f$ need not vanish). The sole new ingredient in the mixed case $\alpha\beta\ne0$ is this $Q$-dependent cancellation identity (5) together with the simultaneous control of $A$ and $B$ by (3). The abstract compensated focusing kernel (`comp_kernel`) and weighted Riccati blowup lemma (`riccati_weight`) are reused directly—specialized with weight $1$ and $\tau=4m$—from the earlier plane-symmetric project `anec-small-plane` ([Challenge.lean](../proofs/anec-small-plane/Challenge.lean), [src/Main.lean](../proofs/anec-small-plane/src/Main.lean), plain receipt 88 / paranoid 95), and are not separate contributions here.

## 5. Formal record (A08e)

Project `anec-small-lorentz` ([Challenge.lean](../proofs/anec-small-lorentz/Challenge.lean), [src/Main.lean](../proofs/anec-small-lorentz/src/Main.lean), [receipts.json](../proofs/anec-small-lorentz/receipts.json); see [replay instructions and archive limits](../proofs.md)), root `LorentzClass.lorentz_class_rigid`. The frozen statement is at `Challenge.lean:36–56`; the submitted theorem begins at `src/Main.lean:215`. It instantiates `comp_kernel` and `riccati_weight` from `anec-small-plane` ([Challenge.lean](../proofs/anec-small-plane/Challenge.lean)) with weight one and $\tau=4m$. The following SHA-256 digests identify the exact revisions:

* `Challenge.lean`: `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`
* `src/Main.lean`: `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6`

Submission **183** records zero errors and zero sorries; the reported axioms are `propext`, `Classical.choice`, `Quot.sound`. Plain **144** and paranoid **145** both record `accepted`, exit code `0`, for this pair of digests. The `sorry` warning is for the frozen statement (`Challenge.lean:57`). Both historical logs warn that the Mathlib revision differed from the manifest (exported pin `56a005855ea17e0b0958f73ec801ae140b0a1679` under Lean `v4.35.0`; see [proofs.md](../proofs.md)). These are existing local receipts, not a fresh independent replay. The analytical $c=3/4$ example in §2 and all conformal metric calculations in §3 lie outside the checked statement.

The ancillary internal derivation and statement audit (`small6.md` §0.1 and `audit-G.md` §H9, SHA-256 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3` and `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`, respectively) are not part of the exported `research/proofs/` archive and do not expand the checked statement beyond §1.
