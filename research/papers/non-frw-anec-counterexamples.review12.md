# R24 · non-FRW counterexamples · independent physics review 12

<!-- review: physics 4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab -->

**Abstract — minor revision of v7; HOLD for submission.** I retain six failures of nonnegative **Einstein effective-total** affine average under the indicated local-law and domain hypotheses, not a failure of self-consistent semiclassical achronal ANEC. Two pulses allow any positive spectral tolerance, even .01, but fail a simultaneous relative-derivative test. The other four reach at least $3/2$, strictly above $9/11$, $16r$, and $801r/50$, respectively, in the Ricci test. Only the last gives the stated single-chart all-null theorem. Changing a finite subtraction can reverse the assigned sum while leaving the geometry and effective total unchanged. I find a missed borderline expansion, a misleading scope for an open problem, and two local precision issues (§2). Separately, on $8\beta=1$ I support the three exterior finite-term thresholds for $0<J\le1/512$ and both departures and endpoint extension for the specified smoothing, **not** a state, stability result, or certificate (§§6–7). No approval by inheritance.

## 1. Inputs, notation and audit boundary

I hashed [v7](non-frw-anec-counterexamples.md) as in the marker and **bytes 1–7476 only** of [21 UTC](../../logs/20261230T210003Z.md) as SHA-256 `34694dfaff980b10483ee1219104d5642ad4a6a1e7eaa2153fd61993c83c3239`. Neither journal block changes v7. I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), earlier synthesis objections through [9](non-frw-anec-counterexamples.review9.md) / [10](non-frw-anec-counterexamples.review10.md) (SHA-256 `4bcfa9235435094227e812687f88f945424edd3130ce45cee5a95ae04ba7f636` / `728edb25a28bf6c0adbb3293a597e21901afc2185a0743a07cc18d695c6cab1d`), and the [06 closeout](../../logs/20261230T060002Z.md#non-frw-review). I did not consult another review of this pair. My comparison texts, SHA-256 in order of their evidence logs:

- [R11 v6](small-curvature.md) [12 UTC](../../logs/20261230T120002Z.md) `4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d`
- [R20 v8](cauchy-chart-counterexamples.md) [13 UTC](../../logs/20261230T130002Z.md) `d6c474055ddca6370a8f8cfd910b84dbcdbbab8c4f0a77fa5797d9b7c5f456c6`
- [R22 v6](null-complete-bag.md) [14 UTC](../../logs/20261230T140002Z.md) `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c`
- [R19 v7](frw-classification.md) [15 UTC](../../logs/20261230T150002Z.md) `8ba4a7acba89fe5f9f181446e1a7c2c2a6a498de3a9e50386b2e1f6c076e061b`
- [R17 v7](lorentz-jet-rigidity.md) [20 UTC](../../logs/20261230T200002Z.md) `75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63`

In particular I started R20 at the adverse v3 [5](cauchy-chart-counterexamples.review5.md) / [6](cauchy-chart-counterexamples.review6.md), followed v4 7/8, v5 9/10, v6 11/12, v7 13/14 and v8 15/16. I tested the actual reductions, not a vote. References [1]–[32] retain v7 numbering; extra references start at [33]. Line numbers below are physical lines of these versions.

| Symbol | Meaning throughout this report |
|---|---|
| $G,G_N,\ell_P$ | Einstein tensor, Newton constant, Planck length ($\ell_P^2=G_N$, natural units) |
| $R,\Box,\lambda_{\rm Ric}$ | scalar curvature, signed metric wave operator, real mixed Ricci eigenvalue; signature $-+++$ |
| $Q,D,Q_q,Q_{\rm grav},\mathcal T$ | net local model, residual $G-Q$, assigned field, finite gravity contribution, conditional sum $D+Q_q$ |
| $\alpha,\beta,a_q,\kappa$ | net box and Euler coefficients, field box coefficient, coefficient of $+R^2$ in full action |
| $A,r,q_{\rm sh},B_*$ | $-\alpha$ in the negative wedge, $\beta/A$, $a_q/A$, $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $f,F,f_{\rm shift}$ | $1-\alpha R/3$, branch-specific null multiplier including quadratic curvature, action derivative after reallocation |
| $k,\ell,\mathcal I$ | affine null tangent, its parameter, integrated contraction in that clock |
| $h,\varepsilon,\xi$ | compact pulse bump, its amplitude, transverse coordinate |
| $L,M,B,C$ | bag length and three positive branch moments in §5.2 of v7 |
| $q,p,H,U,m,X,w$ | oriented Minkowski square, inverse conformal factor, $p^2,pp',U-q(p')^2,qpp'',qU/H$ in the zero-box analysis; prime means $d/dq$ there |
| $u,v,d_t,d_r$ | oriented tangential and radial mixed Ricci, then tangential and radial residual entries |
| $s_e,\lambda,z,n,h_e,J,T_e$ | exterior logarithmic coordinate, warp squared, its half log slope, $m-1,n^2-1,h_e\lambda^3,z^2/\lambda$ |
| $g_t,g_r,\phi,V$ | mixed tangential and radial finite term, canonical field in Einstein units, its potential |

## 2. Corrections requested on these bytes

**R24v7P1 — §6.2:890 (substantive scope).** Replace “simultaneous bounds of this kind” by “the amplitude and both *relative component inequalities at 879*, including at zeros, in the specified frame.” The immediately preceding result at 886–888 already gives a negative answer on a Cauchy chart if “this kind” means simultaneous small absolute transported jets, even taking several orders together. The open all-null and inextendibility questions are different. In particular a relative gradient bound along finite paths forces an all-or-nothing zero set by Grönwall; an absolute one does not.

**R24v7P2 — §3.2:340 (minor, physically accessible cancellation).** Write $3+2q_{\rm sh}+O(\varepsilon)$ for the ratio, not asymptotic equivalence to its constant part at zero. The abstract and 991 already handle the qualification. The cubic law below is an independent rederivation of [A02g.5, 28 December, lines 36–42](../../logs/20261228T190002Z.md#critical-ratio-and-offset), not a new priority claim. For pure $-18$ vectors tuned to $r=31/6$ one has $q_{\rm sh}=-3/2$, $\kappa=-n_1/(5760\pi^2)$, $\gamma=71/72$. With $A=1$, axial $F_p=\varepsilon h$ and the clock of (7), the expression *inside* the weighted mean for $K_p/6$ is
$$
 e^{-2(F_p+\gamma F_p^2)}\big[1+6\gamma F_p/(1+2\gamma F_p)-B_p-3A_p^2\big]
 =1+(6\gamma-3)F_p+O(F_p^2).
$$
The normalized weight tends to $(h')^2/\int(h')^2$; the expansion is uniform by smoothness in $F_p$ and the integrable weight. Thus $1-K_p/6=-(35/12)\varepsilon\int h(h')^2/\int(h')^2+O(\varepsilon^2)$. In particular $\mathcal I[\mathcal T]=(35/6)\varepsilon^3\int h(h')^2+O(\varepsilon^4)>0$ for small positive amplitude, not zero. This is **not** a zero count at fixed finite amplitude. The field still has negative average under the scalar-curvature guard; the compensated $+12$ convention gives $q_{\rm sh}=1$ instead. No vector state inferred.

**R24v7P3 — local precision.** At 530 the wall-wave operator $-4Z_D t_D h''$ is *not identically zero*, not everywhere nonzero (static tails and $\chi=0$). At 968 the $.365/n_1$ scalar estimate is for the **maximal** admissible lens amplitude at $.01$, not the entire family: $3(1-.99806264)20\pi\simeq.3652$; smaller pulses can approach zero. Keep the fixed-frame, central versus global, and clock qualifications in any shortened abstract or table. These changes do not change a chart theorem.

## 3. Stress, units and the six attacks

**R2–5, R11, S02, S10; R24a–f.** For a contraction on a null direction I get
$$
 D_{kk}=(1-\alpha R/3-2\beta R/3)\mathrm{Ric}_{kk}
 +\beta(\mathrm{Ric}^2)_{kk}+\alpha\nabla^2_{kk}R/3.
$$
This follows by removing metric terms from (1); for $g=U_p^{-2}\eta$, $\mathrm{Ric}^a{}_b=2U_p\partial^a\partial_b U_p+(U_p\Box_\eta U_p-3|dU_p|^2)\delta^a_b$. Use the full matrix, not just its eigenvalues. In particular the pulse has a nontrivial nilpotent block and a rank-one spacelike projector: the active $31/9$ branch is **simple**, not the triple branch proposed by earlier report 5. The wave reductions need independence from the second transverse coordinate. The trace tests alone do not reconstruct this contraction.

In $8\pi G_N$ times stress, $Q=-\alpha H^{(1)}/6-\beta H^{(3)}$ with traces of the two tensors $-6\Box R,E_4/2$. Field weights for real conformal scalar / Dirac / Maxwell are $(1,6,12\text{ or }-18)$ and $(1,11,62)$ times $\ell_P^2/(360\pi)$ for $a_q,\beta$. Two Majoranas count as one Dirac. Varying $+\kappa\int\sqrt{-g}R^2$ against inverse metric gives $-\kappa H^{(1)}$ before stress conversion. Thus $\alpha=a_q-96\pi G_N\kappa$, $\alpha_0=2\kappa$, $Q_{\rm grav}=16\pi G_N\kappa H^{(1)}$, $Q_q=Q-Q_{\rm grav}$. Divide by $8\pi G_N$ for physical stress. With unit incident energy the stress integral has units length$^{-3}$; divide first by the raw reference energy, not its square. In wave coordinates $d\ell=e^{2w_p}ds$ has flat incident energy $\sqrt A(1+v_{\rm cut}^2)/2$ on a tilted fibre. Neither eigenvalue smallness nor large multiplicity controls all boosts, noise, omitted operators or a species cutoff. No nonnegative free list realizes $\beta<0$ here. No conclusion for all QFTs.

**Global pointwise tests** in NEC/WEC/DEC/SEC order; N means fails somewhere, ? not established. Rows refer to the manuscript's sign and amplitude hypotheses, not arbitrary continuations. $G,Q$ are **NNNN each on every row**, since negative total integral and residual NEC on the retained witness force negative contractions; the same point remains on extension. Each unshifted assignment has $Q_q=Q$, $Q_{\rm grav}=0$ (YYYY), $\mathcal T=G$. The table shows other indicated assignments; for negative Euler sign there is no such physical free-field assignment. Do not manufacture one by setting the unknown terms to zero.

| Sector and domain | $D$ | $Q_q$ | $Q_{\rm grav}$ | $\mathcal T$ |
|---|---|---|---|---|
| A02 lens or tilted cut, fixed split of §3.2, small pulse | YYYN | NNNN | NNNN if nonzero | NNNN |
| A02 ambient, same | NNNN | NNNN | NNNN if nonzero | NNNN |
| A02c cosh cut / ambient | YYYN / NNNN | ???? | ???? | ???? |
| A07h.1 AdS cut / ambient | YNNN / NNNN | ???? | ???? | ???? |
| A07l cut / full shifted wave, scalar | YYNN | NNNN | NNNN | NNNN |
| A07i planar / full throat, $0\le q_{\rm sh}\le r$ | YY (DEC iff $r\ge r_*$) N | NNNN | NNNN | YNNN |
| A07i.4 bag, same range | YY (DEC below) N | NNNN | NNNN | YNNN |
| Same bag, $q_{\rm sh}=-1/10$ | unchanged | NNNN | NNNN | NNNN |

For the last two geometries sum NEC and positive crossing average extend to all $q_{\rm sh}\ge0$; not a separate field-sign theorem for arbitrary assignments. Unlisted separate signs remain unknown here. For the bag DEC fails through 8.43, holds from 8.6 in the given cap range and depends on cap at 8.5; I have not independently enclosed every intermediate radius or cutoff. A cap theorem for sufficiently small positive parameter does not say that every numerical cap is certified.

**A02 / A02c.** Positive conformal rescaling preserves the causal comparisons within each open image. Flat straight-track separation excludes timelike shortcuts there, and in the indicated Minkowski ambient continuations. A proper open subset does not mean a proper map. A lens pullback alone needs smooth positivity only there; inclusion in an ambient metric needs actual extension. The original pulse has complete generators at $v_{\rm wave}=0,\xi<\log2$ (mirror $\cosh\xi<2$); width about .0112 centrally is a coordinate width. Nearby null directions exit in finite clock. Ambient exponential continuation admits complete causal geodesics but loses residual NEC at the $C_p=0$ test; the smooth mirror ambient continuation is GH and null complete but fails at phase $\pi/2$. No residual source is constructed by the dust-plus-diagonal inequalities. On the cut the transverse density dominates pressures and dust is nonnegative; the boosted trace-reverse test still fails. The weighted mirror integral is $-2\int e^{-2w_{\rm mir}}(\partial_s w_{\rm mir})^2ds$, not its unweighted analogue; changing the clock by the homothety divides the integral accordingly.

At $.01$ the exponential optimized $r=1,31/9$ give $\inf f=299/300,\simeq.99806264$. In either pulse $f\ge1-c/3$; no single scalar $F$ replaces every direction. $A\Box R/R\to1$ or $\alpha\Box R/R\to-1$ in the mirror; even if the contracted first derivative is small the transverse crest Hessian has relative magnitude tending to one in its own scale. The larger $B_*$ can worsen this. Divided derivatives at support edges are not uniformly small. The two-null alternative at equal positive coefficients is analytical, not another receipt; its edge limit is also order one. A composite cubic estimate needs $6D^2\mathscr E[j',j_2]$ and a box containing the image; the older proposed uniform box and end integration by parts remain withheld.

**R20 adverse chain.** A spacelike normal changes which mixed entry gives pressure, not the algebraic signs of eigenvalues. In the AdS piece $f=1,\min F=0$ and $|\beta\lambda_{\rm Ric}|=3/2$ even with unbounded frame term. A nonconstant shifted null coordinate need not have null differential. Static transition residual density and the independent trace-reversed test fail; the relative Hessian grows like inverse fourth power of distance to the join. Continuation outside the cut loses NEC, and a local horizon extension is not global completeness. A canonical scalar cannot simply emerge from a constant region with regular Lipschitz force. For shifted cosh $b_D=(4\alpha+2\beta)^{-1}$, simple $3\beta b_D>9/11$, triple and scalar unbounded below; $\Box R=-24b_D^2$ at $R=0$. Minima $f,F_\ell=1-2\alpha b_D$, $F_s=2\alpha b_D$ (separate channels), but $f_{\rm shift}$ need not stay positive. Full GH domain has finite transverse escapes with divergent scalar, while constant-$\xi$ changing-$s$ lines are complete and achronal; their incident energy scales with $1+m_y^2$ for transverse slope $m_y$, and $\partial_v$ gives zero. Every proper regular extension would permit exit along a finite broken-null step, contradicting either divergence or continuation of the complete family: $C^2$-inextendibility, not null completeness. Further cuts can remove these ends.

Here $D$ has a canonical inverse with $\Phi_{\rm can}=\psi/\sqrt{8\pi G_N}$, $V_{\rm phys}\sim-\pi G_N\Phi_{\rm can}^4/[2(\beta-3\alpha)]$; the tails are sampled even on the cut. That potential is unbounded below. At $\alpha=0$ the scalar sum on changing-$s$ lines is positive from the square in (17), the field alone changes sign with offset. At $\beta=4\alpha>0$ the sum changes sign; for $15/16\le-\xi\le19/20$, $1/3<\sinh^2\chi<1.21$ gives positive sum but negative field by $2\sinh^4\chi-2\sinh^2\chi-1<0$. No transfer of the minimum of the moment ratio to a count of field zeros. Pure unshifted $+12$ vectors give $\beta/\alpha=31/6$ and central $540\pi/(43n_1)$ in Planck scalar units, below one from 40, with both far ends still unbounded.

The throat has neck costs $(32/3,16r)$, relative radial Hessian $32r/3$ in $B_*$ units, $\min f=-23/9$, $\min F=1-64(r+1/2)/9$. The normalized null polynomial uses $1586,-1824$: the first three Taylor terms $19-392w_{\rm th}+2590w_{\rm th}^2$ have negative discriminant, higher coefficients are positive. The pressure comparison, *not* NEC, needs an off-neck maximum $r_*\simeq8.4505$; e.g. 2 passes at the neck but fails at $w_{\rm th}=1/2$. SEC fails at large radius. Inverse $\psi'=\sqrt{E+p_{\rm th}}$ gives a residual scalar on the open field range only. Symmetry and conservation alone leave a radiation-like slice integration constant; no state follows. Planar slice geodesics can reach the patch edge in finite affine time. Restoring the full de Sitter slices is a genuine change of domain (below), not the bag construction.

**R22 is different.** The stationary simple-eigenfoliation slice gives radius squared times scalar $-2409/800$ versus $-3$ in R20, invariant even under homothety. $L^2=A/8$. At the neck the bag reaches the global scalar/spectral costs $803/75,801r/50$; $\min f=-578/225$, $\min F=-578/225-64r/9$, relative Hessian $>10.7r$ and divergent divided rates toward the flat join. Negative $f_{\rm shift}=1-(803/225)(1+q_{\rm sh})$ at the neck for nonnegative ratios does not signal a theorem forbidding continuation. The cap has $\Phi_N=0$, $\Phi_E=3e_{\rm cap}z_{\rm r}^4(1-8re_{\rm cap})$; its *negative* slope in $r$ must be removed before estimating the remainder. Only the descending visit to $z_c$, turn, then outgoing visit to $z_c$ are active. The switch needs differentiated bounds (the quoted .16505 loss is less than $4/22$); a nonnegative leading potential alone is insufficient. The cap/switch proof is analytical through $\min(1/50000,1/(8r))$; I checked the reduction and selected inequalities, not all its interval cells. The scalar inverse has a non-Lipschitz force at a constant region; a regular autonomous canonical field cannot peel off constant data at an ordinary join by uniqueness.

Straight chords in $\sigma>-1$ are achronal. Variable $\sigma$ gives infinite length both at the quadratic pole in the conformal affine integrand and at flat infinity; constant $\sigma$ gives a complete line with all the following contractions zero. The exterior flat continuation at large radius is already included. A conformal image boundary is not a regular extension. Use GH and the separate timelike completeness argument for continuous inextendibility [20], not just these null lengths. This does not complete the planar patch of R20.

In (24)–(25), after removing $2|a_*|/L$ per active visit the integrals in order $G,D,Q,Q_q,Q_{\rm grav},\mathcal T$ are
$$
 -M,\quad B-M+rC,\quad -B-rC,\quad q_{\rm sh}B-rC,\quad -(1+q_{\rm sh})B,\quad (1+q_{\rm sh})B-M.
$$
Indeed the affine Hessian is a boundary derivative zero at the turn and both joins, the quadratic term follows from $H^{(3)}_{kk}=-2u_{e_{\rm cap}}G_{kk}/(L^2z_{\rm r}^2)$, and the incoming Jacobian must be reversed. The two visits need not have equal moments. Negative effective total is **not** negative matter-plus-assigned-field for nonnegative ratios. Even at $-1/10$ the sum is positive on crossings although it fails NEC. At the neck its density is negative for nonnegative ratios; on the cap the cosmological term fails SEC.

**Planck stress countertest.** For $W_E=n_0+11n_D+62n_1$, $L^2/\ell_P^2=W_E/(2880\pi r)$. Retuning scalars alone costs $\kappa=n_0(1+1/r)/(34560\pi^2)$. At $31/9$ the throat/bag scalar count minima are 62330/62408, or 1006/1007 pure $-18$ vectors at zero finite term, for the indicated neck curvature tests. The bag curvature test does **not** put even the principal residual density below Planck. At the turn $u_{e_{\rm cap}}=1,u'_{e_{\rm cap}}=-801/400$, so the Euler slope of $L^2\mathcal E_D$ is $8(1+3\cdot801/400)/(3/2)^4=22424/2025$; the intercept from the zero-ratio density at 713 is $-2395148947/648000000$. Thus at $r=5$, $\ell_P^4\mathcal E_{D,\rm phys}=93009.0307\ldots/W_E$ already at the neck. Taking 90591 scalars passes the invariant curvature threshold $28836\pi$ but fails this stress test. This checks the obstruction in the 14 UTC note without needing to assume the density is globally maximized there. It is not a universal EFT cutoff.

## 4. Individual closeout dispositions (R24v6)

- **M1 — repaired** at 367–371. For transverse offsets $d+as,y_0+js$ in the shifted coordinates the cut invariant is $d^2+2(da-v_0)s-j^2s^2$. Both ends demand $j=0,v_0=da$; central membership needs $d<0,|a|<1/8$. A constant-$s$ ray also loses an end. One complete direction per event in an open chart, not open null data.
- **M2 — repaired** at 695–710. From $v_{\rm r}'=-u_{e_{\rm cap}}'/(2v_{\rm r})$ the boundary primitive is $v_{\rm r}/z_{\rm r}^2$, strictly less than $1/z_c^2$ on entry. Integrating $(1+w_{\rm r})/\sqrt{2w_{\rm r}}$ through $1/2$ gives $7/6$. I get $M\le220679/299538<.736732$ and $\int_0^{1/9}(1-15w_{\rm r}/2)dw_{\rm r}/\sqrt{w_{\rm r}}=13/27$. After the $128M/50000$ allowance, $B>.872665$, $B/M>1.18450$; $(169/200)1.18450>1$. This replaces, not merely cites, the old omitted integral. Also $C-B>8(5200/63423-75625/2135484)>.37260$ and $B\le803M/225$ yield $C/B>1.1417$; even $1.14r$ is possible algebraically, outside the lists. §8 samples are not these proofs.
- **M3 — repaired** at 668, 995. A negative divisor defeats the positive-divisor route; [26] actually separates the two signs. No theorem against a Jordan-frame continuation.
- **P1 — repaired.** Adding any $j\ne0$ at fixed central event with null velocity adjusted gives exit at $|s|=|d/j|$. Openness in events supplies neither angular robustness nor the tube of [6].
- **P2 — repaired** at 456, 575, 695. $B_*|\Box R|/|R|$ is a contraction away from zeros, not a Hessian norm (a null square is trace free); G3 includes zero Euler coefficient. Keep the positive branch measure distinct from signed curve displacement.
- **P3 — repaired**, with the [28], [29] substitutions below, not a priority claim for either coordinate system.
- **E1 — retain with enclosure attribution.** At $r=31/6-10^{-4}$, $.0008$, $q_{\rm sh}=-9r/31$, radius 2.34, slopes 0 and .12, the assigned signs at 375 use different central events ($\Delta v=-2.34\cdot.12$). The ambient translation is not a symmetry of the cut. I get the weight in 374 from $d\log F_p/ds=(\log h)'+v_{\rm cut}$ and the incident energy. The $-3.76573,+3.74593$ times $10^{-15}$ estimates require more than midpoint agreement: R11:734–742 uses a half-distance complex disc, flat endpoints, exact degree-seven moments and error $4(.001)2^8(18/2.7)^{12}/3072^8<10^{-18}$. I checked that setup, not every outward-rounded node. Do not promote the estimated ratio shifts or infer a root count. The total stays negative.
- **E2 — retain only in the restricted classes of §5 below.** Different image classes, oriented ends, pressure hypotheses and divergent rather than absolutely integrable averages are essential. The 06 targets were not new Lean claims.
- **E3 — supported for this pulse only.** Intrinsic causal linkage and GH compact diamonds keep the intervening flat diamond inside (continuously deform paths with fixed endpoints; the compact intrinsic diamond prevents first escape). Between intersecting complete tracks the wedges in 377 must then miss the forbidden $C_p=0$ curtain for all $y$ and unbounded aperture toward the support ends. This forces equal $y$ slopes and ordered $\xi$ slopes; reverse linkage reverses the ordering. A complete vertical track forces the same forbidden wedge against a crossing one. Not a statement for arbitrary conformal domains.
- **E4 — supported with P1 of §2 above.** Since $s,v_{\rm wave}$ are nondecreasing, the $s$ contribution to $\int e^\xi dt$ costs at most $e^{5/8}$ and the $v_{\rm wave}$ contribution at most $e^{11/16}\int e^{-8|v_{\rm wave}|}dv_{\rm wave}=e^{11/16}/4$. Parallel-frame distortion is bounded by $\exp(O(\varepsilon))$ for bounded initial boosts. Fixed finite absolute jets are $O(\varepsilon)$; full linear cancellation gives $D=O(\varepsilon^2)$. No boost-uniform or divided estimate.
- **E5 — supported.** At fixed net $r=31/9$ changing $-18$ to $+12$ costs $\Delta\alpha_0=n_1/(576\pi^2)$, $q_{\rm sh}:-1\to2/3$. The throat null difference at the neck goes from $-45/32$ to $(5\cdot19/32+90/32)/3=185/96$; new density $-167/48$. Bag sum changes from $-M$ to $5B/3-M$. The throat field is $6/31$ of the scalar assignment plus $25/31$ of the Euler-only term, both negative on crossing average; the bag field sign follows from $C>B$. Not a measured flux reversal. Setting both counterterms to zero instead changes the net law.
- **E6 — supported.** In full R20, $d\zeta=dx/b$, bounded global de Sitter time bounds travel and angles are compact. The projection clock $b^{-2}d\ell$ and normal speed are bounded on finite intervals by the positive warp floor and conserved norm. Complete slices therefore give geodesic completeness. The crossing $T_{\rm dS}=\zeta$ cannot be shortened since timelike curves obey $|d\zeta|<dT_{\rm dS}$. [20] applies to this GH timelike-complete extension on $\mathbb R^2\times S^2$, not to the planar chart. No bag input.
- **E7 — supported with global hypotheses**, see §5 and [22]–[24], [30].
- **E8 — split disposition.** The stronger pressure and normalization comparisons work as below; .55 and .45e pass the local and half-line checks. .57 is conditional on the state and prescription, not discharged. .58–59 require global rather than turning-point tests; see §6. No blanket update of R17.

## 5. FRW and single-profile comparisons

**R14, R19, S08.** R19 v7:154–171 separates I (all cosmic time, sign needed on the positive $Y_{\rm fl}$ set, not global NEC) from II (global residual NEC, $\beta+9\alpha\le0$ in the indicated branch). The monotone quantity in II is $\Omega_{\rm fl}$, not $Q_{\rm fl}$: $a=e^{-t}$ gives decreasing $-2e^{3t}$ and increasing $e^{3t}$, with a finite affine end. Do not infer splitting from I. Preserve $\beta\ge0$ where required for the flat $F>0$ or $c\le9/11$ comparison; no $9/7$ extrapolation. The closed $10$–$28$ recipe with floor $1/500$ does not give the same DEC range or floor to all recipes reaching 7. A long projected great-circle arc need not be achronal. Neither an integrated excess nor a horospheric open chart supplies a spacelike-normal inequality.

For $\beta=0$, smooth full Euclidean slices, all cosmic time, global $f>0$, residual NEC and a two-ended complete null geodesic: all directions share $\int a\,dt$ up to normalization and are lines by flat separation. With $\theta_{\rm fl}=2H_{\rm fl}/a$, $v_{\log}=(\log f)_{,\ell}$, the derivative of their sum is $-D_{kk}/f-\theta_{\rm fl}^2/2-v_{\log}^2\le-(\theta_{\rm fl}+v_{\log})^2/3$. Two-sided reciprocal comparison forces both terms zero, no uniform floor needed. For splitting, weight $-\log f$ at synthetic dimension five gives $D_{kk}/f$ only here; at nonzero $\beta$ the extra term has no automatic sign. The older weighted route needs $\int f\,d\ell$ divergent at both ends or a sufficient floor; the finite-excess result [30] instead uses ordinary completeness. Distinct from horizon focusing.

**R17.** One smooth single-valued profile on one unbroken variable-argument chord is essential. Constant-argument tracks erase the projection, a maximal inversion or stereographic chord can lose an end, and a nilpotent dyad can survive vanishing spectral data. The five derivative laws and $3/11$ comparison are jet-level only. At $1/2$ the zero determinant corner demands the tail argument, not uniform strict positivity. $429/743$ uses the companion's modified exponent and vertex inequalities; $3/4$ needs its separate integrability assumptions, not sharpness from a divergent product. For .55 the six sectional components counted four times in the unsigned norm and twice in the scalar give $|R|\le\sqrt6\|\mathrm{Riem}\|$; the Ricci contraction uses disjoint ordered triples giving $\|\mathrm{Ric}\|\le\sqrt3\|\mathrm{Riem}\|$. This survives the nilpotent cone example at 835; the converse fails. A component test on a cut still needs the sign and ends. I have not re-enclosed all vertex or exceptional two-null estimates.

**Zero box.** Reflect argument, radial causal character and signs of the mixed entries together. For $\alpha=0$ use lengths $\sqrt{8|\beta|}$. Then $f=1,F=1-m$, $N=2pp''F$; $(F^2)'=-(1-2w)N$ avoids division at zeros. A wholly convex profile growing above any nonhorizontal positive tangent loses an affine end. Negative $U$ on $F\le0$ would force $w>1$ and finite past cost; an exit into a positive component requires $w\ge1/2$, leading to finite future cost by convex growth. A zero interval with nonzero second derivative is locally square-root. On the resulting positive tail $q/H$ is bounded and its affine derivative is $1-2w$, so mean slope is half. Clipping $U^2$ at 12 preserves the tangent $16w-4$ on $0<w<1$ and bounds the primitive in the derivative term. This gives selected-end upper mean $-8$ or $-1/(8\beta^2)$ in the specified chord normalization, not a finite integral. At cost one monotonicity of $H/q$ and $w(1-w)$ forces $H=4q$, requiring the entire oriented positive half-axis, not every proper interval.

On the whole axis $X(0)=0$ forces $F(0)>0$ below cost $3/2$ and a first positive zero would require $X<0$ against convexity. At attainment R17:500–520 gives negative-side slope integral at most $2/3$, transition $25P_a/27\le-pp''\le P_a$ and tail $H=2C_a q-D_a$. Thus $\inf F=1-C_a/2$ unattained; plateau $R=48$ needs 6786 scalars for the scalar Planck test. The relative slope already exceeds .47 at $4/3$; the reflected event is at **time** $\pm\sqrt{4/3}$ and zero space, not time zero. The Gram first integral with $H=O(1+|q|)$ bounds argument speed linearly, then the coordinate system for position and velocity has bounded coefficients on finite intervals. GH, all-geodesic completeness and [20] apply on the full axis, not arbitrary restrictions. Residual YYYN becomes YNNY on reflection; $G,Q$ each NNNN. At compensated positive scalar assignment $Q_{\rm grav,kk}=\beta(R_{,\ell\ell}-R\,G_{kk})/3$; on negative arguments $R>0,G_{kk}>0$, $R_{,\ell}$ vanishes at both ends and decays as $O(|q|^{-3})$ at the past end. Hence the finite gravity integral there is strictly negative and the assigned field and sum integrals positive. On the opposite tail $G_{kk}\to-2C_a^2$, $Q_{\rm grav,kk}\to C_a^3$, so the latter two integrals diverge negatively. Each of these three split tensors is NNNN globally. Reflected free-field signs unknown.

For negative sign WEC excludes $F=0$ ($+6g$, no dyad since $N=0$) and requires $m\ge2$ on the oriented positive tail. DEC adds $8c\ge6m^2/(m-1)$; at $c\le4$, $m\le4$ and nondecreasing $w$ cannot exceed mean half. Any drop below four then forces persistent increase. First costs two and four give products with $F=-1,-3$, densities and pressures $(0,16),(48,48)$, hence YYNY and YYYY respectively. At cost one negative sign gives YNNY; positive sign gives YYYN. Positive SEC interchanges with the negative DEC pressure test here, not WEC. At cost four the positive product is YYYY for $D$ too. $G,Q$ are NNNN; products have parallel curvature but fail amplitude, with divergent negative total on variable tracks. With the stronger pressure assumption the 20 UTC clip at $U=100$ retains the large-slope bound: for $U\ge200$ the leftover factor at least $3/4$ supplies $96w(-\dot w)$ for negative slope; between 100 and 200 the needed bound is below 10000. Bounded primitive and mean slope give $-128=-2/\beta^2$ in scaled units, strict on nonstationary ovals by variance. Changing $d\ell=2\lambda ds_e$ to $\lambda ds_e$ multiplies the mean contraction by four. No claim of general equality or observer-independent normalization.

## 6. Journal proposition I — A08e.60–62, not v7

**Verdict: support, analytical only, spacelike exterior and specified allocation.** Keep $8\beta=1$, $a_q=\beta$, $\alpha=0$, no extra traceless term. In $g=\lambda(ds_e^2+g_{\rm dS_3})$, $s_e=\log(q)/2$, the sectional curvatures are $(1-z^2)/\lambda=4m$ and $-z_{,s_e}/\lambda=4(m+X)$. Thus $u=12m+4X,v=12m+12X,R=3u+v$. With $X=-3h_e/(2n)$ set $L_e=X\,dR/dm$. Since $m_{,s_e}=2zX$, the mixed Hessians are
$$
 J_t=2T_e L_e,\qquad J_r=4T_e X\,dL_e/dm-[8(m+X)+2T_e]L_e.
$$
For either entry $i$ with Ricci entry $l_i$, $48g_i=2(J_i-J_r-3J_t)+R^2/2-2Rl_i$. No division by $z$ at turns. The orthonormal stress has density $-g_t$ and pressures $g_r,g_t,g_t$, so NEC tests $g_r-g_t$, SEC also $g_r+g_t$, WEC instead adds $-g_t$, DEC requires the **opposite** sign of the strong sum. This does not hold with a timelike radial normal.

I reconstructed the polynomials, not just the turning stresses (§8). Removing $3h_e/(2n^5)$ gives $nA_i+T_e B_i$. For the first two tests $A_i(1+x)$ has only positive coefficients; $B_i<0$ on one interval above one (quadratics in $n^2$). There $P_i=4mB_i-nA_i<0$ and failure means $J<h_e(B_i/P_i)^3$. This implies $T_e>0$, hence accessibility. The derivative numerator $h_e'P_iB_i+3h_e(P_iB_i'-B_iP_i')$ has one sign change after translation by one; the positive function vanishes at the interval ends. Exact integer endpoint tests give one maximum each, **not** at a turn. For W the shifted quartic has two variations, negative at one, positive at 1.4 and the bracketed larger zero. Until that upper contact $m_+<11$, so $n\ge13/9$, where $B_W,B_N$ are positive and increasing, and the first W zero is already passed. Beyond contact the upper turn itself fails. DEC always fails there by the strict strong sum, even when all other tests pass.

| Test for $Q_{\rm grav}$ | Global condition (contacts included) | Cutoff strictly inside |
|---|---|---|
| NEC | $J\ge J_N$ | $(.000174128487,.000174128488)$ |
| WEC | $J\ge J_W$ | $(.001210485726,.001210485727)$ |
| DEC | never | — |
| SEC | $J\ge J_S>J_N$ | $(.000692544602,.000692544604)$ |

At $J=1/512$, $(g_r,g_t)=(96,-32)$; at $m_+=16$, $J=7/8192$, $(32256/25,254464/1875)$ and global YNNY. The finite term has positive period by integrating the affine Hessian out, leaving $-\beta\int R G_{kk}/3>0$ on a variable chord. That does not give pointwise NEC. $G,Q,Q_q,\mathcal T$ are each NNNN from negative periods, $D$ YYYY: $\lambda\phi_{,s_e}=\sqrt{12J}$ is constant and its positive gradient norm squared $12J/\lambda^3$ gives precisely the residual massless scalar. No scalar identification after one cycle. At $m=2$ the slope derivative is 2, not an extra stationary limit. The nonstationary ovals have bounded positive periodic warp, complete projection and normal motion on full slices and finite travel on bounded global-time intervals. Thus GH, timelike and null completeness, [20] and flat-image achronality apply, not to arbitrary cuts. On the reflected open cone the gradient is temporal and negative Euler count is unavailable; these finite-term thresholds do not transfer. The open periodic geometric obstruction also follows in the FRW setting of [34].

Here $\min F=1-m_+$, spectral cost $3m_+^2/[4(m_+-1)]\ge4$. $R=12m(m+2)/(m-1)$ is maximized at $m_+$ since the derivative is $12[1-3/(m-1)^2]$ and $R(2)=R(4)=96$. Even the stationary scalar test needs $n_0>4320\pi$ with $\kappa=n_0/(34560\pi^2)$. Derivatives tend to zero in adapted frames as the ovals shrink, not the amplitude. The negative repeated period gives divergence, **not** an absolutely integrable `MC` witness.

## 7. Journal proposition II — A08e.56a–c, not v7

**Verdict: support for this density and positive full-axis profile only.** In R17:493–518, $d_r-d_t=8X(1-m)=4qH(\phi')^2$ for $\phi'=\sqrt{2pp''(1-m)}/p\ge0$. The average of entries fixes $V=-(d_r+d_t)/2=12m-6m^2+4X(1-m)$. Directly applying $p^4\partial_a(p^{-2}\eta^{ab}\partial_b)$ gives $4qH\phi''+8(H-qU)\phi'$. Conservation equates it to $V_{,\phi}$ off the plateau. $V=6$ on the plateau and both moving intervals meet the **same** field value zero from opposite field sides; no conflicting branch values. Let $d_\phi=|\phi|$ there.

- **.56a.** Set $t=-q$, $d=1/8$, $E_d=e^{-d/t}$. Differentiating $(1+2tE_d)^{-2}$ with the sign reversal gives $p''\sim4dE_d/t$. Integrating $m'=(p-2qp')p''$ gives $1-m\sim4tE_d$. Thus $\phi'\sim2E_d$, $d_\phi\sim t^2\phi'/d$ and differentiating the exact log factors gives $\phi''/\phi'\sim-d/t^2$. Because $q=-t$ multiplies the second derivative, the force is positive with coefficient $4/d=32$ on $d_\phi\log^3(1/d_\phi)$, not a fourth power.
- **.56b.** Let $x=q-b$, $b=5/4$. The smoothing exponent is $-12/x-144+O(x)$, so the finite positive density prefactor includes $e^{-144}$ and the normalization. With $d=12$, $E_x=e^{-d/x}$, cumulative $P_a\sim Kx^2E_x/d$. Successive primitives cost factors $x^2/d$; hence the first and second truncated moments are $O(x^2P_a),O(x^4P_a)$. Therefore $-pp''=P_a+U^2/H-1\sim P_a$ and $m'=(2w-1)(-pp'')\sim P_a/9$. This gives $m-1\sim Kx^4E_x/(9d^2)$, $\phi'\sim\mathrm{const}\,x^3 E_x$, $d_\phi\sim x^2\phi'/d$. Both log derivatives under the square root contribute equally since the differentiated moment error is $O(P_a)$. Now $q$ does not vanish. The force coefficient is $4b(1+b)^2/d^2=45/256$ on $d_\phi\log^4(1/d_\phi)$.
- In both cases $\int_0^x t^j e^{-d/t}dt\sim x^{j+2}e^{-d/x}/d$ follows by substituting $d/t$; the exponential beats every fixed derivative power. More explicitly, after extracting the displayed monomial times exponential, the remaining positive factors have one-sided smooth jets by repeated integration by parts with differentiated remainder (or use $d/t=d/x+y$ and dominate by polynomials times $e^{-y}$). Their square roots are regular; the glued field is flat at the joins. The potential is $C^1$ with force zero there, but the ratio of force to field distance diverges, so no locally Lipschitz force or well-posed continuation follows. This evades, not contradicts, the plateau uniqueness obstruction; it is not an inverse construction for the bag.
- **.56c.** The lower limit $p_->0$ exists and the negative-side slope is analytic in $1/t$ with leading $1/(4t^2)$, hence integration has no logarithm. I obtain $m\sim p_-/(4t^2)$, $X\sim-p_-/(2t^2)$, $V\sim p_-/t^2$ and $\phi-\phi_-\sim2/\sqrt{p_-t}$. In $t^{-1/2}$ the field distance is odd analytic with nonzero linear term, so inversion gives a local even analytic continuation beginning $p_-^3(\phi-\phi_-)^4/16$. Zero extension instead is $C^1$, not this analytic extension. On the linear positive tail $C_a/2>1$, $\phi'\sim\mathrm{const}/q$ with positive coefficient, hence no other finite endpoint. The stress and domain tests are precisely the positive full-axis ones in §5, not those of §6.

## 8. Independent reproducibility checks

My own isolated calculations in Bun 1.5.0 (JavaScript), no evidence code or solver. Command: `bun -` with the following block on standard input. First: midpoint, §2 axial clock, columns $\int(h')^2,\int h(h')^2$, predicted cubic coefficient, $\mathcal I[\mathcal T]/\varepsilon^3$ for $10^{-4},10^{-5},10^{-6}$. Second: $z_{\rm r}=3/2+t^2$ on the active interval, analytic switch derivative and positive measure, no tail contribution. Columns cap, panels, $M,B,C,M/B-1$, field and sum at compensated $31/9$. These are **samples** in binary floating point, not outward bounds, cap certification or root finding. Third: exact BigInt polynomial arithmetic reconstructs §6 from the two sectional curvatures. Numerators of $J_t,J_r$ use denominator $n^5$; those of $g_t,g_r$ use $96n^5$. The two evaluations at $T_e=0,1$ extract the affine pieces; polynomial division checks zero remainder. Bounds sum monomial extrema at rational endpoints, using denominator $10^{10}$ for $n$, $10^{12}$ for $J$. Rows N,S,W show ascending $A_i,B_i$, translated coefficient signs of $A_i$ and derivative numerator (W uses $A_W$ twice), endpoint signs in the $n$ bracket, and lower-minus-left / upper-minus-right cutoff signs. This is an arithmetic check, not a certificate of the premises.

```js
{
const g=71/72;
for(let N of [2048,8192]){
 let a=0,b=0,y=[0,0,0];
 for(let j=0;j<N;j++){
  const s=(2*j+1)/N-1,t=1/(1-s*s),h=Math.exp(-t),d=-2*s*t*t,w=2*(h*d)**2/N;
  a+=w;b+=w*h;
  [1e-4,1e-5,1e-6].forEach((e,i)=>{
    let F=e*h,u=Math.exp(-2*(F+g*F*F)),p=1+2*g*F;
    let delta=Math.expm1(-2*(F+g*F*F))+u*F*(6*g/p-1-4*g*F-3*F*p*p);
    y[i]+=2*w*u*p*p*delta/e;
  })
 }
 console.log(N,[a,b,35*b/6,...y].map(x=>x.toFixed(9)).join(' '));
}
}
{
function moments(e,N){
 let M=0,B=0,C=0;
 const dt=Math.sqrt(20)/N;
 for(let i=0;i<N;i++){
  const t=(i+.5)*dt,w=t*t,z=1.5+w,b=20-w,x=z-2;
  const a=2*w+w/(20*b),S=Math.exp(-a);
  const y=x<=0?0:x>=1?1:1/(1+Math.exp(1/x-1/(1-x)));
  const dy=x>0&&x<1?y*(1-y)*(1/x**2+1/(1-x)**2):0;
  const u=S+e*z*z*y,du=-(2+1/b**2)*S+e*z*(2*y+z*dy);
  const v=Math.sqrt(-Math.expm1(-a)-e*z*z*y);
  const dm=2*t*dt*(u-z*du/2)/(z**3*v);
  M+=dm; B-=8*(2*u+z*du)*dm/z**2; C+=16*u*dm/z**2;
 }
 return [M,B,C,M/B-1,2*B/3-31*C/9,5*B/3-M];
}
for(let e of [0,1/50000])for(let N of [2048,8192])
 console.log(e,N,moments(e,N).map(a=>a.toFixed(9)).join(' '));
}
{
// Polynomial coefficients in ascending powers. Integer arithmetic only.
const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
const mul=(a,b)=>a.reduce((v,x,i)=>add(v,[...Array(i).fill(0n),...b.map(y=>x*y)]),[]);
const d=a=>a.slice(1).map((x,i)=>BigInt(i+1)*x);
const scale=(k,a)=>a.map(x=>k*x), sub=(a,b)=>add(a,scale(-1n,b));
const sh=a=>a.reduceRight((v,c)=>add(mul(v,[1n,1n]),[c]),[]);
const signs=a=>a.map(x=>x>0n?'+':x<0n?'-':'').join('');
const D=10n**10n,H=[-1n,0n,1n],m=[1n,1n];
const bounds=(a,l,r,upper)=>a.reduce((s,x,i)=>s+x*((x>0n)==upper?r:l)**BigInt(i)*D**BigInt(a.length-1-i),0n);
const val=(a,x)=>bounds(a,x,x,true);
const times=(...x)=>x.reduce(mul), n=[0n,1n], n2=mul(n,n), x=scale(-3n,H), nm=mul(n,m);
// u,v,R have denominator n; L has denominator 2 n^3
const u=add(scale(12n,nm),scale(2n,x)), v=add(u,scale(4n,x)), R=add(scale(3n,u),v);
const L=mul(x,sub(mul(n,d(R)),R));
function tests(T){
 const ht=scale(T,mul(n2,L));
 const hr=sub(add(scale(-2n,times(n,add(scale(2n,nm),x),L)),
   scale(T,mul(x,sub(mul(n,d(L)),scale(3n,L))))),ht);
 const tr=add(hr,scale(3n,ht));
 const g=(j,e)=>add(scale(4n,sub(j,tr)),times(n2,n,R,sub(R,scale(4n,e))));
 const a=g(hr,v), b=g(ht,u);
 return [sub(a,b),add(a,b),scale(-1n,b)];
}
const base=tests(0n),unit=tests(1n);
const extract=(a,f)=>{
 const p=a.slice(); let y=[];
 for(let i=0;i<=4;i++){
   const c=-p[i+f]/144n; y.push(c);
   p[i+f]+=144n*c; p[i+f+2]-=144n*c;
 }
 if(p.some(Boolean))throw Error('remainder');return y;
};
const ranges=[[11296251391n,174128487n,174128488n],
 [20100302174n,692544602n,692544604n],[94337570361n,1210485726n,1210485727n]];
for(let i=0;i<3;i++){
 const [l,j,k]=ranges[i],r=l+1n,A=extract(base[i],1),B=extract(sub(unit[i],base[i]),0);
 const P=sub(scale(4n,mul(m,B)),mul(n,A));
 const R1=add(mul(d(H),mul(P,B)),scale(3n,mul(H,sub(mul(P,d(B)),mul(B,d(P))))));
 const W=i==2,g=W?A:R1;
 function compare(up,cut){
   const b=-bounds(B,l,r,!up),p=-bounds(P,l,r,up),z=up?r:l;
   if(!W && (p<=0n||b<=0n))throw Error('domain');
   return W?10n**12n*(z-D)*D-cut*64n*(D+(up?l:r))**2n:
      10n**12n*(z*z-D*D)*b**3n*D-cut*p**3n;
 }
 console.log(A.join(','),B.join(','),signs(sh(A)),signs(sh(g)),signs([val(g,l),val(g,r)]),signs([compare(false,j),compare(true,k)]));
}
}
```

Observed:

```text
2048 0.409587061 0.064041611 0.373576064 0.373515473 0.373570005 0.373575458
8192 0.409587061 0.064041611 0.373576064 0.373515473 0.373570005 0.373575458
0 2048 0.543911153 1.544604916 2.642971881 -0.647863899 -8.073833203 2.030430373
0 8192 0.543911153 1.544604916 2.642971881 -0.647863899 -8.073833203 2.030430373
0.00002 2048 0.543901438 1.544576691 2.642971944 -0.647863754 -8.073852235 2.030393046
0.00002 8192 0.543901438 1.544576691 2.642971944 -0.647863754 -8.073852235 2.030393046
-18,-12,24,20,2 -27,0,6,0,5 +++++ +---------- +- +-
18,12,-6,4,4 27,0,-24,0,1 +++++ +++----- +- +-
-18,-12,15,8,-1 -27,0,15,0,2 -+++- -+++- +- +-
```

## 9. Primary-text audit and application (S11a/b)

These comparisons are to opened equations, proofs or text in the linked versions, not abstracts. They establish neither priority nor a general reduction from QFT to (1).

- [1](https://arxiv.org/pdf/0705.3193) pp. 2–3, (1), Condition 1 and low-curvature discussion: strict printed sign versus nonnegative `MC`; the self-consistency requirement does not fall out of conservation. [25](https://arxiv.org/pdf/2003.01815) (83) uses an affine integral and nonnegative sign. [4](https://arxiv.org/pdf/1002.4689) (22) includes classical matter. [6](https://arxiv.org/pdf/1507.00297) §II A, (3)–(5), Theorem 1 requires geometric null convergence, an isolated parallel-transport tube, curvature control through the specified derivatives, minimally coupled Hadamard field and uniform negative convergence. The lens sheet and tilted one-direction congruence do not give this tube; residual NEC is not geometric null convergence.
- [17](https://arxiv.org/pdf/0806.0803) Definitions 1.1–1.2, Lemmas 2.1–2.4: oriented conformal embeddings with appropriate GH open images, solution/test weights one/three and microlocal transport, **not** the stress. For a conformal massless scalar $W_g=W_\eta/(\Omega_1\Omega_2)$, volumes supply the cubic weight per test. [3](https://arxiv.org/pdf/0910.5925) (3), (5)–(7), (28)–(35), (37)–(42): distinguish the excited-state smearing and Gaussian examples from the local mixed formula *before* dropping derivatives. Their scalar coefficient is $-1/(5760\pi^2)$ with the other $-2$ times that, tensor identifications $\bar H=-H^{(3)},\bar I=H^{(1)}$ in this comparison. Require zero renormalized flat stress, the specified subtraction and no independent traceless stress. Local cutoff of the log multiplier can match the jets and two-point germ; this is not a global replacement of the spacetime.
- The actual domains matter: restrict the oriented Minkowski vacuum on the full shifted domain before the causal lens, on the causally convex cone exterior before the expanding planar null cut, and on $\sigma>-1$ for the bag (the excluded future and past components cannot be traversed and then left causally between admitted endpoints). For the full-axis profile use all Minkowski coordinates, for the exterior cycle the cone exterior. No reflecting wall is imposed, no new boundary stress is computed. Intrinsic diamond inclusion for already linked pairs does not itself prove every arbitrary restriction causally convex. The scalar comparison at $a_q=\beta$ supplies at most a **conditional** $Q_q$; no generic state, Maxwell/spinor construction or realization of $D$ follows.
- [9](https://arxiv.org/pdf/hep-th/0010232) (2.3)–(2.9) and paragraph after (2.8): Dirac counting and vector ambiguity of 30, not a change in Euler weight; (2.27)–(2.28) use closed de Sitter data. [13](https://arxiv.org/pdf/0712.2786) (2.2), (2.12), (3.3) and following conservation/horizon paragraph, (3.5)–(3.9): Majorana count, and a free inverse-fourth-power term unless a state or horizon condition fixes it. A throat with nonvanishing warp cannot use that vanishing-radius argument. [19](https://arxiv.org/pdf/1607.01699) (2.5a–c), (2.7)–(2.15) give flat FRW density, $+3H_{\rm fl}^4$ opposite to v7's third tensor component, not a general wall formula. [2](https://arxiv.org/pdf/gr-qc/9602052) (2.8)–(2.9) uses a stress ambiguity $B_{ab}=H^{(1)}_{ab}$; [8](https://arxiv.org/pdf/hep-th/0307187) (12)–(15) uses the other metric variation convention. Here the stress trace shift before Einstein conversion is $-12\kappa\Box R$.
- [10, scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730 explicitly qualifies imposing perturbative constraints for quantum effects. I could read this scan despite the APS access failure; this is more restricted than a theorem excising every mode. [35](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) p. 3314 addresses linearized flat-space perturbations, [36](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) p. 1958 (33)–(38) a cosmological-constant shift. [11](https://arxiv.org/pdf/gr-qc/9211002) (2.6), (3.5)–(3.11) uses first-order corrections and nonzero velocity at (3.8), not a coefficient identification or passage through a turn. If all local corrections are loop order, regular perturbation removes independent fourth-order modes. A leading classical $+\kappa R^2$ instead leaves $\alpha=-96\pi G_N\kappa+O(\hbar)$ at fixed $G_N$; loop reduction alone need not do so. The pulses use homogeneous modes. No family here establishes perturbative control.
- [12](https://arxiv.org/pdf/0708.0411) (3), (5)–(10), text after (9) assumes positive action derivative and uses the opposite fluid signature. [26](https://arxiv.org/pdf/0909.5539) (1)–(2), (19)–(21) and both ensuing cases reverse static inequalities with its sign. The Hessian is essential and the additional Schouten term in $F$ is not this action derivative. [14](https://arxiv.org/pdf/hep-th/0612068) (16)–(20) gives the AdS wave with opposite profile sign and nonminimal source, [18](https://arxiv.org/pdf/hep-th/9909130) (2.1)–(2.4), (3.1)–(3.2) the source-free wall operator with second null coordinate twice the one here. [15](https://arxiv.org/pdf/1601.03682) (VII.2)–(VII.3) uses opposite signature and scalar-flat square-root radius; [16](https://arxiv.org/pdf/2509.04049) (7)–(9), text after (8), a static sphere and vanishing classical source. Neither identifies this de Sitter-sliced residual.
- [28](https://arxiv.org/pdf/gr-qc/0404068) §2, Fig. 1, (8), (11): $x=r_{\rm cut}$, Kundt coordinates $-v_{\rm cut},s/(2r_{\rm cut})$ give $X_{\rm PB}=1/2-\xi$ and $T_{\rm PB}+Z_{\rm PB}=s$. This matches the flat coordinates, not the cut. [29](https://arxiv.org/pdf/0812.4944) (33)–(35): $x=1+\xi-s^2$, null shift $V_{\rm wave}+2sx+2s^3/3$ gives profile $-4x$; $\Lambda=-3$ is a curvature normalization, not a new source in v7. [33](https://arxiv.org/pdf/2501.05856) §5 opening and Lemma 5.2 concern developing maps on **nonempty** diamonds in developable GH conformally flat spacetimes. I used the direct flat interpolation argument here rather than an assumption about all endpoint pairs.
- [5](https://arxiv.org/pdf/2106.09037) (2.3), (3.1), Lemmas 1–2: in physical affine time the **target** flat metric gives $0=G_{kk}+2\Omega_{,\ell\ell}/\Omega$, not a completeness transfer to an unbounded rescaling. The zero-background lemma is distinct. [20](https://arxiv.org/pdf/1704.00353) Theorem 1 requires smooth GH and timelike completeness. [21](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98) §2 (1)–(3) uses opposite signature and argument and scalar matter. [27](https://arxiv.org/pdf/1702.05915) §2.1 (2.9), (2.11), (2.16), (2.18) require lowering one index for mixed tests: repeated eigenvalues do not bound dust. In v7:898–910 a positive-sign persistent complex block can evade a real-spectrum bound; $c=.01$ is not a DEC escape or a general NEC rigidity theorem. The type-III signed cubic forces a vanishing linear coefficient before testing the fourth-order dust. No point jet is an existence theorem.
- [22](https://arxiv.org/pdf/gr-qc/9503020) (24)–(25) uses horizons. [23](https://arxiv.org/pdf/1707.09058) (1.1), Definition 1.3, Theorem 1.6(i) and proof at (4.7): check the weighted length actually used in the proof even if not restated for finite five. [24](https://arxiv.org/pdf/math/9909158) Theorem 4.1 requires ordinary null completeness, geometric convergence and a line. [30](https://arxiv.org/pdf/2510.26675v1) (1.1), (2.8), Theorem 3.1(i), Lemma 3.4(i), (3.8)–(3.11): **excess** one, ordinary generator completeness, modified expansion rather than the rescaled variable in the finite positive case; reciprocal sign changes with backward distance. I rely on the direct inequality in §5, not silently correcting a source to extend its theorem.
- [31](https://arxiv.org/pdf/2004.02080v2) (2.12)–(2.15) already gives the static open solution at curvature index $-1$, pressure ratio one, radius squared $|\beta|/2$ and density $6/|\beta|$. [32](https://arxiv.org/pdf/2404.01355v3) (6)–(7), (25) at zero dark radiation gives coupling 2 at unit radius, not a reliance on (28). [34](https://arxiv.org/pdf/2605.18965v2) Proposition 2, (3.8) and Appendix C proof of Proposition 2: positive periodic flat/open scale, nonconstant there, with divergent negative geometric average. This is not the exterior finite-term proposition. Exact stiff-cycle priority, journal versions, corrections and stability remain unchecked.

**Unavailable:** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) and [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded metadata, not equations. I do not approve a priority, sign or branch comparison on that basis. Neither the early literature nor these six constructions demonstrate a warp metric or signaling application.

## Addendum — R24v7E1, stationary crest at v7:926

**Correction required; minor revision / HOLD unchanged.** I separately hashed the [new A02e.9a–b section](../../logs/20261230T210003Z.md#the-stationary-crest-of-the-two-null-example), including its leading newline, SHA-256 `53e1b7c94b2eeee4c1495b5ccd69d9f532e6e5d5e549f4e4206a3575f217d698`. It is outside the initial prefix. The parenthetical “a nonzero linear term remains” is false at the active crest. The simplest repair is to use **fixed $0<s<1$ before the boost**, as in [R11:909–916](small-curvature.md#L909-L916). The global countertest needs no crest claim. I also support the stronger crest result under the following guards.

Use [R11:801–814](small-curvature.md#L801-L814) on the natural continuation, not the original pulse, a frozen divided stress or the restricted chart. Write $a_*^{\rm n}=\alpha/|\alpha|$, $b_*^{\rm n}=\beta/|\alpha|$ (denoted $a,b$ just in this addendum), not dimensional coefficients. Use unboosted null coordinates $s,u_{\rm n}$ and $x=0$; a subscript $u$ below differentiates in $u_{\rm n}$ **at fixed $s$**. The reciprocal boost changes neither signs nor integrability. At $s=0$ the frozen scale is one, so $t=\varepsilon f_{\rm bump}(0)=\varepsilon/e=t_J$, not $\varepsilon$. Set $p_b=w_u$, $d=w_{uu}$, $l=w_{xx}$, $B_b=l-2w_{su}-2w_sp_b$. Parity kills the transverse mixed rows. I get $\mathrm{Ric}^2_{ii}=-2e^{-2w}\mathrm{Ric}_{su}\mathrm{Ric}_{ii}$ for $i=s,u$. Substitution into §3, with $R=-6e^{-2w}B_b$, leaves in $e^{2w}D_{ii}/2$ the decaying Einstein term and
$$
 -a(B_{b,ii}-6w_iB_{b,i}+6w_i^2B_b)+2b(B_b+2w_{su})(w_i^2-w_{ii}).
$$
Off crest $d_s=-2C_u\varepsilon^2 f_{\rm bump}f'_{\rm bump}$ gives fifth coefficient $2(3a-b)d_sd^3$ and resonant slope $-6ad_sd$; **both vanish at zero**.

At the crest $d=-C_ut^2$, $d_{ss}=-4d$, $E=w_{su}=2ad_{ss}=-8ad$, $J_c=[u_{\rm n}^2]w_{ss}=-2d$. Evenness gives $d_{sss}=0$. The leading terms of $B_b,B_{b,s}$ are $-2dE u_{\rm n}^2,-2dJ_c u_{\rm n}^3$, while $B_{b,ss}$ is at most quadratic. Thus the two quartics ($uu,ss$) are $4(3a-b)Ed^3$ and $4(3a-b)dE(E^2-J_c)$. For $b\ne3a$ their ratio has negative sign when $0<C_ut^2<1/32$ since $E^2-J_c=2d(1+32d)$. At $b=4a$ it is **$ss$**, not $uu$, that fails on both tails. At $b=3a$ expanding the $uu$ expression leaves $a[4dE+6(p_b l_u-dl)]$; $p_b=du_{\rm n}-K_Jt/2$, $l=aK_Jtu_{\rm n}/2-C_xt^2$ cancel the slope exactly. The constant is $-3K_J^2t^2/2-(32C_u^2+6aC_uC_x)t^4$, $K_J=-5a/3$.

The smallness qualification matters for $a=-1$. In [R11:857–882](small-curvature.md#L857-L882) let $B_{\rm jet}=1+B_{J,1}+B_{J,2}$. The quadratic $uu,xx$ jet entries at the crest imply $B_{\rm jet}\ge\max(1,C_u,C_x)$ with the **final** $C_x$. The sufficient recipe gives $t\le\tau_J\rho_J^3/(4M_*)\le1/(256B_{\rm jet}^3)$. Thus $C_ut^2<1/32$ and even the adverse $6C_uC_xt^2\le6/256^2<3K_J^2/2$ at resonance. No large-amplitude inference or adoption of the journal's illustrative parameters. Gaussian decay makes both affine costs finite, and $-2dE\ne0$ forces divergent scalar magnitude there. Consequently the residual fails all four tests globally on this continuation only; the cut signs, separate scalar-zero test at $u_{\rm n}=0$, and archive targets are unaffected. No classification of other extensions.

## 10. Documentary checks, remaining gates and decision

**R1, S12b — partial only.** I compared static bytes against the [public recursive tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1) for all ten A.1 directories (95 blobs, 75 listed SHA-256 payloads), including Challenge, Main, imported bag lemmas, toolchains, manifests, comparator configurations and receipts. In A.1 order the Challenge/Main declaration lines are 271/4509, 271/4435, 269/3918, 273/4446, 270/2451, 272/2078, 278/64, 63/1545, 36/215, 25/306. The seven charts share the opening 221 lines. [Common definitions](../proofs/anec-wgh-full/Challenge.lean#L19-L260) 19–64, 104–134, 158–221, 226–260 specify the geometric law, smooth conserved tensors, affine line and timelike exclusion, integrable total, residual NEC, conformal pullback without global surjectivity and real eigenpairs. Cauchy endpoint conditions are not all-null completeness. [Bag](../proofs/anec-wedge-bag/Challenge.lean#L225-L279) tests WEC on causal vectors and `A_complete`, not a proof of the extra GH result or every explicit cap. The embedded BagK1 matches the standalone solution. [Lorentz](../proofs/anec-small-lorentz/Challenge.lean#L36) has five derivative laws and only three explicit nonvacuity checks, not the geometric bridge. The plane helper is not an FRW theorem. No formal target here checks the journal, renormalization, state or split.

Lean v4.35.0, Mathlib resolved `56a005855ea17e0b0958f73ec801ae140b0a1679`; manifest input tag v4.35.0 versus full commit request is the [documented warning](../proofs.md). Other resolved pins:

- plausible `dfa4f38190d07c37e315953e08b90fe2d95b3c24`
- LeanSearchClient `d6b4c7be5be75ec4917c873ac50c756dc1436372`
- importGraph `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`
- proofwidgets `df72b022e558978a1c50264cfc4d7fec86fa8e04`
- aesop `4a174c490d8707121c4a9290800489f105d85e07`
- Qq `dce0ad79c486cb1fb504af04f953c3466b0c6db8`
- batteries `66e469188fe07963e5cf666c7d4433f45b8131c5`
- Cli `c24fe6078c630e89b489bffe59b3e20ac30d12c8`

Comparator: Challenge/Main, one named theorem per project, nanoda enabled, permitted Classical.choice, Quot.sound, propext. Twenty recorded exit-zero acceptances, plain/paranoid with two/six kernel records, in receipt order 88, 95, 139, 140, 144, 145, 164, 166, 170, 171, 174, 175, 176, 184, 185, 186, 188, 190, 374, 376. This is not ordered proof development. The [first backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) had the kernel but not the full bag, present in the [later tree](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag). Earlier internal-only inputs are not replayable there.

I recovered public [v1](https://github.com/benbromhead/alcubierre_metric/blob/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/non-frw-anec-counterexamples.md) SHA-256 `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4` and [v3](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/non-frw-anec-counterexamples.md) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` and the read-only original v6 `27b568b424d14708008a7add9dfd10c979bb311f8de6525554726021dec29160`. The intervening v2, v4 and v5 bindings in A.2 and reports 1/2, 5/6, 7/8 are documentary, not my independent recovery of each public intermediate. No build, proof job, comparator rerun, signed provenance, historical cache or checker-binary authentication. Require a clean independent pinned replay, including actual resolved dependency and checker contents, before claiming replay.

**R6–9, S01/S10–12.** In this Track B scope retain the abstract's explicit regimes, numbered references, equation sequence (1)–(30), common template and separation of analytical from archived results. No production rendering check, cross-paper release or clearance of unrelated requests. The synthesis is not a substitute for reproducible per-family tensor reductions, uniform switch and exceptional-tail checks, accessible primary pages, and reconciliation of any same-digest disagreement. In particular the numerical checks here do not verify the entire stress table. Require both independent roles on revised bytes, renewed checks for changed evidence, and an **independent human specialist in quantum field theory on curved spacetime before submission**, including state, finite renormalization, control of scales and the physical residual source. **Agent verdict: minor revision; HOLD.**
