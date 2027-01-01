# R20 · Independent correctness review 21

<!-- review: correctness 236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2 -->

## Abstract and decision

**Agent mathematical verdict: pass on [v11](cauchy-chart-counterexamples.md); hold submission.** I hashed 136,609 bytes to the SHA-256 above. The negative, absolutely integrable averages are of the **Einstein total** on two-sided complete achronal null lines. Residual WEC holds on the throat for $\alpha<0$, $r=\beta/|\alpha|\ge1$ and on the shifted wave for $\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$. The AdS lens at $\alpha=0,\beta<0$ has residual NEC, not WEC. Spectral witnesses $16r,3/2,3\beta/(4\alpha+2\beta)$ beat $9/11$; all three also fail the $10^{-2}$ relative Hessian test. I get $8.450481831409<r_*<8.450481831451$ for the throat DEC threshold by integer arithmetic. No claim of a controlled semiclassical matter violation survives just from these facts. This is not peer review, physics approval or independent comparator replay.

1. **R20v11M1 · optional quantifier guard, §§3.5, 4.1.** Keep “when residual NEC holds” for the model term on recuts. It cannot be deleted: a reflected lens retains complete changing-$s$ lines with negative total integral but has model NEC everywhere, §3 below. No correction to the present wording.
2. **R20v11M2 · optional analytical strengthening, §4.2.** No choice of frame field rescues the other two global derivative tests either. The throat neck and the forced static AdS join supply trace obstructions. Unlike the shifted result these are not failures at every event. See §4.
3. **R20v11M3 · open release hold, §6.** Bind this local revision and its two independent calculations publicly, reconcile the separate physical-relevance report on exactly these bytes, and obtain independent clean pinned replay with historical manifest warning, actual packages, checker versions and receipt binding addressed. Require an actual **human QFT-on-curved-spacetime specialist before submission**, including the state, subtraction, source and regime. Recheck changed bytes. No review or receipt from v10 discharges this.

**R20v11E1 · A07i.3w–x, separate requested check, not in v11.** The uncapped throat does have its unique principal density and normal pressure maxima at the neck. The proposed global joint Planck threshold is correct, including the small-$r$ range where pressure exceeds density. Density need **not** decrease monotonically. See §6; no transfer to the cap, arbitrary boosts or derivatives.

## 1. Evidence and notation

Equations and references 1–13 follow v11. SHA-256 prefixes below identify inputs. I started with [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md), followed the later objections including the [adverse v4 record](../../logs/044-review-cauchy-chart-counterexamples.md), then checked [19](cauchy-chart-counterexamples.review19.md) and [20](cauchy-chart-counterexamples.review20.md). The [public intake](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2/research/papers) and original read-only checkout have **v10**, `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd`, not v11. I compared the public path history, hashed the raw revisions and all 20 earlier reports, and matched the report hashes to this checkout. I recovered v1 in memory as text from v2 and [the archived delta data](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#r20--revision-history-and-evidence); the result matches `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4`, not an independent public v1 lock.

| Version · public path revision | Manuscript | Prior reports · correctness / physics |
|---|---|---|
| 1 · reconstruction | `becb7dc8d90a` | 1–2 `81fc5bf7e923` / `072ca015155a` |
| 2 · `73387c733` | `8d43cbdf2bfc` | 3–4 `aa04dc490927` / `e8750fcd35f5` |
| 3 · `a1d557c74` | `31ceb7f62550` | 5–6 `b8c73adef09d` / `5af7e2dc8f4b` |
| 4 · `c1b15f5dd` | `94d748ebf8d8` | 7–8 `e1f7b3bd59b4` / `f3619a045167` |
| 5 · `e0714ad13` | `1593bded85df` | 9–10 `515d5da8cfb3` / `428f552d12f6` |
| 6 · `fd14648b7` | `5044d0a0b4fa` | 11–12 `b7a3729fd4f1` / `29ce2ad4ca55` |
| 7 · `e640c8110` | `e5a502844497` | 13–14 `4dae21ceeea4` / `0ecd9f4ee094` |
| 8 · `09422c6ca` | `d6c474055ddc` | 15–16 `d9decd8ae246` / `27f722682c05` |
| 9 · `3c3deef79`, also `d7af70172` | `20f98017e605` | 17–18 `c66c96822437` / `d9a370ea7731` |
| 10 · `259d91172` | `1569533a7ea2` | 19–20 `4b5c60ee3d6a` / `9fcfe96b3a64` |

Request locks: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [20:00 closeout](../../logs/20261231T200004Z.md#cauchy-chart-review) `d1b83140b300`, [21:00](../../logs/20261231T210003Z.md#frame-bound-for-the-shifted-wave) `093c2ebd2fc5`, [22:00](../../logs/20261231T220003Z.md#the-shifted-wave-is-not-the-cap) `62436fb89234`, [R11 v9 decision](../../logs/20270101T100003Z.md#small-curvature-review) `16fbb71e04f8`. These are evidence of requests, not certificates.

| Symbol | Meaning in this review |
|---|---|
| $G,Q,D$ | Einstein total, model (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | Field, finite term on right, and $D+Q_{\rm vac}$ of (17) |
| $Q_q,Q_{{\rm fin},q},\mathcal M_q,q_A$ | Field, compensator, conditional sum of (20), and $a_q/A$ |
| $A,r,b,w,Z,S$ | Throat $-\alpha,\beta/A$, slice radius, $\log\cosh(\mu x),3/2+w,e^{-2w}$ |
| $E,p,\widehat E,\widehat p$ | Residual density and normal pressure on (2), then those divided by $AS/b^4$ |
| $z_T,P_{32},B_{32}$ | $2Z$ and the two polynomials of $32\widehat E=P_{32}+SB_{32}$ at $r=1$ |
| $s,v,\xi,y,U$ | Wave null pair, transverse coordinates and inverse conformal factor |
| $\xi_c,\xi_*,s_c$ | $\log 2$, $1+\log 2$, $3^{-1/4}$, respectively |
| $b_D,Z_D,y_D,J_D,a_D$ | Shifted $\kappa^2,U^2,Z_D/b_D,\tanh\chi\,h'',\alpha/\beta$ |
| $f,F,f_{\rm shift}$ | Scalar factor, restricted Schouten factor, subtracted factor of (17) |
| $R_L,E_L,L_L$ | First loop level of $U$, static energy and limiting boost generator in §3 |
| $M_{\rm cap},B_{\rm cap},C_{\rm cap}$ | Positive mass, box and Euler moments on one active R22 visit |

## 2. Dispositions on v11

R20 prefix implicit for the manuscript-specific IDs. “Pass” applies to this document only, not to siblings or editorial release.

| Request | Disposition and check |
|---|---|
| v10M1, v10P1 | **Pass** abstract, §§3.4–5, 5. The half-space example disproves the one-ended reading and is now explicit. |
| v10M2, v10E1 | **Pass** §4.2 including scalar zeros, all orthonormal frames, no line premise. v10E3 stronger sharp spatial estimate passes separately, §4 here. |
| v10P2 | **Pass** §2: target regularity versus smooth embedding, strict image versus proper map, connected time-orientation cover. |
| v10P3 | **Pass** §4.3, including retuning with $j$, not fixed-theory instability. v11E1 extends only the principal-value tests. |
| v10E2 | Separate analytical argument supported under the stated convention; not part of v11. No continuous obstruction inferred. |
| v10M3, v10P4 | **Open** per v11M3. |
| v9M2, v9P1–2, v9E2 | Pass §§1, 3.4, 4.2–4: timelike escape, neck versus integral, field tail versus sum, finite-action allocation and source of the numerical ceiling. No need for a precise field-zero count. |
| v9M3, v9E1, v9E3–4, R22v6E3/v7E1, R24v7E3/E6 | Keep separate. One contact radius can give two leaves; field zeros use $q_A/r$, sum zeros $q_A$, floor loss $-23/32$. The compensator vanishes at $q_A=-1$. Use the corrected **plus** squared-velocity term in the Jacobi comparison. No shooting digits, finer cap moment enclosures or general pointwise classification endorsed here. |
| M2/P4, v2M2/P2, v3M2/P3, v5M1, v8E3, S08e/S10e | Local pass §§1, 5–6: one key, $z_P$ versus $z$, $t$ versus $\tau_F$, $\xi_{\rm int}$, translated generator not null differential, math delimiters and numbered sources. Not a renderer or whole-series audit. |
| M3/P3, v3M1, v4M3/a, v5M2, R2–3, S10b | Pass abstract and §§4.2–3. Dimensionless spectral and Hessian costs, minima, proper scales and join separated from frame rates. |
| M4/P5, v4P3/a/b, v6P1, v7M2 geometry, v8E4, C13.1–2, R4/R11b/S02a, R24v6E6 | Pass §§2–3.5: proper open images, caps, incomplete lines, sharp connected aperture and recuts. R6/R16c/S01b: Lorentzian fiber extension only; no spatial hemisphere conclusion. |
| P2/E1, v2M1/P1/P2.1, v3P1–2, v5P1, v8P1, R5/R11a/S02b/S03c–d | Pass §§4–5 for the specified signs, physical normalization, wall precedent, transport and limited scalar reconstruction. No Maxwell state, massive quantum-field interpretation or stability inference. |
| v3M3, v4P2b, v5P2/P2.1 | Pass §§4.1, 4.4. Off-neck DEC including equality, corrected (19), negative vacuum upper bound and traceless freedom. Reject report 8's two linear coefficients. |
| v4M3b, v4P2/a, v6M2, v7M2 stress, v7P1–2/E2–3, v8E1–2, C13.3–4 | Pass (17a–b), (18), observer normalization and weighted comparison. Keep the separate timelike shooting enclosure open; not used. |
| M1/P1, v3P3, v4M1, v8P2, R14a–c/R19a/a.1/b, S08a–d | Pass §5 for the actual, distinct hypotheses of the scalar comparisons. Not $f$-only rigidity, a universal sharp ceiling or an application of weighted splitting to the waves. |
| v4P1, v7E1, v8E5, R7/R9, S02c/d/d.1, A02-N1, S10a/c/d | Keep as non-Friedmann evidence for Track B: no analytical WEC priority over A02, general optimum, fourth chart from G3, pipeline result or propulsion inference. P05 separate. Product estimate analytical only. |
| R22v4M1/P1, v5M1 (R22), R24v5P3/E6, R24v6E5 | Pass §5: distinct neck, two active visits and signed allocations, not extension. |
| v3M4, v4M2/P4, v5P3, v6M1/P2, v7M1/P3, v8M1/P3, v9M1/P3, R1/R8/R11c, S11a/b, S12a–c | **Partial/open.** Source and tensor reductions supplied. Public availability is not clean replay. S11 source limits below; S12 requires the other exact-digest role and reconciliation. R10, R12–13, R15–18, R19c–f and other S01–05/S08/S10 tasks remain with their drafts. |

## 3. Geometry, cuts and extensions

**Throat.** The mixed Ricci entries from the cross symbols are $-3b''/b$ and $2(1-b'^2)/b^2-b''/b$, difference $-2Y$. The scalar Hessian gives $R'',KR'$. Thus the mixed differences for $H^{(1)},H^{(3)}$ are $2(R''-KR')+4RY,-4XY$; the latter's normal component is $3X^2$. This gives (3), with density **minus the slice component**. For (4), $B$ decreases through zero in $(.27,.28)$; the small-$w$ lower quadratic after tangent substitution has discriminant $-3762767559/10^8$. The other sign calls for the upper exponential bound on $S$, giving positive coefficients about $.27$. Normalized density grows cubically, pressure quadratically, ruling out global SEC at each fixed ratio. Conservation recovers the off-center DEC test in §6. At $r=2$ the center passes but $w=1/2$ gives $-12+2/e<0$.

The conformal normal coordinate is onto by the linear upper bound on $b$; finite slice-time intervals control all coordinate variations. Product reparametrization gives $d\lambda=b^2d\lambda_\Pi$. Nonzero planar momentum bounds past product length by $e^{\tau_0}/|\mathbf P_\perp|$, so $\zeta$ and $b$ remain bounded there; both normal orientations at zero planar momentum are complete. The chosen crossing has $d\lambda=b\,dx$, giving the negative integrable $-2Y/b$ in $dx$. On the full fiber every null image is straight after conformal embedding; no timelike shortcut, and the extra zero-normal lines have zero contractions. Crossing integrals scale with **absolute** normal momentum. The positive radius floor bounds normal speed and the fiber clock on finite affine intervals for all geodesic types. Compact angular sections and the speed bounds give global hyperbolicity (GH); [12, Thm 1] applies only after restoration. A non-time-orientable connected target has connected cone double cover; the source cone gives a smooth local sheet choice, and projection recovers the embedding, with both lifts of any missing point still missing.

**Waves.** In (6) the partials $C_s,C_d$ are $-4d a_c/[m_c(2d+a_c)^2]$ and $2j a_c/[m_c(2d+a_c)^2]$. For negative $j$ use $a_c=d^2/(m_c-j)$; where $d_s\ne0$ one has $j>0$ and hence $C_d\ge0$. At $d=0$ the denominator stays positive. The cap differences are nondecreasing; the log ratio controls the gap at a bounded clock and transverse variation costs at most $\sqrt{2\Delta s\Delta v}$. This proves interior endpoints, not properness of the map. A finite flat interval has finite physical affine length by the lower bound on $U$. Bounded $v$ forces constant transverse position on an entire straight line in the lens; opposite cap limits force $v=0$. Strict timelike increase of $v$ proves achronality. Nonconstant $U$ and compact support of $U_s$ give (9) with no conditional boundary integral. Vertical rays hit caps regularly. Infinite timelike proper length on both tails would require both infinite $s$ limits, incompatible with the cap limits and strict $v$ increase.

On the full domains changing $\xi$ reaches a finite-affine negative end. The positive end need not be finite: in (10) $s\ge2$, $v=s/2$, $\xi=s$, $y=0$ gives $U=1$ even in the GH NEC half-space $s>1$. Thus **two-sided** is essential. On the opposite static end $Y_0=\mathrm{const}-s$ gives $W'=(Y_0^2-s^2)/Y_0$ finite and $Z^0\to-L$ in §3.4: a local Poincaré continuation, not global achronality beyond it. In (12) every finite null escape has $R\to-\infty$; a connected $C^2$ extension would admit a finite first exit by signed null steps (the four columns at zero span, the flow is $C^1$). Timelike escape is real too: the fixed-slice-momentum solution in the static tail has remaining integrand asymptotic to $4e^{-2\xi}/(\mathcal E_g\kappa^2)$. This rules out using [12, Thm 1] there, not continuous extensions.

**Recuts.** The interpolation uses a compact **intrinsic** diamond of internally connected endpoints, not ambient causal convexity of every open GH set. Removing the $y$ slope preserves $U$ and the flat metric. A short $v$ step buys half-width $\sqrt{a_w\varepsilon_w}$ on each static tail. The forbidden AdS interior is exactly $|s|<3^{-1/4}$, $\xi>\log2$ by (11); an open NEC cut avoids its closure. A timelike connection between retained lines leaves strictly positive spare $v$ after the $y$ cost, sufficient for the $O(1/a_w)$ forbidden transverse detour. Nearby chronological neighbors then give local null-plane support only. Closedness of both causal shadows follows by bounded displacements for converging endpoints. Their complement realizes the two envelopes with the central **connected** width $(\log2-\xi_0)^2/s_c$; it need not equal the width of (6).

**M1, independent recut test.** Keep (10) unchanged but impose (6) with transverse argument $\xi_*+\xi_c-\xi$ instead of $\xi$. Flat reflection preserves the GH proof; on $|s|\le1$ this forces $\xi>\xi_*$. Here $B_0=1$, $G=D=2h''ds^2/U$, $Q=0$. Every fixed $\xi>\xi_*$ gives a complete line at $v=0$, with negative (9). Off the pulse, subtracting (11) from (8) gives the model's normal pressure and normal-minus-slice difference
$$
p_Q=3L^2B_0'^4/2,\qquad N_Q=2L^2 U B_0'^2B_0''\ge0.
$$
Thus **model NEC passes globally** while residual NEC fails. Static linear-side density is negative; static SEC fails near the flat join since $N_Q>2p_Q$ there. Both parts of the static profile are present at large $|s|$. In NEC/WEC/DEC/SEC order this recut gives $G,D:0000$, $Q:1000$. This is not another residual-positive solution. It tests why §4.1 correctly qualifies the implication for $Q$.

**v10E2, journal only.** The [20:00 excerpt](../../logs/20261231T200004Z.md#L7-L32) through “matter state.” without final LF hashes to `80b96f47eaea2e04132d5bda77c86e6cdba29e03a61787aa651aa800a7ec1b41`. Under a locally Lipschitz extension [12, Thm 2] supplies some boundary-ending timelike geodesic. A temporal endpoint chart bounds coordinate length by time variation. Constant $U^{-2}\dot s\ne0$, constant $y_s$ and bounded $\xi_{ss}$ preclude a finite $s$ limit by normalization and interior continuation. In the static tail a fixed slice boost removes tangential momentum; beyond a compact set the transverse speed cannot turn. In the moving radial frame the translation acts by $\nabla_{\partial_y}e_x=-\tanh x\,e_y$, $\nabla_{\partial_y}e_y=\tanh x\,e_x$. The geodesic sides have constant transported components. Outbound and return generators tend to $-c_L E_L L_L,2c_L E_L L_L$ respectively for translation $c_L/R_L$; $L_LY=N-T$, $L_L^2Y=0$ for the translated unit direction $Y$ and radial pair $T,N$. The product limit on $Y$ is not identity. On the smooth image, bounded inverse and Lipschitz bounds control the connection. Stop before exiting a small ball or exceeding fixed coordinate length: Grönwall controls the frame since the two integrated translation matrices cost $O(1)$. The four tangent-component lengths cost $O(R_L^{-2})$, so neither stop occurs. Coordinate holonomy tends to identity, and bounded frame **and inverse** along the original geodesic preserve that limit. This supports the separate Lipschitz obstruction, not a $C^0$ result or a theorem about initial caps. Compare [15], not an application of its cosmological theorem.

## 4. Tensors, bounds and physical interpretation

**Reductions.** Raising (8) in the AdS wave leaves a transverse projector and a square-zero $\partial_v\otimes ds$ annihilating one another. The derivative of the mixed polynomial at the repeated eigenvalue multiplies the null part; its divided difference multiplies the transverse part. I recover the $-4\beta h''B_0''$ overlap term, $D=3g/(2L^2)$ on the pulse in the lens and $p_\xi'=3B_0'N_\xi/U$ on the static portion. Crossing a cap need not violate NEC. At $s=0,\xi>\log2$ the multiplier of $-2/e$ in $D_{ss}$ is strictly positive, even past the join.

In (12), $g^{-1}\ell^2$ squares to $Z_D$ times itself and kills the raised null block. Tracing gives $R=12b_D-6Z_D$. The $ds^2$ coefficient of $H^{(1)}$ is $-24Z_DJ_D-4RJ_D=-48b_DJ_D$. The residual coefficient is exactly $2J_D[1-(4\alpha+2\beta)b_D]$; the sum retains $12\beta b_DJ_D$. The other components give (14), with $d\rho_D=Z_DdN_D-N_DdZ_D/2$. Completing the square in (15) gives the inclusive threshold and a negative attained vertex just below it for $3<\beta/\alpha<(\sqrt{61}-1)/2$. Generic nonzero dust leaves rank two after subtracting the only possible triple eigenvalue; there is no single restricted Schouten factor.

**Global tests** in NEC/WEC/DEC/SEC order. 1 means everywhere, 0 at least one violation, ? no such physical split specified. Numerical labels for the last three columns refer only to (17). A negative null contraction excludes SEC by timelike approximation as well.

| Geometry | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, planar or full | 0000 | 0000 | 11[$r\ge r_*$]0 | 0000 | 0000 | 1000 |
| AdS lens or §3.2 NEC enlargement | 0000 | 0000 | 1000 | ? | ? | ? |
| Full AdS profile | 0000 | 0000 | 0000 | ? | ? | ? |
| Shifted, lens or full | 0000 | 0000 | 1100 | 0000 | 0000 | 0000 |
| Separate restricted product (§5) | 0000 | 0000 | 1101 | ? | ? | ? |

For (17a), arbitrary transverse null slope tests the spacelike and dust coefficients separately. Orthogonal boosts can suppress positive dust, so closedness gives necessity of the dust-free conditions without assuming a rest frame. Under NEC compare $2\rho_\circ$ with $A_\circ$ in opposite directions for DEC and SEC. At the model's NEC cutoff the residual polynomial is $(25a_D^2+7a_D-2)/(1-3a_D)$; at $z_h=1/5$ the model DEC polynomial is $(12a_D-9)/25<0$ if still admissible. Thus the common SEC threshold and five-way DEC implication include their equality cases. $Q_{\rm grav}$ fails NEC everywhere, precluding six-way agreement. At $ds=1$ setting the slope to cancel $\ell$ is not the retained tangent. On that tangent $P_n=h'^2$; at $s_c$ it is positive with $J_D=0$, while the center or inner edge gives simultaneous negativity of total, vacuum and sum. At $\alpha=0,\xi=-h(s_c)$ the model has no positive tangent value; its two terms are nonpositive throughout.

**Scales.** The throat has $\min f=-23/9$, $\min F=1-64(r+1/2)/9$, $\min f_{\rm shift}=1-32(1+r)/9$. Proper width $\sqrt{A/8}$, central costs $32/3,16r,32r/3$ for scalar, spectrum and larger-coefficient Hessian. On AdS $f=1,\min F=0$, $L=\sqrt{-2\beta}$, scalar constant on the linear pulse but frame contribution $2Uh''$ and frame rate $6U^2-2U/e$ at zero; the local unit sampling scale is $1/U$. On (12) the central proper scale is $1/\kappa$, $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$, the subtracted factor is unbounded below. No smallness or perturbative stability follows from the positive factors.

**v10M2/E1/E3, M2 here.** Direct conformal differentiation gives $\Box R=U^2(R_{\xi\xi}-2U_\xi R_\xi/U)=-12b_D Z_D$ in (12). The transverse entry is $Z_D(24b_D-36Z_D)$; the trace bounds the largest absolute diagonal entry from below by $|\Box R|/4$ in every orthonormal frame. Thus for $y_D\ne2$ the relative costs are at least $2\beta b_D>3/5$ in the specified transverse direction and $\beta b_D/2>3/20$ for the all-frame maximum. At $y_D=2$ the trace is $-24b_D^2$. For the stronger [journal test](../../logs/20261231T210003Z.md#frame-bound-for-the-shifted-wave) subtract from $e_D$ the multiple of $ds$ canceling its time component. The result is a purely spatial unit covector, orthogonal to $ds$, pairing to one with $e_D$. Its dual evaluates the Hessian to the same transverse value. Squared spatial one-norm at most three gives the bound $2\beta b_D/3\ge10/(32+2\sqrt{61})$ for the spatial component maximum in relative units. At $y_D=1$ the rank-one Hessian permits equality by equal spatial components, and the coefficient endpoint realizes the absolute floor. This sharper claim is not needed in v11.

On (2) at the neck $\Box R=R''$ since $K=0$; any frame therefore costs at least $8r/3$ there. On the static side of (10), $\Box R=B_0^2R_{\xi\xi}-2B_0 B_0'R_\xi$. For $\epsilon=\xi_*-\xi\downarrow0$, $R=e^{-1/\epsilon}\epsilon^{-2}$ times a smooth factor with limit $6e/L$, $B_0\to1$, $B_0'$ exponentially small. Hence $\Box R/R\sim\epsilon^{-4}$ too. Even changing frames pointwise cannot save the test on a cut forced to see that transition. This uses neither the frame rate on the AdS pulse nor a general derivative-only no-go theorem.

**Units and sources.** The traces in (1) are $-6\Box R$ and $R^2/3-\operatorname{tr}(M^2)=E_4/2$. Divide curvature stresses by $8\pi G_{\rm N}$, with $\ell_P^2=G_{\rm N}$ and light speed and $\hbar$ one. Per real scalar, Dirac and vector, in $\ell_P^2/(360\pi)$ units, the box weights are $(1,6,12)$ or $(1,6,-18)$; Euler weights $(1,11,62)$. Two Majoranas count as one Dirac. The half-action coefficient contributes $-48\pi\ell_P^2\alpha_0$ to $\alpha$. Emulating $+12\to-18$ and compensating the **opposite** switch both increase $\alpha_0$ by $n_1/(576\pi^2)$. No nonnegative list gives the negative Euler corner. With scalars alone, the throat tuning is $n_0(1+1/r)/(17280\pi^2)$; radius squared and width squared in Planck units are $n_0/(1280\pi r)$ and $n_0/(2880\pi r)$. On (12) the tuning is $(1-a_D)n_0/(17280\pi^2)$, with central scalar $1080\pi/n_0$ or $720\pi/n_0$ at $a_D=0,1/4$; no finite list controls the ends.

The full throat exterior of both causal cones is causally convex, as is its increasing-$X^0+X^3$ planar restriction. Use this orientation, not the reversed planar Minkowski clock. The wave lenses inherit causal convexity from the cap inequalities. Flat test extension by zero respects the propagator there. Four powers from volume and inverse field weight one give test weight three [9]; this yields a candidate state, not a choice of finite stress. Applying [4] before projection with the same local prescription is distinct from specifying the trace. On (2) conservation and nonzero gradient give the inverse scalar equation, but the $-2/w$ correction to the second potential derivative dominates the exponentially small remaining field gap, so continuation is $C^2$, not $C^3$. On (12) the whole field axis is used and the physical potential tends as $-\pi G_{\rm N}\Phi^4/[2(\beta-3\alpha)]$. In (10) the tangential null cone forces a single canonical gradient to be normal near the static join; constant-tail data at a critical value imply constant continuation by smooth ODE uniqueness, contradicting positive transverse difference. None excludes general matter or supplies a quantum state for $D$.

**Averages.** The affine Hessian boundary term drops out before weighting. In (18) I obtain $-2(R+UR_U)U_s^2$ for the integrated curvature-weighted total and the vacuum kernel $2z_h^2-2z_h-1$ after subtracting the residual. The lower variance estimate lowers the weight **before** minimizing over the center. With $m_1>1/160$ and $\vartheta_c<7/200$, $12(1+\vartheta_c)m_1-2\vartheta_c>0$, so the threshold zero offset is unique, not a unique line. At $\beta=4\alpha>0$ the band has $1/3<z_h<1.21$ and $f_{\rm shift}>.895$; dividing introduces the negative squared-log-derivative integral, not an affine normalization. The incident energy conversion divides once by $U_{\rm in}(1+m_y^2)/2$; the returned frequency is measured by a field of observers.

On (2), $H^{(3)}_{kk}=2XG_{kk}$. Replacing $(Z+1)/Z^5$ by $3/32$ raises the vacuum integrand on both sides of $Z=2$; integrating $S-2S^2$ gives the upper bound $-\beta\mu^4/8$. The sum passes NEC by (19), fails WEC centrally and SEC in the tails. For independent traceless pressure $p_c/b^4$, its own signs are 1101 for positive $p_c$, 0000 for negative; the compensating residual is respectively 0000 or 110 with SEC iff $2|p_c|/3\ge\sup b^4(E-p)$. The zero added tensor passes all four. This freedom is not the finite-action change.

At $r=31/9$ both assigned vector fields are 0000; the finite terms are 1111 then 0000; the sums are 0000 then 1000. Normalized neck sums $-45/32,185/96$; second sum density $-167/48$, minimum $f_q=1-160/27$ versus one initially. The second field is positive in far crossing directions but its integral remains negative by the convex weights $6/31,25/31$. At fixed counts and net law **only the sum** among total, field and sum changes integrated sign. Neck curvature below one requires $n_1>320\pi$. Uncompensated $+12$ instead gives the shifted sector $\beta/\alpha=31/6$, zero finite term 1111, field and sum 0000. Actual unspecified quantum signs remain unknown.

## 5. Comparisons and proof scope

I opened the companion texts at [d7af701](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers): R11 `9cdd61fdbdec` §§7.2–5, R19 `e5e22e0da114` §§2, 5.4, R22 `44d653667550` (2)–(4), §§5.1, 5.4, R23 `dc0da7d800c5` §3.3, R24 `5d399b55bdae` §§4.2–3, 7.1; at [30e801a](https://github.com/benbromhead/alcubierre_metric/tree/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers): R19 `fa63a0578c0a` §§2, 5.4, R22 `02d83a59b4b7` §§5.1, 5.3, R24 `874b93c3015d` §7.1. At the intake revision R11 v9 `e855eae7b7bf` lines 603–605, flat `ee15213f6569` theorem (4), closed `1e3794dc8745` §1, unrestricted `260521d8424e` Thm 1, positive coupling `171bab2beec6` Thm 1 and open bounce `a874912c093a` Thm 1 agree with the scoped map.

* R11 permits changing-$\xi$ tilts because the tails are flat. Intersecting complete lines would force their supporting planes to agree on the whole forbidden moving surface by applying the diamond argument in both orders; free $y$ and diverging transverse cutoff fix both slopes. This needs the fixed formula, GH and global residual NEC. The central $v$ values for tilts 0 and .12 at 2.34 are 0 and $-.2808$, not the same event. The rounded width 1.951676 uses the moving amplitude barrier, not the AdS rectangle. The near-critical $-18$ sign split uses monotonicity of the weighted mean (positive derivative and covariance), not bisection; $+12$ removes it. Bounded-initial-boost causal transport is not arbitrary-path or all-cut control. The relative tail cost tends to one. Analytical DEC is stronger than the NEC root.
* R19 I requires its two signs only on $Y_F>0$; flat II needs **global** residual NEC and $\beta+9\alpha\le0$ for the cited implication. At $H=-\tau_F^3,\alpha=1,\beta=-9$ the conditional premise is vacuous but $N_0(0)=-12$. At $H=-1,\alpha=\beta=0$, `Qf` increases while `Om` decreases. The independent splitting comparison needs full flat slices, whole time axis, $\beta=0$, global $f>0$ and NEC, and a nonzero two-sided complete geodesic. The common affine primitive gives all-null completeness and straight minimizing projections a line. The difference $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$ yields reciprocal blowup unless the sum vanishes. No weighted completeness inferred. The two old flat objections have $F_{\rm flat}=1/2-2H^2,9-52H^2$, respectively, not positive throughout. The closed comparison needs the calibrated strip inside $[-\pi/2,\pi/2]$ and both end limits. G3 is open FRW, not another wave.
* R22 is **not an extension**. The simple spacelike Ricci direction determines the orthogonal leaves and hence their radius; the active stationary value of radius squared times scalar is $6+(9/2)(-801/400)=-2409/800$, versus $-3$ here. Use both active visits with absolute radial Jacobian, not the earlier pure cap. For $0\le q_A\le r$, $C_{\rm cap}>B_{\rm cap}>M_{\rm cap}>0$ gives negative total $-M_{\rm cap}$, negative field $q_AB_{\rm cap}-rC_{\rm cap}$, positive residual $B_{\rm cap}-M_{\rm cap}+rC_{\rm cap}$ and positive conditional sum $(1+q_A)B_{\rm cap}-M_{\rm cap}$. At $q_A=-1$ the sum equals the total. R22's two $r=8.5$ DEC tests depend on cap curvature. I checked the quoted inequalities and implications, not a fresh uniform interval certification of the cap. R24's compensated comparison does not identify these metrics or physical sources.
* R23's different product has $u_P=C_Pv_P(1-v_P)$ on axis: reciprocal-square divergence separately at each end, integral $-2C_P^2/3$, no positive uniform floor. The shifted Schouten substitution gives trace $3-8e_2$; midpoint transverse Ricci is $-C_P(2+15\sqrt2/4)<-11$. In the [uniform argument](../../logs/20261229T120003Z.md#L214-L249), the scale times boost norm is bounded by twice the projected time coordinate up to fixed basis factors. Near zero link parameter the diverging unit vectors cost inverse first power, canceled by $U_P$ per differentiated regular factor. Near the other endpoint cancel the mixed null entry: $U_{P,vv}=(w_P/v_P)^2 U_{P,ww}$, and the reflected factor contributes a positive term linear in vertex distance uniformly in the direction, against quadratic Schur loss. This explains why **narrow** diamonds suffice; axis positivity alone does not. Positive trace plus WEC gives SEC, transverse pressure defeats DEC near an end. The star-shaped projection gives spatial topology independently of [11]. I checked the analytical bridge, not a machine enclosure of the remainders.

**Public artifacts.** I fetched raw files at [7011502](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2/research/proofs), compared all seven input digests per project to the receipt map and checksum lists and compared the accepted statement/solution hashes, modes and exit codes. The four complete SHA-256 pairs agree with §6. The framed file object hashes match all 36 core blobs at [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs), and all 72 core plus four corner project blobs at [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and [09422c6](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs). Core public path histories begin at `8c403a4e2`; only the three non-Friedmann receipt files differ there, updated at `7fb3248f4`. Read-only `proof_status` for the following five agrees: intact challenge, proved attempt, matching accepted plain/paranoid records and exit zero. UTC truncated to seconds, 12 December 2026 except last row on the 13th.

| Project | Challenge / Main prefixes | Creation → attempt → plain / paranoid finish |
|---|---|---|
| anec-m2gh-wedge | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| anec-corner-nec-gh | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| anec-m2gh-wec-gap | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| anec-m2gh-dswave | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |
| anec-corner-cert | `621531f0e5a3` / `b4eb2041eccf` | 02:43:31 → 362 02:43:58 → 352 02:45:15 / 355 02:52:01 |

Common `Challenge` lines 1–221 agree: ordered contraction and (1) at 19–64; all-real affine equation, nonzero null velocity, absolutely continuous timelike exclusion and integral at 103–134; smooth Lorentzian chart, timelike coordinate differential, conserved symmetric stress, componentwise field equation and **total** integrability at 158–191; global positive pullback without surjectivity, conserved NEC residual at 199–221. The unused FRW radiation definitions are not hypotheses. WEC includes all causal vectors (225–237); the locally absolutely continuous, a.e. positive time-speed predicate and both bounded-time endpoint tests are 247–265 (corner 242–260).

* Wedge 270 / Main 2451, `aU`, `mir`, `diagM`, `SclM_eq`, `EU_nonneg`, `clause_wedge` 1149, 1387, 1623, 1724, 2265, 2352: density is `pO` with negated inputs; WEC includes equality. Corner 269 / 3918: integrated step via `Pw`, `Bw` 3536, 3714; restricted null test 3771, 3833; NEC only. Common wave caps 1740/1790, `φW` 2357/2407, Cauchy 2848/2898, `ΓW_anec` 3352/3402 are the lens and axis.
* G3 272 / 2078, lines 2049, 2084–93: $0\le\beta<-\alpha$, WEC; first endpoint zero at zero, denominator excludes equality at the other end. Shift 273 / 4446: `Wc`, `Xf` 3576, 3615 and 3852–61, 4249, 4285, 4317 give `LD` multiplying **flat** metric, hence $-\rho_D/Z_D$; WEC before pullback. Lines 4457–86 use the **same** pulled-back witness for both negations. Wedge/G3 NEC follows by inclusion. No all-geodesic, extension, full sheet, smallness, DEC/SEC, state or allocation conclusion is a core root clause.
* Corner certificate 31–57 / 134: scalar inequalities, integral and whole-interval nonintegrability, not both ends or four-dimensional WEC. Further public accepted pairs: `anec-corner-plane` 234/248, `anec-corner-sym` 250/257, `anec-corner-interface` 266/267 (inequalities, endpoints, conditional algebra); `anec-wedge-bag` 188/190 (`A_complete` every nonzero null datum, not `A_gh`); `anec-wgh-full` 139/140 and `anec-wgh-mirror` 374/376 (real eigenvalue and scalar ceilings, not derivatives); `anec-frw-rigidity-kernels` 150/152 (I and II as above).

All twelve use `leanprover/lean4:v4.35.0`, Mathlib input `v4.35.0` with resolved revision, Lake pin and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. The eight transitives agree with the [resolved upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). `Challenge` versus `Main`, single named theorem, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Core plain lists nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Challenge holes are not solution proofs. [Replay limitations](../proofs.md) `75d5b37ce8ae`: matching export hashes cannot authenticate historical caches or clear the manifest warning. Pre-backfill attempts and drafts are internal-only where recorded, otherwise unavailable, not publicly replayable. No proof jobs run.

## 6. Independent runnable calculation and R20v11E1

I inspected §6.1's metric derivations, Ricci contraction, double trace differentiation, mixed square, divergence and join substitutions: the clearing factors are $4,2,2b_D$ with $d[U^2(1-t_D^2)]=0$, and the AdS overlap still needs $p_\xi-N_\xi$ in the metric part. I did **not** execute supplied code. Here is my independent integer calculation, executed in isolated Bun 1.5.0 without files or packages. It checks the throat from mixed curvature via pressure and conservation, not the causal or Lean proofs.

Choose length unit $\mu^{-1}$, hence $A=8$, $b=Z$. Then $R=-6S(Z-1)/Z^2$, $R^x{}_x=-3S/Z$. The normal component of (1) gives
$$
p=3X+3rAX^2+A(KR'-R^2/12+R R^x{}_x/3).
$$
Thus $32\widehat p=-3z_T^2+96rS+96(1-S)(z_T^2-z_T-4)+24S(z_T^2-4)$. Use $3\widehat E=(2Z+1)\widehat p-Z\partial_w\widehat p$, differentiating $S$ too, then continuity at zero. Arrays are ascending powers of $w$, separate constant and $S$ rows. `32N` uses polynomial substitution $r=0$, `Delta` uses $r=1$. The derivative numerator for the DEC maximum is $e^{2w}C-D$ with `stationary` rows. Its initial coefficients $-1389,-3868,-2590,3000$ and positive higher coefficients make division by $w^2$ strictly increasing. At the test endpoints the exponential is between its degree-28 sum and that sum plus the last term (subsequent ratios $<1.46/29$). Both polynomial rows of `Delta` are negative there, first increasing and second decreasing. `rate` uses opposite endpoints, truncating the positive quotient down and adding one for the upper bound. Last four integers use units $10^{-12}$.

```sh
bun - <<'JS'
{
const add=(...rows)=>Array.from({length:Math.max(...rows.map(a=>a.length))},(_,i)=>rows.reduce((a,r)=>a+(r[i]??0n),0n));
const scale=(n,p)=>p.map(a=>BigInt(n)*a);
const times=(p,q)=>add(...p.map((a,i)=>Array(i).fill(0n).concat(scale(a,q))));
const der=p=>p.slice(1).map((a,i)=>a*BigInt(i+1));
const show=(name,...rows)=>console.log(name,...rows.map(p=>p.join(',')));
const z=[3n,2n],zz=times(z,z),u=[1n,1n],b=scale(96,add(zz,scale(-1,z),[-4n]));
function parts(r){
 const p=[add(scale(-3,zz),b),add([96n*r],scale(-1,b),scale(24,add(zz,[-4n])))];
 const E=p.map((t,i)=>add(times(add([2n],scale(2,z)),t),times(z,add(scale(-1,der(t)),scale(2*i,t)))).map(a=>{if(a%6n)throw Error();return a/6n}));
 return [p,E];
}
const [p,E]=parts(1n),[p0,E0]=parts(0n);
show('32p',...p);show('32E',...E);show('32N',...p0.map((a,i)=>add(a,E0[i])));
const [P,Q]=E.map((a,i)=>add(a,scale(-1,p[i])));
const C=add(times([1n,2n],P),times(u,der(P))),D=add(Q,scale(-1,times(u,der(Q))));
show('Delta',P,Q);show('stationary',C,D);
show('increment',add(E[1],scale(-1,E0[1])));
show('486 gap',add(scale(150,times(times(zz,zz),[6n,12n,12n,8n])),scale(-486,E[0])));
const den=10n**12n;
function jet(w){
 let h=1n,x=1n;for(let j=1n;j<=28n;j++){x*=2n*w;h=h*j*den+x}
 let k=den**28n;for(let j=2n;j<=28n;j++)k*=j;
 const val=p=>p.reduce((a,c,i)=>a+c*w**BigInt(i)*den**BigInt(4-i),0n);
 return {w,a:h,b:h+x,k,p:val(P),q:val(Q),sg:[h,h+x].map(t=>t*val(C)-k*val(D)>0n?'+':'-').join('')};
}
const l=jet(729486795703n),h=jet(729486795704n);
function rate(t,x,y){return den-(t*x.p+l.k*y.q)/(128n*(den+x.w)*den**2n*l.k)}
show('DEC',[l.w,h.w],[rate(l.a,h,l),rate(h.b,l,h)+1n]);console.log(l.sg,h.sg);
}
JS
```

Observed:

```text
32p 165,924,372 24,-672,-288
32E -242,662,864,248 392,-1024,-1376,-384
32N -77,1586,1236,248 96,-1824,-1664,-384
Delta -407,-262,492,248 368,-352,-1088,-384
stationary -669,-354,1696,1976,496 720,2176,2240,768
increment 224,128,0,0
486 gap 190512,18468,309096,840672,835200,460800,144000,19200
DEC 729486795703,729486795704 8450481831409,8450481831451
-- ++
```

For clarity, `32N` gives (19) after division by 32. Multiplication by $e^{2w}$ leaves the initial quadratic $19-392w+2590w^2$ with discriminant $-43176$, cubic coefficient $16216/3$ and positive higher coefficients (after scaling by $j!/2^j$, at least $793j-77$). For the independent DEC calculation denote the two `Delta` rows by $P_\Delta,Q_\Delta$. Direct subtraction gives
$$
32(\widehat E-\widehat p)=P_\Delta+S[Q_\Delta+128(r-1)(1+w)].
$$
Consequently $r_*$ is the maximum of $1-(e^{2w}P_\Delta+Q_\Delta)/(128(1+w))$, not the maximum of a sample. The two stationary signs put its unique maximizer in $(.729486795703,.729486795704)$. Since the maximum is attained, equality gives DEC with a saturated pressure bound there.

**Journal-only E1.** At $r=1$ the required density comparison after removing common positive factors is
$$
150(1+2w/3)^4e^{2w}-P_{32}(w)>S B_{32}(w)\qquad(w>0).
$$
`486 gap` is 486 times the left side with the exponential replaced by its cubic lower Taylor polynomial. Its constant is $486\cdot392$ and all higher coefficients are positive. The right side is at most 392 even when $B_{32}<0$. For $r>1$ the extra physical density is proportional to $(r-1)(7+4w)e^{-4w}/Z^4$, strictly decreasing. The physical normal pressure decreases by $dp/dw=-3(E+p)/Z<0$. These are **not** maxima of the hatted variables. Nor is physical density monotone: at $r=1,w=1/2$, $\partial_w\widehat E-(2+4/Z)\widehat E=23/2+12/e>0$.

The scalar magnitude is proportional to $S(Z-1)/Z^2$, strictly decreasing for $Z\ge3/2$, and the normal spectral magnitude $3\mu^2 S/Z$ dominates the slice magnitude $\mu^2 S|2-Z|/Z^2$. Restoring units reproduces v11's central physical pair $5120r(7r-37/16,3r+93/32)/(9n_0)$ in Planck units. Pressure exceeds density only for $r<167/128$ at the neck; throughout that interval $3r+93/32<81\pi/8$, so its count constraint is already implied by the spectral one. Hence the global strict sub-unit test on **only** these principal observables is exactly
$$
n_0>\max\{5760\pi r,(5120r/9)(7r-37/16)\},\qquad r_{\rm cross}=(81\pi/8+37/16)/7.
$$
For $r=j^2,n_0=j^3$ both curvatures fall like $1/j$ while both stresses grow linearly, even with DEC, and the derivative cost grows quadratically. This separate refinement does not assert uniform control over boosted observers or validity of a field-count expansion.

## 7. Numbered primary comparisons and limits

I opened these primary texts at the indicated passages. These checks concern conventions and hypotheses, not priority.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11 (2.2–4), (2.11–12), (3.1–10): unit de Sitter slicing, pressure conservation and quadratic correction. The zero radius forces regular traceless pressure to vanish; a positive neck does not. The negative-load cutoff discussion neglects the anomaly. Majorana weights; **−18 in (3.8)**, not (3.9).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), p. 3 (5): static areal-radius shape function, not the Lorentzian fiber radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16–20): profile sign $-Fdu^2$, hence $F=-2C_0''Y_0$ after the shift. Their nonminimal scalar equations are not (1).
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8, 10 (5–7), (28–35), (37–38), §V: mixed transformation, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Distinguish exact Minkowski transport from excited states and perturbative localized examples; no backreaction imposed.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7–15): flat RW conformal vacuum, $+3H^4=-H^{(3)}_{tt}$ here; half-action and positive stress-side finite term. Their (2.15) uses other coefficient names.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and discussion: strict printed sign, complete achronal geodesic, ordinary and induced sources in a self-consistent sub-Planckian regime, not the $9/11$ test.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 after (2.9), (2.10–13): perturbative substitution and selection even after reduction. Fixed-ratio inverse-scale curvature is not a regular perturbation.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 30–31 (VII.2–7): opposite signature, $\bar R=0$, reversed Einstein expression. With $b_H^2=x^2+a_H^2$ I get $G_{kk}=-4a_H^2/b_H^6$ and residual multiplier $1+2\beta X\to1$, so the tail fails NEC.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–2 and CLoc, pp. 6–9 (1–3), Lemmas 2.1–4: oriented conformal embeddings, $-\Box+R/6$, weights one and three, propagator and microlocal spectrum; not a stress prescription.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1–4), (3.1–2): $v_{\rm CG}=2V_w$; their four-dimensional homogeneous operator on $2\chi h''$ is $-4Z_DJ_D$, not generally zero.
11. [Bernal–Sánchez v3](https://arxiv.org/pdf/gr-qc/0401112v3#page=2), p. 2 Thm 1.1: smooth spacelike Cauchy splitting given GH, not a spatial topology theorem.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), pp. 1–2 Thms 1–2, p. 4 conventions, p. 8 definition: smooth isometric embedding into same-dimensional continuous spacetime. Timelike completeness obstruction versus existence of a boundary-ending geodesic.
13. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3–11) and following paragraph: Dirac weights, scheme-dependent box, unchanged Euler coefficient. Either allocation permitted; they choose matter.
14. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), p. 4 Thm 1.6(i): null completeness and line, weight assumptions dependent on synthetic dimension. The direct R19 comparison does not need a weighted-completeness inference.
15. [Sbierski v2](https://arxiv.org/pdf/2007.12049v2#page=10), pp. 10–11 Prop. 2.11 and Lemma 2.13, p. 13 Thm 3.7: endpoint and bounded local transport precedents; timelike cosmological warp with particle horizon is not this spacelike end.
16. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9), p. 9 Thm 3.1(i): positive finite excess uses ordinary null completeness and a line; no such premise follows from a selected complete crossing alone.

**Unchecked originals.** Publisher PDF access returned 401 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [published Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) produced a redirect page. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower entry, retracts the general finiteness assertions after (3.3); it does not supply the missing original equations. No inference about their branch or radiation signs, separate Simon or Jordan-frame results, or historical priority. S11 and v11M3 remain open.
