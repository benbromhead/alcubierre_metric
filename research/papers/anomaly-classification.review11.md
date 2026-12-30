# A01 / R10 v7 · Independent correctness review 11

<!-- review: correctness 664596b2849ca5374a51b113f281edeec71b5a531268f980efe7d08cf4e05182 -->

## Abstract and verdict

**Retain the exact classification, the static extension argument and the two conditional comparisons. Hold external submission.** I checked [v7](anomaly-classification.md), 90,275 bytes, 953 lines, SHA-256 `664596b2849ca5374a51b113f281edeec71b5a531268f980efe7d08cf4e05182`. I found no missing coefficient direction or incorrect global energy entry. The theorem concerns integrable **total** stress on a two-sided complete achronal line, not a complete chart, a state prescription or a selected perturbative branch. Transferred NEC in (21) costs at least **3 and 4** in the two coefficient-scaled tests, even at the exceptional zero coupling. The two vacuum comparisons cost respectively $(7.44,2.48)$ and approximately $(2.791,3.070)$. None meets both unit cutoffs. The static $C^0$ conclusions use a different theorem from the globally hyperbolic ones. The separate shifted-cosh check in §8 is **not in v7**.

This is an agent assessment, not peer review, specialist approval or independent proof replay. Require a same-digest physical assessment with its own calculation, clean independent pinned replay and a human QFT-on-curved-spacetime specialist before submission. Numbers (1)–(21) and references [1]–[30] follow v7. Primary links below point to the passages used; no abstract substitutes for an equation.

| Symbol | Meaning in this report |
|---|---|
| $G,T^Q,Q_1,Q_3$ | Einstein total, model, its two parts $-\alpha H^{(1)}/6,-\beta H^{(3)}$ |
| $S_{\rm res},S_{\rm tr}$ | Residual $G-T^Q$; transferred right-hand side $G-Q_1$ |
| $\varepsilon,j,r,w$ | Base sign ($+1$ cosmology), slice index, unit base coordinate, warp; prime denotes base derivative |
| $\alpha,\beta; A,B; D_\star$ | Length-squared parameters, signed $\varepsilon(\alpha,\beta)$, largest absolute parameter |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$ |
| $\Pi,N; f_R,J$ | Residual base and crossing-null entries; scalar coupling $1-2AF$, multiplier $f_R-2BX$ |
| $h,\mu,p,a_\star,b_\star$ | Flat limiting rate, transition rate, $\mu/h,Ah^2,Bh^2$ |
| $p_\star,b_0,b_I,b_N$ | $1+\sqrt{2/3}$ and its equal-coefficient thresholds: residual NEC, zero transfer integral, transferred NEC |
| $c,w_0,C,K,x_c,q_c$ | Curved rate, central radius, $c^2,w_0^{-2},K/C,(B+5A)/(B-A)$ |
| $\nu,T,\xi,z_\star,L,M$ | $\mu$ or $c$, $\tanh(\nu r),T^2,1-\xi$, flat and curved $N/Y$; indices 0 and 1 are centre and limit |
| $\theta,\lambda,k,\mathcal I(P)$ | Conformal base parameter, affine parameter, tangent and integral of tensor $P$ on (12) |
| $\tau,\Sigma,\omega$ | Static optical time, spatial domain and conformal factor |
| $\kappa,\ell_P,\eta,d_0$ | $8\pi G_{\rm N}$, Planck length, full Lorentzian matter $R^2$ coefficient, $\ell_P^2/(360\pi)$ |
| $N_s,N_D,N_v,n_E$ | Real conformal scalar, Dirac, Maxwell counts and $N_s+11N_D+62N_v$ |
| $\Lambda,\rho_\star,\mathfrak n,\psi,V$ | Cosmological constant, central radiation density, occupation excess, tailored residual scalar and potential |
| $q,v,m_q,J_n$ | Only in §8: displacement, inverse shifted cosh, $1-q^2$, moment of $v^n$ |

## 1. Challenges to the reduction and the cover

In an orthonormal frame parallel in the base direction, the shape operator of each slice is $H$ times the identity. The normal sectional curvature is $\varepsilon w''/w$, tangential curvature $\varepsilon j/w^2+\varepsilon H^2$ (intrinsic plus extrinsic), and the Codazzi terms vanish because the slice derivatives of $H$ vanish. Equivalently these follow from $\Gamma^r_{il}=\varepsilon Hg_{il}$, $\Gamma^i_{rl}=H\delta^i_l$. Mixed Ricci eigenvalues are $3\varepsilon(X+Y),\varepsilon(3X+Y)$; multiply the base-minus-fibre difference by $-\varepsilon$ to contract on a unit-base null direction. For $H^{(3)}$ the extra multiplier is the **sum** of these eigenvalues minus $2R/3$, i.e. $-2\varepsilon X$. The mixed Hessian entries of $R$ are $-\varepsilon R''$ and $-\varepsilon HR'$. Retaining the trace terms for the base component gives
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad
N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
The base divergence is $-\varepsilon(\Pi'+3HN)$; the fibre divergence vanishes. The $B$ terms cancel by $X'=2HY$, the $A$ terms by $F'=4HY+Y'$ and $H'+H^2=X+Y$, separately even at a turn. Every point admits a crossing null vector; fibre-null vectors in the static case just saturate. This explains **both** sign reversals and why conservation at $H=0$ cannot be inferred by dividing by the velocity. §9 independently evaluates the two mixed blocks, including the terms dropped by null projection.

* Flat: the derivative polynomial is $H'''+3HH''+6(H')^2$. Because $Y>0$, a negative limiting bracket fails already at finite $r$. Necessity in (16) follows by adding $A(3-p)(2p+3)>0$ to $B+Ap(2p-3)>0$. In (17) the loss from $d=B+9A$ is bounded by $9As$ for $A>0$ or $11|A|s$ for $A<0$, strictly below $d/2$. The dimensionless sum specifies $h\ell$, not $h^2$; $U_0h^2,dh^2>1$ and $p>2$ suffice. This necessity is profile-specific.
* Curved: $X+Y=C$ gives $F'=2HY$. The derivative part divided by $Y$ goes from $4C+2K$ to $-2C$. Substitution of (20) gives $(M_0,M_1)=(q_c,4/q_c)$. At $\alpha=0$ choose the sign of $\beta$; at $\beta=-9\alpha\ne0$ choose the opposite sign to $\alpha$. Everywhere else (17) takes the sign of $\beta+9\alpha$. The homogeneous alternative gives $L_0=26/3,L_1\ge2/3$ including both $|\beta|=6|\alpha|$ seams, and $M_0>2/3,M_1>74/3$ outside. At the origin integrate the residual NEC; Minkowski gives a nonvacuous control.
* Flat rigidity at $\alpha=0$: for $\beta>0$ one can clip $H$ to any interval $[-b,b]$ strictly inside $|H|<1/\sqrt{2\beta}$. The clip is locally absolutely continuous and nonincreasing by (7), including a.e. on its level sets. Every nonzero $H$ then forces exponential decay of $w$ on one tail. This contradicts $w\dot t$ constant nonzero on an all-real null geodesic, since the affine primitive $\int_0^t w$ would be one-sided bounded. For $\beta\le0$ no clipping is needed. This alternative argument also rules out isolated threshold contacts.

## 2. Lines, domains and the continuous extension claim

The round recursion contributes $s_i^2(dx_i^2+dV\cdot dV)$ at each step; the quotient by $\cos\theta+U_4>0$ cancels the mixed differentials. The wall uses a polar pair of radius $e^y$ and angle $\theta$. Together with the flat substitutions these are smooth pullbacks on the **domain** with timelike $dt$; in the round case the time derivative has numerator $1+U_4\cos\theta>0$. The chosen curved fibre paths are a unit great circle and $t=\tan\theta,e^y=\sec\theta$ of speed squared $-1$. The latter solves $t_{\theta\theta}=2y_\theta t_\theta$, $y_{\theta\theta}=e^{-2y}t_\theta^2$. With $\dot r=1/w,\dot\theta=1/w^2$ both affine equations hold. The lower bound on $w$ suffices for both infinite ends. Each pair of image points has null separation. Smooth composition preserves absolute continuity on compact competitor images, and integrating the strict timelike speed inequality a.e. gives strictly timelike displacement. No global surjectivity or Minkowski completeness is needed. Substitution of $T$ gives
$$
0<-\mathcal I(G)=2h\,\mathrm B(1/2,1+1/(2p))<4h\quad\text{or}\quad -\mathcal I(G)=\pi(C-K)/(cw_0)>0.
$$
These are absolute integrals since the sign is strict at every finite parameter. At $C=K$ it would vanish.

| Domain | Completeness, causality and extension test |
|---|---|
| Flat cosmology | All geodesics complete; Cauchy time; smoothly and continuously inextendible. |
| Hemisphere | Nearby rays can reach the equator within compact cosmic time; finite affine exit and diamonds escaping at that face. Not globally hyperbolic; smoothly extendible. |
| Full round extension | Every selected segment has length $\Delta\theta<\pi\sqrt{x_c}<\pi$, the actual distance, so no shortcut. Complete and Cauchy; smoothly and continuously inextendible. |
| Static slab | Diamonds escape at finite optical width even though all geodesics are complete. Smoothly and continuously inextendible. |
| Poincaré-fibre wall patch | Diamonds escape at wedge faces; separately, at fixed base and $z=0$, $t=e^y=Z$ reaches the quadric point $(0,1,0,0)$ with finite tail $\int^\infty dZ/Z^2$. Smoothly extendible; not globally hyperbolic. |
| Unwrapped wall | Complete, smoothly and continuously inextendible, still not globally hyperbolic (diamonds escape at $\rho=\pi/2$). |

On the cover the selected path maps to $\rho=0,\tau=\theta$; the unit sphere map gives a **lower** bound $|\Delta\theta|$ on all spatial path lengths between its events. Strict timelike speed would require less. This would not work with periodic time. Both natural extensions preserve (7)–(10), the integral and the local scalar reconstruction. They need not be certified charts. For arbitrary full and reparametrized fibre squared speeds $E,E_f$, $-\varepsilon\dot r^2=E-E_f/w^2$ and $\dot\sigma_f=w^{-2}$ bound both rates. The base acceleration stays bounded on finite intervals; complete fibres give limiting velocity and position, including lifts of the quadric equation $\mathcal Q''=E_f\mathcal Q$ in fibre parameter. A first exit along a normal-neighbourhood geodesic would contradict completeness in a smooth extension. The cosmological Cauchy claim uses complete spatial slices and conformal speed at most one. [19, pp. 1, 8, Theorem 1 and §3](https://arxiv.org/pdf/1704.00353v4#page=1) requires smooth time-oriented, timelike complete **globally hyperbolic** spacetime; it applies to these full cosmologies only.

**R10v6M2 met.** I checked [25, pp. 3–7, §2.1, Prop. 2.3, Def. 2.4, Thm. 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=3). The category is a proper isometric embedding in a connected same-dimensional continuous Lorentzian spacetime, not addition of a conformal boundary. A non-time-orientable ambient extension could also be replaced by its time-orientation cover and the lift selected by the interior time orientation. Use piecewise smooth timelike curves here, distinct from the larger competitor class above.

1. Both optical domains have the requisite exponential diffeomorphism. In the lifted wall the inequality on $z_2$ excludes $z_2=0$ and cuts out exactly the required argument interval. It is the intersection of two open hemispheres. The unique short arc stays inside by its positive sine coefficients, so inverse spherical exponential is smooth onto an open star domain; straight segments do the same on the slab. Even directly, slide the join replacing a growing prefix by the minimizing constant-speed connector over the same times. Speed remains below one and the deformation is continuous at zero prefix. This proves future one-connectedness.
2. Neither optical space meets the completeness assumption of [25, Prop. 2.9]. Instead a fixed prefix surplus $\delta>0$ bounds the distance to any later spatial endpoint by elapsed optical time $s$ minus $\delta$. If $s$ diverges, connector length is at least $\inf w\sqrt{2s\delta-\delta^2}$. For bounded $s$ the ambient spatial limit exists by the speed bound and must be omitted on an endless curve. On a slab face $w\to\infty$; on the spherical edge either $|z_2|\to0$ or the limiting angle reaches a face. In both cases $\omega\to\infty$. Arrive $\delta/2$ early and wait at the endpoint: this gives length at least $\omega\delta/2$. Thus **distance** diverges even if the given path has bounded length.
3. Apply Thm. 2.5 in both orientations, then Prop. 2.3. This is a valid analytical application of the general criterion, not of an AdS spacetime theorem to an AdS-sliced metric, and not a claim about the incomplete patch.

## 3. Transfer, signs and scales

On (12) the residual null contraction equals $JR_{kk}-d^2 f_R/d\lambda^2$ and the transferred one replaces $J$ by $f_R$. The derivative $-2AF'/w$ vanishes at both ends; bounded brackets and multipliers plus (13) give absolute integrability. Strict residual brackets force some $J<0$, not necessarily a crossing. The negative total weights the ratios by a **positive** normalized measure. Integrating the derivative of $T(1-T^2)^{1+1/(2p)}$ gives $\langle\xi\rangle=p/(3p+1)$. At $p=8/3,a_\star=b_\star=3$ the ratios are $-373/27,-421/27$ for transfer and residual: both integrals are positive.

**R10v6P1 met.** At $p_\star$, $p(3-p)=p+1/3$ makes $L$ constant. The transfer bracket is $L-4b_\star\xi$ and its integral ratio $1-2b_\star p(2p+3)/(3p+1)$. The thresholds in §9 satisfy $b_0<1/4<b_I<1/(2p)<b_N<1$ since the weighted $F/h^2$ lies between $p$ and 2 and $1/2<p-2/3<p$. Thus the transfer is negative at $6/25$ and positive at $1/3$, with negative tail brackets at both. In $(b_I,1/(2p))$ even a positive centre coupling coexists with a positive integral; the coupling changes sign. At $1/4$ its zero is only limiting. No negative integral is possible **within** the everywhere negative $f_R$ subclass. The abstract now specifies the changed geometry and coupling profile.

**R10v6E2 met, both signs.** Setting $B=0$ only in the residual formulas gives mutually inconsistent curved end tests. In flat space $a_\star p(3-p),a_\star p(2p-3)\ge1/2$ impose exactly (21); negative $a_\star$ cannot satisfy both. Below two, $2a_\star p\ge1/(2p-3)>1$; above two $4a_\star\ge2/[p(3-p)]>1$. Hence $\sup f_R<0$ except $p=2,a_\star=1/4$, where $F=2h^2$, $f_R=0$ identically and $S_{\rm tr}=-3\varepsilon h^2g$. The curvature cost is at least 3 and the derivative cost at least $2p/\min(3-p,2p-3)\ge4$. At the exception $B=A$ gives $N/h^2=2\xi(1-\xi)$, $\Pi/h^2=3-3\xi^2/4$ and zero transferred integral.

**R10v7M1 · optional precision, §6.1 after (21).** $B=A$ is sufficient, not necessary for both cost equalities. The complete admissible locus is $p=2,a_\star=1/4,0\le b_\star\le1/4$: the original bracket is $4b_\star\xi$ and $D_\star=A$ is needed. In particular $B=0$ works. V7 does not explicitly claim uniqueness in $B$.

**Extrema, not samples.** In the geodesic base frame, the curvature square is $12[(X+Y)^2+X^2]$. The largest absolute mixed Ricci eigenvalue is $3(X+Y)$ on these profiles. From $Y\propto1-\xi$, $Y''/Y=2\nu^2(3\xi-1)$; the first and second relative suprema are $2\nu,4\nu^2$, not the ratios of sup norms $4\nu/(3\sqrt3),2\nu^2$. Endpoint optimization yields

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
|---|---|---|---|---|
| Flat | $6h^2\max(2,p)$ | $4p^2h^2$ | $1-2\max(a_\star p,2a_\star)$ | $1-2\max(a_\star p,2a_\star+b_\star)$ |
| Curved | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

* (17) costs $>3,>4$ after multiplication by $D_\star$, by $2<p<4$ and $2|a_\star|p|3-p|\ge1$. For arbitrary (15) the centre gives $D_\star h^2\ge2/9$ if $A>0$; otherwise $p>3,b_\star>1/2$. Amplitude alone fails. At $A=B=1,h^2=2,p=1/5$ the brackets $62/25,46/25$ give costs $24,8/25$ and floors $-7,-11$. With $h^2=1/p$ at small $p$, costs $12/p,4p$ and floors $1-4/p,1-6/p$ separate slow from small.
* In (19) add $2+x_c$ tail constraints to the centre to obtain $BC\ge(3+x_c)/[4(1+x_c)]>1/2$. The costs exceed 6 and 2. Equality in this coefficient bound gives $N=0$, $AC=(1-x_c)/[4(1+x_c)]$, floors $2x_c/(1+x_c),-6AC$. In (20), $D_\star=B$, costs $q_c+7+10/q_c$ and a third of that, $\inf J=-(q_c^2+q_c+2)/(2q_c)$. At $\alpha=0$ get $|\beta R|\in[27/2,18)$, derivative cost 6 and floors $1,-2$. Neither 18 nor $-2$ is attained.
* Homogeneous flat costs $(48,256/3)D_\star/|\alpha|$, floors $-15,\min(-15,-11-6B/A)$; a finite $J$ zero needs $B/A<-11/6$. Homogeneous curved costs $(96,32)$, floors $1-8\max(3A/B,4A/B),-15-32A/B$; $f_R$ has a finite zero iff $1/32<A/B\le1/24$. At $1/28$ it is $(1-2\xi)/7$.
* At $p_\star$ costs are $12b_\star,4p_\star^2b_\star$, floors $1-4b_\star,1-6b_\star$; already at $b_0$ the costs are $(36-9\sqrt6)/5,(8+3\sqrt6)/5$. Closed Maxwell gives $186/25,62/25$ and floors $13/25,-18/25$. No profile exclusion here is a general theorem about small, slowly varying solutions.

**R10v7M2 · minor convention, §6.1.** The reformulation $D_\star|Y''|\le\delta Y$ works on the positive witnesses. If meant also for the cylinder control ($Y<0$), use $0\le\delta<1$ and $\delta|Y|$, with $Y''=0$ specified separately at zeros. For instance $Y=-1/w^2$ constant passes the quotient test but not the displayed inequality for any *positive* $\delta$. No change to the witness bounds.

## 4. Energy and realization

**R10v6P4 met.** Entries are global NEC/WEC/DEC/SEC in that order; 1 means everywhere, 0 failure somewhere, ? not implied. A bracketed predicate is its truth value, with repeated letters defined in the row. For any base/null pair $(P,n)$ with $n\ge0$, the extra tests are $(P,2P-n,3n-2P)$ cosmologically and $(n-P,n-2P,2P-n)$ statically. This uses density $n-P$ and transverse pressure $P-n$ in the static case. For $G,T^Q$ the crossing contractions $-2Y,-2Y-N$ fail at **every** point; $T^Q_{kk}\le G_{kk}$ is not a norm bound.

| Tensor and range | Cosmology | Static |
|---|---|---|
| $G,T^Q$ separately, admitted $Y>0$ witnesses | 0000 | 0000 |
| All zero tensors, Minkowski control | 1111 | 1111 |
| Residual (17) or homogeneous flat; $d_W=[b_\star\le1]$ | $1,d_W,d_W,[b_\star\ge1\ \land\ 3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\ \land\ N_0\ge\Pi_0],[A<0],d_W$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Residual homogeneous curved or either slow control | 1001 | 1110 |
| Residual curved equality or $p=2,a_\star=b_\star=1/4$ | 1110 | 1001 |
| Residual $p_\star$ equal positive coefficients, $b_0\le b_\star<1$ | 1110 | not the stated case |
| $S_{\rm tr}$ (21) / other powers or curved (19) | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on the witnesses | 1111 if $A=0$, otherwise 0000 | same |
| $Q_3$ on the witnesses, $B<0,=0,>0$ respectively | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| Unrestricted law, residual | 1??? | 1??? |
| Unrestricted law, $G,T^Q,S_{\rm tr},Q_1,Q_3$ separately | ???? | ???? |

For flat residuals $\Pi_\xi=-3h^2L/2$. At $p>2$, $3N-2\Pi,N-\Pi$ are decreasing for decreasing $L$, concave otherwise. For $A<0$ the base stays negative; for $A>0$, $2\Pi-N$ starts positive and is decreasing for increasing $L$, concave otherwise. At $p_\star$, $2\Pi-N$ divided by $h^2$ is $6(1-b_\star)+(3-p)Lz_\star$. In both slow cases $N-2\Pi,3N-2\Pi$ start positive and increase: for multiplier $l=1,3$ the derivative divided by $h^2$ is $(3-lp)L+lpz_\star L_\xi$, positive even with $L_\xi=-16/25,L\ge46/25$ in the fixed example. For **transfer** the $2P-n$ test divided by $h^2$ has endpoints $2p[1+a_\star p(2p-3)],6$; derivative $(p-3)L_{\rm tr}-pz_\star\partial_\xi L_{\rm tr}$ is nonpositive for increasing bracket, otherwise its derivative is negative. This proves DEC or static SEC; $P\to3h^2$ excludes cosmological SEC and static WEC.

For (20), $\Pi_\xi/K=-3M/2$, $\Pi_\infty<0$. The cosmological SEC expression has derivative $3Kz_\star M_\xi$ and positive endpoints. Static DEC increases from centre sign $q_c^2-10q_c+8$; WEC minimizes at the centre through $\sqrt8$ with sign $(3q_c-4)(q_c-2)$, then at an interior vertex with sign $q_c^2-5q_c+10-8/(q_c^2-4)>0$. Homogeneous curved $\Pi$ starts negative and decreases. For $Q_3$ use $(3BX^2,-4BXY)$; $Q_1$ must fail at the flat centre where $Q_3=0$ or change its curved null sign if nonzero. On the **different** static-radius round control $G$ is 1111. $T^Q,Q_1,Q_3$ are radiation, 1111 iff $\alpha+\beta,\alpha,\beta$ respectively are nonnegative, otherwise 0000. For residual or transfer use $s_c=(\alpha+\beta)/w^2$ or $\alpha/w^2$: $w^2(\rho+p)=2-4s_c$, $w^2(\rho-p)=4-2s_c$, $w^2(\rho+3p)=-6s_c$. The first three tests need $s_c\le1/2$, SEC $s_c\le0$. Large radius can pass both cutoffs but not line achronality past the antipode.

For strict brackets $\psi'=\sqrt N,V=\varepsilon(\Pi-N/2)$ reproduce the residual, with $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$ by conservation. In $e^{-\nu|r|}$ the field has nonzero linear term because the end bracket is positive. Inversion gives a smooth extension past the endpoints and $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$ with $h_\infty=h$ or $c$, including $-7h^2/4,8h^2/9$ cosmologically at $7/2,8/3$. This realizes only the **residual**, with different potentials; no inversion at saturation or stability inference.

## 5. State, source and fixed-metric tests

**Units.** The traces are $-6\Box R,E_4/2$ on a conformally flat background. In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, [12, p. 7, (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d_{\rm HHR},2a_{\rm HHR})$. Thus
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_{\rm N}\eta,0).
$$
Two Majoranas per Dirac; $v_{\rm vec}=+12,-18$ in their quoted dimensional versus zeta/point-splitting conventions, not universal regulator rules. No nonempty list has $\beta\le0$. Inverse-metric variation per volume of the full $R^2$ integral is $-H^{(1)}$; the $-2$ stress convention adds $2\eta H^{(1)}$, hence $-12\kappa\eta$ in $\alpha$. Compare the negative Weyl derivative [10, pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) and half action in [21, p. 13 (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Increasing $\eta$ by $N_v/(1152\pi^2)$ mimics the switch; decreasing compensates. Multiply both coefficient costs by $\ell_P^2/D_\star$ for the Planck tests: $n_E>6480\pi$ at tuned (20), $N_s>30720\pi$ for unshifted homogeneous scalars, $N_v>216\pi/5$ at closed Maxwell, $N_s>360\pi(8+3\sqrt6)/5$ at flat scalar saturation. The latter minima are 136 and 3472. None ensures small omitted terms.

**R10v6P2 met conditionally.** [5, pp. 9–10 (2.13)–(2.14), (3.1), n. 1; pp. 14–16 (4.1)–(4.6) and following paragraph](https://arxiv.org/pdf/2308.11040v1#page=9) opens IV with scalars but (4.3) lists spin one. The third tensor and its prefactor both reverse. Use zero extra gravitational term and no added radiation. With $C=1,K=13/37,(\alpha,\beta)=(3/25,31/50)$, I get $N=0$, model density $3X-57/50$ and trace $4(57/50)-6F$. These solve **both** (3.1) equations and fix the pressure without dividing by the velocity. Only the asymptotic ends select the upper root $\beta C=31/50$ rather than $19/50$; $Y>0$ forbids de Sitter. Their rejection is at fixed $\Lambda$; keeping $\beta\Lambda$ fixed does not restore perturbative continuity.

On the cylinder [26, pp. 5, 8 (2)–(4), (14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) uses positive time sign, unit lapse. Its photon value $11/(240\pi^2 w^4)$ times $\kappa$ gives 132 units, not 222. The excess 90 on keeping the latter across the switch is subtraction, not a gas. [27, pp. 8–9, 12 (36),(38), §IV (67)–(69)](https://arxiv.org/pdf/gr-qc/0303106v1#page=8) uses co-closed potential tests and compact ultrastatic space with trivial first homology, satisfied on $S^3$; field strength follows by codifferentiating the tests. [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) presupposes a local unitary representation and invariant cyclic vector. Neither identifies this transported cylinder state or its conserved stress in the $+12$ prescription. This physical question remains open.

**R10v6P3 met conditionally.** [24, pp. 3–4, Defs. 1.1–2, CLoc; pp. 6–9, Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=3): the open time strip is causally convex by time monotonicity, globally hyperbolic by complete slices and the speed bound, with orientation-preserving conformal identity. Multiplying the restricted Minkowski vacuum kernel by $w^{-1}$ at each point gives inverse test weight $w^3$ including volume. Positivity, the causal commutator, field equation and Hadamard wavefront relation survive. [3, pp. 4, 7–8 (5)–(7), (28)–(32), (37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives a mixed $w^{-4}$ state term (zero), $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Neither the excited-state shrinkage assumptions nor the localized second-order example prove this whole-line match.

[29, p. 4 (2), pp. 8–9 Thm. 2.1 (18)–(23), (a),(b),(e)](https://arxiv.org/pdf/gr-qc/0109048v2#page=8) gives conservation, geometric trace and zero massless Minkowski vacuum stress for the indicated conformal Hadamard case with no external potential. Its $1/3$ on-shell correction is not $\eta$. [30, p. 10 (57),(59)–(61)](https://arxiv.org/pdf/2007.14311v2#page=10) includes metric and Einstein ambiguities. Fix those; vanishing Weyl-square first variation and Euler boundary variation reduce the two other curvature-square variations to $-H^{(1)}/3$. The required **specific** trace is $(\Box R-E_4/2)/(2880\pi^2)$ per field. A time-only splice preserving homogeneity makes $w_{\rm aux}^4\Delta\rho$ constant by conservation and the matched trace, zero in its flat past. Local equality of kernels and metrics then suffices in the unchanged interval. Good conditional reasoning, not automatic matching of [29] to [3] or a prescription for the walls. The flat lower root $b_0<1/4$ still has $h^2=b_0/\beta$ divergent at fixed shape.

**R10v6E1 met.** At both saturations $\mathcal I(S_{\rm res})=0$, $\mathcal I(T^Q)=\mathcal I(G)<0$. The normalized transfer is $2\beta\langle X\rangle$: the semicircle has mean $\xi=1/4$, giving $589/925$, while the flat mean gives $(9-\sqrt6)/50$. Both model parts separately have negative averages. $J$ decreases through zero at the mean. At fixed $\beta$, an $\alpha$ shift changes the round brackets by $4C\Delta\alpha(2+x_c,-1)$: either sign fails NEC; the vector switch gives $(-522/185,6/5)$. Both flat variations are positive multiples of the shift since $3/2<p_\star<3$, so only a negative shift fails NEC.

On the fixed round geometry, radiation contributes only $4\rho_\star z_\star^2/3$ to $N$. Removing the linear term forces $\Delta\alpha=\Delta\beta=:\delta$. Matching the quadratic and limiting density gives $\rho_\star=6(C^2-K^2)\delta$, $\Delta\Lambda=-3C^2\delta$; §9 checks the full density, not only its limit. On the flat metric division by $z_\star$ then taking the limit kills the linear term; $1<2/p_\star<2$ kills both remaining coefficients. This fixes first $\alpha$, then $\beta,\Lambda$. Not valid at coincident powers 1 and 2.

The $-18$ list $(18,4,1)$ gives $(24,124)$ like two $+12$ vectors. Adding scalars instead gives $Cd_0=1/(100N_v)$ on the old geometry, so $\Lambda+\Delta\Lambda>0$ iff $N_s<38N_v$; costs scale by $1+N_s/(62N_v)$ and floors decrease by $4C\delta,6C\delta$. [30, pp. 2, 5–7 (6),(20)–(21), Thm. 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) requires $m^2+\xi_{\rm conf}R>0$, here 1 on the unit cylinder. The constant harmonic squared is $1/(2\pi^2)$, frequency one. The two number-state contributions each carry $1/(2\times1)$; their sum gives $\mathfrak n\cos(\theta-\theta')/(2\pi^2)$. Time kinetic and $G_{tt}/6$ terms each give half the excess density. The smooth difference scales as $w^{-4}$, hence $1440d_0\mathfrak n$ after absorption versus $7200d_0/169$ required per field: $\mathfrak n=5/169$. This is a mean, not a fixed integer or an absolute vacuum computation.

Nonnegative radiation alone is 1111; negative radiation even with a constant is 0000. With nonnegative radiation the retuned residual always obeys NEC. It obeys WEC and DEC iff the retuned constant is nonnegative, SEC iff nonpositive (take the tail). Moving the gas to the model leaves the residual a pure constant with those same global tests; total and combined model remain 0000. At the original saturations no positive transfer from the residual is possible.

## 6. Other primary comparisons and gaps

* [1, pp. 2–3 (1), Condition 1 and validity paragraph](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity and invokes self-consistency and well-sub-Planckian curvature. [2, pp. 5–6 §I.C (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) gives reduced Minkowski perturbations and transverse smearing. Neither matches the unsmeared, non-strict, unrestricted law.
* [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) uses bounded curvature and null completeness; [7, p. 5 Thm. 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) requires complete slices, two null ends and positive whole-axis $C^2$ scale factor, with independent endpoints. The flat cosmologies meet both; $H/w\to0$ gives $-2\int H^2/w\,dr$ by parts. Neither tests the residual. [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses curvature and scalar potential, not anomaly coefficients.
* [9, pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=2): time-minus-radial is opposite the crossing contraction; the expanded first tensor gives $12[H'''+3HH''+6(H')^2]$ in that order. Only reduced (16) after removing the box term puts his $a$ in the $\beta$ slot, versus $-2a$ from the trace and $2a$ from the transformed term. No verdict on (15) or continuation of a logarithmic flow through $H=0$. [18, pp. 2–3 (6)–(10), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) has the undivided Hessian, assumes positive derivative after (9) and displays opposite scalar sign. At $\beta=0$ our operator comes from $R-\alpha R^2/6$; do not divide at zero.
* [12, pp. 8–9 (2.16), after (2.18); p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=8): pole regularity fixes radiation constant to half their parameter, $cw_0=1$ in the continuation. [16, p. 3730 end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from a perturbative constraint. [20, pp. 1954, 1957–58 (3)–(9),(32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): with $U_2=w''/w$, $2HF'-YF=2Hw'''/w-U_2^2+2H^2U_2-3H^4-2uH^2+u^2$. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ only in (9). The expandable closed particle-free solution has $C=K=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. I inspected the scan: the unit cylinder time entries are $-18,-6,3$, so the second yields $-2\beta_S$ after division, not $-6\beta_S$. The cross term in (39) has lapse denominator cubed: constant time rescaling gives weight two, yet its unit-lapse variation still contributes the derivative of $2ww'w''$. This is not a correction to (9).
* [17, v1 pp. 7, 13–16 (2.3)–(2.5),(3.5)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): the single final curvature contraction, as in [20, (4)], leaves $R_{ab}R^{ab}-2\Box R$, incompatible with the printed one-third identity. Third base entry $+3X^2$, closed vacuum included after (3.5), nonzero-velocity division in (3.8). Expansion of (3.12) keeps the minus on $\widetilde\alpha_3/\widetilde a_0^6$ unlike (3.14). No attribution to the unchecked journal edition.
* [22, lower erratum p. 2695 (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): lower limit at the beginning; finite probability only for the time-symmetric bounce among asymptotically classical solutions, with **his** $\beta/\alpha>3$. Not ANEC. Scan hashes [16], [20], [22] respectively `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`, `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`, `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`.

**Unchecked:** publisher PDFs [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned HTTP 401, [15](https://doi.org/10.1016/0370-2693(80)90670-X) 403. [13] background only. No priority finding.

## 7. Formal boundary, evidence revisions and dispositions

I compared the [public export at 8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff), the [checksum list](../proofs/anec-m2-iff/SHA256SUMS) and [receipts](../proofs/anec-m2-iff/receipts.json) (`8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9`). All seven public inputs matched both maps. Only existing `proof_status` for `anec-m2-iff`; no build or proof job. Lock intact. [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`, [Main](../proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`.

* Lines 1–242 agree. Challenge 13–64 implements the derivative order, curvature, Hessian and (1); definitions rather than variation comments control. Lines 103–134: all-real affine ODE, nonzero null velocity, AC coordinate competitors and strict future timelikeness a.e. on compact nondegenerate intervals, whole-line integral. Smooth ODE bootstraps regularity; constant continuation of competitors off the interval preserves the a.e. tests. Lines 154–173: Lorentz congruence, smoothness, timelike $dt$, symmetry and conservation. Lines 181–221 require every component everywhere, universal quantifiers, integrability **before** sign, trivial extra admissibility, all-null residual NEC and one smooth map with factor on the domain, no surjectivity.
* Challenge 253–257 matches Main 6094–6098. The statement hole at 258 is not the proof. Main 6099–6114 uses `clause_N1` 2621, `clause_A3` 4353, `clause_H3` 5949 and `MC_anom_zero` 6066. Only the first conjunct of `MasterConjecture.m2_iff` is Theorem 1. Neither WEC equivalence, pointwise strictness, reduction, sharp powers, transfer, extensions nor state comparisons are certified by that conjunct.
* **R10v6M1 met.** [Lake](../proofs/anec-m2-iff/lakefile.toml) lists `Statements` as a `Main` library root containing only `import Mathlib`; both target files import Mathlib directly. [Lean](../proofs/anec-m2-iff/lean-toolchain) v4.35.0. Requested Mathlib, [resolved manifest](../proofs/anec-m2-iff/lake-manifest.json) and reported export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` v4.35.0. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2-iff/comparator.json) selects Challenge versus Main, that target alone, nanoda enabled; only `Classical.choice`, `Quot.sound`, `propext` permitted.
* 11 Dec 2026 UTC: created 21:48:25 → failed audit 84 at 21:51:09 (return −15, Mathlib manifest warning) → proved submission 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 finished 22:05:24. Both accepted exit zero, matching hashes, modes, times and reported kernels (nanoda and lean-default, additionally leanchecker-paranoid, lean4lean, con-leche, con-ron on 71). [Statement history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/Challenge.lean) and [proof history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/src/Main.lean) show simultaneous 12 Dec backfill. Original execution, failed-audit detail, dependency cache and pre-export ordering are internal-only, **not replayable** from this export. No public statement-first provenance or independent replay; warning unresolved.

I checked [public paper history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md), hashed v2–v6 and compared all ten prior report digests to their published files. Repository dates are not independent time attestations. v6 also matches the original checkout; v7 is bound locally, not assumed public.

| Snapshot | Draft SHA-256 and report order |
|---|---|
| v1, report evidence only | `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`; report 1 minor revision |
| 12 Dec `09bb91e` | `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`; report 2 favourable, then 3–4 adverse on same v2 at `73387c7` |
| 12 Dec `fdf8f32` | `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123`; intervening v3 |
| 13 Dec `8eb2ceb` | `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`; v4 reports 5–6 held |
| 28 Dec `d5ee605` | `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b`; v5 reports 7–8 held |
| [29 Dec `59de0c0`](https://github.com/benbromhead/alcubierre_metric/blob/59de0c084ec2c6dca199e60b9852d9d95c214abe/research/papers/anomaly-classification.md) | `caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617`; v6 [9](anomaly-classification.review9.md) `46d406bbdee400b23f7456fcf9924ac33fa93f961203af6f77d42964b726db9c`, [10](anomaly-classification.review10.md) `664b8b27c65fcee1c48a1a107a5a6304d27abb9eb1cdc2dfcc6c176005c50b6b`, held |

Rehashed [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, [v6 handoff](../../logs/20261229T050002Z.md#classification-review) `c47b5bb8255b0391567d64ba802e1e5c8a94ab7e67a3255ec637fb0c2fa0c392`. The [R19 companion](frw-classification.md) changed from `ea87cbb8` to `5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2`. I compared §§1, 3.1, 3.3, 5.1, 5.3 (9)–(11) and closed comparison: $(a,U,f,F,D,\kappa)$ there maps to $(w,F,f_R,J,S_{\rm res},\eta)$ here, with $2N_D$ Majoranas. The whole-axis claim now has global NEC and one complete geodesic without an integral premise. It is not needed for v7's proof. Its sup-norm diagnostic differs and its spurious $-90$ follows the reverse switch. No transfer of a broader verdict.

| Request | Disposition for these bytes |
|---|---|
| R10v6M1 / M2 | Root/import fixed (§7); both static continuous obstructions met (§2). |
| R10v6P1 / P2 | Changed coupling specified (§3); spin-one substitution and cylinder subtraction checked (§5), state identification open. |
| R10v6P3 / P4 | Matched-trace splice conditional (§5); individual, transferred and cylinder tests met (§4). |
| R10v6E1 / E2 | Retuning, species and mode difference checked (§5); both signs and exceptional point checked (§§3–4); M1 precision above. |
| R1, R10d | Definition and export checks met. Obtain historical pins and warning resolution; independent clean replay outstanding. |
| R2, S10b | Numerical scope, units, scheme and simultaneous tests met (§§3,5), not a universal control result. |
| R3 / R4 | A02 derivative and domain requests remain with that paper, not closed by A01. |
| R5 / R6 | Residual terminology and source tests met (§4); full sphere, extension and all segment tests met analytically (§2). |
| R7, S10a / R9, S10c | Signed wall cover warrants distinct technical treatment alongside one FRW map. Model-specific title and abstract; no propulsion, P05 or replay-method claim. |
| R8 | **Open**: human QFT-on-curved-spacetime review of state, finite terms, branch selection and physical control required. |
| R10a, S01c / R10b / R10c | Reduced comparison only, no published-error allegation; threshold contact and homogeneous seams checked. |
| R10-C1, P4, P4.1 / R10-P1, P2, P3 | Local symbols and $h\ell$ fixed; multiplier obstruction, tailored scalar and distinctions among slab, patch, cover checked. |
| R10v4M1–3 | Four named regimes, both Simon scans, block versus residual and vector weight versus null vector checked. |
| R10v4P1–5 | Printed equation only; transfer versus net change; cuts and AdS fibres; expanded and undivided comparisons; [10] v1, [12] v4 and companion map checked respectively. |
| R10v5M1, P1, P2, P2a, P2b | Suprema and negative coupling explicit; non-assumption not nonexistence; Maxwell and scalar matches conditional (§5). |
| S01a, b, d / S10d, e | Unattained 18; cuts separated; contraction not norm. Scope, notation and reference numbers checked locally only. |
| S11a, a.1 / S11b, b.1–4 | Original access gaps remain despite erratum. Closed and Jordan comparisons checked; Parker–Simon v1 only; Simon off-shell tests not journal emendations (b.2a–d); [5] upper root checked; no replacement by a stellar half-ray. |
| S12a, b, c | Correctness role only; independent calculation and history supplied, separate same-hash physics calculation required. Preserve holds and R8. |

S01.1–7 correspond to S01a, d, R6, b, R5, R2, c; S10.1–10 to R3, R7, R9, R1, S12/R8, R2, S10d, e, S11, S10c. No independent disposition of sibling-only requests or of the handoff's separate budget optimization.

## 8. Separate shifted-cosh check — outside v7

**Both proposed results hold.** Write $s=ht$, $h>0$, $v=1/(\cosh s+q)$ (the separately proposed $u$), $m_q=1-q^2$, $0\le q\le1$, $w=(\cosh s+q)/(1+q)$. At $\alpha h^2=2/5,\beta h^2=9/10,\Lambda/h^2=3/10$, direct differentiation gives $H^2/h^2=1-2qv-m_qv^2$, $Y/h^2=qv+m_qv^2$, $5f_R=-3+12qv+4m_qv^2$. I obtain
$$
\Pi/h^2=3/10+6qm_qv^3/5+9m_q^2v^4/10,\qquad N/h^2=6m_qv^3(q+m_qv)/5.
$$
The constant is **included** in $\Pi$. The cubic generally prevents identifying the rest with pure radiation. Residual 1110 follows from $2\Pi-N>0$ and the limiting constant; total and model 0000. This is not small: $D_\star\sup|R|=54/5$.

For $J_n=\int_{\mathbb R}v^n ds$, integrating $d[(H/h)v^n]/ds$ gives $nJ_n=(2n+1)qJ_{n+1}+(n+1)m_qJ_{n+2}$. All moments used converge exponentially. The affine Hessian boundary term vanishes. Expanding $5\int f_R(qv+m_qv^2)v\,ds$ and applying the recurrence at 3 and 2 leaves $3q(J_2-qJ_3)$. Thus
$$
\mathcal I(S_{\rm tr})=-\frac65 h(1+q)q\int_{\mathbb R}v^2(1-qv)\,ds.
$$
It is zero at zero and strictly negative otherwise, including $q=1$; no division by $m_q$. The transferred tensor fails NEC even at $q=0$ (negative tail, positive centre), hence 0000. This cross-check neither changes the v7 theorem nor uses the power threshold for an interpolating metric.

## 9. Independent runnable calculation

Command: `python3 -` with the following block on standard input, assertions enabled. I ran this block in isolated Python with fresh globals, standard library only. No supplied code was run. Assume the sectional curvatures in §1, units $h=1$ or $c=1$ and signed coefficients scaled by that rate squared. Code `s` is the base sign, `k` the constant in $y'=-kHy$, `d,e` the coefficients in $H^2=1+dy+ey^2$, `x` the coefficient of $u=xy$. Take $y=z_\star$ in v7, $y=v$ only in §8. The eigenvalue calculation retains the trace terms of (1) before taking the difference. Polynomial degree in $y$ is at most four, so five distinct rational nodes recover the polynomial and its derivative, including at the turn. The flat identities have degree at most three in $p$, curved at most two in $x_c$, and both are affine in the coefficient pair. The separate profile has degree at most four in $q$. Nodes beyond a physical interval check polynomial continuation, not spacetime points. Decimals and integer threshold evaluations use floating arithmetic; the identities use exact rationals. This is neither a proof of extension nor a comparator run.

```python
from fractions import Fraction as Q
from math import prod, pi, sqrt, floor

# y'=-k H y, H^2=1+d*y+e*y^2, u=x*y; base first.
def reduce(s,k,d,e,x,a,b,y):
    P = 1+d*y+e*y*y
    Hp = -k*y*(d+2*e*y)/2
    X,Y = P+x*y,Hp-x*y
    r,t = 3*s*(P+Hp),s*(P+Hp+2*X)
    R = r+3*t
    Ry = 6*s*((2-k/2)*d+x+2*(2-k)*e*y)
    Ryy = 12*s*(2-k)*e
    HRp = -k*P*y*Ry
    Rpp = k*y*((k*P-Hp)*Ry+k*P*y*Ryy)
    box = -s*(Rpp+3*HRp)
    def block(v,hess):
        one = 2*hess-2*box+R*R/2-2*R*v
        three = v*v-2*R*v/3-(r*r+3*t*t)/2+R*R/4
        return v-R/2+s*(a*one/6+b*three)
    base = block(r,-s*Rpp)
    fiber = block(t,-s*HRp)
    return -s*base,s*(fiber-base),1-s*a*R/3

nodes = [Q(j,4) for j in range(5)]
def check(args,expected):
    k=args[0]
    for s in (-1,1):
        rows=[reduce(s,*args,y) for y in nodes]
        for y,(P,N,f) in zip(nodes,rows):
            # Derivative of interpolated base at y; no division by H.
            dy=sum(row[0]*sum(prod((y-v)/(u-v) for v in nodes if v!=u and v!=l)
                       /(u-l) for l in nodes if l!=u) for u,row in zip(nodes,rows))
            assert k*y*dy == 3*N
            assert (P,N,f) == expected(y)

for a,b in [(0,0),(1,0),(0,1)]:
    for p in [Q(1,2),Q(3,2),Q(2),Q(8,3),Q(3),Q(4)]:
        L0,L1=-2+4*a*p*(3-p),-2+4*b+4*a*p*(2*p-3)
        def flat(y):
            L=L1+(L0-L1)*y
            return 3*(1-b)+3*y*(L1+L)/4,p*y*L,1-2*a*(2+(p-2)*y)
        check((2*p,-1,0,0,a,b),flat)
    for x in [Q(0),Q(1,2),Q(13,37)]:
        M0,M1=-2+4*x*(a+b)+8*a,-2+4*(b-a)
        def curved(y):
            M=M1+(M0-M1)*y
            return (3*(1-b)+3*(1-x)*y*(M1+M)/4,
                    (1-x)*y*M,1-2*a*(2-(1-x)*y))
        check((Q(2),-1,0,x,a,b),curved)
print('flat and curved base/null, coupling and conservation: both signs OK')

x=Q(13,37)
for shift in [Q(0),Q(1),Q(-1)]:
    a,b=Q(3,25)+shift,Q(31,50)+shift
    rad=6*(1-x*x)*shift
    check((Q(2),-1,0,x,a,b),lambda y:
          (Q(57,50)-3*shift+rad*y*y,4*rad*y*y/3,1-2*a*(2-(1-x)*y)))
print('cylinder coefficient, occupation per scalar:',6*(1-x*x)/x**2,6*(1-x*x)/x**2/1440)
print('closed transferred ratio:',2*Q(31,50)*(x+(1-x)/4))
p=1+sqrt(2/3)
b0=1/(2*p*(3-p))
print('three thresholds: %.8f %.8f %.8f' %
      (b0,(3*p+1)/(2*p*(2*p+3)),1/(2*p*(2*p-3))))
print('Planck minima:',floor(216*pi/5)+1,floor(360*pi*4*p*p*b0)+1)

# Separate profile (not in v7), normalized h=1.
for q in [Q(i,4) for i in range(5)]:
    m=1-q*q
    check((Q(1),-2*q,-m,0,Q(2,5),Q(9,10)),lambda y:
          (Q(3,10)+6*q*m*y**3/5+9*m*m*y**4/10,
           6*m*y**3*(q+m*y)/5,(-3+12*q*y+4*m*y*y)/5))
print('separate shifted cosh density, null sum and coupling: OK')
```

Observed output:

```text
flat and curved base/null, coupling and conservation: both signs OK
cylinder coefficient, occupation per scalar: 7200/169 5/169
closed transferred ratio: 589/925
three thresholds: 0.23257654 0.26764013 0.43484692
Planck minima: 136 3472
separate shifted cosh density, null sum and coupling: OK
```
