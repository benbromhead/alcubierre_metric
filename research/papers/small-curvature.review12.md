<!-- review: correctness 852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0 -->
# A02 / R11 · revision 7 · Independent correctness review

## Abstract

**Retain the scoped mathematics, amend the transport wording, HOLD external submission.** In the exact four-dimensional local law on restricted globally hyperbolic (GH) charts, I find no counterexample to either root. At $c=.01$ the exponential optima at $d=1,31/9$ give $\varepsilon\simeq.002264617,.001314292$ and $\inf\mathcal F\simeq.99666667,.99806264$. The tilted cut realizes one complete negative-total direction per event, not an open bundle. Absolute jets can be made small in initially bounded parallel frames **along future causal paths**, not arbitrary paths. No small example here passes the joint relative test. At equal positive coefficients, $\varepsilon=10^{-65}$, $X_0=10^{-47}$, there is a spacelike scalar gradient at a zero. The exceptional cancellation at 513 and line 992's neighborhood test both survive. At $d=31/6-10^{-4}$, $\varepsilon=.0008$, the two *assigned* signs change contrast at shifts about $-7.119,+7.122$ times $10^{-8}$. I independently recover the six integer thresholds. The moving-zero and historical-box arguments in §6 below are **journal only**, not v7 or Lean. No quantum stress identification, external replay or human review follows.

## 1. Evidence and notation

I hashed [v7](small-curvature.md) as in the marker. Its predecessor in the original evidence tree hashes to **4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d**, not v7. I compared the revisions. I used [002](../../logs/002-six-draft-review.md) 4003a69e, [003](../../logs/003-review-requests.md) f7b883ed, [v6 closeout](../../logs/20261230T120002Z.md#small-curvature-review) bc1aeca8, [correctness 10](small-curvature.review10.md) 3c18a0b88934cde1a5a2d28596d532dc111540494f52759173ae1d27dcbea71f and [physics 11](small-curvature.review11.md) b4570004224954ea85e00bed738020b5751df6759774684215a49c2affbc8719. Those reports and their calculations apply to v6. In particular the finite scalar zero and tilt sensitivity were then review evidence, not manuscript results. I use [v7 reference numbers](small-curvature.md#references) throughout. Further evidence: [36] at c608b370, manuscript SHA-256 4269cb3878d7; [37](../../logs/20261230T120002Z.md#new-checks-and-handoffs); [38](../../logs/20261230T130002Z.md#the-exceptional-two-null-pulse) 847eb39d3684; [39](../../logs/20261230T140002Z.md#L80-L88) 250f80149ec7; [40](../../logs/20261230T210003Z.md#L52-L78) 40d9e800e1a1; [41](../../logs/20261230T220002Z.md#L112) 20db7cf51802. Prefixes here are SHA-256 except repository revisions. I ran only my own arithmetic, not code supplied in the evidence.

| Symbol | Meaning in this review |
|---|---|
| $a,b,m,d$ | Net box and Euler coefficients, $m=\lvert a\rvert$, $d=b/m$ only for $m>0$ |
| $c,\kappa$ | Spectral/scalar tolerance and relative derivative cutoff |
| $G,T^Q,X$ | Einstein total, prescribed local term, residual $G-T^Q$ |
| $q,T_q,\mathcal T_q$ | $a_q/m$, assigned field term, assigned sum $X+T_q$ |
| $\mathcal F,\mathcal F_q$ | $1-aR/3$, $1-(a-a_q)R/3$; sector derivatives, not measured Newton constants |
| $s,u,x,y,v$ | Flat null coordinates, transverse coordinates, tilted slope |
| $F,A,B,C,U,r$ | Exponential pulse variable, $w_x,w_{xx},B-A^2,e^{-2w},mR$ |
| $P,Q,L$ | Residual coefficients of $p\otimes p,L\,ds^2$ and $(\log f)''$ |
| $\mathcal I,\mathcal K,\mathcal A_v,\mathcal L_v$ | §6 total, curvature-weighted ratio, incident assigned sum and its $q$ derivative in §7.5 units |
| $\alpha,\beta,K,t,F_J$ | $\hat a,\hat b,K_J,\varepsilon/e,ef$ before the two-null boost |
| $C_u,C_x,\bar p,\bar q,\mathcal B$ | Two quadratic weights, $-C_uF_J^2,-C_x(F_J^2+F_J'^2),\Box_\eta w+dw\cdot dw$ |
| $M,T,Y,V$ | Frozen divided residual minus its $yy$ entry times $\eta$, that entry, positive representative and potential coefficient |
| $m_E,n_E,w_E$ | Two Euler screens and imaginary part of a type IV pair |

## 2. Reduction, amplitudes, matter and scales

**§§2–6.** With signature $-+++$, differentiating $e^{2w}\eta$ gives $\Gamma^k{}_{ij}=\delta^k_i w_j+\delta^k_jw_i-\eta_{ij}w^k$. Contracting derivative and product terms separately gives $-2w_{ij}-\eta_{ij}\Box_\eta w$ and $2w_iw_j-2\eta_{ij}dw\cdot dw$. Thus $r=-6U\mathcal B$. In the exponential case $\mathcal B=B+A^2$; the nonmetric Ricci is $-2(Cp\otimes p+AL\,ds^2)$. Its squared mixed part keeps the $4C^2$ dyad only; the metric cross terms must still be included. In the scalar Hessian the nonmetric coefficients are $D^2r-2A Dr, Dr$, $D=F\partial_F$. Inserting them gives, with $N=B+A^2$,
$$
 P/(2U)=D^2N-6A DN+6A^2N-2dCA^2-C/U,\qquad
 Q/(2U)=DB-2(d-1)AB-A/U.
$$
The quadratic coefficients of $P,Q$ are $24\gamma-6,12\gamma-4d$. Choose the null slope to kill $p$ or let the slope diverge: both signs are necessary. The analytic boundary $d=3/4$ requires $5/24\le\tau_3\le11/96$, impossible for that ansatz. All pole terms vanish by edge flatness. The Hessian commutator in the first divergence and the Schouten curl in the second cancel the Ricci-gradient terms separately. Constant metric multiplication by $m$ divides both covariant corrections, the scalar and the eigenvalues by $m$, not the covariant Einstein tensor. The largest-component argument gives $64\delta$ without diagonalization. The affine speed $U\partial_s$ cancels the $2w_s$ acceleration. The integral is $-2\int ((e^{-w})')^2 ds$ by flat tails, absolutely convergent and strictly negative by nonconstancy. This is the **total**.

**§7.1.** The simple and triple eigenvalues times $m$ are $-3UB,-U(B+2A^2)$, allowing nilpotence. In $0<F\le.002$, $C>0$, $DN\le1.018F$, $P/(2UF^2)>.32$ and $Q/(2UF^2)\le6\gamma-2d<0$ at both ratios. The simple magnitude dominates the triple by $2UC$. Scalar then simple spectral are the active first crossings, respectively; the undamped derivatives under $D$ are at least $F$ against a damping cost below $.0041F$. The cubic lower and quadratic upper bounds on $e^{-2W}$ suffice on the printed rational brackets. Since the range is $[0,2\varepsilon/e)$ the first limiting value is omitted and the optimum **allowed**. Every larger amplitude samples a forbidden interval. $D(UA^2)=2UAC>0$ minimizes the fixed-clock axis integral there. The appendix decimals are evaluations, not extrema proofs. Free affine rescaling would destroy a finite lower optimum.

**Signs and lengths.** Traces $-6\Box R,E_4/2$ give $a\Box R-bE_4/2$. In units $\ell_P^2/(360\pi)$ I obtain $(a_q,b)=(1,1),(6,11),(-18\text{ or }12,62)$ per conformal real scalar, Dirac, Maxwell respectively. Stresses absorb $8\pi G_N$. Inverse-metric variation of the Lorentzian $R^2$ action is $-H^{(1)}$ per volume; the stated matter convention gives $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. Switching vector prescription at fixed net law costs $-30N_v$ in the compensator in those units. Shifted scalars ($\Delta a=-2b$) and unshifted negative-box vectors have $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$; the first counts at one and ten lengths are $(1131,113098)$ and $(63,6284)$. At the optima the scalar/eigenvalue suprema in Planck units are about $(11.31,5.645)/N_s,(.3652,.1824)/N_v$; one Cartesian Ricci sample is $-74.87/N_s,-2.414/N_v$, **not** a maximum. The sector infima in the abstract are unattained; $\min Z=1$. The assigned gravity infima are $1-.02/3$ (scalar), $1,.99677$ approximately (two vector choices). Incoming energy is $\sqrt m(1+v^2)/2$, so the axis incident average is $2\mathcal I/\sqrt m$, twice the length-clock value. Divide again by $8\pi G_N$ for physical stress.

**§7.2.** Transverse conservation gives $D[U(H_\eta+P)]=-3UAP$ with exterior constant zero. Thus $H_\eta<-P$ inside. Integrating $\sqrt{P}/F$ gives a smooth invertible field coordinate through zero, with potential beginning $\varphi^2/(2m)$. The remaining $QL\,ds^2$ is separately conserved since $(U/m)\partial_u$ transports its density and has zero expansion. Scalar conservation yields the field equation where $\partial_x\varphi>0$ and flatness supplies the edges. This realizes the residual alone. A timelike boost orthogonal to $p$ suppresses dust and leaves the negative potential in trace reversal.

## 3. GH, completeness, extensions and derivative tests

**R11v6C1 resolved, lines 541–545.** The ceiling now means containment on the axis component, not equality of sets. A path from the axis cannot pass through the first forbidden interval; openness excludes touching the crossing since $F_x=F$. The original graphs omit allowed points. Their conormals have the correct orientation by $2h_s+h_x^2\le0$ (on the negative graph-ratio tail $\rho_s=0$). The monotone gaps and log ratio prevent escape when the clock is bounded; the flat speed bound gives a limit. Ambient causal convexity follows directly for these graphs. This is a proper open image, not a proper map: a compact segment to the missing upper endpoint has noncompact preimage. Vertical affine endpoints and short timelike crossings establish incompleteness. Full flat lines require constant $u,x,y$ by bounded $u$, then $u=0,x<\log2$ by the limiting graphs. Flat separation preserves achronality in the extension. The central width $.0112146$ is a coordinate width. The scaled graph limit $8.70491\ldots$ follows by maximizing $e^{-z}z^2(z-1)^2/6$; above it the late boundary becomes timelike, giving noncompact diamonds.

**Arbitrary cuts and R11v6E2.** A compact intrinsic diamond is closed in the ambient space. Between endpoints already linked inside, straight interpolation of the spatial paths at equal Minkowski time stays 1-Lipschitz. Parameters whose entire image stays inside are open by compactness of the path and closed by that diamond. This justifies the barrier cost $X_c(s)^2/[2(s_0-s)]$ and its reflection, not arbitrary ambient causal convexity. Deleting both causal shadows of the source at $u=0$ attains the open fibre interval: convergent endpoints bound transverse source displacement, avoiding escape to the edges. I get $z_c^2\simeq.1563163$, central width $1.951676\ldots$, and $2s_0H_c(s_0)\to(\log2)^2$ on the positive tail. No parallel open bundle about this axis at the optima, no exported clock claimed for the extremal cut.

The tilted Jacobian is $r_c$, $-r_c\,dv=du-v\,dx+v^2ds/2\ge0$, and inversion reflects in a **spacelike** normal up to positive scale in projection. Each clock summand is monotone. A finite endpoint cannot approach the projected origin by causal separation or a nonzero projected null limit by inverted time. The third term excludes tilt edges. The fibre clock slope is positive and onto. The negative squared $y$-slope coefficient in $Q_c$ must vanish on an entire line, then the linear coefficient too; constant-$s$ lines exit even at zero by the tilt bound. The fibres alone are complete, achronal and negative. Both recuts still lose vertical endpoints, extend smoothly and are timelike incomplete.

I checked [36, lines 348, 377, 886–888] against [37, lines 1–53](../../logs/20261230T120002Z.md#L1-L53) and v7 lines 595–597, 651–662. At $C=0$, $1<A<2$, the cubic multiplying $2UA$ decreases from $-1$. At **each fixed** interior $s$ the null test tends to $P<0$ as the $s$ component tends to zero. Thus the exclusion spans every $u,y$. Smooth positive conformal conversion precludes a finite flat endpoint for a complete line. At an intersection both orders of the wedge argument apply: the two interval surpluses are $2(s-s')(u-B_1)$ and $2(s''-s)(B_2-u)$ minus fixed squared transverse offsets. The intersection links the distant endpoints inside. Equality of the planes on the exclusion surface forces equal $y$ slopes by free $y$ and equal $x$ slopes by $x\to+\infty$. A complete vertical gives both complementary strict half wedges; at least one meets the surface even if $s_0$ is outside support. Thus **one direction** at most, specifically for this positive exponential pulse with GH and global residual NEC. Neither a second aligned tilt in one such cut nor a theorem about other profiles follows.

**Absolute versus relative.** On the tilted support $x\le11/16-8|u|$ and $x<5/8$. Monotonicity of $s,u$ bounds $\int e^xdt$ by $e^{5/8}+e^{11/16}/4$, including vertical pieces. Original support has time span at most three. Integrated connection norm is $O(\varepsilon)$, bounding frame and inverse exponentially on every future causal subpath with bounded initial rapidity. Restoring the orthonormal scale costs $m^{-1-j/2}$. Full linear cancellation gives $O(\varepsilon^2)$ for the residual and each fixed jet. A **fixed** dilated two-null support costs at most $3\delta_J$ in time, with constants depending on its width; the mirror similarly has bounded active time and fixed profile. None gives uniformity over boosts, orders, shrinking cuts or a nonvanishing negative margin. For the exponential the invariant and transverse frame ratios all tend to one on the surviving left tail. At a smooth future timelike exit the logarithmic derivative times remaining proper time squared tends to $-1/(2\dot s_*)$ from $p_s\sim-1/[2(1-s)^2]$; constant $u$ alone is a null sequence. The mirror and two-null edge box ratios have magnitude tending to one. Sending species counts to infinity does not repair relative tests.

**R11v7C1 · minor but real scope issue, abstract line 7.** Insert “along future causal paths” after “parallel frames with bounded initial boost” (or equivalent). §7.4 is correct. If the abstract permits arbitrary paths, take a tiny rectangle at $s=y=0$ in $(x,u)$ inside either cut. In the normalized conformal frame $e^{-w}\partial_i$ the connection along $x$ is zero there, along $u$ it is $A(x)N_0$ with $N_0\partial_s=\partial_x$, $N_0\partial_x=\partial_u$, zero on the other basis directions. This follows from $w_s=w_u=0$ there. One loop therefore produces a null rotation with nonzero parameter $\pm\Delta u[A(x_2)-A(x_1)]$. Repetition makes the parameter unbounded from a fixed initial frame. The transported null $s$ vector picks up that parameter times the $x$ vector; $dR$ on it grows linearly at a base point with $R_x\ne0$, and Ricci grows quadratically for $C>0$. A bounded orthonormal initial frame contains this null vector as a fixed linear combination. This does **not** attack the future-causal estimate.

**Extension tests.** Full exponential: $e^{2w}\ge1$ gives null completeness. On finite proper-time intervals the $u,y$ momenta bound $s$ and $x_{ss}\le0$ bounds $x$ above. Hence $w,A$ and then velocities stay bounded. Timelike completeness excludes a connected same-dimensional smooth extension by broken timelike geodesic chains. Nevertheless the $C=0$ test defeats residual NEC. On matched, connected, two-translation redesigned ends $\Pi_x=-3A(\Pi-T_y)$ with $\Pi-T_y\ge0$, not $\Pi\ge0$. From negative pressure a first zero of $v_\perp$ would require positive derivative. The barrier for $v_\perp/q_\perp^2$ bounds transverse distance via $d(1/q_\perp)/dl_\perp$; the spacelike geodesic inference needs unrestricted product directions. No arbitrary extension theorem or maximal small witness follows.

## 4. The assigned signs and the integer thresholds

**§7.5 / R11v6P1, E4.** Integrating $2r e^{-w}(e^{-w})''$ by parts gives the kernel $r-Dr/A=6U(DB/A-B-3A^2)$, not a universal six. The affine Hessian boundary term vanishes. Thus the sum ratio is $1+(1+q)\mathcal K/3$, approaching $3+2q$ only in the small-line limit. The pressure inequality gives $\mathcal K>0$ under the indicated signs and $c\le3$. The field calculation differentiates $U^2AB$, not $UAB$. At the lowest list ratio $q/d=-9/31$ the reduced integrand exceeds $22/31+1-146/93=13/93$ since $B<1/3$ by first crossing for $|r|\le1$. Both field lists therefore give a negative field average. At $d=7$, $\mathcal K>3$ suffices for a positive assigned sum. At $31/6$ the first surviving sum has cubic coefficient $35/6$ times $\int f(f')^2$. At $31/6-10^{-4}$ the kernel derivative exceeds $2.5$ and the covariance with the logarithmic weight derivative is nonnegative by monotonicity. The weighted lower bound $e^{-1}(2/3)^3>.109$ places the target between the two benchmark offsets, giving exactly one zero in $x$, not a numerical zero count. The two line-specific shifts are about $-2.68\,10^{-5},+1.53\,10^{-4}$. Switching to $+12$ with compensation makes $q>0$ and removes the transition. Arbitrarily reducing the cap in this argument changes the law.

On a tilted line $d\log F/ds=p_s+v$, still with derivative $L$. The incident factor gives the printed $-4/(1+v^2)$; $\mathcal L_v<0$ by the positive kernel. Both roots and their strict ordering survive my independent periodic sum below. Per original vector the two changes in $\kappa_{\rm act}$ are approximately $-2.5044,+2.5057$ times $10^{-12}$. This is **not** robustness to renormalization, nor a claim about every other tilt. Central $u=-2.34v$ differs, and aligning by ambient translation does not preserve the cut. For a one-vector replacement, $11k_D+N_s=62$ permits exactly $0\le k_D\le5$ and changes the box weight by $80-5k_D$. The untilted value only decreases. I obtain the strict lower thresholds in order $93603466.78396,87753250.10996,81903033.43596,76052816.76197,70202600.08797,64352383.41397$ to shown precision. Each next integer in lines 779–789 is correct. This holds **within** each compensated replacement, not across the six starting counts at fixed $m$.

The degree-seven panel rule in lines 791–793 has the stated moments (the symmetric weights sum to 840 before division). With the disc bound below its error is at most $5.94\,10^{-27}$. The exponential argument before squaring is below $120/256$, so $2^{-35}/35!$ suffices for truncation. The quoted $10^{-26}$ unscaled padding suffices for the integer choices, not a guarantee of every last printed digit. My different rule does not depend on their rounding implementation.

## 5. Mirror, two-null and pure-axis attacks

**Mirror and older proposals.** In angular coordinates the pressure begins at $-3z_m^2$ and transverse difference at $(9\cos(2\theta_m)-3)z_m^2$ by substituting $w_{\theta_m}=-z_m\sin\theta_m+z_m^2\sin(2\theta_m)/2$ in the Ricci and Hessian formulas. On the narrow band the guard is strict. Null testability of every pair with nonzero $ds$ and continuity give a semidefinite block modulo the metric. Square completion gives DEC; a boost suppresses dust and disproves SEC. No exact scalar gradient follows. At $\pi/2$ the difference is negative in the full periodic continuation, which is null and timelike complete by bounded profile and momenta, smoothly inextendible by the chain argument. Angular scale $\sqrt a$ differs from incident scale $\sqrt a\,\sigma_{\rm mir}/2$. Take $\varepsilon$ below the kernel and pressure radii, also below $\min(1/2,c\sigma_{\rm mir}^2/144,c\sigma_{\rm mir}^2/(192d_{\rm mir}))$ divided by the mirror jet constant in Main 4459–4465; $\mathcal F\ge1-c/3$. No numerical optimum or free-field list with negative $b$ is supplied. [25, lines 64–75](../anec/round2/mirror.md#L64-L75) 286cb563d343 really doubles the cutoff argument; changing the plateau alone in Main would admit twice the desired cosh ceiling. A boost does not narrow $x$. [16, lines 103–114](../anec/round2/smallrest.md#L103-L114) 02128100bafb needs both jet containment and the $6\,\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2]$ term; v7's conditional repair is valid, not verification of those original constants. See §6 for the separate specific box.

**§7.6.1 / tensor and uniform estimates.** The cross derivative of the $u$ mode cancels the extra $xk_J$ term. On the correction the box contributes $q_J-4\alpha p_J''-2up_J'$. Thus $(1+\alpha\Box_\eta)(v_J,z_J)=(0,\Phi_J)$, killing the entire linear residual. The quadratic scalar is $-6(\Box_\eta z_J+S_v+2\alpha v_J^2)$. In the Hessian include the connection on $6\alpha v_J$ before taking its trace; $\Box_\eta S_v=2W_v-2\alpha S_v$. I obtain $2\Box_\eta\Phi_J+3S_v+(2\beta-7\alpha)v_J^2+(4\alpha-2\beta)W_v$ in $yy$, and the nonmetric Hessian contribution $-2\alpha(S_v)_{ij}$ in the displayed representative. In particular $M_{su}=Z_{J,su}+T$. Differentiate before restricting: $v_{J,xx}=-(K+\alpha)f'$, $v_{J,uxx}=\alpha Kf/2$, $(S_v)_{su}=-K^2[(f')^2+ff'']/2$ there. These reproduce the mixed and transverse rows; the $ss$ simplification uses $-3-2\beta(K+\alpha)=1$, **not** the older value two.

Frozen weights through $j_6$ remove the poles. The $ss$ lower bound is $1/32$ even on the small-$|j_2|$ branch by $2(7/4)/81>1/32$. The mixed determinant is at least one. Increasing $C_x$ on the divided zero-amplitude axis adds $2J_J(dx^2-\eta)$ per unit to the tensor, so the gap increases by $J_J$, not $2J_J$. Use the final coefficient before computing the radius. For the deformed jets the scalar partial bounds are $6(8,28,116)e^2$; in the Hessian at most three connection products survive by $y$ independence and cancellations in $xx,su$. I get $1200e^2$ for the Hessian, $2448e^2,4160e^2$ for $H^{(1)}/6,H^{(3)}$. The two box displacements together cost $\tau_J/2$ and the higher terms the other half. The matrix loses at most $8\tau_J$ and the gap at most $5\tau_J$. Trace-adjusted squares have causal flux since $2|p_0||\mathbf p|\le p_0^2+|\mathbf p|^2$. This proves algebraic DEC and the negative trace reversal, not field equations for matter.

For $(\alpha,\beta)=(1,1)$ I get $K=-3,C_u=10027.25$, initial gap at zero $-10018$, lower bound $-10052$; $C_x=10065$ works. The recurrence product $958313664$ times $128(6.5+3C_x+6.5C_u)$ is below $1.28\,10^{16}$. With $B_*=10^{17}$ the width and frozen amplitude ceilings exceed $3.12\,10^{-47},7.81\,10^{-65}$. The stated example has $\mathcal F>1-1.28\,10^{-46},\mathcal F_q=1$, not a measured minimum. At pre-boost $s=-1/2$ the leading $-2\varepsilon f'''/\delta_J^2\simeq-8.0273\,10^{29}$ gives the incident Ricci sample $-3.6314\,10^{33}/N_s$ in Planck units. The incident length reaches $\ell_P$ around $1.96\,10^{97}$ scalar species. Shrinking amplitude at fixed aperture can reduce the sample. Dilation narrows the chart, reciprocal boost preserves the law; the odd term on axis cannot cancel the even one. Only $u=0,|x|<X_0$ gives the complete sheet; finite vertical costs and timelike crossings remain. The global Cauchy clock survives the positive factor and composition.

**R11v6P2, E1, E3 and new line 992.** For the explicit witness on $|s|\le1/4$, undoing the frozen frame costs under eight through order three. Four-term contractions of ordinary jets below $10^{-47}$, quadratic jets below $10^{-111}$ and the exponential derivative leave errors below $10^{-88}$ in $6\varepsilon(f',f'',3f/2)$. Opposite nonzero endpoint signs, $f''<-.65$ and $f>.34$ force a simple zero with $r_s<0<r_u$. Parity and translation remove transverse derivatives. No ratio is taken there. In general the IFT for $r/t$ gives $r_s\sim-12\alpha t$ and $r_u=-3\alpha Kt+O(t^2)$; the gradient square starts at $-72Kt^2$ for $K\ne0$.

At $K=0$, $C_u=32$, the box derivative $-2t^2\bar p'$ must survive restriction. I recover $\mathcal B_u=-2t^2(\bar p'+4t^2\bar p''\bar p'+w_s\bar p)$ and an odd root with slope $(\alpha C_x+16C_u)/2$. Thus $r_u$ starts at $24C_u(\alpha C_x+16C_u+1)t^3$. At $\alpha=-1,C_x=513$ the missing quartic of $F_J^2$ is crucial. The cubic root coefficient solves $-2b_3+1/4-C_x/2+16C_u=0$, giving $127.875$. At order three inside parentheses the sum is $4C_ub_3-32C_u^2-C_u(21/2+2C_x)=-C_u(48C_u+13)$. Hence $r_u=-594816t^5+O(t^7)$, spacelike at equality. Below 513 timelike, above spacelike for fixed choices; positive $\alpha$ gives spacelike throughout this recipe.

**Line 992 passes independently.** Set $z_*=t C_x$. Then $w=t F_J'+t^2[-3F_J'^2-F_J^2/2+4\bar p'']+\alpha t z_*(F_J^2+F_J'^2)$ on the axis. In $\mathcal B/t$ the transverse term becomes $-z_*(F_J^2+F_J'^2)$ and $\mathcal B_u/t^2$ is smooth by the preceding identity. The derivative of the exponential in $r_u/t^2$ adds only a smooth term proportional to $\bar p'\mathcal B$. The recipe implies $z_*\le t^{2/3}/256^{1/3}$, so the IFT in two parameters gives a nearby simple root and $r_{su}/t^2\to48C_u$. The tuning threat is genuine: analytically continuing $r_u(s_*)/t^3$ around $(t,C_x)=(0,513)$ gives $\partial_{C_x}=-24C_u$ there, so another IFT gives a null-gradient tuning $C_x=513-1549t^2/2+O(t^4)$. But then the gradient square has a simple zero along the axis while $r^2$ has a double zero. Every finite bound fails on a neighborhood. This tuning calculation is my inference, not a manuscript coefficient or a uniform expansion away from that point.

**R11v6E5 / continuation.** Off crest $\mathcal B\sim-D_b'D_bu^3$ gives the fifth coefficient $2(3\alpha-\beta)D_b'D_b^3$; at resonance the affine Wronskian is constant, leaving slope $-6\alpha D_b'D_b$. At the crest this slope vanishes. There $w_s=E_bu+O(1)$, $w_{ss}=J_bu^2+O(u)$; the $6\alpha w_s\mathcal B_s$ term supplies $-12\alpha D_bE_bJ_b$ at degree four. Adding the other terms gives the stated $ss/uu$ leading ratio $64-2/(C_ut^2)<0$ off resonance. At resonance substitution in the Wronskian gives $-3K^2t^2/2-(32C_u^2+6\alpha C_u C_x)t^4<0$ since $6C_u C_x t^2\le6/256^2$. Thus **some** direction fails on both crest tails, not necessarily $uu$. Vertical Gaussian tails have finite affine cost and divergent scalar. The timelike slope satisfies the printed Riccati comparison with remaining displacement below $1/4$, so its proper time is finite. The full chart is GH and axis achronality persists; no regular $C^2$ endpoints there, not a proof of overall maximality.

**Pure axes.** At $b=0,c<3$ the positive divisor yields the cutoff logarithmic square after integration by parts; dilation sends the derivative cost to zero given integrable total. For $a=0$ the $m$ tests are automatic and the frame undefined. The $|b|$ alternative is separate. Lower one index in [30]; type II dust takes the polynomial derivative, III allows a cubic of either sign unless that derivative vanishes. For positive $b$ and $c<1/2$ the real gap factors are at least $1-2c$. The complex-pair condition $a_E=m_E+n_E-3/2<-c$ prevents collision, requiring one wholly real-spectrum point for the transfer. At resonance the larger gap alone defeats DEC through $3/2-\sqrt{3/2}$; at $.27,-.27,.01$ the two gaps $3.133,1.513$ straddle $1.6458$. SEC uses their pressure sum $3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2$, positive through $(3-\sqrt3)/2$, negative at $.64,.64,.01$. No everywhere-IV metric follows.

Negative $b$ excludes IV. A bad gap needs $4c\ge3+2h_E$, WEC additionally $u_E\ge6$ and DEC $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$. Negative II dust without a bad gap needs $i+j\le t_E-3/2$ and under WEC $-i-j\ge6$. The NEC/WEC endpoints require constant distinct eigenvalues on an **open** negative-contraction set; Schouten Codazzi then makes the timelike eigenfield parallel, impossible. Where null convergence follows, the positive conformal factor toward the flat target is concave in physical affine parameter, hence constant on the whole line. At $c=3$ the negative Euler endpoint instead reverses dust by $P_E'(-3)=-1$ and has axis integral $-16/3$. The shifted radial norm has leading $-4p_{Ev}^2r_E^5$ if $p_{Ev}\ne0$; otherwise the logarithmic speed is bounded directly. No finite-time escape, even spacelike. Broken null geodesics exclude connected same-dimensional $C^2$ extension. A timelike boundary and the linked-diamond argument exclude a GH cut retaining a changing-$s$ chord. Constant scalar passes the alternative derivative test, not an arbitrarily small cap or a full jet bound. Everywhere-IV and large-cap GH DEC remain open.

## 6. Separate journal review — not v7, not either formal root

I hashed [31 December, lines 1–74 inclusive with LF](../../logs/20261231T030002Z.md#L1-L74) to **91ecc7167cda49afb9b53fd95d24f461745361126073544c2001537f30439096**. My assessment concerns only those bytes.

**A02e.14d passes.** For any finite constants with $C_u>0$ and positive amplitude, the linear $-\alpha tF_J'$ dominates the axis box expression at opposite edges. Only a compact interior segment with opposite endpoint signs needs a common open $u$ aperture. The cubic coefficient $-t^4\bar p'\bar p$ is nonzero off zero; at zero the quadratic coefficient is $16\alpha t^4 C_u^2$. Thus no constant-$s$ root over an interval. Choose minimum odd order $n$ of a sign-changing root in this rectangle. Endpoint signs exclude an identically zero slice. On a smaller rectangle the $n$th derivative retains sign and nearby slices still change sign. Their odd root has order exactly $n$ by minimality and that derivative bound. Strict monotonicity of $\partial_s^{n-1}r$ makes its zero unique, and the IFT gives the graph $s=h(u)$. Local factorization by $(s-h)^n$ with nonvanishing smooth quotient gives a nonzero order-$2n-2$ term in $r_s r_u$ wherever $h'\ne0$. The bound by a constant times $r^2$ is impossible. No division at a zero, fixed-width tube, small-amplitude or DEC assumption is used.

**A02e.14e passes; a further analytical observation.** For $K\ne0$, only $-4b_1^3b_3$ enters the discriminant at power seven in $F_J$. For $K=0$, set $g_f=F_J'/F_J$. The degree-ten coefficient is $4t^{10}C_u^4g_f^4(128C_u-27)$. For the recipe the leading term cannot vanish. Analyticity gives finitely many exceptional $s$ on the compact segment; include the degree drop at zero. Each polynomial there has only finitely many $u$ roots. On a remaining subinterval all zeros have $r_u\ne0$; an odd-root graph of higher order would contradict its differentiated zero identity. Hence there is a zero with **non-null** gradient.

Even the excluded leading cancellation appears removable. My expansion, separate from the journal, is as follows. Write $\xi=tF_J$, retaining rational functions of $s$ as coefficients. For $K=0$,
$$
\begin{aligned}
 b_0&=-\alpha g_f\xi+[-C_x(1+g_f^2)+8\alpha C_u(g_f'+2g_f^2)]\xi^2+O_{\rm poly}(\xi^3),\\
 b_1&=4C_ug_f\xi^2+2C_u(g_f'+g_f^2)\xi^3+O_{\rm poly}(\xi^4),\\
 b_2&=-8\alpha C_u^2(g_f'+3g_f^2)\xi^4,\qquad b_3=-2C_u^2g_f\xi^4 .
\end{aligned}
$$
The order-eleven terms of $18b_3b_2b_1b_0-4b_3b_1^3-27b_3^2b_0^2$ give
$$
 C_u^4g_f^3\{C_u(1344g_f'+768g_f^2)-216\alpha C_x(1+g_f^2)\}.
$$
The other discriminant monomials start at order twelve or higher. At $C_u=27/128$ the bracket cannot vanish identically: even if the fourth-order pole of $g_f^2$ cancels, the third-order pole of $g_f'$ remains. Higher exponential powers beat these poles. This suggests the same non-null conclusion for all $C_u>0$ under the **same axis and profile assumptions**. Independent recheck before any transfer; the attached finite coefficient probes are not a proof of an identity.

**A02e.15 and .15a pass for the single older example.** Here $(\alpha,\beta,K,C_u,C_x)=(-1,-1/2,6,3000,1)$, $\phi_0=6ff''-7(f')^2/2-f^2$, not the modified $K$ rule. In the null representative the $2(S_v)_{ij}$ correction supplies four of each Hessian product and third-derivative product. The algebraic term removes two Hessian products and adds $2v_J(v_J)_{ij}$. This gives exactly the journal's $M$. My independent jet polarization below also checks the full metric entry. Define $h_0=(1-s^2)^4$ here. At zero divided amplitude on axis I find
$$
 M_{ss}=4[j_2^2+h_0(j_1^2+j_2)],\quad M_{uu}=5910,\quad M_{su}=-6j_2-12j_1^2,\quad M_{xx}=2h_0+62j_1^2-48j_2,
 \quad T=-2h_0+18j_2-125j_1^2.
$$
In particular the old $yy$ representative cannot simply be left in place when adding $\eta$. Independent **32-panel** Bernstein bounds below give positive lower integers $1,23643,569$ for the three scaled tests, and $|j_i|\le2,4,8,16$ through order four. These are coefficient bounds, not exact polynomial minima. For $d_h=5\,10^{-8}$ in both box variables, the frozen $v_J$ derivatives through order three are bounded by 22: the large even transverse derivative costs at most $4(5+10^{-11})$ plus the small $U_J$ term. One extra transverse derivative for variation costs under 41, and $U_J$ variation under 25, so $80d_h$ suffices. Product variation costs $3520d_h$. The coefficient weight $10+2+3(4+2)=30$ and the largest $\Phi_J$ entry change after doubling, $24000d_h$, give $129600d_h<130000d_h$. Thus operator cost at most $.0195$. For the higher terms, $128(6+7/2+1+3+6.5\cdot3000)958313664<2.4\,10^{15}$, so the $10^{17}$ allowance suffices. The separate Cauchy circle gives $.005$ per component, $.02$ per unit vector. Thus the remaining null margin exceeds $.1-.0195-.02>.05$. For instance $\varepsilon=10^{-60}$ has $t_J\le4e^{-2}\varepsilon<\rho^3/(400M_*)$ with $\rho=1/(4\cdot10^{17}), M_*=40+4600e^2$ for this estimate. The same frozen spectral estimate gives $|aR|<2\,10^{-41}$ and $\mathcal F>1-7\,10^{-42}$. This does not certify the old general sums, the original $C_3$, or every coefficient choice. To obtain a GH realization restrict by the doubled-aperture lens [25] and reciprocal boost of [16, §3.4(f)], or fix the dilated mirror chart of v7. The zero obstruction persists.

**Further inference for that old box only, not claimed in the journal.** In fact a DEC test is available. Use $Y=M+\eta/2$ and $V=M_{su}-T-M_{xx}/2-1/2$. On the divided axis $V=h_0+82j_1^2-1/2\ge1/2$. In $Y-.1I$ the mixed determinant loses at most $73.25$ from the former lower bound $23643/100$ since $|M_{su}-1|\le73$ and the off-diagonal shifts by $1/2$. Both transverse entries still pass. For the full quadratic $T=2\Box_\eta\Phi_J+3S_v+6v_J^2-3W_v$ after division, the off-axis change costs at most $(48000+42\cdot3520)d_h<.010$: only the mixed term changes in the box, and $y$ independence leaves at most $3,1,9$ products respectively. Including the higher terms gives $|\Delta T|<.015$ and entrywise $|\Delta M|\le.0065+.010=.0165$ (subtract the higher $yy$ term too). Thus $Y$ loses at most $.066$ and $V$ less than $.05$. Trace-adjusted squares prove DEC. At $s^2=1/2$, $x=u=0$, use the frozen unit timelike vector $(6,1/12,0,0)$. The limiting trace reversal is $36M_{ss}+M_{uu}/144+M_{xx}/2+T\simeq-94.52$ and perturbation costs less than one; SEC fails. This analytical extension needs separate recheck. It assigns no matter fields and does not close the other hand cases.

| Tensor and domain (each separately) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G,T^Q$ on all three small witnesses and their full continuations, negative Euler endpoint, specific older box with its axis | fail | fail | fail | fail |
| $X$ on exponential and admissible recuts, reconstructed scalar, small mirror and two-null cuts | yes | yes | yes | fail |
| $X$ on the three natural full continuations | fail | fail | fail | fail |
| Dust, negative Euler endpoint $X$, zero compensator | yes | yes | yes | yes |
| §7.5 $T_q,\mathcal T_q$ and nonzero compensator individually | fail | fail | fail | fail |
| Positive resonant IV $X$ at a point | yes | yes | both gaps test | pressure sum test |
| Positive resonant IV $G,T^Q$ at a point | fail | fail | fail | fail |
| [16] explicit §3.4(d) box under .15a smallness | yes | yes, inference above | yes, inference above | fail, inference above |
| Other [16] hand residuals | claimed only | unknown | unknown | unknown |
| Independent quantum stress, unrestricted matter continuations | unknown | unknown | unknown | unknown |

For $G,T^Q$ a negative line integral gives some $T^Q_{kk}\le G_{kk}<0$ when the residual is nonnegative there, inherited under extension. This compares one contraction, not norms. At nonzero $q$ the left-tail linear test gives both pointwise signs; at zero use the negative sum integral. A null failure excludes WEC and SEC by continuity and DEC by WEC.

## 7. Primary texts and formal boundary

**Direct checks using the PDFs indexed in [v7](small-curvature.md#references), not their abstracts.**

- [1, (1), Condition 1] prints strict positivity and semiclassical self-consistency. [13, (83) and following, p. 28] uses nonnegativity with absolute convergence. [4, (22) and following] requires both sources on the same background. These are distinct from assigning the local law.
- [3, §III (28)–(35), pp. 7–8] has mixed weight $-4$, covariant $-2$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one scalar, and the same Ricci sign. Their derivative deletion is integrated only. In (37)–(39) the Gaussian after applying the linear residual operator has quartic transverse coefficient $4ab_0/r_0^2$; the longitudinal second derivative changes sign between zero and one radius. [17, Definitions 1.1–2, (1)–(2), Lemmas 2.1–4] transports the conformal equation, propagator and microlocal condition for oriented time-oriented embeddings with GH image. Restrict to the causally convex domain first; the inverse factor per kernel leg gives test weight three. No subtraction is selected.
- [9, (2.2) n.2, (2.3)–(2.11), pp. 6–8] uses Euclidean signature, positive sphere curvature, minus Euler, Dirac counts and the two stated vector schemes. [2, printed (2.8)–(2.9)] gives the matching derivative tensor with free coefficient. [8, (12)–(15)] has a $+12\alpha$ shift in its trace convention; do not import that sign into the Lorentzian matter variation. [9, (2.27)–(2.28), p. 11] continues at a sphere equator to closed de Sitter, not through a graph boundary.
- [5, (2.3), (3.1), Thms 1–2] uses geometric convergence, original affine parameter and a positive inverse Weyl factor. The cut has incomplete flat base; on the full complete base a lower-bounded unbounded exponent is consistent with violation. [6, §II.A–C (3)–(5), Thm 1] assumes convergence and a causally isolated tube built by parallel transport with finite adapted transverse bounds through order three and free massless minimally coupled Hadamard field inside, excluding uniform negative convergence. Tilted coverage supplies neither that construction nor null convergence. [2, §I.C (1.10)–(1.12), Table I p. 52] treats restricted incoming data, reduced-order long-wavelength perturbations and transverse smearing, not an exact unsmeared average.
- [10, p. 3730 §§V–VI] distinguishes perturbative constraints from quantum origin. [14, p. 3314 discussion of (27)–(28)] removes extra degrees about flat vacuum, not a stability theorem. [15, p. 1958 (33)–(38)] shifts an existing cosmological constant on the closed perturbative branch. I used the accompanying arguments, not every coefficient in the degraded scans. [11, §3.1 (3.6)–(3.11)] substitutes lower-order radiation equations away from turns. Vacuum reduction eliminates the homogeneous mode if the correction is perturbative: the geometric mass squared is $+1/m$ for the exponential, $-1/m$ for equal positive coefficients. Amplitude expansion is different; a leading independent curvature-square action need not be reduced. [12, (3), (6)–(10)] uses opposite-signature perfect-fluid FLRW effective focusing, not the residual alone: moving $H^{(1)}$ leaves $X-bH^{(3)}$.
- [30, §2.1 (2.9), (2.11), (2.16), (2.18)] gives two-upper-index Lorentz forms. [31, §4 (33)–(35), p. 6] includes the linear Siklos profile $-4r_E$ for $2\lambda_{\rm Siklos}^2=1$; no cosmological term is added to this law. [33, §2 (8), (11), (14)–(15), Fig. 1] gives the rolling flat planes: $(r_c,-v,s/(2r_c))$ yields $T+Z=s,T-Z=2u$ and transverse $1/2-x$. The NEC exclusion and clock are additional.
- **Unchecked:** [7,18–20] APS PDFs returned HTTP 401; [21] publisher full article returned 403. Brown–Cassidy, Fischetti–Hartle–Hu, both Anderson articles and Starobinsky still require primary equations. No priority inference.

**Static public audit, not replay.** I obtained HTTP 200 and identical text for all 18 files at the §8 public pin ac594619384a5e967345031d24b2ecf6b5ba4809. Seven input hashes per project match both checksum lists and receipts. Four definition prefixes through line 260 including LF hash to 357e4f6174c61a2bac03230f3518c16fefac4bec4758a5049d3f8cd6c6eef922. Challenge line 273 is a specification stub, not the proof.

| Root and internal plain/paranoid receipts, accepted/0 | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| [wgh_full](../proofs/anec-wgh-full/Challenge.lean#L271), [139/140](../proofs/anec-wgh-full/receipts.json) | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 | af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 |
| [wgh_mirror](../proofs/anec-wgh-mirror/Challenge.lean#L271), [374/376](../proofs/anec-wgh-mirror/receipts.json) | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b |

Challenge 19–64 fixes curvature, Hessian and signed law. Lines 104–134 give whole-real affine geodesic with nonzero null tangent, no absolutely continuous future timelike join and total integral. Lines 158–191, 199–221 impose smooth Lorentzian congruence, timelike coordinate differential, one global conformal map (not onto), all field components, both smooth symmetric conserved stresses, residual NEC for every null vector and total integrability before sign. Lines 228–260 test real generalized eigenpairs and both bounded-time endpoint implications for locally absolutely continuous causal curves. Lines 271–272 negate a universal assertion per triple; no FRW or radiation restriction. [Full Main 4509–4572](../proofs/anec-wgh-full/src/Main.lean#L4509-L4572) uses $a<0,b>3m/4$, [mirror Main 4435–4519](../proofs/anec-wgh-mirror/src/Main.lean#L4435-L4519) uses $a>0,b<-3a/2$, its own scale and kernel (1131–1143, 2126–2134), aperture and chart (2614–2633, 2740, 2952–2959). Both require $c>0$. Neither conclusion includes recuts, DEC, fields, sharpness, zeros, derivative control, extensions or the later two-null law.

Configurations compare Challenge to Main for one MasterConjecture target each, nanoda enabled, permitted axioms Classical.choice, Quot.sound, propext. Both modes report nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean v4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 matches both Lake requests and recorded export HEAD. Keep the manifest inputRev v4.35.0 versus full hash warning. I compared all nine resolved revisions across both manifests; other prefixes are plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918 and Cli c24fe607.

I checked public revision times and rehashed six historical drafts and both Challenge/Main backfills at the §8 links. UTC order in December 2026: 12th full finishes 04:21/04:27 → 05:42 09bb91e/07679616 (reports 1–3) → 09:11 8c403a4 backfill → 19:14 fdf8f32/26d03a1e (intermediate); 13th mirror finishes 05:59/06:07 → 07:27 e867c76 export; 28th 10:24 1fa871d/e71d079a (4–5); 29th 01:27 b61cee2/9ec42c65 (6–7), 21:25 b379879/ba5c5f3b (8–9); 30th 12:26 1520b90/4b04cd0f (10–11); then this review digest. Pairs are repository revision/draft SHA-256 prefixes. This does not authenticate pre-export order or historical binaries. Original checker builds, intermediate attempts, caches and raw logs: **internal-only, not replayable as historical environments**. Require independent clean isolated comparison in both modes for both exact roots with observed dependencies, checker builds, warnings, outputs and exits; see [archive limits](../proofs.md).

## 8. Dispositions and verdict

| Request (v-prefixes refer to R11) | Finding on this digest |
|---|---|
| v6C1 | Resolved: pointwise containment, not equality, §3. |
| v6P1 / v6E4 | Resolved within the incident normalization: linear sensitivity, six replacement counts, bounded numerical precision, §4. |
| v6P2 / v6E1 / v6E3 | Finite scalar test, both $K$ branches, fifth-order cancellation and line 992 pass §5. The stronger moving-zero claim is separate §6. |
| v6E2 / R24v6E3–4 | Transfers valid for the specified pulse, GH, NEC, future causal paths, fixed order and initial boost. **v7C1** abstract qualifier open. No sibling disposition. |
| v6E5 / R24v7E1 | Off-crest versus stationary, resonant constant versus quartics pass §5. |
| R1 / R11c / v3P5 / S10.4 | Public files and definition map pass §7; independent replay and historical provenance open. |
| R2 / R11a / S02.6 / S10b, .6 / v3P1 | Trace dictionary, finite assignments, state caveat and scales pass §§2, 4, 7. |
| R3 / S02.2 / S10.1 / v3P2 / v4C1, P1 | Single timelike crossing, signed sample, affine clocks and relative failure pass. General small-and-slow question open. |
| R4 / R11b / S02a, .1, .4 / v3P6 / v5E1 | Proper image, sheet, widths, tilted cut, matched-end restriction and ambient NEC failure checked §3. No general maximality claim. |
| R5 / A02-P1 / S01d, .2 / S10d, .7 | Residual realization and global test table §§2, 6; no independent quantum expectation. |
| R6 / R7 / S08d, .3 / S10a, .2 | No hemisphere. Retain as transverse technical companion to Track B, not a duplicate FRW synthesis; dropping homogeneity is not changing spatial curvature. |
| R8 / S12c | Open: human specialist in quantum field theory on curved spacetime required for state, subtraction, dynamics, fluctuations, applicability and priority. |
| R9 / S10c, .3, .10 | Local mathematical model, not propulsion or demonstrated pipeline reproducibility. |
| S02b, .3 / S11b.1–3 | Geometric mass sign, perturbative constraints, Jordan effective focusing and closed continuation distinguished §7. |
| S02c, .5 / A02-N1 / R24v4D1 | Fixed-clock optima, simple vector eigenvalue and recipe slack checked; no cross-family optimum. |
| S02d, d.1, .7 / R11-S02d.1 / v3P3 | Analytic threshold and mirror pressure distinguished from both nonzero coefficients and pure axes §5. |
| v3C1 / R24v3E2, E6 | Conditional remainder repaired; original general coefficient sums and remainder still unverified. Specific historical replacement §6 only. |
| v3C2, E1 / v4P2 / v5P1, E4 / R24v4E1, v6M1, v6P1, v6E1 | Finite versus limiting ratio, field bound, equality cubic, unique offset, compensated control and distinct central events pass §4. |
| v3C3 / S08e, .8 / S10e, .8 | Indexed symbols, dimensionless ratio and numbered references adequate. |
| v3C4 / S12b | §8.1 transverse reduction specifies interpreter, SymPy, assertions and silent success. At most two longitudinal indices survive after tracing. Its flux check is not full conservation or a two-null test. Separate reconstruction §§2, 5–6 and below; no supplied listing executed. Independent clean reproduction still needed. |
| v3P4 / S11a, .1 / S10.9 | Five primary texts unchecked §7. |
| v4C2, E1 / v5C2 / R24v4E3 | Final $C_x$ before radius, Hessian count and divided-axis metric coefficient checked §5. |
| v4C3 / v4P3 | Doubled hand aperture, dilation, boost and incomplete continuation checked separately. |
| v4E2 / v5C1, P3, E2, E3 / R24v5E1 | Zero scale, Euler branch, gap correction, SEC sum, all-affine endpoint completeness and GH exclusion checked §5. |
| v5C3, P2 | Negative theorem sector, original graph scope, unshifted positive example, opposite trace sign and sufficient scales pass. |
| S12a / S10.5 | Correctness lane only. Require independent physical assessment with its own run on the marker digest. |

**Verdict: HOLD.** The path qualification is a localized correction, not a failure of the causal estimate. Do not import the journal or my additional inferences without separate checking. The missing originals, clean replay and human specialist review are independent gates. This is an agent assessment, not peer review.

## Appendix. Independent runnable calculation

I ran the following blocks in isolated JavaScript evaluation, Bun 1.5.0. To reproduce, feed this listing as standard input to **bun -**. No packages, source files or external data are needed. The four sections were evaluated separately in the same runtime. The first two lines are signed truncations of $(\mathcal A_v,\mathcal L_v)$ multiplied by $10^{31}$ in tilt order $0,.12$; the third is the six continuous thresholds times $10^6$ truncated, not integer count ceilings. The next seven lines are outward integer Bernstein hulls on 32 panels, first the three scaled positivity polynomials in $s^2$, then $j_1$ through $j_4$ on $[0,1]$ (use parity). In the subdivision the ratio of binomials multiplied by the row denominator equals $\binom{m-k}{i-k}$, so the inner division is exact. The next section checks homogeneous quadratic entries on five jet axes and ten pair sums, with parity and the flat inverse applied explicitly. Then come finite probes of the two discriminant orders and binary64 cap, coupling and axis integral estimates.

**Independent error budget.** I used the period-two trapezoid with $8192$ nodes, omitting the flat endpoint. At radius $(1-|s|)/2$ the nearer half-pole contributes real part at least $1/[3(1-|s|)]$. With $\delta_c=1-|s|$, $|p_s+v|\le9/\delta_c^2$, $|U|\le1.01$, $|1+2\gamma F|\le1.002$, and both multipliers bounded by $2.08$, each integrand is bounded by $.001\delta_c^{-4}e^{-2/(3\delta_c)}$. Cauchy at order 16 and maximization at $1/\delta_c=30$ give derivative bound $.001\cdot16!2^{16}(30/e)^{20}$. Integrating each nonconstant Fourier mode by parts 16 times, summing both signs and using $\zeta(16)<2$, the alias error is at most $.008\cdot16!(30/2.7)^{20}(2/(3\cdot8192))^{16}<5.1\,10^{-34}$.

The grid spacing in arithmetic is $10^{-55}$; nodes are exactly representable. The real inverse factor is below 2100, slope below $10^7$ and its truncation error below $10^{-50}$. A discarded exponential costs at most $e^{-140}$, otherwise the initial remainder is below $.3^{40}/40!$. Horner truncation costs at most 39 units, with at most $2^9$ amplification by squaring. Real denominators are at least one. Even allowing $10^{-45}$ absolute error in each of $F,A,B,U,\mathscr H$ and $10^{-50}$ in the slope, $|A|<.0011$ gives error below $2\,10^{-38}$ in its slope product and below $10^{-32}$ per final integrand. Allow $10^{-30}$ per unscaled integral including printing; this moves the count thresholds by less than $10^{-6}$, well below the nearest integer gap. No such precision claim attaches to the binary64 samples. None of this is a Lean certificate.

~~~js
{
const p = 10n**55n, div = (x,y) => x*p/y, mul = (x,y) => x*y/p;
function expNeg(x) {
  if (x>140n*p) return 0n;
  let h=p;
  for(let i=39n;i>0n;--i) h=p-(x*h)/(512n*i*p);
  for(let j=0;j<9;++j) h=mul(h,h);
  return h;
}
const n=8192n, d=31n*p/6n-p/10000n, g=p/8n+d/6n;
for(const v of [0n,3n*p/25n]) {
  let sum=0n, slope=0n;
  for(let i=1n;i<n;i++) {
    const s=2n*i*p/n-p, y=div(p,p-mul(s,s));
    const f=expNeg(y+46n*p/25n-mul(v,s))/1250n, z=mul(g,f);
    const a=mul(f,p+2n*z), b=mul(f,p+4n*z), u=expNeg(2n*mul(f,p+z));
    const h=mul(u,div(p+8n*z,p+2n*z)-b-3n*mul(a,a));
    const da=mul(a,v-2n*mul(s,mul(y,y)));
    const w=div(-4n*mul(u,mul(da,da)),p+mul(v,v));
    const l=2n*mul(w,h);
    slope+=l; sum+=w+l-9n*d*l/(31n*p);
  }
  console.log(String(2n*sum*10n**31n/(n*p)),String(2n*slope*10n**31n/(n*p)));
  if (v) console.log(Array.from({length:6},(_,k)=>String(-BigInt(80-5*k)*d*slope*1000000n/(62n*p*sum))).join(' '));
}
const choose=(n,j)=>{let c=1n;for(let k=1;k<=j;k++)c=c*BigInt(n+1-k)/BigInt(k);return c};
function check(a,den=32n) {
  const m=a.length-1;let lo,hi;
  for(let j=0n;j<den;j++){
    let col=a.map((_,k)=>a.reduce((s,c,i)=>i<k?s:s+BigInt(c)*choose(i,k)*j**BigInt(i-k)*den**BigInt(m-i),0n));
    for(let i=0;i<=m;i++){
      const b=col.slice(0,i+1).reduce((s,c,k)=>s+c*choose(i,k)*choose(m,i)/choose(m,k),0n);
      const q=choose(m,i)*den**BigInt(m);
      if(lo===undefined||b<lo*q)lo=b/q-(b<0n&&b%q?1n:0n);
      if(hi===undefined||b>hi*q)hi=b/q+(b>0n&&b%q?1n:0n);
    }
  }
  console.log(String(lo),String(hi));
}
const poly=(...fs)=>Array.from({length:7},(_,i)=>fs.reduce((s,f)=>s+(f[i]||0),0));
const times=(a,b)=>poly(...a.map((c,i)=>[...Array(i).fill(0),...b.map(x=>x*c)]));
const h=[1,-4,6,-4,1], j=[-2,0,6], u=[0,4];
const a=poly([-1],times([40],poly(times(j,j),times(h,poly(u,j)))));
const c=poly([-1],times([-6],j),times([-12],u));
const x=poly([9],times([20],h),times([620],u),times([-480],j));
for(const t of [a,poly(times([59099],a),times([-100],times(c,c))),x.slice(0,5)])check(t);
let coeff=[1];
for(let i=0;i<4;i++) {
  const next=Array(coeff.length+3).fill(0);
  coeff.forEach((v,k)=>{if(k)next[k-1]+=k*v;next[k+1]+=(4*i-2-2*k)*v;next[k+3]+=(k-4*i)*v;});
  coeff=next;check(coeff);
}
}
{
const I=[0,1,2,3], flip=[1,0,2,3], sign=[-1,-1,1,1];
let tested=0;
for(let i=0;i<5;i++) for(let j=i;j<5;j++) {
  const f=[0,1,2,3,4].map(k=>+(i===k || j===k));
  const [r,b,c,d,e]=f;
  function jet(...idx){
    const [s,u,x,y]=I.map(k=>idx.filter(l=>l===k).length);
    if(y||u>1||x%2)return 0;
    return u ? -3*f[s] : (x ? -5 : 1)*f[s+1];
  }
  const dot=(a,b)=>I.reduce((t,k)=>t+sign[k]*jet(...a,k)*jet(...b,flip[k]),0);
  const H=(a,b)=>dot([a],[b]);
  const P=[6*(r*e+2*b*d+c*c)-7*(b*d+c*c)-2*(r*c+b*b),-3000*r*r,-r*r-b*b,0];
  const tr=l=>I.reduce((v,k)=>v+sign[k]*l(k,flip[k]),0);
  const T=2*P[2]+3*dot([],[])+6*b*b-3*tr(H);
  const targets=[[4*(c*c+b*b+r*c),-6*r*c-12*b*b,0,0],
    [-6*r*c-12*b*b,5910*r*r,0,0],[0,0,2*r*r+62*b*b-48*r*c,0],[0,0,0,0]];
  for(const a of I)for(const k of I){
    const m=-2*(a===k?P[a]:0)-10*jet(a)*jet(k)-2*b*jet(a,k)+4*dot([],[a,k])+2*H(a,k);
    if(m!==targets[a][k])throw Error('M');tested++;
  }
  if(T!==-2*r*r+18*r*c-125*b*b)throw Error('trace');tested++;
}
console.log('polarized entries',tested);
}
{
for(const a of [-1,1]) for(const C of [27/128,32]) for(const D of [0,7,513])for(const g of [1,-2])for(const h of [-3,2]){
  const b0=[0,-a*g,-D*(1+g*g)+8*a*C*(h+2*g*g)], b1=[0,0,4*C*g,2*C*(h+g*g)],
        b2=[0,0,0,0,-8*a*C*C*(h+3*g*g)],b3=[0,0,0,0,-2*C*C*g];
  const cf=(i,...vs)=>vs.length===0?+(i===0):vs[0].reduce((z,value,j)=>z+value*cf(i-j,...vs.slice(1)),0);
  const delta=i=>18*cf(i,b3,b2,b1,b0)-4*cf(i,b2,b2,b2,b0)+cf(i,b2,b2,b1,b1)-4*cf(i,b3,b1,b1,b1)-27*cf(i,b3,b3,b0,b0);
  if(delta(10)!==4*C**4*g**4*(128*C-27)||delta(11)!==C**4*g**3*(C*(1344*h+768*g*g)-216*a*D*(1+g*g)))throw Error('discriminant');
}
console.log('discriminants',48);
}
{
for (const d of [1,31/9]) {
  function terms(F) {
    const z=(1/8+d/6)*F,A=F*(1+2*z),B=F*(1+4*z),U=Math.exp(-2*F*(1+z));
    return [A,B,U,6*U*(B+A*A),3*d*U*B];
  }
  let lo=0,hi=.002;
  for(let i=0;i<55;i++){
    const x=(lo+hi)/2, [,,,r,l]=terms(x);
    if(Math.max(r,l)<.01)lo=x;else hi=x;
  }
  const eps=lo*Math.E/2;
  let sum=0;
  for(let i=0;i<4096;i++){
    const s=(i+.5)/4096,y=1/(1-s*s),[A,,U]=terms(eps*Math.exp(-y));
    sum+=U*(A*2*s*y*y)**2;
  }
  console.log([eps,1-terms(lo)[3]/3,-sum/1024].map(x=>x.toPrecision(10)).join(' '));
}
}
~~~

Observed output:

~~~text
-37657261348088186 -528998482246609597538528
37459297938583741 -525958202387871798971059
93603466783958 87753250109961 81903033435964 76052816761966 70202600087969 64352383413971
1 639
23643 37231361
569 1506
-2 0
-2 4
-8 2
-12 16
polarized entries 255
discriminants 48
0.002264616961 0.9966666667 -0.000004199886233
0.001314291758 0.9980626445 -0.000001415242232
~~~
