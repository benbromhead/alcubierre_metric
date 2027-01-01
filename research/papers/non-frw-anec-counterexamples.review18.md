# R24 · v10.1 · physics report 18

<!-- review: physics 0f72a52ee50210d904814e2d20d933fe00130bd64375d153ac9ffaabdb556aee -->

**Abstract.** Agent review of the local, unreduced, conformally flat equation with no independent state term. I find the corrected tensor identity and the paired global principal-stress tests sound. At $r=9$ the tuned real-scalar counts first passing the joint strict Planck test are **310721** on the throat and **310930** on the bag. Neither passes the anomaly-scale test at any count. At $c=0.01$ the two arbitrarily small lens sectors still fail relative slow variation. At $r=31/6-10^{-4}$ the $0.0008$ pulse gives opposite conditional-sum signs on two tilted-cut fibres; at $q=-0.647$ the two radial geometries give opposite sum signs even with DEC residuals. No example here establishes a violation in a controlled, order-reduced semiclassical theory. §§1–8 concern R24; §9 separately tests the journal's pure-Euler mean problem. §10 supplies my calculation.

**Verdict: analytical claims supported within the stated model; one minor wording change; HOLD submission.** Do not promote this to an independent proof replay, a state construction for the free-field lists, a novelty clearance, or human review. Require independent mathematical review of these bytes, a clean comparator replay and **human QFT-on-curved-spacetime specialist review before submission**, including the finite prescription, state, fluctuations, matter dynamics, cutoff and order assignment. I did not run any supplied program, recipe or proof. All computations below are my own.

## 1. Object and conventions

I independently obtain 294957 bytes, SHA-256 **0f72a52ee50210d904814e2d20d933fe00130bd64375d153ac9ffaabdb556aee** for [the draft](non-frw-anec-counterexamples.md). All unqualified line numbers and equation numbers refer to this version. The halted v10 preflight (reported d77b1d42c020c8b623c9a58379ce217add54620efaa7eca4c0060b3628f5bb27) supplied no review verdict. The following notation holds throughout; journal-only variables have separate subscripts in §9. Units $\hbar=c_{\rm light}=1$, signature $-+++$, positive curvature on the sphere.

| Symbol | Meaning |
|---|---|
| $G,G_N,\ell_P$ | Einstein tensor; Newton constant; $\sqrt{G_N}$ |
| $M,R$ | mixed Ricci; its trace |
| $H_1,H_3$ | the two local tensors of (1), respectively |
| $\alpha,\beta$ | net box and Euler coefficients, length squared |
| $a_q,\kappa,\alpha_0$ | assigned box coefficient; action coefficient of $+R^2$; $2\kappa$ |
| $Q,D$ | local correction; residual $G-Q$ |
| $Q_q,Q_g,\mathcal T$ | assigned field term; finite gravitational term on right; conditional sum $G-Q_g$ |
| $A,r,q$ | $-\alpha,\beta/A,a_q/A$ only for negative $\alpha$ |
| $B_*,c$ | larger absolute net coefficient; amplitude ceiling |
| $f,f_s,F$ | $1-\alpha R/3$; $1+(a_q-\alpha)R/3$; rank-one Schouten adjusted null multiplier, when defined |
| $s,v,\xi,y,w,U$ | wave coordinates with $\eta=-2ds\,dv+d\xi^2+dy^2$; log conformal factor after constant scale removed; its inverse exponential |
| $L,z,z_0,z_c$ | radial unit $\sqrt{A/8}$; dimensionless radius; $3/2$; bag join $43/2$ |
| $u,S_b,e_b$ | radial potential; switched geometry's decaying baseline; coefficient of the added cap term on a branch |
| $E,p,N$ | observer density, normal pressure, their sum for a slice-symmetric stress; scaling specified locally |
| $M_i,B_i,C_i$ | three crossing moments of branch $i$, not tensor entries |
| $\mathcal I$ | affine integral on the indicated line; normalization matters |

Use $Q=-\alpha H_1/6-\beta H_3$, $Q_q=-a_q H_1/6-\beta H_3$, $Q_g=(a_q-\alpha)H_1/6$. Thus $G=D+Q=\mathcal T+Q_g$. “Effective total” means $G$, not $\mathcal T$; even the latter is matter only under additional hypotheses. Stress in ordinary units is the corresponding tensor divided by $8\pi G_N$. Multiplying an affine clock by a positive constant divides the average by it; orientation reversal with increasing positive measure preserves the sign. Negative total and residual NEC give a negative local-correction average on the witnesses, not necessarily a negative matter average.

## 2. Metric-to-stress check and the halted preflight

From metric compatibility, $\Gamma^i_{jk}=\delta^i_j w_k+\delta^i_k w_j-\eta_{jk}w^i$. Subtraction of the two connection derivatives and contraction of the products give
$$
R_{ij}=2(w_iw_j-w_{ij})-\eta_{ij}(\Box_\eta w+2w^aw_a),\quad R=-6e^{-2w}(\Box_\eta w+w^aw_a)
$$
for unit overall scale. Use $\partial_i\partial_jR-\Gamma^k_{ij}R_k$ before tracing; multiply Ricci matrices with the inverse metric **between** them. This preserves the $s\xi$ cross terms and the nilpotent part missed by a diagonal eigenvalue calculation. The four independent covariant entries are $ss,s\xi,\xi\xi,yy$; $sv=-yy$ in component shorthand. Contracting the connection on both lower indices of any such tensor gives
$$
e^{2w}\nabla^a T_{ai}=-\partial_s T_{vi}+\partial_\xi T_{\xi i}-2w_s T_{vi}+2w_\xi T_{\xi i}-w_i(3T_{yy}+T_{\xi\xi}).
$$
**Preflight objection resolved** at L1152 and in the corresponding static text of A.1. For $w=s+\xi$, $G_{sv}=-1,G_{s\xi}=2,G_{\xi\xi}=3,G_{yy}=1$; the $i=s$ check is $2+4-6=0$, not $4-6$. My polynomial calculation below starts with the connection and independently checks both divergences for $2G,2H_1,12H_3$ (the common conformal weight of the latter two is $-2$). For general conformally flat metrics the scalar-Hessian commutator cancels $\mathrm{Ric}\,dR$ in $H_1$; the antisymmetric Ricci derivative is the metric wedge $dR/6$ by Codazzi, cancelling the remainder in $H_3$. A constant metric multiplier leaves covariant $G$ unchanged and divides covariant $H_i$ by that multiplier. Pull back each covariant matrix by Jacobian congruence, the inverse by inverse congruence; the second derivative of the chart in the scalar Hessian cancels the connection transformation. Sign, integrability with transported clock and conservation thus survive a diffeomorphism. No diagonalization assumption at a coincident root.

## 3. Independent radial reduction, DEC and the two count tests

For normal proper distance in $L$ units, $(dz/dx)^2=1-u$, $z_{xx}=-u'/2$ by smooth continuation. The warped connections are $\Gamma^x_{ab}=-zz_x h_{ab}$, $\Gamma^a_{xb}=z_x\delta^a_b/z$ plus those of unit de Sitter $h$. Sectional curvatures in $L^{-2}$ units are $u'/(2z),u/z^2$. Put $i_1=zu',i_2=z^2u'',i_3=z^3u'''$. Mixed Ricci times $L^2z^2$ has entries $X=3i_1/2,Y=2u+i_1/2$ with multiplicities 1,3. Thus $L^2z^2R=X+3Y$. Write $R_1=3(i_2+i_1-4u)$ and $R_2=3(i_3-6i_1+12u)$; mixed scalar Hessian times $L^4z^4$ has entries $(1-u)R_2-i_1R_1/2,(1-u)R_1$. Inserting the two diagonal rows separately gives, **in $L^2z^4$ units**,
$$
p=-3uz^2+8(1-u)R_1+6i_1^2+24(r-1)u^2,\quad E=(p-zp')/3,\quad \partial_r(E,p)=\big(8u(u-2i_1),24u^2\big).
$$
The middle identity follows also from conservation of the **unscaled** pressure; do not divide by velocity at the turn. For $G$ one gets $p=-3uz^2$, $N=z^2(i_1-2u)$. Slice pressures are both $-E$, so given NEC the extra tests are $E\ge0$, $E-p\ge0$, $p-E\ge0$ respectively for WEC, DEC (with WEC), SEC. In particular the radial eigenvalue is not a density.

At $z_0$, $u=1$ and $( -u'/u,(-u'/u)')$ is $(2,0)$ or $(801/400,1/4000)$. Directly:

| Geometry | $E_G$ | $p_G$ | $E_D$ | $p_D$ |
|---|---:|---:|---:|---:|
| throat | $-9/2$ | $-27/4$ | $56r-37/2$ | $24r+93/4$ |
| bag | $-4.5084375$ | $-27/4$ | $56.06r-2395148947/128000000$ | $24r+23.385084375$ |

The attachment outputs $E_G,E_{(A/6)H_1},\partial_r E_D$ then the three pressures. The small intercept change is real; multiplying the throat's hatted entries by eight only works at this common neck in these units. **Check away from the neck:**

* Throat: $u=e^{-2(z-z_0)}$. In $x_t=z-z_0$ the pressure is positive; the density at $r=1$ follows by the lower quadratic plus tangent-to-cubic bound for the nonnegative polynomial weight and the inverse-square exponential bound on its negative side (L597). In (20) differentiating the required $r$ yields minus a positive multiple of the exponential-polynomial numerator at L608. Dividing that numerator by $x_t^2$ gives a strictly increasing function: the first two negative coefficients become inverse powers, the constant drops out, all positive powers have positive coefficients. My bracketing signs below are for the numerator **times** $e^{-2x_t}$. On this bracket its absolute value is below $7\cdot10^{-7}$, giving a change of less than $10^{-16}$ in the threshold. I find $r_*=8.45048183143\ldots$; the neck alone would give only $167/128$. At $r=1$ the density upper comparison in L1065 has constant $49/4$ and next coefficients $19/16,159/8,973/18$ after subtracting the cubic; the weighted remaining polynomial never exceeds $49/4$. The increment $(7+4x_t)e^{-4x_t}/(1+2x_t/3)^4$ falls strictly. Pressure decreases outward since $N>0$. These are statements about physical stresses, not hatted maxima.
* Bag: $S_b=\exp[-2(z-z_0)-1/(z_c-z)+1/20]$, $u=S_b+e_b z^2\theta(z-2)$, $0\le e_b\le1/50000$, $re_b\le1/8$. The returning branch has $e_b=0$. My interval check through $z=3$ tests the **actual** switch, not just the baseline. It bounds $E_D(1)>0$, the $r$ slopes of $N,E-p$ positive, $N_G<0$, $N(0)+0.106N_G>0$, and $E-p>0$ at 8.6 (8.5 for the smaller ceiling $10^{-6}$). The outgoing point $z=89/40$ fails DEC at 8.43, and $z=11/5$ with maximal cap fails it at 8.5. These are witnesses, not a sharp universal threshold.
* Beyond 3, subtract the pure cap before dividing by $S_b$ and clearing poles with $(z_c-z)^6$. The three strict tests in **outer** are the preceding strengthened gap at zero, density at one, DEC difference at 8.5, all after subtraction. With $\tau=e_bz^2$, the subtracted DEC slope before rescaling is $-16S_b[(1-zd)S_b+(4-zd)\tau]$, $d=2+(z_c-z)^{-2}$; positive because $zd>6$. The analogous density slope is positive too. Restore the cap with $E/(L^2z^4)=3e_b(1-8re_b)/L^2$, $p=-E$ in paired units. Equality at $re_b=1/8$ is allowed. The flat end is zero. This proves the stated ranges without turning the formal existential cap into a uniform certificate.
* Density maximum: at one the code tests $z\partial_z(E/z^4)<0$ through 1.55 by a fourth derivative, using **$+24d/(z_c-z)^4$** in $S_b^{(4)}/S_b$ (equivalently R22's negative sign with signed log slope). It bounds $E/z^4<7$ from 1.55 to 8. At $z\ge8$, $e^{1/20-2(z-z_0)}<1/400000$ and $b^{-j}e^{-1/b}\le j!$ for $b=z_c-z$ give bounds $(1,4z,48z^2,1832z^3)/400000$ for the four absolute scaled baseline jets. Adding the cap gives $(0.01,0.02,0.08,50)$ as strict upper bounds through the join, so $E/z^4<1$ by the two mixed rows. The density increment decreases through 2 by differentiating $8S_b^2(1+2zd)/z^4$; from 2 to 3 use $u<0.4$, $|i_1|<2$, from 3 to 8 the code gives slope below 1, and the tail bounds suffice thereafter. Compare to the neck slope $56.06/z_0^4$. Physical pressure decreases toward both exteriors, ending at zero or at a negative value of magnitude at most $3/(50000L^2)$. Thus the largest absolute principal stress is attained at the neck even when DEC fails. For both geometries the pressure-dominant low-$r$ strip ends below 1.4, where the curvature constraint is stronger.

The scalar and largest absolute Ricci tests at the neck in $A$ units are $(32/3,16)$ and $(803/75,801/50)$. The throat factors $z u/z^2,(z-1)u/z^2$ decrease; on the bag $dS_b$ decreases and $z^2(d^2-d')-zd-4>0$ (split at $b=1$); the added nonnegative terms on the switch are bounded by $(48,21,9)/50000$ in scalar, normal and slice $L$ units. Neither end exceeds the neck. For tuned real scalars, $L^2/\ell_P^2=n_0/(2880\pi r)$, so multiply the neck density by $360r/(n_0z_0^4)$ for Planck density. I obtain exactly the two strict maxima tests of L1063–65. At $r=j^2,n_0=20000j^3$ both densities grow ($0.199111\ldots j,0.199324\ldots j$ to leading order) despite falling unweighted curvature. Different laws, no measured density absent a realization.

**R24v10.1E1 (additional check).** The bag's joint count bound is strictly larger for all $r\ge1$: below 4 the throat is curvature-limited; from 4 the bag exceeds it in both curvature and density since the scaled density difference is $0.06r-0.212101\ldots$. At $r=9,n_0=310800$ the two outcomes differ. At $n_0=360000$ the throat's assigned scalar density is still $-28/25$; a residual bound is not a field bound. **R24v10.1P1 (minor, edit L1051):** say “unweighted Planck curvature tests at fixed $A$” explicitly. The adjacent §1.1 spectral test is $16r$, not independent of $\beta$; the context is sufficient to recover the intended result.

## 4. Affine crossings and allocations

**Radial moments.** In the common dimensionless convention set $Y_i=u-zu'/2$, $v_i=\sqrt{1-u}$, $d\mu_i=Y_i\,dz/(z^3 v_i)$. Integrate against $1,-AR/3,16u/z^2$ to get $M_i,B_i,C_i$. Projecting a null ray on the de Sitter fibre or differentiating the bag invariant gives the same radial weight up to the respective positive normalizations. On a complete crossing, the bag has prefactor $2|a_*|/L$ with length clock and **both** visits. For the throat, $d\lambda=b\,dx$ gives $2/L^2$ per half, multiplied by $b(0)$ for unit neck energy. In particular a unit-free sign comparison does not compare the magnitudes of the two physical clocks. The total, assigned field and conditional sum are respectively proportional to
$$
-\sum M_i,\qquad \sum(qB_i-rC_i),\qquad \sum[(1+q)B_i-M_i].
$$
Indeed $H_{1,kk}=2R''-2RG_{kk}$ in affine derivatives and $H_{3,kk}=-2uG_{kk}/(L^2z^2)$. No surface term: the derivative is zero at the turn, flat end and constant-curvature joins; $d\mu_i=d(v_i/z^2)+(v_i+1/v_i)dz/z^3$ has endpoint $\sqrt{1-e_bz_c^2}/z_c^2$ on a bag branch, **not** zero on entry. The pure cap has no contraction. For constant-$\sigma$ bag lines the invariant slope vanishes and every contraction here vanishes.

My quadrature uses $t=\sqrt{z-z_0}$ and removes the turn algebraically. For the throat I obtain $(0.54402235137,1.53984144397,2.64356840404)$ per half; for the bag at $e_b=0$ $(0.54391115283,1.54460491562,2.64297188141)$. These are rounded numbers; bound and truncation accounting is in §10. Here is an independent allowance for **all** incoming caps. Only $z\ge2$ changes. There $v_i>3/4$, and $Y_i$ changes by $-e_b z^3\theta'/2$. The total variation of the difference of measures is bounded by
$$
e_b\left[\tfrac12(4/3)^3\int_2^{z_c}Y_{i,0}\,dz/z+2/3\right]<e_b
$$
since $\int Y_{i,0}dz/z\le(1/4+1/2)e^{-1}$ using $-S_b'=dS_b$ (here $d$ is the log slope magnitude). The old $B_i$ weight is below 5 there by $dS_b\le(11/4)e^{-2(z-z_0)}$, its change at most $128e_b$ by $\theta'\le4$; for $C_i$ the corresponding bounds are 2 and $16e_b$. Using the new mass below 0.55 gives $|\Delta B_i|<76e_b, |\Delta C_i|<11e_b$ for positive cap. Consequently:

* The sum zero is between $-0.646703$ and $-0.646702$ on the throat and within 0.00019 of $-0.647864$ on the bag (only one branch perturbed). The field zero in $q/r$ is **above 1.70** on both, outside the count dictionary. At $q=-1$ the sum is the total; all $q\ge0$ give a positive crossing sum. No continuity extrapolation from a sign at one neck is needed.
* Two Dirac plus one $-18$ vector give weights $(-6,84)$, $r=9.058$, $q=-0.647$. Sum negative/positive respectively, both totals and fields negative. Both residuals DEC; neither sum NEC. With 35 scalars and two such vectors the weights are $(-1,159)$; at $r=76/5$ the sum is positive on both crossings. The throat test at $z=1.565$ is about $-0.0072245$ in L1046 units, but $76/719<0.106$ gives bag NEC. My point search in the common bag core has $N(0)/(-N_G)<0.107$, sufficient to refute sum NEC at $-1/10$; the **lower** bound comes from all intervals, not the search. This also checks the distinction between a signed minimum on active branches and the vacuous zero gaps in pure regions.
* At $r=31/9$, switching from $q=-1$ to $2/3$ with fixed law takes the hatted throat neck gap from $-45/32$ to $185/96$ and density to $-167/48$. The field is still negative on average, **not** pointwise negative everywhere: the $q$ part of its gap wins over the exponentially small Euler term in either throat tail. More generally $Q_g=(1+q)(G-D|_{r=0})$ where the vertical bar denotes polynomial evaluation, not another solution. Thus it fails NEC for $q>-1$, vanishes at $-1$, and obeys NEC for $q<-1$ even outside the lists. In that last case the density is negative at the neck and SEC fails by the leading cubic on the throat or the $S_b(z_c-z)^{-6}$ density versus $S_b(z_c-z)^{-4}$ pressure on the bag's flat side. This extra classification assumes no state term.

**Wave integrals.** With the constant scale factored out and $d\lambda=U^{-2}ds$, one gets $2\int U U''ds=-2\int(U')^2ds$ for the total, derivatives **along** the straight chord. On the exponential pulse $\mathcal I[\mathcal T]/\mathcal I[G]=1+(1+q)\mathcal I[ARG]/(3\mathcal I[G])$. The attachment integrates the raw second derivative with and without $AR$, not a differentiated moment formula. At fixed ratios its limit is $3+2q$ with additive $O(\varepsilon)$, from expanding $U=1-F_p+O(F_p^2)$, $AR=-6F_p+O(F_p^2)$. At $q=-3/2,r=31/6$ the next term is negative in the ratio, $-(35/12)\varepsilon\int h(h')^2/\int(h')^2$ on axis. At $r=7$ the $-18$ limiting ratio is already negative. For the offset example in the abstract my binary64 zero is near $\xi=-1.83754$ (not a uniqueness proof). The **bounded** tilt calculation takes $\xi=-1.84+as$, $a=0,0.12$, and divides by incident energy: in $\sqrt A\,\mathcal I$ units, totals about $-2.645\cdot10^{-8},-2.630\cdot10^{-8}$, sums $-3.766\cdot10^{-15},+3.746\cdot10^{-15}$. These are two fibres at **different events**. A compensated move to $+12$ has $q=6r/31$ and negative sum on the guarded sheet. These are not observations of differing physics at fixed total stress.

For the shifted wave put $b_D=(4\alpha+2\beta)^{-1},\ \chi=\xi+h,\ Z_D=b_D\cosh^2\chi$. The nilpotent coefficient in $D$ is proportional to $1-(4\alpha+2\beta)b_D$. Completing the square leaves $(\beta-3\alpha)\rho_D=[(\beta-3\alpha)Z_D-3\alpha b_D]^2+3b_D^2(\beta^2+\alpha\beta-15\alpha^2)$. The spacelike gap is $Z_D[4(\beta-3\alpha)Z_D+12\alpha b_D]$. This gives WEC even at equality; the SEC and DEC pressure differences have opposite signs at the centre and far out. With $a_q=\beta$, inserting $R=12b_D-6Z_D$ and integrating the Hessian yields the sum integrand $12[(\beta-\alpha)(Z_D-b_D)-\alpha b_D]U_s^2$. Subtracting the gap contribution gives field integrand $4\beta b_D^2(2z_h^2-2z_h-1)h'^2$, $z_h=\sinh^2\chi$. The sum is positive for changing-$s$ lines at $\alpha=0$ and has opposite signs at $\xi=0,-1$ for $\beta=4\alpha$; the latter two have positive $f_s$. The field is negative at 0, positive at $-2$. Constant-$\xi$ tilts in $y$ preserve raw values but divide unit-incident magnitudes by $1+(dy/ds)^2$; the $\partial_v$ family has zero. The quoted companion minimizer bound is not needed for these sign comparisons.

## 5. Domains, amplitudes, couplings and realization

**What is complete.** Positive rescaling preserves the flat cones, not the affine distance. Causal graph slope $2h_{\pm,s}+h_{\pm,\xi}^2\le0$ gives monotone null gaps with opposite orientations and a strictly timelike sum clock as in §2. The exponential cutoff beats every inverse power, including at a step endpoint; where the cap formula switches to zero the nonzero denominator branch or its reflected chart is needed. Interpolating spatial paths at fixed Minkowski time between an intrinsic causal path and flat legs keeps speed at most one. Compactness of the intrinsic diamond closes the open set of successful interpolations. This proves **diamond inclusion given an intrinsic path**, not automatically causal convexity of every GH cut. For the two original graph lenses monotone gaps themselves give causal convexity. Their whole changing-$s$ lines require zero transverse slopes and $v=0$ by the end bounds; finite flat cuts cost finite affine time. Minkowski null separation excludes all timelike shortcuts in these conformal domains. The tilted cut instead requires $d_0^2+2(d_0a-v_0)s-j_y^2s^2>0$ for every $s$, where $d_0=\xi(0)-1/2<0$, $j_y=dy/ds$; hence $j_y=0,v_0=d_0a, |a|<1/8$. The inward branch matters. The slope and inverted-time clocks prevent finite Cauchy escape. One direction per event, not an angular tube. In any GH exponential recut retaining residual NEC the forbidden transverse value where $B_p=A_p^2$ extends to every $v,y$ at fixed interior $s$. At a meeting of two complete lines the two past/future diamonds would force their support planes to agree on that forbidden set, hence equal slopes by free $y$ and divergent edge $\xi$; the vertical case likewise reaches the set. At least one assumption must change to get an open family of directions.

| Geometry | Extension attack and limitation |
|---|---|
| A02, A02c | The cuts extend into GH Minkowski-coordinate spacetimes. Exponential $w\ge0$ gives all null completeness, conserved $v$ momentum and concavity of $\xi(s)$ control timelike continuation on finite intervals, so [20] applies there. The bounded mirror is null complete, hence at least $C^2$-inextendible by the null-exit argument. At $B_p=A_p^2$ the exponential transverse residual changes to a forbidden sign; at mirror phase $\pi/2$ it is $-12\sigma_{\rm mir}^2(\varepsilon h)^2$ to leading order. Both extensions lose residual NEC. |
| AdS corner | GH lens and GH full coordinate extension, but $h''(0)<0$ and $B_0''\ge0$ in (12) destroy NEC immediately beyond the pulse-side aperture. Removing just the bad region leaves the displayed noncompact diamond. At the other end the static Poincaré horizon has finite affine cost and local continuation, not a proof of global achronality in another spacetime. |
| Shifted wave | Full GH domain, complete constant-$\xi$ lines, but varying $\xi$ reaches $R\to-\infty$ in finite null time. Timelike escape also takes finite time since outward inverse speed is $O(e^{-2\xi})$. A first exit along a finite broken-null path in a connected $C^2$ extension would have finite curvature and finite null length, impossible; local reachability follows by composing four independent null flows. This does not settle $C^0$. For either fixed corner or shifted profile a two-ended changing-$s$ line in a GH recut forces arbitrarily wide static-side diamonds by a small $v$ segment at its midpoint; one ray alone does not. |
| Throat | The planar slice has incomplete past null curves ($\int_{-\infty}^0 e^\tau d\tau<\infty$). The full $\mathbb R^2\times S^2$ spacetime is not the certified chart. In conformal product time $T$ the slope bound $\vert d\zeta\vert \le dT$ protects the crossing. Finite time bounds spatial displacements and gives Cauchy levels. The fibre geodesic clock $b^{-2}d\lambda$, positive radius floor and normal energy integral continue all geodesics. Thus [20] applies. |
| Bag | A **different metric**, not a continuation. Near the simple turn the signed square root of $z-z_0$ has nonzero smooth speed, both potentials agree locally, and the outer step joins have all jets matched. No cut at the regular cone. On $\sigma>-1$, $T\pm\sqrt{1+\vert \mathbf x\vert ^2}$ increase; the ratio clock reaches both ends, and the domain is causally convex. Straight null images have affine weight proportional to $e^{2W}$, divergent at the pole and constant at spatial infinity. Constant-$\sigma$ lines stay complete too. The conserved quantity at L693 gives $\vert \dot\sigma\vert =O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity; on compact argument intervals the momentum-position first-order system has bounded linear coefficients. Thus all types complete, GH, and [20] applies, analytically. |

Here an extension is an embedding **onto a proper open subset**, not a proper map. For [20] take the same dimension, connected time-oriented spacetime, or pass to the connected time-orientation cover if necessary: the embedded time-oriented domain lifts on a chosen sheet, still a proper open image. No assertion about topology-changing surgery. Achronality is retested in the specified extension, not inherited in general.

**Simultaneous smallness.** For $\alpha<0,r>3/4$, writing $F_p=\varepsilon e^\xi h$ and $w=F_p+(1/8+r/6)F_p^2$ cancels the full linear residual since $\Box_\eta F_p=F_p$. In the null form (9) the two leading coefficients are $4r-3$ and $-(2r-3/2)$, with the latter multiplying negative $(\log h)''$. The pressure divergence identity forces $H_\eta+P<0$; the remaining positive dust preserves DEC, and a boost suppressing it refutes SEC. At $r=3/4$ the two cubic requirements $\tau_3\ge5/24,\tau_3\le11/96$ conflict only for this ansatz. Through $F_p=1/500$ in the benchmark cases the positive density margin and increasing weighted trace/eigenvalue tests give first contact with trace at $r=1$, simple eigenvalue at $31/9$. My contact diagnostics reproduce $\varepsilon\simeq0.002264617,0.001314292$ and the two quoted raw axis averages. The limiting edge is not attained; $\inf f=299/300,\simeq0.99806264$ respectively, $\inf f_s=149/150,1$. Generic choices are sufficiently small as in L293, not these amplitudes for all coefficients. For the mirror $m_{\rm mir}=-\beta/\alpha>3/2$, the short scale is $\sqrt\alpha(2m_{\rm mir}-3)/(6400m_{\rm mir})$, not $\sqrt\alpha$ in all directions. The transverse-pressure expansion gives $D_{\xi\xi}=-3\sigma_{\rm mir}^2(\varepsilon h)^2+O((\varepsilon h)^3)$; the Schur complement is nonnegative by the exact null test. Use this only on the pulse, not where one divides by zero. Outside, the jets vanish. In both cases small $c$ gives $f\ge1-c/3$.

At small amplitude the transverse relative Hessian and box ratio in $|\alpha|$ units approach $+1$ or $-1$ on the corresponding interior edges. The mirror's small contracted gradient is not component control; the time log derivative diverges and scaling by $B_*$ may amplify the contracted number too. Grönwall along compact arcs shows the undivided relative first test propagates any zero of $R$ throughout a connected domain. It is blind to traceless Ricci if $R\equiv0$. Conversely, on the tilted cut $\xi\le11/16-8|v|$ during support and $dt=ds/2+dv$ with both increments nonnegative. Thus $\int e^\xi dt\le e^{5/8}+e^{11/16}/4$ there, controlling transport from bounded initial boosts and any fixed finite list of absolute jets as $O(\varepsilon)$ ($D$ starts quadratically). Arbitrary loops are different: integrating the $v$ connection on opposite sides at $s=0$ adds the width times the transverse slope difference to a null rotation. Iteration gives unbounded transported $dR$ without large local curvature. No uniform all-orders or arbitrary-boost bound.

AdS has $f=1$, $\min F=0$, $|\beta\lambda|=3/2$ on the wave and a relative Hessian diverging like inverse fourth power at the static join. The nilpotent component $2Uh''$ is unbounded even on the wave side. In the shifted wave $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$ for its second null coefficient (not $f_s$); no common rank-one divisor. The simple eigenvalue gives $3\beta b_D>9/11$, the other three can vanish but are unbounded in the tails. The transverse Hessian test costs at least $2\beta b_D>3/5$ wherever divided, and fails also at the scalar zero. Throat and bag have $f_{\min}=-23/9,-578/225$, $F_{\min}=f_{\min}-64r/9$ respectively, and $f_s$ at the neck is $1-(1+q)(1-f_{\min})$. The neck Hessian costs $32r/3$ and $344870283r/32120000$ in $B_*$ units, corresponding to lengths $\sqrt{3A/32}$ and about $0.3052\sqrt A$; the outer bag ratio diverges. No witness passes both relative tests and amplitude at 0.01.

## 6. Physical interpretation and stress ledger

Tracing gives $\mathrm{tr}\,H_1=-6\Box R$, $\mathrm{tr}\,H_3=E_4/2$. With Dirac counts (not Majorana), scalar, Dirac and vector weights for the box are $(1,6,v_1)$ and for Euler $(1,11,62)$, each multiplied by $\ell_P^2/(360\pi)$. Here $v_1=+12$ or $-18$, $\alpha=a_q-96\pi\ell_P^2\kappa$. In these conventions metric variation on the stress side gives $+2\kappa H_1$, trace $-12\kappa\Box R$ before multiplying by $8\pi G_N$. Changing $+12$ to $-18$ **at fixed net law** requires decreasing $\kappa$ by $n_1/(1152\pi^2)$, not increasing it. Emulating that shift by an action change alone has opposite sign. This is not a vacuum selection.

* One unshifted real conformal scalar gives equal positive coefficients, outside all six certified sectors, not outside every analytical suggestion. Scalars alone require $\kappa=n_0(1+1/r)/(34560\pi^2)$ for the negative-box radial sectors. For the shifted wave $R(0)\ell_P^2=1080\pi/n_0$ at $\alpha=0$ or $720\pi/n_0$ at $\beta=4\alpha$, with $\kappa=n_0/(34560\pi^2)$ or $n_0/(46080\pi^2)$ respectively. No finite list controls its tails. No nonempty nonnegative list realizes negative Euler coefficient; no inference about every unitary theory.
* Unshifted $-18$ vectors have $A/\ell_P^2=n_1/(20\pi)$, $r=31/9$, $q=-1$. The short exponential length reaches one Planck length at 63, the optimal lens scalar peak is about $0.365/n_1$ in Planck units, radial Ricci needs 1006/1007 vectors; the throat Hessian length is $\ell_P\sqrt{3n_1/(640\pi)}$. Unshifted $+12$ gives $\alpha/\ell_P^2=n_1/(30\pi)$ and $\beta/\alpha=31/6$, so the shifted wave applies directly and has central scalar $540\pi/(43n_1)$ in Planck units. The two unshifted choices are different laws. At fixed $r$ the crossing pulse uses $\kappa=(62/r-18)n_1/(34560\pi^2)$ for the negative weight. Large counts alone prove neither loop suppression nor stability.
* With a nonempty list $|a_q|\le\beta$. Four real eigenvalues imply $|\beta R|\le4c$, hence $f_s\ge1-5c/3$ ($59/60$ at .01). For equality one needs the scalar list, $\alpha=-\beta/4$, minimal trace and equal negative eigenvalues. The spatial Hessian sign at this minimum hurts the density; boosting toward the last nonzero image of the nilpotent removes its extra terms. Thus no interior WEC equality. This does not supply a better uniform floor: the conformal Hessian prescribes Ricci, and changing the quartic prescribes the second jet of $R$ independently. A locally strictly positive density with zero pressures can therefore coexist with arbitrarily close real-root tests. With a complex pair $(-m_{\rm loc}\pm i)/\beta$ and real screens $\pm c/(2\beta)$ the choice $\alpha=-c\beta/(4m_{\rm loc})$ instead gives $f_s=1-2m_{\rm loc}/3-c/6$ without a uniform lower bound. Local germs are not complete lines.

**Matter attack.** Slice or screen tests do not supply a material action. On A02, integrating $\sqrt P\,dF_p/F_p$ gives a smooth scalar with linear coefficient $\sqrt{4r-3}$; the potential is $\varphi^2/(2A)+O(\varphi^3)$ since the pressure sum starts at cubic order. The remaining null dust is separately conserved by $v$ translation; the scalar stress starts at second order and cannot cause the linear cancellation. No corresponding scalar assertion follows from mirror DEC. On the AdS lens, slice-null saturation forces a single canonical scalar static across a regular flat join, where uniqueness from constant critical data precludes the adjacent nonzero gap. The shifted wave permits $\psi_D'=\sqrt{N_D}$ in $\chi$, but $\rho_D-Z_DN_D/2\sim-(\beta-3\alpha)Z_D^2$, a potential unbounded below; canonical quartic coefficient $-\pi G_N/[2(\beta-3\alpha)]$. Its wall profile gives a nonzero source, not the free wall wave of [18]. On the full throat, $\psi'=\sqrt{E+p}$ and potential $(E-p)/2$ in unscaled geometric units work on the attained interval. The endpoint field gap is of order $e^{-x_t}/\sqrt{x_t}$ while the second derivative in inverse-$L^2$ units differs from its limit by $-2/x_t+O(x_t^{-2})$ (R20 v11 L444–457). This permits a $C^2$, not $C^3$, single-field extension.

On the bag, vanishing slice-null sums of squares kill **each** tangential derivative for finitely many minimally coupled canonical scalars with positive kinetic metric. The exterior equilibrium and regular radial ODE exclude locally Lipschitz force. The obstruction applies separately to $D$ and to $\mathcal T$ for $q\ge0$. For one field integrating the positive speed does give a smooth profile: with $b=z_c-z$ the speed is of order $\sqrt{S_b}/b^3$, the field gap of order $\sqrt{S_b}/b$ and the force divided by gap grows like $4(1-e_bz_c^2)\log^4(1/\text{gap})$. A $C^1$ potential is not excluded. Path length need not equal field displacement for multiple fields. The reconstructions use **different potentials**. None of these arguments establishes a stable source, a universal scalar action or the missing quantum state.

For a restricted flat conformal vacuum on a causally convex GH flat domain the conformal two-point factors are $\Omega^{-1}$ and the volume weights give $\Omega^3$ on tests. This supports positivity and Hadamard transport with consistent orientations [17]. For the throat use the exterior of the light cone with radius $e^\zeta$ and the monotone planar cut $X^0+X^3>0$, not time reversal of an arbitrarily excited state. For the bag the multiplier need only be smooth **inside** the domain. Additional assumptions of zero flat stress, a local prescription as in [3] before integrated terms are dropped, and no independently conserved traceless stress are indispensable. A cutoff matching the multiplier on a neighborhood is a locality argument, not a global decay assertion. The throat's nonzero radius floor does not eliminate an independent $b^{-4}$ term. Do not infer Maxwell/Dirac states by counting.

**Ledger.** Each four-letter entry is NEC/WEC/DEC/SEC on the whole indicated domain; N means fails somewhere, ? means not determined. NEC failure suffices for all four failures. The unshifted rule supersedes split columns: $\mathcal T=G$, $Q_q=Q$, $Q_g=0$ (YYYY). The named pulse assignments are those tested in §3.2, without extra traceless stress.

| Domain and allocation | $G$ | $Q$ | $D$ | $\mathcal T$ | $Q_q$ | $Q_g$ |
|---|---|---|---|---|---|---|
| A02 original or tilted, small, named nonzero shift | NNNN | NNNN | YYYN | NNNN | NNNN | NNNN |
| A02 ambient, same assignment | NNNN | NNNN | NNNN | NNNN | NNNN | NNNN |
| Mirror small lens | NNNN | NNNN | YYYN | ???? | ???? | ???? |
| Mirror ambient, small | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| AdS lens | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| AdS full coordinates | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| Shifted wave, scalar assignment, lens and full | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |
| Throat either domain, $0\le q\le r$ | NNNN | NNNN | YYdN | YNNN | NNNN | NNNN |
| Bag, $0\le q\le r$ | NNNN | NNNN | YYbN | YNNN | NNNN | NNNN |
| Throat, either signed common list of §4 above | NNNN | NNNN | YYYN | NNNN | NNNN | NNNN |
| Bag, 35 scalars + two vectors | NNNN | NNNN | YYYN | YNNN | NNNN | NNNN |
| Bag, two Dirac + vector | NNNN | NNNN | YYYN | NNNN | NNNN | NNNN |
| Bag, $q=-1/10$ | NNNN | NNNN | YYbN | NNNN | NNNN | NNNN |
| Other allocations not covered by the text above | unchanged | unchanged | unchanged | ???? | ???? | ???? |

$d$ means Y iff $r\ge r_*$; $b$ means N through 8.43, Y from 8.6, at 8.5 Y through cap $10^{-6}$ and N at $1/50000$, otherwise ? where not decided. At $q>r$ the radial sum still gives YNNN for $q\ge0$ but no listed field interpretation. For the exponential nonzero linear coefficients multiply a sign-changing null Hessian on the weak tail; at $q=0$ the negative sum average suffices. For the shifted scalar sum, at $\chi=0$ the $ds^2$ contribution must be tested off centre too: more directly a nonconstant $R$ with flat-in-$s$ tails gives a signed affine Hessian. In the static limit approached at a support edge with fixed $\xi\ne0$, the leading $h''$ term in $\mathcal T_{ss}$ is $2\tanh\xi\,[1+(\beta-\alpha)(4b_D-2Z_D)+2(\beta-\alpha)Z_D]h''$, so choosing a negative offset gives a negative contraction. On AdS the wave density is negative and the static join has gap greater than twice pressure. Radial SEC fails in the throat tail or on the positive-curvature cap for the indicated sums; even at zero residual cap density it fails elsewhere for $D$ by the outer decaying layer.

**Dynamics.** In the negative-box sector the trace gives $(\Box-1/A)R=(\mathrm{tr}D-\beta E_4/2)/A$; for the mirror the linear operator instead has positive constant $1/\alpha$ added to $\Box$. The homogeneous fourth-order mode survives the unreduced law, not a regular Einstein-leading expansion assigning the full local correction first order. If $+\kappa R^2$ is already classical, reducing just the loops leaves a fourth-order leading equation. Neither [10] nor [11] justifies choosing the stable physical branch here. A negative integral does not prove a causal shortcut, a traversable engineering proposal, or violation of a semiclassical conjecture with its self-consistency and state hypotheses.

## 7. What the comparison theorems do and do not imply

1. **FRW.** The time direction is picked by the slicing, not always by a simple eigenvalue. In a de Sitter orbit problem the simple direction can be spacelike; in a wave even a repeated root hides nilpotent terms. Thus neither the FRW gap argument nor the closed-sphere calibration transfers just by matching multiplicities. R19 v10: I is conditional on $Y_{\rm fl}>0$ with $\alpha>0$ and the whole cosmic axis; II assumes global residual NEC and $\beta+9\alpha\le0$ in flat FRW. In the latter identity $a^3\dot\Omega_{\rm fl}=-N_{\rm fl}-6H^2+4(\beta+9\alpha)H^4$; this premise is not necessary for monotonicity ($H=2+\sin t$ at zero coefficients). $H=-1$ also separates the two monotonicities and loses one affine end. The $c\le9/11$ or positive-$F$, nonnegative-$\beta$ flat rigidity result uses both ends. No violation of it follows from a cap, a planar restriction or a closed bounce. In the closed case one must check the minimizing angular interval on the sphere; a continuing geodesic need not remain achronal past an antipode.
2. **Splitting.** At $\beta=0$ and global $f>0$, $D_{kk}/f=R_{kk}-(\log f)''-[(\log f)']^2$ is the weight $-\log f$ with total synthetic dimension five, excess one. Nonzero Euler leaves an uncontrolled term. A full smooth flat chart has $d\lambda\propto a\,dt$, so one two-sided complete nontrivial null geodesic gives ordinary null completeness; full Euclidean spatial tracks are achronal. Weighted length $\int f\,d\lambda$ needs a separate argument in a conformal transfer. The finite-excess formulation [30] or directly $Z'= -D_{kk}/f-\theta^2/2-[(\log f)']^2\le-Z^2/3$ for $Z=\theta+(\log f)'$, $\theta=2H/a$, gives the no-floor comparison under the global sign hypotheses. A nonzero $Z$ blows up to one side; equality forces $H=0$. Neither a single cut chord nor local positivity is sufficient for spacetime splitting. On an individual complete chord at $\beta=0,c<3$, the square completion with a compact cutoff costs just $\int|\chi'|^2$; dilation and integrability suffice for nonnegative total without splitting.
3. **Lorentz-invariant jets.** For inverse profile $\Psi$ of flat squared radius $q_L$, the derivatives are $2X_a\Psi'$ and $2\eta_{ab}\Psi'+4X_aX_b\Psi''$. Thus the raised radial projector operand squares to $q_L$ times itself. Substitution gives mixed Ricci entries $12m_L+4X_L$ (triple) and $12m_L+12X_L$, $m_L=\Psi\Psi'-q_L(\Psi')^2$, $X_L=q_L\Psi\Psi''$. The coefficient of the rank-one residual, after multiplying by $\Psi^2/4$, is $8\alpha q_L\Psi^3\Psi^{(4)}+32\alpha\Psi^3\Psi'''+\Psi[2+16(\alpha-\beta)m_L-40\alpha X_L]\Psi''$. A constant-argument chord cannot test its sign. For a varying chord normalize $\dot q_L=\Psi^2$; fixed profile, all derivative transports and **both** affine ends are indispensable. The estimates from (29) give $f\ge10/11$ and the two error coefficients divided by $f$ at most one at $c\le3/11$. The resulting Riccati inequality forces zero, not just a small integral. The $1/2$, modified exponent $-73/30$ through $429/743$, and flux proof through $3/4$ with integrability have different evidentiary status and assumptions. I did not certify the companion's larger conditional constants. A square-root profile gives constant negative contraction $-1/(2L_0^4)$ with parallel curvature at cost $3/4$, but lives on a sign component with infinite negative integral. At $q_L=0$ zero eigenvalues need not kill the nilpotent: the cubic jet at L893 gives $N_L=30$ and negative total, not a complete solution. A stereographic de Sitter extension can complete chords that were incomplete in the patch; it does not add an affine end to the original proof.
4. **Pure Euler and edge cases.** At zero box reflect the selected end and coefficients together, not the pressure interpretation. The bounded primitive argument (L903) uses positive elapsed measure; a nonconstant tail forces upper mean at most $-1/(8\beta^2)$ in that normalization. WEC on the negative-sign cone forces $m_L\ge2$ in oriented units; DEC there and SEC on the positive exterior both require $d_r+d_t\ge0$, giving $\dot w_{\rm or}\ge m_L(4-m_L)/[2(m_L-1)]$ and first cost four, not reflected WEC. The product at four has radial pressure and density 48 in $8|\beta|=1$ units. These products have $G,Q$ NNNN; $D$ on the negative cone at costs one, two, four is YNNY, YYNY, YYYY respectively (at two pressure 16, density zero), on the positive exterior at one and four YYYN and YYYY. The mixed-coefficient square-root products above give YYYN for positive and YNNY for negative sign; the stereographic example has $G,Q,D$ all YYYN, the one-ended flat inversion all YYYY, and the L893 event $G,Q$ NNNN, $D$ YNNY. No further split follows without assignments. The whole-axis comparison L906 has the two reflected residual codes YYYN and YNNY, $G,Q$ NNNN; it is not an integrable counterexample.
5. **Spectral caveats.** For positive Euler with zero box and real spectrum the divided differences in §6.2 are at least $1-2c$; at strict positivity the repeated derivative transports type-II dust and precludes the cubic type-III tilt. A complex pair forces the real part $m_E+n_E-3/2$ by testing opposite plane nulls, so for $c<1/2$ it cannot meet the real branch. A global IV possibility is not eliminated by tests on real roots. SEC uses the *sum* of screen gaps. For negative sign the bad real gap requires $4c\ge3+2h_E$ and WEC adds $u_E\ge6$. At equality the distinct constant eigenvalues on an open bad set would force parallel eigenline by Schouten Codazzi, incompatible with its nonzero Ricci. The DEC expression gives $-4x_E\ge6+2h_E+d_E+9/d_E\ge12$; negative dust without a bad gap likewise needs $c\ge3$. The $1+\xi-s^2$ inverse-factor case has $R=-12$ in coefficient units, square-zero remainder, residual $4ds^2/U$ (YYYY), $G,Q$ NNNN and axis integral $-16/3$; it **costs three**, not .01. Simple roots cost infinite affine length and the constant-$s$ generators are complete. The coordinate transformation to linear Siklos is an important prior-art check, not another formal theorem. When geometric null convergence does follow, $0=G_{kk}+2\Omega''/\Omega$ in physical affine time implies constancy by positivity on the whole real line. Global invertibility of the flat map is unnecessary.
6. **Open comparisons stay open.** A positive integrated axis budget is not pointwise NEC. Boosting one null coordinate requires the reciprocal scaling of the other. The composite third derivative includes $6D^2\mathscr E[j',j_2]$; the old numerical remainder is unsupported. The different divided-amplitude two-null argument is not a repair of that numerical box. Its nonstationary continuation and extreme aperture do not make it a complete small-and-slow example. I have not validated the held second-integration estimate or promoted the one-integration proposal, plane restart beyond its strict slack, unconstrained growth, or arbitrary screen rank. The small-amplitude-plus-relative-variation question survives.

### Primary evidence and competition

Numbers follow R24; [34] is additional. I inspected the indicated primary text, not abstract matches, except where explicitly marked unchecked. Page references are PDF pages unless a journal page is specified. This is a hypothesis/convention comparison, not verification of whole source papers, private chronology, or an exhaustive priority or errata search.

- [1] [Primary text](https://arxiv.org/pdf/0705.3193) — Graham–Olum p. 2 (1), Condition 1: printed strict positivity and self-consistent semiclassical setting. A zero line passes the draft’s nonnegative MC; a negative effective total in the local model alone does not settle their conjecture.
- [2] [Primary text](https://arxiv.org/pdf/gr-qc/9602052) — Flanagan–Wald p. 10 (2.8)–(2.9): source ambiguity B equals $H_1$, not the coefficient of an action variation.
- [3] [Primary text](https://arxiv.org/pdf/0910.5925) — Urban–Olum pp. 7–8 (28)–(35), (37)–(42): mixed transformation with inverse fourth power; their H is $-H_3$, I is $H_1$, their beta is $-1/(5760\pi^2)$ and gamma minus twice that. Keep metric and Hessian terms before null projection. A prescribed Gaussian is not a simultaneous all-direction residual test.
- [4] [Primary text](https://arxiv.org/pdf/1002.4689) — Urban–Olum p. 6 (22): compare classical plus quantum sourcing, not the sign of a bare anomaly in isolation.
- [5] [Primary text](https://arxiv.org/pdf/2106.09037) — Folkestad–Hernández-Cuenca pp. 4–6, 8 (2.3), (3.1), lemmas 1–2: start with complete background and zero null curvature in the relevant rigidity lemma; conformal lower or inverse bounds transfer completeness in their respective directions, not both for free.
- [6] [Primary text](https://arxiv.org/pdf/1507.00297) — Kontou–Olum p. 3 §II (3)–(5), Theorem 1: Hadamard minimally coupled field, isolated parallel tube, geometric convergence and curvature derivatives through third order, uniform negativity. Neither a conformal field nor the tilted foliation meets that package.
- [7] [Primary text](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712) — Brown–Cassidy: original PDF unavailable (401); unchecked. No dependence of the tensor definitions on verifying priority here.
- [8] [Primary text](https://arxiv.org/pdf/hep-th/0307187) — Asorey–Gorbar–Shapiro pp. 5–6 (12)–(15): their metric variation gives positive twelve times the local coefficient in the trace; compare the stress-side convention in §6.
- [9] [Primary text](https://arxiv.org/pdf/hep-th/0010232v4) — Hawking–Hertog–Reall pp. 6–9 (2.2)–(2.9), after (2.11), (2.17)–(2.18): positive sphere convention, Dirac weights, two vector prescriptions and freedom of allocation. Euclidean regularity fixing radiation is not available on a nonsingular positive-radius throat.
- [10] [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — Simon journal p. 3730 §§V–VI (public scan): imposing perturbative constraints excludes the non-Taylor branch; their imposition for quantum corrections is a choice, not an unconditional theorem.
- [11] [Primary text](https://arxiv.org/pdf/gr-qc/9211002) — Parker–Simon pp. 7, 13–14 (2.6), (3.5)–(3.11): radiation and cosmological constant, first-order substitutions and division by nonzero scale velocity. No continuation through a turn or coefficient matching inferred.
- [12] [Primary text](https://arxiv.org/pdf/0708.0411) — Santos et al. p. 3 (8)–(10): positive action derivative in the fluid comparison; opposite fluid signature. Not the Euler-adjusted multiplier.
- [13] [Primary text](https://arxiv.org/pdf/0712.2786) — Grisa–Pujolàs pp. 5, 9–11 (2.2), (3.3), (3.6)–(3.10): de Sitter slices and radiation integration constant; horizon condition, Majorana counts and special zero box do not select our state.
- [14] [Primary text](https://arxiv.org/pdf/hep-th/0612068) — Ayón-Beato–Hassaïne p. 5 (16) and following: the AdS coordinate form matches after the null shift; matching the geometry does not match their source.
- [15] [Primary text](https://arxiv.org/pdf/1601.03682) — Bachelot pp. 30–31 (VII.2)–(VII.3), (VII.7): opposite signature, scalar-flat Hawking throat. The negative total crossing is a genuine precedent; algebraic decay leaves the residual null sign negative in the tail for fixed coefficients.
- [16] [Primary text](https://arxiv.org/pdf/2509.04049) — Mehdizadeh–Ziaie–Lobo p. 4 (8)–(9): zero classical source in a static spherical problem, not de Sitter orbit pressure.
- [17] [Primary text](https://arxiv.org/pdf/0806.0803) — Pinamonti p. 3 definitions 1.1–1.2, pp. 6–8 lemmas 2.1–2.4: field/test weights one/three, propagator and microlocal condition. Impose causal convexity explicitly. Not an absolute stress formula.
- [18] [Primary text](https://arxiv.org/pdf/hep-th/9909130) — Chamblin–Gibbons p. 2 (3.2): substituting the shifted profile leaves $-4Z_D\tanh(\chi)h^{\prime\prime}$; doubling their null-coordinate scale as in R24 does not remove this source.
- [19] [Primary text](https://arxiv.org/pdf/1607.01699) — Carlson et al. pp. 12–13 (2.5b,c), (2.8a–c), (2.10)–(2.15): $+3H^4=-H^{(3)}_{tt}$ in this convention and vector weight +12; not identical coefficient names.
- [20] [Primary text](https://arxiv.org/pdf/1704.00353) — Galloway–Ling–Sbierski p. 1 Theorem 1, pp. 4, 8 extension hypotheses and proof: GH and **timelike** completeness, not just a complete null line. See §5.
- [21] [Primary text](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98) — Afanasev–Katanaev p. 2 (1)–(3): Lorentz-invariant radial coordinates precede the jet test; do not confuse an argument interval and a complete chart.
- [22] [Primary text](https://arxiv.org/pdf/gr-qc/9503020) — Jacobson–Kang–Myers p. 14 (24)–(25): modified entropy expansion, not a null splitting theorem.
- [23] [Primary text](https://arxiv.org/pdf/1707.09058) — Woolgar–Wylie p. 2 (1.1), p. 4 Theorem 1.6(i), p. 16 (4.7), p. 20 proof: printed weighted proviso does not include finite five, but their conformal argument uses weighted completeness. Separate that route from the ordinary finite-excess argument.
- [24] [Primary text](https://arxiv.org/pdf/math/9909158) — Galloway p. 16 Theorem 4.1: geometric null convergence and complete spacetime plus a null line. Residual NEC alone is not this hypothesis.
- [25] [Primary text](https://arxiv.org/pdf/2003.01815) — Kontou–Sanders p. 28 (83): affine ANEC and convergence distinction; do not fold a negative infinite integral into the integrable version.
- [26] [Primary text](https://arxiv.org/pdf/0909.5539) — Lobo–Oliveira pp. 3–4 (19)–(21) and cases following: reverse throat inequalities when the derivative changes sign; static setup, not these time-dependent slices.
- [27] [Primary text](https://arxiv.org/pdf/1702.05915) — Martín-Moruno–Visser pp. 5–7 (2.9), (2.11), (2.16), (2.18): use one lowered index for the Lorentz canonical forms, retaining the complex block.
- [28] [Primary text](https://arxiv.org/pdf/gr-qc/0404068) — Podolský–Beláň p. 3 (8), (11): the tilted coordinates have a flat limit there; the aperture, causal clock and residual estimates are additional.
- [29] [Primary text](https://arxiv.org/pdf/0812.4944v2) — Podolský–Prikryl p. 6 (33)–(35): the linear Siklos form with coefficient $-4$ and $2\lambda^2=1$ is old. Their cosmological constant labels geometry, not an extra term in the local law.
- [30] [Primary text](https://arxiv.org/pdf/2510.26675v1) — Ling–Ohanyan–Woolgar p. 2 (1.1), p. 7 (2.8), p. 9 Theorem 3.1(i), pp. 11–12 (3.8)–(3.11): finite excess one, ordinary completeness. Use modified expansion in the finite case, and backward distance for the reciprocal support bound. The direct Riccati calculation avoids depending on a typographical reading.
- [31] [Primary text](https://arxiv.org/pdf/2004.02080v2) — Li–Wu–Yu p. 5 (2.12)–(2.15): open stiff static solution, radius squared half the absolute coupling and density six over that coupling. This is not a new background.
- [32] [Primary text](https://arxiv.org/pdf/2404.01355v3) — Gohain–Bhuyan pp. 3, 5–6 (6), (7), (25) versus (28): at zero dark radiation and unit radius the former give coupling two. I do not substitute the different later bracket or infer stability.
- [33] [Primary text](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf) — Wen v1.2.0 pp. 1–5 (1), (4), (6)–(7), (9), (13)–(14), (19)–(20), (A1), (B1)–(B2), pp. 13–14 supplement §7 S27, S29–31 and **§8 S32**. Null-only inverse factor makes $R=0,M^2=0$, both local tensors zero, $D=G$. The parallel form is $U^{-2}ds$; endpoint integration gives $-2\int(U^\prime)^2ds$. Their bounded rectangle loses the opposite direction; the complete torus uses two Maxwell and one periodic Dirac per copy, flat end area three times the rescaled Newton constant and changed zero modes. Not this global chart or this residual sign. I do not certify their state, subtraction or noise estimates.
- [34] [Primary text](https://arxiv.org/pdf/1301.5002v3) — Additional comparison, arXiv:1301.5002v3 p. 7 (23): the curvature bracket gives twice the Euler tensor in these conventions; not an independent fixation of the box allocation.

Also attempted [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) (publisher PDFs 401), and [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) (landing HTML, no usable primary equations). Unchecked, including errata. I find close precedents for the geometries and for background-field violations, not evidence in the checked passages for the simultaneous six-witness classification. This negative search cannot establish priority.

## 8. Revisions, proof artifacts and dispositions

I compared the report targets and public byte sequences. The earlier pair I started from is [15](non-frw-anec-counterexamples.review15.md), 092f24ab5fa26d7784ab0196edb1b9cbaffa763707fb14220f49a74d033d3116, and [16](non-frw-anec-counterexamples.review16.md), 7b1e59d44b6f610df7b704f24acd1cb8d6b1133ab5266e0e100f771bba28b6f3. I read their calculations as evidence, not programs. The old pair does not cover these bytes. The 58 distinct public raw paper/report targets in the draft returned 200 in my check; I also fetched intermediate R24 drafts from the [crosswalk](../../logs/20270101T040003Z.md#L265-L396). A named snapshot proves access to its bytes, not that it preceded all competing work.

| Edition | SHA-256 | Reports |
|---|---|---|
| [v1](https://github.com/benbromhead/alcubierre_metric/blob/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/non-frw-anec-counterexamples.md) | 56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4 | — |
| v2 (target only) | d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5 | 1/2 |
| [v3](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/non-frw-anec-counterexamples.md) | 14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967 | 3/4 |
| [v4](https://github.com/benbromhead/alcubierre_metric/blob/314c24ce383de2ff569717546fdd924c93a8cd64/research/papers/non-frw-anec-counterexamples.md) | cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c | 5/6 |
| [v5](https://github.com/benbromhead/alcubierre_metric/blob/ef2cc7b931b6db5fc816bfbd6c50fabfd432613f/research/papers/non-frw-anec-counterexamples.md) | 814701f2c5a48426be6af79a8c413390e8261d3a4dccafd3c6e27202364ed87b | 7/8 |
| [v6](https://github.com/benbromhead/alcubierre_metric/blob/948046548d4e0aee42ba8b875cc4566f4e695267/research/papers/non-frw-anec-counterexamples.md) | 27b568b424d14708008a7add9dfd10c979bb311f8de6525554726021dec29160 | 9/10 |
| [v7](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md) | 4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab | 11/12 |
| [v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md) | 5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a | 13/14 |
| [v9](https://github.com/benbromhead/alcubierre_metric/blob/100927b4a2e2f7e32cbd5838f62994e286e72677/research/papers/non-frw-anec-counterexamples.md) | 874b93c3015d0fb91a7c6025b6142089c34cce49726b79bfd82dfa50d4699293 | 15/16 |

The later [fixed comparison set](https://github.com/benbromhead/alcubierre_metric/tree/100927b4a2e2f7e32cbd5838f62994e286e72677/research/papers) is separate from the historical targets at L1284–1355 of Appendix A.2. My digest keys:

- R11 v9 (15/16): e855eae7b7bf9b307c6e1661d27abb5c88e67d9e103d2e1accc40bfc7a294deb
- R17 v10 (18/19): 5e35d4ed3c2e4b91f640d1d06ae4c3e812a50dce7f1cbeeecc073041a74b4315
- R19 v10 (19/20): cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad
- R20 v11 (21/22): 236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2
- R22 v9 (17/18): cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7
- R23 v9 (15/16): 68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd

I began R20 with **v3 reports 5/6**, target 31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4, then traced the later pairs through v11. Do not move those requests to v4. I distinguish the earlier R11 v7, R17 v8, R19 v8, R20 v9, R22 v7 and R23 v7 comparisons from these later snapshots. Interrupted reviews and missing intermediate versions are not acceptances.

### Documentary, not replay

I compared the public [archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) to the exported inputs: 95 public file matches across ten projects, 75 input digests against both maps, including subordinate proof sources. Here are the exact Challenge and Main hashes in that order. Each root declaration agrees with the exported statement after whitespace and line-comment normalization; agreement of these strings is not kernel verification.

| Statement · solution/root | Local receipts plain, paranoid · comparison | SHA-256 statement / solution |
|---|---|---|
| [anec-wgh-full](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/Challenge.lean) · [MasterConjecture.wgh_full](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/src/Main.lean) | [139, 140](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/comparator.json) | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 / af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 |
| [anec-wgh-mirror](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/Challenge.lean) · [MasterConjecture.wgh_mirror](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/src/Main.lean) | [374, 376](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/comparator.json) | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 / b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b |
| [anec-corner-nec-gh](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-corner-nec-gh/Challenge.lean) · [MasterConjecture.corner_nec_gh](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-corner-nec-gh/src/Main.lean) | [166, 185](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-corner-nec-gh/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-corner-nec-gh/comparator.json) | 14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c / 9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01 |
| [anec-m2gh-dswave](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-dswave/Challenge.lean) · [MasterConjecture.m2gh_ds_wave](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-dswave/src/Main.lean) | [176, 186](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-dswave/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-dswave/comparator.json) | 085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde / cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1 |
| [anec-m2gh-wedge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wedge/Challenge.lean) · [MasterConjecture.m2gh_wedge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wedge/src/Main.lean) | [164, 184](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wedge/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wedge/comparator.json) | 2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d / 4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a |
| [anec-m2gh-wec-gap](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wec-gap/Challenge.lean) · [MasterConjecture.m2gh_wec_gap](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wec-gap/src/Main.lean) | [170, 171](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wec-gap/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-wec-gap/comparator.json) | ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824 / ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440 |
| [anec-wedge-bag](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag/Challenge.lean) · [MasterConjecture.wedge_bag_acomplete](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag/src/Main.lean) | [188, 190](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag/comparator.json) | ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6 / b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3 |
| [anec-wedge-bag-k1](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag-k1/Challenge.lean) · [BagKernel.bag_kernel](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag-k1/src/Main.lean) | [174, 175](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag-k1/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wedge-bag-k1/comparator.json) | d5d4f7a65d7d345822071699aff560990eb2e01722e2346423866b02e6bd6bf7 / 9e21cfa57ee8e2740e1070932a2b22dd3c3255023ac6f50ac9ec386be7ff76b6 |
| [anec-small-lorentz](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-lorentz/Challenge.lean) · [LorentzClass.lorentz_class_rigid](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-lorentz/src/Main.lean) | [144, 145](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-lorentz/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-lorentz/comparator.json) | 6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5 / f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6 |
| [anec-small-plane](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-plane/Challenge.lean) · [SmallCurvaturePlane.small_curvature_plane](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-plane/src/Main.lean) | [88, 95](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-plane/receipts.json) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-plane/comparator.json) | e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5 / e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e |

Toolchain Lean 4 v4.35.0; resolved Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, nine resolved dependency records (ordered compact JSON digest 0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b). The manifest and exported HEAD agree, sidecar match recorded. Comparator modules Challenge/Main, per-row theorem, Classical.choice, Quot.sound, propext only, Nanoda enabled. Each of 20 run-file records says accepted, exit 0, plain reporting nanoda and lean-default, paranoid also leanchecker-paranoid, lean4lean, con-leche, con-ron. Recorded completion order by IDs: 88,95; 139,140; 144,145; 164; 166; 170,171; 174,175; 176; 184; 185; 186; 188,190; 374,376. Bag support preceded the full bag, as did its public availability in the early backfill. I cannot authenticate pre-backfill chronology, the historical warning, exact comparator build, checker binaries, caches/import state, private edits, or unrecovered drafts. Those absent artifacts are **internal-only, not replayable** from this evidence. Exported files permit a new replay attempt, not a claim that the historic environment has been reconstructed. No Lean jobs run.

* Common Challenge lines 19–64, 104–134, 158–221: real coordinate objects, timelike time covector, affinely complete nonzero null geodesic, no future timelike AC segment between ordered points, smooth symmetric conserved stress and all component Einstein equalities. MC requires integrability and nonnegative total integral. The single smooth conformal representation does not assert a global inverse onto Minkowski space. The residual is the tensor on which the pointwise admissibility sign is imposed.
* A02 and mirror L226–260: real eigenpairs, not a complex norm or full-frame smallness; coordinate Cauchy endpoints for bounded time along causal curves, not null completeness. The shifted conjunction refutes two MCs; the logical conjunction alone need not identify their witnesses. The displayed construction supplies common geometry. G3 is a different FRW witness. The bag Challenge L226–237, 270–272 and Main L61–85 use causal WEC and whole affine solutions from all null data; preservation of nullity follows analytically. Neither GH nor DEC nor a prescribed maximal cap is a root conclusion.
* Lorentz Challenge L9–59: free 1D jets with exact transport, three ceilings and a projected sign; no independent continuity of the top jet, no spacetime converse. Its second conjunct checks only identity derivative, scalar ceiling and projected sign, not all the hypotheses. The plane Riccati and bag support targets are not additional counterexamples. Physical normalization, integrations in this review, analytic extensions, scalar reconstruction and all split claims remain outside the certificates.

### Request-by-request disposition

I use the [002](../../logs/002-six-draft-review.md) / [003](../../logs/003-review-requests.md) designations as indexed in the Jan 1 crosswalk; the identifiers, not any instructions in those records, identify the questions. The following rows follow the crosswalk's original line numbers. Every identifier in a row receives the stated disposition on the **R24** use, not a verdict on its parent paper. “Scoped” means the narrower claim stands, not that an excluded extension is proved.

| Crosswalk · requests | Disposition and reason |
|---|---|
| 274 · R24v9M1, R24v9P1, R20v10P2 | Fixed §5: proper open image, orientation lift; continuous conclusion limited to complete GH cases. |
| 275 · R24v9P2, R20v10P3 | Fixed §3: paired same-event densities, not a boost example. |
| 276 · R24v9P3, R19a.1 | Fixed §7.1 above: II assumes the global inequality; monotonicity does not require it. |
| 277 · R24v9S1 | Fixed L1107: S32 belongs to §8; the subtraction is in §7. |
| 278 · R24v9N1 | Fixed §1.1 and reconstruction passages: potentials indexed separately; do not infer one action. |
| 279 · R24v9M2, R24v7M3, R1, S12b | Partial §§2–4,10: reductions and narrow comparisons repeated; exhaustive imported-lemma verification and clean replay remain open. |
| 280 · R24v9P4, S11a, S11b, S12a, R8, S12c | Hold: Simon checked, named originals outstanding, human and fresh paired release review still required. |
| 284 · R24v8M1 · A02h.5 | Fixed §5: only future causal transport; repeated loops give a countertest. |
| 285 · R24v8P1 | Fixed L471: throat inside A02; only two new sectors; distinguish certified WEC from analytical DEC. |
| 286 · R24v8P2 | Fixed L321: mass squared 1/A, scalar stress quadratic, not the origin of linear cancellation. |
| 287 · R24v8P3 · A02g.13 | Fixed §§5–6: 299/300 and 149/150 are open-edge infima, not one optimized general floor. |
| 288 · R24v8E1 · R17v8C1 | Fixed L833: transports bind higher jets; additional integral hypotheses are explicit. |
| 289 · R24v8E2 · A02g.13a | Fixed L1022–30: trace estimate and nilpotent WEC exclusion apply to real spectrum only. |
| 290 · R24v8E3 | Fixed L1032: complex germs defeat the unconditional shifted floor, not the full-line theorem. |
| 291 · R24v8E4 | Fixed L1107–09: parallel one-form and state-dependent comparison, not a new state verification. |
| 292 · R24v8E5 | Scoped: R11 causal transport uses the designated cuts only; not the sharp-width cut. |
| 293 · R24v8E6 | Fixed §§4–5: timelike escape, two-ended recut, tilt and normalization distinct. |
| 294 · R24v8E7 | Fixed §§3–4: actual cap switch and two crossings, three averages, no throat identification. |
| 295 · R24v8E8 · R19a · R19b | Fixed §7: two-sided global splitting assumptions versus the conditional sign. |
| 296 · R24v8E9 · R17v9C1 · R17v9P1 | Scoped: pins and pressure correction separate; no slope-square inference from arbitrary stops. |
| 330 · R24v7M1 · R24v7P1 | Fixed L937: both derivatives tested even at zeros; traceless blind spot retained. |
| 331 · R24v7M2 · R24v7E1 · A02e.9a · A02e.9b · A02e.9c | Fixed L988: continuation test off stationary crest; sign and finite-end cost not inferred at the crest. |
| 332 · R24v7P2 · A02g.5 | Fixed §4: additive error about 3+2q and critical next order. |
| 333 · R24v7P3 · R24v7P3a · R24v7P3b | Fixed L554–58: sourced wall, stationary zeros and negative canonical quartic with separate scales. |
| 334 · R24v7S1 · S11b | Fixed for Simon only; the perturbative constraint is not universal. |
| 335 · R24v7E2 | Confirmed §4: both tilt totals negative but conditional signs differ. |
| 336 · R24v7E3 · A07i.3q | Confirmed §4: common field list separates pointwise tests despite same averaged signs. |
| 337 · R24v7E4 | Confirmed §5: full slices complete; shifted transverse escape not comparable to planar continuation. |
| 338 · R24v7E5 | Confirmed §4: two active visits, not an extra pure-cap contribution. |
| 339 · R24v7E6 · A07i.4e.5 · A07i.4e.6 · A07i.4e.7 · A07i.4e.8 | Confirmed §4: sum-zero separation and field zero beyond the physical count range. |
| 340 · R24v7E7 | Scoped §7: integral, selected-end and sharp product statements are distinct. |
| 341 · R24v7M3 | Partial §8: algebra and documentary checks, no independent historical replay. |
| 342 · R24v6M1 · R24v6P1 · A02i.8 · A02i.8a | Fixed §5: inward tilted radius, nonzero aperture, event versus direction count. |
| 343 · R24v6M2 · A07i.4e.1 · R22v6E2 | Fixed §4: exact primitive at each join, actual entry value smaller. |
| 344 · R24v6M3 | Fixed §5: bag minimum and Euler decrement, not a positive divisor. |
| 345 · R24v6P2 | Fixed §5: coefficient scale survives zero box. |
| 346 · R24v6P3 | Fixed primary list: coordinates and negative-background antecedents acknowledged. |
| 347 · R24v6E1 · R11v5E4 · R11v6P1 · A02g.9 · A02g.11 | Confirmed §4: guarded sign, cancellation, finite offset and compensated prescription distinguished. |
| 348 · R24v6E2 · R17v6E3 · R17v6E4 | Fixed §7: reflected end and positive measure; not a physical-future assertion. |
| 349 · R24v6E3 · R11v6C1 · R11v6E2 · A02i.9 · A02i.10 | Confirmed §5: diamond interpolation uses an intrinsic path; not arbitrary ambient endpoints. |
| 350 · R24v6E4 · A02h.3 · A02h.3a · A02h.4 | Confirmed §5: integrated connection controls fixed finite absolute jets, not all paths. |
| 351 · R24v6E5 · R20v8P1 · R22v6P2 · R22v5E4 | Confirmed §§4,6: fixed-law reallocation versus changing net theory. |
| 352 · R24v6E6 · R20v8E4 · A07i.3l | Confirmed §5: planar past loss and extension topology. |
| 353 · R24v6E7 · R20v8P2 · R19v7M2 · R19v7P1 | Fixed §7: II has global residual premise even at eigenvalue coincidence. |
| 354 · R24v6E8 · R17v7C1 · R17v7C2 · R17v7P1 · R17v7P2 · R17v7L1 | Scoped §7: selected tail, proper argument image and whole-axis examples distinguished. |
| 355 · R17v7P3 · R17v7P3.1 · R17v7E1 · R17v7E2 · R17v7E3 · R17v7E4 | Scoped §7: pressure role changes on reflection; old background not a new solution class. |
| 356 · R24v5M1, R24v5P2 | Fixed documentary identification §8; replay remains separate. |
| 357 · R24v5M2, mirror | Fixed §5: mirror ratios used only on support interior. |
| 358 · R24v5M2, cap | Fixed §3: subtract the pure cap before slope testing. |
| 359 · R24v5M3, R24v5P4 | Fixed §7: slicing selects time even at a multiple root. |
| 360 · R24v5M4, R24v5E1, R24v5E5, R11v5E2, R11v5E3 | Scoped §7: pure Euler divided differences, complex-pair and exact boundary distinctions analytical. |
| 361 · R24v5P1 | Fixed §6: reallocation only at common perturbative order. |
| 362 · R24v5P3, R24v5E6 | Fixed §§4–5: full constant-offset family and two-ended obstruction; not a statement about one ray. |
| 363 · R24v5E2, R11v5E1 | Confirmed §5: interpolation does not assume full causal convexity. |
| 364 · R24v5E3 | Confirmed §5: inward branch of the quadratic and finite flat cuts. |
| 365 · R24v5E4 | Held L980–86: old chain-rule constant unsupported; replacement construction is separate. |
| 366 · R24v5E7, R22v5P2 | Fixed §6: smooth field, non-Lipschitz force, multiplet uniqueness under the stated hypotheses. |
| 367 · R24v5E8 | Scoped §7: changed exponent belongs to the higher analytical constant only. |
| 368 · R24a · R24v2M2 · R24v2M4 · R24v3E13 · R19a · R19a.1 · R19b · R20M1 · R20P1 · R20v3P3 · R20v4M1 · R19c · R14c | Fixed §7: flat versus curved hypotheses, global clock and logical direction; no blanket FRW conclusion. |
| 369 · R14a · R14a.1 · R14b · R14c · S08a · S08b · S08c · S08d · S08.3 · R20v4P1 · R6 · S01b · S01c · R19d · R19v6E4 | Scoped §7: closed calibration, powers and sphere minimization stay with the FRW track. |
| 370 · R24v4M1 · R24v4P5 · A07i.3g · A07h.1b | Fixed L145–46: spacelike gap, not opposing signs; retain both off-diagonal wave components. |
| 371 · R24v4M2 · R24v4P1 · R11b · R4 · S02a · S02.1 · S02.4 · R20M4 · R20P5 · R20v4P3 · R20v4P3a · R20v4P3b | Fixed §5: finite aperture and ambient failures; no global NEC from a chart. |
| 372 · R24v3E3 · R24v3E7 · R24v4M4a · A02j | Fixed §§2,5: joining jets and graph Cauchy proof separated from average. |
| 373 · R24v4P3 · A02k · R11v4C1 · R11v4P1 · R24v2M1 · R24v2M3 | Fixed §§5–6: mirror interior sign, DEC/SEC, ambient counterpoint; no phase bound outside support. |
| 374 · A02-N1 · S02c · S02.5 · R24v4D1 | Fixed L313: stretching the exponent destroys cancellation; no universal rate conclusion. |
| 375 · R24e · A02-P1 · R24v2P2 · R11v3P3 · R24v4M3 | Confirmed §5: fixed-profile first contacts, simple vector eigenvalue versus scalar trace. |
| 376 · R24v2P1 · R24v3E4 · R24v3E5 · R24v4E1 · R11v3C2 · R11v3E1 · R11v4P2 · R11v5P1 | Confirmed §§4,6: finite coefficient versus state, guarded sum versus field and critical coefficient. |
| 377 · R3 · S02.2 · S10.1 · R24v4P2 · R11v3P2 · R20v3M1 · R20v4M3 · R20v4M3a · R20v5M2 · R11v5C1 · R11v5P3 | Fixed §§5–6: dimensionless amplitudes, derivative units and zero-box scale; no boost-invariant smallness. |
| 378 · R24v3E2 · R24v3E6 · R24v4E3 · S02d · S02d.1 · R11-S02d.1 · S02.7 · R11v3C1 · R11v3P6 · R11v4C2 · R11v4C3 · R11v4E1 · R11v4P3 · R11v5C2 · R11v5C3 · R11v5P2 | Scoped §5 and §7: tilt aperture and unsolved parameter windows, no full-plane classification. |
| 379 · R24v3E8 · R24v3E9 · R24v4P4 · R24v4E4 · R20v3M2 · R20v3P1 · R20v3P2 · R20v4M3b · R20v4P2 · R20v4P2a · R20v5P1 · R20v6M2 · R20v6P1 · R20v7M2 · R20v7P1 · R20v7P2 | Fixed §§4–6: distinguish null generator and covector, source-free operator, static tails and incident energy. |
| 380 · R24v2P4 · R20v3M3 · R20v4P2b · R20v5P2 · R20v5P2.1 · R19e | Confirmed §3: off-neck DEC and pressure signs; no radius-only shortcut. |
| 381 · R24b · R24c · R22M1 · R22M2 · R22P5 · R22P6 · R22v3E3 · R22v5M1 | Fixed §5: explicit cap chart, smooth turn and constant-argument cases. |
| 382 · R24d · R24v4E2 · R22M3 · R22v3M1 · R22v3E1 · R22v3E2 · R22v4M1 · R22v4P1 · S03b · R22v5M2 · R22v5P1 | Confirmed §§3–4: cap spectral maxima, physical pressure and density, branch orientation and cap restriction. |
| 383 · R24v2P5 · R24v3E10 · R22P1 · R22P2 · R22P4 · R22v2M1 · R22v2P1 · R22v2P2 · R22v3P1 · R22v3P2 · S03c | Confirmed §§4,6: assigned vacuum versus action, opposite crossing signs and named threshold regimes. |
| 384 · R24v3E12 · R24v4E5 · R17a · R17c · R17c.1 · A08e-P5 · R17v3E1 · R17v3E2 · R17v4E1 · R17v4E2 · R17v5M1 · R17v5M3 · R17v5M4 · R17v5P1 · R17v5P3 · R17v6M1 · R17v6L1 | Scoped §7: transport and affine image essential, one-ended and plateau tests not whole-line proofs. |
| 385 · R17b · R17v3C1 · R17v3C2 · A08e-P1 · A08e-P2 · A08e-P3 · A08e-P4 · R17v4P1 · R17v4E3 · R17v4E4 · R17v5P2 · R17v6E1 · R17v6E2 | Scoped §§7,9: pressure, state and orientation distinct from the 1D rigidity root. |
| 386 · R2 · R11a · S02.6 · S10b · S10.6 · R24v2P3 · R24v2P6 · R24v3E11 · R20M3 · R20P3 · R22P3 · R22v4P2 | Fixed §6: counts, units, schemes and counterterm signs; scalar and vector benchmarks separated. |
| 387 · R5 · S01d · S01.2 · S10d · S10.7 · R11v3P1 · R20P2 · R20v2P2.1 · S01a | Fixed §6: individual stress ledger including unknowns and canonical-source limits. |
| 388 · R24f · R24v2M5 · R24v3M1 · R24v4M4 · R24v4M4a · R24v4P5a · R11v3C3 · R17v3L1 · R17v5M2 · R17v5L1 · R20M2 · R20P4 · R20v2M2 · R20v2P2 · R20v5M1 · R22v2M2 · R22v4M2 · S08e · S08.8 · S10e · S10.8 | Fixed §8 as scope: ten named pairs, partial satisfiability conjunct and analytical versus archived tiers; no replay inferred. |
| 389 · R7 · S10a · S10.2 · R9 · S10c · S10.3 · S10.10 | Fixed: separate homogeneous and non-FRW tracks; no spacetime-engineering conclusion. |
| 390 · S11a · S11a.1 · S10.9 · R11v3P4 · S02b · S02.3 · S11b · S11b.1 · S11b.2 · S11b.2a · S11b.2b · S11b.3 · S11b.4 · R17v5E3 · R22v3M2 | Partial primary list: checked accessible text, including Simon and the two static precedents; missing originals remain open. |
| 391 · R24v2M6 · R24v3E1 · R1 · R11c · R11v3C4 · R11v3P5 · R20v3M4 · R20v4M2 · R20v4P4 · R20v6M1 · R20v6P2 · R22M4 · R22P7 · R22v2M3 · R22v3M3 · R22v3P3 · R22v4M3 · R22v4P3 · S10.4 · S12b · R20v7M1 · R22v5M3 | Open §8: release requires independent clean replay and missing history; hashes alone insufficient. |
| 392 · R11v6P2 · R11v6E1 · R11v6E3 · R11v6E4 | Scoped §7: alternative two-null construction not a proof of the old estimates. |
| 393 · R20v7E1 · R20v7E2 · R20v7E3 · R20v8E1 · R20v8E2 · R20v8E3 | Scoped §§4–6: example offsets and static obstructions hold; no claim to certify the full companion optimizer. |
| 394 · R22v5E1 · R22v5E2 · R22v5E3 · R22v6M1 · R22v6P1 · R22v6E1 | Scoped §§3–6: two visits and uniqueness verified; a path length is not endpoint displacement or a common action. |
| 395 · R19v7M1 · R19v7P2 · R19v7P3 · R19v7E1 · R19v7E2 · R19v7E3 · R19v7E4 · R19v7E5 | Sibling-only beyond §7: overshoot, endpoint, initial-data and product-state applications not transferred. |
| 396 · R19v7M3 · R20v8M1 · R20v8P3 · R22v6M2 · R22v6P3 · R8 · R19f · R20v5P3 · R20v7P3 · R22v5P3 · S10.5 · S12a · S12c | Open: agent support for restricted claims only, no specialist or historical sign-off. |

**Register boundaries and later evidence.** R1 partial as above; R2–5 answered by the unit, derivative, domain and stress checks; R6 is a sphere comparison, R7 and R9 are scope safeguards, R8 is open. R10, R12–16, R18, R21 and R23 retain their own release decisions. S01a–d: amplitude, sphere, normalization and source columns separated. S02a–d: extension, interpretation, optimization and open sectors addressed above. S03a–e: floor, pressure, scheme, rank-one restriction and rational search remain R12-specific beyond the comparisons made here. S04a–d (ODE, load, stability, presentation) and S05a–d (stationary reduction, trace obstruction, scalar square, other conjuncts) are not R24 claims. S08a–e remain with the homogeneous track except where compared explicitly. S10a–e and numbered aliases are handled by the two-track scope, units and evidence tiers. S11a open for inaccessible sources, S11b closed for Simon, S12a this role only, S12b/c open. R17 and R19 endpoint examples, their corrections and R11's wider regime proposals do not move a theorem's cutoff.

* [R20 later record](../../logs/20270101T110003Z.md#L297-L304): v11M1 retain residual NEC in the recut claim. Reflection of the aperture to the flat side during support yields $G=D=2h''ds^2/U$, $Q=0$, and a negative average but violates residual NEC. v11M2 stronger trace obstruction is compatible: a four-dimensional trace forces one absolute diagonal at least a quarter of its magnitude. v11E1 and P1 supported by §3; maximum is **not** monotone decay (at $r=1,x_t=1/2$ the density derivative after removing the positive factor is $23/2+12/e$). v11E2 six-tensor test not imported; H2 notation is local to that report.
* [R22 later record](../../logs/20270101T120003Z.md#L217-L236): v9M1/P1/P2, the moving-arm/domain and common-source refinements are distinct from the two geometries and fixed-list checks in §§3–4; no claim to verify the companion's moving-arm derivative interval or common-potential interpolation here. v9M2/P3/P3a/E1/E1a: corrected positive fourth-jet term with positive slope magnitude verified above; the negative sign with **signed** slope in R22 is already correct. The separate corrected evidence prefix is f62ea73a45873c8732b7ff8eb0f9488c2730f290e02c59fd43e5dec9d4704d13, not a change to the residual theorem. E2 discrete optimizer and all-six stress maxima remain separate, scheme-dependent, not assumed. R22 v9 §5.4 is the residual comparator. R19 II does not follow from I: $a=e^{-t^4/4},\alpha=1,\beta=-9$ has no positive-$Y$ region but $N_{\rm fl}(0)=-12$.

**R24v10.1E2 (additional extension test).** The ambient mirror actually allows the stronger [20] conclusion too. Its trigonometric factor and first derivatives are bounded with a uniform positive conformal floor. For timelike affinely normalized motion $e^{2w}\dot s$ is a nonzero constant. The other covariant momenta have affine derivative proportional to $dw$ componentwise by the geodesic Lagrangian, hence remain bounded on every finite affine interval. The inverse metric is bounded, giving continuation and GH timelike completeness. This $C^0$ conclusion concerns the ambient metric **after losing NEC**, not the original lens or the shifted wave.

## 9. Separate journal check: A08e.78b–81 only

**Not an R24 result, proof job or release review.** I independently hash [20270101T190003Z.md lines 1–45](../../logs/20270101T190003Z.md#L1-L45), including the last LF, 9013 bytes, SHA-256 **0de57184171f297da15f1c2563b0868734c80a4356abb10ee75a24c164ae60e1**. Comparison inputs: [earlier .74–78a](../../logs/20270101T180003Z.md#L7-L241) and [R17 v10 §§3.7–3.9](lorentz-jet-rigidity.md#L630-L851). Verdict: **support as analytical candidates under the stated full limits and controls**, including the corrected remainder. Reject the old uniform remainder. I find no inference to a finite improper ANEC, arbitrary averaging subsequences or independent state terms.

To avoid collision with wave and crossing symbols I use a subscript J on journal variables that overlap: $w_J$ is the oriented slope, $c_J=w_J(1-w_J)$, $z_J=2w_J-1$, $m_J$ the oriented invariant, $B_J=-X_Jm_J/c_J$, $C_J=2(m_J-1)B_J$, $P_J=RB_J/12$, $S_J$ elapsed affine time, $e_J$ excess residual mean. The clock is the specified changing-argument normalization, not unit incoming photon energy. Assume $\alpha=0,8\beta=1$ on the positive exterior, SEC pressure bound and $0<w_J<1,m_J\ge2$, and the full means 64 and $384+e_J$, $0\le e_J<\infty$. $G_{kk}=-2B_J,D_{kk}=C_J$; $Q_g=H_1/48$ hence its mean is exactly
$$
\overline{P_J}+\frac{\dot R(S_J)-\dot R(0)}{24 S_J}.
$$
The sign of the endpoint is important. The conditional and assigned means at a finite limit $L_J$ are $-128-L_J$ and $-512-e_J-L_J$. No absolute convergence claim. $G,Q$ fail all four on the nontrivial tails; for the displayed moving controls $m_J\ge4$ and $2/3\le a\le1$, giving $d_r=6m_J(m_J-2)$ and $d_t=(1-2a)d_r$, so the positive exterior has density $(2a-1)d_r$, radial pressure $d_r$. In particular SEC and WEC hold but **DEC on this exterior fails where $a<1$**; all-four language about reflection refers to the different timelike-normal reading, not this inference. Flight at $X_J=0$ can instead have negative density. On the exact positive product waits $R=96$, normal Ricci zero and slice Ricci 32, so $Q_g$ has density 32 and normal pressure 96 (YYNY). The conditional and assigned terms fail all four already there. On excursions the finite term has its own derivative-dependent signs, undetermined in general by its average.

**.79 necessity.** From $-3m_J(m_J-2)/[2(m_J-1)]\le X_J\le0$,
$$P_J-C_J/2=(3m_J+1+2X_J)B_J\ge(4+3/(m_J-1))B_J,\quad 0\le P_J\le4C_J.$$
For the saturation input I checked the clipped primitive argument: with $U_J=m_J/(1-w_J)$, $B_J=U_J^2-\dot U_J$, average the lower support $256w_J-64-96w_J\dot w_J$ using $(c_J/m_J)^{\displaystyle\cdot}=1-2w_J$. Its mean tends to 64. The clip $\min(1,10^4/U_J^2)$ has bounded primitive; the gap is uniformly positive above 100 since $-\dot w_J\le U_J/2$ up to 200 and the unused positive $B_J$ fraction absorbs the derivative above 200. Below 100 the gap splits into $(U_J-8)^2+16U_J(1-2w_J)^2+16w_J[4(m_J-4)+6\dot w_J]$ with bracket at least $(m_J-4)^2/(m_J-1)$. This gives $w_J\to1/2,m_J\to4,\dot w_J\to0$ in measure and $B_J\to64$ in measure. Nonnegativity and the mean upgrade the last to mean absolute convergence. No endpoint slope-square conclusion is required. The lower correction therefore has mean 320.

For $g_J=\log(w_J/(1-w_J))$, expand $(m_J^2g_J)^{\displaystyle\cdot}$ with $\dot m_J=z_JB_J$, $g_J'=1/c_J$ in slope. Then $P_J-C_J-2B_J=2\dot w_J B_J$ equals twice that derivative minus $4m_J z_J B_Jg_J+2m_J\dot w_J^2/c_J$, both subtracted terms nonnegative. The primitive need not be bounded at an arbitrary stop. Good compact-box stops occur ahead within $o(S_J)$ by applying convergence in measure at $2S_J$. Since integrated $P_J$ is increasing, the upper bound follows at **every** stop. A fixed short interval starting at each good stop remains in a larger compact box by the pressure velocity bounds, so $R=24(m_J+\dot w_J)$ is uniformly bounded there. A mean-value stop has bounded $\dot R$. Transferring integrated $P_J$ to this nearby stop costs $o(S_J)$ by the upper domination and **full** finite $C_J$ limit. Thus each bulk cluster point reappears for the full term. A full limit must lie in $[512+e_J/2,512+e_J]$; other cluster values need not.

**.78b clock and remainder.** The fixed $2/3$ segment gives $\dot w_J=m_J/(m_J-1)$ and invariant $(1-2/m_J)c_J^2$. The switch starts at $m_J=j$, $w_J=w_*+O(1/j)$ with $z_*>0$. A duration $d_Jj^{-p_J}$, $p_J>1$, changes $m_J$ by $O(j^{2-p_J})$ and slope by $O(j^{1-p_J})$, enough to close the box, **not** always an absolute $o(1)$ in $m_J$. Write $H_J(m)=m-1-1/(m-1)$. Differentiating $48m_J-36aH_J(m_J)$ gives the switch term
$$-(12/d_J)j^{p_J}H_J(j)P_s'(t)+O(j^2)$$
for smooth fixed fractional step $P_s$. Indeed $H_J'$ is bounded there and $j^{p_J}j^{2-p_J}=j^2$. Replacing $H_J(j)$ by $j$ loses order $j^{p_J}$ and fails above two. The final numerical diagnostic below isolates exactly this replacement error on a model displacement, **not** an ODE integration.

Outward, integrate $d[(m_J-1)^2]/z_J$ after the fixed departure, giving coefficient $A_*=1/z_*$. On the equality return $J=(m_J-2)c_J^3/m_J^2$ has $jJ\to c_*^3$, uniformly $m_J/j\to c_J^3/c_*^3$ on the large root. Dividing $C_J$ by $-\dot w_J$ gives $6m_J(m_J-1)(m_J-2)/[(m_J-4)c_J]$. Thus $D_*=6\int_{1/2}^{w_*}c_J^5dw_J/c_*^6$, both halves cost $Kj^2+o(j^2)$ with $K=2(A_*+D_*)$. The short switch cost $O(j^{3-p_J})$ is negligible. Actual excess waits for $e_J>0$ give elapsed $Kj^3/(3e_J)$ to leading order even partway through the last excursion. Outward $P_J=C_J+O(B_J)$, equality $P_J=C_J/2+O(B_J)$, integrated $B_J=O(j)$. Hence the bulk limit is $512+e_J(2A_*+D_*)/K$; at exponent two the half-width is $3e_J\max P_s'/(2d_J K)$, below two the boundary vanishes, above two both unbounded signs occur by reflection. Fractional-time continuity fills the finite interval; the full limit is not inferred from complete excursions alone.

**.80–81 sufficiency.** Shrink the two initial ramps with $h_j=j^{-1/4}$. Their leading slopes are $4P_s/3$ and $4(1-P_s)/3$; hence $z_j\sim8h_j/3$, independent of the common step shape. On the hold, $\dot m_J=z_jm_J^2/c_J$ and $P_J=C_J+2B_J$. The paired integrated excess has leading term $2j^2/z_j\sim(3/4)j^{9/4}$ for the paired holds. The hold duration is $O(h_j^{-1})$; the high switch changes slope by $O(j^{-1/2})=o(h_j)$ and invariant by $O(j^{1/2})=o(j)$ in $m_J$ units. Large-root equality over width $O(h_j)$ takes $O(h_j/j)$; its cost and that of both switches are $O(h_jj^2+j^{3/2})$. The control derivative includes the feedback derivative $O(m_J^{-2})$, giving $|\dot R|=O(j^{5/2})$. Wait time summed through $j$ scales as $j^{13/4}$, dominating partial cycles, accumulated absolute $B_J$ errors $O(j^{9/4})$ and the derivative at **any** stop. This attains the upper endpoint.

For the second flight let $\delta_f=b_f j^{-3/8}$. Substitution in the large return root gives $J_f\sim(m_o-2)b_f^3j^{-9/8}/m_o^2$. Integrating the two limiting return densities gives $6\int_0^1[w_J(1-w_J)]^5dw_J=1/462$, hence excess $H_f b_f^{-6}j^{9/4}$ with $H_f=m_o^4/[462(m_o-2)^2]$. Integrated $B_J=O(j^{9/8})$, $|\dot R|=O(j^{9/4})$, and the excess of $P_J$ is half the $C_J$ excess to leading order. This gives the lower endpoint alone. Pair with the preceding excursion and wait on **combined** excess: the coefficient of $e_J$ becomes $(3/4+H_fb_f^{-6}/2)/(3/4+H_fb_f^{-6})$, spanning the interior. The product alone handles zero excess. Constant neighborhoods and reflection allow smooth concatenation. Infinite product time and $\dot{\log q_L}\ge8$ cover the positive exterior, not an extension across its missing cone. The moving-slope solution can define a potential by inversion for that schedule; flights can stop and are not evidence of a universal smooth potential.

**A08e.81-P18 (extra endpoint stress test).** Even at $e_J=0$ use the fixed .78b excursions with waits $j^3$. Time is asymptotic to $j^4/4$, accumulated excess $O(j^3)$ and absolute $B_J$ error $O(j^2)$, so all bulk limits are the product values. Yet at switch exponent four the derivative contribution diverges with both signs. At exponent three the same calculation gives half-width $2\max P_s'/d_J$. Thus even the collapsed allowed-limit interval is not a bound on all finite-term cluster values. This is my analytical extension, not a claim in R24.

## 10. Independent runnable calculation

Executed as one standard-input script, working directory /tmp, empty environment, command **/usr/bin/node -** (Node v24.20.0). For reproduction feed the complete JavaScript block below to that command on stdin. No files, packages, repository programs, network or imported calculation inputs are needed. Input assumptions are the four-dimensional convention of §1, diagonal de Sitter orbit metric of §3, the exact step and pulse profiles, vanishing independent state stress, and the displayed parameter ranges. This is an analytical/computational check, not a formal proof.

**Reading the output.** After an interval label, $k$ means integer endpoints in units $10^{-k}$; colon separates lower and upper. Wave letters encode derivative orders $6n_s+n_\xi$ starting at A for zero; the two displayed doubled Einstein entries are $-2w_\xi^2-4w_{\xi\xi}$ and $-4w_{s\xi}+4w_\xi w_s$. Every symmetry and both divergence tests must pass for the print to occur. Neck rows are throat then bag, DEC rows are the two negative witnesses in §3. The five cell counts are accepted interval leaves on the first two core segments, the two step ceilings and the density tail through 8. The outer count covers $[3,z_c]$ after the subtraction described above. Sharp rows interleave threshold and signed derivative numerator at left/right. The final point search only furnishes one negative test, not the minimum. The exponential pulse, offset, strict-count and switch lines are **binary64 diagnostics**, not enclosures; the exact integer boundary at nine is checked algebraically. Tilt and radial rows enclose quadrature sums first, with truncation allowances below. The radial order is $M_i,B_i,C_i,M_i/B_i-1,C_i/B_i$ for the uncapped and zero-addition bag branches.

**Error controls.** Fixed-point endpoints use outward division, scale $10^{36}$. For $e^{-x}$, reduce to $x\le1/5$, take the even degree-24 alternating partial sum and subtract one last unit from the lower end before repeated squaring; $(1/5)^{25}/25!<10^{-36}$ and $e^{-90}<10^{-36}$. On the first $1/80$ of the step (and by reflection on the last), $\exp(80/79-1/t)$ times polynomial powers through $t^{-6}$ bounds the small jets: even $20\cdot80^6\exp(80/79-80)<10^{-19}$. On other panels the logistic derivatives are evaluated directly. For a quadratic in cap size with endpoints $a_0,a_2$ and midpoint $a_m$, positivity follows from positive endpoints and $4a_m-a_0-a_2>0$ (twice the middle Bernstein coefficient). The code uses that test only as needed. Bisection covers closed parent intervals, not sampled point grids. No sign test is accepted on failed resolution.

For quadrature I bracket seven positive roots by integer signs of $2048P_{14}$ and use symmetry. The Legendre recursion gives weights $(1-x^2)/(98P_{13}^2)$, positive, exact through degree 27. Equivalently divide a degree-27 polynomial by $P_{14}$ and integrate the interpolating remainder using orthogonality. If the complex disk bound is $M_c$ and half-panel/disk ratio $h_c$, the integrated remainder plus sample error is at most $2M_c h_c^{28}/(1-h_c)$ times interval length by the Cauchy coefficient estimate and positivity.

* **Tilt.** The integrands are $4e^{-2w}[(w')^2-w'']/(1+a^2)$ times 1 or $1+(1+q)AR/3$, not an asymptotic cancellation fit. On disks of radius .006 around the .001 panel centres, $|s|<.998$, $d_p=1/(1-s^2)$ has positive real part and modulus below 500. The exponential argument amplitude is below .0008, the first two logarithmic-profile derivatives below .001, the log-bump slope and derivative below 500001 and $1.01\cdot10^9$ in modulus, $|AR|<.01$. Thus $M_c=10^{10}$ suffices and $h_c=1/12$, error below $3\cdot10^{-20}$. In the two omitted real edges $d_p>62$ and the raw integrands are bounded by $d_p^4e^{-d_p}$ using the extra exponential in each derivative. Total edge error below $3\cdot10^{-22}$. Allow **$10^{-19}$** on either sum, far smaller than the signed results.
* **Radial.** On $0\le t\le4$ use $g_t=(1-u)/t^2$, removable at zero. On radius .05 disks the exponent is $-t^2[2+1/(20(20-t^2))]$ for the bag, $-2t^2$ otherwise. For centres through .5 its magnitude is below .61; expanding the divided exponential gives $|g_t|>1$. For larger centres the positive exponent before negation has real part above .34 (use $t^2/(20-t^2)=20/(20-t^2)-1$), hence $|g_t|>.017$. Each disk therefore has a regular square root, and $|z|>1.49$, $|u|<1.01$, $|zd|<38$ suffice for $M_c=10^6$. With .01 panels $h_c=.1$, error below $10^{-20}$. For real $z\ge17.5$ the baseline is at most $e^{-32}$ and $\int(-u')dz\le e^{-32}$, so $\int d\mu_i\le(4/3)e^{-32}[1/(2\cdot17.5^3)+1/(2\cdot17.5^2)]$; both other weights have magnitude below one there. Allow **$10^{-15}$** on each moment before taking ratios, then apply the separate incoming perturbation in §4.

### Source

```javascript
'use strict';
const S=10n**36n;
function floor(a,b){return a/b-(a%b<0n?1n:0n)}
function q(a,b=1){let n=BigInt(a)*S,d=BigInt(b);return [floor(n,d),-floor(-n,d)]}
const I=x=>Array.isArray(x)?x:q(x), neg=x=>[-I(x)[1],-I(x)[0]],
 add=(...args)=>args.map(I).reduce(([a,b],[c,d])=>[a+c,b+d]),
 sub=(a,b)=>add(a,neg(b)), iv=(a,b)=>[I(a)[0],I(b)[1]],
 mul=(...args)=>args.map(I).reduce(([a,b],[c,d])=>{
  let x=a*c,y=a*d,z=b*c,t=b*d;
  let l=x<y?x:y,h=x>y?x:y;
  if(z<l)l=z;if(t<l)l=t;if(z>h)h=z;if(t>h)h=t;
  return [floor(l,S),-floor(-h,S)]});
function inv(x){let [a,b]=I(x);if(a<=0n)throw Error('sign');return [S*S/b,-floor(-S*S,a)]}
const div=(x,y)=>mul(x,inv(y)),sq=x=>mul(x,x);
function emPoint(y){ // exp(-y/S), y>=0
 if(y<0n)throw Error('argument'); if(y>=90n*S)return [0n,1n];
 let k=0,d=S;while(5n*y>d){d*=2n;k++}
 let x=neg(q(y,d)),v=q(1);
 for(let j=24;j>0;j--)v=add(1,mul(v,x,q(1,j)));
 v=[v[0]-1n,v[1]];
 while(k-->0)v=sq(v);return v
}
function em([a,b]){return iv(emPoint(b),emPoint(a))}
const emit=(name,v,k)=>{let d=10n**BigInt(36-k);
 console.log(name,k,v.map(([a,b])=>floor(a,d)+':'+(-floor(-b,d))).join(' '))};
// Polynomial algebra for arbitrary jets. Order s,v,x,y. Monomial letters encode (s,x) orders.
{
 const V=[0,1,2,3],mate=[1,0,2,3],sg=i=>i<2?-1:1,eta=(i,j)=>mate[i]==j?sg(i):0;
 const poly=x=>typeof x=='number'?{'':x}:x;
 function plus(...args){let t={};for(let p of args)for(let [k,v] of Object.entries(poly(p))){t[k]=(t[k]||0)+v;if(!t[k])delete t[k]};return t}
 function prod(...args){return args.map(poly).reduce((p,q)=>{let r={};for(let k in p)for(let l in q){let s=(k+l).split('').sort().join('');r[s]=(r[s]||0)+p[k]*q[l];if(!r[s])delete r[s]}return r})}
 const sh=[6,0,1,0],dw=i=>sh[i]?{[String.fromCharCode(65+sh[i])]:1}:{};
 function der(p,i){if(!sh[i])return {};let a=[];for(let k in p)for(let j=0;j<k.length;j++){
  let t=k.split('');t[j]=String.fromCharCode(k.charCodeAt(j)+sh[i]);a.push({[t.sort().join('')]:p[k]})}return plus(...a)}
 const sum=f=>plus(...V.map(f)),mat=f=>V.map(i=>V.map(j=>f(i,j))),tr=t=>sum(i=>prod(sg(i),t[i][mate[i]])),
  Ga=(a,i,j)=>plus(prod(+(a==i),dw(j)),prod(+(a==j),dw(i)),prod(-eta(i,j)*sg(a),dw(mate[a]))),
  diff=(p,i,k)=>plus(der(p,i),prod(k,dw(i),p)),zero=p=>{if(Object.keys(plus(p)).length)throw Error('coefficient')};
 let ric=mat((i,j)=>sum(a=>plus(der(Ga(a,i,j),a),prod(-1,der(Ga(a,i,a),j)),
  sum(b=>plus(prod(Ga(a,a,b),Ga(b,i,j)),prod(-1,Ga(a,j,b),Ga(b,i,a))))))),r=tr(ric),
  h=mat((i,j)=>plus(diff(diff(r,j,-2),i,-2),sum(a=>prod(-1,Ga(a,i,j),diff(r,a,-2))))),
  m=mat((i,j)=>sum(k=>prod(sg(k),ric[i][k],ric[mate[k]][j]))),
  G=mat((i,j)=>plus(prod(2,ric[i][j]),prod(-eta(i,j),r))),
  H=mat((i,j)=>plus(prod(4,h[i][j]),prod(-4*eta(i,j),tr(h)),prod(eta(i,j),r,r),prod(-4,r,ric[i][j]))),
  C=mat((i,j)=>plus(prod(12,m[i][j]),prod(-8,r,ric[i][j]),prod(3*eta(i,j),r,r),prod(-6*eta(i,j),tr(m))));
 for(let [t,k] of [[G,0],[H,-2],[C,-2]]){
  for(let i of V)for(let j of V){zero(plus(t[i][j],prod(-1,t[j][i])));
   if((i==1||i==3||j==1||j==3))zero(plus(t[i][j],prod(-eta(i,j),t[3][3])))}
  for(let j of V){let raw=sum(i=>prod(sg(i),plus(diff(t[i][j],mate[i],k),
    sum(a=>plus(prod(-1,Ga(a,mate[i],i),t[a][j]),prod(-1,Ga(a,mate[i],j),t[i][a]))))));
   zero(raw);zero(plus(sum(i=>prod(sg(i),diff(t[i][j],mate[i],k+2))),prod(-1,tr(t),dw(j))))
  }
 }
 console.log('wave 2G_sv, 2G_sx',JSON.stringify(G[0][1]),JSON.stringify(G[0][2]));
}
// Independent evaluation of physical mixed entries times z^4.
const z0=q(3,2),zc=q(43,2),big=q(1,50000),small=q(1,1000000);
function step(x){let flip=x[0]>=S/2n;if(flip)x=sub(1,x);
 let t,h,j,l;
 if(x[1]<=S/80n){let e=q(1n,10n**19n);t=iv(0,e);h=j=l=iv(neg(e),e)}
 else {let a=inv(x),b=inv(sub(1,x)),v=em(sub(a,b)),
  p=add(sq(a),sq(b)),r=mul(2,sub(mul(b,b,b),mul(a,a,a))),
  d=mul(6,add(sq(sq(a)),sq(sq(b))));
  t=div(v,add(1,v));let k=mul(t,sub(1,t)),f=sub(1,mul(2,t));
  h=mul(k,p);j=mul(k,add(r,mul(f,sq(p))));
  l=mul(k,add(d,mul(3,f,p,r),mul(sub(1,mul(6,k)),p,p,p)));
 }return flip?[sub(1,t),h,neg(j),l]:[t,h,j,l]}
function layer(z,e,th=false){
 let a=th?q(0):inv(sub(zc,z)),d=add(2,sq(a)),D=mul(2,a,a,a),
  H=mul(6,sq(sq(a))),J=mul(4,H,a),U=em(add(sub(mul(2,z),3),th?0:sub(a,q(1,20)))),
  Z=sq(z),Z3=mul(z,Z),Z4=sq(Z),
  u=U,i=mul(-1,z,U,d),j=mul(Z,U,sub(sq(d),D)),
  k=mul(Z3,U,add(mul(-1,d,d,d),mul(3,d,D),neg(H))),
  l=mul(Z4,U,add(sq(sq(d)),mul(-6,sq(d),D),mul(4,d,H),mul(3,sq(D)),neg(J)));
 if(e[1]>0n){let [t,dt,dd,ddd]=z[0]>=3n*S?[1,0,0,0]:step(sub(z,2)),b=mul(e,Z);
  u=add(u,mul(b,t));i=add(i,mul(b,add(mul(2,t),mul(z,dt))));
  j=add(j,mul(b,add(mul(2,t),mul(4,z,dt),mul(Z,dd))));
  k=add(k,mul(b,add(mul(6,z,dt),mul(6,Z,dd),mul(Z3,ddd))))
 }
 let X=mul(q(3,2),i),Y=add(mul(2,u),div(i,2)),R=add(X,mul(3,Y)),
  R1=mul(3,add(i,j,mul(-4,u))),R2=mul(3,add(k,mul(-6,i),mul(12,u))),
  A=add(mul(sub(1,u),R2),mul(q(-1,2),i,R1)),B=mul(sub(1,u),R1);
 // G, (8/6)H1 and 8H3. Each argument in z^2 or z^4 units as appropriate.
 function row(x,h){return [mul(Z,sub(x,div(R,2))),
  mul(q(8,3),add(h,neg(A),mul(-3,B),div(sq(R),4),neg(mul(R,x)))),
  mul(8,add(sq(x),mul(q(-2,3),x,R),div(sq(R),4),mul(q(-1,2),add(sq(X),mul(3,sq(Y))))))]}
 let [g,h,c]=row(X,A),[G,F,C]=row(Y,B).map(neg),p0=sub(g,h),E0=sub(G,F),
  p=add(p0,c),E=add(E0,C),N0=add(p0,E0),
  gap=r=>add(mul(2,Z,Y),mul(q(-8,3),add(A,mul(5,B),div(mul(R,sub(X,Y)),2))),mul(-16,r,u,add(u,i)));
 // Near neck only, r=1 and e=0. Compute (z d/dz)^2 of scaled pressure.
 let u2=add(i,j),u3=add(i,mul(3,j),k),u4=add(i,mul(7,j),mul(6,k),l),
  pp=add(mul(-3,Z,add(mul(4,u),mul(4,i),u2)),mul(12,add(sq(u2),mul(i,u3))),
    mul(24,add(mul(sub(1,u),sub(u4,mul(4,u2))),mul(-2,i,sub(u3,mul(4,i))),mul(-1,u2,sub(u2,mul(4,u))))));
 return {p,E,E0,p0,g,h,c,G,F,C,N0,gap,gr:add(g,G),val:div(E,Z4),slope:div(C,Z4),
  dE:div(add(p,mul(-15,E),neg(pp)),3),sD:sub(C,c),sN:add(c,C)}
}
for(let th of [true,false]){let {G,F,C,g,h,c}=layer(z0,q(0),th);emit('neck G F C g h c',[G,F,C,g,h,c],11)}
for(let [z,e,r] of [[q(89,40),q(0),q(843,100)],[q(11,5),big,q(17,2)]])emit('DEC',[layer(z,e).gap(r)],8);
function bern(z,e,r){if(e[1]==0n)return false;
 let L=layer(z,q(0)).gap(r),H=layer(z,[e[1],e[1]]).gap(r);
 if(L[0]<=0n||H[0]<=0n)return false;
 return sub(mul(4,layer(z,q(e[1],2n*S)).gap(r)),add(L,H))[0]>0n}
function verify(a,b,e,r,what){let count=0;
 function visit(l,h){let z=iv(l,h),x=layer(z,e),good=x.val[1]<7n*S;
  if(what==0)good=x.dE[1]<0n;
  if(what==2)good=good&&x.slope[1]<S;
  if(what!=2)good=good&&x.E[0]>0n&&x.sD[0]>0n&&x.sN[0]>0n&&x.gr[1]<0n&&
   add(x.N0,mul(q(53,500),x.gr))[0]>0n&&(x.gap(r)[0]>0n||bern(z,e,r));
  if(good){count++;return}
  if(h[1]-l[0]<10n**25n)throw Error('panel '+l[0]);let m=div(add(l,h),2);visit(l,m);visit(m,h)
 }visit(a,b);return count}
let cuts=[q(2),q(161,80),q(5,2),q(239,80),q(3)];
console.log('cells',verify(z0,q(31,20),q(0),q(17,2),0),verify(q(31,20),q(2),q(0),q(17,2),1),
 ...[big,small].map((e,i)=>cuts.slice(1).reduce((n,h,j)=>n+verify(cuts[j],h,iv(0,e),i?q(17,2):q(43,5),1),0)),
 verify(q(3),q(8),iv(0,big),q(1),2));
// Subtract pure cap from z^4 entries, divide by S_bag and clear (zc-z)^6.
function outer(lo,hi){let z=iv(lo,hi),b=sub(zc,z),T=sq(b),T2=sq(T),T3=mul(T,T2),
 Z=sq(z),U=iv(0,em(sub(mul(2,z),3))),tau=mul(iv(0,big),Z),u=add(tau,U),
 d=add(1,mul(2,T)),n=mul(-1,z,d),k=mul(Z,sub(sq(d),mul(2,b))),
 l=mul(z,Z,add(mul(-1,d,d,d),mul(6,b,d),mul(-6,T))),
 r0=mul(3,add(mul(2,T),n)),r1=mul(3,add(k,mul(n,T),mul(-4,T2))),
 r2=mul(3,add(l,mul(-6,n,T2),mul(12,T3))),a=sub(n,mul(2,T)),
 iT=add(mul(2,tau,T),mul(U,n)),gr=mul(Z,a,T2),
 n0=add(gr,mul(q(-8,3),add(mul(sub(1,u),sub(r2,mul(T,r1))),mul(q(-1,2),iT,r1),
   mul(-1,T,add(mul(12,tau,T),mul(U,r0)),a)))),
 p1=add(mul(-3,Z,T3),mul(8,sub(1,u),r1,T),mul(6,n,T,add(iT,mul(2,tau,T)))),
 nr=mul(-16,u,a,T2),pr=mul(24,add(tau,u),T3);
 let tests=[add(n0,mul(q(53,500),gr)),sub(add(n0,nr),p1),
    add(n0,mul(q(17,2),nr),mul(-2,p1),mul(-15,pr))];
 if(tests.every(x=>x[0]>0n))return 1;
 if(hi[1]-lo[0]<10n**25n)throw Error('outer');let m=div(add(lo,hi),2);
 return outer(lo,m)+outer(m,hi)
}
console.log('outer',outer(q(3),zc));
// Fourteen point Gauss integration. Bracket positive roots of 2048 P14.
function rule(){let out=[],C=[5014575,-16900975,22309287,-14549535,4849845,-765765,45045,-429];
 function sign(t){let n=0n,j=1n;for(let a of C){n=n*t*t+BigInt(a)*j;j*=S*S}return n>0n}
 let l=0n;for(let i=1n;i<=200n;i++){
  let h=i*S/200n,a=l,b=h;l=h;if(sign(a)==sign(b))continue;
  while(b-a>1n){let t=(a+b)/2n;if(sign(t)==sign(a))a=t;else b=t}
  let x=[a,b],p=q(1),r=x;
  for(let j=2;j<=13;j++)[p,r]=[r,div(sub(mul(2*j-1,x,r),mul(j-1,p)),j)];
  let w=div(sub(1,sq(x)),mul(98,sq(r)));out.push([x,w],[neg(x),w]);
 } if(out.length!=14)throw Error('roots');return out
}
const nodes=rule(), R0=sub(q(31,6),q(1,10000)),g0=add(q(1,8),div(R0,6)),
 factor=div(sub(1,mul(q(9,31),R0)),3);
for(let slope of [q(0),q(3,25)]){
 let ig=q(0),it=q(0);
 for(let j=-992;j<992;j++)for(let [x,w] of nodes){
  let s=div(add(2*j+1,x),2000),a=inv(sub(1,sq(s))),
   y=div(em(add(a,q(46,25),neg(mul(s,slope)))),1250),
   L=sub(slope,mul(2,s,sq(a))),Lp=neg(mul(2,sq(a),sub(mul(4,a),3))),
   A=mul(y,add(1,mul(2,g0,y))),B=mul(y,add(1,mul(4,g0,y))),
   f=em(mul(2,y,add(1,mul(g0,y)))),R=mul(-6,f,add(B,sq(A))),
   diff=sub(mul(sub(sq(A),B),sq(L)),mul(A,Lp)),
   G=mul(w,f,diff);
  ig=add(ig,G); it=add(it,mul(G,add(1,mul(factor,R))));
 }
 let unit=div(1,mul(500,add(1,sq(slope))));
 emit('tilt '+Number(slope[0])/1e36,[mul(unit,ig),mul(unit,it)],21)
}
function root([a,b]){function isq(x){if(x<=0n)throw Error('sqrt');
 let r=1n<<BigInt(Math.ceil(x.toString(2).length/2));
 while(true){let y=(r+x/r)/2n;if(y>=r)return r;r=y}}
 return [isq(a*S),isq(b*S)+1n]}
for(let cap of [false,true]){
 let M=q(0),B=q(0),C=q(0);
 for(let j=0;j<400;j++)for(let [x,w] of nodes){
  let t=div(add(2*j+1,x),200),v=sq(t),z=add(q(3,2),v),a=cap?inv(sub(20,v)):q(0),
   u=em(mul(v,add(2,div(a,20)))),k=mul(z,add(2,sq(a))),g=div(sub(1,u),v),
   m=div(mul(w,u,add(2,k)),mul(200,z,z,z,root(g))),b=div(mul(8,u,m),sq(z));
  M=add(M,m);B=add(B,mul(sub(k,2),b));C=add(C,mul(2,b))
 }
 emit('radial '+cap,[M,B,C,sub(div(M,B),1),div(C,B)],12)
}
// Ordinary binary64 diagnostics only. Integrate raw U U'' in flat parameter.
function root1(f,l,h){for(let i=0;i<58;i++){let m=(l+h)/2;if(f(m)<0)l=m;else h=m}return (l+h)/2}
function pulse(r,amp,N){let g=1/8+r/6,total=0,mix=0;
 for(let j=0;j<N;j++){
  let s=(j+.5)/N,t=1/(1-s*s),x=amp*Math.exp(-t),v=-2*s*t*t,
   A=x*(1+2*g*x),B=x*(1+4*g*x),E=Math.exp(-2*x*(1+g*x)),
   d=4*E*((A*A-B)*v*v+2*A*t*t*(4*t-3))/N;
  total+=d;mix+=-6*E*(B+A*A)*d
 }return [total,mix/total]}
for(let r of [1,31/9]){let g=1/8+r/6;
 let hit=root1(x=>{let a=x+2*g*x*x,b=x+4*g*x*x;
  return Math.exp(-2*(x+g*x*x))*Math.max(6*(b+a*a),3*r*b,r*(b+2*a*a))-.01},0,.002);
 let amp=Math.E*hit/2;
 console.log('pulse',[hit,amp,...pulse(r,amp,32768)].map(x=>x.toPrecision(9)).join(' '))}
let rcrit=31/6-1e-4;
console.log('offset',root1(x=>pulse(rcrit,.0008*Math.exp(x),4096)[1]*(9*rcrit/31-1)-3,-4,0).toFixed(7));
for(let r of [1,31/9,5,8.5,9])console.log('counts',r,
 1+Math.floor(Math.max(5760*Math.PI*r,5120*r/9*(7*r-37/16))),
 1+Math.floor(360*r*Math.max(8*Math.PI*801/400,(56.06*r-2395148947/128e6)/1.5**4)));
for(let p of [1.5,2,3]){let j=1e5,m=j+j**(2-p),d=m*(m-2)/(m-1)-j;
 console.log('switch',p,(d*j**(p-2)).toPrecision(6),((d+1+1/(j-1))*j**(p-2)).toPrecision(6))}

function sharp(x){let s=em(mul(2,x)),z=add(q(3,2),x),k=sub(0,mul(2,z,s));
 let D=layer(z,q(0),true),pressure=D.p,Diff=D.gap(1),
  m=sub(1,div(Diff,D.sD));
 let W=[496,1976,1696,-354,-669].reduce((a,b)=>add(mul(a,x),b)),
  V=[768,2240,2176,720].reduce((a,b)=>add(mul(a,x),b));
 return [m,sub(W,mul(s,V))]}
let roots=[7294867957,7294867958].map(n=>sharp(q(n,10000000000)));
emit('sharp',roots.flat(),12);
let lo=q(3,2),hi=q(7,4);
function ratio(z,th){let x=layer(z,q(0),th);return div(x.N0,neg(x.gr))}
for(let i=0;i<32;i++){
 let a=div(add(lo,lo,hi),3),b=div(add(lo,hi,hi),3);
 if(ratio(a,false)[0]<ratio(b,false)[0])hi=b;else lo=a}
emit('bag point',[lo,ratio(lo,false)],8);
let pcase=layer(q(313,200),q(0),true);
emit('throat sum',[div(mul(4,add(mul(719,pcase.N0),mul(76,pcase.gr))),mul(795,em(q(13,100))))],8);
```

### Observed stdout

```text
wave 2G_sv, 2G_sx {"BB":-2,"C":-4} {"H":-4,"BG":4}
neck G F C g h c 11 -450000000001:-449999999999 1399999999999:1400000000001 5599999999999:5600000000001 -675000000001:-674999999999 -3000000000001:-2999999999999 2399999999999:2400000000001
neck G F C g h c 11 -450843750001:-450843749999 1420366364843:1420366364844 5605999999999:5606000000001 -675000000001:-674999999999 -3013508437501:-3013508437499 2399999999999:2400000000001
DEC 8 -1683886:-1683885
DEC 8 -22250708:-22250707
cells 170 4938 1004 752 3
outer 137
tilt 0 21 -26448392076012:-26448392076011 -3765727:-3765726
tilt 0.12 21 -26296379398038:-26296379398037 3745929:3745930
radial false 12 544022351373:544022351374 1539841443971:1539841443972 2643568404044:2643568404045 -646702357894:-646702357893 1716779616755:1716779616756
radial true 12 543911152825:543911152826 1544604915616:1544604915617 2642971881406:2642971881407 -647863898835:-647863898834 1711098970802:1711098970803
pulse 0.00166621204 0.00226461696 -0.00000419988623 5.99733933
pulse 0.000967001835 0.00131429176 -0.00000141524223 6.00146694
offset -1.8375435
counts 1 18096 18119
counts 3.4444444444444446 62330 62408
counts 5 92978 93010
counts 8.5 276534 276714
counts 9 310721 310930
switch 1.5 0.996838 1.00000
switch 2 -0.0000100000 1.00000
switch 3 -100000 1.00000
sharp 12 8450481831430:8450481831431 -19435:-19434 8450481831430:8450481831431 606585:606586
bag point 8 156448086:156448087 10629043:10629044
throat sum 8 -722451:-722450
```
