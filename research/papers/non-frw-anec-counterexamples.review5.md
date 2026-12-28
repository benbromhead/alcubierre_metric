# R24 · Track B v4 · adversarial correctness review 5

<!-- review: correctness cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c -->

**Verdict: revise; hold release.** Independent AI mathematical review, not peer review, a physics sign-off or a checker replay. [Draft](non-frw-anec-counterexamples.md) SHA-256 **cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c**. I find local false generalizations in §§1–2, but no resulting loss of the six particular negative witnesses. The stronger bag and pulse conclusions below refer to **other bytes**, not to what the paper proves. External gates remain.

## 1. Findings against the draft

- **R24v4M1 — repair the explanation of the reduction (§1.2, lines 123–124).** A spacelike normal does not make its mixed Ricci eigenvalue opposite in sign to the slice eigenvalue. From §4.3 they are $-3Z_{\rm th}S_{\rm th}/b^2$ and $(2-Z_{\rm th})S_{\rm th}/b^2$ respectively (here $X=-S/b^2$, $Y=(1+Z)S/b^2$). Both are negative for $Z>2$. It is the **difference** $-2Y$ and the assignment of density versus pressure that matter. Likewise the pure $\partial_v\otimes ds$ entry of $M$ is not an input to $J_R=g^{-1}\nabla^2R$ just by retaining it in matrix algebra. Take $U=1+s^2$: $M=-4U\partial_v\otimes ds\ne0$, $M^2=J_R=0$. Even within §4.1 the AdS wave has constant $R$ on the linear side and hence $J_R=0$. Say *can* contribute to $M^2$ via cross terms; compute $J_R$ separately from the full metric and transverse scalar before restriction. $U_{s\xi}$ also creates mixed entries; do not identify a single square-zero summand with the entire nondiagonal part. This is a defect of the synopsis, not of (1)–(3).
- **R24v4M2 — qualify the ambient embedding (§2.1, line 187).** “For any” factor on $V$ suffices for the pullback and graph argument, **not** for the next displayed inclusion with that ambient metric. Set $U=1-q_{\rm lens}(s)e^\xi$. It is smooth and positive on $V$, but along $s=v=y=0$, $\xi\uparrow\log 2$, $g_{yy}=U^{-2}\to\infty$. No continuous ambient metric in these coordinates induces that inclusion. Add “when the factor extends smoothly and positively to the ambient space,” as it does for the four explicit waves. This countertest does not establish abstract inextendibility. In §3.3, line 387, replace “off-axis” by “outside the complete family; at least one finite end”: e.g. $v=0,\xi=1,y=1$ is off the central axis but complete. Two labels parametrize lines; their union has dimension three.
- **R24v4M3 — split the scopes of the summary labels (§1.3, §7.2).** “$>8$ open” is at best *not classified in this draft for arbitrary cap*. It is not an obstruction for every such ratio, nor is a universal answer independent of the cap possible (see §4 below). In the A02 column put an explicit “sufficiently small at fixed ratio” on implications drawn from an asymptote, not on the directly bounded examples. Preserve the amplitude guard on the complete family; a decrease in $\varepsilon$ is not a proof at the largest allowed $c$. State which $Q$ is the net local term where $Q_q$ is also used. The same $G$ cannot be counted as two independent negative examples when $Q_{\rm grav}=0$.
- **R24v4M4 — notation/provenance, minor.** The $x$ of §4.3 is dimensional whereas the normal coordinate in $g/L^2$ at (21) is dimensionless, and $\psi$ denotes both a matter field and a conformal profile. In (22) use e.g. $e_{\rm cap}$ throughout for the branch parameter; $e$ also denotes the exponential base. Label or rename $\sigma_0$ of the logistic map separately from the bag level. The ten-project archive does not audit the ancillary FRW or proposed hand-sector reasoning. Keep the latter off the formal map. These qualifications are compatible with retaining the numbered equations, abstract regimes and comparison tables.

## 2. Independent attacks and request ledger

**Evidence chain.** I verified the [v1](https://github.com/benbromhead/alcubierre_metric/blob/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/non-frw-anec-counterexamples.md) digest 56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4 and [v3](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/non-frw-anec-counterexamples.md) **14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967**, also the original checkout's v3. [1](non-frw-anec-counterexamples.review.md) and [2](non-frw-anec-counterexamples.review2.md) target reported v2 d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5 (public intermediate bytes not established); [3](non-frw-anec-counterexamples.review3.md) and [4](non-frw-anec-counterexamples.review4.md) target v3. None covers this revision. I used the [six-draft](../../logs/002-six-draft-review.md) and [R/S](../../logs/003-review-requests.md) requests, [reconciliation](../../logs/035-manuscript-reconciliation-after-consolidation.md), [053](../../logs/053-review-non-frw-anec-counterexamples.md), [055](../../logs/055-review-non-frw-anec-counterexamples.md), then the December 28 [05](../../logs/20261228T050002Z.md), [10](../../logs/20261228T100002Z.md), [11](../../logs/20261228T110002Z.md), [12](../../logs/20261228T120002Z.md), [13](../../logs/20261228T130002Z.md), [18](../../logs/20261228T180002Z.md) updates. Below E means R24v3E, M/P without v4 mean R24v2M/P.

**R24a, M2/M4, E13, R14/R19, S08 — restricted statements pass.** Spatial FRW Ricci is $Y+3X$, temporal $3(Y+X)$; at $Y=0$ there is no simple eigenvalue and no preferred timelike line from Ricci. Section 1.2 now says so. Full flat, positive $a$, global residual NEC and a two-ended complete null geodesic matter for the $9/11$ or $F>0,\beta\ge0$ alternatives; not just FRW symmetry. For the all-cosmic-time $\alpha>0$ test, the two signs are needed only where $Y>0$. For monotonicity the global sign and $\beta+9\alpha\le0$ enter instead. [Actual guards](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L33-L62). At $a=e^{-t}$ with zero coefficients, $\Omega=-2e^{3t}$ falls but $Q_{\rm fl}=e^{3t}$ rises; future affine length is finite. The closed example is a warning, not a second proof of the FRW companion or its sphere-extension tests (R6/S01 outside this assignment).

**R24e/f, M5, R24v3M1, R2–5/7/9, S02/S10 — mostly implemented, qualifications above.** Five tables, 30 ordered tags, 26 numbered references; the mirror now uses $\xi\xi$, and the signed shift is distinct from the lens cutoff. One reduction, coefficient and domain comparison, witness scales and no propulsion inference. Conformal cones preserve the achronality of a straight null image even in the indicated flat ambient extension, not in arbitrary larger spacetimes. The bound on $v$ and flat null slope force constant transverse coordinates on a two-ended line; the shrinking ends force $v=0$. On each such line only the compact pulse changes affine weights. At the central slice the width is about $0.0112$, not a spacetime length floor. The cap-graph lens is an open image, not a proper map. Ambient smooth extension does not imply residual extension. No example here gives simultaneous arbitrary spectral smallness, second-derivative slowness and all-null completeness. R4's stronger small inextendible search is unresolved, not a theorem of impossibility.

**R11a–c including v3 corrections, P1–3, M1/M3, E2–6/E11.** Comparison [A02 v3](small-curvature.md) e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322. R11a normalization and b domain largely addressed, c replay not closed. For the exponential pulse $C_p=0$ implies $1<A_p<2$ and $2A_p^3-12A_p^2+15A_p-6<0$ (derivative negative there); taking a small nonzero null $s$ component exposes a transverse violation. At the putative endpoint $r=3/4$ the cubic tests force $\tau_3\ge5/24$ and $\tau_3\le11/96$, excluding this series, not other ansätze. Conservation transverse to the ray gives the pressure comparison, not the archived NEC alone. At $c=.01$, the monotone first ceilings in §3.2 occur on the scalar and triple-eigenvalue branches respectively; the executable results below reproduce the amplitudes, integrals and $K$ on **opposite** sides of six. The bounds on $f$ there are infima, not attained. The sign of $3+2q_{\rm sh}$ alone is not an exact sign at finite amplitude. E5: $q=-63/31$ gives limiting ratio $-33/31$, so a **positive** shifted integral with negative $G$; the line test below agrees. $q$ in this convention only exists for $\alpha<0$.

For the mirror $d\lambda=e^{2w}ds$ in the normalized representative gives $-2\int e^{-2w}(w')^2 ds$, not the unweighted integral. At $m=5/2,\varepsilon=.05$ I get $-0.001762518035$. Strict $0<\sigma_{\rm mir}<1/3200$, $2\varepsilon(1/4-\gamma_{\rm mir})<1$ and the zeroth-jet bound are essential. Completing the spacelike square leaves a nonnegative null-dust coefficient by NEC. At the crest the leading density and normal pressure are $9,-3$ in units $\sigma_{\rm mir}^2 F_h^2$; the other pressures are minus the density. Thus DEC survives but SEC fails after boosting down the dust. The transmitted first test is contracted only: the transverse Hessian still costs one and the frame time derivative grows at the support edge. Ambient failure therefore cannot be cured by quoting the lens inequality. For A02d–e and A08t.10–11 the [hand source](../anec/round2/smallrest.md#L107-L116) lacks the $6D^2\mathscr E[j',j_2]$ term and a guaranteed jet-ball inclusion. A compact composed bound fixes that particular existence argument only. I did not validate all fourth-jet coefficients, numerical Lipschitz sums, restart or lens estimates; the [restart restriction](../anec/round2/record-q.md#L90-L96) is real. Keep these **unchecked**, not a full-plane result.

**R20, P4, E7–9.** I followed [5](cauchy-chart-counterexamples.review5.md)/[6](cauchy-chart-counterexamples.review6.md) on v3 (31ceb7f6…), [7](cauchy-chart-counterexamples.review7.md)/[8](cauchy-chart-counterexamples.review8.md) on v4 (94d748eb…), then [9](cauchy-chart-counterexamples.review9.md)/[10](cauchy-chart-counterexamples.review10.md) on [v5](cauchy-chart-counterexamples.md) 1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5.

- Corner: $U^{-2}\le1$ gives an **upper** affine estimate, not a floor. At $s=0$ and inside the static transition $h''<0$, $B_0''>0$, the first term of the null test is negative and the coefficient of $h''$ in the second is positive; take $n^\xi=0$. Restoring the overlap loses even NEC. In the linear region $D=3g/(2L_{\rm AdS}^2)$, negative observer density, despite null saturation. On the static side the saturating null directions force a canonical scalar to depend only on $\xi$. Constancy at a critical point on the flat tail and uniqueness of the smooth second-order equation propagate constancy across the join, contradicting the positive transverse coefficient; the single-field obstruction is not a general matter no-go.
- Shifted wave: $\min_{Z_D\in\mathbb R}\rho_D/b_D^2=3(4\alpha+\beta)-9\alpha^2/(\beta-3\alpha)$, nonnegative under the stated guard; this auxiliary minimum need not occur in the actual range $Z_D\ge b_D$. Constant offsets give complete straight null lines; transverse escape has integrable $U^{-2}$ and $R\to-\infty$ (not positive infinity). A first regular boundary reached by a finite broken-null chain contradicts that blowup. This distinguishes $C^2$ inextendibility from completeness. At $\alpha=0$ subtracting $4\beta Z_D^2$ from the sum integrand coefficient gives $b_D(4y_*^2-12y_*+6)$, negative at the central offset and positive at $-2$. At $\beta=4\alpha$ the sum changes sign when $|\chi|$ crosses $\log(3)/2$, which separates offsets 0 and $-1$. The inverse scalar potential has a negative quartic tail, not a stable vacuum. The later R20v5P1/2/2.1 refinements are not assumed here.
- Throat: substituting $S\ge(1-w)^2$ for $B_{\rm th}\ge0$ gives $75/16-573w/16+241w^2/4+(49.75-19w-12w^2)w^3$. Replace the parenthesis by $43.4892$, take the tangent of the cubic at $.24$: discriminant $-39.1594\ldots$. Thus the hand shortcut works independently of the different square in the formal proof. I recover the linear coefficients $1586,-1824$ of the two parts in the shifted test. Its neck density $-(37+28q)/16$ and SEC tail $-(31+32q)w^3/4$ are negative for $q\ge0$; at $q=-1$ the tail argument does not apply and the sum is $G$. Planar incompleteness is removed by extending the slice: the conserved rescaled fiber speed and positive minimum of $b$ bound the normal speed; on finite affine intervals the fiber parameter stays finite on complete de Sitter. The new topology is not the certified chart.

**R24b/c/d, E10, P5, R22.** Separate [bag v3](null-complete-bag.md) 6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b ([5](null-complete-bag.review5.md), [6](null-complete-bag.review6.md)); this changes the warp and both ends, not an extension of R20. For the canonical-scalar exclusion, vanishing contractions along every slice-null direction force each positive kinetic term to vanish there separately; exterior constancy supplies critical-point data, so regular uniqueness precludes the turn. This does not exclude general matter. The neck numbers are $803/75,801r/50$ and $F_{\min}=-578/225-64r/9$; the switch does not alter them. Divergent normal relative Hessian at the flat join is a one-sided ratio, not division at a flat point. At the de Sitter cap $u=ez^2$ exactly, $\Phi_N=0$, $\Phi_E=3ez^4(1-8er)$; an unsubtracted monotonicity claim would have the wrong sign for the density slope. At $8er=1$ the zero residual still passes. Keep the $\epsilon_0$ existential qualifier for the formal result.

The straight null image has affine-linear $\sigma$ in its flat parameter. A nonzero slope crosses both layers; the decreasing branch needs the absolute Jacobian, hence $2|a_*|/L$, not a signed difference. The pole yields divergent affine length from the inverse-square factor, and the asymptotically flat side gives the other divergent end. Constant-$\sigma$ lines have zero null contraction; no generic or strict positive conclusion. For the per-branch $M$, differentiating $v/z^2$ retains the **positive** upper endpoint term. I get $M\le z_c^{-2}+(5/6+1/4)/z_0^3+(5/3+1)/(2(7/4)^2)=0.7585251355\ldots$, then $B\ge 8(4/9)(5/2)(29/60)/z_0^4-8(4U_M+2)/50000=0.8478456641\ldots$. For $(C-B)/8$, the core gives $>.03921$, negative tail magnitude $<.03542$. Thus field average negative for $q\le r$, sum positive for $q\ge0$, $G$ negative on crossings. No claim about a Maxwell state follows. The older P5 hold **on the switch sign** is superseded: I independently get every cleared degree and leaf count below. From the reflected logistic derivatives my bounds before rounding up are $2.633,28.801,833.845$ (left-cell $g_st^{-j}\le j^j/T_{12}(j-4/3)$, then the four indicated cells). The switch loss is bounded by $(700/8+180\cdot5/4+16\cdot81/4+8\cdot952)/50000=.16505<4/22$ in units $z^5$. Thus the actual step preserves $\mathcal N_0$; the $q\ge0$ continuation follows from $\mathcal N(q)=(1+q)\mathcal N_0-q\mathcal N[G]$ with $\mathcal N[G]\le0$. This is NEC of the **sum**, not of the field. R22v3M1's stronger DEC question is addressed separately below. Distinctions in R22v3P1/P2 retained; M2 is a companion citation issue. The Cauchy-time argument and continuation of the other causal types must still be read as analytical; the $C^0$ claim depends on timelike completeness as well as GH.

**E1/E12, R17a–c.1.** [Jet v4](lorentz-jet-rigidity.md) 657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd. The $3/11$ formal implication and analytical $1/2$ are separate. At the latter cutoff the null corner of the quadratic form is $y=3/5,z=-3/5$; there $e_L=4/5,h_L=2$ and the form reduces to $5s_f^2/3$. This alone does **not** imply rigidity. The tail argument supplies the missing step: bounded $m_L$ makes a visit to a sufficiently thin strip about $\lambda_J=0$ monotone with slope magnitude at least $1/2$; there can be at most one zero by strict increase of the chord argument. Hence $a_J$ is bounded on both distant tails. A monotone nonzero $Y_J$ has an adverse tail separated from zero; an infinite limit would contradict bounded $\log f$. The resulting uniform continuity of the form and its finite integral force convergence to zero without assuming continuous $p_4$. At the exceptional limit, $\dot\theta_L$ and $\dot m_L$ must tend to zero because their right sides converge and the functions converge. Since $\beta X_L\to-1/8$, this forces $a_J\to-2t_*$ and $m_L\to-t_*/2$, inconsistent with $\beta(m_L+X_L)\to-1/24$. This is a sufficient range, **not sharp**. One single-valued profile, a two-ended unbroken nonzero-slope chord and affine rescaling are essential; the stereographic constant-argument line at $\alpha=\beta=L_0^2/48$ with $F=7/8$ evades the chord premise. The $3/4$ products do not meet the integrability test. I do not transfer the later $15/26$ proposal, gradient-attaining throat or boosted frame tests (R17v4E1–4/P1).

**P3/P6, R2/R5/R9, S10.** With $8\pi G_N$ absorbed, $[\alpha]=[\beta]=L^2$, the traces are $-6\Box R,E_4/2$. Moving $+\kappa\int R^2\sqrt{-g}$ right gives $+16\pi G_N\kappa H^{(1)}$, so $\Delta\alpha=-96\pi G_N\kappa$. At fixed effective law the $+12\to-18$ switch subtracts $n_1/(1152\pi^2)$ from $\kappa$. The $+12$ central scale $540\pi/(43n_1)$ needs 40 vectors below one, never enough at both infinite ends. For $-18$, $r=31/9$, multiplying the throat/bag scalar neck numbers by $20\pi$ and the Ricci numbers by $360\pi/62$ gives the limiting component thresholds 1006 and 1007 vectors respectively (62330 and 62408 for the tuned scalar counts). These are specific curvature tests, not bounds in all frames or on all derivatives. The transverse mirror bound is not a slow-variation regime; neither negative-$\beta$ row matches the nonnegative lists. In each of the six witness domains a negative $G$ average and pointwise residual NEC force pointwise failure somewhere of **all four** tests for $G$ and net $Q$. Ambient failures here persist by restriction. At $\beta=0,c<3$ the cutoff comparison controls $\int \chi^2G_{kk}$ from below by $-\int (\chi')^2$, which dilates to zero under the integrability assumption. This does not dispose of the pure Euler axis. The zero gravitational term passes all four; negative-$\beta$ state splits remain unknown. The tables properly say residual, not automatically realized matter, and no order-reduced solution follows from small Ricci eigenvalues.

## 3. Separate 19:00 supplement: A02g.4–6

[Lines 1–65](../../logs/20261228T190002Z.md#L1-L65) including the last blank, verified SHA-256 **676a77d366edb7a822bf01b2bc7aaf9bc017f3beabf7ddbe1dd80339577486df**. **Supported analytically in the stated normalization**, not a new v4 or comparator result.

1. Here $U=e^{-2W}$, not $e^{-W}$. Starting with $G_{ss}=-2[(b-a^2)p^2+aL]$ and the mixed contraction $U[(2(b-a^2)p)^2-2(b+2a^2)G_{ss}]$, subtract $2RG_{ss}/3$. All $L$ terms combine to $-4UabL$. Integrating once with weight $U$ gives exactly the second moment tested below. Compact support eliminates the affine Hessian. If $b$ reached $1/3$, $|R|\ge2e^{-2/3}>1$ there. Thus $D_Fb/a-b-3a^2>1/3$; at the worst $q/d=-9/31$ the field bracket exceeds $22/31+1-146/93=13/93$. The negative field result needs the count restriction, not residual positivity.
2. At $d_*=31/6$ the sum ratio is $1-\langle H\rangle$. Its first term is $-(35/12)t\int h(h')^2/\int(h')^2$. Multiplying the negative leading total gives **positive** $35t^3\int h(h')^2/6$, not zero. The independent contraction below approaches this coefficient.
3. At $d=d_*-10^{-4}$, $2\varepsilon/\exp(1)<.000589$; the looser $.0006$ suffices for $3dUb<.00934$ and $6U(b+a^2)<.00362$. The lower derivative estimate for $H$ exceeds $2.63$. Logarithmic differentiation of the normalized weight gives precisely the covariance with $F(\log B)'/t$; its numerator is increasing since $4\gamma/(1+2\gamma F)^2-2-8\gamma F>0$. Rescaling $s^2/(1-s^2)$ gives the factor $(2/3)^{3/2}$ from the Jacobian and power, and at least that again from the remaining factor; hence the claimed $>.109$. The two bounds $6\cdot10^{-5}/\exp(1)$ and $2.5(.0008)(.109)$ bracket the required excess. There is exactly one **offset** (not one geodesic), numerically $\xi\simeq-1.83754$, and opposite signs at fixed effective law. The shrinking-ceiling sequence changes that law. The unshifted ratio $31/9$ does not exhibit this phenomenon. The split presupposes a finite term; it is not a vacuum construction.

## 4. Separate appended DEC test: A07i.4o–p

[Lines 66–100](../../logs/20261228T190002Z.md#L66-L100), verified cumulative SHA-256 **bfb17fe81357033588aa4e5236a1c6ea9c21848bf568de3d5468ec35f417f63d**. **Independent support for the sharp cap curve under $r\ge1,\ 0\le x=50000e\le1,\ 8er\le1$.** Not the R20 threshold. Do not transfer to the manuscript without the separate physical assessment. I did not use a supplied program.

For $c,d,l$ denoting $zu',z^2u'',z^3u'''$ *in this computation*, substituting the mixed Ricci and Hessian directly gives

$$
\Delta=z^2(4u+c)+64u+8c-40d-8l+u[-48u-24c+40d+8l-16r(u+c)]+4cd.
$$

This agrees with $(-2P-zP')/3$. With the shifted baseline above and $u-c/2\ge0$, residual DEC reduces to $\Delta\ge0$. Off the step the derivative after subtracting the pure cap and dividing by $S$ is $-16[(1+j)S+ez^2(4+j)]$: before the step $e=0,j<-3$, after it $j<-6$. My integer test gives **all six** strict outside barriers at $8.435$. On the step I used a different interval implementation, directly differentiating this quadratic in the scaled jets, $D c_i=i c_i+c_{i+1}$ for $D=z\partial_z$, testing convexity by $D^2-D$. The step endpoints use the vanishing jets, not the interior formula at zero. The program bounds $u+c<0$ (so $\partial_r\Delta>0$), the cubic barrier globally off the core, and both strict inequalities on the core. Thus the outgoing threshold is in $(8.43573504,8.43573505)$ and the largest-cap one in $(8.56739998,8.56739999)$; at $8.5$, DEC holds just for $x\le x_*$ with $0.54284723<x_*<0.54284724$. The maximum of the *tripled* four cubic controls at the test point is below $-.00663$. The opposite signs for all six endpoint minima reproduce the claimed outer brackets for $r_*(0),r_*(1),x_*(8.5)$; my enclosures are slightly wider than the journal's **values** and do not certify its last rounded digits. The barrier excludes roots outside the core at threshold. Strict convexity gives a unique interior minimizer, $\partial_r\Delta\,\partial_t^2\Delta>0$ gives local analytic continuation, and $-\partial_x\Delta/\partial_r\Delta>0$ gives strict increase. This proves the outgoing branch never dominates the incoming one. “Single” here refers to a radial location, not an isolated spacetime point. At $x=0$ this is the limiting common profile, not a positively capped geometry.

## 5. External gates and source checks

**M6, R1/R8, S12.** I compared the [immutable public files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) with the original checkout, not merely the proof index: 95 matching files for A.1's ten entries, 75 hashed inputs plus ten checksum lists and ten receipt files. These include Challenge.lean, statements where used, Main.lean and the bag's component modules, lakefile, manifests, toolchain and comparator configs. The 20 accepted exit-zero records bind the indicated Challenge/Main hashes. In A.1 order, plain/paranoid pairs are 139/140, 374/376, 166/185, 176/186, 164/184, 170/171, 188/190, 174/175, 144/145, 88/95. Sorting **plain finish times** gives 88, 139, 144, 164, 166, 170, 174, 176, 188, 374, as in A.3. The comparator maps the indicated named targets between Challenge and Main, nanoda enabled; standard allowed axioms Classical.choice, Quot.sound, propext. [Manifest example](../proofs/anec-wgh-full/lake-manifest.json): common Lean v4.35.0, resolved revisions (not mutable input branches):

```text
mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop 4a174c490d8707121c4a9290800489f105d85e07
Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

[Chart definitions](../proofs/anec-wgh-full/Challenge.lean#L104-L271) require the whole affine line, AC timelike exclusion and $L^1$ integral, real mixed eigenvalues (not a component norm), chart Cauchy endpoint condition. [Shifted wave](../proofs/anec-m2gh-dswave/Challenge.lean#L273) has two counterclaims; the construction, not mere logical conjunction, supplies the common metric. [Bag](../proofs/anec-wedge-bag/Challenge.lean#L223-L283) has causal WEC and global null initial-data continuation, not the GH conjunct. [Kernel](../proofs/anec-wedge-bag-k1/Challenge.lean#L63) has no shifted-field or sharp-DEC test. [Lorentz](../proofs/anec-small-lorentz/Challenge.lean#L36-L58) checks a jet implication and three constant-witness facts, not the 4D coverage argument; the [plane proof](../proofs/anec-small-plane/src/Main.lean#L11-L181) occurs as copied text, not a theorem import. A.1 matches this scope. Public exported inputs are accessible; that is **not** independent clean verification. No build, Lean replay, restored historical dependencies, checker binaries, ordered pre-backfill changes or authenticated run environment established here. Historical material without those artifacts is internal/unreplayed. S12a: this role only; require independent same-digest physics and fresh review after changes. S12b and R11c remain partial; R8/S12c human review open.

**S11 and source-dependent limits.** Numbers refer to the draft. My checks of the primary texts concern the following passages, not every historical attribution:

- [1](https://arxiv.org/pdf/0705.3193) (1), Condition 1 prints strict positivity and self-consistency; [4](https://arxiv.org/pdf/1002.4689) (22) combines classical and quantum parts. [5](https://arxiv.org/pdf/2106.09037) §4 Lemmas 1–2 require the specified direction of completeness transfer and a complete zero-null-curvature background for the constant-factor argument. [6](https://arxiv.org/pdf/1507.00297) §II (3)–(5), Theorem 1 needs null convergence, curvature/derivative bounds, causal isolation and uniform negativity in a tube for minimal coupling; not this residual or one conformally coupled line.
- [2](https://arxiv.org/pdf/gr-qc/9602052) (2.8)–(2.9), [3](https://arxiv.org/pdf/0910.5925) (3), (28)–(35), (37)–(39): $d\bar\lambda=\Omega^2d\lambda$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\beta_{\rm UO}=-1/(5760\pi^2)$, $\gamma=-2\beta_{\rm UO}$. The integrated Hessian needs a boundary check. Their Gaussian is not the compact uniform-cap argument. [17](https://arxiv.org/pdf/0806.0803) Definitions 1.1–2 and Lemmas 2.1–4 support the scalar field/test weights one/three and microlocal transfer, not a unique stress or Maxwell transport.
- [8](https://arxiv.org/pdf/hep-th/0307187) (12)–(15), [9](https://arxiv.org/pdf/hep-th/0010232) (2.2)–(2.11), especially after (2.8), [13](https://arxiv.org/pdf/0712.2786) (2.2)–(2.4), (3.3)–(3.9), [19](https://arxiv.org/pdf/1607.01699) (2.6)–(2.15): distinguish the variation sign, Euclidean positive de Sitter convention, Dirac versus Majorana, vector ambiguity and the independent radiation integration constant. The latter flat-FRW density check does not fix the full non-FRW stress. [11](https://arxiv.org/pdf/gr-qc/9211002) (3.6)–(3.11) treats radiation by lower-order substitution, including division by the expansion rate; not a justification at a turn. [12](https://arxiv.org/pdf/0708.0411) (3),(5)–(8), [25](https://arxiv.org/pdf/2003.01815) (83), [26](https://arxiv.org/pdf/0909.5539) (1)–(2),(19)–(20): match fluid conventions and the positive divisor before comparing Hessian tests; the Euler correction is not the action derivative.
- [14](https://arxiv.org/pdf/hep-th/0612068) (16)–(20), [15](https://arxiv.org/pdf/1601.03682) (VII.2)–(VII.6), [16](https://arxiv.org/pdf/2509.04049) (1)–(9), [18](https://arxiv.org/pdf/hep-th/9909130) (2.1)–(2.4),(3.1)–(3.2): compare the AdS wave sign, opposite-signature scalar-flat radius, static spherical ansatz and a source-free wall operator respectively, not solutions of this same residual problem. [20](https://arxiv.org/pdf/1704.00353) Theorem 1 needs smooth timelike completeness and GH, not just a complete sheet. [22](https://arxiv.org/pdf/gr-qc/9503020) (24)–(25) is a horizon expansion. [23](https://arxiv.org/pdf/1707.09058) (1.1), Definition 1.3, Theorem 1.6(i), (4.7) and §5 after Lemma 5.2: the printed extra weighted-completeness range omits finite five; the proof's conformal-metric step still needs justification. [24](https://arxiv.org/pdf/math/9909158) Theorem 4.1 requires null completeness, geometric null convergence and a null line, not a sign on one chord. No unconditional splitting inferred.
- S11a **open**: Fischetti–Hartle–Hu, Anderson and Starobinsky originals unchecked, likewise [7] and [21]. [10] scan gave no readable equations here. S11b comparison limited to the indicated editions; no reliance on disputed radiation signs, equation-level authentication of Simon or absolute priority claim.

## 6. Attached independent calculation

**Reproduction.** Save the single JavaScript block as review5.js and run `bun review5.js` (Bun 1.4.5, no inputs/packages/network). I executed this source in an isolated Bun evaluation; output below. No project scripts or journal code were run. The blocks are separate local scopes. The following are my assumptions and interpretation:

1. $|\alpha|=1$ in the pulse calculation. Positive-half composite midpoint doubled, 4096 panels (1024 for the approximate root), compact exponential envelope; the first two rows print ceiling, amplitude, $I,K$. Then $I,K,$ sum and field for $d=7$, the two offsets at $d_*-10^{-4}$ and the critical case, with independent integrated-moment discrepancy checks. The mirror uses its own homothety and $m=5/2$. The throat derivative's numerator divided by $w^2$ has increasing series (negative inverse powers, positive coefficients above the constant); numerical bisection checks the stationary point, not the paper's exact rational endpoints. Then vector/scalar thresholds, step bounds and branch moment estimates. These floating-point checks are not proofs by sampling.
2. Exact integer block: $a=2w$, $Z=2z$, $B=2b_{\rm c}$, $H=200000 B^6$ clears the jet. At $L=1$ the mixed Ricci numerators in units $1/(2z^2)$ are $m=3c,n=4u+c$, trace $R=m+3n$ **in those units**. Differentiating that trace including $z^{-2}$ gives $h=6d+6c-24u$. In units $1/(4z^4)$ the Hessian entries are $2p,2q$, $p=(1-u)(6l-36c+72u)-ch/2$, $q=(1-u)h$. I used (1) with $\alpha=-8$, $\beta=8r$, code argument $1000r$; T is $48000H^2z^4$ times a mixed residual entry. Take normal minus slice for the shifted baseline or minus both for DEC. Remove the pure cap exactly, extract the constant and linear coefficients after division by $S$, and test endpoints of the Taylor enclosures. In the middle baseline test $6000Z^5=48000\cdot4z^5$. After cancelling $B^6$, at most degree 11 before the extra Taylor clearing (at most 10 more). Integer forward differences at 24 consecutive arguments therefore suffice. The coefficient signs of $(1+t)^nP((l+ht)/(1+t))$ are Bernstein signs, without normalization. Rows are degree/leaves/max depth for v4's four pairs then the three new DEC pairs.
3. Switch intervals: ordinary binary64 arithmetic, expanded by $6\cdot10^{-16}$ relative plus $10^{-280}$ per rounded operation (more than a unit roundoff with padding near zero); small factorials and binomials exact. Exponentials use reciprocal Taylor order 23 on $[0,1]$ with tail $<10^{-23}$, then power 32. For $s\le1/32$ use $\theta\le e^{32/31-1/s}$ on the reflected small side; differentiating through three gives the conservative $2(i+1)!s^{-2i}$ prefactor, and $s^{-2i}e^{-1/s}$ increases there. Fifth derivatives needed only in the interior. The decimal core boundary is covered from both sides. The last rows show enclosing-cell extrema scaled by $10^9$ (printed endpoints rounded, not additional exact inequalities), in lower/upper order for outgoing ratio, maximum-cap ratio and cap fraction at $8.5$. Bisection uses certified derivative signs plus a mean-value correction on the enclosing cell. This numerical interval argument assumes ordinary correctly rounded elementary arithmetic, not trusted kernel reduction.

```js
{
function pulse(r,t,n=4096){
  const g=1/8+r/6,q=-9*r/31; let I=0,J=0,H=0,M=0,Y=0,L3=0;
  for(let i=0;i<n;i++){
    let s=(i+.5)/n,o=1/(1-s*s),p=-2*s*o*o,l=-2*(1+3*s*s)*o**3;
    let F=t*Math.exp(-o),U=Math.exp(-2*F*(1+g*F)),a=F*(1+2*g*F),b=F*(1+4*g*F),c=b-a*a;
    let ss=-2*(c*p*p+a*l),sv=b+2*a*a,sx=-2*c*p,R=-6*U*(b+a*a);
    I-=2*U*(a*p)**2;J+=U*R*ss;H+=U*(U*(sx*sx-2*ss*sv)-2*R*ss/3);
    const w=U*(a*p)**2,d=(1+8*g*F)/(1+2*g*F);
    M+=w*U*(d-b-3*a*a);Y+=w*U*(d+((1+4*g*F)/(1+2*g*F))**2-5*b+a*a);
    L3+=Math.exp(-3*o)*p*p;
  }
  let e=2/n;return [I*e,J/I,(I+(1+q)*J/3)*e,(q*J/3-r*H)*e, J/I+12*M/I,H/I-4*Y/I,L3*e];
}
const a0=31/6, r0=a0-.0001;
for(let r of [1,31/9]){
 let a=0,b=.002;for(let i=0;i<55;i++){
  let s=(a+b)/2,g=1/8+r/6,A=s+2*g*s*s,B=s+4*g*s*s,V=Math.exp(-2*s*(1+g*s));
  if(V*Math.max(6*(B+A*A),3*r*B,r*(B+2*A*A))<.01)a=s;else b=s;
 }
 let t=a*Math.E/2; console.log([a,t,...pulse(r,t).slice(0,2)].map(x=>x.toPrecision(9)).join(' '));
}
for(let [r,t] of [[7,.0001],[r0,.00001],[r0,.0008],[a0,.00001]]){
 const y=pulse(r,t);console.log(y.slice(0,4).map(x=>x.toPrecision(8)).join(' '));
 if(Math.abs(y[4])+Math.abs(y[5])>1e-10)throw Error('moments');
 if(r===a0)console.log('critical ratio',(y[2]/(t**3*y[6])).toFixed(5));
}
let a=-6,b=0;for(let i=0;i<38;i++){let x=(a+b)/2;if(pulse(r0,.0008*Math.exp(x),1024)[2]>0)b=x;else a=x}
console.log('offset',a.toFixed(7));
}
{
let mir=0;
for(let i=0;i<4096;i++){
 let s=(i+.5)/4096,o=1/(1-s*s),y=.05*Math.exp(-o),w=y-4.25*y*y;
 mir+=Math.exp(-2*w)*(-2*s*o*o*y*(1-8.5*y))**2;
}
console.log('mirror',(-4*mir/4096).toPrecision(10));
}
{
const P=w=>248*w**3+492*w*w-262*w-407,Q=w=>-384*w**3-1088*w*w-352*w+368;
function d(w){return 1-(Math.exp(2*w)*P(w)+Q(w))/(128*(1+w))}
let lo=0,hi=2;
for(let i=0;i<50;i++){
 const w=(lo+hi)/2,p=744*w*w+984*w-262,q=-1152*w*w-2176*w-352;
 if(Math.exp(2*w)*((1+w)*(p+2*P(w))-P(w))+(1+w)*q-Q(w)<0)lo=w;else hi=w;
}
console.log('throat',lo.toFixed(11),d(lo).toFixed(10));
for(const y of [16,801/50]) console.log(Math.ceil(y*20*Math.PI),Math.ceil(y*1240*Math.PI));
}
{
const T=x=>{let z=1;for(let n=12;n>0;n--)z=1+z*x/n;return z};
const m=n=>n**n/T(n-4/3); const A=10/9;
let maxima=[A*m(4)/16,A*A*m(4),Math.max(6*(82/81)*m(4)+A**3*m(6),6*A*m(5)+A**3*m(6)/2)];
let cells=[.25,.27,.3,.35,.5];for(let i=1;i<5;i++){
 const t=cells[i-1],l=cells[i],p=1/t**2+1/(1-t)**2,q=2/t**3,d=6*(1/t**4+1/(1-t)**4);
 const z=T(1/l-1/(1-l)),g=z/(1+z)**2;
 maxima=[g*p,g*Math.max(p*p,q),g*Math.max(d+p**3,3*p*q+p**3/2)].map((x,j)=>Math.max(maxima[j],x));
}
console.log(maxima.map(x=>x.toFixed(5)).join(' '));
const U=1/21.5**2+(5/6+1/4)/1.5**3+(5/3+1)/(2*1.75**2);
const B=8*(4/9)*(5/2)/(1.5**4)*(29/60)-8*(4*U+2)/50000;
console.log(U,B,B/U);
console.log(.48*2.5*(1-(4.2+10/3)/12)/(1.5**6), (11/4)**2/(2*1.95**3*.6*24));

}
{
function scaled(a,J,r,cap) {
  const Z=a+3n,B=40n-a,H=200000n*B**6n,D=B*B+2n;
  const w=cap*Z*Z*B**6n;
  const u=J*H+w,c=-200000n*J*Z*D*B**4n+2n*w,
    d=200000n*J*Z*Z*(D*D-4n*B)*B**2n+2n*w,
    l=-200000n*J*Z**3n*(D**3n-12n*D*B+12n*B*B);
  const m=3n*c,n=4n*u+c,R=m+3n*n,h=6n*d+6n*c-24n*u,
    p=(H-u)*(6n*l-36n*c+72n*u)-c*h/2n,q=(H-u)*h;
  const T=(v,j)=>3000n*H*Z*Z*(2n*v-R)-8000n*(8n*(j-p-3n*q)+R*R-4n*R*v)
    +8n*r*(12n*v*v-8n*R*v+3n*R*R-6n*(m*m+3n*n*n));
  return r ? -T(m,p)-T(n,q) : T(m,p)-T(n,q);
}
const fact=n=>n<2?1n:BigInt(n)*fact(n-1);
function cleared(a,r,e,j,mid) {
  const b=40n-a,z=a+3n,u=a*(20n*b+1n),d=20n*b;
  let P=0n,Q=1n;
  if(j===16){P=1n;Q=16n} else if(j!==0){
    let h=Math.abs(j),v=j<0?-u:u;Q=fact(h)*d**BigInt(h);
    for(let i=0;i<=h;i++) P+=fact(h)/fact(i)*v**BigInt(i)*d**BigInt(h-i);
    if(j>0)[P,Q]=[Q,P];
  }
  const t=(s,x)=>scaled(a,s,r,x),quad=(t(1n,0n)+t(-1n,0n))/2n;
  let core=t(1n,e)-t(0n,e)-quad;
  if(mid) core-=6000n*z**5n*(200000n*b**6n)**2n;
  const v=core*Q+quad*P;if(v%b**6n) throw Error('division');return v/b**6n;
}
function test(r,e,j,L,R,mid=false){
  let vals=Array.from({length:24},(_,a)=>cleared(BigInt(a),r,e,j,mid));
  let coeff=[],prod=[1n];
  for(let k=0;k<24;k++){
    const g=vals[0]*fact(23)/fact(k);
    coeff.push(0n);for(let i=0;i<=k;i++)coeff[i]+=prod[i]*g;
    vals=vals.slice(1).map((v,i)=>v-vals[i]);
    prod=[...prod,0n].map((v,i)=>(prod[i-1]||0n)-BigInt(k)*v);
  }
  while(coeff.at(-1)===0n)coeff.pop();const n=coeff.length-1;
  function check(l,h,d,level){
    let p=[coeff[n]],q=[1n];
    for(let i=n-1;i>=0;i--){
      q=[...q,0n].map((v,k)=>d*(v+(q[k-1]||0n)));
      p=q.map((v,k)=>l*(p[k]||0n)+h*(p[k-1]||0n)+coeff[i]*v);
    }
    if(p.every(v=>v>0n))return [1,level];if(level>12)throw Error('sign');
    const [a,b]=check(2n*l,l+h,2n*d,level+1),[c,f]=check(l+h,h*2n,2n*d,level+1);
    return [a+c,Math.max(b,f)];
  }
  return [n,...check(BigInt(L),BigInt(R),1n,0)].join('/');
}
for(const [r,e,L,R,js] of [[0n,0n,0,1,[-3,4]],[0n,0n,1,3,[0,2]],
  [0n,0n,3,40,[0,16]],[0n,1n,3,40,[0,16]],[8435n,0n,0,1,[-5,2]],
  [8435n,0n,3,40,[0,2]],[8435n,1n,3,40,[0,2]]])
  console.log(js.map(j=>test(r,e,j,L,R,L===1)).join(' '));
}
{
const pt=a=>[a,a],up=a=>a+Math.abs(a)*6e-16+1e-280;
const all=(a,b)=>[-up(-a),up(b)],neg=([a,b])=>[-b,-a];
const plus=([a,b],[c,d])=>all(a+c,b+d),add=(...as)=>as.reduce(plus);
const mul=([a,b],[c,d])=>all(Math.min(a*c,a*d,b*c,b*d),Math.max(a*c,a*d,b*c,b*d));
const sc=(a,b)=>mul(pt(a),b),inv=([a,b])=>{if(a<=0)throw Error('pole');return all(1/b,1/a)};
function pow(x,n){let p=pt(1);while(n--)p=mul(p,x);return p}
const f=n=>n<2?1:n*f(n-1),C=(n,j)=>f(n)/f(j)/f(n-j);
function ex(v){if(v[0]<-.01||v[1]>32)throw Error('range');
  const w=sc(1/32,[Math.max(0,v[0]),v[1]]);let p=pt(1);
  for(let k=23;k>0;k--)p=plus(pt(1),mul(w,mul(p,inv(pt(k)))));
  return pow(inv(plus(p,[0,1e-23])),32);
}
function jets(t,n){const z=plus(pt(2),t),b=plus(pt(19.5),neg(t)),h=inv(b),w=plus(t,pt(.5));
  const S=[ex(plus(sc(2,w),mul(w,mul(h,inv(pt(20))))))],a=plus(pt(1),neg(t));
  const m=t[1]<=.5?t:a,ref=t[1]>.5;let T=[];
  if(t[1]<=1/32||t[0]>=31/32){for(let j=0;j<=n;j++){
    const e=2*f(j+1)*32**(2*j)*1.1e-13;T.push(j?[-e,e]:[0,e]);}}
  else {const i=inv(m),l=inv(plus(pt(1),neg(m))),u=ex(plus(i,neg(l)));
    T=[mul(u,inv(plus(pt(1),u)))];let g=[];
    for(let j=0;j<n;j++){
      let v=T[j];for(let k=0;k<=j;k++)v=plus(v,sc(-C(j,k),mul(T[k],T[j-k])));g.push(v);
      let y=pt(0);for(let k=0;k<=j;k++) y=plus(y,sc(C(j,k)*f(k+1),
        mul(g[j-k],plus(sc((-1)**k,pow(i,k+2)),pow(l,k+2)))));T.push(y);
    }
  }
  if(ref) T=T.map((v,j)=>j?sc((-1)**(j+1),v):plus(pt(1),neg(v)));
  for(let j=0;j<n;j++){
    let y=sc(-2,S[j]);for(let k=0;k<=j;k++)y=plus(y,sc(-C(j,k)*f(k+1),mul(S[j-k],pow(h,k+2))));S.push(y);
  }
  const J=[],H=[];for(let k=0;k<=n;k++){
    J.push(mul(pow(z,k),S[k]));H.push(mul(inv(pt(50000)),add(mul(pow(z,k+2),T[k]),
      sc(2*k,mul(pow(z,k+1),T[k-1]||pt(0))),sc(k*(k-1),mul(pow(z,k),T[k-2]||pt(0))))));}
  return [mul(z,z),J,H];
}
const comb=(a,b,k)=>a.map((u,i)=>plus(u,mul(k,b[i])));
const D=a=>a.slice(1).map((v,i)=>plus(v,sc(i,a[i])));
const A=(z,[u,c,d,l])=>add(mul(z,plus(sc(4,u),c)),sc(64,u),sc(8,c),sc(-40,d),sc(-8,l));
const B=([u,c],[v,p,q,s],r)=>add(mul(u,add(sc(-48,v),sc(-24,p),sc(40,q),sc(8,s),
  sc(-16,mul(r,plus(v,p))))),sc(4,mul(c,q)));
const grad=(z,v,h,r)=>add(A(z,h),B(h,v,r),B(v,h,r));
const val=(z,v,r)=>plus(A(z,v),B(v,v,r));
const deriv=(z,v,r)=>plus(grad(z,v,D(v),r),mul(sc(2,z),plus(sc(4,v[0]),v[1])));
function convex(z,v,r){let p=D(v),q=comb(D(p),p,pt(-1));return add(grad(z,v,q,r),sc(2,B(p,p,r)),
  mul(z,add(sc(8,v[0]),sc(2,v[1]),sc(16,p[0]),sc(4,p[1]))));}
const dec=a=>all(a,a),r0=dec(8.435),dr=dec(.098);
function controls(z,j,h){const a=val(z,j,r0),c=(u,v)=>sc(-16,mul(dr,mul(u[0],plus(v[0],v[1]))));
  const b=plus(grad(z,j,h,r0),c(j,j)),d=add(B(h,h,r0),c(j,h),c(h,j)),k=c(h,h);
  return [sc(3,a),plus(sc(3,a),b),add(sc(3,a),sc(2,b),d),sc(3,add(a,b,d,k))];}
function cover(lo,hi,core,n=0){let [z,j,h]=jets([lo,hi],core?5:3),v=comb(j,h,[0,1]),r=[8.4349,8.5701];
  if(plus(v[0],v[1])[1]<0&&(core?(grad(z,v,h,r)[1]<0&&convex(z,v,r)[0]>0):controls(z,j,h).every(x=>x[0]>0))) return 1;
  if(n>18)throw Error('unresolved '+lo);let mid=(lo+hi)/2;return cover(lo,mid,core,n+1)+cover(mid,hi,core,n+1)}
const cuts=[0,1/32,.15,.25,.5,31/32,1];
console.log('barrier max (triple)',Math.max(...controls(...jets(dec(.2273),3)).map(x=>x[1])).toFixed(7));
console.log('leaves',cuts.slice(1).map((x,i)=>cover(i===2?0.14999999999999997:cuts[i],i===1?0.15000000000000002:x,i===2)).join(' '));
function minAt(x,r){let a=.15,b=.25;
  const j=t=>{const [z,u,h]=jets(t,4);return [z,comb(u,h,dec(x)),dec(r)]};
  if(deriv(...j(pt(a)))[1]>=0||deriv(...j(pt(b)))[0]<=0)throw Error('bracket');
  for(let i=0;i<27;i++){let m=(a+b)/2,[l,h]=deriv(...j(pt(m)));if(l>0)b=m;else if(h<0)a=m;else throw Error('indeterminate');}
  let d=deriv(...j([a,b])),e=up(Math.max(-d[0],d[1])*(b-a));
  let [lo,hi]=plus(val(...j(pt((a+b)/2))),[-e,e]);console.log((lo*1e9).toFixed(4),(hi*1e9).toFixed(4));}
for(const [x,r] of [[0,8.43573504],[0,8.43573505],[1,8.56739998],[1,8.56739999],[.54284723,8.5],[.54284724,8.5]])minAt(x,r);
}
```

**Observed output**

```text
0.00166621204 0.00226461696 -0.00000419988623 5.99733933
0.000967001835 0.00131429176 -0.00000141524223 6.00146694
-8.1921468e-9 6.0004455 8.7219283e-9 -1.9608755e-7
-8.1917661e-11 6.0000274 -4.3829739e-15 -1.4471840e-9
-5.2439890e-7 6.0021855 1.6055612e-10 -0.0000092642069
-8.1917661e-11 6.0000274 3.7357001e-16 -1.4472120e-9
critical ratio 5.83324
offset -1.8375443
mirror -0.001762518035
throat 0.72948679570 8.4504818314
1006 62330
1007 62408
2.63253 28.80018 833.84443
0.7585251355114087 0.8478456641693313 1.1177555290869845
0.0392135345221765 0.035413517497672665
15/2/1 17/2/1
11/1/0 15/1/0
9/7/6 9/7/6
11/7/6 11/7/6
19/1/0 13/1/0
9/7/6 13/7/6
11/7/6 15/7/6
barrier max (triple) -0.0066311
leaves 8 131 1011 488 76 1
-9.5939 -9.4831
20.4845 20.5928
-27.6963 -27.5780
5.3293 5.4476
0.6063 0.7212
-3.7291 -3.6142
```

**Decision:** correct R24v4M1–2, address M3–4 and preserve the analytical/formal boundaries. Neither supplement supplies the independent historical replay, physical matter realization or human specialist review. Hold submission.
