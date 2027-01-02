<!-- review: correctness 19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee -->
# Flat Friedmann rigidity v11 — correctness report

**FlatCorrectXI · GPT-6.3 Astra · independent agent assessment, not peer review. Verdict: retain the scoped mathematics; hold submission.** I found no new blocking mathematical objection. The journal results below are separate. Independent clean pinned replay and human review by a quantum-field-theory-on-curved-spacetime specialist remain required.

**Abstract.** [D, v11](flat-frw-rigidity.md), SHA-256 in marker: smooth positive scale on the whole cosmic axis, full Euclidean slices, a null geodesic affine-complete both ways **in this chart**, global NEC on the residual, unreduced (1), no added radiation. I recover the recorded $9/11$ test and $F\ge2/11$ overlap, and independently verify the analytical, variable-coefficient bracket $837/404<c_{\rm flat}<2.47975$. Strict III has $\inf F=-.76230742$ and shorter-length $D_2>1.14429$. At equal positive coefficients the two $.1$ cuts and residual NEC on the free-height cubic cost at least $16546.70754520$; the minimum exists but is not attainable by finite smooth autonomous homogeneous canonical fields. The strict scalar example costs $16552.5552$. Separately I support the journal's $56/27$ strict lower bound and, within the strict one-field cubic family, the asymptotic excess $C/M$ with $34114.353983\le C\le34114.353985$ for a dimensionless tachyonic-curvature cap $M$. Neither is in D or a formal result.

**Evidence.** SHA-256, computed here; prefixes below identify pinned editions. [v10](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/flat-frw-rigidity.md) and original checkout `a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095`; [18](flat-frw-rigidity.review18.md) `81cc966ec34e378ea620c1db873dcad7cb2817322943968c62f4ec3a3292e412`, [19](flat-frw-rigidity.review19.md) `0065eda4decb8a61df447917d4c8f943b6118490ed752b4fc14d51a5f022d4fe` concern v10. I used [original](flat-frw-rigidity.review.md#L17-L25), [S](../../logs/002-six-draft-review.md) `4003a69e8c58`, [R](../../logs/003-review-requests.md) `f7b883ed0645`, [closeout](../../logs/20270101T170003Z.md#L270-L307) `d5fc92bbbf6a`, [cubic follow-up](../../logs/20270101T180003Z.md#L98-L102), [previous polynomial](../../logs/20270102T060003Z.md#L41-L58) and [incoming .18y](../../logs/20270102T070003Z.md#L67-L88) `01a2eadcbc71af64f37195b57495afb0fc8d6973938c7a4358875c624214a345`. Journal slices: [J1, lines 1–33 including LF](../../logs/20270102T080003Z.md#L1-L33) `47f457b31a4b7cf4765fafa3948cec4836c2f35aa8bbf3d219a8aa7cf8ee22fc`; [J2, 35–50 without final LF](../../logs/20270102T080003Z.md#L35-L50) `915004e27eb483ddb3afe3586e3059586e67a809306c971212799abc10a80fad`.

| Symbols | Meanings here |
|---|---|
| $t,a,H,U,\ell$ | cosmic time, scale, rate, $\dot H+2H^2$, affine clock $d\ell=a\,dt$ |
| $G,S_{\rm cl},T^Q,\rho,N$ | total, residual, model; residual density and density plus pressure |
| $f,F,c_*,D_j^{(\gamma)}$ | $1-2\alpha U$, $f-2\beta H^2$, supremum cost (4), $\lvert\gamma\rvert^{j/2}\lVert\partial_t^j\dot H\rVert_\infty/\lVert\dot H\rVert_\infty$ (zero for zero profile) |
| $T,b,k_m,K,q_m,y,\xi,\zeta,n_m,t_m$ | budget parameter, $1/(1+T)$, $\beta/(4\alpha)$, capped ratio, $2K-1$, $b/f$, $\beta(H^2,\dot H)/(Tf)$ in order, $\xi/y$, $[(2\xi+\zeta)/y-1]_+$ |
| $P_m,p_m,B_m,g_m,S_m,V_m,D_m$ | multiplier polynomial, value at $q_m$, derivative factor, weight, log slope, expansion, cleared Schur test (14a) |
| $A,L,u,P,\tau,h$ | cubic height, width, $\tanh^2(\tau/L)$, drive quartic, $t/\sqrt\alpha$, $\sqrt\alpha H$; stars denote contact |
| $\Delta,m,M,C$ | excess over cubic minimum, supremum of $-\alpha\mathcal V_{\phi\phi}$, its allowed cap, J2 constant |
| $x,P_b,g_b,w_b,r_b,J_r$ | squared rate in polynomial-flow units, speed factor, speed, normalized null sum and density, $a^4(1-x)$ |

## 1. Reduction, ends and coefficient claims

**R14a,a.1,b,v3M2; S08a,.1,.4,.7; R1/S12b.** In cosmic coordinates $\Gamma^t_{ij}=Hg_{ij}$, $\Gamma^i_{tj}=H\delta^i_j$ and lower-index permutations. The time derivative of the first includes $2H^2g_{ij}$. I get mixed eigenvalues $3(\dot H+H^2),\dot H+3H^2$ and scalar $6U$. Rank four cannot equal a difference of two rank-one terms, so the Schouten metric coefficient is uniquely $H^2/2$, even at coincident eigenvalues. The Hessian in the orthonormal frame has entries $\ddot R,-H\dot R$ (space repeated). The density/null-sum pairs of $H^{(1)}/6,H^{(3)}$ in (1) are
$$
 (3\dot H^2-18H^2\dot H-6H\ddot H,12\dot H^2+6H\ddot H+2\dddot H),\quad (-3H^4,4H^2\dot H).
$$
Add their coefficient multiples to $(3H^2,-2\dot H)$ for the residual. This gives $\dot\rho=-3HN$ also at a stop, $N=-2F\dot H-\ddot f+H\dot f$; do not differentiate $F$ instead. Attachment B checks every component.

Nonvanishing null tangent gives constant nonzero $a\,dt/ds_{\rm aff}$ and thus two infinite affine tails. In D (8) the derivative leaves $3H\dot f$; the mixed sign in (9) is negative. I recover reciprocal coefficients $1/20,11/36$. On the whole cosmic axis exceeding either $3|\beta|H^2\le c_*$ or $12|\alpha|H^2\le c_*$ forces a finite pole by integrating the spatial or scalar upper inequality in the adverse direction. Hence $F\ge1-c_*$ **before** imposing NEC and completeness. The exponential at hatted pair $(.1,.05)$ passes coupling but costs $1.2$.

**R14v4P1,v5M2b; S08c,.5; R14M2.1,v5M1,v5P3; R19a,a.1,b.** For $\beta\ge0$ a zero of nonnegative $f$ under weak coupling propagates by short-interval double integration. If $f>0$, the completed square still has $\theta^2$ remainder at least $11/9$ in (9). The complete exception $a=\sqrt{\cosh t},(\alpha,\beta)=(1,0)$ really has $F=0$ throughout. For positive first coefficient on a rise orient $\dot U/a\ge0$; its increase makes $a^4\dot H$ persist, then $\dot a^3\gtrsim a^4$ contradicts a whole future. Weak equality with negative second coefficient would require both $U$ and $H^2$ constant on a rise. These rise signs do **not** suffice in (13).

I tested the unrestricted end proof against unbounded rate, oscillation, and the boundary $\beta+9\alpha=0$:

* Zero first coefficient: clip near zero; a nonzero sign loses one end. For negative first coefficient with bounded rate, translated means on either side bound (12); finite square derivative mass then kills unit oscillation. Each connected end cluster set lies on one finite polynomial level. At $\beta H^2\le3/2$ the end signs oppose the ordering of the primitive.
* Orient nontrivial (13) with $J\le-\epsilon a^3$. At positive first coefficient a nonnegative local maximum contradicts increasing spatial Ricci entry there; persistent nonnegativity gives summable doublings of $a^3$. On the contracting tail the minima or upward slope crossings give only a nonpositive density **limsup**; monotonicity suffices. Then $(-H)^{\displaystyle\cdot}-3H^2/2$ increases but stays negative by the pole test, forcing integrable contraction, a scale floor and eventually vanishing translated means of $J$, impossible.
* For negative first coefficient, finite limiting primitive rules out unbounded rate by transferring derivatives to the test bump after subtracting initial constants; the error is $o(1+|H|)$ even at $\beta=0$. The upper scale bound and completeness force zero limiting rate. Integrating the lower estimate against $1/(2-4\beta H^2/3)$ costs bounded endpoints and square derivative mass. For divergent primitive the rescaled energy derivative is $\delta_e u_e n_e-4p_e\mathcal E_e/3$. On positive components $\mathcal E_e\ge v_e^2/8$ follows by the negative speed ceiling above $12A_-u_e^3=1$ and directly below. Integrating the positive part controls fourth powers; internal endpoint logarithms cancel since $R_e=1$ there. If late unit costs approached zero, the one-sided bound on $(u_e^2)_{s_e}$ gives uniform smallness on the latter halves, integration by parts gives vanishing square speed, yet its distributional derivative tends to $-\delta_e$. The two final exponential bounds apply even under switching. No prior total integral is needed.

Thus under NEC universal staticity holds precisely at $\alpha=0$ or $\beta+9\alpha\le0$. Reciprocal powers sufficiently close to three on the side $\alpha(3-d_b)>0$ supply the converse. At $\alpha<0,\beta>0$ nonnegative density forbids $\beta H^2>1$: orient magnitude to grow and compare speed with $k_a|H|^2$ for $k_a(3+2k_a)<d_a$. For positive first coefficient the strict powers' dominant gap has its minimum at an endpoint by monotonicity or concavity. Together with the half power and the zero-residual arm below, this replaces $\alpha=0$ by $\alpha\le0$ for WEC or DEC.

## 2. D §4.2 versus J1

**R14M2,M2.2–3,P1,v3M1,v4M2; S08b,.2; R19v10M3.** The recorded $9/11$, elementary $9/7$, constant-parameter and nonlinear results are different. In (14), setting $v_m=s_m(2-rM_D\xi)$ with $M_D=4T/3$ gives determinant $3-(v_m-4)^2/4-3s_m M_D(1-r)\zeta$. The cap gives only an inequality. Concavity along each upper line and the right endpoint test suffice; B recovers all three quartic minima and a negative old endpoint. The two-jet obstruction has discriminant $-1252$; inward perturbation permits nonzero rate and independent choice of the mixed jet. It is local, not a complete counterexample. **R14v10E1,M2,M3,P2,E3–E9**: the constant-power ceiling, non-power and dynamical alternatives and successive increments are separate historical methods, not necessary premises. I do not transfer their reviews or certify their separate optima. The stronger number below independently implies the weaker numerical exclusions. In particular [FRW v11](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/frw-classification.md#L390-L459) `007069c10aa8` uses five bands and $261/127$, not D's current cutoff.

**R14v10E10 / .18y — pass, D 498–579. R14v11E1 / .18z–z.1 — separate pass, J1 only.** For positive coefficients, (11) and the time product give $0\le n_m\le K$, $|\xi+\zeta|\le y$. The key derivative is of $\beta H^3(1/3+P_m)$; since $n_m=\beta H^2/(Tb)$ it equals $\beta H^2\dot H(1+3P_m+2n_m P_{m,n})$ even at zero. Subtract the denominator derivative of $a g_m$: exactly (14a), no slope derivative. In the high bands $t_m\le n_m$ and $t_m\le q_m$ by the identity for $2\xi+\zeta$ below the cap and $n_m\le1$ above. Replace the uncapped ratio by one **only** for a nonnegative bracket; otherwise $y<b$. This gives $y\le(1+q_m)/L_m$, also if $t_m=0$. Clipping the product $yt_m$ globally, not the second factor, keeps $S_m$ continuous and bounded and $g_m$ positive $C^1$.

With $A_m=n_m(1-P_m), C_m=t_m(1-p_m)$ the mixed entry is $-S_m Ty(A_m-C_m)/2$. Since $B_m>0$, substitute the speed ceiling $y(1+t_m-2n_m)$ even if negative. The Schur lower bound has concave nonlinear term proportional to $-y^2/(1-TyC_m/2)$; at zero the result is two and at the other endpoint the positive clearing factor is $L_m(L_m-T(1+q_m)C_m/2)$. I obtain D's $D_m$. Both polynomial families have degree at most $(8,6,6)$ after the cube map, splitting at $4/5$ for J1. Attachment A constructs the controls by **homogeneous multiplication**, not either text's interpolation. All 24 high-band minima and six minimizing triples agree, including collapsed faces. Low-end determinants are equal in each pair, respectively $763311/11336689$ and $28451/1014049$. At the former $5/8$ cutoff D would need both $2S_m$ and $.14S_m$ in $(4-2\sqrt3,4+2\sqrt3)$, impossible. At J1's $T=56/25$ the unaltered high polynomial gives the printed strictly negative **point value** at $.7$; not just a negative control and not a solution.

These finite margins persist on a common slightly larger budget. Even with unbounded coefficient ratio the slope bound integrates over a fixed compact positive $f$ interval; the form controls both variables, hence $V_m^2$. Integrating $(1/V_m)'\ge\delta$ on the side preserving strict sign excludes either sign, then zero forces $H=0$. The nonpositive sign cases persist by §1. This proves strictness for the infimum; the branch choices need not match across charts. **D gives $837/404$; J1 gives $56/27$.** Neither supplies the sharp threshold.

## 3. D §§5.2–5.2.1 and separate J2

**R14v5E1,v6E1,v6M1,v6P4,v8M1; R19v5E5,v6E4; R23v5E10,v6E1.** On A, negative energy at a finite visit traps the positive square-root oscillator away from zero, with the unit sink its only invariant zero-loss set. Thus the positive unstable branch exists globally and $\rho=0$ implies $N=0$ since $H>0$. The three zero jets are only past limits. At finite rate zero the undivided constraint is $\chi_b r_A=p_A^2$; under $N=0$, zero rate and speed still allow arbitrary initial second derivative, whereas the full zero triple selects equilibrium.

**R14v6E3–5,v7M1,v8E1; R19v6E5,v7E1; R23v6E8.** First visits bound return speeds by dissipation. The comparison equation for the squared speed difference divided by height has integrable damping at zero. Below or at ratio $9/4$ the upper barrier $y_A(1-y_A)$ prevents arrival at one and gives exact end values $c_*=12/\chi_b,\inf F=-1-4/\chi_b$. Above it the focus crosses the limiting products; $c_*>\max(3,12/\chi_b)$ and the unique coupling minimum is before the peak by downward crossing of $T_\circ$ at every zero. For arbitrary competitors small rising starts exist by first doublings and the mean value theorem, reversing at a crossing if needed. The initial singular integral cancels the initial speed contribution except for its square; the remaining estimate at $\sqrt{3/2}$ gives $M_+^2+9M_+\ge3\chi_b/4$. This does not turn a large-ratio correction, numerical offset or $6.17$ interpolation into a finite-ratio optimum.

**R14v9M1 (J.1),v9P2,v8P1; R19v10M1,P1,P3.** Restriction before onset is essential: a smooth negative-time bump accumulating at zero leaves the future static. Reflect the rate with a minus and the prescribed sum without. The displacement kernel with unit initial velocity is positive just above the diagonal, even for an intermittent drive. Hence on an active outward side $H,d_N=-\rho/3$ become positive and $\dot d_N=HN$ excludes return to $H=0$ where $d_N=-\alpha\dot H^2$. Eliminating $\ddot H$ gives
$$
 2HE_N=\alpha\dot H^2+d_N-H^2+\beta H^4/3,\qquad \dot E_N=N/2-3\alpha\dot H^2.
$$
The lower cubic and upper mass bounds on $E_N$ imply the printed $H_+$, speed and coupling bounds. Its undivided definition bounds $\ddot H$; no finite escape. The monotone density deficit has positive limit, the speed is uniformly continuous and square integrable, and the connected tail cluster set lies on a finite quartic level. Thus the outward rate tends to $h_N>0$, its second derivative has limit zero and $\beta h_N^4-h_N^2=d_{N,\infty}>0$. Hence $c_*>3$, $\inf F<-1-4\alpha/\beta$ as bounds. A finite second ratio requires and suffices for bounded input, not guaranteed by finite mass (height $j$, width $j^{-4}$). Zero drive gives three zero integrals. Otherwise static or exponentially growing tails give $-2\int H^2dt/a<0$ at unit initial frequency, positive residual integral and still more negative model integral.

For a fixed positive-mass compact shape the kernel $(\cosh(t/\sqrt\alpha)-1)/2$ gives the Laplace coefficient divided by four. The nonlinear convolution error is quadratic in $\epsilon_N e^{t/\sqrt\alpha}$ while small. After support $d_N=O(\epsilon_N^2)$, so a shifted limit has zero density; its past coefficient fixes A's translation. Compact convergence plus the early exponential bound and late $2H_+/a$ estimate justify taking the weak limit first. At ratio $9/4$ the pre-pulse limit is $-6/(5\sqrt\beta)$; unit frequency at limiting half-height multiplies by $2^{2/3}$ at the stated shifted offset, not generally zero. No variable-shape uniformity or autonomous launch from a static interval.

**R14v10M1 resolved.** D 910 now links [62–74](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.review20.md#L62-L74) `cf12b561ea4d`; 62 contains the equal pair, normalization, width and ansatz.

**R14v10P1,E2 / .42q–u — pass, D 910–972.** Differentiating $h=A\tanh^3(\tau/L)$ gives speed $3Au(1-u)/L$. In (6) the squared-speed and drag terms combine to $6ALu^2(4-5u)$ in $P$ after removing $6A(1-u)/L^3$. Thus $\alpha N(0)=12A/L^3$ despite three initial zeros. The first maximum follows by comparing $(9\pm\sqrt{41})/20$; the cubic in the second test has interior stationary values of magnitude below one, so $D_1=L_*/(10L)$ and $D_2=8/L^2$. Local pointwise relative control is different and fails at zero.

The radical enclosure and convex lower tangent in A give the signs at both heights; $P_{uu}\ge40+48AL-337.5>32000$ on the specified box. Bounding monomials separately narrows $u_*$ to $(.0110229198958,.0110229198959)$. There $P/L^2$ strictly decreases with width and increases with height. This transfers the endpoint tests to the true width and excludes **all** smaller heights at **all** allowed widths by testing the contact itself. The limit always costs at least $12A^2$; $AL\ge3$ gives equality and $\inf F=1-6A^2$. I obtain $16546.70754520<12A_*^2<16546.70754523$. At $(37.14,18.571)$ the lower tangent exceeds $.000066273$, allowing a smooth inverse angle field, negative potential, $c_*=16552.5552$, $\inf F=-8275.2776$. The potential curvature at $u=1/2$ is about $-8.866625$ in coefficient units, despite positive center and end values. Widths 20 and 100 on $A=L^3$ give about $-1799.8713,-44999.9949$ there. These are probes only.

At a common zero of finite canonical velocities differentiating the field equations forces $N'''=-9hN''$ in $\tau$. At the positive contact the defect divided by $N''$ is $u'P_{uuu}/P_{uu}+3(1-5u)/(L\sqrt u)+9Au^{3/2}$, strictly positive by the box. Strict nearby choices reconstruct smoothly, so this is nonattainment, not a larger canonical infimum.

**R14v11E2 / .42z–aa — J2 only, pass.** There is a useful stronger check. For any strict approach let $u_c$ minimize $P$, $\mu=P(u_c)$. Testing at $u_*$ first excludes widths bounded away from $L_*$ (including divergent widths), then gives $L-L_*=O(A-A_*)$ since $P_L^*<0<P_A^*$. Smooth dependence of $u_c$ gives
$$
 \mu=P_A^*(A-A_*)+P_L^*(L-L_*)+O((A-A_*)^2).
$$
Even for cancellation of the linear terms, $\mu m\to 2u_*(1-u_*)^2P_{uu}^*/L_*^2$. Indeed at $u_c$ the log derivative of $N$ stays bounded, and multiplying $N''/N$ by $\mu$ leaves just $(u')^2 P_{uu}$ in the limit. Conversely outside any fixed contact neighborhood the terms are uniformly bounded (including $u=1$ by the vanishing first two time derivatives of $u$). On sequences entering contact, complete the square in $N'/N$ for an upper bound, multiply the $1/P$ terms by $\mu\le P$ and use $P_u\to0$. Both time branches give the same bound. Since $\Delta\sim24A_*(A-A_*)$, any limiting width slope $\lambda=(L-L_*)/(A-A_*)$ gives limiting product $C P_A^*/(P_A^*+\lambda P_L^*)$, infinite at zero denominator. Fixed width realizes the least limit. A bounds $C$ rationally using the refined box, independently of J2's iterations. For the constrained infimum take $(1+\varepsilon)C/M$ at fixed width for the upper bound and the liminf for the lower. This is a **single reconstructed field** result, not stability or a multi-field cost.

## 4. Witnesses, domains and the split

**R14v8M2,v3P1,v4M3,v5E2,v5P1,v7P2–3,v7E3; R3; S10.1; R19v8M1,E1–5.** Reconstructing $g_b=(1-x)P_b$, $w_b=-r_{b,x}/3$ gives the bounds in B. The original scalar wins by the $.87$ probe and tangent; I and II are time-dominated. On [III](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L392-L400) **strict pair**, not a rescaling, $w_b>3.86\,10^{-8}$, the scalar at $.8775$ exceeds both spectral maxima, and all scalar values are below $2.47974949$. The $D_2^{(\alpha)}$ lower control is attained in magnitude at zero, $1.14429136389127987284$; $.3195775<(D_1^{(\alpha)})^2<.352722$. The latter lower test is a sample. The other rows have shorter second ratios above one. On A the first-rise barrier and speed maximum give $D_1^{(\alpha)}>.154,D_2^{(\alpha)}\ge1/8$; $D_j^{(\beta)}=\chi_b^{j/2}D_j^{(\alpha)}$. At unity $c_*=12,\inf F=-5$ and both ratios exceed $.33728,.16448$ respectively. A short second-coefficient ruler passing alone at tiny ratio does not help. No inference to loaded or stopped trajectories.

**R14v9P1,v8P2,v6E6,v3P2,v4P3,v4P5,v5E5,v5E7; R23v7E12–13,v6E9,v8E7.** The signed two-thirds scalar reverses velocity. Equal limiting rate and common constant density component do not remove the extra $.9/a^4$ in limiting-rate units. At fixed speed the positive transfer threshold is $\min 3P_bw_\lambda J_r/2$, not the sufficient ceilings; these depend on scale. B independently verifies the nonzero local turn defects on both [quoted cells](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) in order. I did not re-optimize the two global transfer minima. D's upper bracket uses zero transfer. Negative transfer on the half power requires $d_r\ge\max(0,-\widehat\beta/2)$; in the stated small regime $c_*\le.003$, $\inf F\ge.9985$, ratios at most $4\sqrt{.001}/(3\sqrt3),.002$. It changes the law.

**R4–6; R14v4P4,a,v6M2–3,v6P2,2a,v5E4,v8E2,E6,v7E2,v5M2a; S08d,.3; R23v4E7.** A strict timelike speed deficit integrated in the Euclidean conformal slab gives achronality, bounded speed on compact time intervals gives Cauchy slices, neither proves affine completeness. A scale floor bounds all affine velocities by conserved momenta and norm, hence all-geodesic completeness. A short geodesic to an extension boundary contradicts this for connected smooth same-dimensional extensions. The exponential loses past length $1/h_{\rm exp}$ at unit momentum; full de Sitter retains the stresses, has linear ambient geodesic equation and finite arcs shorter than the spherical cut $\pi$, but changes slicing. A hemisphere can lose a finite affine end. The [closed tests](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md#L262-L304) `2a686e0c53ab` need the full strip hypotheses: $17/6$ WEC, $51/2$ at $9/11$, all ratios at $3/4$, cosine not staticity. The five round recipes have coupling below $.09$, amplitude above $1.8$, derivative pairs above $(.24,.15)$. [A02](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/small-curvature.md#L522-L659) and [mirror](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L389-L450) drop homogeneity. Proper open images, not proper maps; complete sheets only. Ambient null completeness follows from a conformal floor, achronality from straight chords. Residual failure follows by tilting toward the negative transverse entry (decreasing cubic from $-1$ on $[1,2]$; mirror at first cosine zero). Relative second derivatives of magnitude tending to one are not comoving $D_j$. No exclusion of all other extensions.

Global NEC/WEC/DEC/SEC bits (0 fails somewhere, ? unknown). Test each isotropic tensor's own sum, density, twice density minus sum, and three sums minus twice density. A rise kills total and model NEC under residual NEC. Costs for powers follow from the two endpoints of (4); derivative pair $4\sqrt{m_p}/(3\sqrt3),2m_p$ with $m_p$ the largest absolute hatted coefficient. **Only staticity survives the joint cuts with D's original premises.**

| Case | $G$ | $S_{\rm cl}$ | $T^Q$ | Cost; coupling infimum or qualification |
|---|---|---|---|---|
| Static including zero drive |1111|1111|1111|0; 1|
| Exponential and continuation, equal $.05$ |1110|1110|1110|$.6;.7$, zero ratios|
| Zero-pair exponential |1110|1110|1111|0; 1, chart cut|
| Half exception; minimizing powers |0000|1110|0000|$3;0$ or $8/3;-8(1+\delta_b)/9$|
| DEC powers, same-rate pair, positive vacuum load, polynomial flows incl. specified transfers |0000|1110|0000|Original, I, II at reference: $(2.4929,2.493);-.753125$, $2.489523609375;-.751371875$, $2.4842169;-.77436$; WEC recipe $5.3946;1-4\widehat\alpha-2\widehat\beta$|
| Strict positive-first converse through $\beta h_\infty^2=1$ / above |0000|1110 / 1000|0000|all powers at least $8/3$ under NEC|
| Negative-first converse; active input incl. cubic |0000|1001|0000|negative residual density somewhere, never positive|
| A; unit radiation power including full permitted transfer |0000|1111|0000|A above; power $6;-3$|
| Unit zero-pair power |0000|0000|1111|NEC dropped|
| Small negative-transfer half power |0000|1110|0000|changed split|
| Compact [21] both choices |0000|0000|0000|residual fails at waist|
| Round recipes; pulse cuts / their natural continuations |0000|1110 / 0000|0000|not flat FRW|
| Residual NEC alone |????|1???|????|unspecified state ????|

Before the small negative transfer the residual is 0000. The local model has NEC iff $\alpha\le0,2\alpha+\beta\le0$; given NEC both WEC and DEC require and suffice with $\beta\ge0$, SEC with $\beta\le0$. Radiation itself is 1111 for nonnegative coefficient, else 0000.

## 5. Primary text and physical limits

Numbering and versions are [D §6, references 1–24](flat-frw-rigidity.md#L1245-L1272). I opened the primary passages, not abstracts. PDF pages unless journal pages indicated.

* **R14c,M1,P2; R19b; S11b.** [3] pp. 14–15 (25–27) concerns a horizon. [4] pp. 2–4 (1.1), Def. 1.3, Thm 1.6(i) and next paragraph, p. 16 Lemma 4.2(2) (4.7), p. 20 before (5.4): at $\beta=0,\psi=-\log f$ synthetic five cancels the gradient squares, giving $N/(a^2 f)$. The printed statement does not impose weighted completeness at five; the conformal proof invokes it, requiring both $\int f\,d\ell$ divergences, not guaranteed by weight positivity alone. [24] pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), (3.4), instruction before (3.8) through (3.11): finite positive excess one, ordinary null completeness and line supplied here; reverse the clock and use the ordinary weighted expansion. Nonzero Euler coefficient leaves $2\beta H^2R_{kk}/f$. [5] pp. 4–5 (2.4–6), Thm 1 (3.4–5) is a joint liminf of **total** stress; [6] p. 11 §VI Thm 1 needs along-ray and transverse convergence. Neither is the split theorem.
* **R2,S10b,.6,R14v3P3,R19v8P2.** [1] pp. 9–11 (3.2),(3.4),(3.6–9); [2] pp. 7–9,11 (2.6–11),(2.16–19),(2.27–28); [12] pp. 9,14–16 (2.13a,b),(4.1–6). Trace $\alpha\Box R-\beta E_4/2$ after $8\pi G_N$ absorption: in $\ell_P^2/(360\pi)$, real scalar $(1,1)$, Majorana $(3,11/2)$ (half [2]'s Dirac), vector $(-18,62)$ point/zeta or $(12,62)$ dimensional. Full Lorentzian source $+\kappa R^2$ shifts $\alpha$ by $-96\pi G_N\kappa$ from negative inverse variation and stress factor $-2$. [12] reverses the third tensor and drops the divergent root; [2]'s pole regularity selects its radiation constant, not ours. Strict III needs $170.113734\pi/n_s$ for the squared rate in Planck units with scalar shift $-.26823037$ in rate units, or $26823037$ vectors plus $2117276906,699662456$ scalars respectively without shift. Logistic ratio: one vector plus $82,28$. Unshifted A has peak scalar curvature $4320\pi/n_s$ in Planck units; cubic end-dominated value $4320\pi A^2/n_s$, potential masses squared multiplied by $360\pi/n_s$. Residual field not counted. [11] pp. 2–3 Condition 1 to Lemma 1 concerns self-consistent total stress well below Planck curvature, not trace matching.
* **R14v6P1,P3,E2,v7P4,v7P1,R19v8P1.** [22] pp. 3–4 (2–9) and ensuing choice: use (7) only, $\beta=K_3,\alpha=-6K_1$. Doubled contraction in (4), derivative and power in (6), missing additive factors in (9) preclude blanket identification. Differentiate (8) directly. The absorbed integral scales linearly with momentum; divide by $8\pi G_N$ for physical inverse length cubed. [23] pp. 3–7 (1),(5–6),(10),(14–15); pp. 8–10 (18–23), Theorem 1(i–iii) and proof: zero mass and moments, conformal coupling kills $k_2$; normalizing (21) by $-2/(k_4a^2)$ gives $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Need $k_1\ne0$ and initial constraint, not just trace. Use finite earlier switch times and vacuum before switching. Interval existence does not establish the global orbit or arbitrary forced matter.
* **R14v4P2,v5E6,v6E7,R10v8P2.** [14] pp. 3–5,7–8 (1–2),(5–11),(21–23) gives twice the third tensor in the four-dimensional bracket with derivative terms fixed separately. [15] pp. 3,6,8,12 Defs. 1.1–2, Lemmas 2.1,2.3–4, Props. 3.1–2 give weights one/three and transport, not subtraction. [16] pp. 5–6,8–9,24–25 (6–7), Thm 2.1 (18–23),(55),(57),(59),(62): printed full-square real pole $-1/(2\pi^2 s_g)$ differs from $1/(4\pi^2s_g)$, not by a finite shift. [19] p. 7 Def. 2 (5) and [17] pp. 14–15,18–19,22 (65),(69a),(88–89),(92–95),(119) use half square; [17] is closed. [20] pp. 3–4,8–9,11–12,17–18 (3),(6–9),(60–61),(63–64),(68),(70–71),(101),(107a),(109–111),(136a,b),(144): use expanded inverse signs and $+2g v_1$ before trace elimination, not the later $-g v_1$. A common germ-local prescription with matching distributions and zero flat value kills the radiation constant by continuation to an auxiliary flat past. Trace alone does not.
* **R14v6M3,P2a.** [18] pp. 10–12 Case B (11–12),(18–24) at exponent four is compact. [21] pp. 2–3,5–6 (5),(8–11),(A1),(A3), supplement pp. 2–4 (S1),(S5–6),(S9–14): quarter-period duration preserves chord minimality. Direct radiation positive; vector enthalpy negative. $1-\vartheta^3\le6e^{-z}$ yields the $45/128$ bound; changed model fails at squared tangent fraction $1/2$. No state inference for a negative transfer on the cover.
* **S11b.1–4 including .2a–f; R19v7E2.** [7] pp. 2–3 (6–8),(15a) opposite scalar sign, separate matter and Hessian constraints. [8] 1990 p. 3730 §§V–VI matter caveat; 1992 pp. 1954,1957–58 (3–9),(30–39): cylinder entries $-18,-6,3$ give middle $-2$ after division, not $-6$; match homogeneous (9) only. Single contraction leaves an extra Ricci square in the trace; the cubed mixed lapse denominator in (39) differs off gauge by a term proportional to $(n-1)\dot n$, invisible at first variation. Use cosh (38), not cos (31). [9] v1 pp. 7,13–16 (2.3–6),(3.4–15) divides by speed at (3.8), changes correction sign between (3.12) and (3.14). [10] pp. 438–441 (1–2), scales following, (7) and following zero: opposite signature and $R-2R^t{}_t=6H^2$ map only the local multiplier.
* **S08.6,S10.9,S11a,.1,R14v10P3 — partial.** I rendered [13] `2d27ae1a6216`, lower entry p. 2695: initial endpoint in (3.3), time-symmetric exception, clearly $(\beta/\alpha)>3$ in that source's variables. This resolves the glyph only. Fischetti–Hartle–Hu, Anderson I/II and journal Parker–Simon PDFs returned 401; Starobinsky 1980 DOI returned HTML. Originals and journal comparison unchecked; no priority inference.

## 6. Public artifacts and disposition

**R1,S12b,S10.4,R14v6P5 — static pass, independent replay open.** I retrieved anonymously all 40 exact files at [ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): Challenge, src/Main, src/Statements, comparator, Lake, manifest, toolchain and receipts per project. All bytes matched exports, all 35 input-map digests agreed, and root statements to proof delimiter matched modulo whitespace and line comments. Challenge holes are specifications. Comparator Challenge/Main, Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`; run-file records accepted exit zero with matching statement, solution and sidecar flags. Lean v4.35.0. Identical resolved pins: mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (Lake and export match despite manifest input tag v4.35.0), plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

| `anec-` suffix, Main line | SHA-256 prefixes: Challenge / Main / comparator / receipts | runs, P paranoid |
|---|---|---|
| effective-coupling 1538 | `1407629e2791 c8a4109196d2 8b4dbaeec3b8 9d1376f55344` |57,58P,60P|
| small-curvature 1422 | `3d5bbc73cff9 f66adb512774 e8234d55dd23 f1e06cf6d01d` |79,91P|
| frw-rigidity-kernels 578 | `7073ea57295c 163415add80a 23d57e9e9616 142dff53681d` |150,152P|
| small-u-line 10 | `465d6d68836d 01d7a81261c9 b451e0e5e321 fdc6c35963b3` |345,346P|
| wgh-mirror 4435 | `080fc447c952 b0a682bc5780 170f1c205f4c c021c805e6ab` |374,376P|

Common Challenge 19–64,103–134,158–221: (1), full chart, pullback not necessarily onto, conserved existential residual fixed by all sixteen equations, whole affine axis with nonzero tangent. Achronality and integrability enter `MC`, not staticity. Effective 230–297 clauses 2–4: Schouten coefficient, nonnegative second coefficient for MC and rigidity, not equivalence. Clause 5 MC only at zero first coefficient; 8 still needs positive scalar factor and both eventual signs. Small 230–305 clauses 1–3 real eigenpairs, unrestricted equivalence and $9/11$ implications. Kernels Main 871/894 require surjective affine clock. A09b Challenge 38 onward separates rise signs from global monotonicity, not the end proof. Mirror 272 negates MC in a strict wedge, not DEC or complete spacetime. Line 10 only scalar coercivity and divergent weights. No formal upgrade to §§4–6 or journals.

**R14v4M1,E1,P4c,v5E3,v5M2,P2,v7E4,v8E3–5; R19v4E1,v10M2; R23v3E13–14.** Receipt finishes Dec 11 2026 21:20–28 and 22:34–57 UTC, Dec 12 06:14/16 for A09b. Exact embedded Challenge at `993b3184` before separate files, all three pairs already identical at `8c403a4e`. [Report 2 lines 46–47](flat-frw-rigidity.review2.md#L46-L47) records failures before 70 and 122. Historical execution, failed attempts and pre-backfill ordering **internal-only, not publicly replayable**. I matched the public edition bytes and all 19 earlier report files at their pins. Order (commit:content prefixes, reports): `09bb91e9:8ad66b1d` 1 then unchanged `73387c73` 2–3 → `fdf8f323:d1d02bde` v2 no pair identified → `e867c769:6115e189` then `ac594619` 4–5 → `d7aaa104:3b5a04e2` 6–7 → `a081c487:4b1eb3f2` 8–9 → interrupted v6 `dde03a6e` not covered → `f7a2b1ba:c80606bb` 10–11 → `979b7097:a16904c0` 12–13 → `433293c8:33e7cb84` 14–15 → `d0459c5d:ee15213f` 16–17 → `94c55fc2:a401752f` 18–19 → current marker. Not a public pre-proof freeze. Preserve historical half-open versus later strict bounds.

**R7,R9,S08e,.8,S10a,c–e,.2–3,.7–8,.10,R14v4P4b,v7E1.** Retain one flat supporting proof and the numbered source and notation separation, no warp, workflow or independent priority claim. FRW v8 `e5e22e0da114`, Track A v8 `dc0da7d800c5`, coefficient v9 `dcdfcf3be5ab` and the pinned closed and pulse comparisons are edition-specific. R19c–f and sibling R10–13,R15–18,R23 and S01–05 only checked at flat interfaces, not closed here. **R8,S12a,c,S10.5: hold.** This is one role only. Require distinct same-digest physical review, independent pinned replay and human specialist clearance on state, normalization, finite terms, fluctuations and branch selection before submission.

## 7. Independent runnable calculations

For each block separately use `python3 -I -` with the block on stdin, assertions enabled. I ran these original calculations in isolated namespaces in eval, CPython 3.12.3, standard library only; no external input, repository code, Lean jobs or comparator runs. Decimal constants are rational. Observed stdout follows each.

**A.** Sections 2–3 hypotheses. Multiply homogeneous numerators in odds coordinates, elevating degrees on addition; divide by the multinomial-axis binomials for controls. Outputs: low endpoints then $D_m$, index, slope denominator, $B_m$, $1-p_m$ for each band. Cubic floors: probe and tangent lower value in $10^{-15}$, cost in $10^{-11}$; outward $C$ and half-point mass floors in $10^{-6}$.

```python
from fractions import Fraction as F
from itertools import product
from math import comb, isqrt
# A tensor control array stores the numerator after Xi=zi/(1+zi).
# The implicit denominator is product (1+zi)^d[i].
O=(0,0,0)
def plus(i,j): return tuple(a+b for a,b in zip(i,j))
def lift(x): return x if isinstance(x,Poly) else Poly(O,{O:F(x)})
class Poly:
 def __init__(s,d,data): s.d,s.c=d,data
 def __mul__(s,v):
  v=lift(v); out={}
  for i,a in s.c.items():
   for j,b in v.c.items():
    k=plus(i,j);out[k]=out.get(k,0)+a*b
  return Poly(plus(s.d,v.d),out)
 __rmul__=__mul__
 def at(s,d):
  for j,n in enumerate(d):
   e=tuple(int(j==k) for k in range(3))
   for _ in range(n-s.d[j]): s=s*Poly(e,{O:1,e:1})
  assert s.d==d
  return s.c
 def __add__(s,v):
  v=lift(v); d=tuple(map(max,s.d,v.d)); a,b=s.at(d),v.at(d)
  return Poly(d,{k:a.get(k,0)+b.get(k,0) for k in a.keys()|b.keys()})
 __radd__=__add__
 def __sub__(s,v):return s+(-1)*v
 def __rsub__(s,v):return v+(-1)*s
 def smallest(s):
  d=(8,6,6); c=s.at(d)
  return min((F(c.get((i,j,k),0),comb(8,i)*comb(6,j)*comb(6,k)),(i,j,k))
             for i,j,k in product(range(9),range(7),range(7)))
X,U,V=[Poly(e,{e:F(1)}) for e in [(1,0,0),(0,1,0),(0,0,1)]]
def test(T,q,t,n,bias):
 r=q-F(5,6); w=T*(1+q); l=1+q+T*(q-t)
 a=F(4,15)+r*F(1,5)-r*r*F(1,4); b=(r-1)*F(1,5)+q*F(1,12)+bias
 def P(x):return a+x*(b-x*F(1,12))
 k=1-P(q); B=1+3*a+5*b*n-F(7,12)*n*n
 A=n*(1-P(n)); C=t*k; z=1+t-2*n
 D=(2*l-w*(A+z*B))*(l-F(1,2)*w*C)-F(1,4)*w*w*(A-C)*(A-C)
 return D,1-T*q*k*F(1,2),B,k
for T,s,m in [(F(279,125),F(12500,3367),F(3,4)),(F(56,25),F(3750,1007),F(4,5))]:
 for x in (0,F(31,50)):
  w=s*(2-4*T*x/3);print('low',2*w-1-w*w/4)
 for l,h in zip([F(6,25),F(1,2),m],[F(1,2),m,F(1)]):
  q=l+(h-l)*X; t=q*U; n=t+((1+q)*F(1,2)-t)*V
  bias=0 if m==F(3,4) else (F(11,20)-(q if h<=m else m))*F(1,25)
  (v,j),*rest=[p.smallest() for p in test(T,q,t,n,bias)]
  print(v,j,*(x for x,_ in rest))
print('unmodified',test(T,*[F(7,10)]*3,0)[0])
# Convex quartic, derivative and quadratic support at a rational probe.
def quad(A,L,u):
 z=A*L
 return (2-(18+L*L)*u+(20+24*z)*u**2-30*z*u**3+2*z*z*u**4,
         -18-L*L+(40+48*z)*u-90*z*u*u+8*z*z*u**3,40+48*z-180*z*u+24*z*z*u*u)
J=10**32; v=(9-F(isqrt(41*J*J),J))/20; vl=v-F(1,20*J)
l,h=map(F,['18.57003995666650','18.57003995666651'])
assert l*l<6400*vl*(1-v)**2*(1-2*v)**2<6400*v*(1-vl)**2*(1-2*vl)**2<h*h
a,b=map(F,['37.13343904669','37.13343904670']); R,S=map(F,['37.14','18.571'])
u0=F('.0110229198958334')
for A,L in [(a,l),(b,h),(R,S)]:
 P,d,c=quad(A,L,u0);print('floors',P*10**15//1,(P-d*d/64000)*10**15//1,12*A*A*10**11//1)
# At any fixed u in the narrow range split the positive and negative terms.
def dp(u,x,y,z):return -18-x*x+(40+48*y)*u-90*z*u*u+8*y*y*u**3
r,s=F('.0110229198958'),F('.0110229198959'); z=a*l; Z=b*h
assert dp(r,l,Z,z)<0<dp(s,h,z,Z)
assert dp(F('.01102'),l,Z,z)<F('-.096') and dp(F('.01103'),h,z,Z)>F('.234')
assert 48*z*z*r>180*Z
pa=lambda L,u,x:6*L*u*u*(4-5*x)+4*L*L*u**4*(a if L==l else b)
Clo=48*a*r*(1-s)**2*(40+48*z-180*Z*s+24*z*z*r*r)/(h*h*pa(h,s,r))
Chi=48*b*s*(1-r)**2*(40+48*Z-180*z*r+24*Z*Z*s*s)/(l*l*pa(l,r,s))
print('C outward e-6',Clo*10**6//1,-((-Chi)*10**6//1))
for A,L in [(R,S),(20**3,F(20)),(100**3,F(100))]:
 P,d,c=quad(A,L,F(1,2)); m=d/P-2; m2=(c-4*d)/P
 mass=-9*A/(4*L)-3*A*m/(8*L)+(m-m2+m*m/2)/(4*L*L)
 print('half mass e-6',mass*10**6//1)
```

```text
low 763311/11336689
low 763311/11336689
9721379690571/1600000000000000 (5, 6, 6) 4637/10000 56/1875 173/180
2526223/25600000000 (6, 6, 0) 75131/320000 331/960 2633/2880
489628727/409600000000 (0, 6, 0) 501/20000 479/768 629/720
low 28451/1014049
low 28451/1014049
4764174263/1440000000000 (8, 6, 6) 52013/112500 5123/75000 8641/9000
39739973207/65625000000000 (5, 6, 0) 5102/28125 1691/4800 3289/3600
54289/63281250 (8, 6, 0) 233/22500 379/600 3181/3600
unmodified -4988140289/988769531250
floors -137 -137 1654670754521089
floors 402 402 1654670754521981
floors 66309768197 66273350063 1655255520000000
C outward e-6 34114353983 34114353985
half mass e-6 -8866625
half mass e-6 -1799871322
half mass e-6 -44999994851
```

**B.** Coordinate reduction at an arbitrary instant after constant slice rescaling. Degrees in rate and three jets at most $(4,2,1,1)$, so the tensor grid proves polynomial identities by interpolation. Flow inputs in D §5.2 and pinned FRW v8 392–400. Rows original, I, II, strict III: floors of minimum null quotient at $10^{10}$, minimum density gap at $10^4$, maximum scalar control and temporal peak at $10^9$. III row: $.8775$ probe at $10^9$, minimum $2P_bw_b$ at $10^{10}$, first squared probe and upper control at $10^7$, exact signed lower second control and upper at $10^7$. Turn cells give outward defect units $10^{-4}$, quartic minima use $10^{-10}$ with old endpoint last. Control bounds, not sample extrema.

```python
from fractions import Fraction as F
from itertools import product
from math import lcm,comb
# At a given cosmic time rescale slices to a=1; d/dt(a^2)=2H is NOT zero.
I=range(4); sign=[-1,1,1,1]
def mat(f):return [[f(i,j) for j in I] for i in I]
def tr(r):return sum(sign[i]*r[i][i] for i in I)
for H,p,d,j in product(range(5),range(3),range(2),range(2)):
 def G(a,b,c,dt=False):
  if a==0:return (p+2*H*H if dt else H)*(b==c>0)
  return (p if dt else H)*((b==a and c==0) or (b==0 and c==a))
 def Ric(b,k):
  return G(0,b,k,True)-(k==0)*sum(G(i,b,i,True) for i in I)+sum(
   G(i,i,t)*G(t,b,k)-G(i,k,t)*G(t,b,i) for i in I for t in I)
 r=mat(Ric); R=tr(r); assert R==6*(p+2*H*H)
 q=mat(lambda a,b:sum(sign[t]*r[a][t]*r[t][b] for t in I))
 w=mat(lambda a,b:6*((a==b==0)*(j+4*(p*p+H*d))-G(0,a,b)*(d+4*H*p)))
 for a,b in product(I,repeat=2):
  g=sign[a]*(a==b); t=r[a][b];
  first=2*w[a][b]-2*g*tr(w)+F(g*R*R,2)-2*R*t
  third=q[a][b]-F(2*R*t,3)-F(g*tr(q),2)+F(g*R*R,4)
  def T(density,null):return (a==b)*(density if not a else null-density)
  assert t-F(g*R,2)==T(3*H*H,-2*p)
  assert first==6*T(3*(p*p-6*H*H*p-2*H*d),12*p*p+6*H*d+2*j)
  assert third==T(-3*H**4,4*H*H*p)
print('component comparisons',60*16*3)
class P(list):
 def __add__(a,b):
  b=poly(b); c=P([0]*max(len(a),len(b)))
  for v in (a,b):
   for i,j in enumerate(v):c[i]+=j
  return c
 __radd__=__add__
 def __mul__(a,b):
  b=poly(b); c=P([0]*(len(a)+len(b)-1))
  for i,x in enumerate(a):
   for j,y in enumerate(b):c[i+j]+=x*y
  return c
 __rmul__=__mul__
 def __sub__(a,b):return a+poly(b)*(-1)
 def __rsub__(a,b):return poly(b)+a*(-1)
 def diff(a):return P(k*v for k,v in enumerate(a) if k)
 def val(a,x):
  r=0
  for v in reversed(a):r=r*x+v
  return r
 def bounds(a,k=6):
  # Clear denominators with extra 2^(degree * depth), halve exactly.
  n=len(a)-1; m=[F(b,comb(n,i)) for i,b in enumerate(a)]
  D=lcm(*(x.denominator for x in m))<<(k*n)
  c=[int(D*x) for x in m]
  v=[sum(comb(i,j)*c[j] for j in range(i+1)) for i in range(n+1)]
  def rec(v,h):
   if not h:return min(v),max(v)
   l=[];r=[]
   while v:
    l.append(v[0]);r.append(v[-1]);v=[(x+y)//2 for x,y in zip(v,v[1:])]
   a,b=rec(l,h-1);c,d=rec(r[::-1],h-1);return min(a,c),max(b,d)
  return tuple(F(u,D) for u in rec(v,k))
def poly(a):return a if isinstance(a,P) else P([a])
X=P([0,1]); g0s=[1790,146,103,63,66,75];III=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
for c,L,E,k in [(g0s,F(33,160),F(297,640),6),(g0s+[0]*14+[-243],F(32967,160000),F(296703,640000),6),([1745,134,93,92,-35,181]+[0]*14+[-210],F('.20632'),F('.47454'),8),(III,F('.20430778'),F('.47253815'),10)]:
 p=P(c)*F(1,10**6 if k==10 else 1000); g=p*(1-X); d=g.diff()
 r=3*(X-E*X*X+L*g*(g-6*X-4*X*d)); w=r.diff()*F(-1,3); scalar=6*L*(g+2*X)
 assert p.bounds()[0]>F('1.74') and -3<d.bounds()[0]<d.bounds()[1]<-1
 gap=(r-g*w).bounds()[0];assert gap>F('1.5')
 hi=scalar.bounds(k)[1];time=3*E*g[0];print('bounds',w.bounds(k)[0]*10**10//1,gap*10**4//1,hi*10**9//1,time*10**9//1)
 if k==10:
  s1=4*L*X*g*g*d*d*F(1,g[0]**2); s2=2*L*g*(g*d+2*X*(d*d+g*d.diff()))*F(1,g[0])
  lo,up=s2.bounds();assert lo==s2[0] and -lo>up
  print('III',scalar.val(F('.8775'))*10**9//1,(2*p*w).bounds(k)[0]*10**10//1,
        s1.val(F(1,4))*10**7//1,s1.bounds()[1]*10**7//1,lo,up*10**7//1)
# Critical turns from the pinned FRW III cells; derivatives in x.
for L,E,i in [(F('.20431'),F('.47254'),3429329),(L,E,3429325)]:
 w=(3*(X-E*X*X+L*g*(g-6*X-4*X*d))).diff()*F(-1,3)
 q=P(sum(p[:j+1])-2 for j in range(len(p)-1))
 e=(p*w).diff()-q*w; ed=e.diff(); forced=2*X*g*ed.diff()+(5*X-4*X*p+3*g+6*X*d)*ed
 def enclosure(poly):
  # Convert to a polynomial on the single cell by Horner shift.
  t=P([F(i,2**22),F(1,2**22)]); y=P([poly[-1]])
  for v in poly[-2::-1]:y=y*t+v
  return y.bounds(0)
 assert e.val(F(i,2**22))<0<e.val(F(i+1,2**22)) and enclosure(ed)[0]>F('9.74')
 x,y=enclosure(forced);print('III contact e-4',i,x*10000//1,-((-y)*10000//1))
# Earlier one-dimensional quartics, with the final interval as a negative control.
M=F('2.61829'); T=3*M/4
for a,b,s in [(F(2,3),F('.869'),F('2.5')),(F('.869'),F('.87245'),F('2.31')),(F('.87245'),1,F(9,4)),(F('.869'),F('.877'),F('2.31'))]:
 K=a+(b-a)*X; q=2*K-1; kl=(K+q*(T/2))*(1-(s-2)**2/3)-K*s*F('1e-6')
 z=M*K-kl*(1/s); p=s*(2*K-z*q)
 det=3*K*K-(p-4*K)*(p-4*K)*F(1,4)-3*K*kl*(1-q)
 print('quartic e-10',det.bounds(0)[0]*10**10//1)
```

```text
component comparisons 2880
bounds 12365000 16078 2492972880 2492015625
bounds 665896 16092 2488391459 2489523609
bounds 383748 15763 2484215258 2484216900
bounds 386 15823 2479749489 2479749318
III 2479749467 1767 3195775 3527213 -28607284097281996821/25000000000000000000 3807617
III contact e-4 3429329 5750028 5750096
III contact e-4 3429325 5749697 5749765
quartic e-10 11300934
quartic e-10 6164
quartic e-10 182428
quartic e-10 -1207503
```
