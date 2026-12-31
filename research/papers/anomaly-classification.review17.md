# A01 · R10 v10 · Independent correctness review 17

<!-- review: correctness 260521d8424ecd7260f6af09911c80712f263accfc480e9078a0e56bef396dad -->

## Abstract and verdict

**Retain Theorem 1; hold external submission.** I computed the indicated SHA-256 on the 113,675-byte [ChartAuthorX draft](anomaly-classification.md). The result concerns the Einstein total on a two-sided complete achronal null geodesic with integrable contraction in an on-shell chart law. It does not require a complete chart or identify a quantum source. I find no missing coefficient ray, invalid reversal or counterexample to the revised staticity statement. The scalar and conditional vector saturation costs are respectively **2.791, 3.070** and **7.44, 2.48**; none of the violating profiles passes both subunit tests. The separate double has **zero on lines**, positive total on crossings, and at ratio 28 a compensated scalar share **−18/11** on a chronal crossing. Qualify the regularity exclusion at ratio 18 below.

SignedMathX, GPT-6.3 Astra, correctness agent, **not peer review**. Numbered sources follow [v10 references](anomaly-classification.md#references); sections and bare equation numbers refer to v10 unless otherwise identified. I ran only my own calculation below; no proof execution, clean replay, human sign-off or prior verdict assumed.

| Symbol | Meaning in this report |
|---|---|
| $G,S,T^Q,Q_1,Q_3$ | Einstein tensor, candidate total, model and its first and third contributions (1) |
| $S_{\rm res},S_{\rm tr}$ | $S-T^Q,S-Q_1$; $S=G$ only on shell |
| $r,w,\varepsilon,j,H,u,X,Y,F$ | base coordinate, warp, cosmological/static sign, slice index, $w'/w,j/w^2,H^2+u,H'-u,2X+Y$ |
| $\alpha,\beta,A,B,D_\star$ | input coefficients, their respective products with $\varepsilon$, maximum absolute coefficient |
| $\Pi,N,f_R,J$ | residual base and crossing-null entries, $1-2AF,f_R-2BX$ |
| $h,\mu,p,a_\star,b_\star,d_\star$ | flat end and transition rates, $\mu/h,Ah^2,Bh^2,D_\star h^2$ |
| $K,C,x_c,q_c,\xi,\nu$ | central inverse radius squared, curved rate squared, $K/C,(B+5A)/(B-A),\tanh^2(\nu r)$, transition rate |
| $\theta,\lambda,\mathcal I,\mathcal C_R,\mathcal C_Y$ | (11) conformal and affine coordinates, (13) total integral, §6.1 amplitude and pointwise derivative costs |
| $\ell_P,\kappa,d_0,\eta,N_s,N_D,N_v$ | Planck length, $8\pi G_N,G_N/(360\pi)$, full matter action coefficient, real scalar, Dirac and Maxwell counts |
| $b,\mathfrak r,s,h_d,x,q,a,\zeta,W$ | journal $-\alpha,\beta/b$, positive root of $s(s+3)=\mathfrak r$, $1/\sqrt\beta,t/\sqrt b$, oscillator, scale, conformal time, $1/a$ |
| $T,\chi,D_d,\rho,P_d$ | cylinder time, polar angle, $\cos T+\cos\chi$, flat spatial radius, conserved Euclidean momentum magnitude |
| $J_1,J_3,D_2,c_d$ | journal weighted moments defined in §7 below and assigned fraction of $Q_1$ |

## 1. Quantifiers, reduction and coefficient cover

**R10v9E1, R10b, v8M1.** §§1.1, 6.2 now require all sixteen field equations. Constant positive dust on Minkowski is in the zero law but not on shell; zero stress with $w=\cosh t$ is another off-shell member with a complete straight conformal line but $G_{tt}=3\tanh^2t$. On shell at $\alpha=0$ the inequality $(4\beta H^2-2)H'\ge0$ forbids upward passage between any two interior levels of the central band when $\beta>0$. Even touching either threshold traps the corresponding half-axis, giving exponential decay of $w$ at one end. This contradicts $w\dot t$ constant nonzero and both affine tails infinite. Now $H'\le0$ (immediate for $\beta\le0$); either nonzero sign again loses an end. No integrability assumption here. At the origin of Theorem 1 the conclusion instead follows directly from residual NEC, nonvacuously on Minkowski.

**R10c, R10-P4.1.** The normal/fibre sectional curvatures are $\varepsilon(H'+H^2),\varepsilon X$ by differentiating the connection in §2. Mixed Ricci has eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$ with multiplicities 1,3; mixed Hessian of $R$ has entries $-\varepsilon R'',-\varepsilon HR'$. For any such tensor with mixed entries $l,m$, its base and crossing entries are $-\varepsilon l,\varepsilon(m-l)$. Hence
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
Each basis tensor separately satisfies $\Pi'+3HN=0$ using $X'=2HY,F'=4HY+Y'$; no division at a turn. Every null contraction is its crossing entry times the squared normal velocity; fibre nulls saturate and a crossing direction always exists. This tests the full tensor law, not only the chosen line.

Flat substitution gives $H'''+3HH''+6(H')^2$. Nonnegative affine brackets require $Ap(3-p)>0$ and $B+Ap(2p-3)>0$; adding $A(3-p)(2p+3)>0$ to the latter gives $B+9A>0$. The displacement in (17) loses at most $9A s_{17}$ or $11|A|s_{17}$, less than half the margin, and the prescribed **$h\ell$**, not its square, gives both strict endpoints. Curved $X+Y=C$ gives (19) with endpoints $4C[(2+x_c)A+x_cB]-2,4C(B-A)-2$, hence $(q_c,4/q_c)$ in (20). Reverse **both** coefficients statically. Choose sign of $\beta$ on $\alpha=0\ne\beta$, opposite $\alpha$ on $\beta=-9\alpha\ne0$. Homogeneous endpoints are $26/3,\ge2/3$ including the seam, or $>2/3,>74/3$ outside. Necessity in Lemma 3 concerns only its powers.

## 2. Geometry and observer scale

**R6, S01b/.3/.4, R10-P3, v4P3, v6M2, v9M1 met.** The round recursion gives the open hemisphere, $D=\cos\theta+U_4>0$ and positive time derivative $(1+U_4\cos\theta)/(wD^2)$. The patch polar map gives the two middle differentials squared summing to $e^{2y}(dy^2+d\theta^2)$. In (12) the round path is a great circle; the patch speed is $\tan^2\theta-\sec^2\theta=-1$ and $y_{\theta\theta}=e^{-2y}t_\theta^2$. With $\dot r=1/w,\dot\theta=w^{-2}$ both acceleration equations cancel. The four images lie on straight null lines, not necessarily complete in the target. Integration of strictly timelike speed a.e. after smooth composition on the compact competitor image excludes every permitted shortcut. The warp floor supplies both affine ends. Substituting $\tanh(\nu r)$ in (13) gives the integrable weights $(1-T_f^2)^{1/(2p)}$ and $\sqrt{1-T_f^2}$ respectively, with $T_f=\tanh(\nu r)$; (14),(18) are strictly negative and absolutely convergent. A unit-energy observer contributes **one** factor $1/e_o$ after changing the measure; patch $e_o=e^y/w$, others $1/w$. At the waist the curved answer becomes $-\pi(C-K)/\sqrt C$, then divide by $\kappa$ physically. The original affine dimensions are length versus area.

* The hemisphere loses short outward rays and compact diamonds at the equator. The static wedge loses diamonds at its faces and a fixed-base fibre null ray $t=e^y$ in finite affine tail $\int^\infty dZ/Z^2$ at the horizon. Neither cut is complete, maximal or globally hyperbolic.
* The full round duration $\pi\sqrt{K/C}<\pi$ keeps every segment minimizing. On the **unwrapped** wall the line is $\rho_{\rm opt}=0,\tau=\theta$; the spherical optical map gives the same lower distance bound $|\Delta\theta|$. Periodic time would fail. Both extensions preserve the local tensors. Conserved fibre squared speed $E_f$ gives $-\varepsilon\dot r^2=E-E_f/w^2$ and bounded fibre clock speed. On finite intervals the base, acceleration and fibre parameter stay bounded; complete fibres (quadric equation $\mathcal Q''=E_f\mathcal Q$ and lift included) give continuation of every causal type, also for both flat models. A smooth proper extension would give a finite first exit in a normal neighbourhood.
* Complete spatial slices and conformal speed give Cauchy slices in both full cosmologies. [19, p. 1 Thm 1, p. 8 §3](https://arxiv.org/pdf/1704.00353v4#page=1) **assumes** global hyperbolicity and timelike completeness, at least $C^2$, to exclude continuous extension. Static diamonds escape, so use [25, pp. 3–7 §2.1, Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=4). The slab and the spherical intersection of open hemispheres have unique short minimizing arcs with star-shaped inverse exponential domains. For piecewise smooth timelike curves a fixed prefix surplus $\delta$ gives distance at least $w_*\sqrt{2s_o\delta-\delta^2}$ at unbounded elapsed time $s_o$; at finite time the ambient limit must be a boundary where the conformal multiplier diverges. Arrive $\delta/2$ early and wait. This proves distance divergence both ways, not optical completeness (Prop. 2.9 would not apply). No such conclusion for the patch.

## 3. Costs, sharpness and transfer

**R2, S01a/.1/.6, R10-P1, v4M1, v5M1, v7M2/E1, v8M2.** Along the geodesic base $Y''/Y=2\nu^2(3\xi-1)$; $4\nu^2$ is an unattained absolute supremum. The first ratio supremum is $2\nu$; ratios of suprema are instead $4\nu/(3\sqrt3),2\nu^2$. A uniform inequality at zeros forces $Y''=0$ there. For one strict sign on the entire axis compare $|Y|$ with the equal-data hyperbolic solution in both directions to bound its logarithmic slope by the comparison rate. On a rise the squared slope plus rate squared times squared height increases to a stationary point or a vanishing-slope sequence, giving the additional $1/\sqrt2$ bound against maximum height. A cut ramp or entire sine defeats the relative inference. These are not boosted-component bounds.

| Profile | $(\mathcal C_R,\mathcal C_Y)$ | $(\inf f_R,\inf J)$ |
|---|---|---|
| Flat powers | $6d_\star\max(2,p),4d_\star p^2$ | $1-2\max(a_\star p,2a_\star),1-2\max(a_\star p,2a_\star+b_\star)$ |
| Curved cosh | $12D_\star C,4D_\star C$ | $1-2\max(A(C+K),2AC),1-2\max(A(C+K)+BK,(2A+B)C)$ |
| (17) | $>3,>4$ | first negative for $A>0$, above one otherwise; second negative |
| (20) | $q_c+7+10/q_c\ge7+2\sqrt{10}$, one third thereof | $1-2\max(3AK,4AK),-(q_c^2+q_c+2)/(2q_c)$ |
| (20), $A=0$ | $18,6$; amplitude range $[27/2,18)$ | $1,-2$ |
| Homogeneous flat / curved | $(48,256/3)D_\star/\lvert\alpha\rvert$ / $(96,32)$ | $-15,\min(-15,-11-6B/A)$ / $1-8\max(3A/B,4A/B),-15-32A/B$ |
| Slow $p=1/5$ / small $p$, $a_\star=b_\star=1/p$ | $(24,8/25)$ / $(12/p,4p)$ | $(-7,-11)$ / $(1-4/p,1-6/p)$ |
| Flat equal optimum shape / curved equality | $(12b_\star,4p_\star^2 b_\star)$ / $(12BC,4BC)$ | $(1-4b_\star,1-6b_\star)$ / $(2x_c/(1+x_c),-6AC)$ |
| Both cost equalities after (21) | $3,4$ | $0,-2b_\star$ |

These are affine endpoint calculations, not sample extrema. In the flat outer ranges feasibility forces $b_\star\ge1/2$. Otherwise $3/2<p<3$ and maximizing both brackets at fixed maximum product gives $2d_\star\min(p(3-p),1+p(2p-3))\ge1$. Until the intersection both optimized costs decrease (derivative-cost slope sign $2-3p$), then increase. The tight tail forces both products maximal at $p_\star=1+\sqrt{2/3}$, $b_0=1/[2p_\star(3-p_\star)]$. Strict brackets give infima, not attained minima. Not derivative-only optimization.

**R10v9M2, M2.1 met.** Combining curved inequalities forces $BC\ge(3+x_c)/[4(1+x_c)]$, equality at $AC=BC-1/2$. Varying height requires $B>A,B+3A>0$ since the positive centre factor $2A+(A+B)x_c$ must increase to a positive limit. Conversely approach one then scale. At fixed $a_c=A/B$, the smaller of $1-a_c,2a_c+(1+a_c)x_c$ has supremum $\min(1-a_c,1+3a_c)$, attained precisely for $a_c>0,x_c\ge(1-3a_c)/(1+a_c)$ in the open interval. The reciprocal half gives the stated infimum. At $A=0$ any negative integral in (4) needs $Y>0$ somewhere, forcing $BX\ge1/2$ and amplitude strictly above six. The derivative floor two is **not** general: [A01f.2–3](../../logs/20261231T070003Z.md#a-slow-round-bounce) has $K=1/2+d^2$, $Y=d^2\operatorname{sech}^2(dr)$, $K\le X\le(\sqrt K+d)^2<.6$ by $(\sqrt X)'\le Y$ on the positive side. Comparison with the equal-data cosh gives duration below $\pi$, $0<-\mathcal I\le4d\sqrt K$, costs approaching $(6,0)$, $f_R=1$, $1-2(\sqrt K+d)^2\le\inf J\le-2d^2$. Residual 1110, total/model/transfer/third 0000, first zero. **R10v10M1, journal minor:** in .3 at allowed $K=1/2$ the centre has $N=0$, not $N>0$. Keep weak NEC there. The lower envelope has integral $\sqrt2$ on the half-axis and the cosh upper comparison gives the stated limiting bound $\pi/(12\sqrt{2K})$; no certification of grid maxima.

**R10v4P2, v5P1, v6P1/E2, v7M1.** The affine Hessian of $f_R$ integrates to zero since $-2AF'/w$ vanishes at both ends; bounded brackets and (13) give absolute convergence. Residual weights $J$, transfer weights $f_R$; strict positive residual average requires some negative $J$, not a zero. Everywhere negative $f_R$ gives positive transfer. The flat mean $p/(3p+1)$ gives $-373/27,-421/27$ for the two ratios at $(8/3,3,3)$. At $p_\star$ the reciprocal of twice the mean $F/h^2$ lies between $6/25$ and $1/3$, both below the tail NEC threshold. Same law, different metrics. Dropping $B$ only in transfer makes the curved brackets incompatible and gives (21) flat. The controlling factors $2p-3$ below two and $3-p$ above give strict costs above three and four except at $p=2,d_\star=a_\star=1/4$; restoring $4b_\star\xi$ forces $0\le b_\star\le1/4$. There $f_R=0$, no division; the residual integral is positive except at zero.

## 4. Matter tests

**R5, S01d/.2/.5, R10-P2, v6P4.** NEC/WEC/DEC/SEC order, 1 global, 0 fails somewhere, ? not determined, brackets denote conditions. After NEC the remaining tests are $\Pi,2\Pi-N,3N-2\Pi$ or $N-\Pi,N-2\Pi,2\Pi-N$ respectively, substituting each tensor's entries. Static density is $N-\Pi$. A negative null projection orders contractions, not tensor norms.

| Tensor | Cosmological | Static |
|---|---|---|
| $G,T^Q$ separately on admitted $Y>0$ witnesses | 0000 | 0000 |
| Zero tensors and Minkowski dust | 1111 | 1111 |
| Residual (17) or homogeneous flat | $1,[b_\star\le1],[b_\star\le1],[b_\star\ge1\land3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\land N_0\ge\Pi_0],[A<0],[b_\star\le1]$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Homogeneous curved or slow residual | 1001 | 1110 |
| Curved equality or flat joint equality residual | 1110 | 1001 |
| Equal-positive flat $p_\star$, $b_0\le b_\star<1$, residual | 1110 | not this example |
| Transfer satisfying (21) / other flat or curved powers | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on admitted powers/coshes | 1111 if absent, else 0000 | same |
| $Q_3$ there, $B<0,=0,>0$ | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| General residual / $G,T^Q,S_{\rm tr},Q_1,Q_3$ separately | 1??? / ???? | same |

I get $\Pi_\xi/h^2=-3L/2$, $N/h^2=p(1-\xi)L$ flat. For $p>2$ the SEC and static density tests are concave for rising $L$, decreasing otherwise. For positive $A$ the DEC gap decreases or is concave with positive centre; for negative $A$ the base starts negative and falls. Transfer has gap endpoints $2p[1+a_\star p(2p-3)],6$. Slow cases use increasing $mN-2\Pi$ for $m=1,3$ even at slope $-16/25$. Curved static WEC minimizes at the centre up to $q_c=\sqrt8$, with sign $(3q_c-4)(q_c-2)$; beyond it the vertex numerator is at least $15/4-2$. DEC minimum has sign $q_c^2-10q_c+8$. The individual third entries are $3BX^2,-4BXY$; the first supplies the negative flat waist contraction or changes sign on (19) unless absent. Strict endpoint positivity permits $\psi'=\sqrt N,V=\varepsilon(\Pi-N/2)$ and by conservation $V_{,\psi}=\Box\psi$. Analytic end displacement in $e^{-\nu|r|}$ has nonzero linear term, yielding smooth extension and limiting curvature $\varepsilon\nu(3h_\infty-\nu)$. This is a tailored scalar, not one potential for all metrics or a division at a zero.

## 5. Primary-text and physical checks

**R2, S10b/.6, S11b.3.** [12, p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d,2a)$, i.e. $d_0(N_s+6N_D+vN_v,N_s+11N_D+62N_v)$, $v=12$ dimensional or $-18$ zeta/point-splitting as quoted. Nonempty lists give positive $\beta$, not necessarily positive signed $B$. Full Lorentzian $+\eta\int\sqrt{-g}R^2$ changes physical stress by $2\eta H^{(1)}$ since inverse variation gives $-H^{(1)}$ and stress uses minus twice. Thus $\Delta\alpha=-12\kappa\eta$, half for the half action [21, p. 13 (2.9)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13); [10, pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) takes the negative Weyl derivative. Lower $\eta$ by $N_v/(1152\pi^2)$ to compensate the downward switch. Multiply both costs by $G_N/D_\star$ for bare Planck tests: tuned (20) requires weighted Euler count above $6480\pi$, homogeneous scalar flat $N_s>30720\pi$. These are not perturbative estimates.

**R10v8E1, v9P1/E3 met.** [34, pp. 3–6 (1)–(3),(8)–(10), pp. 8–10 (19)–(23), Thm 1 and proof](https://arxiv.org/pdf/2112.15050v2#page=9) uses opposite box, same signature, cosmic dots after conformal primes. With massless conformal coupling, zero moments, $k_2=0,k_4=6/\kappa$, its high bracket is $F''+3HF'$ and constraint bracket divided by $w^2$ is $(2HF'-YF)/2$. Thus $\alpha=k_1/k_4=d_0+2\kappa(3c_3+c_4)$, $\beta=k_3/(2k_4)=d_0$, $\eta=-(3c_3+c_4)/6$. Positive initial scale and $k_1\ne0$ give a regular trace ODE; the constraint propagates **if imposed**. At rest it gives $-k_1(w'')^2/2=0$ and no restriction on $w'''$. Nonzero third derivative gives quadratic contact of $H$ with coefficient $w'''/(2w)$; zero gives staticity by uniqueness. No higher crossing. Compare their numerical inflections pp. 20–21 Fig. 8, not a whole-axis proof. Their state assertion uses a flat past (use $t_i$, not the later $t_f$ sentence, and finite switch times). At the v10 scalar minimum $\Pi=3\alpha H'^2=\Lambda>0$ instead. This is not their unforced solution.

**R10v5P2b, v6P3, v7P1, v8P2, v9P2.** [24, pp. 3–4 Defs. 1.1–2, CLoc; pp. 6–9 Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=6) supports oriented globally hyperbolic strip transport, weight one on fields, inverse smearing $w^3$. I inspected the rendered [31 v2 p. 4 (6),(9)](https://arxiv.org/pdf/gr-qc/0512118v2#page=4), [pp. 8–9 (56)–(57),(60)–(64),(68),(70)–(71)](https://arxiv.org/pdf/gr-qc/0512118v2#page=9) and [p. 17 (136a,b)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17): **raised** indices in both denominators, plus $Dg_{ab}v_1/2$ inside (70). Use expanded operators, not positive inverse-variation labels. With their (2)–(3),(21)–(23),(28),(32),(76),(101)–(111), use $-iG^F$, half signed squared separation and pole $1/(8\pi^2\sigma_g)$. The mixed derivative is half the diagonal Hessian minus same-slot derivative; its latter trace is $RW_s/6-6v_1$. Thus net metric correction $-g v_1$ after simplification, trace $2v_1$ before dividing by $8\pi^2$, yielding $(\Box R-E_4/2)/(2880\pi^2)$. Euler and Weyl variations at conformal flatness leave both higher-square variations one third of the scalar-square one; (143) cancels, (144) finite shifts set to zero. The time-only splice keeps isotropy, so $w^4\Delta\rho$ constant and zero in the flat past gives equality via unchanged metric and kernel germs. [29 v2 pp. 5–6 (6)–(7), p. 8 Thm 2.1, pp. 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25) literally gives $-1/(2\pi^2 s_g)$ rather than the positive flat $1/(4\pi^2 s_g)$; the $1/3$ parameter cannot repair it. PDF issue checked; final editions and specialist assessment open.

**R10v5P2/P2a, v6P2/E1.** [5, pp. 9–10 (2.13),(3.1), fn. 1, pp. 14–16 (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=14) has opposite third tensor with opposite prefactor, lists spin one, sets the extra gravitational term to zero. At $x_c=13/37$, $(\alpha C,\beta C)=(3/25,31/50)$ both brackets vanish, $\Pi=57C/50$. Density $3X-\Pi$ and trace $4\Pi-6F$ match, not just the trace. Upper asymptotic root rejected there at fixed $\Lambda$; scalar lower root still lacks a fixed-shape classical limit. Floors $(.52,-.72)$ and $(.069694,-.395459)$ require respectively 136 vectors and 3472 scalars for both bare Planck tests below one. At both saturations residual 1110, $G,T^Q,Q_1,Q_3,S_{\rm tr}$ separately 0000. Weighted means $1/4,p_\star/(3p_\star+1)$ give Euler shares $589/925,(9-\sqrt6)/50$. The vector switch gives endpoints $(-522/185,6/5)$; flat first-coefficient changes move both together. Matching additional radiation kills the linear curved tail, hence equal shifts $\delta$ with $\rho_\star=6(C^2-K^2)\delta$, $\Delta\Lambda=-3C^2\delta$; the flat noninteger exponent excludes it. Added scalars require $N_s<38N_v$ for positive new constant and mean occupation $5/169$ per scalar from [30, pp. 2,5–7 (6),(20)–(24), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5), frequency one and volume $2\pi^2$. This is a difference only. Nonnegative radiation 1111, negative 0000 even with a constant; with nonnegative radiation WEC/DEC require nonnegative net constant, SEC nonpositive. On the cylinder $G$ 1111, radiation terms 1111 iff their individual density nonnegative else 0000; residual/transfer first three tests iff $(\alpha+\beta)/w^2$ or $\alpha/w^2\le1/2$ respectively, SEC iff corresponding ratio nonpositive. Costs $6D_\star/w^2,0$, multipliers $1-2\alpha/w^2,1-2(\alpha+\beta)/w^2$; large radius passes but loses achronality beyond the antipode.

**R10v8M3/P1/P3, v9E2/P3.** [32, pp. 3–4 (2.1)–(2.4), pp. 11–12 Defs. 3.8–9, Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) gives weight $-2$, hence $w^2 f$ extended by zero, trivial first and second cohomologies. Its $J^\mp$ support prevents identification by verbal order. Use [27, pp. 3–8 (6),(22)–(24),(29)–(31), M1–4,(36),(38), remark (d)](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) on both sides: $+---$, negative de Rham wave operator, $-i$ past minus future on test two. The field-strength difference with zero past/future data vanishes, leaving exact gauge. Compact sphere, trivial first homology, uniform spectral weight within each transverse eigenspace, and two common Cauchy collars with potential bisolutions fit [27 pp. 9,12 (67)–(69), pp. 22–23 Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1#page=22).

[35, pp. 5–6,24–25 Appendix B](https://arxiv.org/pdf/1307.1632v6#page=24) has real bilinear tests, infinite volume in B.1 and a Hilbert pairing construction. The [080002 correction](../../logs/20261231T080002Z.md#physical-maxwell-subtraction-on-conformally-flat-germs) matters: real diagonal nonnegativity is weaker than complex positive type (determinant $-1/4$ in v10). For a step between full Cauchy spheres, $f=d\chi_s,b_s=\delta_g f$ are compact and $db_s=P_1 f$. Either mixed sign forces zero scalar diagonal, while retarded minus advanced applied to $b_s$ is one. An integral-one second test gives the positive-type product bound $\ge1/4$. Thus the contradiction needs that stronger positivity and the full scalar CCR, not physical positivity alone [36 pp. 18–20 (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=20). No sign transfer or Maxwell no-go. A germ subtraction with assigned coefficients is not their independent determination.

[33 pp. 3,5 (7),(13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) yields Euclidean $wE_0=37/240,11/120$, absorbed coefficients 222,132. [26 pp. 5,8 (2)–(4),(14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) has positive time signature and matches 132 numerically. Fixing 222 creates spurious +90. [28 pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) extends a net with representation and cyclic invariant vector, not a stress. **Hold** a single normalized local conserved Lorentzian observable, trace on all splices and Ward cancellation if gauge-fixed.

## 6. Prior art, companion and certificate

* **R9, S10c/.3/.10, S11b.4.** [1 pp. 2–3 (1), Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity and requires self-consistency well below Planck curvature. [2 §I.C pp. 5–6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses perturbation and transverse smearing. [3 pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives $\bar I=H^{(1)},\bar H=-H^{(3)},\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ and a prescribed second-order profile, not the residual test. [6 p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes bounded curvature; [7 pp. 4–5 (2.1)–(2.6), Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=4) takes full flat/open slices, null completeness and independent endpoints. Our flat boundary vanishes, giving $-2\int H^2/w$. No propulsion or pipeline result.
* **R10a, S01c/.7, v4P4.** [8 p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses potential and slice sign. [9 pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3) has the opposite mixed difference to the crossing contraction. The box-subtracted reduced slot gives $a$, trace $-2a$, local transformation $2a$. Do not allege an error in (15) or continue a logarithm through zero. [18 pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive action derivative, opposite displayed scalar sign. [12 pp. 8–9 (2.16),(2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes radiation by pole regularity and has $C=K$.
* **R10v4M2/P1, S11b/.1/.2a–f.** [16 p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from small corrections. [20 scan pp. 1954 (3)–(9),1957–58 (32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) gives $6(\alpha_S+\beta_S),-\gamma_S$ only in (9); reduced closed solution $K=C=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. Cylinder entries $-18,-6,3$ yield $-2\beta_S$ versus $-6\beta_S$. Single final contraction leaves Ricci square in the trace and divergence defect $d(R^2/12)$ on conformally flat metrics. Rendered (39) mixed lapse denominator is cubic versus quartic from squared proper acceleration. The difference contains $(n-1)\dot n$, invisible at first variation at one, but the clock Hessian along $(\dot w,n)$ gives $4w\dot w^2(n^{-3}-n^{-2})=-1/2$ at unit scale and speed, lapse two. [17 v1 p. 7 (2.4), pp. 13–16 (3.4)–(3.15)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) includes vacuum in closed radiation, opposite third entry, divides by velocity after (3.8), and expands the minus in (3.12) as plus in (3.14). Hold authoritative reconciliation.
* **S11a/.1, S10.9.** Rendered [22 lower notice p. 2695 (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) reads $\beta/\alpha>3$ in his notation, initial-time lower limit and finite probability of symmetric bounce, not ANEC. Direct PDFs [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and publisher versions of 16,17,20 returned 401; [15](https://doi.org/10.1016/0370-2693(80)90670-X) not PDF. Unchecked originals, no priority claim. [13] background only.

**R7, S10a/.2.** Rehashed [FRW v9](frw-classification.md) public `237a178c5` and local `fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4`. §§1,3.1–3.3,5.1,5.3 (9)–(11) map its $(a,U,f,F,D,\kappa)$ to $(w,F,f_R,J,S_{\rm res},\eta)$ and Majoranas to $2N_D$; reverse switch −90. Its amplitude includes Ricci products and its derivative norms are ratios of suprema. Whole-axis full flat staticity with global residual NEC and one two-ended null geodesic uses $\alpha=0$ or $\beta+9\alpha\le0$, WEC/DEC instead $\alpha\le0$ or that wedge. The end proof uses translated means, not assumed limiting jets. Positive-coefficient family A stays expanding by negative energy and has zero residual; its equal-weight costs include amplitude 12 and $\inf J=-5$. Its logarithmic clock gives Euler fraction $5(\beta/\alpha)/(6\beta/\alpha+14)$, not the saturation or a stopped trajectory. No import of [past segments](../../logs/20261231T220003Z.md) as full-line claims. I checked the comparison, not every companion optimization. Share cosmology exposition; retain distinct static signs and chart geometry.

**R1, R10d, v6M1, v8M4, S10.4.** All nine [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) files fetched and byte-matched locally. Seven input hashes match SHA256SUMS; [receipts](../proofs/anec-m2-iff/receipts.json) digest prefix `8877653300bc4723`. [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`, Main `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Equal lines 1–242 and 253–257 versus 6094–6098. Challenge 258 is a hole. Main 6099–6114 invokes 2621,4353,5949,6066 with the right exceptional signs. Only first conjunct; partial WEC clauses do not certify the tables, strictness, integrals, optimizations, extensions or states.

Challenge 13–64 matches expanded tensors, 103–134 all-real affine ODE with nonzero null tangent, compact AC competitors strict a.e., whole-line integral. Smooth bootstrap and constant extension outside the compact interval justify the prose. 154–173 congruence forces invertibility, timelike time covector, symmetry and conservation; 181–221 universal metric/stress/curve, all equations, integrability antecedent, trivial extra predicate, domain conformal factor and one map not required onto, both stress conditions and global all-null test. No radiation restriction. Lean v4.35.0, Mathlib request/resolved/reported export `56a005855ea17e0b0958f73ec801ae140b0a1679` (inputRev v4.35.0); resolved plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63. Statements only imports Mathlib, a library root not imported by either principal file. Comparator `1994cadc9786` selects Challenge/Main `MasterConjecture.m2_iff`, nanoda, only Classical.choice, Quot.sound, propext. Reported audit 84 (−15, revision warning) → submission 85 **internal-only, not replayable**. Exported 67 plain then 71 paranoid accepted exit 0 Dec 11 21:57:51 and 22:05:24 UTC, nanoda/lean-default plus leanchecker-paranoid, lean4lean, con-leche, con-ron in paranoid. [Statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) backfilled together Dec 12 09:11:40. Historical cache, warning resolution and independent replay remain open.

**Evidence order.** [History](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md) rehashed in order: v1 52415e1b report 1 only; v2 09bb91e/a0352f9f, favorable 2 followed by holds 3–4; v3 fdf8f32/fd5c12dc inventory; v4 8eb2ceb/b2d70111 reports 5–6; v5 d5ee605/c8a150b0 7–8; v6 59de0c0/caa958eb 9–10; v7 946e26e/664596b2 11–12; v8 1fd4175/c2f337d4 13–14; v9 a5a6d52/dcdfcf3b [15](anomaly-classification.review15.md) `32504123b364`, [16](anomaly-classification.review16.md) `8c807b5ea920`. V10 local, not in returned public history. Rehashed [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [070003](../../logs/20261231T070003Z.md) 7cda394fda16, [080002](../../logs/20261231T080002Z.md) eccf68498b42, [090003](../../logs/20261231T090003Z.md) 493ade8dbc78 and [220003](../../logs/20261231T220003Z.md) 62436fb89234. Primary PDF prefixes [31,34,35,36] respectively 676f41aac1dc, e0620ece5640, 2b8d4d5e3d3f, 3e579a80745d.

**R10-C1/P4, v4M3/P5, v9M3, S10d/.7/e/.8:** scope, numerical abstract, numbered sources and distinct distribution glyph met. **R10v10M2 minor:** add $a_c=A/B$ to the key alongside $x_c$; defined in text. R3/R4/S10.1 and sibling R11–19/S02–05/S08 not closed here. **R8, S10.5, S12a–c:** require matching independent physical assessment and calculation, human curved-spacetime QFT assessment and clean pinned replay. No automatic release.

## 7. Separate journal supplement, not v10 or a certificate

[230003](../../logs/20261231T230003Z.md) bytes 1–7542 SHA-256 `ab2cfa1a787fc0ee11f6ff189e719a7348ffb52c88ff149eae3d27460d45f36d`, 7543–10385 `9b6dc0ce7d96a677286e43993e9f79882856d78144a95f5ed1d3ca966a7d737e`, both verified.

**R10v9E4, A13c.8b–h.** Substituting $\sqrt b H=q^2$ in the dimensionless zero-density constraint yields $-4q^3[q''+3q^2q'+(q-\mathfrak r q^5)/4]$. No division at stops. Simple zeros of nontrivial $q$ and conservation give the trace by continuity. Energy $q'^2/2+q^2/8-\mathfrak r q^6/24$ decreases by $3q^2q'^2$ per unit $x$; after strict loss the central sublevel is compact and only the origin remains invariant in zero dissipation. With $q=L\cos\varphi,2q'=-L\sin\varphi$, $(L^{-2})'=6\cos^2\varphi\sin^2\varphi+O(L^2)$ and $\varphi'=1/2-3L^2\cos^3\varphi\sin\varphi+O(L^4)$. Period averaging then integration by parts with bounded oscillatory primitives give $L^{-2}=3x/4+O(\log x)$, infinitely many stops and $a\sim a_*x^{2/3}$. Past unstable exponent $s/\sqrt{\mathfrak r}$ gives a convergent analytic parameter series by inverting the linearization at positive integer multiples starting at two (bounded inverses, polynomial majorant). With $y=e^{h_dt}$, $a=y(1-dy^s+\cdots)$, subtraction of the conformal primitive constant gives $h_d\zeta=-1/y+dy^{s-1}/(s-1)+\cdots$, hence $P'(0)=-ds/(s-1)$. The half is past null incomplete. Tidal term scales as affine distance to power $s-2$, giving $C^2$ cutoff 10, local $C^4$ continuation at 10,18 or $\ge28$ by analytic continuation for integral powers or de Sitter matching above four; nonintegral next derivatives fail on that ray.

**R10v10M3 · qualify “does not work classically” at 18.** Reflection uses $|D_d|^s$ at a regular seam with $\sin T<0$. It is analytic for even $s\ge2$, at least $C^4$ for $s>4$, and **not $C^3$** for $s=3$. Thus the reflected $C^4$ set is indeed 10 or $\ge28$. But the expanded equation itself needs only continuous Ricci and twice differentiable scalar curvature. Here $R=6(2H^2+\dot H)=12h_d^2+O(|D_d|^3)$ with convergent series in $|D_d/\sin T|^3$ at $s=3$, hence $R\in C^2$. All terms of (1) still exist continuously and agree pointwise by continuity. Do not infer failure of that weaker equation from a metric third-derivative jump. This does not give smooth stress, the smooth chart law or a state.

**A13c.8i–j.** $T\pm\chi$ are nondecreasing along future causal curves by the sphere distance bound. This gives causal convexity and no recrossing. Finite interior limits continue; the two boundary values of $T+\chi$ force crossing of $T=-\pi/2$ exactly once. Poles inside are regular. In either diamond the large-scale end is infinite in affine/proper time; zero momentum timelike curves also take infinite small-end time. For $P_d>0$, spatial velocity in $\zeta$ differs from its limiting unit vector by integrable $O(a^2)$; bounded transverse offset gives $\rho+\zeta$ finite and converging angles. The compactified velocities are bounded, including angular ones since $d\mathrm{angle}/d\zeta=O(\zeta^{-2})$. In fact $|d(T-\chi)/d\lambda|\to P_d h_d^2$ from $2\arctan(\zeta-\rho)$; the other diamond reverses both this coordinate and clock. Thus the crossing is transverse with **equal** momentum magnitudes in the matching units. Bounded acceleration in a regular collar gives continuation. Seam generators have affine density proportional to $\csc^2\chi$ and both infinite ends. This proves causal completeness, not a spacelike theorem; [19 Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) applies even at $C^4$ given the separate Cauchy proof.

A straight null trajectory takes cylinder time $\pi$ in each diamond: its two endpoints are antipodal by the null arctangent limits, also for nonzero impact parameter. Crossing segments longer than $\pi$ admit timelike shortcuts inside by causal convexity. Seam segments have length equal to distance below $\pi$ and are the only lines. The induced screen radius $1/h_d$ is constant; equivalently the conformal factor along the generator is proportional to $\csc\chi$, so conformal Ricci contraction $2-2(\log\csc\chi)''+2((\log\csc\chi)')^2=0$. Constant scalar there kills the affine Hessian; all model pieces vanish **on contraction**, not as tensors.

At unit momentum the one-side total is $-2\int W\dot H\,dt=2\int W(h_d-H)H\,dt>0$ because $W(H-h_d)$ vanishes at both ends. Past integrability requires $s>1$, future integrand $O(t^{-5/3})$; clocks reversed do not subtract a side. Each complete crossing gets twice the one-side value at common unit momentum. No achronal violation. Zero residual 1111; $G=T^Q,Q_3=S_{\rm tr},Q_1$ each 0000 by $\dot H>0$ just after a stop with $0<2\beta H^2<1$. At a nonzero extremum of $q$, $Y=0$ but $q'''=-3q^2q''\ne0$, so the pointwise second test fails too. Put $y_d=\sqrt\beta H,v_d=\beta\dot H$. Energy gives $v_d^2\le\mathfrak r y_d(1-y_d)^2(y_d+2)/3$. Thus $12\le\mathcal C_R\le12+6\sqrt{\mathfrak r}$, $f_R\ge1-2/\sqrt{\mathfrak r}$, $\inf J=4/\mathfrak r-1$ on the open halves for $\mathfrak r\ge10$ by subtracting the past limit and factoring $1-y_d$. Not sample extrema.

**A13c.8k conditional, smooth even joins only.** [30 pp. 4–5 (11)–(12),(19)–(24)](https://arxiv.org/pdf/2007.14311v2#page=5) directly gives the claimed cylinder kernel: frequencies $n+1$ starting at one, positive-frequency damping, denominator $8\pi^2(\cos(\Delta T-i0)-\cos\gamma)$. Restrict this ground state to the causally convex region, then transport by the single smooth positive factor using [24 Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=6). This covers the seam without gluing independently chosen states. The flat separation identity fixes both factors; reversed local clock requires conjugate ordering, not an orientation-reversing application of [24]. Equivalently use a future local time $-\zeta$ and reflected scale; the time-only flat splice still works. With $\beta=d_0$ and $\eta=(d_0+b)/(12\kappa)$ the coefficient is $-b$. Equality on open halves extends smoothly for the specified prescription; $G_NR\to4320\pi$ at one field. No independent specialist or arbitrary-scheme result.

**A13c.8l–m · signed shares confirmed.** Define $(J_1,J_3,D_2)=\int W(\dot H,H^2\dot H,\dot H^2)dt$. Crucially $WH$ diverges at the horizon. Instead integrate $W(H^m-h_d^m)$, $m=1,3$, obtaining $\int WH(H^m-h_d^m)=mJ_m$. Then $\int W\dddot H=\int WH\ddot H=J_3-D_2$. The stated decay makes all retained integrals absolutely convergent. In the density equation cancel $h_d-\beta h_d^3$ **before** separating terms. Null and density give respectively
$$
J_1=(4\alpha+2\beta)J_3+2\alpha D_2,\qquad J_1=(8\alpha+3\beta)J_3-3\alpha D_2.
$$
Hence $5\alpha D_2=(4\alpha+\beta)J_3$, $5J_1=(28\alpha+12\beta)J_3$. The Euler share of $-2J_1$ is $5\mathfrak r/(6\mathfrak r-14)$, and adding fraction $c_d$ of the first term adds $c_d(\mathfrak r-14)/(6\mathfrak r-14)$. Ratios survive joining. At 10 and 28 the Euler shares are $25/23,10/11$. Scalar $c_d=-\mathfrak r$ gives $\mathfrak r(19-\mathfrak r)/(6\mathfrak r-14)$, so $-18/11$ at 28. Vector $9\mathfrak r/31,-6\mathfrak r/31$ give cleared numerators $\mathfrak r(29+9\mathfrak r),\mathfrak r(239-6\mathfrak r)$, zero of the latter at $239/6$. **R10v10M4, notation:** keep $G$ Einstein; write $G-(1-c_d)Q_1=Q_3+c_dQ_1$ rather than saying $G$ includes a finite term. No new vector state. Every assigned sum fails NEC somewhere: for $c_d>0$ use the rising side just after a stop, for $c_d<0$ the falling side just before, and for zero the third term alone. No share defined on generators (zero denominator).

## 8. Independent runnable calculation

Executed in isolated JavaScript eval; standalone command **`node -`** with this block on stdin, no packages or files. Sorted monomial strings represent polynomials in $H$ and its successive derivatives (`h,i,j,k,l`) and slice term `u`; $u'=-2Hu$. Start at sectional curvatures derived in §1, compute mixed tensors before projection. `t` in substitutions is the hyperbolic tangent. JS numbers and strict zero comparisons, not a kernel proof. Last integration is RK4 in $b=1$ units with approximate inward initial data and $a(0)=1$ on $[0,120]$ only; columns are exponent, step, sign changes, direct total, positive bulk and endpoint-corrected defect. Final exact integer-cleared moment tests normalize $J_3=-5$; columns ratio, Euler, scalar, two vector assignments. No trajectory extrapolation.

```js
{
'use strict';
const ck=x=>{if(!x)throw Error('disagreement')};
const poly=x=>typeof x==='string'?{[x]:1}:typeof x==='number'?{'':x}:x;
function sum(...p){const out={};for(let f of p)for(let [k,v] of Object.entries(poly(f)))out[k]=(out[k]||0)+v;return out}
function prod(...v){return v.reduce((p,q)=>{const o={};for(const [i,a] of Object.entries(p))for(const [j,b] of Object.entries(poly(q))){const k=[...i,...j].sort().join('');o[k]=(o[k]||0)+a*b}return o},{'':1})}
const neg=p=>prod(-1,p),sq=p=>prod(p,p),diff=(a,b)=>sum(a,neg(b));
let checks=0;const eq=(a,b)=>{ck(Object.values(diff(a,b)).every(x=>x===0));checks++};
function D(p){let t=[];for(const [k,v] of Object.entries(poly(p)))for(let i=0;i<k.length;i++)t.push(prod(v,k.slice(0,i)+k.slice(i+1),({h:'i',i:'j',j:'k',k:'l',u:prod(-2,'hu')})[k[i]]));return sum(...t)}
const X=sum('hh','u'),Y=diff('i','u'),F=sum(X,X,Y),Z=sum('i','hh');
for(let s of [-1,1]){
 const cur=(i,j)=>i===j?0:prod(s,i*j===0?Z:X);
 const ri=[0,1,2,3].map(i=>sum(...[0,1,2,3].map(j=>cur(i,j))));
 const R=sum(...ri),Q=sum(...ri.map(sq)),U=ri.map((_,i)=>prod(-s,i?prod('h',D(R)):D(D(R)))),box=sum(...U);
 eq(R,prod(6*s,F));
 for(const [g,a,b] of [[1,0,0],[0,1,0],[0,0,1]]){
  const M=ri.map((r,i)=>sum(prod(g,diff(r,prod(.5,R))),
   prod(a/6,sum(prod(2,diff(U[i],box)),prod(.5,sq(R)),prod(-2,R,r))),
   prod(b,sum(sq(r),prod(-2/3,R,r),prod(-.5,Q),prod(.25,sq(R))))));
  const P=prod(-s,M[0]),N=prod(s,diff(M[1],M[0]));
  eq(P,sum(prod(3*g,X),prod(s*a,sum(prod(3,F,Y),prod(-6,'h',D(F)))),prod(-3*s*b,sq(X))));
  eq(N,sum(prod(-2*g,Y),prod(2*s*a,sum(D(D(F)),neg(prod('h',D(F))),prod(2,F,Y))),prod(4*s*b,X,Y)));
  eq(sum(D(P),prod(3,'h',N)),0);
  eq(sum(...M),sum(prod(-g,R),prod(-a,box),prod(b,diff(prod(1/3,sq(R)),Q))));
  for(let curved of [0,1]){
   const z=diff(1,'tt'),m=curved?'c':'m',rate=curved?'c':'r',u=curved?prod('K',z):0;
   const hh=prod(rate,'t'),ii=prod(rate,m,z),jj=prod(-2,m,'t',ii),kk=prod(2,sq(m),diff(prod(3,'tt'),1),ii);
   const val=sum(...Object.entries(N).map(([k,v])=>prod(v,...[...k].map(i=>({h:hh,i:ii,j:jj,k:kk,u})[i]))));
   const lo=curved?sum('cc','cc','K'):prod('m',diff(prod(3,'r'),'m'));
   const hi=curved?neg('cc'):prod('m',diff(prod(2,'m'),prod(3,'r')));
   eq(val,prod(diff(ii,u),sum(-2*g,prod(4*s*a,sum(prod(z,lo),prod('tt',hi))),prod(4*s*b,sum(sq(hh),u)))));
  }
 }
}
console.log('polynomial identities',checks);
const p=1+Math.sqrt(2/3),b0=1/(2*p*(3-p));
for(const [a,b,z,n] of [[b0,b0,p,1],[3/25,31/50,1,62]]){
 const costs=[12*b,4*b*z*z];console.log([...costs,1-4*a,1-4*a-2*b,Math.ceil(Math.max(...costs)*360*Math.PI/n)].map(x=>x.toFixed(7)).join(' '));
}
function test(s,dt){const r=s*(s+3),h=1/Math.sqrt(r),eps=1e-4;
 let V=[Math.sqrt(h)-eps,-eps*s*h,1,0,0];
 const rhs=([q,v,a])=>[v,-3*q*q*v-(q-r*q**5)/4,a*q*q,-4*q*v/a,2*(h-q*q)*q*q/a];
 const step=(v,k,c)=>v.map((x,i)=>x+c*k[i]);
 const bd=([q,v,a])=>2*(h-q*q)/a;const start=bd(V);let stops=0;
 for(let i=0;i<120/dt;i++){
  const A=rhs(V),B=rhs(step(V,A,dt/2)),C=rhs(step(V,B,dt/2)),D4=rhs(step(V,C,dt));
  const old=V[0];V=step(V,A.map((x,j)=>x+2*B[j]+2*C[j]+D4[j]),dt/6);if(old*V[0]<0)stops++;
 }
 console.log(s,dt,stops,V[3].toFixed(9),V[4].toFixed(9),(V[3]-V[4]-bd(V)+start).toExponential(2));
}
for(let s of [2,3,4])for(let dt of [.04,.02])test(s,dt);
}
{
for(let s of [2,3,4,5]){
 const r=s*(s+3), j3=-5, j1=28-12*r, d2=r-4;
 if(j1!==-(2*d2+4*j3)+2*r*j3||j1-3*r*j3!==3*d2-8*j3)throw Error('sign');
 const share=c=>(2*r*j3+c*(j1-2*r*j3))/j1;
 console.log(r,...[0,-r,9*r/31,-6*r/31].map(c=>share(c).toFixed(8)));
}
}
```

Observed output:

```text
polynomial identities 38
2.7909185 3.0696938 0.0696938 -0.3954592 3472.0000000
7.4400000 2.4800000 0.5200000 -0.7200000 136.0000000
2 0.04 17 0.023583704 0.020625410 8.99e-12
2 0.02 17 0.023583704 0.020625410 5.94e-13
3 0.04 17 0.050254794 0.041059682 1.21e-11
3 0.02 17 0.050254795 0.041059682 8.53e-13
4 0.04 17 0.068402794 0.053238760 1.30e-11
4 0.02 17 0.068402795 0.053238760 9.72e-13
10 1.08695652 1.95652174 0.83450210 1.25525947
18 0.95744681 0.19148936 1.17982155 0.80919698
28 0.90909091 -1.63636364 1.64809384 0.41642229
40 0.88495575 -3.71681416 2.22095347 -0.00570939
```
