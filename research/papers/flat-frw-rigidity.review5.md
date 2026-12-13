# Flat FRW rigidity v3 — physical-relevance review
<!-- review: physics 6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d -->

**Role and verdict.** Independent agent assessment, not peer review. **Retain the chart theorem; hold submission.** I find no physical counterexample to the stated implication or gap in the new bounded-rate argument. The restriction is on a prescribed exact tensor split in a whole flat chart, not on arbitrary semiclassical solutions. A new non-power bounce below improves the analytical upper bound on the infimum to **less than 2.494** if independently confirmed. This does not invalidate the power-family minimum, improve the sufficient bound, or supply a controlled quantum model. Require an independent correctness pass on these bytes, review of the new calculation, resolution of evidence gaps and human review by a specialist in QFT on curved spacetime.

**Abstract.** Smooth positive $a$ on all cosmic time, full Euclidean slices, both affine ends of one null geodesic **in the chart**, and global NEC of $G-T^Q$ are essential to the stated scope. The recorded alternatives are $c_*\le9/11$ (hence $F\ge2/11$) and $\beta\ge0,F>0$; the hand results include $c_*\le144/73$ and bounded $H$ with $\beta+9\alpha\le0$. The total average then vanishes because the chart is Minkowski. The exponential patch passes the small-and-slow diagnostic but is incomplete. Neither the $8/3$ power example nor my $2.4929<c_*<2.494$ example passes $c_*\le9/11$ and $D_1,D_2\le0.1$. None of these statements selects a quantum state or a perturbatively stable branch.

**Evidence lock.** [Reviewed v3](flat-frw-rigidity.md), full SHA-256 in the marker. I read [reports 1](flat-frw-rigidity.review.md), [2](flat-frw-rigidity.review2.md), [3](flat-frw-rigidity.review3.md) on v1, not on v3. Their SHA-256 prefixes are `9e686da355e1`, `bffb97a5b47c`, `547c6c1af1a1`. [Register](../../DISCOVERIES.md) `38d0588046bb830d5796f736b67af7b1782fe8de7088bae086a97fc76a4a5ce1`: especially 141–190, 525–531, 694–704, 833, 1184–1188, 1202–1341, 1599, 1919–1926, 2084–2103, 2118–2125, 2142–2146, 2288–2314, 2376–2387. Comparisons: [A09b](frw-classification.md) `e26a754d`, [closed](closed-frw-rigidity.md) `6d64882e`, [A02](small-curvature.md) `26d03a1e`, [Track A](frw-anec-classification.md) `81a63e38`. These are separate revisions, not proof of changes in this one. Earlier adverse verdicts are not erased.

| Symbol | Meaning in this report |
|---|---|
| $t,a,H,R,A,B$ | Cosmic time, scale factor, expansion rate, scalar curvature, mixed time and spatial Ricci eigenvalues |
| $G,T^Q,D$ | Einstein source, prescribed local stress (1), residual $G-T^Q$ |
| $\rho,p,N$ | Residual density, pressure, sum |
| $\alpha,\beta,f,F,c_*$ | Coefficients of (1), $1-\alpha R/3$, null Ricci coefficient, joint amplitude of §4 |
| $\ell,\theta,\sigma,m,Z$ | Normalized affine parameter and the quantities of (7)–(9); dots use $t$ |
| $b_9,J,\Omega,\Psi$ | $\beta+9\alpha$, numerator, weighted quantity of (13), primitive of (12) |
| $h,\tau,L,E,D_j$ | Positive inverse time, $ht$, $\alpha h^2$, $\beta h^2$, comoving variation ratios on the $\alpha$ length |
| $y,x,P,g,w,r$ | Dimensionless rate $H/h$, $y^2$, polynomial, flow speed, $N/(2h^2g)$, $\rho/h^2$ in §1 below |
| $\nu,u,\delta$ | Power, $\tanh\tau$, excess of $E$ over $9/8$ for the optimizing power |
| $X,Y,\eta,\chi_c$ | Closed $H^2+1/a^2$, $\dot H-1/a^2$, conformal time and $\beta/\lvert\alpha\rvert$ |

## 1. New items and their effect on the physics

**R14v3P1 — improve the upper bound, analytical candidate for independent check.** The abstract's bracket is true as an enclosure. It need not end at $8/3$. Keeping *the same norm*, set

$$
 L=33/160,\quad E=297/640=9L/4,\qquad
 1000 P(x)=1790+146x+103x^2+63x^3+66x^4+75x^5.
$$
$$
 y(0)=0,\qquad dy/d\tau=g(y^2)=(1-y^2)P(y^2),\qquad
 a(0)=1,\quad d\log a/d\tau=y .
$$

Separation gives an odd smooth solution traversing $-1<y<1$ on the full axis: the two simple zeros of the speed have infinite travel times. The scale factor is even, $a\ge1$, growing like a positive multiple of $e^{|\tau|}$ at each end. This is not a cosh power: its speed divided by $1-y^2$ is nonconstant with the asymptotic rate fixed. Substitution in (6) yields

$$
\begin{aligned}
 w&=-1+2Ex+L[6g+6xg_x+2gg_x+4x(g_x^2+gg_{xx})],\\
 r&=3[x-Ex^2+L(g^2-6xg-4xgg_x)].
\end{aligned}
$$

The rational check in §6 gives **on $[0,1]$**, not a mesh estimate,

$$
 w>10^{-3},\quad r>3/2,\quad 2r>2gw,\quad g_x<0,
\quad \max\{6L(g+2x),3E(g+x),E(g+3x)\}<1247/500 .
$$

All three products are nonnegative. At $x=7/8$ the first is $83649159/33554432>2.4929$; this is a lower test, not a maximizer claim. The bound extends strictly to the supremum by compactness. Also $F-(1-4L-2E)=2(1-x)[E+L(2-P)]>0$ in the interior, so $\inf F=-241/320$ at the limit. The total integral is $-2h\int_{-1}^1dy/a$, finite and strictly negative. The causal and extension arguments of §3 below apply. Thus the result would narrow the infimum to $[144/73,1247/500)$, **not** determine it. It is not a new comparator result. No priority claim.

The residual is stronger than NEC: DEC holds and SEC fails in either tail since $N\to0$, $r\to1029/640$. It has a global canonical scalar realization in absorbed units. Take $y=\sin z$, $d\phi/dz=\sqrt{2w/P}$ and $V_\phi=h^2(r-gw)$, evaluating at $x=\sin^2z$. These formulas extend smoothly for all $z$ with $d\phi/dz$ bounded away from zero, so define a single smooth potential on the real field axis. On the physical interval $|z|<\pi/2$ they give $\dot\phi^2=N$; conservation gives the scalar equation. This constructs a source for **$D$ only**, not $T^Q$. Likewise it is no weak-curvature or slow-variation example: $0.341<D_1^2<4L$ and $1.2138885\le D_2<8L$. Here $\|\dot H\|_\infty=h^2P(0)$; test $x=1/4,0$ for the respective lower bounds. The $\beta$ ratios are larger by $3/2,9/4$ respectively.

**R14v3P2 — make split sensitivity explicit before physical use.** §5 correctly notes trace ambiguity. Write the independent homogeneous isotropic trace-free term with absorbed density $C_r/a^4$, pressure one third as large. Moving this to the model at fixed metric changes the residual null sum by $-4C_r/(3a^4)$. *Any* $C_r>0$ breaks the exponential and both displayed vacuum powers. The radiation power tolerates $0\le C_r\le3h^2/2$, the upper endpoint giving zero residual. Even the strict NEC in P1 has no positive radiation margin: $1-x$ decays as a positive multiple of $e^{-2P(1)|\tau|}$ with $2P(1)=4.486>4$, so $N a^4\to0$. This follows by linearizing the separated integral at each simple zero (the remainder after removing the pole is bounded). This is a change of model, not a refutation of (1), and no arbitrary sign of $C_r$ has been realized as a state. An extension preserving the local tensors need not preserve an independently specified state.

**R14v3P3 — reconcile conventions in the linked synthesis.** Keep v3 (16), not [A09b §5.3](frw-classification.md#53-scheme-before-scale)'s half-sized shift for a *full* source coefficient. Also give at least one unshifted spectrum when discussing tuned scalar-only scales. The $9/4$ ratio in both P1 and the $8/3$ example is not intrinsically tuned: it is realized at trace level by one vector plus 82 or 28 real scalars depending on prescription (§3). No blanket exclusion on field-content grounds. This is a transfer issue for the synthesis, not a factor error in this draft.

## 2. Attempts to break the argument

**Reduction and application.** Raising the time index gives $A=3(\dot H+H^2)$; $B=\dot H+3H^2$. The repeated Ricci eigenvalue is $2\mu+R/6$, not the Schouten coefficient $\mu=H^2/2$. Equation (1) gives $H^{(3)}_{tt}=-3H^4$ and null projection $-2H^2R_{kk}$; the $D$ Hessian term is $+\alpha\nabla^2R(k,k)/3$. Therefore $N/a^2=FR_{kk}-f''$, not $FR_{kk}-F''$. I obtain $\rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H)$ and $\dot\rho=-3HN$, including at turns. The [metric script](flat-frw-rigidity.review2.md#5-attached-independent-calculation) constructs the diagonal metric, connection, contracted curvature and Hessian and compares every entry; it is available, not a claim that I ran earlier code. The single affine clock is onto by $a\,dt/ds=\text{constant}\ne0$. On that clock (9) has the positive mixed term $+m\sigma\theta$ in $Z'$. The estimates at $9/11$ include equality; (10) needs no uniform positive floor. Reciprocal comparison on the sign-protected half-line forces $Z=0$ and then $H=0$. The ANEC application is exact but entirely static, not a sign estimate for an arbitrary $T^Q$ or an argument that a total derivative can be integrated away without end data.

**§4.1, including the new step.** I find the argument sound under global residual NEC and both affine ends. In particular:

1. $\dot\Psi=N-6\alpha\dot H^2$. When $\alpha\le0$ bounded $H$ bounds *translated averages* of $\Psi$ by transferring derivatives to the compact bump. Monotonicity sandwiches point values, not vice versa. For $\alpha<0$, the positive $6|\alpha|\dot H^2$ term gives finite integral; Cauchy–Schwarz controls every unit oscillation at either end. Thus all tail cluster values have the same polynomial image, and compact connected cluster sets in a finite level set are singletons. For $\alpha=0$ the polynomial is already $\Psi$. This argument obtains limits **before** using $\beta H^2\le3/2$; the latter is used only to order their images against monotonicity. At equality the zero set is still discrete.
2. Differentiating $J$ and subtracting $3HJ$ reproduces $-N-6H^2+4b_9 H^4$. The $-12\alpha H\dot H$ in $J$ is needed. If $b_9\le0$, $\Omega$ is nonincreasing; its companion in A09b need not be. Bounded $H$ controls the ratio $a(s)^3/a(t)^3$ from both sides within a unit interval. For $J(t)>0$ the preceding average is at least $e^{-3\|H\|_\infty}J(t)$, and for $J(t)<0$ the following average is at most that negative number. The averages themselves are bounded by integration by parts. No bound on $a^{-3}$ has been assumed. At nonzero $\alpha$ this bounds the derivative of $\dot H+3H^2$; its unit mean is bounded by $2\|H\|_\infty+3\|H\|_\infty^2$. Lipschitz control then gives both claimed derivative bounds. At $\alpha=0$, $F\ge1$ suffices here.
3. Reflection flips $H,J,\Omega$ and preserves the hypotheses. A nonzero $\Omega$ gives a future tail with $J\le-\epsilon a^3$, so $a$ is bounded above. For $\alpha<0$, a negative limit of $H$ cuts affine length, a positive one violates the upper bound. The limit zero gives $\Psi\le0$. With $L_H=2-4\beta H^2/3\ge1$, integration of $\ddot H/L_H$ gives the bounded boundary term $\dot H/L_H$ and $-(8\beta/3)\int H\dot H^2/L_H^2$; the latter converges absolutely. The $H\dot H/L_H$ term has a bounded primitive. Thus $\log a$ is bounded below, contradicting the vanishing averages of $J$.
4. For $\alpha>0$, at a nonnegative local maximum $J\ge0$, impossible. An eventually nonnegative $H$ bounds $a$ below and forces $(\dot H+3H^2)^{\displaystyle\cdot}$ uniformly positive, also impossible. Intervening zero touches do not evade the maximum test. For the eventual $z_H=-H>0$, completeness gives $\liminf z_H=0$, and a two-sided Taylor bound at late small values gives $\dot z_H\to0$ along that sequence. The bounded second derivative suffices in $\rho$; monotonicity now gives $\rho\le0$ on this tail, **not** by imposing WEC. Rearranging yields $2\alpha z_H(\ddot z_H-3z_H\dot z_H)\ge z_H^2-\beta z_H^4+\alpha\dot z_H^2$. Hence $z_H$ is integrable, $a$ bounded below, and bounded $\dot z_H$ implies $z_H\to0$. Again the averages contradict the negative upper bound. The contradiction leaves $\Omega\equiv0$ and (13) forces $H=0$.

This is not an implication from weighted monotonicity alone. Nor does it assume the different $\int|\dot H|dt/a<\infty$ end control in A09b §3.1, whose integration by parts uses the decay of $H/a$ first. For $\alpha,\beta<0$ neither arbitrary unbounded nonintegrable ends with $F>0$ nor automatic $f>0$ and both tail signs have been proved. A09b I instead uses $\alpha>0$ and signs only where $Y>0$ (flat: $\dot H>0$), on the whole axis; when $\alpha=0$ the inference uses $F>0$ there. Part II uses global $N\ge0$. Confusing these signs would invalidate the comparison.

**Threshold checks (hand only).** The whole-axis comparison bounds $3|\beta|H^2$ and $12|\alpha|H^2$ by $c$ individually: violating either bound gives finite-time blowup by integrating $1/(y^2-b^2)$ toward the offending end. This gives $F\ge1-c$, hence overlap at $9/11$ for $\beta\ge0$, and $|m|\le4c/(9-3c)$ through $9/7$ with $|m|\le1$. For $Z/f$ the determinant is $3-m^2$, giving the strict $9\sqrt3/(4+3\sqrt3)$ test. In (14) the partial cubic contributes $-3M(1-r_m)\zeta$ to the last diagonal entry (here $r_m$ denotes v3's fraction $r$). The separate test's minimum of $s_m+[1+3(4-2\sqrt3)]/s_m$ gives the stated supremum, not endpoint positivity. The stronger joint test uses both whole-axis bounds, hence $\xi\le K$; at $K=1$ use $\zeta+\xi\le1$, **not** $\beta=4\alpha$. For $s_m=2$ the determinant is $3-(r_mM\xi)^2-6M(1-r_m)\zeta$. Concavity on each upper segment gives margins $3/49$ and $11/25$ at the outer ends, and $25K^2\Delta\ge27/64-3/32=21/64$ at the junction since $587+768(K-7/8)\ge395$. This is uniform at $144/73$. At $189/95$ the two determinants in §4.2 have the displayed square identity: the quadratic on the right after factoring 8 has discriminant $400-4(59)(7)=-1252$. For each fixed multiplier strict negativity survives an inward perturbation with $H\ne0$, leaving $\ddot H$ free for the ratio and $\dddot H$ for $N=0$. This obstructs that pointwise argument, not continuation of any particular solution. P1 above lies above this method limit.

## 3. Domain, scales, and matter tests

**Geometry.** On the full conformal slab a maximal null trajectory is a straight unit-speed spatial line. Integrated timelike speed is strictly less than elapsed conformal time even with the absolutely continuous definition, so no pair admits a shortcut. For constant $a$, the powers, and P1, $a$ is bounded below. Conservation of spatial momentum and the affine norm bound all coordinate velocities on finite affine intervals, hence positions and velocities stay in a compact set and the smooth geodesic equation extends. This includes spacelike geodesics. Any proper connected smooth isometric spacetime extension would yield a short missing geodesic segment in a convex normal neighborhood across its boundary. This is not a low-regularity theorem or a consequence of a single complete generator in general.

For $a=e^{ht}$ the affine range starts at $-1/h$ with the stated normalization. In the hyperboloid embedding, $Z_0+Z_4=e^{ht}/h>0$ and $Z_0-Z_4=(|\mathbf Z|^2-h^{-2})/(Z_0+Z_4)$ for the first three spatial coordinates $\mathbf Z$. The omitted null boundary is a cut. Full de Sitter has constant ambient geodesic acceleration coefficient fixed by the norm, hence all geodesics extend, and conformal duration $\pi$ means every finite null arc realizes round distance strictly below the antipodal cut. It is smooth-inextendible by the same local argument, but no longer a global flat chart. The constant-curvature stresses and algebraic criteria persist. For the extension use the closed $Y=0$, not $\dot H$ alone, in the variation diagnostic.

**Energy and scales.** Each string tests global NEC/WEC/DEC/SEC, in order; 1 holds, 0 fails somewhere, ? unknown. For an isotropic stress test the null sum, then nonnegative density in addition, density at least absolute pressure, and the null sum plus nonnegative density-plus-three-pressures, respectively. Bounds use suprema, not samples. For powers $D_1=4\sqrt{|L|}/(3\sqrt3)$ and $D_2=2|L|$ from the extrema of $u(1-u^2)$ and $(1-u^2)(1-3u^2)$. Write $d(L)$ for that pair; on the other length substitute $E$ for $L$. Zero coefficient is not a variation scale for a nonzero profile. The diagnostic presupposes finite nonzero denominator unless the profile vanishes identically; it is not a bound on boosted derivatives or higher-order corrections.

| Profile; $(L,E)$ | $c_*;\inf F$ | $D_1,D_2$ | $G$ | $D$ | $T^Q$ |
|---|---|---|---|---|---|
| Constant, arbitrary | $0;1$ | $0,0$ | 1111 | 1111 | 1111 |
| Exponential and full de Sitter; $(1/20,1/20)$ | $3/5;7/10$ | $0,0$ | 1110 | 1110 | 1110 |
| $\nu=1/2$; $(1,0)$ | $3;0$ | $d(1)$ | 0000 | 1110 | 0000 |
| $\nu=2/3$; $(1/2,9/8)$ | $8/3;-8/9$ | $d(1/2)$ | 0000 | 1110 | 0000 |
| $\nu=1$; $(1/2,1)$ | $6;-3$ | $d(1/2)$ | 0000 | 1111 | 0000 |
| $\nu=1$; $(0,0)$ | $0;1$ | no scale | 0000 | 0000 | 1111 |
| P1 | $(2.4929,2.494);-241/320$ | bounds §1 | 0000 | 1110 | 0000 |
| Residual NEC alone, before imposing rigidity | not prescribed | not prescribed | ???? | 1??? | ???? |

The first two rows pass both numerical tests, only the first in a complete flat chart. All nonzero-coefficient bounces fail both. At zero couplings the premise fails, not just a scale test. For the exponential, $G,D,T^Q$ are $-h^2$ times the metric multiplied by $3,57/20,3/20$ respectively. The first two powers have positive vacuum residual densities $3h^2/4,2h^2/3$ respectively; the third has $\rho=3h^2/(2a^4)$ and $p=\rho/3$. The total integral for $\nu=1$ is $-\pi h$. For general powers (15) gives the minimum from $12\nu^2/(6\nu-2)\ge8/3$ above $1/3$; equality at $1/3$ in the *central NEC* is impossible, and below it $3E\nu>9/2$. The minimizing **coefficients** are not unique: at $\nu=2/3,L=1/2$, every $0\le\delta=E-9/8\le5/24$ has $N/(2\dot H)=8\delta u^2/9$, $\rho/h^2=2/3-16\delta u^4/27$, $c_*=8/3$ and $\inf F=-8/9-8\delta/9$. The same signs and alpha ratios apply; $2\rho>N$ and SEC fails at the center. Do not transfer uniqueness or global optimality from this ansatz.

**Units and scheme.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorb $8\pi G_N$ into physical stresses. Both coefficients have dimensions of length squared. The trace in (1) is $\alpha\Box R-\beta E_4/2$ on conformally flat metrics. From [1,2,12], for real conformal scalars, Majorana fermions (two per Dirac) and vectors,

$$
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0),
\quad \chi=-18\text{ or }+12.
$$

These are the quoted point-splitting/zeta and dimensional prescriptions respectively, not universal assignments to every regularization. Varying a Lorentzian source $+\kappa\int\sqrt{-g_{\rm met}}R^2$ with respect to the inverse metric gives $-\kappa\sqrt{-g_{\rm met}}H^{(1)}$; the source definition multiplies by $-2/\sqrt{-g_{\rm met}}$. Thus $\Delta\alpha=-96\pi G_N\kappa$ or half that for half the action coefficient. A nonempty list has $\beta>0$, excluding the weak-$F$ example and the negative-$\beta$ sector, not all positive-$\beta$ bounces. For negative $\alpha$ without shifts only the $-18$ prescription here can contribute; with $\beta>0$ the bounded-rate half-plane then needs $9(n_s+3n_M-18n_v)+(n_s+11n_M/2+62n_v)\le0$. In particular a pure vector there qualifies, not a pure scalar.

For $n$ scalars alone the exponential, $8/3$ optimizer and radiation power respectively give $h^2\ell_P^2=(18,405,360)\pi/n$, $\sup R\ell_P^2=(216,2160,4320)\pi/n$ and $h^2\Delta\alpha=(0,-5/8,-1/2)$. With no shift, a vector plus $82$ or $28$ scalars gives $\beta/\alpha=9/4$ in the two respective prescriptions; for ratio 2 the counts are $98,38$. For $n$ copies of the $9/4$ mixtures, P1 gives $h^2\ell_P^2=(297/256,297/160)\pi/n$ and $12\le\sup R/h^2<(1247/500)/L$. One copy is not sub-Planckian. Lowering curvature in Planck units by multiplicity leaves the dimensionless products and derivative tests unchanged. Even constant $c_*$ says nothing by itself about a hierarchy of EFT operators. Trace matching is not the construction of a Hadamard state, nor a proof of perturbative validity.

## 4. Scope of the comparisons

**Closed calibration and cuts.** [Closed §§1–3](closed-frw-rigidity.md) uses a strip inside $(-\pi/2,\pi/2)$, $\alpha\le0$, global $N\ge0$, both zero boundary limits and $(2\beta+4\alpha)\Xi<3$ (automatic at $\beta\le-2\alpha$). Its conclusion is a cosine, possibly time cut. The boundary derivative is the sum of $N$, the weighted square and $-4\alpha Y^2$; weak equality requires the extra argument eliminating an interval of constant $\Xi$ with nonzero corrected derivative. A07j has shifted boundary data. Neither test follows from flat affine completeness. With regular ends the arcsine Lipschitz estimate uses $\sup X$, not pointwise $X$; equality at a global turning maximum forces both endpoints to the poles and saturation gives the cosine. Otherwise $Y\to0$ at an escaping maximizing sequence or $Y=0$ at an interior maximum. This explains the later analytical $3\beta\sup X\le c_*$ and, with residual WEC, $\beta\sup X\le1$ for noncosines. The shifted endpoint improvement uses the positive interior $|\alpha|/(2a^2)$ remainder: $\chi_c\le17/6$ for regular WEC or $\chi_c\le51/2$ with $c_*\le9/11$ and regular NEC in the stated positive-ratio setting. These are not new flat clauses or general closed thresholds.

**Five closed witnesses.** I checked the [A09b §§4–5](frw-classification.md#41-two-sets-of-witnesses) polynomial data independently by clearing denominators and testing rational Bernstein coefficients on eighths at both paired coupling endpoints, not a rectangular parameter box. In their variable $\xi$, form $q^2\widehat X,q^2\widehat Y$ as in §5.1. For a numerator $U_n=q^2\widehat U$, put $Z_n=2(qU_n'-2q'U_n)$, $J_n=(1-\xi)Z_n$ with derivatives in $\xi$. The numerator over $q^4$ of $(\partial_{\tau_q}^2\widehat U-(H/\sigma_q)\partial_{\tau_q}\widehat U)/(1-\xi)$ is $qZ_n+2\xi(qJ_n'-3q'J_n)-\xi h_q Z_n$, where $\sigma_q$ is the closed inverse time scale and $h_q=q-2(1-\xi)q'$. This reproduces the residual check without a singular evaluation at 1. I obtain all five passes for $100\le q\le1001$, height $<\pi$, $\widehat N/(1-\xi)\ge10^{-6}$, $2\widehat\rho-\widehat N\ge3$ and the following **bounds**, with the strict sides tested at the points in §5.1:

| $\chi_c$ | $c_*$ | $\inf F$ | $D_1,D_2$ on $Y$ | $G,D,T^Q$ |
|---|---|---|---|---|
| 7–10 | $(2,2.3]$ | $[0.01,0.09)$ | $>0.30,>0.37$ | 0000,1110,0000 |
| 10–28 | $(1.8,2.1]$ | $[0.0065,0.04)$ | $>0.24,>0.15$ | 0000,1110,0000 |

These fail the simultaneous test and a half-unit coupling floor, not mere positivity. SEC fails on approach to a positive-density vacuum. Strict residual NEC allows the scalar reconstruction described in A09b §5.2. A hemisphere geodesic near the equator can leave in finite affine time; the designated line remains achronal on the whole sphere since every finite separation realizes distance below $\pi$. Homogeneity extends all tensor tests spatially. Bounded inverse scale factor and conserved spatial momentum norm give all-geodesic completeness on compact full slices, hence smooth inextendibility. This is analytical, not the chart certificate. The later A03i varying profiles are separate, not checked by these five tests: the reported end value tends to zero as its shape parameter tends to zero, so no fixed floor follows. The attempted A13b closed-state identification needs the actual net, vacuum, generator and stress transformation; do not transfer a state by a local tensor match. The zero-$N$ cosine is especially sensitive to radiation, and shifted signs on a time cut need not persist on continuation.

**Non-FRW.** [A02 §7](small-curvature.md#7-scope-analytical-limits-and-relation-to-other-results) drops spatial homogeneity. It has a proper open image, not a proper map; bounded transverse null-coordinate width cuts other generators. Its complete parallel lines form a two-parameter family, not an open tube. In the natural ambient continuation the transverse polynomial at $C=0$ is proportional to $2A_p^3-12A_p^2+15A_p-6$, negative for $1\le A_p\le2$ (the pulse variable, not Ricci). A tilt $\epsilon\partial_s+(2\epsilon)^{-1}\partial_{u_p}+\partial_x$ is null in those coordinates and its correction is $O(\epsilon^2)$, so residual NEC fails there. This excludes that continuation, not every inextendible witness. On the cut, $G,D,T^Q$ are 0000,1110,0000 including analytical DEC; in the ambient continuation all three fail NEC somewhere. Arbitrarily small amplitude does not lower the relative transverse second derivative below order one. This is not the comoving FRW norm. I do not infer a positive coupling floor or a state on the continuation from the cut. For A02c (#374, opposite wedge) the linked data remain internal-only here: conditional on the reported total negative integral and residual NEC one obtains 0000,1???,0000; a quantitative coupling floor, slow variation and admissible completion are unchecked. The A08x.9 scalar result requires a whole coordinate line, positive comparison, coercive second derivative and nonintegrable inverse-square weights on **both** halves. A08z's eventual growth-ratio restrictions also are not consequences of amplitude smallness. No general conformal-chart rigidity follows.

## 5. Primary comparisons, formal evidence and dispositions

I opened the indicated primary passages, not abstracts. Numbers 1–11 follow v3. This is a limited comparison, not a priority search result.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9): separate state part, $-a_E E_4+d\Box R$ on conformally flat metrics, Majorana counts and finite local freedom. The maximally symmetric wall is not a flat cosmological state.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.3), (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac counts, both vector weights, Euclidean coefficient convention, pole regularity fixes their integration constant to half their parameter, and continuation gives **closed** de Sitter. Do not equate their parameter with $\alpha$.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27) and equation between (26) and (27): horizon expansion plus derivative of log entropy density. At $\beta=0$, transverse area $a^2$ and density $f>0$ give $2\theta+\sigma$, not the mixed cubic.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Def. 1.3, Thm. 1.6(i) and next paragraph, Lemma 4.2(2) (4.7), §5 proof immediately before (5.4). At synthetic dimension five in spacetime dimension four the weight $-\log f$ gives $R_{kk}-f''/f=N/(a^2 f)$ for $\beta=0$. A complete null line and all-null completeness hold here. The printed statement exempts finite dimension above four from weighted completeness, but the discussion and conformal proof raise precisely that condition, divergence of $\int f\,d\ell$ at each end. A positive floor suffices; the direct proof needs none. At nonzero $\beta$ the extra $2\beta H^2R_{kk}/f$ has no controlled sign. No allegation of an error in the published theorem.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), Theorem 1 (3.4)–(3.5): complete spatial slices, both affine ends, flat/open Einstein source; joint lower limit versus existing independent-endpoint integral. These concern the total, not the present residual sign.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1 after (47): Bianchi I, convergence along the complete generator and a transverse direction in the momentum kernel at each time. Both signs become $\dot H\le0$ here, not assumed in (6).
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (3), (5)–(8), (15a): opposite fluid and scalar-curvature conventions; positive action derivative and separate matter and Hessian signs. In v3 conventions $R-\alpha R^2/6$ has derivative $f$ at $\beta=0$; no separate Hessian inequality is required.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI, and [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9), (30)–(38), inspected as scans. The former distinguishes quantum origin from requiring small corrections. Matching the latter's **printed homogeneous equation (9)** with the vacuum term moved to the left gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. The perturbatively expandable matterless closed branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order, not an unrestricted solution selector here. Use (38) for the hyperbolic cosine.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.4)–(3.11): opposite third-tensor time sign, radiation and cosmological constant, substitution to first order including division by nonzero $\dot a$ at (3.8). A sign inequality for the exact law is not robust under an uncontrolled remainder. Journal sign comparison unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), scan pp. 438–441, (1)–(2), scales on 439, (6)–(7) and following zero: signature $+---$, photon coefficients $62,-18$. Taking $R_*=-R$, $(R_*)^0{}_0=-A$ gives the displayed $F$ via $R-2A=6H^2$, $\alpha=-M_S^{-2}$, $\beta=H_S^{-2}$. The tensor perturbation equation has a nonlocal term and a distinct spatial-gradient coefficient. A zero or positive value of this one local coefficient alone proves no stability claim.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), Condition 1 and discussion before Lemma 1: complete achronal geodesic, self-consistent semiclassical stress and sub-Planckian applicability. Genericity in their later consequence is not a hypothesis here. Neither a proof nor a physical disproof of that condition follows.
12. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), §IV (4.1)–(4.3), (4.6) and discussion: minus inverse-metric variation, reversed third tensor, $+12$ vector scheme, conformal vacuum plus radiation in **closed** Robertson–Walker geometry. Their large-root exclusion uses a limiting prescription absent here. This checks the tensor dictionary, not a state on the new flow.

**Unchecked originals (S11a).** Publisher PDF requests for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned HTTP 401; [Starobinsky 1980](https://www.sciencedirect.com/science/article/pii/037026938090670X) returned 403. No historical conclusion from these abstracts.

**Public evidence, not replay.** I compared the [public archive](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) against local exports as data: for both chart projects and `anec-frw-rigidity-kernels`, all seven inputs matched the receipt SHA-256 maps and the receipts matched byte for byte. `anec-small-u-line` was absent at that revision; the same checks passed at [eb79c1f](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/anec-small-u-line). The `anec-wgh-mirror` paths returned 404 on the public main branch; no #374 artifact checked. The four available roots' statement text matched Main after removing line comments and whitespace. No project commands, proof jobs or independent Lean replay.

| Project; Challenge → Main, SHA-256 | Reported acceptance, exit 0 (p = paranoid) | Scope |
|---|---|---|
| [anec-effective-coupling](../proofs/anec-effective-coupling/receipts.json) `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590` → `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc` | 57 → 58p → 60p | Challenge 230–254, 277–285, Main 1538 ff.; clauses 2–4. Clause 8 at 293–297 adds scalar positivity and the two tail signs. |
| [anec-small-curvature](../proofs/anec-small-curvature/receipts.json) `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab` → `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec` | 79 → 91p | Challenge 227–243, 291–305, Main 1422 ff.; clauses 1–3; ceiling on rigidity and MC, not equivalence. |
| [anec-frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/receipts.json) `7073ea57295c` → `163415add80a` | 150 → 152p | Challenge 38–61: scalar Part I, Part II derivatives, conditional monotonicity and constant case. **Not** the new end argument. |
| [anec-small-u-line](../proofs/anec-small-u-line/receipts.json) `465d6d68836d` → `01d7a81261c9` | 345 → 346p | Scalar line assumptions only. |

[Common definitions](../proofs/anec-effective-coupling/Challenge.lean#L19) 19–64, 77–78, 103–134, 158–221 match the signs, full real chart, all components, smooth conserved tensors, existential NEC residual, conformal factor on the domain and nonzero null velocity. The pullback map need not cover Minkowski space. `MC` adds AC achronality and integrability and concludes nonnegativity; the rigidity clauses do not require them. Equality follows from zero stress, not the treatment of divergent integrals. No prescribed radiation or dynamical QFT in `T_anom`.

Each configuration targets its named root from `Challenge` versus `Main`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`; accepted entries say run file and the exports flag matching build sidecars. Lean `v4.35.0`; Mathlib resolved and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, input tag `v4.35.0` despite the Lake commit request. [Manifests](../proofs/anec-small-curvature/lake-manifest.json) also resolve plausible `dfa4f3819`, LeanSearchClient `d6b4c7be5`, importGraph `a41f0e9a4`, proofwidgets `df72b022e`, aesop `4a174c490`, Qq `dce0ad79c`, batteries `66e469188`, Cli `c24fe6078`. Pins do not reconstruct the old cache, comparator binaries or every failed run.

**Order.** Earlier report 2 records attempts 67–69 then 70, and 101/104/109/112/116/119 then 122, respectively; these are not independently authenticated by the accepted-only exports. I checked the public revision dates and file contents: 2026-12-12 UTC [05:42](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) v1 `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d` and first report together → [08:25](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 → [09:11](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) both chart statements and proofs available together → [19:14](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `d1d02bde597990f001c47ac56a50622a5d762f7263babb6770aa447fb9402601` → local v3 under review. The pre-backfill sequence and original execution environment remain internal-only, not replayable as history. [Replay instructions](../proofs.md) concern a fresh run, not one performed here.

### Request decisions on these bytes

| Item | Disposition |
|---|---|
| R14a, a.1; S08a | Addressed: two-sided affine completeness in chart throughout, patch exclusion and overlap visible up front. |
| R14b | Addressed analytically by (11), including zero coefficients. |
| R14c, M1, P2 | Addressed with [4]'s proof caveat and independent direct argument. |
| R14M2, P1; S08b | Prior strict improvement and family optimum confirmed. Global optimization remains open; independently check **R14v3P1**, not a replacement formal cutoff. |
| R14M2.1 | Separate multiplier optimum and translated-bump endpoints pass; bounded-$H$ extension independently assessed in §2. |
| R14M2.2 | Joint ratio, truncation and three endpoint margins pass, inclusive. |
| R14M2.3 | Limiting jets and strict perturbation pass for the specified pointwise method only. |
| S08c | Addressed in scope: sign cases and closed hypotheses are separate. Retain the open ends, shifted-test restrictions and equality caveat. |
| S08d | A02 versus A03 premise changes clear. A02c and later varying closed profiles not independently established here. |
| S08e | Numbering supplied; S08.6 historical access remains S11a. |
| R1 | Partial: public inputs and receipts above, no independent clean replay or ordered pre-backfill history. |
| R2 | Flat scales and numerical regime present. Keep full-action shift and apply R14v3P3 before merging. |
| R3, R4 | Scoped comparisons only. No small-and-slow nonstatic flat witness; pulse cuts and derivative issue are not resolved for arbitrary continuations. |
| R5 | Residual naming and all three columns pass in §5. Add R14v3P2 for physical interpretation. |
| R6 | Full-sphere geometry checked as comparison, not closure for a different chart proof or a quantum state. |
| R7, S10a | Retain as the flat component of one FRW synthesis with a common reduction, symbol and coefficient map. No reason for a separate physics submission. Do not silently inherit earlier synthesis verdicts. |
| R8 | **Hold** for human QFT-on-curved-spacetime review. |
| R9, S10c | Title and abstract separate cosmology from propulsion and P05. Conditional mathematics, not a replayed physics pipeline. |
| S10b | Scope, scales, open cells and source types identified. Preserve the state, sign and scheme qualifications in transfer. |
| S11a | Partial: 1981 scan checked, three APS originals and Starobinsky 1980 unchecked. |
| S11b | Stated comparisons supported in the indicated versions only. No journal sign adjudication or stability inference. |
| S12a | Physics side and independent calculation supplied. Require a separate correctness report on the identical digest. |
| S12b | Flat metric reduction available; fresh calculation below concerns the flow after reduction. Historical and external replay limits remain R1. |
| S12c | Individual decisions above, new P1–P3 pending disposition; no automated or human sign-off. |

## 6. Runnable independent calculation

Command: `python3 -` with the following block on stdin, assertions enabled. I ran it in isolated Python eval with standard-library rational arithmetic, not Lean. It assumes the flat reduction (6) and P1's dimensionless time and parameters. In code `B` is $E$, `u,v` are $g_x,g_{xx}$ and `acc` is $d^2g/d\tau^2$. The last three inequalities control the two derivative norms. The largest degree is 23 from $xg^2g_x^2$. On each sixteenth put $x=(a+s)/16$. Forward differences at $s=j/23$ give Newton coefficients multiplying $\prod_{i<j}(23s-i)/j!$. A monomial $s^k$ has degree-23 Bernstein coefficients $\binom{i}{k}/\binom{23}{k}$ for $i\ge k$, zero otherwise. Thus the positivity tests cover intervals, not just interpolation nodes. Trial searches were not used as proofs.

```python
from fractions import Fraction as Q
from math import comb, factorial
L=Q(33,160); B=9*L/4; C=Q(1247,500)
p=[Q(i,1000) for i in (1790,146,103,63,66,75)]
def pol(x):
    P=d=e=Q(0)
    for t in reversed(p): e,d,P=e*x+2*d,d*x+P,P*x+t
    g=(1-x)*P; u=(1-x)*d-P; v=(1-x)*e-2*d
    w=-1+2*B*x+L*(6*g+6*x*u+2*g*u+4*x*(u*u+g*v))
    r=3*(x-B*x*x+L*(g*g-6*x*g-4*x*g*u))
    acc=2*g*(g*u+2*x*(u*u+g*v))
    return (C-6*L*(g+2*x),C-3*B*(g+x),C-B*(g+3*x),
            w-Q(1,1000),-u,r-Q(3,2),2*r-2*g*w,
            4*p[0]**2-4*x*g*g*u*u,8*p[0]-acc,8*p[0]+acc)

def certify(deg,n):
    mat=[]; fac=[Q(1)]
    for j in range(deg+1):
        mat.append([sum(fac[k]*Q(comb(i,k),comb(deg,k))
                        for k in range(min(i,j)+1))/factorial(j) for i in range(deg+1)])
        fac=[deg*a-j*b for a,b in zip([0]+fac,fac+[0])]
    for a in range(n):
        for vals in zip(*(pol(Q(a*deg+j,n*deg)) for j in range(deg+1))):
            cs=[Q(0)]*(deg+1)
            for row in mat:
                cs=[x+y*vals[0] for x,y in zip(cs,row)]
                vals=[t-s for s,t in zip(vals,vals[1:])]
            assert min(cs)>0
certify(23,16)
print('strict polynomial checks: 10 x 16')
print('central and 7/8 scalar products:',*(C-pol(Q(i,8))[0] for i in (0,7)))
print('min F, end density:',1-4*L-2*B,3*(1-B))
print('D1^2 lower test, D2 central:',L*(4*p[0]**2-pol(Q(1,4))[7])/p[0]**2,2*L*p[0]*(p[0]-p[1]))
```

Observed output (`min F` means the limiting infimum):

```text
strict polynomial checks: 10 x 16
central and 7/8 scalar products: 17721/8000 83649159/33554432
min F, end density: -241/320 1029/640
D1^2 lower test, D2 central: 49206914012486814992793/144299835660578062336000 2427777/2000000
```
