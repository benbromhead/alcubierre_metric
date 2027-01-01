# R24 v9 · Independent correctness review 15

<!-- review: correctness 874b93c3015d0fb91a7c6025b6142089c34cce49726b79bfd82dfa50d4699293 -->

## Abstract and agent verdict

**Minor clarification and citation correction; HOLD submission.** I independently hashed [v9](non-frw-anec-counterexamples.md) to the digest above. This is an adversarial mathematical **agent review**, not peer review. I did not find a failure of the six counterexamples to the unreduced conformally flat law. The finite negative integral is of the **Einstein total** on a complete achronal line. Only the bag certifies all null initial data on the same chart. The wedges $\alpha<0,\beta>3|\alpha|/4$ and $\alpha>0,\beta<-3\alpha/2$ allow arbitrarily small amplitude; none of the six passes the joint $.01$ amplitude and $.01$ relative derivative tests. In particular my independent rational calculation from the warped metric supports the new switch proof for every coefficient in $[0,1/50000]$, with the additional pure-cap restriction $8r\epsilon\le1$. I also get opposite DEC outcomes at $r=8.5$ and reject treating $8.6$ as a sharp threshold. The separate journal conclusion on cluster intervals survives, **not** the old auxiliary slope argument in reviews 13–14.

| Symbol | Meaning in this report |
|---|---|
| $G,Q,D$ | Einstein total, net local correction, conserved residual $G-Q$ |
| $Q_q,Q_g,\mathcal T$ | assigned field term, right-side gravitational term, assigned sum $D+Q_q=G-Q_g$ |
| $\alpha,\beta,a_q; A,r,q$ | net box, Euler and assigned box coefficients; $-\alpha,\beta/A,a_q/A$ only for negative $\alpha$ |
| $f,F,f_g$ | $1-\alpha R/3$, rank-one algebraic null multiplier where defined, $1+(a_q-\alpha)R/3$ |
| $s,v,\xi,y; w$ | flat wave coordinates, log conformal profile excluding constant scale |
| $L,z,b,S,e,u,j,k,h$ | bag scale, scaled radius, $43/2-z$, (22) baseline, active cap coefficient, potential, $zu',z^2u'',z^3u'''$ |
| $P,N,E,\Delta$ | normal pressure, normal-minus-slice, density and density minus pressure, scaled by $L^2z^4$ |
| $M_i,B_i,C_i$ | positive mass, box and Euler moments per active visit or throat half, respectively |
| $w_J,U_J,m_J,X_J,\lambda_J$ | journal log slope, profile times its argument derivative, $(1-w_J)U_J$, $\dot w_J-m_J$, $w_J/U_J$ |
| $B_J,C_J,J,M_J$ | minus half journal affine Einstein contraction, residual contraction, return invariant, turn maximum of $m_J$ |

Other indexed symbols and display numbers follow v9. The program uses local identifiers. Bracketed primary numbers below follow the [numbered bibliography](non-frw-anec-counterexamples.md#references); documentary sources are numbered separately from 34.

## 1. Disposition and revision evidence

**R24v9M1 (minor, §§4.3, 5.2, table).** Specify the continuous-extension convention once: smooth isometric embedding as a proper open subset in a connected time-orientable spacetime of the same dimension with continuous Lorentz metric. This is the direct scope of [20], pp. 4 and 8, not an assertion about arbitrary weak embeddings. If allowing a non-time-orientable connected target, lift to its time-orientation double cover: the orientation on the source selects a smooth embedded sheet, still proper, and the lifted metric is continuous. This does not give a continuous verdict for the incomplete shifted wave. This qualification also addresses R20v10P2 here.

**R24v9S1 (minor, §7.2 and ref. 33).** In the version linked, supplement §7 contains (S27), (S29)–(S31); **(S32) is in §8**, PDF p. 14. Cite §§7–8, or end the citation at (S31) if using just the subtraction comparison. The null reduction is unaffected.

**R24v7M3 (mathematical switch and no-return objections answered here; release part open).** I reconstructed the smooth crossing, computed both independent tensor entries and enclosed the actual step and tails below, not just the unswitched null inequality. This does not authenticate formal execution or close the per-family reproducibility gate. I used the [requests and ledgers][34], [v8 pair][35] and [later evidence][36]. My SHA-256 prefixes for reviews 13/14 are `cbe389fdf51b5bec` and `6d14560b90f54d0a`. They concern `5d399b55bdaee944`, not this target.

| Request | Disposition on these bytes |
|---|---|
| R24v8M1 | Repaired abstract, §1.3, §6.2. The bound uses monotone null coordinates on future causal paths. The rectangle has nonzero null rotation proportional to the change in transverse gradient; iteration sends a component of $dR$ to infinity, but is not future causal. |
| R24v8P1 | Repaired §4. The throat wedge is contained in the exponential one. Certified WEC versus analytical DEC is the distinction, not a third new sector. |
| R24v8P2 | Repaired §3.2. The transverse gap starts at $(4r-3)F_p^2$; integrating the divergence equation from zero gives cubic normal pressure. Thus the inverse scalar has mass squared $1/A$ but no first-order stress. |
| R24v8P3 | Repaired §§3.2, 7.1. For the tuned scalar $f_g=2f-1$, giving unattained $149/150$ rather than $299/300$ on the optimized $.01$ lens. |
| R24v8E1 | Repaired §§1.3, 6.1, 7.1. No separate variation cap in the basic jet result; transport remains mandatory. The independent algebraic floor needs the full real spectrum. |
| R24v8E2 | Supported §7.1 including Jordan blocks. $\lvert a_q\rvert\le\beta$ and $\lvert\beta R\rvert\le4c$ give $f_g\ge1-5c/3=59/60$ at $.01$. Equality forces scalars, $\alpha=-\beta/4$ and four roots $-c/\beta$. At equality the negative box coefficient multiplies a nonnegative spatial trace at the scalar minimum. Boost toward the null kernel of the highest nonzero nilpotent power: all extra algebraic contractions tend to zero, leaving density at most $-(c+c^2/3)/\beta$. Nearby strict WEC germs are not excluded. |
| R24v8E3 | Supported §7.1. With $\alpha=-c\beta/(4m_{\rm loc})$, the assigned value $1-2m_{\rm loc}/3-c/6$ has no uniform lower bound. The complex block contributes $-2m_{\rm loc}/\beta$ to trace but no real root. A quartic changes the scalar Hessian freely: fourth powers and cubic-linear monomials map onto all quadratic monomials under the flat box. The trace reversal here is invertible. Timelike dust lies strictly inside all four cones on a compact normalized causal section, and simple eigenvalues persist locally. No complete example follows. |
| R24v8E4 | Source distinction supported §7.2, locator S1 above. For null-only dependence the Ricci endomorphism squares to zero and the scalar vanishes. No choice of these coefficients supplies the missing state term. |
| R24v8E5 | Fixed R11 v7 references §§3.2, 6.2. I checked the locks at 595–622, 651–661, 759–793, 960–1019. R11 v8:675–695 uses the outward running minimum, not pointwise barrier necessity. No A02i.15 transfer to sharp width. |
| R24v8E6 | R20 v9:154–164, 296ff, 496–506, 525ff frozen; v10:329–337 separately supports timelike escape. Correct two-sided cut restriction, §4.2. See M1. |
| R24v8E7 | R22 v7:232–307, 321ff, 495–537, 541ff, 656–692 frozen, v8 §§5.1–5.4 separate. The two visits, single-field distance and signed split are not a continuation of R20. |
| R24v8E8 | R19 v8:154–177, 948–971 frozen; v9:154–177, 1023–1046 comparison checked below. No replacement by the conditional sign. |
| R24v8E9 | R17 v8:311–316, 469–653 including 538–549, 693–744 frozen. V9 §3.8 corrects the **journal** endpoint argument. Neither that argument nor an arbitrary one-ended jet is a premise of (28). |

I matched the five frozen public comparison files at `cbb01ab8` to the full A.2 digests (R11/R17/R19/R20/R22 prefixes `852acfa7821e`, `1de26af26f63`, `e5e22e0da114`, `20f98017e605`, `44d653667550`), also the FRW synthesis `e394562d5e7a`. The later local comparisons [37] hash to `9cdd61fdbdec`, `35a534408d86`, `fa63a0578c0a`, `1569533a7ea2`, `02d83a59b4b7` respectively. I followed R20 from [v3 reports 5/6][38], not v4 as the origin. The public v3–10 bytes match, in order, `31ceb7f62550`, `94d748ebf8d8`, `1593bded85df`, `5044d0a0b4fa`, `e5a502844497`, `d6c474055ddc`, `20f98017e605`, `1569533a7ea2` (pairs 5/6 through 19/20). V3 M1–3 and P1–3: dimensionless simple eigenvalue, translated parameter not null covector, off-neck DEC, conditional scalar versus finite term, sourced wall equation and FRW conventions survive in §§1,4,7. V4–8 refinements: retain the corrected throat coefficients, fixed-profile cuts, energy normalization and different source assumptions. V9 M2/P1–2 and v10 M1–2/P1: timelike escape, crossing versus local signs, allocation and two-sided restriction checked; a one-sided AdS ray on the flat tail would defeat the stronger wording. V10 P3 is a useful extra caution: curvature thresholds do not bound residual density. No sibling clearance or transfer of interrupted roles.

## 2. Metric-to-pressure attack on §§5.1–5.2

The cap has $Z=\epsilon^{-1/2}\operatorname{sech}\zeta_{\rm b}$ and $V_{\rm r}=-\tanh\zeta_{\rm b}$. The rational conformal factor, not a logarithm, covers the cone. Starting just past the cap maximum, descent to $43/2$ has nonzero speed; uniqueness agrees with the cap while $Z\ge43/2$. On $[2,43/2]$ the squared speed exceeds $.6$; below 2, $(1-u)/(z-3/2)$ is smooth positive with limiting value $801/400$. Write $Z=3/2+d^2$ and use the signed square root $d$ with sign of the speed. Then $2d'=Z\sqrt{(1-u)/(Z-3/2)}$ in logarithmic time, positive and regular across zero. This continued pair solves **both** ODEs by continuity; uniqueness excludes a pause despite the apparent nonuniqueness of the squared first integral. The potentials agree on a neighborhood of the turn. Outbound the speed cannot change sign and beyond $43/2$ it is exactly one. Flat jets at the joins ensure smoothness; the earlier ascending occurrence of each radius lies in the pure cap. Only two active visits, no third mass. The intrinsic stationary radius squared times scalar is $-2409/800$ versus $-3$ for (18).

For the warped metric in $L$ units the mixed normal/slice connections are $\Gamma^x_{ij}=-ZZ_x\bar g_{ij}$, $\Gamma^i_{xj}=Z_x\delta^i_j/Z$, with slice connection that of the unit hyperboloid. Thus sectional curvatures are $-Z_{xx}/Z=u'/(2z)$ and $(1-Z_x^2)/Z^2=u/z^2$. Multiply Ricci by $z^2$ and the scalar Hessian by $z^4$ in those units. The normal and triple eigenvalues are respectively
$$
 a=3j/2,\quad b_1=2u+j/2;\qquad
 x_1=3(1-u)(h-6j+12u)-j d_1/2,\quad y_1=(1-u)d_1,\quad d_1=3(k+j-4u).
$$
Indeed $Z_{xx}=-u'/2$ even at the turn, and the Hessian on a slice is the logarithmic warp derivative times the normal scalar derivative. Put $R_0=a+3b_1$. For either pair $(v_1,w_1)=(a,x_1),(b_1,y_1)$ the scaled entry is
$$
 z^2(v_1-R_0/2)-\tfrac43[2(w_1-x_1-3y_1)+R_0^2/2-2R_0v_1]
 +8r[v_1^2-2R_0v_1/3+R_0^2/4-(a^2+3b_1^2)/2].
$$
The two entries are $P,-E$ (the polynomial entries, not just the dimensionless components in draft §5.1). Expanding gives $P=-3uz^2+24(1-u)(k+j-4u)+6j^2+24(r-1)u^2$. Applying $z\partial_z$ to the pressure polynomial, $3N=4P-zP'$ yields the same $N$ as the entry difference, including $+4jk$ in $\mathcal N_0$. This is a check independent of division by the radial speed. I obtain
$$
 \Delta=-48u^2-24uj-8(1-u)(5k+h)+(4z^2+64)u+(z^2+8)j+4jk-16ru(u+j).
$$

**Attack on the margins.** Direct reproduction of the 256 unswitched panels in the printed grouping gives lower endpoints at least 2.806 and 15.118 after the stated correction. In the interpolating box $0\le u\le.4$, $|j|\le2$, $|k|\le8$, $|h|\le32$, differentiating $P$ gives absolute bounds $(440,48,24,0)$ at one; differentiating the Euler addition gives $(58,7,0,0)$. For $\mathcal N_0$ the partials are $192u-72j-8k+8h-2z^2-128$, $-72u+24j+4k+z^2+56$, $8(1-u)+4j$, $-8(1-u)$. The combined bounds $(1200,235,40,8)$ therefore hold. The full product-rule loss $.177395z^5$ **would not suffice** with $.1z^5$ but the final 24 panels have reflected argument at most $3/32$; the tighter third derivative gives $.073395z^5$. The first two derivatives can retain the global estimates. I also tested the step directly, without this subtraction or the interpolating box.

**Independent verification (§7 attachment).** On 512 closed panels the full entry formula, enclosing all $e$ simultaneously, gives $-u-j\ge.247$, $E|_{r=1}\ge11.409$, $N|_{r=1}\ge45.131$, $\mathcal N_0-.106z^2(2u-j)\ge44.490$. Thus the slopes in $r$ of $N,E,\Delta$ are positive throughout the switch. I checked the two DEC sufficient ratios there by separate adaptive enclosures. Direct point **intervals** give strict negative upper bounds for $\Delta$ at $(z,e,r)=(89/40,0,8.43),(11/5,1/50000,8.5)$, hence the claimed failures, not a sharp curve.

Elsewhere subtract the pure $ez^2$ entries first, with $e=0$ below 2. The code evaluates the differences multiplied by $K^3/S$, where $K=b^2$ on the last unit, one elsewhere. Its $C,J,H$ are $K^i z^i S^{(i)}/S$ for $i=1,2,3$. Closing at $b=0$ only in the scaled expressions is harmless; there $S=0$ in the actual metric. The last unit uses $S\le\exp(-38.95)<10^{-15}$ (e.g. $\exp(2.5)>10$). For the subtracted DEC slope after dividing by $S$ I obtain $-16[(1+zS'/S)S+(4+zS'/S)ez^2]$, positive where required. The subtracted density and null slopes agree with §5.1. Restore the pure terms $N=0$, $E=3ez^4(1-8er)$, $\Delta=2E$, nonnegative **only with the stated restriction**. This verifies WEC on the entire allowed family and the off-switch DEC comparison from 8.5; the switch determines which of the stated sufficient ranges applies. It also verifies the lower $.106$ test, not every extremizing radius. I did not reproduce the historical subdivision counts of every Bernstein certificate.

**Causality and completeness.** Along a flat null chord $\sigma$ is affine. The pole has cost proportional to $\int(1+\sigma)^{-2}d\sigma$; the exterior costs infinite affine length too. If $\sigma$ is constant the contraction vanishes. Otherwise only the compact active set contributes and $Y_{\rm bag}>0$ there apart from the joins. The crossing is achronal by the flat cone inequality. Both boundary functions $T\pm\sqrt{1+|\mathbf x|^2}$ increase on causal curves. Bounded chart time excludes approaching the forward boundary, while unbounded $T$ would force $\tanh t_{\rm bag}\to1$ by the speed bound. Reverse for the past. Differentiation of $P_{\rm geo}$ gives the invariant of item 1; it excludes finite-time escape in $\sigma$ at either end. On compact interior $\sigma$ ranges the first-order system for position and momentum is linear with bounded coefficients along the solution, hence continues for all types. This establishes the hypotheses of [20], not by null completeness alone.

## 3. Remaining geometry and sharpness

**Reduction check independent of null projection.** With $g=C_{\rm met}U^{-2}\eta$, use $\Gamma^k_{ij}=-(\delta^k_iU_j+\delta^k_jU_i-\eta_{ij}U^k)/U$. For waves set $d_0=UU_{\xi\xi}-3U_\xi^2$ and let $B_0^{\rm mat}$ be the two-by-two coordinate Hessian of $U$ on $(s,\xi)$, padded by zeroes. Then $C_{\rm met}M=d_0I+2U\eta^{-1}B_0^{\rm mat}$; the square of $\eta^{-1}B_0^{\rm mat}$ is the raised outer product of its covariant $\xi$ column with itself. Thus even $U_{s\xi}^2$ contributes to the $ss$ entry. For the Hessian use the same connection on the differentiated scalar $6(d_0+U_\xi^2)/C_{\rm met}$. This reproduces the threefold and simple eigenvalues, (13)'s cancellation $1-(4\alpha+2\beta)b_D=0$, and leaves the exponential divergence identity used in P2. In particular, the linear scalar equation alone cannot imply WEC. For any flat null chord parametrized first by a flat affine variable, the physical parameter picks up $C_{\rm met}U^{-2}$; after integration by parts the Einstein integral is minus twice a positive multiple of the Dirichlet integral of $U$, if $UU'$ vanishes at the ends. A positive affine dilation changes the magnitude. Causal convexity is used for the vacuum restriction, not to infer achronality from flat separation.

* **A02 / A02c.** In the diamond construction, the two signed graph distances vary oppositely on future causal displacements. On bounded chart-time intervals their approach to either graph is excluded, and a bounded flat time also bounds transverse travel. The tails force a complete line into $v=0$ and hence zero transverse velocity. Checking the whole support then imposes the strict sheet inequality, not just the condition at one event. Conversely no conformal pole can rescue a finite flat endpoint of either lens. The instrumented tilt is different: a nonzero perturbation $j_{\rm cut}$ in the transverse velocity gives $r_{\rm cut}^2-j_{\rm cut}^2s^2$, losing an end; the intrinsic-diamond argument interpolates lines **within a compact diamond**, not across arbitrary holes. The ambient exponential has infinite null length by $w\ge0$; timelike continuation follows from the conserved null momentum and concavity in $s$. The periodic mirror has bounded factor and transverse force at fixed momentum. Their flat causal structures give GH, so [20] applies to these ambient continuations. Neither preserves residual NEC: use the cubic at $A_p=1$ and the opposite transverse phase respectively. The mirror pressure $-3\sigma_{\rm mir}^2F_h^2+O(F_h^3)$ and positive transverse gap, together with the NEC square completion, supply the lens DEC, not a uniform-in-sector amplitude. In both strict wedges one must impose the determinant guards **and** the amplitude test. No conclusion on equality rays from the leading term. Bounded connection integral for future causal transport does not give a relative slow regime.
* **AdS and shifted waves.** At fixed transverse coordinate changing-$s$ lines in the full charts are complete; the parallel $\partial_v$ family contributes zero. In a GH open restriction retaining one complete changing-$s$ line, null-rotate to zero slope, insert a short positive $v$ segment of length $d_w$ at zero, and use a diamond from $s=-2a_w$ to its upper end. Connected transverse interpolation and compactness keep the entire interval $|\xi-\xi_0|\le\sqrt{a_wd_w}$ inside at $s=-a_w,v=d_w/2$. This reaches every demanded transverse offset at sufficiently early times. A varying-$\xi$ **two-ended** line fails, even though $\xi=s,v=s/2,y=0$ restricted to a late static flat tail of the AdS continuation has infinite future length. Keeping just the AdS-side region during the pulse is not GH. At $s=0$ the continuation fails residual NEC for every $\xi>\log 2$; the opposite static-side finite end is an AdS horizon locally continuable beyond this chart, not evidence of inextendibility. On the AdS lens the wave has $F=0$; the static cutoff forces SEC failure, and scalar uniqueness at a constant vacuum obstructs a single smooth canonical field. For the shifted continuation, finite affine escape through $|\xi|\to\infty$ has divergent scalar. In the late static region a radial timelike geodesic with energy $E_t$ satisfies $\dot\xi^2=E_t^2 U^4-U^2$, so there is timelike escape too. Inextendibility at differentiability two uses exclusion of **all** bounded-curvature boundary approaches (control momenta on bounded $\xi$ strips), not just exhibition of one singular ray. The inverse scalar wall is sourced, not the homogeneous tensor-mode equation. No analogous continuous-inextendibility assertion from scalar blowup.
* **Throat.** Substituting $u=\exp[-2(z-3/2)]$ into the normal calculation (with throat radius in the same units), the pressure divided by $8u$ is $-3z^2/8+3(1-u)(4z^2-2z-4)+3z^2u+3(r-1)u$, as in (19). The affine dependence of the DEC gap and the positive derivative-polynomial coefficients after the quoted quadratic check imply a single controlling off-neck maximum, not a threshold deduced from a grid. I accept the supremum characterization ($r_*\simeq8.45048$), not a claim that every decimal has been independently certified here. The planar patch loses past length $\int_{-\infty}^0e^\tau d\tau$ at fixed normal coordinate. In the full extension the scaled slice velocity $b^2\dot X_{\rm slice}$ is parallel, giving a bounded radial speed at fixed energy, and the reparametrized complete de Sitter geodesic continues. The conformal product bounds radial displacement by elapsed slice time (strict for timelike paths); hence the crossing stays achronal, Cauchy levels persist, and [20] applies to the extension. Topology $\mathbb R^2\times S^2$, not the bag chart.

**Witness scales.** The two pulse amplitudes at $.01$ for the optimized exponential scalar and vector examples are approximately $.002264617$ and $.001314292$ (fixed midpoint, lens and clock). The first crossing uses strict increase of the scaled trace or simple eigenvalue through the bracket, and the image extends to but excludes $2\varepsilon/\mathrm e$. The respective $f$ infima are $299/300$ and about $.998063$. Both pulse families have $f\ge1-c/3$, no generic common rank-one multiplier, and relative box limits $+1,-1$ in $|\alpha|$ units, even when the mirror gradient contraction is tiny. The AdS wave has $f=1$, minimum $F=0$, amplitude $3/2$ and an unbounded frame term; constant wave scalar does not suppress the static-side Hessian ratio of order $\delta_*^{-4}$. For the shifted wave $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$. The **simple** amplitude exceeds $9/11$, not each eigenvalue. In fact for $y_D=Z_D/b_D\ge1$ the invariant box ratio is $2\beta b_D y_D/|2-y_D|\ge 2\beta b_D>3/5$; at two the box does not vanish. So even after changing tetrad at least one normalized diagonal exceeds $.15$ wherever the ratio is defined. No GH cut improves this test. Throat/bag neck pairs are $(32/3,16r)$ and $(803/75,801r/50)$, $f_{\min}=-23/9,-578/225$, $F_{\min}=f_{\min}-64r/9$ in each case. The normal relative Hessian costs $32r/3$ and $>10.7r$ in $\beta$ units; the **outgoing** flat join has divergent $b^{-4}$ ratio. No uniform small frame/stress conclusion from species scaling.

**Jet and FRW barriers.** Equations (26)–(28) are on an unbroken whole affine line; the profile bridge needs varying flat quadratic argument, not a constant ray or branch-spliced coordinate. Differentiation gives $(\theta_LB_L)^{\cdot}=-2m_L\kappa_L-A_L\theta_L^2$. Dividing the compensated derivative by $f$ produces the mixed term $e_Ls_f\theta_L$; $|e_L|,|h_L|\le1$ yields the printed half-square and $Z_L^2\le10(s_f^2+\theta_L^2)$. Either nonzero sign of $Z_L$ contradicts existence on one end. I accept the analytic corner determinant improvement to $1/2$ with its equality argument. The cited $429/743$ is a companion improvement, not this certificate. At $3/4$ the square-root product profile has constant nonzero negative contraction (hence fails integrability); the $L^1$ flux proof must use both tails and the equality exclusion. The pure Euler selected end, proper image cost one and whole-axis cost $3/2$ are not general jet thresholds. At $.01$, negative Euler transfers NEC; for positive Euler a wholly real spectrum somewhere rules out collision with the separated complex branch on a connected chart. No transfer in the everywhere-complex case by simply ignoring the pair. The linear Siklos example at three is a boundary check, not a seventh small witness.

R19 I uses $\alpha>0$ and the sign only where $Y_{\rm fl}>0$. **II needs global residual NEC**, flat slices and $\beta+9\alpha\le0$ for the monotone $\Omega_{\rm fl}$ result. At $H=-t^3,\alpha=1,\beta=-9$ the conditional test is empty but $\dot\Omega_{\rm fl}(0)=12$; $H=-1,\alpha=\beta=0$ separates $Q_{\rm fl}$ from $\Omega_{\rm fl}$. The separate full flat rigidity tests use a positive smooth scale for all cosmic time, entire Euclidean slices, global residual NEC and both infinite null ends; $F>0$ alone needs $\beta\ge0$ in that alternative. For $\beta=0,f>0$, $D_{kk}=fG_{kk}-f''$ gives the square bound $-(\theta_{\rm fl}+v_{\log})^2/3$ directly. Global null completeness follows by translation and rotation from the one full line; achronality follows in the conformal slab. Do not substitute just one complete line in a general splitting theorem, or transfer these statements to a closed bounce.

## 4. Physical assignment and separate energy tests

In $\hbar=c_{\rm light}=1$ units $\ell_P^2=G_N$, multiply stress by $8\pi G_N$. With $d_P=\ell_P^2/(360\pi)$ I get $(a_q,\beta)=d_P(n_0+6n_D+v_1n_1,n_0+11n_D+62n_1)$ counting real conformal scalars, Dirac fields and Maxwell vectors. Trace checks: $-6\Box R,E_4/2$. The Lorentz action $+\kappa\int R^2$ with volume form varies to $-\kappa H^{(1)}$ per volume, so $Q_g=16\pi G_N\kappa H^{(1)}$, $\alpha=a_q-96\pi G_N\kappa$, $\alpha_0=2\kappa$. Going from $+12$ to $-18$ **at fixed law** requires decreasing $\kappa$ by $n_1/(1152\pi^2)$. An arbitrary trace does not select a state. Negative $\beta$ is impossible for these counts. Equal natural scalar coefficients miss all six sectors, not necessarily R11's distinct two-null comparison. The compensated scalar at $r=1$ has $\kappa=n_0/(17280\pi^2)$. Unshifted vectors give $r=31/9$ at $-18$, $\beta/\alpha=31/6$ at $+12$. For the former, $\sqrt A=\sqrt{n_1/(20\pi)}\ell_P$ crosses one Planck length at 63; neck Ricci in Planck units is $320\pi/n_1$ and $1602\pi/(5n_1)$, requiring 1006 and 1007 respectively for strict subunit cost (62330 and 62408 tuned scalars at the same ratio). At fixed $A$ large $r$ need not suppress the normalized residual. The small exponential contacts yield approximate scalar/eigenvalue costs $(11.310,5.645)/n_0$ and $(.3652,.1824)/n_1$. Large counts do not remove the coefficient-scale derivative test or justify perturbative reduction.

Order **NEC/WEC/DEC/SEC**, global on indicated domains; ? not established or no assignment. On every row $G,Q$ each give NNNN, by negative Einstein integral and residual NEC on the retained line. Universally for zero gravitational term the last three columns are NNNN, YYYY, NNNN respectively (algebraic convention even when no such species). Otherwise:

| Domain and assignment | $D$ | $Q_q$ | $Q_g$ | $\mathcal T$ |
|---|---|---|---|---|
| A02 guarded lens, tilt; named nonzero shifts | YYYN | NNNN | NNNN | NNNN |
| A02 continuation, same shifts | NNNN | NNNN | NNNN | NNNN |
| Mirror lens / ambient, small fixed-sector pulse | YYYN / NNNN | ???? | ???? | ???? |
| AdS lens / ambient | YNNN / NNNN | ???? | ???? | ???? |
| Shifted lens / ambient, stated tuned scalars | YYNN | NNNN | NNNN | NNNN |
| Throat, both domains, $0\le q\le r$ | `YY*N` | NNNN | NNNN | YNNN |
| Bag, $0\le q\le r$ | `YY*N` | NNNN | NNNN | YNNN |
| Bag $q=-1/10$ | `YY*N` | NNNN | NNNN | NNNN |
| 35 scalars and two $-18$ vectors, throat / bag | YYYN | NNNN | NNNN | NNNN / YNNN |
| Two Dirac and one $-18$ vector, throat / bag | YYYN | NNNN | NNNN | NNNN |
| Other allocations not tested | same residual at fixed law | ???? | ???? | ???? |

Here the third slot marked `*` means Y iff $r\ge r_*$ on the throat; on the bag N through 8.43, Y from 8.6, from 8.5 Y for $\epsilon\le10^{-6}$ and at 8.5 N for $1/50000$, otherwise ? absent additional evidence. Use the cap restrictions together. In the mirror and A02 a positive rank-one gap plus nonnegative null dust and nonpositive normal pressure supplies DEC; contraction in a timelike slice direction approaching the dust kernel defeats SEC. In the shifted wave the two signs of normal pressure minus density at opposite locations defeat the two stronger tests. There a null direction killing $\ell$ need not be the integrated tangent. In the bag a positive $N$ tests NEC, not WEC by itself.

With the common positive normalization removed, the integrated total, field, gravitational and sum values per active contribution are $-M_i,qB_i-rC_i,-(1+q)B_i,(1+q)B_i-M_i$. Thus field and sum zeros are not interchangeable. For weights $(-1,159)$ the test ratio $76/719<.106$ and the throat sign obstruction separate the pointwise outcomes despite positive sums. For $(-6,84)$, $r=9.058$, $q=-.647$ lies between the **reported enclosed** zeros, negative throat and positive bag. I have not independently certified those narrow moment brackets or the near-critical tilt quadratures. Parallel or constant-argument lines may give zero. In the shifted scalar case $\alpha=0$ gives positive changing-$s$ sum, $\beta=4\alpha$ gives both signs. On A02 the negative-split example $r=7$ gives positive small-pulse axis sum despite negative total. $D$ means **residual**, not assumed classical matter. The inverse scalar plus dust, sourced scalar wall and branch-dependent normal reconstructions require separate field and join regularity. For the bag, divide $N$ by $z^4$ before taking the kinetic square root. Pressure conservation gives the leading $8c_\star v_c^2 S b^{-6}/z_c$ for that kinetic term, so the endpoint distance behaves as $2\sqrt{8c_\star/z_c}\sqrt S/b$. The force-to-distance ratio grows as $4v_c^2\log^4(1/d_\phi)$; extension by constants gives a smooth on-shell profile but not a locally Lipschitz force. A finite positive kinetic multiplet with such a Lipschitz force would be trapped by uniqueness after slice-null saturation. Neither a conserved decomposition nor a path length demonstrates a universal smooth matter action. No state or stability verdict.

## 5. Evidence and outstanding gates

**Source comparisons (consulted texts, not citation counts).** These are the particular points on which I rely; not an edition-by-edition audit.

* [1] p. 2 (1), Condition 1; [4] (22); [25] (83): ANEC, self-consistent matter and the local total here have different premises. [3] (28)–(35) has $\bar I=H^{(1)},\bar H=-H^{(3)}$, equal scalar coefficients, while (37)–(42) is a prescribed conformal perturbation. [5] Lemmas 1–2 concern complete null curves with a zero-null-curvature background, not the variable residual. [6] §II A–B (3)–(5), Thm 1 needs the minimal Hadamard scalar, causal isolation and geometric convergence with tube curvature/derivative controls. A retained line alone is insufficient.
* [2] (2.8)–(2.9) source ambiguity is $H^{(1)}$; [8] (14)–(15) metric variation sign must not be copied as a stress sign; [9] (2.6)–(2.11) and following text allow the vector change and either action allocation; [13] (3.3),(3.6)–(3.9) use Majorana counting and permit an independent radiation constant. [19] (2.7)–(2.8),(2.11)–(2.15) include the half-action convention and $+3H^4=-H^{(3)}_{tt}$ in flat FRW. [17] Definitions 1.1–1.2, Lemmas 2.1–2.4 give weights one and three for scalar propagation on admissible oriented causal images, not the stress formula. Restricting the vacuum on the flat domain and transporting its two-point function preserves positivity and Hadamard structure; no Dirac/vector expectation follows just from that. [10] [scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p. 3730 §§V–VI discusses selecting solutions; [11] (2.6),(3.5)–(3.11) reduces a perturbative radiation example, with nonzero expansion in its division step. Neither identifies the unreduced witnesses with a controlled branch.
* Geometry rather than dynamics: [14] (16)–(17) uses minus the profile and an extra scalar coupling; [15] (VII.2)–(VII.3) uses opposite signature; [16] (8)–(9) is static and sets classical stress to zero. [18] (2.3)–(2.4),(3.2) leaves the nonzero wall source here. [21] (1)–(2) uses the opposite flat signature. [28] (11) and [29] (33)–(35) are coordinate comparisons, the latter with $2\lambda^2=1$ and linear coefficient $-4$, not residual identifications. [12] after (9) and (10) uses a positive divisor; [26] (21) distinguishes signs. [27] §2.1 (2.9),(2.11),(2.16),(2.18) requires lowering an index for the Lorentz canonical test. [31] (2.3),(2.12)–(2.15) reproduces the negative-curvature static stiff scale (radius squared $1/16$, density 48 after normalization); [32] (7),(25) includes the independent constant. These are not claims of equivalent theories.
* [20] Thm 1 requires smooth time-oriented GH and timelike completeness, see M1. [22] (24)–(25) uses a weighted horizon expansion. [24] Thm 4.1 assumes global geometric NEC, null completeness and a null line. [23] Thm 1.6(i), its following qualification, (4.7) and §5: keep the printed dimension proviso and weighted completeness for the conformal argument; $f\,d\lambda$ need not be complete merely by positivity. [30] Thm 3.1(i), Lemma 3.4(i), (3.8)–(3.11): weight $-\log f$, **excess** one, ordinary null completeness, global weighted convergence, null line, support argument in the full GH comparison. In both reciprocal displays use the modified expansion in backward distance, with lower bound $-3$ divided by support length. The direct square inequality in §3 of this report is independent of that notation.
* [33] (1)–(7),(9)–(11),(19)–(20),(A1),(B1)–(B2),(S27),(S29)–(S32): $d\lambda=U_{\rm W}^{-2}ds$ gives $-2\int(U_{\rm W}')^2ds$ under the stated boundary condition. The finite rectangle loses the opposite affine direction. The complete torus pulse has area $3\bar G$ at the ends, two Maxwell and one massless Dirac per copy and changed zero modes. The signs of line and cut-weighted integrals actually differ in (S27). The current subtraction (S29)–(S31) is not $Q_g$. This is a text comparison, not validation of the quantum construction.

**Provenance [39].** I compared 95 public files to the untruncated tree's Git blob identities and local bytes, SHA-256 inputs against both recorded maps (75), and all 20 Challenge/Main digests to A.1. Exported declaration headers agree after ignoring line comments and spacing. In A.1 order, LF line starts (Challenge/Main): pulse 271/4509, mirror 271/4435, corner 269/3918, shifted 273/4446, throat 270/2451, gap 272/2078, bag 278/64, cap kernel 63/1545, Lorentz 36/215, plane 25/306. I inspected proof assembly including homotheties and pullbacks, not just file names. I did not typecheck any term. The `sorry` on the challenge side is not the submitted proof.

* Common chart definitions 19–64, 104–134, 158–191, 199–221: timelike-first metric congruence, smooth divergence-free stress, all-real affine nonvanishing null tangent and compact absolutely continuous timelike exclusion, integrable Einstein contraction, all 16 equation entries, global positive conformal pullback without target surjectivity. `Scl` is a remainder predicate. Lines 226–260 test **real** eigenpairs and the AC bounded-time endpoint condition where required. Smooth chart GH follows analytically. The mirror and exponential roots and corner are NEC roots. The shifted and throat claims use the stronger residual predicates, not a DEC theorem. The separate gap result is a WEC counterexample for $\alpha<0,0\le\beta<-\alpha$, not a WEC conclusion for the particular A02 pulse throughout that interval.
* Bag 223–272 uses causal WEC and all nonzero null initial data at zero, not an explicit null preservation conjunct (conserved analytically), nor `A_gh`. Main 64 uses the existential threshold and cap minimum. Kernel 63 controls signs and smooth profiles, not the crossing or a sharp allowed cap. Lorentz 9–59 proves $3/11$ and **three** flat checks, not all transport in the flat conjunct, spacetime realization or integral refinements. Plane Main 11–181 repeats at Lorentz 22–192; no imported chart theorem.
* Toolchain `leanprover/lean4:v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; nine ordered dependency pairs, compact JSON SHA-256 `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b`. Comparator names Challenge and Main, nanoda, permitted `Classical.choice`, `Quot.sound`, `propext`. Plain/paranoid matched target and source hashes; recorded accepted status 0 in ID order 88, 95, 139, 140, 144, 145, 164, 166, 170, 171, 174, 175, 176, 184, 185, 186, 188, 190, 374, 376. This is completion order, not editing history. Public `8c403a4` kernel precedes exposed assembly `7fb3248`. R24 public v1 and v3–8 match A.2 in order: `56685ec5b125`, `14b99da49d2f`, `cbe9a2a26bdf`, `814701f2c5a4`, `27b568b424d1`, `4269cb3878d7`, `5d399b55bdae`. V2 `d8e68a63` is documentary only. All 14 old R24 report digests occur in [34].

**Inherited requests and remaining objections.** Using [34]'s crosswalk, these dispositions are on this synthesis only:

1. R24a–f, R24v2M1–5/P1–6, v3M1/E2–13, v4M1–4/P1–5/E1–5 including sublabels: retain explicit law, dimensional signs, chart and line distinctions, counterterm ownership, whole-tensor conditions, clocks and formal boundaries. Satisfied in substance under the restrictions above; retain locator correction S1. R24v2M6 and v3E1 remain open for history/replay. R2–5, R7, R9, S02/S08/S10: distinguish the two syntheses and separate stationary work. No warp geometry or free-state conclusion.
2. R24v5M1–4/P1–4/E1–8 and v6M1–3/P1–3/E1–8: maintain graph restrictions, restricted-sector guards, signed moments not pointwise consequences, scale and shifted-tensor tests, one-dimensional bridge, zero sets and fresh digest labels. I find no reason to undo these resolutions. The two-null extension uses $0<s<1$ before undoing the boost; the missing $6D^2\mathscr E[j',j_2]$ prevents promoting the old cubic estimate. No sharp universal width, transverse hierarchy, long-duration stability or full-plane result follows. Exact rendering and all auxiliary optimized bounds not independently checked.
3. R24v7M1–2/P1–3 incl. P3a,b, E1–7 and S1: keep fixed-frame **relative** versus transported **absolute** bounds, continued two-null failure versus retained lines, $3+2q+O(\varepsilon)$ rather than an equivalence at zero, observer normalization and state/source qualifications. Accept within those limits; M3 as §2. R11/R14/R17/R19/R20/R22 companion requests are comparison-only. In particular neither the R19 clock estimates nor a pressure endpoint theorem is imported. No assertion that earlier inaccessible source checks are now complete.
4. **R24v9M2 / R1 / S12b / outstanding M3 — hold.** Missing historical build state, checker identity, caches and intermediate edit evidence remain **internal-only, not independently replayable**. Obtain the missing inputs and a clean independent replay under the stated pins. Require a reproducible metric-to-tensor calculation per family with both independent normal and slice entries or all wave entries before projection, domain guards and all numerical remainder/enclosure checks. The new attachment supplies one substantive such calculation, not a replay of every reduction, optimal threshold, smoothing lemma or narrow quadrature. Revisit any changed receipt or evidence binding.
5. **S11a, S11b, S12a, R8/S12c — hold.** Brown–Cassidy [7], Fischetti–Hartle–Hu, Starobinsky and Anderson I–II remain unchecked at the relevant equations: publisher access denied on the APS attempts, metadata alone insufficient. Obtain the actual editions and compare corrections and state conventions. Reconcile with an independent physics review of these same bytes and obtain a written independent human QFT-on-curved-spacetime specialist review. Repeat both agent roles after substantive changes. No submission clearance.

## 6. Separate check: journal A08e.72–73b, **not part of v9**

[40] first group, through `No paper commission.` and one LF (8860 bytes), SHA-256 `04e8d4f5d71d4fc63f1bf3b96b2169853009f933c6aa1a29933a07bc767c0f51`; stripping that LF gives `8f24ea37018fbcb927b2e2179d36d4312068be599094857d094101e2ec6c2131`. I used the incoming pressure correction, not the older slope inference. Assume $\alpha=0,8|\beta|=1$, no extra stress or curvature ceiling, smooth single nonconstant profile with changing argument on a chord complete at both ends, oriented positive tail after reflection and residual DEC for negative sign / SEC for positive sign, not NEC alone. Normalize affine averages as there. For this section alone suppress the J subscripts in the notation table (not the wave or cap variables).

**Endpoint.** $m\ge2$, $B=-\kappa_L/2=(m-\dot w)/\lambda=U^2-\dot U$, $C=2(m-1)B$, $\dot\lambda=1-2w$, $\dot m=(1-2w)X/\lambda$. In the clipped primitive with derivative $\min(1,10^4/U^2)$, below 100 the nonnegative gap is
$$
 (U-8)^2+16U(1-2w)^2+16w[4(m-4)+6\dot w],
$$
where the bracket is at least $(m-4)^2/(m-1)$ by the pressure bound; above 100 the gap stays away from zero. Integrating the subtracted term $256w-64-96w\dot w$ uses bounded $\lambda,w$. Saturation thus gives convergence in measure to the product (also $B\to64$ by the bracket); nonnegative $B$ with matching mean gives mean absolute convergence. For the corrected second primitive the right side after division is $(1-w)^2(1+2w^2)/(6\lambda^2)$. Its multiplier for $m^2$ is bounded, that for $U^2$ diverges. Its mean tends to 16 by the bounded boundary term and $w(1-w)B\to16$ in mean. This gives $m\to4$ in mean square, **not** automatically $U\to8$ in mean square along saturating durations. Integrating the Riccati identity and using convergence in measure together with the second moment gives the slope criterion $U(S)=o(S)$. For full saturation use $\dot U\ge-B$ and a later ordinary point in $[S,(1+\eta)S]$, then send $\eta$ to zero.

**Excursion.** Set $X=-3a m(m-2)/(2(m-1))$, $0\le a\le1$. A fixed smooth decreasing exit from $w=1/2,m=4$ over length $h_0$ gives
$$
 m_0-4=512h_0^2\int_0^1 a(t)\int_0^t(1-a(v))\,dv\,dt+O(h_0^3)>0
$$
by $\dot w=4(1-a)+O(h_0^2)$, $1/\lambda=16+O(h_0^2)$. Then $a=0$ gives linear flight and zero $B,C$. The short ramp at $1-\delta$ lasts $\delta^2$ with $\dot m=O(1/\delta)$ on the bootstrap box, hence $m_i>4+\eta_0$ uniformly. At $a=1$ differentiating $J=m(m-2)\lambda^3$ gives zero, $J\asymp\delta^3$, and $-\dot w=m(m-4)/(2(m-1))$. At $w=1/2$ there is no zero-speed singularity; time reversal with $w\mapsto1-w$ completes a smooth excursion by uniqueness. At this turn $64JM^2=M-2$. Set $c_w=w(1-w)$, $K=c_w^3/J=m^2/(m-2)$, $Y=m(m-2)/(m-4)$. Multiplying by $|d\ell/dw|$ gives densities $3Y/c_w,6(m-1)Y/c_w$. Polynomial division gives
$$
 Y-K=\frac{4m}{(m-4)(m-2)},\qquad (m-1)Y-K^2+3K=\frac{4m(m+2)}{(m-4)(m-2)^2}.
$$
The integrated errors are $O(J\int c_w^{-4}dw)=O(1)$ on the return, end omissions $O(\delta^3/J+\delta^6/J^2)$, short ramps $O(\delta)$ and fixed ramps bounded. Hence using beta integrals $1/30,1/2772$ for powers two and five gives $\int B=1/(10J)+O(1)$ and $\int C=1/(462J^2)-3/(5J)+O(1)$ with the **actual** invariant, not the flight estimate. This supports .72 without relying on the floating samples. The time density for $m^p$ is $2m^{p-1}(m-1)/(m-4)$, dominated after normalization by a multiple of $c_w^{3p-3}$ for $p>2/3$. For $C^{2/3}$ use Hölder exponents 3 and $3/2$ on the two factors. At the high turn $\ddot m\sim-6M^3$ and conversion to normal distance gives $R''/R\sim-6M$. At $4M\lambda=2$, invariance gives $m/M\to2^{-3/2}$, so $|R'/R|\sim3\sqrt{2M(1-1/\sqrt2)}$; these are lower tests, not uniform derivative constructions.

**Limits.** Nonnegative $C$ converges to 384 in measure, so truncation gives lower limit at least 384. With $\delta_j=1/j$ and $J_j\asymp j^{-3}$ the excess per excursion is $1/(462J_j^2)+O(j^3)$, absolute total-mean error integral $O(j^3)$. Product waits $j^7$, $1/(462e_*J_j^2)$, $j^5$ give respectively zero, any finite positive $e_*$ and infinite excess. Through $n$ cycles the absolute total error is $O(n^4)$ against elapsed time at least order $n^6$; for finite positive excess the residual error is $O(n^4)$ at completed cycles, and the unfinished $O(n^6)$ is negligible relative to $n^7$. For infinity use preceding completed residual mass of order $n^7$. Thus the model projection limit is $-512-e_*$. Alternating sufficiently long finite blocks reaches both endpoints of any proposed closed interval. For a finite upper endpoint all waits are at least order $j^6$; for an infinite upper endpoint any partial-cycle loss against a finite lower target is at most $O(n^6)$, negligible against prior residual mass, or against time when the ratio stays bounded. Continuity in the compactified half-line fills exactly the interval. No finite accumulation, and $\dot{\log q_{\rm or}}=1/\lambda\ge8$ with product past supplies the full positive argument. This verifies .73–73b under the stated normalization, not all-geodesic completeness, finite negative ANEC or a matter interpretation. [41] Prop. 7 and (C.4)–(C.5) use a different flat bounded-background/spike setting.

## 7. Arithmetic attachment: my standalone check of §5

I ran this Python 3 code in an isolated eval namespace, no project imports, no evidence code, no proof assistant. To reproduce, feed the code block to **`python3 -`** on standard input. It uses rational interval endpoints, not binary samples. Assumptions: the smooth positive bump on $3/2\le z<43/2$ and logistic step of (22), the normal warped geometry and cap ranges in §2 above. For $\exp(-x)$ invert the partial positive series after bounding its remaining ratios by $1/2$. On $0<t\le.1$ the logistic is at most $\exp(10/9-1/t)$, each bound times $t^{-i}$ increasing up to $.1$ for $i\le6$. The logit derivatives obey $p\le(82/81)t^{-2}$, $-2t^{-3}\le q_s\le0$, $0<d_s\le6(1+9^{-4})t^{-4}$. In the third derivative divided by the logistic variance the positive part is bounded by $d_s+p^3$ and the negative part by $3p|q_s|+p^3/2$. This justifies `step` at zero and throughout the first tenth using the fourth result line. Reflection changes only the second derivative sign among the derivatives. Subdivision asserts a finite depth; all terminal panels must pass. In `outside`, the pure terms have been subtracted and `q` is the null slope, not the scheme parameter. `gap` is the independent expanded DEC test. This is **not** a Lean certificate.

```python
from fractions import Fraction as F
from math import factorial
class I:
 def __init__(self,a,b=None): self.l,self.h=F(a),F(a if b is None else b)
 def __add__(a,b):
  b=iv(b); return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a): return I(-a.h,-a.l)
 def __sub__(a,b): return a+-b
 def __rsub__(a,b): return -a+b
 def __mul__(a,b):
  b=iv(b); p=[x*y for x in (a.l,a.h) for y in (b.l,b.h)];return I(min(p),max(p))
 __rmul__=__mul__
 def __pow__(a,n):
  if n<0:
   assert a.l>0
   return I(1/a.h,1/a.l)**(-n)
  return I(1) if not n else a*a**(n-1)
def iv(x):return x if isinstance(x,I) else I(x)
def eneg(x,j=12):
 def T(y):return sum(y**i/factorial(i) for i in range(j+1))
 assert 0<=x.l<=2*x.h<=j+2
 return I(1/(T(x.h)+2*x.h**(j+1)/factorial(j+1)),1/T(x.l))
def step(t):
 if t.h<=F(1,10):return I(0,F(1,6000)),I(0,F(1,60)),I(-2,2),I(-200,200)
 a=t**-1;b=(1-t)**-1;h=(1+eneg(a-b,18))**-1;v=1-h;g=v*h
 p=a*a+b*b;q=2*(b**3-a**3);k=6*(a**4+b**4)
 return v,g*p,g*(q+(1-2*v)*p*p),g*(k+3*(1-2*v)*p*q+(1-6*g)*p**3)
def base(z):
 b=F(43,2)-z;l=-2-b**-2;s=eneg(2*z-3+b**-1-F(1,20))
 return s,z*l*s,z**2*(l*l-2*b**-3)*s,z**3*(l**3-6*l*b**-3-6*b**-4)*s
def tensor(z,u,j,k,h,r):
 # z^2 times curvature eigenvalues; z^4 times Hessian eigenvalues
 a=F(3,2)*j;b=2*u+F(1,2)*j;R=a+3*b
 d=3*(k+j-4*u);x=(1-u)*3*(h-6*j+12*u)-F(1,2)*j*d;y=(1-u)*d
 def entry(v,w):
  H1=2*(w-x-3*y)+F(1,2)*R**2-2*R*v
  H3=v*v-F(2,3)*R*v+F(1,4)*R**2-F(1,2)*(a*a+3*b*b)
  return z*z*(v-F(1,2)*R)-F(4,3)*H1+8*r*H3
 return entry(a,x),-entry(b,y)
def jets(z,cap):
 t=z-2;u,j,k,h=base(z)
 if t.l>=F(1,2):
  v,w,x,y=step(1-t);v=1-v;x=-x
 else:v,w,x,y=step(t)
 e=cap*z*z
 return (u+e*v,j+e*(2*v+z*w),k+e*(2*v+4*z*w+z*z*x),h+e*z*(6*w+6*z*x+z*z*y))
def panel(i,n):
 z=2+I(F(i,n),F(i+1,n));u,j,k,h=jets(z,I(0,F(1,50000)))
 p,E=tensor(z,u,j,k,h,1);P,H=tensor(z,u,j,k,h,0)
 return [s.l for s in (-u-j,E,p+E,P+H-F(106,1000)*z*z*(2*u-j))]
def tab(i):
 z=I(2+F(i,256),2+F(i+1,256));u,j,k,h=base(z)
 N=96*u*u-72*u*j-8*u*k+8*u*h-(2*z*z+128)*u+12*j*j+4*j*k+(z*z+56)*j+8*k-8*h
 p=-3*u*z*z+24*(1-u)*(k+j-4*u)+6*j*j
 d=F(9,50) if i<232 else F(1,10)
 return (N+16*u*(2*u-j)-p-F(1,5)*z**5).l+(F(1,5)-d)*z.l**5
for ran in (range(232),range(232,256)):
 print(min((tab(i)*1000//1,i) for i in ran))
n=512
print([min(column)*1000//1 for column in zip(*(panel(i,n) for i in range(n)))])
c=F(82,81);d=6*(1+F(1,9**4));g=eneg(I(F(80,9)),18).h
assert g<F(1,6000)
print([q*g*10000//1+1 for q in (100*c,max(2000,10000*c*c),max(10000*d+10**6*c**3,600000*c+500000*c**3))])
def outside(z,tail):
 b=F(43,2)-z
 if tail:
  k=b*b;C=-z*(1+2*k);J=C*C-2*z*z*b;H=C**3-6*z*z*C*b-6*z**3*k
  s=I(0,F(1,10**15))
 else:
  k=I(1);C=-z*(2+b**-2);J=C*C-2*z*z*b**-3;H=C**3-6*z*z*C*b**-3-6*z**3*b**-4
  arg=2*z-3+b**-1-F(1,20);s=eneg(arg*F(1,8),12)**8
 a=I(0,F(1,50000))*z*z if z.l>=3 else I(0)
 n=-(2*z*z+128)*k**3+(z*z+56)*C*k*k+8*J*k-8*H+a*(32*k**3-16*C*k*k+8*H)
 n+=s*(96*k**3-72*C*k*k-8*J*k+8*H+12*C*C*k+4*C*J)
 p=-3*z*z*k**3+24*(1-a-s)*(J*k+C*k*k-4*k**3)+24*a*C*k*k+6*s*C*C*k
 q=16*(s+a)*(2*k-C)*k*k
 return min((n-F(106,1000)*z*z*(2*k-C)*k*k).l,(n+q-p).l,(n+F(17,2)*q-2*(p+180*(s+2*a)*k**3)).l)>0
def divide(l,r,f,n=0):
 assert n<22
 if f(I(l,r)):return 1
 t=(l+r)/2
 return divide(l,t,f,n+1)+divide(t,r,f,n+1)
print([divide(F(l,2),F(r,2),lambda z:outside(z,r==43)) for l,r in [(3,4),(6,41),(41,43)]])
def gap(z,R,cap):
 u,j,k,h=jets(z,cap)
 return (-48*u*u-24*u*j-8*(1-u)*(5*k+h)+(4*z*z+64)*u+(z*z+8)*j+4*j*k-16*R*u*(u+j))
for R,D in [(F(43,5),50000),(F(17,2),1000000)]:
 print(sum(divide(F(i,10),F(i+1,10),lambda z:gap(z,R,I(0,F(1,D))).l>0) for i in range(20,30)))
print([gap(I(z),R,e).h*1000000//1+1 for z,R,e in [(F(89,40),F(843,100),0),(F(11,5),F(17,2),F(1,50000))]])
```

Observed stdout:

```text
(2806, 0)
(15118, 255)
[247, 11409, 45131, 44490]
[140, 14164, 1556416]
[2216, 18, 102]
892
621
[-16836, -222505]
```

Lines 1–2: minimum lower bound times 1000 rounded down and panel index for each baseline group. Line 3: direct entry minima in §2, times 1000 rounded down. Line 4: upper derivative bounds times 10000 rounded up. Line 5: passing terminal panels on the three off-switch pieces; lines 6–7: passing switch panels at 8.6 and 8.5 with the respective cap bounds. Line 8: upper DEC gaps at the two counterpoints times one million rounded upward. The first is a looser enclosure than the companion's; it suffices for rejection.

## References and evidence locations

1–33. Numbering and primary links as in [v9 References](non-frw-anec-counterexamples.md#references), with actual consulted locations and access limits in §5 above. This is a scope-limited source check.

34. [Six-draft review](../../logs/002-six-draft-review.md), [requests](../../logs/003-review-requests.md), [v8 closeout and old objection crosswalk](../../logs/20261231T120002Z.md#current-pair-and-actions).

35. [Review 13](non-frw-anec-counterexamples.review13.md), [review 14](non-frw-anec-counterexamples.review14.md).

36. [Target A.2](non-frw-anec-counterexamples.md#a2-supersession-map-to-archived-constituent-drafts) and its R24v8E1–9 source locks, [public comparison snapshot](https://github.com/benbromhead/alcubierre_metric/tree/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers).

37. Later comparisons only: [R11](small-curvature.md), [R17](lorentz-jet-rigidity.md), [R19](frw-classification.md), [R20](cauchy-chart-counterexamples.md), [R22](null-complete-bag.md).

38. R20 from [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md) through [19](cauchy-chart-counterexamples.review19.md) and [20](cauchy-chart-counterexamples.review20.md), revision order §1.

39. [Public source and receipt tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), [tree API](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1), [A.1 target links](non-frw-anec-counterexamples.md#a1-per-theorem-verification-tiers-and-lean-archive-bindings).

40. [Independent journal group](../../logs/20270101T040003Z.md#the-incoming-pressure-correction), [ramps](../../logs/20270101T030003Z.md#excursions-at-the-observation-time), [R17 v9 correction](lorentz-jet-rigidity.md#L608-L748), [ramp comparison](lorentz-jet-rigidity.review16.md#L47-L55).

41. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=16), Prop. 7, Appendix C (C.4)–(C.5).
