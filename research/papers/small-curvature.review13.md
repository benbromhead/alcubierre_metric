<!-- review: physics 852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0 -->
# A02 / R11 · revision 7 · Independent physical-relevance review

## Abstract

**Retain the local-law result; HOLD external submission.** This is a fresh agent assessment, not human or peer review. A negative Einstein average with a dominant residual survives on the stated incomplete, extendible cuts. At cap $0.01$ the fixed exponential optima are about $0.002264617,0.001314292$, with sector infima $0.99666667,0.99806264$. Even then Cartesian samples reach $-74.87/N_s,-2.414/N_v$ in Planck units. At $d=31/6-10^{-4}$ and amplitude $0.0008$ my independent enclosures retain the two assigned-sum signs only between shifts near $-7.119\,10^{-8}$ and $+7.122\,10^{-8}$. Neither the Einstein nor the field sign flips. The positive equal-coefficient example at $10^{-65}$ has a spacelike scalar zero and an incident sample near $-3.63\,10^{33}/N_s$. No small family here passes the joint relative test. Absolute transported bounds have narrower domain scope than the spectral cap: the sharp-width recut actually has unbounded Cartesian curvature. Separately, I find support for the journal's moving-zero and historical-box arguments and a way to test **DEC and SEC** in that one old box. These are analytical assessments, not new formal results or evidence of a self-consistent quantum counterexample.

## 1. Evidence and conventions

I independently hashed [the target](small-curvature.md) (marker above), [six-draft requests](../../logs/002-six-draft-review.md) 4003a69e8c58, [register](../../logs/003-review-requests.md) f7b883ed0645, [v6 closeout](../../logs/20261230T120002Z.md#small-curvature-review) bc1aeca8a6f9, [correctness 10](small-curvature.review10.md) 3c18a0b88934cde1a5a2d28596d532dc111540494f52759173ae1d27dcbea71f, [physics 11](small-curvature.review11.md) b4570004224954ea85e00bed738020b5751df6759774684215a49c2affbc8719, [16](../anec/round2/smallrest.md) 02128100bafb and [25](../anec/round2/mirror.md) 286cb563d343 (SHA-256 or prefixes). Reports 10–11 apply to **4b04cd0f**, not this digest. I use [v7 reference numbers](small-curvature.md#references) throughout. The separately hashed [journal excerpt](../../logs/20261231T030002Z.md#L1-L74) is assessed only in §6. No commands or code taken from evidence were run.

| Symbol | One meaning in this report |
|---|---|
| $a,b,m,d$ | Net box and Euler parameters; $m=\lvert a\rvert$, $d=b/m$ only for $m>0$ |
| $c,\kappa$ | Amplitude cap and separate relative cutoff |
| $u_{\rm P},q,\Delta a$ | $\ell_{\rm P}^2/(360\pi)$, assigned field box coefficient $a_q/m$, net minus assigned box coefficient |
| $G,T^Q,X,T_q,\mathcal T_q$ | Einstein total, net prescribed tensor, residual $G-T^Q$, assigned field, assigned sum $X+T_q$ |
| $\mathcal F,\mathcal F_q,Z$ | $1-aR/3$, $1-\Delta a R/3$, $1-(a+2b)R/3$ |
| $s,u,x,y,v$ | Flat null pair, transverse pair, tilted $x$ slope |
| $f,F,W,U,D$ | Bump, exponential pulse variable, exponent profile, inverse conformal square $e^{-2w}$, $F\partial_F$ |
| $A,B,C,J,r$ | $DW,D^2W,B-A^2,B+2A^2,mR$ |
| $P,Q,L,H_\eta$ | Exponential residual dyad coefficients, $(\log f)''$, residual $yy$ entry |
| $I,\mathcal K,\mathcal A_v,\mathcal L_v$ | Dimensionless Einstein integral, $r$-weighted ratio, assigned incident integral and its split slope in units $1/\sqrt m$ |
| $\hat a,\hat b,K_J,\theta$ | $a/m,b/m$, linear two-null parameter, $\varepsilon/e$ |
| $C_u,C_x,D_J,U_J,t_J$ | Longitudinal and transverse quadratic parameters, $(1-s^2)^{-2}$, $u/D_J$, $\varepsilon fD_J$ |
| $F_J,p_J^*,q_J^*,\mathcal B_J$ | $ef,-C_u F_J^2,-C_x(F_J^2+(F_J')^2)$, $\Box_\eta w+dw\cdot dw$ |
| $Z_0,M_0,T_0$ | Historical frozen divided quadratic residual, its representative with zero $yy$, its $yy$ value |
| $Y,V_0,\lambda_0$ | Positive square matrix, algebraic potential coefficient, metric shift used in §6 |

## 2. Which source, scales and conditions?

**Reduction.** For signature $(-+++)$, conformal connection $\Gamma^i{}_{jk}=\delta^i_jw_k+\delta^i_kw_j-\eta_{jk}w^i$ gives $R_{ij}=-2(w_{ij}-w_iw_j)-\eta_{ij}(\Box_\eta w+2dw\cdot dw)$ and $r=-6U\mathcal B_J$ for a general exponent with the normalized metric. The Hessian correction is $-w_i r_j-w_j r_i+\eta_{ij}dw\cdot dr$. The null residual is $Z R_{nn}+(a/3)(\nabla^2R)_{nn}+b\,g^{-1}(\mathrm{Ric}(n,\cdot),\mathrm{Ric}(n,\cdot))$; the last square is indefinite. The Hessian cannot be dropped in this local test. The Hessian commutator and contracted Bianchi cancel in the first divergence; the conformally flat Schouten curl cancels the second. Constant metric scaling by $m$ divides each covariant correction tensor and the scalar by $m$, not covariant Ricci or $G$.

For the exponential, the nonmetric Ricci coefficients are $-2C,-2A$ on $(dx+(\log f)'ds)^2,L ds^2$. Their null square retains only the first dyad squared and both cross terms with $-J\eta$. Substitution yields $[F^2](P,Q)=(24\gamma-6,12\gamma-4d)$; setting the transverse slope to cancel the first dyad or letting it grow shows both signs are necessary. Raising a row gives simple $-3UB$ and triple $-UJ$ in normalized units, with a nilpotent part. On the benchmark interval $3B-J=2C>0$, and differentiation of $U$ times each candidate leaves a positive derivative by the §7.1 bounds. The trace hits first at $1$, the **simple** eigenvalue at $31/9$. Every $F<2\varepsilon/e$ down to zero is sampled but the supremum is omitted; crossing it into the forbidden interval is unavoidable at larger amplitude. $D(UA^2)=2UAC>0$ proves the fixed-axis optimum. It does not optimize over cuts or free affine rescalings.

**Signs and counts.** Traces $-6\Box R,E_4/2$ give $a\Box R-b E_4/2$. The stress here absorbs $8\pi G_N$; $\ell_{\rm P}^2=\hbar G_N$ with light speed one. Orthonormal stress has dimension length$^{-2}$ and the length-normalized integral length$^{-1}$; divide by $8\pi G_N$ for material units. Per real conformal scalar, Dirac (two Majoranas), Maxwell vector the trace weights $(a_q,b)/u_{\rm P}$ are $(1,1),(6,11),(-18,62)$ or $(12,62)$ for the last in the alternative prescription, not a fixed negative scalar box sign. The inverse-metric variation per volume of $\int\sqrt{-g}R^2$ is $-H^{(1)}$. The stated Lorentzian matter variation therefore maps $+\hbar\kappa_{\rm act}\int\sqrt{-g}R^2$ to $+2\hbar\kappa_{\rm act}H^{(1)}$ in physical stress and $\Delta a=-96\pi\ell_{\rm P}^2\kappa_{\rm act}$. At fixed net law the alternative vector list lowers the compensator by $30N_v u_{\rm P}$, leaving $X,G$ unchanged. Without compensation this is a different equation.

For shifted scalars $\Delta a=-2b$, $\sqrt m/\ell_{\rm P}=\sqrt{N_s/(360\pi)}$; for unshifted negative-box vectors it is $\sqrt{N_v/(20\pi)}$. First counts for one and ten Planck lengths are respectively 1131, 113098 and 63, 6284. These are unit comparisons, not a validity criterion. For the incoming Cartesian observer the flat line tangent has energy $\sqrt m(1+v^2)/2$; multiply $I$ by its reciprocal for unit incident energy. The length clock alone divides by $\sqrt m$. In the mirror's original chart use $\sqrt a\,\sigma_{\rm mir}$ for both conversions, while the angular length is $\sqrt a$.

| $d$ at $c=.01$ | $\varepsilon_*$ | $\inf\mathcal F$ | $I$ | $\ell_{\rm P} I_{\rm in}$ | $\ell_{\rm P}^2R_{\hat t\hat t}$ sample |
|---|---:|---:|---:|---:|---:|
| $1$ | .002264617 | .99666667 | $-4.19989\,10^{-6}$ | $-2.82484\,10^{-4}/\sqrt{N_s}$ | $-74.8737/N_s$ |
| $31/9$ | .001314292 | .99806264 | $-1.41524\,10^{-6}$ | $-2.24363\,10^{-5}/\sqrt{N_v}$ | $-2.41421/N_v$ |

Decimals are numerical evaluations; the proof is by monotonicity and the rational brackets, not the quadrature. The sector infima are not attained, $\min Z=1$. Gravity-side $\inf\mathcal F_q$ is $1-.02/3$ in the first assignment, $1$ or about $.99677$ for the two compensated vector choices. No multiplier here measures the full Newton coupling. The last column is **one event** $s=.9,e^x=1.9,u=y=0$, not an extremum. Scalar and real spectral suprema in the same units are about $(11.31,5.645)/N_s,(.3652,.1824)/N_v$; even both below one cannot bound that component.

**Residual matter.** From the transverse divergence $D[U(H_\eta+P)]=-3UAP$ and zero exterior constant I obtain $H_\eta<-P$. The integral of $\sqrt P/F$ has a smooth positive derivative even at zero. Its scalar gradient is $\sqrt P(dx+(\log f)'ds)$ and potential $-U(H_\eta+P/2)/m$, with second derivative $1/m$ at the vacuum. The rest is positive dust $QL ds^2$, transported unchanged by the divergence-free affine null gradient $(U/m)\partial_u$. Conservation of the scalar block gives its equation where the gradient is nonzero, then flat jets and the vacuum equation suffice at and beyond the edges. The physical scalar and potential divide by $\sqrt{8\pi G_N}$ and $8\pi G_N$. This is an engineered classical **residual** on these cuts, not a quantized conformal species, a unique continuation or a dynamical construction from independent initial data. A boost orthogonal to the scalar gradient suppresses dust and exposes the negative trace-reversed potential.

| Tensor tested separately, on indicated domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G,T^Q$ on the three small witnesses, their indicated natural extensions and the negative Euler endpoint | fail | fail | fail | fail |
| Exponential $X$ on the admissible cuts; reconstructed scalar alone; small mirror and modified two-null $X$ on their cuts | yes | yes | yes | fail |
| Reconstructed dust; endpoint $X$; zero compensator | yes | yes | yes | yes |
| $X$ on each of the three full continuations | fail | fail | fail | fail |
| §7.5 $T_q,\mathcal T_q$, nonzero compensator separately on the tested lenses | fail | fail | fail | fail |
| Positive Euler resonant IV point: $X$ | yes | yes | both gaps required | screen sum test |
| Same point: $G,T^Q$ | fail | fail | fail | fail |
| One historical box, $X$, **my §6 extension only** | yes | yes | yes | fail |
| Other [16] proposals, $X$ | claimed, unchecked | unknown | unknown | unknown |
| Independent quantum stresses, unconstructed material continuations | unknown | unknown | unknown | unknown |

Negative $G_{kk}$ somewhere forces $T^Q_{kk}\le G_{kk}<0$ there under residual NEC, inherited by any extension containing that point. This compares contractions, not norms. NEC failure excludes WEC and SEC by continuity, DEC via WEC. For a nonzero split ratio the linear left-tail tests on the crest change sign with null slope; for zero ratio the sum integral suffices. A positive assigned average is not a global energy condition. The mirror's completed square need not be a scalar gradient; the modified two-null square decomposition is algebraic. For [16] outside the recovered box the $G,T^Q$ failure statement is conditional on negative total and residual NEC.

## 3. Causal domain and derivative tests

**R11v6C1 resolved.** [Lines 541–545](small-curvature.md#L541-L545) now say containment, not equality. The graph conormal inequalities orient both signed gaps monotonically. Bounded signed clock tails separately bound $s$ and the log ratio; a positive initial or final gap and Cartesian causal speeds give interior limits. The ambient segment touching a missing graph has noncompact preimage: proper open image, not a proper map. Finite vertical affine intervals and timelike crossings make the chart incomplete. Constant $u$ is forced on an entire flat line by bounded $u$; nullity fixes $x,y$, and tail limits force $u=0,x<\log2$. There are two free labels, a three-dimensional union. The dimensionless central width $.0112146$ is not length. Maximizing $e^{-z}z^2(z-1)^2$ gives the graph-factor ceiling $8.70491\ldots$; above it a timelike boundary point gives noncompact diamonds, not just a defective clock.

At the optima, continuity from the axis and openness force $x<X_c(s)$ in support. For linked endpoints a convex interpolation of spatial paths at common flat time stays causal; the parameters staying inside are open by compactness of the path and closed by compactness of the intrinsic diamond. This forces both cost bounds on the connected fibre. Removing the two causal shadows of the closed forbidden set attains them: at the centre the stationary equation gives $z_c^2\simeq.1563163$, width $1.951676\ldots$. This is a different globally hyperbolic (GH) cut, not a new certified clock.

**R11v7P1 · scope warning with a countertest.** Do not extend the transported bounds to this last, sharp-width cut. On its axis component let $0<s<1$, $u=-1/8$, $y=0$, $x=X_c(s)-\log2=s^2/(1-s^2)$. No past source at $u=0$ can reach this event. To reach a later source at $s'>s$ needs transverse distance at least $\log2$, but $2(s'-s)/8<1/4<(\log2)^2$. Moving horizontally back to $x=0$ and then to $u=0$ stays inside by the same inequalities, so this is the right component. Here $F=\varepsilon/e$ is fixed and positive, $C>0$. As $s\uparrow1$, $mR_{\hat t\hat t}=U[J-2(C((\log f)')^2+AL)]\to-\infty$ since the fourth-order pole beats the third. Even $\sqrt m\,e_{\hat t}r=\sqrt U(\log f)'Dr$ diverges in magnitude. These are different starting events, already at zero initial rapidity. Decreasing amplitude on this **fixed** cut does not repair uniformity. [§7.4](small-curvature.md#L651-L663) correctly names just original and tilted cuts for that estimate; keep the distinction explicit in summaries.

**R11v6E2.** On the tilted cut the label determinant is $r_c$, $-r_c\,dv=du-v\,dx+v^2ds/2\ge0$, and inversion in the three projected coordinates reflects across a spacelike normal up to positive scale. The three monotone clock terms exclude escape in slope, a projected null limit or infinity; the projected origin is spacelike separated. The positive linear clock slope along each fibre covers all times. A whole flat line must have zero $y$ slope by the negative quadratic coefficient of $Q_c$, then zero linear coefficient and the stated central label. A vertical loses at least one end. The fibres are achronal by flat separation and complete by the tails. They fill an open set, not open null data. For any GH cut of this **same** pulse with global residual NEC, intersection links the lines in both orders. The diamond argument forces the open wedges between supporting planes. The whole $C=0$ curtain is forbidden: at each fixed interior $s$, $P(1+\omega(\log f)')^2+QL\omega^2\to P<0$ since the crest cubic decreases from $-1$ on $[1,2]$. Free $y$ and diverging $x$ on this curtain force both slopes equal. A vertical intersection forces a half-region on either side, one hitting the curtain. No causal convexity of arbitrary unlinked endpoints is assumed.

**Extensions.** All these cuts extend smoothly and lose both null and timelike completeness. In the full exponential metric the null affine conversion is at least one in normalized units. On finite timelike intervals $e^{2w}\dot s$ is nonzero constant and $x_{ss}\le0$ bounds $x$ above, so the remaining momenta and normalization bound velocities. Timelike completeness precludes a connected same-dimensional smooth extension by short two-orientation timelike chains. Residual NEC nevertheless fails at the curtain. The redesigned-tail obstruction uses a connected match with negative initial transverse pressure and both translations: $v_\perp$ cannot first vanish with positive derivative, and $d(1/q_\perp)/dl_\perp\le-Y_{\min}<0$. This bounds a transverse distance, not a null affine length; the spacelike geodesic argument needs the product domain. No general small-cap inextendibility theorem follows.

**Relative versus absolute.** On the surviving left tails $r\sim-6F$ and $Dr/r,D^2r/r\to1$. Both invariant ratios and both transverse frame ratios approach one at every positive amplitude. Stretching the fixed exponential leaves a linear null residual of either sign unless its rate is unchanged. The constant-$u$ exit sequence is null; $u=(s-1)/2$ is timelike. At a smooth timelike exit $1-s\sim\dot s_*(\tau_*-\tau)$, giving $(\tau_*-\tau)^2d\log|R|/d\tau\to-1/(2\dot s_*)$ even for local free fall. This is not a detector prediction. Increasing species does not improve the ratios. The negative-box trace mode has mass squared $+1/m$; vacuum order reduction about lower-order general relativity loses the mode. Small pulse amplitude is not that expansion, and an independently leading curvature-square action would change the reduction.

On the graphs the active Cartesian time span is bounded. On the tilted cut $x\le11/16-8|u|$ during support, so integrating $e^x(ds/2+du)$ costs at most $e^{5/8}+e^{11/16}/4$ even for vertical pieces. Hence integrated connection norm $O(\varepsilon)$ and bounded initial rapidity control parallel transport and its inverse. Each fixed finite set of curvature jets has absolute component bounds $O(\varepsilon)m^{-1-j/2}$ there, with quadratic onset for the residual. The fixed mirror and fixed dilated two-null cuts also have bounded active span and bounded coefficient jets; constants can explode as their aperture shrinks. This supports **simultaneous absolute** control there, not arbitrary boosts or orders, not a negative margin independent of amplitude, and not slow relative variation.

## 4. Split, tilt and integer decision

$G_{kk}\,d\lambda=2e^{-w}(e^{-w})''ds$ gives $I=-2\int U(w')^2ds<0$. Flat tails also kill the integrated affine Hessian. With the positive $U(w')^2$ weight, $\mathcal K$ is the mean of $r-Dr/A=6U(DB/A-B-3A^2)$. Thus the assigned ratio is $1+(1+q)\mathcal K/3$, **not** identically $3+2q$. In the field-only calculation differentiation of $U^2AB$, not $UAB$, is required. At $|r|\le1$ a first crossing of $B=1/3$ is impossible; the combined field kernel divided by $2dU$ at $q/d=-9/31$ exceeds $22/31+1-146/93=13/93$. The alternative list only strengthens this. Thus the field average stays negative on both families of tested lines.

At $d=7$ the sum can be positive with $\mathcal F_q\ge1$. At $31/6$ the next term is $+(35/6)\mu^3\int f(f')^2$, not a zero integral. Just below, at $d=31/6-10^{-4},\varepsilon=.0008$, $\mathcal F>.99879$, $\min\mathcal F_q=1$, $\sqrt m/\ell_{\rm P}\simeq.10301\sqrt{N_v}$. The kernel derivative exceeds 2.5 and the covariance term is nonnegative by ordering. The two scaled means straddle the required excess using $\langle f\rangle>.109$, so the offset zero is unique. The numerical location $x\simeq-1.838$ is not its proof. The split shifts at line amplitudes $10^{-5},.0008$ are about $-2.68\,10^{-5},+1.53\,10^{-4}$ from $-1-q-3/\mathcal K$. Compensating the switch to $+12$ gives $q=6d/31>0$, removing the sum zero on the entire sheet with $\mathcal F_q>1-2(.00362)/3$. Arbitrarily shrinking the mixed-sign cap in this construction varies the net law.

**R11v6P1 / E4 resolved for the stated pair.** At central $x=-1.84$ the two $u$ values are $0,-.2808$, so an ambient translation aligning them does not preserve the cut. The log slope changes by $v$ but its derivative does not. My independent periodic interval calculation below gives the following enclosures (outward shortened):

| $v$ | $10^{15}\mathcal A_v$ | $10^8\mathcal L_v$ | $10^8\delta q$ at zero |
|---|---|---|---|
| 0 | $[-3.765726135,-3.765726134]$ | $[-5.289984823,-5.289984822]$ | $[-7.118595349,-7.118595346]$ |
| .12 | $[3.745929793,3.745929794]$ | $[-5.259582024,-5.259582023]$ | $[7.122105475,7.122105478]$ |

Both slopes are strictly negative. The pair disagrees only **between** roots. The action changes per original vector are about $-2.5044\,10^{-12},+2.5057\,10^{-12}$ from $62\delta q/(34560\pi^2d)$. This is a reassignment, not measurement precision or a count of zeros as tilt varies. In [38](../../logs/20261230T130002Z.md#L172-L186) the half-action convention doubles this coefficient. For one vector replaced with $k_D=0,\ldots,5$ Dirac and $62-11k_D$ scalars the increase is $80-5k_D$ box units. Compensate by adding $(80-5k_D)/(34560\pi^2)$ in v7 action units. Solving the strict positive-tilt inequality gives least initial vector counts **93603467, 87753251, 81903034, 76052817, 70202601, 64352384**; even the closest threshold is more than .087 from an integer. The unchanged law refers to each replacement, not to comparisons across initial counts. This is not a species validity limit or a change of scheme for identical fields. As an extra check, replacing $n\ge2$ original vectors only with those two spins costs at least $(80-310/11)n>55$ units: the least one-vector increment cannot be undercut this way.

## 5. Remaining sectors and the exceptional zero

**Mirror and pure box.** The analytic exponential boundary $d=3/4$ needs simultaneously $\tau_3\ge5/24$ and $\tau_3\le11/96$; not an exclusion of other profiles. For the mirror the narrow angular guard makes $9\cos(2\theta_m)-3$ positive and the transverse pressure begins at $-3(\varepsilon f)^2$. Completing the positive semidefinite block modulo the metric gives DEC and a dust-suppressing boost disproves SEC. The exported cutoff uses $1-q_\pm\cosh x$ with plateau $1/2$; [25, lines 64–75](../anec/round2/mirror.md#L64-L75) uses $1-2q_\pm\cosh x$. Changing only the plateau doubles the intended ceiling in $\cosh x$. The mirror cut is incomplete, with complete sheet $u=0,\cosh x<2$. Its full bounded periodic continuation retains achronality, null and timelike completeness and the same inextendibility argument, but loses residual NEC at angle $\pi/2$. At the crest the edge limit of the signed box ratio is $-1$, despite $\mathcal F\ge1-c/3$. Negative Euler coefficient does not follow from the free-field list. At $b=0,c<3$ the positive divisor $\mathcal F$ and a dilating squared cutoff give a logarithmic square minus a derivative cost tending to zero. Total integrability suffices, without GH; there is no division through a zero.

**Modified two-null family.** I obtain the full linear operator $2(\eta\Box_\eta-\partial^2)(1+\hat a\Box_\eta)$: the $u$ cross derivative cancels the extra transverse mode. For $w=\varepsilon v_J+\varepsilon^2z_J$ the quadratic scalar coefficient is $-6(\Box_\eta z_J+dv_J\cdot dv_J+2\hat a v_J^2)$. Keeping the $yy$ trace terms gives the second row at [866–876](small-curvature.md#L866-L876), using $\Box_\eta(dv_J\cdot dv_J)=2W_v-2\hat a\,dv_J\cdot dv_J$. Subtracting the metric **adds** the $yy$ component to $su$. The frozen-axis $C_x$ derivative cancels in the actual $xx$ entry and raises the gap by $J_J$, not $2J_J$. This is at divided zero amplitude only. Recompute the radius after increasing $C_x$. The deformed jets remain $y$ independent: the Hessian correction has at most three products, since $xx$ cancels one and $su$ cancels both mixed products. The resulting component costs $2448e^2,4160e^2$ for $H^{(1)}/6,H^{(3)}$ fit the stated majorant. Two box moves consume half the error and the higher orders half. The positive square matrix and potential inequality give causal flux and negative trace reversal on the stated observer. The normalizing boost is frozen **before** forming jets. Dilation fits $x$ to the cut; the reciprocal boost alone cannot narrow $x$.

At $a=b=N_s u_{\rm P}>0$, $K_J=-3$, $C_u=10027.25$, the initial gap is at least $-10052$ so $C_x=10065$ works. With $B_*=10^{17}$, $\rho_J=2.5\,10^{-18}$, $\tau_J>10^{-6}$, $M_*<50000$, the sufficient width and jet ceilings exceed $3.12\,10^{-47},7.81\,10^{-65}$. Thus $X_0=10^{-47},\varepsilon=10^{-65}$ fit; $\mathcal F>1-1.28\,10^{-46}$, $\mathcal F_q=1$. These are not extrema. The pre-boost $s=-1/2$ event gives $f'''\simeq2.31416$ and the normalized incident sample in the abstract; the quadratic remainder is negligible even at the quoted $10^{18}$ derivative bound. The incoming scale $\delta_J\sqrt m$ first reaches a Planck length around $1.96\,10^{97}$ scalars. The trace mode now has mass squared $-1/m$, not a massive quantum species. At the pulse edge $m\Box_gR/R\to-1/\hat a$. Fixed-order absolute bounds at smaller amplitudes on the same cut do not remove this relative failure.

**R11v6P2, E1 and E3 pass.** Before the boost on $u=x=y=0$, $r_x=r_y=0$ by symmetry. On $|s|\le1/4$ the ordinary jets through order three cost at most eight times their frozen bounds. Products of jets below $10^{-47}$, and coefficients of the quadratic correction below $10^{-111}$ after the amplitude factors, leave error below $10^{-88}$ in $6\varepsilon(f',f'',3f/2)$ for $(r,r_s,r_u)$. Here $f>.34$, $f''<-.65$ and the two endpoint derivatives have opposite signs of magnitude above .16. Hence at this finite amplitude a simple interior zero has $-2U r_s r_u>0$; test the **undivided** inequality. For fixed parameters the implicit zero has $r_s\sim-12\hat a\theta$ and $r_u=-3\hat a K_J\theta+O(\theta^2)$, so either nonzero sign of $K_J$ fails by absolute value.

At $K_J=0$ use $C_u=32$. Differentiating the box before restriction gives $-2\theta^2(p_J^*)'$ in its $u$ derivative. Including the gradient terms gives
$$
 (\mathcal B_J)_u=-2\theta^2[(p_J^*)'+4\theta^2(p_J^*)''(p_J^*)'+w_s p_J^*].
$$
At the root the exponential derivative drops out. With $F_J=1-s^2-s^4/2+O(s^6)$ there is **no** quartic in $p_J^*$. I find $s_*/\theta\to(\hat a C_x+512)/2$ and $r_u/\theta^3\to768(\hat a C_x+513)$. At $\hat a=-1,C_x=513$ the cubic coefficient in $\mathcal B_J/\theta$ on $s=-\theta/2+b_3\theta^3$ is $-2b_3+1/4-513/2+512$. Thus $b_3=127.875$ and the three terms of the bracket above contribute $4C_ub_3,-32C_u^2,-C_u(21/2+1026)$ at cubic order. Their sum times twelve is $-594816$. This is the fifth coefficient of $r_u$, giving a **spacelike** gradient at equality. At negative $\hat a$ the nearby zero is timelike below 513 and spacelike above for fixed choices and sufficiently small amplitudes; at positive $\hat a$ it is spacelike.

**[Line 992](small-curvature.md#L992), independent tuning attack.** In fact a local tuning exists: along the analytic root, $r_u/\theta^3$ is even and analytic in $\theta$ near $(0,513)$ for $\hat a=-1$, with $C_x$ derivative $-768$. The implicit function theorem therefore gives $C_x=513-774.5\theta^2+O(\theta^4)$ killing $r_u$ there. This stays well above the sufficient gap threshold and the jet bounds can be taken uniformly on a small compact parameter interval. It does **not** rescue the inequality. Put $\xi=\theta C_x$; the recipe implies $|\xi|\le\theta^{2/3}/256^{1/3}$. The $C_x$ terms in $w$ occur as $\theta\xi$, in $\mathcal B_J/\theta$ as $\xi$. In $r_u/\theta^2$ the extra exponential derivative contributes a smooth multiple of $\mathcal B_J$ because $w_u/\theta^2=2\hat a(p_J^*)'$. Thus the two extended functions in v7 have $s$ derivatives $-12\hat a,48C_u$ at the origin. At the tuned zero $( -2U r_s r_u)_s=-2U r_s r_{su}\ne0$, but $(r^2)_s=0$. No finite bound on a neighborhood follows from making the numerator vanish once. This is not a uniform causal-type expansion.

**R11v6E5.** In the full continuation, off the crest $0<s<1$, the cubic in $C_b$ produces the fifth coefficient $2(3\hat a-\hat b)D_b'D_b^3$ in the scaled $uu$ residual. At resonance the affine Wronskian is constant and the remaining slope $-6\hat aD_b'D_b$ is nonzero. At the crest $D_b'=0$. Substitution of $w_{su}=-8\hat a D_b$ and $[u^2]w_{ss}=-2D_b$ gives ratio $64-2/(C_u\theta^2)<0$ for the $ss$ to $uu$ quartics off resonance. On resonance $4\hat aD_b w_{su}=-32D_b^2$ and the Wronskian contributes $-3K_J^2\theta^2/2-6\hat a C_u C_x\theta^4$. The negative quadratic dominates by the final radius and $K_J=-5\hat a/3$. Thus both crest tails lose NEC, not necessarily in $uu$. Gaussian decay gives finite vertical affine length with divergent scalar. The timelike slope comparison bounds remaining displacement by $p_b^*(u_0)/(2\sigma_b u_0)<1/4$ and gives finite proper time. The full chart stays GH and the axis achronal. No regular $C^2$ endpoints there, not a proof of global maximality. The cut itself has the scaled complete sheet only and is smoothly extendible.

**Euler axis.** At $a=0$ the literal $m$ tests impose nothing; the normalized frame is undefined. Use $|b|$ with undivided tests and a regular frame including at zeros. For $b>0,c<1/2$ the real gap factors exceed or equal $1-2c$; a complex plane can pass NEC only at resonance with real part $\le2c-3/2<-c$. Collision is excluded, so a wholly real-spectrum point matters. In IV, gaps $3.133,1.513$ at $(.27,-.27,.01)$ straddle $2\rho_E=1.6458$: reject the older individual-gap explanation. DEC requires both; SEC instead uses $3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2$, positive through $(3-\sqrt3)/2$ but $-.0206$ at $(.64,.64,.01)$. No everywhere-IV spacetime follows. For $b<0$ a bad gap requires $4c\ge3+2h_E$, WEC also $u_E\ge6$, DEC $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$. With no bad gap, reversed II dust would require $i+j\le t_E-3/2$, hence under WEC $-i-j\ge6$. Equality for NEC/WEC uses the open violation set and Codazzi forcing the constant-eigenvalue timelike field parallel, not an isolated jet. When convergence transfers, the positive concave conformal factor on a whole affine line must be constant.

At $b<0,c=3$ the endpoint has $R=-12/|b|$, $\mathcal F=1$ and passes the stronger **scalar** derivative tests, not a small-cap example or control of all curvature jets. The mixed polynomial derivative $-1$ at $-3$ flips the dust and $-4\int_{-1}^1(1-s^2)ds=-16/3$. The shifted radial equation's negative fifth power bounds radius above when $p_{Ev}\ne0$ and bounds its logarithmic speed; when zero the latter is bounded by $\sqrt{\epsilon_E}$. All affine geodesics continue on finite intervals, including spacelike ones. Null chains exclude a proper connected same-dimensional $C^2$ extension; flat separation gives achronality. A GH recut retaining a changing-$s$ chord is obstructed by the timelike boundary and linked diamond, not by finite affine length. Large-cap GH existence is not settled.

## 6. Separate journal-only tests — not v7, not either formal root

[Lines 1–74 including final LF](../../logs/20261231T030002Z.md#L1-L74), SHA-256 **91ecc7167cda49afb9b53fd95d24f461745361126073544c2001537f30439096**, independently computed. I distinguish the modified profile from [16, §§3.1–3.4](../anec/round2/smallrest.md#L52-L117).

**A02e.14d — passes with the central active axis and openness.** At $x=0$ the flat box on the quadratic correction is $q_J^*-4\hat a(p_J^*)''-2u(p_J^*)'$ after normalization. The $u^3$ coefficient of $\mathcal B_J$ is $-\theta^4(p_J^*)'p_J^*$, nonzero away from $s=0$; there the $u^2$ coefficient is $16\hat a\theta^4 C_u^2$. There is no fixed-$s$ root for an open $u$ interval. The linear term dominates at opposite edges for each fixed finite parameter choice. Compactness of the intervening axis segment gives a common small rectangle, not a global aperture assumption. Interior analyticity and fixed opposite endpoint signs exclude infinite multiplicity. Select the smallest odd order $n$ on the rectangle. Near that root the $n$th derivative keeps its sign, so the persistent sign change forces order exactly $n$ and a unique nearby root of the $(n-1)$st derivative. Thus the smooth graph $s=h(u)$ exists on an interval. In $r=(s-h)^n H$ with $H\ne0$, the leading product coefficient of $r_s r_u$ is $-n^2 h'H^2$. A finite multiple of $r^2$ would force $h'=0$ throughout, impossible. This does not require DEC or a uniform small-parameter estimate.

**A02e.14e — passes for the recipe.** For $K_J\ne0$ only $-4b_1^3b_3$ occurs at seventh bump order. For $K_J=0$, $b_2$ starts at fourth order; at tenth order $-4b_1^3b_3$ gives $128C_u$ and $-27b_0^2b_3^2$ gives $-27$ after division by $\theta^{10}((p_J^*)')^2(p_J^*)^2(F_J')^2$. Higher powers beat polynomial losses. The discriminant is not identically zero for $C_u\ne27/128$. On a compact interior interval its exceptional $s$ values and the degree drop at zero eliminate only finitely many $u$ values. On an open remaining interval every root has $r_u\ne0$, and differentiation along the odd-root graph forces $n=1$. Hence a non-null gradient occurs at a zero, not necessarily the tracked central zero or a specified causal type. At the exceptional coefficient retain .14d without inferring .14e from this expansion.

**A02e.15–15a — supports the stated replacement estimate.** For the historical case $\hat a=-1,\hat b=-1/2,K_J=6,C_u=3000,C_x=1$ use the old quadratic profile with $6ff''-7(f')^2/2-f^2$. It is not the modern choice $K_J=5$ for those coefficients. Linear cancellation still holds. I recovered the full quadratic matrix by polarization (Appendix), then the three exact Bernstein minima in the journal and the four jet inequalities. In the small box $|U_J|,|x|\le d_h=5\,10^{-8}$, the transverse derivative rule for $\cosh x-3x\sinh x$ gives frozen entries through third order bounded by 22 and deviations at most $80d_h$. The nonmetric products have coefficient sum at most $10+2+12+6=30$ after contractions. The largest extra change in $-2\Phi_{ij}$ is $24000d_h$ in $su$ (the $ss$ cost is quadratic). Thus entries of $M_0$ change by less than $130000d_h$ and the three-row norm by at most .0195. With $B_h=10^{17},\rho_h=1/(4B_h),M_h=40+4600e^2$, the coefficient budget $128(6+7/2+1+3+6.5\cdot3000)958313664<B_h$ accommodates the historical quadratic jet. On the complex circle all entries fit the same component estimate. At $t_J\le\rho_h^3/(400M_h)$ the **full divided tensor** differs from its quadratic value by at most .005 per entry. This is sufficient for the null margin, not a check of the historical third-derivative constant, general Lipschitz sums, or all proposals.

**R11v7P2 · additional analytical candidate for that historical box only.** Retaining the metric part appears to settle more than the journal's null test. Put $h_4=(1-s^2)^4$, $j_1=-2s$, $j_2=6s^4-2$. In the frozen frame $Z_0=M_0+T_0\eta$. From the $yy$ row, $T_0=-2h_4-125j_1^2+18j_2$ on axis. In particular
$$
 (M_0)_{su}-T_0-(M_0)_{xx}/2=h_4+82j_1^2\ge1.
$$
For the **actual** divided tensor $Z_h=X/t_J^2$ write $T_h=(Z_h)_{yy}$, choose $\lambda_0=.96$ and set
$$
 Y=Z_h+(\lambda_0-T_h)\eta,\qquad V_0=T_h-\lambda_0-\tfrac12\operatorname{tr}_\eta Z_h.
$$
Then $Z_h=Y-\tfrac12(\operatorname{tr}_\eta Y)\eta-V_0\eta$. The axis lower eigenvalue of $M_0+\eta$ is at least .1. Changing the shift costs .04 in norm; the full remainder in $Y$ costs at most $.02+.005$. Thus $Y\ge(.1-.04-.0195-.025)\,\mathrm{Id}>0$. On axis at quadratic order $V_0\ge.04$. To bound its change, $T_0$ is the frozen divided version of
$$
 2\Box_\eta\Phi+3\,dv_J\cdot dv_J+6v_J^2-3(\partial^2v_J)_{ij}(\partial^2v_J)^{ij}.
$$
The first term changes by at most $48000d_h$ from $-4u p_J'$; the rest by at most $(9+6+27)44\cdot80d_h$ using the same entry bounds. The representative costs another $1.5\cdot130000d_h$ in $su-xx/2$. Higher orders in $T_h-\tfrac12\operatorname{tr}_\eta Z_h$ cost at most $.005+.01$. Therefore $V_0\ge.04-.009792-.00975-.015=.005458>0$. Each trace-adjusted covector square has causal energy flux, and so does $-V_0\eta$: **DEC**, not just NEC. No large $V_0$ relative to an observer is required for this implication.

For **SEC failure**, take $s^2=1/2$, $x=u=0$ and flat-unit timelike components $(6,1/12,0,0)$ in the frozen basis. At quadratic order trace reversal gives $36(1.375)+5910/144+148.125/2-259.125<-94$. The finite error is at most $.005[(6+1/12)^2+2]<.2$. Positive metric rescaling leaves the sign. At flat edges use zero stress. As a sufficient illustration, $\varepsilon=10^{-60}$ gives $t_J\le4e^{-2}\varepsilon<\rho_h^3/(400M_h)$; with the v7 dilation and boost using $X_0=d_h$, $|aR|<2\,10^{-41}$ and $|b\lambda_{\rm Ric}|<1.4\,10^{-41}$ from the frozen component bounds, $\mathcal F>1-7\,10^{-42}$. The odd axis term gives the negative Dirichlet integral, the scaled sheet survives, and $G,T^Q$ each fail all four tests. The box still fails relative control by .14d and the edge limit. This calculation does not supply matter equations, validate the original remainder, certify a larger box or apply to the other hand proposals. Seek separate checking before transferring the strengthening.

## 7. Application and primary texts

I opened the primary passages below, not only abstracts. Numbers and titles refer to the [v7 bibliography](small-curvature.md#references). Scanned Simon texts have imperfect equation extraction; I used the surrounding branch and constraint arguments, not uncertain OCR coefficients.

- [1, (1), Condition 1](small-curvature.md#L1179) prints strict positivity and requires self-consistency. [13, (83) and following, pp. 28–29](small-curvature.md#L1191) uses nonnegativity with absolute convergence. [4, (22) and following](small-curvature.md#L1182) needs the classical stress and a state expectation **on that geometry**. A negated universal in the local model is not by itself a negated semiclassical conjecture.
- [3, §III (28)–(35), (37)–(42), §V](small-curvature.md#L1181) gives the mixed conformal weight $-4$, covariant $-2$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ and matching Ricci convention for the real scalar. The derivative omitted in (33) is eliminated under integration. Their vacuum Gaussian is prescribed geometry: on $u=y=0$ after differentiation, the quartic coefficient in the polynomial multiplying the Gaussian after $1+a\Box_\eta$ is $4ab_0/r_0^2$. For nonzero coefficient a fixed transverse position gives opposite second null derivatives at their $v=0,r_0$, defeating the linear residual test at one event for small amplitude. Their result is not an all-direction residual construction.
- [17, Defs. 1.1–1.2, (1)–(3), Lemmas 2.1–2.4](small-curvature.md#L1195) treats orientation- and time-orientation-preserving conformal embeddings with GH image, $-\Box+R/6$, the advanced/retarded solutions, commutator and microlocal transport. On the causally convex graph cuts restrict the vacuum first. One inverse conformal factor per kernel argument and volume power four give test weight three, preserving positivity. Accepting the **full** transformation of [3] with zero initial stress then gives the positive scalar pair in that prescription. A trace alone cannot do this. The exponential scalar comparison still needs the finite change $-2b$ and a decision which source to test. The unshifted positive scalar example instead has only algebraic residual DEC. These are different systems. No independently checked subtraction for the proposed full setup, Maxwell state transformation, fluctuation estimate, stability or omitted-term bound follows here.
- [9, (2.2) n. 2, (2.3)–(2.11)](small-curvature.md#L1187) uses positive signature and positive sphere curvature, minus the Euler density, real scalars and Dirac counts, and reports the two vector lists. Convert the box coefficient by $8\pi\ell_{\rm P}^2$, Euler magnitude by $16\pi\ell_{\rm P}^2$. Equations (2.27)–(2.28) continue at a sphere equator to closed de Sitter, not through a graph boundary. [2, printed (2.8)–(2.9)](small-curvature.md#L1180) has the same printed derivative tensor and free local coefficients. [8, (12)–(15)](small-curvature.md#L1186) uses a trace variation yielding $+12\alpha$; that sign cannot simply be imported into v7's inverse-metric source variation.
- [2, §I.C, discussion of (1.10), (1.11)–(1.12), Table I p. 52](small-curvature.md#L1180) distinguishes restricted incoming data, order reduction, pure versus mixed orders, long wavelengths and transverse smearing; unsmeared negative entries in their table are not this exact model. [6, §II.A–C (3)–(5), Theorem 1](small-curvature.md#L1184) needs null convergence, a causally isolated tube obtained by transverse parallel transport, finite adapted transverse bounds through third order, and a free massless minimally coupled Hadamard field there. It rules out uniform negative convergence throughout that family. Here geometric convergence already fails. Varying slopes in an incoming flat region are not parallel transport of one tangent. Individual bounded tetrads do not give that tube.
- [5, (2.3), (3.1), Theorems 1–2](small-curvature.md#L1183) uses the original affine parameter and geometric convergence. The cut base is incomplete; the full exponential has only a lower bound on the exponent, compatible with Theorem 2 and failure of convergence. For a flat target the positive variable in (3.1) is the conformal factor of the physical metric relative to flat, giving physical-parameter concavity when convergence holds. [33, §2 (8), (11), (14)–(15)](small-curvature.md#L1211) already has the rolling flat null planes: substitute their coordinates $(r_c,-v,s/(2r_c))$ for $(x,u,v)$, obtaining $X=1/2-x,T+Z_{\rm flat}=s,T-Z_{\rm flat}=2u$. No priority for the coordinate transformation.
- [10, p. 3730 §§V–VI](small-curvature.md#L1188) distinguishes a quantum origin from imposing perturbative constraints. [14, p. 3314 discussion around (26)–(29)](small-curvature.md#L1192) removes extra flat-vacuum modes at retained order, not a general stability theorem. [15, p. 1958 (33)–(38)](small-curvature.md#L1193) shifts the closed vacuum cosmological constant, not a new de Sitter branch at zero constant. [11, §3.1 (3.6)–(3.11)](small-curvature.md#L1189) substitutes lower-order radiation equations through first order, dividing away from turns. [12, (3), (5)–(10)](small-curvature.md#L1190) uses the opposite fluid signature and FLRW effective focusing with positive derivative. Here moving $H^{(1)}$ left leaves $X-bH^{(3)}$, not $X$ alone.
- [30, §2.1 (2.9), (2.11), (2.16), (2.18)](small-curvature.md#L1208) gives two-upper-index forms, so lower one index before evaluating the Euler polynomial. [31, §4 (33)–(35)](small-curvature.md#L1209) allows the linear Siklos profile $-4r_E$ with $2\lambda_{\rm Siklos}^2=1$. This is a metric identification, not an extra cosmological source.
- **Unchecked:** [7](small-curvature.md#L1185) Brown–Cassidy and [18–20](small-curvature.md#L1196-L1198) Fischetti–Hartle–Hu and both Anderson articles returned 401 at APS and Harvest. [21](small-curvature.md#L1199) Starobinsky: publisher access blocked and alternate listing 403. Obtain readable originals, compare equations, states, finite terms, sign conventions and domains before any priority judgment. Bibliographic data are not that check.

## 8. Static formal boundary and revision order

I fetched the 18 public files at the [export pin in §8](small-curvature.md#L1103), ac594619384a5e967345031d24b2ecf6b5ba4809: HTTP 200 and identical SHA-256 to each local file. All seven input hashes per export agree with its receipt map and checksum file. The four Challenge/Main prefixes through line 260 with LF hash to 357e4f6174c61a2bac03230f3518c16fefac4bec4758a5049d3f8cd6c6eef922.

| Internal plain/paranoid accepted, exit 0 | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| [full 139/140](../proofs/anec-wgh-full/receipts.json) | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 | af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 |
| [mirror 374/376](../proofs/anec-wgh-mirror/receipts.json) | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b |

[Challenge](../proofs/anec-wgh-full/Challenge.lean) 19–64 fixes both local minus signs; 104–134 requires affine derivatives on the whole real axis, nowhere-zero null velocity and no compact absolutely continuous future timelike join. Lines 158–191, 199–221 require smooth Lorentzian congruence, timelike coordinate differential, one global conformal map without onto requirement, both conserved smooth symmetric tensors, all field components, all-null residual NEC and **total** integrability before sign. Lines 228–260 quantify only real generalized eigenpairs and both bounded-clock endpoint implications for locally absolutely continuous causal curves. The FRW auxiliaries do not constrain these roots. Lines 271–273 are a negated universal per triple and a statement stub, not the submitted proof. [Full Main 4509 onward](../proofs/anec-wgh-full/src/Main.lean#L4509) uses $a<0,b>3|a|/4$; [mirror Challenge](../proofs/anec-wgh-mirror/Challenge.lean#L271) and [mirror Main 4435 onward](../proofs/anec-wgh-mirror/src/Main.lean#L4435) use $a>0,b<-3a/2$, each for every $c>0$. Mirror Main 1131–1143, 2126–2134, 2622, 2952–2959 distinguish profile, guard, aperture and chart. Neither target is about arbitrary signs, DEC, a state, cuts beyond the witness, slow variation or tilt.

Both configurations select only MasterConjecture.wgh_full or MasterConjecture.wgh_mirror, enable nanoda and permit Classical.choice, Quot.sound and propext. Plain reports nanoda and lean-default; paranoid additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean v4.35.0. I compared all nine resolved revisions in [full](../proofs/anec-wgh-full/lake-manifest.json) and [mirror](../proofs/anec-wgh-mirror/lake-manifest.json): Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 matches Lake and export HEAD despite inputRev v4.35.0; other matching prefixes plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Preserve the warning and frozen inputs.

I checked public commit dates and raw hashes of both backfilled Challenge/Main pairs, six [historical manuscripts](small-curvature.md#L1105-L1113) and reports 10–11. Recorded December UTC order, revision/draft prefixes: 12th full finishes 04:21/04:27 → 05:42 09bb91e/07679616 (1–3) → 09:11 8c403a4 backfill → 19:14 fdf8f32/26d03a1e (intermediate); 13th mirror finishes 05:59/06:07 → 07:27 e867c76 backfill → 19:54 ac59461 export; 28th 10:24 1fa871d/e71d079a (4–5); 29th 01:27 b61cee2/9ec42c65 (6–7), 21:25 b379879/ba5c5f3b (8–9); 30th 12:26 1520b90/4b04cd0f (10–11); then the review copy identified above. No public v7 publication inferred. Unsigned receipts and matching sidecars do not recover pre-export order, actual historical packages, binary identities, caches, raw logs or failed attempts. Historical environments **internal-only, not replayable** from these records. Require [independent isolated clean replay](../proofs.md#what-the-archive-establishes) of both targets in both modes with observed pins, checker identities, exits and warnings. I did not run Lean, builds, comparator or evidence scripts.

## 9. Individual dispositions and verdict

Here v-prefixes denote R11. A pass is limited to the specified claim on the marker digest. It does not close other papers' requests.

| Item | Disposition |
|---|---|
| R1 / R11c / v3P5 / S10.4 | Static inputs and definition map checked §8. Replay and historical provenance open. |
| R2 / R11a / S02.6 / S10b / S10.6 | Dictionary, counterterm, abstract regimes, physical units and floors pass §§2, 4–5. |
| R3 / S02.2 / S10.1 | Relative failure on all small families, distinct absolute result. Unrestricted joint question open. New scope warning v7P1, §3. |
| R4 / R11b / S02a / S02.1, .4 | Proper open image, width, sheet, continuation failures and scoped impossibility checked §§3, 5. No general inextendible small example. |
| R5 / A02-P1 / S01d / S01.2 / S10d / S10.7 | Residual versus actual scalar and dust; tests §2, separate old-box candidate §6. No state inference. |
| R6 | No hemisphere; decline transfer. |
| R7 / S08d / S08.3 / S10a / S10.2 | Retain as technical support for the non-FRW comparison. Dropping homogeneity differs from changing flat FRW spatial curvature. |
| R8 / S12c | Open: human QFT-on-curved-spacetime specialist required on state, subtraction, source dynamics, fluctuations, physical regime and prior art. |
| R9 / S10c / S10.3, .10 | Mathematical physics, not propulsion, stationary-wall evidence or validation of a discovery pipeline. |
| S02b / S02.3 / S11b.1–3 | Geometric mass, reduction of order, Jordan focusing and closed continuation distinguished §§3, 5, 7. |
| S02c / S02.5 / A02-N1 / R24v4D1 | Fixed family and affine normalization only. Samples are not maxima. |
| S02d / S02d.1 / R11-S02d.1 / S02.7 | Analytic threshold, mirror, all nonzero pairs and axes distinguished. Everywhere IV and large-cap GH questions remain. |
| v3C1 / R24v3E2, E6 | Chain rule requires the second differential term and jet containment. Old general boxes unchecked; §6 concerns one example. |
| v3C2 / v3E1 / R24v4E1 | Finite mean versus limit, field sign, equality cubic and unique offset pass §4. |
| v3C3 / S10e / S10.8 / S08e / S08.8 | Indexed notation, nonzero normalization, clocks and numbered references adequate. |
| v3C4 / S12b | [§8.1](small-curvature.md#L1119-L1176) specifies CPython 3.12.3, SymPy 1.14.0 and assertions. It reconstructs the two-translation tensor and transverse divergence, not general conservation or the two-null family. Separate quadratic reproduction below; clean replication still distinct. |
| v3P1 / P2 / P3 | State versus split, observer sample versus norm, mirror DEC versus SEC pass respectively. |
| v3P4 / S11a / S11a.1 / S10.9 | Numbering checked; five originals unchecked §7. No priority finding. |
| v3P6 | Connected matched tail, product-only spacelike argument and local failure scope retained. |
| v4C1 / v4P1 | Timelike crossing, incident normalization and mirror scale pass. |
| v4C2 / v4E1 / R24v4E3 | Final transverse coefficient precedes jet bounds. Full-component estimate passes independently of old sums. |
| v4C3 / v4P2 / v4P3 | Aperture factor, compensated switch, resonant escape and non-maximality qualifications checked §§4–5. |
| v4E2 / R24v5E1 | Euler transfer and chord obstruction conditional as stated. |
| v5C1 / v5P3 | Zero coefficient, undivided tests and regular alternative distinguished. |
| v5C2 / C3 | Hessian count, divided derivative, negative-box theorem and graph-specific sheet pass. |
| v5P1 / P2 | Offset shifts, unshifted scalar, opposite mass sign and incident countertest pass. |
| v5E1 / E2 / E3 / E4 | Width and tilt clock pass; corrected gap and pressure test retained; endpoint complete but not GH; opposite incident signs at different events. |
| v6C1 | Resolved by explicit containment, not set equality. |
| v6P1 / E4 | Both continuous and discrete comparisons pass §4 and Appendix. |
| v6P2 / E1 / E3 | Finite scalar zero, both $K_J$ cases, fifth coefficient and tuning-resistant line 992 pass §5. |
| v6E2 / R24v6M1, P1, E1, E3–4 | One complete direction and bounded initial-frame transport supported only on their stated domains. No sibling revision approval. |
| v6E5 | Off-crest sign, resonant constant and both quartics pass §5. |
| S12a / S10.5 | Physics lane only, independent calculation attached. Require same-digest independent correctness review. |
| A02e.14d–e / .15–15a | Separate excerpt supported §6. New v7P2 strength requires independent assessment; do not attribute it to v7 or the journal. |

**HOLD.** I found no physical sign error overturning the scoped local-law result. The new qualifications do not turn it into an externally verified method or quantum counterexample. Preserve the independent replay, missing-source and human-review gates.

## Appendix. Independent runnable calculation

I ran the four blocks in isolated Bun 1.5.0 evaluation. Reproduce in order as standard input to **bun -**, with no imports, data files or network. The code is my own. No numerical or symbolic check is a Lean certificate.

1. Binary64 bisection and periodic summation: amplitude, sector infimum, dimensionless integral, incident Planck integral, Cartesian Planck sample per one species for each benchmark. Then boost scale, leading incident scalar example per species and count scale. No rounding enclosure claimed for this block.
2. For tilt I used **periodic trapezoids**, not the manuscript panel rule. Write $E=\mathscr H-1=U-1+U(6\gamma F/(1+2\gamma F)-B-3A^2)$, $e_d=18/310000$. The positive weight $-\mathcal W_v$ multiplies $(1-e_d)E-e_d$ for the sum, $2(1+E)$ for minus the slope. On the complex radius $(1-|s|)/2$ the half-pole real part bound gives $|F|\le.001\exp[-1/(3(1-|s|))]$, $|A|\le1.002|F|$, $|U|\le1.01$, $|\mathscr H|\le1.04$, $|v+(\log f)'|\le9/(1-|s|)^2$ using the rational log slope. Thus each integrand costs at most $.001 y^4 e^{-2y/3}$ with $y=(1-|s|)^{-1}$. Cauchy and maximizing at $y=30$ give sixteenth derivative bound $16!\cdot.001\cdot2^{16}(30/e)^{20}$. Flat endpoints permit sixteen integrations by parts. On a period of two only nonzero multiples of $N$ survive as errors, so multiply that bound by $4\zeta(16)/(\pi N)^{16}$. At $N=8192$ even $\zeta(16)<2,\pi>3,e>2.7$ give less than $10^{-33}$, added to both integrals. Integer endpoints have unit $2^{-216}$. For $z\ge160$, $e^{-z}<2^{-216}$; otherwise $z/1024<1/4$, the even alternating polynomial overestimates by at most $4^{-41}/41!<2^{-216}$, then square ten times. Output: slope numerator over 25, sum and slope intervals scaled by $10^{30}$, zeroing shift by $10^{17}$, then replacement index and threshold interval scaled by $10^5$.
3. Historical full tensor: ordinary axis derivatives of $f$ through fourth order treated as independent. Test five basis jets and ten pair sums, spanning all homogeneous quadratic coefficients by polarization. For the linear mode use $\Box_\eta v_J=v_J$; the quadratic correction contributes $2(\eta\Box_\eta-\partial^2)\Phi$ by the exact polynomial box identity. Build the second scalar Hessian, first Ricci tensor and both full curvature corrections before comparing the 16 entries. All operations here are exact small integers or dyadic halves. This checks the metric term rather than assuming a representative determines DEC.
4. Historical Bernstein bounds use integer power substitution on 64 panels and exact degree-specific weights. The jet booleans check $2^i$ through order four. Next rows are minima and denominators for the two block tests and transverse test. Last decimals evaluate the conservative matrix, potential and SEC estimates, not sampled global extrema.

```javascript
{
const {exp,PI,max,sqrt,acosh}=Math;
const report=(...p)=>console.log(p.map(v=>v.toPrecision(10)).join(' '));
for(const [d,h] of [[1,360*PI],[31/9,20*PI]]){
 const g=1/8+d/6;
 function point(F){let A=F+2*g*F*F,B=2*A-F,U=exp(-F-A),r=-6*U*(B+A*A);
 return {A,B,U,r,lim:max(-r,3*d*B*U,d*U*(B+2*A*A))}}
 let lo=0,hi=.002;
 for(let i=0;i<55;i++){let x=(lo+hi)/2;if(point(x).lim>.01)hi=x;else lo=x}
 const eps=lo*exp(1)/2,n=8192;let I=0;
 for(let i=1;i<n;i++){let s=i/n,y=1/(1-s*s),{A,U}=point(eps*exp(-y));I-=4*U*(2*s*y*y*A)**2/n}
 const {U,A,B}=point(1.9*eps*exp(-1/.19));
 report(eps,1+point(lo).r/3,I,2*sqrt(h)*I,h*U*(B+2*A*A-2*((B-A*A)*(1.8/.19**2)**2-A*6.86/.19**3)));
}
const delta=1e-47/acosh(2),f3=exp(-4/3)*25/16*(16/9)**3;
report(delta,-8*360*PI*1e-65*f3/delta**2,360*PI/delta**2);
}
{
const N=8192n, B=1n<<216n, z=(a,b=1n)=>{let n=a*B;return [n/b-(n%b<0n?1n:0n),n/b+(n%b>0n?1n:0n)]};
const add=([l,h],[a,b])=>[l+a,h+b], neg=([l,h])=>[-h,-l];
const pos=([l,h])=>{if(l<=0n)throw Error('denominator');return [B*B/h,B*B/l+1n]};
const prod=(...xs)=>xs.reduce(([l,h],[a,b])=>{let q=[l*a,l*b,h*a,h*b];return [q.reduce((x,y)=>x<y?x:y)>>216n,-((-q.reduce((x,y)=>x>y?x:y))>>216n)]});
const one=z(1n), twice=x=>add(x,x), sqr=x=>prod(x,x);
function decay(x){if(x[0]>=160n*B)return [0n,1n];if(x[0]<0n||x[1]>161n*B)throw Error('range');
 const u=prod(neg(x),z(1n,1024n));let y=one;
 for(let j=40n;j;j--)y=add(one,prod(u,y,z(1n,j)));
 y[0]--;for(let j=0;j<10;j++) y=sqr(y);return y}
const d=z(154997n,30000n),g=add(z(1n,8n),prod(d,z(1n,6n))),e=z(18n,310000n);
const fmt=([l,h],n)=>{let k=10n**BigInt(n);return [String((l*k)>>216n),String(-((-h*k)>>216n))].join(':')};
for(const a of [0n,3n]){
 const v=z(a,25n), c=z(2500n,625n+a*a);let P=z(0n),Q=z(0n);
 for(let j=1n;j<N;j++){
  let i=2n*j-N, h=N*N-i*i, slope=add(v,z(-2n*i*N**3n,h*h));
  let f=prod(z(1n,1250n),decay(add(z(N*N,h),z(46n*N-a*i,25n*N))));
  const k=prod(g,f),m=add(one,twice(k)),w=prod(f,m),t=prod(f,add(one,twice(twice(k))));
  const u=decay(twice(prod(f,add(one,k))));
  const E=add(add(u,neg(one)),prod(u,add(prod(z(6n),k,pos(m)),neg(add(t,prod(z(3n),sqr(w)))))));
  let weight=prod(c,u,sqr(prod(slope,w)));
  P=add(P,prod(weight,add(prod(add(one,neg(e)),E),neg(e))));Q=add(Q,twice(prod(weight,add(one,E))));
 }
 const pad=x=>add(prod(z(2n,N),x),[-B/10n**33n-1n,B/10n**33n+1n]);
 P=pad(P);Q=pad(Q);const onset=prod(P,pos(Q));
 console.log(String(a),fmt(P,30),fmt(neg(Q),30),fmt(onset,17));
 if(a)for(let j=0n;j<6n;j++)console.log(String(j),fmt(prod(z(80n-5n*j,62n),d,pos(onset)),5));
}
}
{
const idx=[0,1,2,3], eta=[[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]];
const raised=[1,0,2,3],sign=i=>i<2?-1:1;
const dot=(x,y)=>idx.reduce((a,i)=>a+sign(i)*x[i]*y[raised[i]],0);
const tr=X=>idx.reduce((a,i)=>a+sign(i)*X[i][raised[i]],0);
const mat=g=>idx.map(i=>idx.map(j=>g(i,j)));
let tests=0;
for(let b=0;b<5;b++)for(let e=b;e<5;e++){
 const [p,l,r,s,t]=Array.from({length:5},(_,i)=>+(i===b||i===e));
 const w=[r,-3*p,0,0],H=[[s,-3*l,0,0],[-3*l,0,0,0],[0,0,-5*l,0],[0,0,0,0]];
 const cube=(i,j,k)=>({0:t,1:-3*r,22:-5*r,122:-3*p}[[i,j,k].sort().join('')*1]||0);
 const V=mat((i,j)=>dot(H[i],H[j])+dot(w,idx.map(k=>cube(i,j,k))));
 const S=dot(w,w),R=-6*l,L=mat((i,j)=>-2*H[i][j]-eta[i][j]*l);
 const K=mat((i,j)=>dot(L[i],L[j]));
 const B=mat((i,j)=>-12*V[i][j]+24*(w[i]*w[j]+l*H[i][j])+12*w[i]*w[j]-6*eta[i][j]*S);
 const P=[6*(r*r+2*l*s+p*t)-7*(r*r+l*s)-2*(l*l+p*r),-3000*p*p,-p*p-l*l,0];
 const X=mat((i,j)=>2*(eta[i][j]*P[2]-(i===j?P[i]:0))+2*w[i]*w[j]+eta[i][j]*S-
 (B[i][j]-eta[i][j]*tr(B)+eta[i][j]*R*R/4-R*L[i][j])/3-
 (K[i][j]-2*R*L[i][j]/3+eta[i][j]*(R*R/4-tr(K)/2))/2);
 const T=-2*p*p-125*l*l+18*p*r,C=-6*p*r-12*l*l;
 const M=[[4*(r*r+l*l+p*r),C,0,0],[C,5910*p*p,0,0],[0,0,2*p*p+62*l*l-48*p*r,0],[0,0,0,0]];
 for(const i of idx)for(const j of idx){if(X[i][j]!==M[i][j]+T*eta[i][j])throw Error('tensor mismatch');tests++}
}
console.log('entries',tests);
}
{
const sum=(...args)=>Array.from({length:Math.max(...args.map(x=>x.length))},(_,i)=>args.reduce((z,p)=>z+(p[i]||0n),0n));
const mul=(...args)=>args.reduce((p,q)=>sum(...q.map((x,i)=>[...Array(i).fill(0n),...p.map(y=>x*y)])));
const times=(n,p)=>mul([BigInt(n)],p), diff=p=>p.slice(1).map((x,i)=>x*BigInt(i+1));
const fact=n=>n<2?1n:BigInt(n)*fact(n-1),bin=(n,i)=>fact(n)/(fact(i)*fact(n-i));
function limits(p){let n=p.length-1,D=fact(n)*64n**BigInt(n),lo=null,hi=null;
 for(let b=0n;b<64n;b++){
  let k=p.map((_,i)=>p.slice(i).reduce((s,x,t)=>s+bin(i+t,i)*x*b**BigInt(t)*64n**BigInt(n-i-t),0n));
  for(let j=0;j<=n;j++){
   let v=k.slice(0,j+1).reduce((y,x,i)=>y+x*bin(j,i)*(fact(n)/bin(n,i)),0n);
   if(lo===null||v<lo)lo=v;if(hi===null||v>hi)hi=v;
  }
 }return [lo,hi,D]}
let f=[1n];for(let i=0;i<4;i++){
 f=sum(mul([1n,0n,-2n,0n,1n],diff(f)),mul([0n,BigInt(4*i-2),0n,BigInt(-4*i)],f));
 let [l,h,q]=limits(f),b=2n**BigInt(i+1)*q;console.log('jet',i+1,l>=-b&&h<=b);
}
const a=[4n,-8n,4n],h=mul(a,a).map(x=>x/16n),j=[0n,4n],r=[-2n,0n,6n];
const A=sum(times(40,sum(mul(r,r),mul(h,sum(j,r)))),[-1n]), c=sum([-1n],times(-6,r),times(-12,j));
const D=sum([9n],times(20,h),times(620,j),times(-480,r));
for(const p of [A,sum(times(59099,A),times(-100,mul(c,c))),D]){let [l,,q]=limits(p);console.log(String(l),String(q))}
const d=5e-8,w=130000*d,t=(48000+42*44*80)*d;
console.log('lower',(.1-3*w-.04-.025).toFixed(6),(.04-t-1.5*w-.015).toFixed(6));
console.log('SEC upper',(1.375*36+5910/144+148.125/2-259.125+.005*((6+1/12)**2+2)).toFixed(6));
}
```

Observed output:

```text
0.002264616961 0.9966666667 -0.000004199886233 -0.0002824839053 -74.87368359
0.001314291758 0.9980626445 -0.000001415242232 -0.00002243627268 -2.414207230
7.593257175e-48 -3.631443391e+33 1.961535422e+97
0 -3765726134808819:-3765726134808818 -52899848224660959753853:-52899848224660959753852 -7118595348:-7118595347
3 3745929793858374:3745929793858375 -52595820238787179897106:-52595820238787179897105 7122105476:7122105477
0 9360346678395:9360346678396
1 8775325010996:8775325010997
2 8190303343596:8190303343597
3 7605281676196:7605281676197
4 7020260008796:7020260008797
5 6435238341397:6435238341398
entries 240
jet 1 true
jet 2 true
jet 3 true
jet 4 true
94471319738880 49478023249920
1357307133514490880 49478023249920
229109661696 402653184
lower 0.015500 0.005458
SEC upper -94.325799
```
