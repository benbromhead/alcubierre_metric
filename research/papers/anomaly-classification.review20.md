# R10 · A01 v11 · Independent physics review 20

<!-- review: physics 77d8535576ff3e5aafd09ef9f05cd8d51670ff79384185f813cb35992300e558 -->

## Abstract and verdict

**Retain the coefficient theorem as a local chart-law result; hold external submission.** I hashed the [125,965-byte manuscript](anomaly-classification.md) to the digest above. The classification tests the Einstein total, not a separately identified quantum stress. At the two positive-constant saturations the curvature and relative derivative costs are **7.44, 2.48** (round vector formula) and **2.791, 3.070** (flat scalar prescription). Neither passes both subunit cuts. The scalar calculation fixes a ground-state contribution; the vector calculation specifies a necessary density. I independently get the required vector regular part **$-436C^2/1369$** by a directed time split at the bounce, not by conservation. This separate check does not identify a physical stress on all splices, control the branch or certify semiclassical ANEC violation.

ChartPhysicsXI, GPT-6.3 Astra, independent agent assessment, not human peer review. Bracket numbers identify the [draft editions](anomaly-classification.md#references); bare equation numbers are v11. I used the [six-draft requests](../../logs/002-six-draft-review.md), [ledger](../../logs/003-review-requests.md), [v10 decisions](../../logs/20261231T230003Z.md#coefficient-plane-review), [17](anomaly-classification.review17.md) and [18](anomaly-classification.review18.md) as objections, not clearances. Sections 2–3 below evaluate **journal evidence outside the manuscript**.

| Symbol | Meaning here |
|---|---|
| $G,S,T^Q,Q_1,Q_3,S_{\rm res},S_{\rm tr}$ | Einstein tensor, candidate total, prescribed model, its two pieces (1), $S-T^Q$, $S-Q_1$; $G=S$ only on shell |
| $r,w,\varepsilon,j,H,u,X,Y,F$ | proper base coordinate, warp, sign and index (4), $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; primes on profiles denote proper-base derivatives |
| $\alpha,\beta,A,B,D_\star,\Pi,N$ | coefficients, their respective products with $\varepsilon$, maximum absolute coefficient, residual base and crossing-null entries |
| $f_R,J,\mathcal C_R,\mathcal C_Y,\mathcal I$ | $1-2AF,f_R-2BX$, the two costs in §6.1 and total integral (13) |
| $h,p,a_\star,b_\star,d_\star,\nu,\xi$ | flat end rate, transition/end rate ratio, $Ah^2,Bh^2,D_\star h^2$, transition rate, $\tanh^2(\nu r)$ |
| $C,K,x_c,q_c,\Lambda$ | curved squared rate, inverse central radius squared, $K/C,(B+5A)/(B-A)$, cosmological constant |
| $\ell_P,\kappa,d_0,\eta,N_s,N_D,N_v,n_E$ | $\sqrt{G_N},8\pi G_N,G_N/(360\pi)$, full matter action shift, real scalar, Dirac and vector counts, $N_s+11N_D+62N_v$ |
| $Z,D,V_{ab},v,Q_{ab},\rho_{\rm curl}$ | $X+Y,3X+Y$, vector and auxiliary coincidences (72d),(74c) of [37], geometric addition and regular strength density in $8\pi^2$ physical units |
| $s,m,t_1,t_0,\chi,P,\sigma$ | positive time difference, midpoint, later and earlier cosmic times, reference spatial distance, parallel transport, world function |
| $a,W,I_b,l,U_0,A_2,B_4,D_2$ | unit-waist warp, endpoint product, integral of $a^{-b}$, normalized inverse Jacobi ratio, axial van Vleck square root, two spatial world-function coefficients and twice the relative quadratic coefficient of the square root |
| $V_s,V_t,V_m,L,\mathcal L$ | spatial, temporal, mixed vector log entries (frames), axial pole factor and auxiliary Hessian coefficient in §3 below |
| $W_s,B^{\rm H}_{tt},v_1,\ell_{\rm J},\ell_{\rm W}$ | scalar regular coincidence, same-slot Hessian, conformal scalar correction, Jacobi and kernel lengths of §6.5 |

## 1. R10v11P1 · Necessary vector condition passes; physical identification open

**R10v5P2/P2a, v6P2, v8M3/P1/P3, v9E2/P3.** I opened [37 v3, pp. 5–10, (35), (39), (43), (54), (59), (65), (68), (71)–(74), (80)–(81), (84)–(88)](https://arxiv.org/pdf/1512.06326v3#page=8) and [pp. 12–16, (103a), (104a), (111a), (114a), (120), (123)–(130), (133)](https://arxiv.org/pdf/1512.06326v3#page=13), including visual comparison of (114a) and (129). PDF SHA-256 b86f77dae14563e49c330a70897026ba53be4d0448d79c63931e023d5ab250b4. Use the half-anticommutator, $-+++$, not twice that kernel; vector operator $\Box-\mathrm{Ric}$ at zero mass. Their separated (126a) uses a Ward substitution, is not unique as a split of the massive theory, and (123) still carries the scalar. In (129) minus the classical regular strength (114a) the state terms cancel, giving exactly
$$
Q_{ab}=-4V_{ab}+g_{ab}(3\operatorname{tr}V/2-v).
$$
This is not a correction to add to (129) again. The auxiliary scalar is minimal; replacing it by the conformal scalar changes both finite parts and trace. At fixed log length, zero optional (133), the trace is $2\operatorname{tr}V-4v=[62(\mathrm{Ric}^2-R^2/3)-18\Box R]/360$. Thus **not** the $+12$ law.

**Rough wave sign.** $R_{tt}=-3Z$ and $R_{ij}=Dg_{ij}$. In $\nabla_i R_{jt}$ the two connection terms give $(3Z-D)Hg_{ij}=2HYg_{ij}$. In the spatial trace of $\nabla_i\nabla_j R_{tt}$ the derivative index gives $+9HZ'$; the two time indices each give $-6H^2Y$. The time part adds $+3Z''$. Also $R_{tcde}R_t{}^{cde}=-6Z^2$. Substitution in (72d) gives
$$
 V_{tt}=-v-\{3Z''+9HZ'-12H^2Y-3RZ\}/24-Z^2,
\quad Q_{tt}=\frac{7F''-19HF'}{40}+\frac{31XZ}{60}+\frac{Y^2}{4}.
$$
Subtracting this from the unshifted no-radiation target gives $-7(F''-HF')/40-13XY/60-Y^2/10$. Neither summand is asserted to be a conserved stress. The static value alone would miss the $F''$ term. Even on the actual waist, the sign of the **regular part** is not the sign of the unshifted density: in units $C^2$ I find $-0.318481+0.513745=+0.195264$. Adding the $+12$ conversion $-(1-x_c^2)/4$ gives $-0.023874$, consistent with $5(3x_c-57/50)/18$ per vector. This is a necessary directional consistency check, not an inference from the trace.

**Transport.** [32, pp. 3–4 (2.1)–(2.4), 11–12 Defs. 3.8–9 and Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) gives the weight $-2$ map for factor $1/w$. Both cohomologies vanish on the full strip. Co-closed one-form tests gain $w^2$, two-form tests none. Use [27, pp. 3,6–8 (6)–(7), (22)–(24), (29)–(31), M1–4, (36), (38), remark d](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) on both sides with flipped signature, negative de Rham wave, $-i$ times past minus future acting on test two. Do not import ordering by name from [32]. For each support direction the strength difference has zero data and solves the homogeneous wave equation; the remaining potential difference is exact. This checks the physical CCR, not a conformally invariant gauge. Rotation invariance follows from constant weight **within each eigenspace**. [27, pp. 9,12 (67)–(69), 22–23 Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1#page=22) applies with compact sphere and trivial first homology to the two common Cauchy collars using representing potential bisolutions; a strength wavefront bound alone would not suffice.

**Auxiliary issue.** [35, pp. 5–6, 24–25 Appendix B](https://arxiv.org/pdf/1307.1632v6#page=24) has real tests, B.1 infinite volume. The final scalar Hilbert pairing with (iii) gives $2iG^0$ versus the list's $-iG^0$ with those slots. The v11 warning is justified; a transpose cannot fix the factor two. On compact slices the step derivative is compact, $d\delta d\chi_{\rm step}=P_1d\chi_{\rm step}$. Either mixed sign forces a zero scalar diagonal. The supported solutions differ by one, so the off-diagonal modulus against a unit-integral test is at least $1/2$. Complex positive type fails, whereas a real diagonal test misses the imaginary part. This is not a physical Maxwell obstruction; compare [36, pp. 18–20 (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=20), positivity on the adjoint kernel.

**What to require before strengthening §6.5.** Derive one local isometry-covariant conserved Lorentzian observable for co-closed physical data, with fixed lower-order terms, trace on every time splice, common finite subtraction, normalized regular limit in both slots independent of direction, and the classical law for smooth physical differences. A gauge-fixed derivation needs Ward and ghost cancellation for its actual representative. The geometrical identity (84) is not those state identities. Isotropy and conservation only then propagate zero $w^4\Delta\rho$ from a normalized cylinder or Lorentz-invariant de Sitter collar. [Closed comparison §4.2 (8a)](closed-frw-rigidity.md#42-state-and-coefficient-restrictions) assigns the reference term rather than deriving it. [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) extends the net given representation and invariant vector, not the absolute stress. Hold R8.

## 2. R10v11P2 · Static mixed transport, separate evidence

I hashed only [A01m.14e–f](../../logs/20270101T140003Z.md#mixed-transport-on-the-static-cylinder) bytes 1–3537 for this test: eba01868545115226f268fbaf2738142c7dcf6269c19fabefed7fb73c3df4a16. **R10v11E1–2 supported in their directed scope.** In unit spatial curvature set $d_s=\chi/\sin\chi$. For a transverse tangent $e$, the sphere transport derivative in parallel frames is a skew generator on the radial and $e$ plane of magnitude $\tan(\chi/2)$. Summing its squares gives $-\tan^2(\chi/2)(I+n\otimes n)$: the radial direction is counted twice. The radial derivative is zero; $\Delta d_s=d_s$. In (39b) this gives the spatial right side $I+\tan^2(\chi/2)(I+n\otimes n)$ for twice the radial derivative of $\chi V_0^A/d_s$. Integrating $\tan^2(\chi/2)$ gives $2\tan(\chi/2)-\chi$. Thus the transverse and longitudinal values are $1/(1+\cos\chi)$ and $2/(1+\cos\chi)-d_s/2$; the lowered time entry is $d_s/2$. Joint scaling of both separations gives the regular solution, with no independent time constant.

In independent normal coordinates $y,z$ at the common pole, the spatial coordinate inner product has mixed term $y_kz_l$ and the chord subtraction contributes $(y_l-z_l)(y_k-z_k)/2$ to the lowered transport through mixed degree. Hence the mixed derivative is $(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})/2$, diagonal zero, crossed $-1/2$. In these frames the spatial log block before restoring transport starts $I/2+\chi^2 I/8+(y-z)\otimes(y-z)/24$. The magnetic diagonal and crossed mixed coefficients including $\sigma V_1^A$ are both $-1/4-1/24$. Here $v=1/8,V_{tt}=-1/8,V_{ii}=1/24$ in orthonormal components. The electric log coefficient cancels as $1/24-1/6+1/8=0$. Each pole gives $8/s^4-2/(3s^2)$, differentiated logs add $2/s^2$ each with constants $1/4,-1/12$. Thus the total subtracted constant is $3(1/4-1/12)/2=1/4$, cancelling $Q_{tt}$, not eliminating vacuum energy. The physical constant before subtraction is $11/30$; the regular strength portion is $7/60$.

## 3. R10v11P3 · Nonstatic waist: a second way to compute the finite part

I obtained the waist result before reading the additional [A01m.15–15c, R10v11E3](../../logs/20270101T140003Z.md#a-nonstatic-check-of-the-maxwell-target), bytes 13742–21240, SHA-256 25097721547cd2375e256108a57c3ae451797328536ab17378bfd80db9f674fa. I then compared that excerpt, including the Ward and volume steps. **No discrepancy found on this path.** My independent route uses the mixed determinant and the tensor Taylor series, not the quoted boost-average recursion. This is not a v11 result or a proof of physical renormalization.

Normalize the fixed spatial reference to curvature $K$ and take $a(t)=\cosh(\sqrt C t)$, $t_{1,0}=m\pm s/2$, $W=a(t_1)a(t_0)$, $I_b=\int_{t_0}^{t_1}a^{-b}dt$. Thus $l=\sqrt C s/\sinh(\sqrt C s)$, $U_0=l^{3/2}$. Retain the midpoint until after differentiating. Inverting the momentum integral, or using the world function eikonal equation with $\partial_\chi\sigma$ equal to affine momentum, gives
$$
\sigma=-s^2/2+A_2\chi^2/2+B_4\chi^4/4+O(\chi^6),\quad A_2=s/I_2=Wl,\quad B_4=(sI_4-I_2^2)/(2I_2^4).
$$
Indeed for momentum $b_p$ per unit proper time, $\chi=b_p I_2-b_p^3 I_4/2+O(b_p^5)$ and the proper duration is $s-b_p^2 I_2/2+O(b_p^4)$, whose product with $b_p$ gives the derivative. Using [31, (24)](https://arxiv.org/pdf/gr-qc/0512118v2#page=5), the two transverse mixed spatial singular values are $A_2+(B_4+KA_2/6)\chi^2$ to this order, radial $A_2+3B_4\chi^2$. The temporal Schur complement of the mixed Hessian gives
$$
\Delta^{1/2}=U_0(1+D_2\chi^2/2+O(\chi^4)),\quad
D_2=\tfrac12\partial_1\partial_0 A_2-\frac{(\partial_1 A_2)(\partial_0 A_2)}{A_2}+5B_4/A_2+K/3.
$$
The minus matters: at zero midpoint the two first derivatives are opposite. There $B_4/A_2=C^2s^2/360+O(s^4)$ and $D_2=C/6+K/3+C^2s^2/120+O(s^4)$. This agrees with twice the excerpt's $J_2$ in its units. In its volume derivation the input tangent measure contains $1/\gamma_0$ while the determinant from varying the final time gives $1/\gamma_1$; neither may be dropped.

Let $L=-2U_0/s^2$. For the boost coefficient $(a_1^{-1}-a_0^{-1})/I_2$, where $a_i=a(t_i)$, its value is zero at symmetry but its midpoint derivative is $-C/\cosh(\sqrt C s/2)$. The two mixed potential terms therefore sum to $-CL$. This sign also follows from opposite signs of the lowered time-space entries **and** opposite end derivatives of the displacement. The temporal double derivative gives $CL/2-\partial_s^2(WL)$. With the spatial derivatives of §2, the pole sum for one electric and complementary magnetic component is
$$
 W^{-1}\{-\partial_s^2(WL)-CL/2+L(K-D_2-2A_2/s^2)\}.
$$
Its coefficients at orders $-4,-2,0$ are $16,-(10C+4K)/3,11C^2/45+2CK/3$. Setting the boost to zero prematurely fails already at order $-2$.

**Independent log check.** In [37 (71a)–(74c)](https://arxiv.org/pdf/1512.06326v3#page=8) expand about the later endpoint, using orthonormal frames. At the waist $X=K,Y=C-K,D=C+2K,F''=2CY$. Write
$$
\begin{aligned}
\mathcal L&=-6F''/40+FC/4-C^2/10+CD/60+C^2/30,\\
v^A_{0(tt)tt}&=C^2-\mathcal L,\qquad
v^A_{0(ii)tt}=4CY/6-CD/4-C^2/12+\mathcal L.
\end{aligned}
$$
Here $\mathcal L$ is (74b) at $tt$, not (74c); there is no sum on $i$. The spatial and temporal **full** log entries $V_s,V_t$ have constants $K/2,(K-2C)/2$ respectively. In each, the quadratic coefficient is $-CY/8+(v^A_{0(aa)tt}-V_{aa})/2$: the shift to the midpoint changes the coincidence and linear terms. Thus the quadratic coefficients, including that of the minimal scalar, are
$$
 -\frac{C^2+6CK+K^2}{48},\qquad \frac{(3C-K)^2}{16},\qquad F''/16+(\mathcal L-v)/2=\frac{C^2-K^2}{16}.
$$
For the mixed entry $V_m$ (spatial first index, temporal second), take the linear term in the spatial separation component directed from earlier to later. At symmetry the total boost is zero and the spatial component of $\sigma^{;a}$ is $A_2\chi/a_1$. In the coefficient of $s\chi$ the first derivatives in (71a) give $-CY/4-F''/24$ since $\nabla_i R_{it}=2HY$ and $v^A_{0[it]i}=F'/12$. The mixed quadratic terms give $CY/6-CK/12+F''/24$: $R_{it;(it)}=CY$, $R_{ipq(t}R_t{}^{pq}{}_{i)}=-CK$, and differentiating the antisymmetric term restores $F''/24$. The sum is $-C^2/12$. Exchange and time reflection give the same mixed slope in the other order. This agrees with [37 (84)](https://arxiv.org/pdf/1512.06326v3#page=10): two thirds of the sum of the temporal and scalar quadratic coefficients plus $C(K-2C)/4$ is $-C^2/12$. No positivity assumption on a ghost was used.

The undifferentiated log multiplies the double curl of the tail. On a causally convex conformal normal patch use compact two-form tests: the supported potential sourced by the codifferential has vanishing divergence by uniqueness. Its curl solves Maxwell with the same two-form source after conformal transport because both codifferentials on two-forms acquire the same factor. The flat supported strength has only cone support. In the timelike interior of [37 (54)](https://arxiv.org/pdf/1512.06326v3#page=7) this kills the double curl of the smooth tail, not the potential tail. For the differentiated log terms I obtain $4K-2C$ at order $-2$ and, at order zero,
$$
 2([s^2]V_t-[s^2]V_s)-4CK/3-C(K-2C)/6-C^2/3
 =7C^2/6-2CK+K^2/6.
$$
The last term on the left is four times the mixed slope.

**Physical input and limit.** [27, pp. 19–22 (116)–(122), (126), (135), (139)](https://arxiv.org/pdf/gr-qc/0303106v1#page=20) gives two transverse towers of multiplicity $n^2-1$, $n\ge2$, no Proca scalar. Positive damping gives $4\sum n(n^2-1)z^n=24z^2/(1-z)^4$ in the stated units. Taking the symmetric part off coincidence and transporting each strength yields $24/[\sqrt W\,2\sin(\sqrt K I_1/2)/\sqrt K]^4$, using the continuous flat limit. In the bracket divided by $s\sqrt W$ the quartic coefficient is $(C^2+2CK)/384+K^2/1920$, by integrating sech then expanding the sine. This also confirms $1/240$, not $1/40$, on the second derivative of the shifted ODE coefficient in .15c. The physical constant is $5C^2/3-5CK/3+11K^2/30$. Removing **$3/2$ times** the two preceding component sums cancels both poles and leaves
$$
\rho_{\rm curl}=-9C^2/20+CK/3+7K^2/60.
$$
It vanishes at $K=C$ and gives the required negative value at $K/C=13/37$. It tests neither arbitrary jets away from the waist nor splitting directions transverse to this geodesic. In particular, the agreement of a family of symmetric splits is not the missing conservation theorem.

## 4. R10v11P4 · Ordered scalar and absolute density

**R10v10P2–3 met, v5P2b, v6P3, v7P1, v8P2, v9P2.** [30, pp. 2,4–7 (6), (11)–(12), (20)–(24), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) gives the round ground kernel with positive damping, frequencies starting at one and no zero mode. [24, pp. 3–4 Definitions 1.1–2 and CLoc, pp. 6–9 Lemmas 2.1–4, p. 11 CCR](https://arxiv.org/pdf/0806.0803v2#page=7) applies to the oriented, causally convex full spatial strips. Each field slot gains $w^{-1}$ and each test $w^3$ with metric volume. For $-\Box+R/6$, positive delta, operator acting on test two, future minus past gives $\sin(\omega\Delta\theta)/\omega$ per positive frequency. The ordered kernel minus its transpose is **$-i$** times this, first-time derivative $-i$ at equality. The zero spatial momentum in the noncompact flat integral is a measure-zero endpoint, not a discrete oscillator. Clock reversal requires transposition. Naming the inverses as in [24] or [34, pp. 3–4 after (2)](https://arxiv.org/pdf/2112.15050v2#page=4) does not identify their signs. No reversal of the time-ordered pole follows.

I inspected [31 v2, pp. 3–6 (2)–(9), (21)–(25), (28), (37b), pp. 8–12 (56)–(57), (60)–(64), (68), (70)–(71), (75)–(76), (83), (101)–(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=9) and [pp. 17–18 (136)–(144)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17), SHA-256 676f41aac1dcff7f622ac147936e58e5e2ff60939a9688043d1657b92db29977. Rendered (6),(136a) show raised denominator indices, (70) a plus. Use expanded operators: $-iG^F$ with pole $1/(8\pi^2\sigma)$ and $+2g_{ab}v_1$ before eliminating the same-slot trace $RW_s/6-6v_1$. Mixed coincidence is half the diagonal Hessian minus the same-slot one, giving the **minus** $g_{ab}v_1$ in (71), trace $2v_1$. In (109) the conformal box coefficient is $+1/720$. At zero mass and conformal coupling the scale term (143) vanishes using Euler and zero-Weyl variations; a finite full $R^2$ action gives the coefficient $2\eta$ of expanded (136b). Do not conflate [29 v2, pp. 5–6 (6)–(7), pp. 8–9 Thm 2.1, pp. 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25) with this normalization: literal four-dimensional full squared separation and unit leading coefficient yield $-1/(2\pi^2)$ rather than $+1/(4\pi^2)$ multiplying inverse squared separation. No finite tensor repairs a pole difference. Journal editions unchecked.

The common transverse Jacobi solution $ww_+\int w^{-2}dt$ has initial slope one and potential $Z$; the sine or straight conformal separation times $\sqrt{ww_+}$ has potential $(X+2Y)/4$ because the derivative of the prefactor cancels the mixed term. The transverse exponential determinant gives the exponent $3/2$ versus the kernel's $2$. For a fixed initial endpoint the quartic coefficient of either length divided by the split is the second derivative of its potential divided by **40** plus its square divided by 120. The regular quotient is smooth on this axis, so the combined log cannot have a nonzero coefficient through second order given a twice differentiable Hadamard remainder. This is not $v_1=0$. Expanding gives
$$
W_s=-F/6,\quad 120B^{\rm H}_{tt}=-6F''+17X^2+30XY+11Y^2,\quad
8\pi^2\rho_{\rm phys}=(6HF'-3FY+3X^2)/360.
$$
This is the **model**, not the residual density. Isotropy and the trace fix pressure through rest. The flat time-only splice independently fixes zero traceless radiation difference by constancy of $w^4\Delta\rho$; the static sphere already includes $6d_0/w^4$. Neither computation constructs a state on a cut wall.

**R10v8E1, v9P1/E3/E4.** [34, pp. 3–6 (1)–(3), (8)–(10), pp. 8–10 (19)–(23), Thm 1(i)–(iii) and proof](https://arxiv.org/pdf/2112.15050v2#page=9) uses opposite box, same metric signature, one conformal massless scalar with zero moments. The constraint bracket divided by $w^2$ is $(2HF'-YF)/2$, so $\alpha=k_1/k_4=d_0+2\kappa(3c_3+c_4)$, $\beta=k_3/(2k_4)=d_0$, $\eta=-(3c_3+c_4)/6$. At rest the constraint is $-k_1(w'')^2/2=0$. For positive initial scale and $k_1\ne0$, unrestricted third derivative gives either quadratic tangency of $H$ or staticity by uniqueness. Impose the constraint initially, switch with finite times and vacuum data before the switch (p. 10's conflicting time labels). Not an existence estimate on the whole axis, not a multiplet or added-source theorem. The flat saturation instead requires $3\alpha H'(0)^2=\Lambda>0$ and negative vacuum density there. Finite centered products on one geometry have diagonal two-point matrix and additive means **with** a common prescription and no further common shift. This resolves the textual inference, not fluctuations.

## 5. R10v11P5 · Schemes, scales and source assignments

**R2, S01a/.1/.6, S10b/.6, R10-P1.** In $\hbar=c_{\rm light}=1$ units [12, p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives trace coefficients $d,-a$; matching $\kappa(d,2a)$ gives
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-12\kappa\eta,0),\quad v_{\rm vec}=12\text{ or }-18.
$$
Dimensional versus zeta/point splitting **as quoted**; no nonempty list gives $\beta\le0$. Varying the full matter action addition gives $-H^{(1)}$ per inverse metric and volume, hence $+2\eta H^{(1)}$ physically; compare [10, pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) negative Weyl derivative and [21, p. 13 (2.9)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13) half action. Compensating the downward vector switch **decreases** $\eta$ by $N_v/(1152\pi^2)$. From $-18$ to the $+12$ source the physical addition per vector is $-H^{(1)}/(576\pi^2)$. A changed split is not a new state.

[33, pp. 3,5 (7), (13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) gives Euclidean radius times energy $3(31/180+v_{\rm vec}/360)/4=37/240,11/120$, i.e. $222,132$ in absorbed $d_0/w^4$. [26, pp. 5,8 (2)–(4), (14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) has opposite signature and matches 132 numerically. Keeping 222 under the downward switch creates spurious $+90$.

[5, pp. 9–10 (2.13),(3.1), pp. 14–16 (4.1)–(4.6) and following text](https://arxiv.org/pdf/2308.11040v1#page=14) lists spin one despite the scalar opening; opposite third tensor with compensating sign. With no added radiation, $(x_c,\alpha C,\beta C)=(13/37,3/25,31/50)$ annihilates (19) and $\Pi=57C/50$ matches both density and trace. Only the ends approach the upper constant-rate root rejected there at fixed $\Lambda$. The scalar choice uses the lower root but still $h^2=b_0/\beta$. Neither has a regular fixed-shape classical limit. Multiply both costs below by $G_N/D_\star$ for bare Planck tests. Both below one requires at least **136 vectors** or **3472 real scalars**, respectively, not evidence of effective control. At tuned $\alpha=0$ in (20) require $n_E>6480\pi$; for homogeneous flat unshifted scalars require $N_s>30720\pi$.

| Family | $(\mathcal C_R,\mathcal C_Y)$ | $(\inf f_R,\inf J)$ or signs |
|---|---|---|
| Flat powers | $6d_\star\max(2,p),4d_\star p^2$ | $1-2\max(a_\star p,2a_\star),1-2\max(a_\star p,2a_\star+b_\star)$ |
| Curved coshes | $12D_\star C,4D_\star C$ | $1-2\max(A(C+K),2AC),1-2\max(A(C+K)+BK,(2A+B)C)$ |
| (17) | $>3,>4$ | first negative if $A>0$, above one otherwise; second negative |
| (20) | $q_c+7+10/q_c$, one third as much | $1-2\max(3AK,4AK),-(q_c^2+q_c+2)/(2q_c)$ |
| (20) at $A=0$ | $18,6$ | $1,-2$; amplitude range $[27/2,18)$ |
| Homogeneous flat / curved | $(48,256/3)D_\star/\lvert\alpha\rvert$ / $(96,32)$ | $-15,\min(-15,-11-6B/A)$ / $1-8\max(3A/B,4A/B),-15-32A/B$ |
| Slow flat controls | $24,8/25$ or $12/p,4p$ | $-7,-11$ or $1-4/p,1-6/p$ |
| Flat equal $p_\star$ / curved equality | $12b_\star,4p_\star^2b_\star$ / $12BC,4BC$ | $1-4b_\star,1-6b_\star$ / $2x_c/(1+x_c),-6AC$ |
| Two-NEC cost equality after (21) | $3,4$ | $0,-2b_\star$ |
| Round formula / flat scalar saturation | $7.44,2.48$ / $2.79091846,3.06969385$ | $.52,-.72$ / $.06969385,-.39545923$ |

**R10v4M1, v5M1, v7M2/E1, v8M2, v9M2/M2.1.** These are endpoint bounds, rounded where indicated, not sampled extrema. $Y''/Y=2\nu^2(3\xi-1)$; the absolute supremum is $4\nu^2$, not the ratio of suprema $2\nu^2$. At zeros impose the undivided inequality. The first-rate comparison requires a strict sign and whole axis; a cut ramp or sine defeats it. For $3/2<p<3$ the least $d_\star$ needs twice its product with $\min(p(3-p),1+p(2p-3))$ at least one. Both optimized costs decrease then increase across $p_\star=1+\sqrt{2/3}$, forcing both products $b_0=1/[2p_\star(3-p_\star)]$ by the tight tail. Outside, feasible powers cost at least six in amplitude. Strict brackets give only infima. Curved: add $2+x_c$ tails to the centre to obtain $BC\ge(3+x_c)/(4+4x_c)$. Feasibility needs $B>A,B+3A>0$; the rising centre factor reaches the tail before one only if $A>0$. At $A=0$ any warped negative integral needs $Y>0$ somewhere, hence $BX\ge1/2$ and amplitude above six; no general derivative floor. R10v10P1/M1: the separate $K=1/2$ waist has $N=0$, not strict; no such claim in v11. No violating profile here passes both cuts.

**R10v4P2, v5P1, v6P1/E1/E2, v7M1.** The integrated affine Hessian vanishes by $F'/w\to0$. With the negative Ricci weight, the transfer and residual ratios are the means of $f_R,J$. Strict residual requires some negative $J$, not necessarily a crossing. At $p=8/3,a_\star=b_\star=3$ the mean $8/27$ gives $-373/27,-421/27$; at $p_\star$ the mean $p_\star/(3p_\star+1)$ gives opposite transfer signs at $6/25,1/3$, both failing transferred NEC. Deleting $B$ only in the transfer formula gives (21), excludes (19), and forces $p=2,a_\star=1/4$ for either cost equality, with $0\le b_\star\le1/4$ under both signs of the null test. No division through zero coupling. At the two saturations $\langle J\rangle=0$, Euler shares $589/925,(9-\sqrt6)/50$ by the semicircle and flat means. Both pieces average negatively.

At fixed round geometry only equal coefficient increments $\delta$ remove the linear tail, giving radiation $6(C^2-K^2)\delta$ at centre and $\Delta\Lambda=-3C^2\delta$. The pure switch gives bracket shifts $(-522/185,6/5)$, not a retuning. Flat $2/p_\star$ strictly between one and two excludes the analogous radiation. Equal lists of coefficients need not be equal theories. For added unshifted scalars $\delta=N_s d_0$, both costs increase by factor $1+N_s/(62N_v)$ and floors decrease by $4C\delta,6C\delta$; positive remaining constant requires $N_s<38N_v$. [30 (6),(20)–(24),(32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) permits the smooth frequency-one occupation increment $1440d_0(5/169)/w^4$ per field. It cancels exactly the vacuum's $-6d_0(C^2-K^2)(1-\xi)^2$, leaving $-3d_0 C^2g$ by trace. Thus the excited added scalar supplies **zero** null sum, not the required negative one.

## 6. Scope, extensions and matter

**R10b–c, R10-P4.1, v8M1, v9E1.** The base connection gives sectional curvatures $\varepsilon Z,\varepsilon X$, so mixed Ricci entries $3\varepsilon Z,\varepsilon D$, with multiplicities one and three. The mixed scalar-curvature Hessian gives $-6F'',-6HF'$. Substituting in (1), for mixed eigenvalues $l_0,l_f$ the base entry and null coefficient are $-\varepsilon l_0,\varepsilon(l_f-l_0)$. I obtain
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
The one nontrivial divergence is zero since $X'=2HY,F'=4HY+Y'$ imply $\Pi'+3HN=0$ separately in each coefficient. This includes a turn. The flat centre requires $Ap(3-p)>0$ and the tail $B+Ap(2p-3)>0$. Add $A(3-p)(2p+3)$ to the latter to recover $B+9A>0$; (17) sets a dimensionless **rate**, not squared rate, leaving more than half the tail margin. In (20) the endpoints are $q_c,4/q_c$; reverse **both** coefficients and slice curvature statically. Choose the sign of $\beta$ on $\alpha=0$, opposite $\alpha$ on $\beta=-9\alpha\ne0$. The homogeneous alternative includes the seam in its flat part. Zero pair gives the claim by pointwise NEC. Membership alone would admit $S=0,w=\cosh t$ at the origin, but $G_{tt}=3\tanh^2t$. On shell §6.2 excludes an upward crossing of two interior levels with $1-2\beta H^2>0$. Touching a threshold loses an affine end since $w\dot t$ is constant nonzero; once $H'\le0$ any nonzero sign loses one as well.

**R6, S01b/.3/.4, R10-P3, v4P3, v6M2, v9M1/P3.** The positive warp floor and $dr/d\lambda=1/w$ give both affine ends, and the four conformal maps take the chosen curve to straight null subsets. A compact absolutely continuous timelike competitor would integrate to strict Minkowski separation. The weights of (14),(18) are integrable. Observer normalization divides the answer by energy once (the measure gains it). On the patch the static energy is $e^y/w$, so at the centre the curved physical answer is $-\pi(C-K)/(\kappa\sqrt C)$, inverse length cubed.

* Outward rays near the equator leave in finite parameter; a fixed-base fibre ray $t=e^y$ has finite tail $\int^\infty d t/t^2$. Both cuts lose diamonds and admit smooth extensions. Full spherical duration $\pi\sqrt{x_c}<\pi$ and spherical optical distance along the unwrapped wall axis exclude every shortcut below the antipode. Do not wrap time. Constant fibre curvature preserves every local test.
* Conserved fibre speed after reparametrization by $w^{-2}$ and bounded inverse warp bound the base velocity. Finite fibre time on complete fibres and finite base acceleration on compact base intervals give geodesic continuation of all causal types in both flat models and the two extensions. Smooth proper extension would give finite first exit in a convex normal neighbourhood. Complete spatial slices and conformal speed give Cauchy slices in both full cosmologies; only there apply [19, p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) using global hyperbolicity and timelike completeness.
* The complete static domains still lose diamonds. In [25, pp. 4–7 Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=5) the slab and intersection of open hemispheres have the required restricted exponential diffeomorphisms by convexity and unique short arcs. A fixed timelike prefix surplus gives divergent distance at unbounded optical time by the straight or shortest-arc lower bound. At finite time the boundary multiplier diverges; spend half the surplus waiting there at each late interior point. Reverse time. This excludes continuous extensions, not by optical completeness.

**R5, S01d/.2/.5, R10-P2, v6P4.** Codes in order NEC/WEC/DEC/SEC, 1 global pass, 0 failure somewhere, ? undetermined. After NEC the remaining tests use $\Pi,2\Pi-N,3N-2\Pi$ in cosmology or $N-\Pi,N-2\Pi,2\Pi-N$ statically, with each tensor's own entries. Negative crossing at every point suffices even with fibre-tangent saturation.

| Tensor | Cosmological | Static |
|---|---|---|
| General residual / each of $G,T^Q,S_{\rm tr},Q_1,Q_3$ | 1??? / ???? | same |
| Zero tensors; positive dust | 1111 | 1111 |
| $G,T^Q$ separately on admitted $Y>0$ profiles | 0000 | 0000 |
| Residual (17) or homogeneous flat | $1,[b_\star\le1],[b_\star\le1],[b_\star\ge1\land 3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\land N_0\ge\Pi_0],[A<0],[b_\star\le1]$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Homogeneous curved or slow flat residual | 1001 | 1110 |
| Curved or joint cost equality residual | 1110 | 1001 |
| Equal positive $p_\star$, $b_0\le b_\star<1$, residual | 1110 | not this test |
| Transfer (21) / other powers or (19) | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on admitted powers and coshes | 1111 if absent, otherwise 0000 | same |
| $Q_3$ for $B<0,=0,>0$ there | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| Each saturation: residual / $G,T^Q,S_{\rm tr},Q_1,Q_3$ separately | 1110 / 0000 | not this test |

Here subscripts zero denote the centre. The flat base derivative in $\xi$ is $-3h^2/2$ times the affine bracket. For $p>2$ the SEC expression and static density are decreasing or concave, and the $A>0$ cosmological DEC gap starts positive. In (20) the static WEC minimum has sign $(3q_c-4)(q_c-2)$ up to $\sqrt8$, positive at the vertex thereafter; static DEC reduces to $q_c^2-10q_c+8\ge0$. $Q_3$ has entries $3BX^2,-4BXY$; $Q_1$ supplies the flat negative waist or changes null sign on (19). Strict recipes admit a canonical residual scalar with velocity $\sqrt N$ and potential $\varepsilon(\Pi-N/2)$; conservation gives its equation without a zero on the open range. Endpoint displacement is linear to leading order in $e^{-\nu|r|}$, so the extension argument works. Not a fixed potential, stability test or matter origin for $T^Q$.

Static sphere: $G$ 1111; $T^Q,Q_1,Q_3$ 1111 iff their respective coefficients $\alpha+\beta,\alpha,\beta$ are nonnegative, otherwise 0000. For residual or transfer divide $\alpha+\beta$ or $\alpha$ respectively by the squared radius; first three iff this is at most $1/2$, SEC iff nonpositive. Costs $6D_\star/w^2,0$ and couplings $1-2\alpha/w^2,1-2(\alpha+\beta)/w^2$ allow a large sphere but no line beyond the antipode. The added scalar in §5 goes from 0000 in vacuum to 1110 after the increment. Nonnegative radiation alone 1111, negative even plus constant 0000. With nonnegative radiation and a constant on the growing ends the residual has NEC; WEC and DEC hold iff the constant is nonnegative, SEC iff nonpositive. These tests concern full tensors, not separate unrenormalized pieces.

## 7. Precedents and companion

* **R9, S10c/.3/.10, S11b.4**: [1, pp. 2–3 (1), Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity and intends a self-consistent semiclassical solution well below Planck curvature. [2, §I.C p. 6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) smears transversely in perturbation theory. [3, pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$, and a prescribed localized second-order example. None is this residual law. [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) has the bounded-curvature flat case, [7, pp. 4–5 (2.6), Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) complete flat/open slices and independent endpoints. Negative flat total is not the distinction. Title and abstract correctly do not claim propulsion or a controlled violation.
* **R10a, S01c/.7, v4P4**: [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) changes potential and slice sign. [9, pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3) uses the mixed difference opposite to radial null, so the residual first contribution is $-2\alpha(H'''+3HH''+6H'^2)$. The slot in (16) matches $a$ after box subtraction, not the trace's $-2a$ or local transformation's $2a$. Decline an allegation about (15) or continuation of a logarithm through zero. [18, pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive action derivative for inequalities and displays opposite flat curvature; $J$ is not generally that derivative.
* **R10v4M2/P1, S11b/.1/.2a–f/.3**: [16, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from small corrections. [20 scan, p. 1954 (3)–(9), pp. 1957–58 (32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) matches $6(\alpha_S+\beta_S),-\gamma_S$ in (9) only. Cylinder entries $-18,-6,3$ give $-2\beta_S$ vs $-6\beta_S$ after division. The single contraction leaves Ricci square in the trace; the discrepancy from the conserved variation is one Ricci–Riemann contraction, not an extra independently conserved term. In (39) the mixed lapse derivative appears cubic in the denominator rather than fourth from squaring proper acceleration; the difference contains lapse displacement times lapse derivative, invisible at first variation about unit lapse. Do not infer an action correction. Reduced closed solution $K=C=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. [17 v1, pp. 7,13–16 (2.4),(3.4)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) has radiation, divides by velocity and reduces order; the minus of (3.12) survives perturbation unlike (3.14). [12, pp. 8–9 (2.16)–(2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes the radiation constant by regularity, continuing to $K=C$, not the waist here.
* **S11a/.1, S10.9**: [22, lower notice p. 2695 (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) gives initial-time lower limit and a finite probability only for the symmetric bounce among asymptotically classical solutions; the raster reads **his** $\beta/\alpha>3$, not an ANEC test. Publisher PDFs [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) and [31 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.78.044025) returned 401; [15](https://doi.org/10.1016/0370-2693(80)90670-X) returned non-PDF. Originals unchecked, no priority inference. [13] background only.

**R10v11P6 · R7, S10a/.2.** [FRW v10](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md) matches local cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad, replacing 237a178c5/fa63a0578c0a. §§1,3.1,3.3,5.1,5.3 (9)–(11): its $(a,U,f,F,D,\kappa)$ correspond to $(w,F,f_R,J,S_{\rm res},\eta)$ here; Majoranas $2N_D$. Reverse switch gives $-90$. Its amplitude includes mixed Ricci and its derivative tests use ratios of suprema. Full Euclidean slices, whole axis, global residual NEC and one two-ended null geodesic give its analytical staticity region $\alpha=0$ or $\beta+9\alpha\le0$, with WEC/DEC replacing equality by $\alpha\le0$. Do not attribute this to Lemma 3. Its new forced branch starts from zero jets: after onset $H>0$ in the outward clock and $(-\rho/3)'=HN$ makes residual density negative (1001, total and model 0000); the tail $\beta h_N^4-h_N^2>0$ forces amplitude failure. It is not family A or the positive-constant scalar saturation. Its finite product requires the common coupling-independent subtraction and one continued state, not just local uniqueness. Keep the common hypothesis map distinct from the signed chart argument. R3–4/S10.1 and sibling R11–19, S02–05/S08 not closed here.

## 8. R10v11P7 · Evidence, requests and release gates

**R1, R10d, v6M1, v8M4, S10.4.** I fetched the nine [public files](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) anonymously. All byte-matched local files and the seven inputs match [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS). [Challenge](../proofs/anec-m2-iff/Challenge.lean) 1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec; [Main](../proofs/anec-m2-iff/src/Main.lean) 1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6. Equal through 242 and target 253–257 versus 6094–6098. The hole at 258 is not the solution; Main 6099–6114 separates the two exceptional lines, complementary region and zero pair. Only first conjunct; partial WEC clauses do not certify the tests above.

* Challenge 13–64 agrees with the expanded signed tensors, not an action convention. Lines 103–134 impose the affine system on all reals, nowhere zero null tangent, compact componentwise absolutely continuous rivals strictly timelike and future almost everywhere, and whole-line integral. Smooth ODE bootstrap and constant extension of competitors suffice. Lines 154–173 give pointwise congruence (invertible by determinant), timelike time covector, smoothness, symmetry and conservation. Lines 181–221 require all sixteen field equations, universal metric/stress/curve, integrability antecedent, trivial additional predicate, one map and positive **domain** factor, both stress tests and residual NEC everywhere on every null. No requirement of a state, complete chart, strict contraction, extension or hyperbolicity.
* Lean v4.35.0. Both files import Mathlib, Statements a Main-library root importing Mathlib alone. The request, resolved revision, [Mathlib tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0) and reported export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. I compared all eight inherited revisions in the [manifest](../proofs/anec-m2-iff/lake-manifest.json) against [upstream](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63, all match. [Lake source, lines 566–581, 599–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613) compares the request to **inputRev**, here v4.35.0 rather than the commit, before overrides. This explains a warning path but cannot authenticate historical materialization. [Comparator](../proofs/anec-m2-iff/comparator.json) targets MasterConjecture.m2_iff, Challenge versus Main, nanoda enabled, only Classical.choice, Quot.sound and propext allowed.
* [Receipts](../proofs/anec-m2-iff/receipts.json) 8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9: Dec 11 plain 67 finished 21:57:51 UTC, paranoid 71 at 22:05:24, accepted exit zero, both report nanoda and lean-default, latter also leanchecker-paranoid, lean4lean, con-leche, con-ron. Failed audit 84 (−15 and warning) then submission 85 **reported** before these, not in exported receipts. All nine file histories show only the joint public backfill Dec 12 09:11:40, not statement-first publication. Pre-export ordering, original caches, raw logs and failure context internal-only, not replayable from [this archive](../proofs.md). No proof jobs or independent clean replay performed.

**Revision chain.** I rehashed the recoverable [public draft revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md). V1 not returned publicly; after freeze the lead reports an **internal reconstruction** from the archived author write and first correction, 28,098 bytes, 52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a, subsequent two corrections giving v2. Not independently reconstructed here. Qualify §7's “known only by report” for the new private evidence, without claiming a public v1. Dec 2026 revision/hash prefixes and reports: 12th 09bb91e/a0352f9f 2–4 (favourable then holds), fdf8f32/fd5c12dc inventory only; 13th 8eb2ceb/b2d70111 5–6; 28th d5ee605/c8a150b0 7–8; 29th 59de0c0/caa958eb 9–10; 30th 946e26e/664596b2 11–12, 1fd4175/c2f337d4 13–14; 31st a5a6d52/dcdfcf3b 15–16, [5d636a6](https://github.com/benbromhead/alcubierre_metric/blob/5d636a6c442a5023d2da3c0baafbe012d60d7f10/research/papers/anomaly-classification.md) 260521d8424ecd7260f6af09911c80712f263accfc480e9078a0e56bef396dad reports 17–18, public and local hashes ffae374e6d91 and 7a5e4e0f816f. V11 local, not in the returned history. Rehashed 002 4003a69e8c58, 003 f7b883ed0645, 230003 88f931aa9367, proof guide 75d5b37ce8ae.

**R10-C1/P4, v4M3/P5, v9M3, v10M2, S10d/e/.7/.8:** the abstract gives scope and costs, key now includes $a_c=A/B$, new ordered and geometric entries and distinct scalar distribution versus codifferential. The 3 v11 pipe tables (62 rows with headers and separators) have consistent widths. All 43 relative Markdown targets including 30 heading fragments resolved in my local path and slug check; no rendering claim. **R10v10P4–5/M3–4** remain separate journal qualifications: a third-derivative jump excludes a smooth reflected metric at 18, not necessarily the weaker pointwise equation when the scalar remains twice differentiable. The compensated right side is not the Einstein total. Chronal crossings do not answer the line question. No new review of the full continuation asserted here.

**R8, S10.5, S12a–c:** require a matching independent correctness assessment with calculation on these bytes, authoritative historical equations, original ordered records and a clean independent pinned replay. Human QFT-on-curved-spacetime review of the physical states, subtraction, solution selection and scales remains mandatory before submission. Neither the static nor waist checks close R10v8P3. No automated or public priority clearance.

## 9. Independent runnable calculation

I ran this standalone JavaScript block in isolated eval, equivalent command **node -** with the block on standard input. No packages, archive scripts, proof execution or network in the calculation. In the first loop the internal helper returns the quadratic and quartic coefficients before dividing by the split squared; the factors 2 and 4 then extract the constant and second derivative. First loop: freely chosen cosmological proper-time jets, the signed curvature and rough-wave reduction of §§1,6, and fixed-start scalar ODE expansions. Second: symmetric time split, $a(0)=1$, curvature $K$, rates $C$ as in §3. Arrays represent successive even coefficients; for order-four poles the starting power is $-4$. Raw length array omits the separate endpoint product, restored in the next line. Nonzero log derivatives use (71)–(74); absence of the undifferentiated log uses the local support argument. Conditional on these analytical reductions; ordinary floating arithmetic and absolute tolerance $2\cdot10^{-10}$, not a certificate, limit proof, or scan for extrema.

~~~js
'use strict';
const eq=(a,b)=>{if(!(Math.abs(a-b)<2e-10))throw Error(a+' vs '+b)};
let count=0;
for(const h of [-1,0,2])for(const l of [-1,0,1])for(const m of [-2,1])
for(const n of [0,2])for(const u of [0,1,2]){
 // H, H', H'', H''', slice curvature / warp squared
 const X=h*h+u,Y=l-u,F=2*X+Y,Z=X+Y,R=6*F,D=3*X+Y;
 const Xp=2*h*Y,Yp=m+2*h*u,Xpp=2*l*Y+2*h*Yp,Ypp=n+2*l*u-4*h*h*u;
 const Fp=2*Xp+Yp,Fpp=2*Xpp+Ypp;
 const box=-6*(Fpp+3*h*Fp),ric2=9*Z*Z+3*D*D,rm2=12*(X*X+Z*Z);
 const v=(6*box+2.5*R*R-ric2+rm2)/720;
 const bt=3*(Xpp+Ypp+3*h*(Xp+Yp))-12*h*h*Y;
 const vt=-v-(bt-3*R*Z)/24-9*Z*Z/8+Z*Z/8;
 const tr=4*v-(box+R*R)/24+ric2/8-rm2/48;
 const q=-4*vt-1.5*tr+v;
 eq(2*tr-4*v,(62*(ric2-R*R/3)-18*box)/360);
 eq(q,(7*Fpp-19*h*Fp)/40+31*X*Z/60+Y*Y/4);
 eq(q-7*(Fpp-h*Fp)/40-13*X*Y/60-Y*Y/10,
    (-18*(6*h*Fp-3*F*Y)+186*X*X)/360);
 // [constant, second derivative] from the two ODEs, single initial time
 function term(z,zpp,b){return [b*z/6,b*(zpp/40+z*z/120)+b*(b-1)*z*z/72]}
 const J=term(Z,Xpp+Ypp,-1.5),M=term((X+2*Y)/4,(Xpp+2*Ypp)/4,-2);
 const W=2*(J[0]-M[0]),B=4*(J[1]-M[1]);
 eq(W,-F/6);eq(B,(-6*Fpp+17*X*X+30*X*Y+11*Y*Y)/120);
 eq((-Fpp+h*Fp)/24-B-Z*W/2+(box-ric2+rm2)/720,(6*h*Fp-3*F*Y+3*X*X)/360);
 count++;
}
console.log('jets',count);
function calc(C,K){ // coefficients T^0,T^2,T^4; w0=1, spatial curvature K
 const mul=(a,b)=>a.map((x,i)=>a.slice(0,i+1).reduce((s,v,k)=>s+v*b[i-k],0));
 const pow=([a,b,c],p)=>[1,p*b,p*c+p*(p-1)*b*b/2];
 const W=[1,C/4,C*C/48],l=[1,-C/6,7*C*C/360],U=pow(l,1.5),a=mul(W,l);
 const D20=C/4-a[1]+K/3,D22=-C*C/24-6*a[2]+4*a[1]**2+5*C*C/360;
 const wu=mul(W,U),inv=pow(W,-1);
 let pole=mul(inv,[12,0, 4*wu[2]]);
 let p2=mul(inv,U); const e=[0,C,C*U[1]];
 let other=mul(p2,[4,2*(D20-K+2*a[1]),2*(D22+2*a[2])]);
 pole=pole.map((x,i)=>x+other[i]+mul(e,inv)[i]);
 const F=C+K,Y=C-K,D=C+2*K,F2=2*C*Y;
 const L=-6*F2/40+F*C/4-C*C/10+C*D/60+C*C/30;
 const S=C*C-L-(4*C*Y/6-C*D/4-C*C/12+L);
 const v=(-6*6*F2+90*F*F-9*C*C-3*D*D+12*(C*C+K*K))/720;
 const Vt=-v+3*F*C/4-C*C,Vi=v+(4*C*Y-6*F*D)/24+D*D/8-(C*C+2*K*K)/24;
 const log=[0,4*K-2*C,S-Vt+Vi-4*C*K/3-C*(K-2*C)/6-C*C/3];
 const ell=[1,-C/24-K/24,5*C*C/1920+K*C/192+K*K/1920];
 const raw=mul(pow(W,-2),pow(ell,-4)).map(x=>16*x);
 const reg=raw.map((x,i)=>1.5*(x-pole[i]-log[i]));
 const target=-7*F2/40-13*K*Y/60-Y*Y/10;
 const A2=-C*Y/8+(4*C*Y/6-C*D/4-C*C/12+L-Vi)/2;
 const T2=-C*Y/8+(C*C-L-Vt)/2,scalar2=F2/16+(L-v)/2;
 eq(A2,-(C*C+6*C*K+K*K)/48);eq(T2,(3*C-K)**2/16);
 eq(scalar2,(C*C-K*K)/16);eq(2*(T2+scalar2)/3+C*(K-2*C)/4,-C*C/12);
 eq(reg[0],0);eq(reg[1],0);eq(reg[2],target);
 console.log([C,K,pole[2],log[2],1.5*raw[2],reg[2],-4*Vt-1.5*(-Vt+3*Vi)+v].map(x=>x.toFixed(9)).join(' '));
}
for(const [C,K] of [[0,1],[1,0],[1,1],[1,13/37],[3,2]])calc(C,K);
for(const [b,p,a,k] of [[1/(2*(1+Math.sqrt(2/3))*(2-Math.sqrt(2/3))),1+Math.sqrt(2/3),null,1],[.62,1,.12,62]]){
 const f=1-4*(a??b),cost=4*p*p*b;
 console.log([12*b,cost,f,f-2*b,Math.ceil(360*Math.PI*Math.max(12*b,cost)/k)].map(x=>x.toFixed(8)).join(' '));
}
~~~

Observed output: jet count, then $C,K$, finite pole and differentiated-log component sums before multiplication by $3/2$, physical full energy constant, regular curl and geometric addition. Last two rows: two costs, two infima and first bare subunit count (scalar, vector).

~~~text
jets 108
0.000000000 1.000000000 0.000000000 0.166666667 0.366666667 0.116666667 0.250000000
1.000000000 0.000000000 0.244444444 1.166666667 1.666666667 -0.450000000 0.600000000
1.000000000 1.000000000 0.911111111 -0.666666667 0.366666667 0.000000000 0.516666667
1.000000000 0.351351351 0.478678679 0.484538593 1.126345264 -0.318480643 0.513744826
3.000000000 2.000000000 6.200000000 -0.833333333 6.466666667 -1.583333333 4.400000000
2.79091846 3.06969385 0.06969385 -0.39545923 3472.00000000
7.44000000 2.48000000 0.52000000 -0.72000000 136.00000000
~~~
