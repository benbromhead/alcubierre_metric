# A03 / R12 · Independent correctness review 17 · v10

<!-- review: correctness 171bab2beec67e8cee81f162ae972f486b553e09facddf90727e769f9f8b0cd5 -->

## Abstract and decision

**Agent verdict: retain the exact-law counterexamples and the restricted analytical refinements; clarify scope, hold external submission.** I computed SHA-256 `171bab2beec67e8cee81f162ae972f486b553e09facddf90727e769f9f8b0cd5` on [the draft](positive-coupling.md). The negative, absolutely convergent integral is the **total Einstein** integral on a complete achronal null line. Both charts are incomplete; the lines survive the natural complete extensions. The chart records concern $7\le r\le28$, not the extension, varying family, quantitative floors, assignments, dynamics or Appendix B. On the original three rows $.006575\le\inf F<.040$, $1.069<\sup 2\beta X\le1.20$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. Twelve scalars plus a vector at $-18$ give $c\ell_P\simeq1.98142$, $R(0)\ell_P^2\simeq113.13$. Neither joint small-and-slow test survives; replication does not fix this. No controlled semiclassical counterexample follows.

I reproduce the $8875.34147$ ppm residual optimum and obstruction to its attainment by the specified scalar, the separate $47.2$–$64.2\%$ net-model onsets, both field tail criteria, the 667 contacts and the two hull gaps. **Additional calculation, not v10:** on the five-pair shape simplex, assigned-field NEC implies DEC for every constant box assignment after nonnegative radiation transfer. Optimizing over nonempty unshifted free lists gives sharp costs $.3419836748342\ldots$ or $.6477184708944\ldots$ depending on vector convention; scalars alone cost $376.278661886\ldots$ times $\beta$. These are attainable global energy inequalities for the field, not simultaneous residual signs, quantum states, or statements for all shapes. Human review in quantum field theory on curved spacetime remains mandatory. This is not peer review.

**Evidence locks.** The original checkout's v9 and its [correctness 15](positive-coupling.review15.md) and [physics 16](positive-coupling.review16.md) have respective SHA-256

```text
8434816b555f46919ac970d08affb7be584c73cbbfadc0950b8c9b1f542e477a
1dd6a840a70db196d2878c522e39008cf21c9ad3e04836643384d8e0242f70bd
fdcd617510a9873c1aac4dd8d08c3299bc92b2ad26cc14bb782e05ef49603eb9
```

Older reports 1–14 in order (SHA-256 prefixes): `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32 eafcf8546253 b10a35768c70 2cc6b062467a 1d38e706ab53`. [Six drafts](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L65-L79) `ce2380317a57`, [search](../../logs/20261230T090002Z.md#search-provenance) `435f4c61306f`, [v9 closeout](../../logs/20261231T150003Z.md#positive-coupling-review) `7cc3966a0f39`, [rechecks](../../logs/20261231T160003Z.md#checks-on-the-incoming-coupling-revision) `530e4d5e01b7`, [hull evidence](../../logs/20270101T060003Z.md#radiation-costs-on-the-five-shape-hull) `2901bfcddaae`. [Feff3](../anec/round2/feff3.md#L26-L33) `565a8dbe4b4f`, [Feff4](../anec/round2/feff4.md#L60-L63) `c7f13030acf1`, [AFGap](../anec/round2/afgap.md) `773c1a1d2ce9`. Other locks in §§6–7 below. Prior reports and logs are leads, not delegated checks or approval.

| Symbol | Meaning here |
|---|---|
| $e,\xi_0,b_0;\alpha,\beta$ | Normal sign, proper coordinate, warp; round pair, actual coefficients $-e(\alpha,\beta)$ for the two warps |
| $G,T^Q,S_{\rm cl};P,\mu; f,F$ | Total, specified model, residual; Schouten and metric part; scalar and net null multipliers |
| $H,U,X,Y,W$ | Proper log derivative, $b_0^{-2}$, $H^2+U,\partial_{\xi_0}H-U,Y+2X$; bars divide curvature by $c^2$ |
| $\rho,p,N;\varphi,V,n_\varphi$ | Round residual density, pressure and sum; scalar, potential and squared proper velocity |
| $c,u,B,r;K,q,x,z$ | Rate, $-\alpha c^2,\beta c^2,B/u$; profile numerator constant, denominator, $\tanh^2(c\xi_0)$, $1-x$ |
| $\ell,k,\eta,L,v;\mathcal K$ | Affine parameter, tangent, conformal coordinate, strip width, inverse warp; screen tidal matrix |
| $C_\star,S_X,\Xi,\mathscr L;\mathcal B,D_j$ | $2\beta+4\alpha,\sup X$, angular expression and primitive of §5; amplitude and derivative ratios |
| $C_r,C_{r,\max},C_Q,\delta_r,\delta_*,\theta,w_{\rm mix}$ | Extra radiation, residual ceiling, net-model onset, $C_r/\beta$, ceiling fraction and the two interpolation weights |
| $Q_q,a_q,p_q,\mathcal M,\Delta,f_g$ | Assigned field, box coefficient, $-a_q/\beta$, residual plus field, $Bp_q-u$, gravity-only multiplier |
| $h_Q,j_Q,J_a,y_e,d_a,n_a,\delta_N,\delta_D$ | Scaled box and Euler responses, $(ca)^{-4}$, end slope of $\bar Y$ in $z$, assigned unloaded density and sum in $Bc^2$ units, field onset fractions |
| $\mathbf c,\mathbf h,\mathbf y,\mathbf j,\mathbf r;D_0,D_1^{\rm pr}$ | Cleared unity, box, Einstein deficit, Euler, radiation polynomials; pressure-margin intercept and slope |
| $I_{\mathsf T},m_Y,m_{XY},m_{WY};\Delta_*,\Delta_f,\Delta_{1/2}$ | Integral in $\pi c^2$ units, §6.6 moments; matter, field and gravity half-floor shifts |
| $u_-,u_+;u_{\rm lo},u_{\rm hi};g_H$ | Matter-zero and fixed-ten 667 contact pairs; dimensionless metric mode coefficient |
| $\omega_g,\tau_g,\psi_g;\kappa_b,B_b,P_b,A_b,\psi_b,\gamma_b$ | Integral weight, negative log slope, screen factor; Appendix B curvature coefficient, prescribed multiplier, axial conformal factor, transverse coefficient and profile, power |
| $G_N,\ell_P,\lambda_g,\alpha_{\rm KM};n_s,n_D,n_M,n_v$ | Newton constant, Planck length, full gravity action and per-copy stress coefficients; real scalar, Dirac, Majorana, Maxwell counts |

## 1. What changed and what to tighten

* **R12v9M1 / A03l.13a–b — met.** The older universal $.045$ claim fails even at the true optimum over $x$ at the lower contact. V10 retracts the comparison in substance and correctly distinguishes the three parameter sets; the heading now fixes ten instead of imposing the zero. See §4.
* **R12v9M2 / A03h.12–13 — met.** The six-shape pressure substitution works, the varying counterexample is real, and both weak endpoints of *each* 667 segment have zero radiation budget. No transfer of a strict inequality to contact.
* **R12v9M3 / A03l.39 — met.** The closed-range hypothesis is present, minimax shifts are separate, and the independent-multiplier test is explicitly distinct from Appendix B. Read boundedness on the compact range, not on an arbitrarily large open neighborhood.
* **R12v9P1 / A03k.5–6,.5a — met in constrained homogeneous scope.** The comparison quadratic is not new. The undivided middle and two controlled tails do supply persistence, and the varying growing mode exists along the actual orbit. These are different results; neither gives a spatial or state stability theorem.
* **R12v9P2 / A03h.9–10 — met.** Inclusive thresholds, WEC equivalence and SEC failure follow from the full tail and conservation, not just probe positivity. **R12v9P3 / A03l.39a — met** including the borderline logarithmic divergence.
* **R12v9E1 / A03l.35 — met.** The Gaussian replacement works; no requirement to return to multiplier one. **E2 / A03l.36–38 — met as scoped**: good axial contraction but no tube. The stronger eventwise axis DEC is not needed in the draft. **E3 — met** including hull finiteness; **E4 / A03h.11–11b — met** over the whole varying interval. **R23v9E1 / A03h.14–15,.14a — met for this comparison only**, including both last determinant columns, not a review of the synthesis by proxy.
* **R12v10M1 · minor scope edit (§6.6, lines 791,839).** Replace the section-wide “Here no radiation is moved” by “Initially no radiation is moved; the transfer tests below vary the matched split.” The formulas themselves distinguish the cases. Reserve “finite rows” for the five recipes, not every finite coefficient segment. The 667 check below is separate. In “on every example with initial residual NEC” say explicitly “on these negative-average families”: the comparison de Sitter cosine with positive residual vacuum and $0<\beta X<1$ has $\delta_N=\delta_*=0$. The strict gap uses the matched-sum obstruction, not NEC by itself. **R12v10M2 · minor notation (§§2, 6.6, B).** The text allows different values but uses $C_r$ for both: write $C_{r,Q}$ and $C_{r,D}$ behind $\ell_Q$ and $\ell_D$ (line 883). In B specify $k_b>0$ and say “the second exponential before its $1/m_b$ weight” (line 1187); the weighted Gaussian is smaller at zero. The Gaussian comparison needs no Schouten assumption; do not fold its general tensors into Table 3. These are expositional, not failures of either chart theorem.

## 2. Signed tensor reduction, line and extensions

At a fiber origin use a unit pseudo-orthogonal slice frame. In stereographic coordinates normalized at the event the fiber conformal denominator is $1-eU\sum_i s_i y_i^2/4$, with signs $s_i=(-e,1,1)$. The mixed connections are $\Gamma^{\xi_0}_{ij}=-eHg_{ij}$, $\Gamma^i_{\xi_0j}=H\delta^i_j$. The code differentiates these and the spatial connection at the origin and contracts every Ricci entry. Mixed Ricci has entries $-3e(X+Y),-e(3X+Y)$ (threefold slice), giving $R=-6eW$, $P=-eXg/2-Yd\xi_0^2$. The mixed scalar Hessian has entries $-6\partial_{\xi_0}^2 W,-6H\partial_{\xi_0}W$. Contraction gives $H^{(1)}_{\xi_0\xi_0}=-6H\partial_{\xi_0}R-18eYW$ and $H^{(3)}_{\xi_0\xi_0}=3eX^2$. With both coefficient reversals the covariant residual normal entry is $\rho$ and its slice multiplier $-ep$, with
$$
 F=1-2\alpha W-2\beta X,\qquad \rho=3X-3\beta X^2+\alpha(3YW-6H\partial_{\xi_0}W),\qquad
 N=-2YF+2\alpha(\partial_{\xi_0}^2W-H\partial_{\xi_0}W).
$$
Using $\partial_{\xi_0}X=2HY$ gives $\partial_{\xi_0}\rho+3HN=0$ identically, including at $H=0$. The remaining divergence vanishes by isotropy and geodesic normal; Bianchi covers the total. At rate one my independent box basis is $h_Q/2=H'''+3HH''+6(H')^2+2U(H^2-H'-U)$ in normal derivatives, compared polynomially to the $W$ recurrence.

The general mixed Ricci rank-one remainder about $(2\mu+R/6)1$ squares to its trace times itself, including a nilpotent null remainder. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$. A rank-four scalar difference cannot be a difference of two rank-one remainders. Testing three remainders on a common unit kernel vector in a smooth frame controls centered second differences of $\mu$; the two-point estimate gives continuity. Midpoint semiconvexity and semiconcavity then give local $C^{1,1}$ on curves without differentiable factors. Multiplicity alone would not suffice.

For the relaxed index test set $v_f=f'/F$ in affine derivatives. Equation (3) gives $R_{kk}=v_f'+(FS_{{\rm cl},kk}+f'F')/F^2$. The sign is **plus**. A negative compact index yields an endpoint-fixed timelike variation: use the transverse variation and as second field the primitive of the mean-subtracted index density times a parallel complementary null vector paired to $-1$. The squared-speed quadratic coefficient is then the negative mean, uniformly on the compact interval. Summing two screen tests and completing the square bounds the cost on each ramp by $(2\omega_b^2+\omega_b)/L_b^2$ with zero cost in weight gaps, at most $6/L_b$ in total. Divergent end masses ensure compact ramps. Polarization with a fixed compact field forces $\mathcal K=0$ pointwise. Then $v_f'\le-\omega_b v_f^2$; a negative value contradicts the reciprocal derivative bound on the right, a positive value after reflection. Thus $f'=S_{{\rm cl},kk}=0$. This is not hypersurface splitting.

**Round chart.** $\cos\eta+Z_0>0$ on the hemisphere yields one conformal presentation. Every finite designated arc realizes distance $|\Delta\eta|<\pi$ on the entire sphere. Integrated strict timelike speed excludes absolutely continuous shortcuts. $d\ell=b_0^2d\eta=b_0d\xi_0$ has infinite mass at both ends. In both warps the absolute bound is $2L\|Y\|_\infty$ and the integral is $-2\int(v_{,\eta}+v\tan\eta)^2d\eta$ because $v_{,\eta}=-H$ and $Hv\to0$. The vanishing cosine solution is impossible at the short ends. Other rays exit through the equator in finite affine time; diamonds approach the missing edge. On full slices the speed bound gives Cauchy slices; the conserved scaled spatial momentum, signed squared speed and warp floor bound the velocities over finite affine intervals, so all geodesics continue. Global hyperbolicity **and** timelike completeness give $C^0$ inextendibility [14].

**Static chart.** The sector flattens the designated line to $(y\cos\eta,y\sin\eta)=(1,\tau)$; the affine measure is unchanged. Another fiber ray hits the Poincaré horizon with finite $\int_1^\infty dy/y^2$; diamonds instead lose compactness near $y=0$. In the unwrapped global fiber the optical spatial map $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same minimizing arcs. A center diamond of duration four approaches $\chi=\pi/2$, so still no global hyperbolicity. In parameter $d\sigma=d\ell/b_0^2$ the fiber geodesic has constant signed norm and satisfies a global linear ambient quadric equation lifting to the cover. The normal speed and parameter rate stay bounded by the warp floor, so all geodesics extend. A convex normal neighborhood at an extension boundary would give a finite exiting segment: this excludes connected equidimensional $C^2$ extensions, not necessarily $C^0$. Both chart images are proper open subsets; neither chart is the full extension.

**Half-floor comparison.** All cosmic time and a line on full round slices imply $L\le\pi$. With $\alpha<0,C_\star>0,F\ge1/2$, excess $C_\star X>1/2$ persists in the expanding orientation by $2|\alpha|Y\ge C_\star X-1/2$ and then forces Riccati blowup. Thus $C_\star S_X\le1/2$. Bounded $v'$ gives endpoint limits, zero by infinite time. Integrating the arcsine slope bound from the nearer end yields $v^2\sec^2\eta\le S_X$ and $C_\star\Xi\le3$. Differentiating minus the cubic bracket in §5 gives $XY-\Xi(v'+v\tan\eta)^2/3$. With global residual NEC, $\mathscr L'\ge4|\alpha|Y^2$. A negative value forces $(Y/v^4)'\gtrsim v^{-6}$ at the left end. For length $v/(2\sqrt{S_X})$ the inverse scale stays below or equal to $3/2$ times its initial value in this estimate, so $Y\le O(v^4)-\text{const}/v$, contradicting its lower bound. Reflection excludes positive values. Hence $Y=0$, $L=\pi$ and the cosine. This does not extend the comparison to arbitrary cuts, static walls or nonpositive $C_\star$.

## 3. Regime, scalar and constrained evolution

I obtained 420/198/258 strict transformed comparisons. The raw floors $4978.757,689885673,45612791422.8267$ pass separately, the last at equality at the endpoint. These are not transformed minima or normalized physical variables. At fixed $x$ (not fixed physical time), affine interpolation gives $\rho/c^2\ge3(1-B)\ge1.9446$, $\rho\ge N\ge c^2z/200$ ($/500$ on the bridge), and $2\rho-N\ge3c^2$. No scale-independent density floor or uniform positive end slack. The three original denominator minima are 379, 522, 639. My memberwise tests use $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ in the mixed spectrum and $D_j=|\beta|^{j/2}\|\partial_{\xi_0}^jY\|_\infty/\|Y\|_\infty$ in the adapted frame, zero for identically zero input.

| Family | $\inf F$ | $\sup 2\lvert\beta\rvert X$ (absolute coefficient) | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit ten | $>.02$, below $.045$ | not optimized | $>2.08$ | $>1.31,>4.005$ |
| 667 weak ten | $(.02301265602,.04617307995)$ | not optimized | $>2.065$ | $>1.29,>3.94$ |
| 667 zero locus | $>1/500$, below $.044$ | not optimized | $>2.05$ | $>1.29,>3.93$ |

The **normal** waist eigenvalue and $T=.26,0$ suffice for fixed lower probes. The first two bands have $|\beta R(0)|>6.77,7.67$ respectively. Both joint cuts $(.1,.1,.01)$ and $(9/11,.1,.1)$ fail, including under reversal. The ratios of the upper and lower estimates are not fitted extrema. For varying shapes the 170 unsplit divided-gap controls have minimum $4960602824518294153646926749/3276800000000000000000000000$. The infimum is approached only in the tails; $r\inf F\to.9$. The polynomial at $499/[1000(r-2)]$ has opposite signs at the two cutoff trials, giving $455.016<r_*<455.017$ inclusive at $r_*$. At unbounded ratio a single shape would require either negative asymptotic $F/B$ or constant $\bar X$ on an open positive-$\bar Y$ interval, impossible by $\dot X=2HY$. This does not exclude other varying recipes. The finite and varying $f_x,F_x$ have opposite signs on their respective test intervals, in reverse order on the latter. The compensated §2 test fails even with residual credit at $.30$; the polynomial checks use quadratic controls, not just endpoint signs.

At a turn let $s_R=\beta(3X+Y)$ and $n_R=3\beta(X+Y)$. With nonnegative acceleration $3s_R+n_R=\beta R$, $s_R>n_R/3\ge0$. Maximizing $1-F$ at fixed local amplitude gives the threshold $\max(3,r)/[2(r-1)]$ for $r>1$, equality requiring $n_R=0$. A small positive $n_R$ and the $2\alpha H'''$ freedom give the approaching local examples with $N=\rho$. At an actual degenerate minimum $H=\dot H=\ddot H=0,H'''\ge0$, so $3N-2\rho=3X(F-1)+6\alpha H'''<0$. The limiting zero-pressure half contact instead requires $2\alpha H'''=5X/4$, a maximum.

For strictly positive $N$, $\partial_{\xi_0}\varphi=\sqrt N$ and $V=-e(\rho-N/2)$ give the residual and conservation implies the scalar equation. Inversion in $\sqrt z$ gives finite field ends and $V''\to-2ec^2$. A finite radiation subtraction is order $z^2$, leaving the leading end term intact. In the closed unloaded system the equation $N=\pi_\varphi^2$ has leading coefficient $2\alpha$ in $H'''$ even at the waist. The density constraint has derivative $-3H(N-\pi_\varphi^2)$; on either outward tail solve it for $\ddot H$ by coefficient $-6\alpha H\ne0$. Its derivative there recovers the null equation. At $H=c$, linearizing with $h_c=\delta H/c,w_c=\delta U/c^2$ in $ct$ gives
$$
 w_c'=-2w_c,\quad (\partial_{ct}^2+3\partial_{ct}+g_H)(h_c+w_c/2)=0,\quad g_H=(1-2B)/u.
$$
Scalar stress has no first variation at rest at a critical point, and the scalar roots are $-1,-2$. No independent radiation mode is allowed by the constraint. This is not the zero-Euler fixed-trace mass.

On the strict fixed segments $g_H>0$ gives two outward sinks after reflecting past velocities. The smooth reduced field extends across $U=0$; the stable propagator bound absorbs possible Jordan factors by reducing the decay rate. Variation of constants with small Lipschitz remainder prevents exit in each tail. Choose the two entry slices first, then use continuous dependence on the undivided compact middle. $U>0$ persists; $H_{\rm out}>c/2$ bounds each remaining width by $2\sqrt{U_{\rm entry}}/c$. Thus small constrained perturbations preserve the strict strip, coupling and potential margins, scalar DEC, and the strict total violation. Compact probes and uniformly small tail $Y$ preserve the strict scale failures. On the varying orbit $g_H=-11/5+57u/4$ instead yields a positive root $.54606329$ to limiting $.60950231$. Subtract this root from the limiting matrix; the zero mode is simple, the rest strictly stable. Endpoint analyticity makes the perturbation integrable in rate time. For sufficiently late initial unit zero-mode data the bounded shifted propagator times that tail integral is arbitrarily small, controlling the rescaled solution and the change in its zero projection; the stable convolution tends to zero. This gives actual linear growth with nonzero metric component, continued across any finite middle by the undivided variation. No two-ended boundedness, nonlinear blowup, weak-contact extension, or common preassigned potential follows.

## 4. Transfers, contacts and the 667 distinction

**Residual versus specified model.** Positive radiation adds $C_r/a^4$ and $4C_r/(3a^4)$ to density and null sum. Subtracting it from the residual makes pressure more negative; with original $\rho\ge N$, residual NEC suffices for DEC. The residual limit is $3\inf a^4N/4$. On the finite rows I recover all ten integer ppm floors (4799/5092, 8527/7070, 8111/5996, 3653/3627, 5570/6018), 8769 for the 760 half-coefficient case, and the absolute $10^9 c^2 C_{r,\max}$ minimum and maximum brackets $(804467,804468)$ and $(2853624,2853625)$. The absolute comparison uses $\theta$; the fractional one uses $w_{\rm mix}=\theta B_1/B$. The infimum of affine functions is concave and the common end pole confines minimizers to a compact interval. For 760 the decreasing center and increasing interior minima cross in $(.738137691947,.738137691948)$. My exterior exclusions use **8876**, not 8875. The optimum in ppm lies in $(8875.34147136,8875.34147138)$. For the net term the center comparison divided by $x$ is strictly positive and the unloaded density and upper pressure margin positive; the onsets $C_Q/\beta$ instead range from $.472016415$ to $.641597646$ rounded. In the varying family $\bar Y$ has positive linear tail, so no finite load repairs the net term. The limiting residual constant in $c^2 C_{r,\max}/u^2$ is between $.164904282$ and $.164904283$, by the divided lower polynomial and upper trial, with end numerator $654003/10000$ keeping minimizers away from the end. The fractional limit doubles.

**Scalar contact.** At a quadratic zero of the loaded residual $n_\varphi$, differentiating the unforced KG equation gives $n_\varphi'''/n_\varphi''=-9H$ in proper time. Removing $a^{-4}$ gives the required ratio $3H$ for $a^4N$; transforming to $x$ contributes $3\ddot x/\dot x$, and differentiating the stationary denominator gives $4/z-18q_x/q$. This yields the stated $J_{\rm turn}$. Its sign excludes the interior minima of 760 and 821 left and 760 half, and the unique interior competitor throughout the maximizing weight window. At the other eight endpoint centers, dividing by $x$ gives strict positivity. Odd signed velocity gives a field invertible locally in $t^2$; monotonicity on the half and reflection give a single potential. Thus the residual optimum is a supremum, not a maximum, for this scalar with potential allowed to vary. At the prescribed one-unit count the two inner tests and the two exterior probes confine energy feasibility to the stated closed interval, with scalar feasibility $(w_-,w_+]$ only. Concavity supplies strict slack between endpoints.

**667.** For $P_N=A_N+uB_N$ on the matter-zero locus I get degree 99 with 23 negative then 77 positive controls for $A_NB_N'-A_N'B_N$ on the last quarter (26/88 elevated to 113); at ten the degree is 98 (21/78). The negative slope there, one variation and the opposite point signs isolate the respective minima on $(.80559761,.80559763)$ and $(.80180,.80181)$. At the lower contacts division by $x$ passes; at the two enclosing upper trials the early quarters pass and the upper exclusions are negative on the last quarter. Along the fixed-ten ray the weak interval starts at $608435491691322500/24210138101454250911$ and ends in $(.02574166506898,.02574166506899)$. At that ray's contacts my adaptive polynomial tests took 17 leaves each and the $.26215253$ trials give
$$
 .04617307994<\inf F(u_{\rm lo})<.04617307995,\qquad .02301265602<\inf F(u_{\rm hi})<.02301265603.
$$
The pointwise slope $2(\bar W-10\bar X)$ is negative (equivalently test $10X_0-W_0$). At $.25$ the $.025$ trial lies outside; the valid lower contact already yields $.04627571$. The $.044$ corner bound instead refers to the other locus. On that locus the lower and upper inequalities can bind only at the specified center and last-quarter contacts. At the fixed-ratio zero the original intercept is nonzero at the active point (opposite signs of $Y$ at the two contacts), so two strict signs require an interior crossing. Conversely strict compact slack persists to either side. This proves the **open** ratio window near $(9.8132393,10.3484830)$. The printed `r window` in the calculation uses the outer upper-rate trial, not an exact endpoint.

At both upper contacts the polynomial for the unloaded cubic test is positive, as is the second derivative, excluding the unforced scalar. Lower contacts allow the odd velocity, hence the reversed endpoint convention relative to the one-unit example. Differentiating KG at positive velocity gives a term $-\ddot n_\varphi/(2n_\varphi)$ with the other terms bounded at a fixed limiting contact, since $\dot n_\varphi=O(n_\varphi)$ there. The negative pole is real; the lower-ten normalized residue is $-.0153259947\ldots$. A separate smooth turn is not a regular limit on one common compact field range. Finite disjoint translations and cutoff extensions give a common potential **after** choosing strict profiles, not a preassigned theory.

**Assigned field.** Write $d_a=3\bar X^2+p_q d_{\Box}$ and $n_a=p_qh_Q-j_Q$. With $d_{\Box}=(3YW-6H\dot W)/c^4$, $j_Q=4\bar X\bar Y$ and $J_a=z^2q^4/K^4$, radiation adds $\delta_rJ_a,4\delta_rJ_a/3$. Thus the two exact tests are
$$
 \delta_N=\max(0,\tfrac34\sup(-n_a/J_a)),\qquad
 \delta_D=\max(\delta_N,\tfrac32\sup((n_a-2d_a)/J_a)).
$$
The second objective tends to $-\infty$ because $d_a\to3$. From $\dot X=2HY$ and $\bar Y=y_ez+O(z^2)$ I obtain $\bar X=1-y_ez+O(z^2)$, $\bar W=2-y_ez+O(z^2)$, $h_Q=-4y_ez+O(z^2)$. The first objective is bounded above iff $(1+p_q)y_e\le0$; analyticity gives a finite limit at cancellation. For all six fixed shapes and the five-pair simplex $q+4q_x<0$ at one, so $a_q\le\beta$ is necessary and sufficient for some finite transfer. For the varying family $y_e>0$ reverses the inequality. In either case $q-2zq_x>0$ makes the NEC density nonincreasing to 3 on the future half by conservation; reflection proves WEC, the positive vacuum excludes SEC. At finite threshold equality is allowed. The six-shape substituted pressure tests require extra leaves only for 616 and 615 at $p_q=-1$. The varying exception $u=37/2000,p_q=-1000,\delta_r=6000$ has a positive divided null sum (four leaves), positive density, but pressure margin $-6.7335326258$ at $.865$. This does not realize matter or restore the residual.

At varying $p_q=-1$ the cancellation is exact: $q^4(j_Q+h_Q)$ divides by $uz^2$. The four independent unsplit tests have bidegrees $(15,0),(23,31),(16,34),(18,0)$ and control minima relative to positive constant terms $1,1,.83795789,.88393463$ rounded. The divided difference favors the end strictly over every finite $x$; the pressure margin is positive and $B\delta_N/u$ increases from $189.834$ to $439.26748855\ldots$. The upper-end fraction is $15.69080630\ldots$, **not percent**. This order-$u$ absolute cost cannot be paid by the residual's order-$u^2$ budget.

### Additional simplex checks, outside the manuscript

At the two probes $x=.01,.40$ the opposing box columns allow a positive weighted average eliminating **each** constant box entry. I get all 495 signs of each degree-eight response and all 4,845 positive coefficients per determinant. With $[\ ,\ ]$ denoting the two-row determinant, the comparison ratios $[\mathbf h,\mathbf y]/[\mathbf h,\mathbf c]$, $[\mathbf h,\mathbf j]/[\mathbf h,\mathbf c]$ and $[\mathbf h,\mathbf y]/[\mathbf h,\mathbf j]$ have coefficient minima floored at $.048287741982,.203012711457,.198298208375$. The trial field addition $\ell_Q$ and residual subtraction $\ell_D$ in $c^2 C_r$ units satisfy
$$
 \ell_Q/B\ge 3[\mathbf h,\mathbf j]/(4[\mathbf h,\mathbf r]),\qquad
 \ell_Q-\ell_D\ge 3[\mathbf h,\mathbf y]/(4[\mathbf h,\mathbf r])
$$
when the respective inequalities hold (both required for the second). The floored coefficient minima are $.083161898867,.019569424897$, both at $(0,0,3,13,0)$. The latter is absolute. At $.01,.31$ the analogous last minima are only $.001174233733,.004333104536$. These are not optimizing barycentric coordinates. The simpler 2% exclusion follows already from $4(.02)(1001/615)^4/3<.203$. At $0,.30$ the old three-to-one 821/616 mixture with $\Delta=-7$ has deficits $-.07692,-1.85764$ rounded. Width and total signs survive the hull because $q/K$ is a $K$-reweighted average. This is **not** interpolation of $F$ or residual NEC. The cited 821 residual-only contact ($B\simeq.34005$, $r\simeq55.33536$) gives negative quarter coupling: the negative test passes at $B=.34005,r=55.33$; $\bar W>0$ so increasing $r$ and then $B$ only reduces $F$. I do not certify that optimizer here. The disjoint varying probes at $0,.60$, divided by $u$ before elimination, give the stated degree 26 over 23 ratios. Each lower test takes 15 leaves after elevation to 30 and the rational trials give $2.143346034852\ldots,4.287089162818\ldots$. Equalizing opposite slopes minimizes the maximum separately, in units $u,uB$, not jointly or over all times.

**Extension of the six-shape DEC implication.** I tested the review lead's proposed extension independently. Use $\mathbf c=K^4q^4$, $\mathbf r=z^2q^8$, $D_0+p_qD_1^{\rm pr}=\mathbf c(2d_a-n_a)$. All 495 weight coefficients of $3D_0-2D_1^{\rm pr}$ have strictly positive degree-58 Bernstein controls in $x$, those of $D_1^{\rm pr}$ nonnegative. Thus $p_q\ge-2/3$ is immediate. Between $-1$ and $-2/3$, substitute the radiation lower bound from NEC at $t_b=.95$. The required strict positivity is implied by
$$
 2(D_0+p_qD_1^{\rm pr})(x)\,\mathbf r(t_b)+\mathbf r(x)(\mathbf j-p_q\mathbf h)(t_b)>0.
$$
At $-1$ the weight coefficients passing in one/two/three leaves number **4638/198/9**; at $-2/3$ all 4845 pass unsplit. Interpolate. Below $-1$ finite field NEC is impossible by the tail. Consequently $\delta_D=\delta_N$ on this entire simplex, including the infinite convention. I do not extend this to varying shapes.

**Sharp minima with unshifted lists.** Fix full positive Euler allocation. Optimize $C_r/\beta$ over shapes and **nonempty** lists, with one common vector prescription at a time; a separate gravity compensation is allowed. No divisibility constraint on Euler count is imposed. The larger class allowing continuous Euler-weighted ratios gives the same answers. The following are exact:

| List class | Minimizing shape and ratio $p_q$ | Minimum $\delta_N=\delta_D$ | Binding event |
|---|---|---|---|
| $-18$ | 615, $9/31$ (only vectors) | $8481195135888357/24800000000000000$ | Waist |
| $+12$ | 821, $-6/31$ (only vectors) | $156869317169759487/242187500000000000$ | Waist |
| Scalars only | 821, $-1$ | $8538734011822152152/22692580995753387$ | End supremum |

For a proposed fraction $d_*$ the necessary probe inequality is $3(\mathbf j-p_q\mathbf h)-4d_*\mathbf r\le0$. At the first two candidate ratios evaluate at zero. The polynomial on the left has 494 strictly positive coefficients; only the winning pure monomial vanishes. For $-18$ its $p_q=-1$ endpoint at the same $d_*$ has all positive coefficients, proving strict exclusion below the maximal list ratio by affinity. **That shortcut is unsafe for $+12$**: the center box response need not be positive on mixtures. Instead use the center down to $p_q=-1/3$ (all positive there) and $x=.05$ from $-1/3$ to $-1$ (all positive at both ends). For scalars alone divide by $z^2$ first and evaluate at one; again only the pure 821 monomial vanishes. Nonnegative weights make these lower bounds strict off the indicated vertex and assignment. Replicating a pure list is immaterial.

To prove *attainment*, at the winning vertex the opposite polynomial $4d_*\mathbf r-3(\mathbf j-p_q\mathbf h)$ divided by $xz$ for either vector, or by $z^3$ for scalars, has strictly positive unsplit controls over the entire interval. Thus the scalar load works at every finite time even though equality occurs only at infinity in the objective. The preceding pressure proof and vacuum limit give **1110** globally for the loaded field and the strict hull gap excludes even residual NEC at that same load. The ratios are not claims at an externally fixed dimensional $\beta$ incompatible with the pure list, or about a state with that radiation content.

## 5. Allocations, weights and Appendix B

**Physical dictionary.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply stress by $8\pi G_N$. Traces $-6\Box R$ and $E_4/2$ give $\alpha\Box R-\beta E_4/2$. In $\ell_P^2/(360\pi)$ units the pairs are $(1,1),(6,11),(3,11/2)$ and $(-18,62)$ or $(12,62)$ [4,7,11]. Inverse-metric variation of the full $R^2$ action gives $-H^{(1)}$ per coefficient and volume; moving the gravity term right gives $\alpha=a_q-96\pi G_N\lambda_g$. Count that shift once. Twelve scalars and one vector give $(-6,74)$ or $(24,74)$; $+1/(1152\pi^2)$ on the full action subtracts 30 box units. With $r=37/3$, $u=2044287/98150000$, one copy has $a(0)\simeq.34319\ell_P$. Replication divides Planck curvature by count, rate by square root; no nonempty free list gives the wall Euler sign.

On the static cylinder $3(\alpha+\beta)$ already gives the coefficient of $a^{-4}$: scalar 6, Majorana $51/2$, vector 132 versus 222. The 90 difference is local, not radiation. A conserved isotropic difference at fixed trace scales as $a^{-4}$. In [19] $I_{\rm KM}=-H^{(1)}$ and the per-copy choice $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ works, or set it to zero and put $n_s(1+1/r)/(34560\pi^2)$ on gravity. Only the former assigns the net term to the field. On the causally convex full strip the unit harmonic has frequency one and norm density $1/(2\pi^2)$. One quantum in one copy adds $\cos(\eta-\eta')/(2\pi^2)$ before both inverse scales. The improved kinetic square in [20] and the curvature term contribute equally, giving density $1/(2\pi^2a^4)$ and $C_r/\beta=1440/n_s$. Comparing the certified maximum yields 162248, not 162247. At that count $c\ell_P\simeq.046156$, $R(0)\ell_P^2\simeq.049177$ near the maximizing weight. A mixture scales expectations down continuously. This uses a smooth difference, not a pure quasifree number state, autonomous quantization of the cut or control of higher corrections.

**Allocation versus rate.** The compensation null coefficient is $-(\alpha-a_q)c^4h_Q$, i.e. $59/31$ times the original residual box piece at ten with Maxwell, not minus that piece. The integrated Hessian is an end difference of $\dot W/a$. Thus $I_G=-2m_Y$, $I_{Q_q}=4B(p_qm_{WY}-m_{XY})$, $I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*)$. The cubic calibration integrates to $m_{XY}\ge0$, and $m_{WY}-2m_{XY}>0$ integrates $\bar Y^2$. Integrated residual positivity strictly orders matter then field zeros, even at isolated weak contacts. The half-floor allows positive matter on 616, not 615; all six stated field comparisons are negative under that floor. At varying shape $W_{\max}=2$, and the three integrated control maxima in §9 support both negative unshifted signs and the strict ordering $1/8<\Delta_*<\Delta_f<B/2-u<1/4$. Positivity alone is weaker.

I get the shared 760/821 interval $(.25209241554\ldots,.25697201559\ldots]$, first Euler count $259/2$ (two vectors, one Majorana). One vector at ten on 680/615 gives $c\ell_P\simeq2.190740,2.008736$, with $\lambda_g=-59/(172800\pi^2)$. At fixed $62n$ Euler units, parity pairs Majoranas, and replacing $j$ vectors costs at least $80j-5\lfloor62j/11\rfloor$ box units, starting at 55 and increasing by at least 50. Increase $\lambda_g$ by the cost divided by $34560\pi^2$. With the 680 gap $.0052735651117\ldots$, the cheapest and all-scalar replacements first work at 169 and 245 vector equivalents respectively, unrestricted mixed weight 249. On 667 the normalized sign crosses at $u\simeq.02546480504$, between the explicit rates. The fixed-ten window requires $.1+\Delta_* /(10u_{\rm hi})<p_q<.1+\Delta_* /(10u_{\rm lo})$, hence gap $.0020469815967\ldots$, cutoffs 434, 631 and unrestricted weight 683, respectively. These comparisons change content or rate and possibly the potential, not occupation numbers in one matter theory.

**Weight.** At Maxwell the gravity-only floors $.424,.4,.515$ hold in their respective printed scopes; at the upper weak ten contact the last becomes $.5113173\ldots$. Smooth positive weight near the closed multiplier range controls endpoints. In $\mathcal M_{kk}=f_gR_{kk}-f_g''$, integrating the Hessian contributes $-\int(\omega_g/f_g)\tau_g(f_g')^2$. Testing the Ricci term with $\psi_g^2=f_g\omega_g$ gives the strict negative short-strip square plus $2\int(\psi_g')^2$ by parts, hence bracket $(1-\tau_g)^2/2-\tau_g$. This proves strict negativity on $[2-\sqrt3,2+\sqrt3]$, not at slope zero. The pole test has integrand of order $-z^{1/2-s_g}|dz|$ with nonzero coefficient, logarithmic at $3/2$. The conditional covariant transformation uses inverse square because tangent twice and stress once lose three powers against one affine gain. It is not a quantum stress transformation rule. For a general line the cutoff cost tends to zero, the cross term by $L^2$ with ramp norm $O(a_b^{-1/2})$, giving only a nonstrict bound.

**Sharpness and negative control.** In B, $R=-6\Omega^{-3}\Omega_{,X_bX_b}$ since $\partial_\zeta\Omega=0$. The normalized Gaussian difference is even, between $-1/(m_b-1)$ and one and has zero half-integral. Its double primitive is bounded by the absolute first moment, order $k_b^{-2}$ for fixed $m_b$. Choose $m_b$ first, then $k_b$ using also $\inf B_b>0$. This keeps both floors globally. The unchanged cones give global hyperbolicity, the axis achronal; bounded $\partial\log\Omega$ bounds covariant momentum growth on finite affine intervals, bounded inverse metric then controls velocities. All geodesics continue; [14] applies without a cut. On-axis $d\ell=P_b^2d\xi$ and $R_{kk}=-2P_{b,\xi\xi}/P_b^5+4P_{b,\xi}^2/P_b^6=-2P_b''/P_b$ (last primes affine). Thus $\int P_b^2 R_{kk}=2\int(P_b')^2$ exactly. Any open positive-bracket interval admits the stated nonconstant excursion constant outside a compact transition; no prescribed asymptotic multiplier. This proves necessity even for curvature-generated multipliers **without** residual NEC or rank constraints.

For the cosine transverse variant the null part squares to zero and annihilates the transverse projector. The Ricci-square contraction is $RR_{kk}/3$, so $H^{(3)}_{kk}=-RR_{kk}/3$. With $P_b=B_b^{\gamma_b}$ and $\alpha+\beta=3\kappa_b$, the $B_b''$ terms cancel in the residual, leaving $2\gamma_b(1-\gamma_b)(B_b')^2/B_b$. The field is $-(1+2\gamma_b)B_b''$. Its integral is zero, the sum positive, the total $-2\int(P_b'/P_b)^2<0$. At a maximum of the bump the transverse coordinate-null contraction instead has leading term $-(2\gamma_b+1/(3\kappa_b k_b^2))(1-\cos k_bX_b)B_{b,\xi\xi}$: Ricci contributes $-2(\gamma_b+(1-\cos k_bX_b)/(6\kappa_b k_b^2))B_{b,\xi\xi}$, the Hessian $2\gamma_b\cos(k_bX_b)B_{b,\xi\xi}$. Smooth dependence on $\epsilon,1-\cos k_b X_b$ and exact axial vanishing there give the same transverse factor on the quadratic error. This excludes **every open tube**, not merely some distant event. The rank remainder is generically two. The FRW $Y$ diagnostic is not defined for these non-FRW metrics; small fixed-order absolute jets would not establish joint relative slowness.

**Pointwise global tests** (NEC/WEC/DEC/SEC, 0 fails somewhere, ? not established). For the warps these signs persist on the natural extensions; a negative null contraction suffices to exclude the other three. Where $G_{kk}<0$ with residual NEC, $T^Q_{kk}\le G_{kk}$ compares that contraction, not norms.

| Tensor and domain | Bits and reason |
|---|---|
| Round / wall residual; corresponding scalar where realized | 1110 / 1001. Closed SEC tail; wall density $p$, pressures $(\rho,-p,-p)$, SEC uses $N,\rho-p$. |
| Warp $G,T^Q$ and each nonzero signed piece | 0000 each. Total negative average, residual NEC; responses change sign at separate probes. |
| Positive radiation, zero tensor | 1111 each, nonstrict. |
| Shifted residual through / above ceiling | 1110 / 0000. Equality need not admit a scalar. |
| Enlarged net model below / from threshold on five rows | 0000 / 1110. Varying net model always 0000 for finite load. On 667 the separate center test also works for $1/r\in[.096,.102]$. |
| Unloaded $Q_q,\mathcal M$, nonzero compensation; matched sum at any transfer | 0000 each. Entire Euler assignment, constant box, including weak 667. |
| Transferred field below $\delta_N$, between finite $\delta_N$ inclusive and $\delta_D$ exclusive, from finite $\delta_D$ | 0000, 1100 if nonempty, 1110. No middle case on the five-pair simplex or 667. |
| Unassessed hull residual | ????; no sign by convex interpolation. At a successful matched field load 0000 by the gap. |
| Comparison cosine total and model / residual | 1110 each / 1110, 1111, 1001 for positive, zero, negative vacuum density respectively. |
| B first excursion | $G,\mathcal M$ 0000 by varying $P_b$ and inverse weighting. General residual, model, field and compensation ???? absent further parameters here. |
| B cosine variant | $G,S_{\rm cl},T^Q,Q_q,\mathcal M$, nonzero compensation all 0000 by the transverse sign, integrated signs, changing second derivative and inverse weighting. |
| Independent state, omitted corrections, boundary stress | ????; not determined by the trace. |

## 6. Proof boundary, ordered revisions and search

I used read-only status for the three existing projects and fetched the [public source tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) at `ac594619384a5e967345031d24b2ecf6b5ba4809`. I compared every listed payload against both the sums and the receipt map (7, 7, 34 files respectively; not an inference from a landing page). In this table the two hashes are full; the last two prefixes lock the sums and receipt themselves.

| Project / source links | Challenge SHA-256 | Main SHA-256 | Lists, receipts |
|---|---|---|---|
| [anec-effective-coupling-wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) / [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) / [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/comparator.json) | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b` | `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` | [8802ad07f264](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/SHA256SUMS) / [0d4e740ee2e9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json) |
| [anec-effective-coupling-static-wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) / [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) / [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/comparator.json) | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71` | `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` | [65a656bf7c47](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/SHA256SUMS) / [5a658f44cf10](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json) |
| [anec-effective-coupling-wide2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) / [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) / [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/comparator.json) | `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11` | `4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86` | [f1f9704d2a98](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/SHA256SUMS) / [f30924c65517](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json) |

The single configured theorem in each `Challenge` versus `Main` comparison matches the signature at Challenge lines 274/273/274 and Main 8612/8636/573. Shared definitions through `A_F` match Main or [W2Base1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean). Specifically: Challenge 19–64 fixes the coordinate law; 103–134 needs a differentiable affine solution with nonzero tangent on all reals and excludes absolutely continuous competitors; 158–191 specifies Lorentz metric, inverse time sign, smooth conserved full components and integrable total contraction; 199–237 requires one global conformal map and causal or null residual signs; 245–262 requires an actual rank bound, not diagonalizability. The statement is a negated universal chart implication: the formal comparison does **not** assert all prose properties of the displayed formulas. The static root is NEC only, not a WEC counterexample with WEC assumed. The extra band is closed only.

Closed Main 4413,4475–77,5647–48 and split W2Base3 291–93,1463–64 use nested sech coordinates; the inverse hemisphere variables $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ give $1+|y|^2=\prod\cosh^2\xi_j$, pulling back the projective round metric. Static Main 3051,3066–67,3882–83 uses the Poincaré chart with radial exponential. Compare closed 6168,6851,7508 and W2Pa/bDefs line 16 onward for the even powers, not a polynomial with consecutive powers in $T$. This is a coordinate equivalence and source-level scope check, not an extraction of the new certificates.

Toolchain `leanprover/lean4:v4.35.0`, resolved entries in the public manifests:

```text
mathlib            56a005855ea17e0b0958f73ec801ae140b0a1679
plausible          dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient   d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph        a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets       df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop              4a174c490d8707121c4a9290800489f105d85e07
Qq                 dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries          66e469188fe07963e5cf666c7d4433f45b8131c5
Cli                c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

Compare [closed](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lake-manifest.json), [static](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lake-manifest.json), [bridge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lake-manifest.json). The resolved Mathlib pin agrees with each receipt, but the declared/input revision discrepancy (`v4.35.0` versus hash) and static/bridge warning must be preserved. Allowed axioms `Classical.choice`, `Quot.sound`, `propext`; nanoda enabled. Each accepted plain receipt reports nanoda and lean-default, then paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Reported exit codes zero and export sidecar match, not a fresh independent audit.

**Time order** (December 2026 UTC; statuses versus comparison finishes): 11th closed lock 23:51:59, proved 150 at 23:58:02, static lock 23:59; 12th closed 120 at 00:02:25, bridge lock 00:06:20, closed 121 at 00:13:21, static failed 152 at 00:22:26, proved 153 at 00:26:35, static 123 at 00:30:07 and 128 at 01:21:43, bridge failed 177 at 04:00:48, bridge 155 at 07:11:09 and 161 at 09:29:39. I traced the successful bridge Main's 27 split modules. The stored 8,122-line failed monolith `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155` is not the accepted 603-line Main; Feff4's 300-second audit timeout is not an acceptance, rejection of the later comparisons or a clean axiom print. Public [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` records 155, [next](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c65517` adds 161 on the same 34 inputs. Earlier `8d116a90` payload, complete proof attempts, original binaries, all resolved working trees and a clean external reconstruction remain **unchecked/internal-only, not replayed**. No proof job, build or comparator run.

**Draft path in chronological order.** These are directly fetched path versions, not inferred from the v-number. No public v10 identity inferred from local bytes.

[09bb91e90f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) `385fd92010ddd66d` → [fdf8f32326](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) `1a361122c5e2d158` → [1e9312c8a1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/papers/positive-coupling.md) `b53ff7464368e935` → [adfb82e9ff](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/adfb82e9ff147cb6365313f6ecfcebd077317653/research/papers/positive-coupling.md) `5cce6e00df28031c` → [eab1c1404f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/eab1c1404f9e5146096d15b2dff5a7a9889064b9/research/papers/positive-coupling.md) `98cf6154de67b966` → [47f542b593](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/47f542b5936472302697d843e210745c5939722a/research/papers/positive-coupling.md) `61da4ee8d9611324` → [9865df7e88](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9865df7e8861ef06a5f0b32b9e6d41a6251be8c8/research/papers/positive-coupling.md) `be56af70e3856b15` → [44bd260998](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-coupling.md) `8434816b555f4691`.

Synthesis [v8](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md) `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a` §4.3 and [v9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/195652f24136149165b9e400955b2a03a3108381/research/papers/frw-anec-classification.md) `68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd` §4.3 and lines 1036–47: the stronger maximum argument is compatible, the radiation and assignment comparisons should be read with their explicit v8 paper pins (1103,1147), not as certification of a moving companion. The v9 tree itself contains the later paper. Keep one classification with a technical companion, no duplicate priority claim.

**Search provenance, partial.** Feff3 task 115 preflight 11 December 23:26:20, SciPy 1.18.1 per supplied internal evidence, evaluation 23:30:23 of the endpoint-divided margin, paired solver 23:35:11, continuation 23:35:41–45 passing the full fitted vector, then 12 December 00:00:41 UTC bridge continuation. Feff3's shorter public description is not that complete script. Do not conflate earlier separate degree trials or alternate rounding with this chain. I checked the resulting integer profiles directly, not the historical optimizer. Raw private runs, full grids, settings and restart environment are internal-only and not independently replayable from these notes. No solver-success or optimal-discovery claim is needed.

## 7. Primary passages and convention audit

Numbering follows v10. I opened the quoted equations or theorem text, including scans for [17–18]; locations refer to the linked edition's printed numbering where available. Hash prefixes refer to the bytes retrieved for this review. This is a comparison of the relevant hypotheses, not an endorsement of every conclusion or a comprehensive priority search.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2) `1204eaeeb0c6` — pp. 2–3, Condition 1: self-consistency and semiclassical regime matter. An unrestricted local identity with residual NEC is not this physical conjecture.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2) `4afa2aac9961` — pp. 3–4 (2)–(3), p. 8 (37)–(42): affine scaling and an anomalous addition in a localized background perturbation, not the backreacted split or mere homogeneous tensor rescaling.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2) `67b6960e8aef` — pp. 4,6,8–9 (6)–(8), after (14), (27),(31)–(35): $M_P^2=1/G_N$, $\alpha=8\pi G_N c_{CS}$, $\beta=-16\pi G_N b_{CS}$; integration freedom and local ambiguity precede the flat radiation-free specialization.
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1) `ecd5ce6c5f3b` — pp. 9,14–15 (2.13a,b),(4.1)–(4.3): opposite third tensor and $+12$ vector. Curvature and coefficient sign must be mapped together.
5. [Bürwig–Easson](https://arxiv.org/pdf/2605.18965v2) `1369f32df130` — pp. 4,6 (2.6), Theorem 3(b), (4.2): full all-time positive scale, regularity and bounded curvature enter the Einstein comparison, not arbitrary closed subcharts or an assigned field.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) `d9cfe15edcdb` — p. 2 (2)–(4) and following: normal, slice curvature and potential change together. No automatic anomaly reversal theorem.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3) `6cc805557b48` — pp. 5,8–11 (2.2), (3.1)–(3.9), §3.1 n.6: Majorana count and wall reduction; the AdS case omitted in that argument cannot supply the present branch.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2) `6cbfa4dff875` — pp. 5–6 (2.8)–(2.11): boundary term and sign for a nonminimally coupled scalar, not a proof under independent multipliers.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1) `bee6789aae3c` — pp. 2,4–5 (2),(13),(16)–(18): flat wall, adjustable box removed; not the curved short strip with retained fourth derivatives.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2) `64096ee0c237` — pp. 7,13,15–17 (2),(16),(18),(23)–(27), n.6: no local square term in the comparison; width convention includes a $\pi$ contribution versus doubling. Junction and boundary conditions are extra assumptions.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) `7260b86c383a` — pp. 7–8,11 (2.3)–(2.9),(2.15)–(2.16) and following, (2.27)–(2.28): Dirac count, both vector prescriptions, finite square shift, $C=\alpha_{HHR}/2$ in their regular prescription, closed de Sitter branch. Not a universal zero state constant.
12. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e` — v1 pp. 7,13–16 (2.3)–(2.5),(3.5)–(3.14): Casimir included; expansion division and minus in (3.12) versus plus in (3.14) obstruct using this as an undivided turning theorem.
13. [Santos et al.](https://arxiv.org/pdf/0807.2443v2) `55976ff2cced` — pp. 2–3 (1)–(7): Jordan null form with opposite scalar-curvature convention and further focusing assumptions. A positive derivative alone does not supply those signs.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353) `069c6f4bcb1c` — p. 1 Theorem 1: time-oriented globally hyperbolic timelike complete spacetime with sufficient differentiability gives $C^0$ inextendibility. Applicable to full round and B, not to the static case.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) `5618b4f41f52` — p. 3730 §§V–VI: perturbative Taylor selection. Does not classify every branch of the fourth-order law.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) `61b0ad05165a` — pp. 3314–15 (26)–(29), §V: additional perturbative constraints; flat vacuum energy argument, not de Sitter stability with a cosmological term.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) `c57d14a515a0` — pp. 1954–55 (3)–(10), 1957–58 (32)–(39): reducing the **printed Friedmann** (9) gives $2H\dot W-YW,X^2$ and $\alpha=6(a_S+b_S),\beta=-\gamma_S$ there only. Unit static evaluation of (3)–(5) gives $-18,-6,3$; the second contributes $-2b_S$, not $-6b_S$ after normalization, and tracing (4) leaves an extra Ricci square. The $\Lambda=3$ static test of (32)–(34) leaves spatial defect $2g_{ij}$ despite the constraint. In (39) the mixed lapse power is $-3$. No off-shell rank-one, lapse or full-action equivalence inferred.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a5689085` — pp. 438–39 (1)–(4): $+---$, opposite trace convention, photon 62 and $-18$; retained nonlocal response matters outside this truncation. Not a substitute for [34].
19. [Kontou–Meda](https://arxiv.org/pdf/2612.37425v1) `9171a6f75159` — v1 pp. 13,15–16,19,22 (59)–(63),(67),(69a),(79), Proposition 3.1 (92)–(96),(119)–(121): regular closed homogeneous $C^4$ case, $m=0,\xi=1/6$; tensor sign and reference pure quasifree prescription as in §5. Does not identify an arbitrary count transfer with such a state.
20. [Sanders](https://arxiv.org/pdf/2007.14311v2) `2480881aed50` — pp. 2,5–6 (6),(24), Theorem 3.1 (32)–(33): static $m^2+\xi R>0$ and improved stress fix the unit-mode calculation; the argument here uses a smooth difference before transport.
21. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) `b70b72d65ae1` — journal pp. 9–10 (22)–(25): second variation has a moving-end shape term and opposite metric signature. Fix both ends and change the index sign; I used a direct compact argument.
22. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1) `5f11c5c33030` — pp. 2,9 (1.1), Theorem 3.1(i): ordinary null completeness, dimension excess one and weight $-\log f$ in the coincident case. Neither split-slope theorem nor a proof from positivity alone.
23. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2) `9ef709aeb7bb` — p. 4 Theorem 1.6(i) and following; p. 20 preceding §5.4: note the weighted completeness used in proof for the positive finite range. Do not transfer a displayed omission to this argument.
24. [van Holten](https://arxiv.org/pdf/1301.1174v2) `a18a1011907b` — v2 §8 pp. 19–20 (113)–(116): signed scalar coordinate across turns; no justification for gluing arbitrary positive square roots at both sides of a zero.
25. [Pinamonti](https://arxiv.org/pdf/0806.0803v2) `58d76eedcc2a` — pp. 4,6–8 CLoc and Lemmas 2.1–2.4: conformal transport under the stated causal embedding, not a fixed renormalized subtraction rule.
26. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a6216` — p. 2695 lower notice: lower limit at the beginning and two withdrawn finiteness statements. Neither the upper notice nor an amended proof of [31–32].
27. [Koksma–Prokopec](https://arxiv.org/pdf/0803.4000v2) `e4adbc57190c` — pp. 3,6,13–14 (2)–(3),(24)–(26),(54)–(57): $\mu_{KP}=-8\pi G_N b'$, $\nu_{KP}=-8\pi G_N b''$, $\alpha=2\mu_{KP}/3-\nu_{KP}$, $\beta=2\mu_{KP}$. Same radicand under the identification; different matter and dynamics, no new universal exponent.
28. [Cesar e Silva–Bertini–Shapiro](https://arxiv.org/pdf/2608.09720v1) `b14b3a010fc0` — pp. 9–12 (31)–(37), §4.2.1: auxiliary even-branch numerical analysis is not proof of an all-time orbit or stability in this scalar theory.
29. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1) `f8f279b9fe0d` — p. 5 (3.1): with the unrescaled tangent include the fourth inverse power of the conformal scale for the affine Ricci contraction. This agrees with the axial calculation after rescaling.
30. [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) — **unchecked**: APS PDF access returned 401.
31. [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) — **unchecked**: APS PDF access returned 401.
32. [Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) — **unchecked**: APS PDF access returned 401.
33. [Parker–Simon journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) — **unchecked**: APS PDF access returned 401.
34. [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) — **unchecked**: DOI landing HTML, not the primary passage.
## 8. Inherited dispositions

M, P, E entries below refer to the R12 request series; § numbers in this table point to this report. Newly raised v9 matters and R23v9E1 are adjudicated individually in §1. A satisfied disclosure is not a proof of missing evidence.

| Request | Decision and boundary |
|---|---|
| R12a, S03c/.4, R2, S10.6 | Met for the stated law, counts, signs and scales (§§3,5); no free wall realization. |
| R12b, S03d/.5 | Met: independently reversed coefficients and causal extension tests (§2); not the flat or junction models [6,7,9,10]. |
| R12c, R12M1 / R12-M1 / A03-M1, S03.6 | Met: unique metric part, no smooth rank-factor assumption; common-kernel bound (§2). |
| R12M1.1 / R12-M1.1, A03n–n.3, R23v6E2/P4a | Met: actual mixed eigenvalue, null remainder, correct boundary sign, fixed-end screen argument (§2). |
| R12d | Met narrowly: [10] uses a different width, treatment of the exterior, junction and omitted square term. |
| R12e, R1, S10.4 | Partial: public map and targets checked (§6); clean independent reconstruction open. |
| R12e.1 | Disclosure met: distinct monolith failure, split timeout and accepted comparisons. Recover original declaration-level evidence. |
| R12e.2 | Retrospective receipt update met; first payload and all intermediate changes not established. |
| S03a/.1, S03e.1, A03j.2, R23v6M2 | Met: raw versus coefficient minima, amplitude and normal eigenvalue tests (§3). |
| S03.2, R12-C7.3, R12-P8.3, R23v3E5/v4M1/v7E5 | Met: inclusive floor under positive $C_\star$ and full hypotheses; end length has time units (§2). |
| S03b/.3, R5, R12P1 / R12-P1 / A03-P1, A03k/.1 | Met: density in rate units, pressures, residual versus specific reconstructed source and SEC tail (§§3,5). |
| S03e/.7, A03f.1, A03v5-C4 search, R12-P6.4, R12v7M4 | Partial: timing and objective recovered internally, not a public restart record (§6). |
| R3 analogue, S10b/.1, R23v4P3 | Met for both simultaneous tests; no universal impossibility conclusion (§3). |
| R4, R6 analogues, A03i.3–6a, R23v5M3/P4 | Met: proper images, natural completions, causal domains and regularity classes (§2); varying cutoff inclusive (§3). |
| R12P2 / R12-P2 / A03-P2, A13b.6, R12-P8.2 | Conditional: static coefficient not a second radiation load, gravity versus field placement (§5). |
| R12-C7.1, R23v3E2/E2a–d/E3, A03h.1–5a | Met: fraction and absolute optima, pressure and uniform end limit (§4). |
| R12-C7.2, R12-P8.1, A03h.5b–c/.7 | Met only for unforced homogeneous smooth canonical scalar; interior contact is a real obstruction (§4). |
| R12-C7.4, S11b/.1 | Conditional on printed equations [11,12,17]; no universal integration constant, [33] unchecked. |
| R12-C9.1, R12v6P3, A03h.8, A03j/.1 | Met: piece signs, noncoincident transfers, inclusive onsets and varying obstruction (§§4–5). |
| R12-C9.2, R12v6P1, A03l.9–10 | Met: negative of the change, not necessarily of the old term (§5). |
| R12-C9.3, R12v6P4 | Met: changed rates or assignments are not changes of occupation number. |
| R12v6P2, R23v6P4, S11b.4, A03h.6/.6a–d | Conditional: [19,20,25], count 162248, separate placements and endpoint closure (§§4–5). |
| R12v6E1, R23v5P2/E6, R23v6P1, A03l/.1–12 | Met: moments, fixed-shape seams and signs. No use of old mixed-path optimality or fitted jets. |
| v7M1 | Met: actual 99 versus elevated 113 controls (§4). |
| v7M2, A03l.16 | Met: weak zero, two strict rates and lower-only weak reconstruction distinguished. |
| v7M3, A03n.4–6 | Met via relaxed test; no stronger factorization needed. |
| v7P1, A03l.17/.17a | Met: gravity-only floor distinct from net and inverse-weight result. |
| v7P2 | Conditional on state prescription, not an autonomous cut or pure quasifree excitation. |
| v7P3 | Met as comparison with [21–25], no assertion of priority. |
| v7E1, A03m.3/.3a | Met as a local infimum only (§3). |
| v7E2, A03l.13 | Met: ten and matter-zero intervals differ (§4). |
| v7E3, A03l.14 | Met: assignment window and 630/631 sign tests. |
| v7E4, A03l.15 | Met: unloaded upper contact also fails KG smoothness. |
| v7E5, A03n.3a–c | Met: opposed slopes in both orders, stronger residual-credit exclusion. |
| v7E6, A03l.18–20 | Met under one prescription: 169, 245, 249 answer distinct questions. |
| v7E7, R23v7P2/E2, A03l.21 | Met for fixed full Euler assignment (§4), not arbitrary state dependence. |
| v8M1, R23v7E3 | Met for pinned companion references (§6), not moving revisions. |
| v8M2, A03m.4 | Met: degenerate minimum versus quartic maximum (§3). |
| v8M3, A03k.2–3 | Met: divergent jet and finite gluing after profile choice (§4). |
| v8M4 | Met: all constant box choices including 667; $.515$ only on the explicit segment. |
| v8P1, R23v7E6 | Met for actual constrained modes, not just scalar roots or trace mass (§3). |
| v8P2 | Met: affine rescaling has a conditional stress weight; not a frame equivalence. |
| v8P3 | Met: no matched repair, separate first replacement versus arbitrary mixed content (§5). |
| v8P4 | Met: distinguish pinned editions and [24] v2. |
| v8E1, A03l.24–27 | Met: six floor comparisons, common assignment count $259/2$ and list minima. |
| v8E2, A03l.22–23/.28, A03o–o.2 | Met: strengthened probes and old negative control; see §4 for further extensions. |
| v8E3, A03o.3, R23v7E4 | Met as a disclaimer: separate optimizer not a premise; checked exposure of negative coupling, not global optimality. |
| v8E4, A03l.29 | Met for the two separate normalized minimax tests, not full-axis maxima. |
| v8E5, A03l.32–34 | Met with closed-range scope; bracket sharpness without residual assumptions (§5). |
| R7, S10a/.2, A03v5-C1, R12-P6.2/P8.4, R23v7P1 | Technical companion justified, use one classification; separate catalog reconciliation not attested here. |
| A03v5-C3 | Coordinate equivalence met, not component identity (§6). |
| R9, S10c/.3/.10 | Met: no propulsion or workflow-certification interpretation. |
| S10d/.7, S10e/.8, R12-P6.3, A03v5-C4 notation | Largely met: common template, normalized regimes, notation, numbered references; minor edits §1. |
| S11a/.1, S10.9 | Partial: [26] checked, [30–34] unchecked. |
| S11b.2/.2a–b, A03v5-C2, R12-P6.1 | Met for [15–17] as printed comparisons, not complete action equivalence. |
| S11b.2c–f | Reject unwarranted lapse, clock and conserved off-shell inference. Independent action derivation and edition resolution open. |
| S11b.3 | Met: [13] has further focusing assumptions. |
| S12a, S10.5 | Independent correctness review supplied; separate physical-relevance review on the same bytes required. |
| S12b | Signed check and revision locks supplied. Missing evidence not replayable here. |
| S12c, R8 | **Hold** for a human QFT-on-curved-spacetime specialist, especially action conventions, state, subtraction and control of corrections. No agent release authority. |

## 9. Runnable independent calculation

Save only the Python block below as `review17.py`; run `python3 -I -B review17.py` without optimization. I ran the same source via `python3 -I -B -` on standard input (CPython 3.12.3, standard library only). This is isolated algebra, **not Lean**. No evidence program is invoked. Source SHA-256 including terminal LF: `75d2fd1ab3859788f43138aa46d32560914e61070217a4374e877163c2d05296`.

Assumptions: the displayed law, units, six coefficient lists and varying ansatz. The tensor test begins with independent proper jets; $D,E$ there denote proper derivatives of $W$, then are reused locally for the two axial derivatives of $B_b$. The isolated axis contraction check absorbs one $B_b$ and sets $\kappa_b=1$. The transverse jet at $\gamma_b=1/2$ uses $\kappa_b=k_b=1$ and stationary bump values; the sign proof for the open domain is in §5, not extrapolation from these samples.

`geo` clears $q^2$ from $X,Y,W$ and $q^4$ from $h_Q,j_Q,d_{\Box}$. `law` returns the numerators of $F,\rho/c^2,N/(c^2z)$. `bern` uses normalized Bernstein coefficients, `test` bisects by de Casteljau with common powers of two stripped or inserted. A return count is leaves, not sample points. Weight exponents are base 17 with total degree at most 16. The $x$ stride is 128 (largest univariate rate-stationarity degree 99; moments use direct arrays). The tensor variables use a separate injective base-eight encoding. `scaled` computes $58!$ times the controls by cumulative additions; for each convolution at most 495 products enter one digit from either summand, and both absolute bounds are checked below one quarter radix before signed decoding.

`mean` integrates $x^j$ with weight $1/(\pi\sqrt{x(1-x)})$. For fixed shapes the three sums use $q/625$ and powers through 142; adjoint convolution moves each multiplication to the moment array. The checked majorant $510000000\sum_{i\ge143}\binom{i+2}2(.6)^i<2.57\cdot10^{-19}$ uses the first omitted ratio bound $.6(146/144)$. For varying shapes the first omitted term and ratio bound give $10\cdot45(.07)^8/(1-.0875)<2.85\cdot10^{-7}$, below every displayed sign margin. The fixed shape lines print $L/\pi,\Delta_*,\Delta_{1/2},m_{XY}/m_{WY}$ and the endpoint triples are $I_{\mathcal M},I_{Q_q},\Delta_f$ at Maxwell. Rational coefficient and sign calculations precede display rounding. The 667 enclosures use both moment-bracket endpoints; in the zero-locus stationary polynomial the uncertain term is affine in the moment. The extra simplex candidate test uses label `candidate` for $p_q$, exact optimum, float, nonzero coefficient count and positivity. No numerical root solver or floating-point sign search is used for the certificates.

```python
from fractions import Fraction as F
from math import comb, factorial, lcm, sqrt, pi
from itertools import product
class P(dict):
    def __init__(self,d):
        if isinstance(d,dict):super().__init__((i,v) for i,v in d.items() if v)
        else:super().__init__({0:d} if d else {})
    def __getitem__(self,i):return self.get(i,0)
    def __add__(self,b):
        d=self.copy()
        for i,v in poly(b).items():d[i]=d.get(i,0)+v
        return P(d)
    __radd__=__add__
    def __neg__(self):return self*(-1)
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        if not isinstance(b,P):return P({i:v*b for i,v in self.items()})
        d={}
        for i,v in self.items():
            for j,w in b.items():d[i+j]=d.get(i+j,0)+v*w
        return P(d)
    __rmul__=__mul__
    def __pow__(self,j):
        if not j:return P(1)
        if j%2:return self*self**(j-1)
        h=self**(j//2);return h*h
    def __truediv__(self,c):return self*F(1,c)
    def __call__(self,a):
        t=0
        for i in range(max(self,default=0),-1,-1):t=t*a+self[i]
        return t
poly=lambda b:b if isinstance(b,P) else P(b)
seq=lambda *v:P(dict(enumerate(v)))
x=seq(0,1);z=1-x; stride=128;U=P({stride:1})
def d(f):return P({i-1:v*(i%stride) for i,v in f.items() if i%stride})
def drop(f,j=1):
    assert min(f)>=j
    return P({i-j:v for i,v in f.items()})
def dz(f):
    t=P(0);s=0
    for i in range(max(f)+1):
        s+=f[i]
        if s:t[i]=s
        if i%stride==stride-1:assert not s
    assert not s
    return t
def at(f,a):return sum((P({i//stride:v*a**(i%stride)}) for i,v in f.items()),P(0))
def bern(a,l=0,r=1,n=None):
    p=a if (l,r)==(0,1) else a(seq(l,r-l))
    m=max(p,default=0) if n is None else n
    assert m>=max(p,default=0)
    return [sum(v*F(comb(i,j),comb(m,j)) for j,v in p.items() if j<=i) for i in range(m+1)]
def test(a,l=0,r=1,n=None,strict=True):
    b=bern(a,l,r,n);D=lcm(*(v.denominator for v in b))
    def go(t,k):
        if min(t)>0 or (not strict and min(t)==0):return 1
        assert k<26 and min(t[0],t[-1])>=0,(l,r,k)
        left=[];right=[]
        while t:
            left.append(t[0]<<(len(t)-1));right.append(t[-1]<<(len(t)-1))
            t=[i+j for i,j in zip(t,t[1:])]
        return go(left,k+1)+go(right[::-1],k+1)
    return go([int(v*D) for v in b],0)
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),
 (760,[-558,223,-195,109,-57],14,20,2229,1517),
 (821,[-388,101,-88,38,-24],20,28,1759,1238),
 (616,[-1080,868,-980,1035,-1008,669,-235],7,F(17,2),3282,2609),
 (615,[-1069,817,-890,898,-850,550,-194],F(17,2),10,2674,2212),
 (667,[F(i,5) for i in (-4349,2757,-2674,2054,-1366,550,-194)],10,10,2540,2553)]
def geo(q,K):
    L=q-2*z*d(q);A=z*((L+2*x*d(L))*q-2*x*L*d(q))
    E=2*z*(q*d(A)-2*A*d(q));C=z*((E+2*x*d(E))*q-6*x*E*d(q))
    J=z*q**4/(K*K);X=x*L**2+J;Y=A-J;W=Y+2*X
    h=2*(C+3*x*L*E+6*A**2+2*J*(x*L**2-A-J));j=4*X*Y
    box=3*Y*W-6*x*L*(E+4*L*Y+2*L*J)
    assert not (h-4*Y*W-2*(z*(q*((E+4*L*Y+2*L*J)+2*x*d(E+4*L*Y+2*L*J))-6*x*d(q)*(E+4*L*Y+2*L*J))-x*L*(E+4*L*Y+2*L*J)))
    return L,X,Y,W,h,j,box
def law(q,X,Y,W,h,j,box,u,B):
    return q**2+2*u*W-2*B*X,3*X*q**2-3*B*X**2-u*box,dz(-2*Y*q**2-u*h+B*j)
def mean(p):return sum(a*F(comb(2*i,i),4**i) for i,a in p.items())
# Independent indeterminates for X,Y,H and the first two proper W derivatives.
X,Y,H,D,E,a,b=[P({8**i:1}) for i in range(7)];W=2*X+Y;J=X-H**2
for e in (-1,1):
    sg=[e,-e,1,1]
    # Warped stereographic fiber at spatial origin; coordinates normalized at event.
    def con(i,j,k):
        if not i:return -e*sg[j]*H if j==k and j else P(0)
        return H if (j==0 and k==i or k==0 and j==i) else P(0)
    def der(i,j,k,l):
        if not l:
            if not i and j==k and j:return -e*sg[j]*(Y+J+2*H**2)
            if i and (j==0 and k==i or k==0 and j==i):return Y+J
            return P(0)
        if i*j*k==0:return P(0)
        return e*J*((i==j)*(k==l)*sg[k]+(i==k)*(j==l)*sg[j]-(i==l)*(j==k)*sg[j])/2
    I=range(4);ric=[]
    for j,k in product(I,repeat=2):
        r=sum(der(i,j,k,i)-der(i,j,i,k)+sum(con(i,i,m)*con(m,j,k)-con(i,k,m)*con(m,j,i) for m in I) for i in I)
        if j==k:ric.append(sg[j]*r)
        else:assert not r
    S=sum(ric);assert S==-6*e*W
    Hess=[-6*E]+[-6*H*D]*3;rho=3*X-3*b*X**2+a*(3*Y*W-6*H*D)
    N=-2*Y*(1-2*a*W-2*b*X)+2*a*(E-H*D)
    for i,r in enumerate(ric):
        J1=2*Hess[i]-2*sum(Hess)+S**2/2-2*S*r
        J3=r**2-2*S*r/3-sum(t*t for t in ric)/2+S**2/4
        assert r-S/2-e*(a*J1/6+b*J3)==e*(rho if not i else rho-N)
    assert not (6*H*Y*(1-2*b*X)+a*(3*(D-4*H*Y)*W+3*Y*D-6*(Y+J)*D-6*H*E)+3*H*N)
# Axis affine identities after multiplying by B. Symbols D,E are B', B''.
g=X; B=Y; kr=-2*g*(B*E+(g-1)*D**2);alpha=-6*g;beta=3*(1+2*g)
assert kr-alpha*B*E/3==2*g*(1-g)*D**2
assert -(1+2*g)*B*E+2*g*(1-g)*D**2==kr-B*E
# Perturb the dimensionless density at the outward equilibrium H=1.
h,p,r,w,u,B=[P({8**i:1}) for i in range(6)]
lin=3*(1-2*B)*(2*h+w)-u*(6*(p-w)-6*(r+4*p-2*w))
assert lin==6*(u*(r+3*p-w)+(1-2*B)*(h+w/2))
print('both signed curvatures, residual components, conservation, axis, constraint OK')
def moments(q,K,ps):
    # Integrate against powers of (1-q/625) by adjoint convolution.
    a=5*(625-q); base=3125; m=max(max(p) for p in ps); r=142
    assert all(k.denominator==1 for k in a.values()) and min(bern(q))>=250 and max(bern(q))<=1000
    assert all(sum(map(abs,p.values()))<510000000*K*625**3 for p in ps)
    a=[(i,int(v)) for i,v in a.items()];n=m+r*max(q)
    weights=[comb(2*i,i)*4**(n-i) for i in range(n+1)];s=[0]*(m+1)
    for k in range(r+1):
        for i in range(m+1):s[i]=base*s[i]+comb(k+2,2)*weights[i]
        if k<r:weights=[sum(v*weights[i+j] for j,v in a) for i in range(len(weights)-max(q))]
    return [sum(v*s[i] for i,v in p.items())/F(4**n*base**r*K*625**3) for p in ps]
counts=[0]*3;mins=[10**30]*3;models=[];maxp=F(9,31);corner={};commonlist=[]
for row,(K,v,r0,r1,s0,s1) in enumerate(rows):
    q=seq(1000,*v);L,X,Y,W,h,j,box=geo(q,K);Q=q**2;Q4=Q**2;Q8=Q4**2
    my,mxy,mwy=moments(q,K,(Y*Q,X*Y,W*Y));ds=my/(2*mwy);pf=mxy/mwy
    print('shape',K,mean(q)/K,round(float(ds),14),round(float(Q[0]/(4*W[0])),9),round(float(pf),9))
    assert min(bern(L))==q(1)>0>q(1)+4*d(q)(1) and mean(q)<K
    assert h[0]>0>h(F('.30')) and min((2*Y*Q-h/8-F('.026')*Q4)(t) for t in (0,F('.3')))>0
    assert min(bern(W))>0 and min(bern(drop(W[0]*Q-Q[0]*W)))>0
    cy=Y[0]/Q[0];assert min(bern(drop(cy*Q-Y)))>0 and min(bern(cy*Q+Y))>0
    y1=2*z*(q*d(Y)-2*Y*d(q));y2=z*(q*(y1+2*x*d(y1))-6*x*y1*d(q))
    ms=[];rel=[];ls=[];probe=F(1,4);k=F('.26')**2
    for i,(s,r) in enumerate(((s0,r0),(s1,r1))):
        u=F(s,100000);B=r*u;f,rho,N=law(q,X,Y,W,h,j,box,u,B)
        assert test(rho-z*N) and test(f-Q*F(6575 if row<3 else (10000 if row<5 else 20000),1000000))
        assert test(N-Q4*F(1,200 if row<3 else (500 if row<5 else 250)))
        bmin,dmin,d2min=(1800,1290,3860) if row<3 else ((2000,1240,3760) if row<5 else (2080,1310,4005))
        assert 3000*B*(X+Y)[0]>bmin*Q[0] and B*10**6*k*y1(k)**2 > dmin**2*cy**2*q(k)**6 and 1000*B*abs(y2[0])>d2min*cy*Q4[0]
        mg=maxp*B-u;assert test((1-F('.515' if row==5 else '.424'))*Q-2*mg*W)
        if K in (760,821):commonlist.append(((u+ds)/B,(u+Q[0]/(4*W[0]))/B))
        if K==680 and i==0:
            gap=maxp-(u+ds)/B;print('680 gap and substitutions',float(gap),*[float(-2*my+4*(mg-B*F(40,31*k))*mwy) for k in (244,245)])
        ls.append(tuple(round(float(vv),9) for vv in (-2*my+4*mg*mwy,4*B*(maxp*mwy-mxy),B*pf-u)))
        if row==5:continue
        assert (3000*B*(X+Y))[0]>bmin*Q[0] and (600*B*W)[0]>(677 if row<3 else 767)*Q[0]
        if row<3:
            assert F('.11')<B*abs((2*q*d(W)-4*d(q)*W)[0])/(q[0]*W[0])<F('.16')
            if (K,i)==(821,1):assert (f-F('.006577')*Q)(F('.276'))<0
            if (K,i)==(680,0):assert (2*B*X-F('1.1995')*Q)(F('.229'))>0
            ii=2*row+i;eps=F([12328076,2489533,10101781,2920759,9037860,2651573][ii],1000)
            for k0,(pol,n,cut) in enumerate(((N,41,[[2,3],[2],[2],[],[],[]][ii]),(f-eps,21,[2] if i else []),(rho,42,[]))):
                for a,b in zip([0]+cut,cut+[4]):
                    bb=bern(pol,F(a,4),F(b,4),n);counts[k0]+=len(bb);mins[k0]=min(mins[k0],*(v*comb(n,l) for l,v in enumerate(bb)))
            for p,base in [(f,F('4978.757')),(N,689885673),(rho,F('45612791422.8267'))]:test(p-base,strict=False)
            if K==680:
                if not i:assert N(F('.804641'))<689885674 and rho(1)==F('45612791422.8267')
                else:assert f(F('.264156'))<F('4978.758')
        assert test(rho-3*(1-B)*Q4,strict=False) and test(2*rho-z*N-3*Q4)
        top,bhi,dhi,d2hi,l1,l2=(120,210,140,428,40,1069) if row<3 else (130,230,133,415,90,1220)
        assert f(probe)*1000<l1*Q(probe) and 2000*B*X(probe)>l2*Q(probe)
        for pp in [top*Q-200*B*X,bhi*Q-600*u*W,dhi**2*cy**2*q**6-10000*B*x*y1**2]+[a+c*b for c in (1,-1) for a,b in [(bhi*Q,300*B*(X+Y)),(bhi*Q,100*B*(3*X+Y)),(d2hi*cy*Q4,100*B*y2)]]:test(pp)
        sx=2*u*(q*d(W)-2*d(q)*W);tx=q*d(f)-2*d(q)*f
        for t in (-sx-F('.017')*q**3,tx-F('.015')*q**3):assert min(bern(t,F('.3'),F('.31')))>0
        rel.append((f,N,sx,tx))
        ppm=(4799,5092,8527,7070,8111,5996,3653,3627,5570,6018)[2*row+i]
        xp=F(117,1024) if (row,i)==(1,0) else F(83,1024) if (row,i)==(2,0) else 0
        M=750000*K**4*N/B;den=z*Q8;test(M-ppm*den);assert (M-(ppm+1)*den)(xp)<0
        ab=1000*B*M;test(ab-804467*den)
        assert (ab-2853625*den)([0,F('.10565'),F('.0813324'),0,0][row])<0
        if (row,i)==(2,0):test(ab-2853624*den)
        if (row,i)==(3,1):assert (ab-804468*den)(0)<0
        Pd=3*X*Q-rho;Pn=-2*Q*dz(Y)-N
        for a in (Pd,2*Pd-z*Pn,drop(Pn*Q8[0]-Pn[0]*den)):assert min(bern(a))>0
        models.append(-3*K**4*Pn[0]/(4*B*Q8[0]));ms.append(M)
        if not xp:test(drop(M*den[0]-M[0]*den))
        else:corner[K]=M
        if K!=760:assert (M-8876*den)(F(83,1024) if K==821 else 0)<0
    print('averages and field zeros',ls)
    if K==667:break
    def relaxed(t):
        f,N,a,b=[(1-t)*s+t*r for s,r in zip(*rel)];y=F('.3')
        return ((f*N+4*x*z*a*b)(y)/q(y)**6)
    assert max(relaxed(0),relaxed(1),2*relaxed(F(1,2))-(relaxed(0)+relaxed(1))/2)<F('-.00012')
    if K==760:ml,mr=ms
print('checks',counts,*(float(t) for t in mins)); print('model fraction',float(min(models)),float(max(models)))
def signs(p,n=None):
    bb=bern(p,F(3,4),1,n);i=sum(v<0 for v in bb)
    assert all(v<0 for v in bb[:i]) and all(v>0 for v in bb[i:]);return i,len(bb)-i
for delta in (None,F('.04846527411367'),F('.04846527411369')):
    if delta is None:
        B0=0;B1=10;ll,rr=map(F,['.02574166506898','.02574166506899']);a,b,t=map(F,['.80180','.80181','.8018077'])
    else:
        B1=F(31,9);B0=B1*delta;ll,rr=map(F,['.026211543','.026211544']);a,b,t=map(F,['.80559761','.80559763','.8056'])
    I=dz(B0*j-2*Q*Y);S=dz(B1*j-h);A=I*d(S)-d(I)*S
    ulo=-I[0]/S[0];assert I[0]<0<S[0] and min(bern(drop(I+ulo*S)))>0
    assert A(a)<0<A(b) and max(bern(S,F(3,4),1))<0
    assert (I+rr*S)(t)<0 and all(min(bern(I+rr*S,F(i,4),F(i+1,4)))>0 for i in range(3))
    if not delta:
        assert ulo==F(608435491691322500,24210138101454250911)
    print('667',max(A),signs(A),signs(A,113) if delta else '',test(I+ll*S),float(ulo))
    for u in (ll,rr):
        M=I+u*S;M2=d(d(M));cond=2*x*z*q*d(M2)+(3*(1-2*x)*q-42*x*z*d(q))*M2
        assert min(bern(M2,a,b)+bern(cond,a,b))>0
    for u in ([F('.025'),F('.026')] if not delta else [F('.024'),F('.027')]):
        B=B0+B1*u;f,rho,N=law(q,X,Y,W,h,j,box,u,B);test(f-Q/500);test(rho-z*N)
        if delta:assert f(probe)<F('.044')*Q(probe) and (delta*h-2*Q*Y)[0]<F('-.7374')*Q4[0]
    bmin=F('.2496') if delta else F('.25');dlo=F('3.93') if delta else F('3.94')
    assert bmin*k*y1(k)**2>F('1.29')**2*cy**2*q(k)**6 and bmin*abs(y2[0])>dlo*cy*Q4[0]
    if not delta:
        for u,bound,loc in ((ulo,F('.04617307994'),ulo),(rr,F('.02301265602'),ll)):
            slope=2*(W-10*X); xp=F('.26215253')
            print('667 floor',test((1-bound)*Q+u*slope),float(1+loc*slope(xp)/Q(xp)),float(1+loc*slope(probe)/Q(probe)))
            assert 1+loc*slope(xp)/Q(xp)<bound+F('1e-11')
        print('667 gravity, pole, gap',float(1-2*F(59,31)*ll*W[0]/Q[0]),float(-(I+ulo*S)[1]/S[0]),float(maxp-F('.1')-ds/(10*ll)))
        print('substitution',*(float((10*(maxp-F(40,31*k))-1)*ll-ds) for k in (630,631)))
    else:print('r window',float(B1+B0/rr),float(B1+B0/ulo))
# Six-shape DEC by separate probes, including 667.
for K,v,*_ in rows:
    q=seq(1000,*v);L,X,Y,W,h,j,box=geo(q,K);R=z**2*q**8
    def pressure(p,t):
        return 6*X**2+j+p*(2*box-h)+R*(j-p*h)(t)/(2*R(t))
    for t,p0,p1 in [(F('.95'),-1,F(-2,3)),(0,F(-2,3),0),(F('.30'),0,1)]:
        a,b=pressure(p0,t),pressure(p1,t);n0=test(a);n1=test(dz(b-a) if p1==1 else b)
        if max(n0,n1)>1:print('extra leaves',K,n0,n1)
# Scalar contacts and global maximum.
def rad(q,M):
    D=z*q*d(M)+(q-8*z*d(q))*M
    return D,2*x*z*q*d(d(D))+((3-4*x)*q-30*x*z*d(q))*d(D)
for K,w in [(821,F(83,1024)),(760,F(117,1024)),(760,F('.1093'))]:
    q=seq(1000,*next(row[1] for row in rows if row[0]==K));den=z*q**8
    M=corner[K] if w!=F('.1093') else (ml*31206+mr*30340)/61546
    comp=M*den(w)-M(w)*den;a=w-F('.002');b=w+F('.002')
    test(comp,0,a);test(comp,b,1);D,T=rad(q,M);assert min(bern(d(D),a,b)+bern(T,a,b))>0
    if w==F('.1093'):test(M-8769*den);assert (M-8770*den)(w)<0
mix=lambda w:ml+w*(mr-ml);a,b=map(F,('.1','.11')); probe=F('.10565')
assert (mr-ml)[0]<0<min(bern(mr-ml,a,b)) and (mix(F('.737'))-8875*den)(probe)<0 and (mix(F('.739'))-8875*den)[0]<0
for w in (F('.737'),F('.739')):
    M=mix(w);D,T=rad(q,M)
    assert min(bern(D,0,F('.01'))+bern(M-8876*den,F('.01'),a)+bern(M-8876*den,b,1)+bern(d(D),a,b)+bern(T,a,b))>0 and D(a)<0<D(b)
for w in (F('.738137691947'),F('.738137691948')):
    M=mix(w);g=M*den[0]-M[0]*den
    if w==F('.738137691947'):assert g(F('.10562681'))<0
    else:test(g,a,b)
    print('contact',float(M[0]/den[0]),float(1/((1-w)/14+w/20)))
for w in map(F,['.738036404','.738143418']):test(162248*mix(w)-1440*10**6*den)
for w,v in [(F('.738036403'),F(13845,131072)),(F('.738143419'),0)]:assert (162248*mix(w)-1440*10**6*den)(v)<0
print('unit thresholds',*[1440e6/m for m in (162247,162248)])
low=max(t[0] for t in commonlist);high=min(t[1] for t in commonlist)
print('common',float(low),float(high),[(v,m,s) for v,m,s in product(range(3),range(24),range(130)) if 0<(cnt:=124*v+11*m+2*s)<=259 and low*cnt<36*v-6*m-2*s<=high*cnt])
u=F(2044287,98150000);cc=60*pi*u
print('12+1',sqrt(cc),6*(2.64+(1000/680)**2)*cc,.68/sqrt(cc))
print('mode',*[(-3+sqrt(9+4*(2.2-57*t/4)))/2 for t in (.0185,0)])
um=F(37,2000)
def split(f):
    t={}
    for ij,v in f.items():
        i,j=divmod(ij,stride);t.setdefault(i,P(0))[j]=v
    return t
def vary(f,n=None):
    t=split(f);n=max(t) if n is None else n;assert n>=max(t)
    return [sum((p*(um**j*F(comb(i,j),comb(n,j))) for j,p in t.items() if i>=j),P(0)) for i in range(n+1)]
def rng(f,n=None,l=0,r=1,m=None):
    ctr=[v for p in vary(f,n) for v in bern(p,l,r,m)]
    return min(ctr),max(ctr)
def uup(f):return P({stride*i:v for i,v in f.items()})
qa=seq(-7400,16180,-2174,-1880,389)/2000;qb=seq(-415,668,5020,-2246,-4027)/100
q=1+qa*U+qb*U**2;B=(1+F(11,5)*U-F(57,4)*U**2)/2
L,X,Y,W,h,j,box=geo(q,1);f,rho,N=law(q,X,Y,W,h,j,box,U,B)
y=drop(Y,stride);n=drop(N,2*stride)
assert rng(q)[0]>F(93,100) and rng(q)[1]<F(107,100) and rng(L)[0]>F('.6262')
for t in (drop(f,stride),rho,rho-z*N,11*q**2+y,11*q**2-y,W, dz(drop(2*q**2-W,stride))):assert rng(t)[0]>0
print('varying',mean(qa),mean(qb),max(test(t) for t in vary(n)))
assert rng(W)[0]>F('1.33') and rng(dz(drop(2*q**2-W,stride)))[0]>F('1.50')
G=dz(drop(f-(1+4*U-2*B)*q**2,stride));print('floor',rng(G)[0])
for r in (F('455.016'),F('455.017')):
    a=F(499,1000)/(r-2);assert (a*(F(9,5)+F(57,4)*a)>F(1,500))==(r==F('455.016'))
assert min(bern(at(dz(y),1),0,um))>F('1.51')
Y1=2*z*(q*d(y)-2*y*d(q));Y2=z*(q*(Y1+2*x*d(Y1))-6*x*Y1*d(q))
for t,p in [(F(4,25),F(2,5)*Y1-26*q**3),(0,Y2-108*q**4)]:assert min(bern(at(p,t),0,um))>0
sf=drop(2*(q*d(W)-2*W*d(q)),stride);sF=drop(q*d(f)-2*f*d(q),stride)
for p,k in [(sf,9),(sF,11)]:print('slopes',*(float(v) for v in rng(p,k,F('.3'),F('.4'))))
testrel=drop(f,stride)*n+4*x*z*sf*sF+120*q**6
assert max(bern(at(testrel,F('.30')),0,um,25))<0
Jlim=3*split(n)[0]/4;print('load limit',Jlim(1),test(Jlim-F('.164904282')*z));assert (Jlim-F('.164904283')*z)(F(1618989,12500000))<0
T=dz(dz(drop(h+j,stride)));qe=at(q,1);endT=at(T,1);BT=at(B,1)*endT
for t in (uup(endT),dz(uup(endT)*q**8-T*uup(qe**8)),6*X**2-2*box+h+j,uup(qe*d(BT)-8*BT*d(qe))):
    print('scalar',max(split(t)),max(k%stride for k in t),float(rng(t)[0]/t[0]))
print('onset',float(3*BT(0)/4),float(3*BT(um)/(4*qe(um)**8)),float(3*um*endT(um)/(4*qe(um)**8)))
assert rng((1-F('.4'))*q**2-2*(B*F(9,31)-U)*W)[0]>0
for t in [0,F(1,2),F(3,5)]:
    print('responses',t,[(round(float(min(v)),3),round(float(max(v)),3)) for v in [bern(at(drop(a,stride),t),0,um,15) for a in (-dz(h),dz(j),2*q**2*Y+h/4)]])
cols=[tuple(at(drop(a,stride),t) for a in (h,2*Y*q**2,j))+(at(q**4,t),) for t in (0,F(3,5))]
def cross(k):return cols[0][0]*cols[1][k]-cols[1][0]*cols[0][k]
ct=cross(3);assert min(bern(ct,0,um))>0
for k,b,t in [(1,'2.1433460348','.058652982448'),(2,'4.2870891628','.056394980405')]:
    p=cross(k);a=F(t)*um;print('varying probes',max(p),max(ct),test(p-F(b)*ct,0,um,30),float(p(a)/ct(a)))
null=-1000*h-j+8000*z**2*q**8;den=3*X**2-1000*box+6000*z**2*q**8
print('varying WEC',test(vary(dz(null))[-1]),test(vary(den)[-1]),float(at(2*den-null,F(173,200))(um)/at(q,F(173,200))(um)**4))
series=sum(comb(i+2,2)*(1-q)**i for i in range(8))
for p,k in [(y*(-2*q**2+4*(F(9,31)*B-U)*W),31),(4*B*y*(F(9,31)*W-X),31),(y*(W/2-2*q**2),29)]:
    lo,hi=rng(p,k if k==29 else 17,m=34);assert max(hi,-lo)<10
    line=P({i:mean(t) for i,t in split(p*series).items()});print('variable average',max(line),float(max(bern(line,0,um,k))))
# Degree 8 in the five weights; x has stride 1, weights stride 128.
from collections import Counter
Wts=[P({stride*17**i:1}) for i in range(5)]
q=sum(t*seq(1000,*b) for t,(K,b,*_) in zip(Wts,rows))
K=sum(t*row[0] for t,row in zip(Wts,rows)); L=q-2*z*d(q)
A=z*((L+2*x*d(L))*q-2*x*L*d(q));E=2*z*(q*d(A)-2*A*d(q))
G=z*((E+2*x*d(E))*q-6*x*E*d(q));J=z*q**4
X=x*(K*L)**2+J;Y=K**2*A-J;W=Y+2*X
H=2*(K**4*(G+3*x*L*E+6*A**2)+2*J*(K**2*(x*L**2-A)-J))
C=(K*q)**4;R=z**2*q**8;Y2=2*(K*q)**2*Y;J4=4*X*Y
D0=6*X**2+J4;D1=6*Y*W-12*x*K**2*L*(K**2*E+4*L*Y+2*L*J)-H
def group(f):
    a={}
    for ij,v in f.items():
        i,j=divmod(ij,stride);a.setdefault(i,P(0))[j]=v
    return a
H,C,R,Y2,J4,D0,D1=map(group,(H,C,R,Y2,J4,D0,D1))
def pt(a,n,m):return P({i:sum(v*n**j*m**(58-j) for j,v in f.items()) for i,f in a.items()})
def probe(n,m):return [pt(a,n,m) for a in (H,C,R,Y2,J4)]
def powers(i):return tuple(i//17**j%17 for j in range(5))
bas=probe(1,100)
for w in (31,40):
    oth=probe(w,100);assert len(bas[0])==len(oth[0])==495 and min(bas[0].values())>0>max(oth[0].values())
    c0,r0,y0,j0=[bas[0]*t-oth[0]*s for s,t in zip(bas[1:],oth[1:])]
    assert all(len(a)==4845 and min(a.values())>0 for a in (c0,r0,y0,j0))
    vals=[min((10**12*m[i]//n[i],powers(i)) for i in n) for m,n in ((y0,c0),(j0,c0),(y0,j0),(3*j0,4*r0),(3*y0,4*r0))]
    print('hull',w,[v[0] for v in vals],vals[-2][1],vals[-1][1])
ctr=lambda a:P({i:f[0] for i,f in a.items()})
end=lambda a:P({i:dz(dz(f))(1) for i,f in a.items()})

for p,winner in ((F(9,31),4),(F(-6,31),2),(-1,2)):
    g={i:J4[i]-p*H[i] for i in R};a,b=(end(g),end(R)) if p==-1 else (ctr(g),ctr(R))
    i=8*17**winner;delta=F(3*a[i],4*b[i]);diff=3*a-4*delta*b
    if p==F(9,31):
        t=3*ctr(J4)+3*ctr(H)-4*delta*b;assert len(t)==495 and min(t.values())>0
    if p==F(-6,31):
        t=3*ctr(J4)+ctr(H)-4*delta*b;assert len(t)==495 and min(t.values())>0
        hh,cc,rr,gg,jj=probe(1,20)
        for k in (1,3):
            t=3*jj+k*hh-4*delta*rr
            assert len(t)==495 and min(t.values())>0
    print('candidate',p,delta,float(delta),len(diff),min(diff.values())>0)
    assert diff[i]==0 and len(diff)==494 and min(diff.values())>0
    v=4*delta*R[i]-3*g[i];cert=dz(dz(dz(v))) if p==-1 else drop(dz(v))
    print('global strict divided leaves',test(cert))
# Bernstein transform, scaled by 58!, packed as signed base 2^850 digits.
def scaled(f):
    a=[f[i]*factorial(i)*factorial(58-i) for i in range(59)]
    for j in range(1,59):
        for i in range(58,j-1,-1):a[i]+=a[i-1]
    return a
assert all(min(scaled(3*D0[i]-2*D1[i]))>0 and min(scaled(D1[i]))>=0 for i in R)
rad=1<<850
def pack(f):return sum(v<<(850*i) for i,v in enumerate(scaled(f)))
def unpack(v):
    a=[]
    for i in range(59):
        n=v&(rad-1)
        if n>=rad//2:n-=rad
        v=(v-n)>>850;a.append(n)
    assert not v
    return a
def leaves(a):
    if min(a)>0:return 1
    assert a[0]>0 and a[-1]>0
    l=[];r=[]
    while a:
        l.append(a[0]<<(len(a)-1));r.append(a[-1]<<(len(a)-1))
        a=[u+v for u,v in zip(a,a[1:])]
    return leaves(l)+leaves(r[::-1])
h,c,r,g,j=probe(19,20); radpack=P({i:pack(f) for i,f in R.items()})
for m,n in [(-1,1),(-2,3)]:
    a={i:2*(n*D0[i]+m*D1[i]) for i in R}; b=n*j-m*h
    for u,vv in [(a,r),(R,b)]:
        assert max(abs(t) for f in u.values() for t in scaled(f))*max(map(abs,vv.values()))*495 < rad//4
    t=P({i:pack(f) for i,f in a.items()})*r+radpack*b
    assert len(t)==4845
    print('DEC',m,n,sorted(Counter(leaves(unpack(v)) for v in t.values()).items()))
# Independent transverse jet at stationary axis: kappa=k=1, P=sqrt(B).
for amp in (F(1,10),F(1,1000)):
    b=1-amp; b2=2*amp
    for zz in (0,F(1,1000),F(1,10),2):
        a=b*(b-1)/6;f=1+a*zz; da=(2*b-1)*b2/6
        ric=-2*(b2/(2*b)+da*zz/f)
        R=(1-b)*(1-zz)/f**3;ddR=-b2*(1-zz)/f**3-3*R*da*zz/f
        lam=R/6-a**2*zz*(2-zz)/(b*f**4)
        residual=(1+R+6*(2*lam-2*R/3))*ric-ddR
        assert residual<0 if zz else residual==0
print('stationary transverse test OK')
v=rows[-1][1];q=seq(1000,*v);L,X,Y,W,h,j,box=geo(q,667)
for p in [F(1,10),F('.096'),F('.102')]:
    test(3*X**2+p*box);test(6*X**2+j+p*(2*box-h))
    ob=dz(j-p*h);v=F(3*667**4*ob[0],4*q[0]**8)
    print('667 net',p,float(v),test(drop(4*v*z*q**8-3*667**4*ob)))
q=seq(1000,*rows[2][1])*3+seq(1000,*rows[3][1]);L,X,Y,W,h,j,box=geo(q,3*821+616)
print('old probes',*[float((2*Y*q**2+7*h)(t)/q(t)**4) for t in (0,F('.3'))])
for K,v,r0,r1,u0,u1 in rows[:5]:
    q=seq(1000,*v);L,X,Y,W,h,j,box=geo(q,K);cy=Y[0]/q[0]**2
    print('qmin',K,min(bern(q)),min(bern(W)),float(cy))
    if K==760:continue
    for r,s in ((r0,u0),(r1,u1)):
        u=F(s,100000);B=u*r;f,rho,N=law(q,X,Y,W,h,j,box,u,B)
        M=750000*K**4*N/B;den=z*q**8
        assert (M-8875*den)(F(83,1024) if K==821 else 0)<0
print('weighted remainders',float(510000000*comb(145,2)*F(3,5)**143/(1-F(3,5)*F(146,144))),float(10*45*F(7,100)**8/(1-F(7,80))))
q=seq(1000,*rows[2][1]);L,X,Y,W,h,j,box=geo(q,821)
t=F(1,4);B=F('.34005');u=B/F('55.34')
assert (q**2+2*u*W-2*B*X)(t)<0
print('821 residual-only neighborhood: F(.25)<0')
```

**Observed standard output (exit 0, no standard error):**

```text
both signed curvatures, residual components, conservation, axis, constraint OK
shape 680 174023/174080 0.04868639598685 0.052054814 0.354450204
680 gap and substitutions 0.005273565111702536 -3.625221854927638e-06 1.7188348312136107e-06
averages and field zeros [(0.001305669, -0.015877196, 0.066945849), (0.006468029, -0.01531718, 0.071836551)]
shape 760 194423/194560 0.05637795919406 0.064980603 0.333467904
averages and field zeros [(0.006038678, -0.006815056, 0.081771994), (0.008370005, -0.006625931, 0.086004162)]
shape 821 52535/52544 0.05879751746594 0.076696779 0.314264885
averages and field zeros [(0.006682466, -0.002186027, 0.092968387), (0.007645838, -0.002153964, 0.09655678)]
shape 616 1261335/1261568 0.04307360360218 0.043138021 0.373275418
averages and field zeros [(-0.01218311, -0.025251042, 0.052936295), (-0.006333722, -0.024374499, 0.056689423)]
shape 615 628277/629760 0.04785133518607 0.043238166 0.387129031
averages and field zeros [(-0.011863656, -0.030339402, 0.061250557), (-0.007931216, -0.029526489, 0.063512942)]
shape 667 682529/683008 0.04846527411368 0.050126804 0.359723354
averages and field zeros [(-0.00012772, -0.018254056, 0.065969732), (0.000128489, -0.018347482, 0.066307372)]
checks [420, 198, 258] 1270838811.9470878 16529.948859014807 45612791422.8267
model fraction 0.472016414965496 0.641597645878272
667 98 (21, 78)  20 0.025131434159591806
667 floor 17 0.04617307994191969 0.046275709983403336
667 floor 17 0.023012656023023235 0.023117778083989234
667 gravity, pole, gap 0.5113173248502026 -0.015325994704087333 0.0020469815966707933
substitution -2.9589624880056593e-07 5.396394768530873e-07
667 99 (23, 77) (26, 88) 11 0.024179462790416235
r window 9.813239207900873 10.348483033567874
667 99 (23, 77) (26, 88) 11 0.024179462790386227
r window 9.813239207903502 10.348483033579292
extra leaves 616 2 1
extra leaves 615 3 1
contact 8875.341471376465 17.981945531373388
contact 8875.341471369573 17.981945531380315
unit thresholds 8875.356709214962 8875.302006804399
common 0.2520924155420599 0.25697201558736227 [(2, 1, 0)]
12+1 1.9814190905630626 113.1313693539028 0.34318837606776237
mode 0.5460632932536571 0.6095023109728985
varying -77617/256000 -193/12800 6
floor 4960602824518294153646926749/3276800000000000000000000000
slopes 55.040768 69.62229710890722
slopes -8.008096 -2.5112621377923743
load limit 654003/10000 21
scalar 15 0 1.0
scalar 23 31 1.0
scalar 16 34 0.8379578927538547
scalar 18 0 0.883934633556591
onset 189.834 439.26748855031263 15.690806302849968
responses 0 [(-86.38, -76.256), (-35.12, -26.863), (1.504, 6.07)]
responses 1/2 [(92.836, 123.473), (43.48, 47.883), (-1.9, -0.735)]
responses 3/5 [(78.723, 113.273), (51.443, 61.189), (1.843, 2.416)]
varying probes 26 23 15 2.143346034852487
varying probes 26 23 15 4.287089162818883
varying WEC 4 1 -6.733532625797747
variable average 31 -0.04179212157822545
variable average 31 -0.06955179430438449
variable average 29 -0.0776969556877435
hull 31 [7902408509, 2141484141, 197917615769, 1174233733, 4333104536] (0, 0, 7, 9, 0) (0, 0, 7, 9, 0)
hull 40 [48287741982, 203012711457, 198298208375, 83161898867, 19569424897] (0, 0, 3, 13, 0) (0, 0, 3, 13, 0)
candidate 9/31 8481195135888357/24800000000000000 0.34198367483420794 494 True
global strict divided leaves 1
candidate -6/31 156869317169759487/242187500000000000 0.6477184708944907 494 True
global strict divided leaves 1
candidate -1 8538734011822152152/22692580995753387 376.27866188601735 494 True
global strict divided leaves 1
DEC -1 1 [(1, 4638), (2, 198), (3, 9)]
DEC -2 3 [(1, 4845)]
stationary transverse test OK
667 net 1/10 0.581043314434902 1
667 net 12/125 0.584059730385506 1
667 net 51/500 0.5795351064596 1
old probes -0.07691985617682845 -1.857639013812233
qmin 680 379 287282 0.4773702422145329
qmin 760 522 544968 0.38469806094182823
qmin 821 639 816642 0.29241072278985997
qmin 616 269 144722 0.5246483386743127
qmin 615 262 137288 0.4940711216868266
weighted remainders 2.564382873482271e-19 2.8429155616438357e-07
821 residual-only neighborhood: F(.25)<0
```

**Two short independent side checks.** Run the same command with the first block truncated immediately before `# Independent indeterminates` and append this block (uses the polynomial helpers and row data, not the full calculation).

```python
q=seq(1000,*rows[2][1]);L,X,Y,W,h,j,box=geo(q,821)
assert 0<W(F(1,4))<6*q(F(1,4))**2
assert (q**2+2*F('.34005')*(W/F('55.33')-X))(F(1,4))<0
q=seq(1000,*rows[-1][1]);L,X,Y,W,h,j,box=geo(q,667)
print('667 monotonicity',test(10*X-W))
```

Observed (exit 0):

```text
667 monotonicity 1
```
