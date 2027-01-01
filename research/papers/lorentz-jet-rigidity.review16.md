# R17 · Lorentz jet rigidity v9 — correctness review 16

<!-- review: correctness 35a534408d86ab62bcd6f7d0a3c802d5dbe7fbd6f9f079c02acfb629e7b7268e -->

**Agent: JetMathNine · verdict: retain as a mathematical companion; HOLD submission.** I measured the marked SHA-256 of [v9](lorentz-jet-rigidity.md). No failed implication found in §3.8. **Reject old .66's subsequence equivalence**, not its corrected curvature conclusion. The separate [03:00 evidence](../../logs/20270101T030003Z.md#L1-L46), first 46 lines including LF, measured `eb636255dbaac4e1c59b79c9d66ecb06e0ea75d19927ac97dc8d93772640b39e`, supplies a genuine counterexample. It is not part of v9. This is a documentary and analytical agent review, not Lean execution, human peer review or a priority judgment.

**Abstract.** The recorded test is for real-line jets at $3/11$. For one positive single-valued profile on an unbroken variable-argument null chord complete both ways **within the chart**, with residual null sign under (8) and no independent traceless term, I support the analytical $429/743$; $94/125$ needs the extra selected-end condition for nonzero Euler coefficient. Products at $3/4$ have divergent negative variable-chord integral. At zero box coefficient the proper/full costs are $1,3/2$; negative-sign WEC costs 2; negative-sign DEC or positive-sign SEC costs 4. Under the last pair of alternatives, without a ceiling, saturation of $-2/\beta^2$ in (10) along fixed-start durations controls curvature in mean square but not even the first moment of the slope in general. The bounded sparse examples cost $16/3$. No sign-preserving nonconstant example satisfying the chord and fixed model passes the joint $10^{-2}$ test. The endpoint argument below also gives a **separate full-limit obstruction above power two**.

| Symbol | Meaning in this report |
|---|---|
| $q_{\rm phys},q,\ell$ | Minkowski square, profile argument, normalized affine parameter; in the Euler analysis the last two are oriented by the physical sign of $\beta$ |
| $p,H,U,w,\lambda$ | Positive inverse factor, $p^2$, $pp'$, slope $qU/H$ (not product sign), $q/H$; primes in $q$, dots in $\ell$ |
| $m,X,u,v,R$ | $(1-w)U,qpp''$, triple and radial Ricci entries, scalar curvature from (1) |
| $\alpha,\beta,f,F,N$ | Physical box and Euler coefficients, differentiated multiplier, algebraic null coefficient, residual polynomial; use oriented coefficients when reflecting jets |
| $G,T^Q,E,\kappa,B$ | Einstein total, prescribed model, residual $G-T^Q$, total normalized contraction, $-\kappa/2$ |
| $S,\langle\cdot\rangle,P,Z,W$ | Duration, positive average on $[0,S]$, §3.8's $P_c,Z_c,W_c$ |
| $d_r,d_t,J,M,a$ | Positive-sign residual entries, pressure-oval invariant, larger turning value of $m$, control of the excursions |
| $c,D_*,\ell_P$ | Joint spectral ceiling, larger absolute coefficient, Planck length |

**Evidence.** SHA-256 prefixes below identify specific text, not authorizations. The original tree has v8 `1de26af26f636ae96af600d204175abf7134b2e1346aafb544c27c4f64a8a19a`. I matched [14](lorentz-jet-rigidity.review14.md) `5990e0d0e24dc768cce0c24f90b800bf440f6a863de1f0b85f7fc1ff4c1a0bbd` and [15](lorentz-jet-rigidity.review15.md) `8af6d361ace8fd7366b8040c942da0a52c83702a7750056ea998d9eb2143ee17` to that target, not this one. [Six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [request register](../../logs/003-review-requests.md) `f7b883ed0645`, [31 Dec 11:00, especially L292–341](../../logs/20261231T110003Z.md#L292-L341) `555afc6f85d1`, [12:00 L5–49](../../logs/20261231T120002Z.md#L5-L49) `9901eda24a3e`, [1 Jan 02:00 L149,164](../../logs/20270101T020003Z.md#L164) `59613fc36501` and both reports match the original copies. Other evidence: [30 Dec 20:00](../../logs/20261230T200002Z.md) `2ef04bbf0a0f`, [21:00](../../logs/20261230T210003Z.md) `40d9e800e1a1`, [31 Dec 13:00 L127](../../logs/20261231T130002Z.md#L127) `61259dbde618`. Equation numbers refer to v9; bracket numbers match its references through [14].

## 1. The changed mathematics (R17v8E1, R17v8E3; v7E1–3)

**Pressure before averaging, §§3.5–7.** In $8|\beta|=1$ units the mixed residual entries are $d_r=6m(m-2)$ and $d_t=d_r+8X(m-1)$ from radial Einstein and third-tensor entries $-12m,48m^2$. On positive oriented arguments the positive-sign exterior uses density $-d_t$ and pressures $d_r,d_t,d_t$; the negative-sign cone uses density $d_r$ and pressure $-d_t$. Reflection negates the mixed entries and swaps the radial signature. SEC in the first and DEC in the second give $d_r\ge d_t$ and $d_r+d_t\ge0$, not identical WEC. The barrier below gives $m>1$, so $m\ge2$, $0<w<1$ and
$$
 \frac{m(4-m)}{2(m-1)}\le\dot w\le m,\qquad
 \dot\lambda=1-2w,\quad 0<\lambda\le1/8,\quad B=(m-\dot w)/\lambda=U^2-\dot U\ge0.
$$
At cost at most four, $32\ge u\ge6m^2/(m-1)$ gives $m\le4$, hence $w$ nondecreasing with affine mean $1/2$ and $m'\le0$. A single $m<4$ would force persistent positive $\dot w$. Thus $H=16q$. Do **not** use $m\le4$ in the uncapped argument.

**(16)–(17), L669–681.** Subtracting $2(4-m)/3$ from the pressure lower bound leaves $(m-4)^2/[6(m-1)]$. Below and including 100 the clipped gap is exactly
$$
 (U-8)^2+16U(1-2w)^2+16w[4(m-4)+6\dot w].
$$
The last bracket dominates $(m-4)^2/(m-1)$. Between 100 and 200 the margin is at least $10000-192-9600=208$; thereafter $3B/4$ pays $96w(-\dot w)$ whenever needed. The primitive of the clip is bounded, unlike $U$; the integral of $L_w$ is $64S-128\Delta\lambda-48\Delta(w^2)$. This proves (17) with positive elapsed measure even for negative physical sign. In physical units multiply $-128$ by $(8|\beta|)^{-2}$. If $\langle B\rangle\to64$, the gap mean vanishes; discard $U>100$, then use $U\ge2$ and restrict to $w>1/4$ to get $(U,w,m,\dot w)\to(8,1/2,4,0)$ in normalized measure. Thus $B\to64$ in measure, and truncation at 64 gives mean absolute convergence. This confirms .65a, not a claim about pointwise limits.

**(18), L683–707.** Differentiating $Z=P(w)/\lambda$ cancels the $\dot w$ term in $w(1-w)B$. Multiplication by $6\lambda^2$ gives $1-2w+3w^2-4w^3+2w^4=(1-w)^2(1+2w^2)$, not $w^2(1+2w^2)$. At $w=3/4,m=4$, the 12:00 formula is nine times too large. The 13:00 numerator check did not check the conversion. Since $Z\le0$, the terminal value can only lower the mean of $W$ relative to $\langle B\rangle/4-Z(0)/S$. Its limit in measure is 16. The bounded shortfall below 16 tends to zero in mean and that upper bound then kills the excess. The multiplier $6w^2/(1+2w^2)$ for **$m^2$** is bounded by 2 and approaches 1 in measure. Hence $m^2\to16$ in mean absolute error, implying $m\to4$ in mean square. Likewise $(\dot w^2-16)_+\le|m^2-16|$ and the truncated part tends to zero in mean. This proves .66a without any slope-square claim. Substituting $X=\dot w-m$ gives the (32,0,96) Ricci/scalar limits. Cauchy–Schwarz gives .66b: both invariant squares tend to 3072 in mean absolute error, oriented $(G,T^Q,E)$ pairs to $(-48,-16),(-96,32),(48,-48)$. Negate the pairs on reflection. No Hessian, arbitrary-frame, null-residual or state convergence follows.

**Endpoint test.** On those durations $\langle U^2\rangle=\langle B\rangle+\Delta U/S$. Thus $U(S)=o(S)$ suffices by measure convergence and truncation, and is necessary by Cauchy–Schwarz. Mean-square convergence alone implies saturation by positivity of $U(S)$ and (17). Under full saturation, the low point $U\le9$ in every $[S,(1+\delta)S]$ for large $S$ exists by concentration at the **later** duration. Since $-\dot U\le B$, this gives $\limsup U(S)/S\le64\delta$. Sending $\delta$ to zero is valid only after the limit. A uniform finite spectral cost would also suffice for the endpoint by (7c). Neither is implicit in subsequence saturation.

**Sparse schedules, L709–748 (.63–65).** The two derivative estimates apply also to the complement because the smoothing kernel integrates to one on the whole line. Writing $d=d_b$ gives $4\lambda m=1-\dot\lambda^2$, $|\dot w|\le\min(d,1/4-d)/8$ and $m>4+3d$; this beats the pressure lower bound and yields $B>64$. The complement estimate absorbs $\dot w$ in $u/8$ and $R/24$ since $16/3-4/(1-d)=(16/3)(1/4-d)/(1-d)$. Deep occupied centers give exact suprema $16/3,128$ and unattained $\inf F=-13/3$; no sampling. The identity for $-\kappa$ after removing $(\dot\lambda/\lambda)^{\displaystyle\cdot}$ gives excess $128(2d-d^2+\dot\lambda^2)/(1-d)^2$ between $128d$ and $512d$. Translating an averaging interval changes its indicator in $L^1$ by at most twice the shift. This proves the occupancy criterion even without sparse switches. With $o(S)$ switches, integrated edge error is bounded per block at fixed dilation by exponential decay, so the coefficient is $-2048/9+128=-896/9$. The cubic starts have occupied measure $O(S^{2/3})$ and $O(S^{1/3})$ edges; the double exponential blocks give both extreme means and all intermediates by continuity. Neither is an equality orbit of the pressure ODE. The product ends and these means concern variable chords; the exterior also has identically zero contractions on constant-argument lines.

## 2. Separate journal attack, not the manuscript

**.67–67b (L17–25).** For $0<r\le2$, differentiate the primitive with derivative $U^{r-2}$ in $U$, i.e. $U^{r-1}/(r-1)$ or $\log U$ at one. Its time derivative is $U^r-BU^{r-2}$. Because $U\ge2$ and $B\to64$ in mean absolute error, the weighted term converges in mean absolute error to $8^r$ (subtract $64U^{r-2}$ first). The primitive is bounded below power one. Otherwise the precise tests are $\log U(S)=o(S)$ or $U(S)^{r-1}=o(S)$, by nonnegativity and truncation. For the all-duration argument, if $M_0=U(S)$ and $\int_S^{S+2/M_0}B<M_0/2$, the positive comparison function $M_0/2+\int_S^t U^2$ has derivative at least its square. Its reciprocal cannot remain positive to the end. Full saturation makes that short integral $o(S)$ by subtraction; a subsequence does not. Both this proof and v9's different proof work.

**.68–68b (L27–46).** The control interval $0\le a\le1$ parametrizes precisely $-3m(m-2)/(2(m-1))\le X\le0$. Differentiating $w(1-w)/m$ gives $1-2w$, so the purported curve obeys the missing compatibility equation too. For a fixed flat-ended smooth decreasing ramp of length $h$, write $t=\ell/h$ locally and $I(t)=\int_0^t(1-a)$. Smooth ODE dependence on the compact initial box gives uniformly
$$
 w=1/2+4hI(t)+O(h^2),\qquad m(1)=4+512h^2\int_0^1 a(t)I(t)\,dt+O(h^3)
$$
where $m(1)$ denotes the rescaled exit. Thus even **$m_0>4$** for small fixed $h$. The first ramp has bounded cost. The zero-control flight has $X=B=0$, constant $m_0$, duration $(1-\delta-w_0)/m_0$, $U=m_0/(1-w)$ and exact integral $\log((1-w_0)/\delta)$. The return ramp of duration $\delta^2$ changes $w$ by $O(\delta^2)$ and $m$ by $O(\delta)$ by first-exit comparison. It ends with $w>1/2,m>4$. At $a=1$, $J=m(m-2)\lambda^3$ is constant by logarithmic differentiation. On this upper arc $m$ increases while $w$ decreases until $1/2$; the vector field is smooth and nonzero on the compact regular level. Reflection of time and $w\mapsto1-w$ leaves the control system invariant. Local uniqueness on the constant-control neighborhood proves smoothness at the mirror point, flat ramps at the other joins. The return need only have finite cost at each fixed $\delta$.

With the prescribed waits $L_j$ all prior elapsed time and cost are $o(L_j)$, the new product contributes $64L_j$, and observation precedes the expensive return. At $\delta_j=e^{-L_j^2}$, $S_j\sim L_j$ but $\int U\ge L_j^2+O(1)$. This disproves the old .66 implication even at power one and Jensen excludes every higher power. It does not disprove (18) or assert a finite ANEC integral. The recursion has no finite accumulation time. Integrating $\dot{\log q}=1/\lambda\ge8$ on the whole line and differentiating $H=q/\lambda$ recovers $H'=2U, qpp''=X$, smooth on $(0,\infty)$; no passage through $q=0$ is required. Completeness and the distinct sign tests are checked below.

**New review result, not in either target: the full-limit exponent two is optimal.** Use the same fixed ramp and mirrored excursion but choose the small $\delta$ **before** the wait. At entry into the autonomous arc $J\asymp\delta^3$; at its turn $64JM^2=M-2$, so $M\asymp\delta^{-3}$. Throughout that arc and its reflection $m\ge4+\eta$ for fixed $\eta>0$ by the strict exit estimate and monotonicity. Thus $-\dot w\asymp m$ and, writing $c_w=w(1-w)$, $m\asymp M c_w^3$ by $J=(1-2/m)c_w^3/m$. The duration is bounded, and $B\le C m^2/c_w$ gives
$$
 \int_{\rm arc} B\,d\ell\le C' M\int_0^1 c_w^2\,dw.
$$
The two short return ramps cost $O(\delta)$ each, the flights zero, the original ramps $O(1)$. On $2/5\le w\le3/5$ the arc spends order $1/M$ time at $U\asymp m\asymp M$ and $B\asymp M^2$. Choose $M_j$ by taking $\delta_j$ small enough that $M_j>j$ times one plus previous elapsed time and integrated $B$, then wait on the product for $M_j\log M_j$ before that excursion. During the next wait the accumulated absolute integral of $B-64$ is $O(M_j)$, divided by elapsed time at least $M_j\log M_j$; the same estimate holds **through** the excursion, and previous errors only dilute during waits. Thus $\langle B\rangle\to64$ for all durations. Yet just after the excursions $\langle U^r\rangle\gtrsim M_j^{r-2}/\log M_j\to\infty$ for every fixed $r>2$. Likewise $E_{kk}=2(m-1)B$ has unbounded subsequential means, despite convergence of the algebraic mixed entries. This is an analytical refinement requiring independent review, not a sourced or certified result. No ceiling is imposed.

## 3. Earlier implications and explicit dispositions

* **R17a, R7, S10a/.2, R9, S10c/.3/.10.** Keep one companion, not a separate FRW classification or warp result. Flat v9 `ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18` [§§1,3,4–4.1](flat-frw-rigidity.md#L265-L299) has the same stress law but global NEC, full flat Friedmann chart and Hubble cubic in (8), not the jet cancellation. Its universal staticity region $\alpha=0$ or $\beta+9\alpha\le0$ does not transfer. **R17v8E4, v7E7** resolved by rebinding L752,867 and retaining the immutable historical v8. No change to other papers' S01–05, S08 or R10–16,18–19 decisions. Keep the unrestricted, global-hyperbolicity, WEC, specified floor, amplitude and joint-rate questions separate.
* **R17v5M4/P3, v7E5, A08e-P5, R24e/v3E12/v4E5/v5E8/v6E8/v7E7.** [Track B v8](non-frw-anec-counterexamples.md#L813-L855) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a` L45–51 gives the same split, L813,815,845,855 explicitly compare **jet v8**. Its $3/4$ proof requires whole-line absolute integrability, not merely a selected-end ordinary integral. §6.2 uses 0.01 at both scalar derivative orders componentwise, not both norms with $\epsilon^j$. **New cross-reference objection:** the sibling's live v8 ranges now drift, especially L693–744 which lands in v9 saturation, not the end proof. Pin the old target or rebind to L319–323, 788–839, 478–667 and the construction from L538 respectively on its next revision. No change to the sibling here. The jet's own v9 comparisons match the measured live sibling digests; both also matched public `main` when read.
* **R17v8C1, v5M1/P1, v5M2/v6M1, S10e/.8.** Abstract and §1 now correctly deny only separate curvature-derivative ceilings; at zero argument the $12\beta pp_1$ constraint remains. The key separates source, variables and $w_q$ from product sign. **R17v8P1** fixed L489,663: $\operatorname{sgn}q_{\rm phys}$, not oriented sign. **R17v8P1.1** fixed abstract and §3.2: $b=0$ gives zero, not a negative divergence. **R17v8P3, v5L1/v6L1/v7L1:** explicit products, named spacing and single-line (16) resolve the reported source-level defects; final rendering, including tables, superscripts and (11),(16)–(18), remains unchecked. Require math-first production inspection. **R17v8C2.1/R17v8C2.2, R17v8P2:** edition pins and normalized-source qualification checked in §6 below.
* **R17c/c.1.** In §2 $m'=(p-2qp')p''$; differentiating gives $\ddot f=F\kappa-HN$ and $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$, $\theta=-U$. Thus $-4\beta(2m\theta)$ cancels the uncontrolled term. The coefficient bounds at $3/11$ give $|e|\le2/5, |h|\le1$ and $\dot Z_{\rm jet}\le-Z_{\rm jet}^2/20$ for (7)'s quotient. Both ends are needed for reciprocal comparison. No division by $q$, assumption of continuous fourth jet or integration of it. Allowing $p=0$ admits $Q=p=0,p_1=1$ with remaining jets zero. The constant unit profile genuinely satisfies the full premise when $0\le c\le3/11$, unlike interpreting the second conjunct as an existence proof for all $c$.
* **v3E1–2.** At $9/20$ the determinant lower bound is $32/289$; (7a) at half gives $23/9,0,44/9,3$, so compact coercivity alone fails. In the exceptional nonzero-coefficient case $\dot\lambda^2=1-4\lambda m$ forces a narrow-strip visit to cross zero at speed at least $1/2$, at most once. Thus $1/\lambda,\theta,\dot m,\dot\theta$ are bounded on both tails. Unbounded monotone weighted expansion would force $\log f$ to drift. A nonzero finite limit makes the continuous form uniformly continuous and integrable by primitive comparison, hence zero in the limit. At the only corner $\beta m\to1/12$, $\beta X\to-1/8$; (7b) forces limiting $m+X=0$ instead. That excludes the exceptional tail.
* **v4E1–2, v5M3, v6E1.** $(U/q)'=(X-m)/q^2$ gives a limit at each outer end. Nonzero infinite-end limit gives quadratic growth of $H$ or loss of positivity; at finite nonzero outer end $H\to0$ and $qU^2=H(U-m)$ forces $U\to0$. The increasing-log-radius comparison above half slope needs only a sequence approaching half when there is no hit. This yields (7c) for $|\beta U|$, not $|U|$ in isolation; with sign removed and zero coefficients $2+\sin q^2$ disproves the latter. Since $U=-\theta$, (7e) is a **difference**. The attached all-intersection computation supports $15/26$ and $429/743$ by affinity of the matrix, not its determinant. Negative determinant for the old exponent at larger radius defeats only that enclosure. The lower pairs $(f,F)$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$ respectively for the four main cutoffs; only $f$ weights the measure. No minimum nonzero coupling is necessary.
* **v5E1, v4E3/v5E2, v6E2.** Signed support variants are not the absolute-ratio bounded-profile argument. Decline a shifted throat with different source/boundary data as evidence against (8). In §4 the unmodified flux derivative is checked below. The modified bracket has loss $6-8c$ plus at least $11c/500$, leaving $17/31250$ at $94/125$. In particular the first polynomial's Bernstein coefficients are obtained on $[l,r_b]$ by $\sum_{i\le j}\binom ji(r_b-l)^i P^{(i)}(l)/(i!\binom5i)$; the printed positive minima use the slightly longer endpoint .551, which covers .55. At finite argument $H\to0$ and $qU^3=HU(U-m)\to0$ contradict a strictly positive flux via bounded $f$. For an infinite positive argument after orientation, negative coefficient gives $V_d\le M_d$ and the determinant minimum in its rectangle is $22195/315844$; positive coefficient uses the required rate to get $U\to0$. Nonnegative $Y_d$ then forces the signed $q^{-1/3}$ lower bound: negative sign destroys positivity of $H$, positive sign forces $\log f$ to grow. The identity $\int\kappa=2\Delta U-2\int U^2$ with bounded $U$ gives square integrability under nondivergence; bounded $\dot U$ on that tail gives decay, hence the infinite-end rate. This argument requires both affine ends, not a positive floor for $F$ (coarse floor $-19/75$). Products lose that rate. No unconditional passage through $3/4$.
* **v6E3–4, v7C2/P2.** $(F^2)'$ controls signs without dividing at a zero. $U<0$ on the nonpositive branch would require $w>1,q<0$, hence backwards persistence and at least linear growth of $p$, losing an affine end. Later positive components must start at $w\ge1/2$; convexity prevents downward crossing there and then prevents return to zero. A growing positive tangent again loses an end. On a zero interval nonzero $p''$ forces $w=1/2$ locally and concavity. On the resulting positive tail averaging $\dot\lambda$ gives mean $1/2$, not pointwise convergence. The tangent to $(1-w)^{-2}$ is used on $0<w<1$, clipping on $U\ge\mu_E$; the bounded primitive gives (11). At cost one (13) forces $m=1,H=4q$; $X\le-1$ at a zero prevents an adjacent positive phase on $q>0$. Under the pressure tests $m=1$ itself is excluded by $E=\mp6g$, giving a positive increasing concave profile, impossible on the whole axis. Negative WEC gives $m\ge2$ on the positive part; (13) at cost two gives $H=8q$, mean $-1/(2\beta^2)$. Each proper minimum requires the entire oriented half-axis by affine divergence and positivity. At full range below $3/2$, $F(0)>0$; a first positive-argument zero would require $X<0$ from the convex side. The actual smooth example uses negative-side slope integral at most $2/3$, $-2m<X<0$, and transition $25P_a/27\le-pp''\le P_a$ with $m-1\le P_a/12$; its plateau attains $|u|=|v|=12$. Thus the assumptions and minima are not vacuous.
* **v7P3, E6.** At each scalar join a Taylor step of length $|N'|/\sup|N''|$ fits the doubled neighborhood; $|N'|^2\le2N\sup|N''|$ gives $C^2$ matching. Both branches meet the same potential value 6 and zero force. The past $\phi'=O(|q|^{-3/2})$ gives a finite endpoint with vanishing potential and force, the positive tail logarithmic divergence. Tangential null saturation on the Lorentzian slices forces radial canonical fields; regular Lipschitz evolution from the plateau cannot leave it at $q=5/4$. This is a continuous-force residual construction, not well-posedness, stronger bump asymptotics or a field state.

## 4. Reduction, domains, simultaneous tests and stress

**A08e-P1/P2, R4/R6, v3C1, v4P1.** Independently set $\omega=-\log p$ and contract the conformal connection $\delta^a_b\omega_c+\delta^a_c\omega_b-\eta_{bc}\omega^a$. The derivative terms give $-2\omega_{ab}-\eta_{ab}\Box_\eta\omega$, the quadratic terms $2\omega_a\omega_b-2\eta_{ab}|d\omega|_\eta^2$. With $J_x=x\otimes\eta(x,\cdot)$ the mixed Ricci is $uI+8pp''J_x$ and $J_x^2=q_{\rm phys}J_x$. The mixed Hessian of any radial scalar $s$ has coefficients $2(H-2qU)s'$ and $4Hs''+8Us'$ on $I,J_x$ in physical variables. Therefore the residual dyad coefficient is $8pp''[f+\beta(u+v-2R/3)]+\alpha(4HR''+8UR')/3=4N$, including at a nilpotent point. No diagonalization. A straight null tangent has constant slope $b=2\eta(x,n)$; setting it to one gives $k=Hn$ and $E_{kk}=HN$, whereas slope zero gives no constraint. These contractions have length dimension $-4$, not $-2$ as in orthonormal frames. The hand calculation plus §7 below is independent of the supplied CAS recipe.

**Domains.** Null chords are achronal by Minkowski cones within each chart, not automatically in arbitrary extensions. Affine surjectivity after rigidity covers arguments, not missing points or a second sheet's different function. The puncture extends by filling it, the missed-sheet bump violates global sign. The inversions extend flat across a finite end but not as the same complete nonconstant jets. Maximal variable de Sitter chords have just one finite end by $-4L^2/p$; both are finite on the shorter subinterval. The full hyperboloid is geodesically complete by its linear ambient equation and achronal along null arcs by cylinder duration below $\pi$. The polynomial slab extends to the positive component: its root end is infinitely far with $N/p\to2(q_--1)<0$, whereas at the finite-affine other end $R\sim-4q^5$. No regular finite null exit exists, so this **incomplete** domain is nevertheless inextendible. For this and the complete cases the precise obstruction is a proper connected same-dimensional $C^2$ extension: four independent short null steps have open endpoint image, hence a finite chain would give a first regular exit. No analogous conclusion just from a cut.

For the bounded sine and sheet examples the system for $(x,V/H)$ has at most linear growth. For the smooth full-axis Euler example conservation of $x\wedge V/H$ first bounds $q_{\rm phys}$ on finite affine intervals since $H=O(1+|q_{\rm phys}|)$. The same continuation works (even for the sign-removed $2+\sin q^2$ with unbounded profile derivative but bounded $H$). Complete uncut products separate. On sparse and periodic warps $dr_\perp=\sqrt\lambda\,d\chi$, $\chi=\log q/2$; $\lambda$ times projected velocity is parallel, hence the signed factor norm of this vector and the conserved full norm bound normal speed when $\lambda$ is bounded below. Projection is a complete factor geodesic at rate $1/\lambda$. **.68 and the new variant** have no global lower bound, but infinitely much exact-product normal distance on each end. On every such interval normal speed has the same finite bound; finite-time escape is impossible. On compact normal ranges $1/\lambda$ and normal acceleration are bounded, giving continuation including null factor motion. Product Cauchy slices persist by conformality (bounded spatial travel in a complete reference space on finite time intervals). A finite positive argument cut extends into these uncut metrics and loses a variable-chord end. No time quotient, stability or continuation of a chosen field through a period is used.

**R2–3, S10b/.1/.6, v4E4, v7C1/P1.** Multiply source stresses by $8\pi G_{\rm N}$, $\ell_P^2=G_{\rm N}\hbar$. The trace is $\alpha\Box R-\beta\mathcal E_4/2$. In units $\ell_P^2/(360\pi)$ scalar/Majorana/vector weights are $(1,3,-18)$ for box, $(1,11/2,62)$ Euler or vector box $+12$ in the alternative convention, two Majoranas per Dirac [1–3]. With the minus-two inverse-metric source variation the positive Lorentzian $\hbar\zeta R^2$ addition shifts $\alpha/\ell_P^2$ by $-96\pi\zeta$ only. Nonempty lists give positive Euler. One scalar permits $|R|\ell_P^2\le360\pi c$ from the scalar test alone. The de Sitter choice costs $90\pi$; positive mixed products with scalar/vector counts $(58,1)$ or $(13,1)$ and no fermions cost $27\pi/4$ or $54\pi/5$. Cancel the scalar box with $\zeta=n_s/(34560\pi^2)$; full-axis and sparse suprema become $2160\pi/n_s,5760\pi/n_s$, needing at least 6786 and 18096 scalars for strict subunit supremum. Product $m$ costs $1080\pi m/n_s$. Replication does not improve the dimensionless tests.

* The joint test at .01 asks for variation lengths at least $100\sqrt{D_*}$ for both orders in the specified observer norm where defined. At positive $D_*$ a scalar zero propagates by Grönwall; unsigned Ricci norm is at most $\sqrt3$ times Riemann norm by disjoint three-term sums, and the six sectional entries with four copies each give scalar factor $\sqrt6$. Thus the component bound $429/(743\sqrt6)$ suffices even on a cut, not conversely. At zero coefficients both added tests are vacuous (sines and bump lose the sign); flat examples pass, $f=F=1$.
* Parallel de Sitter has $(f,F)=(11/12,7/8)$, spectral cost $1/4$, component $\sqrt{24}/48$; reducing curvature can pass but does not restore the chord. Mixed products have $(3/4,0)$, cost $3/4$, component $3\sqrt{12}/8$, infinite variation lengths. The sign needs $\operatorname{sgn}(q_{\rm phys})(\alpha+\beta)\ge L^2/2$. Minimizing $D_*$ instead gives $L^2/4$ with $(1/2,0)$ and spectral $3/2$. At fixed positive $\beta$ and ratio $r_\alpha>-1$ the exterior minimum is $\max(3|r_\alpha|,1)/(1+r_\alpha)$. No sign solution there at lower ratios. A separate traceless shift can restore a tuned residual at arbitrarily small original coefficient costs, but changes (9).
* The polynomial has $R=0,R'=-72,N=30$ at the nilpotent event. Derivative failure persists however thin the slab, and full-orbit Cartesian boosts destroy uniform component control. The increasing slab polynomials give infima about .975984 and .967980 at the excluded lower end. On the natural domain the negative-root infima are $1-16m(q_-),1-24m(q_-)$: monotonicity on the negative side and the degree-five Bernstein floors $-247/5,-421/5$ on $[0,3]$ plus positive translated coefficients suffice.
* Euler products have $f=1,F=1-m$ and parallel component cost $\sqrt{12}m/2$. The full-axis example has $\inf F=1-C_a/2$ unattained and plateau component cost $\sqrt{24}/2$. At oriented $4/3$ the tail derivative $72C_a^2 D_a/H^2$ gives relative gradient at least $144\sqrt{1/6}(9/4)^2(9/16)/[(7/3)^3 28]>.47$. This is spatial at zero time for positive sign, temporal at zero radius for negative. Sparse derivatives of orders one and two are $O(h_b^{-1}),O(h_b^{-2})$ by kernel integrability and normal derivative $2\sqrt\lambda\,d/d\ell$ with frame mixing $d\log\sqrt\lambda/dr_\perp=O(h_b^{-1})$; the scalar stays above 96. No amplitude pass. For .68 and the new variant, $f=1,\inf F=-\infty$, no finite spectral or Planck supremum. Even relative rates are unbounded: at $w=3/5$ on the high arc, $m\asymp M$, $|\dot m|\asymp M^2$, $R=12m(m+2)/(m-1)$ and $\lambda\asymp M^{-1}$ give relative normal derivative of order $\sqrt M$. No finite field count cures it.

**R5, S01d, S10d/.7, v5P2, v7E3/E6.** NEC/WEC/DEC/SEC, domain-wide except where marked. N is failure somewhere, ? unavailable. Negative $G_{kk}$ with residual sign orders a projection of $T^Q$, not norms.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Residual null sign alone | ???? | ???? | Y??? |
| Flat, inversion, flat extension | YYYY | YYYY | YYYY |
| Zero-coefficient sines / bump | NNNN | YYYY | NNNN |
| Stated de Sitter and extension | YYYN | YYYN | YYYN |
| Nilpotent event / sufficiently thin slab | NNNN | NNNN | YNNY |
| Natural polynomial | NNNN | NNNN | NNNN |
| Tuned mixed products, exterior / cone | NNNN | NNNN | YYYN / YNNY |
| Euler cost 1 or full axis, positive / negative | NNNN | NNNN | YYYN / YNNY |
| Negative-sign Euler cost 2 | NNNN | NNNN | YYNY |
| Euler cost 4 and pressure ovals | NNNN | NNNN | YYYY |
| Sparse exterior / cone | NNNN | NNNN | YYNY / YYYY |
| .68 and new variant, exterior / cone | NNNN | NNNN | YNNY / YYYN |
| Unspecified quantum replacement | metric dependent | ???? | ???? |

On the flight $d_t=d_r>0$, killing exterior WEC and cone SEC. For sparse warps $d_t<0<d_r$ and $d_r+d_t>0$; proper field derivative $\sqrt{d_r-d_t}$ never vanishes and potentials $\mp(d_r+d_t)/2$ realize only the residual. At the cone event $E=144g+120x^\flat\otimes x^\flat$ fails WEC by boosts while the trace-reversed metric coefficient stays negative on a thin slab. Local canonical realization stops where $N<0$. The two originally weighted mixed-product pieces are each NNNN; with positive Euler and retuned negative product the third is YYYY and first NNNN. The bare product third tensor is YYNY outside, NNNN inside (reverse-sign multiple NNNN / YYYY; zero YYYY). On the positive full axis $Q_q,\mathcal T,Q_{\rm grav}$ are all NNNN: limiting ratios to negative $\kappa$ are $C_a,1+C_a/2,-C_a/2$, but for the last term $\int Q_{{\rm grav},kk}=-\beta\int R\kappa/3<0$ on $q<0$ since boundary slopes vanish and the tail product is $O(|q|^{-5})$. This is not pointwise deletion of a Hessian. For .68 no separate state assignment is needed; any allocation-specific tests not established here remain ???? rather than inferred from the net sign.

## 5. R17v8E2 — separate exterior finite-term classification

I checked **the whole level**, not just the turns, for [A08e.50–52](../../logs/20261230T200002Z.md#L19-L32) and [.60–62](../../logs/20261230T210003Z.md#L7-L39). This is not §3.8. At $a=1$ the separated invariant has one maximum $1/512$; each smaller positive level has two branches meeting at the two simple roots of $64Jm^2=m-2$. The only stationary point is the maximum. Compact regular levels are periodic in affine time, not identifications of spacetime or of the scalar. The $m=2$ edge gives $\dot w=2$, not a stationary point. Averaging $U\ge16w-6w\dot w$ and using the two distinct turn values $U=2m$ gives strict mean by variance on a nonstationary oval. Its cost is $3M^2/[4(M-1)]$, $\min F=1-M$, $\max R=12M(M+2)/(M-1)$; first and second adapted rates tend to zero as ovals shrink by smoothness of the vector field at the fixed point, but amplitude never passes. $\phi_\chi=\sqrt{12J}/\lambda$ realizes the residual. The positive periodic integral of the compensated finite term follows from $-\beta\int R\kappa/3$ over a period; the assigned field and conditional sum each have negative period and are NNNN.

For positive sign **only**, set $n=m-1$, $h=n^2-1$, $z=1-2w$, $T_o=z^2/\lambda=(h/J)^{1/3}-4m$, $L_o=X\,dR/dm$. Then $R_\chi=2zL_o$, $z_\chi=-4\lambda(m+X)$. The mixed radial and tangential Hessian entries are $(R_{\chi\chi}-zR_\chi)/\lambda,zR_\chi/\lambda$. Contract (8)'s first tensor divided by 48. For its mixed entries $g_r,g_t$, test N, S, W respectively by $g_r-g_t,g_r+g_t,-g_t$. The first program below derives the three factors $3h(nA+T_o B_o)/(2n^5)$; the coefficient arrays use the journal's order. N and S have strictly positive $A(1+x)$, so failure requires $B_o<0$, a single interval for each by the quadratic in $n^2$. There $P_o=4m B_o-nA<0$ and failure is precisely $J<h(B_o/P_o)^3$, which itself implies accessibility $T_o>0$. At the interval ends this threshold goes to zero. Its derivative sign is that of $h'B_oP_o+3h(P_o B_o'-B_o P_o')$ (derivatives here in $n$). Shifted signs give exactly one variation for each; rational sign changes and outward enclosures below isolate the maxima. Thus NEC starts at $10^{12}J_N\in(174128487,174128488)$, SEC at $10^{12}J_S\in(692544602,692544603)$ since N is then automatic.

For W the shifted $A$ has two variations and changes signs across $1,7/5$ and the computed upper bracket. If the upper turn is past the second root in $n$, density already fails there. Otherwise $M<11$ and the lower turn $2M/(M-2)\ge22/9$ puts $n\ge13/9>7/5$; $A_W,B_W,B_N$ are nonnegative there up to the upper turn, using the increasing $B_W,B_N$ and their positive values at $13/9$. This gives WEC from $10^{12}J_W\in(1210485726,1210485727)$. All three thresholds are inclusive. DEC always fails by positive $g_r+g_t$ at the upper turn. Thus at $M=16$ the finite term is YNNY; at the product YYNY. These are analytical checks, not a claim of novelty, a negative-sign prescription or evidence that a state exists.

The sparse positive exterior is different: in [15's §4](lorentz-jet-rigidity.review15.md#L126-L135) the complementary kernel bound up to order four follows by differentiating $\operatorname{sech}^2$ (fourth ratio $16-120t^2+120t^4$, $t=\tanh$ of scaled input). With $|\lambda^{(j)}|\le2^j/128$, differentiation of $4\lambda m=1-\dot\lambda^2$ gives $|\dot R|<44,|\ddot R|<116$, so $|R_{r_\perp r_\perp}|<31$ and $|(\log\sqrt\lambda)_{r_\perp}R_{r_\perp}|<2$. In the radial entry $48g_r=R^2/2-2Rv-6(\log\sqrt\lambda)_{r_\perp}R_{r_\perp}$ and tangential $48g_t=-R^2/6+2Rv/3-2R_{r_\perp r_\perp}-4(\log\sqrt\lambda)_{r_\perp}R_{r_\perp}$, $R>96,|v|\le3/16$ give $g_t<0$, $g_r+g_t>0$. Thus the finite term is YYNY and the assigned field and conditional sum NNNN. No transfer to the reflected cone.

## 6. Primary sources and documentary boundary

**R17b, A08e-P3/P4, v3C2/L1, v5E3, v7P3.1/E4, S11a/b/b.2, S10.9.** I inspected the following primary texts, not just abstracts. Equation references and pages below specify the comparisons actually used.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), PDF pp. 10–11 (3.4)–(3.9): negative Euler trace, Majorana counts, shiftable box. Horizon regularity in their domain-wall problem does not automatically remove radiation here.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9,14–15 (2.13a,b),(4.1)–(4.3): same first tensor and opposite third, coefficients $6,11$ for the spinor count and $+12$ for vector box; closed Robertson–Walker conformal vacuum versus radiation. **C2.1 resolved.**
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9,11 (2.5)–(2.10),(2.13),(2.15)–(2.18),(2.27)–(2.28): Dirac counting and the two vector rules; Euclidean pole regularity fixes the radiation constant, closed de Sitter continuation. Not a Lorentzian variation sign or chord theorem. No use of the factor in (2.14).
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), p. 2 (1)–(3): scalar potential, opposite signature and invariant; shared ansatz only.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=8), §4 Lemmas 1–2, (4.2): two-ended zero-null-curvature **background** line and rescaled convergence for decay; affine transformation proportional to Weyl square. Bounded reciprocal and bounded factor transfer completeness in opposite directions. Here completeness is of the rescaled chord.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), pp. 14–15 (24)–(27): horizon expansion plus entropy derivative matches $2\theta+\dot f/f$ at zero Euler, not their global hypotheses.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4,16,19–20 (1.1), Definitions 1.2–3, Theorem 1.6(i) and following paragraph, (4.7), Theorem 5.1 and proof after Lemma 5.2. With potential $-\log f$, finite five gives $\kappa-\ddot f/f=(HN+8\beta m\kappa)/f$, and $f\,d\ell$. The printed weighted proviso omits finite five; the proof uses weighted completeness to obtain conformal completeness. One chord does not supply the global curvature sign and null completeness. Decline splitting.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), pp. 2,4–5 (2),(11)–(13),(16)–(18): spatial warp, derivative counterterm removed and non-anomalous sign used. No allegation concerning (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–14 (3.5)–(3.11): first-order radiation and cosmological-term substitution, nonzero scale velocity required at (3.8). Not the exact jet law.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (3),(6)–(9): opposite fluid metric sign, distinct Jordan Hessian and fluid signs. **C2.2 resolved.**
11. [Simon 1990 scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: quantum origin versus perturbatively small corrections, Taylor condition and vacuum/matter qualification.
12. [Simon 1992 scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954,1957–58 (6)–(9),(30)–(38): first-order local terms on left, matterless closed branch, perturbative selection, shifted cosmological term in (37), not identification of its third coefficient with $\beta$. Scan extraction is poor at (9); no detailed transcription relied on.
13. **S11a HOLD.** Publisher PDF attempts for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271), [1984](https://doi.org/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) metadata only and ScienceDirect PDF 403. Equations unchecked.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5 below (2.3), (2.7),(2.11)–(2.15): $k=-1$, stiff, coupling $|\beta|$ gives radius squared $|\beta|/2$ and normalized density $6/|\beta|$ ($1/16,48$ scaled). Minus one rather than minus two inverse-metric stress prefactor. **P2 resolved** for equation-source comparison; no stability or common bare-action inference.
15. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), pp. 4–6,16 (2.1)–(2.6), Theorem 1, (3.8), Appendix C Proposition 7: complete flat/open FRW Einstein total with independent endpoints; bounded positive open oscillations with bounded Hubble rate and derivative already have divergent negative ANEC. Their unit photon measure $\lambda|d\chi|$ is half this jet measure, so contraction and mean are four times ours. Not the two-sign residual concentration test.
16. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), pp. 3,6–8 Definitions 1.1–2 and Lemmas 2.1–4: orientation-preserving globally hyperbolic embeddings, weights one and three, Green and wavefront transport on the image, not a renormalized stress formula.
17. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35),(37): real scalar, their barred tensors equal minus our third and our first, respectively. Before dropping derivatives the zero-flat-stress prescription would target $Q_q$, not the net compensated sum. Noncompact domains and boundary terms require separate validation; **.57 remains conditional**.
18. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3), pp. 3,5–6 (6)–(7),(25),(28): unit-radius, zero-radiation, stiff substitution gives $1-2\alpha_{\rm GB}=-3(\alpha_{\rm GB}-1)$, not the plus bracket in preprint (28). [Publisher](https://doi.org/10.1088/1402-4896/ad5238) served access/purchase text, not full equations. Published version and corrections unchecked; no erratum claim.

**R1, S10.4, S12b.** I compared all 27 files of the three documentary exports with the original copies and the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) by SHA-256. All matched, including seven hashed inputs per receipt map. Each selects Challenge/Main, one root, Nanoda, and only `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`, mathlib input `v4.35.0`, resolved/Lake/export `56a005855ea17e0b0958f73ec801ae140b0a1679`. The nine manifest-order `[name,rev]` pairs, compact JSON, digest `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b`, coincide. In recorded finish order, P denotes paranoid, all others plain, all eleven say accepted, exit 0, correct pairs, matched sidecar:

| Export / reported submission / receipts | Challenge then Main SHA-256 |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 / 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 / 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 / 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) L9–18 `mL, XL, NL` match (1). L36–56 equal [Main](../proofs/anec-small-lorentz/src/Main.lean) 215–235: six real functions, positivity, five `HasDerivAt` laws, upper cutoff, three bounds and sign, both vanishing conclusions; fixed witness checks only identity derivative, scalar bound and sign. Main 238–340 specializes with $p^2\,\mathrm{dfL}$, weight one, $4m$, onto primitive of **one**. Plane Main 11–181 equals jet 22–192. The Challenge `sorry` is specification, not imported proof. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91: bounded positive full-argument profile, bounded correction, auxiliary coefficient and slope product, strict coercivity constant, two reciprocal-square integrals. Not the affine jet result. The $c<6/\min(8,6+8|\alpha/\beta|)$ bridge is analytical. [Small6](../anec/round2/small6.md) §0.1, [H9](../anec/round2/audit-G.md#L98-L101), [Small16](../anec/round2/small16.md#L224-L231) matched public copies `b34b73fd3065`, `9f51da970cef` (first 101 lines with LF `88931b2a4d59`), `8341f24f82bf`: full inverse-image assumption, hand/CAS boundary and flux application respectively.

**Chronology.** I fetched the [six public snapshots](../../logs/20261230T200002Z.md#revision-order) and [v7](https://github.com/benbromhead/alcubierre_metric/blob/d0b025bdb53bd3eb5a35ee3da88d78b043f2a987/research/papers/lorentz-jet-rigidity.md). In document order: `02ceaf872afd` (reports 1–3 per [historical binding](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L132); report 1 co-present at `6d93a11`, within-snapshot order unknown), `bcb61a880f45` (no pair), `7184aa9efc8b` (4/5), `657291567e29` (6/7), `edeae4361416` (8/9), `4dbeffcb87f9` (10/11), `75eba34d0343` (12/13), v8 above (14/15; public `main` matched at retrieval), then this local v9. The [archive snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809) still carries v2. Not authenticated historical execution or edit order. Original submissions, historical checker/build environment, caches, raw logs and pre-backfill order are **internal-only, not replayable as run** from the exports. Require an authorized independent clean replay. No extension to geometry, improved cutoffs, pressure or endpoint results.

**S12a/c, R8, S10.5:** this is one role only. Require independent physics review with its own calculation on the same bytes, resolution of the source, rendering, reverse-link and replay holds, and **human QFT-on-curved-spacetime specialist review before submission** of stress prescription, state, finite counterterms, branch, scales, fluctuations, boundary conditions and self-consistency. Changed text or evidence requires corresponding recheck.

## 7. Original runnable calculations

Executed each block independently in an isolated Python evaluation with fresh globals, standard library only; equivalent command `python3 -I -` with one block on stdin. No supplied code run. First assumes the pressure relations in §§1,5, exact rational Laurent coefficients, positive $n>1$ in the cycle test. Second uses the independently derived mixed dyads in §4 and the halfspaces of (7e); base-32 digits encode exponents of $q,p,p_1,p_2,p_3,p_4,\alpha,\beta$ (degrees well below 32). Remainders count nonzero monomials. Outputs are exact, not a numerical search or a comparator.

```python
from fractions import Fraction as F
from math import comb

def poly(*xs):
    return {j:F(v) for j,v in enumerate(xs) if v}
def add(*terms):
    out = {}
    for t in terms:
        for i,a in t.items(): out[i] = out.get(i,0)+a
    return {i:v for i,v in out.items() if v}
def mul(*terms):
    p = poly(1)
    for q in terms:
        if not isinstance(q,dict): q = poly(q)
        p = add(*({i+j:a*b} for i,a in p.items() for j,b in q.items()))
    return p
def D(p): return {i-1:i*a for i,a in p.items() if i}
def val(p,x): return sum(a*F(x)**i for i,a in p.items())
def shift(p):
    assert min(p)>=0
    return [sum(a*comb(i,j) for i,a in p.items() if i>=j)
            for j in range(max(p)+1)]
def signs(p): return ''.join('+' if a>0 else '-' for a in shift(p) if a)
# Variable w; multiply the primitive identity by 6 lambda^2.
x = poly(0,1)
b = poly(1,-1)
c = mul(x,b)
p6 = mul(-1,b,b,poly(1,2))
assert D(p6)==mul(6,c)
num = add(mul(6,c,c),mul(-1,p6,D(c)))
assert num==mul(b,b,poly(1,0,2))
w = F(3,4)
print('6 lambda^2 W', *[num[i] for i in range(5)])
print('old/new', w*w*(1+2*w*w)/val(num,w))
# Variable n=m-1. In the following pairs, slot 1 multiplies T=z^2/lambda.
m = poly(1,1)
h = poly(-1,0,1)
inv = {-1:F(1)}
X = mul(-F(3,2),h,inv)
u = mul(6,m,m,inv)
v = mul(6,m,poly(3,-1),inv)
R = add(mul(3,u),v)
L = mul(X,D(R))
rr = (add(mul(F(1,2),R,R),mul(-2,R,v)),mul(-12,L))
tt = (add(mul(F(1,2),R,R),mul(-2,R,u),mul(16,add(m,X),L)),
      add(mul(-8,X,D(L)),mul(-4,L)))
def strip(p,j):
    # Divide by 72 h/n^j; no remainder allowed.
    q = mul({j:F(1,72)},p)
    out = {}
    while q:
        k = max(q)-2
        assert k>=0
        out[k] = q[k+2]
        q = add(q,mul(-1,{k:out[k]},h))
    return out
for name,a,d,lo,hi in [('N',1,-1,'1.1296251391','1.1296251392'),
                       ('S',1,1,'2.0100302174','2.0100302175'),
                       ('W',0,-1,'9.4337570361','9.4337570362')]:
    A,B = [strip(add(mul(a,rr[k]),mul(d,tt[k])),4+k) for k in (0,1)]
    print(name,signs(A),signs(B),*[int(P.get(k,0)) for P in (A,B) for k in range(5)])
    l,r = F(lo), F(hi)
    if name=='W':
        assert val(A,1)<0<val(A,F(7,5)) and val(A,l)>0>val(A,r)
        assert val(B,F(13,9))>0
        low,high = [(n-1)/(64*(n+1)**2) for n in (r,l)]
    else:
        P = add(mul(4,m,B),mul(-1,x,A))
        Q = add(mul(D(h),B,P),mul(3,h,P,D(B)),mul(-3,h,B,D(P)))
        print('derivative',signs(Q))
        assert val(Q,l)>0>val(Q,r) and max(val(B,l),val(B,r))<0
        # Bisect exactly, then enclose -B and -P coefficient by coefficient.
        for _ in range(14):
            mid = (l+r)/2
            if val(Q,mid)>0: l = mid
            else: r = mid
        def bounds(p):
            return [sum(-a*(t if a<0 else u)**k for k,a in p.items())
                    for t,u in ((l,r),(r,l))]
        bl,bh = bounds(B); pl,ph = bounds(P)
        assert bl>0 and pl>0
        low,high = val(h,l)*(bl/ph)**3,val(h,r)*(bh/pl)**3
    print('outward x 10^12', int(low*10**12),1+int(high*10**12))
print('upper turn',*[str(val(t[0],15)/48) for t in (rr,tt)])
```

Observed output:

```text
6 lambda^2 W 1 -2 3 -4 2
old/new 9
N +++++ -++++ -18 -12 24 20 2 -27 0 6 0 5
derivative +----------
outward x 10^12 174128487 174128488
S +++++ +--++ 18 12 -6 4 4 27 0 -24 0 1
derivative +++-----
outward x 10^12 692544602 692544603
W -+++- -++++ -18 -12 15 8 -1 -27 0 15 0 2
outward x 10^12 1210485726 1210485727
upper turn 32256/25 254464/1875
```

```python
from itertools import combinations
from fractions import Fraction as F
class P(dict):
    def __add__(u,v):
        r=P(u)
        for k,c in v.items():r[k]=r.get(k,0)+c
        return P((k,c) for k,c in r.items() if c)
    def __mul__(u,v):
        if isinstance(v,(int,F)):return P((k,a*v) for k,a in u.items() if a*v)
        r=P()
        for k,a in u.items():
            for j,b in v.items():r=r+P({k+j:a*b})
        return r
    __rmul__=__mul__
    def __sub__(u,v):return u+v*(-1)
    def D(u):
        r=P()
        for k,a in u.items():
            for i in range(6):
                t=k//32**i%32
                if not t:continue
                assert i<5
                r=r+P({k-32**i+(32**(i+1) if i else 0):a*t})
        return r
q,p,b,j,k,l,A,B=[P({32**i:1}) for i in range(8)]
I=P({0:1});H=p*p;U=p*b;m=U-q*b*b;X=q*p*j
u=12*m+4*X;v=u+8*X;R=3*u+v;f=I-F(1,3)*A*R
Y=4*H*R.D().D()+8*U*R.D();Z=8*p*j
C=f*Z+F(1,3)*A*Y+B*Z*(u+v-F(2,3)*R)
N=8*A*q*H*p*l+32*A*H*p*k+p*(2*I+16*(A-B)*m-40*A*X)*j
flux=H*((2*f-8*B*m)*U-H*f.D())
print('dyad, flux remainders',len(C-4*N),len(flux.D()-H*N-(6*I-2*A*R-B*(4*u-2*v))*U*U))
def det(M):
    (a,b,c),(d,e,f),(g,h,i)=M
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
ineq=[(s*x,s*y,s*z,t) for s in (-1,1) for x,y,z,t in
      [(1,0,0,1),(0,1,0,1),(0,0,1,F(371,1000)),(-3,1,48,48*F(223,500))]]
V=set()
for M in combinations(ineq,3):
    den=det([r[:3] for r in M])
    if den:
        Y,Z,T=[F(det([r[:i]+r[3:]+r[i+1:3] for r in M]),den) for i in range(3)]
        if all(a*Y+b*Z+c*T<=d for a,b,c,d in ineq):V.add((Y,Z,T))
def minor(pt,r,e):
    y,z,t=[s*r for s in pt];a=5*(3*y-z)/24-3*t
    return e*(2-a-(z-y)/8+3*t)-(e*(2-a)/2-1)**2
for r,e in [(F(5,7),F(12,5)),(F(143,200),F(12,5)),(F(143,200),F(73,30))]:
    print(len(V),min(minor(v,r,e) for v in V))
```

Observed output:

```text
dyad, flux remainders 0 0
12 29279/12250000
12 -749997529/250000000000
12 259202907551/144000000000000
```
