<!-- review: correctness e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322 -->
# A02 · R11 v3 · Independent correctness review

**Role:** correctness agent (GPT-6.3 Astra), not peer review. **Verdict: retain the local-law theorem; revise/hold for submission.** I found no counterexample to §§2–6, the two fixed-family optima or the scalar–dust reconstruction. Do not release on this verdict. Independent replay, historical source checks and human QFT-on-curved-spacetime review are outstanding. A quantitative gap in a *cited hand note* is not a gap in the chart theorem.

## Abstract

I tested the exact, unreduced law on the pinched Cauchy chart, not a state-dependent semiclassical Einstein equation. For $a<0$, $d=b/\lvert a\rvert>3/4$, every $c>0$ permits an integrable negative **total** average on a complete achronal line while the residual obeys NEC. Analytically it even obeys DEC. At $c=.01$, $d=1,31/9$, respectively, I recover sharp fixed-profile amplitudes about $.002264617,.001314292$, coupling infima $.99666667,.99806264$ and normalized integrals $-4.1998862\,10^{-6},-1.4152422\,10^{-6}$ (numerical). Relative derivatives approach one, not zero. The lens is extendible and other null geodesics are incomplete. A **fourfold widening** still works; continuing to the whole ambient space does not. Separately, the journal's finite-reach and shifted-average arguments survive, with respective shifted factors at zero split parameter about $2.9991131,3.0004890$, not a common finite-amplitude floor of three.

## 1. Evidence and notation

I hashed the reviewed [manuscript][22] as UTF-8: `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322`. The [three older reports][23] concern `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7`, not this text or the intermediate `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098`. Report digests in order: `74a801efbeacf2d160477b48be8fac4b521048104e7bef0c3cdc523a578af03e`, `2bbf7634dc1e7efe3ac171bed6705d1776e71e5129bc94d6d508f5734d5f0e46`, `719afd3b51ca585468e58337c0622c1fab108c8a5b4f14d2cb35ec5a6eb26b5f`. I retain the first favorable mathematical opinion **and** the two holds as historical, not transferable.

I used [24] for the original requests and contrary closure claims. New evidence: A02c, mirror submission 380 as reported in [28]; A02d–e, tasks 891 → 914, [16] `02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c`, and [25] `f0622cdad8906807168c0913ce134e4124976b95dc453989506824f22da421eb`. For **journal only** I used [29] `5f8a6eb022cd0f064acd53f4b7a4e877ef34570e734221aa71de57f59dd338eb` (A02f/f.1 and g). A02f.2 and g.1 below were communicated separately during review, not in those bytes. No board assertions, supplied programs or prior verification opinions were used as proofs.

| Symbol | Meaning |
|---|---|
| $a,b;m,d$ | source-law coefficients; $m=\lvert a\rvert$ (length squared), $d=b/m$ (dimensionless) |
| $c,\kappa$ | amplitude cap, relative variation cutoff |
| $h,g,V$ | normalized ambient metric, physical metric $mh$ up to pullback, lens image |
| $s,u,x,y;\lambda,k$ | ambient null and transverse coordinates; §6 affine parameter and tangent |
| $F,f,W,w,U,D$ | $\varepsilon f(s)e^x$, envelope, profile, conformal exponent, $e^{-2w}$, $F\partial_F$ |
| $A,B,B_1,B_2$ | first through fourth $x$ derivatives of $w$ |
| $C,J,N$ | $B-A^2,B+2A^2,B+A^2$ |
| $p,\ell,\xi,L$ | $dx+\xi ds,ds,(\log f)',(\log f)''$ inside the pulse |
| $r,\lambda_{\rm Ric},\mathcal F,Z$ | $mR[g]$, real Ricci eigenvalue, $1-aR/3$, $1-(a+2b)R/3$ |
| $G,T^Q,X$ | Einstein total, prescribed local tensor, residual $G-T^Q$ |
| $Y,P,Q;M_4$ | coefficients of $\eta,p^2,L\ell^2$ in $X$; $B^2-2AB_1+(d+3)A^4$ |
| $\Pi,T_y,q,v,l$ | normalized $UX_{xx},UX_{yy},e^{-w}A,dq/dl$, transverse proper distance for $h$ |
| $I,J_R,K,q_{\rm sh}$ | axis integrals of $G_{kk}$ and $rG_{kk}$, $J_R/I$, split parameter $a_q/m$ |

Unless indicated, derivatives and covariant components below are in normalized ambient coordinates. Powers of one-forms mean tensor squares. I use $K$ only for the shifted ratio, not the §5 recipe constant.

## 2. Full residual and quantitative attack

For constant $m>0$ the connection, covariant Ricci and $G$ are unchanged, both covariant correction tensors divide by $m$, and $R,\lambda_{\rm Ric}$ divide by $m$. The normalized residual is **$G-H^{(1)}/6+dH^{(3)}$**. With the stated curvature sign the Hessian divergence produces $+2R_j{}^i\partial_i R$ in $\operatorname{div}H^{(1)}$; the Schouten Codazzi relation contracts to $(R_j{}^iR_{,i}-RR_{,j})/6$ in $\operatorname{div}H^{(3)}$. Contracted Bianchi alone would not justify the latter in general.

**A different check on the reduction.** Even for arbitrary $w(s,x)$, $R_{xx}=-3B$, $R_{yy}=-J$, $r=-6UN$, $r_x=-6U(B_1-2A^3)$. Mixed Ricci has trace square $U^2(9B^2+3J^2)$ (trace of the square, not the squared trace): the $ss,sx$ extras cannot return through a $u$ derivative. The scalar Hessian has $xx$ entry $r_{xx}-Ar_x$ and trace $U(r_{xx}+2Ar_x)$. Therefore

$$
H^{(1)}_{xx}=-6Ar_x+18U(A^4-B^2),\quad H^{(3)}_{xx}=3UA^4,
\quad \Pi=3U(A^2+UM_4).
$$

Direct subtraction of the $yy$ entry, and on the original profile extraction of the $L\ell^2$ coefficient, give

$$
P=-2C+U[2B_2-4(d+3)A^2B+4M_4],\quad Q=-2A+2U[B_1-2(d-1)AB],\quad Y=\Pi/U-P.
$$

Expanding $D^2N=B_2+2B^2+2AB_1$ recovers §§3.2, 7.1. Differentiating the pressure gives $\Pi_x=-3AUP$ **without dividing by $A$**, including at a stationary point. This checks the otherwise invisible metric piece. Appendix A independently starts at the metric, including an $A=0$ test and non-profile mixed jets.

The linear coefficients vanish; for the midpoint, $P/F^2\to4d-3$, $Q/F^2\to3/2-2d$. On $(1,z^2/2,z,0)$, choose $z=-\xi$ then send $|z|\to\infty$: the first isolates $Q L$ and the second tests $P$. Thus positivity on the axis is insufficient. The third-derivative remainder is at most half each leading margin for the stated $F_0$; $L<0$ is used only inside. All original jets vanish at the edges. For §5, the product rule costs at most $4(2\varepsilon M)^2$ for the square, covered by the recipe. The Cartesian Ricci entries cost $6\delta+10\delta^2\le16\delta$, scalar $24(\delta+\delta^2)\le48\delta$, hence the row bound $64\delta$ even for a defective operator. The actual eigenvalues times $m$ are $-3UB,-UJ$: the extra null block on $p^\perp$ squares to zero. This is not all-frame curvature control.

**First crossings, §7.1.** On $0<F\le1/500$ the largest $\gamma=151/216$ gives $A/F\le1.003$, $B/F\le1.006$, $B_1/F\le1.012$, $DN/F\le1.018$, $J/F<1.011$. Thus $C>0$, $3B>J$, and $D(UY_0)>0$ for $Y_0=B,N,J$ since $DY_0\ge F>2AY_0$. The stated bound on $2dCA^2/F^2$ costs at most $.013943732$; the conservative lower bound on $P/(2UF^2)$ using $.014$ is **$.327556$**, not merely positive. For $Q/(2UF^2)$ the upper bound is $6\gamma-2d<0$. Trace dominates for $d=1$, while $2N/B<2.005$ puts $3dUB$ first at $31/9$. The cubic lower and quadratic upper bounds on $e^{-2W}$ give opposite strict endpoint signs at the two rational brackets (Appendix A).

At $s=u=0$ the full positive interval below $2\varepsilon/e$ occurs. The right endpoint is missing, so equality at that limit is admissible; a larger amplitude necessarily includes a failing interval even if curvature later decreases. $D(UA^2)=2UAC>0$ makes the most negative integral occur there **only at fixed axis, clock, family and graphs**. Lower bounds on sharp/recipe from the left endpoints, $e>2.718$ and $M\ge1$ are $299.50011648,1354.06863976$ (rounded down in the second case). Affine rescaling by a positive factor divides $I$ by it, so there is no unnormalized minimum. The implicit optima and brackets are proved, not sampled; the additional digits, integrals and split thresholds below are not enclosures.

## 3. Causality, domain cuts and actual extensions

The potential sign problem in $H_\rho\rho_s$ is absent where $s<-2$ because $\rho_s=0$ there. Whenever a graph vanishes, the composite denominator stays positive. The graph inequality makes each $u-h_\pm$ nondecreasing on **ambient** future causal curves. The exact difference between the upper estimate on $\eta^{-1}(dT,dT)$ and its value is $A_-A_+((h_-)_x-(h_+)_x)^2\ge0$, with §4's gap reciprocals. Bounded clock on a future tail bounds the increasing $s,\Lambda$ separately. The lower gap stays positive, hence so does the upper gap by the bounded log ratio; reverse gaps in the past. Bounded $u$ and the spatial speed bound by $\dot t$ give convergence. Causal convexity keeps every diamond equal to the corresponding compact Minkowski diamond. A vertical wall $x<\log 2$ alone would instead lose compactness for diamonds meeting its missing edge.

Along the axis $d\lambda=e^{2w}ds$, not $ds$. Thus $G_{kk}d\lambda=2e^{-w}(e^{-w})''ds$ and $I=-2\int((e^{-w})')^2ds<0$ with no boundary term. Every timelike joining curve would strictly change $u$, even in the ambient metric. Bounded $w,u$ on $V$ force a two-sided complete flat null line to have constant $u,x,y$; the two tail limits force $u=0$. Hence exactly the generators with $x<\log2$ survive, two labels $(x,y)$, union dimension three. In contrast $\partial_u$ is affine over a finite interval. Its coordinate width at $s=x=0$ is $.01121461226$ approximately, collapsing as $x\uparrow\log 2$. The segment ending at a missing graph disproves properness of the inclusion map. A chart on $\mathbb R^4$ gives neither null completeness nor inextendibility.

**Independent extension test (R4/S02a).** Replace both graphs by $4h_\pm$. For $t=1-q_+e^x\in(0,1]$, $\rho_x^2/\rho=e^{-1/t}(1-t)^2/(6t^4)\le4^4/(6e^4)<1$; the reflected version has the same bound. Hence $2(4h_+)_s+((4h_+)_x)^2\le4(2H_\sigma+4\rho H_\rho^2)\le0$ and similarly below. The same chart proof works with $|u|\le4$, the same allowed $(s,x)$, same amplitude, residual sign and axis. This is a strictly larger GH isometric extension, **not** a larger transverse range. Even at the optima the caps are not maximal boundaries of admissibility.

On all of Minkowski coordinates, $e^{2w}\ge1$ gives null completeness. For a unit timelike geodesic of $h$, $e^{2w}\dot s$ is nonzero constant, $e^{2w}\dot y$ constant, and $x(s)$ concave. On a finite proper-time interval $s$ is bounded, so the tangent-line upper bound on $x$ bounds $w,A$; integrating $(e^{2w}\dot x)^{\cdot}=-A$ and using normalization bounds all velocities and coordinates. Continuation follows. Broken short timelike segments of either orientation connect a connected same-dimensional smooth extension locally, hence globally; completeness and uniqueness keep them in the image. Thus **this ambient metric**, not the lens, is smoothly inextendible in that class. But at $s=0$, the first $C=0$ has $1<A<2$; substitution in §2 above yields $P=2UA(2A^3-12A^2+15A-6)<0$. Its cubic decreases from $-1$. On $n_\omega=(\omega,1/(2\omega),1,0)$ the null value $P-2Q\omega^2$ is negative for sufficiently small $\omega>0$. This rules out the full formula as an admissible completion, not arbitrary continuations.

## 4. Matter, scales and simultaneous tests

Inside $V$, $\Pi=-3\int_0^F UAP\,dv_F/v_F<0$ with the functions evaluated at $v_F$. Thus $Y<-P$. The reconstruction $d\varphi=\sqrt P\,p$, $\mathcal V=-U(Y+P/2)/m$ works because $\sqrt P/F$ extends smoothly and positively from the right and $Y+P=O(F^3)$. Consequently $\mathcal V=\varphi^2/(2m)+O(\varphi^3)$ with zero slope at zero. The null gradient generator $(U/m)\partial_u$ is affine and divergence free, transports $QL$, and leaves the scalar separately conserved. Since $\partial_x\varphi>0$ inside, its Klein–Gordon equation follows; flat jets kill all edge poles including $QL$. This realizes **only the residual**. The energy sign follows from the scalar density $-UY/m$ dominating pressures $U(Y+P,Y,Y)/m$ and adding positive dust. With $p(v_t)=0$ and $ds(v_t)\to0$ for unit timelike $v_t$, the trace-reversed contraction tends to $-\mathcal V<0$. At some negative total null value $T^Q_{kk}\le G_{kk}<0$, not a tensor-norm comparison.

| Tensor, global tests | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and $T^Q$, each on lens and full ambient | fails | fails | fails | fails |
| $X$ on lens, including fourfold widening | holds | holds | holds | fails |
| reconstructed scalar on lens | holds | holds | holds | fails |
| reconstructed dust on lens | holds | holds | holds | holds |
| $X$ on full ambient | fails | fails | fails | fails |
| separately specified quantum-state stress, either domain | unknown | unknown | unknown | unknown |
| A02c mirror $X$ on lens, **root scope only** | holds | unknown | unknown | unknown |
| A02c mirror $X$ on sufficiently small lens, analytical check §5 | holds | holds | holds | fails |
| A02c mirror $X$ on full ambient, analytical check §5 | fails | fails | fails | fails |
| A02c $G,T^Q$ each, both domains | fails | fails | fails | fails |
| A02d/e proposed $X$ on their lenses | hand claim | unknown | unknown | unknown |
| A02d/e $G,T^Q$ each on the proposed witnesses, conditional on construction | fails | fails | fails | fails |

No global scalar–dust continuation is supplied. A02d/e ambient residual signs are unchecked. NEC failure implies the other failures by a timelike-to-null limit and DEC ⇒ WEC.

With $\ell_P^2=\hbar G_N$, light speed one and Einstein stresses $8\pi G_N$ times physical stresses, tracing gives $a\Box R-bE_4/2$. For real conformal scalars, Dirac fields (two Majorana per Dirac), Maxwell vectors the trace dictionary from [3,8,9] is

$$
(a,b)=\frac{\ell_P^2}{360\pi}(N_s+6N_D+\nu N_v,\ N_s+11N_D+62N_v)+(\Delta a,0).
$$

Here $\nu=-18$ or $+12$ in the respective prescriptions in [9], not an invariant vector prediction. Adding $+\hbar\chi H^{(1)}$ on the physical source side means $\Delta a=-48\pi\ell_P^2\chi$; a convention adding $2\hbar\chi H^{(1)}$ would double this shift. Converting $-18$ to $+12$ at fixed law requires an offset $-30N_v\ell_P^2/(360\pi)$ or gravitational compensation. The unshifted scalar has $a=b>0$, outside the theorem; $\Delta a=-2b$ gives $d=1$, whereas unshifted $-18$ vectors give $31/9$. The respective transverse scales $\sqrt m/\ell_P$ are $.02974\sqrt{N_s},.12616\sqrt{N_v}$, reaching one first at 1131 and 63. At the optima the suprema of $(\ell_P^2|R|,\ell_P^2\max|\lambda_{\rm Ric}|)$ are about $(11.310,5.645)/N_s,(.3652,.1824)/N_v$. A single shifted scalar is not sub-Planckian here. The $R^2$-sector $\inf\mathcal F$ equals $299/300$ or about $.99806264$, respectively, **not attained**; $\min Z=1$ outside. In general $\mathcal F\ge1-c/3$ allows any specified floor below one by shrinking $c$, not a measurement of the full gravitational coupling.

Both $U(Dr/r)^2$ and $U(D^2r+2A Dr)/r$ approach one at $s=u=0$, $x\to-\infty$; so do $\sqrt U Dr/r$ and $U(D^2r-A Dr)/r$. No positive amplitude passes §7.4 jointly for any $0<\kappa<1$, including $.1$; use undivided tests at zeros. Testing on $\sqrt b$ instead multiplies the second-order ratios by $d$. Fixed absolute jet sizes can still be small. The homogeneous trace mode has squared mass $1/m$ since $(\Box_g-1/m)R=(\operatorname{tr}_g X-bE_4/2)/m$; it is geometric, not a quantum particle. At $s=0$ stretching by a fixed positive rate $\nu_x\ne1$ gives leading $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)F$ on $n_\omega$, negative by taking $\omega$ below or above $\nu_x/\sqrt2$ respectively for rates below or above one. This is not a general no-go. Order reduction around linear vacuum discards the cancellation, not just a small correction to this solution.

## 5. Other sectors and an objection to the supporting evidence

At $d=3/4$, simultaneous quadratic signs force $\gamma=1/4$. In §2's alternative formulas, inserting $W=F+F^2/4+\tau_3 F^3+\cdots$ gives cubic coefficients $144\tau_3-30,48\tau_3-11/2$; $5/24>11/96$ rules out the required signs. A real transverse exponential also cannot cancel the linear mode for $a\ge0$. Neither excludes other profiles. For $b=0,c<3$, $X_{kk}=\mathcal F G_{kk}-\mathcal F''$ and the cutoff-square completion in §7.5 costs $O(1/\text{width})$; dominated convergence uses integrability of $G_{kk}$. No GH premise is needed there. $a=0,b\ne0$ is not covered by the rescalings.

**A02c independent check.** Put $d_m=-b/a>3/2$, $\theta=\sigma_{\rm mir}x$, $t_m=\varepsilon f$. Dilation of all four coordinates by $\sigma_{\rm mir}$ puts the mirror metric in units $a$; at fixed phase use $\partial_\theta$ for the transverse derivatives in this paragraph. With $A_m=w_\theta,B_m=w_{\theta\theta}$ the $xx$ reduction with signs reversed gives normalized pressure

$$
\Pi_m=3UA_m^2+3U^2(2A_m\partial_\theta B_m-B_m^2-(3+d_m)A_m^4)
=-3t_m^2+3t_m^3(12\cos\theta-6\cos^3\theta)+O(t_m^4).
$$

Remainders including one angle derivative are uniform by compact periodicity for fixed $d_m$. Thus pressure is negative throughout the active lens for sufficiently small $\varepsilon$. The NEC block in $(ds,d\theta)$ after removal of the $yy$ metric term must be positive semidefinite (test all pairs with nonzero first entry, then continuity). Completing its square gives a spacelike dyad and null dust, or only dust if its transverse diagonal is zero. Negative normal pressure gives the same DEC and boosted SEC failure as above, without assuming a scalar potential. In the ambient continuation at $\theta=\pi/2$, conservation gives $\Pi_m-T_{y,m}=-\partial_\theta\Pi_m/(3A_m)=-12t_m^2+O(t_m^3)<0$, so NEC fails. The bounded periodic ambient profile gives complete null lines but not an admissible extension. The lens pinches at $\cosh x=2$ in the pulse and retains incomplete $u$ lines. Near a pulse edge on its axis $a\Box_gR/R\to-1$ from $R\sim 6t_m\cos\theta/a$ and $u$ independence; at a fixed angle the first invariant ratio tends to $\tan^2\theta$. A small first ratio does not rescue the joint test. Neither the stronger signs nor this limit is a mirror root clause. Negative $b$ does not follow from the positive field counts above.

**A02d/e.** In [16, §§1–2,5] the integrated coefficient is $-6+4\hat b(h_1'(0)^2-1/\hat a)$, $\hat a=a/m,\hat b=b/m$: the transverse Laplacian on the square gives twice the squared slope plus twice $h_1h_1''$. This recovers both strict windows for $\hat b>0$. For example $\hat a=-1,\hat b=.3$, slope 3 gives budget 6 and the printed longitudinal margins $-1.5,3$ have difference $3-2(-1.5)=6$. Setting the mixed coefficient to zero and moving the transverse coefficient strictly positive allows a compact angle window, not a sign on the whole plane. For $\hat b<0$ the other mode satisfies $(1+\hat a\Box_\eta)w_1=0$: the $u$ derivative cancels the inhomogeneous transverse term. The normalizing boost preserves the cone; the separate constant boost $(s,u)\mapsto(\delta_b s,u/\delta_b)$ widens the usable $u$ range before choosing amplitude. Rescaling the envelope alone would not do this. For both modes at a fixed nonzero leading point the linearized scalar gives $m\Box_gR/R\to-1/\hat a$ as amplitude tends to zero, not a parametrically slow family. Appendix A encloses [16, §3.4(c)]'s normalized $ss$ polynomial above $.073$ and at most 16; this does **not** check all the Lipschitz or nonlinear bounds.

**R11v3C1 — open evidence correction, [16, §3.4(e), lines 109–114], not a defect in §§2–6.** A supremum of the third derivative *in jet space* on $\|\widetilde J\|\le1$ does not justify the stated remainder along $\widetilde J(t)=t\mathcal J_1+t^2\mathcal J_2$ just from $t\le1$. The normalized $uu$ entry of $\mathcal J_2$ is $-C_u$ (3000 in their example). Even on a unit ball the third derivative of the composition also involves the second derivative of the tensor map and $\widetilde J''$. Use instead $\tfrac16\sup|\partial_t^3 X[\widetilde J(t)](\tilde n,\tilde n)|$ over the **whole** compact box, unit directions and $0\le t\le1$, with the exact normalized map. This finite constant supports a qualitative small-amplitude step, not the original quantitative justification. Keep [16] explicitly hand-only as §7.5 does; do not promote the full-plane claim based on the audit flags or the calculations here. Scratch programs and a certified remaining-sector proof are not exported/replayable.

## 6. Separate journal attack — not manuscript claims

**A02f/f.1 [29].** In the stipulated fixed coordinates, two translation symmetries and smooth connected transverse interval, the nonmetric entries have indices $ss,sx,xx$. In the mixed divergence with lower index $x$ the extra flux differentiates in $u$; the volume term is $4A\Pi$ and the connection trace term $-A(\Pi+3T_y)$. Thus $\Pi_x=-3A(\Pi-T_y)$; large transverse slope on a null vector gives $\Pi-T_y\ge0$. The formula in §2 converts exactly to

$$
\Pi/3=q^2+v^2-2q\dot v-6q^2v+dq^4,\qquad v=U(B-A^2),\quad \dot v=e^{-3w}(B_1-4AB+2A^3)
$$

(dot denotes $d/dl$). The matched small left tail has $q_0,v_0>0$ and $\Pi_0<0$ by integration from zero there. While $v>0$, $q$ grows and $\Pi$ cannot increase. At a first zero of $v$, $2q\dot v=q^2+dq^4-\Pi/3>0$ contradicts first contact. Consequently $(e^{-w})_x=-q\le-q_0$ gives strict reach $x-x_0<1/A_0$. Moreover $\dot v+3qv>q/2$ implies $d(v+3q^2/2)/dw>1/2$. Since $|r|=6(v+2q^2)$, its increase exceeds $3(w-w_0)$ for $x>x_0$. Integrating the same reciprocal inequality gives the claimed cap bound $(1-e^{-(c-|r_0|)/3})/A_0$; no positive interval if initially at the cap. Only transverse sign is used, not a scalar cap for the first result or null completeness for either.

**A02f.2 (additional, not in [29]).** With $y_T=v/q^2$ the exact equation is
$$
\frac{dy_T}{dw}=\frac1{2q^2}-\frac{\Pi}{6q^4}+\frac d2-3y_T-\frac32y_T^2.
$$
It implies even $y_T\ge\mu=\min\{y_T(x_0),(\sqrt{9+3d}-3)/3\}>0$ by the first-contact argument, stronger than the proposed root $(\sqrt{9+4d}-3)/4$. Since $d(1/q)/dl=-y_T$, $l-l_0<1/(\mu q_0)$ with **no cap**. This bounds transverse proper length, not null affine length. None of these arguments excludes all extensions breaking the symmetries, nor do they apply at an inactive phase or without the matched negative pressure. Compare [17, (6), (12)–(17)]: same static warp curvature signs in (13), but a higher-curvature monotonicity argument with an extra derivative contribution in (16)–(17), not this initial-pressure argument.

**A02g [29].** Twice contracting and converting the measure gives $G_{kk}d\lambda=2\psi\psi''ds$, $\psi=e^{-w}$. One integration by parts gives $J_R=2\int UA(Dr-Ar)\xi^2ds$. Therefore $K$ is the $UA^2\xi^2$-weighted mean of $r-Dr/A$ on $F>0$. There is no ratio at an endpoint. On the original profile strict $P>0$ gives negative pressure along the left-to-right path, sufficient for the preceding first-contact argument even without assuming the other null coefficient. Dividing pressure by $UA^2$ yields
$$
r-Dr/A>3[1+v^2/q^2+(d-4)q^2]\ge3[1-\max(4-d,0)c/12]>0
$$
for $c\le3,d>3/4$. Subtracting $(1+q_{\rm sh})H^{(1)}/6$ in normalized variables gives $I[1+(1+q_{\rm sh})K/3]$ because the affine Hessian integrates to zero. The sign reverses at $-1-3/K$, **not** at $-1$, which only leaves $I$ unchanged. A nonnegative shifted average need not restore pointwise energy: for fixed $q_{\rm sh}\ne0$ the shifted total on $n_\omega$ at $s=0,x\to-\infty$ is $2q_{\rm sh}(1-2\omega^2)F+O(F^2)$, of either sign; at zero the average is negative. Thus this shifted sum fails NEC/WEC/DEC/SEC globally for every fixed split in this regime. The shifted local term does too, with the same leading sign for nonzero split parameter; at zero it is $-dH^{(3)}$, with null value $4dUAB L<0$ on $\partial_s$ at $s=0$. This is algebra, not a state identification.

**R11v3C2 — journal/transfer qualification, A02g.1 (additional, not in [29]).** $r-Dr/A=6U[B_1/A-B-3A^2]$ with $B_1/A=1+6\gamma F/(1+2\gamma F)$. At $d=1$ the bracket is below $1+.75F<e^{2W}$. At $31/9$, throughout $0<F\le.002$ the excess over 1 divided by $F$ is at least $6\gamma/(1+2\gamma/500)-1.006-3(1.003)^2/500=85848617819923/27075500000000>3.17$, whereas $(e^{2W}-1)/F\le2.02$. Hence **$K<6$ and $K>6$**, respectively, strictly for the positive benchmark families. In [27, §3.2, lines 280–290] keep $3+2q_{\rm sh}$ as the *leading* ratio only. At $q_{\rm sh}=0$ the first family disproves an exact finite-amplitude lower bound of three; the second is indeed above three. No such incorrect floor is asserted in [22]. The exact shift test does not transfer to an unrelated cap or imply freedom to change a fixed theory.

## 7. Static formal and provenance audit

**R1/R11c/S12b — public inputs confirmed; historical runs internal only, not independently replayed.** At [26] I checked both public directory and `src` indices against the Git blob identifiers computed from all nine files per project. I also fetched the four raw Challenge/Main texts directly at that revision and compared the bytes; all matched. Rehashing each set of seven inputs agreed with both `SHA256SUMS` and the corresponding receipt map. The statements are specifications with `sorry`; they are **not** the submitted solutions. The first 260 lines agree across all four sources. `src/Statements.lean` imports Mathlib. No Lean, comparator or supplied script was run.

| Project and sole target in `MasterConjecture` | Challenge SHA-256 | Main SHA-256 | Recorded plain / paranoid, both accepted/0 |
|---|---|---|---|
| `anec-wgh-full`, `wgh_full` | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` | 139 / 140 |
| `anec-wgh-mirror`, `wgh_mirror` | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` | 374 / 376 |

Common `leanprover/lean4:v4.35.0`; comparator Challenge → Main, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext` permitted. Records say run-file config and matched sidecar; plain reports nanoda and lean-default, paranoid also leanchecker-paranoid, lean4lean, con-leche and con-ron. Both manifests resolve the following revisions; I checked each public repository's commit metadata at `rev`, not a dependency build:

```text
mathlib          56a005855ea17e0b0958f73ec801ae140b0a1679
plausible        dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph      a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets     df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop            4a174c490d8707121c4a9290800489f105d85e07
Qq               dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries        66e469188fe07963e5cf666c7d4433f45b8131c5
Cli              c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

Lake requests the full Mathlib hash; `inputRev` names `v4.35.0`. The resolved hash matches the recorded export HEAD. Preserve the manifest warning rather than silently updating it. The unsigned export cannot reconstruct original caches, exact checker binaries, raw logs or intermediate attempts. For independent replay require isolation, both modes on both projects, verified checksums, observed dependency revisions, logs and exit codes as distinguished in [26]. Building Main alone is not replay.

**Definition comparison.** Challenge 19–64 fixes indices, contracted curvature, Hessian and both signs; 104–134 requires differentiability/acceleration on all real parameters, nowhere-zero null velocity and no future timelike joining interval. Lines 158–191 and 199–221 require smooth Lorentz signature with timelike time differential, all 16 components, both smooth symmetric conserved stresses, the global conformal representation but **not surjectivity**, every null direction and integrability of the **total** before testing its sign. Lines 228–260 use real generalized eigenpairs with nonzero vectors and both clock-endpoint implications for locally AC causal curves. The negated implication at 271–272 gives one witness per triple. No FRW/radiation restriction, all-ray completeness, state or variation bound.

Full Main 1269, 1780–88, 2079, 2319, 2490–2540, 2592–93, 2929–36, 3427, 3668, 3820, 3951 and 4509–72 align the exponential, sign kernel, graph, clock, axis and contradiction. Mirror Main 1131–43, 2126–35, 2622, 2952–59, 3415, 3646, 3885 and 4435–4520 use the two-sided cosh lens, angular guard $400d_m\sin^2\theta\le(2d_m-3)\cos^2\theta$, $\sigma_{\rm mir}=(2d_m-3)/(6400d_m)$, metric scale $a\sigma_{\rm mir}^2$ and an axis positivity guard. Its hypotheses really are $a>0,b<-3a/2,c>0$. The two final applications use integrability and negativity separately. Neither root checks the analytical extensions of §§4–6 of this report.

**Order, UTC, reconstructed from unsigned receipts and public path histories through [26].** Full #139/#140 finished Dec 12 2026 04:21:19/04:27:10 → [first draft](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) 05:42:53 → [full statement and proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → [second draft](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) 19:14:16. Mirror #374/#376 finished Dec 13 05:59:13/06:07:11 → [mirror statement and proof export](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) 07:27:40. I hashed both historical drafts directly. Public history starts at backfill for each proof pair; it does not independently date a pre-solution lock or publish this reviewed draft at that snapshot.

## 8. Primary comparisons and request dispositions

References [1]–[16] follow the draft's numbering. I inspected the following primary locations, not merely abstracts:

- [1, p. 2, Condition 1](https://arxiv.org/pdf/0705.3193#page=2) asks for **self-consistent semiclassical** achronal ANEC. [4, p. 6, (22) and following paragraph](https://arxiv.org/pdf/1002.4689#page=6) requires a quantum state and classical source on that background. [13, (83) and next paragraphs](https://arxiv.org/pdf/2003.01815#page=27) uses absolute convergence and distinguishes inextendible from achronal inextendible curves. No state theorem follows here.
- [3, pp. 7–8, (28)–(35), (37)–(39), §V](https://arxiv.org/pdf/0910.5925#page=7) has the matching conformal Ricci sign, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ and drops an **integrated** derivative, not a pointwise term. Its Gaussian is prescribed. Differentiating first and setting their $u=y=0$ gives quartic coefficient $4ab_0/r_0^2$ in $(1+a\Box_\eta)\omega$ after factoring the Gaussian. At fixed transverse position where nonzero, the second longitudinal derivative switches sign between $0$ and $r_0$. This falsifies a generic small-amplitude Gaussian shortcut, not [3].
- [2, §I.C (1.10)–(1.12), Table I p. 52, (2.8)–(2.9) p. 10](https://arxiv.org/pdf/gr-qc/9602052) has $B_{ab}=H^{(1)}$ as printed and free coefficients. The positive results use reduced-order perturbations, transverse smearing, long wavelengths and incoming-state restrictions, not the exact unsmeared line. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187#page=5) shifts its trace coefficient by $+12\alpha$ in **its action convention**, not our source parameter. [9, (2.2) n. 2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=6) uses Euclidean positive sphere curvature, minus the Euler density, the two vector choices and an equatorial continuation to closed de Sitter, not this lens.
- [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037#page=4) agrees on null transformation. Theorem 1 needs a connected geodesically complete zero-null-curvature base and bounded exponent. The cut fails completeness, the full exponent is unbounded; Theorem 2's alternative with a lower bound is consistent with **geometric** null convergence failing. [6, §II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297#page=3) assumes null convergence, causally isolated congruence, finite adapted curvature and transverse derivative bounds through third order, a free minimally coupled massless scalar there in a Hadamard state, and excludes uniform negative convergence throughout the tube. Neither geometric sign nor such a tube survives here.
- [10, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from imposing perturbative constraints. [14, p. 3314 (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) uses the retained-order flat-vacuum constraint, not general backgrounds. [15, p. 1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) replaces $\Lambda$ by $\Lambda(1-\gamma\Lambda/3)$ in its perturbative closed calculation, not an inflationary branch at zero. I read all three scanned pages. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002#page=13) substitutes the radiation equations and divides away from a turn. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411#page=2) uses opposite-signature fluid notation and positive-$f'$ effective FLRW focusing. Moving $H^{(1)}$ left here gives $R-aR^2/6$ but leaves $X-bH^{(3)}$ on the right, so those tests do not characterize $X$.
- **Unchecked:** [7, Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18, Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19, Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20, Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401. [21, Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) publisher access blocked; [alternate listing](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) 403. [INSPIRE 147731](https://inspirehep.net/literature/147731), [195125](https://inspirehep.net/literature/195125), [201920](https://inspirehep.net/literature/201920) metadata do not fill the equation gap. No priority judgment.

| ID | Disposition on these bytes |
|---|---|
| R1, R11c | Partial, §7 above. Public source and definition audit pass; clean independent replay, exact historical environment and full pre-export order absent. |
| R2, R11a | Addressed, abstract and §§2,7.1; trace, signs, schemes, physical units and fixed examples checked, not validity of the quantum prescription. |
| R3 | Addressed negatively for this family (§7.4); no general simultaneous theorem. |
| R4, R11b | Proper open **image**, reach, failed ambient sign, width, incomplete rays and sheet addressed. Inextendibility only for the failed full formula; other geometries open. |
| R5, A02-P1 | Residual naming and explicit fields, smooth edges, equations and signs pass (§7.2). Prescribed quantum state, finite-term selection and approximation regime not established. |
| R6 | Not applicable: no round spatial hemisphere. Do not import a sphere result. |
| R7, S10a | Retain as a Track B technical companion, not another homogeneous classification. The transverse kernel and pinched-domain proof are distinct. Keep common coefficient map, flat-first FRW argument elsewhere, and update the historical overlap before transfer. |
| R8 | Open. Human specialist in QFT on curved spacetime required. |
| R9 | Title and abstract separate the local mathematical theorem from propulsion. |
| S02a, b, c, d, d.1; A02-N1 | a: bounds and extensions §3; b: massive mode and order reduction §§4,8; c/N1: both fixed optima and clock §2; d/d.1: threshold and mirror §5, **C1** remains on hand evidence. S02.1–7 map to a/R4, R3, b, a/width, c/N1, R11a–b, d. |
| S10b, c, d, e | Witness scales, coupling, residual vs total and variation clarified. Physics-motivated mathematical theorem, not a replay pipeline; keep stationary trace work separate. Prior Markdown bar defect fixed. **R11v3C3 (minor)**: §2's notation row groups $a,b,m,d$ under “coefficients of dimension length squared”; explicitly label $d$ dimensionless and restrict that wording to $a,b,m$. Keep one template and numbered references. |
| S11a, b | a remains open as itemized; b checked at the exact primary locations above. |
| S12a, b, c | a: this correctness lane supplies its own calculation; require separate physical assessment using the same digest. b: §8.1 read statically, Appendix A independently executed, not a replay. c: itemized here, no automated sign-off. S10.1–10 respectively: R3, S10a, R9/S10c, R1, S12/R8, R2, S10d, S10e, S11, S10c. |

**R11v3C4 (reproducibility detail, §8.1).** The symbolic jet rule lacks a derivative of $L$; this is harmless **here** because the scalar reduces before further differentiation, and the final flux is a transverse function free of $B_2$. The zero-jet cases are polynomial continuations after clearing powers of $U>0$. Do not describe that rule as differentiating arbitrary jets or proving all components of conservation. Record a tested Python/SymPy version and expected silent assertion-success behavior with optimization disabled; `-O` strips the checks. I did not execute the supplied script. Its symbolic check does not cover the graph, pulse edges, or [16]'s $u$-dependent construction.

## Appendix A. Independent runnable calculation

Command: `python3 -` with the block on standard input, Python 3.10+ standard library, normal assertions enabled. These are my own calculations executed in isolated Python eval, not the manuscript's code or a Lean certificate. Three consecutive blocks of work: (i) Taylor coefficients in $(s,x)$ at one point, normalized $a=-1$, metric $e^{2(w-w(0))}\eta/U(0)$, coordinate order $(s,u,x,y)$, no $u,y$ dependence. Differentiating discards at most four Taylor orders before evaluation, so the point results are exact. For four arbitrary profile jets check all 16 entries; break the profile with mixed terms and check entries not bearing $s$ (including both pressures). These are algebra stress tests, **not** four global solutions. (ii) Exact rational bracket checks, then binary floating bisection and Simpson quadrature with $s=\sin u$ (integration variable only), endpoint at $s=1$ zero by flatness. Compare the original affine integrand and the integrated forms separately. (iii) Exact degree-six Bernstein coefficients on 512 equal subintervals of $s^2\in[0,1]$; the Bernstein basis is nonnegative and sums to one. This last bound concerns just [16]'s normalized polynomial.

```python
from fractions import Fraction as R
from math import factorial
from itertools import product
# Bivariate Taylor polynomials through total degree four at s=x=0.
class J(dict):
    def __add__(a,b):
        c=J(a)
        for k,v in b.items(): c[k]=c.get(k,0)+v
        return J((k,v) for k,v in c.items() if v)
    def __mul__(a,b):
        if not isinstance(b,J): return J((k,b*v) for k,v in a.items() if b*v)
        c=J()
        for (i,j),u in a.items():
            for (k,l),v in b.items():
                if i+j+k+l<=4:
                    h=i+k,j+l
                    c[h]=c.get(h,0)+u*v
        return c
    __rmul__=__mul__
    def __sub__(a,b): return a+b*(-1)
    def D(a,i):
        if i not in (0,2): return J()
        return J(((k-(i==0),l-(i==2)),v*(k if i==0 else l))
                 for (k,l),v in a.items() if (k if i==0 else l))
    def V(a): return a.get((0,0),R(0))
O=J({(0,0):R(1)}); s=J({(1,0):R(1)}); x=J({(0,1):R(1)})
I=range(4); partner=(1,0,2,3); sign=(-1,-1,1,1)
def jet(t,coeff):
    y=J()
    for i in range(4,-1,-1): y=y*t+O*R(coeff[i],factorial(i))
    return y
def check(A,B,H,T,U,d,b,L,mix):
    z=x+s*b+s*s*R(L,2)
    w=jet(z,[0,A,B,H,T])+mix*(5*s*x+s*s*x-7*s*x*x*x)
    fac=jet(w*2,[1]*5)*R(1,U)
    inv=jet(w*(-2),[1]*5)*U
    def g(i,j): return fac*sign[i] if partner[i]==j else J()
    def conn(k,i,j):
        h=partner[k]
        return inv*(g(h,j).D(i)+g(h,i).D(j)-g(i,j).D(h))*R(sign[k],2)
    c={(k,i,j):conn(k,i,j) for k,i,j in product(I,repeat=3)}
    def ri(i,j):
        y=J()
        for k in I:
            y=y+c[k,i,j].D(k)-c[k,i,k].D(j)
            for h in I: y=y+c[k,k,h]*c[h,i,j]-c[k,j,h]*c[h,i,k]
        return y
    ric={(i,j):ri(i,j) for i,j in product(I,repeat=2)}
    r=inv*sum((ric[i,partner[i]]*sign[i] for i in I),J())
    rr=r.V(); a={ij:p.V() for ij,p in ric.items()}
    assert rr==-6*U*(B+A*A)
    hess={(i,j):r.D(i).D(j).V()-sum(c[k,i,j].V()*r.D(k).V() for k in I)
          for i,j in a}
    sq={(i,j):U*sum(sign[k]*a[i,k]*a[partner[k],j] for k in I) for i,j in a}
    def tr(m): return U*sum(sign[k]*m[k,partner[k]] for k in I)
    def residual(i,j):
        v=g(i,j).V(); v1=a[i,j]
        t1=2*hess[i,j]+v*(rr*rr/2-2*tr(hess))-2*rr*v1
        t3=sq[i,j]-2*rr*v1/3+v*(rr*rr/4-tr(sq)/2)
        return v1-v*rr/2-t1/6+d*t3
    M=B*B-2*A*H+(d+3)*A**4
    P=2*(A*A-B)+U*(2*T-4*(d+3)*A*A*B+4*M)
    Q=2*U*(H-2*(d-1)*A*B)-2*A
    Y=3*(A*A+U*M)-P
    p=b,0,1,0
    for i,j in a:
        if mix and (i==0 or j==0): continue
        val=Y*sign[i]*(partner[i]==j)+P*p[i]*p[j]+Q*L*(i==j==0)
        assert residual(i,j)==val
    return P,Q,Y,U*(Y+P)
for j,t in enumerate([(0,2,3,-1,2,R(31,9),0,-2),
                      (1,1,2,3,R(1,4),1,-3,1),
                      (-2,7,3,-8,R(1,9),R(4,5),1,0),
                      (1,2,3,5,1,R(31,9),2,-4)]):
    vals=check(*t,0)
    check(*t,1)
    print(j,*map(str,vals))
from math import exp,e,cos,sin,pi,fsum
from fractions import Fraction as R
for d,lo,hi in [(R(1),16662,16663),(R(31,9),9670,9671)]:
    gamma=R(1,8)+d/6
    def jet(z,g):
        a=z*(1+2*g*z); b=z*(1+4*g*z)
        return 2*z*(1+g*z),a,b,max(6*(b+a*a),3*d*b,d*(b+2*a*a))
    for k in (lo,hi):
        t,a,b,m=jet(R(k,10**7),gamma)
        near=m*(1-t+t*t/2)
        assert (near<R(1,100) if k==lo else near-m*t**3/6>R(1,100))
    g=float(gamma);l=lo/1e7;h=hi/1e7
    for _ in range(45):
        z=(l+h)/2; t,a,b,m=jet(z,g)
        if m*exp(-t)>.01:h=z
        else:l=z
    amp=e*z/2
    print(d,*(format(v,'.10g') for v in (z,amp,6*exp(-t)*(b+a*a),
            3*d*exp(-t)*b,1-2*exp(-t)*(b+a*a))))
    # s=sin(u); direct affine Einstein density and two versions of J_R
    def row(i,n):
        u=(pi/2)*i/n; s=sin(u); h=cos(u); j=(1 if i==0 else 2+2*(i%2))*h
        v=h*h; p=-2*s/v**2; L=-2*(1+3*s*s)/v**3
        z=amp*exp(-1/v); t,a,b,_=jet(z,g); U=exp(-t)
        r=-6*U*(b+a*a); dr=-6*U*(z+8*g*z*z-2*a**3)
        G=-2*j*U*((b-a*a)*p*p+a*L)
        return G,r*G,2*j*U*a*(dr-a*r)*p*p,-2*j*U*(a*p)**2
    for n in (384,768):
        vals=zip(*(row(i,n) for i in range(n)))
        I,JR,J2,I2=[pi*fsum(x)/(3*n) for x in vals]
        K=JR/I
        assert abs(I-I2)<1e-16 and abs(K-J2/I2)<1e-10
        print(n,*(format(v,'.10g') for v in (I,K,1+K/3,-1-3/K)))
from fractions import Fraction as R
from math import comb
# f_ss(t), t=s^2, in the power basis
coef=[2,12,-46,8,54,-20,6]
def bern(v):
    return [sum(R(v[j]*comb(i,j),comb(6,j)) for j in range(i+1)) for i in range(7)]
def split(z):
    rows=[z]
    while len(z)>1:
        z=[(u+v)/2 for u,v in zip(z,z[1:])]; rows.append(z)
    return [r[0] for r in rows],[r[-1] for r in reversed(rows)]
parts=[bern(coef)]
for _ in range(9): parts=[child for part in parts for child in split(part)]
print(min(map(min,parts)),max(map(max,parts)))
```

Observed output (jet index, $P,Q,Y,\Pi$; then $d,F_*,\varepsilon_*$, scalar and spectral suprema, $\inf\mathcal F$; panel count, $I,K,1+K/3,-1-3/K$; finally polynomial bounds):

```text
0 24 12 0 48
1 -3/2 -1 21/4 15/16
2 -14/15 154/45 803/15 263/45
3 -232/9 -140/9 379/9 49/3
1 0.001666212044 0.002264616961 0.01 0.00499168279 0.9966666667
384 -4.199886233e-06 5.997339333 2.999113111 -1.500221821
768 -4.199886233e-06 5.997339333 2.999113111 -1.500221821
31/9 0.0009670018348 0.001314291758 0.005812066473 0.01 0.9980626445
384 -1.415242232e-06 6.001466938 3.000488979 -1.499877785
768 -1.415242232e-06 6.001466938 3.000488979 -1.499877785
82242213031823/1125899906842624 16
```

## Additional references and evidence key

[16] Wedge, [remaining sectors](../anec/round2/smallrest.md), §§1–3.4, 5–6.  
[17] Liu–Zhao, [higher-derivative wall flow](https://arxiv.org/pdf/1108.5179#page=4), (6), (12)–(17).  
[22] [A02 reviewed text](small-curvature.md).  
[23] Historical reports [1](small-curvature.review.md), [2](small-curvature.review2.md), [3](small-curvature.review3.md).  
[24] [Six-draft requests](../../logs/002-six-draft-review.md), [R ledger](../../logs/003-review-requests.md), [suffixes](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#re-screen-and-request-register), [reconciliation](../../logs/029-draft-and-request-reconciliation.md).  
[25] [05:00 journal, A02d–e and overlap](../../logs/20261228T050002Z.md#curvature-findings).  
[26] Public proof inputs at `ac594619384a5e967345031d24b2ecf6b5ba4809`: [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full), [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror); [full record](../proofs/anec-wgh-full/receipts.json), [mirror record](../proofs/anec-wgh-mirror/receipts.json), [replay scope](../proofs.md).  
[27] [Track B, §3.2](non-frw-anec-counterexamples.md#L280-L290), only the cited ratio comparison.  
[28] [Mirror record crosswalk](../../logs/042-hourly-findings-posts-38723926.md).  
[29] [10:00 journal, transverse continuation and shifted line integral](../../logs/20261228T100002Z.md).

[22]: small-curvature.md
[23]: small-curvature.review.md
