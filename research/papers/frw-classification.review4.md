<!-- review: correctness e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c -->
# R19 v3 · independent correctness review

**Agent verdict: REVISE / HOLD.** The two quantified scalar results, the extra two-end proof and all five profile enclosures survived my checks. **The finite-action normalization in §5.3 is wrong by a factor of two.** The comparison table also needs explicit hypotheses and quantifiers. This is an agent's mathematical review, not peer review, a proof replay, or a semiclassical validity assessment. Independent human review by a QFT-on-curved-spacetime specialist is mandatory before submission. Missing evidence remains a hold.

## Revision lock

I rehashed the [reviewed text](frw-classification.md) (60,115 bytes, 495 lines): `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c`. The supplied original checkout has the **different** 352-line `6e2bf00142abcdfe8bdb9d10dffb82f6674022f233f89b5da7017025d37d0f9d`. In particular, the expanded §§3.1–3.2, §4 tests, §5 enclosures and explicit matter-action shift require fresh checks. The following SHA-256s agree across the two trees:

| Evidence | SHA-256 |
|---|---|
| [Register](../../DISCOVERIES.md), especially 108–157, 498–502, 610, 626–629, 655–676, 745, 798–801, 905, 1155, 1229–1308, 1563–1573, 1597, 1751–1755 | `e3b34331e16a2cc8e68f01c70170b43cfadcced598c9e05381db000688370d20` |
| [First report](frw-classification.review.md) | `4eb767a99628a8ae557332703aaea22663e0dfba2fbfa52f6f5fcc9c9ea6b374` |
| [Correctness report](frw-classification.review2.md) | `02bd0be976a6b297b508f64544fc958e402003afd7cdff5f509823226da6c3af` |
| [Physical report](frw-classification.review3.md) | `7dc3396bee79f37f93633f399be41f31e92d7acbfb6d68caa5b1d106d3eaa744` |
| [A08a](flat-frw-rigidity.md) | `d1d02bde597990f001c47ac56a50622a5d762f7263babb6770aa447fb9402601` |
| [A07d](closed-frw-rigidity.md) | `410906ff82525a26350dec7e8b19b077cc27db8bab2dba06b206f6235fec5406` |
| [A03](positive-coupling.md) | `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52` |

All three prior reports concern `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc`. Their adverse abstract finding was substantive. Neither the prior verdicts nor a register summary (including the crosswalk to the original six-paper review) are evidence of correctness of these changes.

## New findings and changes required

1. **R19v3M1 — §5.3 line 354, required.** With the stated inverse-metric variation and compactly supported variations,
   $$\frac{1}{\sqrt{-g}}\frac{\delta}{\delta g^{ab}}\int \sqrt{-g}\,R^2=2RR_{ab}-g_{ab}R^2/2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}.$$
   Thus **$\delta T_{ab}=2\kappa H^{(1)}_{ab}$** before absorption, and $-\Delta\alpha/6=16\pi G_N\kappa$, i.e. **$\Delta\alpha=-96\pi G_N\kappa$**. Alternatively change the action addition to **$\kappa/2$** times the integral to retain the printed shifts. Independent trace test: under $\delta g_{ab}=2\omega g_{ab}$, $\delta R=-2\omega R-6\Box\omega$, so $\delta S=-12\kappa\int\sqrt{-g}\,\omega\Box R$, not $-6\kappa$ times that integral. Even the local flat-slice example $a=t^2$ near $1$ has $\Box R(1)=216\ne0$. See [14] (2.13a), whose variation is **minus one**, not minus two, times the variational derivative. The field-list difference $-n\ell_P^2/(12\pi)$ is still correct; in the displayed action convention it takes $\kappa=n/(1152\pi^2)$. No change to (1)–(7) or the frozen challenge follows.
2. **R19v3M2 — §§3.1, 3.3 lines 158, 195–198.** Repeat “keeping global $N\ge0$ and one two-sided complete nonzero null geodesic” instead of the ambiguous “Instead assume”. Without the global sign, $a=\cosh t$, $\alpha=\beta=0$ has both affine tails infinite and $\int\operatorname{sech}^3t\,dt<\infty$ but is nonstatic. In the $\alpha=0$ table case explicitly require (3), in particular $F>0$ on $Y>0$. Global NEC alone fails: $k=0,\ \beta=1,\ H=2+\tanh t$, $a=e^{2t}\cosh t$ give $F<0$, $N=-2YF>0$, $Y>0$ everywhere. Mark the negative rows **existence for each ratio**, not a consequence for all spacetimes meeting their listed conditions. A full closed cosine with $\alpha=-1,\beta=10,h=1/10$ has $F=0.84$, $f=1.04$, residual WEC, complete lines and zero integral. The §4.1 family, not the inequalities alone, produces negative averages. Name the strip/line premise also when summarizing the $2.49$ exclusion. These are scope repairs; the fully stated arguments survive.
3. **R19v3M3 — §5.2 line 342.** The $G$ WEC entry for I need not be “?”. Under the FRW reading, §3 already rules out $k<0$ and hence $G_{tt}=3X\ge0$. With $Y\le0$ this gives **11??**, not just 1??. If reporting universal guarantees rather than individual classifications, DEC/SEC are not guaranteed, nor are *any* residual or model-term tests: the manuscript's $H=-t^3$ shows all these failures on one solution of I. Don't label them universal failures either (Minkowski). Keep the scalar jets distinct from a smooth chart assertion.
4. **R19v3M4 — small but concrete.** Abstract line 5: say “two profile ranges, three chart projects” (original closed, original mirror, and a combined widening), not “two separate chart records” if referring to the archive. Give the widened numerical regime too, and say “proper normal distance” for the mirrors rather than proper time. The former table pipe defect is fixed by `\lvert` / `\rvert`. Distinguish $z=\tan\eta$ in §3 from $z=\arcsin(\tanh\sigma t)$ in §§4–5; $V_\phi$ looks like a derivative when it denotes the potential. In §5.4 [1]–[2] are invoked in text, but [3]–[11] and [17] mostly stand in a numbered list; cross-reference the relevant comparison where the geometric hypotheses are used. For S11b add the accessible Simon comparison below, rather than leaving only a publisher-access note.

## Mathematical attacks and R19 dispositions

**Reduction, including both normals.** I used $g=\epsilon dn^2+a^2\gamma_{-\epsilon k}$, $\epsilon=\mp1$ and the actual couplings $(-\epsilon\alpha,-\epsilon\beta)$. The slice connection in normal coordinates and the two mixed symbols give mixed Ricci entries $-3\epsilon(X+Y),-\epsilon(3X+Y)$ and $R=-6\epsilon U$. The scalar Hessian has mixed entries $-6\ddot U,-6H\dot U$; the trace uses multiplicities 1 and 3. The null quadratic coefficient from $H^{(3)}$ is the sum of the Ricci eigenvalues minus $2R/3$, i.e. $2\epsilon X$ times the Ricci contraction. The Hessian differentiates $f$, not $F$. Direct substitution gives $D^n{}_n=\epsilon\rho$, $D^i{}_j=\epsilon(\rho-N)\delta^i_j$ and $D_{ll}=N(l^n)^2$, including tangential null vectors of the wall. In the conservation law the Einstein and $\beta$ pieces vanish by $\dot X=2HY$; the remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$ with tangential divergence zero by symmetry. No division by $H$. The Schouten remainder has rank at most one; uniqueness of $\mu$ follows by rank, not a diagonalizability assumption. The corresponding mixed **Ricci** eigenvalue is $2\mu+R/6$, not $\mu$ (watch the informal gloss at A03 Challenge 248–250). No differentiation of witnesses is licensed. Runnable metric check below.

**R19a, a.1 — repaired in abstract and §2.** For I all comparisons can use compact-interval MVT, not continuity of $Y_2$. Time reversal changes the signs of $H,Y_1,r$ while preserving $N,F$. On the positive component $2\alpha a\dot r=N+2YF>0$; even a zero initial $r$ becomes positive. A finite endpoint contradicts $a^4Y\ge p_*>0$ there. For persistent $E<0$, $k<0$ and $a^2>p_*/(-2k)$ force unbounded growth of $E$. After $E\ge0$, persistent $w\le0$ bounds $a$ above but gives $\dot w\ge p_*/(2a^3)$. Then $6b\le c$ and $4d\le3b/2$ suffice for the two barriers, producing $\partial_t a^{-1/3}\le-d^{1/3}/3$. No uniform $F$ bound. $H=t$ on the cut really gives $Y=N=1$, $F=1/2-t^2$; $\sqrt{\cosh(2ht)}$ gives $F=N=0$, so neither truncation nor weak positivity is innocent.

II is **independent**. Applying $\partial_t-3H$ to the brackets cancels the $\alpha H^2H_1$ terms of `Om`; `Qf` leaves $3\alpha H_2+18\alpha HH_1-3H-81\alpha H^3/2$, requiring the cube of **negative** $Hx$. No sign is needed for the derivatives. With both signs globally $\dot\Omega\le-6x^3H^2$, so only **constant** $\Omega$ forces staticity by that step. For $H=-t^3,\alpha=1,\beta=-9$, I is vacuous yet $N_0(0)=-12,N_0(1)=246$ give $12,-252e^{3/4}$ for the derivatives. For $H=2+\sin t$ at zero coefficients $N_0(0)<0$ yet $2\cos t-6H^2<0$. Constant $H=-1$ with $x=e^t$ at zero coefficients decreases `Om` and increases `Qf` (A09b.3); the current abstract correctly names $\Omega$.

**Extra endpoint proof, §3.1 — analytical, valid with the retained premises in M2.** On the complete affine axis subtract the primitive of $x^2\dot H$ from $g_0$; it is bounded and has finite one-sided limits by $\int x|\dot H|dt<\infty$. The difference has derivative $-g_0^2$; if arbitrarily negative toward the future it eventually satisfies $u'\le-u^2/4$, impossible. Finite limit implies square-integrability and then $g_0\to0$; reflect for the past. Nonzero antitone $\Omega$ can be made and kept negative by reflection if needed. Translate **after** fixing a negative upper bound, so $|\dot x|^3$ absorbs the cubic error uniformly. The convolution coefficient is exact: $\int_y^\infty(t-y)d_L^{-5}dt=(y+L_0)^{-3}/12$ and $x\dot x^2=4\dot z_0^2/9$. Expanding the square yields $\frac43 I_L-\frac23 L_0^{-4}z_0(0)^2$. For the other side,
$$\int d_L^{-5}x^2\ddot x=-L_0^{-5}x(0)^2\dot x(0)+5\int d_L^{-6}x^2\dot x-2\int d_L^{-5}x\dot x^2.$$
Use finite cutoffs first, since absolute integrability of $\ddot x$ is not given. Upper boundaries vanish by bounded $\dot x$, linear growth of $x$; $x^2/d_L=O(x)$ and $C x\le x^3/6+C'$ give the stated error. Subtracting leaves $I_L/6+\delta/(12L_0^3)\le O(L_0^{-4})$, impossible. Neither endpoint equality nor this extension follows from the comparator alone.

**Flat amplitude continuation, §§3.1–3.2.** The Riccati comparisons really need the whole axis: spatial and scalar eigenvalue ceilings imply $3|\beta|H^2\le c$, $12|\alpha|H^2\le c$ for nonzero respective coefficients, so $F\ge1-c$. For $\alpha<0$, translated one-sided averages bound the monotone $\Psi$ on both sides; $\int\dot H^2<\infty$ then controls variation on unit translates. A positive future limit excludes every nonnegative cluster value of bounded $H$ by $h_cP_H(h_c)\le0$, forcing a uniformly negative tail and finite affine length; reverse for the past. At $\alpha=0$ the discrete polynomial zero set suffices. For $\alpha>0,\beta\le0$, $A<3$ ensures $F\ge f>0$.

For both coefficients positive, writing $W_r=af^2V_0$ gives $\dot W_r=-N+3H\dot f+4(1-r)\beta H^2\dot H$. I recover the displayed quadratic and determinant. When $K_0=1$ one may not put $\beta=4\alpha$; for $v_0>0$ replace $2\alpha T_0/\beta$ by its upper bound $T_0/(2K_0)$ in the identity, and use $v_0+h_0\le1$ separately. The upper lines meet at $2K_0-1$; each resulting determinant is concave in $h_0$. The zero-end subtraction increases to $144/49$ at $K_0=1$, the other end costs $64/25$, and at the join $587+768j\ge395$, $27/64-3j/4\ge21/64$. Bounded entries and positive $f$ bounded above and below give a uniform positive quadratic bound; $f V_0=\partial_\ell\log f+(2-r_0M_0h_0)H/a$ then gives the reciprocal comparison. In the method obstruction the general determinant is $s[2-rMh-3M(1-r)v]-[s(2-rMh)/2-1]^2$. At the two jets the three amplitude fractions are $(4/7,1,1/3)$ and $(1,1,5/6)$. The negative-square argument has discriminant $-1252$; perturb inward **for each fixed multiplier**, take $H\ne0$ and set the two higher jets freely. No continuation follows. Thus $9/11$ formal, $9/7$ and the later strict test superseded analytically by $144/73$, $189/95$ a method failure only, $8/3$ a genuine upper example, not an optimum. The two flat cosh examples have $A=3,8/3$, $\inf F=0,-8/9$ and the stated derivative pairs from $\max|\partial_z\operatorname{sech}^2 z|=4/(3\sqrt3)$, second norm 2.

**Geometry and closed calibration.** $a\,dt/ds_a$ is a nonzero constant; entire cosmic time is not two infinite affine tails. Open $Y\le0$ forces $\dot H<0$ and, in the expanding orientation, $X\ge X(t_0)$ to the past, ultimately $\dot a^2\ge-k/2$, impossible. Flat nonzero monotone $H$ cuts off one tail; the exponential patch extends to de Sitter. On the full round sphere $L>\pi$ permits a shortcut. For $L<\pi$ the two zero subsequences contradict positive convex $v/\cos\eta$ in $\tan\eta$; at equality a nonzero outward slope would bound $v$ below near a pole. No such shortcut argument on an arbitrary cut.

In (6) I obtain $W^2-Y$ and $W^2\Xi/3-XY$ for the two differentiated pieces, leaving $-4\alpha Y^2$. A07d needs both limits and a strict bracket, not positivity of $v$; a truncated cosine need not be complete. For regular positive profiles $v'= -H$ gives the endpoint Lipschitz estimate; use the nearer **pole's side** endpoint in the arcsine comparison, then $|vT|,|u|\le\sqrt{S_X-v^2}$ implies $\Xi\le6S_X$. The shifted derivative follows using $W'=TW-Y/v$. The WEC reduction is extra: at $H=0$ use $YU\ge-X^2$ and at other maxima $Y=0,H\dot Y\le0$; along escaping penalized maxima $H^2\to S_X>0$ and $\ddot X=2\dot H Y+2H\dot Y\le\epsilon$, giving the claimed weaker ceiling. In the square completion $d_H=6s_H-2s_H^2-c_H$; the second bound is quadratic-over-positive-affine plus affine, convex. At $c_H=.98$ I get $34817/23670<1.49$; at 0 it is $<1$. For the extra ceiling $S_X\le1/\beta$ use $s_H=1/2$; on $[.98,9/8]$ the two bounds are below $2+c_H/2$ at both ends, then A07j clause 5 works strictly below $17/6$. No extrapolation to irregular ends, arbitrary height or a WEC proof of the extra ceiling.

**R19d, M2, P2–P3.** Center estimates and (7) pass. The independently reconstructed five minima of $C\Xi(0)$ are in the output below. **$123075/23716<27/5$** refutes extending the original bound unchanged; $>5$ survives. For each pair the ratio varies strictly along the segment; never use a rectangle of independent endpoints. In the order of §4.1 the slopes of $b_*$ against $u_*$ are $464/409,433/356,516/521,1595/1346,29/22$, agreeing with the proof choices after the sign translation. $L<\pi$, bounded jets and exponential growth kill $vu,v^2T,r,B$ at the ends. Integration gives $\int Y=\int W^2>0$ whereas $\int FY=-\int N/2<0$ forces a sign change. The excess in (7) is at least $6|\alpha|\int W^2/L=3|\alpha||\mathcal I|/L$. These are analytic bounds, not a threshold in $\chi$.

| Range (closed notation) | $\inf F$ | $\sup 2\lvert\beta\rvert X$ | $\sup \lvert\alpha R\rvert$ | $A$ | $D_1,D_2$ lower bounds |
|---|---|---|---|---|---|
| 10–28 | $[.0065,.04)$ | $(1.06,1.20]$ | $\le.77$ | $(1.8,2.1]$ | $>.24,>.15$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $\le1.20$ | $(2,2.3]$ | $>.30,>.37$ |

The absolute values and norms agree on the mirror using **proper distance**. The opposite endpoints are strict **point tests**, not fitted extrema. No row survives $F\ge1/2$ or simultaneous $A\le9/11,D_1,D_2\le.1$. Neither flat negative example survives either. Flat static and low-curvature constant profiles can pass but give zero null integral. In the §2 sign controls $H=t$ on the cut already has $A\ge1.5$, $H=-t^3$ has unbounded curvature, and at zero coefficients the derivative scale degenerates. These are not competing negative-line examples.

The strict $N/\sigma^2\ge10^{-6}(1-\xi)$, $\rho/\sigma^2\ge1.9$, $(2\rho-N)/\sigma^2\ge3$ settle the former question marks, **not** a universal dimensionful floor. In NEC/WEC/DEC/SEC order $G,D,T^Q$ for all five closed rows and both flat cosh powers are **0000,1110,0000**; on the mirrors **0000,1001,0000**. The closed tail has $N\to0$, positive limiting density; mirror density $p$ becomes negative and the SEC sum is $\rho-p$. Wherever $G_{ll}<0$, $T^Q_{ll}\le G_{ll}<0$ by residual NEC, a contraction comparison only. Static Minkowski gives three 1111s; on de Sitter the multiples of $-g$ are $3h^2,3h^2(1-\beta h^2),3\beta h^4$, so WEC/DEC require nonnegative multiples and SEC nonpositive. For $H=t$, $\rho=3/4-3t^2/2$ gives DEC failure but SEC for $D$; for $-t^3$ see M3; for $2+\sin t$ the term vanishes and $G=D$ fails NEC at zero. The remaining special-case table entries agree.

For the five rows the strict bound permits a monotone canonical scalar: $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ extends as a positive analytic periodic function, **not** a periodic field. Its primitive is a global diffeomorphism since the derivative has a positive lower bound. The potential as a function of $z$ extends through the finite field ends, and the conservation law gives the scalar equation after division at finite time only. Reversing the potential for the wall gives $(D_{ss},D_{ij})=(\rho,-p g_{ij})$. This selects a separate potential per profile, no prescribed common theory or state for $T^Q$.

**M3 / P4 (prior reviews) — addressed analytically.** At any two points of the central line, $\Delta\eta<L<\pi$ is round distance; absolutely continuous timelike competitors have strictly smaller spatial length, impossible even after extension. Near the equator other rays end in finite affine time and diamonds can escape. The round extension is Cauchy by compactness and the speed bound; the conserved spatial norm and $a$ bounded below bound both velocities for every affine type, so finite endpoints continue. The flat cosh powers use bounded Euclidean displacement on finite intervals. For the wall, the straight sector line has $(b/y)^2d\tau=b\,ds$; at $s=0$ the ray $\tau=y$ instead ends at $y=\infty$ in finite affine length. This is not the timelike boundary $y=0$. In the unwrapped AdS extension the central projection $T_g=\eta$ again realizes spherical distance. The fiber geodesic has **$Z''=J_m Z$**, from $Z\cdot Z=-1$, $Z\cdot Z''=-J_m$ (correcting the sign in review 2). Signed $J_m$ and $b$ bounded below control $s'$ and the fiber parameter rate, not a positive definite fiber norm; quadric completeness and lifting suffice. The extended fixed-$s$ diamond still escapes, so no global hyperbolicity. All-geodesic completeness rules out proper smooth connected same-dimensional extensions by a short boundary geodesic, not arbitrary low-regularity extensions or a global chart pullback. These results are not chart comparator conclusions.

## R19b–c, A09b-M1 / P1, S11: primary comparisons

Numbering follows §5.4. I inspected the linked versions at the indicated passages, not abstracts.

* **R19b/M1/P1 addressed independently.** [1 Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1) p. 2, Theorem 1.6(i) **and next paragraph** p. 4, (4.5), Lemma 4.2(2) (4.7) pp. 15–16, proof preceding (5.4) p. 20: printed theorem exempts finite $5>4$, but the paragraph contemplates removing that premise, and the proof invokes weighted completeness. Their weight is $\psi=-\log f$; $e^{-2\psi/(4-2)}=f$. Positive $f$ alone is no proof of divergence of both $\int f\,d\ell$ tails. Neither call the theorem false nor import the contested step. Smooth full flat slices, $\beta=0$, global $f>0,N\ge0$ and a two-sided complete nonzero null geodesic are now explicit. The common affine primitive gives completeness of all rays and straight conformal lines are achronal. $\mathrm{Ric}^5_\psi=D_{ll}/f$ on null pairs here, with an extra $2\beta X R_{ll}/f$ generally. From $\theta'= -R_{ll}-\theta^2/2$ and $v_f'=f''/f-v_f^2$ (affine), $Z_f'=-N/(a^2 f)-\theta^2/2-v_f^2\le-Z_f^2/3$. The square gap after multiplication by three is $(\theta-2v_f)^2/2$. Integrate $1/Z_f$ toward the sign-preserving end, ruling out either nonzero sign. This is not I with its conditional signs, nor II. [2 Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1#page=14) (25)–(26) and following contraction concern horizon entropy and positive action derivative, not the cosmological hypotheses.
* **R19c addressed in substance.** [3 Burwig–Easson](https://arxiv.org/pdf/2605.18965v2#page=4) (2.6), Thm 1, (3.4)–(3.5) retain boundary terms and independent ends for the total Einstein integral, complete slices and both affine tails. [4 Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4#page=11) §VI Thm 1(i)–(ii) needs geometric convergence along the complete generator and some transverse kernel direction at each time; isotropy gives both **after** I. [5 Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3#page=16) §5.2 Fig. 6 compares square and tall diagrams. [6 Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) Cor. 1 assumes null completeness, geometric NEC, genericity, GH and compact Cauchy surface; de Sitter fails genericity. [7 Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1#page=3) Thm 1.2 needs 4D GH asymptotically de Sitter vacuum with positive cosmological constant and a line between the infinities, giving **an open subset containing a Cauchy surface**. [8 Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1#page=6) Thm 1 uses a connected geodesically complete zero-null-curvature base, bounded $C^2$ logarithm and rescaled geometric convergence. Bounded $\log(\cos\eta/v)$ on the full strip is not the residual test.
* [9 Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2) (4) and following text exchange potential and curvature signs with normal signature in Einstein–scalar theory. [10 Pujolàs](https://arxiv.org/pdf/0809.0005v2) (10), (22), (24)–(25) pp. 10, 15, 17 includes $p(\Delta\eta)/R^4$; the fixed split does not select that boundary/state term. [11 Nakayama](https://arxiv.org/pdf/1211.4628v1#page=4) p. 4 counterterm and (16)–(18) p. 5 remove the derivative sector for a spatial warp. No claim about an error in (15).
* **P2 partial because of M1 above.** [12 Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=9) (3.2), (3.4)–(3.9) distinguish state and local trace, count Majoranas; [13 Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7) (2.6)–(2.9), (2.13)–(2.16) count Dirac fields, contrast vector weights and integrate Euclidean closed conservation with a radiation constant. Here $\mathrm{tr}(H^{(1)},H^{(3)})=(-6\Box R,E_4/2)$, hence $8\pi G_N(d,2a_E)$ maps to $\ell_P^2(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)/(360\pi)$ before shifts, $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$. One real scalar gives equal positive entries; no nonempty such list reverses the Euler sign. $(12,0,1)$ gives $(-6,74)$ versus $(24,74)$ with $+12$. At $37/3$ I get $b_*=0.2568810290\ldots$, $H_\infty^2\ell_P^2=3.9260216\ldots/n$, $R(0)\ell_P^2=113.131369\ldots/n$ (so $n\ge114$ for the latter below one). None of $A,D_j,F$ improves at fixed shape.
* **S11b partial, S11b.1 open.** [14 Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9) (2.13a,b), (3.2a–d), (4.1)–(4.3): same first, opposite third tensor with compensating sign, $+12$, conformal vacuum plus radiation. [15 Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=11) (2.10)–(2.13), (3.6)–(3.11): perturbative branch selection, radiation and cosmological constant, division by nonzero speed at (3.8). Deleting $\alpha$ gives $F(0)<0$ in all five, **not** order reduction. In (3.12)–(3.15) expanding the minus forcing gives $-\tilde\alpha_3/a_0^6$ at first order, unlike the plus in (3.14); no reliance on that numerical correction, published-version comparison unchecked. [Simon 1990, scan p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), end §V and §VI (scan SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`): I could read the page image. Genuinely small corrections require excluding radically different branches, not a universal instruction to do so for every quantum law. The vacuum $R^2$ discussion expressly allows matter to change the argument. [16 Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2) Condition 1 and pp. 2–3 require self-consistency well below Planck curvature. [17 Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=2) (6)–(8), (15a) have a Jordan Hessian term, separate tests and opposite displayed flat scalar sign. In our convention $\mathcal L=R-\alpha R^2/6$ gives $\mathrm{tr}D=-R-\alpha\Box R$ for $\beta=0$, homogeneous mass squared $-1/\alpha$, not a stability test.
* **S11a unchecked.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), also [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953) returned metadata or APS PDF HTTP 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) publisher retrieval failed. No equation-level or priority inference from these.

## R19e / R1 / S12b — archive and formal scope

I read the [public recursive index at 224102343a2c39b59572ab8c65d300fd08bbb081](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) (`truncated:false`), computed Git blob IDs from the bytes in this tree, and compared the original checkout too. All 99 selected files agree. [Challenge first](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) → [Main](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) → [records](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json). I matched the local SHA-256 input maps and every listed accepted exit-zero pair, and used **read-only** existing `proof_status` data for the eight challenges, chronology and submitted root comparisons. No jobs or Lean execution. Hashes below are SHA-256 prefixes; full values are in the [archive](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs).

| Project after `anec-` | Challenge / Main / receipts.json | Proved attempt → plain / paranoid |
|---|---|---|
| frw-rigidity-kernels | `7073ea57295c` / `163415add80a` / `142dff53681d` | 187 → 150 / 152 |
| small-curvature | `3d5bbc73cff9` / `f66adb512774` / `f1e06cf6d01d` | 122 → 79 / 91 |
| effective-coupling | `1407629e2791` / `c8a4109196d2` / `9d1376f55344` | 70 → 57 / 58, 60 |
| m2-gh-6 | `33f2db47a6c6` / `42e3159deaa4` / `25bea1a778e9` | 184 → 146 / 148 |
| m2-gh-7 | `2df5523797ad` / `d695ff73807c` / `bd868a67c69f` | 194 → 160 / 167 |
| effective-coupling-wide | `27848f7b387b` / `8afe4e9689c0` / `0d4e740ee2e9` | 150 → 120 / 121 |
| effective-coupling-static-wide | `94eebbe78717` / `b9125fd73d71` / `5a658f44cf10` | 153 → 123 / 128 |
| effective-coupling-wide2 | `0af3d1e8e98b` / `4f6b9ac3bd18` / `f30924c65517` | **missing** → 155 / 161 |

* The exact UTF-8 fence including final LF and the retrieved target give `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; submitted Main `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions through 29 and type 39–61 match (`forward` 73, `alpha_pos_kernel_aux` 428, `flat_kernel` 478, conjunction 578). `HasDerivAt`, positive functions, two pointwise implications in I, independent universal jets and conditional `Antitone` plus equality-to-value-at-zero in II. No tensor, chart, endpoint or implicit smoothness premise. The challenge hole is intentional. UTC 2026-12-12 creation 06:13:09 → proved 187 06:13:37 → finishes 06:14:28 / 06:16:59. Config names Challenge/Main and `FRWRigid.frw_rigidity_kernels`, enables nanoda, permits `propext`, `Classical.choice`, `Quot.sound`; #150 reports nanoda and lean-default, #152 adds leanchecker-paranoid, lean4lean, con-leche and con-ron.
* Each root proposition text appears in its Main. A08a small-curvature 291–305 and effective-coupling 270–285 include law, equation, complete nonzero null geodesic, **not** achronality or integrability in the staticity clauses. A07d 49–72, A07j 62–95 use interior jets on a nonempty strip and **two** limits. A07j clauses 4–5 give sufficient bracket tests, not the WEC maximum or extension arguments.
* A03 Challenge 22–64, 103–134, 158–237, 246–262: curvature signs, timelike coordinate-time gradient, smooth Lorentzian chart, smooth symmetric conserved split, full component equation, pointwise Schouten remainder, one smooth positive conformal pullback (no global properness test), nowhere-zero affine tangent on all reals, absolutely continuous future timelike a.e. competitors and integrable **total** contraction. Wide 274–278 negates three universal implications, static 273–276 two, wide2 274–281 both groups. They are not DEC, scalar reconstruction, full extension or uniform-bound statements. Original Main `qx_eq` 6520/7177/7821 and `aW` 6552/7209/7853 agree; wide2 `W2PaLayer` and `W2PbLayer` lines 14,46 and Main 285/352/425/492 give the new polynomials, normalizations and sign ranges. The live 603-line split Main importing `Lemmas.W2PbLayer` hashes to `4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86`; 27 local modules exported. Seven submitted sources matched; **not** the stored 8,122-line failed attempt 177. Empty ledger axioms there prove nothing; the separately reported inspection cannot supply its missing successful submission.
* All eight resolve the same nine package revisions; [A09b manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) SHA-256 `8c1a327b2c9e481ba0f12d6b11e79a7aa10194e6f454ffe7adfed56c6610aed3`. Lean `v4.35.0`, both implicit options false. Mathlib input `v4.35.0` vs Lake full SHA `56a005855ea17e0b0958f73ec801ae140b0a1679` equal to resolved rev; both A09b log tails warn of changed revision. Preserve the lock; don't re-resolve. [Replay notes](../proofs.md) and public exported inputs are real progress. The records bind Challenge/Main, not historical dependency/import bytes, checker builds, raw logs, or a signed challenge-before-proof sequence. Pre-backfill chronology is **internal-only, not publicly replayable**. Independent clean replay, A03f submission chain and complete ordered history remain open.

## Other register dispositions, scoped to this digest

| Request | Disposition |
|---|---|
| R2, R3, R4 | R2 partial: numerical abstract, field counts and Planck scales present; fix M1/M4. R3 joint test fails here, no general slow-variation exclusion. R4 the actual hemisphere and sector cuts are tested above, not the A02 extension. |
| R5, R6 | R5 residual terminology, three tensors and explicit realization good; improve M3. R6 full round extension passes for these rows only, not an A01 closure. |
| R7, R9 | R7 partially satisfied by the common projection and map; retain this as a scalar-kernel source for the broader synthesis, not a second comprehensive classification. R9 cosmological framing passes. |
| S01a–d | a curved A01 scale 18 not checked here; b no transfer of A03 conclusions to A01 throat or cover; c no published-error claim, human check outstanding if alleged; d contraction inequality given above, not a norm. |
| S02a–d | a cut width, complete sheet, proper subset vs proper map and extension sign belong to A02; b no massive-state or order-reduced interpretation here; c no optimization of that ansatz; d sign gaps remain, d.1 analytic-class endpoint not a universal obstruction. Do not import A02's amplitude as slow control. |
| S03a–e | a both margins and half-floor tested; b DEC and scaled density floor proved analytically; c counts pass but fix action normalization; d precise Schouten test, parallel mirror independently motivated by the domain and SEC contrast, appendix move optional; e neither search nor optimality recovered. For $q'$ the largest degree-$(\deg q-1)$ Bernstein coefficients by row are $-945/2,-407,-661/2,-1603/3,-558$, so actual minima of $q$ are $379,522,639,269,262$ at one. S03e.1 sharper transformed polynomial minima not independently reproduced or needed for these bounds. |
| S04a–d | a map gives tuned ODE family's coefficient signs and $\Lambda$, not central scale, complete extension or full proof; b no identification with A15; c no stability test; d heading/R13 remain sibling work. |
| S05a–d | a no P05 metric/replay check; b no stationary angular/trace inference; c no $gR^2$ trace or opposite-sign test (including c.1), distinct from action variation; d density/axis/mode claims and R15 stay separate. |
| S08a–e | a flat chart first in comparisons, affine tails, de Sitter patch exclusion and overlap addressed; b formal vs analytical vs method limit and infimum interval pass, sharpness open; c negative-$\beta$ and closed cells limited as above; d A02 drops homogeneity, A03 drops flatness; e numbered sources present. No transfer of non-FRW growth results. |
| S10a–e | a partial map and common reduction, not five complete proofs; b scales and matter assessed, M1 and open cells remain; c local-law mathematics only, P05 separate, no pipeline claim; d clarify M2 and abstract records; e notation pipe repaired, improve M4 and harmonize template in synthesis. |
| S11a,b,b.1 | Partial / unchecked as specified in primary comparisons. |
| S12a,b,c; R19f/R8 | a this digest gets a correctness report and calculation only; require a separate matching physics report. b metric checks attached, archive limits above. c keep each hold, prior adverse findings and mandatory independent human QFT-on-curved-spacetime review. No sibling or submission approval. |

## Attached calculations actually run

Two independent blocks in isolated Python eval, standard library, assertions enabled; equivalent command for each: `python3 -` with the block on stdin. No code from the evidence was run. **Neither is a Lean certificate.**

### A. Five exact enclosures

I used the $Y$-jet form of (2), **not** differentiation of the supplied rational $U$ numerator. With $x=\xi$, $g=1-2(1-x)(\log q)'$, $Y/\sigma^2=(1-x)(g+2xg'-q^2/K^2)$. $L,L1,L2,L3$ denote the first four formal log derivatives (computed as ratios). Negative interpolation nodes are algebraic only; alternating coefficients ensure $q(-j)>0$. $q^2\widehat X,q^2\widehat Y$ have degree at most $4D+1$ for $D=\deg q$, and clearing $q^4$ in the stresses gives degree at most $8D+2$ (each $2(1-x)\partial_x$ adds at most $D$ to numerator degree over the next power of $q$). Every term of $N$ has a factor $1-x$ by construction. Thus $8D+3$ exact nodes suffice; Newton differences reconstruct the true degree, then three de Casteljau halvings check **every** eighth. Opposite bounds use single points, including the squared first derivative at $.16$; all comparisons are affine in the paired endpoint parameters. Output columns are $K,L/\pi,\min C\Xi(0)$, status.

```python
from fractions import Fraction as R
from math import comb, factorial
from itertools import accumulate
rows=[(680,[-820,485,-446,289,-129],20,2631,28,1813),
 (760,[-558,223,-195,109,-57],28,2229,40,1517),
 (821,[-388,101,-88,38,-24],40,1759,56,1238),
 (616,[-1080,868,-980,1035,-1008,669,-235],14,3282,17,2609),
 (615,[-1069,817,-890,898,-850,550,-194],17,2674,20,2212)]
# Newton interpolation at x=0,-1,...; retain the true degree.
def certify(values):
 p=[0]; basis=[1]; j=0
 while any(values):
  p+=[0]*(len(basis)-len(p))
  for i,t in enumerate(basis): p[i]+=R((-1)**j*values[0],factorial(j))*t
  basis=[j*a+b for a,b in zip(basis+[0],[0]+basis)]
  values=[b-a for a,b in zip(values,values[1:])]; j+=1
 d=len(p)-1
 B=[sum(p[i]*R(comb(k,i),comb(d,i)) for i in range(k+1)) for k in range(d+1)]
 def halve(v,n):
  if n==0: return min(v)>=0
  l=[];r=[]
  while v:
   l.append(v[0]); r.append(v[-1]); v=[(a+b)/2 for a,b in zip(v,v[1:])]
  return halve(l,n-1) and halve(r[::-1],n-1)
 return halve(B,3)
for K,C,l,a,r,b in rows:
 c=[1000]+C; D=len(C); wide=D==7
 length=sum(R(t*comb(2*i,i),4**i*K) for i,t in enumerate(c)); assert length<1
 low,high,lo,hi,cap,amin,amax,d1,d2,cross=map(R,
  ('0.01','0.09','1.22','1.30','1.2','2','2.3','.30','.37','5') if wide else
  ('.0065','.04','1.06','1.20','.77','1.8','2.1','.24','.15','5.4'))
 def point(x):
  e=1-x
  q,p,j,k=[sum(t*comb(i,m)*x**(i-m) for i,t in enumerate(c) if i>=m)*factorial(m) for m in range(4)]
  # derivatives in xi of log q, then of g=H/(sigma*tanh)
  L=R(p,q); L1=R(j,q)-L**2; L2=R(k,q)-3*L*L1-L**3
  g=1-2*e*L; gp=2*L-2*e*L1; gpp=4*L1-2*e*L2
  y3=sum(t*i*(i-1)*(i-2)*(i-3)*x**(i-4) for i,t in enumerate(c) if i>=4)
  L3=R(y3,q)-4*L*L2-3*L1**2-6*L**2*L1-L**4
  gppp=6*L2-2*e*L3
  w=R(q*q,K*K); z=g+2*x*gp-w
  zp=3*gp+2*x*gpp-2*w*L; zpp=5*gpp+2*x*gppp-2*w*(L1+2*L**2)
  X=x*g*g+e*w; Y=e*z; Yp=e*zp-z; Ypp=e*zpp-2*zp
  J=2*e*Yp; Ytt=e*J+4*x*e*(e*Ypp-Yp)
  return q,g,X,Y,J,Ytt
 m=point(0)[3];assert m>0
 centers=[]
 for ratio2,s in [(l,a),(r,b)]:
  u=R(s,100000); B=u*ratio2/2
  def checks(x):
   q,g,X,Y,J,Ytt=point(x); e=1-x; U=Y+2*X; F=1+2*u*U-2*B*X
   n=3*(X+Y); t=3*X+Y
   rho=3*X-3*B*X**2-u*(3*Y*U-6*x*g*(J+4*g*Y))
   N=-2*Y*F-2*u*(Ytt+3*x*g*J+4*Y*(Y+X-2*x*g*g))
   return [q-100,1001-q]+[q*q*h for h in (m-Y,m+Y,F-low,hi-2*B*X,U,
    cap-6*u*U,n,t,amax-B*n,amax-B*t)]+[q**4*h for h in
    (N/e-R(1,10**6),rho-R('1.9'),2*rho-N-3)]
  for idx,col in enumerate(zip(*(checks(-j) for j in range(8*D+3)))):
   assert certify(col),(K,s,idx)
  _,_,X,Y,J,_=point(0); centers.append(12*(B-2*u)*X)
  assert 3*B*(X+Y)>amin and 2*B*X>1 and u*abs(J)>d2*m and centers[-1]>cross
  _,_,X,Y,_,_=point(R('.27')); assert 1+2*u*(Y+2*X)-2*B*X<high and 2*B*X>lo
  t=R('.16');assert u*t*point(t)[4]**2>(d1*m)**2
 print(K,length,min(centers),'pass')
```

Observed:

```text
680 174023/174080 7893/1445 pass
760 194423/194560 20061/3610 pass
821 52535/52544 3799440/674041 pass
616 1261335/1261568 123075/23716 pass
615 628277/629760 139048/25215 pass
```

### B. Connection, residual, action trace and multiplier checks

Normalize $a=1$ at a point by rescaling the reference metric ($k$ is then physical slice curvature in closed-side notation). Use slice normal coordinates, $D=\dot H$, $d=\dot U$, $j=\ddot U$. The grid is unisolvent: degrees at most 4 in $H$, 2 each in $D,k$, 1 each in $d,j$; the components compare the coefficients of $1,\alpha,\beta$. The independent Weyl-variation argument above supplies the trace coefficients, not an assumption that a grid proves a variational formula. The last two polynomial checks use the displayed degree bounds and exact rationals.

```python
from fractions import Fraction as R
from itertools import product
# Units a=1 at the point, constant slice curvature -eps*k.
# In normal slice coordinates S=(+,+,+) or (-,+,+),
# d_l Gamma^i_jk of the slice = -K/3*(delta_ij S_kl +delta_ik S_jl -2 delta_il S_jk).
for eps,H,D,k,d,j in product((-1,1),range(5),range(3),range(3),range(2),range(2)):
 G=[eps,-eps,1,1]; ix=range(4)
 def gamma(i,m,n):
  if i==0: return -eps*H*G[m] if m==n and m else 0
  return H*int((m==0 and n==i) or (n==0 and m==i))
 def dg(l,i,m,n):
  if l==0:
   if i==0: return -eps*(D+2*H*H)*G[m] if m==n and m else 0
   return D*int((m==0 and n==i) or (n==0 and m==i))
  if not i*m*n: return 0
  return R(eps*k,3)*((i==m and n==l)*G[n]+(i==n and m==l)*G[m]-2*(i==l and m==n)*G[m])
 def ric(m,n):
  return sum(dg(i,i,m,n)-dg(n,i,m,i)+sum(gamma(i,i,p)*gamma(p,m,n)-gamma(i,n,p)*gamma(p,m,i) for p in ix) for i in ix)
 X=H*H+k; Y=D-k; U=2*X+Y
 eig=[-3*eps*(X+Y)]+[-eps*(3*X+Y)]*3
 assert all(ric(i,l)==(G[i]*eig[i] if i==l else 0) for i in ix for l in ix)
 Rsc=sum(eig); B=[-6*j]+[-6*H*d]*3; box=sum(B)
 for i in (0,1):
  t=eig[i]; P=2*B[i]-2*box+R(Rsc**2,2)-2*Rsc*t
  Q=t*t-R(2,3)*Rsc*t-R(sum(z*z for z in eig),2)+R(Rsc**2,4)
  vec=[eps*(t-R(Rsc,2)),-P/6,-Q]
  rho=[3*X,3*Y*U-6*H*d,-3*X*X]; N=[-2*Y,4*Y*U+2*(j-H*d),4*X*Y]
  assert vec==[r-i*n for r,n in zip(rho,N)]
# Conformal variation at flat FRW a=t^2, t=1: R=36/t^2, box R=216.
# delta g=2 omega g, delta R=-2 omega R-6 box omega; box is self-adjoint.
box=216
print('metric OK; trace per kappa:',-12*box,'vs printed:',-6*box)
# Verify the junction polynomial (degree <=3) and two-jet identity (bidegree <=2,2).
for K in (R(5,8),R(3,4),R(7,8),R(1)):
 h=2*K-1; v=1-h; M=R(64,25); r=5/(8*K); z=K-R(7,8)
 det=3-(r*M*h)**2-6*M*(1-r)*v
 assert 25*K*K*det==R(27,64)-3*z/4+(587+768*z)*z*z
for s,j in product(range(1,4),range(3)):
 def det(h,v):
  m=R(21,8); r=1-R(j,s); y=2-r*m*h
  return s*(y-3*m*(1-r)*v)-(s*y/2-1)**2
 assert 4096*det(R(3,4),R(1,4))+472*det(0,R(32,59))+(s+63*j-48)**2==8*(-7+20*(s-2)-59*(s-2)**2)
print('determinants OK')
```

Observed:

```text
metric OK; trace per kappa: -2592 vs printed: -1296
determinants OK
```
