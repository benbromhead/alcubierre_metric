<!-- review: physics 4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d -->
# A02 / R11 · v6 · Independent physical-relevance review

**Role:** physics agent, not peer or specialist review. **Verdict: retain the scoped local-law results; HOLD external submission.** I found no sign reversal invalidating either stated root or the two new analytical comparisons. I do find a stronger failure of the relative test and extreme prescription sensitivity, below. No quantum-source, effective-theory validity or priority inference follows.

## Abstract

I reviewed [v6](small-curvature.md), SHA-256 4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d, independently computed. At cap $.01$ the two fixed exponential optima are about $.002264617,.001314292$ with sector coupling infima $.99666667,.99806264$; one Cartesian Ricci sample is already $-74.87/N_s,-2.414/N_v$ in Planck units. The unshifted positive scalar example at $10^{-65}$ is analytically admissible but has an incident null sample near $-3.63\times10^{33}/N_s$ and even a zero of scalar curvature with spacelike gradient. At $d=31/6-10^{-4}$ the *assigned sum*, not the Einstein total, changes sign with offset or tilt. Its two tilt signals can be zeroed by reallocations of order $7.12\times10^{-8}$ in the dimensionless box coefficient. A complete achronal line through each event does not provide an open set of complete directions or a parallel-transported tube. Absolute finite-order smallness and relative slow variation differ. Public source checks succeeded; historical replay, inaccessible originals and a human QFT review remain open.

## 1. Evidence and conventions

I use v6 section and [reference numbers](small-curvature.md#references) throughout; [36] below is additional. I checked [002](../../logs/002-six-draft-review.md) 4003a69e, [003](../../logs/003-review-requests.md) f7b883ed, [32, closeout lines 221–272](../../logs/20261229T210002Z.md#L221-L272) c841a9ae, [34, lines 189–236, 324–330](../../logs/20261230T060002Z.md#L189-L236) 9cec53d7 and [35, lines 142–150](../../logs/20261230T070002Z.md#L142-L150) d88f7d99 (file SHA-256 prefixes). I matched [report 8](small-curvature.review8.md) 2f8a80b61f6db15591199ef1089816bfa94cc463a058d3692d3ae32c06b02a5d and [report 9](small-curvature.review9.md) cb663bf17ce092cac6b6c3c56c85c056b7f9e092c58c94534d6c6741ae8c89a9 to the v5 review record, not v6. The two further journal ranges in §5 below are **not manuscript claims**. No supplied calculation was executed.

| Symbol | Meaning in this report |
|---|---|
| $a,b$ | Net box and Euler coefficients in the convention $a\Box R-bE_4/2$ |
| $m,d$ | $\lvert a\rvert$, and $b/m$ only when $m>0$ |
| $u_{\rm P},M$ | $\ell_{\rm P}^2/(360\pi)$, and $m/\ell_{\rm P}^2$ for one species in the calculation |
| $q,\Delta a$ | Field box coefficient divided by $m$, and net minus field box coefficient |
| $G,T^Q,S_{\rm res}$ | Einstein total, prescribed net local term, residual $G-T^Q$ |
| $T_q,\mathcal T_q$ | Assigned field, residual plus assigned field |
| $\mathcal F,\mathcal F_q$ | $1-aR/3$, $1-\Delta a R/3$ respectively, not a measured Newton constant |
| $s,u,x,y,v$ | Ambient null and transverse coordinates and tilted $x$ slope |
| $F,\mu,U,r$ | Pulse variable, amplitude at fixed central offset, $e^{-2w}$, normalized scalar $mR$ |
| $I,D_R,E_b$ | Integrals of $G,rG,-dH^{(3)}[h]$ respectively, each contracted with the same tangent in the dimensionless affine clock |
| $c,\kappa$ | Amplitude cap and relative derivative cutoff |

## 2. What source and what measurement?

**Signs and weights.** With $(-+++)$ and the §2 curvature convention, contracting the Hessian terms gives $-6\Box R$ and tracing the algebraic tensor gives $R^2/3-R_{ij}R^{ij}=E_4/2$. Under $g=mh$, covariant Ricci and $G$ stay fixed while $R,H^{(1)},H^{(3)}$ each acquire $1/m$. Therefore the normalized law uses $(a/m,b/m)$, not their negatives. Bianchi and the conformally flat Schouten curl remove the two divergences separately. At a null test the residual is
$$
 [1-(a+2b)R/3]R_{nn}+(a/3)\nabla_n\nabla_nR+b\,\lVert\mathrm{Ric}(n,\cdot)\rVert_g^2,
$$
where the middle term means the Hessian and the last square is indefinite. No integral simplification is valid at a point.

[3, §III (28)–(35)](https://arxiv.org/pdf/0910.5925#page=7) has mixed weight $-4$, thus covariant weight $-2$; its $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma=-2\beta=1/(2880\pi^2)$ and conformal Ricci sign agree. Equation (33) discards a derivative only after projection and integration. In $8\pi G_N$ stress units this gives $(1,1)u_{\rm P}$ per scalar, not $(-1,1)u_{\rm P}$. [9, (2.2), n. 2, (2.3)–(2.11)](https://arxiv.org/pdf/hep-th/0010232#page=6) uses positive sphere curvature, Euclidean signature and **minus** its Euler coefficient. Multiplying its box coefficient by $8\pi\ell_{\rm P}^2$ and Euler magnitude by $16\pi\ell_{\rm P}^2$ gives $(6,11)$ per Dirac (two Majoranas), $(-18,62)$ per point-split/zeta vector or $(12,62)$ per dimensional vector in those units, as reported there. This is a trace comparison, not a Maxwell state transformation.

The inverse-metric variation of $\sqrt{-g}R^2$ per volume is $-H^{(1)}$ modulo boundary terms. With $T=-2\delta S_{\rm matter}/(\sqrt{-g}\,\delta g^{-1})$, the added action $+\hbar\kappa_{\rm act}\int\sqrt{-g}R^2$ contributes $+2\hbar\kappa_{\rm act}H^{(1)}$, i.e. $\Delta a=-96\pi\ell_{\rm P}^2\kappa_{\rm act}$. Compare the printed $B$ and free coefficients in [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) and the trace variation $+12\alpha$ in [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187#page=5); do not import that sign into this Lorentzian source. With net law fixed, changing vector list lowers $\Delta a$ by $30N_vu_{\rm P}$. Then $\mathcal T_q=G+\Delta a H^{(1)}/6$ changes but neither geometry nor residual does. Without compensation the theory changes.

**State and application.** [17, Def. 1.2, §1.1, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803#page=3) supports the $-\Box+R/6$ identity, propagator and microlocal condition for oriented time-oriented conformal embeddings with globally hyperbolic image. First restrict the vacuum to the causally convex flat domain, then rescale there. Weight $-1$ per kernel argument plus volume weight four gives weight three on pulled-back test functions and preserves positivity. This does not select the finite subtraction. The positive scalar comparison in §7.6.1 needs no shift but has no residual matter equations; the §7.2 matter construction with pure scalars needs $\Delta a=-2b$ to reach $d=1$. Identifying the two examples would mix different dynamics. For [3, (37)–(39), §V](https://arxiv.org/pdf/0910.5925#page=8), the transverse Laplacian on the quadratic Gaussian gives quartic coefficient $4ab_0/r_0^2$ after applying $1+a\Box_\eta$ at $u=y=0$; the longitudinal second derivative flips between zero and one radius. Prescribed-background violation is not global residual NEC.

[1, (1), Condition 1](https://arxiv.org/pdf/0705.3193) prints strict positivity and requires self-consistency; [13, (83) and following](https://arxiv.org/pdf/2003.01815#page=28) uses nonnegativity with absolute convergence. [4, (22) and following](https://arxiv.org/pdf/1002.4689) requires an expectation in the same geometry plus classical matter. [2, §I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052#page=52) treats restricted incoming data, order reduction, long wavelengths and transverse smearing, distinguishing pure and mixed orders. None licenses identifying an exact local unsmeared calculation with a counterexample to the quantum conjecture.

**Physical scales.** For the shifted scalar and unshifted negative-box vector, $\sqrt m/\ell_{\rm P}=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$. One Planck length first takes 1131 or 63 species, ten take 113098 or 6284. The active amplitudes are the first crossings of $6U(B+A^2)$ and $3dUB$ respectively: $3B-J=2C>0$ and $D(UY)=U(DY-2AY)>0$ on the §7.1 interval for all three tests. The limiting $F=2\varepsilon/e$ is excluded; every larger amplitude hits a forbidden interval. Since $D(UA^2)=2UAC>0$, this also minimizes the axis integral at fixed normalization. This is a proof mechanism for the specified one-parameter family, not an optimum over cuts. My independent numerical values follow; the curvature columns are Planck units times the respective species count, the last column is **one sample**, not a bound.

| $d$ | $\varepsilon_*$ | $\inf\mathcal F$ | $\sup\lvert R\rvert$ | $\sup\lvert\lambda_{\rm Ric}\rvert$ | $R_{\hat t\hat t}$ at $s=.9,e^x=1.9$ |
|---|---|---|---|---|---|
| 1 | .002264617 | .99666667 | 11.30973 | 5.64546 | −74.8737 |
| $31/9$ | .001314292 | .99806264 | .365183 | .182415 | −2.41421 |

The infima are not attained; $\min Z=1$. The assigned gravity infima are $1-.02/3$ for $q=1$ at the first optimum and $1,\simeq.99677$ for $q=-1,2/3$ at the second. On the incoming flat tail the dimensionless tangent has energy $\sqrt m(1+v^2)/2$, hence the unit-incident integral is $2I/[\sqrt m(1+v^2)]$, not $I/\sqrt m$ or a chart-time integral. Axis results in inverse Planck lengths: $-2.82484\,10^{-4}/\sqrt{N_s},-2.24363\,10^{-5}/\sqrt{N_v}$. Physical stress additionally divides by $8\pi G_N$. In the original mirror coordinates substitute $\sqrt a\,\sigma_{\rm mir}$ for $\sqrt m$, not for the physical angular length $\sqrt a$.

## 3. Contractions, shifts and matter

For a line with flat tangent $(1,v^2/2,v,0)$ put $b_1=p_s+v$. The Hessian along the affine tangent integrates to zero by the flat tails. I used the Ricci **row** rather than the field kernel in the first calculation below. With $A=DW$, $B=D^2W$ the row is
$$
 (-2[Bb_1p_s+AL-A^2p_sb_1]+Jv^2/2,\ J,\ -2Cb_1-Jv,\ 0).
$$
Contract again for Ricci and square with $U\eta^{-1}$ for the algebraic term. Multiplication by $U\,ds$ accounts for both tangent factors and affine measure. This gives $I=-2\int UA^2b_1^2ds$, field $qD_R/3+E_b$, sum $I+(1+q)D_R/3$. Thus $D_R/I$ is **not** identically six (I find 5.9973393 and 6.0014669); $q=0$ fits 18 scalars plus one negative-box vector but not pure scalar matter. The §7.5 lower bound at $q/d=-9/31$ follows from $22/31+1-146/93=13/93$, strict since $B<1/3$; the field stays negative. The sum can be positive even with $\mathcal F_q\ge1$ at $d=7$. At $31/6$ the limiting ratio vanishes but the next coefficient $2(d-9/4)=35/6$ is positive in the **integral**.

At $d=31/6-10^{-4},\varepsilon=.0008$ the derivative of the weighted mean has a positive direct term and nonnegative covariance since both functions increase. The endpoint excesses straddle the required $5.8$–$5.9\times10^{-5}$; uniqueness is analytical, $x\simeq-1.83754$ numerical. At $\mu=10^{-5},.0008$ respectively my sums are $-4.383\,10^{-15},1.606\,10^{-10}$ and assigned fields $-1.447\,10^{-9},-9.264\,10^{-6}$. Switching with compensation gives sums $-4.096\,10^{-10},-2.623\,10^{-6}$; the sign on **every** generator follows from positive $D_R/I$, not these samples. The zeroing shifts $-3\int\mathcal T_{q,kk}/D_R$ are $-2.6752\,10^{-5},1.5303\,10^{-4}$. Here $\mathcal F>.99879$, $\min\mathcal F_q=1$ before switching, $\mathcal F_q>1-2(.00362)/3$ after. Sending the cap to zero in the near-critical sequence changes the net ratio, not just the amplitude.

**R11v6P1 · new sensitivity qualification, not a refutation.** For the tilt comparison $x(0)=-1.84$, $v=0,.12$, I independently enclose the assigned sums in units $10^{-15}/\sqrt m$ within $[-3.76575,-3.76570]$ and $[3.74590,3.74596]$ (Appendix). Direct curvature quadrature indicates zeroing shifts of only $-7.119\,10^{-8},+7.122\,10^{-8}$, or $\delta\kappa_{\rm act}/N_v\simeq-2.504\,10^{-12},+2.506\,10^{-12}$ since $\delta\Delta a=-m\delta q$. These latter decimals are estimates. Thus even a small continuous reallocation can remove the **pairwise contrast**; this is neither an uncertainty estimate nor a claim that one small shift removes all zeros on the sheet. The two lines have different central $u$; a translation aligning them is ambient only.

**Residual realization.** In the strict pulse regime the metric contribution matters. The transverse divergence gives $D[U(H_\eta+P)]=-3UAP$ with zero exterior constant, so $H_\eta<-P$. The positive analytic extension of $P/F^2$ makes $d\varphi=\sqrt P\,p$ integrable with smooth inverse through zero. The potential $-U(H_\eta+P/2)/m=\varphi^2/(2m)+O(\varphi^3)$ restores the isotropic block; physical field and potential divide by $\sqrt{8\pi G_N}$ and $8\pi G_N$ respectively. The remaining $QL\,ds^2$ has nonnegative density constant along the divergence-free null gradient $(U/m)\partial_u$. Separate conservation implies the scalar equation inside since $\partial_x\varphi>0$, and smooth flat edges give it outside. The field is not the massless anomaly species. A unit timelike boost orthogonal to the scalar gradient tending toward $\partial_u$ suppresses the dust, leaving $-\mathcal V$ in trace reversal.

| Global test on the indicated domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and $T^Q$ individually on each negative-line witness here, including the stated full continuations | fail | fail | fail | fail |
| Exponential residual (original and admissible recuts), its scalar alone, small mirror residual, two-null residual on its cut | yes | yes | yes | fail |
| Dust alone; pure negative Euler endpoint residual; zero compensator | yes | yes | yes | yes |
| Exponential, mirror and two-null residuals on their natural full continuations | fail | fail | fail | fail |
| $T_q$ and $\mathcal T_q$ separately on the tested exponential lenses; nonzero compensator alone | fail | fail | fail | fail |
| Positive Euler resonant IV residual at a point | yes | yes | gap-dependent | pressure-dependent |
| Independent quantum expectation, unrestricted extensions | unknown | unknown | unknown | unknown |
| Older [16] hand profiles, residual | claimed only | unknown | unknown | unknown |

The first row uses a negative total contraction and nonnegative residual there, inherited by extension. For [16] it applies only conditionally on those hypotheses. A failed NEC rules out WEC and SEC by continuity and DEC via WEC. The assigned tensors have both-sign linear null tests for nonzero $q$ (for $q=0$ use the sum integral); these are not conclusions from positive averages. Mirror completion of a square does not guarantee an exact scalar gradient. Two-null DEC is algebraic only.

## 4. Domains, sharp limits and simultaneous tests

**Original and recut geometry.** $2h_s+h_x^2\le0$ makes $du-dh$ nonnegative on every future causal tangent. The two monotone signed gaps and bounded $s+\Lambda$ on the relevant tail prevent escape, and the Cartesian speed bound gives a limit. This gives the Cauchy clock, not geodesic completeness. The ambient closed segment touching an excluded graph has noncompact preimage: proper open image, not proper map. Vertical exits have finite affine cost, and a short timelike crossing loses finite proper time. Bounded $u$ and the two limiting graphs leave precisely the complete sheet $u=0,x<\log2$ on the original cut. Flat null separation keeps it achronal in the full metric. Central coordinate width $.0112146$ is not a proper length. Maximizing $e^{-z}z^2(z-1)^2$ gives the common scaling limit $8.70491$; beyond it a timelike boundary produces a noncompact diamond. At the optima the forbidden region starts at $x=\log 2+s^2/(1-s^2)$ by the connected first crossing and openness. A vertical interval linked to the axis must avoid every diamond through that barrier; removing the causal future and past of the barrier at $u=0$ attains the costs. My stationary-point width is $1.951676$; the positive tail cost tends to zero. No **parallel open bundle** follows, nor is this an optimizer in other variables.

For the tilted cut, the label Jacobian is $r_c$, and the conormal $-r_c\,dv=du-v\,dx+v^2ds/2$ has the right future sign. Inversion in the three projected coordinates reflects across a spacelike normal up to positive scale. The projected origin cannot be a causal limit from inside, and the other projected null limits force inverted time to diverge. Thus the three monotone summands of $T_c$ enforce the endpoint condition; its slope $(1+v^2/2)(1+r_c^{-2})$ covers the real line. Positivity of $Q_c$ on an entire flat line forces zero $y$ slope and zero linear coefficient in $Q_c$; the central label selects exactly the stated fibres. A nonzero $y$ tilt $j$ in the central tangent instead gives $Q_c=r_c^2-j^2s^2$. Constant-$s$ rays lose an end, even at $s=0$ by the slope cut. Thus the image, not the direction set, is open. [33, §2 (8), (11), (14)–(15), Fig. 1](https://arxiv.org/pdf/gr-qc/0404068#page=3) already gives the flat rolling planes: substitute $(r_c,-v,s/(2r_c))$ for its $(x,u,v)$ at zero wave. The clock, admissible restriction and stress test are additional.

**Natural continuation.** The uncut exponential is globally hyperbolic and null complete by the conformal lower bound. For a timelike geodesic $e^{2w}\dot s$ is a nonzero constant; $x_{ss}\le0$ bounds $x$ above on a bounded $s$ interval, so $w,w_x$ stay bounded and the other momenta and normalization prevent finite-time escape. Timelike completeness and short timelike chains prevent a same-dimensional connected smooth extension. At $C=0$, however, $1<A<2$ and $2A^3-12A^2+15A-6<0$. Hence $P<0$; at the centre $P-2Q\omega^2<0$ for small $\omega$. This is not a continuation of residual NEC. For redesigned ends the conservation inequality is on $\Pi-T_y$, not on $\Pi$. With the matched negative-pressure start the first-zero argument for $v_\perp$ and positive barrier on $v_\perp/q_\perp^2$ bound **transverse distance**. The spacelike geodesic inference needs unrestricted product directions. This excludes neither broken symmetries nor other maximal metrics.

**Joint test.** On every exponential cut here $r=-6F+O(F^2)$ on a surviving left tail, so both invariant relative ratios in §7.4 tend to one and so do both transverse frame ratios. On any smooth timelike exit at proper time $\tau_*$, $p_s\sim-1/[2(1-s)^2]$ gives $(\tau_*-\tau)^2d\log|R|/d\tau\to-1/(2\dot s_*)$. This includes local free fall, not a claim that every observer crosses; constant $u$ on the axis is null. Increasing species does not improve those ratios. The geometric trace mode has mass squared $+1/m$ at $a=-m$ and $-1/m$ at $a=m$, independently of the reconstructed scalar mass. Vacuum order reduction removes the former if the fourth-order term is counted as a correction. Reducing loops while keeping a leading independent $R^2$ action need not remove it.

**Other profiles.** At $d=3/4$ the cubic inequalities require simultaneously $\tau_3\ge5/24$ and $\tau_3\le11/96$; this excludes the analytic exponential ansatz, not the coefficient pair. For the mirror the narrow angular band keeps $9\cos(2\theta_m)-3>0$ while radial pressure begins at $-3z_m^2$. The null test gives a positive semidefinite block after the metric term is removed; square completion gives DEC, and a boost suppressing dust exposes SEC failure. At $\pi/2$ the transverse sign fails. The full periodic continuation is null and timelike complete and smoothly inextendible by bounded exponent, derivative and the same momenta; the pinched chart is not complete. The edge box ratio approaches $-1$ at the crest. Negative Euler coefficient is not generated by the quoted species. [16, §3.4(b)–(e)](../anec/round2/smallrest.md#L81-L114) does not control the composed path by a third jet differential alone: the mixed second differential and the actual jet radius are needed. V6 repairs this conditionally, not the old boxes. [25, §4 lines 64–75](../anec/round2/mirror.md#L64-L75) uses $2q_\pm\cosh x$, the export uses $q_\pm\cosh x$; a boost cannot fix a transverse factor two.

**Two-null test.** The flat cross derivative cancels the $xk_J$ term; $(1+\hat a\Box_\eta)v_J=0$ kills the entire linear residual, not just its null restriction. To reproduce the quadratic reduction use the §3.2 Ricci formula with $w=\varepsilon v_J+\varepsilon^2z_J$, contract with $e^{-2w}\eta^{-1}$ before differentiating $r$, and retain the $yy$ component: the linear Ricci square gives $4W_v+8v_J^2$ and $\Box_\eta S_v=2W_v-2\hat a S_v$. The representative has mixed entry $Z_{J,su}+Z_{J,yy}$. On the zero-amplitude divided axis changing $C_x$ adds $2J_J(dx^2-\eta)$ per unit, not an increase of actual $xx$ stress. Thus the gap rises by $J_J$; only afterwards take jet bounds. In the Hessian connection correction three products remain in $yy$, three after cancellation in $xx$, one in $su$, at most two off metric. The budget is $2448e^2$ for $H^{(1)}/6$, $4160e^2$ for $H^{(3)}$, below the separate allowances. The two box shifts and higher orders cost at most $\tau_J/4+\tau_J/4+\tau_J/2$ per entry. The positive matrix and strict potential gap thus control all components, including trace reversal. This is a hand check, not a certified reduction of general $u$ dependence.

For $a=b>0$, $K_J=-3,C_u=10027.25,C_x=10065$ and the final jet majorant $10^{17}$ give a sufficient $X_0=10^{-47}$ and $\varepsilon=10^{-65}$; $\mathcal F>1-1.28\,10^{-46}$, $\mathcal F_q=1$. Dilation fits the domain, reciprocal boost scales the incident duration by $\delta_J=X_0/\operatorname{arcosh}2$; shrinking support alone would not do this. At pre-boost $s=-1/2$ I get $f'''=2.3141587$, $R_{ss}\simeq-8.0273\,10^{29}$ after boost and $\ell_{\rm P}^2R_{kk}\simeq-3.63144\,10^{33}/N_s$. The omitted quadratic terms in this estimate are negligible by the stated $10^{18}$ derivative bound. The incident length reaches $\ell_{\rm P}$ around $1.962\,10^{97}$ species. Neither this sample nor the recipe ceiling is a necessary validity bound. The complete central line remains achronal, but finite vertical intervals and short timelike crossings make the cut incomplete. In the full continuation $D_b<0$ makes both selected vertical tails finite in affine length, and $C_b\sim-D_b'D_bu^3$ gives curvature divergence. At $\hat b=3\hat a$ the quintic cancellation leaves slope $-6\hat aD_b'D_b$, still bad on one tail. The positive Gaussian bound on $ds/du$ integrates to less than $1/4$ displacement and finite proper time in the strip. This excludes regular endpoints there, not every extension.

**R11v6P2 · stronger obstruction at a zero (new analytical check).** The positive scalar witness fails even the *first* undivided relative inequality for **every finite** $\kappa$, not merely the second for $\kappa<1$. Undo the boost and take $u=x=y=0$, $|s|\le1/4$. Differentiate before restricting. To first order,
$$
 (r,r_s,r_u)=6\varepsilon(f',f'',3f/2)+O(\varepsilon^2),\qquad r_x=r_y=0
$$
by $v_{J,u}=-K_Jf/2$ there, parity and translation. This argument also works at the printed finite amplitude: $D_J<2$ and the frozen bounds through order three give ordinary jets below $10^{-47}$ and quadratic pieces below $10^{-111}$ (multiply by at most eight). In $-6e^{-2w}(\Box_\eta w+dw\cdot dw)$ and its first derivatives, the error from the linear terms is below $10^{-88}$: at most four summands per contraction, $|e^{-2w}-1|<3\,10^{-47}$ and each product costs at most $10^{-94}$. But $f> .34$, $f''=fD_J^2(6s^4-2)<-.65$, and endpoint $f'$ have opposite signs with magnitude $>.16$. There is a simple zero with $r_s<0<r_u$. Thus $m^3g^{-1}(dR,dR)=-2e^{-2w}r_sr_u>0$ there. The whole segment survives the boost in the cut. No division at zero or marginal quadrature is involved. This strengthens v6, not a defect of the amplitude theorem.

**Pure axes.** At $b=0,c<3$ integration against a dilating squared cutoff leaves only a vanishing derivative cost since $\mathcal F>0$. At $a=0$ the $m$ tests are vacuous and the $m$ frame undefined; use $|b|$ for both undivided tests. [30, §2.1 (2.9), (2.11), (2.16), (2.18)](https://arxiv.org/pdf/1702.05915) gives contravariant orthonormal forms; lower one index before evaluating the polynomial. For positive $b$, $1-2c>0$ transfers NEC on the real branch; below $1/2$ a complex pair cannot approach real spectrum since $a_E\le2c-3/2<-c$. This needs a real-spectrum point. On resonant IV the larger gap alone can defeat DEC. At $(.27,-.27,.01)$ I get $3.133,1.513$ against $2\rho_E=1.6458$, refuting the old **both gaps** inference. SEC uses the sum $3-3z+z^2/2+2w_E^2$ for $z=m_E+n_E$; positive through $(3-\sqrt3)/2$, negative at equal $.64$ screens and $.01$ imaginary part. This is pointwise, not an everywhere-IV solution.

For negative $b$, IV is excluded, a bad gap needs $4c\ge3+2h_E$, WEC also $u_E\ge6$, DEC $-4x_E\ge6+d_0+9/d_0\ge12$. NEC/WEC endpoint rigidity uses the constant distinct eigenvalues on an **open** violation set and the Schouten curl forcing a parallel timelike eigenfield, not a one-jet inference. At $c=3$ the linear Siklos geometry is already in [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944#page=6), $H=-4r_E,2\lambda_{\rm Siklos}^2=1$. The law has no cosmological term. $P_E'(-3)=-1$ reverses the dust; the axis integral is $-16/3$ in the given normalized clock. Constant $R=-12/|b|$ passes the stronger scalar derivative test, not a full jet bound. The radial first integral has negative leading fifth power when $p_{Ev}\ne0$, otherwise $|\dot r_E|/r_E\le\sqrt{\epsilon_E}$. Bounded logarithmic speed keeps all affine geodesics away from both ends on finite intervals. Complete null segments in four independent directions give open reachability classes, excluding a connected proper $C^2$ extension. Flat null chords are achronal but their timelike conformal boundary defeats compact diamonds even in a cut retaining a complete changing-$s$ chord. No globally hyperbolic large-cap DEC conclusion follows.

## 5. Separate journal candidates, not v6 or formal claims

**[A02i.9–10 / A02g.10](../../logs/20261230T120002Z.md#L1-L33), lines 1–33 including LF, SHA-256 5967709b324ea2d58d96ee54fffa6949ec49750f649b98c33a7186195a8ba686 — passes my analytical attack.** At a finite ambient endpoint the smooth conformal factor cannot buy infinite affine time. For two changing-$s$ lines with a link in the cut, choose earlier and later endpoints along them. At equal Minkowski time a convex combination of two spatial paths remains causal. The interpolation parameters staying inside are relatively open by compactness of the path and closed since all such images lie in the same compact intrinsic diamond, compact also in ambient space. This proves ambient diamond inclusion **only for linked endpoints**. Compare [36, Smaï §5.1 Lemma 5.2, pp. 25–26](https://arxiv.org/pdf/2501.05856#page=26), on nonempty diamonds for a developing map of a developable globally hyperbolic conformally flat spacetime in dimension at least three. Inclusion and flat velocities suffice here.

For any event strictly between the supporting planes, expanding the interval from the first line gives $2(s-t)(u-B_1)-|z-z_1-sv_1|^2$, eventually positive as $t\to-\infty$; the future test mirrors it. Hence the open wedge is mandatory. At the positive root of $C$, use $n_\omega$ of §7.3: the residual is $P(1+p_s\omega)^2+QL\omega^2\to P<0$ for **each fixed** interior $s$. No uniform choice of $\omega$ near the edges is needed. Thus $B_2-B_1\le0$ on the entire excluded curtain. Free $y$ forces equal $y$ slopes; $X_0(s)\to+\infty$ forces nonincreasing $x$ slope. Equal slopes make the difference constant, nonnegative by the link, zero by exclusion, so a strict timelike link is impossible. Local broken timelike chains give constant $y$ slope on a connected filled changing-$s$ region. At a crossing apply both orders. For a vertical intersection the two forced half wedges use arbitrarily early or late $u$ on the vertical and $s>s_0$ or $s<s_0$ respectively; at least one meets the curtain even for $s_0$ outside support. Only one vertical direction exists. This proves the pointwise bound and excludes simultaneous retention of the translated tilt pair, not their ambient comparison. It does not apply to arbitrary extensions or different profiles.

**[A02h.3, .3a, .4](../../logs/20261230T120002Z.md#L34-L53), lines 34–53 including LF, SHA-256 85b14e4c842039c24f0ecff0e86d5c25cc1caa5ef5dcf5db5d0a46c06f0c3c38 — passes with the fixed-order and initial-boost qualifications.** During support, $r_c\ge8|u|-1/16$ implies $x\le11/16-8|u|$, also $x<5/8$. Split $dt=ds/2+du$ on any future causal subpath: the weighted time costs at most $e^{5/8}+e^{11/16}/4\simeq2.36543$, even on long constant-$s$ pieces. Thus the integrated norm of the connection matrix is $O(\varepsilon)$ and Grönwall bounds parallel transport and its inverse uniformly. Fixed Cartesian jets are $O(\varepsilon e^x)$; the residual starts quadratically by full linear cancellation. Restoring the metric factor gives $m^{-1-j/2}$ in the orthonormal frame. On either fixed thin domain the active Cartesian time span is bounded; keep $\delta_J$ fixed as amplitude decreases. In particular the incident sample scales as $\varepsilon/\delta_J^2$, not a mandatory lower bound. The relative zero obstruction above persists for arbitrarily small positive amplitudes. No uniformity in boost, order, shrinking cut, accelerated frame, reversed segments or nonzero negativity margin is proved. This is not a quantum fluctuation estimate.

[5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) concerns geometric null convergence: the base cut is incomplete, and on the complete full flat base the lower-bounded exponential rescaling indeed violates convergence. Conversely the positive concave conformal factor in the flat-target argument must be constant on a complete line if convergence holds. [6, §II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297#page=3) uses parallel transport along transverse geodesics, a causally isolated tube, null convergence, finite adapted transverse bounds through order three and a free massless minimally coupled Hadamard field there. Negative geometric average already defeats convergence. Flat incoming parallel transport would give parallel directions, not the varying tilted slopes. A single-path tetrad estimate does not supply those hypotheses.

## 6. Literature, formal boundary and decision register

**S11b.1** [10, p. 3730, §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) separates quantum origin from imposing perturbative constraints. [14, p. 3314 (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) removes extra modes at retained order about flat vacuum, not on arbitrary backgrounds. [15, p. 1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) shifts the existing cosmological constant on the perturbative closed vacuum branch, not a new de Sitter branch at zero constant. The scanned equation typography is imperfect; I rely on the surrounding derivations, not OCR coefficients. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002#page=13) substitutes radiation equations through first order, dividing by the scale-factor derivative away from turns. Amplitude perturbation here is not such a coupling expansion. **S11b.2** [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411#page=2) uses opposite-signature perfect fluid, positive $f'$ and effective FLRW focusing. Moving the derivative term to gravity leaves $S_{\rm res}-bH^{(3)}$ on the right, not the residual alone. **S11b.3** [9, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=11) continues a four-sphere equator to closed de Sitter, not a cut.

**S11a / a.1 unchecked:** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401 at APS and Harvest; [21](https://www.sciencedirect.com/science/article/pii/037026938090670X) returned 403, DOI metadata only. Obtain Brown–Cassidy, Fischetti–Hartle–Hu, both Anderson articles and Starobinsky before comparing exact conventions, states, branches and domains. No priority claim from abstracts, names or missing access.

**Static audit, not replay.** I retrieved all nine public files for each [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) export. All 18 matched local text; all seven input hashes per project agreed with checksum lists and receipts. The common four-file definition prefix through line 260 with LF hashes to 357e4f6174c61a2bac03230f3518c16fefac4bec4758a5049d3f8cd6c6eef922.

| Target and internal plain/paranoid receipts (accepted, exit 0) | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| MasterConjecture.wgh_full 139/140 | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 | af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 |
| MasterConjecture.wgh_mirror 374/376 | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b |

[Challenge](../proofs/anec-wgh-full/Challenge.lean) 19–64, 104–134, 158–191, 199–221, 228–260: curvature signs, timelike coordinate differential, global representation not onto flat space, every component, both conserved stresses, residual all-null NEC, real generalized eigenvalues, both bounded-clock endpoint implications for locally absolutely continuous causal curves, whole-line affine nonzero null tangent, no timelike join, integrability of **total** all match. Lines 271–273 specify a negated universal per triple and a statement stub. [Full Main](../proofs/anec-wgh-full/src/Main.lean#L4509-L4572) and [mirror Main](../proofs/anec-wgh-mirror/src/Main.lean#L4435) supply solutions; mirror 1131–1143, 2126–2134, 2614–2633, 2952–2959 distinguish the profile, guard and aperture. Neither certifies stronger matter, variation, other cuts, extrema or new analytical results.

Both configs compare Challenge to Main on one target, nanoda enabled, permitted axioms Classical.choice, Quot.sound, propext. Reports list nanoda and lean-default, additionally leanchecker-paranoid, lean4lean, con-leche, con-ron in paranoid. Lean v4.35.0; both [full manifest](../proofs/anec-wgh-full/lake-manifest.json) and [mirror manifest](../proofs/anec-wgh-mirror/lake-manifest.json) resolve identical nine revisions: Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, prefixes plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Preserve inputRev v4.35.0 versus Lake full hash warning. Export HEAD and positive sidecars do not authenticate checker binaries.

I matched all five public manuscript hashes and two backfilled statements at [§8's linked revisions](small-curvature.md#8-formal-certificate-and-verification-boundaries). Recorded UTC order: Dec 12 full finishes 04:21/04:27 → 09bb91e / 07679616 (reports 1–3) → 8c403a4 backfill → fdf8f32 / 26d03a1e (intermediate); Dec 13 mirror 05:59/06:07 → e867c76 export; Dec 28 1fa871d / e71d079a (4–5); Dec 29 b61cee2 / 9ec42c65 (6–7), b379879 / ba5c5f3b (8–9); then this v6. This is recorded order, not independent pre-export history. Missing historical checker builds, caches, raw logs and intermediate attempts: **internal-only, not replayable as historical environments**. Require clean isolated comparisons in both modes per project, with observed dependency revisions, checker builds, outputs and exit codes.

| Request (v-prefixes refer to R11) | Disposition on v6 |
|---|---|
| R1 / R11c / v3P5 / S10.4 | Static package and map pass above; independent replay and provenance open. |
| R2 / R11a / S02.6 / S10.6 | Abstract, physical dictionary, counterterm and scales checked §§2–4. |
| R3 / S02.2 / S10.1 | Joint relative test fails all three small families; pure-Euler qualification addressed. General question open. |
| R4 / R11b / S02a / .1 / .4 | Proper image, width, original sheet, recuts and scoped extension limits pass §4. No general maximal witness. |
| R5 / A02-P1 / S01d / S01.2 | §3 gives fields, separate equations and tests; unknown state not a violation. |
| R6 | No spherical chart; not applicable. |
| R7 / S08d / S08.3 / S10a / .2 | Keep transverse calculation as technical support for Track B, not a duplicate flat-first FRW synthesis. Dropping homogeneity differs from changing spatial curvature. |
| R8 / S12c | Open: require a human curved-spacetime QFT specialist on state, subtraction, fluctuations, dynamics, validity and priority. |
| R9 / S10c / .3 / .10 | Model mathematics, not propulsion, stationary-wall work or validated discovery methodology. |
| S02b / .3 / S11b | Trace signs, reductions, Jordan and closed-slice distinctions checked individually above. |
| S02c / .5 / A02-N1 / R24v4D1 | Fixed-clock optima pass; simple vector eigenvalue, samples not extrema. |
| S02d / d.1 / .7 / R11-S02d.1 | Profile threshold, mirror, two-null and pure axes separated. Everywhere-IV and large-cap GH DEC still open. |
| v3C1 / R24v3E2, E6 | Composed derivative repaired conditionally; old boxes not established. |
| v3C2 / v3E1 / R24v4E1 | Finite ratio, cubic and offset transition checked §3. |
| v3C3 / S10b,d,e / .7–8 / S08e / .8 | Dimensionless ratio, clocks, numbered sources, scales, hypothesis map addressed. |
| v3C4 / S12b | §8.1 reproducible transverse reduction specifies environment and assertions. No supplied code run; retain distinct full two-null derivation and replay gap. |
| v3P1 / P2 / P3 | Assignment versus state, observer sample versus norm, mirror DEC versus SEC addressed respectively. |
| v3P4 / S11a / S10.9 | Citation numbering addressed; five originals still open. |
| v3P6 | Connected matched tail and product-only spacelike escape checked. |
| v4C1 / v4P1 / A02h.1–2 | Single observer, geodesic crossing refinement and affine factor two pass. |
| v4C2 / v4E1 / R24v4E3 | Final transverse coefficient precedes component majorant; not a transfer of old boxes. |
| v4C3 | Doubled hand aperture versus export and dilation versus boost pass. |
| v4P2 / A02g.7 | Compensated prescription control verified. |
| v4P3 / A02e.9–11 | Exceptional cancellation and timelike escape pass; no global maximality claim. |
| v4E2 / R24v5E1 | Pure-Euler scope checked §4, no sibling disposition. |
| v5C1 / v5P3 | Zero scale and regular alternative corrected, including zeros. |
| v5C2 | Hessian count and divided-axis derivative clarified correctly. |
| v5C3 | Negative-$a$ theorem and original-graph restriction now explicit. |
| v5P1 / A02g.8 | Zeroing shifts reproduced; new tilt sensitivity R11v6P1. |
| v5P2 / A02e.13–13c | Unshifted scalar, opposite mass sign, sufficient scales and incident test pass; new zero test R11v6P2. |
| v5E1 / A02i.2–8a | Sharp width and tilted open image, not open directions, pass. |
| v5E2 / A16i.2–3 | Corrected larger-gap and SEC tests pass; reject old individual-gap inference. |
| v5E3 / A16k.5–6 | All affine completeness and no GH chord recut checked separately. |
| v5E4 / R24v6E1 / A02g.9–9b | Both signs confirmed by different quadrature below, no count of zeros in tilt. |
| S12a / S10.5 | Physics lane and attached calculation only. Require independent same-digest correctness assessment. |

## Appendix. Independent runnable calculation

I ran these self-contained JavaScript blocks in isolated Bun 1.5.0 evaluation; reproduce by feeding the block to `bun -` on standard input. First part uses binary64 and compensated Simpson summation on the compact pulse with zero endpoints. Cap rows: amplitude, coupling infimum, Planck scalar and spectral suprema, $I,D_R/I$, incident integral and observer sample (one species). Split rows: total, sum, field, compensated sum, zeroing increment. Tilt rows: panels, slope, incident sum in coefficient and one-vector Planck units, zeroing increments in $q$ and action coefficient, direct-minus-Dirichlet error. Boost row uses the leading term with the §4 bound; IV row gives both gaps and twice density.

The last block independently bounds tilt signs. Use $D^3W=F(1+8\gamma F)$ to cancel the kernel denominator before interval arithmetic. Each integer endpoint is in $2^{-150}$ units; pad truncating products and reciprocals by one unit. For exponential input $x\ge120$, $e^{-x}<2^{-150}$; otherwise $|x/256|<1/2$, so the degree-38 remainder is below one grid unit by $2^{39}39!>2^{150}$ even allowing a factor two. Square eight times. With $\delta=1-|s|$, on the disc of radius $\delta/2$ the nearer half-pole has real part at least $1/(3\delta)$ and the other is positive. Then $|F|\le.001e^{-1/(3\delta)}$, $|p_s+v|\le9/\delta^2$, $|U|\le1.01$ and $|\mathscr H|\le1.04$ bound the incident integrand by $.001\delta^{-4}e^{-2/(3\delta)}$. V6's order-eight error is just below $10^{-18}$. I instead check moments through nine, subtract the ninth Taylor polynomial and use Cauchy order ten. Maximizing $\delta^{-14}e^{-2/(3\delta)}$ gives $(21/e)^{14}$; including absolute weight sum and integral costs less than $1.15\,10^{-20}$ overall. Last two rows show tilt in hundredths, lower endpoint and width **before** that error, converted to display decimals. This is analytical interval work, not a formal receipt.

```js
{
const {PI, exp, max, acosh, sqrt} = Math;
const show=(tag,...xs)=>console.log(tag,xs.map(x=>x.toExponential(7)).join(' '));
function point(d,F){
  let g=1/8+d/6, U=exp(-2*F*(1+g*F)), A=F*(1+2*g*F), B=F*(1+4*g*F);
  return {U,A,B,J:B+2*A*A,r:-6*U*(B+A*A)};
}
// Composite Simpson; direct curvature row after removing just the affine Hessian.
function test(d,mu,v,n){
  const vals=[0,0,0,0],lo=vals.slice();
  for(let i=1;i<n;i++){
    let s=2*i/n-1,t=1-s*s,p=-2*s/t**2,L=-2*(1+3*s*s)/t**3,
      F=mu*exp(v*s-1/t),{U,A,B,J,r}=point(d,F),b=p+v,
      ws=A*p,wl=A*b,Rs=-2*(B*b*p+A*L-ws*wl)+J*v*v/2,
      Ru=J,Rx=-2*(B*b-A*wl)-J*v,R=Rs+v*v*Ru/2+v*Rx,
      H=U*(Rx*Rx-2*Rs*Ru)-2*r*R/3;
    [R,r*R,-d*H,-2*wl*wl].forEach((x,j)=>{
      let y=(i%2?4:2)*U*x-lo[j],z=vals[j]+y;
      lo[j]=(z-vals[j])-y;vals[j]=z;
    });
  }
  const [I,D,E,A2]=vals.map(y=>y*2/(3*n));
  let q=-9*d/31,S=I+(1+q)*D/3,delta=-3*S/D;
  return {I,K:D/I,E,S,field:E+q*D/3,control:I+(1+6*d/31)*D/3,
    delta,inc:2*S/(1+v*v),err:I-A2};
}
for(let [d,M] of [[1,1/(360*PI)],[31/9,1/(20*PI)]]){
  let l=0,h=.002;
  for(let k=0;k<60;k++){
    let F=(l+h)/2,{U,B,J,r}=point(d,F);
    if(max(-r,d*U*max(3*B,J))<.01)l=F;else h=F;
  }
  let e=l*exp(1)/2,a=point(d,l),s=.9,t=1-s*s,
    {U,A,B,J}=point(d,1.9*e*exp(-1/t)),{I,K}=test(d,e,0,4096);
  show('cap',e,1+a.r/3,-a.r/M,3*a.U*a.B/M,I,K,2*I/sqrt(M),
    U*(J-2*((B-A*A)*4*s*s/t**4-2*A*(1+3*s*s)/t**3))/M);
}
let d=31/6-.0001, M=62/(360*PI*d);
for(let mu of [1e-5,.0008]){
  let {I,S,field,control,delta}=test(d,mu,0,4096);
  show('split',I,S,field,control,delta);
}
for(let n of [4096,8192])for(let v of [0,.12]){
  let {inc,delta,err}=test(d,.0008*exp(-1.84),v,n);
  show('tilt '+n+' '+v,inc,inc/sqrt(M),delta,M*delta/(96*PI),err);
}
let l=-4,h=0;
for(let k=0;k<30;k++){
  let x=(l+h)/2;
  if(test(d,.0008*exp(x),0,4096).S<0)l=x;else h=x;
}
show('zero',l);
let z=1e-47/acosh(2),s=-.5,t=1-s*s,p=-2*s/t**2,L=-2*(1+3*s*s)/t**3,
  f3=exp(-1/t)*(p**3+3*p*L-24*s*(1+s*s)/t**4),Rss=-2e-65*f3/z**2;
show('boost',f3,Rss,4*360*PI*Rss,360*PI/z**2);
let a=.27,b=-.27,w=.01;
show('IV',(1.5-b)**2+w*w,(1.5-a)**2+w*w,(3+(a-b)**2)/2);
}
{
const w=[41,216,27,272,27,216,41];
for(let j=0;j<8;j++){
 let N=w.reduce((a,b,i)=>a+b*i**j,0);
 if((j+1)*N!==840*6**j) throw Error('moment');
}
let fact=1n;for(let j=2n;j<=33n;j++)fact*=j;
console.log('remainder',4*.001*256*(18/2.7)**12/3072**8,2n**33n*fact>2n**128n);
const r=Math.log(2), y=2*r/(3+2*r+Math.sqrt((3+2*r)**2+4*r*(1-r))),
      a=(5+Math.sqrt(17))/2;
console.log('width',(r+y/(1-y))**2/Math.sqrt(y),24*Math.exp(a)/(a*(a-1))**2);
console.log('weighted time',Math.exp(.625)+Math.exp(.6875)/4);
}
{
const B=1n<<150n,one=[B,B];
const add=([a,b],[c,d])=>[a+c,b+d], neg=([a,b])=>[-b,-a];
function mul([a,b],[c,d]){
 let p=a*c,q=a*d,r=b*c,s=b*d,l=p<q?p:q,h=p>q?p:q;
 return [((l<r?l:r)<s?(l<r?l:r):s)/B-1n,((h>r?h:r)>s?(h>r?h:r):s)/B+1n];
}
function rat(a,b=1){let v=B*BigInt(a)/BigInt(b);return [v-1n,v+1n]}
function inv([a,b]){if(a<=0n)throw Error('pole');return [B*B/b,B*B/a+1n]}
const sq=x=>mul(x,x);
function damp(x){
 if(x[0]>=120n*B)return [0n,1n];
 if(x[0]<-B||x[1]>125n*B)throw Error('range');
 let z=mul(neg(x),rat(1,256)),p=one;
 for(let i=38;i>0;i--)p=add(one,mul(z,mul(p,rat(1,i))));
 p=[p[0]-1n,p[1]+1n];for(let i=0;i<8;i++)p=sq(p);return p;
}
let W=[989,5888,-928,10496,-4540,10496,-928,5888,989],N=2048;
for(let j=0;j<=9;j++)if((j+1)*W.reduce((s,w,i)=>s+w*i**j,0)!==28350*8**j)throw Error('moment');
let L=W.reduce((s,w)=>s+Math.abs(w),0)/28350;
console.log('Taylor',2*(1+L)*.001*1024*(21/2.7)**14/N**10);
let d=add(rat(31,6),rat(-1,10000)),g=add(rat(1,8),mul(d,rat(1,6))),
    c=mul(rat(2),add(one,mul(rat(-9,31),d)));
for(let a of [0,12]){
 let v=rat(a,100),S=[0n,0n];
 for(let i=1;i<8*N;i++){
  let s=rat(i-4*N,4*N),z=inv(add(one,neg(sq(s)))),
    p=add(v,mul(rat(-2),mul(s,sq(z)))),
    F=mul(rat(1,1250),damp(add(add(z,rat(46,25)),neg(mul(v,s))))),
    h=mul(g,F),U=damp(mul(rat(2),mul(F,add(one,h)))),
    A=mul(F,add(one,mul(rat(2),h))),D=mul(F,add(one,mul(rat(8),h))),
    b=mul(F,add(one,mul(rat(4),h))),
    v1=add(D,neg(mul(A,add(b,mul(rat(3),sq(A)))))),
    y=mul(mul(sq(p),mul(A,U)),add(A,mul(c,mul(U,v1))));
  S=add(S,mul(rat(i%8?W[i%8]:2*W[0]),y));
 }
 let R=mul(S,mul(rat(-8,28350*N),inv(add(one,sq(v)))));
 console.log(a,Number(R[0])/Number(B),Number(R[1]-R[0])/Number(B));
}
}
```

Observed output:

```text
cap 2.2646170e-3 9.9666667e-1 1.1309734e+1 5.6454602e+0 -4.1998862e-6 5.9973393e+0 -2.8248391e-4 -7.4873684e+1
cap 1.3142918e-3 9.9806264e-1 3.6518291e-1 1.8241506e-1 -1.4152422e-6 6.0014669e+0 -2.2436273e-5 -2.4142072e+0
split -8.1917661e-11 -4.3829734e-15 -1.4471840e-9 -4.0958663e-10 -2.6752189e-5
split -5.2439890e-7 1.6055612e-10 -9.2642069e-6 -2.6227383e-6 1.5303012e-4
tilt 4096 0 -3.7657327e-15 -3.6557867e-14 -7.1186077e-8 -2.5044435e-12 -3.2772896e-21
tilt 4096 0.12 3.7459482e-15 3.6365799e-14 7.1221405e-8 2.5056864e-12 9.3322517e-21
tilt 8192 0 -3.7657262e-15 -3.6557804e-14 -7.1185955e-8 -2.5044392e-12 -5.9557004e-23
tilt 8192 0.12 3.7459181e-15 3.6365506e-14 7.1220832e-8 2.5056662e-12 -5.9474286e-21
zero -1.8375443e+0
boost 2.3141587e+0 -8.0272523e+29 -3.6314434e+33 1.9615354e+97
IV 3.1330000e+0 1.5130000e+0 1.6458000e+0
remainder 9.950276681743162e-19 true
width 1.9516760733482903 8.704909592903356
weighted time 2.3654303248277952
Taylor 1.1465410408373258e-20
0 -3.7657261348088184e-15 1.7516230804060213e-44
12 3.7459297938583744e-15 1.7516230804060213e-44
```
