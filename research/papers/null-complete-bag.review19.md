<!-- review: correctness 1cd3be09e2cc6d63fc6b0662e7fb1d4af4a1ee3b17f187bf993ad6c6135c940d -->
# R22 · A07i.4 · Correctness review 19 · v10

Independent agent review, correctness role. **Support the scoped mathematics; hold submission.** [Draft](null-complete-bag.md), 148,812 bytes, SHA-256 `1cd3be09e2cc6d63fc6b0662e7fb1d4af4a1ee3b17f187bf993ad6c6135c940d`, verified. No peer or human approval.

## Abstract

For $A=-\alpha>0$, $r=\beta/A\ge1$, $0<\epsilon\le\min(2\cdot10^{-5},1/(8r))$, this is a filled null-complete chart with WEC for the residual and negative **effective total** average on crossings. It does not extend the planar throat. I find no counterexample to the new six-tensor maximum or integer minima under the stated free finite tuning, principal tests and zero additional load. At nine with the lower vector prescription, 5,062, 11,309 and 11,372 are three different minima. The middle one is **not unique**. I narrow the unique minimum switching list's conditional zero to $1.7188\cdot10^{-5}<\epsilon<1.9121\cdot10^{-5}$, and derive the first correction to the journal's exponentially small positive part. These are analytical results, not Lean. Even the large-list switch has $\max|\beta\lambda_{\rm Ric}|=144.18$, relative normal Hessian cost above 96.3 and negative minimum action derivative. No controlled quantum realization follows.

## 1. Findings, evidence and notation

* **R22v10M1 — support §§5.3–5.5.** Corrected fourth jet, the extra finite-term row and the stress objective withstand independent reduction and closed-panel tests. Pressure can win the stress maximum but never adds to the joint threshold. Do not replace principal stresses by a supremum over observers.
* **R22v10M2 — support §§6.1–6.2.2.** I varied only the incoming arm, including the boundary in (23), enclosed both Boole sums independently and enumerated by total, vector count and a scalar interval. The least switch is unique even permitting any two allowed positive caps. The close sign is not certified by (22) alone.
* **R22v10M3 — support the separate [journal](../../logs/20270102T030003Z.md), R22v10E1–E5, on its own assumptions.** Checked **first 12,083 bytes only**, SHA-256 `397c486edc3c665ae1801d1a5e049754415ff7aaf91d0746b4087fd044db89e4`. Not v10 text. Keep the distinction between positive finite coefficient, locally positive assigned sum, nonnegative average and NEC. Midpoint last digits in .4e.24 are mesh-dependent; §5 below quantifies this.
* **R22v10M4 — open release gates.** The public package matches the export and existing status, not a reconstructed historical run. Resolve missing sources, logs and warning, obtain independent clean replay, compare both independent reports and calculations on these exact bytes, and require an independent **human QFT-on-curved-spacetime specialist before submission**, then explicit human release approval. I did not consult a fresh second report.

Notation follows v10 except as keyed here. Subscripts on moments select cap-arm sum or throat half, not counts.

| Symbol | One meaning |
|---|---|
| $L,z,b,e,V_c$ | $\sqrt{A/8}$, radius in these units, $z_c-z$, arm parameter, $\sqrt{1-ez_c^2}$ |
| $u,\chi_i,Y,S$ | profile, $z^i u^{(i)}$, $u-\chi_1/2$, exponential baseline |
| $G,D,Q,Q_q,\mathcal T$ | Einstein total, residual, model correction, assigned field, conditional sum $D+Q_q$ |
| $E,p,N$ | dimensionless density, normal pressure, their sum for the tensor tested |
| $\mathcal W,\mathcal B,n_f$ | Euler weight, box weight, total assigned species |
| $q_F,\kappa,\delta,t_r$ | $\mathcal B/\mathcal W$, $rq_F$, $1+\kappa$, $1/r$ |
| $M,B,C,q_c$ | mass, scalar moment, Euler moment, $M_\Sigma/B_\Sigma-1$ |
| $a_i,c_i,K_i,F_i$ | box and Euler density constants, curvature coefficient and joint weight threshold for geometry $i=$ cap or throat |
| $\rho_N,B_e,P_e,H_e,s_e$ | active null ratio, edge width, positive part in branch units, linear edge coefficient, leading width |

**Evidence locks.** I read [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, the actual v9 [17](null-complete-bag.review17.md) `324db8116755fea30d5c96cbbf5ecf6874ef621ea2d21253dfa6b2a0116784dd` and [18](null-complete-bag.review18.md) `87e96f7e81b80810446a51b7807b9aab54d9b7be46df546e9dbfefa4d3be251b` findings, methods and limitations, and [prior disposition](../../logs/20270101T120003Z.md#cap-disposition). I did not execute either attachment. The v9 correctness calculation used core jets, the physics calculation different derivative intervals; neither is approval of the new size/count theorems. My calculation is attached below.

| Journal revision | SHA-256 and scope checked |
|---|---|
| [Jan 1 12](../../logs/20270101T120003Z.md) | `4f910bf8b8f6b05a99eb2687a45cdf3e50cfe470fac9ebb4d707338665a0faaf` E1a/E2; through line 79 `f62ea73a45873c8732b7ff8eb0f9488c2730f290e02c59fd43e5dec9d4704d13`; replacing only the positive cross sign reproduces superseded `078163c9493803d21cce1952961b920ea12e0db89852b7fb59b9beaeb3689727` |
| [13](../../logs/20270101T130003Z.md) | `22c44cff4b48d601a072baaebc66dbec13edf41b76b820b22b68b7fd87f45b96` R22v9E2–4 and H2 |
| [14](../../logs/20270101T140003Z.md) | `a41b855f84c35c01c143ab2448b5593d3a7a0bc83238e40cd560140ca2061229` R22v9E3–5 |
| [15](../../logs/20270101T150003Z.md) | `59afba69ec97496a672a9a0c3217a0da24683e8e4910d21837c4b818f11d63ab` .4w.16a |
| [16](../../logs/20270101T160003Z.md) | `94ab71e0541ba8b9fd4dfe3fb3a5dc249c4035b9ef08fa5012543eddcffcc7c7` weight cross-check |
| [19](../../logs/20270101T190003Z.md) | `aa85e241da359479c8bcc11a83628db9e20241ddbd8d4f1f8befd6654687b1c5` .4w.17 residual comparison only |
| [Jan 2 02](../../logs/20270102T020003Z.md#a-joint-bound-for-either-field-list) | `f2c4e771123a3b097bdfcef1a224674303771c6bc048c053f8dca072bd6fdcf8` lines 7–60, separate throat bound |

## 2. Domain, reduction and local tests

**Geometry.** The inverse of (2) is $\operatorname{arctanh}(T/\sqrt{1+|\mathbf x|^2})$. Its spatial slope relative to $dT$ has norm below one. Along future causal curves the two quantities $T\pm\sqrt{1+|\mathbf x|^2}$ increase; an ambient causal segment between interior events stays interior. This gives compact diamonds; a finite limiting $T$ gives a spatial limit by the speed bound, and bounded chart time in that direction keeps it off the corresponding boundary. Infinite $T$ forces divergent chart time. The null lines have constant $d\sigma/ds=2a_*$ and $d\lambda/ds=L e^{2W}$, so no finite escape at the pole, at the exactly flat end, or along constant-invariant lines. Strict endpoint separation of any absolutely continuous timelike shortcut in Minkowski coordinates rules it out. Cutting at the cone **would** give finite-affine loss; the pure cap extends across it. Do not use the ascending pure visit as an active arm. The conserved quantity of §4 follows from $\dot P=2hW_\sigma X$; the radial bound forbids finite escape in $\sigma$ and the remaining linear system has bounded coefficients on compact invariant ranges. Thus all-geodesic completeness is an additional argument. Convex neighborhoods suffice for the smooth-embedding $C^2$ exclusion. For $C^0$, [8] applies using timelike completeness and global hyperbolicity; lifting a putative non-time-orientable target to its connected orientation-of-time cover still misses the entire fiber of any exterior point.

In R20 a constant-normal planar null has finite past affine length; restoring the entire de Sitter slice, not filling a cone, repairs that cut. On the full throat the product radial coordinate $\int dx/Z_T$ spans the line, and the time cost dominates its variation even allowing angular shortcuts. The slice time is Cauchy (bounded time controls this coordinate and angular travel); warped geodesics have conserved $Z_T^4$ times slice speed squared, hence bounded normal speed and finite slice parameter over finite affine intervals. The same [8] then excludes extension. Here the simple Ricci direction determines the leaves near a nondegenerate neck, whose intrinsic radius has stationary derivative. At that radius $z^2\mathcal R=-3$ for the throat versus $-2409/800$ for the cap, so even local matching there fails.

**Independent tensor audit.** Normal/slice sectional curvatures follow from $-Z_{xx}/Z$ and $(1-V^2)/Z^2$. With the trace in $L$ units, $z^2\mathcal R=6u+3\chi_1$, $z^3\mathcal R'=3\chi_2+3\chi_1-12u$, $z^4\mathcal R''=3\chi_3-18\chi_1+36u$. The slice Hessian includes $V^2\mathcal R'/z$, not $V\mathcal R'/z$. The code forms $z^4$ times the three pairs directly from mixed Ricci, Hessian and square, negating the slice entry. After clearing, both that identity and $-zp'/3=N$ for the box part have degree at most two in each independent variable; the $3^5$ rational grid is unisolvent, not a fit. Einstein and Euler conservation follow separately by differentiating $-3u/z^2$ and $24u^2/z^4$. This yields (5), (13), (14) and the signs of (18b). Constant curvature gives $D=-3e(1-8re)g/L^2$ including the cone; zero extension applies to null tests, not all pressures.

**Interval attack.** Outside the switch I subtract the pure profile before taking amplitude differences; the remaining density and DEC slopes contain respectively the factors $1-2zl$ and $-(1+zl)$ for the square, $-(1+zl)$ and $-(4+zl)$ for the mixed term. They have the required signs where used. The pure terms are nonnegative only with the cap cut retained. At one, density suffices; at 8.5 the gap suffices. With $b^6$ cleared, amplitude coefficients have degree at most 11 by direct jet substitution; the extra endpoint Taylor clearances in the attachment leave degree below 24. The core derivative test differentiates before replacing $S$; $b^6$-cleared baseline coefficients have degree at most nine, so $K_N$ and $b^2 K_N'$ have coefficient degrees at most 20 and 22, respectively. Taylor clearance adds at most twice the order. Exact interpolation at negative auxiliary nodes is an algebraic device only. The positivity tests give one minimum at $1.564<z<1.565$, $.106<\rho_*<.107$, on **both** active visits. For the switch I used actual logistic intervals and different tensor grouping (1,013/661 cells); the manuscript's separate mean-value loss $8252.5e z^5\le.16505 z^5$ against $4Sz^5$ with $S>1/21$ gives $\rho_N>.7$. Tail clearance also proves this last inequality. My two failing gaps near $-.016839,-.057441$ exclude any inference of a sharp DEC transition from the neck. I did not duplicate every historical subdivision count.

**Pointwise ledger for the cap.** Y/N are global pass/fail; ? is not determined. The field row includes both lists.

| Tensor or case | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$, $Q$, $Q_q$ ($\kappa\le r$ for field) | N | N | N | N |
| $D$ | Y | Y | N through 8.43; Y from 8.6; both outcomes at 8.5, rest not fully decided | N |
| $Q-Q_q$, $\delta>0$ | N | N | N | N |
| $Q-Q_q$, $\delta=0$ | Y | Y | Y | Y |
| $Q-Q_q$, $\delta<0$ | Y | N | N | N |
| $\mathcal T$ | iff $\delta\ge1/(1+\rho_*)$ | N | N | N |
| separately specified quantum stress | ? | ? | ? | ? |

At the turn the sum null and density inequalities require respectively $\kappa\ge-598141853/2039221853$ and $\kappa\le-2395148947/1818068947$. No intersection. The cap itself excludes its SEC. For the finite term below $-1$ use the positive multiple of $\mathcal T_0-G$, whose neck density is negative and whose outgoing $N/E\to1$ rules out SEC. For the residual the same outgoing ratio excludes SEC, and the flat end excludes a density floor. On the throat for (20) and the .19 cap-minimizer comparison, $D$ passes NEC/WEC/DEC but not SEC; the other five fail all four, by the throat pressure and gap and negative neck null tests. For zero finite coefficient that row instead passes all tests. An independent throat quantum source remains unknown. A traceless slice-symmetric addition must have $p_{\rm add}$ proportional to inverse fourth radius; on the cap regularity kills it, on the throat subtracting any such nonzero load from an exponentially decaying residual loses DEC by negative density or $p/E\to3$. Neither is state uniqueness without symmetry.

**Scalar.** Conservation with $\phi_x=\sqrt N$ gives the required force on the interior. A slice null sum of squares kills transverse gradients; local Lipschitz uniqueness at the regular flat endpoint would force constant data even for several canonical fields. The smooth flat jet multiplying $S b^{-6}$ in $N$ has positive limiting coefficient $8V_c^2/z_c$ for $D$. Integrating $\sqrt N/|V|$ gives $d_\phi\sim2\sqrt{8/z_c}\sqrt S/b$; differentiation gives the force coefficient $4V_c^2$ against $d_\phi\log^4(1/d_\phi)$. This permits every sub-Lipschitz Hölder exponent and excludes a bounded force difference quotient. Thus endpoints cannot lie inside another smooth occupied interval and equal intervals determine $e$ even at equal endpoint heights. Distinct interiors are disjoint; rationals bound their count, translations with locally finite gaps give the converse and opposite reflections allow precisely two at one exterior field value. The 79-cell lower sum below is greater than .34337735407, hence path length $>1.095\sqrt r$ in Planck field units, not a multiplet chord. At most two intervals can protrude beyond the exterior span. Reconstructing $\mathcal T$ instead at nonnegative allocation does not allow adding $Q_q$ again. No signed NEC-contact reconstruction is implied.

## 3. Principal bound, dictionary and scale failures — M1

In $\ell_P^2/(360\pi)$ units $(a_q,\beta,A)=(\mathcal B,\mathcal W,\mathcal W/r)$, $\mathcal W=n_0+11n_D+62n_1$, $\mathcal B=n_0+6n_D+b_1 n_1$, $b_1=-18$ or $12$. The half-action convention gives $\alpha_0=(\mathcal W/r+\mathcal B)/(17280\pi^2)$, so compensating $-18\to12$ **increases** it by $n_1/(576\pi^2)$. $L^2/\ell_P^2=\mathcal W/(2880\pi r)$; divide stresses by $8\pi G_N$ before Planck conversion. The right-hand finite entry is $(q_F+t_r)\mathsf H$ in (18b), not its negative. No independent traceless stress. Mixed eigenvalues and absolute principal stresses do not control arbitrarily boosted densities.

For positive decay $d_S$, the two negative log derivatives of orders one and three multiply to give **plus** $24d_S/b^4$ in $S^{(4)}/S$. $\mathscr D A_E=-5\chi_3-\chi_4$; using $4-\mathscr D$ on the numerator, not on the quotient, recovers all three monotonicity margins. My lowest first-row derivative bounds exceed 482.48, 440.16, 299.29. The table is normalized by $z^4$ except for those derivative bounds. In the tail the box implies $|A_E|\le50.28,|B_E|\le.76$, hence $|J_E|/z^4<.099$; the $K_E,P_E$ terms do not spoil .11. The pure regions also cannot win. This checks the full-space support values of $\mathsf C_E$ and $\mathsf C_E\pm\mathsf H_E$, not just their neck samples.

Interpolating with $t_r$ or $|q_F|$ has equality in the density triangle bounds at the common turn. Pressure follows at $t_r=0,1$ by $u\le1$ and residual monotonicity, then by affinity. The residual density at one is separately maximal: near the turn the $J_E$ derivative margin beats the Einstein addition (there $u\le1,|\chi_1|<3.2,|\chi_2|<10$, so $|z^2(\chi_2-2u)|<29$); beyond 1.55, $4.75+1.34<7$. Its slope is the Euler density. This supplies another check on (17). The remaining majorants $1.34+6.06(1+\max(q_F,0))$ and $128/27+6.06|q_F|$ stay below $c_H+q_F a_H$ at the three breakpoints; therefore (18a) is attained, not merely an envelope. At $r=1,q_F=-9/31$ pressure beats both densities. To tie or beat model density requires $r\le(b_H+a_H)/(c_H-d_H)<1.383$, where curvature already dominates it. This proves (18c) with strict weight comparison. The code's two exact 5,200-vector fractions straddle one; the total, residual and $K_P$ are unchanged. At five the three different scalar cutoffs round strictly upwards to 90,591, 93,010, 124,914. Vectors maximize weight per field **and** minimize the ratio, so at nine 5,062 or 5,464 suffice and one fewer cannot, before imposing the sign test.

At the neck $u'=-801/400$, $\mathcal R=-803/600$, $\mathcal R_{xx}=114956761/64000000$. Baseline $\mathcal R$ and normal Ricci increase to zero; the positive step increments are bounded by $(48,21,9)/50000$ on trace, normal and slice and vanish there. The maxima are $803/75$ and $801r/50$ in coefficient units. $\min f=-578/225$, $\min F=-578/225-64r/9$ (monotone $u/z^2$ and nonnegative step increment to $f$), $\min f_g=1-803\delta/225$ for $\delta\ge0$. Nonnegative conditional average forces $\delta>.352>225/803$ and loss of positive divisor. For (25) $K_P\simeq.513120$, $K_6\simeq.997568$, $\min f_g\simeq-.256735$; for (24) $K_P$ exceeds 1,956 and $3832.93<K_6<3834.21$. No example survives simultaneous amplitude and derivative cuts: the normal cost is $344870283r/32120000$ (length about $.3052\sqrt A$), and the outward logarithmic first and relative second derivatives diverge as $b^{-2},b^{-4}$. Even an undivided finite first bound at zeros propagates the flat zero. The throat has $32/3,16r,32r/3$ in the corresponding tests and also fails. No extrapolation to a small-and-slow regime, stability or a species bound.

## 4. Integrals and discrete attack — M2

On the cap the absolute Jacobian is essential on descent. The affine Hessian integrates separately to zero on each active arm by constant end curvature and zero turn speed. In units $2|a_*|/L$ the six contributions in order $G,D,Q,Q_q,Q-Q_q,\mathcal T$ are
$$
 -M,\quad B-M+rC,\quad -B-rC,\quad \kappa B-rC,\quad -\delta B,\quad \delta B-M .
$$
The core-minus-tail estimate gives $C-B>8(5200/63423-75625/2135484)>.372605$; $B/M>1.18450$ by the $13/27$ core integral and retained upper mass endpoint. The throat half instead takes $8/L$ with (19), since $dy_T=S_T dx$ and the physical normal component is $1/Z_T$. Fixed-invariant cap lines and fixed-normal throat nulls give zero. The negative effective total is not a negative matter theorem. At $\kappa=-.647$ the bounds $.353(1.544070)-.543966> .00109$ and $.353(.38496539)-.13600413<-.000111$ separate the sums, not the fields or totals. For $-76/795$ the cap null margin at $.106$ is $107/397500$ and the throat fails at $.065$ although both sums integrate positively. At $\kappa/r=1.714$ the field signs can separate only outside either species prescription. The three-field minimum with DEC uses $8.43(12/73)>.64803$; the distinct minimum weight uses $8.43(6/74)>.64803$ and the weight-75 witness. No Planck requirement there.

**Directed check of (26).** The grid has **32,769** nodes at the first resolution, spacing $1/8192$; the center half-width is twice that spacing. The left endpoint requires $1/\sqrt{801/400}$ after speed cancellation. I use $t_m/\sqrt{1-S}$ off zero rather than the divided exponential. Both raw sums are enclosed in the printed windows. On each complex disk the stated change $.4025$ times $2.08$ is below .85; $\Re a_m>2$, $\Re f_m\ge.65\min(1,e^{-\Re y})$ allow consistent roots. If $\Re y$ is positive, $|S/\sqrt{f_m}|\le1/\sqrt{.65}$; otherwise use $e^{.85}/\sqrt{.65}$. The two modulus bounds follow, and $8\cdot600(20h_B)^6/(1-20h_B)<6.538\cdot10^{-11}$. This covers **both** the integrated Taylor error and the positive rule's error, not a sixth-difference estimate guessed from mesh agreement. I also doubled the resolution, keeping the full $10^{-11}$ tail per column. The second enclosure gives
$$
 -.647863898844510<q_{c0}<-.647863898825217 .
$$
The rational Taylor recurrences in the draft have positive tails bounded by the stated geometric/factorial majorants; I used correctly rounded decimal transcendental endpoints with integer padding instead. Not an assertion of byte-identical intermediate endpoints.

**Directed check of (23).** Differentiating $4\int zP_s^2/v$ yields $-I_4+I_5$. In $\dot C$, integrating $-8(a_s\Theta)'/v$ gives $-8e/V_c$, while $(1/v)'=(za_s-z^2P_s/2)/v^3$ cancels the other $P_s$ term. Deleting that boundary also loses the leading negative second derivative. The displayed subinterval test leaves $>10^{-5}$ after subtraction for $\dot C/8$ and the second derivative upper estimate is below $-2.46$. My code uses the monotone baseline $P_s|_{e=0}=(d_S+2/z)S/z^2$ at endpoints ($d_S'<d_S^2$), subtracts the full switch error and includes the $e$ term on the last cell. Endpoint **increments** not derivative samples weight $I_1,I_4$. The resulting enclosure gives $.003382<\dot q_c<.003761$ using $.35208<M_\Sigma/B_\Sigma<.35220$ and the draft's denominator range; the latter also follows by integrating the enclosed derivatives from the new baseline. Thus (24)'s exact midpoint, not a rounded coupling, separates its two caps by more than $5.20\cdot10^{-8}$ on each side.

**Integers.** For fixed $n_f,n_1$ set $W_0=11n_f+51n_1$, $J_0=6n_f-24n_1$. Imposing $h\le9\mathcal B/\mathcal W\le k$ directly bounds $n_0$ between $(9J_0-kW_0)/(45-10k)$ and $(9J_0-hW_0)/(45-10h)$; omit the lower bound for a one-sided constraint. Intersect with weight and cardinality, then test the exact rational stress threshold. I start at the ceiling of the necessary minimum weight divided by the continuous upper weight per head from the sign. Curvature is redundant at nine for all these candidates. This scan does **not** assume the draft's congruence. Independently, the outer integer interval for $46\mathcal W+639\mathcal B$ spans roughly $(527.25,532.01)$; the multiple of five and the lattice step are right. The $-1$ lattice neighbor has $\kappa\simeq-.64786378685$ above the window. Removing a Dirac from the displayed one-sign example gives $-.64786511325\ldots$, below it. The upper vector prescription cannot switch.

For (25), $\kappa=-205884/317789$. My baseline enclosure puts $10^9(\kappa-q_{c0})$ strictly between 64.645 and 64.666 (using the enclosed endpoints directly gives $64.6459\ldots$ to $64.6652\ldots$). Dividing the unrounded endpoints by the opposite derivative bounds gives the abstract's bracket. Even the smaller normalized endpoint magnitude exceeds $3.08892(67.64-64.666)10^{-9}>9.18\cdot10^{-9}$. The sign is positive at $10^{-5}$, negative at $2\cdot10^{-5}$. Strict increase gives exactly one zero **of the prescribed balance**. Two endpoint residuals can use one nonnegative potential and one exterior equilibrium; no continuous family in that theory follows.

## 5. Separate journal attack — M3, not manuscript additions

**R22v10E1 / .4w.18.** I checked the other geometry's prerequisite rather than assuming identical projection bounds. In $4z^4/S_T$ units the throat rows have the form cubic plus $S_T$ times cubic, affine on the eight-vertex support partition of the Jan 2 02 evidence. Interpolating the formal amplitudes $+1,-1$ after taking the jets gives the attachment's independent support check. From degree four on, the coefficient bound by $2^{4-i}$ suffices because $4^{k-i}/2^{k-i}\ge2^{4-i}$. The sole exceptional low-order gap, minus the sum density at $(1,1)$, has positive quadratic minimum. Thus the joint support is $\max(224-56t_r,96+120t_r,224+56q_F)$. Pressure needs $t_r\ge433/465$ even against the smallest field density; curvature removes it. The cap pressure test is separate (§3 above).

With $p_* =\max(q_F,-1/r)$, the ratio of the two density factors increases because $a_C c_T-a_T c_C>0$. It exceeds one even at $-9/31$, but that endpoint alone is not sharp for the ratio of maxima. Below $p_0=-1/r_0$, necessarily $r<r_0$, and after dividing by $r$ the throat denominator is bounded above by its density value at $r_0,p_0$, greater than $K_T$. Above $p_0$ use the two component ratios (curvature $801/800$). I obtain $r_0\simeq4.798265338$, minimum $1.000330707995\ldots$, maximum $8993748947/8960000000$; replacing $\pi$ by $3.14159265,3.14159266$ suffices for the printed lower bound. Pure lower vectors at $r_0$ and scalars at nine attain these **threshold** extremes. Not all integer minima increase.

**R22v10E2–3 / .4w.19–20, .15a.** At nine, $\mathcal W+9\mathcal B=5(13n_f-11n_0-33n_1)$; nonnegative finite coefficient requires $\kappa\ge-1$, not a nonnegative integral. I get unique first lists $(0,6119,3976)$ at 10,095 on the cap and $(0,6114,3974)$ at 10,088 on the throat. The former has margin $2131933123/1162300000$, $\delta=135/313821$ and $\alpha_0=1/(1152\pi^2)$. Exact zero requires $11\mid n_f$; at 10,098 the weights $313956-81k$ give exactly two/five solutions as claimed. The positive-vector prescription excludes exact zero. For the distinct one-sign problem all three lists at 11,309 are in the output below with slack positive and $\kappa$ above the **entire** cap window. No fourth survives the weaker rational necessary bound. None is (25).

**R22v10E4 / .4e.21.** On the throat $31g_T-n_T$ cancels the cubic; replacing the subtracted exponential term by 96 leaves $1376+832w_T+128w_T^2>0$. Positivity of $n_T$ follows from discriminant $-43176$ and positive higher terms after multiplying by $e^{2w_T}$. The limiting ratio 31 is approached, not attained. Thus $\delta\le1/32$ is exact for strict negativity on all finite transverse tests. On the cap it is $\delta\le0$ in the active layer only. Indeed $S''/S=b^{-4}(1-2b+O(b^2))$ and $z\partial_b/3$ contributes a further $-4b$ relative correction to pressure's leading jet. The remaining prefactor after division by the Einstein magnitude is $8(1-ez^2)$, so $H_e=-6+2ez_c/V_c^2$. Equivalently the sign in the journal's Hessian quotient is minus because it subtracts the right-hand finite term. For the .19 cap list the sum changes local sign but has negative integral on both geometries ($\delta\ll M_\Sigma/B_\Sigma$); $\min f_g\simeq.998465$ on the cap. This is not small residual coupling. Tangential nulls give zero.

**R22v10E5 / .4e.22–24.** A positive smooth factor multiplying $b^{-4}$ gives strict decrease in $b$ near zero and boundedness on the remaining compact arm. This proves one positive interval per edge **for sufficiently small positive allocations**, not necessarily for every list. Inversion yields $B_e=s_e+H_es_e^2/4+O(s_e^3)$. I also find the following refinement. Write $t=1/b-1/B_e$. The bracket and measure after removing the endpoint $S$ and the factor $e^{-t}$ have expansions
$$
\begin{aligned}
 \delta(1+\rho_N)-1&=4B_e t+B_e^2(6t^2-H_et)+O(B_e^3(1+t)^7),\\
 e^{2(b-B_e)}\frac{b^2Y}{z^3vS}&=\frac{1+(2/z_c-ez_c/V_c^2)B_e+O(B_e^2(1+t)^2)}{2z_c^2V_c}.
\end{aligned}
$$
For the first line divide the smooth factor at $b$ by its value at $B_e$ and multiply by $(1+B_et)^4$; $b-B_e=-B_e^2t/(1+B_et)$ controls the remainder. For the second use $b^2Y/S=z/2+(1+z)b^2$ and $e^{2(b-B_e)}\le1$. Smooth remainders are uniform with $V_c^2\ge.990755$. All polynomial bounds are integrable against $e^{-t}$. Thus
$$
 \frac{P_e z_c^2 V_c}{2 B_e S(z_c-B_e)}=1+\left(\frac92+\frac2{z_c}-\frac{3ez_c}{2V_c^2}\right)B_e+O(B_e^2).
$$
At fixed positive entry parameter the sharper ratio is
$$
 \frac{P_e}{P_0}\sim V_c^{-1/2}\exp\!\left(\frac{H_e-H_0}{4}-\frac{V_c^{-1/2}-1}{(8\delta)^{1/4}}\right).
$$
It gives the stated logarithmic equivalent and, if $e/(8\delta)^{1/4}\to\lambda$, the stated $e^{-z_c^2\lambda/4}$ limit (exponential notation). The zero arm is not a filled zero-curvature spacetime. The Simpson diagnostic below trends toward 4.59302 and 4.59237, respectively. It gives normalized ratios 1.0002443 and 1.0000244 on exit, slightly below the journal midpoints. The midpoint rule on $te^{-t}$ alone with spacing $.00125$ has leading positive bias $h^2/24\simeq6.51\cdot10^{-8}$; these last-digit differences do not refute the equivalent. No raw exponentially small integral was evaluated or certified by floating point.

## 6. Primary passages and provenance — M4

I opened the equation/theorem text at these locators. Reference numbers follow v10. This is a comparison of assumptions and conventions, not priority clearance.

| Source | Passage and disposition |
|---|---|
| [1](https://arxiv.org/pdf/1607.01699v5) | pp. 11–13 (2.1), (2.5), (2.7)–(2.15): flat Robertson–Walker conformal vacuum, MTW, positive $3H^4$ opposite our covariant third tensor density. Multiply (2.15) by $48\pi\ell_P^2$ and negate the first component; (2.10) has half the finite coefficient. No cap state theorem. |
| [2](https://arxiv.org/pdf/0712.2786v3) | pp. 5,7 (2.2)–(2.4),(2.11)–(2.12), pp. 9–11 (3.2)–(3.10): same transverse conservation for symmetric walls, regularity restricts a homogeneous term; two Majoranas per Dirac, $-18$ and subsequent special zero box, not a generic vanishing box. |
| [3](https://arxiv.org/pdf/0705.3193v2) | pp. 2–3 (1), Condition 1, Lemma 1: strict printed sign, self-consistency, low curvature and separate genericity; a flat generator has zero and fails genericity. |
| [4](https://arxiv.org/pdf/1601.03682v3) | pp. 2,30–31 (VII.2)–(VII.7): opposite line-element sign, two-ended radius $\sqrt{1+x^2}$, trace zero. Here $-4/z^4$ times $1-16r/z^4$ violates residual NEC far out. |
| [5](https://arxiv.org/pdf/2509.04049v2) | pp. 3–4 (1)–(10): static spherical redshift/shape, Weyl/Euler trace and no classical term after (8), not this fourth-order split. |
| [6](https://arxiv.org/pdf/0806.0803v2) | pp. 3–8 Defs. 1.1–1.2, Lemmas 2.1–2.4: oriented conformal embedding, globally hyperbolic image, field/test weights one/three; causal convexity here permits restriction. Propagator and microlocal transport do not select finite counterterms. |
| [7](https://arxiv.org/pdf/0910.5925v2) | pp. 4,7–8 (5)–(7),(28)–(35),(37)–(42): $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ for the scalar. Local law, not bounded compact shrinkage at the missing pole; Gaussian example is perturbative. |
| [8](https://arxiv.org/pdf/1704.00353v4) | pp. 1,4,8 Theorem 1 and extension definitions: time-oriented smooth timelike-complete globally hyperbolic spacetime, smooth isometry into a continuous Lorentzian target. Null completeness alone is insufficient. |
| [9](https://arxiv.org/pdf/gr-qc/9211002v1) | pp. 9–11 after (2.9), (2.10)–(2.13): perturbative branch selection still needed after reducing the nonlinear toy equation. Not the exact law here. |
| [10](https://arxiv.org/pdf/0909.5539v2) | pp. 1,3–4 (1)–(2),(19)–(21) and cases: Jordan action derivative, division changes inequalities for negative values, no extra Schouten term in that equation. |
| [11](https://arxiv.org/pdf/hep-th/0010232v4) | pp. 7–8 (2.3)–(2.11), p. 11 (2.27)–(2.28): Dirac counts, both vector values and finite shift; positive-signature sphere continued to closed de Sitter, not the radial interpolation. |
| [12](https://arxiv.org/pdf/1404.2493v2) | pp. 1–2 (3),(7),(9)–(11a): canonical static flat scalar and pasting, power potential rather than logarithmic force. |
| [13](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) | p. 3730 §§V–VI: nonlocal expansion versus optional constraints on quantum corrections; not evidence of small corrections here. |
| [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) | p. 2695 lower notice: beginning of universe as lower limit in (3.3), time-symmetric bounce correction. Extracted text garbles inequality glyphs; strict signs in the historical scan report not independently authenticated here. |

With the orientation and causal conditions in §2, the scalar candidate has a volume-adjusted smearing factor $\Omega^3$ in each variable. It preserves positivity, not a proof for vectors, spinors, a dynamical state or fluctuations. I could not retrieve the original equation pages from the APS PDF endpoints for Fischetti–Hartle–Hu 20:1757, Anderson 28:271 or 29:615, Brown–Cassidy 16:1712, published Parker–Simon 47:1339; the Starobinsky DOI returned metadata only. All six unchecked, including any original radiation or lower-limit reconciliation.

**Formal audit, not replay.** Existing `proof_status` for `anec-wedge-bag` reported the single verified target `MasterConjecture.wedge_bag_acomplete`, intact challenge, attempt 216 proved with zero reported holes/errors, plain 188 and paranoid 190 accepted, exit 0. Removing display gutters and restoring LF on the 282/132 lines gives Challenge `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`, Main `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`. Both pairs match both records. The specification's `sorry` is not a proof. I fetched the raw files of the [immutable export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag); all twelve input hashes agree with both maps. `SHA256SUMS` `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02`, `receipts.json` `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. These 14 public files do not bind original caches or private intermediate steps.

* [Challenge](../proofs/anec-wedge-bag/Challenge.lean) 19–64 matches (1); 103–134 the all-real affine line, nonzero null tangent and absolutely continuous timelike exclusion; 158–191 signature/time, conserved stress, componentwise equation and integrable **total** with nonnegative conclusion; 209–237 smooth positive pullback (not global surjectivity) and causal WEC for the conserved difference. Lines 270–280 require a complete affine solution for each nonzero null datum, not an additional null predicate there; compatibility and uniqueness propagate it. The Cauchy predicate 243–265 is not invoked.
* [Main](../proofs/anec-wedge-bag/src/Main.lean) 64–130 chooses an existential ceiling and imposes $1/(8r)$. `BagK1` 11–36 has $Y$, not $z^2Y$ despite the comment; the [resolved transition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) lines 40–41 and 147–148 matches (3). `BagC1` 666–668 adds the actual overlap obligations. `BagWb` 41–49,704–710,961ff gives the correct mixed powers, local clamp, `Ein - TQ` and additive $\log L$; `BagGeo` 995–1003 implies $d\ell=L\,d\lambda$. No certification of the explicit whole interval, Cauchy time, all-geodesic or extension claims, other stresses, sharp extrema, counting, reconstruction or journal. I did not check every internal lemma.
* Comparator `5ca7e0cd28d0de7f45a5a1139e025ea0154c134922061f4ac5a705167131b9c8` compares Challenge/Main for this target only, nanoda, `Classical.choice`, `Quot.sound`, `propext`. Reported Lean default/nanoda plus leanchecker-paranoid, lean4lean, con-leche and con-ron for 190. Lake file `3508d411ccee72c5c26f54b9620fdba24e016e25957a52976a1764dc2dff9a8c`, manifest `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`, Lean `v4.35.0`. [Tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), Lake pin and resolved Mathlib agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`; the eight inherited name/revision pairs matched the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) `6fcb8417bf0d6056cebf3c9f9bacd4569f21f3b9c571c60649150b9118b55147`, as did its toolchain. The [archive limits](../proofs.md) `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb` still matter.
* Chronology in §6.3: kernel 174/175 is not the chart. Earlier profile `6dca2c13…` → exported `28e14e76…`, statement audit → submission 216 → 188 → reported between-check inventory → 190 → [single public export](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) at 10:22:01 UTC on Dec 12. My status-tail SHA-256 values 188 `977f8855bc202914fa5c6d943e7e1d508c761e332d4f05a053d10e19657a4100`, 190 `f544e9d8407f2b2ed6cd271723b258a820fa58f0d9b11d2d284b89cf5502456c` agree with the ledger; truncated tails cannot resolve the historical manifest warning. Earlier source, extra `Init` under the glob, inventory, sidecar provenance, full chronological sources, generated dependencies, binaries, raw logs and original checker environment are internal-only or missing, not independently authenticated or historically replayable. No fresh proof run.

**Public revision check.** I hashed the [ordered manuscript path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md), not the proof history. Immediate v9 parent `9443518cef22d995c357e6f40ddbd3c869c381eb` still hashes to v8. The v9 public 17/18 match §1. R22v9H2 verified; no claim of public v10 publication. Comparison to v9 shows changes to abstract/notation, signed ledger, divisor and jets, new §5.5, throat load argument, two-cap size and §6.2.2, provenance and attribution.

| Version | Revision | SHA-256 |
|---|---|---|
| [v1](https://github.com/benbromhead/alcubierre_metric/blob/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) | `7fb3248f41` | `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07` |
| [v2](https://github.com/benbromhead/alcubierre_metric/blob/e23beb54f4105b40e68194f6896798f5ab4c1846/research/papers/null-complete-bag.md) | `e23beb54f4` | `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7` |
| [v3](https://github.com/benbromhead/alcubierre_metric/blob/0a0c5d6ba23653ee2d1617c598e4ee286042369b/research/papers/null-complete-bag.md) | `0a0c5d6ba2` | `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b` |
| [v4](https://github.com/benbromhead/alcubierre_metric/blob/9f43a3c3a29bc80174a04e6aff366e041689e723/research/papers/null-complete-bag.md) | `9f43a3c3a2` | `c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1` |
| [v5](https://github.com/benbromhead/alcubierre_metric/blob/1a7dcbea716f042e5ad0b18e99ca4cd7452267bf/research/papers/null-complete-bag.md) | `1a7dcbea71` | `6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378` |
| [v6](https://github.com/benbromhead/alcubierre_metric/blob/23efed11a5ea8885d7d9d79652f0952de8f84739/research/papers/null-complete-bag.md) | `23efed11a5` | `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c` |
| [v7](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md) | `be06095d23` | `44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5` |
| [v8](https://github.com/benbromhead/alcubierre_metric/blob/583fa652753aaa93a74fe01d6d37de633da25b1e/research/papers/null-complete-bag.md) | `583fa65275` | `02d83a59b4b71ff0422fd64a401c3df749ebf24a13c1cc7f21fb38f981658bbf` |
| [v9](https://github.com/benbromhead/alcubierre_metric/blob/c029aa06239d4c87f60cce5e2f13ec87f28a0e32/research/papers/null-complete-bag.md) | `c029aa0623` | `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7` |

* [R20 v10](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md) `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd`: §2, lines 103–165 and (19), planar versus full domain, normalization.
* [R20 v11](https://github.com/benbromhead/alcubierre_metric/blob/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md) `236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2`: §2, lines 103–167, retains the distinction.
* [R20 v12](https://github.com/benbromhead/alcubierre_metric/blob/b0b72d68050e9d8da2f1db1027a6c2d343bb0b61/research/papers/cauchy-chart-counterexamples.md) `5d12ddb48bf4f8ac2c846b793dfbb4cb52ac230563336a6a79d9e8b20d9ace05`: lines 152–172, 607–618, 815–827, 956–971: scalar stress comparison and throat polynomial, not a two-scheme cap proof.
* [R11 v7](https://github.com/benbromhead/alcubierre_metric/blob/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers/small-curvature.md) `852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0`: §§7.2–7.3, §8 lines 476–595, 1084–97: restricted lens and complete-direction limitation, not all-data completeness.
* [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a`: §5.2 (25), §§6.2,7.1 lines 664–749, 884–897, 979–983: shifted ratio here is its shifted allocation, not its action coefficient.

## 7. Stable request dispositions on this draft

| IDs | Result |
|---|---|
| R22v9M2, R22v9P3, R22v9P3a, R22v9E1, R22v9E1a, R22v9E2 | Corrected evidence and new scheme-dependent (18a–c) supported, §§1,3. Not part of v9's residual-only test. |
| R22v9E3, R22v9E4, R22v9E5; R22v10E1, R22v10E2, R22v10E3, R22v10E4, R22v10E5 | Supported under the separate assumptions in §§4–5, including nonuniqueness versus uniqueness and edge limits. Journal not silently attributed to draft. |
| R22v9M1, R22v9P1, R22v9P2, R22v8M2, R22v8P3, R22v8E2, R22v8E3, R22d, R22v4E1, R22v5E1, R22v5P2, R22v6P1, R22v7P1, R22v8P2 | Supported §§2,4; fixed units, opposite orientations, exact midpoint and strict length. No generic smooth potential or continuum. |
| R22P1, R22v5E4, R22v6E2, R22v6E3, R22v7P2, R22v7E1, R22v7M1, S01d, S01.2 | Signs and two Jacobians supported §4. R20v9E1/M3/E4 and R24v5E7, R24v6M2, R24v7E3/E6 only as comparisons, not sibling approvals. |
| R22M1, R22P6, R22b, R22v2M2, R22v2P2, R22v4M2, R22v8M1, R22v8P1, R22v8E1, S08e, S08.8, S10e, S10.8 | Revised scope and scales in abstract, chart/neck distinction and index key adequate. Clarify local ratio and Planck constraints whenever quoting the unique minimum. |
| R22M2, R22P5, R22v5M1, R4, R6, S01b, S01.3–4 | Domain, natural cuts, full throat and extensions supported §2; hemisphere problem not imported. |
| R22a, R22M3, R22v3M1, R22v4M1, R22v4P1, R22v3E2, S03b, S03.3 | Reduction/partial DEC supported §2. Decline requiring a sharp unresolved intermediate DEC curve for this theorem. |
| R22v2M1, R22v3E1, R22v2P1, R22v5M2, R22P4, R5, S01.5, S10.7 | Six global rows and unknowns §2. Call $G-Q$ residual without realization. |
| R22P2, R22v6P2, R22P3, R22c, R22v4P2, R2, R3, S01.1, S01.6, S03a, S03c, S03d, S03.1–2, S03.4, S03.6, S10b, S10.1, S10.6 | Split, half-action shift, witness scale and derivative failures §§2–3. No perturbative conclusion. |
| R22v5P1, R22v5E2, R22v5E3, R22v6E1 | Keep (16)–(18) separate from joint objective. $r=j^2,n_0=j^3$ still sends curvature to zero and stress to infinity across retunings. |
| R22v3E3, R22v6M1, R7, R9, S10a, S10c, S10d, S10.2–3, S10.10 | Track B technical companion on all-data completeness and conditional signs; not a new FRW synthesis or warp application. Other draft-specific R10–19, S01a/c/.7, S02, S03e/.5, S04–05, S08 items stay with their own examples. |
| R22v3M2, R22v3P1, R22v3P2, R22v8M4, S11a, S11a.1, S10.9, S11b.1–4 | §6 supports limited comparisons; six originals and my strict-glyph check remain open. Decline importing S11b.2a–f homogeneous gauge/clock conclusions. |
| R22M4, R22P7, R22v2M3, R22v3M3, R22v4M3, R22v5M3, R22v6M2, R22v5H1, R22v8H1, R22v9H1, R22v9H2, R1, S10.4, S12b | §6 public comparison and §8 tensor replication only. H2 checked; private historical inventories not verified. Recover exact warning context, ordered artifacts, checker/build versions; independent clean pinned plain and paranoid replays with logs, hashes, axioms, kernels, exits still required. |
| R22v3P3, R22v4P3, R22v5P3, R22v6P3, R22v7P3, R22v8M3, R22v8P4, R22v9M3, R22v9P4, R8, S10.5, S12a, S12c | **Open.** This is one independent role. Compare matched-digest calculations; re-review material changes. Human review of state, subtraction, sources, well-posedness, fluctuations and validity, followed by explicit release decision, remains mandatory. |

## 8. Independent runnable calculation

Command: `python3 -I -` with the following single code block on standard input (CPython 3.12.3, standard library, assertions on). I ran this input in isolated eval. Code and output digests include final LF. No project code or previous review calculation is imported. This is rational/interval mathematics and a separate numerical diagnostic, **not Lean**.

Assumptions: exact integers/Fraction, `Decimal.exp` and `ln` correctly rounded at 52 significant digits on the indicated exact inputs; the units added at $10^{-36}$ dominate rounding; $e^{-90}<10^{-36}$ justifies the cutoff. Division reverses positive denominator endpoints, all products round out, and `isqrt` is exact. Off-switch rows list lower/upper covers for $\mathcal N_0$ (minus $.7g_+$ on the tail), density and gap respectively. First four panel maxima are shown in thousandths for all five columns, first-row lower margins in hundred-thousandths. Throat sums use $10^{-8}$ units; on the cap `sums` shows the first two raw rule boxes, then the ratio after both errors, in $10^{-15}$ units. `I` shows directed $10^{-9}$ units. Floating rendering of derivative and witness endpoints is diagnostic (opposite endpoints can round identically); bounds quoted in the text leave slack. The integer scan uses exact rational comparisons, showing first nonempty frontiers: finite nonnegative, finite zero, then for the cap also conditional nonnegative necessary window and two-sign window. Only the printed approximations use binary floats there. `edge` is binary64 Simpson on the transformed interval $[0,32]$, dropping flat corrections, **not** an enclosure. An earlier exploratory cutoff of 70 would have been insufficient for the final precision; I reran with 90 before locking this attachment, with unchanged displayed output.

Input SHA-256 `ed7957ee008d58a03b60cba74ccae234a11dec723c64a0d3a65f265e695a8ea0`.

```python
from fractions import Fraction as F
from math import isqrt, factorial, comb, ceil, floor, exp, sqrt, pi
from decimal import Decimal as D, getcontext
from itertools import product
# x,y,j are scaled jets, m,n,Hess entries are scaled by powers of z.
def tensors(z,u,x,y,j):
    m=3*x/2; n=2*u+x/2; R=m+3*n
    d=3*y+3*x-12*u; dd=3*j-18*x+36*u
    h=(1-u)*dd-x*d/2; k=(1-u)*d
    for a,l,s in ((n,k,-1),(m,h,1)):
        yield (s*z*z*(a-R/2),s*F(4,3)*(2*(l-h-3*k)+R*R/2-2*R*a),
               s*8*(a*a-2*R*a/3+R*R/4-(m*m+3*n*n)/2))
def parts(u,x,y,j):
    a=-4*u+4*x-2*y-j; b=4*y+6*x-32*u
    J=8*(1-u)*a+x*b; K=8*u*(u-2*x)
    P=24*(1-u)*(y+x-4*u)-24*u*u+6*x*x
    return J,K,P,a,b
for z,u,x,y,j in product(map(F,[1,2,3]),repeat=5):
    J,K,P,_,_=parts(u,x,y,j)
    assert list(tensors(z,u,x,y,j))==[(z*z*(u+x),K-J,K),(-3*u*z*z,-P,24*u*u)]
    # Independent -z p'/3 from Pi, times z^4, parameter zero
    dP=24*((1-u)*(3*y+j-3*x)-x*(y+x-4*u))-48*u*x+12*x*(x+y)
    assert 4*P-dP==3*(P+J-K)
print('tensor identities 243')
getcontext().prec=52
U=10**36
def rat(a,b=1):return I(a*U//b,-(-a*U//b))
class I:
    def __init__(s,l,h):s.l=l;s.h=h
    def __neg__(s):return I(-s.h,-s.l)
    def __add__(s,t):
        if type(t)==int:t=rat(t)
        return I(s.l+t.l,s.h+t.h)
    __radd__=__add__
    def __sub__(s,t):return s+-t
    def __rsub__(s,t):return t+-s
    def __mul__(s,t):
        if type(t)==int:
            if t<0:return -s*(-t)
            return I(s.l*t,s.h*t)
        if min(s.l,t.l)>=0:l=s.l*t.l;h=s.h*t.h
        else:
            v=(s.l*t.l,s.l*t.h,s.h*t.l,s.h*t.h);l=min(v);h=max(v)
        return I(l//U,-(-h//U))
    __rmul__=__mul__
    def __truediv__(s,t):
        if type(t)==int:return I(s.l//t,-(-s.h//t))
        assert t.l>0
        return s*I(U*U//t.h,-(-U*U//t.l))
    def __rtruediv__(s,t):return rat(t)/s
    def root(s):return I(isqrt(s.l*U),isqrt(s.h*U)+1)
    def en(s): # exp(-s), correctly rounded decimal plus one fixed unit each side
        def f(n):return 0 if n>=90*U else int((-D(n)/U).exp()*U)
        assert s.l>=0
        return I(max(0,f(s.h)-1),f(s.l)+2)
    def __repr__(s):return str((s.l/U,s.h/U))
def hull(a,b):return I(a.l,b.h)
def mx(v):return max(-v.l,v.h)
def jets(z,S):
    b=rat(43,2)-z; d=2+1/(b*b); r=2/(b*b*b); t=3*r/b
    return S,-z*d*S,z*z*(d*d-r)*S,z*z*z*(-d*d*d+3*d*r-t)*S,z*z*z*z*(d*d*d*d-6*d*d*r+4*d*t+3*r*r-4*t/b)*S
def y(z):return (z-rat(3,2))*(2+1/(20*(rat(43,2)-z)))
def box(a,b,n):
    rows=[]; lows=[]
    for i in range(n):
        z=hull(rat(a*n+(b-a)*i,100*n),rat(a*n+(b-a)*(i+1),100*n))
        l=y(z).en(); g=10**15; S=I(l.l//g*g,-(-l.h//g)*g)
        u,x,k,j,f=jets(z,S); z2=z*z; z4=z2*z2
        if a>=200:
            e=I(0,U//50000)*z2
            h,p,q,v=(I(0,U),I(0,4*U),I(-32*U,32*U),I(-850*U,850*U)) if a==200 else (1,0,0,0)
            u+=e*h;x+=e*(2*h+z*p);k+=e*(2*h+4*z*p+z2*q);j+=e*z*(6*p+6*z*q+z2*v)
        J,K,P,A,B=parts(u,x,k,j)
        rows.append([mx(t/z4) for t in (J,K-J,K,P,2*K-J)])
        if a==150:
            dJ=8*((u-1)*(5*j+f)-x*A)+(x+k)*B+x*(14*k+4*j-26*x)
            dK=8*(x*(u-2*x)+u*(-x-2*k)); L=4*J-dJ; M=4*K-dK
            lows.append([t.l for t in (J/z4,K/z4,(2*K-J)/z4,L,M,2*M-L)])
    print('panel',a,[max(c)*1000//U+1 for c in zip(*rows)])
    if lows:print('lower',[min(c)*100000//U for c in zip(*lows)])
for args in [(150,155,25),(155,200,225),(200,300,100),(300,800,50)]:box(*args)

# Rebuild residual and shift directly, avoiding the pressure-derived Delta formula.
def projections(z,u,x,k,j,r):
    J,K,P,A,B=parts(u,x,k,j)
    p=-3*u*z*z+P; E0=z*z*(u+x)+J-K; N0=p+E0
    return N0,E0+K,E0-p+r*(K-24*u*u)
def switch(t,e,r,depth=4):
    z=t+2; h=t if 2*t.h<=U else 1-t
    if 16*h.h<=U:
        a=I(0,U//3000000+1);p=I(0,U//5000);q=I(-U//10,U//10);j=I(-60*U,60*U)
    else:
        g=(1/h-1/(1-h)).en();a=g/(1+g);v=a*(1-a); x=1/h; y=1/(1-h)
        l=x*x+y*y;k=2*(y*y*y-x*x*x)
        p=v*l; q=v*(k+(1-2*a)*l*l);j=v*(6*(x*x*x*x+y*y*y*y)+3*(1-2*a)*k*l+(1-6*v)*l*l*l)
    if 2*t.l>=U:a=1-a;q=-q
    u,x,b,c,_=jets(z,y_profile(z).en());d=e*z*z
    u+=d*a;x+=d*(2*a+z*p);b+=d*(2*a+4*z*p+z*z*q);c+=d*z*(6*p+6*z*q+z*z*j)
    N,D,G=projections(z,u,x,b,c,r)
    if t.l==t.h:return G
    if N.l>0 and D.l>0 and G.l>0 and (u+x).h<0:return 1
    assert depth<18
    m=(t.l+t.h)//2
    return switch(I(t.l,m),e,r,depth+1)+switch(I(m,t.h),e,r,depth+1)
y_profile=y
for d,r in [(50000,rat(43,5)),(10**6,rat(17,2))]:
    print('switch',d,sum(switch(I(i*U//16,(i+1)*U//16),I(0,U//d),r) for i in range(16)))
print('failures',switch(rat(9,40),rat(0),rat(843,100)),switch(rat(1,5),rat(1,50000),rat(171,20)))

# Off-step signs: polynomial interpolation after rational Taylor clearance.
def poly(f,n):
    values=[f(F(k)) for k in range(-n-2,-1)]; p=[F(0)]*(n+1); b=[F(1)]
    for k in range(n+1):
        for j,v in enumerate(b):p[j]+=values[0]*v
        values=[v-u for u,v in zip(values,values[1:])]
        b=[((n+2-k)*u+v)/(k+1) for u,v in zip(b+[0],[0]+b)]
    while not p[-1]:p.pop()
    return p
def bern(p,a,b,lev=0):
    n=len(p)-1
    q=[sum(p[k]*comb(k,j)*a**(k-j) for k in range(j,n+1))*(b-a)**j for j in range(n+1)]
    if all(sum(q[k]*F(comb(j,k),comb(n,k)) for k in range(j+1))>0 for j in range(n+1)):return 1
    assert lev<16
    m=(a+b)/2
    return bern(p,a,m,lev+1)+bern(p,m,b,lev+1)
def off(w,e,i,upper,core):
    z=w+F(3,2); b=20-w; y=w*(2+1/(20*b)); u=e*z*z
    def val(q):
        v,x,k,j=exactjet(z,b,q)
        return projections(z,u+v,2*u+x,2*u+k,j,F(17,2))[i]
    D=val(0);L=(val(1)-val(-1))/2; H=val(1)-L-D
    if i==0 and not core:L-=F(7,10)*z*z*(2+z*(2+1/b**2))
    if upper:return b**8*(L*(1+y+y*y/2)+H)
    if core:return b**11*(L+H*sum((-y)**m/factorial(m) for m in range(6)))
    return b**6*L
def exactjet(z,b,q):
    d=2+1/b**2
    return (q,-q*z*d,q*z*z*(d*d-2/b**3),q*z**3*(-d**3+6*d/b**3-6/b**4))
for lo,hi,e in [(F(0),F(1,2),F(0)),(F(3,2),F(20),F(0)),(F(3,2),F(20),F(1,50000))]:
    cells=[]
    for i,s in product(range(3),range(2)):
        p=poly(lambda w:off(w,e,i,s,lo==0),24)
        cells.append(bern(p,lo,hi))
    print('off',lo,e,cells)

# Core stationary radius, using polynomial forms from the tensor computation.
def core(w):
    b=20-w;z=w+F(3,2)
    def t(q):return projections(z,*exactjet(z,b,q),0)[0]*b**6
    return ((t(1)-t(-1))/2,(t(1)+t(-1))/2,b**4*z*z*(2*b*b+z*(2*b*b+1)))
L,H,G=[poly(lambda w:core(w)[i],12) for i in range(3)]
def val(p,w,i=0):return sum(t*w**(k-i)*comb(k,i)*factorial(i) for k,t in enumerate(p) if k>=i)
def test(w,n,i):
    b=20-w;z=w+F(3,2);y=w*(2+1/(20*b));q=sum((-y)**j/factorial(j) for j in range(n+1));l=-2-1/b**2
    g=val(G,w); a=val(L,w)+q*val(H,w);d=val(L,w,1)+q*(val(H,w,1)+l*val(H,w))
    f=val(L,w,2)+q*(val(H,w,2)+2*l*val(H,w,1)+(l*l-2/b**3)*val(H,w))
    k=b*b*(g*d-val(G,w,1)*a)
    return b**n*[-2*b*k+b**4*(g*f-val(G,w,2)*a),k,a-F(106,1000)*g,F(107,1000)*g-a][i]
left,right=F(64,1000),F(65,1000)
for n in (3,4):assert bern(poly(lambda w:test(w,n,0),34),F(0),F(1,2))==1
for n in (9,10):
    assert test(left,n,1)<0<test(right,n,1)
    for i in (2,3):assert bern(poly(lambda w:test(w,n,i),32),left,right)==1
print('core minimum bracket OK')

# Throat: monotone endpoint sums with exact dyadic nodes, padded Decimal log.
def throat_bounds(n):
    rows=[0]*3
    for i in range(n):
        s=1-rat(i,n)*rat(i,n); assert s.l==s.h
        l=int(-(D(s.l)/U).ln()*U); z=(3+I(l-1,l+2))/2
        mass=(z+1)/(4*z*z*z)
        for k,t in enumerate([mass,mass*16*s*(z-1)/(z*z),mass*16*s/(z*z)]):rows[k]+=t
        if i==0:first=rows[:]
    print('throat 1e8',[(100000000*(t.l-v.h)//(U*n),-(-100000000*t.h//(U*n))) for t,v in zip(rows,first)])
throat_bounds(65536)
exc=0
for i in range(1,80):
    a=F(i*i,20000-i*i); z=F(3,2)+sum(a**k/k for k in range(1,23,2))+a**23/(23*(1-a*a))
    exc+=F(isqrt(floor(10**20*(2+2*z))),10**10)/(F(2003,10)*z*z)
print('excursion lower 1e11',floor(10**11*exc))

# Positive Boole quadrature with independent exp and square roots; alternate mesh too.
def integrals(n):
    M=B=0
    for i in range(4*n+1):
        t=rat(i,n); z=rat(3,2)+t*t; b=rat(20)-t*t; d=z*(2+1/(b*b));S=y(z).en()
        f=(t/(1-S).root()) if i else rat(400,801).root()
        g=(7 if i in (0,4*n) else (14,32,12,32)[i%4])
        v=g*f*(2+d)*S/(z*z*z); M+=v; B+=v*8*(d-2)*S/(z*z)
    M=M*2/(45*n); B=B*2/(45*n)
    h=F(40,n); e=ceil((4800*h**6/(1-h)+F(1,10**11))*U)
    print('sums 1e15',n,[(v.l*10**15//U,-(-v.h*10**15//U)) for v in (M,B,(M+I(-e,e))/(B+I(-e,e))-1)])
integrals(8192)
integrals(16384)
# Interval endpoint difference in the Stieltjes terms, independent monotone P and u baseline
Z=rat(43,2); E=I(0,U//50000)
def theta(z):
    if z.l<=2*U:return rat(0)
    if z.l>=3*U:return rat(1)
    x=1/(z-2)-1/(3-z)
    if z.l==z.h==5*U//2:return rat(1,2)
    return (1/(1+(-x).en())) if x.h<=0 else 1-1/(1+x.en())
def node(z):
    S=y(z).en(); b=Z-z
    return S,(2+1/(b*b)+2/z)*S/(z*z),theta(z)
def deriv():
    r=[0]*5
    for a,b,n in [(2,3,32768),(3,7,4096),(7,16,256),(16,17,1)]:
        l,p,m=node(rat(a))
        for i in range(a*n,b*n):
            if a==16:z=hull(rat(16),Z); v,q,t=rat(0),rat(0),rat(1); dx=rat(11,2)
            else:
                R=rat(i+1,n); z=hull(rat(i,n),R); v,q,t=node(R); dx=rat(1,n)
            S=hull(v,l); T=hull(m,t); dt=t-m;dt.l=max(0,dt.l)
            A=S/(z*z)+E*T; P=hull(q,p)-(4*E if a==2 else 0); P.l=max(P.l,0)
            s=(1-S-E*T*z*z).root(); H=dx*T/(s*s*s)
            for k,c in enumerate([dt/(2*s),H*z*z*P/4,8*H*z*A*A,8*z*P*dt/s,2*H*z*z*z*P*P]):r[k]+=c
            l,p,m=v,q,t
    print('I',[(v.l*10**9//U,-(-v.h*10**9//U)) for v in r])
    a,b,c,d,h=r; dm=b-a; dc=c-8*E/(1-E*Z*Z).root(); db=h-d-2*dc
    R=hull(rat(35208,100000),rat(35220,100000)); den=hull(rat(308892,100000),rat(308944,100000))
    print('derivatives',dm,dc,db,(dm-R*db)/den)
deriv()

# All possible counts by integer bounds, no nearest-integer sign decisions.
a,c=F(1818068947,648000000),F(22424,2025); at,ct=F(224,81),F(896,81)
def threshold(q,a=a,c=c):return 29160*(c+a*max(q,F(-1,9)))
print('vectors',*[threshold(q)/322400 for q in [F(-9,31),F(6,31)]])
print('scalars',28836*pi,float(1800*(5*c-F(2395148947,648000000))),float(9000*(c+a)))
for i,j in [(at,ct),(a,c)]:
    print('min vectors',*[1+floor(threshold(q,i,j)/62) for q in [F(-9,31),F(6,31)]])
    for h,k,stop in [(-1,0,10095),(-1,-1,10098)]+([] if i==at else [(F('-0.647864'),0,11309),(F('-.6478638991'),F('-.6478638232'),11372)]):
        # k=0: no upper bound; sign and weight tighten the scalar interval
        u=-F(h)/9; b=(6+11*u)/(24-51*u); Wmin=1+floor(threshold(-u,i,j));wins=[]
        for N in range(ceil(Wmin/(11+51*b)),stop+1):
            for v in range(max(0,ceil(F(Wmin-11*N,51))),floor(b*N)+1):
                L=11*N+51*v; T=6*N-24*v
                lo=max(0,ceil(F(9*T-k*L,45-10*k))) if k else 0
                hi=min(N-v,(L-Wmin)//10,floor((T+u*L)/(5+10*u)))
                for x in range(lo,hi+1):
                    W=L-10*x; J=T-5*x; g=F(9*J,W); H=threshold(g/9,i,j)
                    if W>H:wins.append((x,N-x-v,v,round(float(g),12),round(float(W-H),6)))
            if wins:break
        print('candidates',wins)
r0=(28836*pi/1800+float(a))/float(c); ratio=lambda p:(c+a*p)/(ct+at*p)
print('ratio',r0,ratio(-1/r0),ratio(F(-9,31)),ratio(1))

# Throat support proof, with exact Lagrange interpolation, parameter vertices.
def th(w,u,t,q):
    z=w+F(3,2);x=-2*z*u
    for g,h,k in tensors(z,u,x,-2*z*x,4*z*z*x):
        for m in (t*g,t*(g-h)+k,t*h-k,-q*h-k,(q+t)*h,t*g-(q+t)*h):yield 4*m/u
nodes=[-1,0,1,2]
def lag(v):
    a,b,c,d=v
    return [b,(6*c-3*b-2*a-d)/6,(a+c-2*b)/2,(d-3*c+3*b-a)/6]
def coeff(v,s,k):return sum(v[i]*F(s**(k-i),factorial(k-i)) for i in range(min(k+1,len(v))))
for t,q in [(0,-F(9,31)),(0,0),(0,1),(F(9,31),-F(9,31)),(F(433,465),-F(9,31)),(1,-F(9,31)),(1,-F(1,7)),(1,1)]:
    t=F(t); q=F(q); g=max(224-56*t,96+120*t,224+56*q); target=[g*comb(4,k)*F(2,3)**k for k in range(5)]
    rows=[list(zip(*(th(w,F(u),t,q) for w in nodes))) for u in (1,-1)]
    for r,(v,l) in enumerate(zip(*rows)):
        p=lag([(i+j)/2 for i,j in zip(v,l)]); b=lag([(i-j)/2 for i,j in zip(v,l)])
        assert all(abs(p[i])<target[i]*2**(4-i) for i in range(4))
        for sign in (-1,1):
            gap=[coeff(target,4,i)+sign*(coeff(p,2,i)+b[i]) for i in range(4)]
            if min(gap)<0:
                assert gap[0]>0 and gap[2]>0 and gap[3]>0 and gap[1]**2<4*gap[0]*gap[2]
                print('throat exception',t,q,r,sign,*gap)
# S divided out, ignoring terms flat to all orders for this numerical diagnostic only.
def edge(e,delta):
    zc=21.5; V=sqrt(1-e*zc**2); s=(8*delta*V*V)**.25
    def ratio(b):
        z=zc-b; d=2+b**-2; X=-z*d; Y=z*z*(d*d-2/b**3); J=z**3*(-d**3+6*d/b**3-6/b**4)
        # Differentiate the mixer in (13) at the quadratic profile along S
        a=e*z*z
        n=(192*a-144*a-16*a-2*z*z-128)+(-72*a+48*a+8*a+z*z+56)*X+8*Y-8*(1-a)*J
        return 1+n/(z*z*(2-X))
    l,h=s/2,2*s
    for _ in range(60):
        m=(l+h)/2
        if delta*ratio(m)>1:l=m
        else:h=m
    B=(l+h)/2; acc=0
    for i in range(32769):
        t=i/1024; b=B/(1+B*t); z=zc-b
        acc+=(1 if i in (0,32768) else (2+2*(i%2)))*(ratio(b)/ratio(B)-1)*exp(-t+2*(b-B))*(b*b*(1+z)+z/2)/(z**3*sqrt(1-e*z*z))
    A=acc*zc**2*V/(6144*B)
    print('edge',e,delta,round((B-s)/s**2,7),round(A,7),round((A-1)/B,5))
for e,d in product((0,.00002),(1e-18,1e-22)):edge(e,d)
```

Observed output SHA-256 `67c68be4d67480247f3b9e8cc0ffea2f8b36e4322e0038f0d86e168f9efa9706`.

```text
tensor identities 243
panel 150 [8379, 3749, 11087, 6059, 14158]
lower [451373, 816797, 1150314, 48248132, 44016166, 29929265]
panel 155 [4747, 3805, 8187, 5804, 11946]
panel 200 [1823, 1665, 612, 3586, 1561]
panel 300 [732, 730, 4, 435, 728]
switch 50000 1013
switch 1000000 661
failures (-0.01683885071510541, -0.01683885071510541) (-0.057441067903830356, -0.057441067903830356)
off 0 0 [1, 2, 1, 2, 1, 1]
off 3/2 0 [7, 7, 7, 7, 7, 7]
off 3/2 1/50000 [7, 7, 7, 7, 7, 7]
core minimum bracket OK
throat 1e8 [(13600413, 13600697), (38495533, 38496539), (66088205, 66090215)]
excursion lower 1e11 34337735407
sums 1e15 8192 [(543911152825622, 543911152825623), (1544604915616282, 1544604915616283), (-647863898900843, -647863898768883)]
sums 1e15 16384 [(543911152825622, 543911152825623), (1544604915616282, 1544604915616283), (-647863898844510, -647863898825217)]
I [(540542650, 540565721), (54733265, 54853922), (3193800, 3203300), (1444001634, 1445925899), (40340601, 40494071)]
derivatives (-0.4858324554150914, -0.4856887286497087) (0.0030330560125596743, 0.0032032994494749886) (-1.4119918954197517, -1.4095736758576223) (0.00338256913254836, 0.003760154655066463)
vectors 62763051053/64480000000 1050095221569/999440000000
scalars 90590.96575891528 93009.03070277777 124913.17981944444
min vectors 5059 5455
candidates [(0, 6114, 3974, -0.999968116515, 41.714324)]
candidates [(12, 6112, 3974, -1.0, 32.0), (9, 6114, 3975, -1.0, 113.0), (6, 6116, 3976, -1.0, 194.0), (3, 6118, 3977, -1.0, 275.0), (0, 6120, 3978, -1.0, 356.0)]
min vectors 5062 5464
candidates [(0, 6119, 3976, -0.999569818463, 1.834237)]
candidates [(3, 6118, 3977, -1.0, 59.744735), (0, 6120, 3978, -1.0, 140.744735)]
candidates [(0, 7532, 3777, -0.647095190931, 2.718362), (0, 7531, 3778, -0.647672331957, 58.964773), (1, 7530, 3778, -0.647834684783, 50.440616)]
candidates [(44, 7541, 3787, -0.647863834179, 772.705594)]
ratio 4.798265337948389 1.0003307079951709 29440494211/29440000000 8993748947/8960000000
throat exception 1 1 5 1 150 -10/3 20344/3 476420/27
edge 0 1e-18 -1.4999275 1.0002443 4.59395
edge 0 1e-22 -1.4999927 1.0000244 4.59312
edge 2e-05 1e-18 -1.4997107 1.0002437 4.59329
edge 2e-05 1e-22 -1.4997758 1.0000244 4.59246
```
