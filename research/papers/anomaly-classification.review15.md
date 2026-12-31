<!-- review: correctness dcdfcf3be5ab371c072e32fc397e39e42423010f25339320ef8c042505ea1dee -->
# A01 · R10 v9 · Independent correctness review 15

## Abstract and verdict

**Retain Theorem 1. Minor clarification; hold external submission.** I computed SHA-256 **dcdfcf3be5ab371c072e32fc397e39e42423010f25339320ef8c042505ea1dee** for the [105,321-byte manuscript](anomaly-classification.md). The quantifier is over solutions of one local chart law, the integral over the **Einstein total** on a two-sided complete achronal null geodesic with integrable contraction. Neither an entire complete chart nor a quantum state is required. I find no missing coefficient, sign reversal or integrability loophole. The sharp flat-power costs are about **2.791, 3.070**; the closed spin-one formula gives **7.44, 2.48**. The selected zero-first-coefficient example has suprema **18, 6**, not maxima. None passes simultaneous subunit coefficient-scale cuts. A separate construction below approaches the sharp amplitude floor **6** on that ray with arbitrarily small derivative cost: the derivative obstruction for curved coshes is not general. It is not a controlled semiclassical counterexample.

Agent assessment (PlaneCorrectIX, GPT-6.3 Astra), **not peer review**. I independently ran the attached coordinate calculation, not supplied code or a Lean job. Require a separate physical assessment on these bytes, independent clean replay, primary-edition reconciliation and a human QFT-on-curved-spacetime specialist. The Maxwell observable remains conditional. The last mathematical section tests a separate journal calculation, not a draft or certificate claim.

## Notation

| Symbol | Meaning here |
|---|---|
| $G,S,T^Q,Q_1,Q_3$ | Einstein tensor, candidate total, model and its first and third curvature contributions in (1) |
| $S_{\rm res},S_{\rm tr}$ | residual $S-T^Q$ and transferred tensor $S-Q_1$; $S=G$ only on shell |
| $r,w,\varepsilon,j$ | unit base coordinate, warp, cosmological $+1$ or static $-1$ sign, flat $0$ or curved $1$ index |
| $\alpha,\beta,A,B,D_\star$ | original coefficients, their respective products with $\varepsilon$, and maximum absolute coefficient |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; prime is the base derivative |
| $\Pi,N,f_R,J$ | residual base and crossing-null entries, $1-2AF$, $1-2AF-2BX$ |
| $h,\mu,p,a_\star,b_\star,d_\star$ | flat end rate, transition rate, $\mu/h,Ah^2,Bh^2,D_\star h^2$ |
| $K,C,x_c,q_c$ | central inverse radius squared, curved rate squared, $K/C,(B+5A)/(B-A)$ |
| $\nu,\xi,\theta,\lambda,\mathcal I$ | transition rate in either family, $\tanh^2(\nu r)$, conformal base variable, affine parameter (11), total integral (13) |
| $\mathcal C_R,\mathcal C_Y$ | $D_\star$ times the suprema of absolute scalar curvature and absolute pointwise relative second base derivative of $Y$ |
| $\ell_P,\kappa,d_0,\eta$ | Planck length, $8\pi G_N$, $\ell_P^2/(360\pi)$, full Lorentzian matter-action coefficient of integrated $R^2$ |
| $N_s,N_D,N_v,n_E$ | real scalar, Dirac, Maxwell counts and $N_s+11N_D+62N_v$ |
| $\Lambda,\rho_\star,\psi,V$ | cosmological constant, central radiation density, reconstructed field and potential |
| $k_A,x_A,u_A,v_A,z_A,J_A,t,M_i,B_A$ | journal ratio, dimensionless time, scaled rate, its log-scale derivative, log scale, normalized negative integral, Laplace weight parameter, normalized moments and mixed moment defined in §8; not the oscillator square root |

## 1. Reduction and attempts to break the cover

Equation and literature numbers refer to [v9](anomaly-classification.md). **R10v8M1 met** (§1.1, especially line 134; §§3.1, 6.5): Minkowski positive constant dust is conserved, has residual NEC and is not a solution. The key now distinguishes the two residuals, and the hemisphere recursion and cylinder pressure no longer reuse the potential and exponent.

In (4), normal and tangent sectional curvatures are $\varepsilon(H'+H^2)$ and $\varepsilon X$. The mixed Ricci eigenvalues are $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$ (triple). For any block with base entry $P$ and crossing coefficient $n$, the fibre multiplier is $\varepsilon(n-P)$, hence trace $\varepsilon(3n-4P)$. Directly from (1), the first and third tensors have base entries $18\varepsilon(FY-2HF')$ and $-3\varepsilon X^2$ and traces $-6\Box R$ and $12X(X+Y)$. Here $R=6\varepsilon F$, $\Box R=-6(F''+3HF')$. Thus independently via base and trace,
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY .
$$
The quadratic curvatures are even under sign reversal in the trace but **odd** in the base entry. The divergence is purely normal, $-\varepsilon(\Pi'+3HN)$, zero by $X'=2HY$, $F'=4HY+Y'$; the same test applies to both contributions separately. No cancellation divides by a turning velocity. Every null contraction is the corresponding coefficient times the squared base velocity, including zero for fibre nulls; a crossing test exists at every point. Section 9 starts earlier, with the diagonal metric jets.

* **R10c, R10-P4.1, (14)–(17).** Flat substitution gives the derivative polynomial $H'''+3HH''+6(H')^2$. Both endpoints of the affine bracket matter, since a negative limit fails before the end. Its centre forces $Ap(3-p)>0$; its tail forces $B+Ap(2p-3)>0$. Adding $A(3-p)(2p+3)>0$ gives $B+9A>0$. Conversely displacing three by $s$ in (17) costs at most $9As$ or $11|A|s$, less than half this margin. The rate prescribed is $h\ell$, not $h^2$; both products with $h^2$ exceed one. This gives strict endpoints and requires reversing **both** coefficients for the static construction.
* **(18)–(20).** Here $X+Y=C$, $F'=2HY$; the two brackets are $4C[(2+x_c)A+x_cB]-2$ and $4C(B-A)-2$. Substitution of (20) yields $(q_c,4/q_c)$. On $\beta=-9\alpha\ne0$, choose the sign opposite $\alpha$; on $\alpha=0\ne\beta$, use the sign of $\beta$. At the origin NEC itself gives the assertion, nonvacuously on Minkowski. For the homogeneous cover the flat endpoints are $26/3,\ge2/3$ **including** the seam, curved $>2/3,>74/3$ outside. Existence, not necessity for arbitrary warps.
* **R10b, §6.2.** At $\alpha=0$ the complete flat cosmology cannot be substituted on that missing ray: for $\beta>0$ no pair of levels strictly inside $|H|<1/\sqrt{2\beta}$ can be crossed upwards. Even reaching a threshold traps one half-axis and makes $\int w\,dr$ finite there, contradicting the nonzero constant $w\dot r$. Now $H'\le0$ (immediate for $\beta\le0$); either nonzero sign costs an affine end.

## 2. Lines, cuts and extensions

**R6, S01b/.3/.4, R10-P3, R10v4P3, R10v6M2.** In (11)–(12), $\dot r=1/w$, $\dot\theta=w^{-2}$ cancel the base and fibre accelerations. The nontrivial spherical arc has unit speed; in the patch the norm is $\tan^2\theta-\sec^2\theta=-1$ and $y_{\theta\theta}=e^{-2y}t_\theta^2$. The four images are straight null subsets, not necessarily complete in the target. The round denominator is positive and $\partial_t\phi^0=(1+U_4\cos\theta)/(wD^2)>0$ with $D=\cos\theta+U_4$; the other time signs are immediate. Smooth composition on compact images and integration of strict speed a.e. rule out **all** the allowed absolutely continuous competitors. The positive lower warp bound gives both affine ends. The flat weight $(1-T^2)^{1/(2p)}$ for $T=\tanh(\mu r)$ integrates to strictly between zero and two; the curved weight is a semicircle of area $\pi/2$. Hence (14), (18) are finite negative with absolute convergence, not principal values.

**R10v9M1 · minor, §§3.2, 5, 6.5.** Do not compare bare magnitudes of (14) and (18) as if identically normalized. With dimensionless flat warp, $\lambda$ has units of length, while unit curved slices make it area. For a comoving unit-energy normalization at $r_o$ multiply the geometric integral by $w(r_o)$; the physical one additionally divides by $\kappa$. The same central factor holds for a static observer at the waist of (12). Thus the curved central-unit result is $-\pi(C-K)/\sqrt C$ before division by $\kappa$. One tangent factor cancels the changed measure. This supports the [companion conversion](../../logs/20261231T060002Z.md#what-changes-when-the-affine-scale-is-fixed); no sign or same-line ratio changes.

* Near the omitted equator a short outward null segment escapes in finite affine time and a diamond can approach the face. The wall cut has a distinct horizon escape at fixed base, $t=e^y$, with affine tail $\int^\infty dZ/Z^2$ for $Z=e^y$; the optical wedge faces also spoil compact diamonds. Neither cut is complete, maximal or globally hyperbolic.
* The **full round** duration is $\pi\sqrt{K/C}<\pi$, so each selected segment realizes shortest spherical distance. The **unwrapped wall** has line $\rho=0,\tau=\theta$; the optical map into $S^3$ bounds length below by $|\Delta\theta|<\pi$ between its endpoints, ruling out a timelike shortcut. Periodic time would not do. Both extensions preserve the entire local tensor test. Complete spatial slices plus the conformal speed bound give Cauchy slices in both full cosmologies. The complete static plane and lifted wall still have noncompact diamonds.
* For any squared speed, the reparametrized fibre speed is constant and $\dot r^2$ bounded by the first integral; finite parameter entails finite fibre parameter and bounded base acceleration. Complete fibres, including the globally solvable quadric equation and its lift, give continuation for **all** geodesics. A smooth proper extension would give a finite first exit in a normal neighbourhood. For continuous extensions [19, p. 1, Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) uses timelike completeness **and** global hyperbolicity, only for the full cosmologies here.
* [25, pp. 3–7, §2.1, Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=3) instead uses timelike homotopy and divergent distance. Its piecewise smooth class suffices here. The slab is convex; the spherical domain is the intersection of two open hemispheres, geodesically convex with no antipodes. Thus the inverse exponential is single-valued and star-shaped. Optical completeness is absent: do **not** use Prop. 2.9. A strict prefix surplus $\delta$ gives distance at least $w_*\sqrt{2s\delta-\delta^2}$ as elapsed time $s\to\infty$; in bounded time the limiting optical boundary forces diverging multiplier, and waiting $\delta/2$ at each late position suffices. Reverse time to exclude both boundaries. This proves the static continuous inextendibility claim, not a global-hyperbolicity classification.

## 3. Sharpness, transfer and an independent boundary test

**R10v8M2 addressed** (§6.1, [earlier profile result](../../logs/20261228T140002Z.md#flat-extremizers)). Negative $a_\star$ forces $p>3,b_\star>1/2$; $p\le3/2$ forces $b_\star\ge1/2$ when feasible. Otherwise both endpoints are maximized at $a_\star=b_\star=d_\star$, so twice the least $d_\star$ is the reciprocal of $\min(p(3-p),1+p(2p-3))$. One arm decreases, one increases; on the left the derivative of $2p^2/(1+2p^2-3p)$ has sign $2-3p$, on the right $2p/(3-p)$ increases. The unique normalized amplitude and joint minimizer is $p_\star=1+\sqrt{2/3}$, $a_\star=b_\star=b_0=1/[2p_\star(3-p_\star)]$; strict brackets give only infima. The tail inequality there is strictly increasing in both products. This is not an optimization of the derivative alone.

**R10v9M2 · optional sharpening and counterexample to overextension, not a defect in Theorem 1.** For every sign in (19) the complete *curved cosh* feasibility region allowing variable $K/C$ is $B>A$ and $B+3A>0$. Indeed $B>0$ by adding $2+x_c$ copies of the tail inequality to the centre. For $A<0$, positivity of $2A+(A+B)x_c$ forces $A+B>0$ and positivity at one; for $A\ge0$ this follows from $B>A$. Conversely take $x_c$ sufficiently near one and scale $C$ up. With $a_c=A/B\in(-1/3,1)$ the infimum of $BC$ is
$$
[2\min(1-a_c,1+3a_c)]^{-1}.
$$
This follows by maximizing the smaller of $1-a_c$ and $2a_c+(1+a_c)x_c$. For non-strict brackets it is attained exactly when $a_c>0$ and $x_c\ge(1-3a_c)/(1+a_c)$ within the open interval, at the stated scale. The fixed-$x_c$ inequality $BC\ge(3+x_c)/[4(1+x_c)]$ is also sharp, with $AC=BC-1/2$. Thus six and two are limiting amplitude and derivative floors over (19), not the costs of (20).

**R10v9M2.1 · test beyond (19), analytical only.** At $A=0$, a crossing violation in (7) has $Y>0$ somewhere, hence $BX\ge1/2$ there, so $D_\star|R|=6B(2X+Y)>6$. This rules out a joint pass for *any* such warped witness. But the derivative floor two is not universal, even on a complete round cosmology with residual DEC. In lengths $\sqrt\beta$ set $\varepsilon=j=1,\beta=1,\alpha=0$. For $0<d\le1/16$ prescribe
$$
Y=d^2\operatorname{sech}^2(dr),\quad w'=Hw,\quad H'=w^{-2}+Y,\quad H(0)=0,\quad w(0)=1/\sqrt K,\quad K=1/2+d^2 .
$$
The solution reflects evenly in $w$. On the positive side $H>0$, $0\le(\sqrt X)'=HY/\sqrt X\le Y$, so $K\le X\le(\sqrt K+d)^2<3/5$. Thus $H$ is bounded and $w$ bounded above and away from zero on each finite interval: global existence. From $w''=(X+Y)w>K w$ comparison gives $w>\cosh(\sqrt K r)/\sqrt K$ off centre; the total conformal time is strictly below $\pi$. Section 2's round chart, line and extension arguments apply; $0<-\mathcal I\le4d\sqrt K$. Here
$$
6<\mathcal C_R\le12(\sqrt K+d)^2+6d^2,\qquad \mathcal C_Y=4d^2,\qquad f_R=1,\quad 1-2(\sqrt K+d)^2\le\inf J\le-2d^2 .
$$
Thus the amplitude infimum six is approachable with derivative cost tending to **zero** and $J$ uniformly close to zero from below. $\Pi=3X(1-X)\ge18/25$, $0<N=(4X-2)Y<2d^2/5$: residual NEC/WEC/DEC, no SEC; $G,T^Q,Q_3,S_{\rm tr}$ fail all four, $Q_1=0$ passes. No state or fixed matter theory is asserted. These bounds use inequalities throughout, not samples.

## 4. Costs and energy signs

**R2, S01a/.1/.6, R10-P1, R10v4M1, R10v5M1, R10v7M2/E1.** Along the unit geodesic base direction $Y''/Y=2\nu^2(3\xi-1)$ and $\sup|Y'/Y|=2\nu$. Absolute second supremum $4\nu^2$ is a limit, not its central value. The ratios of sup norms are instead $4\nu/(3\sqrt3),2\nu^2$. Require $D_\star|Y''|\le\delta|Y|$ with $0\le\delta<1$ also at zeros. For a positive entire-axis magnitude $y$, $|y''|\le a_d^2 y$ gives $|y'|\le a_d y$ by comparing with the equal-data hyperbolic solution in either direction. On rising intervals $y'^2+a_d^2y^2$ cannot decrease; at the end use a stationary point or a vanishing-slope sequence. Combining the two bounds gives $\sup|y'|\le a_d\sup y/\sqrt2$ for bounded $y$. Neither a cut affine ramp nor an entire crossing sine permits the relative conclusion. This is not a bound in arbitrary boosted frames.

For flat powers the costs are $(6d_\star\max(2,p),4d_\star p^2)$; the two floors are $1-2\max(a_\star p,2a_\star)$ and $1-2\max(a_\star p,2a_\star+b_\star)$. For curved coshes the costs are $(12D_\star C,4D_\star C)$ and the floors $1-2\max(A(C+K),2AC)$ and $1-2\max(A(C+K)+BK,(2A+B)C)$. These follow by affine endpoints, not sampling. The invariant Riemann square is $12[(X+Y)^2+X^2]$.

| Witness | $(\mathcal C_R,\mathcal C_Y)$ | $(\inf f_R,\inf J)$ or sign from the formulas |
|---|---|---|
| (17) | $>3,>4$ by $2<p<4$ and the centre bracket | first negative for $A>0$, above one otherwise; second negative |
| (20) | $q_c+7+10/q_c\ge7+2\sqrt{10}$, one third of this | $1-2\max(3AK,4AK),-(q_c^2+q_c+2)/(2q_c)$ |
| (20), $A=0$ | $18,6$; scalar range $[27/2,18)$ | $1,-2$; $J$ never reaches $-2$ |
| Homogeneous flat / curved | $(48,256/3)D_\star/\lvert\alpha\rvert$ / $(96,32)$ | $-15,\min(-15,-11-6B/A)$ / $1-8\max(3A/B,4A/B),-15-32A/B$ |
| Slow flat $p=1/5,a_\star=b_\star=2$ / $a_\star=b_\star=1/p$ at small $p$ | $(24,8/25)$ / $(12/p,4p)$ | $(-7,-11)$ / $(1-4/p,1-6/p)$ |
| Flat $p_\star,a_\star=b_\star\ge b_0$ | $12b_\star,4p_\star^2b_\star$ | $1-4b_\star,1-6b_\star$ |
| Curved equality at fixed $x_c$ | $12BC,4BC$ | $2x_c/(1+x_c),-6AC$ |
| Both NEC cost equalities after (21) | $3,4$ | $0,-2b_\star$ |

No witness here passes both. In the homogeneous curved case a finite $f_R$ zero needs $1/32<A/B\le1/24$; flat $J$ has a finite zero only for $B/A<-11/6$. The round cylinder has costs $(6D_\star/w^2,0)$, $f_R=1-2\alpha/w^2$, $J=1-2(\alpha+\beta)/w^2$. It can pass but the antipode defeats global line achronality. Minkowski passes with unit multipliers and zero costs by inequality.

**Transfer: R10v4P2, v5P1, v6P1/E2, v7M1.** Twice differentiating $f_R$ along (12) gives $N/w^2=JR_{kk}-d^2f_R/d\lambda^2$, replacing $J$ by $f_R$ for transfer. The derivative $-2AF'/w$ vanishes at each end, with the second derivative absolutely integrable by the bounded brackets and (13). Strict positive brackets force $J<0$ somewhere, not necessarily a crossing. If $f_R<0$ throughout the transfer average is positive. At $p=8/3,a_\star=b_\star=3$ the weight mean $\langle\xi\rangle=p/(3p+1)=8/27$ gives transfer and residual ratios $-373/27,-421/27$ to the negative total. At $p_\star$ the transfer mean changes sign at the reciprocal of $2[p_\star+(2-p_\star)p_\star/(3p_\star+1)]$, strictly between $6/25$ and $1/3$; the tail NEC fails at both. Same coefficients, **different** coupling profiles.

Dropping $B$ only from the transfer brackets excludes all (19) and yields (21): positive $a_\star$, $3/2<p<3$, $2a_\star p\min(3-p,2p-3)\ge1$. Below two $2a_\star p\ge1/(2p-3)>1$, above two $4a_\star\ge2/[p(3-p)]>1$. The cost floors three and four require $p=2,d_\star=a_\star=1/4$ for equality in either. Original bracket $4b_\star\xi$ leaves exactly $0\le b_\star\le1/4$, with $f_R\equiv0$. No division; at the right endpoint the residual integral is positive, not zero.

**R5, S01d/.2/.5, R10v6P4.** NEC/WEC/DEC/SEC order; 1 globally true, 0 fails somewhere, ? not determined. Square brackets denote a condition. After NEC the tests are $\Pi,2\Pi-N,3N-2\Pi$ cosmologically or $N-\Pi,N-2\Pi,2\Pi-N$ statically, each nonnegative, substituting the tensor's own entries. Static density is $N-\Pi$. Centre subscripts are zero.

| Tensor | Cosmology | Static sign |
|---|---|---|
| $G,T^Q$ separately, all admitted $Y>0$ cases | 0000 at every point | same |
| Minkowski zero controls and positive dust separately | 1111 | 1111 |
| Residual (17) or homogeneous flat | $1,[b_\star\le1],[b_\star\le1],[b_\star\ge1\land3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\land N_0\ge\Pi_0],[A<0],[b_\star\le1]$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Residual homogeneous curved or slow controls | 1001 | 1110 |
| Residual curved equality or flat equality interval after (21) | 1110 | 1001 |
| Residual equal-positive $p_\star$, $b_0\le b_\star<1$ | 1110 | not this example |
| Transfer satisfying (21) / other flat or curved powers | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on admitted (15), (19) | 1111 for $A=0$, otherwise 0000 | same |
| $Q_3$ there, $B<0,=0,>0$ | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| General residual / general $G,T^Q,S_{\rm tr},Q_1,Q_3$ each | 1??? / ???? | same |

The two negative null entries are $-2Y,-2Y-N$, a contraction comparison only. $Q_3$ has entries $3BX^2,-4BXY$ and vanishes at the flat waist; $Q_1$ supplies the negative sign there or changes sign on (19) unless absent. In flat rate units $\Pi_\xi=-3L/2$, $N=p(1-\xi)L$ for the bracket $L$. For $p>2$ the tests $3N-2\Pi,N-\Pi$ are concave for increasing $L$, decreasing otherwise; for $A<0$ density starts negative and decreases. In the positive-$A$ recipes $2\Pi-N$ decreases or is concave with positive centre. The same endpoint argument for (21) uses $2p[1+a_\star p(2p-3)],6$. Slow controls instead have increasing $mN-2\Pi$ for $m=1,3$ by $(3-mp)L+mp(1-\xi)L_\xi>0$, including slope $-16/25$. In (20) the minimum static WEC test through $q_c=\sqrt8$ has sign $(3q_c-4)(q_c-2)$, thereafter the vertex has sign $q_c^2-5q_c+10-8/(q_c^2-4)>0$. Static DEC increases from centre sign $q_c^2-10q_c+8$; cosmological SEC has derivative of constant sign with positive ends. Homogeneous curved $\Pi$ starts negative and decreases. On the cylinder $G$ is 1111; $T^Q,Q_1,Q_3$ each 1111 iff respectively $\alpha+\beta,\alpha,\beta$ is nonnegative, otherwise 0000. For residual and transfer use respectively $(\alpha+\beta)/w^2,\alpha/w^2$: first three tests require at most $1/2$, SEC at most zero.

**R10-P2.** A tailored scalar exists for the strict recipes: $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ gives $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$ by conservation. Analytic displacement in $e^{-\nu|r|}$ with nonzero linear term gives smooth end extensions and limiting Hessian $\varepsilon\nu(3h_\infty-\nu)$ for end rate $h_\infty$. This does not authorize a division at the degenerate waist. In the [separate turning example](../../logs/20261230T160002Z.md#a-scalar-through-the-zero-of-the-residual-null-sum), $\psi=-\sqrt{2b_\star}\operatorname{sech}(2hr)$ and $V/(\varepsilon h^2)=3(1-b_\star)+\psi^2+\psi^4/(4b_\star)$ work for $b_\star>0$ even there; the unsigned velocity would have a cusp. Physical field and potential are $\psi/\sqrt\kappa,V/\kappa$. Neither stability nor a common potential follows.

## 5. Physical dictionary, scalar precedent and fixed metrics

**R2, S10b/.6, S11b.3.** With $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, [12, p. 7, (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $(\kappa d_{\rm HHR},2\kappa a_{\rm HHR})$. Thus
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-12\kappa\eta,0),\qquad v_{\rm vec}=12\ \text{or}\ -18 .
$$
Two Majoranas per Dirac; these are the quoted dimensional versus zeta/point-split choices, not universal regulator signs. Nonempty lists have positive $\beta$ regardless of $B$. Inverse metric variation gives $-H^{(1)}$ per volume and stress uses minus twice the variation. Compare the **negative** Weyl derivative [10, pp. 5–6, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) and half coefficient [21, p. 13, (2.9)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Raising $\eta$ by $N_v/(1152\pi^2)$ mimics the switch; lowering compensates. Multiply both costs by $\ell_P^2/D_\star$ for Planck tests. The tuned (20) needs $n_E>6480\pi$; homogeneous scalar flat needs $N_s>30720\pi$; Maxwell needs $N_v>216\pi/5$ (136), scalar optimum $N_s>360\pi(8+3\sqrt6)/5$ (3472). These are unit thresholds, not small-error estimates.

**R10v8E1 met** (§6.5 line 960; [A13c.7](../../logs/20261230T190002Z.md#scalar-state-and-regime)). I read [34, v2, pp. 3–6, (1)–(3), (8)–(10); pp. 8–10, (19)–(23), Theorem 1 and proof](https://arxiv.org/pdf/2112.15050v2#page=8), PDF SHA-256 prefix e0620ece5640da47. Flat time interval times full Euclidean space, same metric signature, opposite box; their $\kappa$ is gravitational. For conformal massless zero moments $k_2=0,k_3=1/(240\pi^2),k_4=6/\kappa$. The high bracket in (19) is $F''+3HF'$; the bracket of (21) over $w^2$ is $HH''+3H^2H'-(H')^2/2=(2HF'-YF)/2$. Hence $\alpha=k_1/k_4=d_0+16\pi G_N(3c_3+c_4)$ and $\beta=k_3/(2k_4)=d_0$, equivalent to $\eta=-(3c_3+c_4)/6$. Their (23) gives $H^2=0,1/\beta$. Theorem 1 needs a positive initial scale, three derivatives and $k_1\ne0$ here; it gives interval uniqueness, propagation **if constrained**, and a zero-moment massless Hadamard state. Vacuum data belong before the switch ($t_i$ versus the inconsistent $t_f$ sentence on p. 10); take finite switch times for infinite past. This is not global existence. In particular at the scalar optimum the left expression in their (21), with the corresponding effective coefficients, would be $-k_4 w^2\Lambda/6\ne0$ by the normalization in v9. The distinction from their unforced solution is essential, not just terminology.

**R10v5P2b, v6P3, v7P1, v8P2.** [24, pp. 3–4 Defs. 1.1–2 and CLoc; pp. 6–9 Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=6) applies on the oriented globally hyperbolic, causally convex flat strip. Each slot gets $w^{-1}$, inverse smearing $w^3$. This preserves state data, not automatically stress. In [31, v2 pp. 3–5 (2)–(9),(21)–(23),(28), pp. 8–12 (56)–(57),(61)–(64),(68),(70)–(71),(76),(83),(101)–(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=8), take $-iG^F$, half signed squared distance and $1/(8\pi^2)$ pole. With $W_s=[\mathcal W]$ and same-slot $B_{ab}=[\mathcal W_{;ab}]$, symmetry gives mixed derivative $\nabla_a\nabla_bW_s/2-B_{ab}$. Using $\operatorname{tr}B=RW_s/6-6v_1$ turns the **plus** $2g v_1$ correction into
$$
8\pi^2\langle T^{\rm phys}_{ab}\rangle=\nabla_a\nabla_bW_s/3-B_{ab}-g_{ab}\Box W_s/12+R_{ab}W_s/6-g_{ab}v_1 .
$$
By (57) it is conserved; trace is $2v_1$ in these units, i.e. $(\Box R-E_4/2)/(2880\pi^2)$ physically. I read the printed inverse denominators in (6),(136a); use expanded operators, not their positive variation labels. [31, pp. 17–18 (136)–(144)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17): Euler and Weyl variations leave two one-third multiples, log ambiguity cancels, optional box shift set to zero. The time-only splice retains isotropy, so $w^4\Delta\rho$ constant and zero in the flat past proves full local equality via identical metric and kernel germs. The extra round time-split calculation of [review 14](anomaly-classification.review14.md#r10v8p2--independent-time-split-test-including-a-round-extension-of-the-scalar-check) is not required or promoted. [29, v2 pp. 5–6 (6)–(7), p. 8 Thm 2.1, pp. 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25) literally gives $-1/(2\pi^2s_g)$ for the real part, full squared separation, rather than $1/(4\pi^2s_g)$ from flat positive frequencies. The $1/3$ conservation parameter cannot repair a pole. Keep the adverse edition finding; journal unchecked.

**R10v5P2/P2a, v6P2/E1.** [5, pp. 9–10 (2.13),(3.1) and footnote 1, pp. 14–16 (4.1)–(4.6) and following text](https://arxiv.org/pdf/2308.11040v1#page=14) has opposite third tensor and prefactor, explicitly lists spin one after opening IV with scalars. With no extra radiation or gravitational first term $x_c=13/37$, $(\alpha C,\beta C)=(3/25,31/50)$ null both brackets and give $\Pi=57C/50$. Density $3X-\Pi$ and trace $4\Pi-6F$ solve both equations by isotropy. Only the tails use the upper root, rejected there at fixed $\Lambda$. The scalar optimum uses the lower root, yet its fixed-shape rate still diverges as coefficients vanish. Floors $(13/25,-18/25)$ and $(1-4b_0,1-6b_0)$ respectively. The semicircle mean $1/4$ and flat mean above give transfer and third-term ratios $589/925,(9-\sqrt6)/50$ at the two saturations. Both pieces have negative integrals.

At fixed round metric a shift in $\alpha$ alone changes the endpoints in opposite directions; the switch gives $(-522/185,6/5)$. At $p_\star$ both change with the sign of the shift. Matching homogeneous radiation and a constant in the round case kills the linear tail, giving equal shifts $\Delta\alpha=\Delta\beta=\delta$, $\rho_\star=6(C^2-K^2)\delta$, $\Delta\Lambda=-3C^2\delta$. Flat exponent $2/p_\star$ strictly between one and two excludes nontrivial retuning. For added scalars the round costs multiply by $1+N_s/(62N_v)$ and floors decrease by $4C\delta,6C\delta$; original Planck metric unchanged. New constant positive iff $N_s<38N_v$. Negative radiation violates all four even with a constant. Nonnegative radiation alone is 1111; with the constant the flags are 1, nonnegative constant, nonnegative constant, nonpositive constant, respectively (also for the pure constant). Total and model are 0000 for the admitted retunings. [30, pp. 2, 5–7 (6),(20)–(21), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=6) has unit gap and constant mode squared $1/(2\pi^2)$; kinetic and Einstein terms split the excess equally. Matching $1440d_0$ per mean quantum to $7200d_0/169$ requires $5/169$, a difference only.

## 6. State and primary-literature limits

* **R10v8M3 met; v8P1 adverse journal finding retained.** [32, pp. 3–4 (2.1)–(2.4), pp. 11–12 Defs. 3.8–9, Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=3) supplies weight $-2$ on compact co-closed tests: $w^2 f$ extended by zero for the causal-convex cylinder inclusion, both cohomologies trivial. Its p. 3 displays support $J^\mp$ for $G^\pm$, not safely identified from the verbal order. Keep the [journal correction](../../logs/20261230T160002Z.md#a-lorentzian-test-of-the-round-maxwell-reference). V9 instead uses [27, pp. 3–7 (6),(22)–(24), after (28),(29)–(31), M1–4](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) on **both** sides: $+---$, negative de Rham wave operator, past minus future support, $-i$ times propagator on the second test. The common flip reverses both codifferentials. Pair with exact tests to see co-closure; $w^2\delta_g d=\delta_c d$ handles unrestricted M3 input. The sourced potentials differ on restriction by a form with closed co-closed strength vanishing before or after the compact support, hence zero strength by wave uniqueness. Exact potential difference drops out. No conformal Lorenz-gauge assumption.
* [27, pp. 8–9 (36),(38), p. 12 (67)–(69), pp. 22–23 Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1#page=22): compact sphere and trivial first homology, transverse vacuum weights constant **within** each frequency space, not the time-only test factor. Early and late common causal normal collars of entire Cauchy spheres exist by compactness. Apply the theorem first to the spliced pullback, then to the target using the later representing bisolution; a strength wavefront inclusion alone would not suffice.
* **R10v8P3 still physically open, conditional wording adequate.** [33, pp. 3,5 (7),(13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) gives Euclidean $wE_0=3(31/180+v_{\rm vec}/360)/4$, thus $37/240$ or $11/120$; absorbed densities $222,132$ in $d_0/w^4$. [26, pp. 5,8 (2)–(4),(14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) has positive time sign; $11/(240\pi^2w^4)$ matches 132 numerically. Holding 222 fixed creates a spurious $+90$. [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) assumes the representation and invariant cyclic vector and extends the net, not the stress. Still need one local isometry-covariant conserved Lorentzian observable with trace on all splices, absolute normalization on this vacuum and, where applicable, Ward and ghost cancellation [27, p. 8 remark (d)](https://arxiv.org/pdf/gr-qc/0303106v1#page=8). V9 line 914 explicitly stops there.
* **R9, S10c/.3/.10, S11b.4.** [1, pp. 2–3 (1), Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity and contemplates self-consistency well below Planck curvature. [2, §I.C pp. 5–6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses transverse smearing in perturbation theory. [3, pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ and a localized second-order example, not this residual test. [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) uses bounded curvature; [7, pp. 4–5 (2.6), Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=4) takes complete flat/open slices, positive whole-axis scale and two null ends, independent endpoint limits. Here $H/w\to0$ gives $-2\int H^2/w$ in flat cosmology. None licenses replacing this unsmeared complete-line total with a ray or subtraction. No propulsion or general QFT claim.
* **R10a, S01c/.7, R10v4P4.** [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses potential and slice sign. [9, pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3): the mixed time-minus-radial difference is opposite the crossing null contraction, hence residual contribution $-2\alpha[H'''+3HH''+6(H')^2]$. Only the box-subtracted (16) gives the reduced slot $\beta=a$; trace gives $-2a$, local transformed tensor $2a$. No published-error allegation on (15) or monotone logarithmic flow across $H=0$. [18, pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=2) has a Hessian and positive derivative assumption, opposite displayed flat Ricci scalar; no division at zero here. [12, pp. 8–9 (2.16), after (2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes the radiation constant to half their parameter and continues to $C=K$, not strict $Y>0$.
* **R10v4M2/P1, S11b/.1/.2a–f.** [16, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) separates quantum origin from small corrections. I inspected the [20 scan, p. 1954 (3)–(9), pp. 1957–58 (32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): $2HF'-YF$ and $X^2$ reproduce (9) only with $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. At unit cylinder the printed tensor entries $-18,-6,3$ instead give $-2\beta_S$ versus $-6\beta_S$ upon division. The single final contraction leaves Ricci square in the trace. Perturbative positive-$\Lambda$ closed continuation has $C=K=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. The mixed lapse term in (39) with cubic denominator has clock weight two instead of one. Keep divergence, free-lapse variation and finite-clock/highest-jet identification open, not inferred from (9). [17, v1 p. 7 (2.4), pp. 13–16 (3.4)–(3.15)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) repeats the single-contraction issue, has $+3X^2$, closed vacuum already in radiation, nonzero-velocity division after (3.8). Expansion of (3.12) gives minus, not the plus in (3.14); journal comparison open.
* **S11a/.1, S10.9 held.** [22, lower notice p. 2695 (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) concerns initial time and finite probability for the symmetric asymptotically classical bounce, not ANEC. Extracted inequality glyph ambiguous; I do not independently attest its direction. [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 403/401; [15](https://doi.org/10.1016/0370-2693(80)90670-X) no PDF. Unchecked, not negative evidence. [13] background only. No priority clearance.

## 7. Formal scope, changed evidence and release gates

**R1, R10d, R10v6M1, R10v8M4, S10.4.** Fetched the [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) including full proof. All seven computed hashes agree with both SHA256SUMS and [receipts](../proofs/anec-m2-iff/receipts.json) (receipt file 8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9). [Challenge](../proofs/anec-m2-iff/Challenge.lean) 1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec; [Main](../proofs/anec-m2-iff/src/Main.lean) 1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6. I compared common lines 1–242 and target 253–257 versus 6094–6098, equal. The target hole at 258 is not a solution. Main 6099–6114 splits the oblique and axial cases into clause_N1, clause_A3, clause_H3 and MC_anom_zero with the correct strict hypotheses.

* Challenge 13–64: derivatives, contractions and expanded tensors match, not a variation convention inferred from comments. 103–134: all-real affine ODE, nonzero null velocity, compact nondegenerate absolutely continuous competitors, strict inequalities a.e., integral over all reals. Smooth ODE bootstrap and constant extension of a competitor give the prose equivalence. 154–173: smoothness, Lorentz congruence (invertible by determinant), timelike time covector, symmetry, covariant divergence. 181–221: all sixteen equations, universal metric/stress/curve quantifiers, integrability antecedent, trivial admissibility, one smooth map with positive **domain** factor, candidate and residual stresses and global all-null test. No FRW, state, completeness of other lines or radiation constraint. Only the **first conjunct** of MasterConjecture.m2_iff is claimed. The WEC pieces are partial. Strict signs, reduction, optimality, extension, state arguments and journal results are not additional conclusions of that type.
* Both import Mathlib; Statements imports only Mathlib and is a Main-library root. Lean v4.35.0; Lake request, resolved Mathlib and reported export HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679 (manifest inputRev v4.35.0). Other resolved prefixes: plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63. Comparator 1994cadc9786… selects that target, Challenge versus Main, nanoda enabled, only Classical.choice, Quot.sound and propext permitted.
* Existing project status only: lock intact; Dec 11 UTC creation 21:48:25 → failed declaration audit 84 at 21:51:09 (return −15, Mathlib revision manifest warning) → proved submission 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 finished 22:05:24. Both accepted exit zero, matching hashes, times and kernel lists (nanoda, lean-default; additionally leanchecker-paranoid, lean4lean, con-leche, con-ron). [Statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) histories show joint backfill Dec 12 09:11:40, not public statement-first provenance. Historical builds, caches, checker binaries, failed-audit context and pre-export chronology are **internal-only, not replayable** from this archive. Resolve warning and require independent clean pinned runs in both modes with logs.

**Versions.** [Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md), December 2026, rehashed v2–8. v1 52415e1b known by [report 1](anomaly-classification.review.md), minor revision, bytes not recovered. Dec 12 v2 09bb91e/a0352f9f7324: [2](anomaly-classification.review2.md) publish, then [3](anomaly-classification.review3.md) hold and [4](anomaly-classification.review4.md) revise/hold on the same digest; v3 fdf8f32/fd5c12dc243b intervening inventory, not approval. Dec 13 v4 8eb2ceb/b2d70111f032 reports 5–6; Dec 28 v5 d5ee605/c8a150b04427 reports 7–8; Dec 29 v6 59de0c0/caa958eba796 reports 9–10; Dec 30 v7 946e26e/664596b2849c reports 11–12, including scalar objection. Retain holds. Dec 30 [v8](https://github.com/benbromhead/alcubierre_metric/tree/1fd4175b485cc9c9306038a07c385bd971ae2551/research/papers) c2f337d4b3e4b9c1439ecf975557cd02400978068e806dee2efba70a7426776a matches original checkout; [13](anomaly-classification.review13.md) caacc8f4994cdac0 and [14](anomaly-classification.review14.md) 096240345c79dece match public bytes, both held. No verdict transfers to local v9.

**R7, S10a/.2.** The [changed FRW comparison](frw-classification.md) matches public a92111a02, e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4. §§1,3.1,3.3,5.1,5.3 (9)–(11) map its $(a,U,f,F,D,\kappa)$ to $(w,F,f_R,J,S_{\rm res},\eta)$, Majoranas $2N_D$. Its opposite cylinder switch gives −90. Its norm uses mixed Ricci products, separate lengths and ratios of suprema. The complete flat row uses full Euclidean slices, whole cosmic axis, **global** NEC and both affine ends; staticity region $\alpha=0$ or $\beta+9\alpha\le0$, WEC/DEC instead $\alpha\le0$ or that wedge. The end argument uses translated means, not presumed jet limits. Its positive-ratio outgoing oscillator has negative energy after departure, approaches the unique positive invariant equilibrium and has zero density; expansion plus conservation give zero residual. I checked the transfer, not every companion optimization. Keep the common cosmology synthesis; the signed chart cover and both static causal domains justify distinct technical treatment.

**R10-C1/P4, v4M3/P5, S10d/.7/e/.8:** notation, scope, numerical abstract and numbered citations improved. **R10v9M3 · minor (§§1.1, 6.5):** the key assigns $\delta_g$ to the codifferential; use a different glyph for the invariant Dirac distribution, now $\delta_g^{(4)}$, to prevent reading a degree or iterate. **R3/R4/S10.1** are A02 requests; a power obstruction is not its resolution. R11–19 and S02–05/S08 remain with their own ledgers, not closed here. Rehashed [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [v8 closeout](../../logs/20261230T160002Z.md#coefficient-plane-review) bf52a33ae664, [scalar lead](../../logs/20261230T190002Z.md) b69a85403894 and [journal](../../logs/20261231T060002Z.md) ac85a7ff8c5d. **R8/S10.5/S12a–c:** this is the correctness side only; obtain matching physical report and calculation, clean replay and human review of the stress prescription, Ward identities, branch selection and scale control. Hold incomplete checks.

## 8. Separate journal test · A08a.34w–x, not a manuscript claim

**The proposed ratio is correct for every $t>0$.** I use [the outgoing zero-residual arm](frw-classification.md#the-exact-flat-wec-and-dec-regions), not a general history, and the [journal normalization](../../logs/20261231T060002Z.md#a-cubic-moment-on-the-entire-orbit). Let $k_A=\sqrt{\beta/\alpha}>0$ (journal $K$), $x_A$ cosmic time in $\sqrt\alpha$ units, $u_A=\sqrt\alpha H$, $z_A=\log w$ with $w(-\infty)=1$, $v_A=du_A/dz_A$. Positive $u_A$ gives $dz_A/dx_A=u_A$ through every turn, $0<z_A<\infty$. The saddle gives $u_A(0+)=0,v_A(0+)=1$; oscillator energy gives $v_A^2+k_A^2u_A^2/3\le1$. The positive future equilibrium has $u_A\to1/k_A$. Both $H/w$ boundaries vanish. Thus integration by parts as in [7, (2.6)](https://arxiv.org/pdf/2605.18965v2#page=4) gives $J_A=-\sqrt\alpha\mathcal I=2\int u_A e^{-z_A}dz_A$, **only** unit weight for this normalization.

Use expectation with density $t e^{-t z_A}$ on the positive axis, $M_i=\langle u_A^i\rangle$, $B_A=\langle u_A v_A^2\rangle$. Substitution in the flat density constraint yields $2u_A\partial_{z_A}v_A+v_A^2+6u_Av_A+k_A^2u_A^2=1$. Multiply the equation minus one by $v_A$ to obtain $\partial_{z_A}[u_A(v_A^2-1+k_A^2u_A^2/3)]=-6u_Av_A^2$. All primitives below have a positive power of $u_A$ at zero and are bounded at infinity. Integrate first on compact interior intervals: $u_A\partial_{z_A}v_A$ is bounded by the equation; no separate boundary assumption on $\partial_{z_A}v_A$ is needed. Then $\langle u_A^i v_A\rangle=tM_{i+1}/(i+1)$. Integrating the constraint, the constraint times $u_A$, and the last derivative gives
$$
(k_A^2+t^2+3t)M_2=1+\langle v_A^2\rangle,\quad
(k_A^2+2t(t+3)/3)M_3=M_1+3B_A,\quad
(t+6)B_A=t(M_1-k_A^2 M_3/3).
$$
Eliminate $B_A$; the common normalization cancels even for unnormalized integrals:
$$
\boxed{\frac{M_3}{M_1}=\frac{3(2t+3)}{(t+3)[3k_A^2+t(t+6)]}}.
$$
At $k_A=3/2$ the logistic expression gives $6/[(t+3)(t+9/2)]$ independently. At $t=1$ set $R_A=15/(12k_A^2+28)$; Jensen and Cauchy give $M_1^2<R_A$, $M_2\le M_1\sqrt{R_A}$. Moreover $\langle(v_A-u_A/2)^2\rangle=\langle v_A^2\rangle-M_2/4\ge M_1^2/4$. Hence $1+M_1^2/4\le c_A M_1$ for $c_A=(k_A^2+15/4)\sqrt{R_A}$, giving
$$
\frac4{c_A+\sqrt{c_A^2-1}}\le J_A=2M_1<2\sqrt{R_A}.
$$
The lower bound is also strict by strict Cauchy for nonconstant positive $u_A$. At ten I get 0.17475257 and 0.22104283 (rounded bounds, not extrema). The two bounds on $k_AJ_A=-\sqrt\beta\mathcal I$ tend to $4/\sqrt5$ and $\sqrt5$; no limit for the orbit integral follows. No independent validation of the journal's numerical trajectory samples, or transfer to positive load, is claimed.

## 9. Independent runnable calculation

Executed in isolated JavaScript eval. Standalone command: feed the entire block to **node -** on standard input; no packages, files or supplied routines. These are local Taylor jets with base value one, a stereographic slice germ of curvature $\varepsilon j$, and crossing normalization $v^r=1$. The array named G is the connection, P is **twelve times** the residual diagonal, and K in the final loop is the journal ratio only. The slice germ is sufficient for the local calculation by constant sectional curvature, not for global claims. Finite samples check the reduction, both new [34] brackets and the moment elimination; proofs and extrema above do not depend on interpolation or the floating output. Not Lean.

```js
'use strict';
const ok=b=>{if(!b) throw Error('mismatch')}, I=[0,1,2,3];
// Truncated Taylor coefficients at the base point; dyadic operations only.
const jet=(...a)=>Array.from({length:6},(_,i)=>a[i]||0), one=jet(1), O=jet();
const add=(...v)=>one.map((_,i)=>v.reduce((s,p)=>s+p[i],0));
const scale=(c,p)=>p.map(x=>c*x), neg=p=>scale(-1,p);
const mul=(p,...v)=>v.reduce((a,b)=>a.map((_,i)=>{
  let x=0;for(let k=0;k<=i;k++) x+=a[k]*b[i-k];return x;
}),p);
const d=p=>p.map((_,i)=>(i+1)*(p[i+1]||0));
const inv=p=>{ok(Math.abs(p[0])===1);const b=jet(p[0]);
  for(let i=1;i<6;i++) b[i]=-p[0]*mul(p,b)[i];return b;};
const check=p=>ok(p[0]===0);
let cases=0;
for(const e of [-1,1])for(const j of [0,1])for(const h of [-2,0,1])
for(const m of [-1,0,2])for(const n of [-1,1])for(const z of [-2,1]){
  const w=jet(1,h,m,n,z,1), W=mul(w,w), s=[-e,e,1,1];
  // g_ii on the central fibre axis; stereographic slice denominator
  // (1 + e*j*sum(s_i*x_i^2)/4)^2. Base slot is 0, not always time.
  const g=I.map(i=>scale(s[i],i?W:one)), b=g.map(inv);
  const dg=(i,a)=>a?O:d(g[i]);
  const dd=(i,a,l)=>a!==l?O:a?(i?scale(-e*j*s[a],g[i]):O):d(d(g[i]));
  function lower(a,i,k,l){
    const D=(p,q)=>l===undefined?dg(p,q):dd(p,q,l);
    return scale(.5,add(a===k?D(a,i):O,a===i?D(a,k):O,i===k?neg(D(i,a)):O));
  }
  const G=I.map(a=>I.map(i=>I.map(k=>mul(b[a],lower(a,i,k)))));
  const Dg=(a,i,k,l)=>l?mul(b[a],lower(a,i,k,l)):d(G[a][i][k]);
  const sum=f=>add(...I.map(f));
  const Ric=I.map(i=>I.map(k=>sum(a=>add(Dg(a,i,k,a),neg(Dg(a,i,a,k)),
    sum(l=>add(mul(G[a][a][l],G[l][i][k]),neg(mul(G[a][k][l],G[l][i][a]))))))));
  const H=mul(d(w),inv(w)), u=scale(j,inv(W)), X=add(mul(H,H),u);
  const Y=add(d(H),neg(u)), F=add(scale(2,X),Y);
  for(const i of I)for(const k of I){
    const r=i!==k?O:i?scale(e,mul(g[i],add(scale(3,X),Y))):scale(-3,add(X,Y));
    ok(add(Ric[i][k],neg(r)).slice(0,3).every(x=>x===0));
    if(i!==k)check(G[0][i][k]);
  }
  const R=sum(i=>mul(b[i],Ric[i][i])), R2=sum(i=>mul(b[i],b[i],Ric[i][i],Ric[i][i]));
  const Hess=I.map(i=>add(i?O:d(d(R)),neg(mul(G[0][i][i],d(R)))));
  const box=sum(i=>mul(b[i],Hess[i]));
  for(const [A,B] of [[0,0],[1,0],[0,1],[-2,3]]){
    const P=I.map(i=>{const r=Ric[i][i], a=g[i];
      return add(scale(12,r),scale(-6,mul(a,R)),
        scale(e*A,add(scale(4,Hess[i]),scale(-4,mul(a,box)),mul(a,R,R),scale(-4,mul(R,r)))),
        scale(e*B,add(scale(12,mul(b[i],r,r)),scale(-8,mul(R,r)),scale(-6,mul(a,R2)),scale(3,mul(a,R,R)))));
    });
    const Pi=add(scale(3,X),scale(A,add(scale(3,mul(F,Y)),scale(-6,mul(H,d(F))))),scale(-3*B,mul(X,X)));
    const N=add(scale(-2,Y),scale(2*A,add(d(d(F)),neg(mul(H,d(F))),scale(2,mul(F,Y)))),scale(4*B,mul(X,Y)));
    check(add(P[0],scale(-12,Pi)));
    for(const i of [1,2,3])check(add(P[0],scale(e,mul(b[i],P[i])),scale(-12,N)));
    check(add(d(P[0]),scale(36,mul(H,N))));cases++;
  }
  if(!j){ // [34] density and trace brackets at w=1
    check(add(scale(2,mul(H,d(F))),neg(mul(F,Y)),jet(-12*h*n+4*m*m-4*h*h*m+3*h**4)));
    check(add(d(d(F)),scale(3,mul(H,d(F))),jet(-24*z-18*h*n-4*m*m+10*h*h*m)));
  }
}
console.log('signed block cases',cases);
// Eliminate B in the two weighted moment equations; K here is a ratio.
for(let K=1;K<=6;K++)for(let t=1;t<=6;t++){
  const den=(t+3)*(3*K*K+t*(t+6)), num=3*(2*t+3);
  const left=(t+6)*(3*K*K+2*t*(t+3))+3*t*K*K;
  ok(left*num===3*(4*t+6)*den);
}
const p=1+Math.sqrt(2/3), b0=1/(2*p*(3-p)), R10=15/1228, c10=103.75*Math.sqrt(R10);
console.log('power costs',12*b0,4*p*p*b0);
console.log('K=10 bounds',4/(c10+Math.sqrt(c10*c10-1)),2*Math.sqrt(R10));
```

Observed output:

```text
signed block cases 576
power costs 2.7909184629902795 3.069693845669907
K=10 bounds 0.1747525701989088 0.22104283488369442
```
