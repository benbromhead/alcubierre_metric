# A01 · R10 v12 · Independent correctness review 21

<!-- review: correctness a876967c329cb140708ae220fbe339ec636477905cbaba36040c9db87d1087ae -->

## Abstract and verdict

**Retain Theorem 1 as a chart-law equivalence. Hold external submission.** I checked the [151,778-byte draft](anomaly-classification.md), SHA-256 `a876967c329cb140708ae220fbe339ec636477905cbaba36040c9db87d1087ae`. This is a correctness agent assessment, not peer review. No lost ray, quantifier reversal or failed tensor identity found in the classification. It is the **total** on-shell source that averages negatively; the difference from a prescribed curvature tensor is a **residual**, not automatically realized matter. Both the flat scalar and round vector comparisons exceed both proposed coefficient-scale cuts: about **2.791, 3.070** and **7.44, 2.48**, respectively. These are not small-correction examples.

I recomputed the moving mixed log slot by covariant differentiation, checked the differentiated geometric transport argument with free indices and split the electric and magnetic terms independently. The moving regular density is $-7/10$, not the corrected $89/30$. The conservation result is conditional on a common, correctly normalized local form. It does not establish a gauge/ghost stress theorem. The off-axis and composite checks in §4 below concern **separate journal evidence**, not additions to v12. Independent clean proof replay, primary-edition reconciliation and a **human QFT-on-curved-spacetime specialist** remain required.

Use the draft's equation and reference numbers throughout; [41] below is additional. Subscripts denoting tensor indices are not series powers. Primes on cosmic or base functions mean derivatives in proper time or normal distance; primes on tensor indices indicate the second slot.

| Symbol | Meaning in this report |
|---|---|
| $g,R,G,\Box$ | metric of signature $-+++$, scalar curvature, Einstein tensor, covariant wave with raised derivative first |
| $\alpha,\beta;\ A,B$ | original coefficients; base-signed coefficients $\varepsilon(\alpha,\beta)$ |
| $Q_1,Q_3,T^Q,S_{\rm res},S_{\rm tr}$ | two terms of (1), sum, on-shell difference $G-T^Q$, transfer $G-Q_1$ |
| $w,r,j,\varepsilon,H,X,Y,F$ | warp, base coordinate, slice index, base sign, logarithmic rate and invariants (5) |
| $\Pi,N$ | residual base component and null coefficient (7),(10) |
| $h,\mu,p,a_\star,b_\star,\xi$ | flat rates, $\mu/h$, $Ah^2,Bh^2$, squared profile hyperbolic tangent |
| $K,C,x_c,q_c,\nu$ | central inverse radius squared, squared curved rate, $K/C$, $(B+5A)/(B-A)$, variation rate |
| $f_R,J,D_\star,\mathcal C_R,\mathcal C_Y$ | scalar coupling, null multiplier, maximum absolute coefficient, amplitude and second-rate costs |
| $\kappa,d_0,\eta,\ell_P$ | $8\pi G_N$, $G_N/(360\pi)$, full matter-action coefficient, Planck length |
| $a,\mathfrak k,c_j,Z,s,t_m,\chi$ | normalized scale, fixed spatial reference curvature, $a^{(j)}/a$, $c_2$, proper time separation, midpoint, reference spatial distance |
| $W_b,B_r,D_r,U_b,Z_b,L_b,I_{b,q}$ | endpoint product, spatial Hessian coefficient, volume correction, axial volume, boost slope, axial pole, integrals of $a^{-q}$ |
| $S_b,T_b,V_b,M_b$ | spatial, temporal, minimal scalar, mixed log amplitudes as in §6.5; numerical second subscripts are Taylor coefficients |
| $\sigma,\mathscr A,\mathfrak b,v,\mathscr T_1,\mathscr M,\mathscr N$ | half signed square, two subleading log bitensors, scalar coincidence, vector trace, two contracted first jets |
| $Q^{\rm geom},\rho_{\rm curl},b_E,b_B$ | geometric correction, regular energy, one electric and one magnetic regular square, in $8\pi^2$ physical units |
| $\tau,\zeta,c_s,u_s,d_s,g_s,\Delta$ | cylinder time difference, spherical separation, its cosine and sine, $\zeta/u_s$, $1/(1+c_s)$, $\cos\tau-c_s$ |
| $\theta,\lambda,\mathcal I$ | conformal base parameter, affine parameter, total-source integral |

## 1. R10v12M1 · Direct mixed tensor, not a fit to the Ward relation

**Pass, with fixed spatial normalization.** I used the typeset [37 v3, pp. 6–10 (39), (43), (68), (71a)–(74c), (80)–(85)](https://arxiv.org/pdf/1512.06326v3#page=8), digest `b86f77dae14563e49c330a70897026ba53be4d0448d79c63931e023d5ab250b4`. Mass zero, Feynman gauge, **minimal** auxiliary scalar, singular half of the anticommutator. In particular the Riemann product in (72c) contracts the **middle two** indices of each lowered curvature, not the last two. I checked the [later .19b test](../../logs/20270101T160003Z.md) independently of its reduced substitution.

Choose a comoving tetrad parallel in time and spatially normal at the spatial point. Index 0 denotes its time leg. The only connection actions there are $\nabla_i e_0=He_i$, $\nabla_i e_j=H\delta_{ij}e_0$. Use $R_{0i0j}=-Z\delta_{ij}$, $R_{ijkl}=X(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})$. Thus $R_{00}=-3Z$, $R_{ij}=(Z+2X)\delta_{ij}$, $R_{i0;j}=2HY\delta_{ij}$. In the next three equations the common $\delta_{ij}$ on the right is suppressed, **not summed**:

$$
 R_{i0;j0}=2H'Y+2HY',\qquad R_{i0;0j}=2HY'-2H^2Y .
$$

The reverse order has a connection on the derivative index as well as both Ricci legs. Dropping it changes the answer off a stationary slice. Further,
$$
 R_{ipq0}R_0{}^{pq}{}_j=0,\qquad R_{ipqj}R_0{}^{pq}{}_0=-2ZX.
$$
The first forces $p=0$ in the nonzero first factor; the second sums the two orthogonal spatial directions when $i=j$. For $U_{abu}=12v^A_{0[ab]u}=R_{ua;b}-R_{ub;a}$, I obtain
$$
 U_{i0j}=F',\qquad U_{i0j;0}=F'',\qquad U_{i00;j}=-HF'.
$$
The last derivative is **not** the derivative of a zero component as a scalar. Hence the antisymmetric jet in (71a) contributes $(F''-HF')/24$. These are exactly the contractions probed in §9, including unequal spatial labels.

Expand at plus, transport the primed leg back to minus and divide out $a_+$. To first spatial order the boost is $-H\chi_i+O(s^2\chi)$ at the normalized event; the spatial separation gradient is $B_r\chi_i/a_+=\chi_i(1-Hs/2)+O(s^2\chi)$. The spatial diagonal log multiplying the boost has no linear time term at fixed midpoint. Writing $L_m=HY/2+F'/12$ for the coefficient before the minus in (71a), the constant and first time coefficients are
$$
\begin{aligned}
M_{b,0}&=-HX/2-L_m=-HX/2-(Z'+4X')/12,\\
M_{b,1}&=(-L_m'+HL_m)/2+(H'Y+2HY'-H^2Y)/6-ZX/12+(F''-HF')/24\\
&=(HZ'-Z^2)/12 .
\end{aligned}
$$
Here $X'=2HY$, $H'=Z-H^2$ suffice. In particular no uncancelled fourth jet is allowed in the slope. The opposite coordinate slot has coefficient $-a_-M_b(-s)$, **not** $-a_-M_b(s)$.

Independently, the axial $0'$ component of (84) has spatial divergence $3M_b/a_+-3H_+T_b$, time divergence $-\partial_+T_b$ and scalar contribution $+\partial_-V_b$. At order zero one gets $M_{b,0}=HT_{b,0}+(X'-Z'/2)/6$; at first order
$$
3(M_{b,1}-HM_{b,0}/2)=2(T_{b,2}+V_{b,2})+3H'T_{b,0}/2 .
$$
The $HM_{b,0}$ term comes from $1/a_+$ with **reference held fixed**. In the sum of the two quadratic amplitudes, (74b) cancels the metric piece of (72c); likewise (74c) cancels that of (72d). The remaining temporal tensors give $T_{b,2}+V_{b,2}=Z^2+(3HZ'-4H^2Y-6FZ)/16$. This independently gives the same two coefficients. At $(H,Z,c_3,c_4,\mathfrak k)=(1,2,-1,5,1)$ they are $-3/4,-7/12$. Freezing the intercept at $-HX/2$ and feeding it into the slope changes the energy by $-H(Z'+4X')/2=3/2$. This countertest would miss the reverse-order connection error because $Y=0$; the other jets in §9 do not. Equation (85) for a **state** has not been used.

## 2. R10v12M2 · Free indices and the differentiated transport recurrence

**Conditional pass for the defined subtraction.** [37 pp. 11–16 (93a), (103a)–(104a), (111a), (114a), (120), (123)–(130), (133)](https://arxiv.org/pdf/1512.06326v3#page=13): I compared both displayed regular expressions. In the classical one the wave identities have already been used. The two free labels in the crossed terms of (93a) matter. On the linear, harmonic, divergence-free potential of §6.5 the symmetric pair gives $-M_z^2-(M_z^T)^2$, but doubling one ordering adds $(M_z^T)^2-M_z^2$, entries $-z,z$ at 13,31. This survives kernel exchange; free stress symmetrization removes it. It is a genuine counterexample to an unsymmetrized reading, not to the draft. In scaled units (129) minus (114a), **not** (123) minus a guessed scalar, gives $-4[\mathscr A]+g(3\mathscr T_1/2-v)$. The split (126a) is not uniquely forced by the massive theory. No addition to (129) a second time.

[38 pp. 1–2 Thm 1 and p. 5 (4.13)–(4.16)](https://arxiv.org/pdf/1904.03708v1#page=2) applies locally off conjugate points with a metric connection, self-adjoint endomorphism and possibly indefinite nondegenerate fibre form. Remove volume and transport for its radial equation; restore them for the exchange identity. [39 pp. 4, 12–14 (20)–(23), (96)–(98), (118)–(120)](https://arxiv.org/pdf/1708.00444v2#page=14) uses the Feynman-gauge recursion, whose $Q_k$ has twice the radial derivative. Its inverse identity alone would not be a state identity. With the draft's paired operators, writing $\mathscr V_j$ for the vector/scalar pair, the coefficient statement is
$$
 \mathscr D\mathfrak a_j=\tfrac12\mathscr S\mathfrak a_{j+1},\quad
 \mathscr D\mathscr V_j=-(j+1)\mathscr S\mathscr V_{j+1} .
$$
Indeed applying $\partial_q-\mathscr P$ to the formal Gaussian times a series gives the transport on each coefficient by $|d\sigma|^2=2\sigma$. Unprimed divergence intertwines the waves by the de Rham identity; primed scalar differentiation commutes. Applying $\mathscr D$ therefore produces another series with the unprimed scalar recursion and a free primed covector. The would-be earlier coefficient vanishes by parallelism of the two distance gradients with opposite signs. The leading transport has zero diagonal value (first jets of volume and parallel transport vanish); solving on each radial segment makes every difference coefficient zero. This is algebra with formal coefficients, not convergence of a heat kernel. It gives $\mathscr D\mathfrak a_0=-\mathscr S\mathscr V_0$ and telescoping of the differentiated logs, including the last retained order. In $\mathscr P\mathscr H_{\rm A}$ the $\sigma\mathscr A$ term gets $\Box\sigma-2+4=6+O(|x-x'|^2)$ and $2\mathscr R\mathscr A$. The discarded terms for the two operations are respectively of orders three and two plus high log remainders. On a fixed timelike subcone their differentiated limits to orders two and one vanish. No derivative of an arbitrary radial little-oh or distributional equation on the cone is needed: use the assumed $C^3$ potential remainder for the actual limit.

Here is an index audit. Use $D_{aic}=[\nabla_a\mathscr A_{ic'}]$ (no symmetry in $i,c$). Reciprocity gives the primed jet $D_{aci}$, $d_j\mathscr T_1=2g^{ic}D_{jic}$, $\mathscr M_j=g^{ia}D_{aij}$, $\mathscr N_j=g^{ia}D_{aji}$. Then $\mathscr M+\mathscr N=\operatorname{div}[\mathscr A]$, $dv=-2\mathscr M$ by the coincidence transport at $j=2$. For a closed pair, exchange plus the cyclic identity on the second factor turns the derivative of that factor in the first stress contraction into one fourth of the derivative of the contracted trace pair. Thus only the first-slot divergence remains. Discard the physical source-free term **inside the primed curl only**, where an added scalar gradient is also harmless. In normal frames the full differentiated expression for the remaining $Z_{ic'}$ of §6.5 is
$$
 [\nabla_{j'}Z_{ic'}]=-6D_{jci}+2D_{jic}+D_{jci}-D_{ijc}
 -g_{ic}\partial_j v/2+g_{jc}\partial_i v/2 .
$$
The second term is from the mixed Hessian of $\sigma$; its third jets vanish. Contract with $g^{ic}$ after subtracting the entry with $j,c$ exchanged. The first two terms give $-2d\mathscr T_1+6\mathscr N-2\mathscr M$; the others $d\mathscr T_1/2-2\mathscr N+\mathscr M-3dv/2$. Total: $4\operatorname{div}[\mathscr A]-3d\mathscr T_1/2+dv$, exactly minus the correction divergence. §9 checks the linear identity on **all 64** first-jet basis tensors. Setting the two contracted jets equal prematurely is not justified.

In the moving frame the rough Ricci wave entries are $3Z''+9HZ'-12H^2Y$ and $-(Z+2X)''-3H(Z+2X)'-4H^2Y$. The extra terms cancel in the trace, so a trace test would not detect omitting both. With $R_{0cde}R_0{}^{cde}=-6Z^2$, (72d),(74c) give
$$
 Q^{\rm geom}_{tt}=(7F''-19HF')/40+31XZ/60+Y^2/4,
\quad \operatorname{tr} Q^{\rm geom}=[62(\mathrm{Ric}^2-R^2/3)-18\Box R]/360 .
$$
The metric trace of the classical strength operation vanishes in four dimensions. Matching the trace fixes neither the traceless state term nor the finite $R^2$ convention.

## 3. R10v12M3 · Normalization and existence, a remaining gate

[27 pp. 6–12 (22)–(24), M3–4, (36),(38), Thm IV.1, (67)–(69), App. A Thm A.1 and App. B (B9)–(B16)](https://arxiv.org/pdf/gr-qc/0303106v1#page=26) uses $+---$, $-(d\delta+\delta d)$ and $-i$ times past minus future acting on test two. The one temporal zero eigenmode of the spatial operator drops out; (B13) differs by a **smooth** antisymmetric correction on unrestricted tests, zero for the co-closed ones. Do not invert the zero eigenvalue or apply the massless CCR as an unrestricted one. The positive transverse weight follows from the two minus signs and is invariant within each eigenspace. The cylinder and strip have compact Cauchy spheres and trivial first and second de Rham groups. For [32 §§2.1–2.2, (2.1)–(2.4), Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) the embedding has factor $w^{-1}$, hence the compact test gets $w^2$; use it for the map, not to set the inverse sign. The Hodge star on two-forms is unchanged. For each support direction the difference of the two supported strengths is closed and co-closed, hence a homogeneous wave with zero data; the potential difference is exact and pairs to zero. This checks the physical commutator. Lifting from an early cylinder collar and then restricting to a common later Cauchy collar, as in (A2), is materially stronger than asserting a singularity set. Propagating potential data in both slots and using uniqueness for their curls is a reasonable route to the required representative.

**Do not discharge the absolute normalization by citation alone.** [40 §§3.3 and 5, Def. 5.1, Thm 5.5, App. A esp. pp. 21–22,32–33](https://arxiv.org/pdf/math-ph/0008029v2#page=22) uses a globally hyperbolic background and a conjugation-compatible formally symmetric wave operator. The nondegenerate fibre form need not be positive. Propagation is useful; the numerical pole is delicate. In the v2 typeset copy I see $\beta^{(1)}=-1/(2\pi^2)$ at dimension four, identity zeroth coefficient, signed **full** square and (A.3) relating its negative to the tangent interval. There is a separate **diagonal obstruction** on literal reading. On checking the suggested diagonal test directly against [40 pp. 10–11 (3.1), p. 21(c), pp. 32–33 (A.1),(A.3)](https://arxiv.org/pdf/math-ph/0008029v2#page=32), in their signature the principal part is $+g^{ab}\partial_a\partial_b$, whereas $s_{40}=-g(y,y)$ in normal coordinates. Thus $[\Box s_{40}]=-2m$ and $[\operatorname{grad}s_{40}]=0$ in dimension $m$. For $k=0$, $U_{(-1)}=0$, (A.1) requires $(\tfrac12[\Box s_{40}]-m)\,\mathrm{Id}=0$, i.e. $-2m\,\mathrm{Id}=0$, already false in flat space. Merely rescaling the bisolution cannot fix this. Resolve the transport sign and check a consistent edition or independent propagation argument before using this chain unconditionally. This does not affect the paired transport using [37–39] above. An unchanged scalar pairing and full square would give magnitude twice $1/(4\pi^2)$ in front of inverse full square. Check the metric identification, two-point convention and any rescaling of the entire bisolution before translating. This is a warning against inferring a coefficient, not a claim that the physical mode sum has a wrong weight. A leading strength check alone will not test a smooth finite term. The explicit common pole, log sequence and sufficiently differentiable regular part hypothesized in §6.5 avoid a logical dependence on that inference.

Under that hypothesis with reciprocal real kernels and the same prescription, changing states subtracts out geometry completely and leaves the classical double-curl stress of a smooth difference. For a local conformal normal diamond the retarded and advanced potentials with compact codifferential source have zero divergence by support uniqueness. Transporting strengths to the flat problem leaves only cone support. Thus the **double curl** of the smooth tail in [37 (54)](https://arxiv.org/pdf/1512.06326v3#page=7) vanishes in the timelike interior, with zero coincidence jets by smoothness. This neither discards derivatives of the logarithm nor proves a zero potential tail or absence of contact terms. For a genuine common conserved subtraction, fixed on every splice, homogeneity, isotropy and the trace leave just $\partial_\theta(w^4\Delta\rho)=0$. Fix it on the cylinder collar and use locality on the unchanged interval. Without the splice hypothesis one cannot set this constant by evaluating a different spacetime. Polynomial tests on selected jets likewise need a justified local polynomial ansatz and normalization, not just three matches.

[35 pp. 5–6 and App. B](https://arxiv.org/pdf/1307.1632v6#page=24) uses infinite spatial volume in the relevant positivity argument. With ordinary conjugacy property (iii) produces $2iG^0$, not the listed $-iG^0$. [36 v4 (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=20) distinguishes physical positivity and gauge relations from unrestricted scalar positivity. On compact slices the exact derivative of a time step is compactly supported, not necessarily the step. Its divergence as a scalar test has derivative in the vector wave image, forcing zero diagonal for the scalar pairing under the proposed mixed identity. The causal scalar propagator applied to that divergence gives a nonzero constant (future and past solutions differ by the step height). With a unit integral companion test the Hermitian minor has determinant at most $-1/4$. Real diagonal tests alone miss this. This does **not** rule out positivity on physical tests. Keep state Ward identities, ghost cancellation, equivalence to an independently normalized gauge prescription and common finite choices open. The cylinder value and net covariance [28 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) do not prove them.

## 4. Independent attacks on the journal, **outside v12**

I used only the first **5,881 UTF-8 bytes** of [the 05:00 record](../../logs/20270102T050003Z.md) for A01m.20–20b (SHA-256 `2a538d4d71ac8ebdd8ace811eb37e4340d8e38711ec524a81ea20dfb9bb8135d`); for the additional comparison through A01m.21b, first **11,746** (`e5d937fca377dbe62e5a36d77b77af88f77c5c0eff818fc0ee7f316c265078c6`). Neither is proof history for the manuscript.

**R10v12E1, A01m.20 and .20a — pass at equal time.** With parallel spatial frames on the unit cylinder, the two curl towers in [27 §VI.C (116)–(124),(135)](https://arxiv.org/pdf/gr-qc/0303106v1) give equal electric and magnetic squares: on the longitudinal projection from the pole retain degree-one angular modes, frequencies $n\ge2$. The Gegenbauer radial factor normalized to unity there is $6C^2_{n-2}(c_s)/(n^3-n)$. Degeneracy $2(n^2-1)$, volume $2\pi^2$, weight $n/2$ and three equal directions give $4(n^3-n)/3$ in the stated units. Multiplying and summing at $z=\exp(-i\tau-0^+)$ gives $8z^2/(1-2c_s z+z^2)^2=2/\Delta^2$. Solving the divergence condition for a reciprocal isotropic pair gives transverse entry $2c_sD_*+u_s\partial_\zeta D_*$ with $D_*=\Delta^{-2}$. This gives $2(c_s\cos\tau-1)/\Delta^3$ and checks the **opposite** equal-time signs. Both towers, not just one helicity, are needed.

I also checked the static parametrix from the radial wave transport: $d_s''+2\cot\zeta\,d_s'=d_s$. The spatial transporter on tangent vectors is subtraction of the component along the sum of the two unit embedding points with denominator $1+c_s$. Differentiating the transporter gives the mixed derivative $(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})/2$ in the corresponding slot order, crossed contraction $-1/2$. Inserting the radial and transverse projectors in the first transport gives regular log entries $d_s/2,g_s,2g_s-d_s/2$ in temporal, transverse, radial order; at the next order $(-3,1,1,1)/24$, scalar $1/8$. Axially the two component poles each start $8/s^4-2/(3s^2)$, and $3/2$ times the **pair of poles** gives $24/s^4-2/s^2$, canceled at second order by $+2/s^2$ in the density. Log constants per component $1/4,-1/12$ give $1/4$ in density. The full density constant $11/30$ leaves $7/60$, then $Q^{\rm geom}_{tt}=1/4$ restores $11/30$.

For a spatial subtraction with transverse and radial entries $A_s,L_s$ and temporal $T_s$, the spatial bitensor is
$$
 A_s\,(c_s)_{;ij'}+(c_s A_s-L_s)(c_s)_{;i}(c_s)_{;j'}/u_s^2 .
$$
Here the first term means $A_s$ times the mixed derivative of $c_s$. Curling once gives coefficient $D_s=-(\partial_\zeta A_s)/u_s+(L_s-c_s A_s)/u_s^2$; the second curl gives exactly the same radial and transverse operations as on $D_*$. Applying the electric derivatives instead gives $-\partial_\tau^2 L_s-\partial_\zeta^2T_s$ and $-\partial_\tau^2 A_s-(\partial_\zeta T_s)/u_s$. At $\tau=0$ expand in $x_s=1-c_s$. In transverse electric, radial electric, transverse magnetic, radial magnetic order the $1/x_s$ coefficients of the pole are $(0,-1,0,1)$, canceled by differentiated logs. The constants from poles are $(2/45,2/45,2/45,49/90)$ and from logs $(1/12,1/12,-1/4,-3/4)$. Full minus these gives $(-23,-23,37,37)/180$. Omitting frame derivatives spoils the radial result.

**R10v12E2, A01m.20b — pass on fixed non-null rays.** I used expansion transverse to the cone rather than a joint $x_s,\sigma$ Laurent inversion. Write $\sigma=(\zeta^2-\tau^2)/2$, $\mathcal L_s=\log|\sigma|$ at length one; primes here alone are spherical derivatives. Then
$$
\begin{aligned}
\Delta&=\sigma/d_s+(u_s-\zeta c_s)\sigma^2/(2\zeta^3)+(1/90+O(\zeta^2))\sigma^3+O(\sigma^4),\\
D_*&=d_s^2/\sigma^2-d_s'/(u_s\sigma)+11/180+O(\zeta^2+|\sigma|),\\
D_s&=d_s^2/\sigma^2-d_s'/(u_s\sigma)-d_s/24+
\left[(g_s-d_s/2)/u_s^2-d_s/24+\sigma g_s/24\right]\mathcal L_s .
\end{aligned}
$$
The log coefficient is $O(\zeta^2+|\sigma|)$; the constant difference is $37/360$. Both magnetic components therefore give $37/180$ and the time-differentiated single-curl difference times $u_s$ tends to zero. For the electric radial and transverse entries I obtain respectively
$$
\begin{aligned}
 &2d_s^2/\sigma^2+(d_s''-\zeta d_s'-2g_s+\zeta^2/12)/\sigma+1/4+(1/6-d_s''/2)\mathcal L_s,\\
 &-2d_s\zeta^2/\sigma^3+(3d_s-c_s d_s^2)/\sigma^2+
 (d_s'/u_s-g_s-\zeta^2/24-d_s^2/2)/\sigma+(1+d_s)/8+(1/24-d_s'/(2u_s)+d_s/8)\mathcal L_s .
\end{aligned}
$$
The reference has identical higher poles, simple-pole numerators $-2d_s'/u_s$ and $-d_s''-c_s d_s'/u_s$ to within regular terms vanishing in the limit, and constant $11/90$ along those rays. In either subtraction the numerator discrepancy starts at $O(\zeta^4)$ by the radial equation, both log factors at $O(\zeta^2)$. Thus $11/90-1/4=-23/180$. This analysis uses $|\sigma|$ comparable to $\tau^2+\zeta^2$; it is **not uniform along paths tangent to the cone** or a distributional extension. Omitted higher transport jets are harmless at this order, not identically zero.

**R10v12E3, A01m.21–21a — pass for the specified comoving composite.** My alternative volume derivation starts from tangent-space volume instead of a determinant of mixed Hessians. With axial endpoints $t_m\pm s/2$, set $I_{b,q}=\int_{-}^{+}a^{-q}dt$, $B_r=s/I_{b,2}$, $W_b=a_+a_-$, $U_b=(B_r/W_b)^{3/2}$, $Z_b=(a_+^{-1}-a_-^{-1})/I_{b,2}$. For conserved small spatial momentum $b_p$, proper duration $D_p=s-b_p^2I_{b,2}/2+\cdots$, separation $\chi=b_pI_{b,2}-b_p^3 I_{b,4}/2+\cdots$, endpoint Lorentz factors $\gamma_\pm=\sqrt{1+b_p^2/a_\pm^2}$. The initial hyperboloid measure is $b_p^2 db_p\,d\Omega/(a_-^3\gamma_-)$; $\partial_sD_p=1/\gamma_+$ at fixed start and momentum. Dividing the initial volume by the final spacetime volume gives
$$
 \Delta_{\rm VV}=\frac{D_p^3}{W_b^3\gamma_+\gamma_- (\partial_{b_p}\chi)
 [\sin(\sqrt{\mathfrak k}\chi)/(\sqrt{\mathfrak k}b_p)]^2},\quad
 D_r=\frac{-3I_{b,2}/(2s)-(a_+^{-2}+a_-^{-2})/2+5I_{b,4}/(2I_{b,2})}{2I_{b,2}^2}+\frac{\mathfrak k}6 .
$$
Use the continuous flat limit and $D_r$ as the relative coefficient of $\chi^2$ in the square root. Since $\sigma=-s^2/2+B_r\chi^2/2+\cdots$, the two uncrossed magnetic derivatives each give $-2(D_r+B_r/s^2)$. The crossed terms restore intrinsic curvature and boost squared. Thus the pole and differentiated log contributions are
$$
 \frac{L_b}{W_b}(\mathfrak k-4D_r-4B_r/s^2+Z_b^2),\qquad
 \frac{4B_r S_b}{W_b s^2},\qquad L_b=-2U_b/s^2 .
$$
The full reference is $8W_b^{-2}(I_{b,1}^{-4}+\mathfrak k I_{b,1}^{-2}/6+11\mathfrak k^2/720)$ to constant order. For the electric pole I included the endpoint time derivative of $W_bL_b$, the mixed time-space derivatives of the boosted entries, and the temporal mixed spatial Hessian. For the electric differentiated log the constant in $W_b$ times the result is $-6(S_{b,2}+W_{b,2}S_{b,0})+2(T_{b,2}+B_{r,2}T_{b,0})+4M_{b,1}+2HM_{b,0}$. Expanding these terms (§9) gives
$$
\begin{aligned}
180b_B&=24Z^2+37X^2-10ZX+42HF',\\
\rho_{\rm curl}&=3(b_B+b_E)/2=-7(F''-HF')/40-13XY/60-Y^2/10,\\
6(b_B-b_E)&=2(Z^2+X^2)-3ZX/5+7(F''+3HF')/10\\
&=23\,\mathrm{Ric}^2/60-13R^2/180-7\Box R/60 .
\end{aligned}
$$
The factor in front of the box uses $R=6F$. This is a contraction of regular squares, **not** the trace of the Maxwell stress. The moving test gives $(b_B,b_E,6(b_B-b_E))=(13/30,-9/10,8)$, $\rho_{\rm curl}=-7/10$, corrected $89/30$. At the symmetric cosh waist the full, pole and log **pair** constants are $(10C^2-10CK)/9+11K^2/45$, $11C^2/45+2CK/3$, $7C^2/6-2CK+K^2/6$. Hence regular density $-9C^2/20+CK/3+7K^2/60$. At $K/C=13/37$ in units $C^2$ this is $-436/1369$; add $42199/82140$ to get $16039/82140$, then subtract $(1-x_c^2)/4$ for the $+12$ convention to get $-53/2220$. The pure fourth jet changes the full and pole pairs by $-2/15,-1/60$, log by zero, hence $-7(c_4-C^2)/40$ relative to the reflection-symmetric cosh. A reflection-symmetric check alone would not detect an error in $HF'$.

**Additional comparison inside that prefix, R10v12E4.** Both de Sitter slicings give $b_B=-b_E=17/60$ so $17/5$ even though the regular density vanishes. [41] I. Agulló, A. Landete and J. Navarro-Salas, [arXiv:1409.6406v2, p. 2 (5)–(7) and the following $\gamma$](https://arxiv.org/pdf/1409.6406v2#page=2), uses $+---$, flat FLRW, adiabatic subtraction and the conformal vacuum. Taking the displayed trace at unit constant curvature gives $(-9\cdot36+23\cdot144/6)/60=19/5$. Difference $2/5$ on a common flat patch rules out unqualified identification of the two raw prescriptions. No conclusion about general curved-slice adiabatic subtraction, the helicity-current anomaly or a required unique finite correction.

## 5. R10v12M4 · Independent reduction and attempts to break the cover

**Pass.** In $g=-\varepsilon dr^2+w^2\gamma$, fibre curvature $\varepsilon j$, the base-fibre and fibre sectional curvatures are $\varepsilon(X+Y),\varepsilon X$ with $X=H^2+j/w^2$, $Y=H'-j/w^2$. Hence mixed Ricci eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$, $R=6\varepsilon F$, $F=2X+Y$. Mixed Hessian eigenvalues on $R$ are $-6F'',-6HF'$. For a diagonal invariant tensor with mixed eigenvalues $e_r,e_f$ the covariant base and null coefficients are $-\varepsilon e_r,\varepsilon(e_f-e_r)$; multiply the latter by $(k^r)^2$. In particular the respective pairs for $G,H^{(1)},H^{(3)}$ are
$$
 (3X,-2Y),\quad
 (\varepsilon(18FY-36HF'),12\varepsilon(F''-HF'+2FY)),\quad
 (-3\varepsilon X^2,4\varepsilon XY).
$$
Using $+\alpha/6,+\beta$ in the **residual** gives (7),(10). Differentiate the first entries using $X'=2HY$, $F'=4HY+Y'$; each derivative plus $3H$ times its null coefficient vanishes without dividing by $H$ or $Y$. Both stresses are conserved, including at a turn. No claim of a conserved third term on arbitrary non-conformally-flat metrics.

In the flat powers $Y=ph^2(1-\xi)>0$, $N/Y$ interpolates between $-2+4a_\star p(3-p)$ and $-2+4b_\star+4a_\star p(2p-3)$. The end is a limit: negativity there still implies a finite counterpoint. For necessity, $A(3-p)>0$ and the second positive factor plus $A(3-p)(2p+3)$ gives $B+9A>0$. Conversely the slack of (17) puts $2<p<4$, both factors strictly above threshold after scaling; $h\ell$ is a rate times length, not its square. Choosing the sign of $\beta+9\alpha$ fails on the line itself and does not help at $\alpha=0$. For $Y=(C-K)(1-\xi)$ I obtain endpoints $-2+4[(2C+K)A+KB]$ and $-2+4C(B-A)$. At $C=2K$ the recipe gives $q_c,4/q_c$. For $\alpha=0$ use the sign of $\beta$; for $\beta=-9\alpha\ne0$ it gives $B=-9A>0$, $q_c=2/5$. Both exceptional lines are covered. Independently at $|\beta|=6|\alpha|$ the homogeneous flat recipe has smaller bracket plus two at least $8/3$; beyond that boundary $B+5A>B/6$, $B-A>5B/6$. No uniform near-origin inference. At the origin the field equals a global NEC residual and Minkowski is an actual solution.

**Null lines and extensions.** Put $d\theta=dr/w$. For cosmology the optical geodesic uses unit spatial speed; for the wall use a unit timelike fibre geodesic. The scaled tangent $w^{-2}d/d\theta$ is affine. Both ends of $\int w\,dr$ diverge. On the flat conformal products use a straight null segment; on the sphere use a great circle. In the wall's Poincaré variables the fibre curve has $(t,Z_{\rm P})=(\tan\theta,\sec\theta)$; the spatial wedge map uses radius $Z_{\rm P}$ and angle $\theta$, giving a straight line in the conformally flat image. The hemisphere maps into the Minkowski diamond by the cylinder transformation since $|\theta|+\gamma_{\rm pole}<\pi$; the fields are smooth on the chart, no boundary values or surjectivity required. Time orientation is fixed by continuity. An AC future timelike competitor costs **strictly** more time than the spatial endpoint distance (compact subinterval, strict speed a.e.); not merely a geodesic comparison. The integrals are $-2\int Y\,dr/w$: (14) by the hyperbolic substitution and $-\pi(C-K)/(w_0\sqrt C)$ in (18), absolutely convergent, pointwise strictly negative. Normalizing the central observer replaces $k$ by $k/e_o$ and the measure by $e_o d\lambda$, so multiply the curved value by $w_0$; physical stress adds $1/\kappa$.

* Flat full cosmology: complete spatial slices and bounded conformal speed give Cauchy slices. Round **chart**: rays escape the equator in finite affine time and diamonds fail compactness. Full sphere: Cauchy and still achronal on the chosen line because the total angle $\pi\sqrt{K/C}<\pi$ avoids the antipodal cut. Not true for an unlimited static cylinder.
* Flat wall: finite optical slab, noncompact diamonds, but affine completeness. Curved **patch**: also noncompact diamonds and separate null incompleteness $\int^\infty dZ_{\rm P}/Z_{\rm P}^2<\infty$ at the Poincaré horizon. In the unwrapped quadric extension the line is at $\rho=0$, global time $\theta$; the optical sphere gives lower bound $|\Delta\theta|$ for every spatial competitor. The lifted wall still lacks global hyperbolicity at the optical boundary. Identifying time would invalidate the argument.
* All geodesics of both flat models and both full extensions continue: fibre parameter derivative $w^{-2}$ and $-\varepsilon\dot r^2=E-E_f/w^2$ are bounded; at finite affine time the base acceleration stays bounded and the complete fibre has continued data (quadric equation $\mathcal Q''=E_f\mathcal Q$ in fibre parameter). Smooth proper extension would exhibit finite first exit along a normal segment. For continuous extension use [19 Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) **only** for the globally hyperbolic timelike-complete full cosmologies. For static domains use [25 pp. 4–7 Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=4). The slab and intersection of open hemispheres admit star-shaped normal domains by linear or positive-sine interpolation, so future one-connectedness holds. A fixed prefix saves optical time $\delta>0$: for unbounded elapsed time $s_o$ the distance grows at least as $w_*\sqrt{2s_o\delta-\delta^2}$, for bounded time near any optical boundary reserve $\delta/2$ to wait at the diverging lapse. This proves distance divergence in both orientations, not that each timelike path has infinite length. Excludes both timelike boundaries and hence proper continuous extensions in the stated category. Neither cut is thereby inextendible.

**Quantifier trap.** For the separate full-flat result at $\alpha=0$ one needs $S=G$ everywhere. Otherwise $\alpha=\beta=0$, $S=0$, $w=\cosh t$ refutes it. On shell $(4\beta H^2-2)H'\ge0$ prevents upward passage through any two interior levels for positive $\beta$. Reaching either threshold forces exponential decay of $w$ at one end, inconsistent with nonzero constant $w\dot t$ and an affine real line. Thus $H'\le0$ for either sign, and the same argument excludes either nonzero sign of $H$. No averaging assumption here.

## 6. R10v12M5 · Scale, transfers, energy conditions and physical meaning

**Signs and units.** In $c_{\rm light}=\hbar=1$, $G_N=\ell_P^2$, curvature and absorbed stress scale as length to power $-2$, physical stress as $-4$, both coefficients as $+2$. The trace is $\alpha\Box R-\beta E_4/2$ since the Weyl tensor vanishes. [3 (28)–(32)](https://arxiv.org/pdf/0910.5925v2) has the opposite third tensor, not an entire state law. [12 (2.3)–(2.9), (2.16)–(2.18), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d,2a)$, hence coefficients in $d_0$ units $(1,1),(6,11),(12,62)$ or $(-18,62)$ per real conformal scalar, Dirac, vector. No nonempty list has nonpositive Euler weight. Full Lorentzian matter term $+\eta\int\sqrt{-g}R^2$ with stress minus twice inverse-metric variation gives $+2\eta H^{(1)}$, so $\Delta\alpha=-12\kappa\eta$. The switch down by $30d_0$ per vector needs **negative** $\Delta\eta=-1/(1152\pi^2)$ per vector to compensate it. Distinguish the trace ambiguity [10 §2 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1), the action convention and the state. An assignment share $c_{\rm sh}$ leaves $G-(1-c_{\rm sh})Q_1=S_{\rm res}+Q_3+c_{\rm sh}Q_1$. It is not a new total. Equal Euler count alone means 62 real scalars per vector, not the same theory.

**Simultaneous bounds, not samples.** $Y''/Y=2\nu^2(3\xi-1)$ costs $4D_\star\nu^2$, not the central $2D_\star\nu^2$. At zeros impose the undivided condition. For definite sign on the line a hyperbolic comparison in both directions gives the first-rate bound; it fails for $1+r$ on a cut or $\sin r$ through zeros. With $f_R=1-2AF$, $J=f_R-2BX$ the infima are obtained on the **closed** endpoint interval, not necessarily attained. Direct endpoints:

| family | $\mathcal C_R,\mathcal C_Y$ | $\inf f_R,\inf J$ |
|---|---|---|
| flat | $6D_\star h^2\max(p,2),4D_\star p^2h^2$ | $1-2\max(a_\star p,2a_\star),1-2\max(a_\star p,2a_\star+b_\star)$ |
| curved | $12D_\star C,4D_\star C$ | $1-2\max(A(C+K),2AC),1-2\max(A(C+K)+BK,(2A+B)C)$ |
| scalar saturation | $(36-9\sqrt6)/5,(8+3\sqrt6)/5$ | $1-4b_0,1-6b_0$ (about $.06969,-.39546$) |
| vector saturation | $7.44,2.48$ | $.52,-.72$ |

For (17) the centre alone forces costs $>3,>4$; for (20) $24BK=q_c+7+10/q_c$ and rate cost a third of this. At $\alpha=0$ these are $18,6$ with the amplitude an **unattained** supremum, $f_R=1$, $\inf J=-2$. In general (4) on that ray a negative average requires some positive $Y$ and $BX\ge1/2$, so amplitude $>6$, not a general rate bound. At the weak-centre journal control $K=1/2$, $B=1$, the leading residual is $4(K+Y_0)Y_0^2r^2$, not strictly positive at zero. The homogeneous alternatives have first-coefficient costs $48,256/3$, minimum $f_R=-15$ flat, or Euler costs $96,32$ and $J(0)<-3$ curved; multiply by the maximum-to-relevant coefficient ratio. The flat $J$ zero is finite only for $B/A<-11/6$; curved $f_R$ crosses or touches at finite radius exactly for $1/32<A/B\le1/24$.

Optimizing flat weak brackets requires equal positive products at the intersection $p_\star=1+\sqrt{2/3}$ of $p(3-p)$ and $1+p(2p-3)$, $b_0=1/[2p_\star(3-p_\star)]$. The outer regions cost at least six in amplitude; left of the intersection the rate derivative has sign $2-3p$ in the active range and to the right both costs grow. Strict profiles only approach these minima. The slow control $p=1/5$, $A=B=1$, $h^2=2$ gives $24,8/25$ and floors $-7,-11$; no joint pass. Curved weak brackets give $BC\ge(3+x_c)/[4(1+x_c)]>1/2$, joint floors six and two only limiting. Variable $x_c$ requires $B>A,B+3A>0$, with $BC$ infimum $1/[2\min(1-A/B,1+3A/B)]$, attained only for positive $A/B$ and $x_c\ge(B-3A)/(B+A)$. Planck costs multiply by $G_N/D_\star$: both below one need at least **3472 scalars** or **136 vectors** on the two saturations; tuned (20) needs $N_s+11N_D+62N_v>6480\pi$, homogeneous scalar flat $N_s>30720\pi$. Large counts do not shrink the active dimensionless costs.

**Transfer.** The Hessian boundary term $-2AF'/w$ vanishes at both ends. Positive integrated residual requires some $J<0$, not necessarily a crossing. The flat weight gives $\langle\xi\rangle=p/(3p+1)$, hence $-373/27,-421/27$ for transfer and residual relative to the negative total at $p=8/3$, $A=B$, $a_\star=3$. At $p_\star$, equal products $6/25,1/3$ straddle the integral threshold but neither passes transferred NEC. Setting $B=0$ only in the transferred formulas makes curved endpoints incompatible. Flat requires $3/2<p<3$ and $2a_\star p\min(3-p,2p-3)\ge1$. Then $f_R<0$ except at $p=2,a_\star=1/4$ where it vanishes identically. Joint equality costs $3,4$ with original NEC require $0\le b_\star\le1/4$, residual bracket $4b_\star\xi$. Zero transferred integral need not mean zero residual integral. At the scalar and vector saturations $\langle J\rangle=0$ but transferred shares $(9-\sqrt6)/50,589/925$ are positive; both assigned pieces average negatively.

**Energy ledger.** Digits in NEC/WEC/DEC/SEC order, 1 global pass, 0 failure somewhere, ? not implied, a letter a condition. Inserting $(\Pi,N)$ gives density $\Pi$ or $N-\Pi$; after NEC the remaining tests are signs of $(\Pi,2\Pi-N,3N-2\Pi)$ or $(N-\Pi,N-2\Pi,2\Pi-N)$. Integration of $\Pi'=-3HN$ gives the quadratic in §6.4. I used endpoints **and interior convex minima**; e.g. static (20) WEC has boundary value proportional to $(3q_c-4)(q_c-2)$ up to $q_c=\sqrt8$, then a positive interior minimum, whereas DEC uses the centre quadratic $q_c^2-10q_c+8$. A negative limiting value already fails at finite points.

| tensor and setting | cosmological | static |
|---|---|---|
| general law, residual | 1??? | 1??? |
| general law, total, model, transfer, separate pieces | ???? | ???? |
| Minkowski zero control, all | 1111 | 1111 |
| $G,T^Q$ separately, witnesses | 0000 | 0000 |
| $Q_1$ | 1111 iff $A=0$, else 0000 | same |
| $Q_3$ | 1111 if zero, 1001 for $B<0$, 0000 for $B>0$ | 1111 if zero, 1110 for $B<0$, 0000 for $B>0$ |
| transferred on (21), otherwise | 1110, else 0000 | 1001, else 0000 |
| residual (17) or homogeneous flat | 1aab | 1cde |
| residual (20); homogeneous curved | 1001; 1001 | 1fg0; 1110 |
| residual curved equality or flat double-cut equality | 1110 | 1001 |
| slow controls | 1001 | 1110 |
| flat $p_\star$, equal products $b_0\le b_\star<1$ residual | 1110 | not asserted |

Here a: $b_\star\le1$; b: $b_\star\ge1$ and $3N_0\ge2\Pi_0$; c: $b_\star\ge1$ and $N_0\ge\Pi_0$; d: $A<0$; e: $b_\star\le1$; f: $q_c\le4/3$ or $q_c\ge2$; g: $q_c\le5-\sqrt{17}$ or $q_c\ge5+\sqrt{17}$. Static fibre-null equality cannot rescue a negative crossing direction. $T^Q_{kk}\le G_{kk}$ implies magnitude dominance only where $G_{kk}<0$, not in tensor norm. For the cylinder $G$ is 1111, radiation pieces are 1111 iff the corresponding coefficient sum or individual coefficient is nonnegative, else 0000. For residual and transfer the first three require respectively $(\alpha+\beta)/w^2$ or $\alpha/w^2$ at most $1/2$, SEC at most zero; rate cost zero. On strict witnesses $\psi'=\sqrt N$, potential $\varepsilon(\Pi-N/2)$ gives the residual by conservation. The field approaches each finite endpoint in a variable $e^{-\nu|r|}$ with nonzero leading derivative there, allowing smooth potential extension. Endpoint potential curvature $\varepsilon\nu(3h_\infty-\nu)$ distinguishes $7/2$ from $8/3$ but is no stability test. Without this construction or another realization keep the word **residual**.

## 7. State contrasts, source checks and prior objections

**Scalar bridge.** [24 Defs. 1.1–1.2, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6) applies to the oriented, causally convex, globally hyperbolic strip; conformal wave intertwining and test weight $w^3$ preserve the ordered positive two-point function. Positive delta and future minus past acting on test two gives positive sine divided by frequency, hence **minus** $i$ times that kernel in the ordered difference. Reverse the clock by transposing. In [31 v2 (6),(9),(21)–(23),(28),(56),(68),(70)–(71),(109),(136)](https://arxiv.org/pdf/gr-qc/0512118v2#page=9) take mass zero, coupling $1/6$, half square positive spacelike, no optional finite term. Follow the expanded tensors, not the inverse-variation sign labels. The $+2gv_1$ of (70) becomes $-gv_1$ after using the field trace and the mixed derivative $\nabla^2[\mathcal W]/2-[\nabla^2\mathcal W]$. [29 v2 Thm 2.1 and App. (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25) has the $1/3$ equation-of-motion improvement at dimension four; do not transplant a printed full-square coefficient in place of the vacuum normalization.

For the two normalized lengths with potentials $Z,(X+2Y)/4$, raising a normalized Jacobi length with potential $Z_s$ to power $k_s$ gives fourth coefficient $k_s(Z_s''/40+Z_s^2/120)+k_s(k_s-1)Z_s^2/72$. Using $-3/2,-2$ gives $[\mathcal W]=-F/6$ and $120[\mathcal W_{;tt}]=-6F''+17X^2+30XY+11Y^2$. With $720 v_1=-6F''-18HF'-12XZ$ this yields $8\pi^2\rho=(6HF'-3FY+3X^2)/360$ including the turn, precisely $(d_0,d_0)$ after absorption. The scalar logarithm as a whole is constrained, not each coefficient separately. A common fixed prescription on a time-spliced auxiliary cosmology fixes the traceless radiation constant from the reference collar.

[34 pp. 3–6, 8–11 (1)–(3),(8)–(10),(19)–(23), Thm 1](https://arxiv.org/pdf/2112.15050v2#page=9) has opposite box, one massless field, zero moments, $k_2=0$ at conformal coupling. The constraint bracket over $w^2$ is $(2HF'-FY)/2$, giving $\alpha=k_1/k_4=d_0+2\kappa(3c_3^{\rm fin}+c_4^{\rm fin})$, $\beta=k_3/(2k_4)=d_0$. Positive scale, $k_1\ne0$, initial constraint, data in an actual flat past (the $t_i,t_f$ wording matters) give interval existence, not whole-axis control. At rest $-k_1(w'')^2/2=0$; nonzero third derivative yields quadratic contact and otherwise uniqueness gives a constant. This is not the saturation with added positive $\Lambda=3\alpha H'(0)^2$. Independent centered copies add stresses under the specified common prescription, not by a multiplet theorem there.

[5 (2.13), (3.1), (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=16) reverses both third tensor and coefficient. At $K/C=13/37$ the products $\alpha C=3/25,\beta C=31/50$ make both brackets zero, $\Lambda/C=57/50$. The rejected upper constant-curvature root describes an **end**, not the varying interior. [26 (2)–(4),(14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) uses $+---$ and quotes $11/(240\pi^2w^4)$; [33 (7),(13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) gives Euclidean cylinder energies $37/240,11/120$ with flat reference zero. Absorbed densities $222,132$ in $d_0/w^4$ units differ by prescription, not occupation. Holding geometry fixed, changing $\alpha$ alone gives opposite curved endpoint changes ($-522/185,6/5$ on the switch), not a second residual-NEC match. Equal increments $\delta$ alone permit the round radiation tail $6(C^2-K^2)\delta$ and $\Delta\Lambda=-3C^2\delta$; the flat power $1<2/p_\star<2$ prevents it there. By [30 (6),(20)–(24), Thm 3.1](https://arxiv.org/pdf/2007.14311v2#page=5) the constant spherical harmonic has frequency one; $6((37/13)^2-1)/1440=5/169$ gives the added one-particle probability. Each added scalar changes from vacuum 0000 to 1110; the constant stays positive iff $N_s<38N_v$. Nonnegative radiation alone is 1111, negative is 0000 even with a constant. For nonnegative radiation plus a constant NEC holds, WEC and DEC iff constant nonnegative, SEC iff nonpositive. Neither scalar increment nor positive constant supplies the required negative total null sum. At both original saturations residual 1110, total, model, transfer and each assigned term 0000 separately.

**Earlier requests, by scope.** I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), the [closeout](../../logs/20270101T140003Z.md), [later tests](../../logs/20270101T150003Z.md) and [moving tests](../../logs/20270101T160003Z.md) as objections and evidence, not authority (SHA-256 prefixes `4003a69e8c58, f7b883ed0645, a41b855f84c3, 59afba69ec97, 94ab71e0541b`). R10 refers to A01 only.

* R10a, R10v4P4, S01c/7: [9 v1 (6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=4) has opposite mixed difference to the radial null projection; transformation and trace dictionaries for the Euler symbol differ ($2a$ vs $-2a$ before unit conversion in the respective comparison). Keep the reduced difference only after the box subtraction, no logarithm continuation through a zero. [18 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) requires positive action derivative, not positive $J$ by definition.
* R10b, v8M1, v9E1: retain the separate field equation (§5). R10c, P4.1, v4P3, v9M1–2: signed cover and strict normalization pass. R6, P3, v6M2, v9P3 extensions, S01b/3/4: distinction of cuts, affine line and full extension passes. R2, P1, v4M1, v5M1, v9M2.1, v10M1/P1, S01a/1/6, S10b/6: accept §6 scales with the weak-centre correction confined to its journal test. v7E1/M2, v8M2 pass as restricted optimizations. v4P2, v5P1, v6P1/E2, v7M1 pass for transfer, not arbitrary action splittings. R5, P2, v6P4, S01d/2/5: residual and scalar scope as above. v10M3/P4: $|D|^3$ at exponent 18 is only twice continuously differentiable, and a single diamond avoids the second image when $\gamma_{\rm sep}<2\pi-|\Delta T|$; no additional glued-state or smooth extension result used. v10M4/P5: retain net-share qualification.
* v5P2/2a, v6P2, S11b.3: accept only the stated limiting-root and scale comparisons. v8M3/P1/P3 and v9E2: physical transport passes, unrestricted positivity and normalization remain qualified (§3). v5P2b, v6P3, v7P1, v8P2, v9P2, v10P2/P3, A13c.5c: normalized scalar and one-slot derivative pass. v8E1, v9P1/E3/E4 and v6E1/A01m.4a: accept rest criterion and round increment within hypotheses. Later .16–.19b: polynomial extrapolation alone insufficient, divergence, ordering and mixed derivatives checked separately above.
* v4M2/P1, S11b.1/2/4: [16 p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) and [20 pp. 1954,1957–58 (3)–(9),(32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) separate perturbative predictivity from a fourth-order law. Keep the match $6(\alpha_S+\beta_S),-\gamma_S$ at (9) **only**. S11b.2a–f respectively: cylinder entries $-18,-6,3$ give $-2\beta_S$ rather than $-6\beta_S$; one contraction leaves Ricci square in the trace; the missing product is not itself conserved; unit lapse conceals the difference; mixed lapse term printed with a cubic not quartic denominator; Hessian determinant $-3/64$ at lapse two and unit speed and scale. Printed discrepancies, not proposed repairs. [17 v1 (2.4),(3.4)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=16) reduces radiation equations with velocity division; expanding (3.12) retains the minus unlike (3.14). Check the journal. [21 v5 (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13) is a convention comparison, not a state derivation. [2 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses smearing, not this single line.
* S11a/1, S10.9, v9P3 sources: I read the actual [22 p. 2695 lower correction](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) scan, digest `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. Terminal glyph is strictly $>3$ for **his** ratio in (3.3); initial-time and symmetric-bounce probability correction, not ANEC. Full [4,11,14,23] and journal versions of [17,31] unavailable through the attempted publisher PDF routes; [15] DOI page not full equations. Leave those edition checks **open**. [29] preprint only; [13] background, not authority for any tensor calculation.
* R7/R19, S10a/2: [changed FRW v11 §§3.1–3.3,5.1,5.3](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/frw-classification.md), `007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12`. Under full flat global residual NEC and two-sided null completeness its staticity region includes $\alpha=0$ or $\beta+9\alpha\le0$, with $\alpha\le0$ replacing equality under WEC/DEC. Its $261/127$ to $2.47975$ amplitude comparison uses mixed Ricci and a different admissible set, not the optimum above. Ratios of suprema for our profiles are $4\nu/(3\sqrt3),2\nu^2$, not pointwise ratios. Its slow drive has small such ratios but $Y(0)=0,Y''(0)=6/\alpha^2$ and huge amplitude; its zero-residual and forced branches are not our positive constant. Use a shared synthesis, not duplicate priority claims. R3/R4 and R11–18, S02–05/08 are sibling matters, not discharged here.
* R9, S10c/3/10: [1 Condition 1, §III](https://arxiv.org/pdf/0705.3193v2#page=2) needs valid semiclassical self-consistency. [6 (3)–(5)](https://arxiv.org/pdf/2510.13971v2), [7 Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2) already address flat total averages: here integrating by parts yields $-2\int H^2 dr/w$. [8 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2) pairs cosmologies and walls in an Einstein–scalar problem. Contribution here is signed-law compatibility, not a controlled counterexample to [1], a warp result or first negative flat average.

## 8. R10v12M6 · Formal and provenance bounds; individual dispositions

**Partial, retain hold.** Against the [anonymous pinned export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) I compared all nine files, including seven hashed inputs, to the local export. SHA-256 for [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`, [Main](../proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Matching prefix 1–242 and target 253–257 versus 6094–6098. Line 258 in Challenge is a hole, not evidence. Both directly import Mathlib. Statements is an import-only library root. In Challenge 13–64 compare the expanded curvature contraction, raised Hessian and wave, not a variational gloss. Lines 103–134 impose nonzero null tangent, affine ODE on all reals (regularity bootstraps by the smooth system), and AC rivals on compact intervals strict a.e. (constant extension outside the interval suffices). Lines 154–173 use signature by congruence, timelike $dt$, smoothness, symmetry and conservation. Lines 181–221 impose one global conformal map with positive **domain** factor, not onto, full residual NEC over all null vectors, separate stress conditions, all 16 equations, trivial additional condition, universal quantifiers and whole-line Integrable as an antecedent, not a cutoff limit. In Main 2621,4353,5949,6066 and 6099–6114 the generic nonzero-$\alpha$ and nonzero-$\beta+9\alpha$ route, two curved routes and origin suffice. Only first conjunct `MasterConjecture.m2_iff` is invoked. Do not close the stronger WEC gap $\alpha<0,0\le\beta\le-6\alpha$ or certify strictness, necessity for a profile, rates, integrals, extensions or physics via this declaration.

Toolchain Lean v4.35.0; request, resolved Mathlib and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` match the public [tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0). Checked all inherited URL/revision pairs against [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. [Lake resolver](https://github.com/leanprover/lean4/blob/v4.35.0/src/lake/Lake/Load/Resolve.lean#L566-L613) can compare a commit request against tag-valued inputRev; this explains a possible warning, not the actual historical cache. Local manifest `26b1a37393c2`, comparator `1994cadc9786` (Challenge/Main, named target, nanoda; propext, Classical.choice, Quot.sound only), hash list `30785f55bdb3` and receipts `8877653300bc`. Internal audit 84 failed $-15$ with warning; submission 85 reported successful, neither in receipts. Exported plain 67 and paranoid 71 accepted exit 0, 2026-12-11 21:57:51 and 22:05:24 UTC respectively; nanoda and lean-default, latter also leanchecker-paranoid, lean4lean, con-leche, con-ron. Static read **only**, no proof call. Require original warning, ordering, build and verifier records and independent clean pinned replay.

Public path histories for [Challenge](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [Main](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) start together Dec 12 at 09:11:40 UTC, **after** public paper v2 at 05:42:53. [Paper path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md) chronological commit/digest prefixes I obtained for v2–11: `09bb91e9/a0352f9f, fdf8f323/fd5c12dc, 8eb2cebf/b2d70111, d5ee6057/c8a150b0, 59de0c08/caa958eb, 946e26e2/664596b2, 1fd4175b/c2f337d4, a5a6d528/dcdfcf3b, 5d636a6c/260521d8, bdc3f1ae/77d85355`. No public v1 there. Internal reconstruction from a 27,940-byte initial write plus five spans to 28,098 bytes `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` is reported, not independently replayed. v3 inventory is not a review pair. Early approval, subsequent holds, interrupted roles and later substitutions are not endorsements of these bytes.

I compared the original v11 `77d8535576ff3e5aafd09ef9f05cd8d51670ff79384185f813cb35992300e558`, [19](anomaly-classification.review19.md) `747a30755a2654c13fb66899367aea5be89d8b2310bfcbf6fd8c8f75e7061d02` and [20](anomaly-classification.review20.md) `8430c82d525e2b4581c0dd6728520b4d8627cdb2a4e3a83605c8471be74e052c`. Here each entry has prefix **R10v11**.

| ID | disposition on v12 | ID | disposition on v12 |
|---|---|---|---|
| M1 | accept necessary correction and rough wave, §2 | P1 | accept separated prescription, not massive total |
| M2 | accept static transport, §4 | P2 | accept crossed slot and finite signs, §4 |
| M3 | accept moving and waist series | P3 | accept directed limit only; state gate persists |
| M4 | accept scalar single-slot reduction | P4 | accept ordered commutator and scalar finite sign |
| M5 | accept signed geometry and costs, §§5–6 | P5 | accept counts and action shift, §6 |
| M6 | accept coefficient map, no fixed universal finite term | P6 | accept changed FRW comparison only, §7 |
| M7 | open normalization, historical records and replay | P7 | open absolute observable, editions and human review |
| E1 | accept radial solutions | E2 | accept mixed derivative and static constants |
| E3 | accept nonstatic reflection test | E4 | accept wording correction only; private v1 not replayable |
| E5 | accept fourth jet, §4 | E6 | accept local timelike tail curl only, §3 |

**R10v12M7 · minor notation.** R10-C1/P4, v4M3/P5, v9M3, v10M2, S10d/e/7/8: numerical abstract, notation and numbered citations substantially met. Reserve $s$ for time separation rather than also using it for the dimensionless slack of (17); use a separate dummy for the log sum rather than the slice label. No numerical conclusion depends on these local collisions. R1/R10d, v6M1/v8M4, S10.4/S12b remain partial. R8, S10.5, S12a/c: require independent physical assessment on matching bytes plus a human specialist; this correctness report cannot supply either. Keep the **submission hold** even if all directed tests pass.

## 9. Executed independent calculations

I ran each block separately by spawning **`node -`** with the environment set to `PATH=/usr/bin:/bin` only (shell equivalent: `env -i PATH=/usr/bin:/bin node -`), source on standard input, no libraries or external data, exit 0 for each. These are my calculations, not execution of any repository or linked script. Code-local names below do not extend the manuscript notation. First block: integral jets with $a=1$ at the event, 0 time index in the connection test, Lorentz traces, signed base first in the second test. Small exact integers or binary halves within exact Number range. The basis check tests a linear contraction identity; the profile grid is **not** proof for arbitrary metrics or jets.

~~~js
'use strict';
const I=[0,1,2,3], e=[-1,1,1,1], d=(a,b)=>+(a===b), g=(a,b)=>e[a]*d(a,b);
const tr=f=>I.reduce((s,i)=>s+e[i]*f(i),0);
function eq(a,b){if(a!==b)throw Error(a+' != '+b)}
function test(H,Z,c3,c4,k){
 const X=H*H+k,Y=Z-X,H1=Z-H*H,Z1=c3-H*Z,Z2=c4-2*H*c3+(2*H*H-Z)*Z;
 const X1=2*H*Y,X2=2*H1*Y+2*H*(Z1-X1),F=X+Z,F1=X1+Z1,F2=X2+Z2;
 // Lowered Riemann in a time-parallel, spatially normal frame
 const R=(a,b,c,l)=>(a*b*c*l?X:Z)*(g(a,c)*g(b,l)-g(a,l)*g(b,c));
 const Ric=(a,b)=>tr(i=>R(i,a,i,b));
 const r1=(a,b)=>d(a,b)*(a?Z1+2*X1:-3*Z1),r2=(a,b)=>d(a,b)*(a?Z2+2*X2:-3*Z2);
 // subtract the two connection terms Gamma^l_(u a) for a covariant pair
 function rot(t,u,a,b){return u===0?0:-(a===0?t(u,b):d(a,u)*t(0,b))-(b===0?t(a,u):d(b,u)*t(a,0))}
 const dr=(a,b,u)=>u?H*rot(Ric,u,a,b):r1(a,b);
 function dd(a,b,u,v){ // derivative v last, including slot u
   if(!v)return u?H1*rot(Ric,u,a,b)+H*rot(r1,u,a,b):r2(a,b);
   return H*(rot((i,j)=>dr(i,j,u),v,a,b)-(u?d(u,v)*dr(a,b,0):dr(a,b,v)));
 }
 const pair=(a,b,u,v)=>tr(i=>tr(j=>R(a,i,j,u)*R(b,i,j,v)));
 const box=(a,b)=>tr(i=>dd(a,b,i,i));
 const anti=(a,b,u,v)=>dd(u,a,b,v)-dd(u,b,a,v); // derivative of 12 v_[ab]u
 eq(tr(i=>Ric(i,i)),6*F);eq(box(0,0),3*Z2+9*H*Z1-12*H*H*Y);
 const j24=4*dd(0,0,0,0)+2*Ric(0,0)**2+2*pair(0,0,0,0);
 const v24=-box(0,0)-6*F*Ric(0,0)+3*tr(i=>Ric(0,i)**2)-tr(i=>pair(0,0,i,i))/2;
 const sum48=j24-v24+9*Z2; // 48(T2+V2), common scalar geometry cancels
 for(let i=1;i<=3;i++)for(let j=1;j<=3;j++){
   const L=3*dr(i,0,j)+dr(j,i,0)-dr(j,0,i),Lt=3*dd(i,0,j,0)+anti(i,0,j,0);
   const prod=pair(i,0,0,j)+pair(i,0,j,0), sym=dd(i,0,0,j)+dd(i,0,j,0);
   const mix=anti(i,0,j,0)+anti(i,0,0,j);
   eq(prod,-2*Z*X*d(i,j));eq(mix,(F2-H*F1)*d(i,j));
   eq(sym,2*(H1*Y+2*H*(Z1-X1)-H*H*Y)*d(i,j));
   const m=-6*H*X*d(i,j)-L,n=-Lt+H*L+2*sym+prod+mix; // 12 M0, 24 M1
   eq(m,(-6*H*X-Z1-4*X1)*d(i,j));eq(n,2*(H*Z1-Z*Z)*d(i,j));
   eq(m,(6*H*(X-2*Z)+2*X1-Z1)*d(i,j));
   eq(3*n,(sum48+18*H1*(X-2*Z))*d(i,j)+3*H*m);
   if(i===1&&j===1&&H===1&&Z===2&&c3===-1&&c4===5&&k===1)console.log('moving',m,n,sum48);
 }
 // base first; static has one timelike fibre. Rebuild both tensors.
 for(const s of [1,-1]){
   const sig=[-s,s,1,1], eig=I.map(i=>I.reduce((a,j)=>a+(i===j?0:s*(i*j?X:Z)),0));
   const sc=eig.reduce((a,b)=>a+b),sq=eig.reduce((a,b)=>a+b*b,0);
   const h=I.map(i=>-6*(i?H*F1:F2)),b=h.reduce((a,v)=>a+v);
   const tensors=[eig.map(v=>v-sc/2),eig.map((v,i)=>2*h[i]-2*b+sc*sc/2-2*sc*v),
                  eig.map(v=>12*v*v-8*sc*v-6*sq+3*sc*sc)]; // last scaled by 12
   const base=[3*X,s*(18*F*Y-36*H*F1),-36*s*X*X],nulls=[-2*Y,12*s*(F2-H*F1+2*F*Y),48*s*X*Y];
   tensors.forEach((t,i)=>{eq(sig[0]*t[0],base[i]);for(let j=1;j<=3;j++)eq(s*(t[j]-t[0]),nulls[i])});
   eq(3*X1+3*H*nulls[0],0);eq(-72*s*X*X1+3*H*nulls[2],0);
   eq(s*(18*(F1*Y+F*(Z1-X1))-36*(H1*F1+H*F2))+3*H*nulls[1],0);
 }
}
let count=0;for(let H of [-2,0,1,3])for(let Z of [-3,-1,0,2,4])for(let c3 of [-1,0,3])for(let c4 of [-2,0,5])for(let k of [0,1,3]){test(H,Z,c3,c4,k);count++}
console.log('jets, signed blocks',count,2*count);
// Basis of unprimed jets, not assumed symmetric; reciprocity swaps only in primed jets
for(let r=0;r<64;r++){
 const U=(i,j,k)=>+(16*i+4*j+k===r),M=j=>tr(i=>U(i,i,j)),N=j=>tr(i=>U(i,j,i));
 const T=j=>2*tr(i=>U(j,i,i)),v=j=>-2*M(j);
 const Zp=(j,i,c)=>-6*U(j,c,i)+2*U(j,i,c)+U(j,c,i)-U(i,j,c)-g(i,c)*v(j)/2+g(j,c)*v(i)/2;
 for(let j of I)eq(tr(i=>Zp(j,i,i)-Zp(i,i,j)),4*(M(j)+N(j))-3*T(j)/2+v(j));
}
console.log('free-index jet basis',64);
~~~

Observed stdout:

~~~text
moving -9 -14 21
jets, signed blocks 540 1080
free-index jet basis 64
~~~

Second block: exact BigInt arithmetic with weight-one scale 120, divisibility checked. No reflection assumption, normalized reference units, regular part through weight four. The common products are expanded in even powers up to fourth order, multiplying by $W_b s^4$ before subtracting. Negative powers must cancel separately. The two finite components are computed **before** testing their sum or difference. Rows in order: moving, pure fourth, cylinder, round and flat de Sitter. Columns are **360 times** the full magnetic, pole magnetic, differentiated-log magnetic constants, $b_B,b_E,\rho_{\rm curl},6(b_B-b_E)$. The 180-jet grid is a separate finite regression, not an error bound or a Lean certificate.

~~~js
'use strict';
const check=(x,y)=>{if(x!==y)throw Error(x+' vs '+y)};
// Exact homogeneous jet scaling. Division only at verified integer multiples.
const div=(x,n)=>{check(x%BigInt(n),0n);return x/BigInt(n)};
const L=120n,Q=L**4n;
function parts(h,z,j,l,k){
 let [H,Z,A,D,K]=[BigInt(h)*L,BigInt(z)*L**2n,BigInt(j)*L**3n,BigInt(l)*Q,BigInt(k)*L**2n];
 const X=H*H+K,Y=Z-X,P=Z-H*H,F=Z+X,Z1=A-H*Z,Z2=D-2n*H*A+(2n*H*H-Z)*Z;
 const X1=2n*H*Y,X2=2n*(P*Y+H*(Z1-X1)),F1=X1+Z1,F2=X2+Z2;
 // inverse warp polynomial and even moments of 1/a,1/a^2,1/a^4
 const u=-H,v=H*H-div(Z,2),t=-(H**3n)+H*Z-div(A,6),f=H**4n-div(3n*H*H*Z,2)+div(H*A,3)+div(Z*Z,4)-div(D,24);
 const q=u*u+2n*v,r=2n*f+2n*u*t+v*v;
 const m=div(v,12),n=div(f,80),i=div(q,12),o=div(r,80),p=div(2n*q+4n*u*u,12),y=div(2n*r+4n*u*(2n*t+2n*u*v)+q*q,80);
 // W, B, U, Z_b. D_r from initial tangent-space volume, not the mixed determinant
 const w=div(P,4),w4=div(D-4n*H*A+3n*Z*Z,192),b=-i,b4=i*i-o;
 const U=div(3n*(b-w),2),U4=div(3n*(b4-w4+w*w-b*w),2)+div(3n*(b-w)**2n,8);
 const z2=div(t,4)-H*b, Zsq=-2n*H*z2;
 const d0=div(-3n*i-div(q,2)+5n*(p+b),4);
 const d1=div(-3n*o-div(r,8)+5n*(y+b4+p*b),4)+2n*b*d0;
 const dr=d0+div(K,6);
 // (71)-(74), temporal and spatial full logarithm s^2 coefficients
 const bt=3n*Z2+9n*H*Z1-12n*H*H*Y,bs=-Z2-2n*X2-3n*H*(Z1+2n*X1)-4n*H*H*Y;
 const aux=div(-36n*(F2+3n*H*F1)+90n*F*F-12n*X*Z,720);
 const G=div(-18n*F2-bt+30n*F*Z-8n*Z*Z+2n*Z*(2n*X+Z),120);
 const vs=aux-div(bs+6n*F*(Z+2n*X),24)+div((Z+2n*X)**2n,8)-div(Z*Z+2n*X*X,24);
 const vt=-aux-div(bt-18n*F*Z,24)-Z*Z;
 const S=div(X,2),T=S-Z,S2=div(div(2n*(Z2+2n*X2)-3n*Z*(2n*X+Z)-Z*Z,12)+G-vs,2)-div(X2,16);
 const T2=div(Z*Z-div(Z2,2)-G-vt,2)-div(X2-2n*Z2,16);
 const M0=div(-6n*H*X-Z1-4n*X1,12),M1=div(H*Z1-Z*Z,12);
 // Multiply every component by W*s^4. Each array is coefficients 0,2,4.
 const a2=div(K,6)-4n*m;
 const full=[8n,8n*(a2-w),8n*(10n*m*m-4n*n-div(K*m,3)+div(11n*K*K,720)-a2*w+w*w-w4)];
 const tot=b4+U4+b*U;
 const pb=[8n,8n*(b+U)-2n*(K-4n*dr+H*H),8n*tot-2n*(Zsq-4n*d1+U*(K-4n*dr+H*H))];
 const lb=[0n,4n*S,4n*(S2+b*S)];
 const dyn=div(Z*Z+H*A,4)+4n*(w4+U4+w*U)+div(D-7n*Z*Z-4n*H*A-10n*H*H*Z,12);
 const pe=[8n,P-4n*(b+U)-2n*(2n*dr+H*H),dyn-4n*tot-2n*(Zsq+2n*d1+U*(2n*dr+H*H))];
 const le=[0n,2n*(S+T),-6n*(S2+w*S)+2n*(T2+b*T)+4n*M1+2n*H*M0];
 function reg(a,c){for(let j of [0,1])check(a[j]+c[j],full[j]);return full[2]-a[2]-c[2]}
 const B=reg(pb,lb),E=reg(pe,le),rho=div(3n*(B+E),2),scalar=6n*(B-E);
 check(180n*B,24n*Z*Z+37n*X*X-10n*X*Z+42n*H*F1);
 check(120n*rho,-21n*(F2-H*F1)-26n*X*Y-12n*Y*Y);
 check(10n*scalar,20n*(X*X+Z*Z)-6n*X*Z+7n*(F2+3n*H*F1));
 return [full[2]-8n*w4-full[1]*w+8n*w*w,pb[2]-8n*w4-pb[1]*w+8n*w*w,lb[2]-lb[1]*w,B,E,rho,scalar].map(x=>Number(div(360n*x,Q)));
}
for(let a of [[1,2,-1,5,1],[0,0,0,1,0],[0,0,0,0,1],[0,1,0,1,1],[1,1,1,1,0]])console.log(parts(...a).join(' '));
let cases=0;for(let h of [-3,-2,0,1,2])for(let z of [-1,0,2])for(let j of [-1,1])for(let l of [0,5])for(let k of [0,1,4]){parts(h,z,j,l,k);cases++}
console.log(cases,'splits');
~~~

Observed stdout:

~~~text
-64 1220 -1440 156 -324 -252 2880
-24 -24 0 0 -42 -63 252
44 0 -30 74 -46 42 720
44 302 -360 102 -102 0 1224
44 302 -360 102 -102 0 1224
180 splits
~~~
