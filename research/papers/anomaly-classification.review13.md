# A01 / R10 v8 · Independent correctness review 13

<!-- review: correctness c2f337d4b3e4b9c1439ecf975557cd02400978068e806dee2efba70a7426776a -->

## Abstract and verdict

**Retain the classification and the analytical line and extension results. Minor clarifications; hold external submission.** I independently checked [A01 v8](anomaly-classification.md), 100,099 bytes, 1,021 lines, SHA-256 **c2f337d4b3e4b9c1439ecf975557cd02400978068e806dee2efba70a7426776a**. The biconditional concerns the integrable **Einstein total** on each two-sided complete achronal null geodesic of an admitted chart, not a complete chart, an admissible quantum state, or an order-reduced theory. I found no missing coefficient ray. In the two power/cosh families even the best simultaneous cost (larger of the two coefficient-scaled suprema) is about **3.070**, not below one (§3). Closed Maxwell substitution costs $(7.44,2.48)$; the normalized flat scalar calculation costs approximately $(2.791,3.070)$. The new transport argument supports a state, not yet its absolute Maxwell stress. Neither example settles controlled semiclassical achronal ANEC.

Correctness role only, agent assessment, not peer review. Equations (1)–(21) and primary numbers [1]–[33] follow v8; [34] and [35] below are journal comparisons. The [16:00 journal](../../logs/20261230T160002Z.md) is separate evidence, **not** an enlargement of the paper or certificate. Require a separate same-digest physics calculation, independent clean replay and a human specialist in quantum field theory on curved spacetime before submission.

| Symbol | Meaning in this report |
|---|---|
| $G,T^Q,Q_1,Q_3$ | Einstein total on solutions, local term, its contributions $-\alpha H^{(1)}/6,-\beta H^{(3)}$ |
| $S_{\rm res},S_{\rm tr}$ | Residual $G-T^Q$ on solutions; transferred right-hand side $G-Q_1$ |
| $\varepsilon,j,r,w,H,u$ | Base sign ($+1$ cosmological), slice index, unit base coordinate, warp, $w'/w,j/w^2$; primes are base derivatives |
| $X,Y,F$ | $H^2+u,H'-u,2X+Y$ |
| $\alpha,\beta,A,B,D_\star$ | Length-squared coefficients, signed pair $\varepsilon(\alpha,\beta)$ and larger absolute coefficient |
| $\Pi,N,f_R,J$ | Residual base and unit-crossing null entries; $1-2AF$, $f_R-2BX$ |
| $h,\mu,p,a_\star,b_\star,d$ | Flat limiting rate, transition rate, $\mu/h,Ah^2,Bh^2,D_\star h^2$ (my $d$, not (16)) |
| $p_\star,b_0,b_I,b_N$ | $1+\sqrt{2/3}$; equal-positive thresholds for residual NEC, zero transferred integral, transferred NEC |
| $c,w_0,C,K,x_c,q_c$ | Curved rate, central radius, $c^2,w_0^{-2},K/C,(B+5A)/(B-A)$ |
| $\nu,h_\infty,T,\xi,z_\star,L,M$ | Transition and limiting rates, $\tanh(\nu r),T^2,1-\xi$, flat and curved brackets $N/Y$ |
| $\theta,\lambda,k,\mathcal I$ | Conformal base parameter, affine parameter, null tangent and line integral (3) |
| $\tau,\Sigma,\omega$ | Optical time, spatial domain and multiplier |
| $\mathcal C_R,\mathcal C_Y$ | $D_\star\sup\vert R\vert ,D_\star\sup\vert Y''/Y\vert $ with the zero convention in §3 |
| $\ell_P,\kappa,\eta,d_0$ | Planck length, $8\pi G_N$, full matter-side $R^2$ action coefficient, $G_N/(360\pi)$ |
| $N_s,N_D,N_v,v_{\rm vec},n_E$ | Real scalar, Dirac, vector counts; vector box weight; $N_s+11N_D+62N_v$ |
| $\Lambda,\rho_\star,\mathfrak n,\psi,V$ | Cosmological constant, central radiation density, occupation excess, reconstructed scalar and its potential |
| $g_c,\delta_g,\mathcal A_g,\mathcal F_g$ | Unit cylinder, codifferential, smeared Maxwell potential and field strength |
| $W_0,W_g,G^F,\mathcal W,v_1,\sigma_g$ | Flat and transported scalar kernels, Feynman propagator, smooth remainder, correction coefficient and half signed squared separation |

**R10v8M1 · notation, minor (§§1.1, 3.1, 6.5).** In the definition of the law distinguish the off-shell residual $S-T^Q$ from its on-shell value $G-T^Q$; the latter is automatic **after** the field equation, not in the membership predicate by itself. For instance on Minkowski a constant positive dust tensor belongs to the law but is not the Einstein total. No change to Theorem 1. Reserve $V$ for the potential: the unit vector in the hemisphere recursion can be $U_{\rm tail}$. Use $p_{\rm cyl}$ rather than $p$ for the cylinder pressure. The new table distinguishes the regular coefficient, two-point functions, vector weight, optical time and curvature coupling; the invariant delta is not the codifferential. Numbering is consistent locally, not a series-wide approval.

## 1. Independent reduction and coefficient attack

The mixed connection entries $\Gamma^r_{il}=\varepsilon H g_{il}$ and $\Gamma^i_{rl}=H\delta^i_l$ give sectional curvature $\varepsilon(H'+H^2)$ in a base plane and $\varepsilon X$ in a fibre plane (intrinsic term $\varepsilon u$). Codazzi terms vanish by slice compatibility. Row sums yield mixed Ricci eigenvalues $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$ three times. Thus $R=6\varepsilon F$, and the curvature square is $12[(X+Y)^2+X^2]$. For a crossing null vector of unit base speed contract a mixed diagonal tensor by $-\varepsilon$ times its base-minus-fibre difference. This gives $-2Y$ for Ricci. Squaring the endomorphism and subtracting $2R/3$ times it multiplies that difference by the sum of the two eigenvalues minus $2R/3$, i.e. $-2\varepsilon X$. The mixed Hessian of $R$ has entries $-\varepsilon R''$ and $-\varepsilon HR'$. Keeping the metric multiples in the base slot gives
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
These are (7),(10), not a trace-only check. Every point admits the crossing; static fibre-null saturation cannot conceal a negative bracket. The base divergence is $-\varepsilon(\Pi'+3HN)$ and the tangential divergence vanishes by isotropy and slice constancy. The $B$ terms cancel by $X'=2HY$; for $A$ the remainder is $3F(Y'+4HY-F')=0$. No division at a turn. §9 checks both signatures starting with sectional curvatures, not (7).

* **Flat.** $F''-HF'+2FY=H'''+3HH''+6(H')^2$. Substitution gives endpoints $-2+4a_\star p(3-p)$ and $-2+4b_\star+4a_\star p(2p-3)$. A negative limit fails at finite $r$. Positivity of both increments implies $A\ne0$ and $B+9A>0$, since adding $A(3-p)(2p+3)>0$ to the second unscaled factor gives the latter. In (17) the loss from $B+9A$ is at most $9As$ for $A>0$ or $11|A|s$ for $A<0$, strictly less than half the margin. The sum fixes $h\ell$, not $h^2$; $U_0 h^2,(B+9A)h^2>1$ suffice. Necessity is for these powers only.
* **Curved.** $X+Y=C$ gives $F'=2HY$. Dividing the derivative polynomial by $Y$ gives endpoints $4C+2K,-2C$. In (20) the two brackets are $q_c,4/q_c>0$. At $\alpha=0$ use the sign of $\beta$; at $\beta=-9\alpha\ne0$ use the opposite sign to $\alpha$ since the two tests involve $-10\alpha,-4\alpha$. Otherwise (17) uses the sign of $\beta+9\alpha$. The homogeneous cover has flat endpoints $26/3,\ge2/3$ even on both seams and curved endpoints $>2/3,>74/3$ outside. The origin integrates the residual NEC, nonvacuously on Minkowski.
* **§6.2.** For $\alpha=0,\beta>0$ clip $H$ to $[-b,b]$ for any $0<b<1/\sqrt{2\beta}$. The clip is locally absolutely continuous with nonpositive derivative a.e., including a.e. on its level sets. Thus any nonzero value of $H$ forces exponential decay of $w$ on one tail. This contradicts nonzero constant $w\dot t$ and the unbounded affine primitive at each end. For $\beta\le0$ no clipping is needed. This checks threshold contact independently of the power argument.

## 2. Charts, lines and extensions

The flat substitutions use $d\theta=dr/w$. The round recursion contributes $s_i^2(dx_i^2+dU_{\rm tail}^2)$ at each step; in the quotient the mixed differentials cancel by the displayed Minkowski norm of the numerator. Its time derivative has positive numerator $1+U_4\cos\theta$. The wall polar pair contributes $e^{2y}(dy^2+d\theta^2)$. These are domain maps; onto-ness is unnecessary. For (12), $\dot r=1/w$, $\dot\theta=w^{-2}$ and fibre squared speed $\varepsilon$ solve both affine equations, with the curved paths a great circle and $t=\tan\theta,e^y=\sec\theta$ (so $t_{\theta\theta}=2y_\theta t_\theta$, $y_{\theta\theta}=e^{-2y}t_\theta^2$). The warp lower bound supplies both infinite affine ends. All four images lie on null straight lines. Smooth composition on a compact competitor image preserves absolute continuity; integrating strict future timelikeness a.e. gives strictly timelike displacement, impossible. With the chosen normalization, $-\mathcal I(G)$ is the absolute integral: $2h\,\mathrm B(1/2,1+1/(2p))\in(0,4h)$ flat, $\pi(C-K)/(cw_0)>0$ curved. At $C=K$ it would vanish.

| Domain | Completeness, global hyperbolicity and extension |
|---|---|
| Euclidean-slice cosmology | Complete, Cauchy, smoothly and continuously inextendible. |
| Hemisphere | Nearby rays reach the equator in finite affine time; diamonds can lose sequences there. Not globally hyperbolic; smoothly extendible. |
| Full round | Each selected segment has spherical distance $\Delta\theta<\pi\sqrt{x_c}<\pi$. No timelike shortcut. Complete, Cauchy, smoothly and continuously inextendible. |
| Static plane | Finite-width optical slab loses diamond limits, yet complete and smoothly and continuously inextendible. |
| Poincaré-fibre patch | Missing optical faces obstruct global hyperbolicity. Independently $t=e^y=Z$ at fixed base and zero $z$ exits at quadric point $(0,1,0,0)$ with finite affine tail proportional to $\int^\infty Z^{-2}dZ$. Smoothly extendible. |
| Unwrapped wall | Complete, smoothly and continuously inextendible; diamonds still escape at $\rho=\pi/2$. |

In the unwrapped extension $\rho=0,\tau=\theta$ on the line. The optical sphere map bounds any spatial path length below by $|\Delta\theta|$, strictly too much for a timelike path. Periodic time would invalidate this. Both extensions retain the integral and pointwise tensor tests. For arbitrary full and fibre squared speeds $E,E_f$, $-\varepsilon\dot r^2=E-E_f/w^2$ and $\dot\sigma_f=w^{-2}$ bound the rates over every finite interval. Bounded base acceleration there and complete fibres give continuation for every causal type, including lifts of $\mathcal Q''=E_f\mathcal Q$ in fibre time. A first exit along a normal-neighbourhood geodesic precludes a proper smooth extension. Complete spatial slices and the unit conformal speed bound give Cauchy time in the two full cosmologies. [19, Thm 1 p. 1, §3 p. 8](https://arxiv.org/pdf/1704.00353v4#page=1) applies to these smooth time-oriented timelike-complete globally hyperbolic models, **not** the static models.

[25, §2.1, Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8, pp. 3–7](https://arxiv.org/pdf/1610.03008v2#page=4) uses timelike homotopies and divergence of Lorentzian **distance**. The sector is an intersection of two open hemispheres; positive short-arc sine weights keep segments inside with no antipodes. Thus the inverse exponential gives a star domain at each point, as for the convex slab. This gives future one-connectedness, not optical completeness. For a future-inextendible timelike curve a fixed positive prefix surplus $\delta$ over spatial length gives a connector of length at least $\inf w\sqrt{2s\delta-\delta^2}$ at elapsed time $s$. If time stays bounded the ambient spatial limit must be omitted. At each such boundary $w\to\infty$ or $\cos\rho\to0$ with $w$ bounded below. Arrive $\delta/2$ early and wait there: length at least $\omega\delta/2\to\infty$. This establishes divergence without Prop. 2.9. Reverse time and exclude both boundaries required in the alternative. If needed, lift an extension to its time-orientation cover using the interior time orientation. None of this certifies the extended domains as formal charts.

## 3. Bounds, transfer and a sharper profile test

Use the geodesic base direction, not all boosts. $Y''/Y=2\nu^2(3\xi-1)$, so the absolute supremum is $4\nu^2$ and the relative first-rate supremum $2\nu$. The ratios of sup norms instead give $2\nu^2$ and $4\nu/(3\sqrt3)$. **R10v7M2 met:** $D_\star|Y''|\le\delta |Y|$, $0\le\delta<1$, with $Y''=0$ stipulated at zeros, accommodates the negative constant cylinder too. **R10v7E1 met:** for a strict one-sign entire-axis profile compare $|Y|$ forward and backward with its hyperbolic equality solution. The growing coefficients must be nonnegative, giving $|Y'|\le a|Y|$ under $|Y''|\le a^2|Y|$; at zero rate use affine positivity. On rising intervals $Y'^2+a^2Y^2$ for the absolute profile is nondecreasing and bounded above by $a^2\sup|Y|^2$ at the next stationary point or a sequence of vanishing slopes on a bounded monotone tail. Reverse time for falling intervals. Combining gives $\sup|Y'|\le a\sup|Y|/\sqrt2$ for finite supremum. A cut $1+r$ or crossing $\sin r$ defeats the relative conclusion. No NEC follows.

| Family | $\mathcal C_R,\mathcal C_Y$ | $\inf f_R,\inf J$ |
|---|---|---|
| Flat | $6d\max(2,p),4dp^2$ | $1-2\max(a_\star p,2a_\star),1-2\max(a_\star p,2a_\star+b_\star)$ |
| Curved | $12D_\star C,4D_\star C$ | $1-2\max(A(C+K),2AC),1-2\max(A(C+K)+BK,(2A+B)C)$ |

These are endpoint extrema of affine functions, not samples; a sole extremum at $\xi=1$ is unattained. In (17) the centre test gives costs $>3,>4$. In (19) add $2+x_c$ end constraints to the centre to obtain $BC\ge(3+x_c)/(4+4x_c)>1/2$, hence costs $>6,>2$. Equality in the coefficient bound gives $AC=BC-1/2$, floors $2x_c/(1+x_c),-6AC$. In (20), $D_\star=B$, costs $q_c+7+10/q_c$ and one third thereof, $\inf J=-(q_c^2+q_c+2)/(2q_c)$. At $\alpha=0$, $|\beta R|\in[27/2,18)$, derivative cost 6, floors $1,-2$. Neither 18 nor $-2$ is attained. Homogeneous flat gives $(48,256/3)D_\star/|\alpha|$, floors $-15,\min(-15,-11-6B/A)$; a finite multiplier zero needs $B/A<-11/6$. Homogeneous curved gives $(96,32)$, floors $1-8\max(3A/B,4A/B),-15-32A/B$, a finite scalar-coupling zero iff $1/32<A/B\le1/24$. Slow flat $p=1/5$ gives $(24,8/25)$ and floors $-7,-11$; the small-$p$ sequence gives $(12/p,4p)$ and $1-4/p,1-6/p$. No joint pass.

**R10v8M2 · optional analytical sharpening, not in v8.** Over all signed coefficients and (15) powers admitting residual NEC, even allowing saturation, the unique minimizer in $(p,a_\star,b_\star)$ of **either** $\mathcal C_R$ **or** $\max(\mathcal C_R,\mathcal C_Y)$ is $(p_\star,b_0,b_0)$. To see it:

1. If $a_\star<0$ then $p>3,b_\star>1/2$; if $a_\star>0$ and $p\le3/2$, the tail gives $b_\star\ge1/2$. Both cost at least 6 in amplitude. Zero $a_\star$ fails the centre.
2. For $3/2<p<3$, $a_\star>0$ and both increments increase in the signed coefficients. Thus the least feasible $d$ at fixed $p$ is $1/[2\min(p(3-p),1+p(2p-3))]$, realized by setting both signed products to $d$. The two denominator factors respectively decrease and increase, meeting at $p_\star<2$. Up to that point amplitude decreases; so does the derivative floor $2p^2/(1+2p^2-3p)$, whose derivative has sign $2-3p$. Beyond it both floors increase. At the meeting both constraints are tight and the positive coefficients of both products in the tail force $a_\star=b_\star=d$.
3. The distinct minima are $12b_0=(36-9\sqrt6)/5$ and $4p_\star^2b_0=(8+3\sqrt6)/5$. The curved lower bound excludes an improvement from (19). With strict brackets the values are infima approached from above. This does **not** optimize arbitrary geometries or R19's different norm.

On (12), $S_{\rm res}(k,k)=JR_{kk}-d^2 f_R/d\lambda^2$; transfer substitutes $f_R$ for $J$. The derivative $-2AF'/w$ vanishes at each end, bounded brackets and (13) give absolute integrability. Strict residual brackets force some negative $J$; $f_R<0$ throughout forces a positive transferred integral. With positive weight $-R_{kk}d\lambda$ normalized, integration of the derivative of $T(1-T^2)^{1+1/(2p)}$ gives $\langle\xi\rangle=p/(3p+1)$. At $8/3$ with both products 3 the transferred and residual ratios to the negative total are $-373/27,-421/27$. At $p_\star$, $L$ is constant; the transferred bracket is $L-4b_\star\xi$ whereas its integral ratio is $1-2b_\star p(2p+3)/(3p+1)$. This gives $b_0<1/4<b_I<1/(2p)<b_N<1$, opposite integral signs at $6/25,1/3$, both failing transferred NEC. Rates **and coupling** change.

For transferred NEC put $B=0$ in the evaluation only. Curved endpoints demand opposite signs of $A$. Flat endpoints require $2a_\star p\min(3-p,2p-3)\ge1$ **with** $a_\star>0$, equivalent to (21). Below two, $2a_\star p\ge1/(2p-3)>1$; above, $4a_\star\ge2/[p(3-p)]>1$. Hence $\sup f_R<0$ except for the identically zero case. Both cost floors 3 and 4 are strict away from two. **R10v7M1 met:** equality in either needs $p=2,d=a_\star=1/4$; $|b_\star|\le1/4$ then intersects the original bracket $4b_\star\xi\ge0$ in exactly $[0,1/4]$. At zero both residual and transfer are the constant $-3\varepsilon h^2g$; at the right end $N/h^2=2\xi(1-\xi)$, not identically zero. Transfer averages to zero throughout. No division by the degenerate derivative is permissible.

## 4. Global energy tests and realization

Flags are NEC/WEC/DEC/SEC in order, 1 everywhere, 0 failure somewhere, ? undetermined. For each block substitute its base and null entries for $\Pi,N$. After NEC the remaining tests are $(\Pi,2\Pi-N,3N-2\Pi)$ cosmologically, $(N-\Pi,N-2\Pi,2\Pi-N)$ statically, each tested for nonnegativity. This uses static density $N-\Pi$ and transverse pressure $\Pi-N$.

| Tensor or profile | Cosmology | Static |
|---|---|---|
| $G,T^Q$ separately on admitted $Y>0$ witnesses | 0000 each | 0000 each |
| Minkowski zero controls | 1111 | 1111 |
| Residual (17) or homogeneous flat | 1; $b_\star\le1$; $b_\star\le1$; $b_\star\ge1$ and $3N_0\ge2\Pi_0$ | 1; $b_\star\ge1$ and $N_0\ge\Pi_0$; $A<0$; $b_\star\le1$ |
| Residual (20) | 1001 | 1; $q_c\notin(4/3,2)$; $\vert q_c-5\vert \ge\sqrt{17}$; 0 |
| Residual homogeneous curved or either slow control | 1001 | 1110 |
| Residual curved saturation or full equality interval after (21) | 1110 | 1001 |
| Residual equal-positive $p_\star$, $b_0\le b_\star<1$ | 1110 | not the stated example |
| Transfer (21) / all other listed powers or (19) | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on admitted witnesses | 1111 iff $A=0$, else 0000 | same |
| $Q_3$ there, $B<0,=0,>0$ respectively | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| General law residual | 1??? | 1??? |
| General law $G,T^Q,S_{\rm tr},Q_1,Q_3$ separately | ???? | ???? |

Crossing contractions $-2Y,-2Y-N$ give pointwise failure, not a tensor-norm comparison. The third term has entries $(3BX^2,-4BXY)$, zero at the flat centre, so the first must fail there; on curved slices its null bracket changes sign unless absent. For flat powers $\Pi_\xi=-3h^2L/2$. When $p>2$, $3N-2\Pi,N-\Pi$ are concave for increasing $L$, decreasing otherwise. For $A<0$ the base starts negative and decreases. For $A>0$ in the listed recipes $p<3$, $2\Pi-N$ starts positive and decreases for increasing $L$, otherwise is concave. The same test for transfer (21) has endpoints in rate units $2p[1+a_\star p(2p-3)],6$; derivative $(p-3)L_{\rm tr}-p z_\star\partial_\xi L_{\rm tr}$, nonpositive for nondecreasing bracket and decreasing for decreasing bracket. This is **static SEC**, not DEC. The slow controls instead have $N-2\Pi,3N-2\Pi$ positive at the centre and increasing: even with slope $-16/25$ use $L\ge46/25$ in $(3-m_\star p)L+m_\star p z_\star L_\xi$, $m_\star=1,3$. The $p_\star$ DEC test divided by $h^2$ gives $6(1-b_\star)+(3-p)Lz_\star$.

For (20) $\Pi_\xi/K=-3M/2$, $\Pi_\infty<0$. Cosmological SEC has derivative $3K z_\star M_\xi$ and positive endpoints. Static DEC increases from centre sign $q_c^2-10q_c+8$. Static WEC minimizes at the centre through $\sqrt8$ with sign $(3q_c-4)(q_c-2)$, then at the interior vertex with sign $q_c^2-5q_c+10-8/(q_c^2-4)>0$. Homogeneous curved $\Pi$ starts negative and decreases. For the distinct static-radius round **cosmological** control $G$ is 1111; $T^Q,Q_1,Q_3$ are 1111 iff $\alpha+\beta,\alpha,\beta$ respectively are nonnegative, else 0000. With $s_c=(\alpha+\beta)/w^2$ or $\alpha/w^2$ for residual or transfer, the first three require $s_c\le1/2$, SEC $s_c\le0$, by density and pressure $(3-3s_c,-1-s_c)/w^2$. Costs $6D_\star/w^2,0$ can pass; $f_R=1-2\alpha/w^2,J=1-2(\alpha+\beta)/w^2$. The antipodal cut defeats line achronality.

Strict positive endpoints give a tailored canonical scalar for the residual only: $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$; (9) gives $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$. The analytic field displacement in $e^{-\nu|r|}$ has nonzero linear term at each end so the potential extends with $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$, e.g. $-7h^2/4,8h^2/9$ cosmologically for $7/2,8/3$. Physical units are $\psi/\sqrt\kappa,V/\kappa$. No common potential or stability result.

**Journal A01j.7–8, analytical only.** The whole-axis flat condition $f_R\equiv0$ gives $H'=1/(2A)-2H^2$. Zero $A$ is impossible, negative gives finite tangent poles. Positive $A$ gives $h^2=1/(4A)$: the exterior branches have coth poles, the equilibria lose an affine end for any crossing, and the interior is exactly the translated $p=2$ family up to positive normalization. Static fibre-null geodesics are not substitutes for a crossing. Thus $b_\star\ge0$ is necessary and sufficient, not just the equality interval. Costs $12d,16d$, floors $0,-2b_\star$. For positive $b_\star$, $\psi=-\sqrt{2b_\star z_\star}$ has $\psi'/\psi=-2hT$, $\psi'^2=8h^2 b_\star\xi z_\star=N$. The potential divided by $\varepsilon h^2$ is $3-4b_\star\xi+b_\star\xi^2=3(1-b_\star)+\psi^2+\psi^4/(4b_\star)$. The equation after dividing by $\psi$, **not $\psi'$**, holds at the waist. Taking unsigned velocity would introduce a cusp. At zero use a constant field and constant potential; only for positive $b_\star$ is the static polynomial unbounded below. Even beyond the equality interval, $2\Pi-N=h^2[6-8b_\star\xi+2b_\star\xi^2]$ gives cosmological flags $1,[b_\star\le1],[b_\star\le1],0$ and static $1,0,0,[b_\star\le1]$ by centre and tail. Other tensor flags follow the same table. [35, Boisseau et al., article pp. 2–3, PDF pp. 2–4, (4),(7)–(10)](https://arxiv.org/pdf/1504.07927v2#page=3) has the same cosmological geometry with $h^2=\Lambda/3$, conformal coupling, inverted quartic and negative radiation, not this minimal residual.

## 5. Units, scalar prescription and fixed metrics

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, traces $-6\Box R,E_4/2$ give the physical-to-Einstein conversion $\kappa(d_{\rm HHR},2a_{\rm HHR})$ in [12, p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7). Thus
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_N\eta,0).
$$
The quoted dimensional versus zeta/point-splitting choices are $+12,-18$, not universal regulator rules. No nonempty list has $\beta\le0$. Full Lorentzian inverse-metric variation per volume of the scalar-square action gives $-H^{(1)}$; stress uses $-2$ times that variation hence $+2\eta H^{(1)}$, shifting $\alpha$ by $-12\kappa\eta$. Compare the negative Weyl derivative in [10, pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) and the half-coefficient action in [21, p. 13 (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Raising $\eta$ by $N_v/(1152\pi^2)$ mimics the switch; lowering compensates. Multiply costs by $\ell_P^2/D_\star$ for Planck costs. Both strictly below one require $n_E>6480\pi$ at tuned (20), $N_s>30720\pi$ for homogeneous unshifted scalars, $N_v>216\pi/5$ (136) for round Maxwell, $N_s>360\pi(8+3\sqrt6)/5$ (3472) at scalar saturation and $N_s>1440\pi$ (4524) at the journal equal-positive degenerate endpoint. Multiplicity does not reduce the fixed-shape anomaly costs.

**R10v7P1 / A13c.1–4.** I agree with the earlier physics objection to *literal* [29, v2 pp. 5–6 (6)–(7), Appendix pp. 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=24). Real part, full positive spacelike $2\sigma_g$, $\Theta_4=1,U_0=1$ at coincidence give $-1/(4\pi^2\sigma_g)$, versus the flat positive-frequency pole $1/(8\pi^2\sigma_g)$. The $1/3$ in Thm 2.1 pp. 8–9 fixes neither this nor $\eta$. No finite local repair. Journal edition unchecked. V8's replacement works as specified:

1. [24, Defs. 1.1–2 and CLoc pp. 3–4, Lemmas 2.1–4 pp. 6–9](https://arxiv.org/pdf/0806.0803v2#page=3) applies to the oriented causally convex open time strip, Cauchy by complete Euclidean slices and speed control. One inverse warp per point and volume weight four give inverse test weight three. Conformal wave covariance, causal Green uniqueness and positive smooth weighting preserve the equation, commutator, positivity and Hadamard relation. These alone do not normalize a stress.
2. [31, v2 pp. 3–5 (2)–(9),(21)–(23),(28), pp. 8–12 (56)–(57),(60)–(64),(68),(70)–(71),(76),(83),(101)–(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=8): normalized massless conformal state, no boundary or external potential; $G^F=i\langle\mathrm T\Phi\Phi\rangle$, source minus invariant delta, use $-iG^F$, not twice its spacelike value. To check the correction independently put $W_s=[\mathcal W]$, $B_{ab}=[\mathcal W_{;ab}]$ (same slot). The mixed derivative at coincidence is $\nabla_a\nabla_bW_s/2-B_{ab}$ by symmetry. With $\operatorname{tr}B=RW_s/6-6v_1$ from (56a), (61) plus $2g v_1$ becomes
$$
8\pi^2\langle T^{\rm phys}_{ab}\rangle=\nabla_a\nabla_bW_s/3-B_{ab}-g_{ab}\Box W_s/12+R_{ab}W_s/6-g_{ab}v_1.
$$
Its divergence vanishes by (57) and contracted Bianchi, trace $2v_1$ in these scaled units. The minus in (71) therefore supports the **plus** before reduction. In (109), $-(1/6-1/5)/24=1/720$; trace $(\Box R-E_4/2)/(2880\pi^2)$ per field. The regular remainder and correction vanish in Minkowski vacuum.
3. I read the typeset denominators of (6) and [31, pp. 17–18 (136a)–(144)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17) as inverse metric. The printed positive signs there would not give the expanded kinetic sign or (136b); use the expanded operators. Fix metric and Einstein terms; Euler variation zero and zero Weyl first variation reduce Ricci and Riemann squares each to one third of the scalar-square variation. The logarithm (143) cancels; (144) permits a box shift which is set to zero. No asserted equivalence of editions.
4. A time-only compact splice of $\log w$ supplies a homogeneous isotropic auxiliary spacetime with the same prescription and transported kernel. The conserved traceless difference has constant $w^4\Delta\rho$, zero in its flat past. Equality of both metric and kernel germs transfers the coincidence result. This yields the full tensor, agreeing with [3, pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7), where the mixed state term scales as $w^{-4}$, $\bar H=-H^{(3)},\bar I=H^{(1)}$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Their localized second-order example is not this self-sourcing calculation.

**Metric comparison.** [5, pp. 9–10 (2.13a,b),(3.1a,b), pp. 14–16 (4.1)–(4.6) and following discussion](https://arxiv.org/pdf/2308.11040v1#page=14) begins IV with scalars but lists spin one. Its third tensor and prefactor both reverse. With no additional radiation or gravitational first term, $K/C=13/37$, $\alpha C=3/25,\beta C=31/50$ give $N=0$, $\Pi=57C/50$, model density $3X-\Pi$, trace $4\Pi-6F$. This satisfies both equations; isotropy fixes pressure even at rest. The floors are $13/25,-18/25$. Only the ends approach the upper root $31/50$ versus $19/50$ in units of $\beta$. They reject the upper branch at fixed $\Lambda$; fixing $\beta\Lambda$ here is no perturbative cure. The flat kernel gives the lower root $b_0$ with floors $1-4b_0,1-6b_0$ but $h^2=b_0/\beta$ is still singular at fixed shape. At both saturations $\mathcal I(S_{\rm res})=0$, $\langle J\rangle=0$, and the transfer and $Q_3$ ratios are $2\beta\langle X\rangle=589/925,(9-\sqrt6)/50$ respectively by semicircle mean $1/4$ or the flat mean in §3. Both model pieces have negative averages.

**Retuning.** Changing only $\alpha$ shifts round brackets by $4C\Delta\alpha(2+x_c,-1)$, hence the vector switch $(-522/185,6/5)$ fails. Flat shifts are proportional to $(3-p_\star,2p_\star-3)$ with both entries positive; only a decrease fails. For radiation plus a constant on the fixed round geometry, the linear coefficient of $z_\star$ requires $\Delta\alpha=\Delta\beta=\delta$. The quadratic and limiting density require $\rho_\star=6(C^2-K^2)\delta,\Delta\Lambda=-3C^2\delta$; conservation suffices through the turn. Flat $1<2/p_\star<2$ kills the linear, radiation and quadratic coefficients successively. Not valid at coincident powers 1 or 2. The list $(18,4,1)$ at $-18$ gives $(24,124)d_0$ like two $+12$ vectors. Adding scalars instead gives $Cd_0=1/(100N_v)$ on the old metric, final constant positive iff $N_s<38N_v$, costs multiplied by $1+N_s/(62N_v)$ and floors reduced by $4C\delta,6C\delta$. [30, pp. 2,5–7 (6),(20)–(21), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) has a positive gap here, unit constant-mode frequency and harmonic squared $1/(2\pi^2)$. Kinetic and $G_{tt}/6$ terms each supply half the smooth density excess, $1440d_0\mathfrak n$ absorbed radiation coefficient versus $7200d_0/169$ required per field. Thus $5/169$ is a **mean difference**, not an absolute vacuum calibration. Positive or zero radiation alone is 1111; negative even with constant is 0000. With nonnegative radiation the residual always has NEC; WEC and DEC hold iff the final constant is nonnegative, SEC iff nonpositive by the tails. Moving that radiation to the model leaves a pure constant with the same flags; model and total remain 0000. At saturation a positive transfer from the residual would break NEC.

## 6. Maxwell transport and the journal-only calibration

**R10v8M3 · clarify the transport boundary, not a counterexample (§6.5).** In the spatial invariance sentence distinguish the time-only *conformal test factors* from the weights in (67), which are $1/(2\omega_j)$, constant **within each frequency space**, not a function of cylinder time. Retain the explicit common convention; do not write that [32] identifies the two commutators by itself. If importing the journal argument add the compact-support step below and require covariance of the stress of the **field-strength state** (or prove the corresponding potential-state implication).

* **A01m.6 and .6a.** [32, v4 pp. 2–4 (2.1)–(2.4), (3.4), Cor. 3.7, Defs. 3.8–9, Prop. 3.10 pp. 9–12](https://arxiv.org/pdf/1106.5575v4#page=3) gives the weight $-2$ push-forward. The inclusion of the open conformal interval times $S^3$ in the cylinder is causal-convex, orientation and time-orientation preserving, globally hyperbolic on both sides, $H^1=H^2=0$. Its factor $1/w$ therefore sends compact co-closed tests to $w^2 f$ extended by zero. The integrated one-form pairing gains $w^2$, and $w^2\delta_g h_2=\delta_c h_2$ on two-forms gives weight zero for the smeared strength. A simultaneous signature flip reverses both codifferentials. I read the **printed** support $G^\pm\subset J^\mp$ on p. 3, opposite the adjacent verbal order. On this support reading, $G^+-G^-$ equals advanced minus retarded for the same wave operator after flipping the metric; the one-form pairing flips. Consequently $i(G f,h)_{-+++}=+i(f,E_0 h)_{+---}$ by skewness, **not** M4's minus (here $E_0$ denotes [27]'s propagator, not the energy in [33]). The journal correction is warranted.
* [27, pp. 3–7 (5)–(7),(22)–(24), after (28), (29)–(31), M1–M4](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) uses $+---$, $-(d\delta+\delta d)$, advanced minus retarded and $-i$ times the pairing. V8 uses these on **both** sides. Source co-closure follows by pairing with exact tests. M3 follows even for arbitrary potential input by $w^2\delta_g d=\delta_c d$. In each support direction the difference of restricted and strip sourced potentials has closed co-closed field strength; apply wave uniqueness from a slice before or after the compact source. Zero strength implies exact difference by $H^1=0$, annihilated by co-closed tests. This preserves the paired propagator and M4; real linear weights preserve the star relations. No conformal invariance of Lorenz gauge is assumed.
* [27, pp. 8–12 (36),(38),(44)–(46),(50),(53),(67)–(69); pp. 22–23 Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1#page=22): compact $S^3$, trivial first homology, positive transverse Fock state. On an earlier collar splice the warp to one, on a later collar to the actual warp. Small globally hyperbolic causal normal neighbourhoods can be taken within these collars about full Cauchy spheres by compactness. The early restriction of the cylinder Hadamard bisolution represents the spliced state on all co-closed tests. Apply A.1 on the splice; restrict its representing bisolution on the common later collar and apply A.1 on the target. Mere inclusion of the field-strength wavefront set would not prove (36). This supports the potential-state claim of v8.
* **A01m.7, not a v8 theorem.** In [27, (103),(116)–(122), pp. 18–20](https://arxiv.org/pdf/gr-qc/0303106v1#page=19), mass zero and radius one give two transverse towers, $n\ge2$, each multiplicity $n^2-1$, first slot $e^{-in\theta}$, second conjugate. Differentiating to field strength preserves frequency support. For a unit-sphere coordinate $u_i$ the vector $K_i=\cos\theta\,u_i\partial_\theta+\sin\theta\,\mathrm{grad}\,u_i$ has zero mixed Lie term and conformal factor in the Lie derivative $-2u_i\sin\theta$ by $\mathrm{Hess}\,u_i=-u_i\gamma$. It is complete on the cylinder, tangent to both faces of $|\theta|<\pi/2$ and Killing after multiplication of the metric by $\sec^2\theta$. The commutator is invariant under these global conformal flows by the same support proof. Thus the simultaneous Lie derivative of the two-point kernel is symmetric. Each differentiated term, including the tensor-index terms, shifts one frequency by at most one, leaving strictly opposite signs in fixed order. The transpose has disjoint support. Smear spatially and use uniqueness of the Fourier coefficients of a periodic distribution in the **two independent times** on the full cylinder; the derivative vanishes. One cannot first truncate to the slab. The four boosts and six spatial rotations give connected de Sitter invariance; Gaussianity transfers it beyond the two-point function. If working with potentials, compact co-closed tests are codifferentials of compact two-forms here: the dual three-form is closed and $H_c^3(I\times S^3)=0$ by compact-support duality with $H_1$. Thus no residual potential test sector is being silently discarded.
* Given a common germ-local, isometry-covariant conserved stress with the specified anomaly **on these states and splices**, isotropy of the de Sitter stabilizer forces proportionality to the metric and the trace fixes it. Time-only interpolation from a de Sitter collar then kills $w^4\Delta\rho$ on the target and on the cylinder. This conditional argument could replace an independent absolute cylinder premise; it does not construct the renormalized observable. A gauge-fixed implementation still needs the Ward/ghost cancellation in [27, p. 8 remark (d)](https://arxiv.org/pdf/gr-qc/0303106v1#page=8). [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) extends a net given the representation and invariant cyclic vector; it does not supply this stress.
* **A01m.8.** [34, Belokogne–Folacci v3 pp. 15–16 (129)–(133)](https://arxiv.org/pdf/1512.06326v3#page=16) is the Maxwell contribution, not the full massless Stueckelberg limit. In (130) multiply the bracket by two to use $(4\pi)^2$ units. Replacing Riemann square by twice Ricci square minus $R^2/3$ gives $-\Box R/10+(31/90)R_{ab}R^{ab}-(31/270)R^2=-\Box R/10-31E_4/180$. Expanded (132c) matches the first tensor. From $-18$ to $+12$ add $-H^{(1)}/(576\pi^2)$ before absorption: the cylinder time entry $-18/w^4$ gives $+1/(32\pi^2w^4)$. [33, v3 pp. 3,5 (7),(13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) is Euclidean with a flat reference; $3(31/180+v_{\rm vec}/360)/4$ gives $11/120,37/240$ in radius times energy, hence densities $132,222$ in $d_0/w^4$. [26, pp. 5,8 (2)–(4),(14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) uses positive time sign; $11/(240\pi^2w^4)$ maps to 132. Holding 222 across the reverse switch creates **+90**, not photons. These calibrations do not identify Euclidean and Lorentzian vacuum prescriptions.

PDF SHA-256 prefixes checked: [27] 8bf37ce512e99c4b, [29] fb2b3117f435e2a9, [31] 676f41aac1dcff7f, [32] 52c13c4c5236af74, [33] fc19350c2c93eb9a, [34] b86f77dae14563e4, [35] e66939614950a791. The sign and edition qualifications attach to these texts.

## 7. Other primary comparisons and evidence revisions

* [1, pp. 2–3 (1), Condition 1 and validity paragraph](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity and envisages self-consistent semiclassical gravity well below Planck curvature. [2, §I.C pp. 5–6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses reduced Minkowski perturbations with transverse smearing. Neither tests the unrestricted unsmeared chart law. [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) uses bounded curvature, null completeness; [7, p. 5 Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) requires positive whole-axis $C^2$ scale, complete slices and two null ends and treats independent endpoints. Here $H/w\to0$ gives $-2\int H^2/w$ by parts; neither tests the residual. [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) switches scalar potential and slice curvature, not two anomaly coefficients.
* [9, pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3): time-minus-radial is opposite crossing null, yielding $-2\alpha[H'''+3HH''+6(H')^2]$ in the residual. Only box-free (16) puts its $a$ in the $\beta$ slot; trace gives $-2a$, transformed term $2a$. No allegation on (15), no logarithmic flow through $H=0$. [18, pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=2) has the undivided Hessian, positive derivative assumption and opposite displayed scalar sign. At $\beta=0$ the operator here comes from $R-\alpha R^2/6$. [12, pp. 8–9 (2.16) and after (2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes the radiation constant to half their parameter by pole regularity, with $cw_0=1$, not $Y>0$.
* [16, p. 3730 end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from a small-correction requirement. [20, pp. 1954,1957–58 (3)–(9),(32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): writing $U_2=w''/w$, I get $2HF'-YF=2Hw'''/w-U_2^2+2H^2U_2-3H^4-2uH^2+u^2$. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ for (9) **only**. The expandable positive-$\Lambda$ particle-free closed solution has $C=K=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. The scan's unit cylinder time entries are $-18,-6,3$; the second gives $-2\beta_S$ after division, not $-6\beta_S$. The final single contraction in (4) leaves a Ricci square in the trace. In (39) the mixed lapse denominator is cubed; $\dot N\dot a\ddot a/N^3$ has weight two rather than one under constant time rescaling. A unit-clock equation alone cannot justify that off-gauge expression. Keep the divergence and finite-clock objections separate from the Friedmann substitution.
* [17, v1 p. 7 (2.3)–(2.5), pp. 13–16 (3.4)–(3.15)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13): same single-contraction trace issue; opposite third base $+3X^2$, vacuum included in closed radiation, division by nonzero velocity after (3.8). Expanding (3.12) keeps the minus on $\widetilde\alpha_3/\widetilde a_0^6$ versus the plus in (3.14). Do not attribute this to the unchecked journal edition.
* [22, lower notice p. 2695, (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): lower limit at the beginning of the universe; finite probability only for the symmetric bounce among asymptotically classical solutions, **his** $\beta/\alpha>3$. Not ANEC. PDF hash prefixes [16] 5618b4f41f52751c, [20] c57d14a515a03821, [22] 2d27ae1a62165428. **Unchecked:** publisher PDFs [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401; [15](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not primary equations. [13] background only. No priority inference.

**Changed companion.** I matched the [public R19 v7 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/b6f0ba6f18d0a13c35e8f0441239e3ecf74a2e51/research/papers) to [R19](frw-classification.md) 8ba4a7acba89fe5f9f181446e1a7c2c2a6a498de3a9e50386b2e1f6c076e061b, [13](frw-classification.review13.md) 57ad9ceb6fa15861058053ba030ebe5a39cc8de285fdbea4a5c181340422416d and [14](frw-classification.review14.md) 0d2631574eab4902cbab53368af3609a62e874bdfecc1c2aa8173db6ced4904e, not prior companion 5953222a. Its §§1,3.1,3.3,5.1,5.3 (9)–(11) still map $(a,U,f,F,D,\kappa)$ to $(w,F,f_R,J,S_{\rm res},\eta)$ here; $2N_D$ Majoranas. Its joint norm uses ratios of suprema and a different amplitude; its cylinder switch is opposite, hence $-90$. Its whole flat row requires full Euclidean slices, all cosmic time, **global** residual NEC and a two-sided complete null geodesic, giving analytical staticity for $\alpha=0$ or $\beta+9\alpha\le0$, WEC/DEC instead $\alpha\le0$ or that half-plane. Not the conditional sign row or Lemma 3 necessity. I checked the transfer, not all R19 estimates. Keep R19v7M1 positive starts, M2/P1 reciprocal-clock disagreement, P2 derivative sharpening, P3 units and E1–4 with that ledger. None supplies a premise for Theorem 1.

## 8. Formal boundary, chronology and dispositions

**R10v8M4 · release hold.** I fetched the exact [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff), including the full proof. All seven input digests agree with [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS) and the map in [receipts](../proofs/anec-m2-iff/receipts.json), whose SHA-256 is 8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9. I used only existing proof_status for anec-m2-iff; no verification job. Lock intact. [Challenge](../proofs/anec-m2-iff/Challenge.lean) 1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec, [Main](../proofs/anec-m2-iff/src/Main.lean) 1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6.

* Public lines 1–242 coincide. Challenge 13–64 gives coordinate partials, curvature contractions, Hessian and (1), not a variational sign inferred from comments. Lines 103–134 give the all-real affine ODE, nonzero null velocity, componentwise absolutely continuous competitors on nondegenerate compact intervals with strict future timelikeness a.e. and whole-line integral. Differentiability plus the smooth ODE bootstraps regularity; constant extension outside a competitor interval does not change a.e. tests. Lines 154–173 impose smoothness, Lorentz congruence (invertibility follows by determinant), timelike $dt$, symmetry and conservation. At 181–221 all sixteen equations apply everywhere; every metric, stress and geodesic is quantified, integrability precedes the sign, extra admissibility is trivial, all null directions are tested on the residual, and one smooth map with positive **domain** factor is required, not surjectivity. No state or global-hyperbolicity cut.
* Challenge 253–257 equals Main 6094–6098. The hole at 258 belongs to the target. Main 6099–6114 uses clause_N1 (2621, nonzero first coefficient away from the oblique line), clause_A3 (4353, both curved tests negative), clause_H3 (5949, both positive) and MC_anom_zero (6066). Only the first conjunct of MasterConjecture.m2_iff is the biconditional. The other conjuncts are partial WEC results. The first alone does not certify strict pointwise signs, the unified reduction, profile necessity, integral evaluations, extensions, joint costs, state comparisons or journal additions.
* [Lake](../proofs/anec-m2-iff/lakefile.toml) has Statements as a Main-library root importing Mathlib; both principal files import Mathlib directly. [Toolchain](../proofs/anec-m2-iff/lean-toolchain) v4.35.0; requested Mathlib, [manifest](../proofs/anec-m2-iff/lake-manifest.json) and reported export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679 despite inputRev v4.35.0. Other resolved prefixes: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. [Comparator](../proofs/anec-m2-iff/comparator.json): Challenge vs Main, that target alone, nanoda enabled, only Classical.choice, Quot.sound, propext permitted.
* 11 Dec 2026 UTC: created 21:48:25 → failed declaration audit 84 at 21:51:09 (return −15, manifest warning) → proved submission 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 finished 22:05:24. Both accepted, exit zero; hashes, modes, times and kernels match (nanoda and lean-default, plus leanchecker-paranoid, lean4lean, con-leche, con-ron on 71). [Statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) histories show simultaneous 12 Dec 09:11:40 backfill, not a public statement-first record. Historical execution, cache, failed-audit detail and earlier ordering are internal-only, not replayable from this export. Recover checker/dependency evidence and resolve the warning; obtain independent clean pinned replay with logs.

I rehashed the [public draft sequence](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md) through v7; dates are path records, not independent timestamps. SHA-256 prefixes below. V8 is bound locally, not assumed public.

| Draft / date in December | Digest and report sequence |
|---|---|
| v1 report only | 52415e1b2ade; 1 minor revision; bytes unchecked |
| v2 Dec 12, 09bb91e | a0352f9f7324; 2 favourable, then 3–4 adverse on the same bytes at 73387c7 before joint proof export |
| v3 Dec 12, fdf8f32 | fd5c12dc243b; intervening version |
| v4 Dec 13, 8eb2ceb | b2d70111f032; 5–6 held |
| v5 Dec 28, d5ee605 | c8a150b04427; 7–8 held |
| v6 Dec 29, 59de0c0 | caa958eba796; 9–10 held |
| [v7 Dec 30, 946e26e](https://github.com/benbromhead/alcubierre_metric/tree/946e26e24fc5f058a623855f832add074c6d4fb7/research/papers) | 664596b2849ca5374a51b113f281edeec71b5a531268f980efe7d08cf4e05182; matches original checkout. [11](anomaly-classification.review11.md) 26cc901346a7f10480ca3259f01f6cd47c04740fe85e9e0b532646cb7293d58d and [12](anomaly-classification.review12.md) bf439c5bc3383834fd65b54a4a9d5391faeb763bdd9a6e795b92933a8467fd3d match public files; held, scalar prescription disputed. |

Rehashed [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [v7 closeout](../../logs/20261230T010002Z.md) b311de76a2ad, [E1](../../logs/20261230T020002Z.md#a-rate-test-on-the-whole-axis) 093368496514 and [journal candidates](../../logs/20261230T160002Z.md) 5e211cbd5ffa. The journal's attribution of a review is not proof of a returned verdict.

| Request | Disposition on this digest |
|---|---|
| R10v7M1 / M2 / E1 | Equality interval including both endpoints; absolute-value convention; one-sign whole-axis lemma checked separately (§3). |
| R10v7P1 / A13c.1–4 | Normalized replacement, correction and finite terms supported; literal older pole not reconciled (§5). |
| R10v6M1 / M2 | Lake root versus import checked (§8); continuous inextendibility supported on both complete static domains only (§2). |
| R10v6P1 / P2 | Changing coupling profile explicit (§3); spin substitution and state transport supported, absolute Maxwell stress still conditional (§§5–6). |
| R10v6P3 / P4 | Flat prescription and same-germ splice checked (§5); component, transfer and control flags checked (§4). |
| R10v6E1 / E2 | Fixed-metric retuning and occupation difference only (§5); transferred threshold and exceptional coupling both signs (§§3–4). |
| R1 / R10d | Definition and export map checked, provenance and clean replay open (M4). |
| R2 / R5 / R6 | Costs, species and units (§§3,5); residual and every tensor distinguished (§4); full round geometry analytical (§2). |
| R3 / R4 | A02-specific rate and proper-image questions not closed here. |
| R7 / S10a | Use one FRW synthesis; keep signed exceptional-line and wall proof as a technical companion, not a rival synthesis. |
| R8 | **Open:** human QFT-on-curved-spacetime review of stress, signs, transport, branches, control and scope before submission. |
| R9 / S10c | Chart law, not propulsion, P05 or a replay-method result. |
| R10a / b / c | Reduced comparison only (§7), no published-error allegation; threshold contact and both homogeneous seams checked (§1). |
| R10-C1 / R10-P4 / P4.1 | Local key mostly met, see M1 and M3; reference numbers and $h\ell$ checked. |
| R10-P1 / P2 / P3 | Negative multiplier somewhere; strict residual scalar with smooth ends; slab, patch and covers separately checked. |
| R10v4M1 / M2 / M3 | Four specified recipes only; Simon scans checked; generic block, vector count and null variables separated. |
| R10v4P1 / P2 / P3 / P4 / P5 | Printed-equation dictionary only; transfer versus law; two-sided lines and wall fibres; undivided comparisons; [10] v1, [12] v4 and new R19 map checked. |
| R10v5M1 / P1 / P2 / P2a / P2b | Suprema explicit; negative-coupling subclass; non-assumption not nonexistence; Maxwell upper and scalar lower roots qualified. |
| S01a / b / c / d | 18 unattained; cuts separate; no allegation; contraction not norm. S01.1–7 map to a, d, R6, b, R5, R2, c. |
| S10b / d / e | Physical dictionary and scope met; minor local symbol clarifications M1, M3. S10.1–10 map to R3, R7, R9, R1, S12/R8, R2, d, e, S11, c. |
| S11a / a.1 | Originals remain unchecked; lower Anderson correction checked. |
| S11b / b.1 / b.2 / b.3 / b.4 | Closed and Jordan comparisons checked, Parker–Simon v1 only, Simon printed-expression issues b.2a–e retained (no off-gauge validation, no independent clearance of b.2f), spin-one equation and rejection checked; no half-ray or subtracted proxy. |
| S12a / b / c | Correctness role and own calculation supplied; require independent same-byte physical assessment and calculation, retain dissent, clean replay and specialist hold. No sibling-only request closed. |

## 9. Independent runnable calculation

I ran this self-contained JavaScript in a fresh isolated VM context in eval (Bun 1.5.0, no imports or file/network access in the calculation). Reproduce by feeding the block to `node -` on standard input (modern Node supporting BigInt). The input is the two sectional curvatures derived in §1 and the mixed scalar Hessian, not the proposed residual. Arrays are polynomials in $T$; integer arithmetic throughout the polynomial tests (small integer prefactors within exact Number range, BigInt coefficients). Checks include all values of $T$ for **specified parameter tuples**, including negative controls, not all parameter choices. The last two output lines are floating-point diagnostics, not proofs of optimality or a Lean replay. In code h denotes $h_\infty$, v denotes $\nu$, K is zero for flat, q is a common denominator, a and b are coefficient numerators before multiplication by the base sign. The turning-field equation is divided only by the nonzero field at finite base point. The round test rescales rates and coefficients inversely to keep integer input.

```js
// Polynomials in t=tanh(nu*r), low degree first. Exact integer arithmetic.
const plus=(...xs)=>{
  const s=[];
  for(const a of xs) a.forEach((v,i)=>s[i]=(s[i]??0n)+v);
  return s;
};
const mul=(...xs)=>xs.reduce((a,b)=>{
  const s=Array(a.length+b.length-1).fill(0n);
  a.forEach((v,i)=>b.forEach((u,j)=>s[i+j]+=v*u));return s;
},[1n]);
const m=(c,...xs)=>mul([BigInt(c)],...xs);
const check=(...xs)=>{if(plus(...xs).some(v=>v!==0n))throw Error('nonzero polynomial')};
const t=[0n,1n],x=mul(t,t),z=[1n,0n,-1n];
function blocks(e,h,v,K,a,b,q){ // physical alpha=a/q, beta=b/q
  const D=P=>m(v,z,P.slice(1).map((u,i)=>BigInt(i+1)*u).concat(0n));
  const H=m(h,t),u=m(K,z),X=plus(u,mul(H,H)),Y=plus(D(H),m(-1,u));
  // Mixed Ricci = row sums of sectional curvature; 0 is base.
  const normal=m(e,plus(D(H),mul(H,H))),tangent=m(e,X);
  const R=[0,1,2,3].map(i=>plus(...[0,1,2,3].filter(j=>i!==j).map(j=>i*j? tangent:normal)));
  const r=plus(...R),r2=plus(...R.map(y=>mul(y,y)));
  const Hess=R.map((_,i)=>m(-e,i?mul(H,D(r)):D(D(r)))),box=plus(...Hess);
  // Mixed residual times 12q; retain trace terms.
  const P=R.map((y,i)=>plus(m(12*q,y),m(-6*q,r),
    m(a,plus(m(4,Hess[i]),m(-4,box),mul(r,r),m(-4,r,y))),
    m(b,plus(m(12,y,y),m(-8,r,y),m(-6,r2),m(3,r,r)))));
  const base=m(-e,P[0]),nullsum=plus(base,m(e,P[1]));
  const A=e*a,B=e*b,F=plus(m(2,X),Y);
  check(r,m(-6*e,F));check(D(base),m(3,H,nullsum));
  check(base,m(-36*q,X),m(-36*A,F,Y),m(72*A,H,D(F)),m(36*B,X,X));
  check(nullsum,m(24*q,Y),m(-24*A,D(D(F))),m(24*A,H,D(F)),m(-48*A,F,Y),m(-48*B,X,Y));
  check(D(D(Y)),m(2*v*v,Y,plus([1n],m(-3,x))));
  if(K && v!==h)throw Error('curved rates');
  const L=K ? [-2*q+4*K*(A+B)+8*A*h*h,-2*q+4*h*h*(B-A)]
            : [-2*q+4*A*v*(3*h-v),-2*q+4*B*h*h+4*A*v*(2*v-3*h)];
  check(nullsum,m(-12,Y,plus(m(L[0],z),m(L[1],x))));
  return [base,nullsum];
}
for(const e of [-1,1]){
  for(const [h,v,K] of [[3,8,0],[5,1,0],[2,7,0],[3,3,4],[4,4,7]])
    for(const [a,b] of [[0,0],[1,0],[0,1],[-3,7]])blocks(e,h,v,K,a,b,5);
  for(const j of [-1,0,1,2,4]){ // h=1, a_star=1/4, b_star=j/8
    const [P,N]=blocks(e,1,2,0,2*e,j*e,8);
    check(P,[-288n],m(36*j,x,x)); check(N,m(-96*j,x,z));
    if(j>0){ // psi^2=j*z/4; psi'/psi=-2t
      const logSlope=m(-2,t);
      check(N,m(-24*j,z,logSlope,logSlope));
      check(P,m(-48*j,x,z),[-288n], [36n*BigInt(j)],m(-24*j,z),m(-12*j,z,z));
      check(m(-4,z),mul(logSlope,logSlope),m(3,t,logSlope),[2n],m(2,z)); // scalar ODE divided by psi
    }
  }
}
console.log('both signs: 40 block cases; 10 degenerate cases (6 turning fields)');
// C=37,K=13, A=12/3700, B=62/3700. Add s scalars in units 1/3700.
for(const s of [0,1,38]){
  const [P,N]=blocks(1,37,37,13*37,12+s,62+s,3700*37);
  // C and K scaled by 37 to keep h integral; P,N include 12q
  const C=37*37,K=13*37,q=3700*37;
  check(P,[-BigInt(36*C*(q-(62+s)*C))],m(-72*(C*C-K*K)*s,z,z));
  check(N,m(-96*(C*C-K*K)*s,z,z));
}
console.log('round: full density and null polynomial, 0, 1, 38 extra scalars');
const p=1+Math.sqrt(2/3),d=1/(2*p*(3-p));
console.log('p, d, costs',...[p,d,12*d,4*p*p*d].map(y=>y.toFixed(8)));
console.log('first counts',...[12/100,4*p*p*d,4].map(y=>Math.floor(360*Math.PI*y)+1));
```

Observed output:

```text
both signs: 40 block cases; 10 degenerate cases (6 turning fields)
round: full density and null polynomial, 0, 1, 38 extra scalars
p, d, costs 1.81649658 0.23257654 2.79091846 3.06969385
first counts 136 3472 4524
```
