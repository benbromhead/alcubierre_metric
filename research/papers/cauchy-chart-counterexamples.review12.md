# R20 · Physical relevance of the three Cauchy charts · Cycle 6

<!-- review: physics 5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3 -->

## Abstract and verdict

**Independent agent physics review: pass for the conditional local-law results; HOLD submission.** I hashed [v6](cauchy-chart-counterexamples.md) to the digest above. This is not peer review, a Lean run or approval of semiclassical validity. I did not consult another v6 report. The negative absolutely convergent average on a complete achronal line is that of **$G$**. For $\alpha<0$, $r=\beta/|\alpha|\ge1$ the throat has residual WEC but neck amplitudes $32/3,16r$; its scalar vacuum has **negative** crossing average and its subtracted sum **positive**. At $\alpha=0,\beta<0$ the cut AdS example has residual NEC only, pulse amplitude $3/2$ and no free-field count match. For $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ the shifted wave has residual WEC even without the cut, simple amplitude $3\beta/(4\alpha+2\beta)>9/11$ and unbounded curvature. At $\beta=4\alpha>0$ both signs of the subtracted average occur with positive linewise action derivative. None passes either the $9/11$ amplitude or $10^{-2}$ relative scalar-Hessian test. A large number of species does not change these dimensionless failures.

I also find the **separate journal** two-root and field-cut arguments sound (§5), with a different directed enclosure (§8). There is a further obstruction to evading the bad transverse ends by recutting the shifted wave (§4). Neither is in the frozen claims. The remaining requirements are independent same-byte reconciliation, provenance and clean replay, and a **human specialist in quantum field theory on curved spacetime before submission**.

## 1. Scope, evidence and notation

Equations (1)–(19), sections prefixed “v6” and references [1]–[10] use v6 numbering. SHA-256 prefixes identify the other exact files read. The request sources are [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [v5 reconciliation](../../logs/20261228T110002Z.md#cauchy-chart-review) `7f5c5a5be0b8` (including its earlier calculations and closing request list), and the reports in §7. I checked the original checkout for those and the companions, not old links as if their targets were unchanged. The [new journal](../../logs/20261229T020002Z.md) is the editor-side first three sections only, SHA-256 `7930af9a35f0a45d5ec465309b72f670cbd697da644e17bcd12bd8c30ce3d947`, not later additions. I read evidence as data; I did not execute its calculations.

| Symbol | Meaning here |
|---|---|
| $G,Q,D$ | Einstein tensor (effective total), prescribed term (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | conformal-scalar term, finite gravitational term on the right, $G-Q_{\rm grav}$ in (17) |
| $g,\eta,\Omega,R,M,J_R$ | physical and flat metrics, conformal multiplier, scalar curvature, mixed Ricci and mixed scalar Hessian |
| $k,n,\lambda,\mathcal I$ | affine tangent, null test vector, affine parameter and integral of the indicated contraction |
| $\alpha,\beta,B_*,c$ | signed length-squared coefficients, their maximum magnitude, common scalar/eigenvalue ceiling |
| $f,F,f_{\rm shift}$ | $1-\alpha R/3$, restricted Schouten multiplier, $1+(\beta-\alpha)R/3$ |
| $A,r,\mu,x,b,K$ | $-\alpha,\beta/A,\sqrt{8/A}$ for the throat, proper normal coordinate, slice radius and $b'/b$ |
| $w,Z,S,X,Y$ | $\log\cosh(\mu x),3/2+w,e^{-2w},K^2-b^{-2},K'+b^{-2}$ |
| $E,p,p_c,\mathcal N$ | throat density, normal pressure, extra pressure constant, normal-minus-slice mixed entry in units $AS/b^4$ |
| $s,v,\xi,y,U,h$ | wave null pair, transverse pair, inverse multiplier and pulse |
| $L,B_0,\xi_*$ | AdS scale, static part of $U$, flat join |
| $\chi,\ell,Z_D,b_D,t_D,\delta$ | $\xi+h,d\chi,U^2,\kappa^2,\tanh\chi,\beta-3\alpha$ on (12) |
| $z_h,m_j,\vartheta,T_h,\vartheta_c$ | $\sinh^2\chi$, its $h'^2ds$-weighted normalized moments, $\alpha/(\beta-\alpha)$, $m_2/m_1$, minimum of that quotient |
| $c_h,B_h,C_h,D_3,v_h$ | journal centering offset, centered second and fourth sinh moments, centered sinh-cubed times cosh moment, $\tanh(\xi-c_h)$ |
| $\psi,\mathcal V,\Phi,V_{\rm phys}$ | canonical scalar and potential in curvature units, then physical units |
| $G_{\rm N},\ell_P,\alpha_0,n_0,n_D,n_1$ | Newton constant, Planck length, finite coefficient of $R^2/2$, real scalar, Dirac and vector counts |
| $a,H,\tau_F,\Omega_{\rm fl}$ | Friedmann scale, expansion, proper time and `Om` in the comparison |

## 2. Physics of the split

**R20P2, R20E1, R20v2M1/P1, R20v3P1, R2, S10b.** I used $(-+++)$ and the contraction in v6 §1. Tracing (1) gives $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-\operatorname{tr}M^2=E_4/2$ in this conformally flat class. These determine the trace, **not** the stress or the state. With $\hbar$ and light speed one, $\ell_P^2=G_{\rm N}$; divide geometric stress by $8\pi G_{\rm N}$ to get energy density in length$^{-4}$. [5] pp. 12–13 (2.5), (2.7)–(2.15) gives $+3H^4=-H^{(3)}_{tt}$ in flat RW, minus inverse-metric variation for $H^{(1)}$, and $+\alpha_0 H^{(1)}$ on the source side from **$+\alpha_0 R^2/2$** in the action. Thus

$$
 (\alpha,\beta)/\ell_P^2=\frac{(n_0+6n_D+12n_1,\ n_0+11n_D+62n_1)}{360\pi}-(48\pi\alpha_0,0).
$$

This is not the pair named in [5] (2.15). In [1] pp. 10–11 (3.4)–(3.9), two Majoranas count as one Dirac; the vector box weight **−18 is in (3.8)**, not the supersymmetric cancellation (3.9). The Euler weight does not change. Increasing $\alpha_0$ by $n_1/(576\pi^2)$ emulates that change; **decrease** it instead when switching conventions while fixing the law. [12] p. 7 (2.3)–(2.10) explicitly distinguishes the schemes. Nonnegative counts cannot reach negative $\beta$. At $+12$ with only unshifted vectors the ratio is $31/6$, the finite tensor is zero, and setting the field equal to $Q$ algebraically is **not** a Maxwell state derivation.

**Transport and stress, v6 §4.4.** [9] pp. 3–4 Definitions 1.1–1.2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–2.4, applies to the four-dimensional conformal operator $-\Box+R/6$. Use oriented, time-oriented domains. The full throat maps to the **spacelike exterior** of the origin's light cone, conformal factor $b e^{-\zeta}$. A causal curve between exterior points cannot reach the causal past of the origin from outside or leave its causal future. The planar cut is a further monotone null half-space; the time-reversing planar coordinate map alone would not justify the vacuum choice. The lens is causally convex by monotonicity of both cap differences. These checks avoid inferring ambient causal convexity from an intrinsic time function alone. Restrict the flat vacuum first, using uniqueness of the restricted Green functions with preserved causal supports. On each common domain the identity conformal change intertwines fields with weight one and tests with weight three: $\Omega^{-1}$ per point becomes $\Omega^3$ against flat volume. This preserves positivity, commutator and microlocal spectrum; no behavior across an omitted boundary follows.

[4] p. 7 (28)–(32) starts flat and uses a **mixed** stress, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one scalar. With zero flat vacuum stress this yields precisely $-\beta(H^{(1)}/6+H^{(3)})$ for the stated scalars. One can smoothly cut off $\log\Omega$ outside a small neighborhood: the local two-point functions and metric jets at coincidence are unchanged. This uses a fixed local subtraction, not an inference from the anomaly or the already projected (33). [4] pp. 8, 10 (34)–(38), §V uses a small localized deformation for its example and explicitly does not impose self-consistency. [16] pp. 2–3 Theorem 1, (5)–(13) and the subsequent exceptions: the scale-anomaly term involves Weyl curvature and vanishes here. This is not scale selection to force ANEC. I find the **conditional** use of (17) justified. It does not establish small fluctuations, stability of a higher derivative branch or suppression of further terms.

**Sources, v6 §4.1 (R20v2P2.1, R20v5P1).** For diagonal density and pressures $(E;p,-E,-E)$ conservation is $p'=-3K(E+p)$. Thus the rank-one reconstruction $\psi'=\sqrt{E+p}$, $\mathcal V=(E-p)/2$ solves its scalar equation. From (4), $\psi'\sim\mu^2\sqrt{31A/4}\,e^{-w}/\sqrt w$. The log derivative in $\mu x$ is $-1-1/(2w)+O(w^{-2})$; $\partial_{\mu x}\log b=1/w+O(w^{-2})$. Squaring the former and adding three times their product gives the $1-2/w$ terms of $\mathcal V_{,\psi\psi}/\mu^2$; the derivative terms are $O(w^{-2})$. The field distance left is asymptotic to $\psi'/\mu$. A quadratic attachment matches two derivatives but no finite third derivative is possible there. A sign flip or field translation cannot alter this because $E+p>0$.

On (12), $\ell$ is spacelike, $|\ell|_g^2=Z_D$, and $d\psi/d\chi=\sqrt{N_D}$. The conservation identity in (14) ensures the on-shell equation. Since $\psi^2\sim4\delta Z_D$, $\mathcal V\sim-\psi^4/(16\delta)$. The added conversion $\Phi=\psi/\sqrt{8\pi G_{\rm N}}$, $V_{\rm phys}=\mathcal V/(8\pi G_{\rm N})$ gives the **dimensionless** quartic coefficient $-\pi G_{\rm N}/(2\delta)$: $-180\pi^2/n_0$ at $\alpha=0$, $-720\pi^2/n_0$ at $\beta=4\alpha$. An unbounded negative potential is a physical liability despite the positive on-background density. On (10) null vectors tangent to a static constant-$\xi$ plane span it and annihilate the canonical gradient. At $s>3/2$ one can use a neighborhood across $\xi_*$ inside the lens. Flat-tail constant data at a critical point then continue uniquely through the regular scalar ODE, contradicting nonzero transverse stress on the left. This rules out **one smooth canonical on-shell field**, not all sources. The inverse classical scalars elsewhere realize $D$ only, not the conformal quantum term.

## 3. Tensor, signs and scales

**Reduction.** For (2) the normal and slice Ricci entries are $-3(X+Y),-3X-Y$; raising the Hessian gives $R'',KR'$. Hence $G^x{}_x=3X$ and $G^x{}_x-G^i{}_i=-2Y$ (one slice direction). For the waves (8) follows from differentiating $g=U^{-2}\eta$. The common mixed polynomial in v6 §1 works including the Jordan term: a spatial rank-one endomorphism squares to its squared covector norm times itself, the null dyad squares to zero, and the two annihilate one another. In (10) the multiplier on the null part is $1+2\beta(B_0'^2-UB_0'')$, while the transverse one is $1+2\beta B_0'^2$. In (12) the three Hessian coefficients in the basis of §8 are $12Z_D(Z_D-b_D),36b_D-48Z_D,-12Z_D$, giving trace $-12b_D Z_D$. The null term of $D$ cancels by $(4\alpha+2\beta)b_D=1$. Its density is nonnegative by (15), allowing equality; for $3<\beta/\alpha<(\sqrt{61}-1)/2$ the accessible quadratic vertex has negative density. The root's closed sector is not a general necessity result.

**R5, S10d.** Global tests, in order **NEC/WEC/DEC/SEC**. `Y` means everywhere, `N` failure somewhere, `?` not established. The last three columns use (17) only. The classical realizations, where given, have exactly the residual row.

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| (2) planar or full | NNNN | NNNN | YY⋆N | NNNN | NNNN | YNNN |
| (10) lens or larger sign-preserving union | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| (10) full | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| (12) lens or full | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |

A negative null contraction excludes all four by continuity and implication; on a lens $Q_{kk}\le G_{kk}<0$ somewhere. For the normal/slice form with NEC, DEC requires pressure at most density, SEC requires the reverse in addition to NEC. The throat pressure is positive in (4); the density bound uses the tangent lower bound where $B(w)\ge0$ and the positive translated coefficients elsewhere, not a sampled minimum. The cubic tail beats the quadratic pressure, excluding SEC. **⋆ R20v3M3:** conservation gives $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\partial_w\widehat p$. I recover the v6 §4.1 $d_*$; $r=2$ passes at zero but fails at $w=1/2$. The indicated scaled derivative divided by $w^2$ increases strictly (the negative constant and linear terms become increasing negative powers; every coefficient from degree three on is positive). Evaluating the rational $T_{20},T_+$ brackets gives endpoint signs in $(-8.361,-8.359)10^{-8}$ and $(2.609,2.610)10^{-6}$; the mixed endpoint bounds lie inside $(8.45048182934,8.45048183352)$. Thus DEC iff $r\ge r_*$ including equality. This is analytical, not a root or a grid maximum.

The AdS wave region has $D=3g/(2L^2)$, negative density. Near the flat join $N_\xi>2p_\xi$, since $B_0''/B_0'^2\to\infty$; this, not negative density alone, excludes SEC. For (14), $Z_DN_D-2\rho_D$ is $-(4\beta+6\alpha)b_D^2$ at zero argument but grows like $2\delta Z_D^2$ at the left end. At $s=\xi=0$, $h'=0$, so $D_{ss}=0$ and $(Q_{\rm vac})_{ss}=\mathcal M_{ss}=[2+8(\beta-\alpha)b_D]t_D h''<0$. The finite term has negative integral (§5). The unshifted vector benchmark instead has zero compensator **YYYY**, assigned $Q$ and sum $G$ **NNNN**, actual state unknown.

**R2–3, R20M3/P3, R20v3M1, R20v4M3/M3a, R20v5M2.** In v6 abstract and §§4.2–4.4, $c$ bounds $|\alpha R|$ and every real $|\beta\lambda_{\rm Ric}|$, not a frame norm. The second test uses the named orthonormal frames, $B_*|\nabla_i\nabla_jR|\le0.01|R|$ including zeros. It does not control boosts or higher derivatives.

* Throat: $b(0)=3\sqrt A/(4\sqrt2)$ is a **slice** radius, not a static area radius. $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ gives $b(0)^2/\ell_P^2=n_0/(1280\pi r)$ and width squared $\mu^{-2}/\ell_P^2=n_0/(2880\pi r)$. Neck $|R|,|R^x{}_x|$ in Planck units are $3840\pi r/n_0,5760\pi r/n_0$; both below one requires $n_0>5760\pi r$. Coefficient amplitudes remain $32/3,16r$. $R''(0)=16\mu^4/9$ gives relative ratio $32r/3$. Differentiating the $S/Z^2$ expressions puts the minima of $f,F,f_{\rm shift}$ at the neck: $-23/9,1-64(r+1/2)/9,1-32(1+r)/9$. All cross zero.
* AdS: $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$, spectral amplitude $3/2$, $f=1$, $\min F=0$. Pulse height $1/e$, half-width and step width one chart unit. At $s=0$ the frame pulse term $2Uh''=-4U/e$ is unbounded and the relative frame rate $6U^2-2U/e$ follows from $h''''/h''=6$. A unit coordinate interval samples local scale $1/U$. The scalar is constant there; **instead** $R\sim(6e/L)e^{-1/\epsilon}\epsilon^{-2}$ at the static join, $\epsilon=\xi_*-\xi$. Applying $B_0\partial_\xi$ twice gives relative Hessian $\sim\epsilon^{-4}$. Even without asymptotics a finite relative bound would propagate both zero data backward over finite proper distance, impossible.
* Shifted: $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. The central squared length in Planck units is $n_0/(180\pi)$ or $n_0/(120\pi)$ at $\alpha=0$ or $\beta=4\alpha$; corresponding central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$. No finite count controls the ends. The simple amplitude exceeds $9/11$ because $5\beta>12\alpha$. The central relative transverse Hessian is $2\beta b_D$; at $Z_D=2b_D$, $R=0$ but $\Box R=-24b_D^2$. The end gradient ratio grows as $2\sqrt{Z_D}$. The Schouten rank-two deviation prevents a single $F$; the minima of $f,F_\ell,F_s$ are $1-2\alpha b_D,1-2\alpha b_D,2\alpha b_D$. The last is zero at $\alpha=0$. $f_{\rm shift}$ is unbounded below. At $\beta=4\alpha$ it is $2-\cosh^2\chi/2$, greater than one on $\xi=0$ and at least $2-\cosh^2(1)/2>0.809$ on $\xi=-1$. These are not global Newton-constant or stability bounds.

## 4. Cuts, extensions and an obstruction to trimming the bad ends

**R4, R6, R20M4/P5, R20v4P3/P3a/P3b, v6 abstract, §§2–3.4.** The planar patch has speed bounds in $\zeta$ and the planar coordinates on bounded time intervals. Its $\tau=\zeta$ crossing has $d\lambda=b\,dx$ and $G_{kk}=-2Y/b^2$ with exponential tails, whereas a null generator at fixed $x$ has finite past affine duration. In the full de Sitter fiber the selected line has constant angle and global time $T=\zeta$; the strict timelike speed bound forbids any shortcut even allowing angular motion. Compact angles and bounded normal speed give finite-time endpoints. For arbitrary geodesics the fiber clock advances at $b^{-2}$ and normal speed squared is $\varepsilon_g-C_H/b^2$. The positive floor on $b$ controls both, so the normal ODE and full hyperboloid geodesic continue. This is the complete $\mathbb R^2\times S^2$ extension, not the original chart or the A01 hemisphere question.

The cap inequality $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le0$ makes $v-h_\pm$ nondecreasing even on $ds=0$ rays. Bounded lens time bounds $s$ and the log ratio separately in that direction; $\sqrt{2\Delta s\Delta v}$ controls transverse variation and the nonshrinking clearance plus ratio prevents a boundary endpoint. The width at $s=\xi=0$ is $2C(0,e^{-2}/6)\simeq0.01121$ in **null coordinate**, tending to zero at the central transverse cut. The embedding is onto a proper open subset, not proper as a map to Minkowski space. $\partial_v$ hits a cap at finite affine cost; this is distinct from losing the sign. Along $s$-changing complete generators, $d\lambda=U^{-2}ds$ and $\mathcal I[G]=-2\int U_s^2ds<0$ by a compactly supported derivative. The upper bound on $U^{-2}$ alone excludes truncated images. Bounded $v$, nullity and opposite shrinking caps force $v=0$ and constant $(\xi,y)$, $\xi<\log 2$: a three-dimensional sheet, not an open tube. A timelike path changes $v$ strictly. On the full domains nonconstant $\xi$ costs finite affine length at least at the negative end. Constant-$\xi$ straight lines, including nonzero $dy/ds$ with $dv/ds=(dy/ds)^2/2$, are achronal and complete; $\partial_v$ then gives separate zero contractions.

In (10) the larger union of §3.2 preserves NEC but loses compact diamonds: the displayed two timelike legs satisfy $\xi_j^2<1$ and approach an excluded point. On the full smooth continuation $h''(0)=-2/e$ multiplies a strictly positive bracket at **every** $\xi>\log2$, so residual NEC fails. The full domain is globally hyperbolic, not complete: $\xi=s,v=s/2$ reaches the past Poincaré horizon. Indeed $t=s,z=0,Y_0=\text{constant}-s$ gives finite $W'$ and $Z^0\to-L$ in v6 §3.4. The local hyperboloid extension there is not an assertion about global achronality farther on. For (12) both transverse ends are singular, and **every** finite null escape on the full domain has $R\to-\infty$. In a connected same-dimensional $C^2$ extension finite broken-null reachability is open by four signed short steps with invertible initial differential. First exit would produce a finite escaping segment. Thus neither the complete full throat nor the incomplete full shifted wave admits such an extension; no lower-regularity inference. All three original charts do extend.

**R20v6P1 · optional analytical strengthening of §§3.4, 4.2, 4.4; not a root or a claim of v6.** Could one keep (12) but cut to a thin globally hyperbolic region about a favorable complete line so the divergent ends and negative potential never matter? **No**, for an open subdomain of this same conformal Minkowski profile. In fact any such globally hyperbolic subdomain containing an entire $s$-changing constant-offset generator has unbounded transverse coordinate in both directions even on the static tails.

To see it, translate and null-rotate the flat coordinates so the line is $v=y=0,\xi=\xi_0$ (subtract the constant $y$ slope from $y$ and adjust $v$ by the usual linear term; $s,\xi$ unchanged). Openness gives a short segment at $s=0$ from the line to $v=\epsilon_0>0$. Join the generator point at $s=-2a_1$ to that endpoint by following the generator then the short segment. Its **whole flat causal diamond** lies in the subdomain: take any broken causal route through a diamond point and interpolate affinely, at equal path parameters, with the given route. Convexity of the future cone preserves causality. Parameters for which the entire route stays inside form an open set by compactness of the path, and a closed set because all such paths lie in the same compact intrinsic diamond, compact also in ambient Minkowski space. Thus the interpolation never leaves. In particular $s=-a_1, v=\epsilon_0/2,y=0,\xi=\xi_0\pm\sqrt{a_1\epsilon_0}$ belongs for every $a_1>0$; both legs are null. Let $a_1\to\infty$. This forces $R\to-\infty$, $f_{\rm shift}\to-\infty$, eventual residual DEC failure and the negative quartic tail. The same argument in (10) forces access to the static join, not necessarily to the forbidden **pulse** overlap. This excludes one attempted repair, not new metrics, gluings or all extensions. Independent recheck before reuse.

## 5. Average signs and journal-only tests

**R20v4P2b, R20v5P2/P2.1, v6 (19) and following paragraphs.** Directly from the normal/slice Hessians, §8 gives the linear coefficients **1586 and −1824**, not report 8's 1509 and −1728. In $32e^{2w}N_{\rm th}$ the quadratic $19-392w+2590w^2$ has discriminant $-43176$, cubic coefficient $16216/3$, and scaled higher coefficients at least $793j-77$. Thus $N_{\rm th}>0$ even though zero ratio is only formal extraction; $\mathcal N[\mathcal M]=(1+r)N_{\rm th}-rN_G>0$ since $N_G=-(Z+1)Z^2/4$. The crossing measure for this normalized difference is $AS\,dx/b^5$. The sum has **positive** average; the gravitational term has negative average. At the neck the sum's normalized density is $-(37+28r)/16$; its pressure minus density has leading term $-(31+32r)w^3/4$, excluding SEC in the tail.

Independently $H^{(3)}_{kk}=2XG_{kk}$, $dR/d\lambda\to0$ at both ends, so the vacuum integral is $4\beta\mu^4\int (Z+1)Z^{-5}(Z-2)S^2\,d(\mu x)$. Below $Z=2$ increasing the negative integrand requires **lowering** its positive weight; above it requires raising the weight. Both are done by replacing the weight by $3/32$. From $2w\le\sinh^2(\mu x)$ the remaining integral is at most $\tfrac12(2-2\cdot4/3)=-1/3$, giving $\mathcal I[Q_{\rm vac}]\le-\beta\mu^4/8$. Absolute convergence holds separately. This bound depends on affine normalization, unlike the sign.

With [1] p. 9 (3.3) and the conservation equation below it, the independent traceless term $C_c$ has normal pressure $p_c/b^4$, density one third as large. It is **YYNY** for $p_c>0$, **NNNN** for $p_c<0$, **YYYY** at zero. Keeping the geometry and finite coupling fixed leaves $\mathcal M$ unchanged. Since $E,p=o(b^{-4})$, the compensating residual $D-C_c$ is **NNNN** for $p_c>0$ and **YYN** with SEC iff $2|p_c|/3\ge\sup b^4(E-p)$ for $p_c<0$. Thus no nonzero such change preserves DEC. This is not a construction of a second state. The original vacuum signs should not be assigned to an arbitrary new field stress.

**R20v4M3b, R20v4P2/P2a, v6 (18).** Put $W_h=\int h'^2ds$. A direct tensor check, not subtraction of (14) from (18), uses the $H^{(3)}$ coefficients $4(Z_D-b_D)$ and $-4b_D$ multiplying $\ell^2,t_Dh''ds^2$. Integrate the latter by parts with $\partial_\chi(Z_Dt_D)=2Z_D-b_D$. Then

$$
\begin{aligned}
\mathcal I[H^{(3)}]/(4b_D^2W_h)&=1+3m_1+m_2,\\
\mathcal I[H^{(1)}]/(4b_D^2W_h)&=-6m_1-18m_2,\\
\mathcal I[Q_{\rm vac}]/(4\beta b_D^2W_h)&=2m_2-2m_1-1,\\
\mathcal I[\mathcal M]/(12(\beta-\alpha)b_D^2W_h)&=m_2-\vartheta m_1.
\end{aligned}
$$

Here the second line also follows from the vanishing affine boundary derivative and $\int RG_{kk}d\lambda=\int(36Z_D-24b_D)U_s^2ds$. Thus the finite contribution is negative. The vacuum changes sign between $0,-2$ even at $\alpha=0$, where the sum stays positive. At $\beta=4\alpha$ the sum changes between $0,-1$ since $1/e<\log(3)/2<1-1/e$. Offsets compare one fixed theory; changing the ratio changes metric and action. On a line with $f_{\rm shift}>0$, a different, **weighted**, integral obeys $\int \mathcal M_{kk}/f_{\rm shift}\,d\lambda=\mathcal I[G]-\int(\partial_\lambda\log f_{\rm shift})^2d\lambda$ by the compact derivative. It cannot determine the unweighted sign.

For v6's threshold, the half-pulse change $q_h=s^2/(1-s^2)$ yields the stated gamma weight. Bounding $(1+q_h)^{3/2}$ below by its tangent **before** minimizing the unnormalized squared deviation, above by its second Taylor polynomial for the mass, gives $m_1\ge\operatorname{Var}(h)>2285/352836>1/160$. Testing $-1/(2e)$ gives $\vartheta_c<7/200$. The second derivative of $m_2-\vartheta_c m_1$ is positive by $12/160-14/200>0$ and nonnegativity of the function. This proves uniqueness **at** threshold without assuming any sampled minimizer.

### Journal only: A07l.9, .9a, .10, .10a

**A07l.9.** My independent §8 bounds suffice for $-.157<c_h<-.156$, $0.008<B_h<0.00823$, $C_h<0.000144$, $|D_3|<0.000246$. The centering equation increases strictly since its derivative is the mean of $\cosh(2(c_h+h))$. Expanding in $v_h$, the constant, quadratic and quartic coefficients of $(1-v_h^2)^2(6m_1^2-m_2)$ are $6B_h^2-C_h$, $6B_h+12B_h^2-6C_h$, $5+10B_h+6B_h^2-C_h$. The odd part is $-4D_3(v_h+v_h^3)$ by centering. This beats $0.000240-0.001968|v_h|+0.045v_h^2$, discriminant $-0.000039326976$. At a stationary point fix $\vartheta=T_h(\xi)$ **during differentiation**. Then $m_1 T_h''=12(1+\vartheta)m_1-2\vartheta>0$ by $T_h<6m_1$. Since $T_h\ge m_1$ diverges both ways there is precisely one stationary point; all larger levels have exactly two simple intersections, negative sum between, positive outside. Equality gives a double zero. Neither root is lost at $\log2$ since $9/16>2/(\sqrt{61}-3)$. These count offsets, not lines; full-domain $\partial_v$ zeros are separate.

**A07l.9a.** Nonpositive sum implies $B_h+(1+2B_h)\sinh^2(\xi-c_h)=m_1\le\vartheta<0.42$. Since $(0.62+0.62^3/6)^2>0.42$, $|\xi-c_h|<0.62$. Thus $|\chi|<0.833<\operatorname{arsinh}1$ even off pulse and $f_{\rm shift}>1$ **on those lines**, not the domain (§4).

**A07l.10/.10a.** The vacuum identity above holds for the entire scalar sector. For $P_h(x_h)=2\sinh^4 x_h-2\sinh^2 x_h-1$, let $d_h=\operatorname{arsinh}\sqrt{(1+\sqrt3)/2}$, $H_h=1/e$. The possible root intervals are $[-d_h-H_h,-d_h]$ and $[d_h-H_h,d_h]$. On either, $|\chi|\ge d_h-H_h>0.60$ implies $P_h''=32z_h^2+16z_h-4>0$. Strict endpoint signs plus strict convexity give one simple root each. At $\log2$ the chord bound is below $-191(0.57)/128+1.2(0.43)<-0.334$ using §8's height bound. The degree-nine sinh estimate at $1.07$ with remaining ratio at most $1.07^2/156$ indeed gives $\sinh(1.07)<1.287$, sufficient for $P_h(1.07)<1.2$; the same series separates $0.98,1.01$ from $d_h$. Thus the right field root is cut and the left survives. At either root $\mathcal I[D]>0$ by $Z_DN_D h'^2$, so the sum is positive. The journal's bisection digits are **diagnostics only**. I inspected its directed-rounding argument (including whole cells, tail and successive squarings), not its executable as a trusted result; §8 uses a different variable, integrand bounds and implementation.

## 6. Comparisons, application and disposition

**R20M1/P1, R20v3P3, R20v4M1, R19a/a.1/b, S08a–d.** I checked the actual statements behind v6 §5. [Flat](flat-frw-rigidity.md) `3b5a04e28c5f` §1 (3)–(5), lines 65–98: global residual NEC, a two-sided complete null geodesic in the flat chart, and either the common $9/11$ bound or $\beta\ge0$ with strict $F_{\rm flat}=f-2\beta H^2>0$. For $a=\cosh\tau_F$ with $(1/4,3/4)$ one gets $f=(1-H^2)/2$ but $F_{\rm flat}=1/2-2H^2$, so the old shortcut still fails. The flat de Sitter patch lacks one affine tail. Neither a sharp ceiling nor a separate negative-$\beta$ theorem follows here. [Closed](closed-frw-rigidity.md) `f9e16e1238c0`, §1 lines 28–44, requires the conformal strip, $\alpha\le0$, strict $(2\beta+4\alpha)\Xi<3$, residual null inequality and zero boundary expression at both ends. These are not assumptions of the throat.

[R19 v4](frw-classification.md) `02662d37bf56`, §2 (3),(5) lines 76–153: I assumes $\alpha>0$ and both signs only where $Y_F>0$; II assumes global flat residual NEC and $\beta+9\alpha\le0$ for nonincrease of **`Om`**. At $a=e^{-\tau_F}$, zero couplings, the residual null scalar vanishes, `Om` is $-2e^{3\tau_F}$ but `Qf` increases as $e^{3\tau_F}$. Constancy, not monotonicity, forces trivial expansion. Neither kernel assumes null completeness. R19 §5.4 lines 489–495 separately requires smooth full flat slices throughout the cosmic axis, $\beta=0$, global $f>0$ and NEC, and both affine tails. The common primitive is $\int a\,d\tau_F$; $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$ gives reciprocal blowup on one tail for a nonzero sum. No weighted completeness from positivity alone. G3 instead has open slices, $0\le\beta<-\alpha$; the first null endpoint is proportional to $\beta$ and the denominator excludes the upper endpoint. Not a fourth non-Friedmann example.

**R20v2M2/P2, R20v4P1, R7, S02a–d/d.1, S10a.** [A01](anomaly-classification.md) `c8a150b04427` §1.1 (3), Theorem 1 drops Cauchy time. [R11 v4](small-curvature.md) `9ec42c65e46e` §§7.2–7.5, 8: the root covers NEC for every positive amplitude ceiling on $\beta>3|\alpha|/4$, $\alpha<0$, including the wedge. The divergence equation and zero exterior imply $H_\eta<-P$ inside in its notation; the scalar diagonal part passes DEC and nonnegative null dust preserves it. So A07i adds a **certified WEC throat**, not first analytical WEC. Same lens, not same extension. R11's signed relative ratios tend to one; a reconstructed mass does not establish a quantum species or order-reduced mode. For R11's $-18$ vector assignment at $31/6-10^{-4}$, amplitude $0.0008$, ceiling $0.01$, its threshold excess lies between $0.000058$ and $0.000059$; $6\cdot10^{-5}/e$ is below and $2.5(0.0008)(0.109)$ above. Positive derivative and nonnegative covariance there yield one zero, not the two-root pattern of §5. No optimum, converse or hand-case certificate transfers. [A03](positive-coupling.md) `5cce6e00df28` §2 (2)–(3), Theorem 1 has both factors positive in its closed $10$–$28$ range. [A04](open-vacuum-bounce.md) `271442bb4c89` §2 (2)–(4) has both coefficients negative and a tuned $-\Lambda g$, $\Lambda=-3\beta/\alpha^2$.

[R22 v3](null-complete-bag.md) `6b1f88e012c2` §§1–4, 5.4: the neck slope $-801/400$ of its potential gives $803/75$ instead of $32/3$; it has a cap and an exactly flat exterior. Its null completeness comes from a divergent affine cost at its cap and constant factor at infinity, not from restoring our fiber. It cannot extend (2): on a neighborhood of the neck the distinct simple spacelike Ricci direction fixes the orthogonal foliation intrinsically; its leaves' intrinsic de Sitter radius and the squared normal derivative of that radius are invariants. At the neck of (2) these are $3/(2\mu)$ and zero. The flat and constant-curvature regions have no simple direction, and in R22's layers the same radius and zero derivative require its own neck by (3)–(4), where the scalar differs. No substitution of its subtraction estimates or its root.

[R24 v4](non-frw-anec-counterexamples.md) `cbe9a2a26bdf`, §§4.1–4.3, 7.1, Appendix A.2: the corner overlap term, shifted (17), throat polynomial and conditional transport agree after setting its field coefficient to $\beta$. Its zero-vector-compensator exception remains essential. The comparison table there still targets **R11 v3 and R20 v5**, not these newer bytes. Keep one flat-first rigidity map and the non-Friedmann synthesis; the extra analytic source, endpoint and sign tests distinguish this detailed note, not another independent classification. No blanket disposition of the companions' own R10–19/R21–24 or S01–05/S08 requests.

**R20v3P2, R20P2, R9, S10c, S11.** I opened the primary texts, not their abstracts:

* [1] pp. 5, 7–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same maximally symmetric slicing, finite-width normal conservation and quadratic pressure. Their horizon regularity argument is inapplicable at a positive radius floor. Their cutoff discussion on p. 10 concerns negative state constant without the anomaly. [8] pp. 29–31 §VII (VII.2)–(VII.7) uses opposite signature and reversed stress convention. Recomputing with $b_H^2=x^2+a_H^2$ gives $X=-a_H^2/b_H^4$, $Y=-2X$, $R=0$; the negative crossing is multiplied in $D$ by $1+2\beta X\to1$, failing residual NEC at infinity. [2] pp. 3–4 (5) instead uses a static spherical area coordinate.
* [3] p. 5 (16)–(20) matches the translated AdS profile with **minus** their profile multiplying $ds^2$; it uses nonminimal Einstein–scalar equations. [10] pp. 1–2 (2.1)–(2.4), (3.1)–(3.2) uses twice the second null coordinate. In four dimensions $\partial_{r_w}=U\partial_\chi$, $A_{w,r_w}=-U t_D$; on $2\chi h''$ the radial operator gives $(2-6)Z_D t_D h''$, not their homogeneous equation.
* [6] pp. 2–3 Condition 1 concerns **self-consistency**, ordinary plus induced stress and well-below-Planck curvature, not a prescribed local law with an arbitrary finite gravity term counted as matter. [7] §2 pp. 9–11 after (2.9), (2.10)–(2.13) retains perturbative branches even after order reduction. These profiles blow up in characteristic curvature in the fixed-ratio zero-coefficient limit. This is neither a regular perturbation result, a propulsion claim, a shortcut, nor pipeline validation. Keep P05 separate.
* **S11b/b.1–3:** I inspected the scans [13] p. 3730 §§V–VI (non-Taylor exclusion under perturbative constraints; vacuum $R^2$ argument cautions about matter), [14] p. 3314 (26)–(29) (flat vacuum linearization, not a general stability theorem), [15] p. 1958 (33)–(38) (shifted $\Lambda$, not a new zero-$\Lambda$ branch). In [7] pp. 15–16 (3.12)–(3.14), inserting the perturbation leaves a minus before the first-order inverse-sixth-power term, versus the plus printed in (3.14); published version unchecked, no R20 sign rests on it. [11] pp. 2–3 (3), (5)–(10) assumes positive action derivative and an FLRW fluid in the other signature; the sum of the matter and derivative terms does not imply both signs separately. [12] p. 11 (2.27)–(2.28) continues across the four-sphere equator to **closed** cosh, not a spacelike normal.
* **S11a/a.1 open, unchecked:** direct publisher PDF requests for [17]–[20] returned 403, DOI records and search leads did not provide usable equations. Do not infer historical agreement or novelty. A publication comparison would need the originals, not these access records.

**Local editorial recheck.** R20M2/P4, R20v2M2/P2, R20v3M2/P3, R20v5M1, S10e: v6 §§1, 3.2, 5–6 now use $\xi_{\rm int}$ rather than the throat $u$, separate planar $z_P$, wave $z$, wave time and $\tau_F$, affine tangent and spectral values, translated parameters and test vector. The translated vector is null, but $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$. Table bars, factors and named roots are intelligible. Spacelike simple direction or nonzero nilpotent block excludes FRW, not the sign of an eigenvalue. One local template, key and numbered references pass; series-wide formatting is not certified. S10.1–10 respectively: §§3, 6, 6, 7, 7–8, 2–3, 3–4, 6, 6, 6 above/below. No supersession label closes a gate.

## 7. Formal and historical boundary

**R1, R20v3M4, R20v4M2/P4, R20v5P3, S12a–c, R8.** I compared read-only `proof_status` locks, root source and verifications with the **public raw files** at [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All nine projects below have intact challenges, matching stored `Main` bytes and both accepted exit-zero records. I compared raw SHA-256s with the input maps and sums, and Git blob IDs with the recursive public tree; seven inputs per project except the bag's twelve including its five lemma files. For the four main directories the tree IDs also match [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs). This is availability and record matching, **not replay**.

| Project | Challenge / Main SHA-256 prefixes | Proved attempt → plain/paranoid | What I checked |
|---|---|---|---|
| anec-m2gh-wedge | `2387a736db02` / `4e6f1ddd360e` | 198 → 164/184 | Challenge 270; Main 1149, 1387, 1623, 1724, 2050, 2265, 2352–2461: swapped slice density `pO` at negated coefficients, WEC including equality |
| anec-corner-nec-gh | `14219635c5a5` / `9a5b4b525536` | 200 → 166/185 | 269; Main 1592, 2013, 2351–57, 3352, 3511, 3714, 3771, 3833, 3918: `Pw` derivative step minus one; overlap, pulled NEC only |
| anec-m2gh-wec-gap | `ce41afa25f19` / `ca9d8488a2b1` | 201 → 170/171 | 272; Main 2049, 2078–98: horospheric WEC, $a_0^{-2}=5/[2(-\alpha-\beta)]$, $\omega_0^2=1/(\beta-\alpha)$ |
| anec-m2gh-dswave | `085230d891ef` / `cf13a5464fc9` | 207 → 176/186 | 273; Main 2401–07, 3615–18, 3852–62, 4249, 4285, 4446–88: `LD` multiplies flat metric, equals $-\rho_D/Z_D$; same axis and total in both negations |
| anec-corner-plane | `c717e3d1bd9f` / `de462ccf8081` | 269 → 234/248 | 22ff: inequalities, endpoint integrability |
| anec-corner-sym | `8494967d9f35` / `b54369e34292` | 287 → 250/257 | 17ff: trapping and inequalities |
| anec-corner-interface | `1e60b94cd01c` / `c19098185750` | 296 → 266/267 | 58ff: conditional identities and cubic sign with bounded remainder, not a finite-order assumption at a flat join |
| anec-wgh-full | `7076a5525346` / `af321310a20b` | 180 → 139/140 | 271ff: NEC, arbitrary positive ceiling plus Cauchy time, not DEC or derivatives |
| anec-wedge-bag | `ec84440db22f` / `b39da0791dcf` | 216 → 188/190 | 270ff: all nonzero null initial data, not a Cauchy-time root |

First 221 challenge lines coincide across the four main projects: 19–64 match (1), 103–134 give an all-real affine axis, nonzero tangent and exclusion of absolutely continuous future timelike connections, 158–191 smooth Lorentz metric, timelike coordinate differential, conservation, all components and **integrable total** before the inequality, 199–221 the residual NEC law and one smooth conformal pullback, no surjectivity. WEC versions 225–237 test every causal vector. The two bounded-time implications for locally AC future causal curves are at 247–265 (corner 242–260). The proof holes in statements are not `Main` proofs. No amplitudes in those four roots; no certification of the full extensions, sheet count, DEC/SEC, split signs or model of matter. The corner auxiliaries do not settle general negative-$\beta$ WEC.

I found `Challenge` against `Main`, one matching target, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext` permitted. Reported plain checkers: `nanoda`, `lean-default`; paranoid also `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Lean `v4.35.0`, Mathlib input tag `v4.35.0`, resolved revision, Lake request and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Compared the [upstream toolchain and manifest](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679): transitive pins agree (`plausible dfa4f381`, `LeanSearchClient d6b4c7be`, `importGraph a41f0e9a`, `proofwidgets df72b022`, `aesop 4a174c49`, `Qq dce0ad79`, `batteries 66e46918`, `Cli c24fe607`). The [archive limitations](../proofs.md#what-the-archive-establishes) `75d5b37ce8ae` distinguish export HEAD from historical packages. Independent clean replay, actual versions and contents and reconciliation of the manifest warning remain open.

The recorded creation, proved attempt and plain finish order is wedge → corner → G3 → shifted; paranoid finishes G3 → wedge → corner → shifted. Comparing [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) with [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs), only receipts changed in those three non-Friedmann directories; G3 was unchanged. The ancillary tests absent at 7e939fc are public at ac59461. Earlier drafts, attempts and build sequence are internal-only where retained, otherwise unavailable, not publicly replayable.

[Manuscript history](https://github.com/benbromhead/alcubierre_metric/commits/e0714ad1301925b98e731e61104ae0c256fc931a/research/papers/cauchy-chart-counterexamples.md): I hashed public v2–5, including the original checkout's v5, and recovered v1 from v2 with the inert text deltas of [011 lines 96–118](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L96) `ce2380317a57`. Recovery is not an authenticated contemporary lock. Earlier objections were checked as objections, not inherited findings.

| Version / commit prefix | Draft SHA-256 prefix | Prior correctness / physics digests |
|---|---|---|
| 1 recovered | `becb7dc8d90a` | `81fc5bf7e923` / `072ca015155a` |
| 2 `73387c7` | `8d43cbdf2bfc` | `aa04dc490927` / `e8750fcd35f5` |
| 3 `a1d557c` | `31ceb7f62550` | [5](cauchy-chart-counterexamples.review5.md) `b8c73adef09d` / [6](cauchy-chart-counterexamples.review6.md) `5af7e2dc8f4b` |
| 4 `c1b15f5` | `94d748ebf8d8` | [7](cauchy-chart-counterexamples.review7.md) `e1f7b3bd59b4` / [8](cauchy-chart-counterexamples.review8.md) `f3619a045167` |
| 5 `e0714ad` | `1593bded85df` | [9](cauchy-chart-counterexamples.review9.md) `515d5da8cfb3` / [10](cauchy-chart-counterexamples.review10.md) `428f552d12f6` |

**R20v6P2 · open release objection.** This supplies only the physics role on v6. Require independent correctness on the same bytes and reconciliation including the non-root additions; rebind after any change. Do not transfer earlier pair approvals, claim a publicly reproducible discovery chain or submit without the human QFT-on-curved-spacetime review. **R20v6P1** above is optional and does not change the roots.

## 8. Independent runnable calculations (not Lean)

I ran each block in a separate empty namespace in isolated Python eval, CPython 3.12.3, standard library only. To reproduce each, run `python3 -I -S -` with the block on standard input. The inputs are formulas and rational constants below, not source files, previous scripts or a symbolic engine. Observed output follows each block.

### 8.1. Mixed curvature to affine integrals

Start from the Ricci and Hessian entries derived in §§2–3 of v6, not its stress polynomial or integrated subtraction. Use a triple for $I$, the raised normal dyad of squared covector norm given by the first argument of `law`, and the mutually annihilating nilpotent dyad. In (2) take $\mu=1$, $A=8$; `r0,r1,r2` keep $S$ fixed when differentiating $6S(1-Z)/Z^2$, then apply $S_w=-2S$. The output is $32\mathcal N[G-AH^{(1)}/6]$, constant then linear coefficient in formal $S$. Degree at most three in $w$ follows by clearing $Z^4$; after dividing by $S$ the result is affine in $S$, so interpolation is exact.

For (12) set $b_D=1$ by choice of length unit. For mixed coefficients `c` the affine integrand is $Z_D(c_1 h'^2+c_2 t_Dh'')$. The compact boundary term vanishes; $\partial_\chi(Z_D c_2 t_D)=(2Z_D-1)c_2+2Z_D(Z_D-1)\partial_{Z_D}c_2$. Here $c_2$ is affine at most, so the centered difference is exact. Output rows three through six give ascending coefficients in $z_h$ after removing $h'^2$ for $G,H^{(1)},H^{(3)},Q_{\rm vac}/\beta$. This checks the field kernel independently of the residual and also gives the sum by (17). Final component assertions test two tunings and two AdS jets (including overlap); these finite checks alone are not global sign proofs.

```python
from fractions import Fraction as F
from math import factorial as fac
# Mixed components as (identity, spatial rank one, null dyad).
def lin(*pairs):return tuple(sum(c*t[j] for c,t in pairs) for j in range(3))
def law(Z,M,J):
    I=(1,0,0); m,l,n=M
    sq=(m*m,l*(2*m+Z*l),2*m*n)
    def tr(A):return 4*A[0]+Z*A[1]
    R=tr(M)
    G=lin((1,M),(-R/2,I))
    h1=lin((2,J),(-2*R,M),(R*R/2-2*tr(J),I))
    h3=lin((1,sq),(-2*R/3,M),(R*R/4-tr(sq)/2,I))
    return G,h1,h3
def co(f):
    vals=[f(F(i)) for i in range(4)]; a,b,c,d=vals
    t=(d-3*c+3*b-a)/6; q=(c-2*b+a)/2-3*t
    return ','.join(map(str,[a,b-a-q-t,q,t]))
def neck(w,S):
    Z=w+F(3,2); m=S*(2-Z)/Z**2
    r0,r1,r2=[6*S*(-1)**j*fac(j)*((j+1)/Z**(2+j)-1/Z**(1+j)) for j in range(3)]
    rw=r1-2*r0; rww=r2-4*r1+4*r0
    j0=(1-S)*rw/Z; jx=(1-S)*rww+S*rw
    G,H,C=law(F(1),(m,-3*S/Z-m,0),(j0,jx-j0,0))
    return 4*Z**4*(G[1]-F(4,3)*H[1])/S
print(co(lambda w:2*neck(w,1)-neck(w,2)))
print(co(lambda w:neck(w,2)-neck(w,1)))
# Shifted: b_D=1. Third component multiplies t_D h'' ds^2.
def wave(Z):
    G,H,C=law(Z,(3-2*Z,2,2),(12*Z*(Z-1),36-48*Z,-12*Z))
    return G,H,C,lin((-F(1,6),H),(-1,C))
for i in range(4):
    def ker(Z):
        c=wave(Z)[i]; slope=(wave(Z+1)[i][2]-wave(Z-1)[i][2])/2
        return Z*c[1]-(2*Z-1)*c[2]-2*Z*(Z-1)*slope
    print(co(lambda z:ker(1+z)))
for a in [F(0),F(1,12)]:
    b=(1-4*a)/2
    for Z in map(F,range(1,6)):
        G,H,C,V=wave(Z)
        assert lin((1,G),(a/6,H),(b,C))==(-(b-3*a)*Z**2+6*a*Z-3*(4*a+b),4*(b-3*a)*Z+12*a,0)
# AdS: null basis h'' ds^2. H1 unused.
for U,j,d in [(F(3),F(1,5),F(-2,3)),(F(2),F(0),F(-1,2))]:
    b=F(-2); G,_,C=law(U**2,(U*j-3*d*d,2*j/U,2/U),(0,0,0))
    assert lin((1,G),(b,C))[1:]==((2+4*b*d*d)*j/U,(2+4*b*d*d)/U-4*b*j)
print('component checks passed')
```

```text
-77,1586,1236,248
96,-1824,-1664,-384
0,-2,0,0
0,-24,-72,0
4,12,4,0
-4,-8,8,0
component checks passed
```

### 8.2. Independent bounds for the journal, not a midpoint rule

On the positive half set $x_p=s/\sqrt{1-s^2}$ so $h=e^{-1-x_p^2}$ and $h'^2ds=4x_p^2(1+x_p^2)^{3/2}h^2dx_p$. Bound the increasing algebraic multiplier and decreasing height separately on each cell of $[0,5]$. Beyond five, the mass is at most $8\int_5^\infty x_p^5e^{-2-2x_p^2}dx_p=1301e^{-52}<4\cdot10^{-20}$ and each multiplier has absolute value at most one. One unit in each unscaled sum allows $5/(16384\cdot10^{15})$ after integration, more than this tail. In the code only, `S` is an integer scale, not throat $S$. The exponential inputs are exact terminating decimals (dyadic grid squared or scaled integers); `Decimal.exp` rounds to nearest at precision 50, and the extra unit on either side dominates rounding since arguments are between −26 and 1. Other operations are directed integer bounds; `hyp` encloses sinh and cosh via a positive exponential and reciprocal, including arguments crossing zero. Normalization allows either sign. No journal code was run.

```python
from math import isqrt
from decimal import Decimal as Dec, getcontext
getcontext().prec=50
S,N=10**15,16384
def up(a,b): return -((-a)//b)
def expint(x):
    t=int(x.exp()*S)
    return (t-1,t+2)
def mul(a,b):
    p=[i*j for i in a for j in b]
    return min(p)//S,up(max(p),S)
def square(a):
    l,u=a
    return (0 if l<=0<=u else min(l*l,u*u)//S,up(max(l*l,u*u),S))
def endpoint(i):
    m=5*i; d=N*N+m*m
    h=expint(-Dec(d)/(N*N))
    t=isqrt((4*m*m*S)**2*d**3)//N**5
    return (t,t+1),h
def hyp(l,u):
    a=expint(Dec(l)/S)[0]; b=expint(Dec(u)/S)[1]
    return ((a-up(S*S,a))//2,up(b-S*S//b,2)),((a+S*S//b)//2,up(b+up(S*S,a),2))
lo=-157*S//1000; hi=-156*S//1000
L=[-1]*7; U=[1]*7
p,h=endpoint(0)
for i in range(1,N+1):
    q,g=endpoint(i); H=g[0],h[1]
    W=mul((p[0],q[1]),square(H))
    a,b=hyp(lo+H[0],hi+H[1]); z=square(a)
    data=[(S,S),H]+[mul(*hyp(c+H[0],c+H[1])) for c in (lo,hi)]+[z,square(z),mul(mul(z,a),b)]
    for j,v in enumerate(data):
        l,u=mul(W,v); L[j]+=l; U[j]+=u
    p,h=q,g
for j in range(7):
    den=(L[0],U[0])
    pairs=[(5*t,S*N) for t in (L[0],U[0])] if j==0 else [(t,d) for t in (L[j],U[j]) for d in den]
    print(min(t*10**9//d for t,d in pairs),max(up(t*10**9,d) for t,d in pairs))
```

In **billionths**, lower and upper bounds for half mass, mean height, the two centering tests at $-0.157,-0.156$, then $B_h,C_h,D_3$ over the whole bracket:

```text
204549652 205037667
155951814 156762280
-639182 -369005
377480 647435
8013372 8216527
138553 143631
213766 244420
```

## References

Numbers [1]–[10] match the [v6 list](cauchy-chart-counterexamples.md#references); exact passages and limits are in §§2 and 6. [17]–[20] are access records only.

1. [Grisa–Pujolàs, Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3#page=9).
2. [Mehdizadeh, Ziaie and Lobo, trace-anomaly wormholes](https://arxiv.org/pdf/2509.04049v2#page=3).
3. [Ayón-Beato–Hassaïne, AdS waves](https://arxiv.org/pdf/hep-th/0612068v1#page=5).
4. [Urban–Olum, ANEC violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2#page=7).
5. [Carlson et al., Future singularities](https://arxiv.org/pdf/1607.01699v5#page=12).
6. [Graham–Olum, Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
7. [Parker–Simon, reduction of order](https://arxiv.org/pdf/gr-qc/9211002v1#page=10).
8. [Bachelot, Hawking wormhole](https://arxiv.org/pdf/1601.03682v3#page=30).
9. [Pinamonti, conformal scalar field and Wick products](https://arxiv.org/pdf/0806.0803v2#page=6).
10. [Chamblin–Gibbons, Supergravity on the Brane](https://arxiv.org/pdf/hep-th/9909130v3#page=2).
11. [Santos et al., energy conditions in metric modified gravity](https://arxiv.org/pdf/0708.0411#page=2).
12. [Hawking–Hertog–Reall, Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232#page=7).
13. [Simon 1990, p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11).
14. [Simon 1991, p. 3314](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7).
15. [Simon 1992, p. 1958](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6).
16. [Visser, Scale anomalies imply violation of the averaged null energy condition](https://arxiv.org/pdf/gr-qc/9409043#page=2).
17. [Fischetti–Hartle–Hu 1979](https://doi.org/10.1103/PhysRevD.20.1757).
18. [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271).
19. [Anderson 1984](https://doi.org/10.1103/PhysRevD.29.615).
20. [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X).
