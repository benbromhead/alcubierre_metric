# A07d v6 · independent correctness review

<!-- review: correctness af2794c6f618e511400d61b9ec106abbe3fa86b62cf346271c3b837e20e74f60 -->

## Abstract and decision

**Agent verdict: support the scalar theorem and the stated analytical bounds; minor clarification, hold submission.** I reviewed [v6](closed-frw-rigidity.md), 76,474 bytes, SHA-256 `af2794c6f618e511400d61b9ec106abbe3fa86b62cf346271c3b837e20e74f60`, as correctness referee (RoundCorrectVI, GPT-6.3 Astra). This is not peer review. I found no counterexample with the actual two end conditions, pointwise sign and strict bracket. On a smooth whole cosmic axis with full unit round slices, height at most π, no added radiation, negative first and positive second coefficient, the WEC and amplitude arguments include their respective ratio endpoints $17/6$ and $51/2$ (amplitude at most $9/11$). One unshifted vector at $h\ell_P=10^{-3}$ gives $A=1.91\times10^{-7}$ rounded, zero relative rates and $F>0.99999995$, with **zero**, not negative, geometric average. Changing the split can defeat the original sign comparison even at small amplitude and slow variation. The threshold reversal works. The later inflection results are **outside v6 and both receipts**.

| Symbol | Meaning in this report |
|---|---|
| $t,\eta,v,u,z,j,h$ | Cosmic and conformal times, inverse radius, three conformal jets, cosine scale |
| $H,X,Y,U$ | Expansion, $H^2+v^2,\dot H-v^2,Y+2X$ on the round metric |
| $T,W,\Xi,r,Q,B$ | Tangent, defect and auxiliaries of v6 (1) |
| $b,C,\chi,s,Q_s,B_s$ | $-\alpha,2\beta+4\alpha,\beta/b$ for $b>0$, constant shift, bracket and primitive of (6) |
| $G,T^Q,D,K,N,J$ | Einstein tensor, local model, residual, added model radiation constant, residual null sum, future affine momentum; subscript $K$ denotes changed split |
| $f,F,A,D_i(L),S_X,y$ | $1-2\alpha U,f-2\beta X$, §3 amplitude, two comoving relative rates, supremum of $X$, $\beta h^2$ |
| $\varepsilon,\xi,m,P_c,L_c,\phi,V$ | §4.1 deformation, squared cosine, $1+\varepsilon\xi^2$, threshold quotient, divided difference, canonical residual field and potential |
| $\zeta,\tau,d,w,\mathcal L$ | $\sin\eta,\zeta^2$, dimensionless transfer slack, $d+P_c(1)-P_c(1-\tau)$, $L_c(1-\tau)$ |

Reference numbers below are those of [v6 §6](closed-frw-rigidity.md#6-primary-comparisons); (1)–(7) refer to v6. Links to journals identify analytical evidence, not external publications.

## 1. Findings and requests

* **R16v6M1 — distinguish the two strict tests at §4, after the cosine table.** Attach “under the unshifted strict test $C\Xi<3$” to $\min F>1/2$. It is correct for this reading. “Under the strict hypotheses” is unsafe after introducing the equally strict $Q_s>0$ test. At $b/\beta=9/31$, $y=3/5$, $s=1/2$, even clause 5 has product $57/62<1$ and $Q_s\ge5/62$, yet $F=77/155<1/2$. This is already distinguished in [Track A §4.3](frw-anec-classification.md#L616). The endpoint $F=43/95$ of v6 §4.2 is another check. Do not change the fraction bounds.
* **R16v6M2 — name the symmetry at §4.2, last sentence before “Normalization matters.”** Require **full de Sitter isometry invariance** of the stress difference. Point isotropy under the Lorentz group then forces a multiple of the metric, so trace zero suffices. The immediately preceding spatial homogeneity and isotropy do not: restriction of §4.3's frequency-one excitation to a cosine background gives a smooth spatially invariant, conserved, traceless, nonzero radiation difference. This countertest is about stress on a fixed metric, not a self-consistent new solution.

The two requests concern possible readings, not failures of the proofs. I would keep the scalar record as a technical companion and not import the new journal results into a theorem statement.

| Earlier request | Disposition on v6 |
|---|---|
| R16v5M1 | Addressed. The §4.1 scale paragraph now explicitly imposes the small products even on the average-only row. At $h\ell_P=1$ the zero pair has $A=0$ but $D_2(\ell_P)>16$. |
| R16v5M2 | Addressed for the retrieved editions: expanded tensor versus sign of the displayed inverse-metric variation separated in §6 [12,15]. Authoritative editions still unchecked. |
| R16v5M3 | Addressed. The abstract permits the zero scalar and interprets the contraction only in the positive metric specialization. |
| R16v5P1 | Addressed. Explicit finite adjustment, occupation, negative multiplier and Planck cost in §4.3; no controlled stellar application. |
| R16v5P2 | Addressed. §6 [11] separates introductory scalar wording from spin-one weights. §4.1 limits the vector control to algebra; no transport/subtraction construction. |
| R16v5P3 | Addressed. Warning quoted verbatim; distinct manifest digests checked. Historical explanation properly conditional. |
| R16v5E1 | Strict averaged and full-strip zero-$b$ weak arguments in §3 pass. Stronger end-sequence and other weak cases checked separately in §3 below. |
| R16v5E2 | Support the high-ratio averaged construction only, not a pointwise NEC threshold (§3 below). |
| R16v5E3 | Signed root at equality passes, including the shared limiting field value (§4 below). |
| R16v5E4 | Nonunit constraint discrepancy confirmed against the scan; not an editorial emendation (§6). |
| R16v5E5 | Convex reversing branch and singular monotone limit supported on the field ranges, not in v6 (§5). |
| R16v5E6 | Quadratic clock test confirmed for the printed bracket, not a stability argument (§6). |
| R16v5E7 | Small-slack inflections supported; also checked the later all-slack argument separately (§5). |

## 2. Calibration, reduction and endpoint attacks

**R16f, A07d.1.** Interior differentiability of the third jet suffices. In $Q'-XY$ the coefficient of $z$ cancels; substituting $u=W-vT$ leaves $-W^2\Xi/3$. With $(vW)'=W^2-Y$, the remainder in $B'-N$ is $2W^2(1-C\Xi/3)-4\alpha Y^2$. The compact mean value theorem and both limits force $B$ identically zero, without integrating a potentially discontinuous fourth derivative. Strictness forces $W=0$; $W'-TW=z+v$ handles zeros and $\alpha=0$. Only cosine, not $v$, is divided out. The two interior-end implications each use their own extra limit. At weak equality a nonzero patch would give $C\Xi=3$, $\alpha r=0$ and $C(u^2-uvT+v^2T^2+3v^2)=3$. Away from $vT=0$ this gives $v\propto\sin^3\eta/\cos^2\eta$, hence $\Xi\propto T^4(T^2+3)$, impossible. The patch exists if needed since $W\ne0$ precludes an interval of zeros of $v$. This extension is analytical.

**R16P1, S12b.** In a comoving orthonormal frame the radial sectional entry is $R_{0i0i}=-(\dot H+H^2)$ and the spatial one $R_{ijij}=X$ for distinct spatial indices, by the time connection and intrinsic unit-sphere curvature. Thus mixed Ricci entries are $E=3(X+Y)$ and $L_s=3X+Y$; mixed Hessian entries are $-\ddot R,-H\dot R$. Take minus the temporal mixed entry for density and spatial minus temporal for the normalized null sum. For the first tensor this gives $-6H\dot R-R^2/2+2RE$ and $2(\ddot R-H\dot R+2RY)$; for the third, $(3L_s^2-E^2)/2+2RE/3-R^2/4=-3X^2$ and $(L_s-E)(L_s+E-2R/3)=4XY$. Adding with **positive** weights $\alpha/6,\beta$ to Einstein gives (4). In particular $r=v^2U'=v\dot U$ and $r'=\ddot U-H\dot U$; $\dot X=2HY$ gives $\dot\rho_D=-3HN$ even at a turn. I inspected the metric recipe (connection, off-diagonal Ricci and Hessian, all three pressures and chain rule); I did not run supplied code. §8 is an independent frame calculation.

**R16e, R16P3, v4M2.** Differentiating the shift with $vW'=vTW-Y$ supplies the cross term $-8bsvWTY$ of (6). For regular ends bounded $u$ gives $v=O(\text{distance})$, so $vT,W$ stay bounded; both the shift and $r=v(\dot Y+4HY)$ vanish. Finite $S_X$ plus infinite null or cosmic tails gives zero profile limits, not regularity: near a pole, $v=\delta+\delta^3\sin(\delta^{-2})/10$ in pole distance $\delta$ has bounded first derivative but $Y=0.4\delta^{-2}\sin(\delta^{-2})+O(1)$. No NEC there. The two-point Lipschitz bound on $\arcsin(v/m_0)$ for $m_0>\sqrt{S_X}$ passes to the limit, giving $v^2(1+T^2)\le S_X$ and $\Xi\le6S_X$, not $6X$ pointwise. A global maximizing turn requires two half-widths at least $\pi/2$ and equality of both angle cones.

A countertest to **mixing** the end data: take $v=1$, $b=1/10$, $\beta=13/40$, $C=1/4$, $s=1$, $|T|<3$. Then $N=11/10$, $Q_1=7/10+3T^2/20$ and $B=T(9-T^2)/6$ vanishes at both ends. But $B_1=B+2T^3/5$ tends to $\pm54/5$. The profile is not a cosine. $F=11/20$, $A=\max(6b,2\beta)=13/20$, both rates vanish, and the NEC/WEC/DEC/SEC strings of §4 are 1111, 1111, 1110 for $G,T^Q,D$ respectively. The finite static cut has minimizing arcs but incomplete ends; its complete product extension loses achronality. Thus even passing the joint diagnostic cannot replace the shifted end condition.

**§§3.1–3.2.** On the stated whole axis, $\ddot U-H\dot U=\ddot Y+3H\dot Y+4(\dot H-H^2)Y$. Solving NEC for the first two terms produces $-6Y^2$, not $-4Y^2$. With bounded $X$ this bounds the forcing above. Two unit means separated by at least one time unit give a derivative anchor via MVT; integrating with $a^3$ over at most three units costs at most $e^{9\sqrt{S_X}}$ in fixed units. Reversal preserves the sign premise, bounding the opposite derivative too. This is boundedness, not slowness. The $U$ barrier follows by orienting a large $|H|$ toward contraction. Under $F\ge\delta$, $C>0$, excess $CX>1-\delta$ persists in expansion by $2bY\ge CX-1+\delta$, including a stationary start, and eventually forces Riccati blowup.

The density-only step does not borrow NEC. For $X\ge X_0>1/\beta$, $Y\ge0$, the three coefficients in $Y^2+2XY+\mu X^2$ dominate those of $\min(1/2,\mu/4)U^2$. Thus $H=0$ is impossible there and in expansion $\dot U\gtrsim U^{3/2}$; $\dot Y>0$ on the exit face $Y=0$. Hence $Y<0$ above the ceiling. From every such high point contraction leads to a turn no lower, since otherwise nondecreasing $v$ contradicts finite height. The nonnegative sine kernel gives $v\ge v_0\cos(\text{distance})$ on both sides until the specified $d_*$; this excludes a first threshold exit and a cosmic end there. The closed set of turns with $X\ge X_0$ is compact in the interior and bounds **all** higher values. Angle equality would force negative cosine density. Thus $\beta S_X\le1$; NEC is still needed for the pointwise calibration.

At other attained maxima $Y=0$; escaping penalized maxima have $v\to0$, $H^2\to S_X>0$, $2HY\to0$. Thus in fact $A\ge\max(12b,3\beta)S_X$. Below $41/16$ use (5) when $C>0$; at and above it the half-shift product factor $4-17/(2\chi)$ reaches 1 and $11/3$ at the two advertised endpoints. The interior $bv^2/2$ is essential there. $A\le3/4$ works for every positive ratio. For $0<C/b\le9/8$ completion in $vT$ gives the printed $k_*$, strictly above $2C/b-2s$, leaving positive $v^2$ slack; the two floors agree at $5/14$. The limiting $11/9$ is for one algebraic estimate, not a dynamical obstruction. The comparison map uses the right $k/a^2$ substitution, two flat affine tails and global sign for flat monotonicity, unlike the conditional signs of A09b I. I did not re-prove the sibling classifications.

## 3. Averaging, not pointwise NEC

**E1, [A07j.8–9a](../../logs/20261229T060002Z.md#averaging-the-shifted-identity).** For fixed $s$ integrate on compact subintervals; an independent-endpoint nonnegative liminf rules out a fixed positive interior cost. At $b=0$, weak bracket, each nonzero component of $W$ gives a bounded strictly monotone $v/\cos\eta$. At each pole it reaches there must be a sequence $W\to0$ by nonintegrability of the secant; at interior component boundaries within the strip $W=0$. Thus the full-strip endpoint ratios both equal $1/\sqrt{2C}$. An interior **strip** end is different. In the journal's short-strip example the transformed regular-singular equation has linearization $-1/2$, and the integral operator has Lipschitz constant below $2/4$ in the indicated even holomorphic ball. The decreasing branch stays uniformly away from zero in its **right-hand side** after leaving the center while the profile remains positive, so the $1/(1-x^2)$ factor forces a transverse zero before one. Reflection gives two simple ends. With $\Xi=6$, $C=1/2$ the residual average is zero, the geometric one strictly negative, and $N(0)=-2$. The full sphere is complete with minimizing arcs; this defeats weak averaging on a cut, not pointwise rigidity. Here $X\to6$, $Y\to0$, $X+Y<6$ by the differentiated constraint, giving $A=9/2$, $\inf F=-2$ as limits; the central expansion $Y=2-6\eta^2/5+O(\eta^4)$ and $Y\le4$ give $D_2(\sqrt\beta)\ge3/20$.

Outside v6, for $b>0$ zero cost imposes $W'=(1-s)TW$. Nonzero $W$ forces $Q_s\equiv0$; continuation in $T$ preserves that identity, not positivity. Expanding at zero with continued $v(0)=a_*, W(0)=w_*\ne0$, the linear coefficient is $8(bs-C/3)a_*w_*$. For $a_*\ne0$ its vanishing leaves cubic $-20bs^2a_*w_*/3$, impossible since $s=0$ would give $C=0$. Otherwise $Cw_*^2=3$; quadratic cancellation requires $18bs=C(3-s)$ and leaves quartic $-Cw_*^2s(51-7s)/54<0$. Also, with bounded $X$ and infinite cosmic tails, failure of any sequence $r\to0$ at one end would give fixed sign and lower magnitude there. Integrating $U'=r/v^2$ forces $|U|\gtrsim1/\delta$ and then one-signed $|v''|\gtrsim1/\delta^2$, contradicting bounded $u$. Independent sequences therefore suffice for the averaged contradiction, not full primitive limits without more hypotheses.

**E2, [A07j.10–10d](../../logs/20261229T060002Z.md#a-sharp-boundary-for-the-averaged-premise).** For $C\ge9b/8$, $b>0$, write $M_*=2C-b/2$. Either $A\le\max(12b,3\beta)/M_*$ or $F\ge1-C/M_*$ bounds $M_*S_X$ by one without the pointwise bootstrap. In $r_*=\operatorname{artanh}\zeta$ the perturbation of the cosine multiplier with derivative $\tau_* Z$ gives $W=h\tau_* Z$ and $Y/(h^2\tau_*)$ tending to $\tanh r_* Z-Z'$. Setting $Z=\sqrt{\cosh r_*}\,\psi$ and integrating the cross term gives quotient $1/4+\int[(\psi')^2+\operatorname{sech}^2r_*\,\psi^2/4]/\int\psi^2$. Translation and dilation attain the infimum only in the limit. Thus the limiting signed cost can be negative for $h^2>1/M_*$ arbitrarily close. For the specified bump the Gaussian substitution gives derivative numerator at most $55/16$, mass at least $5/8$ after normalization, hence quotient below $.306<20/27$ after dilation. At ratio 32, $\beta h^2=.27$, limiting $A=.81$, $F=.49375$. These are limiting constants, not a finite-amplitude numerical certificate.

The second disjoint pulse must be widened, then amplified to dominate both global derivative norms relative to its height, then translated far enough for its weighted cost to be negligible, **before** taking the perturbation small. This works for finitely many lengths; exact cosine tails preserve completeness, achronality and the end terms. At the first pulse's falling exponential edge $Y>0$ and $\ddot Y/Y\to+\infty$, dominating lower derivatives, so $N<0$ nearby. The total and original model have negative integrals and the residual fails pointwise NEC: all three fail all four global signs. No transfer of this sharpness to pointwise NEC.

## 4. Changed split, scales and extensions

**v4M1, v4E1, E3.** Future $l^t=Jv$ gives the single factor $J$ in $\int D_{ll}d\lambda=J\int N\,d\eta$. The moment $\int\cos^8\eta\sin^2\eta\,d\eta=7\pi/256$ over the full strip gives total $-7\pi J\varepsilon^2 h^2/8$. At zero coefficients $|K|h^2=2\varepsilon^2$ adds at least $\pi J\varepsilon^2h^2$ but loses central NEC. At nonzero coefficients the §4.1 polynomial for $\bar U_\xi$ follows by cancellation of the quadratic terms. Applying $(v^2U')'$ yields $Z_c(1)=-48(1+\varepsilon)^2$. The product estimates give $m(M_c)_\xi-4m_\xi M_c>5.98-.008(5.01)>0$ throughout the small box. Thus the NEC threshold is exactly $6\varepsilon P_c(1)$ in $|K|h^2$, not a sampled maximum. At $h\ell_P=\varepsilon=.001$ the vector threshold is about $5982.034522G_N$, below $6000G_N$. In the specified strict cases and at equality, $\rho_{D_K}>2.99h^2$, $0\le N_K<.05h^2$ imply DEC, not SEC at infinity. For arbitrary larger transfers DEC survives addition of positive radiation, but that last upper bound does not.

At equality $w=\tau\mathcal L$ with $\mathcal L>0$ analytic through both boundaries. The **signed** speed gives $\phi_\xi=-m\sqrt{2\varepsilon L_c}$, nonzero even at the reversal. Both stress functions depend analytically on $\xi$; inversion yields one analytic potential including the compact range endpoints. The scalar equation extends by continuity at the isolated turn. Strict slack instead gives fixed sign, $\phi_\zeta=m\sqrt{8\varepsilon w}$ for the increasing choice, with analytic inversion also at the two different limiting values. Neither realizes the negative increment. Original-model NEC tested at $\xi\to0,5/6,1$ requires $\beta\ge-2\alpha$, $\alpha\le0$, $\beta(1+\varepsilon)+\alpha(-4+6\varepsilon)\le0$, leaving only zero.

**R2–6, R16P2.** Stresses here include $8\pi G_N$, so divide by that factor for physical density. $G_N=\ell_P^2$ and $\alpha,\beta,K$ have area units. The trace is $\alpha\Box R-\beta E_4/2$. In $G_N/(360\pi)$ units the pairs are $(1,1),(3,11/2),(6,11),(-18,62)$ for real conformal scalar, Majorana, Dirac, vector. The inverse-metric derivative of the curvature-square action per volume is $-H^{(1)}$; a Lorentzian source coefficient $\kappa$ changes $\alpha$ by $-96\pi G_N\kappa$. Thus $+12$ for the vector needs $\kappa=n_v/(1152\pi^2)$ compensation. Uncompensated it loses unshifted sign admission, not the fixed cosine stress. No nonempty list gives $\beta=0$. One vector has lengths $\ell_P/\sqrt{20\pi}$ and $\ell_P\sqrt{31/(180\pi)}$; on the cosine $A=216e$, $F=1-52e$, $f=1+72e$ with $e=(h\ell_P)^2/(360\pi)$. At $.01$ instead of $.001$ the deviations and amplitude grow by 100 but still pass. On the deformation the conformal absolute derivative sums are at most $56.1$ and $296.92$ for $Y/(4\varepsilon h^2)$. Hence $D_1\le58hL$, $D_2\le360(hL)^2$ at both active lengths and $\ell_P$; $A<1.21\times10^{-5}$ and $F\ge.999993$ in the box. For that vector the printed cubic factor of $F_\xi$ increases through one zero, the minimum, above $.99999995$.

On cosines $b/\beta\le9/31$ for admitted unshifted lists. The unshifted strict condition gives $1-y>21/52$; the pole maximum $s(1-s)\le1/4$ instead permits $1-y=33/95$ with $b>0$ and half shift; amplitude alone gives $1-y\ge8/11$. At $y=1$ the respective calibration cutoffs are $b/\beta>3/8$ and $\ge6/17$. At $\beta\Lambda=297/400$ the two vector roots $9/20,11/20$ have constant $F=193/310,167/310$, $A=243/155,297/155$, zero rates and $R G_N\simeq98.50/n,120.39/n$ for $n$ copies. Amplitude excludes both here and every upper root, unlike strict admission.

**Domains.** On full slices the projected null speed is one and finite segments of a strip of height at most π have length equal to distance. No timelike curve can cover it. Longer arcs admit shortcuts. Spatial speed bounds give interior endpoint continuation and Cauchy slices, not completeness of an angular chart. At $J=1$ the cosine affine primitive is $\tan\eta/h^2$: span $2/h^2$ on the symmetric cut, just one infinite end on the half cut. Both extend as proper open images, not proper maps. For full cosmic axis and radius bounded below, norm and spatial momentum bound every geodesic's velocity; finite affine intervals stay in compact time slabs with complete sphere. A first exit along a short normal-neighborhood geodesic then excludes connected same-dimensional $C^2$ extension. This applies to the full cosine, deformation and §4.3. The static cuts extend to complete products losing line achronality. The polynomial extends through both cut ends to an entire conformal cylinder, globally hyperbolic but with shortcuts and finite cosmic and affine tails. Its $R\sim+6\eta^8$ excludes any regular $C^2$ boundary independently of incompleteness.

**Signs.** Global NEC/WEC/DEC/SEC in that order; 0 means failure somewhere, 1 includes saturation. Unspecified state stress and non-imposed signs before rigidity remain unknown. For the cosine at $K=0$, each vacuum density $d_0=3h^2,3\beta h^4,3h^2(1-y)$ respectively has NEC saturated, WEC and DEC iff $d_0\ge0$, SEC iff $d_0\le0$. For radiation increment $w_r$ test $4w_r/3,d_0+w_r,2(d_0+w_r/3),2(w_r-d_0)$, with opposite increments for model and residual. At the zero pair and $K=-12/h^2$, residual SEC on the central cut fails on extension. Positive $K$ is impossible under the other rigidity premises and changed NEC since it would require strictly positive original $N$.

| Profile | $G$ | $T^Q$ | $D$ | $T^Q_K$ | $D_K$ |
|---|---|---|---|---|---|
| One-limit static and extension | 1111 | 1111 | 1111 | same | same |
| No-bracket static and extension | 1111 | 1111 | 1110 | same | same |
| Polynomial cut | 0000 | 0000 | 1001 | same | same |
| Entire polynomial | 0000 | 0000 | 0000 | same | same |
| Deformation, strict or equality, zero pair | 0000 | 1111 | 0000 | 0000 | 1110 |
| Same, nonzero pair | 0000 | 0000 | 0000 | 0000 | 1110 |
| Deformation, average only, zero pair | 0000 | 1111 | 0000 | 0000 | 0000 |
| §4.3 positive increment | 0000 | 0000 | 1111 | 0000 | 1111 |

The static $B$ values $2T,T(1-T^2)/2$ separate the missing limit from the failed bracket. $(A,\min F)=(0,1),(3/4,1/4)$ with zero rates. For the polynomial, $r'=2v^2U_{\eta^2}+4\eta^2(v^2U_{\eta^2})_{\eta^2}$ gives the six linear coefficients $6,18,84,-348,-78,366$ in squared time. Even a common remainder bound $.22\eta^2$ from summing the higher absolute terms suffices: four strict minima, two strict maxima. At one, $r'=560,N=-1582$. On the cut $A=18$, $\inf F>2.996$ unattained, $D_1(L_0)>.239,D_2(L_0)\ge24$; on extension $F$ is unbounded below, $f$ grows positively at both ends, rates undefined. The three local potentials at the stated values are $2,13/8,-25$ by $V=\rho_D-N/2$, not a common source.

## 5. Independent challenge to the later scalar claims — outside v6

**E5, [A09b.11j–k](../../logs/20261229T070002Z.md#a-scalar-that-turns-rather-than-crossing).** Work in the §4.1 small box with fixed geometry. Expanding $\bar U=2+8\varepsilon\xi^3+30\varepsilon^2\xi^4-24\varepsilon^2\xi^5$ bounds its absolute power sum at radius two by $2.065248$. In $d_c$ the coefficients by order in $\varepsilon$ are $1$, $5\xi-3\xi^2$, $10\xi^3-9\xi^4$, $5\xi^5-5\xi^6$. A monomial $a_i\xi^i$ contributes at most $48(46+12i)|a_i|2^i$ to the corresponding $Z_c$ norm. This gives $<2278$ uniformly, not cancellation at a sampled $\varepsilon$. With $\|\bar X\|_2<1.106$ and $\|m^{-1}\|_2\le1/.996$ the error $P_c-(6\xi-5)$ has norm at most $.206331$. Divided differences of powers and their first two derivatives cost at most $2^i$ each on the unit interval. Hence $|\mathcal L-6|,|\mathcal L'|,|\mathcal L''|<.207$, primes here and below in $\tau$. For the reversing branch set $B_r=1+4\varepsilon\tau\xi^2/m+\tau\xi\mathcal L'/\mathcal L$. Then $|B_r-1|<.014$, $|B_r'|<.054$. Differentiation gives

$$V_{\phi\phi}/(2h^2)=m^2[(1+6\varepsilon\xi^2/m-\xi\mathcal L'/(2\mathcal L))B_r-\xi B_r'].$$

This lies strictly between $.9$ and $1.1$; the tail value is 1. For $d>0$, differentiating the field equation at the center instead gives $V_{\phi\phi}/h^2=-(1+\varepsilon)^2[1+4\varepsilon/(1+\varepsilon)+\mathcal L(0)/d]$. It diverges negatively; integrating the positive root at $d\downarrow0$ produces $|\zeta|$, with opposite nonzero one-sided potential slopes. This does not contradict the smooth signed branch.

**E7, [A09b.11l](../../logs/20261230T000002Z.md#where-the-curvature-changes-sign) and [separate .11m–o snapshot, lines 1–71](../../logs/20261230T020002Z.md#two-inflections-for-every-positive-slack).** I get the all-positive-slack result too. Use $j_*=1+5\varepsilon\xi^2$, $B_*=\xi m^2j_*$, $c=\xi m/j_*$, $R_*=w-d+cw'$, $A_*=B_*(d+R_*)$. In $-\ddot\phi-3H\dot\phi$ the simplification is $3j_*-2m-4\xi m_\xi=j_*$. Thus $V_\phi=-h^2\sqrt{8\varepsilon}\,\zeta A_*/\sqrt w$. The sign opposite to curvature is that of

$$\mathcal D=A_*(w-\tau w')+2\tau A_*'w,\qquad \mathcal D'=(3A_*'+2\tau A_*'')w+\tau(A_*'w'-A_*w'').$$

The descending-factorial norm multipliers $1/2,3/4,15/8$ imply $5.896<w'<6.104$, $|w''|<.156$, $|w'''|<.389$. Direct differentiation gives $c_{\xi\xi}=-8\varepsilon\xi(3-5\varepsilon\xi^2)/j_*^3$. Hence $5.87<R_*<6.11$, $|R_*'|<.24$, $|R_*''|<.70$ (upper sum $.024(6.104)+.156+.389$). The potentially tight constant in $|A_*''|$ is $.043(6.11)+2(1.022)(.24)+1.008(.70)=1.45889<1.46$. Using $-A_*'>d+5.62$, the first coefficient is below $-3(d+5.62)+.086d+2.92$, the second below $-5.896(d+5.62)+.156(1.008)(d+6.11)$. Both are negative. For every finite $d>0$ the endpoint signs are positive and negative respectively; hence one simple zero in $\tau$, two in the traversed field, and only the center is a stationary point in the interior. Dividing by $2\tau A_*w$ gives a function with positive $d$ derivative since $d+R_*\ge w$ and $w'/2>.24$. Therefore the zero moves outwards. The uniform large-$d$ limit after division by $d^2$ is $B_*+2\tau B_*'$, strictly decreasing and negative already at $1/3$.

For $m_1=1+\varepsilon$, $L_*=\mathcal L(0)$ and $k_*=V_{\phi\phi}^{\rm rev}(0)/h^2$, $\mathcal D(\tau,0)=-m\tau^2\mathcal L^2 V_{\phi\phi}^{\rm rev}/h^2$ and $\mathcal D_d(0,0)=m_1^3L_*$. Substituting $\tau=\sqrt d\,u_*$ and dividing by $d$ gives a simple positive limiting root $m_1/\sqrt{k_*L_*}$, so $|\zeta_i|\sim\sqrt{m_1}(k_*L_*)^{-1/4}d^{1/4}$. After scaling $\zeta=|\zeta_i|u_*$ in the field integral, the square-root error from dropping $d/\zeta_i^2$ is bounded by $\sqrt d/|\zeta_i|$ uniformly, even at zero. This gives field distance $\sim m_1^2\sqrt{2\varepsilon/k_*}\sqrt d$ and limiting force magnitude $h^2\sqrt{8\varepsilon}\,m_1^3\sqrt{L_*}$. No extension beyond the field interval, stability or state claim. The independent calculation below differentiates the **potential itself**, not the journal's $\mathcal D$.

## 6. Primary texts and source limits

I opened the following full-text locations. The links in [v6's numbered bibliography](closed-frw-rigidity.md#6-primary-comparisons) specify the editions.

* **R16b–d.** [1] p. 11 Cor. 1 and following paragraph require null completeness, geometric convergence, genericity and global hyperbolicity with compact Cauchy surface for eventual visibility. De Sitter lacks genericity. [2] §5.2 Fig. 6 contrasts equal height/width and taller focusing cases. [3] Thm 4.1 gives a hypersurface from geometric convergence, null completeness and a line. [4] Thms 1.2, 3.7, 4.1, A–D and (4.2), pp. 3,13–14 require asymptotic ends, connecting line, global hyperbolicity and positive-$\Lambda$ Einstein assumptions. Vacuum or DEC, trace sign near infinity, null saturation implying vanishing, and falloff give an **open subset containing a Cauchy surface**; maximal vacuum development gives more. Vacuum energy left in matter fails C. [5] Thms 1–2, PDF pp. 8–9, use bounded $C^2$ log rescaling of the connected complete zero-null-curvature background, or a lower bound with both null-complete, and rescaled geometric convergence. [6] (2.5)–(2.6), (5.7)–(5.9) use independent ends and **total** stress, closed saturation versus flat negativity. Neither geometric convergence nor bounded log factor is the residual premise.
* **S11b, R16P2.** [7] (3.2), (3.4)–(3.9) and following paragraph separate state, Euler and box terms and count Majoranas. [8] (2.6)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28) use Dirac counts and both vector conventions, a Euclidean finite term and regular poles selecting their constant $\alpha_{\rm HHR}/2$. The radius squared is $N_{\rm rank}^2G_N/(4\pi)$; trace matching gives $\alpha/\beta=2\alpha_{\rm HHR}$. [9] (2.5)–(2.15) have flat dark energy, half action, opposite third tensor, effective pair $8\pi(-6\alpha_{\rm C},6\beta_{\rm C})$ at unit Newton constant. [10] (27)–(33), (41)–(42) give equal positive scalar weights; Hessian deletion is integrated, not pointwise. [11] (2.13a,b), (4.1)–(4.6b) and following paragraph give the first tensor, negated third, spin-one $12,62$ despite the scalar introduction, separate radiation and rejection of the plus branch by its divergent classical limit.
* **S11b.1–2, v5M2, E4/E6.** [12] v1 p. 7 (2.3)–(2.5), pp. 13–16 (3.6)–(3.14) divide by nonzero speed after (3.8); expanding (3.12) gives minus where (3.14) shows plus. [15] 1990 p. 3730 §§V–VI distinguishes quantum origin from perturbative smallness; 1991 p. 3313 (18)–(24) treats flat linearization. I inspected [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) pp. 1954–55 (3)–(10), pp. 1957–58 (32)–(39), scan `c57d14a515a03821…`. Only printed (9) gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. At unit static radius, $36\mathcal N$ differentiated in $g^{tt}=-\mathcal N^{-2}$ gives $+18$ at one; expanded [12] (2.3) and [15] (3) give $-18$. The three expanded entries $-18,-6,3$ imply $-2\beta_S$ rather than $-6\beta_S$ after division by three. The single last contraction of (4) and (2.4) leaves excess trace $R_{ab}R^{ab}$; the mixed excess entries $3(X+Y)(3X+Y)$ and $3(X+Y)^2+2X(3X+Y)$ give divergence $\partial_t(R^2/12)$. The expandable reduction discards (10) and gives (37)–(38), not an unrestricted branch rule.
* In (39) I read power **three** in the mixed lapse denominator. Squaring $\mathcal N^{-1}\partial_t(\dot a/\mathcal N)$ with volume weight $\mathcal N a$ gives four. Writing $Z=a\dot a\ddot a$, the difference is $-2Z(\mathcal N-1)\dot{\mathcal N}/\mathcal N^4$. Its lapse Euler derivative is $2\dot Z(\mathcal N-1)/\mathcal N^4$, giving $2(\mathcal N-1)$ at zero for $a=\cosh(\mathcal N t)$ with constant lapse after variation. Under pullback by $t\mapsto t+\lambda_* f_*(t)$ with compact support, the first nonzero integrated difference is $\lambda_*^2\int\dot Z(f_*')^2$ by parts; $\dot Z=\cosh t(3\cosh^2t-2)>0$ on the unit cosh. This is compatible with unit-lapse agreement at first order and is not evidence of the author's implementation.
* [13] (6)–(8), (15a) separate matter and Hessian tests, positive action derivative, opposite displayed scalar sign. At $\beta=0$ use undivided $fR_{ll}-\nabla^2 f(l,l)$; $-1/\alpha$ describes the fixed-trace-source operator only. [14] (6)–(8) adds gauge-induced logarithmic radiation. [16] pp. 438–39 (1)–(4) has opposite signature, photon $62,-18$ and nonlocal polarization. [17] lower notice p. 2695 corrects the starting time for (3.3) and singles out the time-symmetric bounce ACS at **his** ratio above three, not an ANEC threshold.
* **S11b.4, P1.** [18] v1 (4)–(5), (69a), (79), Prop. 3.1 (90)–(96), (111)–(121) require $C^4$ closed FLRW and sufficiently regular homogeneous isotropic conformal massless scalar. $I_{\rm KM}=-H^{(1)}$, same third tensor, hence $\alpha=8\pi G_N[6\alpha_{\rm KM}+1/(2880\pi^2)]$; zero requires $\kappa=1/(34560\pi^2)$. (119) fixes the reference, not a second Casimir addition. [19] (6), Thm 3.1 (32)–(33), (63), (74)–(79), p. 12 ground evaluation and (95)–(98) give stationary symmetric nonnegative weights for $m_{\rm field}^2+\xi_{\rm field}R>0$. For a common smooth difference the improvement Laplacian integrates away; oscillator energies above ground are nonnegative. The constant mode gives $K=8\pi G_N m_{\rm occ}/(2\pi^2)=3\beta c_\omega$, $m_{\rm occ}=c_\omega/480$. This is conditional on the absolute reference.
* [18] Prop. 3.5 (139)–(149) starts contracting; Prop. 5.1, Thm 5.2 (186)–(210) use the regular upper branch, $0<c_\omega<1$, $L_+\le\chi_0<\pi/2$ for the stellar **future half**. Multiplying (206) by $8\pi G_NJ$ agrees on that segment. For the separate full sphere, $d\eta/d\mathcal H<1/\sigma$, $d\lambda/d\mathcal H\to\beta/J$. The finite negative total follows by multiplying the height differential by $-2JY$. $\beta(X+Y)=\sigma^2/(\sigma^2-c_\omega)$ gives $A=3/(1-c_\omega)$, $\inf F=-1$ unattained, $R_{\max}G_N=4320\pi/(1-c_\omega^2)>13500$. At $\mathcal H=\sqrt{1-c_\omega}/2$ multiplying the three §4.3 lower bounds gives $D_1(\sqrt\beta)\ge1024/(3125\sqrt{1-c_\omega})$; at zero the second derivative gives $D_2(\sqrt\beta)\ge4(1+c_\omega^2)/(1-c_\omega)^3$. Both fail. At zero increment $A=3,F=-1$, rates zero. [20] (3.1)–(3.4) instead subtracts the Casimir contribution and uses the minus root.
* **P2, E3, normalization.** [21] (2), (14)–(16) gives static photon density $11/(240\pi^2a_0^4)$, i.e. 132 versus 222 in the two absorbed conventions. [23] (36), §IV (67)–(69) gives co-closed tests and transverse ultrastatic vacuum under compactness and trivial first homology, not vector transport with a fixed subtraction. [22] (1), Condition 1 has printed strict sign and self-consistency. [24] v2 Appendix B (B23)–(B32) already makes a signed choice $\dot\phi=H$ with turn curvature $-3/a_b^2$ in an Einstein toy model. [25] Def. 2, (5)–(6) and [19] (42)–(43), (48) use half squared distance and unit leading coefficient. [26] v2 pp. 5–6 (6)–(7), pp. 24–25 (55), (57), (59), (62) use real part and full squared distance positive for spatial separation. At equal times the regulated flat kernel is $1/[4\pi^2(r_s^2+\epsilon^2)]$ versus literal leading $-1/(2\pi^2r_s^2)$; a finite local term cannot cancel that pole. No conclusion on the journal edition or structural theorem.

**S11a open.** APS PDF requests for Fischetti–Hartle–Hu, Anderson I and II, Parker–Simon and Simon 1992 returned 401; the [Starobinsky 1980 publisher listing](https://www.sciencedirect.com/science/article/abs/pii/037026938090670X) did not supply full equations and the [alternative listing](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) denied access. These originals/edition checks remain unchecked. No abstract, erratum or later calculation substitutes for them.

## 7. Evidence locks, formal scope and remaining gates

I checked the original v5 bytes `67f5df1572493ac604283dd8babfc9ba36ce5c0d7326e0c7d647da583b2c3596`, previous reports including [8](closed-frw-rigidity.review8.md) and [9](closed-frw-rigidity.review9.md), and the [S](../../logs/002-six-draft-review.md) / [R](../../logs/003-review-requests.md) ledgers (`4003a69e8c58`, `f7b883ed0645`). Journal SHA-256 prefixes in order: [29 06:00](../../logs/20261229T060002Z.md) `dc786adb53b4`, [29 07:00](../../logs/20261229T070002Z.md) `a1250712b5c0`, [30 00:00](../../logs/20261230T000002Z.md) `bd43f555ea15`, [30 01:00](../../logs/20261230T010002Z.md) `b311de76a2ad`. Separate 30 02:00 lines 1–71 including LF: `6b12fb9e60386196b66fa2345ee0b5eb44ff2dacc772ee99af6665b64cf78806`. No review of subsequent additions or a new co-report.

**R16a, v4M3.** I compared [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/closed-frw-rigidity.md), public bytes and the §7 sequence. December UTC: 12 06:17:31 v1 `4e1524e1` and report 1 → 08:25:07 reports 2–3 → 09:11:40 [joint public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) of both Challenges and solutions, still v1 → 19:14:16 v2 `410906ff` without matching pair → 13 05:25:44 v3 `6d64882e` with 4–5 → 28 15:28:35 v4 `f9e16e12` with 6–7 → 29 06:33:33 v5 with 8–9. All draft hashes agree; nine public report files matched their local bytes (prefixes `ea1aff1f`, `4741c079`, `d4d68bfa`, `f269a9e6`, `9ac6fdd0`, `1014f83f`, `243d52d4`, `94475eef`, `8da1ac36`). Earlier favorable and adverse judgments remain on those versions. No public v6 in the returned path history. AuditH 1111/1180/1566 are board references only, not independently authenticated here.

**R1, S12b.** All 18 files at [the v6 public pin](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) returned 200 and matched local exports, including both seven-input checksum and receipt maps. I used only existing project status records; both locks intact, verified, attempts proved. Each accepted plain/paranoid pair has exit 0 and both corresponding hashes; matched build sidecar reported.

| Root | Challenge / Main SHA-256 | Internal creation → attempt → receipts, 12 Dec UTC |
|---|---|---|
| `ClosedRigid.closed_rigid` | [Challenge](../proofs/anec-m2-gh-6/Challenge.lean#L49) `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` / [Main](../proofs/anec-m2-gh-6/src/Main.lean#L236) `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | 05:51:29 → 184 05:51:53 → [146,148](../proofs/anec-m2-gh-6/receipts.json) 05:53:17, 05:57:32 |
| `ClosedRigid2.closed_rigid2` | [Challenge](../proofs/anec-m2-gh-7/Challenge.lean#L62) `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` / [Main](../proofs/anec-m2-gh-7/src/Main.lean#L246) `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | 07:12:17 → 194 07:12:41 → [160,167](../proofs/anec-m2-gh-7/receipts.json) 07:14:03, 07:54:35 |

Definitions and theorem signatures match textually in each pair. `v1,v2,v3` are $u,z,j$; `Xc,Yc,rc,Nc,Bc` include the derivative of `rc`, `wj,Qs,B2` are $W,Q_s,B_s$. The limits are right at $p$, left at $q$; inequalities and jet conditions on `Ioo`. Neither positivity nor endpoint jets assumed. Cosine $N=0$ globally, primitive zero guarded by nonzero cosine. The A07d automatic clause is universal. A07j's zero-shift and first algebraic test have no sign guard; clause 5 needs both bounds, coefficient restriction and strict product. No WEC range, equality upgrade, tensor, average, geometry or state is a formal conclusion. The holes are in specifications, not submitted Main files.

Lean 4.35.0, both implicit options false; `Statements` imports Mathlib. Both configs compare `Challenge` to `Main` at the listed names with nanoda enabled and `Classical.choice`, `Quot.sound`, `propext` permitted. Plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Both nine-package manifest lists coincide, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and export HEAD, inherited revisions starting `dfa4f381`, `d6b4c7be`, `a41f0e9a`, `df72b022`, `4a174c49`, `dce0ad79`, `66e46918`, `c24fe607`. Manifest digests `a7d06b1afdcd…` and `21c0a3ac8ab3…` differ. “manifest out of date: git revision of dependency 'mathlib' changed” is present; tag versus commit strings are consistent with the export, not proof of historical causation. Pre-backfill execution, checker and dependency bytes and raw logs are internal-only or unavailable, **not historically replayable**. No fresh proof run or independent clean comparison.

**Prior dispositions.** v3M1/P1 and M2/P2 corrected in §5; M3/P4 fixed-source and scheme qualifiers preserved, M4/P5 map and shifted end pairing present. v4M1–3, P2–4 and E1 addressed above; v4M4/P1 limited to the printed-equation comparison. R7/R9, S10: retain one shared FRW map, explicit open cells and a separate stationary P05 question; no propulsion or pipeline claim. S03a–c, S08 only as intersecting this comparison; no closure of sibling field searches, mirror or chart questions (S01–05, R10–15, R17–19). S12a: this is one independent role with its own calculation. R1, R8, S12b–c remain release gates: require independent pinned clean replay in both modes, recheck revised items on matching bytes and **independent human QFT-on-curved-spacetime specialist review before submission**.

## 8. Attached independent calculation

Executed in isolated Python eval with a fresh namespace; exact standalone invocation `python3 -` with the block on stdin, standard library, assertions enabled. Length units $h=1$, $\ell_P\le10^{-3}$, $\varepsilon=.001$. Local code names `t,x,e,j,u` mean $\tau,\xi,\varepsilon,j_*,\xi m$; `U,V,HU` encode $\dot R/\zeta,\ddot R,H\dot R$. The four coefficient corners test conservation, normalized null sum and threshold by exact polynomial arithmetic. The last corner $(10^{-6},-10^{-6})$ then tests inflections. `w` in code is $m^4w$; since $\phi_\zeta^2=8\varepsilon\,\texttt{w}/m^2$, direct differentiation of `pot` gives $V_{\phi\phi}=m\,\texttt{S}/(4\varepsilon\,\texttt{w}^2)$. No Taylor truncation. Bisection displays $|\zeta_i|/d^{1/4}$ rounded, not certified decimal extrema or the proof of the all-parameter count.

```python
def attack():
    from fractions import Fraction as Q
    class P(tuple):
        def __new__(cls, v):
            if isinstance(v,(int,Q)): v=[v]
            a=list(map(Q,v))
            while a and a[-1]==0:a.pop()
            return tuple.__new__(cls,a)
        def __add__(a,b):
            b=P(b); n=max(len(a),len(b))
            return P(x+y for x,y in zip(tuple(a)+(0,)*(n-len(a)),tuple(b)+(0,)*(n-len(b))))
        __radd__=__add__
        def __neg__(a):return P(-x for x in a)
        def __sub__(a,b):return a+-P(b)
        def __rsub__(a,b):return -a+b
        def __mul__(a,b):
            b=P(b); w=[0]*(len(a)+len(b))
            for i,x in enumerate(a):
                for j,y in enumerate(b):w[i+j]+=x*y
            return P(w)
        __rmul__=__mul__
        def __pow__(a,n):return P(1) if not n else a*a**(n-1)
        def D(a):return P(i*y for i,y in enumerate(a) if i)
        def at(a,t):
            v=0
            for y in reversed(a):v=v*t+y
            return v
        def strip(a):
            assert a.at(1)==0
            s=0; b=[]
            for y in a:s+=y;b.append(s)
            return P(b)
    t=P([0,1]); x=1-t; e=Q(1,1000); m=1+e*x**2; j=1+5*e*x**2; u=x*m
    # t=sin^2(eta); an odd quantity is stored divided by sin(eta)
    def odd_dot(a):return u*(a+2*t*a.D())
    def even_dot(a):return 2*u*a.D()
    ht=odd_dot(j); H2=t*j**2; X=H2+x*m**2; Y=ht-x*m**2
    E=3*(ht+H2); L=ht+3*H2+2*x*m**2; R=E+3*L
    U=even_dot(R); V=odd_dot(U); HU=t*j*U; box=-V-3*HU
    def mix(r,h):
        first=2*h-2*box+Q(1,2)*R**2-2*R*r
        third=r*r-Q(2,3)*R*r-Q(1,2)*(E**2+3*L**2)+Q(1,4)*R**2
        return r-Q(1,2)*R+al*Q(1,6)*first+be*third
    for i in [-1,1]:
        for l in [1,-1]:
            al=Q(i,10**6);be=Q(l,10**6)
            rho=-mix(E,-V); N=rho+mix(L,-HU)
            assert not (even_dot(rho)+3*j*N)
            assert not (N+2*(1-al*Q(1,3)*R-2*be*X)*Y-al*Q(1,3)*(V-HU))
            M=-N.strip().strip()*(1/(8*e))
            p0=M[0]/m[0]**4
            assert p0*m[0]**3==1-(2*be+4*al)*m[0]**2+4*al*(3-2*e)*m[0]
    for n in [0,4,8,12,16]:
        d=Q(1,10**n) if n else 0
        w=(d+p0)*m**4-M
        pot=rho+6*e*(d+p0)*x**2*m**4-4*e*x**2*w
        y=pot.D(); S=m*w*(y+2*t*y.D())+t*y*(2*m.D()*w-m*w.D())
        assert m.at(1)*S.at(1)==8*e*w.at(1)**2
        if not d:
            assert S[:2]==(0,0)
            k=m[0]*S[2]/(4*e*w[1]**2); L0=w[1]/m[0]**4
            print('turn %.9f slope %.9f limit %.9f'%(k,L0,float(m[0]**2/(k*L0))**.25))
        else:
            assert S[0]<0<S.at(1)
            a,b=Q(0),Q(1)
            for _ in range(65):
                c=(a+b)/2
                if S.at(c)<0:a=c
                else:b=c
            print(n,'%.9f'%(float(c*c/d)**.25))

attack()
```

Observed output:

```text
turn 1.988526702 slope 5.976155453 limit 0.538863429
4 0.537679292
8 0.538851574
12 0.538863311
16 0.538863428
```
