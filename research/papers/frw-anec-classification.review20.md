# R23 · v11 · independent physics assessment 20
<!-- review: physics a0e8b8fa513f4c784e312c5665f6bbca1e2aeeb91401131d021443fb34325ade -->

## Abstract and verdict

**Revise the source attribution; retain the conditional geometric results; hold submission.** This is an independent agent assessment, not peer review. I found a problem with the reference to [16, (15)], not with the bounce deduced from (12). I find no counterexample to the v11 geometric conclusions tested here. The application is to an exact local fourth-order law. It does **not** establish a controlled violation by physical matter in semiclassical gravity. On the full round extensions with negative box and positive Euler coupling, ratios 7–28 permit residual DEC and a negative finite Einstein average with positive null coefficient, but amplitude exceeds 1.8 and second rate exceeds 3.76. On the varying tail the limiting amplitude is 1.5, the floor collapses and the active rates remain above 2.135 and 5.8698. These fail the joint 9/11 and 0.1 cuts. The older open scalar branch costs 5/3 with rates about 0.48131 and 20/27 and has **negative residual radiation** in the paper's law. The separate journal peak claims check out. Require independent human QFT-on-curved-spacetime review of the exact resulting package **before submission**.

### Decisions on the changes

- **R23v10M1, R23v10P1: closed.** L113–114,356,608,674–682,1240 now distinguish the freely variable offset from the ratio (1/8 for that law), and the signed fiber integral from the multiplier coefficient. I obtain the offset density by substituting $\dot a^2/h^2=(a-q_{\rm off})^2-1$ and $\ddot a/h^2=a-q_{\rm off}$ into (9). At offset one the scale is proportional to the square of a half-frequency cosh. No change to the multiplier. The norm/envelope correction at L112,636 survives too.
- **R23v10P2: sextic closed; scalar/spinor separation in (6),(8),(12) closed; new R23v11P1 open.** L186–188,1073–1088,1549,1570: cite (12) for the real branch, not (15) literally. State the sign conflict with the definition under (13); describe (18) as a reported asymptotic and (15) as conditional on the positive-magnitude substitution. Flag (8) separately. The original-language equation or an authoritative correction remains unchecked. See §1.
- **R23v10M2, R23v10P3: partial, continuing as R23v11P2 (evidence hold).** Continuous changing-shape amplitude, rate and scaled radiation tests pass, as do the finite-row comparisons below and the sharp link limit in its designated basis. This does not recover the original searches, every transverse transition or all stationary-point certificates. The public exports are accessible, not independently replayed. Do not claim complete cross-scheme state calibration, priority or specialist acceptance.
- **R23v10M3 / E1a:** the journal denominator objection is valid off range. The paper clips the product at .87 (L679), keeping the denominator at least $1-(41/20)(.87)/2>0$; the later five-band comparison uses its own compact domain. **E1 / E1b:** keep the .38/.39 probe improvements separate; neither they nor the stronger later tests turn a necessary condition into a sufficient one. **E2 / E2a:** retain the first-visit and HW3/U4 restrictions and disjoint III contact windows, not tighter digits as new v11 certifications. **E3 / E3a:** scalar extrema confirmed below, attribution subject to P1. **E4:** expanding shells evade the small-ball variance conclusion, not the theorem; the angular factor $(1+\sinh^2 R(1-u))^{-2(1-v)}$ tends to zero a.e. and is bounded by one for $0<v<1$. Neither this nor R13's Gaussian tests supplies stress noise control here.

### Notation

Numbers [1]–[57] follow v11. Additional sources [58]–[60] are linked at use. Line numbers refer to the reviewed file unless another source is specified. Code variables are local to their calculations.

| Symbol | Meaning |
|---|---|
| $G,T^Q,D$ | Einstein total, prescribed local tensor, conserved **residual** $G-T^Q$ |
| $Q_q,\mathcal M,a_q$ | Assigned field with entire Euler term, $D+Q_q$, assigned box coefficient |
| $\varepsilon,r,a,k$ | Normal sign (+1 cosmology), normal coordinate, warp, signed curvature parameter |
| $H,X,Y,U$ | $a'/a,H^2+k/a^2,H'-k/a^2,2X+Y$ |
| $\alpha,\beta,f,F$ | Net box and Euler areas, $1-2\varepsilon\alpha U$, $f-2\varepsilon\beta X$ |
| $\Pi,N$ | Residual normal component and coefficient of squared normal null speed |
| $A_{\rm amp},D_{\max},D_j$ | Supremum of maximum absolute scalar/real Ricci products, larger coupling magnitude, $D_{\max}^{j/2}\lVert Y^{(j)}\rVert_\infty/\lVert Y\rVert_\infty$ for nonzero bounded profile |
| $\sigma_0,A,b_*,\varrho,x$ | Round end rate, $-\alpha\sigma_0^2$ on (37), $\beta\sigma_0^2$, $\beta/\vert \alpha\vert $ in that quadrant, $\tanh^2(\sigma_0t)$ |
| $C_r,C_Q,C_D$ | Matched radiation density coefficient, amount added to field, amount removed from residual (divide by $a^4$) |
| $u_{\rm M},g_{\rm M},Z_{\rm M},s_{\rm M},c_{\rm M}$ | [16] species numbers, scaled radius, positive radiation parameter, conformal logarithmic speed |

## 1. The two historical equations

**P1.** I enlarged [16, pp. 10–11](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`. Signature $+---$, negative source sign (2), conformal-time dots (1),(6), finite subtraction after (5). Equation (6) has $1/(480\pi^2 a^2)$ and the open subtraction 2, while (8) appears to lack $a^{-2}$ after $11/(960\pi^2)$. The [publisher entry](https://jetp.ras.ru/cgi-bin/r/index/r/78/1/p20?a=list) offers only the English translation. With $Z_{\rm M}^2=180\pi a^2/G_N$, the pairs from (5),(10),(12) are $(u_{\rm M},g_{\rm M})=(1,-6),(11/2,-51/2)$, both multiplied by $G_N/(180\pi)$ to give Euler and radiation areas. These have two-real-scalar and Dirac normalization. That inference does not repair (8).

Set $c_{\rm M}=d\log a/d\eta=da/dt$, $s_{\rm M}^2=-g_{\rm M}/(3u_{\rm M})$, $y=Z_{\rm M}^2/u_{\rm M}$. Equation (12) says $w=c_{\rm M}^2-1$ obeys $w^2-yw-s_{\rm M}^2=0$. Therefore the radical requires $y^2+4s_{\rm M}^2$. The scan prints a **plus** in (13) but defines the added constant as $4g_{\rm M}/(3u_{\rm M})$, negative. At the turns $Z_{\rm M}^2=1,3$ the printed radicands are $-7,-712/121$ instead of $9,784/121$; the fourth root in (15) is affected as well. This is independent of (8). From the lower root alone, putting $v=1-c_{\rm M}^2$ gives $y=s_{\rm M}^2/v-v$. Differentiate to obtain
$$\frac{d\eta}{dc_{\rm M}}=\frac1v+\frac1{s_{\rm M}-v}-\frac1{s_{\rm M}+v}.$$
Integrating from zero gives $\operatorname{atanh}c_{\rm M}$ plus $\arctan(c_{\rm M}/\sqrt{s_{\rm M}-1})/\sqrt{s_{\rm M}-1}-\operatorname{atanh}(c_{\rm M}/\sqrt{s_{\rm M}+1})/\sqrt{s_{\rm M}+1}$. This recovers the real (15) **if** the positive magnitude is used. For $d=\sqrt{-g_{\rm M}/3-u_{\rm M}}$ the quadratic coefficient of $Z_{\rm M}$ is $d^3/[2(d^2+2u_{\rm M})]$; its late coefficient multiplying $e^\eta$ is $\sqrt{u_{\rm M}}s_{\rm M}/2$ times the exponential of minus the two extra terms at speed one. My diagnostic values (§5) agree with scalar (18), not the spinor .107 and .211. The former spinor number fits a *relative* coefficient $3/28$. This corroborates [R13v11L1 / A15.13g–i](../../logs/20270102T110003Z.md#L174-L205) and the earlier [comparison §§1.1–1.4](../anec/round2/verify-priorart.md), not a new historical discovery.

At scalar $\beta_{16}=G_N/(180\pi)$, $y=a^2/\beta_{16}$, the turn is simple in $\dot a^2$, not in $\dot a$. The smooth acceleration equation gives an even bounce with Milne ends. The null coefficient of $G$ is $-2Y<0$, $Y/a=O(|t|^{-5})$; $F>1$ tends to 1. For $r_{16}=1-\dot a^2$ the local ratio of null sum to density is $16/[3(2+r_{16}^2)]$, above 2 near infinity. Thus local SEC yes, global DEC no. The normal and tangential absolute products peak at 1 and 5/3. The $3\beta_{16}Y/4$ normalization is correct. Global derivative verification is below. This is **not** an exception to the zero-box positive-$F$ implication: $D$ violates NEC. If negative radiation is instead included in the proposed field, the field becomes $G$ and the residual vanishes, a different prescription.

[58, (65),(74),(84)](https://arxiv.org/pdf/2110.06662v2#page=11) and [59, (8)](https://arxiv.org/pdf/1406.3360v2#page=4) give the Milne comoving density **difference** $-1/(480\pi^2a^4)$ per real scalar relative to zero Minkowski stress; do not identify a state on a bounce from this limit. At R13 v11 L883–892 the separate matching $48/(3-r_{\rm op})^2=6$ needs $r_{\rm op}=3-2\sqrt2$ and a positive added constant $3/(4\beta_{16})$, unlike §5.3. [52, (21)–(23), p. 9](https://arxiv.org/pdf/2205.01619v3#page=7) instead has an independent negative barotropic component and Einstein evolution. No vacuum identification follows.

**Sextic.** In [51, pp. 3–4, (6)–(9), p. 6 (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=6) I use **(7)**, not general tensor equivalence. With $K_3=\beta,-6K_1=\alpha$, the bracket $2H\ddot H-\dot H^2+6H^2\dot H=4\phi_{51}^3(\ddot\phi_{51}+3\phi_{51}^2\dot\phi_{51})$ on $H=\phi_{51}^2>0$. The potential is exactly $-\phi_{51}^2/(8\alpha)+\beta\phi_{51}^6/(24\alpha)$, including the sign for $K_1<0$. The free additive constant in (8) survives differentiation unless shifted to one. The logistic $9/4$ example, substitution and potential predate this paper. Division at zero is not justified. For the positive unstable branch the negative-energy sublevel after any finite time confines the rescaled variable away from zero, dissipation forces the future limit one, and past exponential decay leaves $a(-\infty)>0$. Bounded speed, that past decay and future growth give absolute convergence; $H/a$ vanishes at both ends, so the integral is $-2\int H^2dt/a<0$. This proves the stated application for all positive ratios, **not** stability, a residual scalar, or the uniqueness of arbitrary zero-jet departures.

## 2. Independent tensor, domain and scale audit

For $g_{rr}=-\varepsilon$ the added Christoffels are $\Gamma^r_{ij}=\varepsilon H g_{ij}$ and $\Gamma^i_{rj}=H\delta^i_j$. The normal/tangential sectional curvatures are $\varepsilon(X+Y),\varepsilon X$; contraction gives mixed Ricci entries $3\varepsilon(X+Y),\varepsilon(3X+Y)$ and $R=6\varepsilon U$. For any base scalar its mixed Hessian entries for $S$ are $-\varepsilon S''$ and $-\varepsilon HS'$. Form (1) using the four eigenvalues, subtract the normal entry from a tangential entry and multiply by $\varepsilon$ for a unit-normal null test. In particular $(3X+Y)^2-9(X+Y)^2+8UY=4XY$ and $H^{(3)}_{rr}=-3\varepsilon X^2$. I obtain
$$N=-2FY+2\varepsilon\alpha(U''-HU'),\qquad \Pi=3X-3\varepsilon\beta X^2+3\varepsilon\alpha(YU-2HU').$$
With $X'=2HY$ these give $\Pi'+3HN=0$ including turns. The flip of all three signs $(\varepsilon,\alpha,\beta)$ preserves the normal blocks and null test, not the slice density. The Schouten metric coefficient is unique by rank, not the covector. In cosmology the density is $\Pi$ and the remaining DEC and SEC inequalities after their respective prerequisites are $2\Pi-N\ge0$ and $3N-2\Pi\ge0$. On a wall use $N-\Pi,N-2\Pi,2\Pi-N$ respectively for density, dominant pressure and strong trace. These reductions and §5 specify how to reproduce the comparisons without assuming a fluid source.

**Domain.** With conserved unit spatial momentum a FRW null line has $d\lambda=a\,dt$, optical displacement $d\eta=dt/a$. The full Euclidean and hyperbolic geodesics minimize globally. On the unit sphere every arc of length at most $\pi$ minimizes: height $\le\pi$ suffices (equality only at ideal endpoints), whereas height $>\pi$ loses every full line. In Table 5 the substitution $\sin z_{\rm sc}=\tanh(\sigma_0t)$ reduces height divided by $\pi$ to the arcsine moments in §5. For (37) the mean is $1-77617A/256000-193A^2/12800<1$. With reciprocal radius vanishing at both short-strip ends, integrating the square of $v'+v\tan\eta$ gives (36), strictly negative because a nonzero cosine cannot vanish there. Height transfers to positive mixtures by weighting with $K$, not energy signs. In a hemisphere the marked line fits but outward nearby rays reach the missing equator, and diamonds can accumulate there. Isotropy extends the blocks to the full sphere. Complete slices, whole time axis and $\inf a>0$ give GH by the causal spatial speed bound and all-geodesic continuation by the energy first integral. Only then does [48, Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) give $C^0$ inextendibility. The same reasoning works for the full open bounces; a flat exponential misses one affine end even though it extends to global de Sitter. The symmetric result is not about arbitrary quotients or finite sub-strips.

For the static mirror $\dot s_{\rm w}^2=g(\dot\Gamma,\dot\Gamma)-J_s/a^2$. Bounded inverse warp and complete reparametrized fiber suffice; the Poincaré patch alone fails at $y=\infty$ on $\tau=y$ by the integral of $y^{-2}$. In the cover, the conformal spatial metric maps locally to the unit three-sphere via $(\sin\zeta\,e^{i\varphi},\cos\zeta\,e^{i\eta})$. The designated arc on $\zeta=0$ has length and distance $<\pi$, so no shortcut. Timelike infinity still spoils GH: smooth inextendibility, not [48]. For U4 the bounded warp gives infinite optical range, unlike the finite planar slabs.

For the narrow product $u_P^{-2}m_P$ direct conformal differentiation gives mixed Schouten $u_P m_P^{-1}\partial^2u_P-|du_P|^2I/2$; substituting $\mathrm{Ric}=2P+\operatorname{tr}(P)I$ in mixed form gives (L417). At the link horizon L425 gives $e_L^P=-(80+48\sqrt2)/32$. In the longitudinal square subtraction the transverse terms are quadratic because the off-block entries start at zero, and the complementary inverse stays bounded. Using the product derivative at $vv$ yields coefficients $-16e_L^PC_P^2=91+63\sqrt2$ and $-8e_L^PC_PW_P=63/2+21\sqrt2$ over $1+h_P^2$, the latter multiplying $h_P^2$. The quotient decreases; its limiting minimum is $7(35+24\sqrt2)/4$. The scaled boost is uniformly bounded; near the horizon the remainder after division is $O(R_P+|z-\sqrt2|)$. Along $h_P=1-R_P,z=\sqrt2-R_P$ the link term is quadratic, the preimage lies strictly inside the future cone by L438, and a fixed reflected tip is strictly to the future eventually. This checks sharpness **in this basis**, not a numerical width or every transverse bound. The axis integral is $-4C_P^2\int_0^1 v_P(1-v_P)dv_P=-2C_P^2/3$; affine length diverges separately at both ends. The transverse cut at $v_P=1/2,w_P=\kappa_P/4$ is regular and reachable. Causal convexity and [49, Thm 1.1](https://arxiv.org/pdf/gr-qc/0401112v3#page=2) give a time splitting, not spacetime completeness.

**Codes and quantitative regime.** Entries are global NEC/WEC/DEC/SEC; 0 means failure somewhere, ? not decided, not necessarily violation. $V_g$ is 1110/1111/1001 at positive/zero/negative vacuum density. Negative total null sum plus residual NEC forces negative model null sum. The table distinguishes checks from reported family bounds, not an independent proof of every old threshold.

| Domain or choice | $G$ | $D$ | $T^Q$ | Joint amplitude; floor and rates or limitation |
|---|---|---|---|---|
| Constant flat; de Sitter rate $h$ | 1111;1110 | 1111;$V_g(1-\beta h^2)$ | 1111;$V_g(\beta)$ | 0,1; $h^2\max(12\vert \alpha\vert ,3\vert \beta\vert ),1-(4\alpha+2\beta)h^2$; zero variation |
| Thm 3 class; control $H=-t^3$ | 11??;1100 | ????;0000 | ????;0000 | Control unbounded, $\inf F=1$, neither affine end. $N(0)=-12$ despite empty rise set |
| Strict (13),(14) | 0000 | 1??? by L337–343 tests | 0000 | Endpoint formulas L350–353; negative floor. Zero-box curved choice $9/2,-2,D_2=3$, not the scalar-only cost 18; FRW 1001 vs wall 1100 |
| Half power; $2/3$ optimum; radiation power | 0000 | 1110;1110;1111 | 0000 | $(A_{\rm amp},\inf F,D_2)=(3,0,2),(8/3,-8(1+\delta)/9,9/4+2\delta),(6,-3,2)$ |
| Slow powers $\nu\ge6$; offset | 0000 | 1110 | 0000 | $6\nu^2/(3\nu-1)$, negative floor, $D_2=1/(3\nu-1)$; offset $\ge4.8,\le-2.4$ |
| (22); strict III; extended flow | 0000 | 1110 | 0000 | $(2.4929,2.493),-241/320,D_2\ge2.7312491$; $<2.47975,-.76230742,D_2^{(\alpha)}>1.144291$; $5.3946,1-4L_{\rm fl}-2B_{\rm fl},D_2>4.6$ |
| A; small positive load | 0000 | 1111;1110 | 0000 | A costs $\ge\max(3,12/\chi_A)$, $\inf F\le-1-4/\chi_A$; logistic $16/3,-25/9,1/\sqrt3,9/8$. Loaded amplitude $P_A(d)\sim3K_A\sqrt3/2$ for $0<d\le1/32$ at large $K_A$: $\inf F\to-5$, rates scale as $2K_A,3.049K_A^2$ |
| Positive vector vacuum; closed first-quadrant; G3 | 0000 | 1110 | 0000 | $(1.86,-.72,1.24)$; $(\ge12/5,\le-3/5,8/5)$; $(\ge9,-4+2/(1+\varrho),2/(1+\varrho))$ |
| Round N above 3; W above 6 | 0000 | 1001;1110 | 0000 | Distinct choices, negative floor, $D_2=2\beta C_0$ |
| U1; HW3 | 0000 | 1100 then 1101;1111 then 1110 | 0000 | SEC holds at respective transitions. U1 $\max(32/3,16b_U),-(23+64b_U)/9,D_2\ge352/15$; HW3 $3(1+2\delta_D)/(1+\delta_D),4/\varrho-1,D_2>3.6$ |
| U4; narrow product | 0000 | 1000;1101 | 0000 | U4 $(147/40)\max(6,3\vert b_4\vert )$, $\min F\le-127/20$, $D_2=657M_4/32$; product $>11$, no warp rates or rank premise |
| Thm 5 finite and varying; corresponding static mirrors | 0000 | 1110;1001 | 0000 | Same costs, different timelike tests; §5 |
| Tuned open; positive prescribed/displaced | 0000 | 1110 | 0000 | Turn $\ge6,F(0)=-1-2r_{\rm op}$, $(1.132,3.487)$ sampled at one **only**; prescribed $>12/11$, negative turn bound L1060, global rates unknown |
| [16] scalar in (1); alternative positive Euler match L1067 | 0000 | 0000 | 1101;0000 | See §1; neither residual is vacuum |

In this table, absolute-value bars in formulas denote magnitudes. For single $\operatorname{sech}^2$ pulses of inverse width $\omega$, $D_1=4\sqrt{D_{\max}}\omega/(3\sqrt3)$ and $D_2=2D_{\max}\omega^2$; the local tail ratio is twice the latter. Slow global variation need not be small amplitude. For the load limit, first visits matter: $p_A^2=d^2+K_A^2(\zeta_A^2-\zeta_A^4/3)-6\zeta_A\int_0^{\zeta_A}p_A(u)du$. Differentiating the leading short-time speed gives the limiting first-rate maximum at the stop; the second uses the larger root of $8x_{\rm peak}^2-20x_{\rm peak}+3=0$. Dissipation is needed to control later visits. For open data, time reversal implies evenness only for the symmetric starts. The constrained displacement uses the positive derivative $2(1+r_{\rm op})U_b-1$, not unrestricted continuity off the constraint. Negative versus positive slope separates three local turns from one; the through-one comparison, split through three and optimizer-only cost above three should not be extrapolated to other trapped data. Even the tuned second jet $1+2r_{\rm op}$ is at a local **minimum** of normalized $Y$.

**Cuts, limits and other tensors.** L1207: $2A_p^3-12A_p^2+15A_p-6$ is negative at 1 and decreasing through 2. The mirror coefficient $-(6b_U+15)$ is negative. Thus the ambient continuations lose all four residual conditions despite the small cut examples 0000/1110/0000; a sheet is not a complete tube. The fixed-frame relative Hessian bound gives at most .4 on the trace against unit edge magnitude, with the inequality undivided at zeros. This does not test arbitrary absolute norms. The waves give 0000/1000/0000 and 0000/1100/0000 respectively under their stated assumptions. For throat and bag retain 0000/11?0/0000 before DEC tests: throat threshold near 8.45048, bag failure through 8.43 and pass from 8.6, not interpolation. Their neck costs $\ge16\varrho,801\varrho/50$, negative floors L1212 and relative Hessians above 10 exclude the joint test. Extending the planar fiber, changing the cap, and assuming all null data are different operations. A crossing mean is not a constant-line or local sign. No general nonsymmetric half-floor, small-plus-slow classification, or inextendible lens follows.

## 3. Does a matter or state application follow?

With $\hbar=c_{\rm light}=1,\ell_P^2=G_N$ multiply physical stress by $8\pi G_N$. In units $\ell_P^2/(360\pi)$ real conformal scalar, Majorana, Dirac and vector have pairs $(1,1),(3,11/2),(6,11),(-18,62)$ or $(12,62)$ for the vector. Varying $+\kappa\int\sqrt{-g}R^2$ with respect to the inverse metric gives $-\kappa H^{(1)}$ per volume; the net shift is $-96\pi G_N\kappa$ (half for a half-prefactor). Emulating the lower vector convention needs $+1/(1152\pi^2)$ per vector, compensating an actual switch the opposite. There is no Euler shift. For $\beta=0$ the fixed-trace mass square is $-1/\alpha$, not a stability theorem. Negative Euler excludes ordinary free lists whatever the shift. At $\alpha<0,\beta<0$ the tuned constant costs $\Lambda|\alpha|=3r_{\rm op}$; ordinary lists cannot realize that pair.

One lower vector plus 18 scalars gives $(0,80)$, not an infinite ratio; with 12 it gives $(-6,74)$ and $\varrho=37/3$. For $n$ such copies $\sigma_0^2\ell_P^2=60\pi u_*/n$, $R(0)\ell_P^2=6[1-2q_1/1000+(1000/680)^2]60\pi u_*/n\simeq113.13/n$. One vector plus 82 or 28 scalars respectively gives $9/4$, 98 or 38 gives 2. At $9/4$ (22) gives $h^2\ell_P^2=297\pi/256$ or $297\pi/160$. In general the rate squared in Planck units is the dimensionless Euler product times $360\pi$ divided by Euler count; each extra derivative adds one power of that rate. Increasing copies suppresses Planck curvature but not anomaly-unit costs, a lost floor or the need to control fluctuations and omitted terms. A heuristic species scale is not a numerical validity criterion.

**Residual versus scalar.** On a strict cosmological orbit use $\dot\phi_{\rm sc}=\sqrt N$, $V=\Pi-N/2$ in Einstein units. Conservation implies its Klein–Gordon equation even at a scale turn. On (37) $N/(1-x)$ is positive at both endpoints after removal of the fixed $A^2$ factor, giving a positive periodic derivative in $z_{\rm sc}$ and an invertible field coordinate. This constructs a potential for each orbit, not an orbit for a specified theory. At a velocity zero, differentiating the field equation gives $\phi_{\rm sc}'''=-3H\phi_{\rm sc}''$ and $N'''=-9HN''$, also necessary for finite canonical sums. A simple waist zero in $x$ permits odd velocity, not a general continuation through off-center contacts. The two III ppm windows at L699 are distinct; I did not re-isolate the 14 stationary cells or the tightest contact digits. Positive transfer fails at once for zero null sum, or on (22)'s tails where $2P_{\rm sp}(1)=4.486>4$. On the flat radiation orbit it instead works through $3h^2/2$; the residual becomes zero at equality. At strict round contacts the energy conclusion is simpler: before transfer $N<\Pi$, and subtracting $C_r/a^4$ reduces density by only three quarters of the null-sum reduction, so DEC survives exactly through NEC. SEC still fails at infinity. Above the ceiling the residual is 0000, the shifted model generally ???? without further tests.

**Assigned stress.** For the flat conformal scalar the causally convex Minkowski slab, two inverse scale factors, positivity and wavefront transport give a state. They do not give its renormalized stress. Under L654's *same* normalized germ-local, conserved subtraction without free Einstein or metric terms, isotropy and the trace leave only a constant over $a^4$. An auxiliary history equal on the chosen germ and flat farther back kills that constant. This conditional application works on A with $\chi_A=1$, giving $Q_q=G$, $D=0$; already the limiting one-scalar $H^2\ell_P^2=360\pi$, amplitude at least 12 and floor at most $-5$ preclude a general controlled-regime conclusion.

On the full round strip a scalar reference with $C_\omega=0$ still has static energy $(1/(480\pi^2)+18\alpha_{\rm KM})/a^4$. Use the per-field $\alpha_{\rm KM}=-(1+1/\varrho)/(17280\pi^2)$ **or** gravitational $\kappa=n_s(1+1/\varrho)/(34560\pi^2)$, not both. Frequency one and unit-sphere volume $2\pi^2$ give one constant-mode quantum increment $1/(2\pi^2a^4)$, i.e. $C_r/\beta=1440/n_s$. Section 5 checks the first count 162248 on the five recipes, not a universal count. A renormalization change shifts both the field and its reference: subtracting the old 132 from a new vector entry 222 does not produce a state. A Maxwell assignment is not a Maxwell construction.

**Further consequence of (37), not a new paper hypothesis.** For that one-quantum increment and the indicated tuned scalar prescription let $n_{\min}$ be the least integer passing residual NEC, not a smooth-source or fluctuation test. Write $c(A)=\sigma_0^2 C_{r,\max}/A^2$. Then $n_{\min}=\lceil1440 b_*/(A^2 c(A))\rceil$. Since $b_*\to1/2$ and $\varrho=b_*/A$, $n_{\min}/\varrho^2\to2880/c_{\rm lim}\in(17464.67676,17464.67688)$. Even arbitrarily many **fixed** copies eventually fail this test. This varies the net coefficients and scale with the list; it does not vary the count at fixed dimensional Euler weight. Arbitrary mixtures of occupations need not pay one quantum.

For $Q_q,\mathcal M,D$ the dimensionless deficits in that order are $a_q\sigma_0^2h_Q+b_*j_Q,g_Q-(\alpha-a_q)\sigma_0^2h_Q,g_Q-\alpha\sigma_0^2h_Q-b_*j_Q$. Opposite signs of $h_Q$ make the normalized bracket a positive mean separately in each column. Thus the unloaded finite hull has 0000 for field and sum at positive Euler coupling, not an inference of residual positivity. Matched transfer leaves the sum unchanged; simultaneous NEC is impossible there. The necessary field and mismatch bounds L1153–1155 have **different units**; keep .08316189 and .01956942 as sufficient-to-exclude cutoffs, not maxima. I checked the cancellation argument, not all homogeneous coefficients again. On the individual recipes the sum fails for any fixed assignment; the nonzero difference $T^Q-Q_q$ changes null sign (0000; zero difference 1111). Boundary $\dot U/a\to0$ is needed for the two integrated formulas. Positive conditional sum on 680 versus negative on 615 uses separately adjusted rates at fixed Euler weight. A positive average is not pointwise NEC, and a result about $G$ alone does not measure the assigned field.

## 4. Other primary-text checks

I opened the actual passages below. Equation numbers here are those of the linked editions. No claim of exhaustive historical precedence.

- [1, Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) asks about the self-consistent **full** mean in a well-below-Planck regime. [5, published (5)–(6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) retains a boundary term and the negative open $a^{-3}$ integral under a bounded-curvature theorem; [(11) in v2](https://arxiv.org/pdf/2510.13971v2#page=3) uses a different normalization than unit waist $-\pi h$. [6, Thm 1 (3.3)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) allows improper divergence for two-ended complete full flat/open Einstein models. [7, §VI Thm 1](https://arxiv.org/pdf/2608.29556v4#page=11) uses null Ricci along one geodesic **and** a transverse direction at every time. None proves the residual classification.
- [9, (1)–(2)](https://arxiv.org/pdf/1301.5002v3#page=2) fixes the minus Euler sign; [10, (1.1), pp. 3–4](https://arxiv.org/pdf/1603.03771v2#page=3) bounds $a/c$ for unitary parity-preserving CFTs, with the unique-stress and higher-spin qualifications, not the finite box term. [11, (3.6)–(3.8)](https://arxiv.org/pdf/0712.2786v3#page=11) counts Majorana fields. [12, (2.6)–(2.10),(2.15)–(2.16)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) counts Dirac fields and discusses both vector schemes, Euclidean density and a vacuum value of its radiation constant; do not take the reciprocal printed in (2.14) for the logarithmic derivative required by (2.15). [21, (2.10)](https://arxiv.org/pdf/1607.01699v5#page=13) has a half-prefactor, [25, (2.13a,b),(4.1)–(4.3b)](https://arxiv.org/pdf/2308.11040v1#page=9) the negative inverse variation, opposite third tensor and a separate isotropic radiation term. [15, pp. 438–439, (1)–(3)](http://jetpletters.ru/ps/1520/article_23236.pdf) has $+---$, photon 62 and −18 and additional production physics. This is not [13].
- [19, lower correction p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) concerns **finite probability** in (3.3) with the lower limit at the beginning; their existence ratio above three is not ours. [26, §§V–VI p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes perturbatively constrained solutions. [27, pp. 1954,1957–58, (3)–(9),(30)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) supports the Friedmann bracket match $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$, not literal variation equivalence. The cosine leaves $2\Lambda\tan^2/3$ in (30); (38) is cosh. The mixed lapse term needs power four by squaring proper acceleration, though the difference has zero first variation at constant unit lapse. [28, preprint (3.8)](https://arxiv.org/pdf/gr-qc/9211002v1#page=14) divides off nonzero velocity. The order-reduced open equation remains positive for a small correction to positive $\Lambda/3$; no such bounce follows.
- [29, (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) has the opposite third tensor and $\gamma_U=-2\beta_U=1/(2880\pi^2)$; keep the Hessian for pointwise signs. The equal positive scalar pair is outside the lens wedges. [30, (8),(13)–(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) has opposite scalar sign and a separate derivative test. [33, (2.7)–(2.9)](https://arxiv.org/pdf/gr-qc/0003025v2#page=5) retains the boundary term and scalar denominator. [37, (26)](https://arxiv.org/pdf/gr-qc/9503020v1#page=14) is a horizon expansion, not an automatic splitting result.
- [40, Thm 1.6(i) p. 4 vs p. 20 before (5.4)](https://arxiv.org/pdf/1707.09058v2#page=20) uses weighted completeness in the conformal proof step. [50, Thm 3.1(i), Lemma 3.4(i), (3.8)–(3.10)](https://arxiv.org/pdf/2510.26675v1#page=9) gives the ordinary-affine support bound $-(4+1-2)/r_{\rm aff}$ for positive excess one. With $\psi=-\log f$, $\nabla^2\psi-d\psi^2=-\nabla^2 f/f$; L616 follows for zero Euler, global signs and **spacetime** null completeness. Full flat slices supply this from both affine ends, not from positivity of $f$. [41, Cor. 1](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) needs geometric NEC, genericity, GH and compact Cauchy slices in a null-complete spacetime. [43, Thm 1.2](https://arxiv.org/pdf/gr-qc/0703131v1#page=3) needs a vacuum asymptotically de Sitter spacetime and endpoints on both infinities and gives an **open subset**. [44, Thms 1–2](https://arxiv.org/pdf/2106.09037v1#page=6) uses zero null curvature of the background and bounded rescaling, not residual NEC.
- [45, after (4)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) flips curvature and potential; [46, (24)–(25)](https://arxiv.org/pdf/0809.0005v2#page=17) adds matching and width-dependent radiation. [47, (16)](https://arxiv.org/pdf/1211.4628v1#page=5) matches the planar reduction only with box freedom eliminated; no accusation about (15).
- [53, (21)–(24), Thm 3.1](https://arxiv.org/pdf/2007.14311v2#page=5) gives frequencies $j+1$ for $m^2a^2+6\xi=1$. [54, (67),(69a),(79), Prop. 3.1 (92)–(97),(119)–(121)](https://arxiv.org/pdf/2612.37425v1#page=19) assumes a closed $C^4$ scale and sufficiently regular homogeneous isotropic state, $I=-H^{(1)}$ and the same third tensor. It explicitly selects the zero integration constant for the reference modes. [55, (4.15)](https://arxiv.org/pdf/2612.15761v1#page=12) leaves a free constant, not the same unreduced solution. [56, (20)–(23), Thm 1(i–iii)](https://arxiv.org/pdf/2112.15050v2#page=9) at conformal massless coupling has $k_2=0,k_1\ne0$ for nondegeneracy and $(\alpha,\beta)=(k_1/k_4,k_3/(2k_4))$. This is interval propagation, not an end theorem. Its p. 10 switch mentions $t_f$ amid $t_i$ conditions. [57, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6) distinguishes conformal weights one and three for fields and tests. It does not normalize stress.

**Unchecked:** direct full-text retrieval for [8,14,17,18] returned 401 at APS, [13] a publisher landing response, [20] 403. Journal [28], original [16] and passages/editions not identified above remain unchecked. No abstract, previous assessment or inconsistency in a scan establishes precedence or the authors' intent.

## 5. Independent reproducible calculation

**Command:** `python3 -I -` with the Python block below on standard input (normal assertions, Python 3.12, standard library). I executed the independent calculation in the isolated Python evaluator, as a single program including the final exclusions. No supplied program, external package or input file. Exact integer/rational signs; printed floating minima are diagnostics, not outward rounding. The historical coefficients per species use elementary floating functions.

**Assumptions and method.** Use unit end rate, full round slice, no radiation until the matched transfer, the exact shape coefficients (37) or the ten endpoints in Table 5. Normalize the finite $q$ by $K$ so the same formulas apply. For $s_x=1-x$, $J_q=q-2s_xq'$ one gets $H=\tanh(t)J_q/q$ and $q^2Y=s_x(qJ_q+2xL_1J_q-q^4)$ with $L_n p=qp'-nq'p$. The program's `U,V,W` on (37) are the journal's **scaled $Y$** numerator and its successive transformed polynomials, not spacetime $U$; `T` is $q^2(2X+Y)$, `D` is $L_2 T$, `F` is $q^2 F$, `E` is $q^4\Pi$, `N` is $q^4N/[A^2(1-x)]$ (omit $A^2$ for finite rows). The powers of $A$ cancel exactly before any limiting face. Independently of the journal's endpoint formula I shift each power by the left endpoint, expand by binomials and convert its powers via $\binom{i}{k}/\binom{n}{k}$, clearing a common denominator. `test` requires all controls strictly positive. The degree-nine limiting lower gap uses adaptive bisection. For the full tolerance lower comparison the skipped parameter face is replaced by its exact nonnegative limiting **function**, not by discarding a region; $(1-x)q^8$ has nonnegative controls by products, and every positive parameter gives positive weight to another coefficient.

**Separate, not v11: A03i.7–8 / R23v11E1–2 pass**, for exactly the frozen 4802 bytes. The signed even jets have unique absolute maxima centrally after dividing the vanishing gaps by $x$. The ratio derivative test is $h d_A-d h_A>0$, so the second rate decreases from excluded $13546/2195$ to $5.8698401483\ldots$. The second jet changes sign once up to .4; the signed first derivative starts at zero, increases, then decreases, and the remaining absolute tail is below 2 while the value at .14 exceeds 2. Thus the unique root in [.13,.16] gives the absolute peak up to reflection. At that root the sign of the squared peak derivative in $A$ is that of `G`, since `V` is positive there. Along the root, $dG/dA=(G_xW_A-G_AW_x)/(-W_x)>0$. The exact face tests bracket its unique zero at $.0019178826<A<.0019178827$, not the degenerate endpoint. The three integers displayed are lower faces in units $10^{-7}$, with upper faces one unit higher: limiting value, interior minimum, maximum at $37/2000$. At **exactly** zero, $Y=0$ and the manuscript defines rates zero. These are global norms on this family only.

**In v11:** I get the claimed strict amplitude tests, denominator positivity, $D_1$ upper gap above .0098, $D_2$ thresholds, $.164904282<c_{\rm lim}<.164904283$ and strict scaled inequalities through .6. For the finite rows the first three have $D_1\in(1.29,1.40],D_2\in(3.86,4.28],A_{\rm amp}\in(1.8,2.1]$ and floor at least .0065; last two $(1.24,1.33],(3.76,4.15],(2,2.3]$ and at least .01. I checked lower floors, not sharp minima. I obtain all ten relative ppm floors. For row 760 the two necessary bounds on the interpolation weight cross at 162247 (infeasible), while .7381 passes globally at 162248. The other rows’ exclusions were tested at zero except 821 at 83/1024. The two face intervals printed are necessary, not the exact feasible intervals. The earlier scalar derivative test uses $r_{16}$ as the univariate coordinate; the final plus control at the turn alone vanishes.

~~~python
from math import comb,lcm,gcd,sqrt,atan,atanh,exp
from fractions import Fraction as R
from functools import cache
class P:
 def __init__(s,v,d=1):
  if isinstance(v,dict): s.c={k:w for k,w in v.items() if w}; s.d=d
  else: s.c={(0,0):R(v).numerator} if v else {}; s.d=R(v).denominator
 def __add__(s,o):
  t=pol(o); m=lcm(s.d,t.d)
  return P({k:s.c.get(k,0)*(m//s.d)+t.c.get(k,0)*(m//t.d) for k in s.c.keys()|t.c.keys()},m)
 __radd__=__add__
 def __neg__(s):return s*(-1)
 def __sub__(s,t):return s+-t
 def __rsub__(s,t):return t+-s
 def __mul__(s,o):
  t=pol(o); u={}
  for (i,j),a in s.c.items():
   for (k,l),b in t.c.items():u[i+k,j+l]=u.get((i+k,j+l),0)+a*b
  return P(u,s.d*t.d)
 __rmul__=__mul__
 def __pow__(s,n):return P(1) if n==0 else s*(s**(n-1))
 def drop(s,i=0,j=0):
  assert all(a>=i and b>=j for a,b in s.c)
  return P({(a-i,b-j):v for (a,b),v in s.c.items()},s.d)
 def der(s,k=1):return P({ij:v*ij[k] for ij,v in s.c.items()},s.d).drop(1-k,k)
 def zero(s,k=1):return P({ij:v for ij,v in s.c.items() if ij[k]==0},s.d)
 def deg(s):return tuple(map(max,zip(*s.c)))
def pol(o):return o if isinstance(o,P) else P(o)
@cache
def mat(n,l,r):
 z=lcm(l.denominator,r.denominator); a,b=int(z*l),int(z*r)-int(z*l); m=lcm(*(comb(n,i) for i in range(n+1)))
 return z**n*m,[[sum(comb(j,k)*a**(j-k)*b**k*comb(i,k)*(m//comb(n,k)) for k in range(min(i,j)+1))*z**(n-j) for j in range(n+1)] for i in range(n+1)]
end=R(37,2000); full=(0,end)
def ctrl(f,xx=(0,1),aa=full):
 n,m=f.deg();d,p=mat(n,*aa);e,q=mat(m,*xx)
 t=[[sum(p[i][k]*f.c.get((k,j),0) for k in range(n+1)) for j in range(m+1)] for i in range(n+1)]
 return [[sum(v*w for v,w in zip(a,b)) for b in q] for a in t],f.d*d*e
def lo(*args,skip=0):
 c,d=ctrl(*args);return R(min(map(min,c[skip:])),d)
def test(f,*args,skip=0):
 v=lo(f,*args,skip=skip);assert v>0,(f.deg(),float(v));return v
def pt(x):return (x,x)
def cells(n,z=1):return [(z*R(i,n),z*R(i+1,n)) for i in range(n)]
def out(*u):print(*(round(float(v),10) for v in u))
A=P({(1,0):1});x=P({(0,1):1});s=1-x
def series(a):return sum(v*x**i for i,v in enumerate(a))
q=1+A*series([-7400,16180,-2174,-1880,389])*R(1,2000)+A**2*series([-415,668,5020,-2246,-4027])*R(1,100)
b=(1+R(11,5)*A-R(57,4)*A**2)*R(1,2);j=q-2*s*q.der()
def L(f,n):return q*f.der()-n*q.der()*f
Y=(q*j+2*x*L(j,1)-q**4).drop(1);U=s*Y;V=L(U,2);W=2*s*((1-3*x)*q*V+2*x*s*L(V,3))
a=q.zero();v=-U.zero();w=W.zero();m=v**2;p=b*a**4;B=4*x*s**2*V**2*p;C=q**6*m
h=b*w;d=v*a**2
out(*(test(z) for z in [q,v*q**2-U*a**2,(v*q**2+U*a**2).drop(0,1),w*q**4+W*a**4,(w*q**4-W*a**4).drop(0,1),h*d.der(0)-d*h.der(0)]))
span=(R(13,100),R(16,100));edge=R(2,5)
out(test(W,(0,span[0])),test(-W,(span[1],edge)),test(-W.der(),span),test(V,span),test(4*C-B,(edge,1)),test(B-4*C,pt(R(14,100))))
G=(p.der(0)*m-p*m.der(0))*V*q+2*p*m*(q*V.der(0)-3*q.der(0)*V)
J=G.der()*W.der(0)-G.der(0)*W.der();print(J.deg());out(test(J,span))
box=(R(19178826,10**10),R(19178827,10**10))
def root(I,l,r):
 xx=(R(l,10**11),R(r,10**11));test(W,pt(xx[0]),I);test(-W,pt(xx[1]),I);return xx
for I,l,r,y in [(pt(0),13462752395,13462752396,21358119),(box,13657569871,13657569885,21354745),(pt(end),15136032627,15136032628,21558492)]:
 xx=root(I,l,r);test(B-R(y,10**7)**2*C,xx,I);test(R(y+1,10**7)**2*C-B,xx,I);print(y)
for I,k,t in [(pt(box[0]),13657569874,-1),(pt(box[1]),13657569884,1)]:out(test(t*G,root(I,k,k+1),I))
for t in (0,end):out(test(h,(0,1),pt(t))/test(d,(0,1),pt(t)))
X=x*j**2+s*q**4;T=2*X+A*U;D=L(T,2);F=q**2+2*A*T-2*b*X
N=(-2*Y*F-4*((q*(1-3*x)-x*j)*D+2*x*s*L(D,3))).drop(1)
E=3*(X*q**2-b*X**2-A*(A*U*T-4*x*s*j*D))
for z in [F.drop(1),E,E-s*A**2*N]:test(z)
for z in [3*b*(X+A*U),b*(3*X+A*U),6*A*T]:
 for sign in [1,-1]:
  for I in cells(16):test(R(1601,1000)*q**2+sign*z,I)
test(3*b*(X+A*U)-R(16007,10000)*q**2,pt(R(67,100)),pt(end))
test(h-R(58698,10000)*d);test(R(61713,10000)*d-h)
def gap(y):return R(y)**2*C-B
test(-gap('2.135'),pt(R(137,1000)));out(min(test(gap('2.156'),I) for I in cells(32)))
def rad(y):return 3*N-4*R(y)*s*q**8
f=rad('.164904282').zero(0)
def certify(l,r,n):
 if lo(f,(l,r))>0:return 1
 assert n>0
 u=(l+r)/2;return certify(l,u,n-1)+certify(u,r,n-1)
print(N.deg(),f.deg(),certify(R(0),R(1),18));test(-rad('.164904283').zero(0),pt(R(1618989,12500000)))
out(min(test(rad('.165'),I,H,skip=int(not H[0])) for I in cells(16) for H in cells(4,end)),min(test(-rad('.6'),pt(R(t,1000)),I) for t,I in zip([160,160,400,435],cells(4,end))))
T=2-x**2;Z=2+x**2;Q=4+x**4;L0=(5-6*x)*Q*T*Z+8*x**4*s*T*Z+6*x**2*s*Q*Z-12*x**2*s*Q*T
f=144*x**5*s*Q**2;g=T**3*Z**6;test(f-R('.481310')**2*g,pt(R(86249,100000)))
out(min(test(R('.481311')**2*g-f,I) for I in cells(256)))
for sign in (-1,1):
 z=20*T**2*Z**5+sign*324*x**3*L0;c,e=ctrl(z);print(z.deg(),[k for k,u in enumerate(c[0]) if u<=0]);assert min(c[0])>=0
for u,g in [(1,-6),(R(11,2),R(-51,2))]:
 t=sqrt(-g/(3*u));z=sqrt(-g/3-u);a1=sqrt(t-1);a2=sqrt(t+1)
 out(z**3/(2*(z*z+2*u)),sqrt(u)*t*exp(atanh(1/a2)/a2-atan(1/a1)/a1)/2)
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813,4799,5092,0),
 (760,[-558,223,-195,109,-57],14,20,2229,1517,8527,7070,117),
 (821,[-388,101,-88,38,-24],20,28,1759,1238,8111,5996,83),
 (616,[-1080,868,-980,1035,-1008,669,-235],7,R(17,2),3282,2609,3653,3627,0),
 (615,[-1069,817,-890,898,-850,550,-194],R(17,2),10,2674,2212,5570,6018,0)]
for i,(K,Q0,r0,r1,u0,u1,c0,c1,t0) in enumerate(rows):
 q=series([1000]+Q0)*R(1,K);j=q-2*s*q.der()
 Y=j*q+2*x*L(j,1)-q**4; U=s*Y; V=L(U,2);W=2*s*((1-3*x)*q*V+2*x*s*L(V,3))
 X=x*j**2+s*q**4;T=2*X+U;D=L(T,2)
 height=sum(R(a*comb(2*l,l),4**l*K) for l,a in enumerate([1000]+Q0));assert height<1
 v=test(U.zero())/test(q.zero())**2
 m1,m2,d1,d2,amin,amax,fl=map(R,['1.29','3.86','1.4','4.28','1.8','2.1','.0065'] if i<3 else ['1.24','3.76','1.33','4.15','2','2.3','.01'])
 margins=[]
 for r,y,c,t in [(r0,u0,c0,t0),(r1,u1,c1,0)]:
  ab=R(y,100000);b=ab*r; F=q**2+2*ab*T-2*b*X
  N=-2*Y*F-4*ab*((q*(1-3*x)-x*j)*D+2*x*s*L(D,3))
  E=3*(X*q**2-b*X**2-ab*(U*T-4*x*s*j*D))
  zz=[q,F-fl*q**2,E-R(19,10)*q**4,2*E-s*N-3*q**4,E-s*N,v*q**2+U,(v*q**2-U).drop(0,1),d1*d1*v*v*q**6-4*b*x*s**2*V**2]
  for G0 in [3*b*(X+U),b*(3*X+U),6*ab*T]:zz.extend([amax*q**2+G0,amax*q**2-G0])
  for sign in [-1,1]:zz.append(d2*v*q**4+sign*b*W)
  for z in zz:
   for I in cells(8):test(z,I)
  test(3*b*(X+U)-amin*q**2,pt(0));test(-m2*v*q**4-b*W,pt(0));test(4*b*x*s**2*V**2-m1**2*v**2*q**6,pt(R(13,50)**2))
  z=3*N*R(1,b);base=4*s*q**8; margins.append(z)
  for I in cells(128): test(10**6*z-c*base,I)
  test((c+1)*base-10**6*z,pt(R(t,1024)))
 print(K,height,c0,c1)
 if K==760:
  a0,a1=margins;z=a0+(a1-a0)*R(7381,10000)
  for I in cells(128):test(10**6*z-8875*base,I)
  for n0 in [162247,162248]:
   l0,l1=(lo(n0*z-1440*base,pt(R(2113,20000))) for z in margins)
   r0,r1=(lo(n0*z-1440*base,pt(0)) for z in margins)
   assert l0<0<l1 and r1<0<r0
   out(-l0/(l1-l0),r0/(r0-r1))
  z=a0+(a1-a0)*R(7381,10000)
  for I in cells(1024):test(162248*z-1440*base,I)
 if K!=760:
  out(K,*(test(1440*base-162247*z,pt(R(t0,1024))) for z in margins))
~~~

**Observed output:**

~~~text
0.9301296625 2.2598170066 8.78 13.6608379188 101.8492419624 699.1508052816
3.0880841845 4.8499408154 556.5553720906 39.003270656 245.9456569327 37.4113354593
(44, 49)
11649920.312003056
21358119
21354745
21558492
1.31939e-05
1.18612e-05
6.1712984055
5.8698401483
0.0098737379
(16, 33) (0, 9) 21
0.0194999373 0.1213107845
6.83221e-05
(0, 14) []
(0, 14) [14]
0.1666666667 0.2449241073
0.1855768722 0.2615822939
680 174023/174080 4799 5092
680.0 57854.577901839 53694.4047565408
760 194423/194560 8527 7070
0.738176279 0.7381354808
0.7380360259 0.7381434185
821 52535/52544 8111 5996
821.0 1717.8132234578 2622.4748490162
616 1261335/1261568 3653 3627
616.0 163462.3081639832 164273.4764050516
615 628277/629760 5570 6018
615.0 104791.8846870725 90614.6598870048
~~~

## 6. Public evidence and its limits

I inspected static files only, not a proof run. I compared the [first archive](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) at the **receipt** level to the [later archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). The former lacks mirror, bag and corner certificate and lacks second modes for wide2, m2gh-wedge, corner-nec-gh and m2gh-dswave. I retrieved the later named files under `research/proofs/` on the public raw host, checked all 186 file hashes against the exported lists, including the extra statement and solution files, and found both exact source digests for each of 22 projects in v11. I count 43 accepted records plus the two extra ones, exit zero and digest matches. In increasing run-number order:

`57 58 60 67 71 79 82 85 90 91 92 93 98 110 112 120 121 123 128 139 140 141 142 146 148 150 152 155 160 161 164 166 167 170 171 176 184 185 186 188 190 352 355 374 376`.

The target comparison is Challenge versus Main, implicit variables off, nanoda enabled, axiom list `propext`, `Quot.sound`, `Classical.choice`; Lean v4.35.0. Resolved manifest, not instructions to use floating branches:

- `mathlib` (`v4.35.0`) → `56a005855ea17e0b0958f73ec801ae140b0a1679`
- `plausible` (`main`) → `dfa4f38190d07c37e315953e08b90fe2d95b3c24`
- `LeanSearchClient` (`main`) → `d6b4c7be5be75ec4917c873ac50c756dc1436372`
- `importGraph` (`main`) → `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`
- `proofwidgets` (`main`) → `df72b022e558978a1c50264cfc4d7fec86fa8e04`
- `aesop` (`master`) → `4a174c490d8707121c4a9290800489f105d85e07`
- `Qq` (`master`) → `dce0ad79c486cb1fb504af04f953c3466b0c6db8`
- `batteries` (`main`) → `66e469188fe07963e5cf666c7d4433f45b8131c5`
- `Cli` (`v4.35.0`) → `c24fe6078c630e89b489bffe59b3e20ac30d12c8`

Selected source-to-prose checks, names below omit `anec-`:

- `m2gh-open/Challenge.lean` 50–64,108–127,182–191,209–237,245–265: sign, initial velocity and geodesic predicates, exclusion of timelike connection, integrability premise before conclusion, conformal pullback and conserved difference, Cauchy-time condition. `m2-globally-hyperbolic` 296–306 separates liminf and ordinary integrals. `wedge-bag` 270–272 adds all null initial data; this is neither the ordinary marked line nor timelike completeness. `corner-cert` 31–57 is scalar inequalities and an integral, not a GH product spacetime.
- `m2-iff` 253–257: do not close the W gap with the N statement. `effective-coupling` 239–246,281–297 including clause 8; `small-curvature` 229–240: distinguish the strict coupling from the non-strict size cut. `frw-rigidity-kernels` 38–61 and `src/Main.lean` 578–608: one-variable inputs, not a coordinate-to-kernel derivation. `m2-gh-6` 57–72, `m2-gh-7` 83–94, `effective-coupling-wide2` 274–281 and `m2gh-u3-all` 269–282: use the stated chart and predicates; no bridge to the full sphere, derivative norms or source reconstruction. Presence of a declaration is not validation of its body.

Chronology of manuscript digests in the evidence, abbreviated: `81a63e38 → 57a6261f → 3ad5d4b8 → 26bc6e2c → eef5da26 → 9ae404ab → e394562d → dc0da7d8 → 68c3dd8a → a7f81d16 → a0e8b8fa`. Public backfills are not this sequence's original build history. Missing searches, intermediate private revisions, failures, full logs, comparator executable provenance and independent clean-room replay are **internal-only or unavailable, not replayable from these receipts alone**. I make no proof-validity claim.

**Exact companion bytes compared.** I fetched the pinned comparison files and obtained these SHA-256 values. The ninth is a historical comparison, not a replacement for the inputs.

- [flat-frw-rigidity.md · `433293c83b710065463c944826c033557bd17207`](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md) `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485`
- [frw-classification.md · `a92111a0293a438dea45d361703a4c61009ac41f`](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md) `e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4`
- [closed-frw-rigidity.md · `cfa9410dc331dbd644a5ddff22689f9afc6d7258`](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md) `2a686e0c53abd4844a1f0ce23f98cbd9790bb5727d969aeead8ea2e49d36a706`
- [positive-coupling.md · `a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a`](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md) `be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a`
- [open-vacuum-bounce.md · `2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f`](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md) `f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d`
- [cauchy-chart-counterexamples.md · `3c3deef7981b581de902275892141ca74cc53daf`](https://github.com/benbromhead/alcubierre_metric/blob/3c3deef7981b581de902275892141ca74cc53daf/research/papers/cauchy-chart-counterexamples.md) `20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403`
- [null-complete-bag.md · `be06095d23c8bfec05959a7313850070e9fd49d7`](https://github.com/benbromhead/alcubierre_metric/blob/be06095d23c8bfec05959a7313850070e9fd49d7/research/papers/null-complete-bag.md) `44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5`
- [non-frw-anec-counterexamples.md · `cbb01ab84e8e33f82abcd5a20a2c6afbed65b414`](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a`
- [frw-classification.md · `8d01b5e1e2809037f814f32c28c4a936a0f4581f`](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md) `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`

**Later evidence.** R19 v11 (Jan 2 04:00, L153,170) keeps conditional I versus global II. R14 v11 (08:00 L209,243) reports 837/404 with a different correction, not the draft's 123/61 or an asserted optimum. R12 v11 (Jan 1 22:00 L56–78,166 and 23:00 comparison) distinguishes fixed from varying field repair. The earlier necessary .08347115, .01998343 and .19868788 probes do not replace the v11 inequalities or prove feasibility. R13 v11 (Jan 2 11:00 L163–205,247–end) separates the positive added constant, radiation and both sign questions in [16]. I did not transplant its hypothesis to §5.3. The 12:00 prefix only is adjudicated in §5 above.

## 7. Individual inherited dispositions

Crosswalk to [the predecessor closeout](../../logs/20270101T210003Z.md#L325-L409), [six-draft review](../../logs/002-six-draft-review.md) and [request inventory](../../logs/003-review-requests.md). Each ID on a line receives that stated disposition **for use in this paper only**, not automatic closure of a companion or authentication of another review. Current items L336–342 are addressed at the top. No R12b.1 is inferred. R17a (plane kernel provenance) and R17b (optional splitting) are companion-only; R18a (all-scale title) and R18b (equality) concern an archived Euclidean helper. Neither is used for a new rigidity inference here.

- **R23v9M1, R23v9P1.** Retain revised norm and notation; logistic maximum 3/8 is not its comparison envelope.
- **R23v9M2.** Retain both threshold restrictions; no assumption that every trapped start crosses or every cut preserves achronality.
- **R23v9P2.** Limited comparison passes for the lower correction and printed cosine only (§4).
- **R23v9E1.** Retain the separate bracket dimensions; complete independent simplex re-enumeration remains open.
- **R23v9M3.** Middle-band determinant and signed blocks acceptable at stated scope, not a global replay.
- **R23v9M4, R23v9P3.** Hold evidence and human assessment (§6).
- **R23v8M1, R23v8P1, R23v8P4.** Axis correction passes; net 0,80 is not a ratio.
- **R23v8M2, R23v8E1.** First-visit restriction retained at small load only.
- **R23v8M3.** Mixed operator uniqueness retained; not a covector identification.
- **R23v8P2.** Partial only: §§1,4. Missing editions remain unchecked.
- **R23v8E2, R23v8E3, R23v8E4, R23v8E5, R23v8E6, R23v8E7, R23v8E8, R23v8E9.** Exact comparison hashes pass (§6); no transfer of later conclusions.
- **R23v8M4.** Partial: independent warped and link reductions plus continuous rates, not every global inequality.
- **R23v8M5, R23v8P3.** Hold for historical dependencies, independent replay and human review.
- **R23a, R7, S10a, S10.2, R23v7E10.** Pass as a quantifier map. The unrestricted residual NEC dichotomy is not positive-coupling rigidity; the separate W gap needs the other constructions.
- **R23v2M1, R23v2M2, R23v3E14, R23v2M5, R23v2M6, R23v2M7.** Retain W2 below seam, W3 both negative, A1 negative Euler axis, A2 seam. Curved and flat strict choices need separate sign flips.
- **R23b, R6, S01b, S01.3, S01.4, S03d, S03.5, S03.6, R23v2M3, R23v2M4, R23v4M5.** Pass at block level (§2); derivative algebra from the metric is reproducible and no field realization is assumed.
- **R10b, R10c, R23v3E6, R23v3E6a, R23v6E3, R23v6M3.** Retain static pressure test and signed fiber invariant. Tangential energy is not normal pressure.
- **R23v6M4, R23v6M4a.** Unrestricted permits symmetric examples; the quadratic tensors are distinct from field existence.
- **R19a, R19a.1, R19b, R14c, R19c, R19d, R16b, R16c, R16d, R23v7E12.** Retain global flat assumptions, not just a rise. On a positive component use the two endpoint differential inequalities before taking a global conclusion. Missing either end defeats the flat exponential exclusion.
- **R23v6P3, R23v6L1, R23v6E2, R23v6P4a.** Retain reciprocal blow-up for nonzero sign at zero Euler; weighted comparison needs the replacement theorem (§4).
- **R23v3E13, R14a, R14a.1, R14b, S08a, S08.1, S08.4, S08b, S08.2, S08.7, R23v4E7, R23v5M4, R23v5E8, R23v4M3.** Retain compact end trapping and distinction between the power optimum and general bounds. No unrestricted optimum.
- **R23v6M1, R23v2P5e.** Four reversals with variation bound four imply extra maxima and minima; no single-barrier or stability inference.
- **R23v5E10, R23v2P2, R23v3E1, R23v3E11, R23v4E3, R23v6P2, R23v6E10, R23v7E9.** Positive saddle argument passes (§1); dissipation orders visits. A is expanding, not a symmetric bounce.
- **R23v6E1, R23v6E8, R23v6E9, R23v7E13.** Keep separate III cells and first visits. Tight interval arithmetic and all omitted upper envelopes not replayed.
- **R23v4M2, R23v4E1, R23v5E2, R23v4E2, R23v5E3, R23v5M1.** Retain narrow product and specified basis sharpness; hold all transverse widths and global optimization.
- **R23b.1, R16v3P5, R16e, R16f, R23v3E12, R23v3E12.1, R23v4E6, R23v4M1, R23v3E5, S03a, S03.1, S03.2, R23v7E5, R23v7E11.** Retain one-sided endpoint estimates before integration by parts, including both boundary terms. A vanishing scale is not itself proof of a missing affine end. Full round comparison uses the strict interior length criterion.
- **R23c, R2, S10b, S10.6, S01.6, S03c, S03.4, R23v2P5a, R23v2P5b, R23v2P5c, R23v2P5d, R23v7E6.** Pass as a normalization and parameter map only (§3). No fixed-species state inferred.
- **R5, S01d, S01.2, S01.5, S03b, S03.3, R23v2P1, R23v3P1, R23v3P2, R23v4P3, S01a, S01.1, R23v4E5.** Keep tensor columns separate (§2). A time-like density test is not DEC; a single negative null test rules out all four.
- **R23v3E7, R23v3E8, R23v3E9, R23v3E10, R23v4M4, R23v4P2, R23v4E4, R23v5M2, R23v5P1, R23v5E4, R23v5E5.** Retain U1 normal maximum and HW3 transition conventions; exact old threshold isolation not repeated.
- **R23v5P3, R23v6E4, R23v6E6.** U4 central negative multiplier survives the tail limit; W and SEC not rescued by that limit.
- **R23v6M2, R23v5M3, R23v5P4.** Finite lower floors and scaled limit checked (§5); fixed 1/500 cannot persist to infinite ratio (cut near 455.016).
- **R23v2P3, R23v3E2, R23v3E2a, R23v3E2b, R23v3E2c, R23v3E2d, R19v3P4, R23v5E1.** Keep state/tensor split, topology and subtraction assumptions. Radiation is not fixed by the trace.
- **R23v5P2, R23v5E6, R23v6P1.** Fixed Euler replacement by 62 real scalars shifts the lower vector box count by 80, not the field’s state.
- **R23v5E7, R23v6P4.** Waist contact may have odd velocity. Off-center contact, potential and occupation remain separate tests.
- **R23v6E5, R23v6E7.** Keep reduced Casimir comparison separate: free constant and height above π preclude importing a line.
- **R23v5E9.** The power exponents distinguish 9/4 and 2. No general uniqueness.
- **R23v2P4, R23v3E4, R23v3E15, R23v4E8, R23v5E11, R13v3P5, R13v6P4, R23v6E12, A04-P5, S04a, S04.1, S04.4, S04.5, S04b, S04.2, S04c, S04.3, R23v7E15, R13v7M5, R13v7P5, R13v8M3.** Retain open sign, time-symmetry and boundary qualifications. Historical comparisons remain subject to P1; no controlled negative-Euler list.
- **R13a, R13b, R13b.1, R13c, R13d, R13e.** Tuned versus displaced separated. Local jet not supremum; sampled rates remain samples. Optimizer and global hypotheses not interchangeable.
- **R23v4P1, R20, R22, R23v6P5, R23v6E11, R23v7E7, R23v7E8, R23v7E14, R24.** Keep capped, throat and pulse conclusions separate. Remaining DEC transition and specified state unresolved.
- **R3, S10.1, S02.2, S08c, S08.5, S08d, S08.3, R4, R11b, S02a, S02.1, S02.4, R11a, S02b, S02.3, S02.6, S02c, S02.5, S02d, S02.7, R11, R11c.** Retain simultaneous component cuts, both continuation failures and relative derivative exclusion. No conclusion for arbitrary absolute tests or inextendible lenses.
- **R10a, S01c, S01.7, R12a, R12b, R12c, R12d, S03e, S03.7.** Reduced-law analogy only; do not drop the pointwise Hessian. Finite and varying residual bounds pass independently; not field repair.
- **R23d, R23v2M8, R23v4M6, R23v4P4, R23v5P5, S10d, S10.7, S10e, S10.8, S04d, S04.6, S08e, S08.8, R23v7E1.** Notation and abstract scope pass as revised. Distinguish normalized rate, comparator envelope, sharp and merely sufficient bounds.
- **R9, S10c, S10.3, S10.10, S05a, S05.1, S05.6, S05b, S05.2, S05.3, S05.8, S05c, S05.4, S05d, S05.5, S05.7, R15.** Separate P05 stationary radial obstruction. No unconditional sign reversal, automatic circularity or flux result imported. Rodal, Hiscock and Kuo–Ford source requests remain with that paper.
- **R1, R10d, R12e, R16a, R19e, R23v3E3, S10.4, S12b.** Public access passes; full original run sequence and independent replay held.
- **R23v5P6, S11a, S11a.1, S08.6, S10.9, S11b, S11b.1, S11b.2, S11b.2a, S11b.2b, S11b.2c, S11b.2d, S11b.2e, S11b.3, S11b.4.** Limited direct checks only (§4). Missing original sources remain open; [16] issue P1.
- **R8, R19f, S10.5, S12a, S12c.** Mandatory human QFT-on-curved-spacetime assessment still open.
- **R23v7M1.** Use positive component before the first rise. Time reversal alone cannot turn a downcrossing into it.
- **R23v7M2 / A01q.4.** Both flat affine ends retained. No general monotonicity of tangential magnitude.
- **R23v7M3.** Signed reductions and both product tips pass at local scope; broader verification held.
- **R23v7M4.** Lapse explains first-variation agreement only; continue source and human hold.
- **R23v7P1, R23v7E3.** Pinned targets match; no reciprocal endorsement.
- **R23v7P2, R23v7E2, R23v7E4, R12v7E7.** Use opposite-sign brackets on the simplex, not endpoint sampling. Algebra passes; all coefficient inequalities not independently rechecked.
- **R23v7P3.** Conformal slab transport works; germ argument needs the normalized common prescription.
- **R23v7P4.** Hold under P2 despite public access.

### Local evidence lock (SHA-256)

I verified the requested draft and the separate prefix before assessing them. Hashes identify inputs, not a claim to have checked every statement in the intervening logs. Original v10 draft: `a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682`. Historical `research/anec/round2/verify-priorart.md`: `d81f0fd568998b0ebe5f8e3a3ceccc296a19b2e539a864d8ad0f845051a8d7bf`.

- `research/papers/frw-anec-classification.md` `a0e8b8fa513f4c784e312c5665f6bbca1e2aeeb91401131d021443fb34325ade`
- `research/papers/frw-anec-classification.review17.md` `680d3146488f1326a7887c669ff0db0a4b2077ee26f0fa0b6a06e326e7b23db6`
- `research/papers/frw-anec-classification.review18.md` `30187854aa14986261a2a4600fd100b122c6badb6da7d44f6561cf3d2179dd52`
- `logs/002-six-draft-review.md` `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`
- `logs/003-review-requests.md` `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`
- `logs/20270101T210003Z.md` `b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1`
- `logs/20270101T220003Z.md` `96589e6e95c7465cb7e12feb9ff83177b15f7387c2db6a723d2d9aae31db6b30`
- `logs/20270101T230003Z.md` `4a0cd26357e39db0569eee60fff4d509e0a3758b12b9d5a7e09ae79adc6de32c`
- `logs/20270102T000003Z.md` `2a30051046589857f50047c215633e49639340022c93e99a63c1b34ab7a3b6c7`
- `logs/20270102T010003Z.md` `6fd8c18776d24dc079cb50259b8d129e3b5fc54887ea80539ad96738575dbd45`
- `logs/20270102T020003Z.md` `f2c4e771123a3b097bdfcef1a224674303771c6bc048c053f8dca072bd6fdcf8`
- `logs/20270102T030003Z.md` `f8d711507ece2e2af5a25503e6b6f705dedb4ca6b3e97235ccea3c46c8366abf`
- `logs/20270102T040003Z.md` `f36a98913d9da599405822f100fbfab8bc9db40219804aed8bef11c234b72c3d`
- `logs/20270102T050003Z.md` `072cc5424cd7cc5b54a0878bf4ea321cf118ce3cc0b6675e94607b4786ab36b3`
- `logs/20270102T060003Z.md` `7450df7a8c9580a6b42b9043c9a064a821e7dea3acc531e497dc9f5a72d43c1e`
- `logs/20270102T070003Z.md` `01a2eadcbc71af64f37195b57495afb0fc8d6973938c7a4358875c624214a345`
- `logs/20270102T080003Z.md` `b976f37831ba0f4506011212b0ce40112a0df068a3f11ed357d41d24d7a0502c`
- `logs/20270102T090004Z.md` `ef69c190fcbe876fc784f29f190603afd25d67987ce420edd60a47b48c680ba0`
- `logs/20270102T100003Z.md` `23d1053dd5afcd49453d4c75b5a48c7d876efadaadb7c1d6ca5477f7ac593406`
- `logs/20270102T110003Z.md` `f49fbbc6ff425ab276d477aba6d5d7e71dceb5b555533e767b154238e590635d`
- `research/papers/flat-frw-rigidity.md` `19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee`
- `research/papers/frw-classification.md` `007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12`
- `research/papers/positive-coupling.md` `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4`
- `research/papers/open-vacuum-bounce.md` `14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c`
- `logs/20270102T120003Z.md`, **first 4802 bytes only** `2c2575fd9d271aae6349b0441d95dc5a6ef4ea756f6e5378cb96c1f83993c9c8`
