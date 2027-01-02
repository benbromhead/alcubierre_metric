<!-- review: correctness b8af4d0b5aba466195544c42e30e6b2add7b0bd6f0db9bac2f9f9573b119f2de -->
# P07f · Correctness review 20 · revision 11

**Agent verdict: retain the Euclidean helper and the analytical example at the stated scope. HOLD submission.** This is an independent correctness calculation, not peer review. I found no counterexample to (1)–(15), the two-event comparison or the launch assertion under their stated hypotheses. My main attempted failures were exchanging covariant derivative slots, optimizing the wrong quantity, mixing fixed and moving projections, and cancelling all positive time orders. The first three would change the tests; the fourth does not defeat the proof. There is a sign-convention caution for a separate journal entry below. No matter realization, challenge-first publication, independent clean replay or human approval established.

**Abstract.** At $\delta/R=1/2$ the sharp Euclidean **product** is $-1/8$. For (6) on all of $\mathbb R^4$, $T=\delta=1,R=6,M=2,r=13/12$, terminal frequency one, I obtain $-1/12<L_0\mathcal I<-1/18$ on the selected complete achronal line. At $L_0=10^{16}\ell_P$, small absolute Eulerian jets coexist with failure of the pointwise affine relative test. In the restricted forward expansion, residual NEC at the peak 2-axis event of radius $12L_0/5$ requires a sum above $4.018196763357\times10^{30}$. At each fixed finite dilation even arbitrarily large lists approaching constants at the specified pulse-jet rate fail on every sufficiently early active slice. Separately, the diagonal test at that radius exceeds $7.88546988\times10^{30}$ and the elapsed-time boundary for one freely weighted component is little-$o$ versus big-$O$ of the **fourth** power. Neither supplement is in v11. None of these geometric or physical claims is in receipt 149.

## 1. Evidence and notation

I hashed the [actual v11](endpoint-deficit.md): **b8af4d0b5aba466195544c42e30e6b2add7b0bd6f0db9bac2f9f9573b119f2de**. Equations, sections and numbered references below use that revision unless marked separate. I compared the [first report](endpoint-deficit.review.md), intervening objections, the [v3 hold](../../logs/049-review-endpoint-deficit.md), [six-draft requests](../../logs/002-six-draft-review.md) and [request ledger](../../logs/003-review-requests.md) (SHA-256 prefixes b548110d, b1d276cd, 4003a69e, f7b883ed). Reports 2–17 in order: 184693d1, 9b030a90, d7fe9ccc, ef10f134, 59cf82ad, c1fad151, 9401db96, 68c65e06, a928ef83, b00738e7, 29eb259c, 110963c2, 82ddcbb2, 86df3938, fd2beafb, 2fa36206. Earlier holds and corrections do not transfer as approvals.

| Evidence used | SHA-256 |
|---|---|
| Public v10 manuscript | 6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0 |
| [Correctness 18](endpoint-deficit.review18.md) | 271bef8a1f89f7163bb95351bdd10845ca70743e6fa8da244a4b7a89e126416b |
| [Physics 19](endpoint-deficit.review19.md) | 86d68c89bb3fa7a04466857c3a32f2c818fa6f1f09c3541434ad768df0465f6e |
| [1 Jan 16:00 UTC · closeout, C1, E1–3](../../logs/20270101T160003Z.md) | 94ab71e0541ba8b9fd4dfe3fb3a5dc249c4035b9ef08fa5012543eddcffcc7c7 |
| [1 Jan 17:00 UTC · E1–4](../../logs/20270101T170003Z.md) | d5fc92bbbf6adabc1da3c237d96fc3917c433f489801e1ea164516537b707e54 |
| [1 Jan 18:00 UTC · E4–5](../../logs/20270101T180003Z.md) | cd16cf82402173528d0eb6a4f3ef39eab0e0add2ec1500e8fa9a2a889ae0b465 |
| [1 Jan 19:00 UTC · E5–6](../../logs/20270101T190003Z.md) | aa85e241da359479c8bcc11a83628db9e20241ddbd8d4f1f8befd6654687b1c5 |
| [1 Jan 20:00 UTC · E6–7](../../logs/20270101T200003Z.md) | 20ce28d3d3996c8cc0f91ad23d9e252f239732168a39dccf1eb87de7a09aa5d8 |
| [1 Jan 21:00 UTC · E7–8](../../logs/20270101T210003Z.md) | b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1 |
| [1 Jan 22:00 UTC · E8](../../logs/20270101T220003Z.md) | 96589e6e95c7465cb7e12feb9ff83177b15f7387c2db6a723d2d9aae31db6b30 |
| [2 Jan 07:00 UTC](../../logs/20270102T070003Z.md), first 5881 bytes, lines 1–31, E1 | 6ee1ebd97fc702722514257f02d9810857571ad4d32f66eb40a1ae19a4539db6 |
| Same file, first 25404 bytes, including E2 at bytes [19161,25404) | 72428d9745a5bd9b95f0707a47a0faeafa7d1de4cc9fea4e486fcef3143a8ebf |

Earlier analytical records [8,11,12,17–20], by log and SHA-256 prefix: 009 c0b8a1438a65; 041 b73a219a9371; Dec 28 16h 5e068d10cadf; Dec 29 07h a1250712b5c0; Dec 30 03h fbb124a052cf and 18h 6559ec37ae6a; Dec 31 09h 493ade8dbc78; Jan 1 01h 2c16994128d8 and 02h 59613fc36501. The attachment is my calculation, not execution of prior code.

| Review notation (otherwise use §1) | Meaning |
|---|---|
| $L,L_0,\ell_P,\ell$ | Scaled endpoint norm, cut unit, Planck length, affine cut separation |
| $D_0,D_i,n,N_\pm,K,\alpha$ | Eulerian normal, spatial basis, axis 1, time-one axial nulls, affine tangent and its time speed |
| $b,a,H,Y_0$ | Scalar flow, its spatial gradient and Hessian, material derivative of its gradient |
| $y,\widehat x,Z,\gamma$ | Radius in cut units, spatial radial unit, frozen tangent, radial projection on axis 1 |
| $x_w,m,u,v,q_w$ | Inward argument $10(5/2-y)$, unit smoothed density, second and fourth mollifier moments, reciprocal $1/(25-x_w)$ |
| $F,D,A_0,B_0$ | Peak equatorial deficit, local largest allowed absolute monomial, signed entries 20;2010 and 22;2020 in cut units |
| $G,\mathcal Q,\mathcal D,\mathcal T$ | Einstein tensor, geometric model, residual, required total stress |
| $s,j_*,a_*,M_*,d_*,\theta$ | Elapsed launch time, highest surviving profile index, corresponding pulse derivative, past jet maximum, maximum jet order, convergence power |
| $d,Y,m_c,T_c,A_c,L_c,U_c,V_c,P_c$ | Distance to nearer wall edge, $d^{-2}$, negative radial cutoff derivative, coordinate time vector, angular factor, twice differentiated mixed Ricci combination, radial and time mixed-curvature averages, their partition |
| $X,C,P,W,J,\Delta$ | Reciprocal radius, cutoff in that variable, speed loss, pulse cap, radial cost, tilt excess |

## 2. New wall calculation — §4.5, lines 477–623

**R18v5E4, v7E2, v8C1, S01d.** The list is a hypothesis about **finished components**, including expansion of both null slots in the specified frame. No differentiation of coefficients. If $F>0$, NEC of the residual requires $\mathcal Q_{++}\le -F/L_0^2$, so the absolute sum times $D\ell_P^2/L_0^4$ must reach $F/L_0^2$. This is the scalar duality of an absolute sum and a maximum: a freely signed single maximal term suffices for equality at this one point only. It says nothing about tensor norms, an invariant field count, conservation or even the availability of that term in a given list. The separate selected-ray floor uses $\int\beta=\log(13/12)$, duration at most $26/32$ and radius strictly below three where $\beta$ peaks. I get $>5.32\times10^{17}$ with the spacetime bound and **time-one** null, not affine $K$.

**R18v8E4, v9E1.** Integrate the derivative of $z^{2j+1}(1-z^2)^2\psi_1(z)$: vanishing boundary terms give coefficients $2j+1,-4j-8,2j+5$. Backward ratio maps are increasing, denominators at least $2j+3$. Thus any finite depth encloses, with strict endpoints from a true tail in $(0,1)$. Convergence need not be presumed: at step $j$ the endpoint error is multiplied by $(2j+5)r_j^\psi b_j^\psi/(2j+1)$ for the upper sequence (similarly below). The product is at most $(2N+1)(2N+3)M_{2N}^\psi/3$, tending to zero by flatness of the density. Depth eight gives $u<5914609/37366817$. At $x_w=2/3$ the central cubic alone applies. Replacing the absolute cube by the signed cube lowers $m$; replacing the signed square by an unsigned one raises $m'$. The two strict lower numerators for $864(m,-m')$ are $248-54u,108-81u$. With $\chi'=-10m$, $\chi''=100m'$, the resulting lower expression for $400m^2-200m'+600m/73$ is between 55.033620361889 and 55.033620361890. This checks the quoted floor and the weaker all-time-budget consequence $>4.46448\times10^{20}$.

**R18v10E5 / .19z — passes.** The peak plateau is open; coordinate time derivatives vanish, but $D_0$ still acts on coefficients as $b\partial_1$. At $y=12/5$ the interval $1-V_\psi\in[0,2]$ is exactly one polynomial piece. Integrate from zero with the central CDF constant $1/2$; the cubic gives the five displayed jets with $v=(8u-1)/5$. No atom in the fourth derivative of this CDF. Depth 96 bounds $u$ in $[.1581136362637981,.1581136362637984]$.

I used the connection as four matrices acting on the frame, commutator curvature with the bracket removed once, then the dual action on **all** existing slots. The attachment gives all nonzero polynomial counts and computes the numerator again by tracing that curvature. It does not differentiate parity-specialized values. The eight largest entries have derivative prefix 20, not 02. In particular, in the output-last convention I obtain
$$
 A_0=\tfrac52 b b_{112} b_2+\tfrac12 b^2 b_{1122}+b_{11}b_2^2+\tfrac32 b b_{11}b_{22}-\tfrac32 b_2^2b_{22}.
$$
Exchanging the derivative indices changes the last two coefficients to $1,-11/8$. This is a check sensitive to slot order even if the curvature symmetries look right. I get $\max|\mathsf T^{[0]}|<16.517101$, $\max|\mathsf T^{[1]}|<265.477745$, next distinct rank-six magnitude below 1179.248488, and
$$
1300.67104694174\le D=A_0\le1300.67104694175,\quad
52.26352191014\le F\le52.26352191015,\quad
.04018196763358009\le F/D\le.04018196763358012.
$$
Thus the strict rounded bound in v11 holds even with variable coefficients. The comparison needs a **lower** denominator bound at $73/30$. I get $B_0=2b_{22}^2+5b_2b_{222}/2+b_2^4/2$. For the positive tail $(V_\psi-2/3)_+$, its first power is at most $(V_\psi)_+^2/3$ by factoring the quadratic on $[2/3,1]$, and its higher powers are bounded by $(V_\psi)_+^j/3^j$. This gives $5.5<-b_2<5.6$, $0<-b_{22}<23$, $b_{222}>230$. The resulting upper expression for $B_0$ is $-1612.7752$, and $F<5.6^2+23+5.6/(73/30)<57$. Hence the larger numerator really yields the smaller ratio. This comparison is not an extremum search.

**R18v10E2–4 — separate from the knot.** At $73/30$ the peak-only and differentiated-gradient parity recurrences [22] are conservative. The orders $0$–$3$ of the box density have caps $1/3,1/6,1/4,3/16$ by differentiating both pieces (third almost everywhere). Scaling and Cartesian conversion give the peak list $2,7,40,600,6000$; the one-axis gradient sparsity applies **per ordinary derivative multi-index**. Binomial product sums with factors $12,16,20$ versus $3,4,5$ give $18433120$ and $658981.5$. My termwise majorant (old 2) gets $36.75,476,9581$ even charging the cancelled longitudinal rotation. Collecting signed polynomials before unsigned bounds (old 1) reduces the last to $7887.5$. With the signed intervals of [23] (old 0), $\mathbb E|2/3-V_\psi|\in[2/3,1)$ and $2\Pr(V_\psi>2/3)<.36$ justify orders three and four. I get upper endpoints rounding up to $33.333334,444.444445,3244.444445$; the last class includes $22;2120=-b_{2222}/2-3b_2^2 b_{22}$, giving the $29200/9$ majorant. These imply the claimed budget floors, not attained component values.

**R18v10E6, E7, E8 / .19aa–ac — separate [24].** Beyond $x_w=1$ the next truncated CDF piece subtracts $\mathbb E(x_w-2-V_\psi)_+^4/48$ from $b$; derivatives through four must keep that tail. At radii 2.3857 and 2.385628 I get ratios above .04250070426794 and .04251709014309. On $[2.385627,2.385628]$ the fourth radial derivative is increasing with radius by monotonicity of the tail mass, and the lower derivatives are enclosed in turn using the signs of their slopes. Only eight copies of $A_0$ and four of $B_0$ exceed 1170, both positive; the rest are below 1058.998 and curvature products below 225. The signs of $F'A_0-FA_0'$ and $F'B_0-FB_0'$ are strictly negative and positive, respectively. $A_0'-B_0'>0$ and $A_0-B_0$ changes from negative to positive between 2.385627450 and 2.385627451. Hence a **unique** maximum on this short interval, with ratio already $>.04251721527877$ at the upper bracket. No radial or angular global optimum follows. **Sign caution (R18v10E8):** the 21h journal's “negatives” must be read in the preceding output-first convention, not as v11's output-last entries. Antisymmetry and pair exchange give the conversion. No sign change to v11 needed.

**R18v11E1 / .19ad–ae — independent supplement, not manuscript evidence.** I verified the locked prefix above. Depth 64 has width below $3.31\times10^{-13}$. At the diagonal I transform every free tensor slot by the spatial rotation about 1, **not** the prescribed weights. The numerator is unchanged. The rank-four and rank-five maxima are below 8.585539 and 100.349087. I get $662.78259433131\le D\le662.78259433132$, next class below 637.888453, and $F/D\ge .07885469889696900$. Thus the claimed floor holds. At the 2-axis the matrix with entries $i0;j010$ for $i,j=2,3$ is diagonal by reflection; its entries are in $[1300.67104694174,1300.67104694175]$ and $[24.89414172088,24.89414172089]$. At every azimuth a diagonal component has magnitude at least half the positive trace. Equal diagonals are necessary for equality and require squared cosine $1/2$ because the eigenvalues differ. The full enumeration yields precisely 16 maximal magnitudes there (two equal diagonals and curvature symmetries); reflections and quarter turns preserve the maximum. Thus precisely the four diagonals optimize that ratio **on this circle**, in this frame. A rotating-frame cap, a different radius, a tensor completion and a sufficient global budget are different problems.

## 3. Launch, cancellations and the separate fourth-power boundary

**R18v8E2, R18v10C1, E1 — §§4.4–4.5, especially lines 624–665.** At first degree each connection contains a spatial derivative, advection is higher order, and a twice differentiated curvature entry contributes four derivatives with at most three in time. Curvature products are quadratic or higher. The arbitrary-jet attachment checks the derivative count even on nonlinear terms. On the common compact spatial support the nonlinear and coefficient errors together cost $O(M_*^{1+\min(1,\theta)})$. Every constant-limit linear profile has zero spatial integral; testing the zeroth against $x_2^2$ annihilates all its fourth derivatives but leaves $2\int\chi>0$. Thus even if all higher profiles cancel, a highest nonzero profile exists. This is not an assertion that every nonzero formal operator contributes a profile.

In $0<s<1/16$ the four shifted boxes fill the simplex with volume $(s-z)^4/24$ at mollifier displacement $z$; no upper faces or trailing edge. The height and densities supply $2/(2\epsilon)^4$. Differentiating through order four leaves positive integrals. Hence $a_*=w^{(j_*)}$ is a past record and repeated integration bounds every lower order by $a_*s^{j_*-i}/(j_*-i)!$. **The past maximum, not a pointwise jet value, matters.** At every earlier time the $N$ backward samples of $w$ are bounded by $a_*$ for small $s$; the remainder at spacing $a_*^{1/N}$ is uniformly $O(a_*)$ since the pulse is smooth and compact. The scaled Taylor matrix has entries $(-i)^j/j!$ and is invertible even when some samples precede launch. Taking $N>d_*(1+\min(1,\theta))/\min(1,\theta)$ gives error $o(a_*)$, including $j_*=0$ and arbitrarily small positive powers. Uniform convergence to a nonzero zero-mean continuous profile yields two **fixed** balls of opposite signs on **every** sufficiently early active slice. There is no common time window over all lists and scales.

**C1 resolved in class.** My mixed curvature gives $\mathsf T^{[0]}_{2120}=-w\partial_{22}\chi/2$ exactly. Weighting the finished $22;2120$ entry by $\chi$ gives linear integral $-w\int(\partial_{22}\chi)^2/2<0$ by two integrations by parts. The failure of a zero-mean argument is not by itself a pointwise mask. A coordinate-smooth correction proportional to $s$ need not decay as a positive power of a flat jet maximum.

**R18v10E1 / .19p–s, broader scope [22] only.** For a general compact flow the three linear Einstein rows are $\Delta b_i-\partial_i\operatorname{div}\boldsymbol b+\partial_\tau(\partial_i b_i-\operatorname{div}\boldsymbol b)$ without summing the displayed $i$, from the symmetric gradient and mixed divergence in [7]. For time symbol $z$ the degree-one spatial block starts with $z(\operatorname{diag}\xi-\mathbf1\xi^T)$; the determinant starts with $-2z^3\xi_1\xi_2\xi_3$, unaffected by fourth-order terms. For a fixed scalar axis even one row has a nonzero spatial quadratic at $z=0$. Thus independence of finitely many compact profiles gives a full-column-rank polynomial system by Fourier injectivity at a suitable fixed $z$; pointwise invertibility at every frequency is unnecessary. For variable profiles encode factorial-weighted moments up to a fixed degree; the first nonzero homogeneous input cannot be killed by that leading spatial block over $\mathbb R(z)$. Output through one additional degree suffices, or through the scalar leading degree added to the cutoff. An invertible minor and its adjugate yield scalar constant-coefficient equations with flat initial data. On bounded short intervals inversion costs bounded sup norm by the companion matrix integral (order zero: divide). Backward interpolation bounds each required output derivative by the output sup to power $1-\varepsilon$ times a constant.

In finite rank a second interpolation on the amplitude gives remainder negligible when $(1-\varepsilon)^2(1+\min(1,\theta))>1$; compactness of the normalized zero-mean output space supplies two signs in a row. In the moment argument the fixed common spatial ball and **uniform** coefficient estimate are essential: with amplitude sup $A_b$ and moment lower bound $c A_b^{1+\rho}$, choose $(1+\rho)/(1-\varepsilon)<\min(2-2\varepsilon,1+\theta-\varepsilon)$. A bounded polynomial test then forces an absolute integral larger than the uniform error times the volume, with equal positive and negative masses. One-sign scalar translates satisfy a moment lower bound via the half-height ball of radius proportional to $A_b^\varepsilon$ from gradient interpolation; take $3\varepsilon<\rho$ separately. This supports arbitrarily early violations, **not** every-slice signs for arbitrary moving or moment-suppressed profiles. No conclusion for lower-order, state-dependent or nonlocal terms.

### R18v11E2 / .19af–ah — additional journal evidence only

I checked the separate time-rate note (slice SHA-256 9b51ed3dde3d843cb0e659665dcde29ad411cc875f8b2ee25549bc32634efef6). **The little-$o$ obstruction and big-$O$ construction both pass for the stated single contraction.** They do not replace v11's fixed-ball conclusion.

* **.19af.** For half-width $e_0$ the edge exponent is exactly $-e_0/(2z)-1/4-z/[4(2e_0-z)]$. With $a_e=e_0/2$ and $t_e=a_e(1/z-1/d)$, the transformed measure and the $4-j$ power give $(d^2/a_e)^{5-j}(1+dt_e/a_e)^{-(6-j)}$ times the normalized gamma integrand $e^{-t_e}t_e^{4-j}/(4-j)!$ and the other exponential factors. Dominated convergence gives the ratios, including $j=4$, without trusting Simpson samples. Thus $w^{(j)}/w\sim(1/(64s^2))^j$. At the two spatial joins $\chi''/m_c$ and $\chi^{(4)}/m_c$ have opposite signs across edges (negative at the inner join, positive at the outer join, both from within the wall) and magnitudes asymptotic to $Y/20$ and $(Y/20)^3$; $\chi'''/m_c\sim-(Y/20)^2$ at both. Angular derivatives of the radial unit are bounded because $y\ge2$.
* **.19ag.** If $j_*\ge1$, $o(s^4)O(ws^{-6})=o(ws^{-2})$ and $w^2s^{-12}=o(ws^{-2})$ leave the leading profile. Otherwise test $y=2+s,3-s$ on one fixed half-line. Every nonlinear term retains at least one spatial jet, hence a factor $m_c$ even at simultaneous joins, in addition to at least $w^2$ times powers of $1/s$. The variable error is $o(wm_cs^{-2})$ because only three derivatives remain after the first spatial derivative. A nonzero homogeneous quartic spatial symbol is nonzero on some unit direction; there its principal term is of order $wm_cs^{-6}$ with opposite edge signs, all angular remainders $O(wm_cs^{-4})$. If the quartic vanishes choose direction 2: $w(\chi''+\chi'/y)$ has opposite edge signs at order $wm_cs^{-2}$. Here the witness balls need not be fixed.
* **.19ah.** Write $T_c=D_0-bD_1$. Directly $\nabla_{T_c}T_c=-(\partial_\tau b)D_1-b\sum_i a_iD_i+b^2a_1D_0$. In particular it is not zero. Instead of dropping the acceleration or estimating all derivatives as time derivatives, I expanded the full second derivative first, **then** contracted the two derivative slots. The attachment checks all nine mixed entries $i1k0$ with the coordinate-time pair and all nine spatial pairs, without stationarity. Subtract the bare coordinate second derivative of each exact mixed component. Every surviving monomial has at least two flow factors, at least one spatial differentiation, total time order at most two, and sum over factors of positive spatial orders minus one per differentiated factor at most two. This gives the required uniform $O(w^2s^{-4}m_cY^2)$ even when $d\ll s$, with no bound on $Y$ needed. By pair symmetry $2\mathrm{Ric}_{01}=-2\sum_i\mathsf T^{[0]}_{i1i0}=w\Delta_\perp\chi$, so metric compatibility gives the same error for $L_c$ about $w''\Delta_\perp\chi$.
* For frozen unit $Z\perp\widehat x$, mixed curvature is $-w(\chi_{ZZ}-(n\cdot Z)\chi_{nZ})/2$. The circle mean of $Z\otimes Z$ is the tangent projector divided by two; the factor $A_c=(1+\gamma^2)/2$ never vanishes. Along a straight radial line one may hold the tangent components fixed. Thus $U_c$ has principal term $-w A_c(\chi'''/y-2\chi''/y^2+2\chi'/y^3)/2$, and $V_c$ has $w''A_cm_c/(2y)$. The first dominates $cwm_cY^2$ on thin fixed collars, the second away from smaller collars by compactness. The same uniform error is negligible since $ws^{-4}\to0$. A smooth radial partition yields $P_c\ge cwm_cY^2$ everywhere on the open wall with bounded finite coefficients, extended away from the origin. Choosing the scaled model $(w/w'')L_c-s^6P_c$ leaves $s^6P_c+O(w^2m_cY^2)>0$ for small $s$ there, zero off the wall. The coefficients are $O(s^4)$, **not required smooth through the join**; restore $(L_0/\ell_P)^2$ at fixed scale. No full tensor or NEC conclusion for the mask. The earlier $o(s^4)$ failure implies failure of all four global residual conditions.

### P07f.19al — later full-tensor proposal, separate from v11 and both locked supplements

**Pass as an algebraic construction with freely chosen smooth weights; not a sourcing law.** I checked the lead's subsequent three-row proposal, not a further manuscript revision. In the attachment's convention, with $h_i=(1+\delta_{i1})/2$, direct connection multiplication gives
$$
 \mathsf T^{[0]}_{i010}=h_iD_0a_i+a_1a_i-\delta_{i1}(a_2^2+a_3^2)/4.
$$
In particular the sign of the linear time term is **positive**. Contract the outer derivative with $T_c$ and the inner with $T_c$ or $D_j$ **after** differentiating. On the leading entry this leaves $\partial_\tau^2$ or $\partial_\tau\partial_j$; every slot correction, including the acceleration, has at least two flow factors. I also expanded these twelve entries with the nonstationary arrays: the only linear jets were $h_i b_{i\tau\tau\tau}$ and $h_i b_{ij\tau\tau}$, and no factor had more than three spatial derivatives. For $U_c$ the frozen tangent identity removes the fourth radial derivative; its correction terms differentiate curvature at most once.

Thus on the closed annulus express the three rows in generators $(wm_c,w\chi'',w\chi''')$. Any ordinary spatial jet through order three is a smooth linear combination of the radial jets there. In nonlinear terms extract one spatially differentiated factor, leaving at least one additional pulse or pulse derivative. The temporal edge ratios $s^{2j}w^{(j)}/w$ extend smoothly from the active side: differentiate the transformed integral in .19af under the integral sign, dominated at each order by a polynomial times the exponential, then divide by the nonzero normalized zeroth integral. Here use inward distance to the respective time edge; odd time derivatives reverse at shutoff. The remaining pulse factor absorbs every pole smoothly, uniformly including spatial joins.

After weighting $TT$ by $s^6\widehat x_i/h_i$ and $T_c,D_j$ by $s^4\widehat x_i\widehat x_j/h_i$ and summing, the first two rows modulo time-flat errors are diagonal with entries $-s^6w'''/w,s^4w''/w$. The last row $U_c$ has third entry $-A_c/(2y)$ modulo flat terms. All three pivots stay separated from zero. The coefficients of each Einstein entry on the generators have orders $O(s^{-2}),O(1),0$ by §4 below. Multiplication by the inverse lower triangular matrix modulo flat errors and restoration of row weights therefore gives smooth $O(s^4)$ coefficients on the finished entries; the $U_c$ coefficient is flat.

On a compact interval of active times, dividing $U_c$ by $wm_c/d^4$ leaves a smooth strictly positive limit $A_c/(800y)$ at either spatial join by the same edge scaling. Connection corrections contain extra vanishing spatial jets, and each Einstein entry divided by that factor is smooth there. Thus use the quotient on collars and the sum of curvature squares on the compact middle, nonzero by the mixed tangent mean. Patch by smooth partitions. **Do not zero-extend the coefficients at the joins:** a nonzero fourth-order term cannot be continued that way smoothly. Smoothly extend one-sided weights into the flat regions (locally extend smooth functions on a closed half-space, then cut off); keep the explicit fourth-power factor at temporal ends. Only the weights need this extension; the monomials already vanish there. Restore $(L_0/\ell_P)^2$ at fixed scale. This gives $\mathcal Q=G$ and a zero residual: the former fails all four conditions, the latter saturates all four. Conservation is tautological by Bianchi, not evidence of a covariant prescription, field content or state.

## 4. Earlier objections and attempts to break the reduction

**R18a, b, b.1, c, d, d.1 — §§1–4.** The witness forces $L\ge T+\delta$. Subtracting the tilt cost at most $\delta/2$ excludes every exterior dominator as well as a boundary winner. Two nonnegative projected improvements have nonpositive weighted sum with strictly positive weights. This proves support on all competitors but not a global maximum. Without escape, adjoining $(-3n,3n)$ to the ball example destroys support while leaving the truncation alone. The singleton without unit variations shows why existence is separate. A positive second derivative of the squared objective gives positive first derivative on a short right interval, contradicting the mean value theorem. The cross term is $L$ times the primitive difference by FTC; the remaining square is $(r-1)^2+r\|\eta-\xi\|^2$. Equal unit velocities are allowed. Repeating an arm works for the scalar inequality, not a trace. A primitive perturbation vanishing at both ends changes density at any chosen point, and stretching makes the constant density arbitrarily small with zero derivatives.

At the ball tie $r=3$ an interior pair still requires screens; above it none does. The quartic optimum away from equality is the capped positive cube root and the two initial velocities coincide because $q+(1-q)=1$. At equality $5/4$, the sum is $-1/(8C_{\rm size})$, product $-1/8$ rather than the ball's $-9/8$; no uniform unscaled negative upper bound. At tilt coefficient $3/4$ the witness survives a boundary tie, not universal interiority. At $5/8$ the offset, radius and translation $15/8,1/16,23/16$ give $523/256>517/256$ but projection below $3/2$. Above $3/4$ the stated small ball loses even to the boundary alone. The flat translation has only $(\Gamma_{\rm coord})^i_{\tau\tau}=-H_{\rm flat}''n^i$; antisymmetrization and products vanish. Frequencies are $1,1$. Full competition reaches $5/2>9/4$, preserving support but violating escape. This is not a counterexample satisfying all the geometric assumptions.

**R18P1 / P07f-P1, P1.1–3; v5C1, E1, P1; v6M1; R4, R6, S10d/.7 — §§4.1–4.4 and 5.** The inverse time component and lapse-one cone give precisely the measurable control ball. Entire subarcs travel at most two; starts beyond six remain outside three. The drift-subtracted increment inequality passes to uniform limits of bounded 3-Lipschitz graphs and differentiates back almost everywhere. The core witness is flat. At each qualifying winner, stationarity for both signs of launch at fixed control fixes the adjoint at $re$ initially and $e$ finally, including longitudinal response $r$. Maximizing against its normalized direction forces the unique maximizing unit control a.e. The coupled system is then smooth. In the time momentum equation the explicit flow time derivative cancels; (8) follows. Orthogonal parallel fields modulo the null tangent keep their Gram matrix. Differentiating the adjoint pairing makes the control variation tangent; normalization realizes the two-sided families with one common time map. Varying zero action twice gives kinetic minus tidal with final minus initial endpoint accelerations of weights $1,r$. Applying the pre-unit Hessian to both columns gives (9); at unit weight the upper bound $L\le5/2$ gives (10), not a lower-length argument.

A bypass anywhere can be bracketed beyond both cuts and both bypass ends. Slowing short flat pieces at those outer ends leaves strict distance slack. Propagating the other controls inward preserves the timelike connection by openness; the actual cut crossings strictly improve both projections. This uses **all** competitors. The open slab extends and truncates the geodesic; attaching both flat ends does not remove wall or launch violations. The full chart has Cauchy slices by bounded-speed continuation and the selected line has infinite affine tails. For any normalized geodesic, even spacelike, on excursions $|\alpha|>1$ the momentum-square ratio is at most two, so each log-speed excursion costs at most $10\int w$, restarting at unit crossings. This bounds velocities at any finite affine endpoint. In both full examples a short convex-neighborhood geodesic from an interior image point to a proposed boundary point contradicts completeness and uniqueness in any connected smooth same-dimensional extension. No low-regularity claim, spherical extension or antipodal cut here.

At a fixed projection $-n$ the drift envelope can be unattainable. Joint maximization permits replacing that direction by $n$. The divided-difference integrating factor preserves strict loss; depth two has unit gain and zero gain derivative and depth four onward zero gain. Comparison with six confines interior winners to $(2,4)$ with positive gain, and the quotient by six minus depth gives transition strictly between $1/4$ and $1/2$. Equality requires axial unit control and a constant transverse offset. Stationarity gives $\int\beta=\log r>0$, so a strict drop eliminates the offset, even between entire transverse planes. No uniqueness of optimizing depth needed. The measure $\alpha\beta\,d\tau$ has mass $\Delta=1/12$ strictly in $2<y<3$, giving (13). This also gives path genericity by contracting [3] (9) with a complementary null vector and transverse vectors. Exterior flat lines defeat global genericity. Rotational symmetry forces the normal screen Jacobi matrix to be scalar, initially identity with zero derivative; nonpositive Ricci makes its positive scale convex up to any first zero, excluding that zero. No shear inference needed.

**R18v4C1–2, P1–2, P4a–b, E1; v6P1; R3, S10.1.** From the connection blocks in the attachment, in cut units
$$
4G_{00}=a_1^2-a^Ta,\quad 2G_{0i}=n_i\operatorname{tr}H-H_{1i},\quad
G_{ij}=D_0\Theta_{ij}+a_1\Theta_{ij}+\tfrac12(a_i a_j-|a|^2n_i n_j)-\delta_{ij}(Y_{0,1}+(3a_1^2+|a|^2)/4).
$$
Both axial accelerations have time component $+a_1$, spatial parts $\pm a$. Thus (11) and (12), including cancellation of all material derivatives in the latter; reversing the longitudinal sign would be erroneous. Averaging the two local directions removes the Laplacian, unlike integration on one line. Initial-unit normalization divides the complete integral by $r$, not $r^2$.

One derivative per box costs inverse half-width through order four. Cartesian radius costs $1,1/y,3/y^2,15/y^3$ suffice by differentiating the tangent projector. In the weighted coordinate jet norm the curvature bound is $307200+442368=749568$, and output rank/order pairs $(4,1),(5,0)$ give factors 4672, 3520; product $12326975569920$ exceeds $749568^2$. The amplitude-two shift and half-widths $3.125\times10^{14},10^{15}$ in Planck lengths permit simultaneous absolute Eulerian bounds $10^{-26},5\times10^{-39},2.5\times10^{-51}$ at the stated dilation, not uniform under boosts or wall narrowing. A transverse mean-value sectional witness is Planckian at $L_0=\ell_P$. The nearer-end envelopes integrate to $\ell,\ell^2/4,\ell^3/24$; (13) gives strict affine sup floors $1/18,2/9,4/3$ in the corresponding cut units. Any finite pointwise second-derivative to amplitude bound forces the contraction to vanish by short-interval iteration from a flat join. Thus dilation passes the absolute test only; the flat control passes both but fails escape.

## 5. Physical interpretation and remaining mathematical checks

**R18P1.4, M4.1, v3P1, v4P3; R2, R5, S10b/.6.** With light speed and $\hbar$ one, $G_N=\ell_P^2$, $\kappa=8\pi\ell_P^2$ gives minimum normalized coupling exactly one by stipulation. Stress enters the model with this **positive** factor; moving a curvature term from the left reverses its sign. Both model and residual have inverse-length-squared units. The zero model sets counts of real scalars, Weyl or Dirac spinors and vectors under either convention to zero, all finite counterterms to zero and includes no independent state. For $\Lambda=0$ the transverse witness gives $-10^{-32}\ell_P^{-4}/(8\pi)$ at the large scale; the density minimum is $100m(0)^2$ times that, and the axial-test physical total at the knot is $-F/(8\pi\ell_P^2L_0^2)$. The stress integral is inverse length cubed. No nonzero species count follows. Masses $-1,2$ with positive weights $3,1$ reverse an average. Here nonpositive pointwise line sign yields the stated sandwich between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$, no universal variable-coupling floor. For separately conserved total and time-only varying coupling, Bianchi forces a vanishing Eulerian row wherever the coupling changes. The flat exterior then forces zero cosmological constant; (11) forbids this variation on active slices.

**R18v7C1, P1, E1, E2; v8C2; v9E2.** The fixed-direction expression is affine in squared latitude and concave in pulse height; it suffices to compare the attained corners. Centered averaging preserves even decrease by the endpoint difference rule. Positive covariance of the decreasing box density and mollifier on the unit half-interval gives $m(0)>115/384$. The central equator beats all poles since $400m(0)^2+8m(0)>20m(0)$, and $F'$ there is negative. At the central peak sphere $Y_0=Hn$; substituting the tensor in §4 above into the direction test yields the Gram remainder in v11. The squared radial-axis cosine is at most $3\omega_r^2+3(1-\omega_n^2)/2$ by projection, and $2(1-\omega_n)\gamma\omega_r\le(1-\omega_n)^2+\omega_r^2$. The surviving coefficient $A_{\rm s}^2-7h_{\rm s}/2>0$ forces $\omega_r=0$ at equality, and the latter square then forces $\omega_n=1$. Only forward equatorial tests minimize **on that sphere at that time**. The axial oblique gain $4/25$ would need its own expansion cap.

The [separate .19m sign partition](../../logs/20270101T010003Z.md) concerns the numerator alone. For $F/200=2m^2-m'+q_wm$ as a function of $x_w$, reflection favors the positive side. On $[0,1]$, $96m''=-24+18\mathbb E|x_w-V_\psi|$ and $m'''=3\Pr(|V_\psi|<x_w)/16$. Up to $1/2$, $|m'|\le1/8$, $-96m''>11.4$; thereafter $|m'|<15/96$, $-96m''\ge6$, $m'''\ge3/32$. With $m>7/30$ these make $4(m')^2+(4m+q_w)m''-m'''+2q_w^2m'+2q_w^3m$ negative. The first derivative starts positive. From one to $3/2$ the next truncated cubic gives increasing $m''\ge-1/16$ and convex $m'$ below $-.13$ at both ends, $m>1/8$, hence negative derivative. At $3/2$ the correction to $96m''$ costs at most $24/16$ against 3 by central concentration; through two $m''$ increases, then $96m''\ge18-6x_w$ through $7/3$. Beyond that the spline itself is convex on all sampled arguments. Convexity to the zero edge gives $-m'\ge m/(5-x_w)>q_wm$ from $3/2$ onward, so the derivative remains negative. Unique maximizing radius for this direction; the reported $2.43424718$ remains a numerical location, not a proved decimal or an optimizer for $F/D$.

**R18v5P2, E3; v6E1; v7P4, E3, P2.** The axial block has mixed eigenvalues $\pm i f_{\rm ax}$, persisting locally under symmetric perturbations. Complex bilinear extension of self-adjointness forces conjugate orthogonality; a timelike eigendirection would force real spectrum. No single perfect fluid or inference of dynamical stability. At fixed timelike candidate, minimizing over real eigenvalue leaves squared correction $f_{\rm ax}^2z_*+p_\perp^2z_*(1-z_*)$. A scaled reflection attains the directional norm. Concavity on $(1/2,1]$ gives (14); below $p_\perp^2=2f_{\rm ax}^2$ only the null limit achieves the infimum in the closure. Fixing $0<\chi<1/2$ on a strict incoming drop keeps the observer timelike with infinite proper tails. The material derivative contains $+w^2\chi\chi''$; the bounded correction cannot prevent the log derivative producing both regimes and a pure-flux event. At that event the axial repair leaves null dust. The isotropic result has positive semidefinite covariant matrix and positive trace reversal on timelike vectors but paired value $-a_{\rm ax}/2$ at axial cosine $1/2$. Separate conservation of a smooth spacetime-compact residual under DEC bounds every spatial entry by its density using paired null tests. Divergence of the Eulerian current gives the minus-strain integral; Grönwall from zero then kills the density and causal flux kills the remaining row. NEC alone is insufficient.

| Object, global unless marked | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar data | undefined | undefined | undefined | undefined |
| Flat Einstein, vacuum total and zero-model residual; either zero model | saturated | saturated | saturated | saturated |
| Left-side $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, specified positive-law total, zero-model residual | fails | fails | fails | fails |
| Residual under excluded event cap, launch hypotheses or separate little-$o$ test | fails | fails | fails | fails |
| Model if residual passes at a negative witness | fails | fails | fails | fails |
| Pure flux, axial correction result at event | holds | holds | holds | holds |
| Pure flux, isotropic correction result at event | holds | holds | fails | holds |
| General model, unrestricted residual, scalar mask alone, unsourced stress | unknown | unknown | unknown | unknown |
| Separate artificial .19n/o residual / negative-dust model | holds / fails | holds / fails | holds / fails | holds / fails |

A negative null contraction anywhere defeats WEC and SEC by a limit, DEC by WEC. Unknown means not determined by the stated information.

**R18v8E3, P1; v9P1, E3 — separate .19i,n,o only.** In the [spatial and time patches](../../logs/20270101T020003Z.md) freeze the tangent slots first. Two more tangent derivatives give $3(1-(n\cdot Z)^2)(\chi''/y^2-\chi'/y^3)$ in the Hessian difference. At either collar $m_c\le d|\chi''|/3$ from the cubic integral. Signed multiples therefore dominate $w(m_c+|\chi''|)$: one connection times a bounded derivative is $O(wm_c)$, differentiated connections times curvature are lower order uniformly at the edge. On closed middle annuli the positive $w''m_c$ term dominates near time joins and squares of the nonzero mixed entries pay on compact active remainders. To cover $|w'|m_c$ as well, the coordinate-time acceleration multiplies a projected spatial derivative with a tangent killing the highest radial derivative. For Eulerian slots the double advection instead has coefficient $\gamma^2(3\gamma^2-1)/2$ on the third radial derivative before adding the unnormalized cross-axis evaluation. That adds $\gamma^2(1-\gamma^2)$, leaving $\gamma^2 A_c$ with favorable sign on both collars. No fourth radial term survives; $(w')^2\le2\|w''\|_\infty w$ controls products at simultaneous joins. With the extra freedom to assign every entry, adding positive dust at least six times the Euclidean operator norm of $G$ pays for paired causal tests and trace reversal (norm at most three times that of $G$); the model is negative dust. Nontrivial compact DEC residuals so constructed cannot be separately conserved. No transfer to constant lists or a quantum state.

**R18v5C2, P3, E2 — §4.6.** Angular integral $8\pi/3$ gives signed peak $-L_0W^2J/(12G_N)$, not ADM mass. Width $1/6$ and flat joins force $J>6$. Extend the loss constantly and the pulse by zero on unvisited pieces. Then $P'=\alpha w C'/(1+wC)$, so $\alpha(1+WC)$ increases weakly from $r$ to $1+W$. This yields the two cutoff bounds. The gaps are $2\int(\Delta-P)dX$ and $2\int P\,dX$. Weighted Cauchy is strict by zero slope at the edge with positive weight. Stieltjes integration against $C$ and $-(1-C)$ yields the factors $r/\alpha^2$ and $(1+W)/\alpha^2$ against $dP/W$ even with plateaus. Substitution of $\sqrt{\Delta-P}$ and $\sqrt P$ gives the arctangent and inverse hyperbolic tangent, respectively. Each controls only its own edge. Narrowing the rise keeps the chosen tilt interior since $1/12<1/4$, not the common derivative budget.

**R18v6M2, v7P3, v8P1 — separate .14d–i.** In the [relaxed problem](../../logs/20261230T030002Z.md), the product of the integrals of the shifted square-root weight and its inverse decreases strictly from infinity to one by Cauchy, giving the unique multiplier at cost cap $J_0>6$. Positive endpoint slope excludes smooth attainment. At $\Delta=1/12,W=2$, the convex inner ideal has $\chi\le6/y-2$, launch level $23/26$ reached by $52/25$, and travel from three at least $(4\log2-1)/3>1/2$. The derivative $r-3/(1+2\chi)$ selects the unique entering winner; nonentrants gain at most $1/2$ to three and $2/3$ to $7/2$ and then zero. Smaller budgets before compression and smoothing retain the cap. For the [outer sharpening](../../logs/20261230T180002Z.md) the shallow integral of $\Delta\mu v_0$ over $[1/120,1/60]$ is $\Delta\mu/9600$ for slope floor $\mu$. For deeper launches the gain after the core allowance exceeds $9/14$, leaving $11/84$ above the low wall after division by three and subtraction of $1/12$. Width $\ge1/(576J_0)$ for the passive rise controls remaining loss **at the upper crossing** by 288 times budget times excess. Charging high slopes by $18/\mu$ and low slopes by the square error yields the stated third alternative. The diagnostic at $J_0=14.226877$ is not a certified cost for (6); do not transplant the restricted relaxation to (15).

## 6. Primary comparisons and formal boundary

I opened the following primary texts at the indicated passages. I did not use abstracts as evidence or rely on later editions or on numerical implementations.

* [1, §3 p.17 before (3.9)](https://arxiv.org/pdf/math/9207212): opposite off-diagonal identity blocks at unit penalty, evaluated on scaled velocities, no admissibility result. [2, Condition 1(i–ii), (3)–(8), pp.4–6](https://arxiv.org/pdf/gr-qc/9805003): spacelike-geodesic surfaces, isolated causal pair, path genericity, negative Ricci sign, terminal comparison; no use of the intervening shear inference. [3, (2),(9), Theorem 1 p.6 and (16)–(17), Theorem 2 pp.12–13](https://arxiv.org/pdf/gr-qc/0007021): convergence and all-line genericity in both, completeness and **both** events outside the enlarged compact in the first; smooth conformal embedding, timelike boundary, strong causality and compact diamonds in the completion, relative boundary of the interior-reachable set in the second.
* [4, I Condition 1, IV.1 Theorem 1, proof and example, IV.4 end](https://arxiv.org/html/0705.3193v2): conjectural self-consistency, simple connectedness, asymptotic flatness, global hyperbolicity, genericity and null-infinity ordering; homotopy bypass and partial integrals differ here. [5, end §1, §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1): $+---$, $G=-8\pi\mathcal T$, affine normal, fixed final point, terminal minus initial acceleration, negative transverse kinetic sign, weight one to zero. [6, §2 pp.3,9–10 (1),(11), Theorem 2.7](https://arxiv.org/pdf/math/9905136): same commutator, negative initial and positive final shape terms, both normal incidences, terminal tangent coverage and inclusion of the relevant Jacobi subspace. Neither supplies our controlled moving ends.
* [7, (2.1) and after, (2.3), (3.2), (3.19)–(3.22), (4.1), (7.34)](https://arxiv.org/html/2105.03079v2): bounded smooth flow minus ADM shift, unit lapse, flat slices, symmetric gradient, divergence minus trace gradient and material derivative signs as used above. The Eulerian evolution test for the total is not the residual argument. [9, II (1)–(2),(4)–(5),(10),(13),(15)–(16), III (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2): moving center, axis $z$, absorb $8\pi$ at matching spatial jets; directional cancellation and weak-field sign are not the launch result. [15, Appendix A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824): same signed quadratic cost with inverse-radius tail to infinity, not finite smooth joins.
* [10, v6 (8), §2.3 (22), Theorem 1, §3.5 (35), Table 8(a,b), Appendix E Corollary 2 (58) and proof](https://arxiv.org/html/2602.18023v6): real symmetric pointwise test, DEC also needs WEC, Euclidean null normalization divides by $\sqrt2$. Initial-unit finite windows and coordinate-path projections do not bound our complete final-unit line. [13, §2 (21)–(24) and §5 conclusion](https://arxiv.org/html/1802.00865v2): opposite contravariant flux, stripped core only at vanishing transverse pressure, algebraic stability. [14, v1 §3 (8),(11)–(12), §§4.1.2 and 4.2.1, Fig.6(a,c) caption and axial discussion](https://arxiv.org/html/2512.18008v1): minus-flow metric and numerical axial classification; no all-radii transfer to flat collars, and the orthogonality argument does not prove instability.
* [16, §3 Theorem 1 and (6) p.4](https://arxiv.org/pdf/1406.5915): conservation and DEC on relatively compact timelike-flow region between locally achronal surfaces; here compact tensor support on whole slices. [21, opening conventions and §IV.A pp.16–17 (136a)–(142)](https://arxiv.org/pdf/gr-qc/0512118v2): scalar Hadamard ambiguity, Hawking–Ellis geometry, discard ambiguities divergent in the massless limit. In four dimensions the three variations have curvature products and second derivatives with the Gauss–Bonnet relation $1,-4,1$. In (139) the mass-four metric drops from a null test and the mass-squared Einstein term is **not** in the list. A right-hand physical stress coefficient takes $+8\pi$ before slot expansion; no action-sign identification, full-state or order-reduction inference.

**R1, S10.4, S12b — partial.** Only read-only status of the existing achronal-endpoint-deficit project, not a verification job. Stripping display prefixes and restoring the final LF matched the public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dee9ea41d3310da2230542741a08a92d63b90b10/research/proofs/achronal-endpoint-deficit/Challenge.lean) SHA-256 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617 and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dee9ea41d3310da2230542741a08a92d63b90b10/research/proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61. The lock is intact and submitted root bytes hash to Main too.

* Lines 1–46 match literally: Euclidean Fin 3, pairs, scaled displacement, inclusive truncation, projected global support allowing ties, local feasibility with everywhere endpoint derivatives, unit speeds only at zero, velocity derivatives there, continuous integrands on the closed interval and two-sided primitive derivatives there. Orthogonality is between arms at each end, not to $e$.
* Challenge 51–65 equals Main 106–120. Positive parameters, compact truncation, witness, inclusive tail and **every** qualifying aligned interior maximizer at **every** tilt above one in the premise. Selected tilt, attainment, support, alignment, gain and orthogonal existence in the conclusion, then **any** pair on any common nondegenerate interval. Challenge 66 is the placeholder. Main 48–101 proves the second derivative and arm inequalities (reverse triangle suffices), 121–174 selects and adds. The root stops at the weak product bound. Strict negativity is arithmetic. No examples, alternate scales, trace, metric reduction or supplements are certified.
* 12 Dec 2026 UTC: creation 05:56:51 → proved attempt 186 06:00:47 (zero errors/sorries) → [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e, 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default. The [handoff](../../logs/20261230T180002Z.md) reports Interacting 247/1209 at 06:01:38 **before** completion and FreshVerify 248/1222 at 06:02:30 **after**. Neither dates the control route.
* All seven public input hashes match both checksum list and receipt, including Mathlib-only Statements. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) ce3552647dda targets only Arrival.advance in Challenge/Main, nanoda enabled, permitted propext, Classical.choice and Quot.sound matching the root. Export reports run-file config and matched build sidecar. Lean v4.35.0. The status tail warns about module imports and stale Mathlib revision. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20 requests input tag v4.35.0 instead of Lake's SHA, but the [public tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0), resolution, Lake pin and export HEAD agree on 56a005855ea17e0b0958f73ec801ae140b0a1679. I retrieved package configs at this and all eight resolved pins: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607.
* Anonymous public revision metadata and raw manuscript checks at the [§6 revisions](endpoint-deficit.md): Dec 12 06:17:31 v1 a7f5001c → 08:25:07 reports 2–3 still v1 → 09:11:40 [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → 11:11:33 2241023 still v1 → 19:14:16 v2 8dc0118a [missing both roles](../../logs/029-draft-and-request-reconciliation.md), historical HOLD-EXCLUDE → Dec 13 06:19:18 v3 cdbfa91a → Dec 28 16:28:42 v4 4727c47b → Dec 29 07:23:17 v5 8e0acb88 → Dec 30 03:22:54 v6 68517157 → 18:21:54 v7 83f004d5 → Dec 31 09:46:33 v8 23c1720c → Jan 1 2027 01:17:29 v9 72fc34e6 → [16:21:54 v10](https://github.com/benbromhead/alcubierre_metric/commit/dee9ea41d3310da2230542741a08a92d63b90b10) 6c8dd7b9. Successive pairs 4–5 through 18–19 were present at v3–10; the latter pair matches local bytes. Nine public archive files were identical at backfill, 2241023 and v3–10. This establishes access, **not** public challenge-first order or independent replay.

**R18v5E5, v8E1 — textual correction supported, authentication HOLD.** [8] now agrees with the [Dec 31 comparison](../../logs/20261231T090003Z.md) and Jan 1 closeout, not the transposed [041](../../logs/041-hourly-findings-posts-38453871.md) or Dec 30 line 245. [009](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md) alone cannot bind pairs. The reported 05:52:43 lookup 2b2d309c identifies JointEnergy 236/1094 05:49:43, body 9ebd371c, revised note e737f68c, then TimeTransfer 235/1099 05:50:03, body e8a0b6b0, note 48ee7fa4. CheckRoutes 237 at 05:53:28 body 45c47aef is not authentication of 1127 or the older digest. Original attachments, sender-bound custody, blind review and priority unchecked. Historical imports, exact checker builds, original logs and pre-backfill versions are internal-only or unavailable; the historical run is not independently replayable from this extract.

**R18P2 / P07f-P2, v6M3, P2, S10e/.8:** the abstract distinguishes the two regimes, fixed frame, expansion and scope; keep separate boost, loss, flux and derivative symbols. **R7, R9, S10a/c/.2/.3/.10:** separate from FRW synthesis, stationary P05, propulsion or verified-pipeline claims. **R10–17, R19; S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2, S08a–e:** different reductions; no sibling request closed. **S11a/a.1, b/b.1/b.2 including a–f, b.3–4, S10.9:** anomaly, order reduction, Jordan-frame and closed cosmology texts are not premises; their original access and comparison gaps remain unchecked here. **S12a–c, R1/R8, S10.4/.5 HOLD:** this is the correctness role only. Require an independent physical-relevance review and own run on these same bytes, authenticated ordered inputs, independent clean pinned replay with warnings, axioms and checker exits recorded, and a **human QFT-on-curved-spacetime specialist before submission**. Reopen affected findings on changed evidence or manuscript.

## 7. Attached independent calculation

Invocation: **bun -** with the entire JavaScript block as standard input. I ran it in isolated JS eval, Bun 1.5.0, no packages, project imports or prior scripts. This is symbolic and rational interval arithmetic, **not Lean**. Assumptions: signature $-+++$, unit lapse, scalar axial flow, slot order of v11. For the event pass take the open peak plateau; for the corner test keep arbitrary coordinate-time jets. Matrix entries follow from $\nabla_iD_j=\Theta_{ij}D_0$, $\nabla_iD_0=\sum_j\Theta_{ij}D_j$ and torsion. The normalized moment maps start from both endpoints. Small dyadic polynomial coefficients are exact; fixed-point interval operations round outward at $10^{-36}$. The square-root bracket for rotation is checked by squaring. No parity deletion before differentiation.

For [24] only, composite Simpson uses 65,536 equal subintervals for the half-normalizer and 12,288 for each tail. Here is a separate error proof. For real $0<t\le h\le1$ on the complex circle $|z-t|=t/2$, $\Re(1/z)\ge2/(3t)$, $\Re(1/(2-z))>0$, $|h-z|\le3/2$. Thus by Cauchy's estimate the fourth derivative of $(h-t)^j\exp[-1/(t(2-t))]$ for $0\le j\le4$ is bounded by $24\cdot16(3/2)^4t^{-4}e^{-1/(3t)}\le24\cdot16(3/2)^4(12/e_{\rm nat})^4<10^6$, where $e_{\rm nat}=\exp(1)$. Flatness handles zero. Add $10^6h^5/(180N^4)$ to each side. For exponent magnitude above 100 use $[0,10^{-36}]$; otherwise the positive exponential at divided argument below one has Taylor tail $<2/33!<10^{-36}$. Invert and square seven times. The subtraction of the truncated-power integral is **outside** the central polynomial.

Output key: jet strings start with x; a,b,c,t denote derivatives 1,2,3,time. Colon pairs are outward integer endpoints. Moment rows scale by $10^{19},10^{16}$; off-knot lower by $10^{12}$. Event rows: name (or radius times $10^9$), curvature and first-derivative upper bounds times $10^6$, rank-six top times $10^{11}$, runner-up times $10^6$, traced deficit times $10^{11}$, ratio times $10^{17}$, winning words. Trace inputs scale by $10^{11}$. Old majorants scale by $10^6$, then one maximizing word. Normalizer scales by $10^{14}$, branch difference by $10^9$. Interval row: curvature cap times $10^6$, remaining rank-six cap times $10^3$, count above 1170. Branch rows: slope times 100 and ratio derivative numerator times 10. Corner row: contractions checked, surviving error terms, largest degree, maximum total time order and maximum excess spatial order. Last row: maximum single-factor time order across the entire second derivative.

~~~js
// Jets: letters a,b,c = partials along 1,2,3; an empty suffix denotes b itself.
const I=[0,1,2,3], S=[1,2,3], axis=' abc';
const words=d=>Array.from({length:4**d},(_,k)=>k.toString(4).padStart(d,'0'));
function arrays(unsigned=false,pulsing=false){
 const empty=()=>new Map, pair=(i,j)=>i===1||j===1;
 function bump(P,c,...terms){if(!c)return;
   let key=terms.join(' ').split(' ').sort().join(' '), v=(P.get(key)||0)+(unsigned?Math.abs(c):c);
   if(v)P.set(key,v);else P.delete(key)}
 function diff(P,i,Q,t){for(const [key,c] of Q){let a=key.split(' ');
   for(let j=0;j<a.length;j++){
     let suffix=(a[j].slice(1)+axis[i||1]).split('').sort().join('');
     if(!i&&pulsing)bump(P,c*t,...a.with(j,'x'+(a[j].slice(1)+'t').split('').sort().join('')));
     let f=a.with(j,'x'+suffix); if(!i)f.push('x'); bump(P,c*t,...f)
   }}}
 // L[i][j] is a list (output, coefficient, jet) for nabla_i D_j.
 const L=I.map(()=>I.map(()=>[]));
 for(const i of S)for(const j of S)if(pair(i,j)){
   let q='x'+axis[i===1?j:i],v=i===j?1:.5;
   L[i][j].push([0,v,q]);L[i][0].push([j,v,q]);
   if(i!==j||unsigned)L[0][i].push([j,i===1?v:-v,q]);
 }
 // R = dL + L wedge L in the anholonomic basis; dL includes the bracket.
 let R={},U={},V={};for(const s of words(4))R[s]=empty();
 for(const i of I)for(const j of I)for(const k of I){
   function put(l,c,...jets){bump(R[''+i+j+k+l],l?c:-c,...jets)}
   for(const [x,y,t] of [[i,j,1],[j,i,-1]]){
     for(const [m,h,q] of L[y][k]){
       if(!x&&pulsing)put(m,t*h,q+'t');
       put(m,t*h,'x'+(q[1]+axis[x||1]).split('').sort().join(''),...x?[]:['x']);
       for(const [l,g,p] of L[x][m])put(l,t*g*h,p,q)
     }
     if(!x&&y)for(const [l,g,p] of L[1][k])put(l,t*g,p,'x'+axis[y]);
   }
 }
 for(const [T,H] of [[R,U],[U,V]])for(const s in T)for(const i of I){
   const P=H[i+s]=empty();diff(P,i,T[s],1);
   for(let j=0;j<s.length;j++)for(const [a,g,p] of L[i][s[j]]){
     let r=s.slice(0,j)+a+s.slice(j+1);
     for(const [f,c] of T[r])bump(P,-g*c,f,p)
   }
 }
 return [R,U,V]
}
const T=arrays();console.log('nonzero',T.map(A=>Object.values(A).filter(x=>x.size).length).join());
function onAxis(Q){return [...Q].filter(([s])=>s.split(' ').every(x=>!((x.split('a').length-1)%2|| (x.split('c').length-1)%2)))}
for(const s of ['202010','022010','222020','222120'])console.log(s,onAxis(T[2][s]).map(([x,c])=>c+'*'+x).join(';'));
const B=10n**36n, low=(x,y)=>x/y-(x%y<0n?1n:0n), hi=(x,y)=>-low(-x,y);
const num=(x,y=1)=>[low(BigInt(x)*B,BigInt(y)),hi(BigInt(x)*B,BigInt(y))];
const hull=(l,r)=>[l[0],r[1]],neg=x=>[-x[1],-x[0]], add=(...a)=>a.reduce(([p,q],[x,y])=>[p+x,q+y],num(0));
const min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
function mul(...args){return args.reduce((x,y)=>{const a=x.flatMap(i=>y.map(j=>i*j));return [low(a.reduce(min),B),hi(a.reduce(max),B)]})}
function div(x,y){if(y[0]<=0n)throw Error('divisor');return mul(x,[low(B*B,y[1]),hi(B*B,y[0])])}
const upper=x=>max(-x[0],x[1]), abs=x=>[max(0n,max(-x[1],x[0])),upper(x)], fmt=(x,n=11)=>{let d=10n**BigInt(36-n);return [low(x[0],d),hi(x[1],d)].join(':')};
function moment(depth){let u=hull(num(0),num(1));for(let j=depth-1;j>=0;j--)u=div(num(2*j+1),add(num(4*j+8),mul(num(-2*j-5),u)));return u}
const u=moment(96),v=mul(add(mul(num(8),u),num(-1)),num(1,5));console.log('moments',fmt(moment(64),19),fmt(u,16));
{const w8=moment(8);const f=mul(num(1,864),add(num(248),mul(num(-54),[w8[1],w8[1]]))),g=mul(num(1,864),add(num(108),mul(num(-81),[w8[1],w8[1]])));
console.log('off-knot lower',fmt(add(mul(num(400),f,f),mul(num(200),g),mul(num(600,73),f)),12));
}
const knot=[add(num(1),mul(num(1,48),add(num(28),mul(num(-12),u),mul(num(3,4),add(num(1),mul(num(6),u),v))))),
 mul(num(-20,96),add(num(23),mul(num(-3),u))),mul(num(-200,96),add(num(15),mul(num(-9),u))),num(125),num(3750)];
function entries(y,b,kind=0){
 const q=div(num(1),y),m=mul(q,b[1]),n=mul(q,add(b[2],neg(m))),o=mul(q,add(b[3],mul(num(-2),n)));
 const Z=num(0),jets={x:b[0]};for(let j=1;j<=4;j++)jets['x'+'b'.repeat(j)]=b[j];
 for(let p of ['aa','cc']){
   for(let j=0;j<3;j++)jets['x'+(p+'b'.repeat(j)).split('').sort().join('')]=kind?num([4,19,144][j]):[m,n,o][j];
   jets['x'+p+p]=kind?num(29):mul(num(3),n,q)
 }
 jets.xaacc=kind?num(10):mul(n,q);
 return (kind===2?arrays(true):T).map(A=>Object.fromEntries(Object.entries(A).map(([s,P])=>[s,
   add(...onAxis(P).map(([k,c])=>mul(num((kind?Math.abs(c):c)*16,16),...k.split(' ').map(z=>jets[z]))))])))
}
const mx=A=>Object.values(A).map(upper).reduce(max), cap=A=>fmt([0n,mx(A)],6).split(':')[1];
function rotate(A){for(let j=0;j<Object.keys(A)[0].length;j++){
 for(const s in A)if(s[j]==='2'){
   const t=s.slice(0,j)+'3'+s.slice(j+1),x=A[s],y=A[t]; A[s]=add(x,neg(y));A[t]=add(x,y)
 }}
 const is=mul(num(1,2),hull(num(14142135623730950488n,10n**19n),num(14142135623730950489n,10n**19n)));
 if(mul(is,is)[0]>B/2n||mul(is,is)[1]<B/2n)throw Error('root');
 for(const s in A)for(const i of s)if(i>='2')A[s]=mul(A[s],is)
}
function inspect(name,X,counts){const [R,U,V]=X;
 const F=neg(add(...I.flatMap(i=>['00','01','10','11'].map(j=>i?R[i+j+i]:neg(R[i+j+i])))));
 const top=Object.keys(V).sort((s,t)=>Number(upper(V[t])-upper(V[s]))),first=abs(V[top[0]]),next=abs(V[top[counts]]);
 if(top.slice(0,counts).some(s=>abs(V[s])[0]<=next[1]))throw Error('overlap');
 console.log(name,cap(R),cap(U),fmt(first),fmt(next,6),fmt(F),fmt(div(F,first),17),top.slice(0,counts).join());
}
const X=entries(num(12,5),knot);inspect('axis',X,8);
console.log('trace inputs',fmt(X[2]['202010']),fmt(X[2]['303010']),fmt(X[2]['302010']),fmt(X[2]['203010']));
X.forEach(rotate);inspect('diagonal',X,16);
for(let k of [2,1,0]){
 let Y=entries(num(73,30),k?[num(3,2),num(7),num(34),num(250),num(3750)]:[hull(num(1),num(13,9)),hull(num(-20,3),num(-11,2)),hull(num(-100,3),num(-22)),hull(num(125),num(250)),hull(num(2400),num(3750))],k);
 console.log('old',k,Y.map(cap).join(),Object.keys(Y[2]).find(s=>upper(Y[2][s])===mx(Y[2])))
}
// Optional separate [24] check. Composite Simpson; enclose e^{-a} via e^{a/128}.
function weight(s){if(!s[0])return num(0);
 const a=div(num(1),mul(s,add(num(2),neg(s))));if(a[0]>100n*B)return [0n,1n];
 const z=mul(a,num(1,128));if(z[1]>=B)throw Error('range');
 let p=num(1);for(let i=32;i>0;i--)p=add(num(1),mul(z,p,num(1,i)));
 p=div(num(1),add(p,[0n,1n]));for(let i=0;i<7;i++)p=mul(p,p);return p
}
function integrals(t,n,m){let sums=Array.from({length:m},()=>num(0));
 for(let i=1;i<=n;i++){
   const s=mul(t,num(i,n)),d=mul(t,num(n-i,n));let val=mul(weight(s),num(i===n?1:i%2?4:2));
   for(let j=0;j<m;j++){sums[j]=add(sums[j],val);val=mul(val,d)}
 }
 const err=mul(t,t,t,t,t,num(1000000,180n*BigInt(n)**4n))[1];
 return sums.map(x=>add(mul(x,t,num(1,3*n)),[-err,err]))
}
const Z=mul(num(2),integrals(num(1),65536,1)[0]);console.log('Z',fmt(Z,14));
function profile(r){const x=add(num(25),mul(num(-10),r)),h=add(x,num(-1));
 const M=integrals(h,12288,5).map(p=>div(p,Z));
 const ut=moment(144),vt=mul(num(1,5),add(mul(num(8),ut),num(-1)));
 const P=[mul(num(3,4),vt),add(num(32),mul(num(-12),ut)),mul(num(9,2),ut),num(-4),num(3,4)];
 let jet=[];for(let j=0;j<=4;j++){
   let z=num(0),tail;for(let i=4;i>=j;i--){let k=1;for(let l=0;l<j;l++)k*=i-l;z=add(mul(z,x),mul(num(k),P[i]));if(i===4)tail=mul(num(k),M[4-j])} z=add(z,neg(tail));
   jet.push(add(num(j?0:1),mul(num((-10)**j,48),z)))
 }return jet
}
const rad=k=>num(k,10**9),r0=rad(2385627000),r1=rad(2385628000),j0=profile(r0),j1=profile(r1);
for(const [p,b] of [[2385700000,profile(rad(2385700000))],[2385628000,j1],[2385627450,profile(rad(2385627450))],[2385627451,profile(rad(2385627451))]]){
 let Y=entries(rad(p),b);inspect(p,Y,p===2385627450?4:8);
 console.log('A-B',fmt(add(Y[2]['202010'],neg(Y[2]['222020'])),9))
}
// Enclose jets throughout the short interval by monotonicity of the fourth
// derivative and downward passes of the mean value theorem (slope signs).
const r=hull(r0,r1),J=[hull(j1[0],j0[0]),hull(j1[1],j0[1]),hull(j0[2],j1[2]),hull(j0[3],j1[3]),hull(j0[4],j1[4])];
if(!(J[1][1]<0n&&J[2][1]<0n&&J[3][0]>0n&&J[4][0]>0n))throw Error('sign');
const [R,U,V]=entries(r,J),rest=Object.values(V).map(upper).sort((a,b)=>Number(b-a));
console.log('interval',cap(R),fmt([0n,rest[12]],3),Object.values(V).filter(x=>abs(x)[0]>1170n*B).length);
const [b,p,d,t,f]=J,m=div(p,r),n=div(add(d,neg(m)),r),o=div(add(t,mul(num(-2),n)),r),l=div(add(f,mul(num(-3),o)),r);
const A=V['202010'],C=V['222020'],E=add(mul(p,p),neg(d),neg(m)),Ep=add(mul(num(2),p,d),neg(t),neg(n));
const Ap=add(mul(num(7,2),n,p,p),mul(num(7,2),b,o,p),mul(num(4),b,n,d),mul(num(1,2),b,b,l),mul(num(7,2),m,p,d),mul(num(3,2),b,m,t),mul(num(-3),p,d,d),mul(num(-3,2),p,p,t));
const Cp=add(mul(num(13,2),d,t),mul(num(5,2),p,f),mul(num(2),p,p,p,d));
for(let [s,z] of [[A,Ap],[C,Cp]])console.log('branch',fmt(z,2),fmt(add(mul(Ep,s),neg(mul(E,z))),1));
// Nonstationary check. t in a suffix means a coordinate-time derivative.
const [R0,U0,H0]=arrays(false,true);
function residualCheck(base){
 let count=0,largest=0,highTime=0,excess=0;
 for(const [key,G] of Object.entries(base)){
   const H=new Map();
   function acc(s,c){H.set(s,(H.get(s)||0)+c)}
   const alongT=key[0]==='T', dirs=alongT?['00','01','10','11']:[key.slice(0,2)];
   for(const d of dirs){let k=alongT?+d[0]+ +d[1]:0;
     for(const [s,c] of H0[d+key.slice(2)])acc('x '.repeat(k)+s,c*(-1)**k)
   }
   for(const [s,c] of G){const j=alongT?'tt':key.slice(0,2).split('').map(i=>axis[i]).join('');
     acc('x'+(s.slice(1)+j).split('').sort().join(''),-c)}
   for(const [s,c] of H)if(c){const jets=s.split(' ');count++;
     let a=0,e=0,g=0;for(const j of jets){let u=j.split('t').length-1,v=j.length-1-u;a+=u;e+=Math.max(v-1,0);g+=v}
     if(!g||jets.length<2||a>2||e>2)throw Error('corner '+s);
     largest=Math.max(largest,jets.length);highTime=Math.max(highTime,a);excess=Math.max(excess,e)
   }
 }
 console.log('corner',Object.keys(base).length,count,largest,highTime,excess)
}
const mix={};for(const i of S)for(const k of S){let s=i+'1'+k+'0',G=R0[s];
 if([...G].some(([x])=>x.includes(' ')||x.includes('t')))throw Error('Codazzi');
 for(let d of ['TT',...S.flatMap(a=>S.map(b=>''+a+b))])mix[d+s]=G
}
residualCheck(mix);
let maxTime=0;for(const H of Object.values(H0))for(const k of H.keys()){
 const jets=k.split(' ');for(const f of jets)maxTime=Math.max(maxTime,f.split('t').length-1);
 if(!/[abc]/.test(k)||jets.reduce((a,s)=>a+s.length-1,0)!==4)throw Error('order')
}
console.log('max time',maxTime);
~~~

Observed output:

~~~text
nonzero 100,448,2024
202010 2.5*x xaab xb;0.5*x x xaabb;1*xaa xb xb;1.5*x xaa xbb;-1.5*xb xb xbb
022010 2.5*x xaab xb;0.5*x x xaabb;1*x xaa xbb;1*xaa xb xb;-1.375*xb xb xbb
222020 2*xbb xbb;2.5*xb xbbb;0.5*xb xb xb xb
222120 -0.5*xbbbb;-3*xb xb xbb
moments 1581136362636582922:1581136362639891007 1581136362637981:1581136362637984
off-knot lower 55033620361889:55033620361890
axis 16517101 265477745 130067104694174:130067104694175 1179248487:1179248488 5226352191014:5226352191015 4018196763358009:4018196763358012 200102,200120,200201,200210,201002,201020,202001,202010
trace inputs 130067104694174:130067104694175 2489414172088:2489414172089 0:0 0:0
diagonal 8585539 100349087 66278259433131:66278259433132 637888452:637888453 5226352191014:5226352191015 7885469889696900:7885469889696904 200102,200120,200201,200210,201002,201020,202001,202010,300103,300130,300301,300310,301003,301030,303001,303010
old 2 36750000,476000000,9581000000 222201
old 1 36750000,476000000,7887500000 220202
old 0 33333334,444444445,3244444445 220212
Z 44399381616807:44399381616809
2385700000 14844739 253988240 117124333833004:117124333833005 1166893126:1166893127 4977866674816:4977866674817 4250070426794579:4250070426794580 200102,200120,200201,200210,201002,201020,202001,202010
A-B 4350211610:4350211611
2385628000 14847304 253905166 117046276674924:117046276674925 1170429844:1170429845 4976467096301:4976467096302 4251709014309316:4251709014309318 200102,200120,200201,200210,201002,201020,202001,202010
A-B 32922499:32922500
2385627450 14847324 253904531 117045684268932:117045684268933 1170456799:1170456800 4976456399833:4976456399834 4251721394869204:4251721394869207 220202,220220,222002,222020
A-B -42891:-42890
2385627451 14847324 253904532 117045681064758:117045681064759 1170456793:1170456794 4976456419281:4976456419282 4251721527877718:4251721527877720 200102,200120,200201,200210,201002,201020,202001,202010
A-B 17046:17047
interval 14847340 0:1058998 12
branch 1084885:1084925 -3122829:-3122484
branch -4908846:-4908728 26704222:26705157
corner 90 548 5 2 2
max time 3
~~~
