# A01 / R10 v6 · Independent correctness review 9

<!-- review: correctness caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617 -->

**Verdict: retain Theorem 1 and the two conditional comparisons; hold external submission.** This is an agent assessment, not peer review, an independent Lean replay or a QFT-on-curved-spacetime specialist assessment. I found no failed implication, missing coefficient ray, false energy-table entry or counterexample to the stated theorem. The exact local equation, including its split and unrestricted solution set, matters. I do **not** infer a controlled semiclassical ANEC violation, a Maxwell state construction, or a theorem for globally hyperbolic charts only.

**Binding.** I read and rehashed [revision 6](anomaly-classification.md): 867 lines, 75,534 bytes, SHA-256 `caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617`. Equations and [1]–[24] use its numbering. The new signed checks include $M_0=-522/185$ after an uncompensated vector switch, and transferred/total ratios about $0.10327,-0.24545$ at the two new strict flat rates. Neither passes both coefficient-scale cutoffs. §8 gives my standalone calculation, not a run of supplied code.

**R10v6M1 · optional precision, §7.** Replace “the `Statements` import” by “`src/Statements.lean` (a Lake root containing only `import Mathlib`)”. Both `Challenge.lean` and `src/Main.lean` import Mathlib directly, not `Statements`. The seven hashes and target are right. **R10v6M2 · analytical lead, §6.3.** The explicit optical domains appear to settle the two remaining static continuous-extension questions by a different argument (§4 below). This is a new review argument to check separately, not a defect in leaving the question unchecked, an application of the globally hyperbolic theorem or part of any receipt.

| Symbol | Meaning here |
|---|---|
| $g,G,T^Q,S_{\rm res},S_{\rm tr}$ | Metric, total Einstein source, model term, residual $G-T^Q$, transferred RHS $G+\alpha H^{(1)}/6$ |
| $\alpha,\beta;\varepsilon,j;A,B;D_\star$ | Einstein-unit coefficients; base sign and slice index; signed pair $\varepsilon(\alpha,\beta)$; maximum absolute coefficient |
| $r,w,H,u,X,Y,F$ | Unit base coordinate, warp, $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; prime is $d/dr$ |
| $\Pi,N;f_R,J$ | Residual base component and null coefficient; $1-2AF$, $f_R-2BX$ |
| $h,\mu,p,b_\star$ | Flat limiting rate, transition rate, $\mu/h,Bh^2$ |
| $p_\star,b_0$ | $1+\sqrt{2/3}$ and its equal-positive-coefficient saturation parameter |
| $c,w_0,C,K,x_c,q_c$ | Curved rate, central radius, $c^2,w_0^{-2},K/C,(B+5A)/(B-A)$ |
| $h_\infty,\nu,T,\xi,L,M$ | Positive limiting and transition rates, $\tanh(\nu r)$, $T^2$, flat and curved $N/Y$; bracket subscripts 0, 1 denote centre and limit |
| $\theta,\lambda,k,\mathcal I$ | Conformal base coordinate, affine parameter, tangent, total affine integral (13) |
| $\tau,\rho,\varphi,\Sigma,\omega$ | Static optical time, lifted polar coordinates, optical spatial domain and physical conformal multiplier in §4 |
| $\Lambda,\psi,V,W_0,W_g$ | Cosmological constant, reconstructed residual scalar and potential, scalar kernels on flat and rescaled strips |
| $\ell_P,\kappa,\eta$ | Planck length, $8\pi G_{\rm N}$, coefficient of the **full** Lorentzian matter $R^2$ integral |
| $N_s,N_D,N_v,n_E,v_{\rm vec}$ | Real scalar, Dirac, Maxwell counts, $N_s+11N_D+62N_v$, vector weight in $\alpha$ |

## 1. New comparisons: what actually follows

**R10v5M1, R10v5P1.** Both changes are present in the abstract. The two **absolute suprema** concern (17), (20) and both homogeneous choices, not every profile and not every point ($Y''=0$ at $\xi=1/3$). The positive transferred example now explicitly has $f_R<0$ throughout. The line-only hypothesis and the two incomplete cuts remain visible. The abstract gives a numerical regime and distinguishes matching a prescription from semiclassical control.

**R10v5P2a / A01m / S11b.3, closed.** I used [5, pp. 9–10, (2.13a,b), (2.14a–f), (3.1a,b), n. 1; pp. 14–16, (4.1)–(4.6b) and following paragraph](https://arxiv.org/pdf/2308.11040v1#page=9). The opening of IV speaks of scalars; (4.3) explicitly includes spin one. The match takes that input as given. With $G_{\rm N}$ restored, the weighted vacuum coefficients are $\kappa(\alpha_q,\beta_q)$; the third tensor in [5] is **minus** (1)'s, with compensating plus in (4.2). Do not add both representations of radiation: use the conformal vacuum, zero extra classical radiation, and zero independent gravitational $R^2$ coefficient as in the footnote. The massive-field WKB cancellation discussed on pp. 9–10 is not this premise.

For the *full sphere*, $C>K>0$, setting both endpoints to zero requires $2(\beta-\alpha)C=1$ and $2[(2+x_c)\alpha+x_c\beta]C=1$. Hence $x_c=(\beta-3\alpha)/(\beta+\alpha)$. For the $+12$ pure-vector list I get
$$
(x_c,\alpha C,\beta C,\Lambda/C)=(13/37,3/25,31/50,57/50).
$$
§8 checks the **expanded** (2.14) data against an independent curvature calculation. In units $C=1$ the resulting local density and trace are $3[13/37+(24/37)\xi]-57/50$ and $4(57/50)-6[1+13/37+(24/37)\xi]$. They satisfy both equations (3.1), including at zero velocity. Isotropy gives the pressures. A traceless conserved isotropic difference would satisfy $(w^4\Delta\rho)'=0$; the density fixes this constant to zero, not just the trace or the two asymptotic limits. $Y>0$ excludes the exact de Sitter ansatz of (4.4). At the ends $\sqrt{1-4\beta\Lambda/3}=6/25$, giving $\beta X_\infty=31/50$ rather than $19/50$. Their rejection of the plus branch at fixed $\Lambda$ is real; here $\beta\Lambda$ is fixed and both $C,\Lambda$ scale like $1/\beta$. This is not a perturbative exception to their selection rule.

At constant unit round radius the base entries of $(H^{(1)},H^{(3)})$ are $(-18,-3)$, so the vacuum density is $3(\alpha+\beta)/w^4$ with the radius restored. The two vector numbers are $222,132$ in the units of §6.5. Keeping the former while switching the local term to the latter would leave a spurious **+90** offset in those units. On the fixed bounce $\Delta(\alpha C)=-3/10$ gives $\Delta M_0=4(2+13/37)(-3/10)=-522/185$, losing even residual NEC. The closed match does **not** construct a cylinder field-strength ground state, identify its representation under transport, or independently fix its finite vacuum number. Those are real remaining physical checks, not hypotheses of (3).

**R10v5P2b / A01n, flat.** [24, pp. 3–4, Definitions 1.1–1.2 and CLoc; pp. 6–9, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=3) applies to a four-dimensional massless conformal scalar. The open time strip is causally convex by monotonicity of Minkowski time and globally hyperbolic by the spatial speed bound and complete Euclidean slices. So is its positive rescaling. Restriction from Minkowski gives the correct commutator on the strip by causal convexity and uniqueness of the Green operators. For the orientation- and time-orientation-preserving identity to the rescaled strip the weight-one map is division by $w$; the inverse test weight is $w^3$. In particular
$$
(-\Box_g+R/6)(f/w)=w^{-3}(-\Box_m f),\quad
W_g(f_1,f_2)=W_0(w^3f_1,w^3f_2),
$$
where $m$ denotes Minkowski metric and the respective volume measures are used. Compact supports stay interior; positivity, the antisymmetric part and Hadamard wavefront relation survive. There is no need to regularize the strip ends. This verifies the kernel, not the stress subtraction.

[3, pp. 3–4, (2),(5)–(7); pp. 7–8, (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) uses a mixed-index $w^{-4}$ state term and $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$, with $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. The flat vacuum term vanishes. For a precompact small diamond, multiply $\log w$ by a smooth cutoff equal to one on a neighbourhood of its closure and supported inside the strip, then extend by zero. The rescaled vacuum kernels and metrics agree **on the diamond**, so their coincidence data agree for a common local covariant prescription, including the same finite terms. This justifies using the formula *conditionally* on the strip; it neither uses the shrinking excited-state construction nor transports a vacuum to a static slab. The localized small-amplitude (37)–(42) geometry does not test the residual. Even exact agreement of $W_g$ and zero Minkowski stress do not select $\eta$. At fixed metric and Einstein split $\Delta L_0=4\Delta\alpha\,h^2p_\star(3-p_\star)$, so any nonzero shift destroys this saturation. R10v5P2 is met as a comparison, not as a specialist determination of physical validity.

**A01j, A01j.1, R10v4P2.** A coefficient shift changes the residual by $\Delta\alpha H^{(1)}/6$; moving the original term to the left with its operator does not change the residual. Along (12), $N/w^2=J R_{kk}-d^2f_R/d\lambda^2$; the transferred tensor replaces $J$ by $f_R$. The first affine derivative $-2AF'/w$ vanishes separately at both ends. Bounded multipliers and brackets times integrable $Y/w^2$ justify the integrals. Strict brackets imply $\int J R_{kk}>0$, hence some $J<0$ but not necessarily a crossing. The normalized mean of $\xi$ in (14) is the Euler beta integral ratio $\mathrm B(3/2,1+1/(2p))/\mathrm B(1/2,1+1/(2p))=p/(3p+1)$. At $p=8/3$, $Ah^2=Bh^2=3$ this is $8/27$: $f_R=-15+4\xi$ and $J=-15-2\xi$ give transferred and residual ratios $-373/27,-421/27$. Both numerators are positive, since $\mathcal I<0$.

For $p=p_\star$, $3p(2-p)=1$ makes $L=-2+4b_\star(p+1/3)$ constant. Conservation yields $\Pi/h^2=3(1-b_\star)+3L(1-\xi)/2$ and $N/h^2=pL(1-\xi)$. At $b_0=(12-3\sqrt6)/20$, $N=0$, $\Lambda=3h^2(1-b_0)>0$, and $\beta h^2=b_0<1/4$ is the lower limiting root. This too is singular as $\beta\to0$ at fixed shape. At $b_\star=6/25,1/3$ the transferred bracket $L-4b_\star\xi$ has negative limit in both cases. The transferred/total ratio is
$$
-L/2+2b_\star p/(3p+1)=1-2b_\star[p+(2-p)p/(3p+1)].
$$
It exceeds $1-4b_\star>0$ in the first case and is below $1-2b_\star p<0$ in the second. Thus the **integrals** are negative then positive. Holding species fixed does not hold the geometry fixed. The mean changes sign at $b_\star=1/(2[p+(2-p)p/(3p+1)])$; pointwise transferred NEC instead starts only at $b_\star=1/[2(p-2/3)]$. These are different thresholds.

## 2. Reduction, seams and adversarial checks

Use $g=w^2\widetilde g$, $\widetilde g=-\varepsilon d\theta^2+\gamma$, fibre curvature $\varepsilon j$. In product normal coordinates the connection difference is $wH$ times $\delta^a_i\delta^0_j+\delta^a_j\delta^0_i-\widetilde g_{ij}\widetilde g^{a0}$, where coordinate zero **here** is the base. Product differentiation contributes $H'+H^2$ after removing $w^2$; the quadratic contribution scales with $H^2$. §8 contracts these directly. The mixed Ricci eigenvalues are $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$, the latter triple. Multiplying their difference by $-\varepsilon$ gives $-2Y$; the square and $-2R/3$ terms multiply this by $-2\varepsilon X$. The crossing-null Hessian of $R$ contributes $R''-HR'$. I get
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
A unit-base null vector exists in either signature; fibre-null vectors saturate in the static case. The fibre divergence vanishes by the isotropic block and base-only dependence. The base divergence is $-\varepsilon(\Pi'+3HN)$; $X'=2HY$, $F'=4HY+Y'$ cancel the two coefficient terms separately without dividing by $H$. This checks (7)–(10), including reversal of both coefficients when the sign and nonzero slice curvature are reversed together.

* **Flat (15)–(17).** The derivative expression reduces to $H'''+3HH''+6(H')^2$. A negative limiting bracket already fails at finite $r$. Both $Ap(3-p)$ and $B+Ap(2p-3)$ must be positive; adding $A(3-p)(2p+3)>0$ to the latter gives $d=B+9A>0$. Conversely the loss from $d$ is bounded by $9As$ or $11|A|s$, less than $d/2$ in (17). The dimensionless sum gives $h\ell$, not $h^2$; $U_0 h^2,dh^2>1$, $2<p<4$ give strict margins. Necessity only for that profile.
* **Curved (19)–(20).** $X+Y=C$ gives $F'=2HY$; the derivative expression divided by $Y$ has endpoints $4C+2K,-2C$. At $C=2K$ (20) gives $(M_0,M_1)=(q_c,4/q_c)$. The flat sign is $\operatorname{sgn}(\beta+9\alpha)$ where applicable. At $\alpha=0$ off the origin choose curved sign $\operatorname{sgn}\beta$; at $\beta=-9\alpha\ne0$ choose $-\operatorname{sgn}\alpha$. The homogeneous alternatives give $L_0=26/3,L_1\ge2/3$ on the closed inner cone including the boundary rays and $M_0>2/3,M_1>74/3$ outside. No continuity at the switch is needed. At zero integrate the residual NEC; Minkowski is nonvacuous.
* **Flat rigidity, §6.2.** For $\alpha=0$, $\beta>0$ an upward passage between two interior levels of $|H|<1/\sqrt{2\beta}$ contradicts $H'\le0$ there. Even touching either threshold forces exponential decay of $w$ on one tail. This contradicts $d(\int_0^t w)/d\lambda=w\dot t$ constant nonzero on $\mathbb R$. Thus $H'\le0$ everywhere, directly also for $\beta\le0$. Any nonzero $H$ repeats the finite-tail contradiction. No rigidity claim for arbitrary conformally flat metrics follows.

## 3. Lines, cuts and extensions

The flat maps replace the base by $\theta$. The round recursion gives the three diagonal products of squared sech factors; $\cos\theta+U_4>0$ and the quotient identity in §3.1 give the pullback. The static polar map uses radius $e^y$ and angle $\theta$. All preserve the future cone (round time numerator $1+U_4\cos\theta$). In (12) the curved fibre paths are the unit great-circle arc and $t=\tan\theta,e^y=\sec\theta$ of squared speed $-1$ in the latter case. $\dot r=1/w,\dot\theta=1/w^2$ give the geodesic equations and nonzero tangent. The lower warp bound gives both infinite affine ends. The four images have null-separated endpoints; smooth composition on a compact curve image preserves absolute continuity, and integrating strict timelike speed a.e. gives a strictly timelike displacement. No assumption of Minkowski completeness of the image is needed.

The unsigned affine integrals are $2h\,\mathrm B(1/2,1+1/(2p))<4h$ and $\pi(C-K)/(cw_0)$ by substituting $T=\tanh(\nu r)$. The integrand is strictly negative everywhere on the selected line. At $C=K$ that conclusion would fail.

| Domain | Causal and extension test |
|---|---|
| Flat cosmology | Complete, Cauchy time, smooth and continuous inextendibility |
| Hemisphere | Others can exit at the equator in finite affine time; diamonds approach the face. Smoothly extendible, not globally hyperbolic. |
| Full sphere | Each selected segment realizes distance $\Delta\theta<\pi\sqrt{x_c}<\pi$; complete, Cauchy time, smooth and continuous inextendibility. |
| Static flat slab | Finite optical width gives escaping diamonds; all geodesics complete, smoothly inextendible. |
| Static Poincaré-fibre wall | Wedge faces give escaping diamonds; separately $t=e^y=Z$ at fixed base and $z=0$ reaches $(0,1,0,0)$ on the quadric with finite affine tail proportional to $\int^\infty Z^{-2}dZ$. Smoothly extendible. |
| Unwrapped wall | Complete, smoothly inextendible; diamonds still approach $\rho=\pi/2$. Selected line still achronal. |

The last line has $\rho=0,\tau=\theta$; the spherical optical map in §6.3 bounds every competitor's spatial length **below** by $|\Delta\theta|$, but timelikeness would require strictly less. Periodic time would invalidate this test. Both extensions preserve all local stress tests and the affine integral, not necessarily the chart specification. For constant full and reparametrized fibre squared speeds $E,E_f$, the identities $-\varepsilon\dot r^2=E-E_f/w^2$, $\dot\sigma_f=w^{-2}$ bound both rates on finite intervals. The base acceleration stays bounded there; complete fibre data continue, including lifts of quadric solutions $Q''=E_fQ$ in fibre parameter. This proves completeness for every causal type on both flat models and both extensions. First exit along a local geodesic excludes smooth extension. On the full cosmologies the conformal speed bound and complete slices rule out finite interior time endpoints of inextendible causal curves. Only here apply [19, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1): at least $C^2$, time oriented, timelike complete and globally hyperbolic.

## 4. R10v6M2 · separate analytical test of static continuous inextendibility

The following argument is **not in v6**, not formalized and not a claim that [19, Theorem 1] applies without global hyperbolicity. Use the extension definition of [19, §3 p. 8](https://arxiv.org/pdf/1704.00353v4#page=8), in a connected ambient spacetime: smooth isometric embedding as a proper subset, same dimension, continuous nondegenerate Lorentzian metric. I adapt the trapping argument of [25. Sbierski, *The $C^0$-inextendibility of the Schwarzschild spacetime and the spacelike diameter in Lorentzian Geometry*, v2, Def. 2.13 p. 11, proof of Thm. 3.1 pp. 13–16, esp. Steps 1.3, 2.1 and 3](https://arxiv.org/pdf/1507.00601v2#page=13). That theorem itself is for Minkowski. Here are the required replacements.

1. Write either **complete static model** as $\omega^2(-d\tau^2+d\Sigma^2)$ with $\tau\in\mathbb R$. For the slab take $\tau=t$, $\omega=w$, $\Sigma$ an open Euclidean slab. For the lifted wall $\omega=w\sec\rho$ and $\Sigma\subset S^3\subset\mathbb C^2$ is precisely $|\arg z_2|<\pi/(2cw_0)$ with $z_2\ne0$, by §6.3's map. The sector is the intersection of two open hemispheres since the half-angle is less than $\pi/2$. There are no antipodal pairs; the shorter great-circle arc stays inside by positive linear combination. Both domains have a unique continuously varying minimizing segment for every pair, including the constant segment.
2. Parameterize a future piecewise smooth timelike curve by optical time. Its spatial speed is below one. Replace its prefix up to any intermediate time by the constant-speed minimizing spatial segment over the same times, leaving the suffix unchanged. The replacement has speed below one and varies continuously, including at the zero-length prefix. Sliding the join to the end deforms the whole curve through fixed-endpoint piecewise timelike curves to a common representative. Thus any two such curves with the same endpoints are timelike homotopic.
3. From any fixed point on a future timelike curve without a future endpoint, write $s$ for elapsed optical time, $d_s$ for spatial distance to its later point. A fixed initial subsegment has strict time surplus $\delta>0$, so $d_s\le s-\delta$ thereafter by the triangle inequality. If $s\to\infty$, the constant-speed connector has physical length at least $w_*\sqrt{s^2-d_s^2}\to\infty$. If $s$ stays finite, the spatial curve is Cauchy in the ambient Euclidean space or sphere, and its limit must be on the omitted boundary, else there is an endpoint. At the slab faces $w\to\infty$; on the spherical boundary either $|z_2|=\cos\rho\to0$ or the angular face forces $w\to\infty$. Hence $\omega\to\infty$. Reach the final spatial position $\delta/2$ early and wait there: the waiting piece alone has length $\omega\delta/2\to\infty$. Time reversal handles the past.
4. A proper extension would have a timelike first exit, in one time direction: connect an inside point to an outside point by a finite zigzag of local timelike segments (nearby points have a common local timelike future by continuity of cones), and stop on the first exiting segment. The image is open, and the exiting curve has no interior endpoint. In a small coordinate box about the exit the cones have uniformly bounded spatial speed relative to coordinate time and timelike length is bounded by a constant times coordinate-time lapse, by continuity and comparison with a wider Minkowski cone. Fix an inside starting point sufficiently late on this segment. For all endpoints still closer to the exit, any timelike connector contained in the box stays in a common compact subbox by the speed bound and monotonic coordinate time. In a fixed-endpoint timelike homotopy from the exiting subsegment the set of parameters staying in the box is therefore both open (compact path) and closed (common subbox). It is nonempty, so all the arbitrarily long connectors of steps 2–3 must obey the box length bound, a contradiction.

This gives an analytical obstruction in the two stated cases, **not** in the original incomplete wall patch, where the lifted optical geometry and lower bound used here are absent. It does not restore global hyperbolicity. I would retain the v6 disclaimer until separately checked.

## 5. Scales, signs and matter

I used the geodesic unit base direction, not boost-uniform tensor bounds. On these profiles $Y>0$ at finite $r$, $Y''/Y=2\nu^2(3\xi-1)$, so $\sup|Y''/Y|=4\nu^2$, not $\|Y''\|_\infty/\|Y\|_\infty=2\nu^2$. The first derivative versions are $2\nu,4\nu/(3\sqrt3)$. At zeros a relative test must require $Y''=0$; use $D_\star|Y''|\le\delta |Y|$, $0\le\delta<1$, if allowing either sign of $Y$. The curvature contraction is $12[(X+Y)^2+X^2]$ and the largest absolute Ricci eigenvalue $3(X+Y)$ here. Extrema follow by affine interpolation in $\xi$, not by sampling. An extremum only at $\xi=1$ is not attained.

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
|---|---|---|---|---|
| Flat | $6h^2\max(2,p)$ | $4p^2h^2$ | $1-2h^2\max(Ap,2A)$ | $1-2h^2\max(Ap,2A+B)$ |
| Curved | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

* In (17), $2|A|p|3-p|h^2\ge1$, $2<p<4$ give $D_\star$-scaled costs $>3,>4$. In any (15), the centre gives $D_\star h^2\ge2/9$ for $A>0$; for $A<0$, $p>3$ and $Bh^2>1/2$ by the end constraint. Thus no joint pass. At signed $A=B=1$, $p=1/5,h^2=2$ the brackets are $62/25,46/25$, costs $24,8/25$, infima $-7,-11$; $h^2=1/p$ instead gives $12/p,4p$ for small $p$, infima $1-4/p,1-6/p$. Slow alone is possible.
* In (19) eliminate $A$ by adding $2+x_c$ copies of the tail constraint to the centre: $BC\ge(3+x_c)/(4(1+x_c))>1/2$. Costs exceed six and two. Equality at fixed $x_c$ has $AC=(1-x_c)/(4(1+x_c))$, $BC=AC+1/2$, $N=0$, positive $\Pi=3C(1-BC)$ and infima $2x_c/(1+x_c),-6AC$. In (20) $D_\star=B$, $24BK=q_c+7+10/q_c\ge7+2\sqrt{10}$ and $8BK$ is one third of this. $\inf J=-(q_c^2+q_c+2)/(2q_c)$. At $A=0$, $|\beta R|\in[27/2,18)$, derivative cost 6, $f_R=1$, $J\in(-2,-1/2]$.
* Homogeneous flat gives $(48,256/3)$ in $|\alpha|$ units (multiply by $D_\star/|\alpha|$), $\min f_R=-15$, $\inf J=\min(-15,-11-6B/A)$; a finite $J$ zero needs $B/A<-11/6$. Homogeneous curved gives $(96,32)$ in $|\beta|$ units, $\inf J=-15-32A/B$, a finite $f_R$ zero iff $1/32<A/B\le1/24$. At $1/28$ one gets $(1-2\xi)/7$.
* Maxwell costs are $(186/25,62/25)$, infima $(13/25,-18/25)$. For the $p_\star$ family costs are $(12b_\star,4p_\star^2 b_\star)$ and infima $(1-4b_\star,1-6b_\star)$; at $6/25$ the latter are $(1/25,-11/25)$ and at $1/3$ they are $(-1/3,-1)$. At $b_0$ the larger cost is $(8+3\sqrt6)/5$ and the smaller $(36-9\sqrt6)/5$, both above one. The optimum in [review 7 §3](anomaly-classification.review7.md#3-separate-analytical-lead-sharp-simultaneous-flat-profile-test) is consistent: for $3/2<p<3$ the two lower bounds $2p/(3-p)$ and $2p^2/(1+2p^2-3p)$ on the derivative cost increase and decrease respectively, meeting at $p_\star$; elsewhere the tail forces amplitude at least 6 or the centre is impossible. Achieving both bounds requires $A=B=D_\star$. This is a profile optimization only. No simultaneous counterexample here, no general exclusion outside these shapes.

**Units.** Traces $-6\Box R,E_4/2$ give $\alpha\Box R-\beta E_4/2$. With $\hbar=c_{\rm light}=1$ and $\ell_P^2=G_{\rm N}$, [12, p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d_{\rm HHR},2a_{\rm HHR})$ before shifting. Thus
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_{\rm N}\eta,0).
$$
Two Majoranas per Dirac; $v_{\rm vec}=12,-18$ in the quoted dimensional and zeta/point-split schemes respectively; no nonempty list gives $\beta\le0$. Inverse metric variation per volume of the full $R^2$ integral is $-H^{(1)}$, so the $-2$ stress convention adds $2\eta H^{(1)}$. Half action gives half the shift. Under a compact Weyl variation the volume and algebraic terms cancel, leaving $-12\Box R$ in the variation, consistent with the **negative** Weyl derivative in [10, v1 pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) and the half normalization in [21, v5 p. 13 (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Increasing $\eta$ by $N_v/(1152\pi^2)$ mimics the switch from $+12$ to $-18$; decreasing compensates.

Multiplying the cost pair by $\ell_P^2/D_\star$, both Planck tests are below one iff $n_E>6480\pi$ for tuned (20), $N_s>30720\pi$ for homogeneous unshifted pure scalars, $N_v>216\pi/5$ for Maxwell (minimum 136), or $N_s>360\pi(8+3\sqrt6)/5$ for the flat scalar saturation (minimum 3472), respectively. Neither “well below” nor perturbative validity follows. The revised [R19 v5](frw-classification.md) `ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b`, §§1, 3.3, 5.1, 5.3 (9)–(11) and closed vacuum/branch paragraphs agrees: its $(a,U,f,F,D,\kappa)$ means $(w,F,f_R,J,S_{\rm res},\eta)$ here. Its derivative norms, zero convention and amplitude differ. No outstanding half-action discrepancy or transfer of its broader conclusions.

**Energy.** Global tests: “yes” means everywhere, “no” means failure somewhere, “?” means undetermined. At fixed residual NEC the cosmological density and isotropic pressure are $\Pi,N-\Pi$ and the static density, radial pressure and transverse pressure are $N-\Pi,\Pi,\Pi-N$. This gives WEC/DEC/SEC signs from $(\Pi,2\Pi-N,3N-2\Pi)$ or $(N-\Pi,N-2\Pi,2\Pi-N)$ respectively.

| Tensor and class | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and $T^Q$ separately, $Y>0,N\ge0$ witnesses | no | no | no | no |
| All sources at Minkowski control | yes | yes | yes | yes |
| Residual flat (17) or homogeneous, cosmology | yes | $b_\star\le1$ | $b_\star\le1$ | $b_\star\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual same flat, static | yes | $b_\star\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b_\star\le1$ |
| Residual curved (20) or homogeneous, cosmology | yes | no | no | yes |
| Residual (20), static | yes | $q_c\le4/3$ or $q_c\ge2$ | $q_c\le5-\sqrt{17}$ or $q_c\ge5+\sqrt{17}$ | no |
| Residual homogeneous curved, static | yes | yes | yes | no |
| Residual curved equality cosmology (incl. Maxwell) / static | yes / yes | yes / no | yes / no | no / yes |
| Residual slow examples cosmology / static | yes / yes | no / yes | no / yes | yes / no |
| Residual $p_\star$ cosmology, $b_0\le b_\star<1$ | yes | yes | yes | no |
| $S_{\rm tr}$ homogeneous equal-positive flat cosmology | yes | yes | yes | no |
| $S_{\rm tr}$ at $p_\star$, $b_0,6/25,1/3$ or closed Maxwell | no | no | no | no |
| $-\beta H^{(3)}$ in those transfers and homogeneous equal-positive cosmology | no | no | no | no |
| Residual, general law | yes | ? | ? | ? |
| $G,T^Q,S_{\rm tr}$ separately, general law | ? | ? | ? | ? |

The first row fails at each point since the coefficients are $-2Y,-2Y-N$. This is not a norm comparison. At the two saturations $S_{\rm res}=-\Lambda g$ and $G+\Lambda g=T^Q$; $S_{\rm tr}$ then has coefficient $-4\beta XY$, negative off any $X=0$ centre. The homogeneous transfer instead has bracket $26/3+64\xi$, limiting density $3h^2$. At $p_\star$, $2\Pi-N=h^2[6(1-b_\star)+(3-p_\star)L(1-\xi)]>0$; the SEC fails in the tails.

For the other flat cases $\Pi_\xi=-3h^2L/2$. When $p>2$, $3N-2\Pi$ and $N-\Pi$ are concave for increasing $L$, decreasing otherwise. For $A>0,p<3$, $2\Pi-N$ starts positive and is concave for decreasing $L$, decreasing otherwise. For $A<0$ the base component stays negative. The two slow cases have $N_0-2\Pi_0>0$, $\Pi_\infty<0$, and $(m_* N-2\Pi)_\xi/h^2=(3-m_*p)L+m_*p(1-\xi)L_\xi>0$ for $m_*=1,3$ in their stated ranges. For (20), $\Pi_\xi=-3KM/2$, $\Pi_\infty<0$; cosmological SEC has derivative $3K(1-\xi)M_\xi$ and positive endpoints. Static DEC increases from a value of sign $q_c^2-10q_c+8$. WEC minimizes at the centre with sign $(3q_c-4)(q_c-2)$ through $\sqrt8$, then at a positive vertex since $q_c^2-5q_c+10\ge15/4>8/(q_c^2-4)$. Homogeneous curved $\Pi_0<0$ and decreases. The equality rows are metric multiples. No sampled signs used.

For strict brackets $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ give precisely the canonical residual tensor, so its energy results coincide with those above. Conservation gives $V_{,\psi}=-\varepsilon(\psi''+3H\psi')=\Box\psi$. In the variable $e^{-\nu|r|}$ the field has an analytic expansion with nonzero linear term by the positive end bracket, giving smooth inverse and potential extension. I get $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$, hence the quoted $-7h^2/4,8h^2/9$. Not an inversion for $N=0$, fixed universal Lagrangian, stability result or state for $T^Q$.

## 6. Further primary checks

I inspected the original equations or theorem statements, not abstracts. Pages are PDF pages except journal pagination of scans. The comparison is with the specified displayed equations, not an adjudication of a published error.

* [1, pp. 2–3, (1), Condition 1 and following discussion](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity, requires self-consistency and anticipates curvature well below Planck. [2, pp. 4–7, §I.C, (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) studies reduced perturbations about Minkowski with transverse smearing. Neither is the unsmeared unrestricted question (3).
* [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes bounded invariants and null completeness. [7, p. 5 Theorem 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) uses complete spatial slices, two-sided null completeness and independent endpoints, with a lower-limit statement even without convergence. The nonstatic flat cosmologies here satisfy both sets of hypotheses; $H/w\to0$ gives $-2\int H^2/w\,dr$ by parts. Neither tests the residual. [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses slice curvature and scalar potential when the base sign changes, not the two anomaly coefficients.
* [9, PDF pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3): the expanded first tensor gives the time-minus-radial difference $12[H'''+3HH''+6(H')^2]$, opposite the null contraction. With the box term removed only (16) puts his $a$ in the $\beta$ slot. The displayed trace would give $-2a$; the local transformed tensor $+2a$. The mixed radial-minus-time difference of $-H^{(3)}$ is $4H^2H'$ before multiplication. No common normalization, error allegation about (15), or use of the log-slope flow across $H=0$.
* [12, pp. 8–9 (2.16), after (2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=8): pole regularity fixes the integration constant to half **their** counterterm parameter; the round continuation has $cw_0=1,Y=0$. No Euclidean action sign imported. [18, pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=2) has the undivided Hessian structure, assumes positive action derivative for the inequalities and displays the opposite flat scalar sign. At $\beta=0$ the transferred operator here comes from $R-\alpha R^2/6$; dividing across a zero or preserving sign with negative derivative is invalid. $J$ is not generally an action derivative.
* [16, Simon 1990 p. 3730 end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), scan `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`, distinguishes quantum origin from a small-correction constraint. [20, Simon 1992 pp. 1954, 1957–58 (3)–(9),(32)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`: setting $Q_w=w''/w$, I get $2HF'-YF=2Hw'''/w-Q_w^2+2H^2Q_w-3H^4-2uH^2+u^2$ and the other bracket $X^2$. Thus $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ in **(9)**. The particle-free, matterless, closed, positive-$\Lambda$, perturbatively expandable solution has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order and $C=K$. Not the Maxwell geometry.
* **Off-shell test.** On the unit cylinder the time curvature and derivatives vanish, $R=6$, $R_{ab}R^{ab}=12$. The expanded [20] time entries are $-18,-6,+3$; the second contributes $-2\beta_S$ after division by three, not (9)'s $-6\beta_S$. The single final contraction in (4) traces to $-R_{ab}R^{ab}$, leaving $R_{ab}R^{ab}-2\Box R$. I read the same coefficient in [17, v1 p. 7 (2.3)–(2.5), conventions p. 44 n. 2](https://arxiv.org/pdf/gr-qc/9211002v1#page=7), incompatible as printed with the stated one-third relation. [17, pp. 12–16 (3.2)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=12) gives $+3X^2$, includes a closed vacuum constant in the radiation reference after (3.5), and divides by nonzero velocity in (3.8). Expanding (3.12) via (3.13) gives $-\widetilde\alpha_3/\widetilde a_0^6$ rather than the plus printed in (3.14). No conjectured correction used or extrapolated to the journal.
* [22, p. 2695 lower erratum to (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), scan `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: the lower limit is the universe's beginning. Only the time-symmetric bounce among asymptotically classical solutions has finite probability, with **his** $\beta/\alpha>3$. Not ANEC.

**Unchecked:** publisher and Harvest PDF requests for [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401/403. [15](https://doi.org/10.1016/0370-2693(80)90670-X) gave HTML, PDF route 403. [13] background only. No priority finding or abstract substitution.

## 7. Evidence chain and individual dispositions

I checked existing `proof_status` for `anec-m2-iff` only. No proof job. At the [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) I retrieved and hashed **all seven inputs**, [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS) and [receipts](../proofs/anec-m2-iff/receipts.json) `8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9`. All input hashes agree with both maps and the static checkout. Both public receipts agree with internal hashes, IDs, modes, status, exit codes, times and reported kernels. The internal challenge integrity check reports intact.

* [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`; [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Lines 1–242 agree. Challenge 13–64 implements derivatives, curvature order, Hessian and (1); definitions, not variational comments, control. Lines 103–134 require all-real affine motion, nonzero null tangent, componentwise AC competitors with strict tests a.e. on nondegenerate compact intervals, whole-line integral. The smooth ODE bootstraps differentiability; constant extension of a competitor suffices outside the interval. Lines 154–173 require smooth Lorentz congruence (hence invertibility), timelike $dt$, symmetric conserved smooth stresses. Lines 181–221 impose all sixteen equations, universal metric/source/curve, `Integrable` before the sign, trivial `A_true`, all residual null directions and **one** smooth pullback with positive factor on the **domain**. No restriction from unused radiation definitions.
* Target 253–257 equals Main 6094–6098; the statement hole at 258 is not the proof. Main 6099–6114 uses `clause_N1` 2621, `clause_A3` 4353, `clause_H3` 5949 and `MC_anom_zero` 6066. First conjunct of `MasterConjecture.m2_iff` only. Neither a WEC equivalence nor strict pointwise negativity, analytical reduction, rates, transfers, states, extensions or optimization is certified by that conjunct.
* [Lean v4.35.0](../proofs/anec-m2-iff/lean-toolchain); [Lake request](../proofs/anec-m2-iff/lakefile.toml), [resolved manifest](../proofs/anec-m2-iff/lake-manifest.json) and reported export HEAD agree for Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` `v4.35.0`. Other resolved revisions (prefixes): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2-iff/comparator.json): Challenge versus Main, only that target, nanoda enabled, only `propext`, `Classical.choice`, `Quot.sound`.
* 11 Dec 2026 UTC: created 21:48:25 → failed declaration audit 84 at 21:51:09 (rc −15, Mathlib manifest warning) → proved submission 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 at 22:05:24. Both accepted exit zero, reporting nanoda and lean-default, plus leanchecker-paranoid, lean4lean, con-leche, con-ron on 71. [Statement history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/Challenge.lean) and [proof history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/src/Main.lean) show simultaneous 12 Dec backfill `8c403a4`, not public statement-first provenance. Original execution, failed audit details, cache and pre-export ordering remain internal-only, **not replayable from this archive**. Neither the sidecar nor [instructions](../proofs.md) resolve that warning or establish independent clean replay.

**Revision evidence.** I opened the [public paper history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md), hashed v2–v5 at their releases, and matched the original evidence checkout's v5 to that public version. The public main response still gave v5, not evidence of publication of v6. I rehashed reports 1–8 locally and against the public releases. v1 is report evidence only. Dates are recorded chronology, not authenticated timestamps.

| Evidence | SHA-256 |
|---|---|
| v1 per report 1, minor revision | `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` |
| [v2, 12 Dec, 09bb91e](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/anomaly-classification.md) | `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a` |
| [v3, 12 Dec, fdf8f32](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/anomaly-classification.md) | `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123` |
| [v4, 13 Dec, 8eb2ceb](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8eb2cebf6fa5f09ac602d1fbb603c5d2125ad4bc/research/papers/anomaly-classification.md) | `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24` |
| [v5, 28 Dec, d5ee605](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/d5ee60578ea88896ef67fbd34eff9e5b9398714f/research/papers/anomaly-classification.md) | `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b` |
| [Report 1, v1](anomaly-classification.review.md) at `09bb91e` | `5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1` |
| [Report 2, v2 favourable](anomaly-classification.review2.md) at `09bb91e` | `06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6` |
| [Report 3, v2 adverse](anomaly-classification.review3.md) at `73387c7` | `5ebbeaff3697c25c381915c4c80a9ffd5addaa2538b0ac5433e025dcb2bfab4d` |
| [Report 4, v2 adverse](anomaly-classification.review4.md) at `73387c7` | `5b1722184a2412e49f0a6f4590bd1fc1d6c657a84a58128454216def937829e4` |
| [Report 5, v4 hold](anomaly-classification.review5.md) at `8eb2ceb` | `be5952f6f230b64f01dcefed77d92debb3fcd685d23519007350df1c49c8b94b` |
| [Report 6, v4 hold](anomaly-classification.review6.md) at `8eb2ceb` | `c1651943a78c39988d54eaad2e3940351afafe185f7221046ac78418af554a3d` |
| [Report 7, v5 hold](anomaly-classification.review7.md) at `d5ee605` | `3b823309372735255bfca87e3e385557605ecfc83d24242ad3cfdd8fb0bfd1ec` |
| [Report 8, v5 hold](anomaly-classification.review8.md) at `d5ee605` | `3e793178178d9c1e90c7a4b654d99e5fb6864753da046f6107a7343c35e7be49` |

The intervening v3 is not covered by the v4 pair. No inherited recommendation. Request files rehashed: [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, [047](../../logs/047-review-anomaly-classification.md) `74c68c9ebbfa139f6672f15ad60fe4a9f6355382e2121eefd87663d1c99830a4`, [28 Dec R10 history and handoff](../../logs/20261228T140002Z.md#classification-review) `cbd9c963ef993ce8516bf92fa4c548f31f3f0663f542d25e65dff3fe6902c3c7`. These are request records, not authentication of an outside review.

| Request | Disposition on these bytes only |
|---|---|
| R1, R10d | Sources, pins, definition map and receipts checked. Independent clean replay, historical dependency provenance, failed-attempt history and warning resolution open; optional R10v6M1. |
| R2, S10b | Met: numerical regime, signs, both tests, units, scheme and Planck thresholds in §§1, 5 above. |
| R3, R4 | A02 slow-limit and domain/proper-image/extension issues not closed here. A01 checks in §§3–5. |
| R5 | Met: separate global energy tests, unknowns and tailored realization (§5). |
| R6 | Met analytically: every selected full-sphere segment below cut, global energy, completeness, Cauchy property and inextendibility (§3). |
| R7, S10a | Signed static and curved chart cover justifies distinction; link existing FRW hypothesis map, do not make another synthesis. |
| R8 | Open: human QFT-on-curved-spacetime specialist review of states, prescriptions and branch/control questions required before submission. |
| R9, S10c | Met locally: exact local-law title and abstract; no propulsion, P05, physical-state theorem or replay-method claim. |
| R10a, S01c | Reduced equation only; no allegation about [9] (15) and no human adjudication (§6). |
| R10b, c | Flat staticity through threshold contacts and homogeneous cover including seams checked separately (§2). |
| R10-C1, R10-P4, P4.1 | Local key, pressure versus rate and curve versus coefficient names, numbered references and $h\ell$ in (17) checked. |
| R10-P1, P2, P3 | Negative $J$ somewhere, strict scalar with smooth ends, distinct static slab, cut and cover. R10v6M2 separate. |
| R10v4M1, M2, M3 | Four named recipes only; both Simon scans checked; generic base block distinct from $\Pi$, vector weight distinct from null vector, cuts explicit. |
| R10v4P1, P2 | Restricted Simon dictionary retained; moving sides versus changing split and all three averages rechecked. R19 v5 agrees on full-action convention. |
| R10v4P3, P4, P5 | Two-sided line and AdS fibre, not AdS four-metric; expanded [9] and undivided [18] with opposite scalar sign; [10] v1/[12] v4 and companion translation checked. |
| R10v5M1, P1 | Both met literally in abstract; §1 above. |
| R10v5P2, P2a, P2b | State not excluded; Maxwell density and trace, subtraction and upper root checked; scalar kernel, locality, finite term and lower root checked. Conditional only; R8 remains. |
| S01a, b, d | Unattained 18; domain and extension distinctions; $T^Q_{kk}\le G_{kk}$ only a contraction test. |
| S10d, e | Local scope, notation and numbered sources met. No series-wide template assessment. |
| S11a, a.1 | Open originals despite checked [22]. No historical inference. |
| S11b, b.1, b.2, b.3 | Closed continuation and Jordan comparison checked; Parker–Simon v1 checked, journal open; both Simon scans checked; [5] full split and upper branch checked. |
| S12a, b, c | Correctness role only; require separate physics calculation on same digest. Reproducible reduction and chronology, not replay. Individual adverse history preserved; no waiver of R8. |

Aliases S01.1–7 map respectively to S01a, S01d, R6, S01b, R5, R2, S01c. S10.1–10 map to R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. Sibling R11–19 and S02–05/S08 are not re-reviewed here; only the cited dependencies of R19 were checked.

## 8. Independent executable check

**Command:** `python3 -` with this block on standard input, assertions enabled, standard library only. I executed the block in an isolated Python evaluator. No Lean execution or supplied script. The conformal product connection calculation of §2 uses the three-fibre Einstein curvature $2\varepsilon j\gamma$, not (8) as input. Indices are reordered base first; the first fibre direction pairs with it to make a null vector. Entries are divided by $w^2$ in these coordinates. Letters `hijk` are independent jets through the third derivative of $H$, `l` the fourth, `u` evolves by $-2Hu$. Letters `a,b` are signed coefficients. For profile identities rates are normalized to $h=1$ or $c=1$ with corresponding dimensionless coefficients; `t` is $T$, `x` is $K/C$, `z` is the positive $\sqrt6$. The ring reduces products of two already reduced monomials. Empty polynomials are exact zeros. Decimal output and ceilings illustrate the exact expressions in §§1 and 5, not a grid or a certificate. The two homogeneous ratios use the independently derived mean $8/27$.

```python
from fractions import Fraction as Q
from itertools import product
from math import sqrt, pi, ceil

# Sparse polynomials in letters, with z^2 = 6.
class P(dict):
    def __add__(x,y):
        r=P(x)
        for m,c in poly(y).items():
            r[m]=r.get(m,0)+c
            if not r[m]: del r[m]
        return r
    __radd__=__add__
    def __mul__(x,y):
        r=P()
        for m,c in x.items():
            for n,d in poly(y).items():
                v=''.join(sorted(m+n))
                r += P({v.replace('zz',''):c*d*(6 if 'zz' in v else 1)})
        return r
    __rmul__=__mul__
    def __neg__(x): return x*(-1)
    def __sub__(x,y): return x+(-y)
    def __rsub__(x,y): return (-x)+y
    def __pow__(x,k): return poly(1) if k==0 else x*x**(k-1)
    def __truediv__(x,n): return x*Q(1,n)
    def deriv(x,rule):
        return sum((c*poly(m[:i]+m[i+1:])*rule[v] for m,c in x.items()
                    for i,v in enumerate(m) if v in rule),P())
    def num(x):
        assert set(x)<={'','z'}
        return float(x.get('',0)+sqrt(6)*x.get('z',0))
def poly(v):
    if isinstance(v,P): return v
    if isinstance(v,str): return P({v:Q(1)})
    return P({'':Q(v)}) if v else P()

def tensor(e,H,u,D,A,B):
    # Product metric m at a fibre-normal point. Connection difference = w H times c.
    I=range(4); m=(-e,e,1,1)
    def c(a,b,d): return (a==b and d==0)+(a==d and b==0)-m[b]*m[a]*(b==d and a==0)
    def ric(i,j):
        lin=sum((k==0)*c(k,i,j)-(j==0)*c(k,i,k) for k in I)
        quad=sum(c(k,k,l)*c(l,i,j)-c(k,j,l)*c(l,i,k) for k,l in product(I,repeat=2))
        return 2*e*u*m[i]*(i==j!=0)+lin*(D(H)+H**2)+quad*H**2
    assert all(not ric(i,j) and not c(0,i,j) for i in I for j in I if i!=j)
    r=[ric(i,i) for i in I]
    tr=lambda v: sum(m[i]*v[i] for i in I)
    R=tr(r); rr=sum(t**2 for t in r)
    Hess=[(i==0)*(D(D(R))+H*D(R))-H*c(0,i,i)*D(R) for i in I]
    G=[r[i]-m[i]*R/2 for i in I]
    U=[2*Hess[i]-2*m[i]*tr(Hess)+m[i]*R**2/2-2*R*r[i] for i in I]
    V=[m[i]*(r[i]**2-rr/2+R**2/4)-2*R*r[i]/3 for i in I]
    assert not (tr(U)+6*tr(Hess)) and not (tr(V)+rr-R**2/3)
    X=H**2+u; Y=D(H)-u; F=2*X+Y
    assert not (R-6*e*F)
    for block in (G,U,V):
        assert block[2]==block[3]==e*block[1]
        assert not (D(block[0])+3*H*(block[0]+block[1]))
    if e==1:  # independent expanded density and trace [5] (2.14c-f)
        q=D(H)+H**2; g3=D(q)+H*q; g4=D(g3)+H*g3
        assert not (U[0]-18*(-2*H*g3+q**2-2*H**2*q+3*H**4+2*u*H**2-u**2))
        assert not (tr(U)-36*(g4+3*H*g3+q**2-5*q*H**2-2*u*q))
        assert not (V[0]+3*X**2) and not (tr(V)-12*q*X)
    T=[-e*(A*U[i]/6+B*V[i]) for i in I]
    base=G[0]-T[0]; null=base+G[1]-T[1]
    assert not (G[0]+G[1]+2*Y)
    assert not (base-3*X-3*A*(F*Y-2*H*D(F))+3*B*X**2)
    assert not (null+2*Y-2*A*(D(D(F))-H*D(F)+2*F*Y)-4*B*X*Y)
    return base,null,T,R,U,V

H,u,A,B,t,z,p,x=map(poly,'huabtzpx')
free=dict(zip('hijku',[poly(i) for i in 'ijkl']+[-2*H*u]))
for e in (-1,1):
    tensor(e,H,u,lambda f:f.deriv(free),A,B)
    print('base sign',e,'free jet: Ricci, traces, null, base, conservation OK')
Z=1-t**2
def profile(Power,curv,a,b):
    return tensor(1,t,curv*Z,lambda f:f.deriv({'t':Power*Z}),a,b)
for power,curv in [(p,0),(1,x)]:
    den,n,*_=profile(power,curv,A,B)
    lo=-2+4*A*power*(3-power)+4*curv*(A+B)
    hi=-2+4*B+4*A*power*(2*power-3)
    assert not (n-(power-curv)*Z*(lo*Z+hi*t**2))
print('both bracket polynomials OK')
_,_,_,_,U,V=tensor(1,P(),poly(1),lambda f:P(),A,B)
print('cylinder H1,H3',U[0].num(),V[0].num())
xm=Q(13,37); am=Q(3,25); bm=Q(31,50); lm=Q(57,50)
den,n,T,R,*_=profile(1,xm,am,bm)
assert not n and not (den-lm)
assert not (T[0]-3*(xm*Z+t**2)+lm) and not (-T[0]+3*T[1]-4*lm+R)
assert 3*(1-bm)==lm and 1-4*bm*lm/3==Q(6,25)**2 and bm>Q(1,2)
_,sw,*_=profile(1,xm,am-Q(3,10),bm)
print('Maxwell Lambda/C',lm,'switch M0',sw['']/(1-xm),'Nv min',ceil(12*bm*360*pi/62))
ps=1+z/3; b0=(12-3*z)/20; mean=(ps*(4- z))/10
assert not (3*ps*(2-ps)-1) and not (2*b0*ps*(3-ps)-1)
assert not ((3*ps+1)*mean-ps)
for b in (b0,poly(Q(6,25)),poly(Q(1,3))):
    den,n,T,R,*_=profile(ps,0,b,b)
    L=-2+4*b*ps*(3-ps)
    assert not (den-3*(1-b)-3*L*Z/2) and not (n-ps*L*Z)
    _,ntr,*_=profile(ps,0,b,P())
    assert not (ntr-ps*Z*(L-4*b*t**2))
    ratio=-L/2+2*b*mean
    assert not (ratio-1+2*b*(ps+(2-ps)*mean))
    if b==b0:
        assert not n and not (T[0]-3*t**2+den) and not (-T[0]+3*T[1]-4*den+R)
    print('b, L, transferred/total, tail bracket',*(round(v.num(),8) for v in (b,L,ratio,L-4*b)))
print('scalar Ns min',ceil(360*pi*(4*ps**2*b0).num()))
for b in (0,3):
    _,n,*_=profile(Q(8,3),0,poly(3),poly(b))
    assert not (n-Q(8,3)*Z*(Q(26,3)+(64+4*b)*t**2))
    print('homogeneous B*h^2',b,'ratio',-(Q(26,3)+(64+4*b)*Q(8,27))/2)
```

Observed output:

```text
base sign -1 free jet: Ricci, traces, null, base, conservation OK
base sign 1 free jet: Ricci, traces, null, base, conservation OK
both bracket polynomials OK
cylinder H1,H3 -18.0 -3.0
Maxwell Lambda/C 57/50 switch M0 -522/185 Nv min 136
b, L, transferred/total, tail bracket 0.23257654 0.0 0.13101021 -0.93030615
b, L, transferred/total, tail bracket 0.24 0.06383672 0.10327348 -0.89616328
b, L, transferred/total, tail bracket 0.33333333 0.86643989 -0.2454535 -0.46689345
scalar Ns min 3472
homogeneous B*h^2 0 ratio -373/27
homogeneous B*h^2 3 ratio -421/27
```
