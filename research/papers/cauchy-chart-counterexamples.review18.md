# R20 · Independent physics review of version 9

<!-- review: physics 20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403 -->

## Abstract and agent verdict

**Conditional pass for the three local-law counterexamples; minor clarification; hold submission.** Independent physical-relevance agent, not human peer review. I matched [v9](cauchy-chart-counterexamples.md) to the digest above. In the negative-$\alpha$ throat wedge $r\ge1$ the neck amplitudes $32/3,16r$ and relative second derivative $32r/3$ are large. At $r=31/9$ the compensated vector switch really does reverse the assigned **sum** integral, not the effective total or either field integral. On the $\alpha=0,\beta<0$ wave the spectral amplitude $3/2$ misses a null curvature block. In the shifted sector $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ the simple amplitude already exceeds $9/11$, even before the unbounded ends. None passes the simultaneous $9/11,0.01$ test. This neither proves that test necessary for semiclassical physics nor establishes a controlled violation of self-consistent achronal ANEC. I separately find the two off-neck contacts and the throat/cap distinction at $r=76/5$ in the **journal only** (§4 below).

* **R20v9P1 — minor, §4.4 lines 734–739.** Label the last column “Signs of the crossing **integrals**” and the adjacent column “Normalized sum at the neck”. The distinction is real: the $+12$ field contraction is negative there but **positive** in both far tails on a crossing, despite its negative integral. The sum's sign change, unlike the field's integrated sign, holds pointwise in every crossing direction. No theorem correction.
* **R20v9P2 — optional physical precision, §§1, 4.4.** Cite [13] p. 8 immediately after (2.11) as well as its weights. Those authors explicitly allow either allocation of the finite term and count it on the matter side. Here “not matter” describes the chosen gravitational allocation, not a scheme-independent separation. The example makes the distinction measurable in the calculation, **not** a flux measurement. The $9/11$ test comes from a flat rigidity comparison, not from [6].
* **R20v9P3 — release objection.** Reconcile the separate same-digest correctness calculation. Obtain a clean independent pinned replay, reconcile historical build/manifest evidence, keep missing primaries explicit, and require an **actual human specialist in quantum field theory on curved spacetime before submission** to review the states, local renormalization, source interpretation and regime. No automated clearance. Rebind on revision.

## 1. Evidence and notation

SHA-256 prefixes unless given in full. I read the [v3 mathematical](cauchy-chart-counterexamples.review5.md) and [physical](cauchy-chart-counterexamples.review6.md) requests first, then the intervening work through [15](cauchy-chart-counterexamples.review15.md) and [16](cauchy-chart-counterexamples.review16.md). I recovered public v2–7 bytes at the revisions linked in v9 §6 and checked the v8 blob against the original evidence. The earlier v1 is **reported** by report 7, not independently reconstructed here.

| Draft | Manuscript | Review numbers and hashes |
|---|---|---|
| 1, 2 | `becb7dc8d90a`, `8d43cbdf2bfc` | earlier flat-factor objections in 1–2; dispositions carried by 5–6 |
| 3 | `31ceb7f62550` | 5 `b8c73adef09d`, 6 `5af7e2dc8f4b` |
| 4 | `94d748ebf8d8` | 7 `e1f7b3bd59b4`, 8 `f3619a045167` |
| 5 | `1593bded85df` | 9 `515d5da8cfb3`, 10 `428f552d12f6` |
| 6 | `5044d0a0b4fa` | 11 `b7a3729fd4f1`, 12 `29ce2ad4ca55` |
| 7 | `e5a502844497` | 13 `4dae21ceeea4`, 14 `0ecd9f4ee094` |
| 8 | `d6c474055ddca6370a8f8cfd910b84dbcdbbab8c4f0a77fa5797d9b7c5f456c6` | 15 `d9decd8ae246`, 16 `27f722682c05` |

[Closeout](../../logs/20261230T130002Z.md#cauchy-chart-review) `847eb39d3684` lines 201–246; [E4](../../logs/20261230T140002Z.md#L65) `250f80149ec7`; [E5](../../logs/20261231T030002Z.md#L283) `9df1f7644748`; [six-draft record](../../logs/002-six-draft-review.md) `4003a69e8c58` and [requests](../../logs/003-review-requests.md) `f7b883ed0645`. These are versioned evidence, not authority to approve a claim. My calculations use no project code.

| Symbol | Meaning here, following v9 unless noted |
|---|---|
| $G,Q,D$ | Effective Einstein total, local law (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | Scalar prescription (17): field, finite gravitational term on right, $G-Q_{\rm grav}$ |
| $Q_q,Q_{{\rm fin},q},\mathcal M_q$ | Allocation (20): field, compensator, assigned sum $D+Q_q$ |
| $A,r,q$ | $-\alpha,\beta/A,a_q/A$ on the throat and in the cap comparison |
| $f,F,f_q,f_{\rm shift}$ | $1-\alpha R/3$, restricted Schouten factor, (20) subtracted factor, (17) subtracted factor |
| $w,Z,S,b,\mu$ | Throat variables of (2)–(4); $Z=3/2+w$, $S=e^{-2w}$ |
| $g_+,B,K_3$ | Positive throat magnitudes of $-G,-AH^{(1)}/6,AH^{(3)}$ in $32\mathcal N$ units; journal's $g,B,k$ |
| $M_0,J_0,C_0$ | Half-crossing moments of §4, not mixed curvature tensors or cap moments |
| $q_N,p_N$ | Minimum sum allocation $q$ and minimum field ratio $q/r$ for global NEC |
| $Z_D,b_D,a_D,y_D,J_D,z_h$ | Shifted $U^2,\kappa^2,\alpha/\beta,Z_D/b_D,\tanh(\chi)h'',y_D-1$ |
| $z_c^{\rm bag},z_b,b_b,S_b,e_b$ | Cap cutoff $43/2$, active radius, distance to cutoff, exponential profile, branch parameter $0$ or $\epsilon$ |

## 2. Which quantity is negative?

I used $(-+++)$, the Riemann contraction of §1, $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$. Divide geometric stresses by $8\pi G_N$ for physical stresses (length$^{-4}$). The two traces in (1) are $-6\Box R$ and $R^2/3-\mathrm{tr}[(g^{-1}\mathrm{Ric})^2]$ (trace of the square), the latter $E_4/2$ by conformal flatness. For real scalars, Dirac fields and vectors, [1,5,13] imply box weights $(1,6,12)$ or $(1,6,-18)$ and Euler weights $(1,11,62)$, multiplied by $\ell_P^2/(360\pi)$ for $a_q,\beta$. Two Majoranas count as one Dirac. The Lorentzian action term $+\alpha_0R^2/2$ adds $+8\pi G_N\alpha_0H^{(1)}$ on the right, hence $\alpha=a_q-48\pi G_N\alpha_0$. Increasing $\alpha_0$ **emulates** $+12\to-18$ or **compensates** $-18\to+12$, not both in the same direction. Trace coefficients alone do not specify the stress.

**Independent throat computation.** In units $\mu=1$ take $A=8$. The normal and slice Christoffel terms $-b'/b$ times the slice metric and $b'/b$ times the identity give mixed Ricci $-3S/Z,(2-Z)S/Z^2$ and $R=-6S(Z-1)/Z^2$. The mixed Hessian entries are $(1-S)R_{ww}+SR_w$ and $(1-S)R_w/Z$. For the normal-minus-slice difference, $H^{(1)}$ gives twice their difference plus $4RY$, $H^{(3)}$ gives $-4XY$, with $X=-S/Z^2,Y=(Z+1)S/Z^2$. Therefore
$$
 g_+=8(Z+1)Z^2,\quad K_3=128(Z+1)S,\qquad
 B=64[(1-S)(L_2-L_1)+SZL_1+2S(Z^2-1)],
$$
where $L_0=Z-1$ and $L_{i+1}=ZL_i'-(2Z+2+i)L_i$, primes in $w$. I get $B=P+SH_b$ with ascending coefficients $(-32,1664,1280,256)$ and $(96,-1824,-1664,-384)$. Subtracting $g_+$ recovers **1586 and −1824** in (19), not report 8's old pair. Multiplying $B-g_+$ by $e^{2w}$ gives initial quadratic $19-392w+2590w^2$ with negative discriminant and positive terms above degree two. Thus $B>g_+$. The four $32\mathcal N$ entries for $G,Q_q,Q_{{\rm fin},q},\mathcal M_q$ are
$$
 -g_+,\quad qB-rK_3,\quad -(1+q)B,\quad (1+q)B-g_+ .
$$
This checks the change in every crossing direction, not just the center. At $q=2/3$ the field entry is $128/3-320r<0$ at the center but asymptotic to $512w^3/3>0$ in the tails. This is the reason for P1.

For $n_1$ vectors at $-18$, zero finite term, $A=n_1\ell_P^2/(20\pi)$ and $r=31/9$. Compensate the $+30$ change by $\Delta\alpha_0=n_1/(576\pi^2)$; $q=-1\to2/3$, not $-1\to6/31$ (the latter endpoint is $a_q/\beta$). Normalized sum at neck $-45/32\to185/96$, second density $-167/48$. The minima of $f_q$ are $1$ and $1-160/27$. The squared slice radius and width in Planck units are $9n_1/(640\pi)$ and $n_1/(160\pi)$; both neck curvatures $640\pi/(3n_1),320\pi/n_1$ are below one for integer $n_1\ge1006$. This is neither “well below” nor a state test. The crossing integrals, with a common positive scale removed, are enclosed independently in §7. Only the sum reverses among field, sum and total. The compensator goes from zero to negative. At zero normal momentum all four contractions vanish.

**States and sources.** For (17), $n_0$ massless conformal real scalars give $\beta=n_0\ell_P^2/(360\pi)$ and $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. The throat exterior $|\mathbf X|>|X^0|$ excludes both origin cones; transitivity forbids exit and reentry. The expanding patch is another causally convex half-space restriction. The lens clearances in §3.1 similarly give causal convexity. Restrict first, then use the orientation-compatible conformal map. Multiplication by $\Omega^{-1}$ in each argument of the two-point function amounts to $\Omega^3$ on smeared tests, with the commutator and microlocal property of [9]. This is not transport via the time-reversed planar coordinates. The local replacement by a compactly supported change of $\log\Omega$ preserves the local two-point data, so [4] before dropping derivatives yields (17) under that prescription. This argument neither transports a Maxwell stress by scalar rules nor constructs a state on arbitrary cuts. No unconstrained statement about the true signs of quantum matter follows.

For (2) conservation gives $p'=-3(b'/b)(p+E)$, hence the on-shell inverse scalar $\psi'=\sqrt{E+p}$, $\mathcal V=(E-p)/2$. The gap to the endpoint is exponentially small while $\mathcal V_{,\psi\psi}/\mu^2=1-2/w+O(w^{-2})$, so $C^2$, not $C^3$, extension. The extra traceless pressure $p_c/b^4$ is not forced to vanish by the minimum radius. Compensating $p_c>0$ destroys residual NEC in the tails; $p_c<0$ retains WEC but gives asymptotic pressure three times density, defeating DEC, with SEC iff $2|p_c|/3\ge\sup b^4(E-p)$. The added term alone passes NEC/WEC/SEC but not DEC for positive sign and none for negative sign. The sum does not change. In (10) a single smooth canonical field would depend only on $\xi$ near the regular flat join by null spanning. Constant critical data there and local uniqueness contradict the strictly positive normal null test immediately before it. In (14) $\psi_\chi=\sqrt{N_D}$ yields $\mathcal V\sim-\psi^4/(16\delta)$ on the whole field range. With $\Phi=\psi/\sqrt{8\pi G_N}$ the physical quartic is $-\pi G_N/(2\delta)$, namely $-180\pi^2/n_0$ or $-720\pi^2/n_0$ at $\alpha=0$ or $\beta=4\alpha$. These are residual realizations or restricted obstructions, not stability results.

**Global pointwise conditions.** Entries in NEC/WEC/DEC/SEC order, 1 = passes everywhere, 0 = fails somewhere, ? = not established. Use the original and full domains except as specified. A negative null test excludes even SEC by a timelike limit.

| Case | $G$ | $Q$ | $D$ | Field / finite / sum |
|---|---|---|---|---|
| Throat (17) | 0000 | 0000 | 11[iff $r\ge r_*$]0 | 0000 / 0000 / 1000 |
| Throat $-18$ then $+12$, $31/9$ | 0000 | 0000 | 1100 | 0000 / 1111 / 0000 then 0000 / 0000 / 1000 |
| AdS lens; full (10) | 0000 | 0000 | 1000; 0000 | ???? / ???? / ???? (no such free spectrum) |
| Shift (17) | 0000 | 0000 | 1100 | 0000 / 0000 / 0000 |
| Shift pure $+12$, no finite shift, $\beta/\alpha=31/6$ | 0000 | 0000 | 1100 | 0000 / 1111 / 0000 |
| Restricted product, not (10) | 0000 | 0000 | 1101 | ???? / ???? / ???? |

In particular the scalar throat vacuum has negative average by $H^{(3)}_{kk}=2XG_{kk}$, vanishing affine derivative boundary term and the decreasing weight $(Z+1)/Z^5$ replaced at $Z=2$ for an **upper** bound $-\beta\mu^4/8$. Yet its sum has positive null difference, negative density at the neck and negative pressure minus density in the tails. Residual DEC follows from $p>0$ and maximizing the actual $E-p$ threshold, not a central test: $r=2$ fails at $w=1/2$. The Taylor coefficients in §4.1 give a strictly increasing $A_*/w^2$; §7 independently brackets its unique zero, yielding $8.450481829<r_*<8.450481834$. The evaluations at the bracket endpoints are not themselves extrema.

## 3. Wave and regime attacks

In conformal coordinates the derivative of $-\log U$ gives (8). For (10) squaring the mixed Ricci matrix keeps the null block with multiplier $1+\beta(2m_B-2R/3)$ in the residual; it gives the $-4\beta h''B_0''$ overlap term. At the center beyond $\log2$ the positive bracket multiplies $-2/e$, even beyond the step. On the wave $D=3g/(2L^2)$, excluding WEC. On the static side the ratio $B_0''/B_0'^2\to\infty$ forces $N_\xi>2p_\xi$, excluding SEC.

For (12) the raised $\ell^2$ squares to $Z_D$ times itself and annihilates the square-zero raised $ds^2$. The Hessian null coefficient in $H^{(1)}$ is $-24Z_DJ_D-4RJ_D=-48b_DJ_D$. Thus the residual dust cancels as $2J_D[1-(4\alpha+2\beta)b_D]$ but the sum dust is $12\beta b_DJ_D$. The transverse pressure plus density of $D$ is $Z_DN_D>0$ and completing the square gives (15), including the vertex at equality; $p_\perp-\rho_D$ changes from negative at zero to positive in the tails. The vacuum and sum slopes in (17b) follow by subtracting $D$ and the finite term. Free $d\xi$ at $ds=1$ and boosts suppressing the dust recover the tests in (17a); a rest frame for the full tensor need not exist.

For **five** tensors, excluding $Q_{\rm grav}$ whose transverse coefficient is strictly negative, NEC reduces to $Q$'s $J_D\ge0, z_h\le2a_D/(1-3a_D)$. WEC of $Q$ suffices by addition and vacuum WEC on this region. The DEC polynomial for $Q$ at $1/5$ is $(12a_D-9)/25<0$ if that far is allowed. Its DEC region lies below $y_D=6/5$, earlier than $\sqrt{3/2}<y_{\rm sum}<3/2<y_{\rm res}<2$ by substitution. At $a_D=0$ the zero tensor at $y_D=1$ passes. For SEC, substituting the upper NEC endpoint into the residual SEC polynomial gives $(25a_D^2+7a_D-2)/(1-3a_D)$, hence the quoted equality-inclusive threshold. These are event tests, not signs on every generator.

At fixed offset the tangent uses $\ell(l_w)^2=h'^2$, not an optimized direction. At the inflection $h''=0$ the three contractions in (17b) are positive. At zero if $\xi>-1/e$, or near the pulse edge otherwise since $h'^2/h''\to0$, all three are negative. The exceptional $Q$ at $\alpha=0,\xi=-h(s_c)$ has no positive test because the slope coefficient is nonpositive and $\chi h''\le0$; the zero crossing away from inflection has nonzero derivative $2h'h''$ when $\alpha=0$. At $\xi=0,-1/e$ the leading dust terms near edge or center dominate the possible negative slope contribution. This supports, rather than generalizes, the distinction in §4.4.

Integrating $2RUU_{ss}$ by parts gives $(36Z_D-24b_D)U_s^2$ inside the integral. Subtraction of (14) from (18) gives the vacuum kernel $2z_h^2-2z_h-1$. At $\beta=4\alpha$ the sum kernel is proportional to $z_h(3z_h-1)$: on $15/16\le-\xi\le19/20$, $1/3<z_h<1.21$, field negative, sum positive, $f_{\rm shift}>0.895$; at zero offset the sum is negative. Dividing by this positive linewise factor subtracts the nonnegative log-slope square from the negative total, not an affine renormalization. The moment lower estimate applies **before** minimization (lower weight in squared error, upper in total mass); $12/160-14/200>0$ suffices for strict convexity at threshold. This checks uniqueness of a zero **offset there**, not a stronger root count. The two tunings $\alpha=0,\beta/4$ do not keep the geometry fixed.

**Joint test.** Throat $\min f=-23/9,\min F=1-64(r+1/2)/9$ by differentiating $(Z-1+u)S/Z^2$ with constant $u=0,r$; scalar allocation $\min f_{\rm shift}=1-32(1+r)/9$. Width $\sqrt{A/8}$, scalar-only $b(0)^2/\ell_P^2=n_0/(1280\pi r)$, neck scalar and normal Ricci magnitudes $3840\pi r/n_0,5760\pi r/n_0$ in Planck units. Both below one requires $n_0>5760\pi r$. For AdS $f=1,\min F=0$, $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$. A unit coordinate variation samples length $1/U$, frame rate $6U^2-2U/e$ at center, while $R$ is constant there. On the static join $R_{\varrho\varrho}/R\sim(\xi_*-\xi)^{-4}$; bounded relative Hessian would propagate zero data backwards. In the shift no single restricted $F$ exists generically (rank two after removing the triple eigenvalue); minima of $f,F_\ell,F_s$ are $1-2\alpha b_D,1-2\alpha b_D,2\alpha b_D$. The central relative transverse ratio is $2\beta b_D$ and at $R=0$ the box is $-24b_D^2$. Scalar counts give $\kappa^{-2}/\ell_P^2=n_0/(180\pi), n_0/(120\pi)$ and central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$ respectively. No finite counts control both ends. None of these component or spectral tests bounds all boosted or higher derivative data. Fixed-shape curvature diverges as the coefficients shrink. A finite $R^2$ term treated at leading order need not be removed by reducing loop corrections.

## 4. Separate journal-only attack — not v9, not Lean

[R20v9E1 / R22v6E3 / R24v7E3, A07i.3m–q](../../logs/20261231T040002Z.md#two-off-neck-contacts), exactly lines 1–59 including closing LF, SHA-256 `8012ef2b6a6ff90e18624aad6a7572047e23a8957575cc850d86006c955a60e1`. **Supported as an analytical comparison** under the stated traceless-load exclusion, not a source assignment theorem. I went beyond using R22's quoted minimum by testing its needed lower margin and DEC independently for this particular $r$.

**.3m–n.** §2 gives global sum NEC iff $q\ge\max(g_+/B)-1$, field NEC iff $q/r\ge\max(K_3/B)$. To check uniqueness differentiate $B/g_+$ and $e^{2w}B/(Z+1)$. After clearing positive factors write the numerator $e^{2w}L+J_b$. My coefficient lists from the Ricci calculation are

| Test | $L$ ascending | $J_b$ ascending |
|---|---|---|
| Sum | 77376,118016,61952,13312,1024 | −98208,−9024,322176,422400,231936,60416,6144 |
| Field | 4032,14656,12928,4352,512 | −4656,−8320,−4544,−768 |

Each combined constant is negative, every higher power positive by expansion (only the first three need comparison with negative coefficients). The §7 endpoint signs therefore enclose the unique minima. I obtain $-0.095458175077\le q_N\le-0.095458175014$ and $5.417004353948\le p_N\le5.417004354315$. Each $w$ corresponds to two opposite proper positions. At and above their respective thresholds the normalized neck densities $-(37+28q)/16,-28q/16-7r$ are negative and the cubic coefficients of pressure minus density are $-(31+32q)/4,-8q$, respectively. Each tensor thus passes NEC alone in its own NEC range, otherwise none. The compensator passes all at $q=-1$, none above, NEC alone below (negative density and tail SEC failure for the positive box multiple). Ordinary nonnegative free lists give $q/r\le1$, never the field NEC threshold.

**.3o.** On crossings $d\lambda=b\,dx$ at unit product momentum. The term $d^2R/d\lambda^2$ integrates to zero, **not** pointwise. With $y=\tanh(\mu x)$, $Z=3/2-\log(1-y^2)/2$, remove $16\mu^2|p_\zeta|$ from the whole crossing, using reflection. Then
$$
 (M_0,J_0,C_0)=\int_0^1\left(\frac{Z+1}{4Z^3},\frac{4(Z^2-1)(1-y^2)}{Z^5},\frac{4(Z+1)(1-y^2)}{Z^5}\right)dy .
$$
The integral quadruple of §2 becomes $(-M_0,qJ_0-rC_0,-(1+q)J_0,(1+q)J_0-M_0)$. The kernels are positive decreasing: even the middle log slope $2Z/(Z^2-1)-5/Z-2$ is negative since $3Z^2>5$. The independent log-series sums in §7 give $-0.6467359546\le M_0/J_0-1\le-0.6466697112$, $1.7165856211\le C_0/J_0\le1.7169736327$. Equality gives zero in the respective test. The order is significant: the sum loses a strictly positive $f_q$ floor at $q=-23/32$, then its integral turns positive, then it recovers NEC. Indeed whenever $f_q\ge0$ globally the identity $\int\mathcal M_q(k,k)=\int f_qG(k,k)$ forces a strictly negative crossing integral without division. This implication uses $G(k,k)<0$ along the throat, not true on the changing-sign shifted pulse.

**.3p.** At a quadratic zero write $N=\psi_x^2$; differentiating the scalar equation gives $\psi_{xxx}=-3(b_x/b)\psi_{xx}$ there, since $\psi_x=0$. Thus $N_{xxx}/N_{xx}=-9b_x/b$. With $N$ proportional to $SW/Z^4$ and $W=W'=0$, the chain rule gives exactly $W'''/W''-6-3/Z+3S/(1-S)$ after the journal's normalization. Holding the contact ratios constant under differentiation, I enclose $W''$ in $[5954.591,5954.592]$ and $[35989.312,35989.313]$, defects in $[13.00569,13.00570]$ and $[29.14346,29.14347]$. The field test suppresses the positive $r$. A single smooth minimally coupled canonical scalar fails locally at either contact, not necessarily other matter; $D$ is not the tensor being excluded.

**.3q.** In units $\ell_P^2/(360\pi)$ the $35+2$ list gives $35-36=-1,35+124=159$, $A=795/76$ in these units, $q=-76/795$, $\alpha_0=(795/76-1)/(17280\pi^2)$. Its throat neck normal curvature in Planck units is $16(360\pi)76/795>1700$ and $\min f_q=1-32(719)/(9\cdot795)<-2$. The cap normal amplitude in $A$ units is $801/50$, not 16. Neither is a controlled example. Throat $q<q_N$, cap $-q/(1+q)=76/719<0.106$. Hence only the cap sum has global NEC. It fails WEC/DEC at the neck by [R22](null-complete-bag.md) (11) and SEC on the pure cap. In this comparison the effective total, model, assigned field and finite term each fail all four globally on both metrics; the throat sum fails all four and both residuals pass NEC/WEC/DEC, not SEC. The positive sum averages agree despite the NEC difference. On each active branch $B_{\rm cap}/M_{\rm cap}>1.18450$ gives $(1+q)B_{\rm cap}/M_{\rm cap}>1.07126$; the field is negative already from negative $q$ and positive moments. No states are inferred.

For the cap I checked [R22 §§2–3, 5.1, 5.3–4](null-complete-bag.md) `c41d074e0bb6`. Its first visit to the active radii is on a **pure** cap. Only the descending-through-turn and final ascending layers enter. With $u_b=S_b+e_b z_b^2\theta(z_b-2)$, $S_b=\exp(1/20-2(z_b-3/2)-1/b_b)$, $b_b=43/2-z_b$, put $\chi_i=z_b^i u_b^{(i)}$, $Y_b=u_b-\chi_1/2$. From $Z_{xx}=-u_b'/2$ its mixed Ricci entries in radius units are $3u_b'/(2z_b)$ and $2u_b/z_b^2+u_b'/(2z_b)$, Hessian entries $(1-u_b)\mathcal R''-u_b'\mathcal R'/2,(1-u_b)\mathcal R'/z_b$ for their trace $\mathcal R$. Substitution into (1), or differentiating the scaled normal pressure
$$
 \Pi=-3u_b z_b^2+24(1-u_b)(\chi_2+\chi_1-4u_b)+24(r-1)u_b^2+6\chi_1^2,
$$
yields $\Phi_N=(4\Pi-z_b\Pi')/3$, $\mathcal N_0=\Phi_N|_{r=0}$ as polynomial evaluation, $\Delta_D=\Phi_N-2\Pi$. My interval calculation tests $\mathcal N_0-0.106(2z_b^2Y_b)>0,\Delta_D>0,Y_b>0$ throughout the active region for $r=76/5$ and all $0\le e_b\le1/50000$. Then $\Phi_N=\mathcal N_0+32ru_bY_b>0$, which together with $\Delta_D$ gives DEC. At the pure joins and beyond, the null tests are zero; pure-cap density is $3\epsilon(1-8r\epsilon)$ in its units, exterior zero. This independently checks the comparison, **not** R22's full DEC transition or uniqueness of its own minimum.

The branch signs in v9 also check directly against R22 (8)–(10): take the absolute radial Jacobian on descent and use vanishing $R_\lambda$ at the turn and pure joins. The core integral $13/27$ gives $B_{\rm cap}>0.872665$ after the step loss $128U_M/50000$, $M_{\rm cap}\le220679/299538$. For $(C_{\rm cap}-B_{\rm cap})/8$ the same core gives $>0.081$, the negative part past $w=9/20$ costs $<0.036$ using the decaying derivative and speed $>3/5$. Thus $C_{\rm cap}>B_{\rm cap}>M_{\rm cap}$. The compensated vector signs at $31/9$ follow independently of the cap DEC boundary. **Not an extension:** the simple spacelike Ricci direction fixes the leaves around the neck and their intrinsic radius. At a stationary active radius the squared radius times $R$ is $6+3(3/2)(-801/400)=-2409/800$, not $-3$. Pure constant-curvature regions lack that simple direction. The cap's `A_complete` is not R20's `A_gh`.

## 5. Domains, applications and request dispositions on v9

**Geometry.** In the planar chart nonzero planar momentum bounds past product length by $e^{\tau_0}/|\mathbf P_\perp|$, hence bounds $\zeta,b$ there. Both normal signs with zero planar momentum give complete crossings, no timelike shortcut by strict product speed. In the full de Sitter fiber all null images are achronal by the exterior Minkowski embedding; extra fixed-normal lines have zero contractions. The floor on $b$ bounds both normal speed and fiber parameter increment on every finite affine interval, giving timelike as well as spacelike and null continuation. Bounded global time controls angular and conformal normal speed, so this **full** time-oriented smooth extension is globally hyperbolic and [12] applies. Not the planar chart, not restoration of a spatial hemisphere.

On the lenses monotone cap differences control the time ratio and the transverse estimate $\sqrt{2\Delta s\Delta v}$ gives interior limits. A fixed-$s$ cap exit is regular at finite affine length. Proper open image, not proper map. Bounded $v$ and its opposite-end bounds force the entire straight complete lines to $v=0$, constant offsets, $\xi<\log2$. Strict timelike increase of $v$ preserves achronality in both full conformal domains. The sheet is not an open tube. Simultaneous unbounded variation of $s$ in both directions on a timelike path would contradict strict increase of $v$; a finite-variation tail bounds proper time. In the full domains nonconstant $\xi$ incurs finite affine cost at least at the negative end: a local AdS continuation exists along the stated tail in (10), not a global sign-preserving completion. The uncut (10) loses NEC. In (12) both ends have divergent scalar curvature; $C^2$ broken-null first exit excludes a regular extension despite null incompleteness. No $C^0$ inference here.

For a globally hyperbolic open cut of the fixed waves the compact intrinsic diamond argument works for **internally connected** endpoints: interpolate spatial 1-Lipschitz paths at fixed Minkowski time. Compactness closes the set of permitted interpolants. A short null step off the reference line therefore forces intervals of half-width $\sqrt{a_w\varepsilon_w}$ at $\pm a_w$, retaining static derivative failures and, for the shift, both bad ends. The AdS NEC comparison excludes the closure of $|s|<3^{-1/4},\xi>\log2$. A positive timelike spare $v$ budget buys a forbidden detour at cost $O(1/a_w)$ even for distinct slopes. Local support in one null plane follows using the upper/lower neighbors, not equal offsets or global support. Removing the future and past of the closed forbidden source at $v=0$ attains the connected central width $3^{1/4}\log^2 2$ about the axis. No WEC recut can retain a complete changing-$s$ generator: the allowed central offsets already have negative density.

By contrast [R23 v7 §3.3](frw-anec-classification.md#33-a-cauchy-w-counterexample-on-the-pure-negative-euler-ray-analytical) `e394562d5e7a` and the [vertex calculation](../../logs/20261229T120003Z.md#L214) `4914ca75e9b1` use a different product. The axis multiplier $u_P=C_Pv_P(1-v_P)$ gives separate divergent reciprocal-square integrals and total $-2C_P^2/3$. The shifted Schouten polynomial has trace $3-8e_2$; positive trace and WEC give SEC, while the transverse pressure beats the end density. I checked the need for the boost bound, uniform first-order correction dominating quadratic Schur loss at the null endpoint and narrowed diamonds, not an extension by strict axis signs alone. Midpoint amplitude $C_P(2+15\sqrt2/4)>11$ already fails the joint ceiling. The star-shaped projection and Cauchy-surface projection give spatial topology, not [11] alone. No separate recertification of every product coefficient or uniform remainder.

**Cross-paper controls.** At [d1e9625](https://github.com/benbromhead/alcubierre_metric/tree/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers) I matched the blobs for R19 v7 `8ba4a7acba89`, A02 v7 `852acfa7821e`, R22, R23 and R24 v7 `4269cb3878d7`. [R19](frw-classification.md) §2 I lines 103–115 requires signs only at $Y_F>0$ for $\alpha>0$; II lines 154–177 uses **global** residual NEC plus $\beta+9\alpha\le0$. For $H=-\tau_F^3,(1,-9)$ the former is vacuous but $N_0(0)=-12$. For $H=-1,(0,0)$ `Om` decreases and `Qf` increases. Constancy, not monotonicity, implies rigidity. The independent §5.4 argument requires full flat $\mathbb R^3$, whole time axis, smooth positive scale, $\beta=0$, global $f>0,D_{kk}\ge0$ and a two-sided complete nonzero null geodesic. Common affine primitive and straight minimizing projections give all-null completeness and a null line. For $v_f=(\log f)'$, $\Theta=2H/a$, the factor $1/3$ follows from $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$. Reciprocal blowup forces zero, without inferring weighted completeness from positivity. A complete generator inside an incomplete cut is insufficient.

[A02 §§7.3,7.5](small-curvature.md) lines 540–582,682–775: at its optima the excluded surface varies as $\log2+s^2/(1-s^2)$; the stationary equation gives the quoted rounded 1.951676 width, not the AdS width. The $-18$ near-critical excess crosses the target by the lower moment bound and increases by the covariance estimate. The $+12$ reassignment gives a negative sum throughout, unlike the throat. Flat tails permit nonzero $\xi$ slopes. At fixed $r_{\rm cut}$ the tilt changes central $v$, not just direction; unit incident time rescales the chart affine parameter by $\sqrt{|\alpha|}(1+m_{\rm cut}^2)/2$. Here a full-wave $y$ tilt at one incoming event divides the average **once** by $U_{\rm in}(1+m_y^2)/2$. The local observer-field energy returns to one and its log derivative squared integrates to minus half the normalized total. No substitution of a projected shooting computation for this identity. [R24 §§4.2–4.3,7.1](non-frw-anec-counterexamples.md) shares the reductions and compensated comparison (especially line 970); its coefficient of the full action is $\alpha_0/2$. Treat these as shared results.

| Requests (R20 prefixes shortened) | Disposition, restricted to v9 |
|---|---|
| M1/P1, v3P3, v4M1, v8P2; R14a–c, R19a/a.1/b | Pass §5. [A08a](flat-frw-rigidity.md) `a16904c0e739` needs $F_{\rm flat}=f-2\beta H^2>0$ globally for $\beta\ge0$ or the $9/11$ cap. The two old $f$-only countertests have $F_{\rm flat}=1/2-2H^2,9-52H^2$. `Om` defined **before** (5), derivative first in (5). R19c–f not discharged for that paper. |
| M2/P4, v2M2/P2, v3M2, v5M1, v8E3; S08e, S10e | Local key, numbered references, escaped bars, $z_P,z,t,\tau_F,\xi_{\rm int}$, $V,\tilde v,V_w$ and root labels pass §§1,5–6. $\partial_{\tilde v}$ null does not make its differential null. Thin space inserted line 672; source inspected, not two-renderer QA or series sign-off. P1 here is a separate header issue. |
| M3/P3, v3M1, v4M3/a, v5M2; R2–3 | Abstract, §§4.2–3 pass quantitatively; failure of both diagnostics for these profiles, not an all-orders criterion, a $9/7$ theorem or a derivative-only no-go. |
| M4/P5, v4P3/a/b, v6P1, v7M2 geometry, v8E4; R4,R6,R11b,R16c | Pass §§2–3.5 as scoped above. Full Lorentzian fiber only. E4 applies [12] only there in this draft. |
| P2,E1,v2M1/P1,v3P1/P2,v5P1,v8P1; R11a | Pass §§4–5: finite wall, state term, cutoff, scheme, scalar transport and physical normalization, [10] and compensated signs. P2 here is optional historical precision. |
| v2P2.1,v3M3,v4P2/a/b,v4M3b,v5P2/P2.1,v6M2,v7P2; R5 | Pass §§4.1,4.4: scalar obstruction, DEC including equality, corrected subtraction, state pressure, vacuum and weighted tests. Do not import stronger moment counts. |
| v7E1/E2, v7M2 stress, v7P1, v8E1/E2 | Pass §§3.4,4.4,5 for product, directions vs tangents, five vs six tests, frequency vs orbit. **Hold** v7E3 and any separate observer precision claim: no shooting enclosure verified or used. |
| v4P1,v8E5; R7,R9,S10a–d | Pass §5. Rebound A02 v7, clock distinction retained. Its `wgh_full` is NEC at arbitrary positive amplitude tolerance; analytical DEC there implies WEC. Here a certified spacelike-normal WEC witness, not first analytical WEC. [A01](anomaly-classification.md) `c2f337d4b3e4` drops Cauchy; [A03](positive-coupling.md) `be56af70e385` closed, both factors positive on 10–28; [A04](open-vacuum-bounce.md) `d7e0f38b0fc8` uses tuned $-3\beta/\alpha^2$; [A07d](closed-frw-rigidity.md) `fee2c88a4ead` needs strict calibration and both limits. G3 is open FRW. Retain non-Friedmann track with one comparison map, no priority, propulsion or pipeline inference; P05 separate. |
| v3M4,v4M2/P4,v5P3,v6M1/P2,v7M1/P3,v8M1/P3; R1,R8,R11c,S12a–c | **Open release**, P3. This supplies one agent role and an independent calculation, not clean replay or human review. S01–05,S08 and R10–19 sibling-only actions stay with their owners, including pulse optimality, hemisphere, prescribed-source, other CAS and historical questions. |

## 6. Primary texts and formal evidence

Numbers 1–13 follow v9. I opened the indicated equations or theorem text, not just abstracts. Comparisons, not historical priority findings.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5) pp. 5,7–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same unit de Sitter slicing, finite pressure law, quadratic correction. Horizon regularity kills the $b^{-4}$ term; positive minimum does not. The cutoff discussion p. 10 neglects the anomaly. Majoranas and $-18$ in **(3.8)**, supersymmetric $d=0$ in (3.9).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3) p. 3 (5): static areal radius, not the slice warp factor.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5) p. 5 (16)–(20): their profile has the minus sign, giving $-2C_0''Y_0$ in v9 §5 notation. Not their nonminimal Einstein–scalar source.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7) pp. 7–8 (28)–(35),(37)–(38), p. 10 V: $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Exact mixed transformation distinct from small localized example on a prescribed background.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12) pp. 12–13 (2.5)–(2.15): massless conformal vacuum, flat RW density $+3H^4=-H^{(3)}_{tt}$ here. (2.9a)–(2.12) fix variation, half action and right-side sign. Not a stress calculation for these domains.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2) pp. 2–3 (1), Condition 1 and discussion: strict printed sign, ordinary plus induced stresses, complete achronal line, self-consistency well below Planck curvature. Neither arbitrary conserved $D$ nor the finite-term convention suffices.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9) pp. 9–11 after (2.9), (2.10)–(2.13): iterative reduction; spurious branches may survive even the reduced equation.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30) §VII pp. 29–31 (VII.2)–(VII.7): reversed metric sign and $\bar R\bar g/2-\overline{\mathrm{Ric}}$. For $b_H^2=x^2+a_H^2$ I get $R=0,Y=-2X=2a_H^2/b_H^4$, $D_{kk}=(1+2\beta X)G_{kk}<0$ far out. Shared throat geometry type, not the residual sign.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3) pp. 3–4 Definitions 1.1–2, CLoc, pp. 6–9 (1)–(3) Lemmas 2.1–4: onto transport here for $-\Box+R/6$, weights one and three, not a stress identity.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2) pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): $v_{\rm CG}=2V_w$, $H_w=2\chi h''$ leaves $-4Z_DJ_D$ in their homogeneous equation. Not their mechanism.
11. [Bernal–Sánchez v3](https://arxiv.org/pdf/gr-qc/0401112v3#page=2) p. 2 Theorem 1.1: smooth temporal splitting for globally hyperbolic spacetime, not a prescribed spatial topology.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1) p. 1 Theorem 1: smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic. One complete null line is not its hypothesis.
13. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7) pp. 7–8 (2.3)–(2.11) and following paragraph: Dirac weights, $-18$ zeta/point splitting vs $+12$ dimensional, Euler 62, arbitrary finite allocation. Their Euclidean action and state are not (16) or a Maxwell calculation here.
14. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2) pp. 2–3 (6)–(8),(15a): Jordan-frame Hessian, separate sign inequalities and opposite displayed flat scalar convention. Not equivalence of matter NEC and effective convergence.
15. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4) p. 4 Theorem 1.6(i) and next paragraph: printed finite dimension $>n$ versus discussion of weighted completeness; I do not rely on resolving that tension.
16. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9) p. 2 (1.1), pp. 9–12 Theorem 3.1(i), Lemma 3.4(i), (3.8)–(3.11): finite excess one, weight $-\log f$ cancels gradient square; ordinary null completeness and a null line, affine support bound $-3/r_{\rm aff}$. R19's direct argument does not invoke this theorem.
17. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730 perturbative constraints discussion; [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) p. 3314 flat vacuum qualification; [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) pp. 1955,1957–58 (10), (32)–(38) and discussion: small-correction selection, not a stability theorem for a reconstructed curved source. Matterless first-order conclusion at zero cosmological constant does not exclude these unreduced solutions.

**S11a unchecked:** DOI metadata only; direct APS PDFs for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) ScienceDirect returned 403. No convention or priority claim based on them. S11b above limited to the comparisons actually opened.

**Static archive check, no Lean runs.** Compared raw SHA-256 with each receipt and sum list and computed Git blob IDs from exact bytes. The public [v8 tree](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs), [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and d1e9625 matched **all nine files each** for the four core projects and corner cert/plane/sym/interface. The [earlier snapshot](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) matched the 36 core files. [Joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) already matches the inputs, but not wedge/corner/shift receipt files; [update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) matches all four. No inference of pre-backfill order from these snapshots.

| Project | Challenge / Main prefixes, root lines | Reported submission → plain/paranoid receipts; Main anchors inspected |
|---|---|---|
| [Wedge](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db` / `4e6f1ddd36`, 270/2451 | 198 → 164/184; 1149,1387,1724,1828,2050,2265,2352: swapped normal, density `pO` with negated coefficients |
| [Corner](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5` / `9a5b4b5255`, 269/3918 | 200 → 166/185; 2357,2848,3352,3536,3714,3771,3833,3879: step derivative, restricted NEC |
| [G3](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f` / `ca9d8488a2`, 272/2078 | 201 → 170/171; 1878,2049,2088: open bounce, first endpoint vanishes at $\beta=0$, not including $-\alpha$ |
| [Shift](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891` / `cf13a5464f`, 273/4446 | 207 → 176/186; 2407,2898,3402,3618,3852–61,4249,4285,4317,4404,4462–88: `LD` multiplies $\eta$, not $g$; both negations use the same witness |

[Common Challenge](../proofs/anec-m2gh-wedge/Challenge.lean) lines 1–221 identical: curvature and law 19–64, two-sided nonzero affine data and AC timelike exclusion 103–134, stress, field equation and integral of **total** 158–191, NEC and one smooth conformal pullback 199–221. WEC 225–237 includes nulls; endpoint tests on locally AC curves with positive time derivative a.e. 247–265 (corner 242–260). Wedge and G3 WEC only, corner NEC only, shift both. No state, extra lines, DEC, derivative test, extension or journal conclusion. [Corner certificate](../proofs/anec-corner-cert/Challenge.lean#L31-L57) 352/355 gives scalar inequalities, one integral and whole-interval nonintegrability, not a spacetime statement. Ancillary pairs 234/248,250/257,266/267 do not clear that gap.

All 16 recorded exits accepted/0, Challenge vs Main, one named theorem, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`; core plain lists nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Plain finishes in table order, paranoid G3 then wedge/corner/shift. Lean `v4.35.0`; Mathlib `inputRev=v4.35.0`, resolved revision, Lake pin and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; all eight transitive URL/revision pairs agree with the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). [Archive warning](../proofs.md): these are unsigned final inputs, not historical binaries or caches. Prior attempts, proof drafts and statement revision trail are internal-only where recorded, otherwise unavailable, not publicly replayable. No independent comparator replay. V9 §6.1 supplies a reproducible metric-to-connection-to-residual recipe with scaled coefficients, including the overlap dust and $2b_D$ clearing factor. I inspected it statically, **did not execute manuscript code**; the calculation below is my own, not Lean.

## 7. Independent runnable calculation

Command: `bun -` with the whole JavaScript block on standard input (observed in isolated Bun 1.5.0 evaluation, no packages or files). Assumptions and normalizations in §§2,4. The first polynomials use small exact dyadic coefficients, then integer interval endpoints on a $10^{-24}$ grid with outward rounding. Exponential Taylor through 18 at $0\le x\le1/5$ costs less than one final grid unit by the first omitted term and geometric tail. For the moments double $1-y^2$ until at least $1/2$, use $\log 2=2\operatorname{atanh}(1/3)$ and the odd series through 51 with remainder $\le(1/3)^{53}/[53(1-1/9)]<10^{-24}$. Monotonicity gives lower right and upper left sums; no logarithm at 1. The derivative signs and monotonicity, **not** endpoint evaluations of $d_*$ alone, justify the DEC bracket.

For the cap the four closed radius ranges are $[1.5,2],[2,2.5],[2.5,3],[3,21.5]$. Off the switch substitute the weighted jets $b_b^{2i}\chi_i=S_b a_i+c_i$ into (13),(14) of R22. Remove the pure term (zero in the null test, $6e_b z_b^4(1-8e_br)\ge0$ in DEC); clear by $b_b^6/S_b$ before closing the last interval. The last interval uses $0\le S_b\le e^{3-2z_b}$. On the switch use the full unscaled jets. For reflected $0<t\le1/16$ bound the step and first three absolute derivatives by $e^{16/15-1/t}$ times $1,2/t^2,2/t^3+4/t^4,12/t^4+12/t^5+8/t^6$, respectively, by logistic differentiation. Each term maximizes at $1/16$ and $e^{224/15}>3000000$ by its first 41 terms. Else differentiate the logistic with sign restored under reflection. The bisection accepts only strictly positive lower endpoints, not point samples.

```js
const add=(...p)=>Array.from({length:Math.max(...p.map(t=>t.length))},(_,i)=>p.reduce((s,t)=>s+(t[i]||0),0))
const mul=(...p)=>p.reduce((a,b)=>add(...a.map((x,i)=>[...Array(i).fill(0),...b.map(y=>x*y)])),[1])
const neg=p=>p.map(x=>-x), d=p=>p.slice(1).map((x,i)=>x*(i+1)), sub=(p,r)=>add(p,neg(r))
const z=[1.5,1],u=add(z,[1]),h=sub(z,[1]),step=(p,j)=>sub(mul(z,d(p)),mul(add([j],mul([2],z)),p))
const v=step(h,2),l=step(v,3),g=mul([8],u,z,z),p=mul([64],sub(l,v)),b=add(neg(p),mul([64],z,v),mul([128],h,u)),k=mul([128],u)
const derivative=(a,c,r)=>sub(mul(add(d(a),mul([r],a)),c),mul(a,d(c)))
const F=10n**24n, I=x=>Array.isArray(x)?x:[BigInt(x)*F,BigInt(x)*F]
const floor=(a,b)=>a/b-(a%b<0n?1n:0n)
function plus(...xs){return xs.map(I).reduce(([a,b],[c,d])=>[a+c,b+d])}
function times(...xs){return xs.map(I).reduce(([a,b],[c,d])=>{
 let t=[a*c,a*d,b*c,b*d].sort((x,y)=>x<y?-1:x>y?1:0)
 return [floor(t[0],F),-floor(-t[3],F)]})}
function div(a,b){let [l,h]=I(b);if(l<=0n)throw Error('divisor');return times(a,[F*F/h,-floor(-F*F,l)])}
const trim=(x,j=12)=>{let t=10n**BigInt(24-j);return [floor(x[0],t),-floor(-x[1],t)].join(':')}
const val=(a,x)=>a.reduceRight((s,t)=>plus(times(x,s),t),0)
function ex(x){let s=I(1); for(let i=18;i;i--)s=plus(1,div(times(s,x),i));return plus(s,[0n,1n])}
for(let [c,j,n] of [[g,0,65416236650],[u,2,38389302813]]){
 let L=derivative(p,c,j),J=derivative(b,c,j-2), lo=div(n,1e12)[0],hi=div(n+1,1e12)[1]
 let D=t=>{let x=[t,t];return plus(times(val(L,x),ex(times(2,x))),val(J,x))}
 let x=[lo,hi],s=div(1,ex(times(2,x))),B=plus(val(p,x),times(s,val(b,x)))
 let a=j?div(times(s,val(k,x)),B):div(val(g,x),B)
 let other=j?k:g,order=j?-2:0
 function jet(m){let P=p,H=b,R=other
   for(let i=0;i<m;i++) {P=d(P);H=add(d(H),mul([-2],H));R=add(d(R),mul([order],R))}
   return plus(times(a,plus(val(P,x),times(s,val(H,x)))),times(j?times(-1,s):-1,val(R,x)))}
 let defect=plus(div(jet(3),jet(2)),-6,div(-3,plus(div(3,2),x)),div(times(3,s),plus(1,times(-1,s))))
 console.log(j?'field':'sum',trim(D(lo),15),trim(D(hi),15),trim(plus(a,j?0:-1),12),trim(jet(2),3),trim(defect,5))
}
function atanh(t){let t2=times(t,t),v=I(0);for(let j=51;j>0;j-=2)v=plus(div(1,j),times(t2,v));return plus(times(t,v),[0n,1n])}
const a2=atanh(div(1,3)),N=16384
function line(i){let m=N*N, n=m-i*i, j=0;while(2*n<m){n*=2;j++}
 const Z=plus(div(3,2),times(j,a2),atanh(div(m-n,m+n))),Z2=times(Z,Z),Z3=times(Z,Z2),t=div(times(4,div(m-i*i,m)),times(Z2,Z3))
 return [div(plus(Z,1),times(4,Z3)),times(t,plus(Z2,-1)),times(t,plus(Z,1))]}
let start=line(0),sums=start.map(()=>I(0));for(let i=1;i<N;i++){let row=line(i);sums=sums.map((a,j)=>plus(a,row[j]))}
let [M,J,C]=sums.map(([a,b],j)=>div([a,b+start[j][1]],N))
console.log('M J C q_avg p_avg',...[M,J,C,plus(div(M,J),-1),div(C,J)].map(t=>trim(t,10)))
for(let [n,h0] of [[-1,1],[2,3],[-76,795]]){let q=div(n,h0),r=n===-76?div(76,5):div(31,9),q1=plus(q,1)
 let total=times(-1,M),field=plus(times(q,J),times(-1,r,C)),finite=times(-1,q1,J),sum=plus(total,times(q1,J))
 console.log(n+'/'+h0,...[total,field,finite,sum].map(t=>trim(t,6)))}
// R22. Jets weighted by b^(2i) off the switch; b=1 for unscaled switch jets.
const A=plus,X=times,minus=x=>X(-1,x),S=(x,y)=>A(x,minus(y)),sq=x=>X(x,x),cube=x=>X(sq(x),x)
const ratio=div(76,5),em=[0n,F/50000n],target=div(106,1000)
function margins(z,b,a,c,t){
 const B=sq(b),H=sq(B),T=X(B,H),Z=sq(z),[u0,i0]=a
 // scaled moment linear and ordered quadratic monomials. Zero pure-cap terms removed.
 const L=(i,m)=>X(a[i],[T,H,B,1][i],m),P=(i,j,m)=>X([T,H,B,1][i+j],m,A(X(a[i],c[j]),X(a[j],c[i]),X(t,a[i],a[j])))
 const g=A(L(0,X(2,Z)),L(1,minus(Z)))
 const n=A(P(0,0,96),P(0,1,-72),P(0,2,-8),P(0,3,8),P(1,1,12),P(1,2,4),L(0,A(X(-2,Z),-128)),L(1,A(Z,56)),L(2,8),L(3,-8))
 const D=A(P(0,0,A(-48,X(-16,ratio))),P(0,1,A(-24,X(-16,ratio))),P(0,2,40),P(0,3,8),P(1,2,4),L(0,A(X(4,Z),64)),L(1,A(Z,8)),L(2,-40),L(3,-8))
 return [S(n,X(target,g)),D,S(X(2,B,u0),i0)]
}
function eMinus(x){let y=ex(div(x,256));for(let i=0;i<8;i++)y=sq(y);return div(1,y)}
function test(z,region){
 let b=S(div(43,2),z),L=A(-1,X(-2,sq(b))),h=[I(1),X(z,L),X(sq(z),S(sq(L),X(2,b))),X(cube(z),A(cube(L),X(-6,L,b),X(-6,sq(b))))]
 let e=X(em,sq(z)),zero=[0,0,0,0]
 if(region===3)return margins(z,b,h,[e,X(2,e,sq(b)),X(2,e,sq(sq(b))),0],[0n,eMinus(A(X(2,z),-3))[1]])
 let s=eMinus(A(X(2,z),div(-61,20),div(1,b)))
 if(!region)return margins(z,b,h,zero,s)
 let x=region===1?S(z,2):S(3,z),y=S(1,x),p,v,w,q
 if(x[0]<F/16n&&x[1]>F/16n)return [I(0)]
 if(x[1]<=F/16n){p=[0n,F/3000000n+1n];v=[0n,F/5000n];w=[-F/10n,F/10n];q=[-60n*F,60n*F]}
 else {let a=div(1,x),c=div(1,y),f=eMinus(S(a,c));p=div(f,A(1,f))
 let g=X(p,S(1,p)),r=A(sq(a),sq(c)),d=X(2,S(cube(c),cube(a))),k=S(1,X(2,p))
 v=X(g,r);w=X(g,A(d,X(k,sq(r))));q=X(g,A(X(6,A(sq(sq(a)),sq(sq(c)))),X(3,k,r,d),X(S(1,X(6,g)),cube(r))))}
 if(region===2){p=S(1,p);w=minus(w)}
 let step=[p,A(X(2,p),X(z,v)),A(X(2,p),X(4,z,v),X(sq(z),w)),A(X(6,z,v),X(6,sq(z),w),X(cube(z),q))]
 return margins(z,1,h.map((a,i)=>A(div(X(a,s),[I(1),sq(b),sq(sq(b)),sq(cube(b))][i]),X(e,step[i]))),zero,1)
}
function cover(l,h,r,d=0){if(d>25)throw Error([l,h,r]);if(test([l,h],r).every(v=>v[0]>0n))return 1
 const c=(l+h)/2n;return cover(l,c,r,d+1)+cover(c,h,r,d+1)}
console.log('cap',...[0,1,2,3].map(i=>cover(BigInt(3+i)*F/2n,BigInt(i===3?43:i+4)*F/2n,i)))
for(const n of [7294867957,7294867958]){let w=div(n,1e10),ew=eMinus(times(2,w))
 console.log('DEC',trim(plus(div(val([-669,-354,1696,1976,496],w),ew),times(-1,val([720,2176,2240,768],w))),12),trim(plus(1,div(plus(div(val([407,262,-492,-248],w),ew),val([-368,352,1088,384],w)),times(128,plus(1,w)))),12))}
```

Observed (`lo:hi` inclusive with the following powers of ten removed). First two rows: derivative numerators at the two endpoints $\times10^{15}$, contact $\times10^{12}$, second derivative $\times10^3$, defect $\times10^5$. Moment and threshold row $\times10^{10}$. Then total, assigned field, finite, sum $\times10^6$ in common reduced units. Cap entries are accepted interval counts. DEC rows give $A_*,d_*$ at the two endpoints $\times10^{12}$.

```text
sum -352210414:-352210413 25145064:25145065 -95458175077:-95458175014 5954591:5954592 1300569:1300570
field -7009618:-7009617 11200683:11200684 5417004353948:5417004354315 35989312:35989313 2914346:2914347
M J C q_avg p_avg 1359997529:1360110558 3849402671:3849804549 6608519132:6609322888 -6467359546:-6466697112 17165856211:17169736327
-1/1 -136012:-135999 -2661526:-2661207 0:0 -136012:-135999
2/3 -136012:-135999 -2019918:-2019614 -641635:-641567 505556:505635
-76/795 -136012:-135999 -10082974:-10081748 -348178:-348140 212129:212178
cap 4447 48 38 135
DEC -83600:-83599 8450481831430:8450481831431
DEC 2609251:2609252 8450481831430:8450481831431
```
