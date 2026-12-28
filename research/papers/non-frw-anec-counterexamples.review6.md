# R24 · Physics review of the non-FRW synthesis, v4

<!-- review: physics cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c -->

**Verdict: revise and hold submission. Independent adversarial agent review, not human peer review.** The six negative averages concern the Einstein tensor of an unreduced local equation. I find no counterexample here to the physical self-consistency conjecture. The two small examples live on proper lenses and fail the joint derivative test even at arbitrarily small amplitude. The all-null bag has neck amplitudes $803/75,801r/50$ and a negative null multiplier. One cannot combine the best hypotheses of different examples. The unrestricted ambient-embedding statement needs correction. The proposed slow test also has a strong global consequence not stated in the paper. Neither issue invalidates the six specified witnesses.

**Bytes checked.** [Draft](non-frw-anec-counterexamples.md) SHA-256 `cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c`. The prior evidence copy is v3 `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967`, reviewed in [3](non-frw-anec-counterexamples.review3.md) and [4](non-frw-anec-counterexamples.review4.md); [1](non-frw-anec-counterexamples.review.md) and [2](non-frw-anec-counterexamples.review2.md) concern the reported v2 `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5`, not v4. I obtained report digest prefixes `c544a42f6c`, `0ed5dfbf9c`, `6398f45471`, `509ba4e012`. See [053](../../logs/053-review-non-frw-anec-counterexamples.md), [055](../../logs/055-review-non-frw-anec-counterexamples.md) and the [reopening](../../logs/20261228T050002Z.md#non-frw-reopening). I did not recover v2 bytes independently.

| Evidence used | Checked SHA-256 |
| --- | --- |
| [A02 v3](small-curvature.md) | `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322` |
| [R20 v5](cauchy-chart-counterexamples.md) | `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5` |
| [R22 v3](null-complete-bag.md) | `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b` |
| [R17 v4](lorentz-jet-rigidity.md) | `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd` |
| [Separate pulse supplement](../../logs/20261228T190002Z.md#one-lens-with-both-signs), lines 1–65 including final blank | `676a77d366edb7a822bf01b2bc7aaf9bc017f3beabf7ddbe1dd80339577486df` |
| [Same journal with separate cap supplement](../../logs/20261228T190002Z.md#a-sharp-cap-dependent-dec-test), lines 1–100 | `bfb17fe81357033588aa4e5236a1c6ea9c21848bf568de3d5468ec35f417f63d` |

## 1. Fresh objections and scope of the application

**R24v4P1 — restrict the embedding assertion (§2.1, line 187); fix “off-axis” (§3.3, line 387).** Smooth positive $U$ on $V$ suffices for the pullback, not for inclusion into the displayed smooth full-space metric. For example take $U=1-q_{\rm lens}(s)e^\xi$. It is positive throughout $V$ but $g_{yy}=U^{-2}$ diverges along $s=v=y=0,\ \xi\uparrow\log2$. There is no such smooth ambient tensor in those coordinates. State the inclusion for profiles with a smooth positive ambient continuation, as the four named profiles have. This test says nothing about other possible extensions. Also the mirror ray $v=y=0,\xi=1$ is off the central axis but complete: $\cosh1<2$. Say “rays outside the complete sheet,” not that off-axis rays hit the caps. On the full shifted wave, $\partial_v$ lines are complete and have zero contraction, including for the scalar split. The strict signs in (17) are for the $s$-varying fixed-offset generators, not every complete ray on that larger spacetime.

**R24v4P2 — the joint diagnostic excludes zeros much more strongly than a curvature-scale cutoff (§6.2).** For $B_*>0$, on a finite compact piecewise smooth path with tangent $\sum a^i e_i$ in a regular local frame, the proposed first-order test gives

$$
|(R\circ\gamma)'|\le 10^{-2} B_*^{-1/2}\sum_i |a^i|\,|R\circ\gamma|.
$$

Gronwall in both directions, patching frames, implies that on a connected chart $R$ is either nowhere zero with fixed sign or identically zero. A nontrivial smooth scalar pulse adjoining flat space fails for **every finite relative tolerance**, independently of the scalaron mechanism. Distinguish this exact restriction from a derivative expansion controlled by an absolute scale or by a global curvature amplitude. Conversely $R\equiv0$ tests no derivatives of traceless Ricci. Do not present the open problem as testing all components of curvature. The displayed limits $\pm1$ are additional genuine obstructions for these particular pulses. Even the contracted mirror first-order result is only $\alpha$-scaled: for $m_{\rm mir}=10^8$, $\xi=1$, the $B_*$-scaled limit is $m_{\rm mir}\tan^2\sigma_{\rm mir}\simeq9.766$, not tiny. The time component already fails at the support edge. The zeroth-jet mirror guard matters for spectral estimates; the $0.05$ quadrature illustration alone does not certify a small-curvature or DEC witness at that amplitude.

**R24v4P3 — restore the observer normalization before comparing magnitudes (§§3–5, 7).** The signs survive affine dilation, the numbers do not. With dimensionless wave coordinates and $g=Ae^{2w_p}\eta$, the incoming unit observer $A^{-1/2}\partial_t$ sees $-g(k,u)=\sqrt A/2$ for (7)'s clock. To set this energy to one multiply that clock by $\sqrt A/2$; the geometric integral becomes $2\mathcal I/\sqrt A$, and the stress integral has a further divisor $8\pi G_{\rm N}$. Replace $A$ by $k_{\rm mir}$ for the mirror. Its §3.3 SEC limit is in $g_1$ units; the physical unit-vector contraction has another $1/k_{\rm mir}$. In (11) make the implicit reference length for $s,\xi$ and $L_{\rm AdS}$ explicit (the arguments of the step and bump must be dimensionless). The throat clock $b\,dx$ has length squared, unlike (24)'s length clock. The central lens width is a coordinate gap, not a proper tube thickness. A comparison of energy budgets from those raw integrals would not follow.

**R24v4P4 — report the physical cost of the inverse source (§4.2; inherited R20v5P1) and local versus global positivity.** For $\delta_D=\beta-3\alpha$, $d\psi/d\chi=\sqrt{N_D}$ gives $|\psi|\sim2\sqrt{\delta_D Z_D}$; $\mathcal V=\rho_D-Z_D N_D/2\sim-\delta_D Z_D^2$. With $\Phi=\psi/\sqrt{8\pi G_{\rm N}}$, $V_{\rm phys}=\mathcal V/(8\pi G_{\rm N})\sim-\pi G_{\rm N}\Phi^4/(2\delta_D)$. The dimensionless negative quartic coefficients are $-180\pi^2/n_0$ at $\alpha=0$ and $-720\pi^2/n_0$ at $\beta=4\alpha$. This is an inverse solution, not a stable matter model. At the latter scalar tuning $f_{\rm shift}=2-\cosh^2\chi/2$. It exceeds one on the negative $\xi=0$ generator and is at least $2-\cosh^2(1)/2>0.80$ on the positive $\xi=-1$ generator. No zero on either line explains the sign difference; no global lower bound follows. The local $f$, the rank-one multiplier $F$ and the finite-action derivative $f_{\rm shift}$ are not interchangeable measurements of Newton's constant.

**R24v4P5 — narrow two physical generalizations (§§1.2, 3, 7).** The null block can matter for the Hessian, but in the (11) wave region $R$ is constant and $J_R=0$ even when $h''\ne0$; here it is the Ricci polynomial that cancels the wave. Replace “enters ... $J_R$” by a conditional statement. And (30) alone excludes negative $\beta$ for the listed nonnegative field counts, not a classification of every possible unitary theory. Say “outside the free-field dictionary” unless adding a separate positivity theorem with hypotheses. The §7 large-species warning about order-one curvature should refer to the strong examples, not the arbitrarily small pulse curvatures. Neither small eigenvalues nor many species supply bounds on omitted operators, stress fluctuations or stability.

## 2. Independent physical checks

I use the draft's signature and curvature sign. Here $D$ is the residual, $Q$ the net local term, $Q_q$ the field prescription and $\mathcal T=D+Q_q$. $A=-\alpha$ and $q_{\rm sh}=a_q/A$ are used only for $\alpha<0$. $\mathcal I[X]$ is the affine null integral of $X$. In the pulse calculation below $t$ is amplitude, $d=r$, $U_2=e^{-2W}$, not the paper's inverse factor $U=e^{-W}$. Cap calculations use $z=z_{\rm r}$ and $x=50000e$ as in the supplement, not proper normal distance.

**Counterterm.** The trace of (1) is $\alpha\Box R-\beta E_4/2$. With inverse-metric variation, $\delta S_{R^2}/\delta g^{ab}=-\kappa\sqrt{-g}H^{(1)}_{ab}$, giving $+2\kappa H^{(1)}$ on the stress side. Thus $\alpha=a_q-96\pi\ell_P^2\kappa$, not $a_q-48\pi\ell_P^2\kappa$; the latter factor applies to $\alpha_0=2\kappa$. Switching $+12\to-18$ at fixed net law decreases $\kappa$ by $n_1/(1152\pi^2)$; emulating that change by the action alone has the opposite sign. On a line with vanishing affine scalar derivative at the ends, $\mathcal I[\mathcal T]=\mathcal I[G]+(a_q-\alpha)\mathcal I[RG]/3$. It is not a pointwise identity. At zero subtraction the finite tensor satisfies all four tests. A single unshifted real scalar has $\alpha=\beta>0$ and misses every listed sector. The unshifted $-18$ vector gives $r=31/9,q_{\rm sh}=-1$; the $+12$ vector has $\beta/\alpha=31/6$, not a negative-$\alpha$ ratio. The count thresholds in the attachment are **neck or central** tests, not spacetime estimates. In particular at $-18$ the small pulse's $0.365/n_1$ scalar supremum does not bound the quoted $-2.414/n_1$ frame sample.

**Sources.** In A02 the transverse conservation law gives $H_\eta+P<0$ by integration from zero. The nondust stress has the canonical form with $d\varphi=\sqrt P\,p_c$, and the remaining transported null dust has nonnegative density $Q_pL_h$. The potential starts with mass squared $1/A$, i.e. $m\ell_P=\sqrt{360\pi r/n_0}$ for the retuned scalars; this engineered residual is distinct from the homogeneous mode of the higher-order trace equation. One can conditionally combine it with the scalar transport of §7.1 on the causally convex lens, not infer a Maxwell state or a controlled perturbative solution. The mirror's square completion uses **exact NEC** for the null remainder, not just a leading-order density. In (11) and the bag the flat open end obstructs smooth on-shell canonical scalars with positive target kinetic metric in the stated class: slice-null saturation forces each field normal, then regular ODE uniqueness from constant critical data prohibits the adjacent nonzero normal stress. This does not exclude general matter. In (18) the inverse potential only lives on the sampled field interval. Moreover a possible conserved traceless slice contribution with pressure $p_c^*/b^4$ and density $p_c^*/(3b^4)$ transferred to the field would dominate the original exponentially small residual tails. Positive $p_c^*$ destroys residual NEC there; negative $p_c^*$ makes the new pressure three times the density asymptotically and destroys DEC. This verifies the sensitivity argument, not state existence.

**Geometry and signs.** A nonconstant fixed-offset line gives (7) by integration of $2UU_{ss}$. Bounded $U^{-2}$ excludes a complete finite cut, even where $U$ is unbounded; bounded $v$ and the two tail limits then force the complete sheet, not an open family in spacetime. $\partial_v$ at fixed other coordinates has finite length in the lenses. In A02 the $C_p=0$ test has negative cubic on $[1,2]$, so choosing the $s$ component small violates NEC on the natural larger spacetime, not at every point just beyond the cut. The [stronger reach argument](../../logs/20261228T100002Z.md#transverse-continuation) is consistent: for a connected translation-preserving continuation with an incoming $q=dw/dl>0$, $v_*=dq/dl>0$ and negative normal pressure $\Pi$, conservation keeps $\Pi$ negative until a first $v_*=0$. There $2q\dot v_*=q^2+dq^4-\Pi/3>0$, impossible. Thus $\partial_\xi e^{-w}=-q\le-q_0$ limits coordinate reach. No unrestricted extension theorem follows. The mirror's opposite phase has negative transverse excess; both natural pulse continuations lose NEC. On the AdS continuation the negative $h''(0)$ multiplies a positive bracket immediately to the right, while the left horizon is a separate finite-affine end. A local AdS extension is not a global achronality check. In (13) $U^{-2}$ is integrable on either escaping transverse end, $R\to-\infty$ at any finite null exit; the broken-null argument forbids a regular connected $C^2$ enlargement, not incompleteness.

The planar cut in (18) has fixed-normal rays of finite past affine length. Global de Sitter slices preserve crossing achronality by $|d\zeta|<dT_{\rm dS}$ on timelike curves. Bounded normal speed and bounded fibre reparametrization rate on finite intervals give completeness; this changes topology, not the metric locally. In (21) the cone is included; intersecting straight lines with $\sigma>-1$ gives the pole cost $\int(1+\sigma)^{-2}d\sigma$, flat cost at infinity, or constant $\sigma$. The clocks and $d\sigma/ds=2a_*$ give $2|a_*|/L$ in (24)–(25), zero on constant-$\sigma$ lines. Causal convexity and achronality follow from the flat cones. The conserved quantity of §5.2 rules out finite-time escape of $\sigma$; at bounded $\sigma$ the linear system for $X,P_{\rm geo}$ has bounded coefficients. This supports analytical timelike completeness and the $C^0$ comparison, not an added root predicate. The neck curvature differs from (18): **R22 is not R20's extension.**

| Domain | $D$: NEC/WEC/DEC/SEC | $\mathcal T$ and other terms |
| --- | --- | --- |
| A02 lens; mirror lens | Y/Y/Y/N for sufficiently small pulses; both ambient N/N/N/N | A02 fixed splits N/N/N/N, including when the average is positive; mirror field interpretation unknown |
| AdS lens; ambient | Y/N/N/N; N/N/N/N | No free-field split here; unknown |
| Shifted wave, lens and full | Y/Y/N/N | Tuned scalar sum, field and finite term N/N/N/N. At zero net box the **sum** is positive on crossing generators, field negative centrally; at $\beta=4\alpha$ the sum changes sign with offset |
| Throat, planar and global | Y/Y/iff $r\ge r_*$ ($r_*\simeq8.45048$)/N | Sum Y/N/N/N for $q_{\rm sh}\ge0$, positive crossing; both separate terms N/N/N/N for $0\le q_{\rm sh}\le r$ |
| Bag | Y/Y/N through 8/N; higher DEC not classified by v4 | Same pointwise split ranges as throat. Crossing sum positive for $q_{\rm sh}\ge0$, field negative for $0\le q_{\rm sh}\le r$ |

Here $G,Q$ fail all four on every listed example: somewhere $Q_{kk}\le G_{kk}<0$ on the witness, and this local failure persists in the extensions. For unshifted benchmarks $\mathcal T=G,Q_q=Q,Q_{\rm grav}=0$; the last is Y/Y/Y/Y. Unlisted splits are not assigned signs. In (18), adding the pressure's linear coefficients $924,-672$ to $662,-1152$ gives $1586,-1824$. The quadratic beginning $19-392w+2590w^2$ has negative discriminant and the remaining coefficients are positive. Independently, for $a_q=\beta$ the [field-only proposal](../../logs/20261228T110002Z.md#further-findings-from-the-two-calculations) gives $4\beta\int(Z_{\rm th}+1)(Z_{\rm th}-2)S_{\rm th}^2 b^{-5}dx$. Replacing the decreasing positive factor $(Z_{\rm th}+1)/Z_{\rm th}^5$ by its value at two increases the signed integral; the remaining dimensionless integral is at most $\tfrac12\int(\sinh^2 u-1)\operatorname{sech}^4u\,du=-1/3$. Thus the scalar field alone is negative there too, not a conclusion from the neck alone. In (25) the core and adverse tail estimates for $(C_{\rm bag}-B_{\rm bag})/8$ give respectively $>0.03921$ and magnitude $<0.03542$; with the stated moment inequalities this yields $C>B>M>0$ per branch. A positive sum does not make its observer density positive.

## 3. Separate analytical evidence, not v4

### A02g.4–6: opposite signs on one lens

**Supported as an algebraic result.** In the supplement's amplitude convention put $a=F W_F$, $b=F a_F$, $p=(\log h)'$, $L_h=p'$. Directly from (3), the three Ricci entries $m=R_{ss}$, $n=R_{s\xi}$, $j=R_{sv}$ give

$$
m=-2(W_{ss}-W_s^2),\qquad n=-2(W_{s\xi}-W_sW_\xi),\qquad j=b+2a^2,
\qquad H^{(3)}_{ss}=U_2(n^2-2mj)-2Rm/3.
$$

The affine integrand for a covariant $ss$ component carries another $U_2$. Substitution gives $-4U_2[(b-a^2)a^2p^2+abL_h]$ before that factor. Integrating the $p'$ term differentiates **$U_2^2ab$**, not $U_2ab$. I obtain the two ratios in .4. A first $b=1/3$ would give $|R|\ge2e^{-2/3}>1$; the lowest allowed $q_{\rm sh}/d=-9/31$ then gives a strict lower bound $22/31+1-146/93=13/93$ for the combined bracket. Thus the field integral is negative under the stipulated amplitude and count assumptions. This does not hold by argument from the trace alone or for an arbitrary independently reassigned box coefficient.

At $d_*=31/6$, $q_{\rm sh}=-3/2$; the constant ratio **vanishes**. The slope of the weighted kernel at zero is $6\gamma-3=d-9/4=35/12$. Multiplying by the leading $-2t^2\int(h')^2$ with the minus sign from $1-\langle H\rangle$ gives $+(35/6)t^3\int h(h')^2$. The normalized weight after dividing by $t^2$ is smooth and bounded with positive limiting mass. At fixed $d$ this resolves equality but gives no uniform threshold in a shrinking neighborhood. Here $\alpha=-12n_1\ell_P^2/(360\pi)$ and $\kappa=-n_1/(5760\pi^2)$, **not** unshifted $+12$ Maxwell despite the same numerical ratio. The characteristic length is $\sqrt{n_1/(30\pi)}\ell_P$, reaching a Planck length only for $n_1\ge95$.

For $d=d_*-10^{-4}$, $\varepsilon=0.0008$, $F<0.000589$; I obtain a lower sign margin $8.2817$ for the first test in .6 and $6-2(d-1)-2<0$ for the second. The amplitude and $f$ bounds follow using $3b>j$ and the stated jet bounds. The derivative lower estimate for $H$ is $>2.639$, while $U_2\le1$ and the negative derivative terms give the upper bound 6. The tilted weight's logarithmic derivative is increasing in $F$ in the specified interval, so the covariance is nonnegative. The elementary moment lower bound is $8/(27e)=0.1090013\ldots$. The target excess is $5.80679\times10^{-5}$, greater than $6\cdot10^{-5}/e$ and less than $2.5(0.0008)(0.109)$. Hence one **offset**, not one geodesic, gives zero; the numerical location below is not an enclosure. For $d=d_*-\varepsilon/8$, the target slope $18/248$ stays below $2.5(0.109)$; this varies the theory between lenses. Within one lens the metric, coefficients and subtraction stay fixed. A positive $f_{\rm shift}$ weights a sign-changing $G_{kk}$, not a nonpositive function. The negative generator suffices for failure of the four pointwise tests of the sum. Neither a Maxwell state nor all-null completeness nor slow variation has been supplied.

### A07i.4o–p and an independent fixed-ratio test (A07i.4q)

**Partial on the sharp threshold; independent exact separation at $r=17/2$.** Let $c_i=z^iu^{(i)}$, $\Delta=2\Phi_E-\Phi_N$. The three tangential pressure entries in a slice-adapted observer frame are accounted for by density $E$, two pressures $-E$ and one normal pressure $p$. Thus DEC is $\Phi_N,\Delta\ge0$. Conservation of the scaled pressure $P=z^4p$ gives $3\Phi_N=4P-zP'$ and $3\Delta=-2P-zP'$. I obtain $\partial_r\Delta=-16u(u+c_1)$ and agree with the pure-tail subtraction. In the attachment I instead calculate the two mixed entries of (2) directly, using $z^3\mathcal R'=-12u+3c_1+3c_2$ and $z^4\mathcal R''=36u-18c_1+3c_3$. No threshold data are input to the fixed-ratio test.

1. **Off the switch.** Below $z=2$ take $e=0$; above $z=3$ use both endpoints of $[0,1/50000]$. Subtract the pure quadratic value before dividing by $S$. The resulting affine remainder in $S,e$ has positive $r$-slope $-16[(1+j)S+ez^2(4+j)]$ for $j=-z(2+b^{-2})$ on these intervals, $b=43/2-z$. The exact last output row of the certificate below verifies the off-switch comparison in .4o already at $8.435$. Restore $6ez^4(1-8er)\ge0$. Likewise the middle output row verifies v4 §5.2's $\mathcal N_0$ tests including the **unswitched** baseline $\mathcal N_0[S]\ge4z^5 S$ on $[2,3]$. The endpoint $b=0$ is closed only after clearing denominators; use the original pure cap or flat value there.
2. **Exact baseline on $[2,3]$.** At $r=17/2$ put $L_s=T_{17}(-y)$, $H_s=T_{16}(-y)$, $y=-\log S$, so $L_s\le S\le H_s$. For each of $P_1=\Phi_E[S]-42$ and $P_2=\Delta[S]-1/8$, treating $S$ as amplitude with its known derivative ratios, use its quadratic Bernstein controls on this interval of amplitudes. These are the two endpoint values and $2P_i((L_s+H_s)/2)-(P_i(L_s)+P_i(H_s))/2$. After multiplication by $b^{40}$ the three polynomials have degrees $77,76,75$. Positivity follows from the first output row. This is a rational sign test, not sampling the exponential.
3. **Restoring the actual switch.** I recover the §5.2 bounds $|\theta^{(1,2,3)}|\le(4,32,850)$. For $0<t_s\le1/4$ use $p_s\le(10/9)t_s^{-2}$, $d_s\le6(82/81)t_s^{-4}$ and the stated $T_{12}$ majorants: the three upper bounds round outward to $1.236,21.961,833.845$. Over the other four reflected cells I get maxima below $2.633,28.801,776.195$. Thus the step perturbs $(u,c_1,c_2,c_3)$ by at most $ez^5(1/8,5/4,81/4,952)$ on a segment bounded in modulus by $(0.4,2,8,32)$ with $u\ge0$. The loss of $\mathcal N_0$ is at most $8252.5ez^5<4z^5/22$, so $\Phi_N\ge0$ since $u-c_1/2\ge3S-ez^3|\theta'|/2>0$. This independently supports **v4 shifted NEC** for $q_{\rm sh}\ge0$, not just the average.

   At the fixed ratio the polynomial for the remaining DEC test is
   $$
   \Delta=-184u^2-160uc_1+40uc_2+8uc_3+(4z^2+64)u+4c_1c_2+(z^2+8)c_1-40c_2-8c_3.
   $$
   Its absolute partials are bounded by $(1200,120,48,8)$. From $\Phi_N=\mathcal N_0+272u(u-c_1/2)$ the corresponding bounds are $(1190,235,16,8)$, hence for $\Phi_E$ use $(1200,180,32,8)$. The largest possible loss of $\Phi_E$ is at most $(150+225+648+7616)243/50000=41.98554<42$. For $e\le10^{-8}$ the loss of $\Delta$ is at most $(150+150+972+7616)243\cdot10^{-8}<0.02160<1/8$. Thus **WEC holds for the entire allowed cap interval at this ratio, and DEC holds globally at $e=10^{-8}$**. Both signs also hold on the pure cap and flat exterior. The incoming potential remains below one away from the turn in the joining layers ($u\le3/8+9/50000$ on the switch and $u\le1/16+z_c^2/50000$ above it); there is no extra turn.
4. **Large-cap obstruction.** At $e=1/50000,z=11/5$, $\theta=e^{-15/4}/(1+e^{-15/4})$. With $T_{33}(-v)\le e^{-v}\le T_{32}(-v)$ for $v=y,15/4$ (width $<1.02\cdot10^{-18}$), the jet entries are within $10^{-7}$ of $(0.2461524,-1.0843831,4.7829421,-20.9911848)$. For example differentiate the logistic with logit $-1/t_s+1/(1-t_s)$; its first three derivatives enter by the product rule in the numerical attachment. Substitution or the partial bounds give $-0.223<\Delta<-0.222$. Thus **DEC fails although WEC holds**, with exactly the same $\alpha,\beta$ as in item 3. These are different metrics and residuals at fixed law, not two states on one fixed metric. Neither choice extracts the existential Lean witness. Neither repairs negative $f,F$, the divergent relative Hessian, or the missing bag matter source.

The independent floating minima over $0.15\le t_s\le0.25$ corroborate all six endpoint signs in .4p. I did **not** reproduce the uniform fifth-jet interval bounds, strict convexity, exclusion of other minima for all caps, or analyticity/uniqueness of the entire critical curve. Those implications require the claimed global controls, not my numerical search. Keep the narrow sharp brackets separate from the exact fixed-ratio proof. $x=0$ describes the outgoing profile, not a zero-curvature replacement for the positive cap in (21).

## 4. Request dispositions and evidence limits

These are dispositions on **this digest** against [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md) and the later records, not closure of sibling papers.

| Requests | Disposition on v4 |
| --- | --- |
| R24a, R24v2M2/M4, R19a–b, E13 | Repaired. $a=e^{-t_{\rm fl}}$ gives $H=-1$, decreasing $\Omega_{\rm fl}$ but increasing $Q_{\rm fl}$, with one incomplete end. Conditional A09b I on all cosmic time differs from global NEC in II. Time minus space Ricci eigenvalue is $2Y_{\rm fl}$; at coincidence there is no distinguished **simple** eigenvalue. The slicing still selects time. Closed and flat claims separated. |
| R24b/c/d, R24v2P5, [E10](../../logs/20261228T120002Z.md#complete-cap-review), R22 | Subtraction, absolute crossing factor, zero lines, $z=9/4$ DEC failure through 8, field versus sum, and actual switched NEC supported. Old “?” for the sum's NEC is superseded analytically. The [negative-box neck test](../../logs/20261228T130002Z.md#unique-neck-minimum) is not needed here. Higher DEC left undecided **in v4**, with separate evidence in §3 above. |
| R24e, R24v2P4, R20 | Followed v3 [5](cauchy-chart-counterexamples.review5.md)/[6](cauchy-chart-counterexamples.review6.md), v4 [7](cauchy-chart-counterexamples.review7.md)/[8](cauchy-chart-counterexamples.review8.md), v5 [9](cauchy-chart-counterexamples.review9.md)/[10](cauchy-chart-counterexamples.review10.md). Corrected polynomial, translated coordinate versus null covector, dimensionless simple test and full-slice distinction supported. $r_*\simeq8.45048$ belongs only to (18); exact final rounding of (20) not independently enclosed here. See P1/P4. |
| R24f, R24v2M5/M6, R24v3M1 | Five tables have consistent pipe counts; tags 1–30, references 1–26. The reported symbol collisions and transverse $\xi\xi$ copyedit are repaired. Label local dummy $u$ in (11) separately from the bag profile. Comparator names match, including `BagKernel.bag_kernel` and `SmallCurvaturePlane.small_curvature_plane`. |
| R24v2M1/M3, P2, [E3–6](../../logs/20261228T100002Z.md#open-work-by-id), R24v2P1 | Mirror affine weight, open frequency bound, axis guard, analytical DEC/SEC and contracted versus frame tests restored. Two labels, three-dimensional union. On the benchmark interval $C_p>0$ permits dropping $J_p$; continuity and monotonicity up to the first crossing, not global optimization, suffice. $K_p$ lies on opposite sides of six; no exact factor-three floor. The negative-ratio reversal at seven checks. The composed third derivative needs the $6D^2\mathscr E[j',j_2]$ term; hand-sector numerical constants remain unchecked. |
| R24v2P3/P6, [E7–9](../../logs/20261228T110002Z.md#further-findings-from-the-two-calculations), [E11](../../logs/20261228T130002Z.md#unique-neck-minimum) | One-sided affine bound, signed divergence of $R$, vanishing Maxwell subtraction, signed ratio and Planck thresholds supported. Retain P2–P5 qualifications. |
| [E1/E2](../../logs/20261228T050002Z.md#non-frw-reopening), [E12](../../logs/20261228T180002Z.md#other-manuscripts), R17 | Current versus historical hashes distinguished. Plane helper copied; constant witness formally checks three clauses only. One single-valued profile and a variable-argument chord complete at both ends are essential. Maximal de Sitter chord, not subchord, has one infinite end. The $3/4$ products have constant negative nonintegrable contraction. $3/11$ formal versus $1/2$ analytical, not sharp: at the degenerate corner the two limiting derivative equations give $m_L+X_L\to0$, incompatible with $\beta(m_L+X_L)\to-1/24$. No transfer of later proposed cutoffs. A02d–e and A08t.9–11 remain restricted hand comparisons, not general small-curvature cells. |
| R2/R3/R4/R5/R11, S02a–d | Dictionary, amplitude, first crossings, ambient failure and residual tests substantially addressed; P1–P5 above remain. Inextendible small examples and joint rigidity are unresolved. R6 full FRW sphere is not an inference from this chart. |
| R7/R9, S10, S12a | Unified comparison useful as a mathematical paper, no propulsion application. This supplies the physics half only; require a distinct correctness calculation on the same bytes. |
| R1/S12b, R8/S12c, S11 | **Hold.** Export and primary checks below do not replace independent clean replay, historical provenance or human specialist review. |

### Primary comparisons (numbers follow v4)

I opened the primary passages, not just abstracts. [3, (3), (28)–(35), (37)–(42), §V](https://arxiv.org/pdf/0910.5925) gives the affine rescaling, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, scalar normalization and prescribed Gaussian vacuum violation, not all-direction residual control. [4, (22)](https://arxiv.org/pdf/1002.4689) explicitly adds classical stress. [17, Definitions 1.1–2 and Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803) gives orientation-sensitive conformal propagation and microlocal transport with weights one/three, **not** a choice of finite stress. Restricting a Minkowski two-point function to the causally convex domains and dividing by both conformal factors is consistent; positivity follows by smearing with $\Omega^3$ on each test. The full throat exterior followed by the monotone null cut avoids time reversal. A specific local stress law and flat subtraction remain additional inputs.

[9, (2.5)–(2.9), (2.14)–(2.18), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) distinguishes Dirac counts and both vector schemes; its closed instanton regularity is not a throat condition. [13, (2.2), (2.11)–(2.12), (3.3)–(3.9)](https://arxiv.org/pdf/0712.2786) gives slice conservation, the independent traceless term and Majorana counts. [19, (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699) uses $+12$, flat FRW density and the half-action coefficient. [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) gives the **source** ambiguity; [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) uses a different trace variation. [11, (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes lower-order FRW equations, dividing by nonzero velocity at (3.8); it does not certify this non-FRW dynamics. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses opposite fluid signature and [26, (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539) uses static radial focusing. The action derivative and Hessian are relevant, not the Euler multiplier as an action derivative.

[14, (16)–(20)](https://arxiv.org/pdf/hep-th/0612068) matches the AdS wave form, not its source. In [18, (3.1)–(3.2)](https://arxiv.org/pdf/hep-th/9909130), the wall operator on $2\chi h''$ is $-4Z_D t_D h''$, not zero. [15, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682) gives the opposite-signature Hawking geometry; its $R=0$ tail cannot get the residual sign from a fixed Euler coefficient. [16, (6)–(9)](https://arxiv.org/pdf/2509.04049) takes static spherical geometry and zero classical stress. No priority conclusion.

[1, (1), Condition 1](https://arxiv.org/pdf/0705.3193) prints strict positivity and requires semiclassical self-consistency; [25, (83)](https://arxiv.org/pdf/2003.01815) uses nonnegativity with absolute convergence. [6, §II (2)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) requires a tube, geometric convergence, curvature bounds and a minimally coupled field, not these lenses. [5, §4 Lemmas 1–2](https://arxiv.org/pdf/2106.09037) requires the appropriate background completeness and geometric sign. [20, Theorem 1](https://arxiv.org/pdf/1704.00353) needs GH and timelike completeness. [22, (24)–(25)](https://arxiv.org/pdf/gr-qc/9503020) concerns horizon expansion. In [23, Theorem 1.6(i), (4.7), proof following Lemma 5.2](https://arxiv.org/pdf/1707.09058) the printed extra proviso excludes finite five, but the proof uses weighted completeness for the conformal metric before [24, Theorem 4.1](https://arxiv.org/pdf/math/9909158). One chord is insufficient. **Unchecked:** Fischetti–Hartle–Hu, Anderson I/II, Starobinsky, Brown–Cassidy [7], [21], and Simon [10] (the [scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) did not yield readable extracted pages here). S11a and this part of S11b remain open.

### Formal evidence

I compared all **95** local file bytes by blob identifiers to the [public recursive tree at ac594619](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1), with no mismatches in the ten Appendix A.1 directories. `SHA256SUMS`, receipt input hashes, Challenge/Main pairs, target names and permitted axioms agree. All use `leanprover/lean4:v4.35.0`, matching nine resolved [dependency revisions](../proofs/anec-wgh-full/lake-manifest.json), Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, `Challenge` against `Main`, nanoda, only `Classical.choice`, `Quot.sound`, `propext`. Recorded accepted exit-zero IDs in finish order: 88, 95, 139, 140, 144, 145, 164, 166, 170, 171, 174, 175, 176, 184, 185, 186, 188, 190, 374, 376. [Chart definitions](../proofs/anec-wgh-full/Challenge.lean#L48-L64) and lines 104–134, 158–221, 226–260 concern integrable **total** stress and a conserved remainder, not a field state. [Bag lines 223–281](../proofs/anec-wedge-bag/Challenge.lean#L223-L281) require all-causal WEC and all null data, not GH or DEC; [assembly](../proofs/anec-wedge-bag/src/Main.lean) and dependencies matter. [Jet lines 36–58](../proofs/anec-small-lorentz/Challenge.lean#L36-L58) have no chart predicate. The exported inputs are public; the executions are internal records, not independently replayed. Earlier unexported builds, ordered private edits, caches and checker builds are not established or replayable from these records. No Lean job was run.

## 5. Independent runnable attachments

Run each Python block separately as `python3 -I -` with the block on standard input (standard library, nonoptimized Python 3). I ran the calculations in isolated Python evaluation. The first two use binary floating point; the third uses exact fractions. None is a Lean certificate.

### A. Pulse: direct Ricci components, Simpson integration, bisection

$v=0$, fixed transverse position, $A=1$, clock of (7). For the two v4 rows only the amplitude, total and $K_p$ are read; the following rows use the retuned pure $-18$ prescription. Columns after panel count: $\mathcal I[G],K_p,\mathcal I[\mathcal T],\mathcal I[Q_q]$, relative mismatch of the direct and integrated total. Last two lines per calculation distinguish the critical coefficient and the estimated root.

```python
from math import exp, log, pi, ceil, fsum

def integrate(d,t,n=3072):
    # Simpson on [0,1], double by reflection, skip the flat endpoint.
    c=1/8+d/6
    def row(i):
        s=i/n; z=1-s*s
        h=exp(-1/z); p=-2*s/z**2
        h1=h*p; h2=h*(p*p-2*(1+3*s*s)/z**3)
        F=t*h; F1=t*h1; F2=t*h2
        w=F+c*F**2; U=exp(-2*w)
        a=F*(1+2*c*F); b=F*(1+4*c*F)
        ws=(1+2*c*F)*F1; wss=(1+2*c*F)*F2+2*c*F1**2
        wsi=(1+4*c*F)*F1
        ss=-2*(wss-ws*ws); si=-2*(wsi-ws*a); sv=b+2*a*a
        R=-6*U*(b+a*a)
        H3=U*(si*si-2*ss*sv)-2*R*ss/3
        # H^(1) Hessian integrates to zero since R_s vanishes on both tails.
        weight=(1 if i==0 else 2+2*(i%2))*2/(3*n)
        return tuple(weight*j for j in
          (-2*U*ws*ws,U*R*ss,U*H3,U*ss,h*h1*h1))
    I,Ric,J,raw,moment=map(fsum,zip(*(row(i) for i in range(n))))
    q=-9*d/31
    return I,Ric/I,I+(1+q)*Ric/3,q*Ric/3-d*J,raw/I-1,moment

for d,lo,hi in [(1,.0016662,.0016663),(31/9,.0009670,.0009671)]:
    c=1/8+d/6
    for _ in range(35):
        x=(lo+hi)/2; u=exp(-2*(x+c*x*x)); b=x+4*c*x*x; a=x+2*c*x*x
        if u*max(6*(b+a*a),3*d*b,d*(b+2*a*a))<.01: lo=x
        else: hi=x
    t=exp(1)*x/2
    print('v4 %.9g %.9g %.9g' % (t,*integrate(d,t)[:2]))
print('counts',*[ceil(a*pi) for a in (320,1602/5,5760*31/9,28836*31/45,540/43)])
d0=31/6; d=d0-1e-4
for n in (1536,3072):
    for r,t in [(d,1e-5),(d,.0008),(7,.0001),(d0,1e-6)]:
        I,K,S,Q,err,m=integrate(r,t,n)
        print(n,'%.8g %.8g %.8g %.8g %.3g' % (I,K,S,Q,err))
    print('critical %.7g' % (S/(m*t**3)))
lo=1e-5; hi=.0008
for _ in range(30):
    t=(lo+hi)/2
    if integrate(d,t,1024)[2]<0: lo=t
    else: hi=t
print('root %.9g %.9g' % (t,log(t/.0008)))
```

Observed:

```text
v4 0.00226461696 -4.19988623e-06 5.99733933
v4 0.00131429176 -1.41524223e-06 6.00146694
counts 1006 1007 62330 62408 40
1536 -8.1917661e-11 6.0000274 -4.3829739e-15 -1.447184e-09 3.21e-12
1536 -5.243989e-07 6.0021855 1.6055612e-10 -9.2642069e-06 -2.46e-14
1536 -8.1921468e-09 6.0004455 8.7219283e-09 -1.9608755e-07 -1.03e-13
1536 -8.1917437e-13 6.0000027 3.7357546e-19 -1.4472081e-11 1.57e-11
critical 5.833324
3072 -8.1917661e-11 6.0000274 -4.3829739e-15 -1.447184e-09 -1.3e-11
3072 -5.243989e-07 6.0021855 1.6055612e-10 -9.2642069e-06 -1.74e-13
3072 -8.1921468e-09 6.0004455 8.7219283e-09 -1.9608755e-07 -1.19e-12
3072 -8.1917437e-13 6.0000027 3.7357546e-19 -1.4472081e-11 -1.1e-10
critical 5.833324
root 0.000127366333 -1.83754428
```

### B. Cap: numerical threshold corroboration only

Here `t` is $z-2$. The search assumes a single minimum on the indicated interval; it does not prove that assumption. The last line reports $\Delta,\Phi_N,\Phi_E$ at the large-cap obstruction.

```python
from math import exp

def cap(t,x,r):
    z=2+t; b=21.5-z; l=-2-b**-2
    S=exp(.05-2*(z-1.5)-1/b)
    g=1/(1+exp(1/t-1/(1-t)))
    d=t**-2+(1-t)**-2; dd=2*((1-t)**-3-t**-3)
    g1=g*(1-g)*d
    g2=g*(1-g)*(dd+(1-2*g)*d*d)
    g3=g*(1-g)*(6*(t**-4+(1-t)**-4)+3*(1-2*g)*d*dd+(1-6*g+6*g*g)*d**3)
    a=x*z*z/50000
    u=S+a*g
    c=z*S*l+a*(2*g+z*g1)
    c2=z*z*S*(l*l-2/b**3)+a*(2*g+4*z*g1+z*z*g2)
    c3=z**3*S*(l**3-6*l/b**3-6/b**4)+a*(6*z*g1+6*z*z*g2+z**3*g3)
    M=1.5*c; T=2*u+c/2; R=M+3*T
    Rp=-12*u+3*c+3*c2
    hx=(1-u)*(36*u-18*c+3*c3)-c*Rp/2
    ht=(1-u)*Rp
    V=-R*z*z/2-8*(R*R/4-hx-3*ht)/3+8*r*(R*R/4-(M*M+3*T*T)/2)
    def D(m,h): return 8*r*m*m+(z*z+(8-16*r)*R/3)*m-8*h/3+V
    normal=D(M,hx); side=D(T,ht)
    return -normal-side, normal-side, -side

def minimum(x,r):
    lo,hi=.15,.25
    for j in range(44):
        a=(2*lo+hi)/3; b=(lo+2*hi)/3
        if cap(a,x,r)[0]<cap(b,x,r)[0]: hi=b
        else: lo=a
    return cap((lo+hi)/2,x,r)[0]

for x,r in [(0,8.43573504),(0,8.43573505),(1,8.56739998),(1,8.56739999),
            (.54284723,8.5),(.54284724,8.5),(.05,8.5),(1,8.5)]:
    print(x,r,'%.3g' % minimum(x,r))
print('t=.20', '%.8g %.8g %.8g' % cap(.2,1,8.5))
```

Observed:

```text
0 8.43573504 -9.54e-09
0 8.43573505 2.05e-08
1 8.56739998 -2.76e-08
1 8.56739999 5.39e-09
0.54284723 8.5 6.64e-10
0.54284724 8.5 -3.67e-09
0.05 8.5 0.178
1 8.5 -0.224
t=.20 -0.22250707 126.75603 63.266762
```

### C. Cap: exact rational Bernstein checks

I interpolate **cleared polynomials**, not the original step. With denominators cleared by $b^6$, the coefficients of the powers of $S$ have degree at most 9 (allow 11 for the $4z^5$ subtraction). Since $y$ has numerator degree two over $b$, the further clearing for the switch controls gives degree at most $9+34+34=77$; the single-endpoint rows require at most $11+2\cdot5=21$. Thus 81 and 23 distinct interior rational nodes suffice, including for the intervals whose raw endpoints would be singular. The code converts forward differences to monomials and then to Bernstein controls and subdivides until strictly positive. Output triples give degree, leaves and maximum depth. First row: fixed-ratio switch baseline density then DEC. Second: v4 shifted normal sign, including switch baseline. Third: supplement off-switch DEC remainder. The smooth-step loss bounds in §3 are essential in addition to these outputs.

```python
from fractions import Fraction as F
from math import comb,factorial

def T(n,y): return sum(y**i/factorial(i) for i in range(n+1))

def metric(z,s,e,r):
    b=F(43,2)-z; j=-2-b**-2
    u=s+e*z*z; c=z*s*j+2*e*z*z
    d=z*z*s*(j*j-2/b**3)+2*e*z*z
    k=z**3*s*(j**3-6*j/b**3-6/b**4)
    X=3*c/2; Y=2*u+c/2; R=X+3*Y
    p=-12*u+3*c+3*d
    h=(1-u)*(36*u-18*c+3*k)-c*p/2
    l=(1-u)*p
    a=-R*z*z/2-8*(R*R/4-h-3*l)/3+8*r*(R*R/4-(X*X+3*Y*Y)/2)
    def D(m,H):return 8*r*m*m+(z*z+(8-16*r)*R/3)*m-8*H/3+a
    return D(X,h)-D(Y,l),-D(X,h)-D(Y,l)

def certify(a,h=0):
    if min(a)>0:return 1,h
    if h>=10:raise ValueError('unresolved')
    L=[a[0]]; H=[a[-1]]
    while len(a)>1:
        a=[(x+y)/2 for x,y in zip(a,a[1:])]; L.append(a[0]);H.append(a[-1])
    n,j=certify(L,h+1);m,k=certify(H[::-1],h+1)
    return n+m,max(j,k)

def check(values):
    n=len(values)-1; p=[0]*(n+1); f=[F(1)]
    for i in range(n+1):
        for j,y in enumerate(f):p[j]+=y*values[0]
        values=[(b-a)*(n+2)/(i+1) for a,b in zip(values,values[1:])]
        f=[a-F(i+1,n+2)*b for a,b in zip([0]+f,f+[0])]
    d=max(i for i,v in enumerate(p) if v)
    return d,*certify([sum(p[j]*comb(i,j)/comb(d,j) for j in range(i+1)) for i in range(d+1)])

def switch(t):
    z=2+t; b=F(43,2)-z; y=2*(z-F(3,2))+(z-F(3,2))/(20*b)
    L=T(17,-y); H=T(16,-y)
    def values(s):
        n,d=metric(z,s,0,F(17,2))
        return (n+d)/2-42,d-F(1,8)
    return [b**40*j for a,m,c in zip(values(L),values((L+H)/2),values(H))
                   for j in (a,2*m-(a+c)/2,c)]
print([check(v) for v in zip(*(switch(F(i,82)) for i in range(1,82)))])

def row(w,e,r,index,k):
    b=20-w; z=w+F(3,2); y=2*w+w/(20*b)
    def f(s): return metric(z,F(s),e,r)[index]
    A=(f(1)-f(-1))/2; C=(f(1)+f(-1))/2-f(0)
    if index==0 and F(1,2)<w<F(3,2): A-=4*z**5
    if k=='flat': return b**6*(A+C/16)
    if k<0: return b**(6-k)*(A+C*T(-k,-y))
    if k==0: return b**6*A
    return b**(6+k)*(A*T(k,y)+C)
for j,r in [(0,F(0)),(1,F(8435,1000))]:
    blocks=[(0,F(1,2),(-5,2) if j else (-3,4),F(0))]
    if j==0: blocks.append((F(1,2),F(3,2),(0,2),F(0)))
    blocks += [(F(3,2),20,(0,2 if j else 'flat'),e) for e in (F(0),F(1,50000))]
    print([check([row(L+(H-L)*F(i,24),e,r,j,k) for i in range(1,24)])
           for L,H,ks,e in blocks for k in ks])
```

Observed:

```text
[(77, 1, 0), (76, 1, 0), (75, 1, 0), (77, 3, 2), (76, 3, 2), (75, 3, 2)]
[(15, 2, 1), (17, 2, 1), (11, 1, 0), (15, 1, 0), (9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
[(19, 1, 0), (13, 1, 0), (9, 7, 6), (13, 7, 6), (11, 7, 6), (15, 7, 6)]
```
