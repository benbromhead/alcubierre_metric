<!-- review: correctness 8ba4a7acba89fe5f9f181446e1a7c2c2a6a498de3a9e50386b2e1f6c076e061b -->
# R19 · v7 independent correctness review

**ChartCorrect · GPT-6.3 Astra · mathematical correctness agent. Verdict: support the scoped mathematical results; minor clarifications, HOLD submission.** I hashed [v7](frw-classification.md), 155,312 bytes, SHA-256 `8ba4a7acba89fe5f9f181446e1a7c2c2a6a498de3a9e50386b2e1f6c076e061b`. This is not peer review, a Lean certificate, a new proof run or specialist approval. The calculations below are independent, using isolated in-memory arithmetic; I ran no code from the evidence.

## Abstract

I found no counterexample to either scalar kernel, to the whole-axis flat classifications with **global** residual signs and a two-sided complete null geodesic, or to the analytical bracket $117819/59273<c_{\rm flat}<2.47975$. The two-term large-ratio limit survives my attack; a positive load can still improve on zero residual (separate journal analysis below). At the second III pair the two-sided field construction breaks at the sharp transfer ceiling, about $0.167224$ ppm in $h^2$ units, despite DEC. For the five closed recipes I checked **every** listed polynomial on every eighth at both ends of each segment and both types of transfer extrema, including the **4096**-cell certificate. The best fractional ceiling is between 8875 and 8876 ppm of $\beta$, not at a paired endpoint. None of the fixed-law negative FRW witnesses establishes simultaneous $A\le9/11$, $D_1,D_2\le.1$. I would retain the analytical results separately from the chart records.

## 1. Requests and evidence

* **R19v7M1 (minor, §§3.2, 5.1).** In the fixed-ratio lower estimate, say explicitly that from a transverse zero use arbitrarily small **positive** starts just after it by strict growth of $a^3\partial_Ap_A$. This avoids integrating through the singular lower endpoint in the displayed $1/\zeta^2$ term. No new hypothesis or zero-density premise is needed. In the key $y_A$ should also be described as signed in that comparison, with $u_A=\sqrt{y_A}$ only on A. The text already makes the switch locally. Keep $C_A$ (derivative bound in this draft) distinct from the journal's cost if that comparison is ever integrated.
* **R19v7M2 (minor, §5.4).** In [24] the instruction to replace $x_f$ by $\theta_f$ applies to the printed **(3.9) as well as (3.8)**. Indicate both and that the reciprocal derivative is in backward distance; the ordinary forward inequality has the opposite reciprocal sign. The stated support estimate and the direct argument are correct. Prefer explicitly separating the equation numbers from the references when citing (1.1) in [24].
* **R19v7M3 (release hold).** Recover the original ordered proof, dependency and checker evidence and independently replay the pinned inputs; authenticate unresolved source pages and editions (§§6–7). Require independent physics assessment on the same bytes and independent **human specialist review in quantum field theory on curved spacetime before submission**. A missing or illegible source remains unchecked, not refuted. Neither this report nor a second agent closes this hold.

I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, the [original](frw-classification.review.md) `4eb767a99628`, v6 [physics 11](frw-classification.review11.md) `2d4e48c48b2f` and [correctness 12](frw-classification.review12.md) `1c10509d891e`, and the [00:00 disposition](../../logs/20261230T000002Z.md#frw-comparison-review) `bd43f555ea15`. SHA prefixes for Dec 30 later evidence: [02:00](../../logs/20261230T020002Z.md) `093368496514`, [04:00](../../logs/20261230T040002Z.md) `f717d400b929`, [08:00](../../logs/20261230T080002Z.md) `2518270b463b`, [09:00](../../logs/20261230T090002Z.md) `435f4c61306f`, [15:00](../../logs/20261230T150002Z.md) `76deaf0a9fdb`. The missing report 10 is not a vote. These sources locate objections, not proof by agreement.

| Request (R19 unless indicated) | Disposition on these bytes |
|---|---|
| a, a.1; b, M1/P1 | Met: conditional I vs global II, neither necessity nor automatic constancy; direct splitting and A09b.15 checked below. |
| c, d, M2/P2 | Met: directional, genericity, open-subset and bounded-log qualifications; both central ranges and integrated excess. |
| M3/P4, P3 | Met: both natural extensions, short exits, scalar **derivative** and wall reversal. |
| v3 M1/P1, M2, M3/P2, M4/P3, P4 | Met: full action, two-end proof, WEC from I only for total, distinct chart projects, closed vacuum/branch caveats. |
| v4 M1, M2/P1, M3/P2, M4 | Diagnostic and isolated-ray scope retained, signs clarified. Historical glyphs/replay still subject to M3 above. |
| v4 P3, P4/P4.1, E1 | Met: actual vector choices, pointwise vs integrated signed comparison and distinct analytical brackets. |
| v5 M1/P2, M2, M3/P1/E1, M4/E2 | Met: zero vs positive transfer and endpoint changes, intervening comparison, original-model tests, rescaling and non-transfer of allowances. |
| v5 P3/P4, E3–5 | Met: compensation, coordinate maps, band and speed checks, reversal vs crossing, nonintegrable tails. Old WEC gap superseded. |
| v6 M1 | Fixed: $d_f,d_{\rm list},\omega_f,P_b,C_r$; M1 above is a different local clarification. |
| v6 M2 | Fixed: abstract's flat $9/11$ scope and III regime; coefficient contact only at fixed speed. |
| v6 M3 | Fixed: oriented interior maximum, truncated primitive and constant chosen before cutoff. |
| v6 M4 | Qualification present; authentication and independent replay open. |
| v6 P1, P2, P3 | Met: [22–23], periodic extension limited to specified strict transfers, III interior sample distinguished from a bound. |
| v6 E1 | Supported for small positive slack, both arms. Not using the stronger later all-slack claim. |
| v6 E2 | Supported: both sharp III ceilings and contact obstruction, endpoint differentiability, also the barotrope probe outside the draft. |
| v6 E3 | **Full check completed** (§4 and code). |
| v6 E4, E5 | Supported: A, WEC/DEC seam, rising starts, uniform second term. |
| v6 E6, E7 | Supported only on the specified reduced orbit and distinct unreduced allocation, not as a state theorem. |
| e, f | Open as M3 above. |

| Local symbols (others as in the draft) | Meaning |
|---|---|
| $s,A_n,A_t$ | normal signature and sectional curvatures of normal and tangential planes |
| $G,T^Q,D$ | effective total, prescribed local term and residual |
| $X,Y,U,F,N$ | $H^2+k/a^2,\dot H-k/a^2,Y+2X,1-2\alpha U-2\beta X,\rho+p$ |
| $A,D_j$ | draft's joint amplitude and relative normal variations on $\sqrt{\lvert\alpha\rvert}$ |
| $P,g,w,r,V_*$ | flat speed factor, speed, reduced null sum, scaled residual density and potential in $h^2$ units |
| $K_A,y_A,p_A$ | square root of positive coefficient ratio, signed normalized rate and its speed |
| $d,q_d,U_d,W_d,\mathscr C_A$ | journal-only central speed, its square, first-rise speed, squared speed and cost of A |

## 2. Reduction, hypotheses and endpoints

In slice-normal frames $\Gamma^n_{ij}=-sHg_{ij}$, $\Gamma^i_{nj}=H\delta^i_j$. The normal curvature is $A_n=-s(\dot H+H^2)$ and the slice contribution $A_t=-s(k/a^2+H^2)$ (intrinsic curvature **minus** $sH^2$). The Ricci pair is $(3A_n,A_n+2A_t)$ with multiplicities $(1,3)$. Hence $R=-6sU$, Schouten metric coefficient $-sX/2$, and the mixed scalar Hessian pair $-6(\ddot U,H\dot U)$ from the same connection. Rank excludes a second metric coefficient; there is no need for differentiable witnesses. With coefficients $(-s\alpha,-s\beta)$ the residual mixed entries are $s(\rho,\rho-N)$; the slice contribution to a null contraction cancels the metric part, leaving $N(l^n)^2$. The quadratic Ricci correction shifts the multiplier, not the Hessian: $F R_{ll}-\nabla^2 f(l,l)$. I checked both signs and conservation as polynomial identities from these sectional curvatures. In particular $\dot X=2HY$ and $\dot U=\dot Y+4HY$ work at a turn. There is no implication that $D$ is a matter theory.

**I.** $\dot r=(N+2YF)/(2\alpha a)>0$ is needed only on a positive component. Reflection preserves both conditional signs. With $r\ge0$ at the start, $a^4Y$ cannot approach zero at a finite right end. Even for negative $k$, if $E<0$ persisted then $0<p_*\le a^4Y<-2ka^2$ forces $a$ away from zero, contradicting $\dot E=ar/2$ once $r$ has a positive lower bound. With $E\ge0$, a nonpositive $\dot a$ forever contradicts $\ddot a\ge p_*/(2a^3)$. The two barriers follow by differentiating $P_0w-b_{\rm bar}a^6$ and $w^3-da^4$; the latter requires $4d\le3b_{\rm bar}/2$. Thus $(a^{-1/3})'\le-d^{1/3}/3$, impossible. Compact mean values suffice, no continuity imposed on $Y_2$. At $\alpha=0$ use algebra. $H=t$ on $|t|<1/2$ is a genuine cut with $N=1$, $\rho=3/4-3t^2/2$ and $F=1/2-t^2$; continuation loses the sign. A half power with $4\alpha h^2=1,\beta=0$ has $F=0$, $N=0$ and $Y>0$ globally: strictness matters.

**II.** Differentiating both brackets with $\partial_t-3H$ gives (5) identically. Nonincrease is equivalent to $N_0\ge-6H^2+4b_9H^4$. For $H=-t^3$ with $(1,-9)$, $Y\le0$ and $F>0$ but $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. Conversely at zero coefficients $2+\sin t$ gives negative $N_0(0)$ but $2\dot H-6H^2<0$; positive constant $H$ makes $\Omega$ strictly decreasing; $H=-1$ makes $Q$ increase. The equality conclusion under both signs requires actual constancy, not supplied by the scalar lemma.

**Geometry and splitting.** A nonzero null geodesic has $a\,dt/d\ell$ constant nonzero; both tails must diverge, and for full Euclidean slices this suffices in all directions. Every straight spatial segment minimizes. At $\beta=0$ and global $f>0,N\ge0$, $\psi=-\log f$ gives $\operatorname{Ric}+\nabla^2\psi-d\psi^2=\operatorname{Ric}-\nabla^2f/f$. Ordinary-affine $Z=2H/a+\partial_\ell\log f$ has $Z'=-N/(a^2f)-2H^2/a^2-(\partial_\ell\log f)^2\le-Z^2/3$. Integrating $(1/Z)'\ge1/3$ in the offending direction excludes either sign and both squares vanish. Nonzero $\beta$ would add $2\beta XR_{ll}/f$ to the weighted null test, indefinite in general. This is not I. Under I, $k<0$ instead forces a positive expanding rate at some time after orientation, then $a\to0$ to the past and $\dot a^2\ge-k/2$ there by the monotonic $X$ comparison. For $k=0$ any nonzero monotone rate costs an affine tail. A flat exponential is a proper patch of de Sitter, not singular. For the full sphere $L\le\pi$ follows from shortcuts. The slope of $v/\cos\eta$ as a function of $\tan\eta$ increases because $v''+v\ge0$; two zero-limit sequences exclude the short interval, and any nonzero slope costs cosmic duration at a pole. This explains the full cosine, not an arbitrary chart extension.

**Flat half-plane.** In the integrable argument, in affine time $g_0'=x^2\dot H-g_0^2$ has integrable forcing on both tails. Subtracting its primitive excludes divergence toward $-\infty$ by quadratic blow-up, and finite limit implies $g_0\in L^2$ there and limit zero. The weighted double integral is $\frac13\int d_L^{-3}\dot z_0^2$; completing the square with $2z_0/d_L$ gives the boundary term $-2z_0(0)^2/(3L_0^4)$. Bounded $\dot x$ makes the upper boundary in the second integration by parts zero. Absorbing $O(x)$ into $x^3/6+O(1)$ gives the stated contradiction at order $L_0^{-3}$. This proof genuinely needs the end estimate.

For the stronger result, clipping $H$ at $\alpha=0$ gives an absolutely continuous nonincreasing function locally, sufficient to cost a tail for either nonzero sign. Otherwise orient $\Omega\le-\varepsilon_f$ for the future if it is ever nonzero. For positive $\alpha$, a nonnegative tail makes $(a^3)'''\ge3c_f(a^3)^2$ eventually with first two derivatives nonnegative, hence summable doubling times. No nonnegative local maximum inside the tail permits repeated returns from negative values. Once $z_f=-H>0$, affine divergence gives $\liminf z_f=0$. If local minima tending to zero are unavailable, one has a final nonincreasing tail: otherwise a small value followed by a rise gives a small interior minimum against a fixed larger earlier value. On a decreasing tail use level upcrossings of $\dot z_f$ tending to zero by integrability of $-\dot z_f$ (stationary zeros also work). Thus $\limsup\rho\le0$ along the selected sequence and $\dot\rho\ge0$ gives $\rho\le0$. Dropping nonnegative terms yields $(\dot z_f-3z_f^2/2)'\ge z_f/(2\alpha)$. The primitive cannot reach zero by forward quadratic blow-up. It bounds the integral of $z_f$ and bounds $\dot z_f$ from below by a quadratic minus a constant, excluding unbounded $z_f$. Then $z_f\to0$ by bounded derivative and the scale stays bounded below, contradicting the signed bump means of $J_f$.

For $\alpha=-a_H<0$, $\dot\Psi=N+6a_H\dot H^2$. At finite limit, unit oscillations are $o(1)$; bump means of the derivative terms are $o(1+|H|)$ by subtracting the initial $H,H^2$. Even for $\beta=0$ the polynomial excludes unbounded $H$. A connected cluster set in a finite level set implies convergence; bounded unit scale ratios and $J_f\le-\varepsilon_f a^3$ bound $a$ above. Thus the rate limit and $\Psi$ limit are zero. The sign $\Psi\le0$ gives the lower estimate on $H$ with $d_f\ge1$. Bounded derivative and means of $\dot H+3H^2/2$ give bounded $\dot H$; integrating $\ddot H/d_f$ costs bounded endpoint terms and bounded multiples of $\int\dot H^2$. The resulting scale lower bound contradicts the bump test.

For $\Psi\to\infty$, $ds_f=\Psi^{1/3}dt$ gives $p_f=n_f+6a_Hv_f^2$ and cancels the drag in $E_f'$ since $6a_H\delta_f=3$. $R_f>0$ bounds positive $u_f$; the energy then has a constant upper barrier. $(u_f^2)'\le 2u_fv_f-4a_H(u_fv_f)^2\le1/(4a_H)$, so $R_f$ grows at most polynomially. When $12a_Hu_f^3>1$, inserting $v_f=1/(6a_Hu_f)-2u_f^2$ in $v_f^2-3u_f^4+u_f/a_H$ gives $(u_f^2+1/(6a_Hu_f))^2\ge v_f^2/4$; smaller allowed $v_f$ improves the inequality. This proves $E_f\ge v_f^2/8$ on the positive set, also immediate for smaller positive $u_f$. Integrating $E_f^+$ controls $\int_+ v_f^4$ by $O(1+I_f)$. The truncated logarithm has zero internal boundary values and locally bounded derivative even across infinitely many components, so its net increase is bounded above; $3\int_+u_f\le O(1)+\int_+p_f$. If unit costs approached zero, the one-sided derivative bound forces uniform smallness on the last halves. The equations bound $\int|v_f'|$ there, integration by parts forces $\int v_f^2\to0$, and the equation has distributional limits zero and $-\delta_f$ simultaneously. This also covers $b_9=0$. Fix the positive-set constant before choosing the cutoff. Large $I_f$ makes $(R_f/(-\Omega))^{1/3}$ exponentially integrable; otherwise the negative linear bound on $\log a$ and $\Psi\ge1$ does. Arbitrary switching cannot restore the affine tail.

## 3. Sharpness questions and the new flat region

For the strict powers, inserting $g=\nu_b(1-y_b)$ gives the two endpoint coefficients in §3.1. As $\nu_b\to3$ the second bracket tends to $b_9>0$; approach on the side where $\alpha(3-\nu_b)>0$, then increase $h$. This gives necessity for **universal** staticity under NEC, not nonstaticity of every profile. With $\alpha<0,\beta>0$, $\rho\ge0$ at excess $|H|>1/\sqrt\beta$ gives the stated $y_f''+3y_f y_f'\ge d_1 y_f^3$ while growing, irrespective of the orientation's drag sign. A small quadratic barrier gives finite-time blow-up. Thus $\beta H^2\le1$ and the bounded-$H$ primitive proof works (the sign $H P_H(H)\le0$ forces the two limits by affine divergence). For positive $\alpha$, negative $\beta$ outside the wedge, the DEC gap derivative is $(\nu_b-3)w-\nu_b(1-y_b)w'$. Either it decreases or its second derivative $(2\nu_b-3)w'$ is negative; both endpoint values are positive. The $\beta=0$ seam is covered by the zero-coupling half power.

**Family A.** Substitution $y_A=u_A^2$ cancels the two pure velocity squares, leaving the damped sextic-potential oscillator. Its positive unstable arm has $u_A'/u_A\to K_A/2$, giving finite past $\int y_A\,d\tau_A$. Strict dissipation integrated from the saddle makes the energy negative, and each such sublevel traps the forward orbit away from both zero and $3^{1/4}$. The only invariant constant-energy limit in the trap is $(1,0)$. Conservation now uses $H>0$ legitimately: vanishing density means **zero tensor**, including pressure. Thus NEC, WEC and DEC examples exist at every positive ratio, not merely through 6.17. No assumption of globally increasing $y_A$. The past scale normalizes to one, future growth is exponential, and bounded $p_A$ with past exponential decay gives absolute convergence. The affine integral is $-2\int H^2dt/a<0$ by the two zero boundary values of $H/a$. Compact flat quotients admit shortcuts on the infinite conformal past; a cut may truncate geodesics.

The energy gives $|p_A|\le K_A y_A\sqrt{1-y_A^2/3}$. Substitution gives the stated $A$ and $F$ brackets, in particular $A\ge\max(3,12/\chi_b)$, $\inf F\le-1-4/\chi_b$. If $\|p_A\|_\infty<\chi_b/16$, the positive acceleration bound to $y_A=1/2$ gives $p_A^2\ge3\chi_b/64$ there. In the second derivative estimate the $p_A^3/(2y_A^2)$ and $\chi_b(1-3y_A^2)p_A/2$ terms cost at most $(1/2+4)\chi_b m_A$ together. The upper derivative bounds alone do not exclude slowness. At $9/4$, $p_A=3y_A(1-y_A)/2$ yields $A=16/3$, $\inf F=-25/9$, $D_1=2/(3\sqrt3),D_2=1/2$. Matched $H_\infty^2\ell_P^2=360\pi/(n_s+11n_M/2+62n_v)$ is not a fluctuation estimate.

**Uniform lower asymptote.** Write $s_0$ for the positive starting rate. At bounded competitive cost $p_A\le K_A\sqrt3/2+10/3$, so $\partial_A(a^3\partial_Ap_A)>0$ on rises through $[0,1/2]$ for large $K_A$. A finite start of a positive component of speed has speed zero unless crossing the rate origin. At an infinite start the total speed integral before the selected small level is finite for a nonnegative rise. Either gives earlier smaller speeds and hence positive derivative somewhere below the selected level. A transverse crossing can be oriented so $\partial_Ap_A\ge0$ there, then strictly positive immediately to the right. Selection between arbitrarily small levels is forced by continuity and the divergent past affine tail after orientation. Once selected, no slowing before $1/2$ is possible.

Integrating $(W_A/\zeta)'$ forward with $r_A\le r_A(s_0)$ gives the polynomial loss in the text including $+4\zeta s_0^3/3-s_0^4$; the speed loss is only $O(K_A)$ on $[1/2,z_A]$, preventing even asymptotic stall. Backward from $z_A$, positive density contributes at most $W_A(s_0)+K_A^2s_0^2$ since $\zeta\int_\zeta^{z_A}v^{-2}dv\le1$. The remaining error $O(K_A\zeta)$ gives $O(1)$ in speed even at tiny $\zeta$ by rationalization against $K_A\sqrt{V_A}$. Completing the square costs at most $9z_A^4$; let $s_0\to0$ **first** without identifying different rises. This yields the stated lower correction. For A, energy loss at repeated visits rules out a larger absolute speed; on the initial rise the loss is at most $3K_A\zeta^3$, giving $p_A=K_A\sqrt{V_A}+O(\zeta^2)$ through $z_A+.1$. Substitution once more near the nondegenerate peak gives $3[z_A^2-3z_AJ_A(z_A)/m_z]=9(1-\sqrt2)$, with only $O(K_A^{-1})$ optimization gain by the quadratic leading loss. Neither other product competes. This proves the same expansion for NEC, WEC and DEC, not a finite-ratio optimum.

**Free coefficients.** The normal estimate is $v_0+h_0\le y_0$; at $K_0=1$ use $2\alpha T_0/\beta\le T_0/2$ for positive $v_0$, not equality. At finite amplitude whole-axis scalar/spatial comparisons give $12|\alpha|H^2,3|\beta|H^2\le A$, hence $F\ge1-A$. Differentiating the generalized multiplier gives cross coefficient $p_m-2$ and determinant $2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0$. On each upper edge test the two endpoints by concavity. The code checks both older quartics and all four latest band polynomials. At the left vertex $D_K\Delta_m=3s_m10^{-6}$, right and negative-speed tests use $4-2\sqrt3<67/125<p_m\le5$. Strict margins extend uniformly by compactness, including the separate low branch, and bounded $f$ away from zero and bounded jets give the affine reciprocal inequality. Other signs have room as in §3.2. The $189/95$ obstruction concerns just this multiplier class: completing the square in $-7+20(s_m-2)-59(s_m-2)^2$ gives maximum $-7+100/59<0$. It is not a history with those jets. III at the second rational pair attains time product $2.47974931813245$ and has scalar upper bound below $2.47975$; the strict free bracket follows. Fixed-speed compact coefficient optimization forces at least one reduced zero, which precludes positive transfer even at the limiting endpoint for these $P(1)=2$ speeds. No proof of global attainment follows.

## 4. Closed and mirrored models; full R19v6E3

The derivative of the cubic primitive in (6) is $W^2\Xi/3-XY$; combined with $(vW)'=W^2-Y$ this gives (6). The derivative of $v^2W^2T$ uses $W'=TW-Y/v$ and completes the shifted square in §4. A positive noncosine on the full-time strip cannot attain $S_X$ at zero $H$: the limiting two-point Lipschitz inequality for the arcsine forces both pole distances and the entire cosine. At ordinary maxima $Y=0,H\dot U\le0$; penalized maxima escaping to infinity have $Y\to0,\limsup H\dot U\le0$. Consequently $3\beta S_X\le A$ and, for WEC, $\beta S_X\le1$. At $\chi\ge41/16$ the shifted estimate has the positive $a_Hv^2/2$ term even when $(4-17/(2\chi))\beta S_X=1$, giving both inclusive endpoints; at smaller ratios use (6). Finite $S_X$ gives Lipschitz zero ends, bounded scale ratios and signed unit means; integrate the upper bound on $(a^3\dot Y)'/a^3$ forward from an intermediate bounded-derivative point and reverse to bound both signs. Under density alone, strict excess with $Y\ge0$ blows up by the $U^2$ inequality; otherwise contraction leads to a turn since $\int v\,dt$ is finite. The sine kernel on both sides keeps every excess turn uniformly inside the strip, so a global maximum there would force the excluded cosine. The independent half-floor proof uses $CS_X\le1/2$ by forward rate comparison, then $B'\ge4a_HY^2$. Any negative $B$ near the left forces $r>c>0$, hence integrating $(Y/v^4)'=r/v^6$ over length comparable to $v$ makes $Y$ unbounded below. Reflection excludes the other sign. No hidden assumption of regular ends or a necessity claim about this floor.

For the five rows I used $J(P,n)=2(1-\xi)(qP'-nPq')$. Then $\partial_{\tau_q}(P/q^n)=\tanh\tau_q J(P,n)/q^{n+1}$. This computes $q^4\widehat N$ **before** cancellation; its value at one is exactly zero. My `initial` converts power coefficients by a triangular Pascal transform; `split` uses integer de Casteljau with common scale multiplied by $2^{\deg}$ per generation. I evaluated all $10\cdot16\cdot8=1280$ polynomial-cell sets, including nonstrict endpoint zeros. The strict probes, $q'$ controls, lengths, coupling-deletion test and thresholds all pass. The five minima of $C\Xi(0)$ are $7893/1445,20061/3610,3799440/674041,123075/23716,139048/25215$; the widening does not share the original uniform $27/5$. Boundary terms vanish by bounded jets and interior ends, so $\int Y=\int W^2>0$, $\int FY\le0$ and (7) gives an integrated, not pointwise, excess.

For (15) I divide by the positive scalar $b_*$ rather than interpolating floors. The fraction parameter is $w_r=\theta_r b_{\rm right}/b_*$, giving $1/\chi=(1-w_r)/\chi_L+w_r/\chi_R$. All ten **depth-seven** floors plus the upper probes pass. The $K=760$ pair at $w_r=.7381$ clears 8875 on every cell, while the center ceiling is decreasing, the second probe increasing, each under 8876 there. Other rows have common upper probes. In absolute units, all ten endpoints clear 804467 at depth three, the 821 left endpoint clears 2853624 at depth twelve, and all row upper probes pass. Thus the strict brackets are $804467,804468$ and $2853624,2853625$ in billionths; the upper probes are not claimed to minimize over times. The positive limiting quotient gives uniform tail escape of the pointwise ceiling. Each fixed lower threshold interpolates by affinity, not by a presumed affine optimizing time.

**Domain checks.** For the hemisphere the designated segments have length below $\pi$ and minimize even on $S^3$. An outward arc starting near the cut exits at bounded scale; nearby diamonds can approach the removed equator. On full slices bounded $a^{-1}$ controls both speeds by conserved $a^2$ spatial momentum. Compactness on the sphere or bounded finite-time displacement on the flat cover gives continuation for all causal types; conformal speed and complete slices give Cauchy sections. The wall chart's $s=0$ null in the fiber has finite horizon length $\int_1^\infty y^{-2}dy$, and diamonds can approach $y=0$. Its designated straight line has affine measure $b\,ds$. In the unwrapped extension the signed fiber constant bounds the normal speed, $b^{-2}$ bounds the fiber parameter speed and the ambient quadric equation extends each fiber geodesic. The round-distance pullback excludes shortcuts at the center; diamonds still approach the timelike edge. The complete extensions forbid proper connected same-dimensional smooth extensions by first exit on a short geodesic in a convex neighborhood. No low-regularity conclusion or global chart certificate here.

## 5. Energy, scales and scalar obstructions

In NEC/WEC/DEC/SEC order, using $\rho\ge0$, $2\rho-N\ge0$ and $3N-2\rho\ge0$ in addition to the appropriate null test, I find:

| Example | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Flat static |1111|1111|1111|
| Cosine/exponential |1110|vacuum sign of $1-\beta h^2$|vacuum sign of $\beta$|
| Einstein static |1111|first three iff $2d_s\le1$, last iff $d_s\le0$|all iff $d_s\ge0$|
| A |0000|1111|0000|
| Strict polynomial rows and two zero-null-sum powers |0000|1110|0000|
| Other NEC powers |0000|see below|0000|
| Five closed / mirrors |0000|1110 / 1001|0000|
| Unreduced one-scalar outer orbit |1110|1110|1110|
| Cut $H=t$ / cubic $H=-t^3$ |0000 / 1100|1101 / 0000|0000|
| Zero-coefficient cosh and sinusoidal controls |0000|0000|1111|
| Whole-axis I alone |11??|????|????|
| Independently unspecified state |—|—|????|

Here a vacuum sign passes NEC, passes WEC/DEC iff nonnegative, SEC iff nonpositive. For powers $r'=-3w$; add $\beta h^2\le1$ for WEC, $\min(r-gw)\ge0$ for DEC, $\min(3gw-r)\ge0$ for SEC given NEC (quadratics). For the mirror the density is $p$, pressures $(\rho,-p,-p)$, SEC sum $\rho-p$. The closed residual has density floor $1.9\sigma^2$, mirror does not. Strict closed transfers through the allowed range preserve DEC since $p_r\le0$; above threshold NEC fails. In all shifted negative-average examples with changed residual NEC the total and changed model fail all four, by a null contraction, not a norm estimate. Under I alone total WEC follows because open is excluded. A positive radiation tensor passes all four; a negative one fails all four. This does not assign a state.

Both closed sets fail the half floor and joint test: $(\inf F,A,D_1,D_2)$ lies respectively in $[.0065,.04)\times(1.8,2.1]\times(.24,\infty)\times(.15,\infty)$ and $[.01,.09)\times(2,2.3]\times(.30,\infty)\times(.37,\infty)$. For powers maximize the absolute affine products at the two ends and differentiate $\operatorname{sech}^2$; this gives §5.1 including $A=3,8/3$ and $\inf F=0,-8/9$. Polynomial slopes make $g(0)$ the normalizing speed and $F(1)$ its limiting coupling minimum. Quarter and center tests in the code suffice; III's second pair gives $D_1^2>.31957,D_2>1.14429$, $\inf F=-.76230742$. The transfer changes none of these geometric tests.

With physical stress multiplied by $8\pi G_{\rm N}$, the trace gives $(\alpha,\beta)=8\pi G_{\rm N}(d_E,2a_E)$ before the finite term. Inverse-metric variation gives $-H^{(1)}$; stress has another $-2$, so the **full** addition shifts $\alpha$ by $-96\pi G_{\rm N}\kappa$. In $\ell_P^2/(360\pi)$ units the Majorana weights are $(3,11/2)$, vector $(-18,62)$ or $(12,62)$, real scalar $(1,1)$. Thus the matched lists change $+30$ per vector back by $\kappa=m_c/(1152\pi^2)$; compensating a convention and changing the equation are distinct operations. I obtain the central Planck scalars $113.1314/m_c,129.0690/m_c$ rounded, hence minimum copies 114,130 for this test, not a global control theorem. Mirrors require negative $\beta$, unavailable here. For III the second correction $h^2\Delta\alpha=.20430778-.47253815=-.26823037$ gives the sample conversion in the output.

On the outer Casimir orbit let $\Delta=\sqrt{1-8\lambda_J}$. Then $H/h=\Delta\sinh(2ht)/(1+\Delta\cosh(2ht))$, $|\dot H|\le h^2$ since $1+\Delta^2(\cosh^2(2ht)-2)\ge0$. $X=h^2+y_J,Y=-2y_J$ give $U=2h^2$ and the surviving $3\beta y_J^2$ cannot be cancelled by constant plus radiation. At equal positive coefficients the model null sum is $8\beta y_J(3h^2+y_J)$; $w_J<1$ gives positive residual null sum and both DEC gaps in §5.3. Positive asymptotic vacuum densities exclude SEC. Reduced radiation and cosmological pieces are 1111 and 1110. $A=12\lambda_J$, $\inf F=1-2\lambda_J(3+\max w_J)$, $D_1\le4\sqrt{\lambda_J},D_2\le20\lambda_J$ by two differentiations of $a^{-4}$. Small $\lambda_J$ works but gives positive total convergence; strict comparison with the cosine gives $L>\pi$ and no full-sphere line.

**Flat transfers.** $V_*=r-gw$ loses $c_b/(3a^4)$, and the reduced sum loses $2c_b/(3PJ_r)$. The original $P(1)=2.243$ makes $a^4N\to0$; both modifications and III have $P(1)=2$, so $J_r$ is positive analytic at the endpoint. The rational bounds below recover sufficient ppm $150;80,30,2,.2;6,.075$. For .15 the same test on the opposite sign gives $J_r<1.14$; multiplying the three sampled upper bounds by this still excludes successive carryovers. Angular integration of the positive field derivative gives a globally invertible primitive, not a periodic scalar. $V_{\phi\phi}/h^2=P(1)(3-P(1))$ by the two endpoint derivatives. Interior numbers below are samples only.

At the III ceiling $T'=3J_r D_b^{\rm rad}/2$. Exact sign variation and opposite endpoint signs isolate all 14 simple critical points per pair; the other cells cannot compete by $J_r>3/5$. The log remainder is bounded by $6.07(.129)^{13}/(1-.129)$ plus $7/2^{23}$ for displacement. With $n_b$ a sum of squares, at zero velocity the field equation gives $n_b'''=-9\sqrt{y_b}\,n_b''$ in $ht$. At contact in $y_b$, $n_b''=2(1-y_b)(D_b^{\rm rad})'$; applying the chain rule **before** imposing contact gives the printed obstruction, strictly positive in both boxes. No smooth finite homogeneous canonical multiplet at saturation, even though the changed residual remains 1110. The journal-only slope tests also pass: at $1/2$, $p'-r'<-.00082$; at $3/4$, $p'>.0146$. Nonnegative transfer increases $r'$ by $2c_b/(PJ_r)$ and $p'$ by one third that, with negative changed density derivative off contact. Neither a causal differentiable single barotrope nor a general matter exclusion follows from the scalar jerk condition alone.

For $0<p_e<2$, integration of $d\log a/dq_e=-1/(q_e P)$ gives the analytic even factor multiplying $q_e^{4/p_e}$. Inverting the integrated speed changes $q_e/u_e$ by $+k_e u_e^{\gamma_e}/[3p_e w_e(1+\gamma_e)]$ to first order in the second independent variable. Combining with the explicit radiation subtraction leaves $k_e(2-p_e)/[3(4-p_e)]$, strictly positive. Analyticity in the two variables bounds differentiated remainders; a noninteger leading exponent rules out the next derivative by Taylor's theorem. For .30, $40/19$ and coefficient $k_e/63$ give exactly $C^2$ despite DEC through .001 and endpoint curvature $2.09h^2$. This is local and single-field.

**Signed examples.** For the flat control the changed null test is affine after extracting $1-x_f$; the condition is exactly $d_t\ge\max(0,-B_\omega/2)$. The original model has NEC iff $A_f\le0,2A_f+B_\omega\le0$; WEC and DEC each add $B_\omega\ge0$, SEC requires both nonpositive. In the specified small strong-transfer example the original residual fails all four, changed residual 1110. In the round control the code verifies the weighted coefficient estimates and the alternate $Z_c$. The derivative numerator exceeds $6-.055-10^{-6}(308+14)>0$. At zero coefficients the averaged threshold is at most $7\delta_c^2/4$, below the pointwise $6\delta_c/(1+\delta_c)^3$; the intermediate example fails all four changed residual tests. Testing the original model at the limiting zero, one and $5/6$ forces $\beta\ge-2\alpha$, $\beta\le(4-6\delta_c)\alpha/(1+\delta_c)$, $\alpha\le0$, hence only the zero pair passes (1111; otherwise 0000). Both signed small examples pass the joint scale test **with changed NEC**, not as counterexamples to the fixed-law statements.

At zero round slack the signed root makes $\partial_c\phi$ nonzero and the two arms retrace identical potential values. $\|\Pi_c-(6x_c-5)\|_2<.22$ controls two divided-difference derivatives by the geometric power sums; $.22/5.78<.039$, $.22/5.78+(.22/5.78)^2<.041$ give the stated $B_d$ bounds and $1.8<V_{\phi\phi}/h^2<2.2$. For positive slack direct differentiation of $x_c l_c^2\sqrt{W_d}$ in the scalar equation gives $A_d$; differentiating $z_c A_d/\sqrt{W_d}$ gives the stated $D_d$. The sign is even; at zero slack on either punctured arm only a field reflection differs. Near the origin the leading terms are $l_1^3 L_d(1)d_{\rm sl}-l_1 L_d(1)^2 k_d t_d^2$. Strict concavity persists locally, and a compact negative margin outside excludes additional roots. Exactly one positive simple $t_d$ root gives two inflections and the fourth-root sine width. This does not justify an all-slack result or a perturbation spectrum.

## 6. Primary equations

Numbering follows v7. I opened the linked PDF texts at the results below, not just abstracts. Locations refer to PDF pages unless journal pagination is given. Comparisons concern hypotheses and conventions, not priority or an audit of every step in the cited proofs.

1. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), pp. 2, 4, 15–16, 20, (1.1), Thm 1.6(i), next paragraph, (4.5), Lemma 4.2(2), (4.7), proof before (5.4). Printed exemption for finite $N_{\rm syn}>4$ contrasts with the proof requiring completeness after conformal change. Its parameter uses $e^{-2\psi/(4-2)}=f$; positivity alone is not divergence of $\int f\,d\ell$.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), pp. 14–15 (25–26) and following contraction: horizon modified expansion, positive exponential and matter NEC, not flat rigidity itself.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2#page=5), pp. 4–5 (2.6), Thm 1 (3.4–5): complete flat/open, boundary term retained, joint lower limit versus independent total integral.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4#page=11), p. 11 §VI Thm 1: one doubly complete generator **and** pointwise existence of a transverse momentum-kernel direction satisfying geometric convergence. Supplied by flat isotropy after I.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3#page=16), p. 16 §5.2 Fig. 6 discussion: square versus tall conformal diagrams; not a residual sign.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2#page=11), p. 11 Cor. 1: compact Cauchy surface, global hyperbolicity, null completeness, convergence and genericity. De Sitter lacks genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1#page=3), p. 3 Thm 1.2: asymptotically de Sitter GH four-dimensional vacuum, positive cosmological constant and line joining infinities; open subset containing a Cauchy surface, not maximality for free.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1#page=6), p. 6 Thm 1: connected geodesically complete zero-null-curvature base and bounded $C^2$ logarithm, not amplitude control.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2), p. 2 after (4): reverse potential and curvature; not the extra fourth-order law.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2#page=17), pp. 10, 15, 17 (10), (21–22), (24–25), n. 6: interval dependence and omitted finite $R^2$ term.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1#page=4), pp. 4–5 counterterm discussion and (16–18): removes the derivative anomaly. No allegation of an error in (15).
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=11), pp. 9–11 (3.2), (3.4–9): tracefree state part, negative Euler coefficient, Majorana, $-18$.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.6–11), (2.13–16) and next paragraph: Dirac, zeta/point splitting versus dimensional prescription, Euclidean counterterm and no-radiation constant $\alpha_{\rm HHR}/2$.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9, 12, 14–16 (2.13a,b), (3.2a–d), (4.1–6b): negative inverse variation, opposite third tensor with compensating plus, $+12$, separate radiation; reject divergent plus root, not a branch restriction here.
15. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=7), pp. 7, 11, 13–16 (2.3–6), (2.10–13), (3.5–15): one final contraction as extracted; already shifted closed radiation, (3.8) divides by speed, forcing signs differ in (3.12)/(3.14). No journal reconciliation assumed.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and regime paragraph: self-consistency and curvature well below Planck, not these arbitrary splits.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=3), pp. 2–3 (6–8), (15a): Jordan derivative and separate Hessian inequality, opposite displayed scalar sign.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbative constraints and explicit matter qualification.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), pp. 3313–14 (21–24), (27–28) and following: flat-vacuum linearized argument excludes extrapolation to cosmological constant; not relying on OCR for individual mode coefficients.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (3–10), 1957–58 (30–38): matterless perturbative reduction removes the $\Lambda=0$ branch. OCR does **not** independently settle every glyph in (4),(9). Conditional on the literal components identified in v7 the static entries are $-18,-6,3$; the second coefficient differs by a factor of three. The true variation ratio follows independently by Weyl-square minus Euler. Retain the qualification, not an authenticated action dictionary.
21. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), lower notice p. 2695 (3.3): initial-time correction and unique finite-probability symmetric bounce among ACS. OCR prints an ambiguous comparison before 3; strict ratio **unchecked here** despite the earlier scan report. Not ANEC.
22. [Easson v2](https://arxiv.org/pdf/2604.27103v2#page=13), pp. 13–14 (B22–31): $\dot\phi=H$ signed; $5e^{-\Delta\phi}-2e^{-2\Delta\phi}$ has curvature $-3$ at zero, unlike the convex reversing residual.
23. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=19), p. 15 (69a), pp. 19–22 Prop. 3.1 (90–96), (111–119), pp. 37–40 (186–210) Thm 5.2: $I=-H^{(1)}$, $\beta=G_N/(360\pi)$, $C_r=8\pi G_N C_\omega$; modes fix the reference. Tuned $\gamma=0$, upper branch, $0<960\pi^2 C_\omega<1$, $L_+\le\chi_0$, future half-line from the center. No negative-load state.
24. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9), pp. 2, 7–12 (1.1), (2.8), Thm 3.1(i), Lemma 3.4(i), (3.8–11). Excess $m=1$ rather than dimension one, ordinary affine bound $-3/r_{\rm aff}$. The smooth full Euclidean slab is GH and null complete, admits a line, and satisfies the weighted condition in all null directions. Constant weight along that generator fixes $f$ through all times. This later proof is not the conformal step of [1].
25. [Mukherjee et al.](https://arxiv.org/pdf/gr-qc/0505103v1#page=4), pp. 3–4 (4), (7–9) and subsequent choice. Multiply (7) by $K_3$: $\beta=K_3$, $\alpha=-6K_1=4K_3/9$. Differentiate (8) after translating to unit additive constant; for arbitrary constant the derivative numerators need that factor. (4)'s leading 2 precludes simple tensor identification.
26. [Jalalzadeh v1](https://arxiv.org/pdf/2612.15761v1#page=9), PDF pp. 9–12 (4.1–5), (4.9–15) and following: $1/(240a)$ Casimir energy, outer plus turning radius, and a free radiation constant after trace integration. Dynamical anomaly requires solving again.

My publisher PDF attempts for [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339), [Simon](https://doi.org/10.1103/PhysRevD.45.1953) failed. [Starobinsky](<https://doi.org/10.1016/0370-2693(80)90670-X>) returned metadata. Unchecked; no priority or edition inference.

## 7. Static formal and revision boundary

I compared **all 99** files, including 27 split modules, from the eight [public static exports at 224102343a2c39b59572ab8c65d300fd08bbb081](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) to the isolated bytes. All matched. I independently compared `SHA256SUMS`, the receipt maps, challenge and solution hashes, modes, exit/status, target names and permitted axiom sets. The frozen UTF-8 fence including LF equals [Challenge](../proofs/anec-frw-rigidity-kernels/Challenge.lean) `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; [Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Challenge 10–29,39–61 vs Main 10–29,73,428,478,578–606 match: independent universal clauses, pointwise derivatives, two implications on $Y>0$, both flat identities unconditional, signs **outside** monotonicity and the constancy implication. `sorry` is in the target. No tensor derivation, endpoint theorem, signed split, numerical bound or source follows from this scalar conjunction alone.

| Project after `anec-` | Record SHA prefix | Reported plain / paranoid, accepted exit zero |
|---|---|---|
| frw-rigidity-kernels |142dff53681db295|150 / 152|
| small-curvature |f1e06cf6d01d4067|79 / 91|
| effective-coupling |9d1376f55344c0c0|57 / 58,60|
| m2-gh-6 |25bea1a778e98130|146 / 148|
| m2-gh-7 |bd868a67c69f3f89|160 / 167|
| effective-coupling-wide |0d4e740ee2e9a895|120 / 121|
| effective-coupling-static-wide |5a658f44cf10c199|123 / 128|
| effective-coupling-wide2 |f30924c65517d99b|155 / 161|

The flat chart roots [291–305](../proofs/anec-small-curvature/Challenge.lean#L291), [277–285](../proofs/anec-effective-coupling/Challenge.lean#L277) have separate rigidity clauses with a nonzero complete null geodesic and no line-integrability requirement. The [strict](../proofs/anec-m2-gh-6/Challenge.lean#L49) and [shifted](../proofs/anec-m2-gh-7/Challenge.lean#L62) calibrations impose two limits, not spacetime completeness; shifted clause five is strict. [Wide](../proofs/anec-effective-coupling-wide/Challenge.lean#L103) 103–134,158–237 and final root distinguish all-real affine evolution, nonvanishing tangent, AC a.e. timelike competitors, integrable **total**, all component equations, smooth symmetric conserved split, single smooth positive pullback (no global inverse required), causal-vector WEC vs NEC and pointwise Schouten test. The [wall root](../proofs/anec-effective-coupling-static-wide/Challenge.lean) uses reversed signs and NEC. The [combined root](../proofs/anec-effective-coupling-wide2/Challenge.lean) covers 7–10 and binds the split Main, not a monolithic submission. The maps in Main 4475/5647 and wall 3066/3882 give the successive hyperbolic latitudes and $x_2=\log y$ as stated. Root scope is not independent verification of every proof term or extension.

[Comparator](../proofs/anec-frw-rigidity-kernels/comparator.json): `Challenge` vs `Main`, `FRWRigid.frw_rigidity_kernels`, nanoda, permission for `Classical.choice`, `Quot.sound`, `propext` only. [Records](../proofs/anec-frw-rigidity-kernels/receipts.json) list nanoda and lean-default, adding leanchecker-paranoid, lean4lean, con-leche and con-ron in paranoid. [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) disables both implicit modes. All eight [manifests](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) agree in nine resolved revisions: mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. The [tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0) resolves to Lake's requested commit and [upstream toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) matches `leanprover/lean4:v4.35.0`. Different manifest input tag vs hash can explain a warning, not establish what was historically installed.

I read the [public manuscript path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) and hashed each returned revision. In order (revision → SHA-256 prefix), `993b318494 → 0be3e7357931`, `fdf8f32326 → 6e2bf00142ab`, `cdb6fd77ed → e26a754dad89`, `4264879b29 → 02662d37bf56`, `87e3f27df4 → ea87cbb8423f`, `ab624b097d → 5953222a30ed`. Latest returned is v6, not the local v7. [Challenge history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean), [Main](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) and [split Main](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-effective-coupling-wide2/src/Main.lean) each returned `8c403a4e25`, Dec 12 09:11:40 UTC after v1 07:22:02. Internal creation → submission 187 → audit and records is **not authenticated** by simultaneous publication. Historical raw logs, precursor sources including the split submission trail, actual dependency and checker builds, original warning and independent clean replay remain missing or internal-only, **not publicly replayable as an original run**.

**Crosswalk, this draft only.** R1/R12e/R16a/S12b partial as above. R2/S03c/S10b scale and prescription; R3/S03a/R14b variation, overlap and floors; R4/R6/S01b/R16b–f cut vs extension; R5/S03b residual and all four tests; R12a–d/S03d wall and Schouten scope met here. S03e: verification and polynomial minima yes, search provenance/optimality no. R14a,c/S08a–d flat hypotheses, improved bracket, coefficient map and A02 contrast covered; no sharp threshold or sibling clearance. R7/R9/S10a–e: supporting kernels, not a competing synthesis, propulsion or methods claim; shared key, numbered references and quantitative abstract present. S11a,b partial per §6. R8/S12a,c open per M3. Other R10–18 and S01–05 sibling-specific tasks, isolated-ray enclosures and non-FRW extrapolations not certified by this review.

## 8. Journal only — A08a.35d–i and R22v6P1

**R19v7E1.** I support [the 15:00 analytical candidate](../../logs/20261230T150002Z.md#how-much-does-a-positive-constant-improve-the-flat-bound) under its exact complete flat assumptions. Not a manuscript or comparator claim. Here $K=K_A$, $x$ is a visited nonnegative rate, $q_d=d^2$, $z=\sqrt{3/2}$ and $\mathscr C_A$ denotes the cost of family A. The $d=0$ reference is a separate unstable arm, **not** continuation from trivial finite-time data; avoid reading it as a classification of every vacuum history.

* **d.** Solve $y'=g,\ g''=K^2(1-2y^2)g-6g^2-3yg'$ with $(y,g,g')=(0,d,0)$. Differentiating the density constraint gives zero, so the residual is positive vacuum density for $d>0$. Reflection gives odd $y$. On a rise $W_d'=2g'$; integration leaves no free linear term because $g'(0)=0$. The relative loss to $b$ is at most $6b/K$ plus $b^2/3$; these sum to less than $1/2$. The energy drop to $b$ is at least $3Kb^2/(8\sqrt2)>Kd/4$. At $d/K$ the potential alone is at least $-Kd/4$; its derivative is $(d^2/y^2-K^2+K^2 y^2)/8$, positive to the smaller equilibrium. Thus positive lower and finite upper barriers, bounded $g,g'$ and an invariant limiting orbit at the larger equilibrium follow. A return to a first turning rate would require at least its previous energy; at repeated rates $|g|$ decreases. This handles later negative speeds in all three absolute products, not just the time eigenvalue.
* Subtract the two rises. For $D=W_d-W_0$ use $(D-d^2)/x$ as the regular unknown with zero initial limit; the integrating factor gives the displayed (1). The exponential has a positive lower bound at fixed small $\delta$ because $x/(U_d+U_0)$ is bounded. The $1/(d+2Kx)$ lower kernel diverges logarithmically. Thus $D(\delta)<0$ eventually, and every interior zero would have negative derivative. At a shared terminal zero take the limit **as $D/(U_d+U_0)=U_d-U_0$**, not by dividing at zero. This gives $D'\to-d^2/x$, impossible from below. Hence the perturbed rise ends earlier, strictly cheaper on the compact portion from $\delta$ onward, and below that portion the elementary small-speed bound suffices. The whole-axis continuation has a positive scale floor and exponential ends; density does not supply a positive coupling in the limit.
* **e–g.** Up to $7/5$ the relative loss against $K^2x^2$ is at most $6(1+7/5)/K$ for $d\le K$; $1-(7/5)^2/3>1/4$. No global continuation is needed for large comparison loads. For $d\le1/32$ the barrier applies at large $K$, and the fixed leading peak gap confines maxima to $[1,7/5]$ uniformly. For arbitrary competitive profiles take the positive starts of §3. The comparison quotient starts at $\ge-K^2s_0$; integrating the forcing lower bound $-K^2s_0^2/x^2$ with nonnegative damping loses at most another $K^2s_0$. This prevents stall from $1/2$ through $7/5$ and costs $O(Ks_0)$ at the peak. No convergence of the sequence of chosen speeds is required. Since $B=U_d+U_0\ge\max(d,Kx)$ there and down to zero, (1) excludes $1/32\le d\le K$ uniformly for large $K$ and controls continuity at zero. For positive load the regular IVP and transverse hits permit differentiation. With $A_q=\partial_{q_d}W_d$, $J_q=\partial_{q_d}^2 W_d$, I get $(J_q/x)'+(3x/U_d)(J_q/x)=3A_q^2/(2U_d^3)$. The zero initial quotient and $A_q(0)=1$ give strict convexity. Evaluating at a midpoint maximizer excludes two minimizing loads even without concavity of the speed or differentiability of the peak. This proves attainment and uniqueness of the **load in that family**, not uniqueness among histories.
* **h–i.** Put $e_0=d/K$, $L=\log(1/e_0)$, $b(x)=\sqrt{1-x^2/3}$, $f_0=xb(x)$. Relative errors $O(x/K)$ against $K\sqrt{e_0^2+f_0^2}$ cost only $O(1/K)$ in $2K\int dt/B$. The coarse kernel is $L+O(1+L/K)$ after the exponential, giving $D/d^2=1-3xL/K+O(K^{-1}+L/K^2)$. Compare the optimizer at A's maximizer for the lower limit of $L/K$, and a trial $d=K e^{-aK}$ at its own maximizer for any $a>1/(3z)$. The trial gain $\gtrsim d^2/K$ beats any upper gain $O(d^2(1+L/K)/K)$ for $L/K\ge a+\varepsilon$ at large $K$. Thus the two logarithmic rates follow.
* In this regime differentiating the peak objective gives $K^2 x(1-2x^2/3)=3\int_0^x U_d+xU_d$. At $z$ the right side is $3K+O(1)$ and the normalized left slope is $-2$, so both peaks have $x=z-3/(2K)+O(K^{-2})$. In the inner kernel $t=e_0\sinh v$ gives integrand $1+e^{-2v}$; the outer correction $\int(1/f_0-1/t)$ adds $\log[2/(1+b(x))]$. Its error is dominated by a constant times $t$ by the derivative bound and $t-f_0=O(t^3)$. The exponential contributes $-3T(x)L/K+o(1)$ in the scaled kernel: uniform primitive error $o(1/K)$ times $L=O(K)$ is harmless, and the subtracted $T(t)$ cancels the small-$t$ pole. The peak shift contributes $1/(2z^2)=1/3$ to $KD/(3zd^2)$. Consequently with $s_*=L-K/(3z)=o(K)$ this is $c_0-1/2-s_*+o(1)$ at **either** maximizer. Multiplying by $3/B$ sandwiches the gain. The relative error $O(1/K)$ in $B$ times $s_*$ is $o(1)$ inside the bracket. Large negative offsets give the wrong sign, large positive ones lose against a fixed trial, and $e^{-2s_*}(s_*-c_0+1/2)$ peaks uniquely at $c_0$. I recover $.3898271494$ and $1.4591433364$ for offset and prefactor. I did not use or reproduce the exploratory stationary-point integrations. No disagreement in the analytical comparison; the limiting argument gives no numerical onset or unrestricted rigidity.

**A07i.4s.2 / R22v6P1, separate check only.** [Review 12 §5](null-complete-bag.review12.md#5-realization-and-both-joins) SHA-256 `e2a12685cd2a6237aa8be180a7b6285a842f53489e3ffa6419183d5915802495`, [neck v6](null-complete-bag.md) `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c`. On **each active** core $z=3/2+w$, $0\le w\le1/9$, the switch vanishes. Write $b=20-w$, $S=e^{-2w+1/20-1/b}$. I independently enclosed $b^6\mathcal N_0/S$ from (13), affine in $S$ after clearing, using both Taylor orders five and six at the actual exponent and 16 rational cells. Both lower bounds are positive. As $Y=S[1+z(2+b^{-2})/2]\ge5S/2$, the residual satisfies $N\ge80r S^2/z^4$. Also $v^2=1-S\le2.01w$ and $S\ge s_0=T_3(-2.01/9)$. Integrating $\sqrt N\,dz/v$ twice, using $v\le29\sqrt w/20$, $z\le29/18$ and dividing by $\sqrt{8\pi}$ gives precisely the reported excursion. With $\pi<22/7$ its square divided by $r$ exceeds $.2554008>1/4$. Thus **supported** for the monotone one-field residual profile or multiplet path length, not the multiplet chord, shifted sum, unit lower bound at one, or stability. No broader R22 verdict.

## 9. Runnable independent calculation

Command: `python3 -` with the following single block on standard input, assertions enabled (Python 3.10+, standard library). I executed these calculations in isolated Python evaluation, not from disk. The block concatenates the independent sections. Coefficients are exact fractions; de Casteljau uses common-denominator integers. For the two signed normal reductions the exponent digits encode independent $H,Y,k/a^2,\dot Y,\ddot Y$ in base six (each degree below six); for the signed strip use base 32 in $x_c$ with the next digit for $\delta_c$. Numerical printing and the final Planck and asymptotic constants use floating point. In the closed output each tuple is the certified ppm floor and a rounded center **lower probe** for $D_2$. Positive lower tests are assertions, not rounded decisions.

```python
from fractions import Fraction as R
from math import comb,lcm,pi,exp,sqrt,log,factorial
from itertools import accumulate,zip_longest
class P(tuple):
    def __new__(cls,c):
        if isinstance(c,(str,int,R)): c=[c]
        a=list(map(R,c)) or [R(0)]
        while len(a)>1 and not a[-1]: a.pop()
        return tuple.__new__(cls,a)
    def __add__(p,q): return P(a+b for a,b in zip_longest(p,P(q),fillvalue=0))
    __radd__=__add__
    def __neg__(p): return P(-a for a in p)
    def __sub__(p,q): return p+(-P(q))
    def __rsub__(p,q): return q+(-p)
    def __mul__(p,q):
        q=P(q); c=[R(0)]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            if a:
                for j,b in enumerate(q): c[i+j]+=a*b
        return P(c)
    __rmul__=__mul__
    def __truediv__(p,r): return p*(1/R(r))
    def __pow__(p,n): return P(1) if n==0 else p*(p**(n-1))
    def __call__(p,z):
        v=R(0)
        for a in reversed(p): v=v*z+a
        return v
    def d(p): return P(i*p[i] for i in range(1,len(p)))
    def cancel(p):
        assert p(1)==0
        return P(accumulate(p[:-1]))
x=P([0,1]); e=1-x
def initial(p):
    n=len(p)-1
    b=[t/comb(n,i) for i,t in enumerate(p)]
    den=lcm(*(t.denominator for t in b))
    a=[int(t*den) for t in b]
    for j in range(1,n+1):
        for i in range(n,j-1,-1): a[i]+=a[i-1]
    return a,den
def split(a):
    L=[]; U=[]
    while a:
        n=len(a)-1; L.append(a[0]<<n); U.append(a[-1]<<n)
        a=[u+v for u,v in zip(a,a[1:])]
    return L,U[::-1]
def leaves(a,d):
    if d==0: yield a
    else:
        for b in split(a): yield from leaves(b,d-1)
def bounds(p,d=0):
    a,m=initial(p); m <<= (len(p)-1)*d
    j,k=zip(*((min(b),max(b)) for b in leaves(a,d)))
    return R(min(j),m),R(max(k),m)
def low(p,d=0): return bounds(p,d)[0]
def pos(p,d=0):
    l=low(p,d); assert l>0,l
    return l

half=R(17,2)
rows=[(680,[-820,485,-446,289,-129],(10,2631,4799),(14,1813,5092)),
(760,[-558,223,-195,109,-57],(14,2229,8527),(20,1517,7070)),
(821,[-388,101,-88,38,-24],(20,1759,8111),(28,1238,5996)),
(616,[-1080,868,-980,1035,-1008,669,-235],(7,3282,3653),(half,2609,3627)),
(615,[-1069,817,-890,898,-850,550,-194],(half,2674,5570),(10,2212,6018))]
for i,(K,c,left,right) in enumerate(rows):
    q=P([1000]+c); h=q-2*e*q.d(); q2=q*q; q4=q2*q2
    length=sum(a*R(comb(2*j,j),4**j*K) for j,a in enumerate(q))
    def J(p,n): return 2*e*(p.d()*q-n*p*q.d())
    X=x*h*h+e*q4/K**2; Y=e*h*q+x*J(h,1)-e*q4/K**2; U=Y+2*X
    m=Y(0)/q2(0); assert m>0
    L=3*(X+Y); T=3*X+Y; G=J(U,2)
    HU=x*h*G; UU=e*q*G+x*J(G,3)
    fm,fp,xm,xp,rm,am,ap,d1,d2,cm=map(R,
        ('.0065','.04','1.06','1.20','.77','1.8','2.1','.24','.15','5.4') if i<3 else
        ('.01','.09','1.22','1.30','1.20','2','2.3','.30','.37','5'))
    frac=[]; den=4*e*q**8; tests=[]
    for chi,v,j in (left,right):
        u=R(v,100000); b=u*chi
        F=q2+2*u*U-2*b*X
        N=-2*Y*F-2*u*(UU-HU); Pn=N.cancel()
        rho=3*X*(q2-b*X)-3*u*(Y*U-2*HU)
        polys=[q-100,1001-q,m*q2-Y,m*q2+Y,F-fm*q2,xp*q2-2*b*X,U,rm*q2-6*u*U,L,T,
               ap*q2-b*L,ap*q2-b*T,Pn-q4/10**6,rho-R('1.9')*q4,2*rho-N-3*q4,rho-N]
        assert min(low(p,3) for p in polys)>=0
        z=R(27,100); r=R(4,25)
        assert F(z)<fp*q2(z) and 2*b*X(z)>xm*q2(z) and b*L(0)>am*q2(0)
        assert u*r*J(Y,2)(r)**2>(m*d1*q(r)**3)**2 and u*abs(J(Y,2)(0))>d2*m*q(0)**3
        assert 12*(b-2*u)*10**6>cm*K**2 and 2*b*10**6>K**2
        A=3*K**4*Pn*10**9; B=A/(1000*b); frac.append(B)
        assert A(0)<4358000*den(0)
        pos(B-j*den,7); pos(A-804467*den,3)
        t=R([0,117,83,0,0][i],1024) if v==left[1] else R(0)
        assert B(t)<(j+1)*den(t)
        t=[0,R(2113,20000),R(203331,2500000),0,0][i]
        assert A(t)<2853625*den(t)
        if i==2 and v==1759: pos(A-2853624*den,12); print('abs high',float(A(t)/den(t)))
        if i==3 and v==2609: assert A(0)<804468*den(0); print('abs low',float(A(0)/den(0)))
        if i!=1:
            jx=R(83,1024) if i==2 else R(0)
            assert B(jx)<8876*den(jx)
        if i==3: assert B(0)<3900*den(0)
        tests.append((j,round(float(u*abs(J(Y,2)(0))/q(0)**3/m),6)))
    if i==1:
        w=R(7381,10000); a,b=frac; B=(1-w)*a+w*b; t=R(2113,20000)
        assert (1-w)/14+w/20==R(77857,1400000)
        pos(B-8875*den,7)
        assert b(0)<a(0) and b(t)>a(t) and max(B(t)/den(t),B(0)/den(0))<8876
        print('ppm high',float(B(0)/den(0)),float(B(t)/den(t)))
    print(K,length,q(1),bounds(q.d())[1],tests)

M=R(13091,5000); t=3*M/4
for lo,hi,s,limits in [('2/3','.867','5/2','1.381 .364 .244 .004728'),('.867','.877','2.31','1.604 .665 .345 .00003045'),('.877','1','2.25','1.592 .703 .013 .002257')]:
    s=R(s); k=R(lo)+(R(hi)-R(lo))*x
    z=(M+R('1e-6'))*k-(4*s-1-s*s)*((1+t)*k-t/2)/(3*s)
    j=s*(2*k-z*(2*k-1)); det=2*j*k-k*k-j*j/4-6*s*k*(M*k-z)*(1-k)
    vals=[low(p,4) for p in (z,M*k-z,s*(2-z)-R(67,125),det)]
    assert all(v>R(l) for v,l in zip(vals,limits.split()))
    print('band',float(vals[-1]))
orig=P([1790,146,103,63,66,75])/1000
mod=orig-R('.243')*x**20
fif=(P([1745,134,93,92,-35,181])-210*x**20)/1000
third=P([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,
-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,
-93687420,-100000000,60627397,100000000,-67402102])/10**6
last=P([1800,520,200,35,300,0,-955])/1000
def flow(P0,l,b):
    g=e*P0; d=g.d()
    r=3*(x-b*x*x+l*(g*g-6*x*g-4*x*g*d)); w=-r.d()/3
    assert w==-1+2*b*x+l*(6*g+6*x*d+2*g*d+4*x*(d*d+g*d.d()))
    return g,r,w,r-g*w,6*l*(g+2*x)
def loss(Q):
    a,m=initial(Q);return R(sum(max(0,max(z)) for z in leaves(a,6)),128*m<<(6*(len(a)-1)))
def sample(g,V,w,r):
    return (2*r*g(r)/w(r))*(V.d().d()(r)+V.d()(r)*(1/r+g.d()(r)/g(r)-w.d()(r)/w(r))/2)
L=R(33,160); E=R(297,640); l15=R('.20632'); b15=R('.47454')
for P0,l,b,wmin in [(orig,L,E,'1/1000'),(mod,L*R('.999'),E*R('.999'),'1/20000'),(fif,l15,b15,'1/40000')]:
    g,r,w,V,S=flow(P0,l,b)
    for f in (P0-R('1.5'),P0.d()+R('4.86'),w-R(wmin),r-R('1.5'),V-1,-1-g.d(),3+g.d()):pos(f,6)
    if P0!=orig: pos(3*b*g(0)-S,6)
    else:
        pos(w-R('.001'),2)
        for f in [r-R('1.5'),V,-g.d()-1,g.d()+3,S.d()/3+2*b,-S.d().d()-R('.1')]:pos(f)
        u=R('.87'); assert R('2.4929')<S(u)<=S(u)+5*S.d()(u)**2<R('2.493')
    print('flow',P0(1),float(3*b*g(0)),float(1-4*l-2*b),float(2*l*g(0)*abs(g.d()(0))))
    assert l*(g(R(1,4))*g.d()(R(1,4))/g(0))**2>R('.32')
for P0,lim in [(mod,'.157'),(fif,'.102'),(third,'.398'),(last,'.434')]:
    Q=(P0-P0(1)).cancel(); assert loss(Q)<R(lim)
    if P0==fif: assert 2*loss(-Q)/R('1.745')<R('.121') and low(P0,6)>=R('1.745')
    print('log',float(loss(Q)))
g,r,w,V,S=flow(mod,L*R('.999'),E*R('.999'));pos(2*mod*w-R('.000256'),8)
for scale,mn,mx in [('1','.000146',0),('40000/40001','.00005094',39),('80000/80003','.000003378',R('2.61')),('10000000/10000383','.00000033406',R('.322'))]:
    l=l15*R(scale); b=b15*R(scale); g,r,w,V,S=flow(fif,l,b); pos(2*fif*w-R(mn),8)
    if mx:assert (1500000*fif*w)(R(662583,2**20))<mx
    else:pos(w-R('.00003837487'),8)
print('sample15',float(sample(g,V,w,R(678486463,2**30))))
for chi,lim in [('4.5','.01980720'),('6.17','.00129539')]:
    b=R('.999');l=b/R(chi);g,r,w,V,S=flow(last,l,b)
    assert low(last,6)>=R('1.8') and low(-g.d(),6)>=R('1.28') and low(V,6)>=R('.003')
    for f in (g.d()+R('2.34'),w-R(lim),3*b*g(0)-S-R('2.63')):pos(f,6)
    print('A30',float(low(w,6)),float(1-4*l-2*b),float(l*(g(R(1,4))*g.d()(R(1,4))/g(0))**2),float(2*l*g(0)*abs(g.d()(0))))
assert flow(last,R('.995')*8/49,R('.995'))[2](R('.446'))<R('-.000911')

def roots22(a,i=0,d=0):
    assert a[0]*a[-1]!=0
    if min(a)>=0 or max(a)<=0:return
    if d==22:
        t=[k for k in a if k]; assert sum(u*v<0 for u,v in zip(t,t[1:]))==1
        yield i
    else:
        for j,b in enumerate(split(a)):yield from roots22(b,2*i+j,d+1)
def box(p,i):
    a,m=initial(p)
    for k in reversed(range(22)): a=split(a)[(i>>k)&1]
    m<<=22*(len(p)-1)
    return (R(min(a),m),R(max(a),m))
def tay(z):return sum(z**k/factorial(k) for k in range(18))
Q=(third-2).cancel(); B=1-third/2
for p,lim in [(B,'.129'),(Q,'12.14')]: assert max(map(abs,bounds(p,6)))<R(lim)
assert R('6.07')*R('.129')**13/(1-R('.129'))<R('2e-11')
T=-Q/2*sum(B**j for j in range(13)); T=P([0]+[c/(j+1) for j,c in enumerate(T)])
for i,(lv,bv,win,floor,tests) in enumerate([
('.20431','.47254',3429329,51,'17.46866340 17.4686648 19.01275 19.01280 575.002 575.010'),
('.20430778','.47253815',3429325,22,'.15364256 .15364294 .1672234 .1672242 574.969 574.977')]):
    l,b=R(lv),R(bv);g,r,w,V,S=flow(third,l,b); d=6 if i==0 else 10
    for p in (third-R('1.749'),g.d()+R('2.321'),-g.d()-R('1.600')):pos(p,6)
    vals=[low(p,d) for p in [w,2*third*w,V,R('2.47975' if i else '2.4798')-S]]
    assert all(v>R(s) for v,s in zip(vals,('3.86e-8 1.76e-7 1.58 5.10e-7' if i else '.00000243 .00001461 1.58 0').split()))
    print('III',*[float(v) for v in vals],3*b*g(0),float(l*(g(R(1,4))*g.d()(R(1,4))/g(0))**2),float(2*l*g(0)*abs(g.d()(0))))
    if not i: assert S(R('.878'))>R('2.47977595')
    else:
        z=R(877907208,2**30); a=sample(g,V,w,z); print('sampleIII',float(a),float(w(z)),float(360*pi*b*a))
    D=(third*w).d()-Q*w; Pm=1500000*third*w; cells=list(roots22(initial(D)[0]))
    assert len(cells)==14 and win in cells and min(Pm(0),Pm(1))>floor
    assert min(box(Pm,j)[0] for j in cells if j!=win)>floor
    u,v,c,f,o,h=map(R,tests.split()); U,W=box(Pm,win); assert u<U<=W<v
    m=T(R(2*win+1,2**23)); eps=R('1e-6'); rem=R(3,factorial(18))
    a=U*(tay(m-eps)-rem); b=W*(tay(m+eps)+rem);assert c<a<=b<f
    A=2*x*g*D.d().d()+(5*x-4*x*third+3*g+6*x*g.d())*D.d()
    l,rng=box(A,win); assert o<l<=rng<h and box(D.d(),win)[0]>R('9.74')
    p=2*g*w-r; assert (p-r).d()(R(1,2))<R('-.00082') and p.d()(R(3,4))>R('.0146')
    print('contact',len(cells),win,float(m),float(a),float(b),float(l),float(rng))

# Kronecker: H,Y,K=k/a^2,Y',Y'',alpha,beta as independent indeterminates.
# Split affine coefficient dependence into the three basis cases.
H=x; Y=x**6; K=x**36; Yp=x**216; Ypp=P([0]*1296+[1]); X=H*H+K
U=Y+2*X; Hd=Y+K; Xd=2*H*Y; Ud=Yp+2*Xd; Udd=Ypp+4*(Hd*Y+H*Yp)
for s in [-1,1]:
    A=-s*(Hd+H*H); B=-s*X
    a,b=3*A,A+2*B; scal=a+3*b; tr=a*a+3*b*b
    c,d=-6*Udd,-6*H*Ud; boxR=c+3*d
    assert scal==-6*s*U and (b-scal/6)/2==-s*X/2
    for l,v in [(0,0),(1,0),(0,1)]:
        def val(z,t):
            Q1=2*t-2*boxR+scal**2/2-2*scal*z
            Q3=z**2-2*scal*z/3-tr/2+scal**2/4
            return z-scal/2-s*(l*Q1/6+v*Q3)
        rho=3*X-3*v*X**2+3*l*(Y*U-2*H*Ud)
        N=-2*Y*(1-2*l*U-2*v*X)+2*l*(Udd-H*Ud)
        assert val(a,c)==s*rho and val(b,d)==s*(rho-N)
        assert 3*(1-2*v*X)*Xd+3*l*(Yp*U+Y*Ud-2*Hd*Ud-2*H*Udd)+3*H*N==P(0)
print('signed tensor and conservation OK')
# bivariate (x,delta) encoded by powers 1,32
D=x**32; m=1+D*x*x
def dx(p):return P((i%32)*p[i] for i in range(1,len(p)))
def norm(p):return sum(abs(t)*R('.001')**(i//32) for i,t in enumerate(p))
X=(1-x)*(1+5*D*x*x)**2+x*m*m; Y=4*D*x*x*m*(6*x-5); U=2*X+Y
J=x*m*m*dx(U); Z0=4*x*(1-x)*dx(J)+(2-4*x)*J; Z=P(Z0[34:]);assert Z0==D*x*x*Z
Z1=m*m*(1+5*D*x*(1-x));assert Z==24*x*((14-16*x)*Z1+4*x*(1-x)*dx(Z1))
Tc=m*(6*x-5); Ta=-2*U*Tc-Z/4; Tb=-2*X*Tc
def dm(p):return m*dx(p)-4*dx(m)*p
print('signed bounds',*[float(norm(p)) for p in [dm(Tc)-6,dm(Ta),dm(Tb),X,Y,U,Z,-2*x*(1-x)*m*(1+5*D*x*x)*dx(U)]])
for n,v,K,q1 in [(6,R(2044287,98150000),680,-820),(10,R('.03282'),616,-1080)]:
    c=360*pi*v/n; print('Planck',round(c,4),round(6*c*(1-q1/500+(1000/K)**2),4))
q=R('2.01')/9;s0=1-q+q*q/2-q**3/6
r22=10*R(7,22)*(R(4,3)*s0*R(20,29)*R(18,29)**2)**2
print('excursion^2/r >',float(r22));assert r22>R('.2554')
z=sqrt(1.5);c0=1/3-log(4*z/(1+1/sqrt(2)))+pi/(2*sqrt(2))
print('offset, prefactor',c0,9*sqrt(2)/4*exp(-2*c0))

# R22 core only: clear b^6/S in (13), bound S by alternating Taylor polynomials
w=x/9; z=R(3,2)+w; b=20-w; d=2*b**2+1
j1=-z*d;j2=z*z*(d*d-2*b);j3=z**3*(-d**3+6*d*b-6*b*b)
lin=-(2*z*z+128)*b**6+(z*z+56)*j1*b**4+8*j2*b*b-8*j3
quad=96*b**6-72*j1*b**4-8*j2*b*b+8*j3+12*j1*j1*b*b+4*j1*j2
c=(2*w-R(1,20))*b+1
for n in (5,6):
    Q=sum((-c)**j*b**(n-j)/factorial(j) for j in range(n+1))
    print('core T',n,float(pos(lin*b**n+quad*Q,4)/20**(6+n)))

for a,b in [(0,0),(1,0),(0,1)]:
    H=x; d=x**6; j=x**36; k=x**216
    N=-2*d+4*b*H**2*d+a*(12*d*d+6*H*j+2*k)
    O=2*H-2*a*j-12*a*H*d-R(4,3)*(b+9*a)*H**3
    Od=2*d-2*a*k-12*a*(d**2+H*j)-4*(b+9*a)*H**2*d
    assert Od-3*H*O==-N-6*H**2+4*(b+9*a)*H**4
    assert 3*a*(j+9*H*d)-3*H*(1+3*a*d+R(27,2)*a*H**2)==-R(3,2)*O-(R(117,2)*a+2*b)*H**3
for m,s,Z,n,cs in [(R(323,125),R(2),3-7*x/5,125**2,[-15750,353250,-855625,647500,-122500]),
                    (R(261,100),R(9,4),R(5,2)-3*x/4,25600,[-201316,793116,-1076625,558900,-72900])]:
    p=s*(2-Z*(2*x-1)); E=2*p-1-p*p/4-6*s*(m-Z)*(1-x)
    assert n*E==P(cs)
    print('join',float(pos(E((2+x)/3),4)),[(4*s-1-s*s)*(1+3*m/4-3*m/(8*y))-3*s*(m-Z(y)) for y in (R(2,3),R(1))])
```

Observed output:

```text
680 174023/174080 379 -945/2 [(4799, 0.400821), (5092, 0.276202)]
ppm high 8875.601223594284 8875.326958393369
760 194423/194560 522 -407 [(8527, 0.302267), (7070, 0.205715)]
abs high 2853624.026824275
821 52535/52544 639 -661/2 [(8111, 0.213897), (5996, 0.150543)]
abs low 804467.2482601206
616 1261335/1261568 269 -1603/3 [(3653, 0.591768), (3627, 0.470421)]
615 628277/629760 262 -558 [(5570, 0.454924), (6018, 0.376325)]
band 0.0047285063313328105
band 3.0459716531067174e-05
band 0.0022570240991764685
flow 2243/1000 2.492015625 -0.753125 1.2138885
flow 2 2.489523609375 -0.751371875 1.2126746115
flow 2 2.4842169 -0.77436 1.1600115048
log 0.15671010992958725
log 0.10183769891415445
log 0.39741382084593624
log 0.43399985635842314
sample15 -5987301.888464363
A30 0.01980720977710812 -1.886 0.3122598837647027 1.022976
A30 0.0012953915217367143 -1.645649918962723 0.22774221668414296 0.7460927066450568
III 2.4322603764059632e-06 1.4618182675141479e-05 1.58238 2.038005884474695e-05 123987951321/50000000000 0.3195810572872215 1.1443037977145432
contact 14 3429329 0.08470261230908661 19.012757960148758 19.012797399600238 575.0028667457913 575.0095977972629
III 3.8650862377864795e-08 1.76770051103571e-07 1.58238555 5.102453219712789e-07 49594986362649/20000000000000 0.31957758477022685 1.14429136389128
sampleIII -22840382.442602858 4.875841567829646e-08 -12206541210.14565
contact 14 3429325 0.08470286304295539 0.16722342120430972 0.16722415731992304 574.9697481520135 574.9764789738402
signed tensor and conservation OK
signed bounds 0.05406 307.81767194706 13.08130319704 1.018049 0.044044 2.008054 727.89836976 0.0964852848
Planck 3.926 113.1314
Planck 3.7119 129.069
excursion^2/r > 0.2554008048246645
offset, prefactor 0.38982714943852237 1.4591433363971202
core T 5 1.287822532426079
core T 6 1.2837473170622193
join 0.0009857976466049383 [Fraction(2699, 2000), Fraction(3, 1000)]
join 0.0011035871505737304 [Fraction(6593, 25600), Fraction(97, 12800)]
```
