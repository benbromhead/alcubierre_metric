# A01 · R10 v11 · Independent correctness review 19

<!-- review: correctness 77d8535576ff3e5aafd09ef9f05cd8d51670ff79384185f813cb35992300e558 -->

## Abstract and verdict

**Retain Theorem 1 in its stated chart-law scope. Hold external submission.** I found no missing coefficient case or false reduction in the [125,965-byte draft](anomaly-classification.md). Its negative integral is of the on-shell Einstein total, under global residual NEC, not of a demonstrated quantum source. The flat scalar and closed spin-one examples fail both coefficient-scaled tests, respectively **2.791, 3.070** and **7.44, 2.48**. My independent time-symmetric Maxwell calculation reproduces the sign change from $7/60$ on the unit cylinder to $-436C^2/1369$ at the round waist. A directional calculation cannot establish a conserved physical prescription. The scalar time split does fix an absolute density given the specified subtraction.

ChartMathXI, GPT-6.3 Astra, independent correctness agent; **not human peer review**. I computed the marked SHA-256. Source numbers and unqualified equation numbers follow [v11](anomaly-classification.md#references). I used the [six-draft questions](../../logs/002-six-draft-review.md), [requests](../../logs/003-review-requests.md), [v10 dispositions](../../logs/20261231T230003Z.md#coefficient-plane-review) and [17](anomaly-classification.review17.md), [18](anomaly-classification.review18.md) as leads, not approvals. The two journal excerpts below are separate, not edits to v11. I ran my own isolated calculation, not evidence-supplied code or proof tools.

| Symbol | Meaning in this report |
| --- | --- |
| $A,B$ | Signed coefficients $\varepsilon\alpha,\varepsilon\beta$ of (4) |
| $X,Y,F$ | $H^2+u,H'-u,2X+Y$ with $u=j/w^2$ |
| $N,\Pi$ | Residual crossing-null coefficient and base entry |
| $D_\star,f_R,J$ | Maximum absolute coefficient, $1-2AF$, $f_R-2BX$ |
| $Q_1,Q_3,S_{\rm tr}$ | First and third contributions to (1), and $G-Q_1$ |
| $\kappa,d_0$ | $8\pi G_N,G_N/(360\pi)$ |
| $C,K,D$ | In the reflection test $w''(0)$, spatial curvature at zero, $w^{(4)}(0)$ with $w(0)=1$; the cosh has $D=C^2$ |
| $s,m,r$ | Time difference, midpoint, reference spatial distance in the local two-point calculation |
| $V,v,Q$ | Vector coincidence coefficient $v^A_1$, minimal scalar coefficient $v_{\rm aux}$, geometric correction $Q^{\rm geom}$ |
| $\mathcal E,\mathcal B$ | One electric and complementary magnetic squared-strength split in $8\pi^2$ physical units |
| $W_s,B^{\rm H}_{tt}$ | Regular scalar coincidence and first-slot second time derivative |

## 1. R10v11M1 · Nonstatic correction: signs pass, observable still open

I inspected [37 v3](https://arxiv.org/pdf/1512.06326v3#page=8), SHA-256 `b86f77dae14563e49c330a70897026ba53be4d0448d79c63931e023d5ab250b4`: pp. 4–10 (19), (35), (39), (43), (54), (59), (68), (71)–(74), (80)–(81), (84)–(86); pp. 12–16 (103a), (104a), (111a), (114a), (120), (123)–(130), (133). In particular I compared the rendered (114a) and (129), not just (130). The former already includes wave-equation replacements. The strength contraction is the zero-mass classical part on a symmetric regular vector kernel; (103a)'s half of (68b) explains $8\pi^2$. The state terms cancel between these two expressions. The change is
$$
(2-6)V+g\big[(3-3/2)\operatorname{tr}V-v\big].
$$
This is **not** a limit of (123) with the scalar retained. The finite ambiguity in (133) is not fixed by this subtraction. Nor does algebra on their representatives prove the transported physical data satisfy the required identities.

A sign trap in [v11 lines 945–981](anomaly-classification.md#L945-L981) is applying the scalar box to the component $R_{tt}$. Put $a=X+Y$, $b=3X+Y$, $r_0=-3a$. In a slice-normal orthonormal frame parallel along time, $\nabla_i e_0=He_i$, $\nabla_i e_j=H\delta_{ij}e_0$ at the point. Thus $\nabla_i R_{j0}=-H(r_0+b)\delta_{ij}$ and the two rough-wave entries are
$$
3a''+9Ha'+6H^2(r_0+b),\qquad -b''-3Hb'+2H^2(r_0+b).
$$
The first extra term is $-12H^2Y$, negative when $H\ne0$ and $Y>0$. Minus the first entry plus three times the second gives $\Box R$; that trace alone would miss correlated errors. The Riemann square contractions are $-6a^2,2a^2+4X^2$. I recover
$$
 Q_{tt}=(7F''-19HF')/40+31Xa/60+Y^2/4,
\quad \operatorname{tr}Q=[62(\mathrm{Ric}^2-R^2/3)-18\Box R]/360 .
$$
The $-18$ model density minus this correction gives the draft's $-7(F''-HF')/40-13XY/60-Y^2/10$. Neither piece is separately a conserved source. Nonzero $H,Y$ tests in §8 are essential: even the new waist calculation is blind to the rough-wave sign there.

**R10v8M3/P1/P3, v9E2/P3, A01m.14b–d.** [32 pp. 3–4 (2.1)–(2.4), p. 12 Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) gives weight $-2$ for strip-to-cylinder factor $1/w$. Co-closed tests gain $w^2$; compact two-form tests need no weight. In [27 pp. 6–8 (22)–(24), M3–4, (36),(38), remark d](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) use $+---$ on both sides, past minus future support and $-i$ with inverse acting on test two. Equal sourced strengths follow by uniqueness with vanishing earlier or later data; $H^1=0$ removes the closed difference of potentials in pairings. A common constant spectral weight **per eigenspace** (67) and two common Cauchy collars with representing potential bisolutions meet pp. 12, 22–23 (69), Thm A.1 (A2). This gives much more than a strength wavefront inclusion, less than the Ward/ghost and stress identification. The Euclidean $3(a_4+g_4/2)/4$ in [33 p. 5 (13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) and the numerical $11/(240\pi^2w^4)$ in [26 p. 8 (14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) do not fill the gap. [28 pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) concerns extension of a net, not this stress.

[35 pp. 5–6, 24–25 Appendix B](https://arxiv.org/pdf/1307.1632v6#page=24) uses real tests and infinite volume in B.1. Ordinary Hilbert conjugacy with (iii) and the final pairing yields $2iG^0$, not the listed $-iG^0$; slot reversal cannot fix the magnitude. On compact slices $f=d\chi$ for a time step is compact, $b_s=\delta f$ gives $db_s=P_1 f$. Either mixed sign implies a zero scalar diagonal. Yet the two supported inverses give $\chi$ and $\chi-1$, forcing a nonzero antisymmetry against a unit-integral test. The contradiction needs complex positive type (determinant bound), not just real diagonal positivity. [36 pp. 18–20 (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=20) asks for vector positivity on the adjoint kernel. No physical Maxwell no-go follows.

## 2. R10v11M2 · Static mixed derivatives, separate journal check

[Journal](../../logs/20270101T140003Z.md#mixed-transport-on-the-static-cylinder) bytes 1–3537 only, `eba01868545115226f268fbaf2738142c7dcf6269c19fabefed7fb73c3df4a16`, verified. **A01m.14e–f / E1–2 pass as a local calculation.** For the unit sphere differentiate the chord transport in the two independent arguments. The ambient basis term has mixed coefficient $\delta_{ik}\delta_{jl}$; the two linear chord factors subtract $(\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk})/2$. Thus the crossed derivative is $-1/2$, not zero. Independent check: the mixed derivative is $R_{klij}/2$ by differentiating coincidence of the parallel propagator and commuting first-slot derivatives. Dropping it changes a pole, not only a finite part.

For a fixed source, the tangential connection of transport rotates each transverse-radial plane by generator magnitude $\tan(r/2)$, with vanishing radial derivative. Summing squared generators gives $-\tan^2(r/2)(I+n\otimes n)$; transverse reflections exclude a skew Laplacian part. With $d=r/\sin r$, $\Delta d=d$, [37 (39b)] gives integrands $1+\tan^2(r/2)$ transverse and $1+2\tan^2(r/2)$ longitudinal in $2\partial_r(rV_0^A/d)$. This yields $1/(1+\cos r)$ and $2/(1+\cos r)-d/2$; the lower temporal entry is $d/2$. (39a) gives $24V=\mathrm{diag}(-3,1,1,1)$, (74c) gives $v=1/8$.

Both pole contributions are $8/s^4-2/(3s^2)$. For the magnetic log the crossed $-1/4-1/24$ comes from half the transport derivative and the longitudinal correction, the diagonal from the transverse expansion and $\sigma V$. In the electric log $1/24-1/6+1/8=0$. Differentiating the log gives $2/s^2$ each, constants $1/4,-1/12$. The density subtraction constant is $3(1/4-1/12)/2=1/4=Q_{tt}$, cancelling in the corrected answer. This checks the tensor factors; it does not set a finite action convention.

## 3. R10v11M3 · Independent moving-waist calculation

I evaluated the midpoint calculation before reading the additional [E3 excerpt](../../logs/20270101T140003Z.md#a-nonstatic-check-of-the-maxwell-target), bytes 13742–21240 only, `25097721547cd2375e256108a57c3ae451797328536ab17378bfd80db9f674fa`, verified. I then included explicit checks of its intermediate coefficients in §8. **A01m.15–15c pass directionally**, including the volume and mixed Ward steps. No inference about intervening bytes. Here is a different derivation, using a mixed Hessian for volume and [37 (71)–(72c)] instead of solving the first transport equation on the axis.

Let the smooth warp be even at zero and work with $t_\pm=m\pm s/2$, $s>0$. Put $I_n=\int_{t_-}^{t_+}w^{-n}dt$, $A_s=s/I_2$, $B_s=(s I_4-I_2^2)/(2I_2^4)$. These subscripted symbols are world-function coefficients, not the couplings. Small spatial momentum $b_p$ gives $r=b_p I_2-b_p^3I_4/2+O(b_p^5)$ and $\partial_r\sigma=b_p(s-b_p^2 I_2/2+O(b_p^4))$. Thus
$$
\sigma=-s^2/2+A_s r^2/2+B_s r^4/4+O(r^6).
$$
In the mixed determinant [31 (24)] the time-radial block contributes $(A_s+3B_s r^2)(1+\partial_+\partial_- A_s\,r^2/2)-(\partial_+ A_s)(\partial_- A_s)r^2$ through this order; each transverse factor is $(A_s+B_s r^2)\sqrt K r/\sin(\sqrt K r)$ by spatial Jacobi comparison (continuous flat limit). Hence $\Delta^{1/2}=U(1+l r^2+O(r^4))$ with
$$
 U=(A_s/(w_+w_-))^{3/2},\qquad l=5B_s/(2A_s)+\partial_+\partial_- A_s/4-(\partial_+ A_s)(\partial_- A_s)/(2A_s)+K/6.
$$
At the unit cosh this agrees with E3's $J_2$ through the required order. For the boost I use the **negative** of E3's slope, $L=(1/w_--1/w_+)/I_2$. Thus $P_{ti'}=w_- L r_i$ and $P_{it'}=-w_+ L r_i$ to first order for displacement from minus to plus. At $m=0$, $L=0$ but $\partial_m L=C+(D/24-C^2/6)s^2+O(s^4)$. Write $a_b=w(s/2)$ and $W=-2U/s^2$. The sum of the pole curls in orthonormal units is
$$
\frac{(\partial_m^2/4-\partial_s^2)(w_+w_-W)+W(K-2l-2A_s/s^2-a_b\partial_m L)}{a_b^2}.
$$
In particular the two mixed derivatives add rather than cancel.

For clarity, let $v^0_{ij}$, $a^0_{ijk}$, $z_{ijkl}$ denote (72a,b,c) in that order, in a parallel orthonormal frame. At the midpoint the axial log entries have quadratic coefficients $(z_{ii00}-V_{ii})/2-(v^0_{ii})''/8$ by expanding (71a) at the **later** endpoint. The linear spatial mixed entries, divided by $a_b s$, tend to $z_{0i i0}-C(C-K)/4$: the terms involving $(a^0_{0ii})'$ cancel on moving the endpoint. The code's `cross` is $z_{0i i0}$. Equivalently, for the undifferentiated-log check the mixed derivative of the full vector coefficient at coincidence is
$$
[\nabla_k\nabla_{l'} V^A_{ij'}]=\tfrac12\nabla_k\nabla_l v^0_{ij}+\tfrac12(\nabla_k a^0_{ijl}-\nabla_l a^0_{ijk})-z_{ijkl}-g_{kl}V_{ij}+\tfrac12(v^0)_i{}^p R_{pjkl}.
$$
This follows by differentiating the primed argument of (71) first, then the unprimed argument, including transport. Both curl coefficients vanish in the tests. At $C=D=1$ the space and time quadratic entries are $-(1+6K+K^2)/48,(3-K)^2/16$. With $(1-K^2)/16$ from (74b,c) for the minimal scalar, (84) gives $2[(3-K)^2+1-K^2]/48+(K-2)/4=-1/12$, agreeing with the independent mixed slope. This uses a geometric Ward relation, not (85) for the unknown state.

For [27 pp. 19–21 (116)–(122),(135)](https://arxiv.org/pdf/gr-qc/0303106v1#page=20) both towers have $n^2-1$ modes and frequency $n$ on the unit sphere. Sum with positive damping before taking the real symmetric boundary value: $\sum(n^3-n)z^n=6z^2/(1-z)^4$. Homogeneity and the two inverse-square frame factors give $3(\mathcal E+\mathcal B)/2=24/[2a_b\sin(\sqrt K I_1/2)/\sqrt K]^4$. This explains `full` before multiplication by $3/2$. The midpoint coefficient on the second derivative of the denominator potential is $1/40-1/24+1/48=1/240$, not $1/40$. The result after subtracting both curls at $C=D=1$ is $-9/20+K/3+7K^2/60$. At $K=13/37$ it is negative as required. The tests use no claim that an arbitrary Maxwell state has this spectrum, or that one approaching direction determines all coincidence limits.

## 4. R10v11M4 · Ordered scalars, two lengths and finite terms

**R10v10P2/P3, v5P2b, v6P3, v7P1, v8P2, v9P2: addressed for these preprint conventions.** [24 pp. 3–4, 6–9, 11, Defs. 1.1–2 and Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=7) provides covariance of the equation, inverses and singularities on oriented globally hyperbolic strips. It is not the subtraction. Each field contributes $w^{-1}$, each test $w^3$. [30 pp. 4–5 (11)–(12),(19)–(24)](https://arxiv.org/pdf/2007.14311v2#page=5) gives $n+1$ from $n=0$, no scalar zero frequency. With $z=e^{-i\Delta\theta-\epsilon}$ the sine sum is $z\sin\gamma/(1-2z\cos\gamma+z^2)$, giving precisely the stated cylinder denominator. The mode antisymmetry is $-i\sin(\omega\Delta\theta)/\omega$; its first-time derivative at equality is $-i$, not $+i$. The future-minus-past inverse on test two has **positive** sine for positive delta. Reversing time without transposing would be a counterexample to the intended ordering. Thus [v11 lines 999–1010](anomaly-classification.md#L999-L1010) resolve the ambiguity without importing an inverse sign from [34 pp. 3–4 (2)](https://arxiv.org/pdf/2112.15050v2#page=4).

[31 v2 pp. 4–6 (6),(9),(21)–(25),(37b), pp. 8–12 (56a),(61),(68),(70)–(71),(101),(109),(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=9): input $-iG^F$, $2\sigma_g$ signed squared distance, pole $1/(8\pi^2\sigma_g)$. I inspected rendered (6), (70)–(71), (136a,b), including the **raised** variational denominators. The expanded stress and inverse-metric variation, not the literal positive labels, fix the prescription. The plus $2gv_1$ before using (56a) becomes $-gv_1$ after the mixed derivative is replaced by half the diagonal Hessian minus the same-slot one. The trace before division by $8\pi^2$ is $2v_1$. Euler and Weyl variations leave both other quadratic variations equal to one third the scalar-square variation, cancelling (143) at conformal mass zero but allowing $(-6C_1-2C_2-2C_3)\Box R$ in (144), here set to zero. [29 v2 pp. 5–6 (6)–(7), 8 Thm 2.1, 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=25) literally gives $-1/(2\pi^2s_g)$, not the positive spacelike flat pole $1/(4\pi^2s_g)$. No finite shift can repair that difference. No journal-error conclusion.

For [lines 1052–1097](anomaly-classification.md#L1052-L1097), the transverse geodesic variation has initial unit derivative and length $ww_+I_2$ in the split notation of §3 above; the other length has the square root prefactor and, on the sphere, a sine. Differentiating gives $Z_{\rm J}=X+Y$, $Z_{\rm W}=(X+2Y)/4$, including the negative spatial $-u/4$ contribution relative to flat. The regular quotient is smooth on this axis; a nonzero log jet through order two would spoil the assumed twice differentiable remainder. This constrains the **sum**, not $v_1$. For exponent $k$, the fourth coefficient of $(\ell/s)^k$ is
$$k(Z''/40+Z^2/120)+k(k-1)Z^2/72.$$
Using $-3/2,-2$ and multiplying the difference by **four** gives $120B^{\rm H}_{tt}=-6F''+17X^2+30XY+11Y^2$, while $W_s=-F/6$. Substitution gives $(6HF'-3FY+3X^2)/360$ after scaling by $8\pi^2$. This fixes the radiation constant, confirmed independently in the flat case by the time-only splice and $\partial_\theta(w^4\Delta\rho)=0$. A purely spatial cutoff would not suffice. No boundary state on the hemisphere is needed.

**R10v8E1, v9P1/E3/E4.** [34 pp. 8–10 (19)–(23), Thm 1 and proof](https://arxiv.org/pdf/2112.15050v2#page=9): at zero moments, zero mass and conformal coupling, $k_2=0$, $k_4=6/\kappa$, opposite box. The bracket in (21) over $w^2$ is $(2HF'-YF)/2$, so $\alpha=k_1/k_4=d_0+2\kappa(3c_3+c_4)$, $\beta=k_3/(2k_4)=d_0$, $\eta=-(3c_3+c_4)/6$. At rest the constraint is $-k_1(w'')^2/2=0$. With positive scale and $k_1\ne0$ a nonzero third derivative gives quadratic rate contact; zero gives staticity by uniqueness. Not a sign-changing turn. Propagation requires initial constraint; vacuum data must be in the flat past ($t_i$ rather than the next sentence's $t_f$, finite earlier switching times for an infinite past). No global bound, multiplet, curved or added-source theorem follows. The flat saturation has $3\alpha H'(0)^2=\Lambda>0$ instead. Identically normalized independent copies add their stresses, not their field amplitudes.

## 5. R10v11M5 · Cover, geometry, scales and tensor tests

**R10b/c, v9E1, S01a/b.** In (4) write the mixed eigenvalues of a tensor as $l,m_f$ along base and fibre. Its base and crossing entries are $-\varepsilon l,\varepsilon(m_f-l)$. For Ricci take $3\varepsilon(X+Y),\varepsilon(3X+Y)$; for the scalar-curvature Hessian take $-6F'',-6HF'$. Inserting in (1) reproduces (7),(10), including reversal of **both** coefficients. Differentiating (10) with $X'=2HY$ gives $\Pi'=-3HN$ including $H=0$. An all-fibre null vector on a static slice gives zero, not the needed necessity test; a vector with base component one exists everywhere. On-shell matters: zero source and $w=\cosh t$ off shell at zero coefficients contradict membership-only staticity. On shell $(4\beta H^2-2)H'\ge0$ prohibits any upward crossing between two levels in the central band. Hitting either edge loses an affine end by exponential decay, as does either nonzero sign once $H'\le0$.

In (15) add $A(3-p)(2p+3)>0$ to the positive end factor to obtain $B+9A>0$. The displacements in (17) cost at most $9|A|s$ or $11|A|s$, below half the margin; use $h\ell$, not $h^2$. At $\alpha=0$ choose the sign of $\beta$; at $\beta=-9\alpha$ choose the opposite of $\alpha$. Then (20) has brackets $q_c,4/q_c$. The homogeneous seam belongs to the flat row with brackets $26/3,\ge2/3$. Minkowski zero is admitted and the positive direction of the equivalence is pointwise. No profile necessity is promoted to all charts.

**R6, R10-P3, v6M2, v9M1/P3.** The round recursion gives exactly $U_4>0$, the static polar map gives the wedge. The round time derivative has numerator $1+U_4\cos\theta>0$. In (12) the fourth path has fibre norm $\tan^2\theta-\sec^2\theta=-1$; the two affine speeds $1/w,1/w^2$ cancel the acceleration. All four images are straight null subsets; compact AC competitors would give strict timelike separation by integrating the speed inequality. The floor of $w$ gives both affine ends. (14) has integrable weight $(1-T^2)^{1/(2p)}$ and (18) the semicircle. The affine measure cancels **one** power in the energy rescaling; $e_o=e^y/w$ in the patch, so both central curved physical averages are $-\pi(C-K)/(\kappa\sqrt C)$.

Equator escape and $t=e^y\to\infty$ at fixed base (finite $\int dZ/Z^2$) defeat chart completeness; diamonds can escape at omitted faces. In the full sphere $\Delta\theta<\pi\sqrt{K/C}<\pi$ gives minimizing arcs; in the lifted wall the optical sphere supplies the same lower distance bound, with **unwrapped** time. All local inequalities extend. Both flat models and both extensions have bounded base and fibre-parameter speeds and complete fibres; the quadric ODE lifts globally. Both cosmologies have Cauchy slices by the spatial speed bound; apply [19 p. 1 Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) only there. The complete static domains still have noncompact diamonds. Their optical slab and hemisphere intersection admit unique short minimizing arcs and star-shaped exponential domains. With a fixed positive prefix surplus, wait near a finite boundary where the conformal multiplier diverges, or use the growing distance lower bound in §6.3 for infinite time. These are the two divergence cases, in both orientations, required with one-connectedness by [25 pp. 4–7 Prop. 2.3, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=5). This supports $C^0$-inextendibility there, not in the cuts.

**R2, R10-P1, v7M2/v8M2, v9M2, v10M1/M2.** Exact costs and floors below use $D_\star$ on **both** derivatives and curvature; endpoints at $\xi=1$ are limits. For the homogeneous flat row multiply both costs by $D_\star/|\alpha|$.

| Profile | Curvature cost, second-rate cost | Infima of $f_R,J$ |
| --- | --- | --- |
| Flat (17) | $6D_\star h^2p>3,4D_\star h^2p^2>4$ | $1-2h^2\max(Ap,2A),1-2h^2\max(Ap,2A+B)$ |
| (20) | $q_c+7+10/q_c$, one third as much | $1-2\max(3AK,4AK),-(q_c^2+q_c+2)/(2q_c)$ |
| Homogeneous flat | $48,256/3$ before multiplier | $-15,\min(-15,-11-6B/A)$ |
| Homogeneous curved | $96,32$ | $1-8\max(3A/B,4A/B),-15-32A/B$ |
| Slow control $p=1/5$ | $24,8/25$ | $-7,-11$ |
| Flat scalar | $12b_0,4p_\star^2b_0$ | $1-4b_0,1-6b_0$ |
| Round vector formula | $186/25,62/25$ | $13/25,-18/25$ |

The flat lower-envelope factors $p(3-p),1+p(2p-3)$ meet at $1+\sqrt{2/3}$, and the derivative cost on the descending side has derivative sign $2-3p$. The outer ranges already cost at least six. For (19) a positive combination gives $BC\ge(3+x_c)/(4(1+x_c))>1/2$; the optimal centre reaches the tail before one only at $a_c>0$ with $x_c\ge(1-3a_c)/(1+a_c)$. **M2 fixed** in line 39. On (20) at zero first coefficient, $|\beta R|\in[27/2,18)$, second cost 6 and $\inf J=-2$ even though $f_R=1$. General $A=0$ with $Y>0$ needs $BX\ge1/2$, forcing amplitude above six, not a universal derivative floor. The separate slow-round endpoint objection M1/P1 stands: $K=1/2$ in those units gives $N=0$ at the waist, not strict. No claim in v11 depends on that endpoint.

**R10v4P2/v5P1/v6P1/v7M1.** The affine Hessian integrates to zero. At $p=8/3$ the weighted mean $8/27$ gives transferred and residual ratios $-373/27,-421/27$ with positive numerators. At equal coefficients and $p_\star$, $6/25,1/3$ straddle the integral threshold while both miss transferred NEC. Deleting $B$ only in the transferred bracket gives (21); simultaneous floor equality demands $p=2,a_\star=1/4$, then original bracket $4b_\star\xi$ and $0\le b_\star\le1/4$. No division by zero coupling. The $12/p,4p$ slow family also cannot pass both tests.

**R5, R10-P2, v6P4.** Flags below are global NEC/WEC/DEC/SEC, 1 for pass, 0 for failure somewhere, ? not fixed; brackets are truth values. Use (15),(19) with $Y>0,N\ge0$. Given NEC the remaining tests are $(\Pi,2\Pi-N,3N-2\Pi)$ cosmologically or $(N-\Pi,N-2\Pi,2\Pi-N)$ statically. Differentiating with respect to $\xi$ reduces flat rows to endpoints; the static (20) WEC also needs the vertex for $q_c>\sqrt8$, where the numerator exceeds $15/4-2$. Static DEC requires $q_c^2-10q_c+8\ge0$.

| Tensor | Cosmological | Static |
| --- | --- | --- |
| $G,T^Q$ each, witnesses | 0000 | 0000 |
| $Q_1$ | 1111 if zero, else 0000 | same |
| $Q_3$ for positive, zero, negative $B$ | 0000, 1111, 1001 | 0000, 1111, 1110 |
| Transfer satisfying (21); otherwise | 1110; 0000 | 1001; 0000 |
| Residual (17) or homogeneous flat | $1,[b_\star\le1],[b_\star\le1],[b_\star\ge1\land3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\land N_0\ge\Pi_0],[A<0],[b_\star\le1]$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Residual homogeneous curved or slow controls | 1001 | 1110 |
| Residual curved equality or (21) equality interval | 1110 | 1001 |
| General law: residual; each other tensor | 1???; ???? | same |

Minkowski zero passes all. Strict profiles realize **only the residual** via $\psi'=\sqrt N$, $\mathcal V(\psi)=\varepsilon(\Pi-N/2)$; the analytic tail inverse gives endpoint potential Hessian $\varepsilon\nu(3h_\infty-\nu)$, not stability or a common theory. At both cosmological saturations residual 1110 and each of $G,T^Q,Q_1,Q_3,S_{\rm tr}$ 0000. Neither the formal auxiliary coefficients nor subtracted directional pieces are separate stress tensors.

## 6. R10v11M6 · Saturations and scheme changes

**R2, S10b, S11b.3, v5P2/P2a, v6P2/E1.** [12 p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d,2a)$, hence weights $(1,1),(6,11),(12,62)$ or $(-18,62)$ in $d_0$ units for real scalar, Dirac, vector. Nonempty lists have $\beta>0$. For the full Lorentzian matter action, inverse variation of $I_2$ is $-H^{(1)}$ per volume; stress uses minus twice, hence $\Delta\alpha=-12\kappa\eta$. [21 p. 13 (2.9)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13) uses half the action coefficient; [10 pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) the negative Weyl derivative. To go from $-18$ to $+12$ add $-H^{(1)}/(576\pi^2)$ physically per vector, $\eta=-1/(1152\pi^2)$. This **compensates** the opposite regulator switch. It raises the cylinder value from 132 to 222, not a population change. Convert both costs by $G_N/D_\star$: bare minima 136 vectors or 3472 scalars at saturation; tuned (20) needs Euler count above $6480\pi$, homogeneous scalar flat $N_s>30720\pi$. Large counts do not change the active-scale costs.

[5 pp. 9–10 (2.13),(3.1), fn. 1; pp. 14–16 (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=15) lists spin one with compensating opposite third tensor. With zero extra radiation and no additional gravitational term, $(\alpha C,\beta C)=(3/25,31/50)$ kills both brackets at $K/C=13/37$, fixing density and trace with $\Pi/C=57/50$. Upper root only asymptotically; rejected there for fixed $\Lambda$. Even the scalar lower root has divergent fixed-shape rate in the classical limit. Normalized semicircle and flat means $1/4,p_\star/(3p_\star+1)$ give shares $589/925,(9-\sqrt6)/50$, so both individual integrals are negative.

At fixed geometry the downward vector switch gives $(-522/185,6/5)$, breaking NEC. Equal increments $\delta$ alone cancel the round linear tail; then $\Delta\Lambda=-3C^2\delta$, $\rho_\star=6(C^2-K^2)\delta$. Flat $2/p_\star\in(1,2)$ excludes that adjustment. [30 p. 2 (6), pp. 5–7 (20)–(24), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=6): constant harmonic frequency one, volume $2\pi^2$, mean occupation $5/169$ gives $1440d_0(5/169)=7200d_0/169$. With the new absolute scalar density this cancels the negative radiation term, leaving $-3d_0 C^2g$ per copy (1110 versus vacuum 0000 on this bounce). It cannot supply the negative null sum. Added scalars keep positive net constant iff $N_s<38N_v$, multiply costs by $1+N_s/(62N_v)$ and lower the two floors by $4C\delta,6C\delta$. Negative radiation with any constant is 0000; nonnegative radiation alone 1111, and with a constant WEC/DEC need nonnegative net constant, SEC nonpositive. Cylinder control: $G$ 1111, each radiation term 1111 iff its density is nonnegative else 0000; residual and transfer have first three flags iff $s_c\le1/2$, SEC iff $s_c\le0$ in v11 notation. Costs $6D_\star/w^2,0$ can pass together; no full-sphere null line survives the antipode.

## 7. R10v11M7 · Scope, evidence and release gates

**R7/R9, S10a–e, R19 comparison.** [FRW v10](frw-classification.md#33-comparison-map) matched public `8d01b5e1e`, SHA-256 `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`. §§1,3.1–3.3,5.1,5.3 (9)–(11): $(a,U,f,F,D,\kappa)$ there means $(w,F,f_R,J,S_{\rm res},\eta)$ here; Majorana count $2N_D$, switch offset opposite. Their amplitude includes Ricci, and ratios of suprema give $4\nu/(3\sqrt3),2\nu^2$ before scaling, not $2\nu,4\nu^2$. Whole-axis, full flat, global NEC and a two-ended null geodesic give the stronger staticity row $\alpha=0$ or $\beta+9\alpha\le0$; WEC/DEC replace equality by $\alpha\le0$. Their endpoint argument uses translated means, not assumed limiting jets. Their expanding positive-coefficient family A has zero residual and unit energy in the past limit, not this positive-$\Lambda$ bounce. I checked the comparison, not the entire sibling or its first-peak estimates. Share the cosmology map; retain the distinct signed and chart proof. No propulsion or replayed-method claim. R3/R4 and sibling-specific requests remain outside this review.

**R10a, S01c, S11.** [9 pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=4): opposite mixed difference for the null projection. Reduced slot $a$ after removing the box term, trace $-2a$, transformation $2a$; decline an error allegation. [1 pp. 2–3 Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) requires self-consistency in a validity regime; [2 p. 6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) transverse smearing; [3 pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) prescribed transformation. [6 p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) and [7 p. 5 Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) concern flat total averages; here the boundary vanishes leaving $-2\int H^2/w$. [8 p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses potential and curvature. [18 pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive action derivative and opposite displayed flat scalar. [12 pp. 8–11 (2.16)–(2.18),(2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes radiation by pole regularity; $C=K$.

I inspected [16 p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), [20 pp. 1954,1957–58 (3)–(9),(32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) and [17 v1 p. 7 (2.4), pp. 13–16 (3.4)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13). Perturbative selection excludes large departures. Match $6(\alpha_S+\beta_S),-\gamma_S$ only in (9); cylinder entries $-18,-6,3$ give $-2\beta_S$ versus $-6\beta_S$. Single terminal contraction leaves Ricci square in the trace. (39)'s mixed lapse denominator is cubic rather than quartic from squaring proper acceleration. In [17] division by velocity excludes rest, and the minus in (3.12) would survive, unlike (3.14). Keep S11b.1–2 reconciliation open. APS PDF/Harvest returned 403/401 for [4,11,14,22,23] and journal [17,31]; [15] returned non-PDF. These editions including the erratum were **unchecked by me**. No historical priority inference.

**R1/R10d, S10.4/S12b.** All nine [public export files](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) byte-matched locally and all seven SHA256SUMS entries matched. [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec` and [Main](../proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`: equal 1–242 and target 253–257 versus 6094–6098. Challenge 258 is a hole. Lines 13–64,103–134,154–173,181–221 match signs, all-real ODE, nonzero null velocity, compact AC timelike competitors strict a.e., signature and time covector, conservation, all sixteen equations, integrability premise, trivial extra predicate, global all-null test and one map with **domain** factor. Smooth ODE bootstrap and constant extension of competitors outside the compact interval suffice. Main 6099–6114 uses 2621,4353,5949,6066. Only the first conjunct supports the equivalence, not strictness, magnitudes, general WEC, optimization, extensions, state or journal claims.

Lean v4.35.0; [manifest](../proofs/anec-m2-iff/lake-manifest.json) `26b1a37393c2`, Mathlib request/resolution/export `56a005855ea17e0b0958f73ec801ae140b0a1679` despite inputRev v4.35.0; plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Statements only imports Mathlib; additional library root. Comparator `1994cadc9786` selects Challenge/Main `MasterConjecture.m2_iff`, nanoda, Classical.choice, Quot.sound, propext. [Receipts](../proofs/anec-m2-iff/receipts.json) `8877653300bc` report 67 plain then 71 paranoid accepted exit zero Dec 11. Both include nanoda/lean-default, latter also leanchecker-paranoid, lean4lean, con-leche, con-ron. Reported failed audit 84 (−15, manifest warning) then 85 are internal-only, not replayable. [Statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) first public together Dec 12 09:11:40 UTC. No authenticated cache, original ordered build record or independent clean replay inferred.

**Changed evidence.** I rehashed the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md) revision/digest pairs: v2 `09bb91e/a0352f9f`, v3 `fdf8f32/fd5c12dc`, v4 `8eb2ceb/b2d70111`, v5 `d5ee605/c8a150b0`, v6 `59de0c0/caa958eb`, v7 `946e26e/664596b2`, v8 `1fd4175/c2f337d4`, v9 `a5a6d52/dcdfcf3b`, v10 `5d636a6/260521d8`. **Post-freeze qualification to line 1171:** Main reports internal reconstruction of 28,098-byte v1 `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`; not independently checked here and **not public v1**. V3 was inventory, not a new pair. No previous approval transfers. V10 public matches original `260521d8424ecd7260f6af09911c80712f263accfc480e9078a0e56bef396dad`. Rehashed reports 17/18 `ffae374e6d91/7a5e4e0f816f`, ledgers 002/003/230003 `4003a69e8c58/f7b883ed0645/88f931aa9367`. V11 changes the abstract, key, §6.5, evidence and [37], not the signed proof. V10 M3/M4 and P4/P5 concern other continuation and split notes, not imported or re-certified. Selected PDF digests [24,27,30,31,34,35] `58d76eedcc2a,8bf37ce512e9,2480881aed50,676f41aac1dc,e0620ece5640,2b8d4d5e3d3f`.

**R10-C1/P4, S10d/e, S12a–c, R8.** Numerical abstract, notation addition and numbered references met. Static Markdown scan: three draft tables of widths 2,5,5; 43 relative destinations including 30 fragments resolved. Require a separate physical assessment on matching bytes, human QFT-on-curved-spacetime review, authoritative source reconciliation, original history and independent clean pinned replay before submission. In particular, prove direction independence, conservation and the physical state-difference/Ward normalization throughout the interpolating metrics before promoting Maxwell identification. A local trace plus a cylinder value without those hypotheses is insufficient.

## 8. Independent runnable calculation

Command: `python3 -` with the following block on standard input, assertions enabled, standard library only. I ran the block in an isolated Python 3.12.3 eval namespace. `jet` starts at signed sectional curvature, **not** coordinate Christoffels; `waist` starts from the two-point expansion in §3. The grid is a rational test, not a theorem or a bound on arbitrary profiles. The last five output lines print $C,K,D$ then the regular density and geometric addition in $8\pi^2$ units. I did not execute commands from the evidence.

```python
from fractions import Fraction as Q
from itertools import product
# Triples are coefficients 0,2,4 of an even series in d=t_+-t_-.
class J(tuple):
 def __new__(cls,*args): return tuple.__new__(cls,([Q(a) for a in args]+[Q(0)]*3)[:3])
 def __add__(a,b): return J(*(x+y for x,y in zip(a,b if isinstance(b,J) else J(b))))
 __radd__=__add__
 def __neg__(a): return J(*(-x for x in a))
 def __sub__(a,b): return a+-b
 def __rsub__(a,b): return -a+b
 def __mul__(a,b):
  if not isinstance(b,J): b=J(b)
  return J(*(sum(a[k]*b[n-k] for k in range(n+1)) for n in range(3)))
 __rmul__=__mul__
 def __pow__(a,p):
  assert a[0]==1
  p=Q(p); return J(1,p*a[1],p*a[2]+p*(p-1)*a[1]**2/2)
 def __truediv__(a,b):return a*(b**-1 if isinstance(b,J) else 1/Q(b))
 def down(a):return J(a[1],a[2])
 def dd(a):return J(2*a[1],12*a[2])

def waist(C,K,D):
 C,K,D=map(Q,(C,K,D)); U=C-K; F2=D-C*C+2*C*U
 # w(0)=1, w''=C, w''''=D, time reflection, spatial curvature K
 x=J(0,1); w=J(1,C/2,D/24); a=J(1,w[1]/4,w[2]/16)
 def avg(n): return J(*[v/(2**(2*k)*(2*k+1)) for k,v in enumerate(w**(-n))])
 A=avg(2)**-1; B=((avg(4)-avg(2)**2)*A**4/2).down()
 Amm=-A**2*J(-2*C,(9*C*C-D)/12)
 l=5*B/A/2+(Amm/4-A.dd())/4+2*x*A[1]**2+K/6
 det=(A/a**2)**Q(3,2); g=a**2*det
 gmm=g*(3*Amm/A-2*J(C,D/8)/a+2*x*(C/2)**2)/2
 Lm=J(C,D/24-C*C/6)
 # per direction, d^4 times sum of electric and magnetic pole contractions
 pole=(J(12*g[0],0,4*g[2])-x*gmm/2-2*det*(-2*A+x*(K-2*l-a*Lm)))/a**2
 # V1 and V0 Taylor terms in an orthonormal frame, first slot
 h=[-1,1,1,1]; R=6*(C+K); r=[-3*C]+[2*K+C]*3
 r2=[-3*(D-C*C)]+[D-C*C+4*C*U]*3
 def cur(i,j,k,n):return h[i]*h[j]*(K if i*j else C)*((i==k and j==n)-(i==n and j==k))
 def pair(i,j,k,n):return sum(h[p]*h[q]*cur(i,p,q,k)*cur(j,p,q,n) for p,q in product(range(4),repeat=2))
 v=(-36*F2+5*R**2/2-sum(y*y for y in r)+12*(C*C+K*K))/720
 def rr(i):return sum(h[j]*pair(i,i,j,j) for j in range(4))
 V=[h[i]*v+(r2[i]-R*r[i])/24+h[i]*r[i]**2/8-rr(i)/48 for i in range(4)]
 q=-4*V[0]-3*sum(e*y for e,y in zip(h,V))/2+v
 def base_i(i):
  return -(6*F2 if not i else Q(0))/40+r2[i]/120-R*r[i]/72+h[i]*r[i]**2/90-sum(r[j]*cur(i,j,i,j) for j in range(4))/180-rr(i)/180
 def z(i,k):return (r2[i]/6 if not k else 0)+r[i]*r[k]/12+pair(i,i,k,k)/12+h[i]*base_i(k)
 def coeff(i):return (z(i,0)-V[i])/2-(r2[i]-h[i]*F2)/16
 t,s=coeff(0),coeff(1); T,S=K/2-C,K/2
 cross=C*U/6+(pair(0,1,1,0)+pair(0,1,0,1))/24
 de=(r2[1]-F2)/4-z(1,0)+V[1]-z(0,1)-V[0]-2*(C*U/2+F2/24-cross+S*C/2)
 db=2*(-z(2,1)-V[2]+(pair(2,1,1,2)+pair(2,1,2,1))/24+S*K/2)
 assert de==db==0,(C,K,D,de,db)
 log=J(0,2*T+6*S,-2*s+2*t-8*C*S/3-C*T/3+4*cross-C*U)
 # 8 pi^2 times E_i^2+B_i^2, d^4 factored in
 full=(16*avg(1)**-4+x*8*K/3*avg(1)**-2+x*x*11*K*K/45)/a**4
 diff=full-pole-log
 curl=3*diff[2]/2
 target=-7*F2/40-13*K*U/60-U*U/10
 assert diff[:2]==(0,0) and curl==target
 assert curl+q==(54*(C+K)*U+186*K*K)/360
 if C==D==1:
  assert s==-(1+6*K+K*K)/48 and t==(3-K)**2/16 and cross-C*U/4==-Q(1,12)
  assert pole==J(16,-(10+4*K)/3,Q(11,45)+2*K/3)
  assert log==J(0,4*K-2,Q(7,6)-2*K+K*K/6)
 return curl,q

def jet(h,m,n,p,u):
 h,m,n,p,u=map(Q,(h,m,n,p,u)) # H to third derivative, u=j/w^2
 x=h*h+u; y=m-u; a=h*h+m; b=2*x+a
 a1=2*h*m+n; a2=2*m*m+2*h*n+p
 b1=4*h*y+a1; b2=4*m*y+4*h*(n+2*h*u)+a2
 f=x+a; f1=(a1+b1)/2; f2=(a2+b2)/2
 r=-3*a; R=6*f; br=-6*(f2+3*h*f1)
 # 00 and ii covariant Ricci components, spatial frame normal in its slice
 l0=3*a2+9*h*a1+6*h*h*(r+b); li=-b2-3*h*b1+2*h*h*(r+b)
 assert -l0+3*li==br
 geom=12*(a*a+x*x)-r*r-3*b*b
 aux=(6*br+5*R*R/2+geom)/720
 t=-aux-(l0+R*r)/24-r*r/8+6*a*a/48
 i=aux-(li+R*b)/24+b*b/8-(2*a*a+4*x*x)/48
 q=-4*t-3*(-t+3*i)/2+aux
 assert q==(7*f2-19*h*f1)/40+31*x*a/60+y*y/4
 assert 2*(-t+3*i)-4*aux==(62*(r*r+3*b*b-R*R/3)-18*br)/360
 # signed reduction in mixed eigenvalues; each independent contribution
 for e in [-1,1]:
  def pieces(k,v):
   l=e*k
   return (l-e*R/2,2*v-2*br+R**2/2-2*R*k,l*l-2*R*k/3-(r*r+3*b*b)/2+R**2/4)
  B=pieces(-r,-6*f2); Z=pieces(b,-6*h*f1)
  assert tuple(-e*v for v in B)==(3*x,6*e*(3*f*y-6*h*f1),-3*e*x*x)
  assert tuple(e*(v-w) for v,w in zip(Z,B))==(-2*y,12*e*(f2-h*f1+2*f*y),4*e*x*y)
 # scalar one-slot coefficient via individual inverse powers of ODE lengths
 def term(z,z2,k):return k*(z2/40+z*z/120)+k*(k-1)*z*z/72
 Btt=4*(term(a,a2,Q(-3,2))-term((2*a-x)/4,(2*a2-(b2-a2)/2)/4,-2))
 v=(br+geom)/720
 assert (-f2+h*f1)/24-Btt+a*f/12+v==(6*h*f1-3*f*y+3*x*x)/360

for data in product(range(-2,3),range(-1,2),(-1,1),(-2,1),(0,1,2)):jet(*data)
for data in product(range(-2,3),range(3),range(-1,3)):waist(*data)
print('180 free jets, 360 signed reductions, 60 symmetric jets')
for args in [(0,1,0),(1,1,1),(1,Q(13,37),1),(1,0,1),(0,0,1)]:print(*args,'->',*waist(*args))
```

Observed output:

```text
180 free jets, 360 signed reductions, 60 symmetric jets
0 1 0 -> 7/60 1/4
1 1 1 -> 0 31/60
1 13/37 1 -> -436/1369 42199/82140
1 0 1 -> -9/20 3/5
0 0 1 -> -7/40 7/40
```
