# R24 v11 · Independent correctness review 19

<!-- review: correctness cb174782c6aeb21597866d8018e559b76b44cfa994c0a79fc69b528b62271dc2 -->

## Abstract and agent verdict

**Support the six local-law counterexamples and the new analytical estimates; hold submission.** I measured 316972 bytes and the marker SHA-256 for [v11](non-frw-anec-counterexamples.md). I reviewed mathematical correctness, not physical admissibility. In the four-dimensional conformally flat, unreduced local equation with no independent state term, the negative integrals are those of **the Einstein total**. The two arbitrarily small examples live on extendible cuts (original central null-coordinate gap about 0.0112); the other four exceed the 9/11 amplitude test. None passes both 0.01 ceilings. At the two fixed exponential optima the wider central gap is about 1.95168, not a proper width. At $r=9$ I get the strict counts **310721** and **310930**, not a bound on all six stresses. I independently isolated the bag minimum in $(0.106,0.107)$ and checked the switched and unswitched interval signs. These are analytical results, not new Lean conclusions. The [separate journal](../../logs/20270102T100003Z.md#L1-L57) is assessed only in §7 below.

| Notation here | Meaning |
|---|---|
| $G,D,Q;Q_q,Q_g,\mathcal T$ | Einstein total, residual, net model; assigned field, finite gravitational part on the right, $G-Q_g=D+Q_q$ |
| $\alpha,\beta; A,r,q,B_*$ | net coefficients; $A=-\alpha$, $r=\beta/A$, $q=a_q/A$ only at negative box coefficient; maximum absolute net coefficient |
| $a_q,\kappa,\ell_P$ | assigned box coefficient, coefficient of $+\int R^2\sqrt{-g}$, $\sqrt{G_N}$ |
| $f,F,f_s$ | $1-\alpha R/3$, rank-one Schouten-adjusted null coefficient where applicable, $1+(a_q-\alpha)R/3$ |
| $s,v,\xi,y,w,U$ | wave coordinates with $\eta=-2ds\,dv+d\xi^2+dy^2$, log factor after constant scaling and $e^{-w}$ |
| $H_T,S_T,J_T,P_T$ | four wave components $T_{yy},T_{ss},T_{s\xi},T_{\xi\xi}-T_{yy}$ |
| $z,L,u,i_j$ | dimensionless slice radius, $\sqrt{A/8}$, radial potential $1-(dz/dx_{\rm b})^2$, $z^j u^{(j)}$ |
| $b_c,S_b,e_b,Y$ | $43/2-z$, bag baseline, cap coefficient on that arm, $u-i_1/2$ |
| $E,p,N$ | density, normal pressure and sum, in geometric units times $L^2$ in the radial calculation |
| $M_i,B_i,C_i$ | positive mass, box and Euler moments of a radial visit, not tensor entries |
| $w_J,c_J,z_J,m_J,a_J,b_J$ | journal slope, $w_J(1-w_J)$, $2w_J-1$, mass variable, control, $3a_J(m_J-2)/(2(m_J-1))$ |
| $B_J,C_J,P_J,e_J,h_J$ | journal costs $-G_{kk}/2,D_{kk},RB_J/12$, residual mean excess over 384, density/pressure floor |

Other indexed variables follow the indicated manuscript equations. Code variables are local. External numbers retain v11 numbering. I executed only my own arithmetic, no supplied code or proof jobs.

## 1. Requests and decisions

- **R24v10.1M1 resolved, A.1 lines 1269–1278.** The extra covariant block has vanishing $v,y$ rows and columns, so insertion of the inverse leaves only the transverse column times row; the mixed square has **one** additional flat raising, then the full metric weights. The block with unit $s\xi,\xi s$ alone gives $ds^2$ versus $-\partial_v\otimes ds$. R24v10D1 remains repaired: $-2w_sT_{vi}$ is essential. At $w=s+\xi$ omitting it leaves $-2$ in the Einstein divergence after stripping the positive weight.
- **R24v10.1M2 partially closed** (also v9M2, v7M3, S12b). The attached independent computations cover the generic wave conservation and mixed square, Lorentz coefficient, radial pressure and gap, the active minimum, all 16 underlying sign tests, switch bounds, DEC bands, count panels and narrow sign comparisons. They do not reproduce every imported calculation; see R24v11M2. **v10.1P1 resolved** at line 1122: fixing $A$ fixes the unweighted neck tests, not the weighted spectrum or relative gradient scale. **E1** strict count separation, **E2** periodic full extension and **E3** radial finite-term signs are supported below.
- **R24v11M1 — minor units clarification, line 705.** Replace “$L^2$ times the physical components” by “$L^2$ times the orthonormal components in geometric units (multiply the corresponding physical stresses by $8\pi G_N L^2$).” The existing equality is correct in $8\pi G_N=1$; it is not the conversion to the physical stress used in §7.1. The later conversion and numerical counts themselves pass.
- **R24v11M2 — open release gate, A.3.** Retain independent clean comparator replay, full definition/dependency review, remaining imported calculations (notably §6.2 proposals and profile-specific auxiliary optima), archival gaps, unchecked originals, separate same-digest physics assessment and human specialist review. No manuscript theorem should acquire a stronger verification label on this evidence.
- v9M1/P1 extension convention: correct, embedding onto a proper open subset, not a proper map; lifting a non-time-orientable target still misses all lifts of an omitted point. v9P2 counts: two shapes, not one; P3 global premise, P4 release holds retained. N1 distinct potentials retained; S1 is a prior locator repair, not a new source verification here. v8M1/E5 transport restricted to future causal paths on the **tilted** cut; P1 overlapping sectors; P2 different stress orders; P3 distinct infima; E1 five transports, E2/E3 real-root proviso, E4 no state shift, E6 both ends, E7 two active visits, E8 global versus conditional signs and E9 full versus selected means all survive. v7M1/P1 zeros are undivided, M2/E1 phase tests interior only, P2 leading cancellation kept, P3a/b sourced wall and scale separated, S1 fixed order only. Earlier v6 direction, primitive and divisor corrections and v5 active-only subtraction, coincident eigenvalue and complex-pair caveats are needed. I reject the old “triple” active-branch reading at $31/9$.

## 2. Independent reductions and wave attack

I use the curvature convention of (1). Polarizing $\partial_i g_{jk}=2w_i g_{jk}$ gives $\Gamma^a{}_{ij}=\delta^a_iw_j+\delta^a_jw_i-\eta_{ij}w^a$. The derivative terms in Ricci are $-2w_{ij}-\eta_{ij}w_{\xi\xi}$ and products $2w_iw_j-2\eta_{ij}w_\xi^2$. Therefore $R=-6U^2(w_{\xi\xi}+w_\xi^2)$ before constant rescaling. The Hessian has ordinary second derivative, two subtractions $-w_iR_j-w_jR_i$ and metric part $\eta_{ij}w_\xi R_\xi$. With the component convention above the covariant Ricci square is $U^2$ times
$$2H_{\rm Ric}\mathrm{Ric}-H_{\rm Ric}^2\eta + (J_{\rm Ric}ds+P_{\rm Ric}d\xi)^2.$$
No trace argument recovers its $ss$ component. Substitution in (1) gives (2); contracting the two connections separately gives divergence equations
$$
 (H_T)_s+(J_T)_\xi+2w_\xi J_T-w_s(2H_T+P_T)=0,\qquad
 (H_T+P_T)_\xi+w_\xi(P_T-2H_T)=0.
$$
Calculation 1 evaluates both as formal identities in arbitrary wave jets for $2G,2H^{(1)},12H^{(3)}$ separately. More generally the Hessian commutator cancels the Ricci derivative in the first divergence and contracting the Schouten Codazzi equation with Ricci cancels the norm derivative in the third. Constant metric scaling leaves covariant $G$ fixed and divides both local tensors by that scale. Substitution of the differentials in (5) pulls back every component: the transverse Jacobian is $(1+q_{\rm lens}e^{u_0})^{-1}$, the clock Jacobian $\Delta\mathscr L(1-\mathscr L)$; the mirror uses a strictly increasing bounded sinh map. Along a flat null chord of transverse slope $j_\xi$, affine integration in (7)'s clock has integrand $U^2(S_T+2j_\xi J_T+j_\xi^2P_T)$, giving $2UU''$ for $G$. The boundary derivative vanishes on constant tails. Negative integral follows from $-2\int(U')^2$, not a sign of the spectrum.

**(8)–(10).** Put $p_h=(\log h)'$. Substitution of $\partial_\xi=D_p$, $\partial_s=p_hD_p$ on profile functions gives $(P_D,J_D,S_D)=(P,p_hP,p_h^2P+L_hQ_p)$. The first uncancelled coefficients of $P,Q_p$ are $4r-3,3/2-2r$. Factor these scalar functions before using the negative log second derivative: bounding the divergent log derivatives by a constant would fail. The transverse divergence implies $D_p(U^2 D_{\xi\xi})=-3U^2A_pP$, giving negative normal pressure and a DEC nondust piece plus positive dust; a boost suppressing dust refutes SEC. The reconstructed scalar has leading field $\sqrt{4r-3}F_p$ and quadratic potential $\varphi^2/(2A)$; its stress starts at second order. The homogeneous linear $\Box-1/A$ mode is distinct. At $B_p=A_p^2$ the cubic in line 310 is negative on $1<A_p<2$, producing an ambient NEC countertest with small $n^s$.

The simple minus triple magnitude difference in normalized units is $2U^2C_p>0$ through $F_p=1/500$ for the two benchmarks. The derivative cost of $U^2$ is at most $2(1.003)(1.011)F_p^2$ versus a gain at least $F_p$. Thus trace first at 1, simple spectrum first at $31/9$; since $F_p$ sweeps $[0,2\varepsilon/e)$, first contact determines the maximum permitted amplitude **in this family**. At $c=.01$ these give $\varepsilon\simeq.002264617,.001314292$, with $f$ infima $299/300,\simeq.998063$. The first scalar shifted-factor infimum is $149/150$, also unattained. Pulse integral estimates are not a search over shapes. Integrating $H^{(1)}_{kk}=2R''-2RG_{kk}$ along the affine chord gives the weight $f_s$ only after the boundary test. In particular the leading shifted ratio $3+2q$ need not have either sign, and vanishes at $-3/2$; the next moment coefficient $6\gamma-3=35/12$ at $r=31/6$ cannot be discarded.

For the mirror use the phase coordinate and restore one factor $\sigma_{\rm mir}$ per transverse slot. Writing $t_m=\sin^2(\sigma_{\rm mir}\xi),d_m=2m_{\rm mir}-3$, the quadratic coefficients of $H_D,D_{\xi\xi}$ before pullback are $-9(1-2t_m),-3$. The mixed entry has coefficient $18p_h\sin(\sigma_{\rm mir}\xi)\cos(\sigma_{\rm mir}\xi)$; Line 1282’s two $ss$ terms give four times the determinant $24d_m-72(2m_{\rm mir}+9)t_m$ for the $p_h n^s,n^\xi$ block. The angular bound gives strict margins at each fixed coefficient pair. Completing the square on the support interior gives DEC and the same SEC obstruction. At phase $\pi/2$, $s=0$ the $ss$ coefficient is $-6m_{\rm mir}-15<0$. Full continuation means the real axis, not a quotient.

**(11)–(17).** The nilpotent dyad is retained. For $U=B_0+h$, at zero box I get $J_D=0$, $P_D=(2+4\beta B_0'^2)B_0''/U$ and $S_D=h''[(2+4\beta B_0'^2)/U-4\beta B_0'']$. Also $U^2D_{\xi\xi}=3B_0'^2(1+\beta B_0'^2)$. On the linear side this gives the negative-density metric multiple; approaching the static flat join the positive normal gap dominates twice the pressure, refuting SEC. At $s=0$ the bracket becomes positive immediately past $\log2$. For (13), $\partial_\chi\log U=t_D$, $\partial_\chi t_D=b_D/Z_D$. I obtain the pure $ds^2$ remainder $2t_Dh''[1-(4\alpha+2\beta)b_D]$ and the square completion $\delta_D\rho_D=(\delta_D Z_D-3\alpha b_D)^2+3b_D^2(\beta^2+\alpha\beta-15\alpha^2)$. Hence WEC even at equality. The scalar source is conditional with negative quartic tail. At fixed transverse coordinate $\int RG_{kk}d\lambda=\int(36Z_D-24b_D)U_s^2ds$; substitution gives (17), positive for scalar assignment at $\alpha=0$, not universal under tuning. A homogeneous wave equation would miss the $-4Z_Dt_Dh''$ source.

## 3. Cuts, extensions and the simultaneous test

Completing the square with $2h_{\pm,s}+h_{\pm,\xi}^2\le0$ makes $v-h_\pm$ nondecreasing. Bounded future clock bounds $s$ and the log ratio separately, protecting both gaps; the Minkowski speed bound gives an interior limit. Reverse for the past. A finite flat cut has finite affine cost here, by the **upper** bound on $U^{-2}$. Bounded $v$ on a whole flat line forces constant transverse coordinates and the caps then force $v=0$. These are complete achronal sheets, not complete charts; a vertical segment already loses both ends. Timelike curves strictly increase $v$. The ambient inclusion is not a proper map.

**Sharp width (§3.2 lines 376–389; [R11 v10](small-curvature.md#L556-L575)).** The first forbidden profile value cannot be crossed from the axis, and openness excludes equality by $\partial_\xi F_p=F_p$. An intrinsic causal route between the two endpoints matters: interpolate at equal flat time with any broken causal route through their flat diamond. Compactness of the path gives openness of the successful parameter set and compactness of the intrinsic diamond gives closedness. With the axis and a connected fibre segment there is such a route. An arbitrarily early axis point makes the first leg's positive $v$ cost arbitrarily small. Thus the second leg to the fibre has the stated limiting cost $X_{\rm cut}(s)^2/[2(t_0-s)]$. Conversely, in the deletion construction bounded endpoints bound source transverse displacements, so source sequences cannot run out the diverging edges. Both deleted sets are closed; transitivity gives causal convexity of the complement and connected flat diamonds stay in the component. Equal $s$ cannot span a transverse gap and equal $v$ protects the axis. Thus the boundary values are **suprema**, not extra points of the open set.

Minimize at $s=-a_{\rm cut}$ since the numerator is even. Differentiating the positive cost gives the sign of lines 386–387. The first term increases from zero for $\max(0,-t_0)<a_{\rm cut}<1$; the second decreases since $2\log2>1$. At $t_0=0$ the quadratic has opposite signs at .15631 and .15632 even under the loose logarithm enclosure (calculation 3). For $t_0\le-1$ there is no finite upper obstruction. The shrinking future bound at $s=0$ source rules out a parallel open bundle, not a single complete direction at every point in **another** cut. This argument supplies no transport estimate on the optimal cut.

For the tilt the derivative of the defining quadratic at the chosen slope is $r_{\rm cut}>0$. Its slope differential is past-signed on the future cone and inversion in the spacelike projection preserves time orientation. Finite clock protects the finite slope and excludes a null limiting projection by inverted time; the spacelike projection cannot causally reach zero. A whole changing-$s$ chord gives $q_{\rm cut}=d^2+2(da-v_0)s-j_y^2s^2$, hence $j_y=0,v_0=da$. Constant-$s$ vertical lines lose an end. This gives exactly the fibres. The two signs at slopes 0 and .12 occur at **different** central events. On future causal paths $dt=ds/2+dv$ and $\xi\le11/16-8|v|$ on support bound $\int e^\xi dt$ by $e^{5/8}+e^{11/16}/4$. This controls the parallel-transport matrix from bounded initial boosts, not repeated arbitrary paths.

**Extension tests.** The full pulse has conserved $v$ momentum and concave $\xi(s)$ on timelike geodesics, bounding $\xi$ above on finite proper-time intervals. For the periodic mirror $d(g_{ij}\dot x^j)/d\lambda=g(\dot x,\dot x)\partial_iw$ is bounded, as is the inverse metric, so finite-time escape of any geodesic is impossible. Both full domains have flat cones, are GH and timelike complete, hence [20] applies; neither retains residual NEC. The AdS extension has finite affine cost toward the negative transverse horizon; local continuation is not a global achronality assertion. Merely retaining the larger NEC region leaves a noncompact diamond against the excision. In the full shifted wave nonconstant transverse slope gives finite affine cost by $\operatorname{sech}^2$, with $R\to-\infty$; static timelike escape also has finite time. In a connected $C^2$ extension four independent local null steps have invertible endpoint differential at zero, yielding a first finite null exit, impossible by the curvature limit. This does not decide $C^0$ there.

The throat planar slice loses past null length $\int_{-\infty}^0e^\tau d\tau$. With full de Sitter slices $|d\zeta|\le dT_{\rm dS}$ protects the crossing from timelike shortcuts and gives Cauchy levels by the angular bound. The fibre clock has rate $b(x)^{-2}$; conserved rescaled fibre norm and the positive radius floor bound normal speed, so all geodesics continue. The bag is **not** this extension: even radius squared times scalar at the stationary slice differs, $-2409/800$ versus $-3$. Its signed square-root turn has nonzero speed $z_0\sqrt{801/400}/2$, with common germ below 2. There is no waiting or third active visit. Use the exact rational cap across the cone. The monotone $T\pm\sqrt{1+|\mathbf x|^2}$ protect the chart endpoints. Flat chords are achronal and either constant-level complete with zero contractions, or have divergent affine cost at both the pole and flat infinity. For non-null motion the conserved quantity in line 731 bounds $|\dot\sigma|$ by $O(1+\sigma)$ near the pole and $O(1+\sqrt\sigma)$ at positive infinity. On compact argument strips position and momentum solve a linear system with bounded coefficients along the trajectory. Both full radial spaces meet [20]; neither conclusion transfers to a cut.

**Joint ceiling.** The dimensionless transverse Hessian ratios in $|\alpha|$ units tend to $+1,-1$ respectively. The mirror's contracted first ratio becomes $m_{\rm mir}\tan^2(\sigma_{\rm mir}\xi)$ in $B_*$ units (about 9.766 at $10^8,1$). Relative time derivatives blow up at support edges. At zeros the undivided first inequality propagates a zero along compact paths by Grönwall if $B_*>0$. This does not constrain traceless curvature when $R\equiv0$. The corner already has amplitude $3/2$, $f=1,F=0$ on its wave and static relative Hessian of inverse fourth order at the join. The shifted wave has $3\beta b_D>9/11$, $\min f=1-2\alpha b_D$, no common rank-one divisor, and $\Box R\ne0$ at $R=0$. Its maximal curvature is unbounded. Absolute finite jets, changing field counts and reducing perturbative order do not rescue these simultaneous tests.

## 4. Radial estimates: what the certificates decide

From the warped connections $\Gamma^x{}_{ab}=-zz' h_{ab}$, $\Gamma^a{}_{xb}=z'\delta^a_b/z$ and unit slice curvature, sectional curvatures in $L$ units are $u'/(2z),u/z^2$. This works at the turn by $z''=-u'/2$ from (23), not division by speed. Mixed Ricci times $L^2 z^2$ has entries $3i_1/2, 2u+i_1/2$ of multiplicities one and three. Set $R_j=z^{2+j}(L^2R)^{(j)}$. Then
$$
 (R_0,R_1,R_2)=3(2u+i_1,i_2+i_1-4u,i_3-6i_1+12u),\qquad
 L^4z^4 J_R:\ ((1-u)R_2-i_1R_1/2,(1-u)R_1).
$$
In (2) the coefficients are $(-8,8r)$ in $L$ units. Direct rows and the derivative of the pressure give the same scaled difference:
$$
 P_b=z^4p=-3uz^2+8(1-u)R_1+6i_1^2+24(r-1)u^2,\qquad
 3z^4 N=4P_b-zP_b',\quad z^4 E=(P_b-zP_b')/3.
$$
In particular $\partial_r(z^4N,z^4E)=(32uY,8u(u-2i_1))$. The pure quadratic has decreasing density with $r$, still nonnegative at $8re_b\le1$. I subtracted its **value** before any division by $S_b$. The restored energy is not the subtracted test. The two spatial slice pressures equal $-E$; after WEC, DEC tests $E-p\ge0$ and SEC tests the reverse.

**Sharp active gap (§5.2 lines 815–845; [R22 v10](null-complete-bag.md#L497-L519)).** The Einstein gap in these units is $-2z^2Y$. For $D_{[0]}$ evaluate $P_b$ at zero polynomial parameter on the unchanged profile. With $\rho_N=N_{[0]}z^4/(2z^2Y)$ the shifted sign is precisely $\rho_N+q(1+\rho_N)$. This requires $Y>0$, not a formal cancellation on the pure cap. My symbolic calculation forms $A_N=b_c^6 z^4 N_{[0]}/S_b$ from two mixed rows, and $J_N=b_c^6 z^2(2-zl_{\rm r})$. Differentiating with $d b_c/dz=-1$, $S_b'=l_{\rm r} S_b$ before enclosing yields $K_N=b_c^2(J_N A_N'-J_N'A_N)$. The degree pairs and signs from calculation 2 agree for $b_c^2 K_N'$, $K_N$ at .064 and .065 in $z-1.5$, and both comparison polynomials on that entire bracket. Thus $K_N$ has one zero on the common core and it minimizes the ratio there. I find seven leaves to depth six on each of the four outer $7/10$ tests. On the switch the partials cost at most
$$
 [700/8+180(5/4)+16(81/4)+8(952)]/50000=.16505
$$
times $z^5$. Since $S_b>1/21$ this leaves $4-21(.16505)=.53395$ times $z^5S_b$. Dividing by at most $z^2(2+2.01z)S_b$ gives at least $.53395(8)/6.02>.7$. The step derivative decreases that denominator. This proves one **radius**, two active visits, $0.106<\rho_*<0.107$, independently of the allowed incoming cap. Consequently NEC of $\mathcal T$ holds iff $q\ge-\rho_* /(1+\rho_*)$; at $-1/10$ it fails, although the crossing integral is positive. This is not the residual DEC optimization.

**Other sign and interval tests.** In calculation 2 modes 0,1,2 use the zero-parameter gap, actual gap at one and subtracted density at one. The middle margin before multiplying by $b_c^6$ is respectively $4z^5,1,1$; core and outer margin zero. I used the coefficients of $(1+t)^dP((a+ct)/(1+t))$ on the $b_c$ interval with endpoints $a,c$; positive scalings of the Bernstein coefficients suffice. This reproduces the eight tests in item 5 and the sixteen in §5.1, with maximum depth eight for the latter; the tests do not themselves switch on the cap. Calculation 3 independently encloses the 256 closed **baseline** panels of lines 860–867. The two lower margins exceed 2.806 and 15.118. Restoring the step costs at most $.177395z^5$ and $.073395z^5$ against $.18z^5$ and $.10z^5$, respectively. The derivative bounds use the logistic $g_s=\theta(1-\theta)$, $\theta'''=g_s[p_s''+3(1-2\theta)p_sp_s'+(1-6g_s)p_s^3]$, with $p_s'\le0$ on the first half; reflection gives the other half. The positive $r$ slopes here use $u+i_1<0$, not a global unsubtracted slope.

For the additional [R22 DEC tests](null-complete-bag.md#L453-L483), off-switch I subtract twice the cap density and use $r=17/2$, with lower and upper enclosures $T_5(-y_{\rm bag}),1/T_2(y_{\rm bag})$ on the core and $0,1/T_2$ outside 3. The subtracted slope is $-16[(1+zl_{\rm r})S_b+(4+zl_{\rm r})e_bz^2]$; restore the nonnegative cap only after comparison. The actual switched DEC interval tests use 32 starting cells, not the companion's 16. I obtained 855 accepted cells through depth 13 for $8.6,1/50000$, and 602 through depth 12 for $8.5,10^{-6}$. On the end cell $t_s\le1/32$ use $g_s\le\exp(32/31-1/t_s)$; for powers through six the maximum after multiplication by $t_s^{-j}$ is at $1/32$. Thus $|\theta|,|\theta'|,|\theta''|,|\theta'''|$ are bounded by $10^{-13},10^{-10},10^{-7},10^{-4}$ there. I get strict negative scaled differences at $z=89/40$, $r=8.43$ without the step, and $z=11/5$, $r=8.5$ at the largest cap. The first has positive $r$ slope. No interpolation of a sharp universal threshold follows.

**Principal maxima and counts (§7.1 lines 1132–1183).** At one, differentiating the pressure gives exactly $\Psi_E$ in lines 1148–1149. Radius dilation of $A_E$ is $-5i_3-i_4$; that of $B_E$ is $14i_2+4i_3-26i_1$. In $S_b^{(4)}/S_b$ the cross term is $+24d_S/b_c^4$. The four outward ceilings I found were $-419.333722,4.441100,1.851658,.710365$ in table order, so an interval derivative argument protects the neck against arbitrarily near competitors and the other panels lose to its value $>7$. Beyond 8 use $b_c^{-i}e^{-1/b_c}\le i!$ and $e^{1/20-2(z-1.5)}<1/400000$; including the step the jet bounds $.01,.02,.08,50$ give $\Psi_E/z^4<1$. The $r$ slope decreases through 2 by $d_S'<d_S^2$; $u\le.4,|i_1|\le2$ on the switch and $u<.06,|i_1|<.5$ from 3 suffice afterwards. The pressure is nonincreasing with increasing radius even on the incoming arm; the negative endpoint cannot beat the neck in magnitude.

For the throat substitute $u=e^{-2(z-1.5)}$ and divide the scaled rows by $8u$. This gives (19); the density lower estimate at one uses the cubic tangent on the positive-$B_{\rm th}$ branch and the shifted positive polynomial on the other. The density upper estimate follows from line 1136's positive power-series difference. The derivative numerator for the DEC contact divided by $(z-1.5)^2$ increases strictly by the signs of the two inverse powers and all positive powers. Calculation 3 gives opposite endpoint signs and $8.4504818293\le r_*\le8.4504818336$; neck pressure alone misses this.

In $L^2z_0^4$ geometric units the neck densities are $56r-37/2$ and $2803r/50-2395148947/128000000$. Multiply by $360r/(n_0 z_0^4)$ for physical Planck density with tuned scalars. The pressure excess is curvature-dominated at small $r$. The bag's curvature threshold exceeds the throat's by $36\pi r/5$; through four the throat is curvature-limited. From four the density threshold difference $(360r/z_0^4)(.06r-27148947/128000000)$ exceeds seven and increases. Thus at nine the strict boundaries $310720,310929.855265$ give the claimed least integers. At 310800 the answers differ. Even 360000 leaves the assigned scalar density $-28/25$ on the throat. None of these computations changes the coefficient-weighted neck pairs $(32/3,16r),(803/75,801r/50)$, the $f$ minima $-23/9,-578/225$ or the $F$ minima obtained by subtracting $64r/9$. Normal relative Hessians in $B_*$ units are $32r/3,344870283r/32120000$.

**Scalar endpoint tests.** A positive canonical sum of squares forces each tangential derivative to vanish on the slice. Normal conservation then fixes the one-field equation. On the throat the leading $31(z-1.5)^3/4$ in hats gives speed proportional to $e^{-w_{\rm th}}/\sqrt{w_{\rm th}}$. In units of $\mu x$ its logarithmic derivative is $-1-1/(2w_{\rm th})+O(w_{\rm th}^{-2})$. The radial friction contributes $-3/w_{\rm th}$ to the derivative of the force divided by $\mu^2$, leaving $1-2/w_{\rm th}+O(w_{\rm th}^{-2})$. The speed differs from the remaining field gap by asymptotic factor $\mu$. A quadratic extension therefore works through order two but a finite third derivative is impossible. This matches [R20 v12](cauchy-chart-counterexamples.md#L454-L469).

At either bag join let $v_c^2=1-e_bz_c^2$. In unweighted $L^2$ units the leading pressure after pure subtraction is $24c_\star v_c^2 S_b/(z_c^2 b_c^4)$, $c_\star=1$ for $D$ and $1+q$ for the stated shifted sum. Applying $-z\partial_z/3$ gives $8c_\star v_c^2 S_b/(z_cb_c^6)$. The square root is flat at the join; integrating it in proper normal distance gives gap $d_\phi\sim2\sqrt{8c_\star/z_c}\sqrt{S_b}/b_c$. Thus the force divided by $d_\phi$ grows as $4v_c^2\log^4(1/d_\phi)$. The extra derivative is bounded by a constant times that logarithmic power, integrable with modulus $O(h_\phi(1+|\log h_\phi|^4))$. A constant extension gives all stated Hölder exponents below one, not Lipschitz force. Locally Lipschitz force would also give uniqueness from critical data, precluding departure. Integrate along both visits, not by global inversion of $z$; multiplet path length need not equal displacement. These are distinct potentials, not a common stable matter theory.

## 5. Averages, units and energy conditions

At both radial endpoints and the turn the affine Hessian boundary vanishes. The positive measure is $Y\,dz/(z^3\sqrt{1-u})$ in increasing radius on **each** active visit. Its primitive contribution at entry uses $\sqrt{1-e_b z_c^2}/z_c^2$, not $1/z_c^2$. The three line projections are proportional with positive clock factors to $-\sum M_i$, $\sum(q B_i-r C_i)$ and $\sum[(1+q)B_i-M_i]$ for $G,Q_q,\mathcal T$. The bag factor is $2|a_*|/L$ in (25); constant-level lines give zero. On the throat in the $d\lambda=b(x)dx$ clock the factor per half is $2/L^2$. A unit-incident clock divides by incident energy, and physical stress divides again by $8\pi G_N$. Comparing bare magnitudes across clocks would be wrong.

**Integration audit.** Calculation 3 uses an independent nine-node closed rule. The weights integrate powers through eight by rational summation; their absolute sum is less than two. For a function bounded by $M$ on every panel-centred complex disk of radius $\rho$, the integrated error is at most $3M\,\mathrm{length}\,a^9/(1-a)$ where $a$ is half-width divided by $\rho$ (Taylor remainder plus weighted remainder). Arithmetic intervals below enclose the finite sums; the disk and tail errors must be added separately.

* Tilt: on each signed interval with $1-|s|\in[1/h,2/h]$, $h=2,4,\ldots,64$ dyadic, take $\rho=1/(2h)$, 256 panels. Then $a=1/256$, $|s|\le1-1/128$, $|1/(1-s^2)|<128$, positive real part, $|F_p|<.00015$ and $|d_{\rm cut}|<33000$. Cancel $F_p$ in $D_pB_p/A_p$ before bounding. The two integrands are each below 4000 in modulus, so total rule error is below $5.2\times10^{-18}$. On omitted real tips, $t=1/(1-s^2)>32$ gives integrand below $.0001t^4 e^{-2t}$, decreasing, total error below $10^{-24}$. At $r=31/6-10^{-4},\varepsilon=.0008,r_{\rm cut}=2.34$, total integrals times $\sqrt A$ are about $-2.64484,-2.62964$ in $10^{-8}$ units. The shifted values $-3.7657,+3.7459$ in $10^{-15}$ units have **opposite certified signs** with this error, not a certified tilt root.
* Arms: substitute $x=\sqrt{z-1.5}$ on $[0,4]$, $y_b=x^2a_b$ with $a_b=2$ or $2+1/(20b_c)$ and $f_b=\int_0^1e^{-ty_b}dt$. The mass integrand becomes $S_b(2+zd_S)/(z^3\sqrt{a_b f_b})$ with the corresponding throat limits. Take $\rho=1/32$, 1024 panels, $a=1/16$. On those disks $\Re z>1.49$, $|z|<18$, $|b_c|>3.7$, $|d_S|<2.08$, $\Re y_b>-.01$, $|y_b|<33$, $|\Im y_b|<.54$, hence $\Re f_b>.02$ by the integral. The positive square-root branch continues and mass modulus is below 100; 16000 bounds each weighted column including $.353B_i-M_i$. Error below $3.0\times10^{-6}$ per column, plus $<10^{-11}$ beyond 4 by $d_SS_b\le(11/4)e^{-2x^2}$, $z\ge17.5$, speed $>3/4$. Thus $.353B_i-M_i$ is near $-.00045832$ per throat half and $+.00133438$ for an unperturbed bag arm. The factor four in the code scales the integration variable from $[0,1]$ to $[0,4]$.
* Only the incoming bag arm changes. From 2 on, total variation of the measure difference is at most $e_b[2/3+(4/3)^3\int Y_{\rm base}dz/(2z)]<e_b$, since the step slope integrates to one and the last integral is at most $(1/4+1/2)e^{-1}$. Baseline box and Euler weights there are below 5 and 2, changes at most $128e_b,16e_b$. New mass below .55 gives losses $<76e_b,11e_b$ in $B_i,C_i$. This preserves the signs also at $1/50000$ and gives $C_i>B_i>M_i>0$. Two Dirac fields plus a $-18$ vector have weights $(-6,84)$; at $q=-.647,r=9.058$ the sum is negative on the throat and positive on the bag, while total and assigned field are both negative. A positive integral is not NEC.

**Units.** The traces are $-6\Box R,E_4/2$. In $\hbar=c_{\rm light}=1$ units $(a_q,\beta)/\ell_P^2=(n_0+6n_D+v_1n_1,n_0+11n_D+62n_1)/(360\pi)$ with real scalar, Dirac, vector counts and $v_1=-18$ or $+12$. Inverse-metric variation gives $-H^{(1)}$, hence the right-side shift $+16\pi G_N\kappa H^{(1)}$, $\alpha=a_q-96\pi\ell_P^2\kappa$, $\alpha_0=2\kappa$. At fixed net law moving from $-18$ to $+12$ needs $+n_1/(1152\pi^2)$ in $\kappa$. Unshifted $-18$ gives $A/\ell_P^2=n_1/(20\pi),r=31/9,q=-1$ and radial curvature counts 1006,1007. Unshifted $+12$ gives $\beta/\alpha=31/6$, shifted-wave centre $R\ell_P^2=540\pi/(43n_1)$, no global ceiling. Tuned scalars require $\kappa=n_0(1+1/r)/(34560\pi^2)$, $L^2/\ell_P^2=n_0/(2880\pi r)$; an unshifted scalar has equal positive coefficients outside the six sectors. Neither list permits negative Euler. Four real roots imply $|\beta R|\le4c$ and $|a_q|\le\beta$ gives $f_s\ge1-5c/3$, hence $59/60$ at .01. Testing just the real roots of a matrix with one complex pair does not bound that pair's trace. A germ is not a counterexample on a whole line.

**Global ledger** in NEC/WEC/DEC/SEC order; ? means not determined here. $G,Q$ are NNNN in **every** row, since the witness integral is negative while the residual obeys NEC on that line. This persists under extension. Unshifted takes precedence: $Q_q=Q, Q_g=0$ (YYYY), $\mathcal T=G$.

| Domain and allocation | $D$ | $Q_q$ | $Q_g$ | $\mathcal T$ |
|---|---|---|---|---|
| Guarded exponential lens or tilt, named nonzero shifts | YYYN | NNNN | NNNN | NNNN |
| Exponential ambient, same shifts | NNNN | NNNN | NNNN | NNNN |
| Mirror small lens / ambient, unspecified | YYYN / NNNN | ???? | ???? | ???? |
| AdS lens / ambient, unspecified | YNNN / NNNN | ???? | ???? | ???? |
| Shifted lens or full wave, tuned scalar | YYNN | NNNN | NNNN | NNNN |
| Throat planar/full or bag, $0\le q\le r$ | YYdN | NNNN | NNNN | YNNN |
| Same domains, $q<-1$ | YYdN | NNNN | YNNN | NNNN |
| Same domains, $q>r$ | YYdN | ???? | NNNN | YNNN |
| Bag, $-1<q<0$ | YYdN | NNNN | NNNN | YNNN iff active test passes, else NNNN |
| Throat, $-1<q<0$ | YYdN | NNNN | NNNN | ?NN? unless NEC fails, then NNNN |
| Other unattested assignments | unchanged | ???? | ???? | ???? |

Here d is Y on the throat iff $r\ge r_*$; on the bag N through 8.43, Y from 8.6, at 8.5 Y through cap $10^{-6}$ and N at $1/50000$, otherwise ? where not covered. The $q=-.647$ test fails NEC on both by the neck; for 35 scalars plus two $-18$ vectors at $r=76/5$, $q=-76/795$, the bag passes since $76/719<.106$, while the throat fails at $z=1.565$. For $q<-1$, $Q_g$ is a positive multiple of $D_{[0]}-G$: NEC by gap, negative neck density, SEC fails by cubic density versus quadratic pressure on the throat or by poles of order six versus four on the outgoing bag arm, with a common vanishing baseline. For $q>-1$ reverse the gap. These classifications are for the indicated algebraic allocation only.

## 6. Jet, review chronology, public evidence and external checks

**Jet and FRW scope.** For a Lorentz profile the mixed Ricci is $u_L I+8p_0p_2\mathbf X_{\rm L}\otimes X_{\rm L}^{\flat}$ with flat lowering. The dyad squares to $q_{\rm L}$ times itself. From the Hessian of $R_L$ its mixed dyad coefficient is $4p_0^2R_L''+8p_0p_1R_L'$ in argument derivatives. Calculation 1 gives exactly $4N_L$ in the residual after the Ricci polynomial is included. This yields $4\eta(\mathbf X_{\rm L},n)^2 N_L/p_0^2$ after lowering, so a constant-argument chord cannot supply the sign. In (29) the spectral bounds give $|4\beta A_L|\le10c/3$, $|4\beta B_L|\le4c/3$, $f\ge10/11$ at $3/11$. The cross term in $-\dot Z_L$ is bounded by $|s_f\theta_L|$, leaving at least half the sum of squares. Reciprocal blowup uses **both** ends. All five transport laws matter; the second formal conjunct really checks only three propositions. The metric bridge, higher ceilings and selected-end analysis are separate. In particular the cost-$3/4$ product with constant negative total does not pass integrability. No pressure schedules or hand proposals in §6.2 are consequences of this kernel.

[R19 v11 I](frw-classification.md#L112-L129) assumes both signs only on $Y_{\rm fl}>0$ with $\alpha>0$ and whole cosmic axis. [II](frw-classification.md#L166-L184) uses global residual NEC and $\beta+9\alpha\le0$ for monotonicity by $a^3\dot\Omega_{\rm fl}=-N_{\rm fl}-6H^2+4(\beta+9\alpha)H^4$. At $H=-t_{\rm fl}^3,\alpha=1,\beta=-9$ the rise is empty yet $N_{\rm fl}(0)=-12$. Conversely $H=2+\sin t_{\rm fl}$ at zero coefficients makes $2H/a^3$ decrease despite residual NEC failure. For [splitting](frw-classification.md#L1215-L1234) take smooth positive scale over all cosmic time, full flat Euclidean slices, $\beta=0$, global $f>0$ and residual NEC. A complete nonzero null geodesic implies common divergent lengths $\int a\,dt_{\rm fl}$ at both ends and the straight tracks are lines. With weight $-\log f$ and excess one the weighted null Ricci is $D_{kk}/f$. For $Z_f=2H/a+(\log f)'$ the derivative is at most $-Z_f^2/3$, forcing zero then $H=0$ without a floor. These hypotheses cannot be supplied by the lens or by conditional signs. The nonnegative-Euler positive-$F$ flat criterion and the separate $9/11$ criterion are sufficient, not a universal sharp bound or a closed-slice theorem.

**Evidence chronology.** I independently hashed the read-only v10.1 original to 0f72a52ee50210d904814e2d20d933fe00130bd64375d153ac9ffaabdb556aee. [17](non-frw-anec-counterexamples.review17.md) 976e9ea11a39ae0eb8bd6216d6913d54095d71bfdceb3695a9008d70f1b67501 and [18](non-frw-anec-counterexamples.review18.md) 57acc69106e24d0f2a08c2dff8394e26ad7524f5e6aee45e119de46f6a8e6f3f belong to it, not v11 or the reported stopped preflight d77b1d42c020. My [190003](../../logs/20270101T190003Z.md#track-b-review), [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md) digest prefixes are aa85e241da35, 4003a69e8c58, f7b883ed0645. I fetched the raw R24 manuscripts at the historical commits in [18's §8](non-frw-anec-counterexamples.review18.md#8-revisions-proof-artifacts-and-dispositions), matching A.2 digests v1 56685ec5b125, v3 14b99da49d2f, v4 cbe9a2a26bdf, v5 814701f2c5a4, v6 27b568b424d1, v7 4269cb3878d7, v8 5d399b55bdae, v9 874b93c3015d. The first targets in reports 1–16 match v2 through v9 in successive pairs. V2 d8e68a63fd1f is **report-only**, not v1; v10 preflight likewise not independently recovered. Preserve the interruptions and earlier holds.

I began R20 with [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md) on **v3** 31ceb7f62550. Subsequent review pairs 7/8 through 23/24 have first target prefixes 94d748ebf8d8, 1593bded85df, 5044d0a0b4fa, e5a502844497, d6c474055ddc, 20f98017e605, 1569533a7ea2, 236eff816ee2, 5d12ddb48bf4 (v4–v12). R20v3M1 scaled simple eigenvalue and M2 covector versus generator are resolved, M3 off-neck DEC checked above, M4 remains a release gate. P1 state versus reconstruction and instability, P2 sourced wall and P3 coordinates/premises addressed. Original R20M1–4 and P1–5 remain scoped to their own comparisons, not a transfer of completeness. v12M1 is evidence-only, P1's freely retuned six-tensor problem is not the fixed scalar calculation; M2/P2 still hold. R22v10M1/P1 active, force and principal-count tests supported; M2/P2 moving cap and enumeration not imported as new R24 theorems, M3/P3 separate journal not decided here, M4/P4 release holds continue. I hashed all six later companions and found their full hashes in A.2 and in both corresponding reports: R11 v10 8cae1c568db8 (17/18), R20 v12 5d12ddb48bf4 (23/24), R22 v10 1cd3be09e2cc (19/20), R17 v11 ab4455ccee0e (20/21), R19 v11 007069c10aa8 (21/22), R23 v10 a7f81d166be3 (17/18). This does not replace earlier version locks.

**Public proof export, not replay.** I fetched the [immutable public files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) directly. Across ten projects 75 input hashes agreed with the receipt maps and SHA256SUMS; with the two records each, 95 public objects. Both modes recorded accepted, exit zero, matching Challenge/Main SHA-256 and sidecar flag. I compared the theorem headers to the first proof delimiter modulo line comments and spaces, not definitional equality or kernel behavior. In A.1 order, paths under research/proofs/anec-:

| Project suffix | Challenge / src/Main declaration | Plain / paranoid | Root only |
|---|---|---|---|
| wgh-full | 271 / 4509 | 139 / 140 | small NEC + chart time |
| wgh-mirror | 271 / 4435 | 374 / 376 | other wedge, same predicates |
| corner-nec-gh | 269 / 3918 | 166 / 185 | zero box, negative Euler, NEC + chart time |
| m2gh-dswave | 273 / 4446 | 176 / 186 | sector with equality allowed, WEC and NEC + chart time |
| m2gh-wedge | 270 / 2451 | 164 / 184 | WEC + chart time, not full slices |
| m2gh-wec-gap | 272 / 2078 | 170 / 171 | WEC + chart time for complementary interval including zero Euler; geometry identified outside the assertion |
| wedge-bag | 278 / 64 | 188 / 190 | WEC + all-null data, no chart-time clause |
| wedge-bag-k1 | 63 / 1545 | 174 / 175 | existential small threshold, not equality with 1/50000 |
| small-lorentz | 36 / 215 | 144 / 145 | entire-axis jets, $3/11$ and limited flat checks |
| small-plane | 25 / 306 | 88 / 95 | scalar helpers, not four-dimensional chart |

[Common specification](../proofs/anec-wgh-full/Challenge.lean#L19-L260) lines 19–64 match the signs in (1), 104–134 require nonvanishing null velocity on the real line and exclude AC future timelike connectors on a nondegenerate compact interval, 158–221 smooth, conserved, symmetric stress, all components, integrable **total**, single conformal map (not necessarily onto), and residual NEC, 226–260 real eigenpairs and bounded chart time endpoint tests. [Bag](../proofs/anec-wedge-bag/Challenge.lean#L223-L272) tests all causal vectors, and nonzero null initial data with position and velocity fixed at zero; metric compatibility preserves nullity. [Jet](../proofs/anec-small-lorentz/Challenge.lean#L9-L59) has exactly the transports and sign of (26)–(28). Plane Main lines 11–181 equal Lorentz Main 22–192 byte-for-byte in my line comparison.

Common comparator Challenge versus Main, named target, nanoda, Classical.choice, Quot.sound, propext. Lean 4.35.0. [Manifest](../proofs/anec-wgh-full/lake-manifest.json): resolved Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679; compact JSON of nine ordered name/resolved-rev pairs hashes to 0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b in each. This is not identity of requested pins or raw manifests. Finish order by recorded timestamp: 88,95,139,140,144,145,164,166,170,171,174,175,176,184,185,186,188,190,374,376. [Archive caveats](../proofs.md) remain: pre-backfill edits, original caches, binary checker environments and missing historical objects **internal-only, not replayable from this evidence**. No verification jobs, no inference that an exported receipt authenticates research priority.

**Primary texts checked where relied on.**

- [1](https://arxiv.org/pdf/0705.3193#page=2), p. 2 (1), Condition 1: strict printed inequality and a self-consistent conjecture. [3](https://arxiv.org/pdf/0910.5925#page=7), pp. 7–8 (28)–(32), (37)–(42): $I=H^{(1)},H=-H^{(3)}$, scalar $\beta_{\rm UO}=-1/(5760\pi^2)$, $\gamma_{\rm UO}=-2\beta_{\rm UO}$; retain the Hessian locally. Their Gaussian is prescribed and quadratic. [6](https://arxiv.org/pdf/1507.00297#page=3), §II (3)–(5), Theorem 1: causal isolation, Fermi-like tube, geometric restrictions, curvature derivative bounds and a minimally coupled Hadamard field. The sheet or tilted foliation is not that package. [17](https://arxiv.org/pdf/0806.0803), definitions 1.1–1.2, lemmas 2.1–2.4: weights one/three and microlocal transport, not a stress normalization.
- [9](https://arxiv.org/pdf/hep-th/0010232v4#page=7), (2.3)–(2.9) and following (2.11): Dirac counts, $-18$ versus $+12$, finite trace freedom. [13](https://arxiv.org/pdf/0712.2786#page=9), (3.3)–(3.8): half as many Dirac as Majorana, additional integration constant not fixed on a positive-radius throat by a horizon argument. [10](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), journal p. 3730 explicitly allows a choice for quantum corrections. [11](https://arxiv.org/pdf/gr-qc/9211002#page=13), (3.5)–(3.11): first order, radiation and division by nonzero scale velocity. Moving a leading classical $R^2$ term into the loop order changes the problem. [12](https://arxiv.org/pdf/0708.0411#page=3), (8)–(10): positive action derivative in the fluid comparison, not the Euler-adjusted null multiplier. [14](https://arxiv.org/pdf/hep-th/0612068#page=5), (16)–(17), [18](https://arxiv.org/pdf/hep-th/9909130#page=2), (3.1)–(3.2): metric forms, not the same source equations.
- [20](https://arxiv.org/pdf/1704.00353), Theorem 1 p. 1 and conventions pp. 4, 8: smooth time-oriented GH and **timelike completeness**, equal dimensions. [23](https://arxiv.org/pdf/1707.09058), Theorem 1.6(i), (4.7), §5: the printed extra proviso does not cover finite synthetic dimension five, but the conformal proof uses reparametrized completeness. That would cost $\int f\,d\lambda$. [30](https://arxiv.org/pdf/2510.26675v1), (1.1), (2.8), Theorem 3.1(i), Lemma 3.4(i), (3.8)–(3.10): positive finite excess **one**, ordinary completeness plus a line. Use the modified expansion in the reciprocal displays and backward distance for the negative derivative. I use the direct flat calculation, not a new maximum-principle proof.
- Publisher PDF requests for [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) gave 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML, no original equations checked. These, errata, unrelated bibliography comparisons and any claim of priority are unchecked.

**Other request dispositions for this synthesis only.** R1/R11c open as above. R2/R11a scales and scheme addressed; R3 fails jointly here, general question open. R4/R11b proper image and extension failures addressed, inextendible small witness open. R5 separate ledger above. R6/S01b full round FRW issue not the throat. R7/S10a companion split justified by different hypotheses; S10b dictionary and limits present, R9/S10c no drive claim. S02a domain and ambient signs, b scalaron/order, c first-contact optima only, d no extension of certified sign ranges. R14a,b,c/S08a–d both ends, sufficient thresholds, Euler premise and weighted scope retained; R17a,b plane provenance and splitting addressed. R19a,b global versus conditional and splitting checked; c comparisons not a new directional classification; d optional central bound immaterial; e,f release gates open. R10, R12, R13, R15, R16, R18, S01a,c and S03–05 remain sibling-specific, not closed by this report. S11a unchecked originals, S11b accessible comparisons only. S12a correctness side only; S12b partial. **R8/S12c require independent human QFT-on-curved-spacetime specialist review before submission**, including state, traceless freedom, absolute stress, perturbative order, residual matter, fluctuations and stability. This agent review is not peer review.

## 7. Separate independent journal assessment — not R24

I measured SHA-256 **df9d88888f4ae2cc83306bda8aa54c2aefa951abf6672794d7d9258dfbe5469b** for [lines 1–57, including the final LF](../../logs/20270102T100003Z.md#L1-L57) in the review workspace. I did not rely on a published receipt for this item. I support **A08e.88–91 / R17v11E6–E9 as analytical candidates** under their stated restrictions. No implication for the six chart certificates.

Assumptions essential throughout: positive exterior, full means from a common start, $8\beta=1,\alpha=0$, compensated scalar prescription $Q_g=H^{(1)}/48$, no extra state stress, SEC, $m_J\ge4$, $0<w_J<1$, mean costs $64,384+e_J$ with finite positive $e_J$. Here and only here suppress journal subscripts on $m,w,c,z,a,b,B,C,P,h,e$ (they do not denote radial or wave variables). The controlled system gives $\dot w=m(1-b),\ \dot m=zB,\ B=bm^2/c,\ C=2(m-1)B$. Thus the separate average is the mean of $P=2m(2-b)B$ plus the $\dot R$ endpoint difference divided by $24S$. The density floor is $2a-1\ge h$, not a condition on the scalar kinetic term alone.

**E6 (.88).** For $0\le h<1/3$, use $(1+h)/2<a_0<2/3$. The short monotone departure gives a positive slope excess and mass excess: error in the first velocity is bounded by the elapsed time times a constant times $1-a$, since the control forcing at the product is $4(1-a)$ and the local Jacobian is bounded. On the constant leg, division by $\dot w$ gives
$$
 \frac{d\log m}{dw}=\frac{3a_0(m-2)z}{c[2(m-1)-3a_0(m-2)]}.
$$
Therefore $m^{1-3a_0}(m-2)c^{3a_0}$ is conserved, $m\sim Kc^{-p_J}$ with $p_J=3a_0/(2-3a_0)>3$. At deficit $\delta$ the costs follow by $B\,dt=dm/z$, with $z$ bounded away from zero after the ramp. Switching in $\delta^{p_J+2}$ changes $w$ by $O(\delta^2)$ and $m$ by relative $O(\delta)$ by the factor-two box. The new invariant $J=(m-2)c^3/m^2$ is asymptotic to $\delta^{p_J+3}/K$. On the equality return $-\dot w=m(m-4)/[2(m-1)]$. Until half slope the mass only increases, so $Jm/c^3=1-2/m$ tends uniformly to one. Exactly
$$
 J^2 C/|\dot w|=6c^5(1-2/m)^3(1-1/m)/(1-4/m).
$$
Including reflection gives $6\int_0^1w^5(1-w)^5dw=1/462$ (also calculation 3). The $B$ cost is $O(J^{-1})$ by division before integration. The other legs' $C$ costs are $O(\delta^{-2p_J})$, negligible. $P-C/2=(4+3/(m-1))B$ on equality. The height derivative of the rapid control contributes at most $O(\delta^{-2p_J-2})$ in $\dot R$; on equality the bound is $O(J^{-2})$.

With $\delta=d j^{-9/[8(p_J+3)]}$ the excess is asymptotic to $K^2d^{-2(p_J+3)} j^{9/4}/462$. Use its **actual** excess divided by $e$ for the product wait. The denominator is of order $j^{13/4}$, while a partial excursion and its derivative cost are $O(j^{9/4})$. Thus even nonterminal stops have the asserted limit. In the [upper construction](lorentz-jet-rigidity.md#L906-L936) $a_H\ge2/3$, $z\sim8j^{-1/4}/3$, and the two holds cost $2j^2/z\sim3j^{9/4}/4$, with $P=C+2B$. The $O(j^{5/2})$ derivative cost there is also negligible. A combined wait and variation of $d$ fill the interval between $512+e/2$ and $512+e$; the two pure constructions supply the endpoints. For exclusion of other full limits I use [R17 §§3.8–3.10](lorentz-jet-rigidity.md#L684-L734) concentration and the [bounded-secant argument](lorentz-jet-rigidity.md#L883-L905), **not** pointwise convergence of the endpoint term.

**E7 (.89).** On the interior of the first ramp both margins in $a$ are uniform. Integrating $zB$ over a fixed fractional subrise gives $m-4\gtrsim l^2$ for ramp length $l$. Three identical translated compensators at $3/8,5/8,7/8$ have a moment matrix reducing by row operations and mass normalization to Vandermonde determinant $(1/4)(1/2)(1/4)=1/32$ [earlier construction](../../logs/20270102T090004Z.md#arbitrary-one-sided-excursions-with-bounded-curvature). They cancel three outgoing integration constants. The main pulse has height $2t_jD_j$ in the **affine** third derivative and width $e^{-j}$ in fractional coordinate, where $t_j$ is the actual centre and $|D_j|\le j$. Thus the primitives cost $O(l^k t_j j e^{-j})$, $k=1,2,3$, preserving the quadratic margin even for $l\asymp j^{-1/4}$. Reconstruct $w=(1-\dot\lambda)/2,m=c/\lambda,a$ from the controls, then reintegrate $\dot{\log q_{\rm or}}=1/\lambda$; matching the old argument instead would be inconsistent. $\dot R=24\dot m-12\lambda'''$ gives the signed displacement $-t_jD_j\psi/S+o(1)$ as claimed, while the cumulative cost changes are summable. Continuity and a recurrent bulk value require the extended cluster interval to **meet**, not contain, the band. Alternating the two excursions including truncated infinite distances realizes the permitted intervals.

The infinite product waits and past protect both proper ends; rescaled de Sitter velocity has constant norm and cannot cross infinite waiting length in finite affine time. On a compact normal strip the fibre time change and normal speed are bounded. The scalar proper speed $\sqrt{2a\,6m(m-2)}$ stays strictly positive, so each potential $-(1-a)6m(m-2)$ is smooth after inversion, without resting intervals or a common state claim. $D$ is YYNY, $G,Q$ NNNN on the product. On the product $R=96$ and $G_{kk}=-128$ give $(Q_g)_{kk}=512$, $(Q_q)_{kk}=-1024$ and $\mathcal T_{kk}=-640$. Thus $Q_q,\mathcal T$ are NNNN; $Q_g$ globally ???? here. The journal's separate mean is for **the gravitational term**, not $\mathcal T$.

**E8 and E9 (.90–91).** I obtain $[\log((1-2/m)c^2)]^{\displaystyle\cdot}=(3a-2)zm/c$. For $z>0$ integrate forward from a crossing, and for $z<0$ backward from a crossing or from good stops. A strictly positive component persisting forever would make $m$ strictly increasing above 4, contradicting concentration. Hence after an initial transient $c\ge1/\sqrt{32}$ in either case. Direct differentiation of $V=m^2 z c^{-k}$ yields the journal's braces. By saturation $B$ converges in mean absolute error, $m,w,a$ converge in measure to product values. On $m\le M$ at fixed $M>4$, the factor multiplying $B$ in $\dot V$ is bounded and tends to zero in measure, and that part of $mB$ has mean tending to 256. The remaining mean tends to $e/2$ since $mB=B+C/2$. On good compact stops the average of $\dot V$ tends to zero.

Above one third $b$ eventually has a fixed gap above one on $m>M$, so a fixed sufficiently large integer $k$ forces the braces uniformly negative there. Contradiction. At equality take $k=6$. I find a **nonsharp quantitative refinement for independent review**, not a manuscript theorem. For $a\ge2/3$, $1/b-1\le-1/3+(1-a)+1/(M-2)$ on $m>M$. Thus
$$
 \dot V\le mB\left[-\tfrac23 c^{-5}+c^{-6}(2c+6z^2)\left((1-a)+\frac1{M-2}\right)\right].
$$
Here $c^{-5}\ge1024$ and the other coefficient is at most $32768(6-22/\sqrt{32})<73728$. Take good stops first, then let $M\to\infty$. The lower limit of the good-stop mean of $(1-a)mB$ is at least $(2/3)1024(e/2)/73728$. Since $P-C/2=3(1-a)mB+(1+3am/(m-1))B$ and the last term has limiting mean 320, any **full separate limit** is at least $512+e/2+e/72$ (use the bounded secant near good stops, or convergence of the bulk if the separate limit exists). In particular the proposed exclusion follows. The upper holds still pass at equality. No assertion about a sharp bound, weaker mass assumptions, or all subsequential limits.

## 8. Independent runnable arithmetic

Run each JavaScript block separately, e.g. **bun run check.js** with that block alone. I used isolated function scopes in Bun with console capture. No import from any manuscript or export. The first block uses exact integer polynomial arithmetic; the second uses rational Laurent polynomials with key $i+200j$ for $b_c^i S_b^j$. The third uses outward integer rounding on a $10^{-30}$ grid. Its exponential reciprocal uses a positive Taylor sum and geometric bound on omitted terms (argument divided by 16 on density panels or by 128 for quadrature and step cells; unscaled on baseline switch panels); the optional density rounding enlarges to $10^{-12}$. The tiny step end cell uses the bounds in §4. Square roots are enclosed by integer Newton iteration and one outward unit. The logarithm for the cut is bracketed by $.693147,.693148$ from the positive atanh series at $1/3$. Reported decimal powers are **multipliers**, endpoints rounded outwards. The tilts and arms are before analytic quadrature errors. The code checks reductions and finite inequalities under the assumptions above, not the geometry of the charts, historical provenance, quantum states, or Lean.

### Calculation 1: wave and chord identities

```javascript
// Polynomial ring. Z=e^(-2w), digits/letters denote jets indexed by 10*i+j.
const put=(p,k,x)=>{x+=(p.get(k)||0n);if(x)p.set(k,x);else p.delete(k);return p}
const elt=x=>x instanceof Map?x:typeof x==='string'?put(new Map,x,1n):put(new Map,'',BigInt(x))
function A(...xs){let p=new Map;for(let a of xs)for(let [k,v] of elt(a))put(p,k,v);return p}
function M(...xs){return xs.map(elt).reduce((a,b)=>{let p=new Map;for(let [k,x] of a)for(let [l,y] of b)put(p,[...k+l].sort().join(''),x*y);return p})}
const jet=i=>String.fromCharCode(97+i),x=jet(1),s=jet(10),Z='Z',sq=t=>M(t,t)
function der(P,d){let p=new Map;for(let [k,v] of elt(P))for(let i=0;i<k.length;i++){
 let u=k[i],h=u==='Z'?'Z'+jet(d):jet(u.charCodeAt(0)-97+d);put(p,[...k.slice(0,i)+k.slice(i+1)+h].sort().join(''),u==='Z'?-2n*v:v)}return p}
// Covariant tensor = h eta + [[S,J],[J,P]] on ds, dx.
const tensor=(...terms)=>[0,1,2,3].map(j=>A(...terms.map(([m,t])=>M(m,t[j])))),metric=[1,0,0,0],tr=T=>A(M(4,T[0]),T[3]),pairs=[[10,10],[10,1],[1,1]]
let U=[A(M(-2,x,x),M(-1,jet(2))),...pairs.map(([i,j])=>M(2,A(M(jet(i),jet(j)),M(-1,jet(i+j)))))],R=M(Z,tr(U)),H=[M(x,der(R,1)),...pairs.map(([i,j])=>A(der(der(R,i),j),M(-1,jet(i),der(R,j)),M(-1,jet(j),der(R,i))))]
let [h,r,j,p]=U,B=tensor([M(2,Z,h),U],[Z,[M(-1,h,h),sq(j),M(j,p),sq(p)]])
let G=tensor([2,U],[M(-1,tr(U)),metric]),H1=tensor([4,H],[M(-4,R),U],[A(M(-4,tr(H)),M(R,tr(U))),metric]),H3=tensor([12,B],[M(-8,R),U],[A(M(3,R,tr(U)),M(-6,tr(B))),metric])
for(let [a,b,c,d] of [G,H1,H3]){let v=A(der(a,10),der(c,1),M(2,x,c),M(-1,s,A(M(2,a),d))),w=A(der(A(a,d),1),M(x,A(d,M(-2,a)))); console.log('covariant supports, divergence',a.size,b.size,c.size,d.size,v.size,w.size)}
// Chord coefficient: differentiate in the quadratic argument.
let [q,f,f1,f2,f3,f4,al,be]='qABCDErt'
function prime(P){let p=new Map;for(let [k,v] of elt(P))for(let i=0;i<k.length;i++){let u=k[i],a=u===q?'':String.fromCharCode(u.charCodeAt(0)+1);put(p,[...k.slice(0,i)+k.slice(i+1)+a].sort().join(''),v)}return p}
let m=A(M(f,f1),M(-1,q,f1,f1)),X=M(q,f,f2),u=A(M(12,m),M(4,X)),v=A(u,M(8,X)),T=A(M(3,u),v)
let b=M(8,f,f2),hess=A(M(4,sq(f),prime(prime(T))),M(8,f,f1,prime(T))),C=A(M(3,b),M(-1,A(al,M(2,be)),T,b),M(3,be,b,A(u,v)),M(al,hess))
let N=A(M(8,al,q,f,f,f,f4),M(32,al,f,f,f,f3),M(f,f2,A(2,M(16,A(al,M(-1,be)),m),M(-40,al,X))))
console.log('chord remainder',A(C,M(-12,N)).size)
```

Observed output:

```text
covariant supports, divergence 2 2 2 2 0 0
covariant supports, divergence 5 7 6 5 0 0
covariant supports, divergence 2 5 2 2 0 0
chord remainder 0
```

### Calculation 2: exact radial signs

```javascript
// Laurent polynomials in b=43/2-z and S. All scale denominators positive.
const gcd=(x,y)=>y?gcd(y,x%y):x<0n?-x:x
function poly(d,terms){let p=new Map;for(let [k,x] of terms){x+=(p.get(k)||0n);if(x)p.set(k,x);else p.delete(k)}
 let g=d;for(let x of p.values())g=gcd(g,x);for(let [k,x] of p)p.set(k,x/g);return {d:d/g,p}}
const mon=(n,d=1,i=0,j=0)=>poly(BigInt(d),[[i+200*j,BigInt(n)]]),as=x=>typeof x=='object'?x:mon(x)
const add=(...xs)=>xs.map(as).reduce((a,b)=>poly(a.d*b.d,[...[...a.p].map(([k,x])=>[k,x*b.d]),...[...b.p].map(([k,x])=>[k,x*a.d])]))
const mul=(...xs)=>xs.map(as).reduce((a,b)=>poly(a.d*b.d,[...a.p].flatMap(([i,x])=>[...b.p].map(([j,y])=>[i+j,x*y]))))
const pow=(x,n)=>n?mul(x,pow(x,n-1)):mon(1),neg=x=>mul(-1,x), sq=x=>mul(x,x), sub=(x,y)=>add(x,neg(y)), ok=x=>{if(!x)throw Error('check')}
const b=i=>mon(1,1,i),S=mon(1,1,0,1),z=sub(mon(43,2),b(1)),l=sub(-2,b(-2)),y=add(mon(799,20),mul(-2,b(1)),b(-1))
function D(a){let t=[];for(let [k,x] of a.p){let j=Math.round(k/200),i=k-200*j;t.push([k-1,-BigInt(i)*x],[k,-2n*BigInt(j)*x],[k-2,-BigInt(j)*x])}return poly(a.d,t)}
function gap(e,mode=0){let u=add(S,mul(e,sq(z))),i=mul(z,D(u)),j=mul(sq(z),D(D(u)));
 let X=mul(mon(3,2),i),Y=add(mul(2,u),mul(mon(1,2),i)),R=add(X,mul(3,Y)),r1=sub(mul(z,D(R)),mul(2,R)),r2=sub(mul(z,D(r1)),mul(3,r1)),s=sub(1,u),H=add(mul(s,r2),mul(mon(-1,2),i,r1)),T=mul(s,r1)
 function row(x,h){return add(mul(sq(z),sub(x,mul(mon(1,2),R))),mul(mon(-8,3),add(h,neg(H),mul(-3,T),mul(mon(1,4),sq(R)),neg(mul(R,x)))))}
 let p=row(X,H),n=sub(p,row(Y,T));ok(!add(mul(3,n),mul(-4,p),mul(z,D(p))).p.size)
 ok(!sub(p,add(mul(-3,u,sq(z)),mul(24,s,add(j,i,mul(-4,u))),mul(6,sq(i)),mul(-24,sq(u)))).p.size)
 if(mode){let r=mode===3?mon(17,2):1,cp=mul(e,sq(z)),np=add(n,mul(16,r,u,sub(mul(2,u),i))),pp=add(p,mul(24,r,sq(u))),cap=mul(3,sq(z),cp,sub(1,mul(8,r,e)))
 n=mode===1?np:mode===2?sub(sub(np,pp),cap):sub(np,mul(2,add(pp,cap)))}
 for(let k of n.p.keys())ok(k>100&&k<500);return mul(b(6),n,mon(1,1,0,-1))}
let A=gap(0),J=mul(b(6),sq(z),sub(2,mul(z,l))),K=mul(b(2),sub(mul(J,D(A)),mul(D(J),A))),KP=mul(b(2),D(K))
function replace(P,Q){let a=[],t=[];for(let [k,x] of P.p){ok(k>=0&&k<300);if(k<100)a.push([k,x]);else t.push([k-200,x])}return add(poly(P.d,a),mul(poly(P.d,t),Q))}
function bound(P,n){let u=mon(1);for(let i=n;i;i--)u=sub(1,mul(y,u,mon(1,i)));return mul(b(n),replace(P,u))}
// Coefficients of (1+t)^n P((a+c t)/(1000(1+t))) for b endpoints a,c.
function signs(P,a,c,sign,scale=1000){let d=Math.max(...P.p.keys()),v=[0n],w=[1n];ok(Math.min(...P.p.keys())>=0)
 for(let i=d;i>=0;i--){let p=P.p.get(i)||0n;v=v.map((x,j)=>x+w[j]*p);if(i){const lift=(v,A,B)=>Array.from({length:v.length+1},(_,j)=>BigInt(A)*(v[j]||0n)+BigInt(B)*(v[j-1]||0n));v=lift(v,a,c);w=lift(w,scale,scale)}}ok(v.every(x=>x*BigInt(sign)>0));return d}
for(let [P,a,c,n,sign] of [[KP,19500,20000,3,1],[K,19936,19936,9,-1],[K,19935,19935,9,1],[sub(A,mul(mon(106,1000),J)),19935,19936,9,1],[sub(A,mul(mon(107,1000),J)),19935,19936,9,-1]])console.log('sign and degrees',sign,...[n,n+1].map(i=>signs(bound(P,i),a,c,sign)))
for(let e of [0,mon(1,50000)])for(let s of [0,mon(1,16)]){
 let P=sub(replace(gap(e),s),mul(mon(7,10),J)),leaves=0,depth=0
 // dilation by 64 permits six exact bisections
 function walk(a,c,n){try{signs(P,a,c,1,64000);leaves++;depth=Math.max(depth,n)}catch(err){ok(n<6);walk(a,(a+c)/2,n+1);walk((a+c)/2,c,n+1)}}
 walk(0,18500*64,0);console.log('outer',leaves,depth)}

function high(P,n){let T=mon(1);for(let i=n;i;i--)T=add(1,mul(y,T,mon(1,i)));let a=replace(P,mon(0));return mul(b(n),add(mul(a,T),sub(replace(P,mon(1)),a)))}
function test(P,a,c){let depth=0,leaves=0;function walk(a,c,n){try{signs(P,a,c,1,1024000);leaves++;depth=Math.max(n,depth)}catch(err){ok(n<10);walk(a,(a+c)/2,n+1);walk((a+c)/2,c,n+1)}}walk(a*1024,c*1024,0);return Math.max(...P.p.keys())+'/'+leaves+'/'+depth}
for(let mode of [0,1,2]){let n=gap(0,mode),m=sub(n,mul(b(6),mode?1:mul(4,pow(z,5))));let tests=[test(bound(n,3),19500,20000),test(high(n,4),19500,20000),test(replace(m,0),18500,19500),test(high(m,2),18500,19500)];for(let e of [0,mon(1,50000)])for(let s of [0,mon(1,16)])tests.push(test(replace(gap(e,mode),s),0,18500));console.log('D/L/depth',mode,tests.join(' '))}
let dec=gap(0,3); console.log('DEC off',test(bound(dec,5),19500,20000),test(high(dec,2),19500,20000));for(let e of [0,mon(1,50000)])console.log('DEC tail',test(replace(gap(e,3),0),0,18500),test(high(gap(e,3),2),0,18500))
```

Observed output:

```text
sign and degrees 1 28 30
sign and degrees -1 38 40
sign and degrees 1 38 40
sign and degrees 1 27 29
sign and degrees -1 27 29
outer 7 6
outer 7 6
outer 7 6
outer 7 6
D/L/depth 0 15/2/1 17/2/1 11/1/0 15/1/0 9/7/6 9/7/6 11/7/6 11/7/6
D/L/depth 1 15/1/0 17/1/0 9/1/0 13/1/0 9/7/6 9/7/6 11/7/6 11/7/6
D/L/depth 2 15/2/1 17/2/1 9/1/0 13/1/0 9/7/6 9/9/8 11/7/6 11/9/8
DEC off 19/1/0 13/1/0
DEC tail 9/7/6 13/7/6
DEC tail 11/7/6 15/7/6
```

### Calculation 3: interval and integration checks

```javascript
// Outward fixed point; BigInt division truncates toward zero.
const W=10n**30n,down=(x,y)=>x/y-(x%y<0n?1n:0n),up=(x,y)=>-down(-x,y),min=(...a)=>a.reduce((x,y)=>x<y?x:y),max=(...a)=>-min(...a.map(x=>-x))
const iv=(a,b=a)=>[BigInt(a)*W,BigInt(b)*W],as=x=>Array.isArray(x)?x:iv(x)
const A=(...xs)=>xs.map(as).reduce(([a,b],[c,d])=>[a+c,b+d]),M=(...xs)=>xs.map(as).reduce(([a,b],[c,d])=>[down(min(a*c,a*d,b*c,b*d),W),up(max(a*c,a*d,b*c,b*d),W)])
const N=x=>M(-1,x),sub=(a,b)=>A(a,N(b)),inv=x=>{let [a,b]=as(x);if(a<=0n)throw Error('pole');return [down(W*W,b),up(W*W,a)]},div=(x,y)=>M(x,inv(y)),p=(x,n)=>n?M(x,p(x,n-1)):1
function baseline(y,coarse){let t=coarse?y:div(y,16),q=iv(1),v=q
 for(let i=1;i<=12;i++){q=div(M(q,t),i);v=A(v,q)}
 let plus=M(div(M(q,t),13),coarse?2:inv(sub(1,div(t,14))))
 let [a,b]=p(inv(A(v,[0n,plus[1]])),coarse?1:16),d=10n**18n
 return coarse?[a,b]:[down(a,d)*d,up(b,d)*d]}
function jet(z,row){let b=inv(sub(div(43,2),z)),d=A(2,p(b,2)),y=A(M(2,z),-3,b,N(div(1,20))),S=baseline(y,row===4)
 let B=[1,N(d),sub(p(d,2),M(2,p(b,3))),A(N(p(d,3)),M(6,d,p(b,3)),M(-6,p(b,4))),A(p(d,4),M(-12,p(d,2),p(b,3)),M(24,d,p(b,4)),M(12,p(b,6)),M(-24,p(b,5)))]
 let f=iv(0,1),g=iv(0,4),h=iv(-32,32),k=iv(-850,850),C=row===2?[f,A(M(2,f),M(z,g)),A(M(2,f),M(4,z,g),M(p(z,2),h)),A(M(6,z,g),M(6,p(z,2),h),M(p(z,3),k))]:row===3?[1,2,2,0]:[]
 return B.map((x,i)=>A(M(p(z,i),S,x),M(div(iv(0,1),50000),p(z,2),C[i]||0)))}
function value(z,row){let [u,i,j,k,t]=jet(z,row),s=sub(1,u),Z=p(z,2),a=A(M(-4,u),M(4,i),M(-2,j),N(k)),b=A(M(4,j),M(6,i),M(-32,u)),E=A(M(Z,A(u,i)),M(8,s,a),M(i,b))
 if(row===4){let n=A(M(96,u,u),M(-72,u,i),M(-8,u,j),M(8,u,k),M(-1,A(M(2,Z),128),u),M(12,i,i),M(4,i,j),M(A(Z,56),i),M(8,j),M(-8,k),M(16,u,sub(M(2,u),i))),P=A(M(-3,Z,u),M(24,s,A(j,i,M(-4,u))),M(6,i,i));return sub(sub(n,P),div(p(z,5),5))}
 if(row)return div(E,p(z,4));let dE=A(M(Z,A(M(2,u),M(4,i),j)),M(-8,A(M(s,A(M(5,k),t)),M(i,a))),M(A(i,j),b),M(i,A(M(14,j),M(4,k),M(-26,i))))
 return sub(dE,M(4,E))}
for(let [r,a,d,n] of [[0,150,100,5],[1,155,100,45],[2,100,50,50],[3,30,10,50]]){
 let m=max(...Array.from({length:n},(_,i)=>value(div(iv(a+i,a+i+1),d),r)[1])); console.log('upper millionths',String(up(m*1000000n,W)))}
for(let [start,n,extra] of [[0,232,1],[232,24,5]]){let m=min(...Array.from({length:n},(_,i)=>{let a=512+i+start,z=div(iv(a,a+1),256);return A(value(z,4),div(M(extra,p(div(a,256),5)),50))[0]})); console.log('lower millionths',String(down(m*1000000n,W)))}
const L=div(iv(693147,693148),1000000)
for(let x of [15631,15632]){let z=div(x,100000);console.log('cut scaled',...sub(A(M(sub(1,L),p(z,2)),M(A(3,M(2,L)),z)),L).map((k,i)=>String((i?up:down)(k*1000000n,W))))}
// Closed degree-eight interpolatory rule. Error proved separately.
const wts=[989,5888,-928,10496,-4540,10496,-928,5888,989]
const expneg=x=>{let t=div(x,128),q=iv(1),v=q;for(let i=1;i<=19;i++){q=div(M(q,t),i);v=A(v,q)}let u=div(M(q,t),10);return p(inv(A(v,[0n,u[1]])),128)}
const sq=x=>M(x,x),root=x=>{function rt(x){let y=W*W;while(true){let z=(y+x*W/y)/2n;if(z>=y)return y;y=z}}return [rt(x[0]),rt(x[1])+1n]}
function quad(count,F){let vals=[];for(let i=0;i<count;i++)for(let j=0;j<9;j++){let v=F(div(8*i+j,8*count));v.forEach((x,k)=>vals[k]=A(vals[k]||0,M(x,wts[j])))}return vals.map(v=>div(v,28350*count))}
function tilt(v){let r=sub(div(31,6),div(1,10000)),q=M(-9,r,inv(31)),g=A(inv(8),div(r,6)),out=[0,0]
 for(let h=2;h<=64;h*=2){let sum=quad(256,x=>[1,-1].map(sgn=>{let s=M(sgn,sub(1,div(sub(2,x),h))),t=inv(sub(1,sq(s))),F=div(expneg(sub(A(t,div(46,25)),M(v,s))),1250),t1=M(g,F),a=A(1,M(2,t1)),W0=expneg(M(2,F,A(1,t1))),B=M(F,A(1,M(4,t1))),A0=M(a,F),d=sub(v,M(2,s,t,t)),G=div(M(-4,W0,sq(M(A0,d))),A(1,sq(v))),K=M(W0,A(div(A(1,M(8,t1)),a),N(B),M(-3,sq(A0))))
 return [G,M(G,A(1,M(2,A(1,q),K)))]}).reduce((a,b)=>a.map((v,i)=>A(v,b[i]))));out=out.map((x,k)=>A(x,div(sum[k],h)))}return out}
function arm(i){let vals=quad(1024,t=>{let x=M(4,t),z=A(div(3,2),sq(x)),b=inv(sub(20,sq(x))),a=A(2,div(M(i,b),20)),d=A(2,M(i,sq(b))),y=M(sq(x),a),S=expneg(y),f=t[1]?div(sub(1,S),y):iv(1),m=div(M(4,S,A(2,M(z,d))),M(p(z,3),root(M(a,f)))),box=div(M(8,m,sub(M(z,d),2),S),sq(z)),eu=div(M(16,m,S),sq(z));return [m,box,eu,sub(M(div(353,1000),box),m)]});return vals}
const pretty=(L,n)=>L.map(([x,y])=>[down(x*10n**BigInt(n),W),up(y*10n**BigInt(n),W)].map(String).join(':')).join(' ')
for(let i of [0,1])console.log('tilt x1e20',pretty(tilt(div(3*i,25)),20))
for(let i of [0,1])console.log('arm x1e10',pretty(arm(i),10))
// Enclose the DEC maximizer's value on the bracket, using reciprocal of expneg.
const P=x=>A(M(248,p(x,3)),M(492,sq(x)),M(-262,x),-407),Q=x=>A(M(-384,p(x,3)),M(-1088,sq(x)),M(-352,x),368),F=x=>inv(expneg(M(2,x))),den=x=>M(128,A(1,x))
let lo=div(7294867957,10000000000),hi=div(7294867958,10000000000)
for(let x of [lo,hi]){let d=sub(M(F(x),A(M(496,p(x,4)),M(1976,p(x,3)),M(1696,sq(x)),M(-354,x),-669)),A(M(768,p(x,3)),M(2240,sq(x)),M(2176,x),720));console.log('stationary x1e9',pretty([d],9))}
let lower=sub(1,div(A(M(F(lo),P(hi)),Q(lo)),den(hi))),upper=sub(1,div(A(M(F(hi),P(lo)),Q(hi)),den(lo)))
console.log('DEC x1e10',pretty([[lower[0],upper[1]]],10))
// Journal: integral of 6w^5(1-w)^5 and high-set bound at the critical floor.
let mass=iv(0);[1,-5,10,-10,5,-1].forEach((a,i)=>mass=A(mass,div(6*a,6+i)))
console.log('462 mass x1e18',pretty([M(462,mass)],18))
function logistic(t){let a=inv(t),b=inv(sub(1,t)),o=expneg(sub(a,b)),s=div(o,A(1,o)),g=M(s,sub(1,s)),r=sub(1,M(2,s)),p1=A(sq(a),sq(b)),p2=M(2,sub(p(b,3),p(a,3))),p3=M(6,A(p(b,4),p(a,4)))
 return [s,M(g,p1),M(g,A(p2,M(r,sq(p1)))),M(g,A(p3,M(3,r,p1,p2),M(sub(1,M(6,g)),p(p1,3))))]}
function diff(t,e,r){let z=A(2,t),Z=sq(z),flip=t[0]>=W/2n,v=flip?sub(1,t):t
 let [s,h,k,l]=v[1]<=W/32n?[div(iv(0,1),1e13),div(iv(0,1),1e10),div(iv(-1,1),1e7),div(iv(-1,1),10000)]:logistic(v)
 if(flip){s=sub(1,s);k=N(k)}
 let step=[s,A(M(2,s),M(z,h)),A(M(2,s),M(4,z,h),M(Z,k)),A(M(6,z,h),M(6,Z,k),M(z,Z,l))]
 let [u,i,j,m]=jet(z,0).slice(0,4).map((x,n)=>A(x,M(e,Z,step[n])))
 return A(M(-1,A(48,M(16,r)),sq(u)),M(-1,A(24,M(16,r)),u,i),M(-8,sub(1,u),A(M(5,j),m)),M(A(M(4,Z),64),u),M(i,A(Z,8,M(4,j))))}
for(let [d,r] of [[50000,div(43,5)],[1000000,div(17,2)]]){
 let n=0,D=0;function split(i,j){let v=diff(div(iv(i,i+1),2**j),div(iv(0,1),d),r);if(v[0]>0n){n++;D=Math.max(D,j);return}if(j>18)throw Error('sign');split(2*i,j+1);split(2*i+1,j+1)}
 for(let i=0;i<32;i++)split(i,5);console.log('DEC cells',n,D)}
console.log('DEC failure x1e5',pretty([diff(div(9,40),0,div(843,100)),diff(div(1,5),inv(50000),div(17,2))],5))
```

Observed output:

```text
upper millionths -419333722
upper millionths 4441100
upper millionths 1851658
upper millionths 710365
lower millionths 2806783
lower millionths 15118180
cut scaled -30 -27
cut scaled 15 18
tilt x1e20 -2644839207602:-2644839207601 -376573:-376572
tilt x1e20 -2629637939804:-2629637939803 374592:374593
arm x1e10 5440223513:5440223514 15398414439:15398414440 26435684040:26435684041 -4583217:-4583216
arm x1e10 5439111528:5439111529 15446049156:15446049157 26429718814:26429718815 13343823:13343824
stationary x1e9 -84:-83
stationary x1e9 2609:2610
DEC x1e10 84504818293:84504818336
462 mass x1e18 999999999999999999:1000000000000000001
DEC cells 855 13
DEC cells 602 12
DEC failure x1e5 -1684:-1683 -22251:-22250
```
