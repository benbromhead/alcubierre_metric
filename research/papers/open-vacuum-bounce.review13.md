# A04 / R13 · Independent physical-relevance review of v7

<!-- review: physics d7e0f38b0fc82628e1a690cc198587043e9fc55570c9e2f522b265186e36af3f -->

## Abstract and agent verdict

**Retain the mathematical companion; hold external submission.** I find a counterexample to three prescribed chart implications, not a self-consistent quantum violation. The tuned open solution has $\alpha,\beta<0$, $\Lambda|\alpha|=3r$, $|\alpha R(0)|=6$, $|\alpha\ddot R/R|_0=1+2r$, $f(0)=-1$ and $F_{\rm eff}(0)=-1-2r$. Neither changing the positive constant nor using a different turn rescues the simultaneous unit tests. The positive-Euler comparison changes the law and costs negative residual radiation. At $r=1/3,\bar\beta=1/12$ the common local floor is $1/8$, the gravity-only minimum is zero and the minimum central Wick increment is $15/16$ **within the specified positive-addition class**. I find a stronger conditional two-zero result below, not a measurement of Newton's constant.

I support v7's finite-many-turn result for $r>3$ and, **separately**, the journal's infinite-return proof and singular ends for sufficiently small initial squared radius at each fixed $r>3,d>0$. The latter give finite affine length and both signs of infinite null mass; they cannot be used as complete-line examples. Neither many-turn result is in the formal root. This is an agent assessment, not peer review, human approval, independent Lean replay or submission clearance.

## 1. Evidence and notation

I hashed the [draft](open-vacuum-bounce.md) at the marker above. Separate locks on [the return argument](../../logs/20261230T220002Z.md): bytes **1–7223**, SHA-256 **ec64818d36541b12557830a161c509c6b4a66dba2545ec8a29f8cda03d6a65d3**, A15.19–19d; bytes **7224–10090**, **a102cf48216f636a8bc6a0043a7ba97a8ae7380b13af285aa8940f319234c164**, A15.19e–g. No later additions are covered. Request inputs: [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [011:70,73,80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80), [012:71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029:8](../../logs/029-draft-and-request-reconciliation.md#L8), [07:00 closeout and calculations](../../logs/20261230T070002Z.md) d88f7d9969f5, [08:00 comparison and transfer](../../logs/20261230T080002Z.md) 2518270b463b. Historical dispositions are not verdicts on these bytes. Equation numbers refer to v7 unless attributed to a source; reference numbers follow v7 through [21].

| Symbol | Meaning here |
|:--|:--|
| $G,G_N,\ell_P$ | Einstein tensor, Newton constant, $\sqrt{G_N}$ in natural units |
| $S_{\rm cl},T^Q$ | Residual $G-T^Q$ and local tensor (1), not a specified matter state |
| $a,t,H,\eta,\lambda$ | Radius, cosmic time, $\dot a/a$, conformal time, affine parameter $d\lambda=a\,dt$ |
| $\sigma,r,d,K,m$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $s,h,p,q,U$ | $t/\sigma,\sigma H,h',p',(\sigma/a)^2$; prime means $d/ds$ |
| $D,E,A,L$ | $h^2-U,p+U,2D+E=\sigma^2R/6,\sigma^2\rho_{\rm cl}/3$ |
| $f,F_{\rm eff},f_g$ | Metric derivative, residual null-Ricci coefficient, gravity-only derivative in scalar assignment; tilde denotes comparison law |
| $\kappa,U_c,N_c,Z_c$ | (22) limiting $h^2$, central $U$, $\kappa+U_c$, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $\bar\alpha,\bar\beta,\bar m$ | Alternative parameters divided by $\sigma^2$, and their maximum absolute value |
| $C_{\rm rad},Q_s,W_\varphi$ | Geometric density coefficient of $a^{-4}$, equal-coefficient scalar term, $(8\pi G_N/6)\Delta\langle\varphi^2\rangle$ summed over fields |
| $V_\chi,T_\chi,J_\chi$ | Added variances for $\chi=a\varphi$, its conformal derivative, and spatial gradient (traced) |
| $Z,w,v,I,x,i$ | $1/U,(\log a)_\eta,w_\eta,I_a$ of (20), then $Z,I$ at an upward crossing; $\mathcal I$ denotes an affine integral |
| $B_0,p_0,\lambda_0,c_0$ | Separate zero-box test: positive Euler coefficient, $B_0/a_{\min}^2,B_0\Lambda/3,-C_{\rm rad}/(3B_0)$ |

## 2. What is established, and at what scale?

In signature $-+++$ the mixed Ricci eigenvalues times $\sigma^2$ are $3(D+E),3D+E$ (spatial triple). The time Hessian of $R$ times $\sigma^4$ is $6A''$, the spatial eigenvalues $-6hA'$. Contraction of (1) gives
$$
 L=D+rD^2+2hA'-AE,\qquad
 -\sigma^2(\rho_{\rm cl}+P_{\rm cl})/2=(1+2A+2rD)E+A''-hA'.
$$
Thus $L'=2h(q'-F)$ is not a license to divide by $h$ at a turn. Section 9 reconstructs the connection and all components off shell. The residual is exactly $-\Lambda g$ on $L=d,q'=F$; this is a legitimate constant term, not proof that $T^Q$ is realized. Spatial isotropy, time-only pressure and geodesic comoving flow suffice for spatial conservation.

For $K U_b^2-U_b=d>0$, $h=p=q=0$ gives $h'''=2d+U_b$ and the even quartic coefficient $(2d+U_b)/24$ in relative radius. Only $d=r$ makes $U_b=1$. Strict outward entry $h>0, U<U_b$ prevents a new zero by the positive last term in (14). The upper estimate on $V'$ in (10) first bounds jets on finite intervals and then bounds $\log V$ via $-U'$; $h$ is separated from zero. Integrable $p^2$, bounded $q,q'$ imply $p,q\to0$; then $h_*^2+rh_*^4=d$. The stable late linear system in §6.1, with a reduced decay exponent for Jordan factors, justifies the stronger radius equivalent. Merely having a rate limit would not. Both entries persist on compact-time perturbation in $L=d$ since $L_U=2K U_b-1>0$. Displacing $p$ positively and then shrinking the neighborhood gives one simple minimum. Displacing negatively gives a maximum between two minima: four zeros of $h$ would force $q'=0$. Neither is stability of quartic degeneracy or a PDE result.

**Geometry.** The map $e^{-x_{\rm chart}}>0$ covers the full upper half-space; bounded conformal time restricts the conformal image, not the hyperbolic slice. Spatial distance at most elapsed conformal time characterizes causal reachability. Complete slices give Cauchy time and compact diamonds; every unit hyperbolic line minimizes on every segment. A timelike shortcut is impossible. For any geodesic $a^2$ times spatial velocity is parallel with constant norm, so a positive radius floor controls both speeds and prevents finite-parameter escape even for spacelike geodesics. Thus the complete branches are timelike complete and globally hyperbolic, meeting [9], not merely the chart endpoint predicate. The larger conformal wedge is not an isometric continuation. On the line $G_{kk}=-2E/(\sigma^2a^2)$; bounded $E$ and the exponential bound control the absolute integral. The derivative of $H/a$ gives (4) with both boundary terms vanishing independently, not a principal value. Cutting at regular times preserves segment achronality but destroys the whole-line conclusion and allows local extension. No sphere, quotient or proper-subset argument is needed.

**Regime.** For a quartic center the active squared length is $m\sigma^2$, scalar amplitude $6mU_b>3$, first derivative zero, second relative cost $m(1+2d/U_b)>1$, variation length $\sigma/\sqrt{1+2d/U_b}$. At any turn put $z_T=p-U$. Then $mU>1/2$, $rU=1+2z_T+(z_T^2+d)/U$. Passing unit scalar amplitude forces $m|z_T|\le1/6$, $mE>5/6$, $-F_{\rm eff}\ge rU>2/3$; thus $m|A''|>5/9>|A|$. This rules out (19) **jointly**, including at scalar zero. A global finite first-rate inequality propagates any zero by Grönwall; quartic and both optimizing curves have zeros on each flank. These comoving, pointwise rates do not equal ratios of global suprema for $Y=E/\sigma^2$; even $E(0)$ is locally minimal on the quartic solution.

At turns $F_{\rm eff}=-rU-d/U-z_T^2/U<0$. Completing the square gives the ceiling $-\sqrt{4rd+r/K}$ with $U-p=1/(2K)$ and $rp^2=d+1/(4K)$. All local $q$ work algebraically; §6.5 proves global attainment with $q=0$. Then $f=r/K$ but the amplitude is $3m/K$ and second cost $2m(1+4Kd+rp)>2m$. For an entire quartic orbit the minima lie respectively in $[1-2U_b-2C_P,1-2U_b]$ and $[1-2KU_b-2C_P,1-2KU_b]$, where $C_P$ bounds $|p|$; positive limiting offsets ensure attainment. At $d=r$ both coefficients cross zero on both sides. The sampled $r=100$ value $\min f\simeq-15.1903$ is not a certified floor. For simple complete bounces replace $U_b$ by the actual $\sup U$ in the lower bounds, not in the quartic upper estimates.

For the mixed test $B_T=\max(6|z_T|,3r|p|,r|p-2U|)$, the reciprocal bound in §6.5 peaks at $p/U=1/2$ with $11/12$; $d>0$ makes $B_T>12/11$. The $r=2$ sequence in (21) approaches this infimum, with $(f,F_{\rm eff})=(1-U,1-5U)$ at the minimum, but the active scalar and second costs tend to $24/11,54/11$. Not a global norm optimum.

**Dictionary and reduction.** Traces $-6\Box R,E_4/2$ give (15). With $8\pi G_N$ multiplying physical stress, real scalars, Dirac fermions (half per Weyl or Majorana) and Maxwell vectors give
$$
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0),\quad N_E=n_s+11n_D+62n_v.
$$
Here $\chi_{\rm vec}=-18$ for the quoted point-splitting/zeta scheme or $12$ for dimensional subtraction. Inverse-metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ before the stress factor $-2$; half the action halves the shift. Euclidean continuation reverses the action coefficient, not the Euler charge. Moving the first term left gives the metric sector $R-\alpha R^2/6$, **positive** square coefficient here. No nonempty list has the required Euler sign. In the collider class $\beta=G_N a_4/\pi>0$ by the stress normalization as well as the ratio and hypotheses in §7. Matching just the magnitude gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$; one scalar at $r=d=1$ gives $0.0297$ Planck lengths and curvature about $6786$ in Planck units. Multiplicity can lower Planck curvature, not those active-unit costs. At fixed $\Lambda>0$, direct substitution of $X_0=\Lambda/3$, $Y_0=0$ gives $H^2=a^{-2}+X_0+\beta X_0^2>0$ at controlled first order. No perturbative continuation through the bounce is shown. [8]'s self-consistency and regime do not follow.

## 3. Distinct recollapse statements and extension tests

**v7, Theorem 2 / A15.18–18d.** Reconstructing $pZ=v-w^2$ and $qZ^{3/2}=v_\eta-4wv+2w^3$ gives (20a) and $(L-d)'=-4h(L-d)$ under (20). There is no loss of the equation at a repeated turn. Before an expanding hit of $Z_b=1/U_b$, (9) bounds $p^2+h^2+rh^4/3$ from above by $h\max(V,0)+KU_T^2$; bounded-time escape is excluded by (10), including a lower bound on $V$ after bounding $p$. For $r\le3$ a first $w=1$ suffices by (20a), $Z_b<K\le4$ and $d>0$. I checked the edge cases:

* $r\le1$: $B_a=A+U_b>0$ initially by squaring $p_T>U_T-U_b$. While nonnegative and $w\le1$, $B_a''+3hB_a'+B_a\ge2d+U_b-rU_b^2/2>0$. At any zero of $B_a'\cos s+B_a\sin s$ before $\pi/(2\sqrt{2U_b})<\pi/2$ its derivative is positive. Thus $B_a/\cos s$ cannot fall; $Z''+2U_bZ>2$ forces entry or the earlier stop.
* $1\le r\le3$: writing $y=p_T/U_T$, for $y<1$ the logarithmic gain is at most $y^2\log2/2<2y/3$, covered by the sine comparison. For $y\ge1$, $(I-Z)_\eta=2dZ^2+Z(1-w)^2$ gives the stated $v^2$ inequality; $2r-2-Z_0>r-3+y^2\ge-1$ excludes a stall even at equality in $y\ge1$. Forward $q(0)\ge0$ is not a two-sided hypothesis. Strict entries and $p_T>0$ give a relative neighborhood for symmetric data.
* Above three the optimizer still enters: $1/2<y<1$ and $v^2\le1+6Kw^2$ up to the stop, from $I_\eta\le2K$, $w\ge y\eta$. The cost of reaching one exceeds $1/(4r)$, larger than the required gain. But at **different** data $Z_0\downarrow0$, the limiting quartic in (20b) is positive at $w=1$, has simple outer roots and transverse $w=0$ crossings. A fixed compact interval preserves any preassigned finite count for sufficiently small positive $Z_0$. The zero-radius boundary is not a spacetime. V7 neither uses nor proves an infinite sequence on a single physical orbit. Initially $\sigma^2R=6(y-1)/Z_0$ and the second cost $m(-F_{\rm eff})(1+y)/|y-1|$ both diverge in this limit; the first rate starts at zero. The first crest exceeds one, so the first-correction energy failure below occurs even on these finite examples. At subsequent maxima $E=(v+1)/Z<0$ for fixed crossing index and small data: the pointwise total null sign reverses.

**Separate R13v7E1 / A15.19–19d.** I tried to defeat the stronger result by secular drift of $I$, nonuniformity in the number of turns, moving-endpoint differentiation and loss of constraint at a turn. I find no such failure at fixed $r>3,d>0$.

1. Set $a_0=2(r-1)$, $c_*=(r-3)/3$. The derivative of $v^2-K+Z+dZ^2-(a_0-Z)w^2+c_*w^4-2Iw$ vanishes identically. At $Z=0,I=i$ the compact oscillation through zero has two simple outer roots for small $i$, and its upward return is transverse. Smooth return and uniform bounds hold near $(x,i)=(0,0)$ by the polynomial flow and separation from other zeros. The log drift $L_{\rm ret}=2\int w\,d\eta$ and $B_{\rm ret}=(i_+-i)/x$ are smooth up to the boundary by the exponential formula for $Z/x$; $B_{\rm ret}(0,0)>0$.
2. With $D_*=\sqrt{a_0^2+4c_*K}$ the two outer roots each have derivative $1/D_*$ at $i=0$ (differentiate the polynomial at each nonzero root). Their half-width and the other quadratic's constant in the shifted factorization are even. Substitution by sine of the angle before differentiating removes both endpoint singularities. The derivative has sign $2E_{\rm ell}-K_{\rm ell}$ at parameter $(1+a_0/D_*)/2>(1+\sqrt3/2)/2>0.93$. The first three terms beyond $-1$ in the normalized difference $K_{\rm ell}-2E_{\rm ell}$ sum to $0.75t_*+15t_*^2/64+35t_*^3/256>1$ at $t_*=0.93$; the rest are positive. Thus $\partial_i L_{\rm ret}=-k_*<0$. Section 9 independently differentiates the flow; the terminal-time term vanishes since $w=0$ there.
3. For $B_{\rm ret}\in[B_-,B_+]$ and $L_{\rm ret}\le-k_*i/2+C_*x$, put $Y_*=x\exp(-C_*i/B_-)$. Then $Y_{*+}\le Y_*\exp(-k_* i/2)$ and $Y_*-Y_{*+}\gtrsim ix$ on starting steps. Including the first possible exit, $\sum ix=O(x_0)$, $\sup x_{\rm start}=O(x_0)$, $\sum x\le i_{\rm end}/B_-$, so $i_{\rm end}^2\le i_0^2+O(x_0)(1+i_{\rm end})$. This controls the exit value of $x$ too, ruling out exit. After one step $i\ge i_1>0$; geometric decay is for each datum, not uniform as $x_0\to0$. For $i_0=0$ summing the two Taylor increments has error $O(\sum(i^2x+x^2))=O(x_0^{3/2})$, giving $i_\infty^2=2B_{\rm ret}(0,0)x_0/k_*+O(x_0^{3/2})$ and asymptotic ratio $\exp L_{\rm ret}(0,i_\infty)<1$.
4. Return durations have a positive lower and finite upper bound, and $Z/x$ has two positive bounds. Therefore conformal time diverges but $\int\sqrt Z\,d\eta$ and $\int Z\,d\eta$ converge. Comoving timelike and null lengths end in finite parameter. Opposite signs of $6(v-1)/Z$ at alternate extrema exclude bounded scalar amplitude, global finite relative first rate and continuation through any such limiting regular event. Both coefficients are unbounded below at maxima. The residual still has constant density, while the two corrections and total violate the conditions in §5. No physical field is supplied.

**Separate A15.19e.** The prefix estimate above works for $i_0\ge0$ small. For a fixed sufficiently small symmetric datum each orientation acquires strictly positive section $i$ after one return, using reversal $(-w,v,Z,-I)$ in reversed time. Nearby data, including either sign of initial $q$, retain both strict entries by finite-time dependence, not by assuming $I$ increases backwards. Time translation to a nearby minimum is smooth since $p_T>0$; the constraint is regular. Relative openness is credible; sizes need not be uniform, and this is not phase or inhomogeneous stability.

**R13v7P1 — A15.19f, clarify “proper”.** I support the stronger no-$C^2$ extension statement for the **whole** product. The invariant times $\sigma^4 Z^2$ is $12[(w^2-1)^2+v^2]$; the reference bracket cannot vanish since $v^2=8r/3$ when $w^2=1$. Compactness over a return, with duration varying continuously, gives uniform divergence at each end. A smooth same-dimensional isometric embedding onto a **strict open subset** of a connected spacetime has a first exit on a finite broken timelike path: timelike zigzag equivalence classes are open in local charts and hence there is just one. On the last interior piece $\eta$ is monotone; a finite limit gives an interior spatial limit by the unit-speed bound and hyperbolic completeness, while an infinite limit contradicts continuity of the target invariant. Replace “proper smooth isometric embedding” by the strict-image wording. A topologically proper embedding would already have closed image and miss the issue. This proof does not decide $C^0$ extension; [9] is unavailable on the incomplete solutions.

**R13v7P2 — A15.19g, distinguish meanings of divergence.** The line is achronal on every segment, not affinely complete. Its integral element is $-2(v+1-w^2)d\eta/(\sigma^2Z)$; uniform crossing neighborhoods with $v$ near $\pm\sqrt K$ contribute opposite masses each $\gtrsim 1/x$. Hence neither the total nor the identical local null integral exists as a Lebesgue integral. Integrating $(w/Z)_\eta=(v-2w^2)/Z$ gives the claimed negative whole-return integrals.

A further analytical observation, **not in the locks**: for sufficiently small data even the running one-end improper truncations tend to $-\infty$. In the negative integral formula the bracket is $[w/Z]+\int(1+w^2)/Z\,d\eta$. Bound $|w/Z|\le M_*/x_n$ within return $n$; each completed return $j$ contributes at least $b_*/x_j$ to the bulk, with fixed $M_*,b_*>0$ on the original small rectangle. Fix an integer $N_*>2M_*/b_*$. Shrink the trapped neighborhood so $|L_{\rm ret}|<\log(2)/N_*$. Then $x_{n-j}\le2x_n$ for $1\le j\le N_*$; these last completed returns alone dominate the boundary by $(N_* b_*/2-M_*)/x_n\to\infty$. The initial boundary is fixed. Reversal covers the other end. This is compatible with infinite absolute mass of **both** signs, not an integrability claim or a new certified result.

## 4. Trace, reassignment and the Wick test

At a quartic minimum $E_4=0$ and $\sigma^4\Box R=-6(2d+U_b)$; the tail reverses which vanishes. This fixes the two coefficients at fixed $G_N,\Lambda$. Allowing a different constant, $R-R_b$ and $E_4$ have opposite early and like late signs; three finite evaluation rows suffice and persist near the datum. This argument fails for distant optimizers (the second variation of the scaled Euler term is positive for $r\le1$). Instead a second trace on a solution with a minimum forces $D(A-D)$ affine in nonconstant $A$. With the slope denoted $\kappa$ and $y_c=D-\kappa$, differentiation yields $y_c^2-k_c=M_cU^2$ with $M_c\ne0$. Substituting into the trace on a varying subinterval gives coefficient $12k_c(y_c^2-k_c)^2/y_c^5$ of $U$. Nonzero $k_c$ would make a rational square have simple zeros. Thus $D+E=\kappa$, the centered cosh solution follows, and killing the linear and quadratic terms in $L$ gives (22), $0<r<1$. Its offset $U-p=1/K$ excludes even local intersection with the optimizer. Only the original parameters give a constant-only residual. A different trace is not a second vacuum solution.

On (22) the original minima are $(r-1)/K,-2\kappa$, scalar and second costs $6/K,8\kappa^2$, and $\mathcal I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$. For positive alternative Euler coefficient let $\omega=\bar\alpha/\bar\beta$ and $t_B=1/(1-\omega)$. Then $\bar\beta-\bar\alpha=1-r$, $\widetilde\Lambda\ge0$ iff $\omega\le1/2$. Unshifted counts require $n_s+n_D\le98n_v$ or $38n_v$ respectively. In Planck units $\sigma^2/\ell_P^2=N_E(1-\omega)/(360\pi(1-r))$, $\ell_P^2H_\infty^2=180\pi/[N_E(1-\omega)]$, $\ell_P^2\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2]$. The first vector scheme gives $9\pi/4$ for one Maxwell's squared rate. Central scalar amplitude $6\bar m/K$ need not exceed one, but its supremum $12\bar m\kappa\ge3$ and central second cost $8\bar m\kappa^2\ge1/(1-r)$ do. The mixed end costs at least $6/5$ by intersecting $6|t_B-1|,3t_B/2$. Differentiating $Z_c$ gives exact global $Y$ ratios $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ (first maximum at $Z_c=2/3$, second at one).

Both alternative coefficients are affine in $Z_c$; the common floor is the smaller of $(3r-1+2\bar\beta)/K$ and $3(1-t_B)$, possibly only a tail infimum. Its maximum is $3K/(5+r)$. The null measure weights $E^2$ relative to $E$ by $3N_c/4$. Subtracting the residual gives ratio $(1-2r-3\bar\beta)/K$ to the negative total integral; unshifted lists give **positive** local integral. Positive floor and negative local integral require exactly (28), in particular $1/5<r<1/2$. The cost $-C_{\rm rad}/\widetilde\beta=48(1-r\omega)/(3-r)^2$ ranges strictly between $16/3$ and $12(1-\omega)$ at fixed eligible $\omega$, and exceeds $480/49$ in (28). Neither six nor $51/11$ nor their positive mixtures work there. At zero box only the scalar cost intersects, at $3-2\sqrt2$ with **added** $3/(4\widetilde\beta)$; positive mixtures exceed $16/3$ iff $2n_s>23n_D$. The pure scalar shifted match needs $\zeta=n_s(1-\omega)/(34560\pi^2)$. This excludes certain numbers, not negative radiation as a state difference.

**A15.15–17c, journal versus v7.** The algebraic scalar assignment leaves $\widetilde\alpha-\widetilde\beta$ to gravity, so $f_g=1+2(1-r)A$ with minimum $(3r-1)/K$ and tail three. The assigned field with radiation has scaled pair
$$
 (3\bar\beta\kappa^2-3r(1-r)E^2,-4r(1-r)E^2),\qquad
 \mathcal I[Q_s+T_{\rm rad}]/\mathcal I[G]=3r/K.
$$
At the abstract example the local ratio is $1/16$, assigned ratio $3/4$, restored ratio one, cost $45/2$. A positive local floor does not protect the gravity-only derivative or change the residual sign.

The separate zero-radiation calibration is plausible **conditional on** a conserved locally covariant prescription, flat normalization, and the specified trace. The slab embeds conformally in a causally convex region of the future cone via Milne time: future causal curves stay in the cone and cannot overshoot the upper slice and return. The transported vacuum is spatially invariant, with conformal origin changes canceled by dilation weights. [22–24] support the field and trace inputs, not a state-independent radiation normalization. At $m_{\rm field}=0,\xi=1/6$ the two curvature coefficients in [23]'s coincidence scalar are $1/720$ each; the geometric trace at zero finite square is $G_N(\Box R+\mathrm{Ric}^2-R^2/3)/(360\pi)$ per real scalar. A conserved isotropic traceless difference from $Q_s$ is constant times radiation. Splicing $\log a$ smoothly to $\eta$ on a second time patch, unchanged near the event in question, leaves the local state and geometry there unchanged, fixes that constant to zero on the flat patch and hence everywhere on the splice. This uses the same prescription and transported state germs, not a transplant of a closed-universe mode sum.

For the proposed smooth positive addition, $P_*(\xi_H)=\operatorname{sech}(\xi_H/2)$ in hyperbolic distance has radial Laplacian $-3P_*/4$; the ball-coordinate Legendre expansion is a convergent positive Gram sum on compact subballs by [25]. Multiplication by a cosh time profile in each argument preserves positivity, and $\chi_{\eta\eta}=\Delta\chi+\chi$ fixes frequency $1/2$. Thus this is a smooth positive bisolution on compact tests preserving the commutator and Hadamard singularities, not a normalizable static oscillator. In the density difference the kinetic and improvement terms in $\mathcal H\partial_\eta V_\chi$ and $\mathcal H^2V_\chi$ cancel, leaving $2a^4\Delta\rho_{\rm phys}=T_\chi+J_\chi-V_\chi$. Here $J_\chi=3V_\chi/4$ by differentiating the constant spatial diagonal. With covariance amplitude $b_0$, the centered cosh load is $-b_0/8$ in physical comoving density times $a^4$ (sinh reverses it); the spatially constant frequency-one cosh gives $-b_0/2$. The first costs four times the minimum central Wick increment. Neither construction nor the splice is part of the v7 theorem.

**R13v7P3 — tighten the conditional crossing test, not the application.** If the whole negative load is a smooth spatially invariant **positive bisolution addition** on the slab, the end hypothesis in §6.9 follows and there is exactly one simple zero per side. Indeed $V_\chi-T_\chi-J_\chi=-2C_{\rm rad}/(8\pi G_N)>0$ and covariance Cauchy–Schwarz gives $|\partial_\eta V_\chi|\le2\sqrt{V_\chi T_\chi}\le2V_\chi$. The conformal interval is finite, so $V_\chi$ stays bounded and $W_\varphi\to0$ at both ends. The central bound $8(\bar\beta+r)/(K(3-r))$ exceeds even $\widetilde f(0)$ by $(3-2r+3r^2+2K\bar\beta)/(K(3-r))$. The gravity-only derivative is smaller by $2\bar\beta/K$ there.

For uniqueness put $u_*=\kappa/U_c=K/(3-r)$, $T_*=1/Z_c=\sec^2(\sqrt{u_*}\eta)$ centered at zero. The sign is that of
$$
 S_*=(f_g-W_\varphi)/Z_c=3T_*-4/K-(8\pi G_N U_c/(6\sigma^2))V_\chi .
$$
The wave equation and spatial invariance give $(\partial_\eta^2-4)V_\chi=2(T_\chi-J_\chi-V_\chi)<0$. Applying the same operator to $3T_*-4/K$ gives $18u_*T_*^2-12(1+u_*)T_*+16/K\ge2/u_*-2u_*>0$. Thus $\partial_\eta^2 S_*$ exceeds $4S_*$. Starting negative and ending positive in either outward direction, first contact has strictly positive outward slope (tangency would be a local minimum), then strict convexity precludes another crossing. Section 9 illustrates both profiles. This extension is my analytical check, not in v7. For an arbitrary difference of states neither positivity estimate is licensed. Even the proved zeros refer only to the rearranged **increment**, not a zero of an absolute measured gravitational response. Fix the reference Wick prescription, its finite curvature ambiguity, stress subtraction and gravitational action together before interpreting them.

**Fluctuations.** For the decaying Gaussian addition, at its symmetry slice the conditional classical density times $a^4$ is $|\nabla g_s|^2/6-g_s^2/4$ after retaining the spatial improvement on each realization. The value and three gradient components are independent centered Gaussians with variances $b_0,b_0/4,b_0/4,b_0/4$. Thus variance is $2b_0^2(3/(16\cdot36)+1/16)=13b_0^2/96$, ratio to squared mean $26/3$ ($26/(3n)$ for equal independent copies). This is only a mixture-of-means contribution. No quantum point variance or bound on a detector-scale smeared stress, gravitational response, higher operators or stability follows. A controlled application remains open.

## 5. Pointwise energy ledger

In each row a failure means somewhere on the indicated solution, not everywhere. NEC uses $\rho+P$; WEC adds $\rho$; DEC needs $\rho\ge|P|$; SEC needs NEC and $\rho+3P\ge0$. Original rows apply on the proved intervals, including the trapping example; alternative rows assume (22)–(25), $\widetilde\beta>0$, $\widetilde\Lambda\ge0$.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original $-\Lambda g$ | saturated | yes | yes | no |
| Original $G,T^Q$, either signed correction, bare $H^{(1)},H^{(3)}$ | no | no | no | no |
| Alternative constant alone | saturated | yes | yes | iff zero |
| Negative radiation, combined alternative residual, alternative local term, local plus radiation, signed third correction | no | no | no | no |
| Alternative first, $\bar\alpha<0$ or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Zero term | saturated | yes | yes | yes |
| Conditional scalar reference $Q_s$ | yes | yes | yes | no |
| Negative cosh increment, assigned scalar with load, transferred square, residual against assigned scalar | no | no | no | no |
| Positive sinh increment alone | yes | yes | yes | yes |
| Einstein negative-fluid total and combined source | no | no | no | no |
| A06d total, combined residual, local plus radiation, local for $\lambda_0>0$ | no | no | no | no |
| A06d local at $\lambda_0=0$ | yes | yes | no | yes |
| Independent physical state not specified by v7 | unknown | unknown | unknown | unknown |

The tuned scaled pairs for residual, total, local, first and third are $(3r,0),(-3,-2),(-3-3r,-2),(-3,4r-2),(-3r,-4r)$. At any minimum the total and original local null sum is $-2E$, third $-4rUE$. Between two increasing positive $D$ levels on expansion, $D'=2hE>0$ somewhere, giving first sum $-2(1+2rD)E<0$. On (22) the alternative residual sum is $-4(1-r)(\bar\beta+r)E^2$, local and signed third are negative late. First pair $(3\bar\alpha E(2\kappa-rE),4\bar\alpha E(\kappa-rE))$ has strong combination $-6\bar\alpha rE^2$; use $rN_c/\kappa=4r/K$. The reference has density $3\bar\beta[\kappa^2+(1-r)E^2]$, null sum $4\bar\beta(1-r)E^2$; the finite square has negative first parameter, hence negative late null sum even with the constant. On A06d at zero constant $B_0X<0$ and $Y>0$; local $\rho=3B_0X^2$, $\rho+P=-4B_0XY$, with $Y/(-X)\to2$ violating DEC late. For positive constant $X>0$ late. Positive pure constants in all comparisons have the first row's verdict.

## 6. Different lower-root law: check on transfer, not A04

For [A06d.3–5a](../../logs/20261229T120003Z.md#holding-radiation-fixed), let $z_0=a_{\min}/a$, $k_0=c_0p_0^2=p_0+p_0^2+\lambda_0$, $w_0=1-2B_0X=\sqrt{1-4\lambda_0+4k_0z_0^4}$, $h_0=B_0H^2=p_0z_0^2+(1-w_0)/2$. Only the lower root turns. For $0\le\lambda_0\le1/4$, $c_0>1$, $B_0Y=2k_0z_0^4/w_0$ gives positive acceleration at the simple minimum. Infinite cosmic and affine tails are Milne-like at zero constant, exponential otherwise. Full slices and a positive floor give the §2 extension and achronality checks, with absolute convergence also at zero since $Y=O(a^{-4})$. Metric derivative one, null infimum $\sqrt{1-4\lambda_0}$; radiation in the residual breaks NEC throughout. This is not a free-constant version of (17).

* The local integral has opposite sign to $J_0=\int_0^1 z_0^4(1/w_0-1)\,dz_0/\sqrt{h_0}$. At fixed $p_0$ differentiation gives positive bracket $2h_0-w_0(1-w_0)/2$. At criticality $h_0=(1-z_0^2)/2$ gives $J_0=\pi\sqrt2(1-6p_0)/(16(1+2p_0))$ versus negative initial sign. For fixed $c_0>7$ differentiate **rescaled** $J_0\sqrt{p_0}/(2q_0)$ with $q_0=p_0/(1+2p_0)<1/4$, $R_z=w_0/(1+2p_0)$, $A_z=(1-R_z)/(2q_0)$. Since $\partial_{q_0}A_z=A_z/(q_0R_z)$ the bracket is at least $1/2$ if $A_z\ge1$ and exceeds $1-4q_0$ otherwise ($1-A_z\le R_z$). Endpoint integrability gives continuity. Critical $p_0=1/[2(\sqrt{c_0}-1)]$ gives threshold **16**, not seven; at $c_0\le7$ already $p_0\ge1/6$. For fixed $c_0p_0>1$ the transformed denominator squared divided by $1-z_0^2$ tends uniformly to $c_0p_0(1+z_0^2)-1$.
* A06d.6–6a: at zero constant $B_0R=-3(w_0-1)^2/w_0$, with log derivative in $\log a$ of magnitude $2(1+1/w_0)^2\le8$. For $c_0\ge500001$, $j_*=\lambda_0/p_0\in[1,4]$, $p_0=(1+j_*)/(c_0-1)\le10^{-5}$. Then $x_R=B_0R/6\ge2(\lambda_0-p_0^2)/(1+2p_0)>p_0$. Differentiating in $\log a$ gives $16k_0^2 z_0^8/w_0^3$ and its logarithmic derivative $-8+24k_0z_0^4/w_0^2$. With $h_0,B_0(X+Y)\in[0,9p_0]$ this yields the stated conservative bounds $102p_0,24\sqrt{p_0},648p_0$. At $j_*=1$ the increasing relative weight against $z_0^3/\sqrt{1-z_0^2}$ gives fourth moment at least $24/(35\cdot1.001)>1/2$ after rationalization; at four the decreasing weight against $z_0^4/\sqrt{1-z_0^2}$ gives at most $35/48$. Thus the transition can be crossed within both cuts **only here with the wrong residual sign**. A06d.7: the positive-addition bound is $W_\varphi\ge c_0p_0=1+p_0+\lambda_0/p_0$ at the turn. Subtract from gravity-only $1+B_0R/3$: upper numerator $(2-1/p_0)\lambda_0-p_0-6p_0^2<0$ over $1+2p_0$. No universal tail inference on an infinite conformal interval.
* **R13v6E1 / A06d.5b–c**: set $e_0=1/(c_0-1)$ and $Q_*=j_* /(1+j_*)$, not $q_0$. Then $p_0=e_0/(1-Q_*)$. With $u_0=\sin^2\theta$ the rationalized numerator is $Q_*-(1+e_0)u_0^2$ times the positive weight in §9. At the limiting zero, weighted moments $M_n$ of $u_0$ satisfy $M_2=Q_*$ and $(7+2n)M_{n+2}=(5+2n)Q_*M_n+(6+2n)(1-Q_*)M_{n+1}$ by integrating a derivative of $\sin^{5+2n}\theta\cos\theta\sqrt{Q_*+u_0}$. Substitution for $n=0,1,2$ gives normalized load derivative $19Q_*/33+17(Q_* /(1-Q_*))^2/99>0$. The normalized root derivative in $Q_*$ exceeds $1/2$. Uniform analyticity on the compact angle interval near this zero gives a negative first correction for $j_*$, numerically $-17.59006/(c_0-1)$, not $-17.59006/c_0$ as an exact normalization. Also $c_0p_0=(1+e_0)/(1-Q_*)$ approaches from below: $Q_*\ge24/35$ by the increasing weight and the load derivative exceeds $(1-Q_*)(1+1/(2Q_*))$. I support this expansion, not monotonicity at all loads or transfer to the vacuum law.

## 7. Primary texts, provenance and prior-art guard

I opened the following equation/theorem passages, not just abstracts. Where access failed I make no equation or priority inference.

* [1, journal p. 083530-2, theorem, n. 1, (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2): nonstatic positive $C^2$, bounded invariants and null completeness, affine normalization as here. [2, v2 pp. 3–6, (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5) uses the real axis, complete boundaryless slices and both affine ends, a joint independent-endpoint lower limit, not an absolute-integrability guarantee. Neither supplies the prescribed-source IVP. [9, v4 p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) needs smooth (at least $C^2$), time-oriented, globally hyperbolic and timelike complete; not applicable to A15.19. [8, v2 pp. 2–3, Condition 1 and qualification](https://arxiv.org/pdf/0705.3193v2#page=2) requires semiclassical self-consistency and specifically cautions about Planck curvature, large fields and divergent coupling.
* [3, scan pp. 10–11 (1)–(6), (8), (10), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), SHA-256 5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74: $+---$, conformal time, minus in (2), fourth derivatives removed after (5). $J_{00}=a^{-2}$ means comoving $a^{-4}$. With rescaled radius squared $180\pi a^2/G_N$, (12) gives $(\widetilde\beta,C_{\rm rad})=G_N(1,-6)/(180\pi)$ or $G_N(11/2,-51/2)/(180\pi)$, complex scalar or Dirac. I also see no analogous $a^{-2}$ beside $11/(960\pi^2)$ in (8); rely on (12), not a silent correction. Branch (15) approaches Milne by (18). [18, v2 pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19, v2 pp. 2–4 (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) give $-1/(480\pi^2a^4)$ per real scalar, hyperbolic minus Bunch–Davies and Milne conformal minus Minkowski, infinite inverse temperature versus $2\pi$. Not an absolute calibration on the bounce.
* [20, v3 pp. 2–3 (1)–(7), 5–10 (15)–(16),(21)–(26), §§4–5](https://arxiv.org/pdf/2205.01619v3#page=9): flat (15) is not the curved solution. For $+---$, three spatial dimensions, $k=-1$, negative radiation and positive constant, their (21) gives $(dx_{\rm fl}/d\tau_{\rm fl})^2=x_{\rm fl}^2+1-b_{\rm fl}/x_{\rm fl}^2$. Substitution of (v7 §6.9)'s squared radius gives a simple positive minimum and exponential ends as p. 9 says, not the blanket negative-curvature sentence on p. 10. The mechanism and hyperbolic-vacuum motivation predate this companion; (16) is not the stress on this bounce. No printed erratum inferred.
* [5, v1 pp. 6,9,12,14–16 (2.1),(2.13a,b),(2.14e), M1, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): expanded first same, third opposite, plus third on source side, dimensional counts; closed radiation-free exact de Sitter as well as reduction. [14, v4 pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive sphere scalar, both vector schemes, $192/16=12$ Euclidean shift, closed continuation. Expanding (2.15) needs $3b'/b$, not the printed reciprocal in (2.14); use conservation directly. An open de Sitter slicing has $X>0$ and cannot turn.
* [6, v3 pp. 2,4,7 (1)–(2), (7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, flat stress zero, covariant variation, bracket twice raised third tensor. [7, v2 pp. 3–4 (1.1), p. 10 following (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): four-dimensional unitary parity-preserving unique stress, $1/3\le a_4/c_4\le31/18$ and $c_4=\pi^4 C_T/40>0$. Infinite higher-spin currents need the separate free-structure argument under finite central charge, uniqueness and clustering, not direct use of (3.24) or literal species numbers.
* [15, scan p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes perturbative selection of Taylor branches from exact dynamics. [10, v1 pp. 7,12–16,18 (2.3)–(2.5),(3.3)–(3.14),(3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): positive printed inverse-variation factor versus [5]'s minus, same expanded first, $\hbar\alpha_3=-\beta$ on left; division by speed noted after (3.8). Expansion of (3.12) gives minus where (3.14) has plus in the radiation term, not used here. [16, v2 pp. 2–3 (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3): positive metric derivative, opposite flat scalar sign, Hessian test, no extra Euler tensor. [26, Simon 1992 pp. 1954–55,1958 (3)–(10),(33)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) concerns perturbative equations; do not import an extra invariant or finite lapse convention from a unit-lapse constraint.
* [21, v2 pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4): smooth differences on compact tests, positive timelike norm, minus Einstein term in (7) with their convention. Here varying $-R\varphi^2/12$ yields $(G_{ab}+g_{ab}\Box-\nabla_a\nabla_b)\varphi^2/6$. [22, Pinamonti v2 pp. 6–9 Lemmas 2.1–2.4, p. 12 Prop. 3.2, p. 14 Thm. 3.1](https://arxiv.org/pdf/0806.0803v2#page=6): field/test weights one/three, image propagator and wavefront transport, a special conformal Wick choice, not general stress transport. [23, Kontou–Meda v1 pp. 15–16 (67)–(69),(76)–(79)](https://arxiv.org/pdf/2612.37425v1#page=15): $I=-H^{(1)}$, Weyl variation zero, use the general trace only. [24, Urban–Olum v1 p. 7 (28)–(32)](https://arxiv.org/pdf/0910.5925v1#page=7): $\bar I=H^{(1)},\bar H=-H^{(3)}$; real scalar weights consistent. [25, DLMF 18.12.11](https://dlmf.nist.gov/18.12#E11) and [14.30.9](https://dlmf.nist.gov/14.30#E9): Legendre expansion inside the ball and conjugate harmonic sum with positive $4\pi/(2l+1)$.

**R13v7P4 — additional close equation precedent.** Before any originality claim compare [27, e Silva, Oliveira & Shapiro v1 pp. 5–9 (9)–(10),(13)–(21), §4 and p. 11 §5](https://arxiv.org/pdf/2502.02281v1#page=8). In their $+---$ convention set the mass-running terms and gauge radiation forcing to zero, $k=-1$, and write $b_{27},c_{27}$ for their anomaly weights. Matching **densities** gives $\alpha=8\pi G_N c_{27}$, $\beta=-16\pi G_N b_{27}$ (not their gauge beta). Expanding §3, the geometric left-hand density minus the constant, $\rho_{\rm cl}-\Lambda$, equals
$$
 8\pi G_N(\rho_{\rm EH}+\rho_{\rm HD})+3(8\pi G_N)(2b_{27}-c_{27})a^{-4}.
$$
The last term comes from completing the spatial-curvature squares. Thus the no-extra-load convention here corresponds to their integration constant $\rho_{r0}=12(c_{27}-2b_{27})$ because their (20) multiplies the radiation bracket by $1/4$, so setting the radiation bracket to zero would not generally agree. Their (9) gives the other Euler sign; §§4–5 specialize the stability and first numerical branch to flat space. [28, e Silva & Shapiro v2 pp. 4,7–8 (6)–(8),(17)–(27), p. 11 (37)](https://arxiv.org/pdf/2012.10554v2#page=7) already displays a curved density and the radiation ambiguity. Its (24) first line has $2k$ inside the $6b$ bracket, but the last line prints $6k(b+c)$ rather than [27]'s $6k(2b+c)$; I use [27]'s explicit (20), not an emendation or a priority finding. [29, Graham et al. v2 p. 1 (2)–(5)](https://arxiv.org/pdf/1109.0282v2#page=1) instead uses positive curvature, negative constant and a fluid in an oscillatory model; no evidence there for singular open returns.

**Access gaps.** APS full-text service returned 401 for [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [17](https://doi.org/10.1103/PhysRevD.28.271), [its erratum](https://doi.org/10.1103/PhysRevD.28.2695.2), [journal 10](https://doi.org/10.1103/PhysRevD.47.1339) and [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712). APS PDF links supplied HTML, not those papers. [11](https://doi.org/10.1016/0370-2693(80)90670-X) and ScienceDirect PDF route gave HTML, [13](https://doi.org/10.1143/PTP.75.845) 403. Full equations **unchecked**; need sign, state term, subtraction, branch, endpoint and priority checks before stronger claims.

**Formal evidence.** I compared nine anonymous HTTP 200 [snapshot files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) byte for byte, the seven [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS), [receipts](../proofs/anec-m2gh-u3-all/receipts.json) 436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe and read-only status for anec-m2gh-u3-all (intact). Removing returned line prefixes and restoring final LF for the specification, and separately hashing stored root code, reproduced:

* [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean) **3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2**. Lines 18–64: signed coordinate tensors; comments imply no state theorem. 103–134: all-real affine geodesic, nonzero null velocity, no AC future timelike competitor, total contraction. 158–191: Lorentz congruence, timelike time covector, smooth symmetric conservation, all components and separate integrability. 199–237,245–271: positive factor on domain, no surjectivity requirement; conserved residual with null or causal sign, both endpoint tests for locally AC causal curves with positive time speed a.e.; weak law plus **some** nonnegative constant.
* [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean) **ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422**. First 272 lines agree. 746–747,852–856,925–929,951–956,1099–1104,1232–1239: open metric and weak bridge. 1938–1973,2035–2044,2744–2749,2863–2867: tuned system, estimates and actual global solution. 1805–1815,2961–2977,3060–3103: null integral, scaled solution, sufficient weaker radius floor $\sigma e^{-c}$ and tuned $3r/\sigma^2$. Challenge 279–282 versus Main 3162–3183: MasterConjecture.m2gh_open_neg_all exports three strict-quadrant chart negations in vacuum/weak/null order by inclusion, not (4)'s identity, parity, jets, spacetime completeness, extension, independent constant, many turns, field assignments or §6.

Creation 2026-12-12 UTC 04:21:22 → proved submission 181 (04:22:32, zero reported errors/sorries) → plain 141/04:24:15 → paranoid 142/04:31:15; both accepted/exit zero with both hashes. Nanoda and Lean default, plus leanchecker-paranoid, lean4lean, con-leche and con-ron in 142. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) selects this root only, nanoda enabled, permits Classical.choice, Quot.sound and propext. Lean 4.35.0, [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) commit and export HEAD match resolved Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 despite input tag v4.35.0. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) 01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84 also resolves plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. [Historical warning](../proofs.md#L46-L52) retained: unsigned records and current hashes cannot reconstruct original caches, raw logs or ordered pre-export changes. Those are internal-only or absent, not replayable from this bundle. No proof job or clean independent replay.

[Public draft history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md), raw revision bytes and local report prefixes, in order:

| Public revision | Draft hash prefix | Reports on those bytes, SHA-256 prefixes |
|:--|:--|:--|
| 09bb91e90f | 1e4a20e6f53e | [1](open-vacuum-bounce.review.md) 6c0f8804cedf; [2](open-vacuum-bounce.review2.md) f341cee9da64, [3](open-vacuum-bounce.review3.md) 0292149c2776 at 73387c733b |
| 8c403a4e25 | proof backfill | Both statement and Main first public at 09:11:40, after reports 2/3, not development history |
| fdf8f32326 | 2961811dc472 | intermediate, no later role pair credited here |
| eebfdfab20 | 6b332b04241d | [4](open-vacuum-bounce.review4.md) 358b51159ce5, [5](open-vacuum-bounce.review5.md) a4d6e9dd2cff |
| f278be8b7a | 271442bb4c89 | [6](open-vacuum-bounce.review6.md) 8b5ba57a4a54, [7](open-vacuum-bounce.review7.md) 4a1d3f187780 |
| 99c279d4ea | 5cce8daa84b4 | [8](open-vacuum-bounce.review8.md) 550f20c02690, [9](open-vacuum-bounce.review9.md) 9c12789159c5 |
| 1ff1d0066d | cb5e0e4accc1 | [10](open-vacuum-bounce.review10.md) 7a1c61ddf0f6, [11](open-vacuum-bounce.review11.md) 94976115ba70 |
| local v7 | d7e0f38b0fc8 | this physics role only; not in the retrieved public path history |

## 8. Individual dispositions on this digest

“Met” is a local disposition only. Earlier reports, the earlier hold and request provenance remain in force for their own inputs.

| Request | Disposition and recheck |
|:--|:--|
| R13a | Met §5: isotropy, spatially constant pressure and geodesic flow. |
| R13b | Met §§4,7: parity and Taylor coefficient analytical. |
| R13b.1 | Met §§2,5,7: (4) not a root conjunct. |
| R13c | Met ref. 1: published theorem, note and affine normalization checked. |
| R13d / R1 | Partial: §7 above checks files, quantifiers and bindings; historical inputs and independent clean replay open. |
| R13e / S04b / S04.2 | Met §6.1: arbitrary positive constant analytically, tuned proof unchanged. |
| S04a / S04.1 | Met: unreduced equation and signs lead. |
| S04.4 | Met: numerical regime in abstract. |
| S04.5 | Met: full-slice completeness and [9] separate from chart, no transfer to strips. |
| S04c / S04.3 | Met: relative homogeneous open set, not quartic or inhomogeneous stability. |
| S04d / S04.6 / 029 | Met: heading and old bar issue addressed, subrequests here. |
| R13M1 / A04-M1 | Met: §6.3 includes independent-constant scale and all-turn exclusion. |
| R13P1 / A04-P1 | Met: fixed-coupling trace test and direct first-order vacuum comparison. |
| R13P2 / A04-P2 / A15.1 | Met: turn ceiling, interval bounds, sampled extrema and floor distinguished. |
| R13v3M1 / A15.2 | Met: growth lower bound, limits and stronger late equivalent separated. |
| R13v3M2 / A15.3 | Met: displacement and three-turn countertest. |
| R13v3M3 / R13v3P4 / A04-P4 | Met: Euclidean reversal, full/half action. |
| R13v3M4 / A15.4–5 | Met: zero propagation, mixed and joint cuts distinct. |
| R13v3P3 / A04-P3 | Met: negative parameters not two negative action terms. |
| A15.6, .6a | Met: changing constant and compact three-row persistence. |
| R13v4M1, M1a | Met: compare expansions, not inverse-variation shorthand. |
| R13v4M1b | Met: conservation direct rather than [14] (2.14). |
| R13v4M2 | Met: frame tuple, propagator and turn factor distinct. |
| R13v4L1 | Met: actual MM subtraction and expanding branch compared. |
| R13v4P6 / A04-P6 | Met: positive two-point normalization plus ratio. |
| R13v4P7 / A04-P7 | Met: local optimum distinct from orbit minimum, non-small costs. |
| R13v4E1 / A15.7 | Superseded: all-ratio optimizing entry, not merely large ratios. |
| R13v4E2 / A15.8, .8a | Met: mixed curve every positive constant by (21). |
| R13v4E3 / A15.9 | Met: no universal short-time sign test. |
| R13v4E4 / A15.10 | Met: varying subinterval and rational-square obstruction. |
| R13v4E5 / A15.10a | Met: exceptional converse and full geometry. |
| R13v4E6 / A15.10b–d | Met: trace versus pure constant, open cost interval and count tests. |
| R13v5M1 / A15.11, .11a–e | Met: reconstructed constraint, entry, $q(0)=0$, separate nonintersection proof. |
| R13v5M2 | Met: zeros on flanks, not center. |
| R13v5L1 / A15.13a | Caveat met; authoritative resolution of [3] (8) open. |
| R13v5P1 / A15.13, .13c–d | Met: coefficient overlap, added constant, finite shift and mixture. |
| R13v5P2 / A15.14, .14a–b | Met: shifted Planck scales, active costs and exact derivative extrema. |
| R13v5P3 / A15.13b | Met: strict gap only for two prescriptions and their positive mixtures. |
| R13v5P4 | Met: higher-spin assumptions preserved. |
| R13v5E1 / A15.12, .12a–b | Met: common floor and signed local integral; residual still fails. |
| R13v5E2 / A06d–.4a | Separate, no transfer: fixed-radius sign and controlled cuts above. |
| R13v5E2a / A06d.5–5a | Separate: rescaling gives threshold 16 and large-load limit. |
| R13v6E1 / A06d.5b–c | Supported separately §6, correction computed independently. |
| A15.15, .15a–b | Journal positivity, load and conditional cost supported; not a universal state bound. |
| A15.16 | Conditional splice supported; physical subtraction and admissibility still require specialist review. |
| A15.17, .17a | Algebraic assignment and net comparison supported; not original-law matter. |
| R13v6P1 / A15.17b / A06d.7 | Distinction met §6.9; see R13v7P3 for stronger conditional result. Absolute response open. |
| R13v6P2 / A15.17c | Caveat met; physically smeared total noise and control open. |
| R13v6P3 / A06d.6, .6a | Pointwise sign-path check supported separately; no residual-NEC counterexample. |
| R13v6L1, L1a / A06d.8 | Met §§1,6.9: sign-specific prior case distinguished. Earlier originals and R13v7P4 remain. |
| A15.18, .18a–b | Supported in v7: all symmetric minima through ratio three, one-sided skew qualifier. |
| A15.18c, .18d | Supported in v7: finite crossings and energy signs only. |
| R13v7E1 / A15.19, .19a–d | Separate journal argument supported: drift, trapping, rate and incomplete ends. |
| A15.19e | Separate relative openness supported. |
| A15.19f / R13v7P1 | Supported with strict-image wording; no continuous extension verdict. |
| A15.19g / R13v7P2 | Supported; distinguish two infinite masses and improper truncations. |
| R2 / S10b / S10.6 | Met here: counts, counterterm and Planck comparisons, no state claim. |
| R3 / S10.1 | Original law fails simultaneous cuts; general problem and sibling cases untouched. |
| R4; R6 | Lens and spherical extension not applicable; full hyperbolic product and regular cuts checked. |
| R5 | Met: residual, total, signed components, allocations and unknown state separated. |
| R7 / S10a / S10.2 | Detailed global ODE proof warrants an archive companion to one flat-first synthesis. No new classification or positive-floor cell. |
| R9 / S10c / S10.3, .10 | Met locally: mathematical cosmology, not propulsion or a pipeline claim. Keep P05 separate. |
| S10d / S10.7 | Met: amplitude, rate, coupling, source and domain tests named distinctly. |
| S10e / S10.8 | Met: template, notation and numbered sources. |
| S11a, .1 / S10.9 | Open: full originals, erratum and priority in §7 above. |
| S11b | Met for actual order-reduction, Jordan-frame and closed comparisons. |
| S11b.1 | Preprint radiation sign checked; journal printing unchecked. |
| S11b.2 | Direct reduction used; not an equivalence with full dynamics. |
| S11b.2a, .2b | Decline separate second-tensor factor and 1992 dictionary: absent from (1). |
| S11b.2c | Do not import a different Ricci-square contraction, trace or divergence. |
| S11b.2d, .2e | No finite-clock inference: a mixed lapse power unseen at first variation about unit lapse does not fix finite lapse. Source-edition questions not closed. |
| S11b.3, .4 | No transfer from flat linearization or closed state constants. |
| S12a / S10.5 | This physics role and independent attached run only. Require a separate correctness review on identical bytes. |
| S12b / S10.4 | Reproducible reduction and observed chronology supplied; replay limitations above. |
| R8 / S12c | **Hold** for independent human QFT-on-curved-spacetime specialist review before submission. No agent verdict can substitute. |

**R13v7P5 — R13v3P5 / A04-P5 / R13v6P4 / R23v2P4, R23v3E4, R23v3E15, R23v4E8, R23v5E11.** [Actual synthesis §§5.2, lines 850–861](frw-anec-classification.md#L850-L861) 9ae404ab3394 now correctly includes sampled versus proved bounds, every-ratio attainment with zero skew, (21) at every positive constant and exclusion of the alternative residual. Its line 857 describes the **v6** small-ratio loss and split at $1/12$, not v7's theorem; lines 855,859,861 use moving line links. Pin v6 or update those passages and anchors before transfer. Do not silently present the stronger journal end result as v7 or as a new complete-line counterexample.

## 9. Independent runnable calculation

I ran the following self-contained program on stdin with `node -` (Node v24.20.0, isolated subprocess from eval, empty environment, no packages or supplied programs). Assumptions: $\sigma=1$, metric normalized at the event by constant spatial rescaling, spatial factor $\exp(2n x_{\rm chart})$ in the transverse pair with $n=1/a$ at that event. Time derivative acts before evaluating at the event. The only inverse derivative is diagonal. The coordinate Riemann contraction determines $R$ for general time, hence the differentiated expression used in the Hessian. Separate degrees in $h,p,q,j=q',U,r$ after cancellation are at most $4,2,1,1,2,1$; integer and binary-fraction intermediates are exact here. This off-shell check includes [27]'s density difference. The split grid uses floating-point checks of (23)–(28), and the two profile zeros use the centered data in §4. The remaining tests are diagnostics, not validated integration, proofs of extrema or independent certification.

Trace evolution uses $(h,U,A,A')$, step $1/4096$, windows $[0,10]$ and $[0,2]$: columns $r$, sampled maximum $|E|$, active first and second global-ratio estimates, sampled minima of $f,F_{\rm eff}$, maximum constraint defect. For each $r=4,10$, the next short row gives boundary period, drift derivative from the inhomogeneous variational equation, $B_{\rm ret}(0,0)$, defect. Long rows use $d=1,i_0=0$, steps $1/1024,1/2048$: $r,x_0$, upward return count, returned $x,i$, positive and negative null masses each multiplied by $x_0$, sampled minimum of $\sigma^4Z^2$ times Kretschmann and maximum constraint defect. Last rows give the limiting root, two normalized derivatives and first ratio correction, then the displaced root and endpoint signs at $e_0=2\cdot10^{-6}$. Program identifiers are local to their blocks.

```js
"use strict";
const check = x => { if (!x) throw Error('identity failed'); };
const ix=[0,1,2,3], sum=f=>ix.reduce((a,i)=>a+f(i),0), e=[-1,1,1,1];
let jets=0, splits=0;
for (const h of [-2,-1,0,1,2]) for (const p of [-2,0,2])
for (const n of [1,2,3]) {
  // Only diagonal metric derivatives are needed. Event: g=diag(e).
  const g1=(i,b)=>i===0 ? 0 : b===0 ? 2*h : b===1&&i>=2 ? 2*n : 0;
  const g2=(i,b,c)=>g1(i,b)*g1(i,c)+(i&&b===0&&c===0 ? 2*p : 0);
  const low=(i,b,c,m)=>((i===c?m(i,b):0)+(i===b?m(i,c):0)-(b===c?m(b,i):0))/2;
  const G=(i,b,c)=>e[i]*low(i,b,c,g1);
  const dG=(i,b,c,l)=>e[i]*low(i,b,c,(j,k)=>g2(j,k,l))-g1(i,l)*low(i,b,c,g1);
  const Ric=ix.map(b=>ix.map(c=>sum(i=>dG(i,b,c,i)-dG(i,b,i,c)+
    sum(k=>G(i,i,k)*G(k,b,c)-G(i,c,k)*G(k,b,i)))));
  const R=sum(i=>e[i]*Ric[i][i]), S=sum(i=>sum(k=>e[i]*e[k]*Ric[i][k]**2));
  const U=n*n,D=h*h-U,E=p+U,A=2*D+E;
  check(R===6*A);
  for(const q of [-1,2]) for(const j of [-3,1]) for(const r of [1,4]) {
    ++jets;
    const Rt=6*(4*h*p+q+2*h*U), Rtt=6*(4*p*p+4*h*q+j+2*p*U-4*h*h*U);
    const K=(i,k)=>(i===0&&k===0?Rtt:0)-G(0,i,k)*Rt, box=sum(i=>e[i]*K(i,i));
    const F=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*U+2*h*h*U+2*U*U;
    const L=D+r*D*D+U*U+2*U*h*h+6*h*h*p+2*h*q-p*p;
    for(const i of ix) for(const k of ix) {
      const g=i===k?e[i]:0,b=Ric[i][k];
      const H1=2*K(i,k)-2*g*box+g*R*R/2-2*R*b;
      const H3=sum(l=>e[l]*Ric[i][l]*Ric[l][k])-2*R*b/3+g*(R*R/4-S/2);
      check(6*b-3*R*g-H1-6*r*H3===(i!==k?0:i===0?18*L:-18*L-12*(j-F)));
    }
    // 8 pi G_N=1, c=-1 and b=r/2 in the 2025 density.
    const hd=3*r*h**4-6*(r-1)*h*h*U-3*(p*p-2*h*q-6*h*h*p);
    check(3*(L-D)-hd===3*(r+1)*U*U);
  }
}
console.log('jets/components',jets,16*jets);
const near=(x,y)=>check(Math.abs(x-y)<2e-9*(1+Math.abs(y)));
for(let i=1;i<37;i++) for(let j=1;j<=48;j++) {
  const r=i/37,b=(1-r)*j/24,a=b+r-1,k=1/(2*(1-r)),N=4*k/(1+r),u=N-k;
  const f=z=>1-2*a*(2*k-N*z),g=z=>f(z)-2*b*(k-N*z);
  const floor=Math.min(f(0),f(1),g(0),g(1));
  near(floor,Math.min((3*r-1+2*b)/(1+r),3*(1-j/24)));
  const C=-48*(b-r*a)/(3-r)**2, W=-C*u/3;
  check(W>f(1)); near(W,8*(b+r)/((1+r)*(3-r)));
  for(const z of [0,1/4,3/4,1]) {
    const E=N*z,D=k-E,A=2*k-E,h2=k*(1-z),J=4*h2*E-A*E;
    const nullOne=4*(k*E-r*E*E),nullThree=-4*D*E;
    const rhoRad=C*(u*z)**2;
    near(3*D-3*a*J-3*b*D*D,3*(k-b*k*k)+rhoRad);
    near(-2*E-a*nullOne-b*nullThree,4*rhoRad/3);
    near(b*(nullOne+nullThree)+4*rhoRad/3,-4*r*(1-r)*E*E);
    near(3*b*(J+D*D)+rhoRad,3*b*k*k-3*r*(1-r)*E*E);
  }
  const ratio=1+C*u*u/(2*N);
  near(ratio,(1-2*r-3*b)/(1+r));
  check((floor>0&&ratio>0)===(r>1/5&&r<1/2&&b>(1-3*r)/2&&3*b<1-2*r));
  if(floor>0&&ratio>0) check(-C/b>480/49);
  ++splits;
}
console.log('splits',splits);
// r=1/3, b=1/12. Whole radiation as a homogeneous cosh displacement
// (factor 1) or the decaying-correlation cosh (factor 4).
for(const scale of [1,2]) {
  const diff=t=>3*Math.tan(t/Math.sqrt(2))**2-15/16*(scale*Math.cosh(t/scale))**2;
  let l=0,u=Math.PI/Math.sqrt(2);
  for(let i=0;i<60;i++){const m=(l+u)/2;if(diff(m)<0)l=m;else u=m;}
  console.log('W0, positive zero in eta',15*scale*scale/16,u.toFixed(9));
}
const add=(a,b,t)=>a.map((x,i)=>x+t*b[i]);
function step(f,y,t){
  const k=f(y),l=f(add(y,k,t/2)),m=f(add(y,l,t/2)),n=f(add(y,m,t));
  return y.map((v,i)=>v+t*(k[i]+2*l[i]+2*m[i]+n[i])/6);
}
const fmt=(...a)=>console.log(a.map(t=>t.toPrecision(8)).join(' '));
for(const r of [1,100]) {
  const field=([h,U,A,B])=>{
    const D=h*h-U;
    return [A-2*h*h+U,-2*h*U,B,2*r-A-2*r*D*(A-D)-3*h*B];
  };
  let y=[0,1,-1,0],m0=0,m1=0,m2=0,mf=Infinity,mc=Infinity,drift=0;
  const M=4096;
  for(let i=0;i<=(r===1?10:2)*M;i++){
    const [h,U,A,B]=y,[p,,,Bp]=field(y),D=h*h-U,E=p+U,Ep=B-4*h*E;
    m0=Math.max(m0,Math.abs(E));m1=Math.max(m1,Math.abs(Ep));
    m2=Math.max(m2,Math.abs(Bp-4*p*E-4*h*Ep));
    mf=Math.min(mf,1+2*A);mc=Math.min(mc,1+2*A+2*r*D);
    drift=Math.max(drift,Math.abs(D+r*D*D+2*h*B-A*E-r));
    y=step(field,y,1/M);
  }
  fmt(r,m0,Math.sqrt(r)*m1/m0,r*m2/m0,mf,mc,drift);
}
// d=1. Boundary: differentiate w.r.t. initial I, not radius.
// Interior: integrate log(Z/x0), I, and the weighted two signs.
function run(r,x0,count,M){
  const a=2*(r-1),c=(r-3)/3,K=1+r,dt=1/M;
  function field([w,v,g,i,u,y]){
    const Z=x0*Math.exp(g), base=[v,(a-Z)*w-2*c*w**3+i,2*w];
    if(!x0)return [...base,0,y,(a-6*c*w*w)*u+1,2*u,Math.exp(g)*(1+w*w)];
    const s=-2*(v+1-w*w)*Math.exp(-g);
    return [...base,Z*(1+w*w+2*Z),Math.max(s,0),Math.max(-s,0),
            Math.exp(g/2),Math.exp(g)];
  }
  let z=[0,Math.sqrt(K-x0-x0*x0),0,0,0,0,0,0],err=0,minK=Infinity;
  for(let j=1,n=0;j<8*M*count;j++){
    const [w,v,g,i]=z,Z=x0*Math.exp(g);
    err=Math.max(err,Math.abs(v*v-(K-Z-Z*Z+(a-Z)*w*w-c*w**4+2*i*w)));
    minK=Math.min(minK,12*((w*w-1)**2+v*v));
    const next=step(field,z,dt);
    if(w<0&&next[0]>=0&&++n===count){
      let l=0,h=dt;
      for(let m=0;m<36;m++){let t=(l+h)/2;if(step(field,z,t)[0]<0)l=t;else h=t;}
      const [,,g1,i1,u1,y1,p1,q1]=step(field,z,h);
      if(!x0)fmt(r,(j-1)/M+h,p1,q1,err);
      else fmt(r,x0,n,x0*Math.exp(g1),i1,u1,y1,minK,err);
      return;
    }
    z=next;
  }
  throw Error('no return');
}
for(const r of [4,10]) {
  run(r,0,1,4096);
  for(const M of [1024,2048])run(r,r===4?1e-7:1e-5,60,M);
}
// A06d.5b-c: midpoint quadrature, including independent analytic derivatives at e=0.
function T(q,e){
  const N=8192,p=e/(1-q);let I=0,D=0,P=0,B=0;
  for(let j=0;j<N;j++){
    const u=Math.sin(Math.PI*(j+.5)/(2*N))**2, wt=u*u/Math.sqrt(q+u),v=q-u*u;
    const w=Math.sqrt(1+4*e*((1+e)*u*u-q)/(1-q)**2);
    I+=wt*(v-e*u*u)*Math.sqrt(2*(1+2*p*u+w))/(w*(1+w));
    D+=wt*(1-v/(2*(q+u)));
    P+=wt*(-u*u+v*(u/(2*(1-q))+5*v/(2*(1-q)**2)));
    B+=wt;
  }
  return [I/B,D/B,P/B];
}
for (const e of [0,2e-6]){
  let a=.5,b=.8;
  for(let j=0;j<48;j++){
    let m=(a+b)/2;if(T(m,e)[0]<0)a=m;else b=m;
  }
  if(e===0){
    const [,D,P]=T(a,0);
    near(P,19*a/33+17*(a/(1-a))**2/99);
    fmt(a,D,P,-P/D/(1-a)**2);
  }else fmt(a,T(.5,e)[0],T(.8,e)[0]);
}
```

Observed stdout (exit 0):

```text
jets/components 360 5760
splits 1728
W0, positive zero in eta 0.9375 1.014183197
W0, positive zero in eta 3.75 1.332412410
1.0000000 1.7365283 1.1323471 3.4866930 -1.0000000 -3.0000000 2.0650148e-14
100.00000 16.158656 215.72843 44323.014 -15.190289 -201.00000 7.9221394e-9
4.0000000 4.7069393 -0.43367752 36000.036 1.0267343e-12
4.0000000 1.0000000e-7 60.000000 1.3041664e-8 0.12017520 97.347242 969.89543 71.954757 4.3604587e-10
4.0000000 1.0000000e-7 60.000000 1.3041664e-8 0.12017520 97.347242 969.89543 71.954757 1.7760016e-11
10.000000 2.4534914 -0.054522377 80.927170 7.0663475e-12
10.000000 0.000010000000 60.000000 0.0000092458761 0.047317310 96.989605 416.10940 143.99492 1.0221527e-8
10.000000 0.000010000000 60.000000 0.0000092458761 0.047317310 96.989606 416.10940 143.99491 3.1630520e-10
0.71099464 0.98601355 1.4486454 -17.590063
0.71099170 -0.20744323 0.087851551
```
