<!-- review: correctness e855eae7b7bf9b307c6e1661d27abb5c88e67d9e103d2e1accc40bfc7a294deb -->
# A02 / R11 — revision 9 · independent correctness review

## Abstract

**Agent verdict: retain the scoped mathematics; clarify one hypothesis; HOLD submission.** LensCorrectNine, GPT-6.3 Astra; not human peer review. I hashed the 175804 bytes of [v9](small-curvature.md) myself. I find no counterexample to the chart theorem, the controlled mirror at $a>0,b=-2a,\varepsilon=10^{-18}$, or the two simultaneous failures for every positive amplitude of the specified two-null profile. At $c=.01$ I recover the two exponential optima $.002264617,.001314292$, with coupling infima $.99666667,.99806264$. These are **not** slow witnesses. The new results are analytical, not certified by either exported theorem. My offset derivative determinant, quantifier refinement and scope countertest below are **report only**. A perturbative interpretation, a quantum realization and an inextendible small-and-slow example do not follow.

## 1. Evidence and conventions

I compared the frozen text with the original tree's v8 SHA-256 §8 item 8, not the other new review. I read the objections in [the original report](small-curvature.review.md), [42, §8], [43, §9], [49, §§1–8], [50, R11 history and closeout], [51, field-zero and cross-paper sections] and [requests 002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md) with [suffixes](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md). Bracket numbers throughout use **v9's reference list**, including local notes. My SHA-256 prefixes for 002, 003, [42], [43], [49], [50], [51] respectively: 4003a69e8c5803a2, f7b883ed06451fad, 536d07e5ace98be8, f624fdde3aed57ca, 90db8702b5ece79c, 45d3681099bbcf16, d1b83140b3007b74. V7's pair and v8's single correctness assessment are not votes on changed bytes. No evidence code was run.

| Report notation | Meaning |
|---|---|
| $m,r,\mathcal F$ | $\lvert a\rvert,mR,1-aR/3$ in the nonzero-$a$ discussion |
| $A_0,K,C_0,D_0$ | $\hat a,K_J,C_u,C_x$ of §7.6.1, with $A_0^2=1,C_0>0$ |
| $t_0,\xi,g_f$ | $\varepsilon/e,\varepsilon f,f'/f$ before the reciprocal boost |
| $B_0,W_0,H_0$ | $\mathcal B_J,\mathcal W_J,\partial^2w$ respectively |
| $\Delta_0,E_s,E_w$ | cubic discriminant, resultants against $\partial_s B_0,W_0$, in $u$ |
| $z_0,c_0,q_0$ | mirror $z_m,\cos\theta_m,\sin\theta_m$ |
| $A,B,C,D$ | exponential $DW,D^2W,B-A^2,F\partial_F$ |
| $S_{\rm res},T^Q,T_q,\mathcal T_q$ | residual, net model term, assigned field, residual plus assigned field |

All other symbols as in §2. Contractions of jets below use $-2ds\,du+dx^2+dy^2$. Differentiate **before** restriction, and freeze the boost only at the evaluation point. Conditions on tensors mean global pointwise conditions unless a point test is specified.

## 2. New mirror calculation — R11v8M1 / A02c.3

**Resolved.** The coordinate dilation changes the constant metric factor from $a\sigma_{\rm mir}^2$ to $a$, but also changes the log jets to $P_m=p_s/\sigma_{\rm mir}$ and $L_m=L/\sigma_{\rm mir}^2$. Treating those as bounded would not work. I used the following independent full-component expansion for this and the two-null tests. With $w=\varepsilon v+\varepsilon^2 z$, $\Box_\eta v=-\hat a v$, the Ricci coefficients from the connection are
$$
 R_1=-2\partial^2v+\hat a v\eta,\quad R_2=-2\partial^2 z+2dv^2-\eta(\Box_\eta z+2dv\cdot dv).
$$
Here $dv^2$ denotes the dyad. Put $r_1=6\hat a v$, $r_2=\operatorname{tr}_\eta R_2-2v r_1$, $H_2=\partial^2r_2-6\hat a(2dv^2-\eta\,dv\cdot dv)$. With flat traces, the second residual coefficient is
$$
 R_2-\eta\operatorname{tr}R_2/2+\hat a(2H_2-2\eta\operatorname{tr}H_2+\eta r_1^2/2-2r_1 R_1)/6
 +\hat b[R_1\eta^{-1}R_1-2r_1 R_1/3+\eta(r_1^2/4-\operatorname{tr}((\eta^{-1}R_1)^2)/2)].
$$
The inverse factors in $g\Box_g$ cancel; omitting $H_{2,yy}$ or the trace is unsafe. The linear residual is $2(\eta\Box_\eta-\partial^2)(1+\hat a\Box_\eta)v$. For the mirror use the local linear envelope of value one and its square, times $c_0$ and $-(27/8+c_0^2/2)$ respectively. The linear term vanishes. In order $ss,s\theta,\theta\theta,yy$ in dilated coordinates I get
$$
 ((1+18q_0^2)P_m^2+(14q_0^2-1/2)L_m,\ 18c_0q_0P_m,\ -3,\ -9+18q_0^2).
$$
Thus the difference is $6-18q_0^2$, **not** the pressure. At all orders no contracted free-standing $s_m$ derivative survives a missing $u_m$ derivative. The two synthetic log jets isolate the only possible $P_m^2,L_m$ and $P_m$ coefficients; a constant boost does not remove the need for this argument.

On the complex radius $.001$ the product-jet bound $.010304$ fits the unit ball. Only three flat derivative slots are active; even allowing four, the scalar and first two partials cost $(48,168,696)e^2$ and the Hessian costs at most $1200e^2$ (mixed null cross terms cancel). Thus $40+10900e^2<90000$ for a full slot including the metric row. The divided geometric tail costs $<.00006622$ per slot. On $|q_0|<1/6400$ even twice this leaves $\alpha_m>.99,\beta_m<-.49,|\gamma_m|<.004,\delta_m>5.99$. The determinant exceeds $5.92P_m^2+.49(5.99)|L_m|$, strictly even at the crest. In completing the square, $du_m+\omega_m d\theta_m+\omega_m^2 ds_m/2$ is null and orthogonal to $d\theta_m+\omega_m ds_m$. Single-entry errors on the full pressure and density give the stated $.0001$ tolerances. The nondust pressures are $(p_m,-\rho_m,-\rho_m)$ with $-\rho_m<p_m<0$; positive dust preserves DEC but can be suppressed in the SEC test.

For the minimum I get $w_{\theta_m}=-z_0 q_0(1-z_0c_0)$ and $w_{\theta_m\theta_m}=-z_0c_0+z_0^2(2c_0^2-1)$. Hence $aR/(6Uz_0)=c_0-z_0 c_0^2+z_0^2 c_0(1-c_0^2)(2-z_0c_0)$. On the stated band its positive angular-cosine derivative dominates $2w_{c_0}$ times the bracket, and the amplitude derivative of $z_0$ times the bracket dominates the other $O(z_0)$ terms. Both maxima coincide at $s=x=0$ inside the chart. With $z_*=10^{-18}/e$ this gives the **attained** $1-2z_*(1-z_*)\exp(-2z_*+31z_*^2/4)$, deficit about $7.35759\,10^{-19}$; do not subtract from one in binary64 to detect it. The eigenvalues follow by triangularity; $6.1z_*$ bounds both costs. The incoming clock is $\sqrt a\,\lambda/25600$, so $a\operatorname{Ric}_{kk}\simeq9.64374\,10^{-10}$ at that event, positive despite the negative integrated square. A longitudinal length $\sqrt a/12800\ge\ell_P$ needs $a/\ell_P^2\ge163840000$. No field count in §2 gives $b=-2a<0$. The leading box ratio at transverse crest tends to $-1$ as the pulse dies; the squared gradient ratio at fixed angle tends to $\tan^2\theta_m$. Only the former is needed to exclude the joint criterion.

## 3. Both derivative failures — R11v8E3, E4 / A02e.14j–l

**Pass for the specified families.** This is not the asymptotic claim about a single moving central zero. At a root of $B_0$,
$$
 -e^{4w}m^2\Box_gR/6=\Box_\eta B_0-2dw\cdot dB_0=\Box_\eta^2w+2H_0:H_0-4H_0(dw^\sharp,dw^\sharp).
$$
The $d\Box_\eta w$ terms cancel. The wave identity gives the first term as $A_0(dw\cdot dw+\varepsilon^2\Box_\eta\Phi_J)$ **at the root**. Off it use the polynomial as defined, not a wave identity everywhere. On $x=y=0$ the Hessian contractions reduce to $2w_{ss}w_{uu}+2w_{su}^2+w_{xx}^2$ and $w_{ss}w_u^2+2w_{su}w_sw_u+w_{uu}w_s^2$. This explains both the degree-four bound and why merely restricting the exponent before differentiating fails.

Writing $B_0=\sum b_i u^i$, I get $b_3=-2C_0^2g_f\xi^4$ from $-2w_sw_u$. At $s=0$, $w_{su}=8A_0C_0t_0^2$ and $w_{uu}=-C_0t_0^2$, giving $b_2=16A_0 C_0^2 t_0^4\ne0$. Hence **no zero slice**, even at stationary degeneracy. The leading discriminant for $K\ne0$ is $A_0 C_0^2K^3g_f\xi^7$. For $K=0$ the three contributions at orders ten and eleven are from $-4b_3b_1^3,-27b_3^2b_0^2,18b_3b_2b_1b_0$; I obtain
$$
 [\xi^{10}]\Delta_0=4C_0^4g_f^4(128C_0-27),\qquad
 [\xi^{11}]\Delta_0=C_0^4 g_f^3[1344C_0 g_f'+768C_0g_f^2-216A_0D_0(1+g_f^2)].
$$
Even $C_0=27/128,D_0=3A_0/4$ leaves a third-order pole in the bracket. This exceptional $C_0$ is a stress test for the freely parametrized calculation, **not** the modified $K=0$ recipe with $C_0=32$.

**Wave resultant.** At fixed generic $s$, differentiate first with $\xi'=g_f\xi$, then take the formal small-$\xi$ balance. For $K=0$, $v_0=\xi u$ satisfies the limiting cubic $-A_0+4C_0 v_0-2C_0^2v_0^3=0$. The leading coefficient stays nonzero, so even a double root stays bounded. Both Hessian contractions are $O(\xi^2)$ by null raising, and the first term reduces to $g_f\xi+4\varepsilon^2p_J''$. Thus $E_w$ starts with $16C_0^8g_f^7\xi^{19}$. For $K\ne0$, two roots have $\xi^3u^2\to A_0K/(4C_0^2g_f)$. Only $2w_{xx}^2$ contributes at order $\xi^{-1}$, giving $A_0K^3/(8C_0^2g_f\xi)$; the gradient-Hessian contraction costs only $O(1)$. The finite simple root tends to $2g_f/K$. There $w_s/\xi\to g_f'$, $w_u/\xi\to-K/2$ and $2w_{su}/\xi,w_{xx}/\xi\to-Kg_f$. Multiplying all three values by $b_3^4$ gives
$$
 [\xi^{16}]E_w=\tfrac14 C_0^4g_f^2K^6[A_0K g_f'+(3K^2-A_0D_0+8A_0 C_0/K)g_f^2-A_0D_0].
$$
The third-order pole cannot cancel after the fourth-order one is removed. These are algebraic tests, not geodesics at remote or complex coordinates. Padding to degree four is harmless away from $b_3=0$.

**Offsets.** An identically zero $E_s$ on a regular interval would make the product of three analytic factors zero there. One must vanish identically, forcing a constant complex root by implicit differentiation. Analytic continuation of $B_0(s,u_{\rm const})$ then contradicts $-A_0(g_f-Ku_{\rm const}/2)\xi$ dominating at an edge. All three determinants/discriminant are finite exponential polynomials with rational coefficients on the open support. The lowest nonzero coefficient has only finite-order poles or zeros at either edge, so no accumulation there; interior analyticity supplies finiteness on the remainder. Add the crest and discard the finitely many roots in $u$ of those slices. This excludes *every* bad interior root, not just one selected branch. A compact interval of opposite endpoint signs on-axis exists for each fixed positive amplitude. Compactness and openness give an offset rectangle retaining those signs in the specified domain. At every retained root $B_{0,s}B_{0,u}W_0\ne0$, while $r_x=r_y=0$, so $m^3g^{-1}(dR,dR)=-2Ur_sr_u\ne0$ and $m^2\Box_gR\ne0$. The right sides vanish for **all** finite cutoffs. No common rectangle over amplitudes, sign of the gradient, completeness of offset lines or residual positivity at arbitrary amplitude follows.

**Report-only refinements.** One may shrink to a punctured interval $0<|u|<\delta$ with no exception. Each such slice has an odd number of simple roots in the sign-changing rectangle. Even if one omits the zeros from the tests, along that one slice the absolute ratios diverge as positive constants times $|s-s_{\rm root}|^{-2}$ and $|s-s_{\rm root}|^{-1}$ at the same root. In the full plane every fixed finite real $u$ has opposite edge signs, so existence there extends to all offsets and simplicity with both failures to a cofinite set. This is not an extension of the energy signs.

I also get a direct independent check on $E_s$ (degree-three padding). For $K\ne0$ the finite-root factor is $-A_0 g_f'\xi+O(\xi^2)$, the two large-root factors start with $-(A_0 K/2)(g_f'/g_f+3g_f)\xi u$ at their respective roots, by differentiating **at fixed $u$**. Thus
$$
 [\xi^{12}]E_s=-C_0^4K^3g_f'(g_f'+3g_f^2)^2/2.
$$
For $K=0$ at generic $s$, $B_{0,s}=g_f u B_{0,u}+O(\xi^2)$ at roots by differentiating $\xi g_f$ times the limiting cubic in $\xi u$. Its roots are nonzero. If two coalesce they separate at order $\sqrt\xi$ in $\xi u$: the discriminant after scaling is proportional to $\Delta_0/\xi^{10}$, with a simple zero and nonzero distances to the third root. Thus even the small leading factors have order $\xi^{3/2}$, dominating the error. Using $\prod u=-b_0/b_3,\ \prod B_{0,u}=-\Delta_0/b_3$ gives $E_s\sim2A_0C_0^2g_f^5\xi^5\Delta_0$. The appendix tests both new formulas by elimination rather than root finding.

**R11v9M1 — minor scope clarification, §7.6.1 “We need only …”.** Retain the hypothesis that the longitudinal correction is the displayed finite differential polynomial (or has the required rational-times-bump form). The wave identities *alone* plus the displayed $u,x$ dependence do not ensure finiteness. Report-only countertest to that wider reading: fix $K\ne0$ and one positive amplitude. Near the crest $w_u(s,u)$ is nonzero for small $u$. Add $\varepsilon^2 h(s)$ to $w$ by adding $h$ to both $z_J,\Phi_J$. Both identities persist; $B_0$ changes by $-2\varepsilon^2h'w_u$. Choose $h'=B_0(s,U_0(s))/(2\varepsilon^2w_u(s,U_0(s)))$ locally for the **original** $B_0$, with $U_0(s)=e^{-1/s^2}\sin(1/s)$ smoothly zero at zero. Cut off the primitive inside the pulse. The modified zero curve $u=U_0(s)$ has infinitely many distinct critical values approaching zero, where the modified $B_{0,s}=0$ and the gradient square vanishes. This alteration is **outside** the stated recipes. It illustrates exactly where the analyticity and edge assumptions enter, not an objection to their actual conclusion.

## 4. Inherited checks and individual dispositions

Here v-suffixes are R11. “Pass” refers only to the specified inference in these bytes, not the blanket sign-offs in older logs.

**R2, R11a, S02.6, S10b/.6, v3P1 — pass within the assignment.** Tracing the two definitions gives $-6\Box_gR,E_4/2$. Multiply physical stress by $8\pi G_N$, set $\ell_P^2=\hbar G_N$ with light speed one. In units $u_P=\ell_P^2/(360\pi)$ the box and Euler weights per real scalar, Dirac and Maxwell are $(1,6,-18\text{ or }12)$ and $(1,11,62)$; the trace is $a\Box_g R-bE_4/2$. The inverse metric variation of the integrated square per volume is $-H^{(1)}$, so the Lorentzian $-2$ stress convention gives $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. Switching vector prescription at fixed net law subtracts $30N_vu_P$ from the shift. For shifted scalars $\Delta a=-2b$ and unshifted negative-box vectors the transverse lengths in Planck units are $\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$, crossing one at 1131, 63 and ten at 113098, 6284. No such negative-$a$ theorem for unshifted scalars. **v7E6**: with wholly real spectrum $b|R|\le4c$ even for Jordan blocks, giving $\mathcal F_q\ge1-5c/3$; the opposite screens and conjugate pair of §2 give $1-2M_q/3-c/6$ instead at $|aR|=c/2$. That countertest varies the law, not an entire line.

**S02c/.5, A02-N1, R24v4D1, R3, v3P2.** From the conformal connection the derivative part of Ricci is $-2w_{ij}-\eta_{ij}\Box_\eta w$, the product part $2w_iw_j-2\eta_{ij}dw\cdot dw$. The Hessian commutator cancels the curvature-gradient term in the first divergence; Schouten Codazzi cancels the second. A constant rescaling leaves covariant Einstein unchanged and divides each correction by the scale. In §3 the nilpotent square vanishes, but the metric cross-term contributes $4U JAL(n^s)^2$. With $p^2=1,p\cdot ds=0$, I obtain $P/(2U)=D^2N-6A DN+6A^2N-2dCA^2-C/U$ and $Q/(2U)=DB-2(d-1)AB-A/U$. Leading coefficients $4d-3,3/2-2d$ work with $L<0$; zero transverse contraction and unbounded slope show both are needed. Flat edges remove the log poles. The largest-component bound needs no eigenbasis. In the optimum range $3B-J=2C>0$ and $D(UY)=U(DY-2AY)>0$ for $Y=B,J,N$. The two cap constraints that bite are respectively $6UN,3dUB$; the §7.1 lower estimate for $P/(2UF^2)$ exceeds $.32$. Continuous range $[0,2\varepsilon/e)$ makes the limiting **amplitude admissible**, not the limiting field value. Larger amplitudes cross the forbidden interval; $D(UA^2)=2UAC$ fixes the same optimizer for the negative integral at fixed affine normalization. Recipe losses exceed 299 and 1350. $\inf\mathcal F=299/300,\simeq.99806264$ not attained; $\min Z=1$. In Planck units the two scalar/spectral maxima as suprema are $(11.31,5.645)/N_s,(.3652,.1824)/N_v$. The indicated $s=.9$ component includes $Cp_s^2$, not a spectral bound or extremum. The length and incident integrals are $\mathcal I/\sqrt m,2\mathcal I/\sqrt m$ respectively; physical stress needs another division by $8\pi G_N$.

**R5, A02-P1, S01d/.2, S10d/.7.** The $x$ divergence gives $D[U(H_\eta+P)]=-3UAP$; integration fixes $H_\eta<-P$. The inverse scalar map is regular since $P/F^2\to4d-3$; $\mathcal V''(0)=1/m$. The dust coefficient is transported by the divergence-free null gradient along $\partial_u$. Thus separate conservation yields the scalar equation where $\partial_x\varphi\ne0$, then by smoothness at both edges. For SEC a transverse-orthogonal boost leaves $-\mathcal V$ in the limit. Elsewhere call $G-T^Q$ a **residual**, not a matter sector unless realized. Negative total integral and residual NEC give a negative model contraction at the same event, not tensor-norm control. NEC failure rules out all four by the timelike limit and DEC implication.

| Domain and tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Exponential cuts: residual and constructed scalar separately | yes | yes | yes | no |
| Their null dust | yes | yes | yes | yes |
| Controlled mirror and modified or repaired historical two-null cuts: residual | yes | yes | yes | no |
| All those cuts and continuations: $G,T^Q$ separately | no | no | no | no |
| Those natural full continuations: residual | no | no | no | no |
| §7.5 lenses: $T_q,\mathcal T_q$ individually; nonzero compensator separately | no | no | no | no |
| Zero compensator | yes | yes | yes | yes |
| Unchecked other historical boxes: residual | unverified | unknown | unknown | unknown |
| Independent quantum state of the lens | unknown | unknown | unknown | unknown |
| Pure-Euler endpoint: residual; [48] in this law: zero model term | yes | yes | yes | yes |
| Endpoint $G,T^Q$ individually; [48] in this law $G,S_{\rm res}$ individually | no | no | no | no |

**R4, R11b, S02a/.1/.4, v6C1, v3P6.** In §4 $H_\rho$ can reverse sign only where $\rho_s=0$; $\rho_x^2\le4\rho$ gives both graph inequalities. Both signed gaps are nondecreasing, and bounded clock on the appropriate tail controls the opposite gap via the ratio. Ambient speed bounds give the missing spatial limits. Inclusion is onto a proper open image, not proper (compact closed segment with missing upper endpoint). Central coordinate width $.0112146$; vertical and transverse timelike exits have finite affine cost. Full flat lines are necessary by bounded affine conversion; bounded $u$ and the tail limits leave just $u=0,x<\log2$, two labels. Timelike increase of $u$ excludes shortcuts, also after extension. Integration by parts gives $-2\int[(e^{-w})']^2$, no boundary term, and smooth compactly supported integrand. This proves strict total negativity, not completeness of the chart.

The scaled-graph bound maximizes $e^{-z_g}z_g^2(z_g-1)^2$ at $z_g=(5+\sqrt{17})/2$; exceeding it yields a timelike face and noncompact diamond. At optimum the cap gives containment, not equality, by connectedness and openness. For arbitrary cuts, interpolation of causal paths between **linked** endpoints is open by compact image and closed by compact intrinsic diamond; hence the forbidden curtain bounds the connected fibre. Deleting closed causal shadows realizes the cost envelope; the central width $1.951676$ is not a length. In the full exponential continuation $e^{2w}\ge1$ gives null completeness. $x(s)$ concavity and conserved momenta bound all timelike velocities on finite proper intervals, so broken timelike chains exclude a proper connected smooth extension. At $C=0$, $1<A<2$, the cubic in $P/(2UA)$ is decreasing from $-1$. Thus $P(1+\omega p_s)^2+QL\omega^2<0$ at small $\omega>0$ on each active slice. The matched-end extension test needs both translations: $\Pi<0$ cannot rise while $v_\perp>0$, a first zero would require $\dot v_\perp>0$, and the positive Riccati barrier bounds transverse distance only. No general inextendibility theorem for different witnesses.

**v5E1, v6E2, R24v6M1/P1/E1/E3–4.** The tilted map has Jacobian $r_c$; inversion of the three-coordinate projection is a scaled spacelike reflection on tangent cones. Bounded clock excludes both the limiting null projection and the limiting slope. The quadratic $Q_c$ along a whole line forces zero $y$ slope then zero linear term, leaving exactly the fixed-label lines. Through intersecting changing-$s$ lines the linked-diamond argument in both orders forces equal supporting planes on the excluded curtain and hence equal velocities. A vertical line would force a forbidden wedge instead. One complete direction per event, not an open set of directions. The recuts lose central vertical affine endpoints, extend smoothly and cannot be timelike complete by the chain argument. Mirror cut: same reasoning with $\cosh x<2$; bounded periodic continuation is causally complete (null and timelike), smoothly inextendible and loses residual NEC at $\theta_m=\pi/2$ **inside** the support. No transfer of these widths or signs to another profile.

**R3, S02.2, S10.1, v4C1/P1, v7C1/P1/E3/E5.** All four exponential ratios approach one by $r\sim-6F$, on the transverse tail surviving both recuts; stretching the mode away from unit rate makes the linear residual indefinite. $u=0$ is null; $u=(s-1)/2$ gives the timelike exit and the logarithmic coefficient $-1/(2\dot s_*)$. Fixed-order absolute estimates instead use the integrated connection along future causal paths with bounded initial rapidity. The tilted envelope $e^x\le e^{11/16-8|u|}$ controls the long tail. Arbitrary rectangles give a null rotation, with $m\operatorname{Ric}$ on the transported normalized $s$ vector equal to $U(4A-2Cn^2(\Delta u\,\Delta A)^2)$ at the crest. No causal loop is involved. On the sharp shadow cut $u=-1/8,x=X_c-\log2$ is accessible since $(\log2)^2>1/4$; the fourth-order pole dominates, on distinct starting events.

For softened cuts the early test $u=1,x=\underline B_c-1$ has unit squared clearance versus budget $2h_c$; the raw ceiling is unsafe. Reflect both null variables at the other end. The $ss$ slot first forces $F=O(h_c^4)$ and then all-$s$ derivatives force $F=O(h_c^{2j+4})$ since log-slope derivatives lose a pole and connection terms carry another bump. Conversely $|u|\lesssim(1+x_-)^2h_c^{-3}$ from the two comparison sources plus the outward minimum gives the integrable $du$ weight $(1+|u|)^{-4/3}$ for $F/\varepsilon$ and $(Fh_c^{-2}/\varepsilon)^2$. The normalized $u$ matrix cancels $w_s$; Cauchy–Schwarz handles transverse velocity. At the optimal cost $h_*\sim2\delta_c'/3$, $H_c(\delta_c')^3\to27/32$ where the product uses $H_c$ evaluated at $-1+\delta_c'$. Moving inward one unit from $X_c\sqrt{H_D/H_c}$ saves order $(\delta_c')^{-2}$; linked diamonds thus enforce the leading loss $4(2j+4)h_*\log(1/h_*)$. The monotone logarithmic prescription attains the leading coefficient, not exact widths. The square-root softening works at every fixed order. None of this closes the unrestricted simultaneous small-and-slow problem.

**v3C2/E1, v4P2, v5P1/E4, v6P1/E4, R24v4E1.** In §7.5 the affine Hessian integrates away **only** with the boundary condition; the finite ratio uses $\mathcal K=\langle r-Dr/A\rangle$, not six. The weighted bracket is below six after multiplying by six at $d=1$, above at $31/9$. The pointwise linear contraction changes sign with $1-2\omega^2$ for nonzero split; at zero split use the integral. The field kernel at $q_{\rm sh}/d=-9/31$ exceeds $13/93$ after stripping $2dU$ when $B<1/3$, ensured by the first-crossing test. Equality at $31/6$ leaves the positive cubic $35/6$ times the bump integral; just below, monotonicity and positive covariance give one offset zero. Compensating the $+12$ switch removes it. The shifts are $-1-q_{\rm sh}-3/\mathcal K$, about $-2.68\,10^{-5},1.53\,10^{-4}$. Tilt uses $p_s+v_c$ and incident factor $1+v_c^2$; central events differ by $.2808$ in $u$. Opposite signs hold strictly between the two roots near $\pm7.12\,10^{-8}$; no tilt zero count. Euler-preserving increments $80-5k_D$ give the six counts in my appendix; removing $n\ge2$ costs at least $570n/11>55$. This is assignment sensitivity, not uncertainty in the field. The paper's order-eight estimate is consistent with positive weights and degree-seven exactness; my separate computation below does not execute its grid.

**S02d/d.1/.7, R11-S02d.1, v3P3, v3C1, v4C3, R24v3E2/E6.** At the exponential boundary the cubic signs require $5/24\le\tau_3\le11/96$, impossible only for that cancellation. The mirror kernel is distinct. The extra $6\,d^2\mathscr X[\mathcal J',\mathcal J_2]$ and containment in the larger jet ball are essential: [16, lines 109–114] cannot use unit containment with $-3000$ quadratic slot. [25, lines 64–75] doubles the cutoff argument versus the export. A boost does not change the aperture. No endorsement of the old general decimal constants.

**v4C2/E1, v5C2/C3/P2, v7P2/E2, R24v4E3.** The two wave equations follow from $(\partial_x^2+\hat a)(xk_J)=2h_J$ and cancellation of the $u$ powers. The $su$ representative adds the $yy$ slot. The $ss$ lower bound $1/32$ and $uu=32(L_J^2+1)$ imply unit determinant margin after the shift. On the divided zero-amplitude axis the $C_x$ derivative is $2J_J(dx^2-\eta)$, not an increase of physical $xx$; gap increases by $J_J$. Use final $C_x$ before bounding the deformed jets. The displacement derivative costs $M_*/\rho_J^2$ per variable and the tail $2M_*t_J/\rho_J^3$. In the sharper bound the three flat slots cost $6,9,15$; tracing directly gives $2322e^2$, hence $13+4002e^2<30000$. Only one slot per row can double. The allowance enumeration includes the extra box displacement (55 triples, excluding five $s$ derivatives); $B_*=5.6\,10^{10}$ with $\tau'=1/[6(48+2C_u)]$ suffices. The dilation chooses the domain; only the reciprocal null map is isometric. $f'$ odd cannot cancel the even correction. The sheet remains complete and achronal, not the chart.

For $a=b=N_su_P$, $\Delta a=0$, $\mathcal F_q=1$; $(X_0,\varepsilon)=(10^{-47},10^{-65}),(10^{-33},10^{-45})$ give sufficient $\mathcal F>1-1.28\,10^{-46},1-10^{-32}$, not measured minima. $\delta_J\sqrt m\ge\ell_P$ needs about $1.96\,10^{97},1.96\,10^{69}$ scalars; the $s=-1/2$ samples are $-3.63\,10^{33}/N_s,-3.63\,10^{25}/N_s$ in Planck units. No uniform-in-aperture derivative estimate follows. For the separate historical $(-1,-1/2,6,3000,1)$ the metric row is $-2\zeta_J^4+18j_2-125j_1^2$; the shifted potential starts at $\zeta_J^4+82j_1^2-.96\ge.04$. My Bernstein floors are $1,23643,569$. At $d_h=5\,10^{-8}$ the representative operator loss is $3(130000)d_h=.0195$, metric loss $[42(3520)+48000]d_h=.009792$. With the $.005$ per-slot remainder the matrix and potential retain $.0155,.005458$ respectively; the trace-reversed test is below $-94$. The sufficient $10^{-60}$ amplitude gives $\mathcal F>1-7\,10^{-42}$. No independent material realization for either family.

**v6P2/E1/E3, v7E1.** The finite scalar example has $r_s<0<r_u$ in its central bracket by the stated derivative errors. The general central square starts at $-72Kt_0^2$. At $K=0$ the cubic in $r_u$ is $24C_0(A_0D_0+16C_0+1)$; for $A_0=-1,C_0=32,D_0=513$ the absent quartic in $F_J^2$ gives the root correction $127.875t_0^3$ and $-594816t_0^5$ in $r_u$. The tuning $513-774.5t_0^2+O(t_0^4)$ is real; $r_{su}/t_0^2\to48C_0$ still defeats the first bound locally. At the zero the Hessian contractions above are higher order and $m^2\Box_gR/t_0^2\to6A_0(D_0+2K)$, including $-3078$ at tuning. The stronger §3 result does not assert non-nullity on the axis itself.

**v4P3, v6E5, R24v7E1.** Off crest $2(3\hat a-\hat b)D_b'D_b^3$ changes tail sign via the fifth power; at resonance use slope $-6\hat a D_b'D_b$. At the crest $D_b'=0$, and $E_b=-8\hat a D_b,J_b=-2D_b$ give the quartic ratio $(E_b^2-J_b)/D_b^2=64-2/(C_ut_0^2)<0$ under the recipe, not at arbitrary amplitude. At resonance $K^2=25/9$ dominates $6C_u C_x t_0^2\le6/256^2$ in the negative constant. Both crest tails therefore fail, not always in $uu$. Gaussian ends have finite null affine cost and scalar blow-up. The timelike slope comparison gives remaining displacement at most $p_b^*(u_0)/(2\sigma_bu_0)<1/4$ and finite proper time. The ambient continuation is globally hyperbolic but incomplete; no regular endpoints there, not a proof of overall maximality.

**v4E2, v5C1/P3/E2/E3, R24v5E1/E5.** For $b=0,c<3$ divide by positive $\mathcal F$, integrate the logarithmic square with cutoff cost tending to zero. For $a=0$ the $m$ tests vanish; use $|b|$ instead. In §7.6.2 positive-sign real gaps have factors $\ge1-2c$; type IV resonance cannot meet that branch below $1/2$. One real-spectrum point matters. Positive IV has residual NEC/WEC, DEC requires both screen tests (example $1.513<1.6458<3.133$), SEC uses $3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2$; both plane null signs occur for $G,T^Q$. Negative IV fails all residual tests. For negative sign a bad gap requires $4c\ge3+2h_E$, WEC adds $u_E\ge6$; endpoint saturation on an open violating set forces a parallel timelike eigenfield by Codazzi, incompatible with its Ricci eigenvalue. DEC requires $-4x_E\ge12$ for a bad gap, and the repeated-root derivative test excludes adverse dust below three. At $c=3$, $P_E(-3)=0,P_E'(-3)=-1$ reverse the dust; the integral is $-16/3$. Negative fifth power or bounded logarithmic radial speed at zero cyclic momentum yields all-affine completeness. Broken null segments preclude a regular extension. A timelike-boundary diamond excludes a GH cut retaining a complete changing-$s$ chord. Not a small-cap example. Everywhere-IV existence and other large-cap GH witnesses remain open.

## 5. Primary-source limits and release gates

**S02b/.3, S11b.1–3, S10.9, v8E1.** I opened the following primary passages, not just abstracts. Links use the numbering of v9.

* [1](https://arxiv.org/pdf/0705.3193), (1), Condition 1, versus [13](https://arxiv.org/pdf/2003.01815), (83) and following paragraph: strict printed sign versus nonnegative, absolute convergence; [4](https://arxiv.org/pdf/1002.4689) (22) requires a state plus classical source. [3](https://arxiv.org/pdf/0910.5925) (28)–(35), (37)–(39) has mixed weight $-4$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta=1/(2880\pi^2)$. Dropping the affine derivative in (33) is not pointwise. Their Gaussian leaves a nonzero quartic in the linear operator and opposite second-derivative signs. [17](https://arxiv.org/pdf/0806.0803) (1)–(3), Lemmas 2.1–2.4 transport the conformal wave, causal propagator and microlocal condition with weights one and three on the causally compatible image, not a renormalized Maxwell stress.
* [9](https://arxiv.org/pdf/hep-th/0010232v4) (2.2), n. 2, (2.3)–(2.11) give Euclidean positive-sphere sign, negative Euler contribution and both reported vector weights. (2.27)–(2.28) continue the equator to closed de Sitter, not the lens. [8](https://arxiv.org/pdf/hep-th/0307187) (12)–(15) uses its own trace variation $+12\alpha$; [2](https://arxiv.org/pdf/gr-qc/9602052) (2.8)–(2.9) prints the tensor of §2 with finite freedom. Its §I.C (1.10)–(1.12), Table I compare incoming perturbations with long wavelengths and transverse smearing, not this exact unsmeared statement.
* [10](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, §§V–VI, [14](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), p. 3314 (26)–(29), [15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), p. 1958 (33)–(38): perturbative constraints remove extra branches at retained order, not a stability proof; closed vacuum shifts an existing cosmological constant. Scanned equations have imperfect extraction; I relied on their accompanying discussion, not a sign transcribed from OCR. [11](https://arxiv.org/pdf/gr-qc/9211002) §3.1 (3.6)–(3.11) substitutes radiation evolution through first order, dividing away from turns. [12](https://arxiv.org/pdf/0708.0411) (3), (5)–(10) uses opposite fluid signature and effective FLRW focusing, not residual conditions. Here moving the first term left still leaves the Euler term. The geometric homogeneous trace mass squared is $+1/m$ at negative $a$, $-1/m$ at positive $a$; treating curvature corrections perturbatively about flat vacuum removes that linear mode, unlike keeping a leading independent square term. Neither sign is a measured quantum mass.
* [5](https://arxiv.org/pdf/2106.09037) (2.3), (3.1), Theorems 1–2 concern null convergence, zero-null-curvature base and completeness/boundedness hypotheses: the cut base is incomplete, full exponential bounded below only. [6](https://arxiv.org/pdf/1507.00297) §II.A–C (3)–(5), Theorem 1 uses a parallel-generated isolated tube, null convergence, adapted bounds and minimally coupled Hadamard field, excluding uniform negative convergence there. The tilted lines are not that transport and the axis violates convergence. [30](https://arxiv.org/pdf/1702.05915) §2.1 (2.9),(2.11),(2.16),(2.18) gives contravariant normal forms, requiring one lowering for the mixed polynomial. [31](https://arxiv.org/pdf/0812.4944) §4 (33)–(35) permits linear Siklos profile $-4r_E$ at $2\lambda_{\rm Siklos}^2=1$; [33](https://arxiv.org/pdf/gr-qc/0404068) §2 (8),(11) gives the flat tilt at zero profile with $(r_c,-v_c,s/(2r_c))$. These are coordinate correspondences, not source transfers.
* [48](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf), provisional v1.2.0 pp. 1–5 (1)–(7),(13),(20),(A1): fixed large-$N$ product, one observer-field bound, null-only exponent, finite opposite direction in one family and torus in the other. $2(f_W''/f_W)du^2$ is trace-free and square-zero, so the entire local model vanishes. The boundary term $f_W f_W'$ vanishes and the integrated square is negative; this is precisely a **failed** residual test in our split. No independent validation of states, priority, or specialist applicability.
* **v3P4, S11a/.1 open.** My direct PDF requests for [7], [18]–[20] returned 401 and the [21] DOI returned HTML, not verified full equations. Brown–Cassidy, Fischetti–Hartle–Hu, Anderson I/II and Starobinsky remain unchecked; require accessible originals before overlap or priority conclusions.

**R1, R11c, v3P5, S10.4, S12b — partial only.** I retrieved all nine files each at the immutable [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) paths. All 18 SHA-256 values match the original exports; both seven-input checksum sets and receipt maps match. In order Challenge, src/Main, receipts:

~~~text
full
7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242
af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907
449f6d8569918a32f5aa4255d67490e2fa48e3bf3acde2108951f72e7e62b333
mirror
080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5
b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b
c021c805e6abe0c56852969e7f8e6f2fc851e28f6c33f8dcdd6c853ba182fbbd
~~~

Through line 260 all four source prefixes agree. Challenge 19–64 matches the derivative order and signs; 104–134 uses differentiable complete affine curves, nonzero tangents, timelike exclusion on compact intervals and total contraction. Lines 158–221 demand Lorentz congruence, negative inverse time entry, smooth conserved symmetric total and residual, positive conformal pullback (no onto condition), all 16 components and all null directions; integrability precedes the sign. Lines 228–260 test nonzero **real** eigenpairs and both endpoint implications for locally absolutely continuous curves with strict time increase a.e. Lines 271–273 are per-triple negations, not a uniform witness; the Challenge placeholder is not the proof. Full Main 4509–4572 and mirror 4435–end instantiate opposite sectors, rescale, and supply integrability separately. Mirror Main 2126–34, 2622, 2952–59 impose an angular inequality, single cutoff and hyperbolic chart; no explicit numerical radius in the root. FRW auxiliaries impose no extra hypotheses.

Lean v4.35.0; both manifests agree on all resolved revisions:

~~~text
mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop 4a174c490d8707121c4a9290800489f105d85e07
Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8
~~~

Mathlib inputRev is the tag, not the full hash requested by Lake; resolved rev matches the recorded export HEAD. Keep the warning and pins. Comparator selects only MasterConjecture.wgh_full or MasterConjecture.wgh_mirror respectively, nanoda enabled, permitted axioms propext, Classical.choice, Quot.sound. Plain/paranoid 139/140 and 374/376 record accepted/0 with nanoda and lean-default; paranoid also leanchecker-paranoid, lean4lean, con-leche and con-ron. These are **internal-only unsigned records**, not independent execution. Historical checker builds, caches, raw logs and intermediate attempts are missing; not replayable as those historical environments. Require independent clean comparison on both projects in both modes with observed dependency heads, checker identities, outputs and exits. No Lean job run; no formal promotion of any §7 refinement.

**v7E4, v8E2, S12a, S10.5.** Recorded full finishes Dec 12 04:21/04:27 UTC before v1 and statement backfill, then intermediate v2; mirror Dec 13 05:59/06:07 before export. I rehashed both historical Challenge paths and the eight public manuscripts at the ordered immutable links of §8, obtaining prefixes 07679616 → 26d03a1e → e71d079a → 9ec42c65 → ba5c5f3b → 4b04cd0f → 852acfa7 → 9cdd61fd. The listed v8 parent still gives v7. Public v7 reports 12/13 and v8 report 14 match the above hashes. Byte checks do not authenticate timestamps or pre-export chronology. V8 physics is missing, not supplied retroactively by v9. Recheck immutable v9 and role files after publication. This report supplies one independent role only.

**v3C3/C4, S08e/.8, S10e/.8, S12b.** Numbered references and indexed notation adequate. §8.1 separates the reported transverse procedure (CPython 3.12.3, SymPy 1.14.0, assertions) from the proposed two-null jet procedure. The transverse divergence check alone is not conservation. The latter uses polynomial jets at the origin, not off-axis remainder control. I read but did not execute either listing; the independent reduction above and tests below are not Lean or clean replay.

**R6** not applicable: no hemisphere. **R7, S08d/.3, S10a/.2** retain this as technical support to R24 for transverse factorization and cuts, distinct from R23's homogeneous classification; pin moving comparison paths (R24v8E4–6), no sibling approval. **R9, S10c/.3/.10** local mathematical physics, not propulsion or a reproducible discovery-pipeline claim. **R8, S12c open**: require a human QFT-on-curved-spacetime specialist on state, finite subtraction, fluctuations, applicability, dynamics, order reduction and prior art. Hold external release independently of the mathematical verdict.

## Appendix. Independent runnable calculation

Command: save only the block as check.mjs and run **bun check.mjs** (Bun 1.5.0; I evaluated this source in an isolated JS function in Bun). No imports, manuscript code or files. The field is prime order 1000003, products reduced pairwise, ordinary derivatives not factorial coefficients after conversion. The mirror probes include nonphysical angles for identities only. The two-null check polarizes all seven envelope jets over six parameter tuples, not all parameters. For the eliminants, five offset values determine the quartic and 35 amplitude values suffice since $4\cdot4+3\cdot6=34$ bounds the wave determinant degree. Output triples are orders of $E_w,E_s,\Delta_0$ at $s=1/4,-2/7,3/5$; the stationary slice is tested separately. The final residue 333336 represents $5/3$. These are exact modular cross-checks, **not** real positivity or general identities by sampling. Bernstein uses integer arithmetic with common denominators. Mirror outputs are the divided tail bound and leading deficit and contraction; ordinary floating-point sharp integrals use the unintegrated Ricci form and open midpoints. Scalar outputs are species scales and incident samples times $N_s$.

The independent tilt sums are printed in units $10^{-45}$, in order assigned sum then slope. For a separate truncation estimate the integrands extend smoothly and periodically across the flat endpoints. The §7.5 half-distance complex disc gives modulus $\le.001\delta_c^{-4}e^{-2/(3\delta_c)}$ for either (use $|F|\le.001e^{-1/(3\delta_c)}$, $|p_s+v|\le9/\delta_c^2$). Cauchy at order 12 gives sup derivative $\le.001\,2^{12}12!(24/2.7)^{16}$. Integrate by parts twelve times in each period-two Fourier coefficient; summing nonzero multiples of 8192 with $\sum n^{-12}<2$ gives the last printed **quadrature** bound. Omitted real nodes $y_f>100$ are negligible by the same real bump decay. On retained nodes the exponential argument divided by 256 is below $.4$, degree-40 truncation below $.4^{41}/41!$, and even $100$ grid units amplified by $300$ costs less than $10^{-40}$. Nodes are dyadic and $s^2$ exact on this grid; $y_f$ truncation is below one unit. With $|p_s+v|<21000$, even $10^{-37}$ errors in the smooth bounded factors and $10^{-36}$ in the slope cost below $10^{-27}$ in the final integrand (differentiate $-4UA^2(p_s+v)^2/(1+v^2)$ using $|A|<.002$). The integer thresholds therefore have ample separation from a tie. No claim of formal interval certification of printed digits.

~~~js
// Standalone ES2022; no file or network input. Exact spot checks in F_1000003.
const p=1000003, r=x=>(x%p+p)%p, mul=(...a)=>a.reduce((x,y)=>r(x*r(y)),1);
function inv(a){if(!r(a))throw Error('zero');let b=1;for(let i=p-2;i;i>>=1,a=mul(a,a))if(i&1)b=mul(a,b);return b}
const frac=(a,b)=>mul(a,inv(b)), eq=(a,b)=>{if(r(a-b)) throw Error([a,b])};
const seq=(n,f)=>Array.from({length:n},(_,i)=>f(i)), sum=(n,f)=>seq(n,f).reduce((x,y)=>r(x+y),0);
const choose=(n,i)=>i<0||i>n?0:i===0?1:choose(n-1,i-1)*n/i;
// Derivatives at a point of a function in s,u,x; tensor indices 0,1,2,3.
const d=(f,...idx)=>idx.includes(3)?0:f(...seq(3,j=>idx.filter(i=>i===j).length));
const pair=[1,0,2,3], sign=[-1,-1,1,1], flat=(i,j)=>pair[i]===j?sign[i]:0;
const dot=(f,h)=>sum(4,i=>mul(sign[i],f(i),h(pair[i])));
const tr=f=>sum(4,i=>sign[i]*f(i,pair[i]));
// [eps^2] from covariant Ricci and scalar Hessian. Use box v=-a v.
function stress(v,z,a,b){
  const V=(...ii)=>d(v,...ii), Z=(...ii)=>d(z,...ii), S=(I,J)=>dot(k=>V(k,...I),k=>V(k,...J));
  const R1=(i,j)=>r(-2*V(i,j)+a*flat(i,j)*V());
  const R2=(i,j)=>r(-2*Z(i,j)+2*mul(V(i),V(j))-flat(i,j)*(tr((l,n)=>Z(l,n))+2*S([],[])));
  const h=(i,j)=>mul(-6,tr((k,l)=>Z(i,j,k,l))+2*S([i],[j])+2*S([],[i,j])+
    4*a*(mul(V(),V(i,j))+V(i)*V(j))+2*a*V(i)*V(j)-a*flat(i,j)*S([],[]));
  const q=(i,j)=>dot(k=>R1(i,k),k=>R1(k,j)), t=tr(R1), t2=tr(R2), H=tr(h), Q=tr(q);
  return (i,j)=>r(R2(i,j)-frac(flat(i,j)*t2,2)+mul(a,inv(6),2*h(i,j)-2*t*R1(i,j)+flat(i,j)*(frac(t*t,2)-2*H))+
    mul(b,q(i,j)-frac(2*t*R1(i,j),3)+flat(i,j)*(frac(t*t,4)-frac(Q,2))));
}
for(let j=0;j<8;j++){
  const c=frac(1-j*j,1+j*j), q=frac(2*j,1+j*j);
  for(let [P,L] of [[1,0],[0,1],[3,-7]]){
    const m=k=>[1,k*P,k*L+(k*P)**2,3*k*k*P*L+(k*P)**3,3*(k*L)**2+6*k**3*L*P*P+(k*P)**4];
    const v=(n,h,l)=>h?0:mul(m(1)[n],[c,-q,-c,q][l%4]);
    const z=(n,h,l)=>h?0:mul(-1,m(2)[n],(l?0:frac(29,8))+frac(2**l*[c*c-q*q,-2*c*q,q*q-c*c,2*c*q][l%4],4));
    const X=stress(v,z,1,-2), T=r(-9+18*q*q);
    eq(X(3,3),T);eq(X(0,1),-T);eq(X(2,2),-3);
    eq(X(0,0),mul(1+18*q*q,P,P)+mul(14*q*q-inv(2),L));eq(X(2,0),mul(18,c,q,P));
  }
}
console.log('mirror: 24 full-row probes OK');
function jets(a,K,C,D,u,F,old){
  const vv=(n,h,l)=>{if(l%2||h>1)return 0;let H=(-a)**(l/2);return r((h?0:mul(F[n+1],H+frac(K*l*a*H,2)))-frac(mul(K,h?1:u,F[n],H),2))};
  const prod=(n,i=0,j=0)=>sum(n+1,k=>mul(choose(n,k),F[i+k],F[j+n-k]));
  const P=n=>mul(-C,prod(n)), Q=n=>mul(-D,prod(n)+prod(n,1,1));
  const Z=(n,h,l)=>{
    if(l===2&&!h)return Q(n);if(l||h>2)return 0;if(h===2)return P(n);
    if(h)return r(2*a*P(n+1)+mul(u,P(n)));
    let phi=r(mul(-a,K,prod(n,0,2))-mul(old?frac(7,2):3,prod(n,1,1))-frac(prod(n),old?1:2));
    return r(phi+4*P(n+2)+mul(2,a,u,P(n+1))-a*Q(n)+frac(mul(u,u,P(n)),2));
  };
  return [vv,Z];
}
function interp(ys){ // values on 0,...,n
  let y=ys.slice(), basis=[1], out=y.map(()=>0);
  for(let j=0;j<ys.length;j++){
    basis.forEach((b,i)=>out[i]=r(out[i]+mul(b,y[0])));
    y=y.slice(1).map((a,i)=>r(a-y[i]));
    basis=seq(basis.length+1,i=>frac((basis[i-1]||0)-j*(basis[i]||0),j+1));
  }return out;
}
function res(b,w){ // Sylvester, using ascending coefficient order; restore sign
  const m=b.length-1,n=w.length-1,A=seq(m+n,i=>seq(m+n,j=>i<n?b[j-i]||0:w[j-i+n]||0));
  let det=(-1)**(m*n);
  for(let j=0;j<n+m;j++){
    let k=A.findIndex((row,i)=>i>=j&&row[j]);if(k<0)return 0;
    if(k!==j){[A[j],A[k]]=[A[k],A[j]];det=-det}
    det=mul(det,A[j][j]);let v=inv(A[j][j]);
    for(let i=j+1;i<m+n;i++){let q=mul(A[i][j],v);for(let l=j;l<m+n;l++)A[i][l]=r(A[i][l]-mul(q,A[j][l]))}
  }return det;
}
const rows=[[1,-3,frac(40109,4),10065],[-1,6,3000,1,true],[-1,0,32,513],[1,0,frac(27,128),frac(3,4)],[-1,0,frac(27,128),frac(-3,4)],[1,2,3,24],[-1,frac(5,3),19,70]];
for(let [a,K,C,D,old] of rows){
  let counts=[];
  for(let s of [frac(1,4),frac(-2,7),frac(3,5),0]){
    // Taylor coefficients of g=-2s/(1-s^2)^2 and F'=gF. F(0 here)=1.
    const l=[r(1-mul(s,s)),-2*s,-1], b=seq(5,i=>sum(3,j=>mul(l[j],l[i-j]||0)));
    let G=[],f=[1],fact=1;for(let i=0;i<6;i++){
      G.push(frac(([-2*s,-2][i]||0)-sum(i,j=>mul(G[j],b[i-j]||0)),b[0]));
      f.push(frac(sum(i+1,j=>mul(G[j],f[i-j])),i+1));
    }
    let F=f.map((v,i)=>mul(v,fact*=i||1)),[g,gp]=G;
    const probes=seq(5,u=>jets(a,K,C,D,u,F,old).map(v=>[d(v,0),d(v,1),d(v,0,0),d(v,0,1),d(v,1,1),d(v,2,2),d(v,0,0,1),d(v,0,2,2)]));
    let data=seq(35,t=>{
      const val=probes.map(([v,z],u)=>{
        const [x,y,h,j,k,o,jp,op]=v.map((a,i)=>mul(t,a+t*z[i]));
        let S=mul(-2,x,y),B=r(o-2*j+S), Bs=r(op-2*jp-2*mul(h,y)-2*mul(x,j));
        let W=r(a*(S+mul(t,t,-mul(D,1+g*g)+mul(4,C,g,u)))+2*(2*h*k+2*j*j+o*o)-4*(mul(h,y,y)+2*mul(j,y,x)+mul(k,x,x)));
        return [B,Bs,W];
      });
      let [c,e,w]=seq(3,i=>interp(val.map(y=>y[i])));eq(c.pop(),0);eq(e.pop(),0);
      if(!s)eq(c[2],mul(16,a,C,C,t,t,t,t));
      let disc=r(mul(c[2],c[2],c[1],c[1])-mul(4,c[3],c[1],c[1],c[1])-mul(4,c[2],c[2],c[2],c[0])-mul(27,c[3],c[3],c[0],c[0])+mul(18,...c));
      return [res(c,w),res(c,e),disc];
    });
    if(!s)continue;
    let [w,e,disc]=seq(3,i=>interp(data.map(y=>y[i]))), ord=x=>x.findIndex(Boolean);
    let lead=K?frac(mul(C,C,C,C,g,g,K,K,K,K,K,K,mul(a,K,gp)+mul(3*K*K-a*D+frac(mul(8,a,C),K),g,g)-a*D),4):mul(16,C,C,C,C,C,C,C,C,g,g,g,g,g,g,g);
    if(!lead||ord(e)<0)throw Error('choose another sample');eq(ord(w),K?16:19);eq(w[ord(w)],lead);
    if(K)eq(disc[7],mul(a,C,C,g,K,K,K));else{
      eq(disc[10],mul(4,C,C,C,C,g,g,g,g,128*C-27));
      eq(disc[11],mul(C,C,C,C,g,g,g,mul(C,1344*gp+768*g*g)-mul(216,a,D,1+g*g)));
    }
    if(K)eq(e[12],-frac(mul(C,C,C,C,K,K,K,gp,gp+3*g*g,gp+3*g*g),2));
    else eq(e[ord(disc)+5],mul(2,a,C,C,g,g,g,g,g,disc[ord(disc)]));
    counts.push([ord(w),ord(e),ord(disc)].join('/'));
  }console.log(a,K,[...new Set(counts)].join(','));
}
// Full quadratic tests on free derivatives for all tuples satisfying one of the two recipe identities.
for(let [a,K,C,D,old] of rows){
  if(!old&&K===2) continue; // no recipe needed; this probe checks pole cancellation
  let b=old?frac(-1,2):frac(-2,K+a), h=old?2:1;
  for(let t=0;t<28;t++){
    let F=seq(7,i=>+(t===i));if(t>=7){let j=t-7,i=1;while(j>=i){j-=i;i++} F[i]=F[j]=1}
    let [v,z]=jets(a,K,C,D,0,F,old), X=stress(v,z,a,b), [m,n,l]=F;
    let T=r(-mul(2,D,m*m+n*n)+mul(3,K,m,l)+mul(-7*a+2*b+mul(4*a-2*b,frac(K*K,2)+mul(K+a,K+a)),n,n));
    let ss=mul(2,h,l*l+n*n+m*l), uu=mul(2*C-frac(5*K*K,2),m,m);
    let su=r(mul(5*K+a*K*K,m,l)+mul(2*K+a*K*K-mul(b,K,K+2*a),n,n));
    let xx=r(mul(2,D,m*m+n*n)+mul(4*K+2*a*K*K,m,l)+mul(4,K,K+a,b-a,n,n));
    let target=[[ss,su-T,0,0],[su-T,uu,0,0],[0,0,xx+T,0],[0,0,0,T]];
    target.forEach((row,i)=>row.forEach((u,j)=>eq(X(i,j),u)));
  }
}
console.log('full two-null quadratic: 6 x 28 x 16 OK');
const {exp,E,PI}=Math; let z0=1e-18/E;
console.log('mirror',2*90000*1e9*z0,2*z0,16*12800**2*z0);
for(let d of [1,31/9]){
  const gamma=1/8+d/6;
  function jet(F){let U=exp(-2*F*(1+gamma*F)),A=F*(1+2*gamma*F), B=2*A-F;
    return [U,A,B,6*U*(B+A*A),3*d*U*B]}
  let l=0,h=.002;for(let j=0;j<60;j++){let f=(l+h)/2;
    if(Math.max(...jet(f).slice(3))<=.01)l=f;else h=f}
  let eps=E*l/2,I=0,N=4096;
  for(let j=0;j<N;j++){let s=(j+.5)/N,y=1/(1-s*s),[U,A,B]=jet(eps*exp(-y));
    I+=-2*U*((B-A*A)*(2*s*y*y)**2-2*A*(1+3*s*s)*y**3)/N}
  console.log('sharp',eps,1-jet(l)[3]/3,2*I);
}
for(let X of [1e-47,1e-33]){
  let delta=X/Math.acosh(2), eps=X===1e-47?1e-65:1e-45;
  console.log('scalar',360*PI/delta**2,-8*360*PI*eps/delta**2*(25/16)*(16/9)**3*exp(-4/3));
}
// Periodic trapezoid, 45-place fixed point. All operations below truncate towards zero.
const M=10n**45n, N=8192n, prod=(x,y)=>x*y/M;
function negExp(x){let v=M;for(let j=40n;j>0n;j--)v=M-x*v/(256n*j*M);
  for(let j=0;j<8;j++)v=prod(v,v);return v}
const D0=31n*M/6n-M/10000n, gamma0=M/8n+D0/6n;
for(let v of [0n,12n*M/100n]){
  let A0=0n,L0=0n;
  for(let i=1n;i<N;i++){
    let s=2n*M*i/N-M,y=M*M/(M-prod(s,s));if(y>100n*M)continue;
    let F=negExp(y+184n*M/100n-prod(s,v))/1250n, u=prod(gamma0,F), U=negExp(2n*prod(F,M+u));
    let a=prod(F,M+2n*u), b=prod(F,M+4n*u), a2=prod(a,a), slope=v-2n*prod(s,prod(y,y));
    let W=-4n*prod(prod(U,a2),prod(slope,slope))*M/(M+prod(v,v));
    let H=prod(U,M*(M+8n*u)/(M+2n*u)-b-3n*a2);
    A0+=prod(W,M+2n*prod(M-9n*D0/31n,H));L0+=2n*prod(W,H);
  }
  console.log('tilt',String(2n*A0/N),String(2n*L0/N));
  if(v)console.log('counts',seq(6,j=>Number(1n-BigInt(80-5*j)*D0*L0/(62n*M*A0))).join(','));
}
console.log('trapezoid bound',8*.001*4096*(24/2.7)**16*479001600/(3*8192)**12);
// Exact integer Bernstein floors with n! and 32^n cleared.
function controls(coeff,n){
  let all=[];for(let j=0;j<32;j++)for(let k=0;k<=n;k++){
    let t=0n;
    coeff.forEach((c,i)=>{for(let l=0;l<=Math.min(k,i);l++)
      t+=BigInt(c*choose(i,l)*choose(k,l))*BigInt(j)**BigInt(i-l)*32n**BigInt(n-i)*720n/BigInt(choose(n,l))});
    all.push(t/(720n*32n**BigInt(n)));
  }return Number(all.reduce((a,b)=>a<b?a:b));
}
const conv=(a,b)=>seq(a.length+b.length-1,i=>a.reduce((x,v,k)=>x+v*(b[i-k]||0),0));
const f4=[1,-4,6,-4,1], j2=[-2,0,6], a2=conv(f4,[-2,4,6]).map((x,j)=>40*(x+(conv(j2,j2)[j]||0))-(j===0?1:0));
console.log('Bernstein',controls(a2,6),controls(a2.map((x,j)=>59099*x-100*(conv([11,-48,-36],[11,-48,-36])[j]||0)),6),controls([989,2400,-2760,-80,20],4));
~~~

Observed output:

~~~text
mirror: 24 full-row probes OK
1 -3 16/12/7
-1 6 16/12/7
-1 0 19/15/10
1 0 19/16/11
-1 0 19/16/11
1 2 16/12/7
-1 333336 16/12/7
full two-null quadratic: 6 x 28 x 16 OK
mirror 0.00006621829941085963 7.357588823428848e-19 9.64373882264466e-10
sharp 0.002264616961387896 0.9966666666666667 -0.000004199886232921546
sharp 0.0013142917578198758 0.9980626445091658 -0.0000014152422317904802
scalar 1.9615354216728192e+97 -3.6314433911437195e+33
scalar 1.9615354216728185e+69 -3.6314433911437192e+25
tilt -3765726134808818601550381571025 -52899848224660959753852812828007321736
tilt 3745929793858374118307706071567 -52595820238787179897105943354290484322
counts 93603467,87753251,81903034,76052817,70202601,64352384
trapezoid bound 4.911477509375674e-28
Bernstein 1 23643 569
~~~
