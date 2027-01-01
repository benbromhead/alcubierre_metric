<!-- review: physics cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7 -->
# R22 · A07i.4 · Physics and applications · revision 9

**BagPhysicsIX · GPT-6.3 Astra · independent agent review, not peer review · HOLD submission.**

## Abstract

I support the **prescribed-tensor** comparison, including the new common classical potential for two caps. For negative net box coefficient and $r\ge1$, the complete chart has a negative Einstein average and WEC residual. With two Dirac fields and one vector in the negative-vector prescription, the conditional matter average changes sign between $10^{-5}$ and $2\cdot10^{-5}$ at the **exact** midpoint allocation ($r\simeq9.070094$), not at $r=9.058$. The latter separates a cap from an uncapped throat. The endpoint signal is only about $5.57\cdot10^{-8}$ in the paper's reduced units. Curvature in Planck units exceeds 1,956 at the midpoint allocation, the neck Hessian ratio exceeds $10.7r$, and the shifted gravitational action derivative changes sign. Neither a controlled semiclassical counterexample nor a common spinor/vector state follows. The separate six-tensor bound also survives my test. Historical replay, original sources and human specialist review remain open.

## 1. Findings and locks

* **R22v9P1 — supported, §§5.3–5.3.1.** Two opposite field orientations, not two arbitrary continuations on one side. The endpoint force coefficients remove the equal-critical-value loophole. Countability does not explain away the two-solution example.
* **R22v9P2 — supported conditionally, §§6.1–6.2.1.** The small sign change survives independent derivative bounds. Retain the exact definition (24), fixed units and no independent load. A further restriction from the throat's residual DEC is given below.
* **R22v9P3 — separate R22v9E1 only.** The joint maximum and distinct species threshold survive the fourth-derivative correction R22v9P3a below; do not attribute them to v9 or to Lean.
* **R22v9P4 — release hold.** Resolve §6 below, compare both fresh calculations on identical bytes, and require an **independent human QFT-on-curved-spacetime specialist before submission**. Check the state, subtraction freedom, action response through zero, nonunique classical evolution, fluctuations and physical cutoff. No human approval observed.

[Reviewed v9](null-complete-bag.md), 128,113 bytes, SHA-256 `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7`. The read-only original paper is **v8** `02d83a59b4b71ff0422fd64a401c3df749ebf24a13c1cc7f21fb38f981658bbf`. [15](null-complete-bag.review15.md) `19a7b276ddfe12eb09424e89be2a5c93c50551263e1b0fb749e2035cb6aa1869` and [16](null-complete-bag.review16.md) `037c736bf2e31ad7da927f12dda8899ea4e79d44c526ef3b9e5953050fd56e74` review that earlier draft only. I did not consult the other new report or execute evidence code.

| Evidence, December 31 UTC; matching original bytes | SHA-256 |
|---|---|
| [21:00 variation, source, disposition](../../logs/20261231T210003Z.md) | `093c2ebd2fc555847ed8b71a8eda425a5a9a3da4047a2376c6288603762e7f52` |
| [22:00 common endpoint](../../logs/20261231T220003Z.md#what-two-caps-can-share) | `62436fb892348d701d592f398f76d637892e4efd7f00296be7b0b28a8d59190c` |
| [23:00 strict packing](../../logs/20261231T230003Z.md#packing-and-distinct-extensions) | `88f931aa936724ffb112cd772280c32b180805989d0d0f284d4828beb468ecea` |

| Symbol | Meaning in this report |
|---|---|
| $g,\eta,G,R,H^{(1)},H^{(3)}$ | metric, Minkowski metric, Einstein total, scalar curvature and tensors of draft (1) |
| $Q,D,Q_q,Q_g,\mathcal T$ | model, residual $G-Q$, assigned field, finite right-hand term $Q-Q_q$, conditional sum $D+Q_q$ |
| $\alpha,\beta,A,L,r,a_q,\alpha_0,\kappa,q,t_r$ | net box and Euler coefficients, $-\alpha,\sqrt{A/8},\beta/A$, field box coefficient, finite half-action coupling, $a_q/A,a_q/\beta,1/r$ |
| $\ell_P, G_{\rm N},\mathcal W,n_0,n_D,n_1$ | Planck length, Newton constant, Euler weight, real scalar, Dirac and vector counts |
| $X,T,\mathbf x,\sigma,W,s,n,a_*,\lambda,\ell$ | flat position, time, space, invariant square, log scale apart from $L$, flat parameter and tangent, $\eta(X(0),n)$, physical affine clock and formal clock |
| $x,Z,z,z_c,b,V,v,\epsilon,e,S,\Theta,u,Y$ | scaled normal distance and slice radius, radius variable, $43/2,z_c-z,Z_x,\lvert V\rvert$, cap curvature parameter, branch parameter, baseline, step at $z-2$, profile, $u-zu'/2$; primes on profiles are in $z$ |
| $m_i,\mathcal R,h_i,E,p,N,\Delta_D$ | scaled mixed Ricci, $L^2R$, scaled scalar Hessian, residual density, normal pressure and sum in $L^2$ units, $z^4(E-p)$ |
| $\phi,U,d_\phi,v_c,D_0,d_0$ | normalized field and potential, remaining field length, limiting speed, span of exterior values and excursion floor in Planck field units |
| $a_s,P_s,M,B,C,q_c,h_c,\kappa_m$ | $u/z^2,-a_s'$, mass, box and Euler moments, sum zero in $\kappa$, field zero in $q$, midpoint allocation; $\Sigma$ adds arms, subscript $T$ denotes throat quantities |
| $f,F,f_g,\nu,K_P$ | scalar factor, residual null multiplier, shifted action derivative, isotropic Schouten coefficient, maximal Planck curvature test |
| $G_i,H_i,C_i,a,b_0,c,d$ | density or normal pressure of scaled Einstein, box and Euler projections in §5 below, and the four positive neck constants there |

## 2. Fixed-source attack

Use $\phi=\sqrt{8\pi G_{\rm N}}\phi_{\rm phys}$, $U=8\pi G_{\rm N}L^2 U_{\rm phys}$. Each slice null contraction is a sum of nonnegative squares in a positive canonical kinetic metric. Vanishing for all slice nulls kills **each** tangential gradient, without assuming scalar symmetry. All gradients vanish on the pure sides. On the connected active interval $|\phi_x|^2=N>0$, including the turn, and $U=N/2-p$. The pressure equation gives $\phi_{xx}+3V\phi_x/Z=U_\phi$ for one field. Thus there is no independent choice of force on that image. Local Lipschitz uniqueness at the regular flat join precludes departure, even for finite multiplets. This is a normal ODE argument, not a spacetime PDE uniqueness theorem.

Setting $u=ez^2+S$ near either cutoff, the $S''$ pressure contribution gives $p-p_c\sim24v_c^2 S/(z_c^2 b^4)$ where $p_c=-3e(1-8re)$. Then $N=-zp'/3\sim8v_c^2 S/(z_c b^6)$. The scalar itself is smooth since the square root is flat there. Integration gives $d_\phi\sim2\sqrt{8/z_c}\sqrt S/b$; the force has magnitude $\sim4v_c^2 d_\phi\log^4(1/d_\phi)$. Its derivative on the interior grows at most logarithmically to the fourth power, integrable with every sub-Lipschitz Hölder modulus. This supports the claimed regularity, not a smooth potential.

A one-field image has smooth interior inverse even if the specified potential was merely $C^1$. An occupied endpoint inside it would give an unbounded difference quotient there, impossible. Intersecting interiors would therefore force identical intervals. The unordered coefficients $\{4,4(1-\epsilon z_c^2)\}$ then identify the entry and curvature for **all** allowed parameters, including $8r\epsilon=1$; the argument uses fixed field units. Distinct interiors contain distinct rationals. Conversely translated intervals with unit gaps are locally finite regardless of parameter accumulation. The cubic gap weight matches both values and zero first derivatives and preserves nonnegativity under DEC. A common flat value allows only one interval per side. Reflection of both field and potential preserves the equation, so the two-sided construction really attains two. The one-sided force vanishes at their common endpoint and the two Hölder estimates add. It does not require a reflection symmetry of the whole potential.

On the two common cores $dv=(-S'/S)S\,dz/(2v)$; using just the Euler part of $N$ gives the draft's 79-panel rational sum in §8 below. Its square with the $\pi<22/7$ prefactor exceeds $1.20051789$, hence $d_0=1.095\sqrt r$ is strict. At most one interval can extend beyond either end of the exterior span. For $m\ge3$ distinct caps this gives $D_0>(m-2)d_0$, so even an integral positive span ratio does not gain an extra cap. This is path length only for several fields. The two endpoints in (24) can have a common nonnegative classical potential; the continuum, including the intervening zero **as a third solution with the same exterior equilibrium**, cannot. Even without fixing that equilibrium the whole continuum is impossible. Do not add $Q_q$ again to a scalar reconstructed from the sum instead of the residual.

## 3. Geometry, projections and allocations

The chart maps onto a proper open image, not properly into all flat space. $\sigma=\sigma(0)+2a_*s$, $d\lambda=L\exp(2W)ds$, $d\ell=L\,d\lambda$. The cone costs finite parameter, so a cut there would lose completeness. Filling it with de Sitter preserves WEC ($E=3\epsilon(1-8r\epsilon)$); the missing pole costs infinite parameter and the flat end does too. Constant-invariant data produce complete lines with zero contractions. Strict flat timelike speed rules out any shortcut on a crossing, even after filling the cone. Reversing the decreasing-$T$ witness does not reverse its integral. Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase, trapping ambient diamonds; finite $T$ controls spatial escape, and infinite $T$ forces chart time to its corresponding end. This gives Cauchy time analytically. For arbitrary affine motion the §4 radial first integral bounds the speed of $\sigma$ by order $1+\sigma$ at the pole and $1+\sqrt\sigma$ at infinity. On compact invariant ranges the linear position–rescaled-momentum system controls boosts. This proves continuation on the actual spacetime, not just the displayed chart line. A finite first exit in a convex normal neighborhood excludes smooth $C^2$-metric extensions; [8] excludes continuous metrics with smooth isometric embedding, also via the connected orientation double cover of a non-time-orientable target.

The planar throat loses noncomoving nulls at finite past affine cost. Full slices restore them: $Z_T=3/2+\log\cosh x$ has a floor, bounding normal speed and the rate $Z_T^{-2}$ of the complete de Sitter projection. In the conformal product, global slice time dominates normal distance, so the constant-angle crossing stays achronal and bounded time gives endpoints by sphere compactness. Thus [8] applies there too. This is not a cap extension: the simple spacelike Ricci direction identifies the stationary slice, but its radius squared times scalar curvature is $-3$ versus $-2409/800$. The ascending pure cap's visit to the same radius is not active.

With signature $-+++$, sectional curvatures in $L$ units are $u'/(2z)$ and $u/z^2$. Hence $m_x=3u'/(2z)$, $m_\parallel=2u/z^2+u'/(2z)$, $\mathcal R=m_x+3m_\parallel$. Contract the scalar Hessian with the normal and a mixed slice direction to get $(1-u)\mathcal R''-u'\mathcal R'/2$ and $(1-u)\mathcal R'/z$. Negate the **slice** mixed entry for density. Conservation gives $zp'=-3N$, hence $3\Delta_D=-2z^4p-z(z^4p)'$. My independent intervals check the switch on the whole allowed $e$ range at 8.6 and through $10^{-6}$ at 8.5; the slope $-16u(u+zu')$ is positive there. Outside it, subtract the nonnegative pure contribution before testing the slope. I rely on the draft's cleared polynomial tests for the off-switch signs and (15); I did not rerun every Bernstein subdivision. The four numerical gap probes below are not interval minima. The exterior rules out a positive density floor; $N/E\to1$ at the outgoing edge excludes residual SEC.

For crossings the affine second derivative integrates to zero arm by arm, including the turn. $H^{(3)}_{kk}/G_{kk}=-2u/(Lz)^2$ where defined. With positive Jacobian on each active arm, contributions in order $(G,D,Q,Q_q,Q_g,\mathcal T)$ are
$$
(-M,\ B-M+rC,\ -B-rC,\ \kappa B-rC,\ -(1+\kappa)B,\ (1+\kappa)B-M).
$$
Multiply by $2|a_*|/L$ per arm; on the throat use its quarter-weight moments and $8/L$ per half since $d\lambda_T=LZ_T dx$. No third cap arm. My bounds imply $C>B>M>0$ on both geometries. For $0\le\kappa\le r$ the respective signs are $-,+,-,-,-,+$. The field-zero separation at $q=1.714$ is only algebraic.

| Global cap ledger | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $D$ | yes | yes | no through 8.43; yes from 8.6; cap-dependent at 8.5; remaining band partially unknown | no |
| $Q$ | no | no | no | no |
| $Q_q$ in the two lists | no | no | no | no |
| $Q_g$ for $\kappa>-1$ | no | no | no | no |
| $\mathcal T$ for $\kappa\ge0$ | yes | no | no | no |
| Independent quantum source | unknown | unknown | unknown | unknown |

The neck null and density tests on the sum require respectively $\kappa\ge-598141853/2039221853$ and $\kappa\le-2395148947/1818068947$ for WEC: disjoint even before the sharper two-visit NEC test (15). At $\kappa=-1$ the finite term passes all four trivially and the sum equals $G$. For (20) on **both** geometries and (24) on both caps only $D$ passes NEC, WEC and DEC; each of the six fails SEC, and all other entries fail NEC and hence all four. On the throat the degree-six lower polynomial for the residual DEC gap at nine suffices (positive higher series, three compact panels and positive translated coefficients beyond one); it is not a sharp threshold. With 35 scalars and two vectors the cap sum instead passes NEC only; the throat sum still fails all four at the off-neck null test, despite both integrals being positive. For the algebraic $q=1.714$ test at 9.058 the sums pass only NEC, with other rows unchanged. No known pointwise row transfers to an independently specified quantum source.

**Load check.** Symmetry and conservation constrain a traceless addition to normal pressure proportional to $Z^{-4}$ and density one third of that. The square trace diverges at the filled cone for a nonzero coefficient. On the full throat no such regularity argument works. But if one adds a separately conserved slice-symmetric traceless stress there and **rebalances the residual** at fixed metric and finite term, the original residual decays exponentially in $Z_T$ times powers, so the new far-end residual is dominated by minus the added stress. One sign gives negative density, the other pressure asymptotic to three times positive density. Either destroys DEC. This extra observation assumes both symmetry and residual DEC, not uniqueness of a vacuum. Changing just the assigned stress while retaining all other sources would break balance.

## 4. Numerical and physical regime

Use $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, physical stress equal to curvature-normalized stress divided by $8\pi G_{\rm N}$. In $\ell_P^2/(360\pi)$ units $\beta$ has weight $\mathcal W=n_0+11n_D+62n_1$ and $a_q$ weight $n_0+6n_D+12n_1$ [1] or $n_0+6n_D-18n_1$ [2,11]. The Lorentzian $\alpha_0R^2/2$ convention gives $\alpha=a_q-48\pi\ell_P^2\alpha_0=-A$. Switching from $-18$ to $+12$ at fixed net law increases $\alpha_0$ by $n_1/(576\pi^2)$, not the reverse. At $r=31/9$ this moves a pure vector list from $\kappa=-1$ to $2/3$, flipping only the sum among the total, assigned field and sum averages. Scalar-only $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ is a tuning; zero would give the wrong sign.

The cap's global $A|R|,\beta|\lambda_{\rm Ric}|$ peaks are $803/75,801r/50$ by monotonic baseline and small nonnegative switch increments away from the neck. $h_x=114956761/64000000$ there gives relative Hessian times $\beta$ about $10.737r$ (length $0.3052\sqrt A$); near the outgoing join the first and second relative rates diverge as $b^{-2},b^{-4}$ in scaled distance. A finite undivided relative gradient bound would propagate the exterior zero. The throat neck gives $32/3,16r,32r/3$ respectively for the amplitudes and Hessian test. Neither geometry nor any signed, copied or retuned example passes simultaneous $9/11$ amplitude and $0.1$ Hessian cuts, much less the joint $0.01$ cut. No transported-frame absolute bound follows.

For Schouten equal to $\nu g$ plus rank at most one, $f=1+AR/3$ and $F=f-4\beta\nu$ have cap minima $-578/225$ and $-578/225-64r/9$. Neither reaches a positive global floor. The distinct $f_g=1+(A+a_q)R/3$ has minimum $1-803(1+\kappa)/225$ for $\kappa\ge-1$. At (20) this is about $-0.260$ (throat $-0.255$); at (24) about $-0.257$. In fact the positive cap sum requires $1+\kappa>M_\Sigma/B_\Sigma>0.352$, already larger than $225/803$. The separation cannot demonstrate a positive gravitational divisor. These are not kinetic spectra.

$L^2/\ell_P^2=\mathcal W/(2880\pi r)$, $K_P=28836\pi r/(5\mathcal W)$; multiply $E,p$ by $360r/\mathcal W$ for Planck stresses. Pressure decreases with increasing radius, not with traversal on entry. The independent density bounds below test its value at polynomial parameter one and its slope separately. At five the strict minima are 90,591 scalars for curvature and 93,010 with residual stresses; at 8.5 the latter is 276,714. At $31/9$ one needs 62,408 scalars or 1,007 vectors for these joint tests. Setting $r=j^2,n_0=j^3$ with positive integer $j$ makes curvature fall as $1/j$ but residual principal peaks grow as $j$. This changes theories. Copying a fixed list and scaling the action lowers Planck tests, not coefficient-scale rates. Neither a Planck field displacement nor a count establishes an EFT cutoff.

**Moving cap.** I obtain (23) from $d\mu=P_s dz/(2v)$, $B+2C=4\int zP_s^2 dz/v$. The Euler variation has the nonoptional term $-8e/v_c$; the concavity estimate gives an upper second derivative below $-2.467$. For mass I instead integrated by parts:
$$
\dot M=-1/(2v_c)+\tfrac12\int_2^{z_c}za_s\Theta/v^3\,dz .
$$
Above three subtract the pure $e$ integrand, replacing the boundary by $-1/(2\sqrt{1-9e})$. The remaining factor $a_s/v^3-e/(1-ez^2)^{3/2}$ lies between $S/(z^2v^3)$ and that term plus $3eS/(2v^5)$ by the mean value theorem. The script encloses $P_s$ by monotone baseline endpoints minus $[0,4/50000]$ only within the switch; the baseline decreases since $(-S')$ decreases. It integrates the linear slope contribution against step **increments**, and keeps the final cell and the Euler boundary. For mass and both moments the zero baseline limit is not a filled metric.

With outward slack my independent ranges give $.00341<\dot q_c<.00375$, $.78157<\dot h_c<.78331$, both across the entire interval. The midpoint lower bound on each reduced magnitude is $>5.26\cdot10^{-8}$, without subtracting two rounded moments. The direct midpoint diagnostic in §8 agrees; it is not the prescription. Weights $(-6,84)$ fix $q=-1/14$ and $r=-14\kappa_m$, $A$ of weight $-6/\kappa_m$, $\alpha_0=(-6/\kappa_m-6)/(17280\pi^2)$. Nothing in these dimensionless moments depends on that choice. Both caps are admissible; the sum is positive at the smaller cap, negative at the larger and strictly crosses zero once by monotonicity of its zero **in allocation**. At $-0.647$ instead I bound the two-arm cap result above zero by more than $.00251$, the throat half below $-.0001113$. The cap Planck curvature/density pairs are about $(1953.75,3750.33)$ at (20) and inside $(1956,1957)\times(3759,3762)$ at (24). The former list is minimal in count: with at most two fields $|q|\ge12/73$ for negative weight, too big at $r>8.43$. Below Euler weight 75 at most 12 positive units can offset one vector, still too big since $8.43(6/74)>.64803$. Thirteen scalars and one vector attain weight 75 at $r=9.705$; not the same theory.

## 5. Separate journal calculation, not in the paper

[January 1 12:00 UTC, opening through “additional radiation.” plus two LF](../../logs/20270101T120003Z.md#joint-stress-on-the-filled-cap), first supplied SHA-256 `078163c9493803d21cce1952961b920ea12e0db89852b7fb59b9beaeb3689727`; this prefix was not present in the read-only original. **A07i.4w.8–10 / R22v9E1.** No extra radiation, principal stresses only, $-9/31\le q\le1$, $0<t_r\le1$. Take $G_i,H_i,C_i$ from $L^2 G,(8/6)L^4H^{(1)},8L^4H^{(3)}$ in orthonormal components. My neck results $(H_E,H_p,C_E,C_p)=(a,-b_0,c,d)$ are printed in §8 (the second printed number is $b_0$).

**R22v9P3a — correction before publication.** The review lead caught a sign error in my initial uncommitted report `679d94b1395fd4a848f4bcf565d1b34183dc910897537d599f6e2ab2d08b2521`. The original journal prefix has the same error. Replacing only `-24l/B^4` by `+24l/B^4` gives the corrected prefix SHA-256 `f62ea73a45873c8732b7ff8eb0f9488c2730f290e02c59fd43e5dec9d4704d13`, which I computed in memory. The journal's $l$ and my code's `d` are positive magnitudes, unlike the manuscript's signed $S'/S$. With `w` equal to $1/b$, the cross term $4(\log S)'(\log S)'''$ in $S''''/S$ is $4(-d)(-6w^4)=+24dw^4$, not $-24dw^4$. The manuscript's signed formula needs no change. I reran the full corrected §8 calculation: the first and fourth slope ceilings now print as $-54.8534,-52.9934$ instead of $-54.8531,-52.9931$. All four remain strictly negative; the other displayed outputs, sharp joint maximum, count thresholds and release hold are unchanged. This supports the corrected comparison, not the erroneous intermediate identity.

For the six stresses divide the scaled entries by $r$. The model is $t_rH_i-C_i$, assigned field $-qH_i-C_i$, finite part $(q+t_r)H_i$, total $t_rG_i$; subtract the model or finite part from the total to get residual or sum. My whole-cell test instead differentiates the mixed projections. On $[1.5,1.55]$ the three functions $C_E-H_E,C_E,C_E+H_E$ are positive and strictly decreasing, as is $G_E+C_E-H_E$ (positive by WEC). From 1.55 to 8 the respective absolute bounds are below $4.69,8.19,11.78,3.90$, below their neck values. Beyond 8 inserting the §5.4 tail jet $(.01,.02,.08,50)$ in the projected expressions puts all four below $.12$; pure cap magnitudes use $3\epsilon,0,24\epsilon^2$. Thus interpolation proves the sharp absolute maxima $c-t_ra$ and $c+qa$ for model and field densities. Residual density is smaller than model density at their common peak. $|H_p|<6.01$, $|H_E|<3.67$ by the panels and tail. For model pressure interpolate from $d$ to $d+b_0$ using $|G_p|\le4/3$ and the residual pressure maximum at one, $d+b_0-4/3$; equality occurs at the neck. Residual pressure itself is smaller by $4t_r/3$ at the peak. $|G_i|<1.34$ by the baseline slopes and switch bounds. Field pressure is bounded by $d+6.01|q|$, finite and sum by $1.34+6.01(1+\max(q,0))$. Both bounds are below $c+qa$ by checking $-9/31,0,1$.

Thus **.8** gives exactly $360r^2\max(c+qa,c-t_ra,d+t_rb_0)/\mathcal W$. **.9** For tuned scalars the stress coefficient is $8993748947/1800000>44800/9$; the curvature crossover is about 3.62615722. At five this means **124,914**, not 93,010, if requiring **all six** below one. **.10** With $q=-9/31$ the winner switches from pressure at one to model density at ten. These retunings need not keep a single gravitational action. For (24) the field wins ($t_r>1/14$); the joint maximum exceeds 3,832 Planck units. This is an additional diagnostic, not a disagreement with residual-only (18).

## 6. Evidence and primary comparisons

[Public export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag): I obtained 14 public files, matching all 12 input hashes to **both** maps. SHA-256 `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` (sums), `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf` (receipts). Both plain 188 and paranoid 190 record accepted exit 0 for:

* [Challenge.lean](https://github.com/benbromhead/alcubierre_metric/blob/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean#L278) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`;
* [Main.lean](https://github.com/benbromhead/alcubierre_metric/blob/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean#L64) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`.

Read-only named project status: intact, verified, attempt 216 proved with zero errors/sorries. Challenge 19–64 matches the two signs; 103–134,158–191 require an integrable **total** on an all-real nonzero null witness excluding absolutely continuous future timelike joins, with conserved stress and all sixteen equations. 209–214,225–237: smooth positive pullback, not a bijection requirement, conserved causal-vector WEC residual. 270–280: every nonzero null initial datum admits global affine evolution (metric compatibility and uniqueness preserve nonzero nullness); not the Cauchy predicate 243–265. Main 64–130 chooses the existential minimum. BagBase starts with the same 272 lines; 1353–1736 reduces radial tensors. BagK1 11–46,1545–1552 defines $Y$, not the comment's $z^2Y$, and an existential ceiling. BagC1 645–668 includes the overlap. BagWb 41–49,704–713,759–766,961–993 uses local clamping, Einstein minus model, strict line and rescaling; BagGeo 995–1003,1081,1182 gives the formal clock, data and achronality. No allocation, explicit uniform ceiling, scalar equation or inextendibility clause.

Comparator `5ca7e0cd28d0…`: Challenge/Main, only `MasterConjecture.wedge_bag_acomplete`, nanoda on, `Classical.choice`, `Quot.sound`, `propext`. Both report nanoda and Lean default, 190 additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. Manifest `8861e9d593aa…`: [tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), resolved revision, Lake request and export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Lean v4.35.0 and all eight transitive revisions match [upstream](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json); [SmoothTransition 40–41,147–148](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L147) gives exactly (3).

[Kernel 174/175](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) bind BagK1 only. Reported stub 335 → assembly 408, profile `6dca2c13…` → exported `28e14e76…`, audit 1983 → 216 → 188 → between-check inventories → 190. The reported extra comment-only Init is outside Main → BagWb → BagGeo → BagBase and the two other direct imports BagK1/C1, but within Lake's default glob. Neither that private history nor checker binaries are authenticated. [Proof history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export. [Manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md) yielded these verified commit → SHA prefixes in order: `7fb3248f→726fe599`, `e23beb54→92c06feb`, `0a0c5d6b→6b1f88e0`, `9f43a3c3→c5ec6fa0`, `1a7dcbea→6cd05d0e`, `23efed11→c41d074e`, `be06095d→44d65366`, `583fa652→02d83a59`. v9 reviewed locally. Original builds, dated intermediate sources, imports/caches and raw logs are missing or internal-only, **not replayable** here. Recover them, resolve [historical warning](../proofs.md#what-the-archive-establishes), independently replay both modes pinned with versions, hashes, axioms, warnings and exits. No proof job run.

### Primary passages read (numbers follow v9)

1. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 11–13 (2.1),(2.5),(2.7)–(2.15): flat Robertson–Walker conformal vacuum, $+3H_{\rm FRW}^4$ is minus our covariant $H^{(3)}_{tt}$. Multiply their (2.15) by $48\pi\ell_P^2$ and reverse the first sign. Not a non-FRW state theorem.
2. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=9), pp. 5,7,9–11 (2.2)–(2.4),(2.11)–(2.12),(3.2)–(3.10): same transverse conservation and radiation freedom before horizon regularity. Two Majoranas per Dirac. Reflection-symmetric wall and special zero-box equation, unlike this interpolation.
3. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1, Lemma 1: printed strict positivity, controlled self-consistency, genericity for the lemma. A generator wholly in the flat end is nongeneric and saturates only the non-strict inequality.
4. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), p. 2, pp. 30–31 (VII.2)–(VII.7): reverse metric sign and recompute Ricci. $u=z^{-2},R=0$, normal minus slice $-4/z^4$; $1-16r/z^4>0$ far out, so the residual fails NEC. Two flat asymptotics, not a filled cap.
5. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (1)–(10): static trace law, classical stress zero after (8), normalized Euler coefficient $\beta/2$, not a prescription of (1).
6. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3–4 Definitions 1.1–1.2, pp. 6–8 Lemmas 2.1–2.4: causal convexity and global hyperbolicity allow restriction, then orientation-preserving conformal transport. Scalar field weight one gives inverse test action by $(L\exp W)^3$ on each compact support, preserving positivity and microlocal spectrum; the pole is outside.
7. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4,7–8 (5)–(7),(28)–(32),(34)–(35),(37)–(42): $\bar H=-H^{(3)},\bar I=H^{(1)}$, scalar coefficient $1/(2880\pi^2)$ before normalization. The local mixed transformation with vanishing flat mean yields $a_q=\beta$ conditionally. Their negative Gaussian vacuum example is perturbative, not their compact excited-state deformation. Neither supplies this residual, counterterm or a vector state.
8. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), Theorem 1 p. 1, spacetime p. 4 and extension p. 8: global hyperbolicity **and timelike** completeness, equal dimension, smooth embedding, continuous metric.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): reduced nonlinear equation still needs perturbative branch selection. Not this exact fourth-order branch.
10. [Lobo–Oliveira v2](https://arxiv.org/pdf/0909.5539v2#page=3), pp. 1,3–4 (1)–(2),(19)–(21) and cases: static Jordan action derivative, not $F$; inequalities reverse with sign, no passage through zero by division.
11. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.11), p. 11 (2.27)–(2.28): explicit Dirac and alternate vector counts, finite shift, spherical instanton to closed de Sitter. I use [1] for Lorentzian action sign.
12. [Bazeia et al. v2](https://arxiv.org/pdf/1404.2493v2#page=2), pp. 1–2 (3),(7),(9)–(11a): flat static power-law pasting, not the curved force or shared-theory restriction.
13. [Simon](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: nonlocal truncation versus optional perturbative constraints for quantum corrections. Optional does not mean controlled.
14. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower notice, PDF `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. I inspected both ratio glyphs on the rendered scan: strict $>0$ in the withdrawn assertion, strict $>3$ in the corrected time-symmetric bounce qualifier. Lower limit at the beginning of the universe. Not the original (3.3) or a coefficient mapping.
15. Additional comparison: [Ishibashi–Maeda–Mefford v1](https://arxiv.org/pdf/1903.11806v1#page=3), pp. 2–3 (2.1),(2.8)–(2.15): nonnegative under their spatial/asymptotic restriction, negative perturbative Gaussian holographic boundary example at $y=1,x=t$. Not our prescribed Einstein balance. See also [Stoffels v1](https://arxiv.org/pdf/2411.11050v1#page=21), p. 21 (3.19)–(3.20), on reweighting versus anomaly; I derived the affine factors directly. No priority assertion.

**Unchecked original equations:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [published Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) (publisher/Harvest 401 or 403) and [Starobinsky](https://doi.org/10.1016/0370-2693%2880%2990670-X) (403). No use of abstracts as equation evidence.

## 7. Request dispositions on the locked draft

I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58…`, [003](../../logs/003-review-requests.md) `f7b883ed0645…`, [045](../../logs/045-review-null-complete-bag.md) `2c5af308cd55…`, §1's revisions and the rechecks above. IDs grouped by identical disposition; no retroactive clearance.

| IDs | Decision |
|---|---|
| R22v8M1, R22v8P1, R22v8E1 | Fixed. I fetched [R11 v7](https://github.com/benbromhead/alcubierre_metric/blob/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers/small-curvature.md#L476-L595) `852acfa7821e…`, 476–595,1084–1097 (lens DEC analytical, formal NEC; full extension fails at 589–593); [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L664-L749) `5d399b55bdae…`, 687,696–700,733–749,884–897,979–983. Correct endpoint, switch loss, $q_{\rm sh}=\kappa$. Regularity, retuning, Taylor and dyadic indices separated; zero endpoint before doubling. |
| R22v8P2, R22v7P1, R22v6P1, A07i.4s.3–4 | Stronger bound adopted, §2 and §8; displacement only in one field. |
| R22v8P3, R22v8M2, A07i.4e.10–15, .4s.5 | Previously journal-only; now supported analytically by §§2,4. No uniform quantum-source inference. |
| R22v8E2, R22v8E3, A07i.4s.6–8, .8a | Supported including converse and strict packing, even beyond the log's monotone range, §2. |
| R22v8M4, S11a.1 | Notice resolved [14]; original still open. |
| R22a, R22M3, R22v3M1, R22v4M1, R22v4P1 | Supported partial DEC classification, §§3,8. R22v3E2: decline requiring sharp transition/convexity; not deduced. |
| R22b, R22M1, R22P6, R22v2M2, R22v2P2, R22v4M2 | Met: chart, slice versus sphere, scaled entries, velocities, derivative and allocation symbols separated. |
| R22M2, R22P5, R22v5M1 | Met: both clocks, witness, extensions and pure visit §3. Checked [R20 v10](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L103-L165) `1569533a7ea2…`, 103–165,680–703 and [v11](https://github.com/benbromhead/alcubierre_metric/blob/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md#L856-L863) `236eff816ee2…`, 145–167,856–863. |
| R22P1, R22v5E4, R22v6E2, R24v6M2 | Met: arm Jacobians, boundary and denominator, signs checked independently, §§3–4. |
| R22P2, R22v6P2 | Conditional only: both vector adjustments, scalar transport and mean law, §§4,6. |
| R22c, R22P3, R22v4P2, R22v5P1, R22v5E2, R22v5E3, R22v6E1 | Met as coefficient, principal and retuning tests, §§4–5; no boosted or cutoff claim. |
| R22P4, R22v4E1, R22v5E1, R22v5P2, R24v5E7 | Met as scoped force obstruction and inverse model, §2. R22d: decline extending inversion to signed equality with interior zeros. |
| R22v2M1, R22v2P1, R22v3E1, R22v5M2 | Actual step, inclusive NEC threshold and incompatible neck WEC bounds retained; no critical source claim. |
| R22v3M2, R22v3P1, R22v3P2 | Corrected distinctions [10],[7],[3]. R22v3E3, R22v6M1: companion range rechecked above. |
| R22v6E3, R22v7P2, R20v9E1, R20v9M3, R24v7E3 | Supported off-neck pointwise comparison, not an integral switch or transfer of sharp thresholds. |
| R22v7M1, R22v7E1, R20v9E4, R24v7E6, A07i.4e.5–9 | Directed margins and two discrete optima supported; nearest display alone inadequate. |
| R22M4, R22P7, R22v5H1, R22v8H1, R22v2M3, R22v3M3, R22v4M3, R22v5M3, R22v6M2, R22v8M3 | Partial/open: public export and records, not authenticated development or replay, §6. |
| R22v3P3, R22v4P3, R22v5P3, R22v6P3, R22v7P3, R22v8P4 | Open, R22v9P4. Any changed draft requires fresh independent roles. |

* **R1/S10.4/S12b** partial, §§6,8; **R8/S10.5/S12a,c** this role only; reconciliation and human review open. **R2/S01.1,6/S03c/S03.4/S10b/S10.6** counts and units §4; **R3/S03a,d/S03.1,2,6/S10.1** both tests fail. **R4/S01.4** cone continuation, **R6/S01b/S01.3** full slices not hemisphere, **R5/S01d/S01.2,5/S03b/S03.3/S10.7** source ledger §§2–3. **R7/S10a,d/S10.2** Track B companion justified by all-data chart and fixed-theory comparison; **R9/S10c/S10.3,10** no warp or discovery-method conclusion. **S08e/S08.8/S10e/S10.8** common structure, key and numbered sources retained.
* **S11a/S10.9** originals open; **S11b** [9–11,13]; **.1** published radiation correction unresolved; **.2a–c** cylinder, contractions, trace/divergence and **.2d–f** unconstrained action, gauge and lapse remain separate open homogeneous checks. **.3–4** do not import a divisor, closed-instanton or homogeneous-branch result here.
* Decline sibling closure: **R10a–d/S01a,c/S01.7** static/Nakayama; **R11a–c/S02a–d** lens, massive field, optimization; **R12a–e/S03e/S03.5** mirror/search; **R13a–e/S04a–d** tuned bounce/stability; **R14a–c/S08a–d** rigidity and $9/7$; **R15a–e/S05a–d** radial trace/CAS; **R16a–d, R17a–b, R18a–b, R19a–f** strip, jet, screen and FRW requests. Different hypotheses and receipts.

## 8. Independent runnable calculation

Executed in isolated CPython 3.12.3, stdlib only, no project inputs. Feed the block to `python3 -I -B -S -` on stdin. Input SHA-256 `96a971a63e62a86aaa8b34461dc85192f44945909fba53a2f0f5cb406aa53157` including final LF. The moment columns are monotone left/right bounds (omit the nonnegative last lower rectangle; cap tail below $10^{-11}$), not high-accuracy quadrature estimates. I used Decimal precision 46 with correctly rounded elementary functions and guard slack, **not** a formal directed proof of every printed digit. At the first nonzero cap node $1-S>10^{-9}$; step exponents below 66,000 in magnitude, $v>3/4$ on variation cells. These leave ample room relative to the $10^{-15}$ derivative guard. Use the wider inequalities in §4, not nearest-rounded displays. I did not duplicate every directed integer table entry of v9.

Projection intervals assume IEEE binary64 basic operations, one outward neighbour, endpoint exponentials via high-precision decimal and padded conversion. Inputs for the coarse switch use the proved derivative ceilings $(4,32,850)$; the adaptive check instead uses the logistic derivatives and §5.3 endpoint envelopes. It checks $-(u+zu')$, density at one, shifted null at zero and DEC at the stated ratio. The stress rows give absolute ceilings on $C_E-H_E,C_E,C_E+H_E,H_E,H_p,G_E+C_E-H_E$, then derivative ceilings and first three floors on the first range. Count rows are real thresholds before strict integer rounding. The four gaps and midpoint use **floating probes only** (logistic tails replaced by endpoint limits within .0015, baseline truncated at $z=17.5$); these do not prove global signs or a certified optimum. All checks here are analytical or numerical, not Lean.

```python
from decimal import Decimal as D, getcontext
from math import pi,isqrt,fsum,exp,sqrt
from fractions import Fraction as F
getcontext().prec=46
h=D('1.5'); end=D('21.5'); top=D('0.00002')
def node(z):
 b=end-z
 S=(-2*(z-h)+D('.05')-1/b).exp()
 return S,(2+1/b**2+2/z)*S/z**2
# Independent monotone rectangles; same speed regularization, no f_m division.
def base(throat,n=65536):
 s=[D(0)]*3
 for j in range(n):
  y=D(j)/n
  if throat:
   S=1-y*y; z=h-S.ln()/2
   m=(1+z)/(4*z**3); B=16*(z-1)*S/z**2
  else:
   t=4*y; z=h+t*t; S,P=node(z)
   m=P*t/(1-S).sqrt() if j else P/(2+D(1)/400).sqrt()
   B=8*(z*P-4*S/z**2)
  v=(m,m*B,16*m*S/z**2)
  if not j: first=v
  for i in range(3): s[i]+=v[i]
 d=D(1 if throat else 4)/n
 return [((a-b)*d-D('1e-20'),a*d+D('1e-11')) for a,b in zip(s,first)]
def show(name,vals):print(name,*['%.10f:%.10f'%v for v in vals])
cap=base(False); th=base(True);show('base',cap);show('throat',th)
def step(z):
 if z<=2:return D(0)
 if z>=3:return D(1)
 return 1/(1+(1/(z-2)-1/(3-z)).exp())
# Integral parts of M', C', -(B+2C)' (linear), (B+2C)' (quadratic).
lo=[D(0)]*4;hi=lo.copy()
for start,stop,n in [(2,3,65536),(3,6,16384),(6,16,4096),(16,end,1)]:
 dx=D(stop-start)/n; x=D(start); T=step(x); S,P=node(x)
 for j in range(n):
  z=x+dx; U=step(z); R,Q=node(z) if z<end else (D(0),D(0))
  for acc,w,a,b,p,iv in [(lo,x,T,R/z**2,max(0,Q-(4*top if x<3 else 0)),1/(1-R).sqrt()),
                         (hi,z,U,S/x**2+top*U,P,1/(1-S-top*U*z*z).sqrt())]:
   c=w*a*iv**3*dx
   if x<3: acc[0]+=c*b/2
   elif acc is lo: acc[0]+=c*b/2
   else: acc[0]+=c*(S/x**2+D('1.5')*top*S*iv**2)/2
   acc[1]+=8*c*b*b
   acc[2]+=8*w*p*iv*(U-T); acc[3]+=2*c*(w*p)**2
  x,T,S,P=z,U,R,Q
vc=(1-top*end**2).sqrt(); err=D('1e-15')
dm=(lo[0]-1/(2*(1-9*top).sqrt())-err,hi[0]-D('.5')+err)
dc=(lo[1]-8*top/vc-err,hi[1]+err)
db=(lo[3]-hi[2]-2*dc[1]-err,hi[3]-lo[2]-2*dc[0]+err)
show('slopes',[dm,db,dc]);
M,B,C=[(2*l+min(0,top*p),2*u+max(0,top*q)) for (l,u),(p,q) in zip(cap,[dm,db,dc])]
q=(M[0]/B[1]-1,M[1]/B[0]-1);g=(C[0]/B[1],C[1]/B[0]);
dq=tuple((dm[i]-(1+q[i])*db[1-i])/B[1-i] for i in [0,1])
dg=tuple((dc[i]-g[i]*db[1-i])/B[1-i] for i in [0,1])
show('zeros slopes',[q,g,dq,dg]);print('margins %.10g %.10g %.10g'%(D('.353')*B[0]-M[1],D('.353')*th[1][1]-th[0][0],B[0]*dq[0]*top/4))
area=F()
for i in range(1,80):
 a=F(i*i,20000-i*i)
 z=F(3,2)+sum(a**k/k for k in range(1,23,2))+a**23/(23*(1-a*a))
 area+=F(isqrt(int(10**20*(2+2*z))),10**10)/(100*F(2003,1000)*z*z)
print('distance %.12f %.10f'%(area,area*area*224/22))
from decimal import Decimal as D,getcontext
from math import nextafter,inf,pi,exp
from fractions import Fraction as F
getcontext().prec=46
def box(a,b):return I(nextafter(a,-inf),nextafter(b,inf))
def asI(s):return s if isinstance(s,I) else I(s)
class I:
 def __init__(self,a,b=None):self.l=a;self.u=a if b is None else b
 def __neg__(s):return I(-s.u,-s.l)
 def __add__(s,o):
  o=asI(o);return box(s.l+o.l,s.u+o.u)
 __radd__=__add__
 def __sub__(s,o):return s+(-o)
 def __rsub__(s,o):return -s+o
 def __mul__(s,o):
  o=asI(o);v=(s.l*o.l,s.l*o.u,s.u*o.l,s.u*o.u);return box(min(v),max(v))
 __rmul__=__mul__
 def __rtruediv__(s,o):
  assert s.l>0;return o*box(1/s.u,1/s.l)
 def __truediv__(s,o):return s*(1/asI(o))
 def __pow__(s,n):return s if n==1 else s*s**(n-1)
 def __abs__(s):return max(abs(s.l),abs(s.u))
def stress(z,u,i,j,k):
 m=3*i/(2*z); n=2*u/z**2+i/(2*z); R=m+3*n
 f=3*j/z+3*i/z**2-12*u/z**3
 g=3*k/z-18*i/z**3+36*u/z**4
 h=(1-u)*g-i*f/2; l=(1-u)*f/z
 H=(2*h+4*l-R**2/2+2*R*n)*8/6
 P=(-6*l+R**2/2-2*R*m)*8/6
 C=8*u*(u-2*z*i)/z**4
 return H,P,C,h,f,g,l,n,R
def S(z):return float((3-2*z+D('.05')-1/(D('21.5')-z)).exp())
def bound(start,last,count):
 peak=[0]*6; slope=[-inf]*4;low=[inf]*3
 for t in range(count):
  a,b=[D(start)+(D(last)-D(start))*j/count for j in (t,t+1)]
  z=box(float(a),float(b)); w=1/(21.5-z); d=2+w**2; u=box(S(b),S(a))
  i=-u*d;j=u*(d**2-2*w**3); k=u*(-d**3+6*d*w**3-6*w**4)
  if a>=2:
   T,L,M,N=(I(0,1),I(0,4),I(-32,32),I(-850,850)) if a<3 else (1,0,0,0)
   e=I(0,1)/50000
   u+=e*z*z*T;i+=e*z*(2*T+z*L)
   j+=e*(2*T+4*z*L+z*z*M);k+=e*(6*L+6*z*M+z*z*N)
  H,P,C,h,f,g,l,n,R=stress(z,u,i,j,k)
  G=(u+z*i)/z**2
  vals=[C-H,C,C+H,H,P,G+C-H]
  peak=[max(x,abs(y)) for x,y in zip(peak,vals)]
  if a<D('1.55'):
   U=u*(d**4-12*d*d*w**3+24*d*w**4+12*w**6-24*w**5)
   R3=3*U/z-3*k/z**2-18*j/z**3+90*i/z**4-144*u/z**5
   dh=(1-u)*R3-3*i*g/2-j*f/2; dl=((1-u)*g-i*f-l)/z
   dn=(3*i/z+j-8*u/z**2)/(2*z)
   dH=(2*dh+4*dl-R*f+2*f*n+2*R*dn)*8/6
   dC=-16*(i*i+u*j)/z**3-4*C/z
   dG=(2*i+z*j)/z**2-2*G/z
   slope=[max(x,y.u) for x,y in zip(slope,[dC-dH,dC,dC+dH,dG+dC-dH])]
   low=[min(x,y.l) for x,y in zip(low,vals)]
 print(start,*['%.4f'%x for x in peak])
 if start=='1.5':print('slopes and floors',*['%.4f'%x for x in slope+low])
for row in [('1.5','1.55',100),('1.55',2,900),(2,3,500),(3,8,500)]:bound(*row)
z=F(3,2); i=-F(801,400); j=i*i-F(1,4000)
a,p,c,hx,*_=stress(z,F(1),i,j,i**3-6*i/8000-F(6,20**4)); d=24/z**4
print(a,-p,c,d,hx,360*(c+a))
for r in [1,10]:print('vector',r,*['%.6f'%x for x in [c-9*a/31,c-a/r,d-p/r]])
print('cross %.8f'%(28836*pi/(1800*(c+a))))
for r in [5,8.5,9.058,9.0701]:
 print(r,*['%.5f'%v for v in [28836*pi*r/5,360*r*(c*r-a-F(1603,1800)),360*r*r*(c+a)]])
# Numerical cross-check, not interval evidence: actual logistic step.
from math import exp,expm1,sqrt,fsum
def jet(z,e):
 b=21.5-z; t=z-2; l=-2-b**-2
 u=exp(.05-2*(z-1.5)-1/b)
 if t<=.0015 or t>=.9985:T=int(t>.5);L=M=N=0
 else:
  T=1/(1+exp(1/t-1/(1-t))); d=1/t**2+1/(1-t)**2
  j=2/(1-t)**3-2/t**3; k=6/t**4+6/(1-t)**4; r=T*(1-T)
  L=r*d; M=r*(j+(1-2*T)*d*d); N=r*(k+3*(1-2*T)*d*j+(1-6*r)*d**3)
 return (u+e*z*z*T, l*u+e*z*(2*T+z*L), u*(l*l-2/b**3)+e*(2*T+4*z*L+z*z*M),
         u*(l**3-6*l/b**3-6/b**4)+e*(6*L+6*z*M+z*z*N))
for z,e,r in [(2.225,0,8.43),(2.2,2e-5,8.55),(2.2,2e-5,8.5),(2.2,1e-6,8.5)]:
 u,i,j,k=jet(z,e);H,P,C=stress(z,u,i,j,k)[:3]
 print('gap %.8f'%((4*u+z*i)*z*z+z**4*(-H+P+r*C)-24*r*u*u))
def moments(e):
 n=32768; h=4/n
 def sample(i):
  t=(i+.5)*h;z=1.5+t*t;u,l,*_=jet(z,e)
  v=sqrt(-expm1(-t*t*(2+1/(20*(20-t*t))))) if z<=2 else sqrt(1-u)
  m=(2*u-z*l)*t/(v*z**3)
  return m,-8*(2*u+z*l)*m/z**2
 return tuple(h*fsum(c) for c in zip(*(sample(i) for i in range(n))))
M0,B0=moments(0); data=[]
for e in [1e-5,2e-5]:
 M,B=moments(e); data.append(((M+M0)/(B+B0)-1,B+B0))
K=sum(x for x,b in data)/2; r=-14*K
print('midpoint %.12f %.9f'%(K,r),*['%.8g'%((K-x)*b) for x,b in data])
for r in [9.058,9.06934,9.070852]:print('split',r,'%.3f'%(360*r*r*(c-a/14)/84))
# Adaptive switch verification using mixed stress, not the expanded gap.
def verify(z0,z1,L,E,r):
 z=box(z0,z1); w=1/(21.5-z); d=2+w**2; u=box(S(D(z1)),S(D(z0)))
 i=-u*d;j=u*(d**2-2*w**3);k=u*(-d**3+6*d*w**3-6*w**4)
 a,b=(z0-2,z1-2) if z1<=2.5 else (3-z1,3-z0)
 if b<=1/16:T,J,K,U=I(0,1)/3000000,I(0,1)/5000,I(-1,1)/10,I(-60,60)
 else:
  def gate(x):return float(1/(1+(1/D(x)-1/(1-D(x))).exp()))
  T=box(gate(a),gate(b)); W=T*(1-T); t=I(a,b)
  x=1/t; y=1/(1-t); d=x*x+y*y; f=2*(y**3-x**3)
  J=W*d;K=W*(f+(1-2*T)*d**2)
  U=W*(6*(x**4+y**4)+3*(1-2*T)*d*f+(1-6*W)*d**3)
 if z0>=2.5:T,K=1-T,-K
 u+=E*z*z*T; i+=E*z*(2*T+z*J)
 j+=E*(2*T+4*z*J+z*z*K); k+=E*(6*J+6*z*K+z*z*U)
 H,P,C=stress(z,u,i,j,k)[:3]; G=(u+z*i)/z**2
 v=[-u-z*i,G-H+C,G-3*u/z**2-H-P,G+3*u/z**2-H+P+r*(C-24*u**2/z**4)]
 if min(y.l for y in v)>0:return 1
 assert L<19
 m=(z0+z1)/2
 return verify(z0,m,L+1,E,r)+verify(m,z1,L+1,E,r)
for d,r in [(50000,I(43)/5),(1000000,I(17)/2)]:
 print('passed switch cells',sum(verify(2+n/16,2+(n+1)/16,4,I(0,1)/d,r) for n in range(16)))
```

Observed exit 0, stdout SHA-256 `698ebac1210601290be080a1e75abc2ad19f26b976f91ba348069903379196e5`:

```text
base 0.5438791797:0.5439431260 1.5444908069:1.5447190243 2.6427445167:2.6431992461
throat 0.1360041376:0.1360069633 0.3849553375:0.3849653845 0.6608820541:0.6609021480
slopes -0.4857605591:-0.4856950674 -1.4119476922:-1.4096178735 0.0030333721:0.0032029827
zeros slopes -0.6479137542:-0.6478139616 1.7108253832:1.7113882648 0.0034137295:0.0037466402 0.7815801362:0.7833053465
margins 0.00251428935 -0.0001113568426 5.27242569e-08
distance 0.343377354077 1.2005178924
1.5 8.3182 11.0767 13.9423 3.5953 5.9955 7.4295
slopes and floors -54.8534 -49.3011 -41.3836 -52.9934 4.5795 8.1748 11.6706
1.55 4.6806 8.1793 11.7775 3.6595 5.7389 3.8900
2 1.6784 0.6088 1.4548 1.5446 3.4583 1.5271
3 0.5468 0.0032 0.5406 0.5436 0.3750 0.5201
1818068947/648000000 3214409/540000 22424/2025 128/27 114956761/64000000 8993748947/1800000
vector 1 10.259033 8.267918 10.693350
vector 10 10.259033 10.793014 5.336002
cross 3.62615722
5 90590.96576 93009.03070 124913.17982
8.5 154004.64179 276713.39664 360999.08968
9.058 164114.59357 315027.98319 409951.88532
9.0701 164333.82371 315886.31885 411047.87361
gap -0.01683885
gap -0.05744107
gap -0.22250707
gap 0.26944097
midpoint -0.647863844191 9.070093819 5.5672499e-08 -5.5672245e-08
split 9.058 3823.352
split 9.06934 3832.931
split 9.070852 3834.209
passed switch cells 1267
passed switch cells 884
```

**Final lock — R22 v9 · physics · `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7`.** Scoped analytical claims supported; no controlled quantum application, external replay or human approval. Hold submission.
