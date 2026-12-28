<!-- review: correctness f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b -->
# R21 · Independent correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

**Role:** correctness agent, third report, first correctness check here of the [revised manuscript](positive-pulse-realization.md). **Reviewed SHA-256:** `f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b`. **Agent verdict: pass the scoped mathematical claims; hold external submission.** This is neither peer review nor a fresh kernel or comparator replay.

## Abstract

On $(-1,121)\times\mathbb R^3$ with slope $-10^{-3}$ and $\rho=\mu/10^4$, I found no counterexample to the three coordinate claims, the axial necessary ceilings $7.2\times10^{-8}$ and $2.25\times10^{-9}$ on the respective drifts, or the separate **sufficient** curvature choice $\mu=5\times10^{-13}$. The all-target cost of the specified selector is greater than its launch sample suggests: for exactly (7), the stated trim and (12), I get a stricter on-point ceiling $1.13\times10^{-35}$, not a contradiction to the paper. The central 1% relative test and the listed absolute tests can hold together; a uniform relative test up to the packet edge cannot. The continuation results have different hypotheses from the loaded slab. I also check two **additional, non-manuscript** proposals below: a closed observation region and one explicit gradient budget using a different all-time wave extension. Neither is a receipt clause. The clean replay, reconciliation of the historical warning and human QFT-on-curved-spacetime specialist review remain release gates.

## 1. Scope, notation and findings

Equation numbers refer to the manuscript; bracketed references follow its numbering, with the review records added at [13]–[18]. Here are the main symbols used below.

| Symbol | Meaning |
|---|---|
| $t,\mathbf x,r$ | chart time, position and Euclidean radius about the origin |
| $A,B,d_A,e_1$ | sender, receiver, distance to sender and longitudinal unit vector |
| $a,\Omega,F$ | positive slope magnitude, scale and reciprocal scale squared |
| $S,I,f,b$ | smooth transition, cumulative pulse, radial cutoff and shift $mI'f$ |
| $m,\mu,\rho,t_+$ | generic drift, on drift, packet radius and $120-\mu$ |
| $s,\sigma$ | setting sign and probe polarity |
| $j,g,N$ | operational metric, Einstein metric and $j$-normal $\partial_t+b\partial_x$ |
| $K,O,\theta,\omega$ | deformation, frame rotation, $b_x$ and $\log\Omega$ |
| $\mathcal R_m,G$ | coordinate Ricci of $g_m$ and Einstein tensor operator |
| $q,u_s,U,v$ | unsigned selector, unsigned probe, flat reference and packet velocity profile |
| $H,h,\epsilon,C$ | material block, selector coefficient, positive loading and common gradient bound |
| $L,\ell_P,\mathscr L,M_*$ | length unit, Planck length, $L/\ell_P$ and reduced Planck mass |
| $\delta_D,\delta_R$ | closed observation radius and curvature-continuity tolerance respectively |
| $V,Z,Y,M$ | normal derivative, spatial gradient, their ordered pair and spatial coefficient-derivative bound |

- **R21v2M1 — passes, §§1–4, 6.** Comparison, existence, loading and their quantifiers agree with the exported root. In particular the receiver result is not assumed in the propagation theorem. The older conditional theorem alone would not suffice.
- **R21v2M2 — passes, §§5.1–5.5.** Both transverse tests, the stronger axial test, speed, rider, amplitudes and sufficient drift survive. **Additional bound** below: the off-slab selector taper matters for this particular all-target recipe. It is optional to sharpen the published ceilings; they remain correct.
- **R21v2M3 — passes with stated hypotheses, §5.6.** Slab truncation, convergence failure, complete natural metrics, inextendibility, restricted conformal extension and the trapped-sphere obstruction are distinct claims. No no-go result for all extensions follows.
- **R21v2M4 — analytical additions only.** P12t.8 and the P12t.11 numerical proposal work under the support, normalization and extension choices in §5 of this report. Do **not** assign them to v2 or to 177. In particular the explicit budget does not follow from compactness alone.
- **R21v2M5 — release hold.** The public static record and ordered revisions check out. Historical runs are not independently reproduced. Require a clean isolated replay, dependency and warning reconciliation, both independent roles on exactly these bytes, disposition of requests and human specialist review before submission.

## 2. Coordinate proof and attempted counterexamples

**Hypotheses versus conclusions.** In [6] `Challenge` 8–48 the smooth real-line cutoff is constrained on nonnegative radii; it need not be monotone. The projected transverse variable is a nonnegative radius. `Mixed` controls increments on *every* subinterval and imposes core equality; `arrivals` adds the derivative of cumulative drift at interior times. The derivative follows for causal competitors by integrating the continuous shift on the time-parametrized curve; the velocity inequality need hold only almost everywhere. Projection uses $|\lVert Y_2\rVert-\lVert Y_1\rVert|\le\lVert Y_2-Y_1\rVert$ for transverse endpoints. The reverse implication is unnecessary. Writing $R$ for nonnegative launch radius, $x(0)\le-100+R$ gives $T\ge120-R-m$; at $R=-1,m=0$ the squared launch condition would admit the point ray at 120, refuting the unsigned variant. At $R=0$ the proposed path stays in the core when $I'$ is nonzero. The infima of nonzero **field** readings instead subtract $\rho$ and are not minima. The off-ball exclusion through $120-\mu/2$ is strict relative to $120-\rho$.

**Comparison.** The inverse of the longitudinal block is $(-1,-b;-b,1-b^2)$, determinant $-1$. Thus the difference $d$ satisfies $NV=\operatorname{div}Z-b_xV-D_md$, $NZ=\nabla V-Z_1\nabla b$, with $V=Nd,Z=\nabla d$. The free pair cancels in (5). For left and right nonnegative segment overshoots $l_-,l_+$ the transported gap derivative is
$$
-2(T-w)-2l_-(mI'-b)-2l_+b.
$$
The gap gradient norm is at most $2(T-w)$ where the weight is positive. Multiplying by twice the positive gap proves the weight-flux sign, including segment collapse by $C^1$ continuity. In (5) the absolute value of $\mathcal E-V^2-Z_1^2$ is at most $\mathcal E$ and so are the other products before the forcing. Spatial derivatives vanish on the base by equality of the data as functions. The top and sides carry zero weight. The damping therefore controls a strictly negative bulk term unless energy vanishes wherever the weight is positive. Vertical approach to the tip uses continuity, **not** causality of a vertical curve at large drift. The absence of a strictly earlier forcing value suffices; no support assumption outside the integration box is needed.

**Evolution.** The five rows in §2 include the displacement. The identity $\partial_i Z_1=\partial_1 Z_i$ is essential for the transport row in the projected system. Integration by parts (or skew spatial multipliers paired with self-adjoint real multiplication) leaves differentiated coefficients and the bounded displacement–velocity pairing. The integer-grade recurrence and coefficient convolution in $\ell^1*\ell^2$ give the form and one-derivative operator bounds. In the difference of two unprojected evolutions the discarded tail of the operator needs grade $l+2$, the initial tail $l+1$; both are available on the two compact time intervals, not uniformly in packet width. Higher spatial grades dominate polynomially weighted sums in three dimensions; the equations then bootstrap time derivatives. Neither finite projections nor a bare $L^2$ limit would justify the support argument.

The first time factor has support in $[-2.5,122.5]$ strictly inside the smooth strip and equals one on $[-2,122]$. For $D_{\rm box}=R_0+124$ the backward or time-reversed flat cone from $R_0+|t|<r<D_{\rm box}$ stays above $R_0$ and below $D_{\rm box}+122<2D_{\rm box}-R_0$. The comparison with time times periodic velocity thus has no local mismatch and has identical global data. Dilation by negative query time is legitimate for the **flat** operator, with the same squared scaling. A collar still separates the second time cutoff from the spatial join. This argument does not require small $m$ or $m\ge0$ for **existence**.

**Preparation and transfer.** In (7) the angular Laplacian integrates to zero, the seed velocity is $P_a'(y)S(190^2-r^2)$, and the plateau average for $\Omega q$ is $[P_a(y+t)-P_a(y-t)]/2=1-at$. Affinity removes the $\Omega''$ term. The odd integrand in (8) gives zero displacement and an even primitive, with the radial derivative divided by radius extending evenly at zero. No division by zero in `sample` is used. The uniform translate solves the uniform-shift equation, not the cutoff equation globally. A discrepancy through 120 at $B$ requires the two inequalities in §3. They imply $-1\le x\le5/2$, $20-x-J\ge33/2$ and $r^2\le25/4+400-(33/2)^2=134$, **strictly** inside the core. This also excludes a boundary-induced discrepancy. Integrating $l$ over $[0,\rho/2]$ gives $\rho^2/8$; the upper support integral is bounded by $e^{-1}\rho^2/2$. This proves both sides of (10) with only the lower one in the root. At contact the integral vanishes. At $t_+$ the equally distant point $(-220,0,0)$ has the off value zero, refuting on-field radiality. A smooth extension can change the past outside the slab. Neither stronger claim survives.

**One law.** The flat comparison of the two probes restricts their discrepancy to the future reach of $100\le t\le101$, $r\le18$; the strict buffers in §4 give equality of *germs* where the selector need not be one. Otherwise the selector is constant and the gate flat on a neighborhood of the selected sign. This proves the fixed-argument force identity, not merely its contraction. The trace of the connection is $4\partial_i\log\Omega$; symmetry and the affine background matrix in §4 follow. Choose the drift before estimating probe gradients. The spacetime trim is one on the required plateau and wherever slab values might be nonzero since $121^2+400^2<500^2-1$. The three scaled entry charges are at most $3a^2/32$ in sum, even though the coercivity proof allows $a^2/8$. The convex combination is of **squares**. The four-coordinate loss is at most four times the latter allowance in the quadratic form, giving (13). The minimum full kinetic eigenvalue on this slab in these coordinates is $h$ for (12), whereas the whole-target infimum is zero along the probe direction to the far past. Neither is a floor on Newton's constant. Arbitrarily inflating $C$ preserves the recipe but destroys any uniform lower loading bound.

## 3. Reductions, wall bounds and scales

**Signs and fields.** With $(-+++)$, $c_{\rm light}=\hbar=1$, $\ell_P^2=G_N$, $M_*^2=(8\pi\ell_P^2)^{-1}$ there are four identity scalars, one selector and one probe, all classical, with scalar action sign $-M_*^2/2$ multiplying the contracted positive target form. No free conformal species count, quantum state, anomaly, cosmological term, potential, finite curvature counterterm or order reduction enters. Restoring $L^2g$ in dimensionless coordinates gives a common factor $L^2$ in the action relative to chart units. Orthonormal curvature scales as $L^{-2}$, stress as $M_*^2/L^2$ or $1/(8\pi\mathscr L^2)$ times dimensionless frame $G$ in Planck density units. The probe's local canonical increment at fixed other fields is $M_*\sqrt F\,d\psi$.

Trace reversal in dimension four gives $\mathcal P=\mathcal R_m$, **not** $\mathcal P=G[g]$. Differentiating the stress cancels the two scalar Hessian terms against the trace derivative. Differentiating the target gives the second term in (15), in particular $-F'(\Phi^0)(\partial\psi)^2/2$ for the time material equation. The two auxiliary equations and $\partial_cH=0$ leave $\mathcal F_{\Phi^i}\partial_j\Phi^i=0$ by contracted Bianchi, enough because $d\Phi$ is invertible. This is an on-graph derivation, not a nonlinear evolution theorem. Outside the wall the Einstein density $3M_*^2a^2/(L^2\Omega^4)$ is positive and homogeneous on infinite proper volume, not finite apparatus energy.

**Independent reduction.** Using $[N,e_\alpha]=-b_\alpha e_1$ and the metric connection gives the frame derivatives of §5.3. In particular $\operatorname{tr}K^2=b_x^2+|\nabla_\perp b|^2/2$, $\operatorname{tr}(KO-OK)=0$. The conformal Ricci additions in this frame are $-3\omega''-\theta\omega'$ in the normal slot, zero mixed and $2\omega'K+(\omega''+\theta\omega'+2\omega'^2)\mathrm{Id}$ spatially. The coordinate calculation in §7 below independently checks all entries of (16)–(18) for arbitrary shift jets and temporal conformal factor. In particular
$$
\mathcal R_{m,11}=N b_x+b_x^2-\tfrac12|\nabla_\perp b|^2+\omega''+2\omega'^2+3b_x\omega'.
$$
At $t=100.5,y=17.5,x=z=0$, $b_y=-4\mu$, $\Delta_\perp b=-8\mu/35$. The operational normal and plus-null values are $-4\mu^2$ and $-16\mu^2-8\mu/35$; the Einstein plus-null value adds $4a^2/0.8995^2$ before changing the normalization of the vector. These are event samples, not extrema. This first sign check is much weaker than (20).

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each of the material, selector and probe stresses in $g$, and their sum, either slab | yes | yes | yes | yes |
| Same kinetic expressions evaluated off shell on the natural continuation | yes | yes | yes | yes |
| $G[g_0]$, $G[g_\mu]$ on slab | yes | yes | yes | yes |
| $G[j_0]$ on slab or natural continuation | yes | yes | yes | yes |
| $G[j_\mu]$ on slab or natural continuation | no | no | no | no |
| $G[g_0]$, $G[g_\mu]$ on natural continuation | no | no | no | no |
| Residual $G[g]-T_E/M_*^2$ for prescribed fields: slab (zero) | yes | yes | yes | yes |
| Same residual on natural continuation | no | no | no | no |
| Unspecified operational source, quantum tensor or residual of such a split | unknown | unknown | unknown | unknown |

Here “no” means failure somewhere. Diagonalizing the target at an event reduces the kinetic tests to a nonnegative null square, a nonnegative trace-reversed timelike square, and flux bounded by the density via $2|xy|\le x^2+y^2$. Separate conservation is unnecessary for these algebraic tests. Negative null contraction defeats the other three by continuity and null trace invariance. At the continuation's negative null point subtracting the positive kinetic stress cannot rescue the sign. That subtraction gives a **residual**, not additional realized matter.

**Necessary bounds.** The odds derivatives at $1/4$ are $160/9,-3328/27$. Summing the exponential through degree six and bounding the remaining ratios by $1/3$ gives $14<e^{8/3}<15$ and $d_*>8.7879$ with the paper's deliberately loose product lower bound. The $\cosh^2$ estimate works because $(1-z^2)^2+4z^2=(1+z^2)^2$; $S'(1/2)=2$ is attained. Hence $2\mu<1$. At $t=100.25,y=17.5$ the mixed spatial term is $-\mu C_{\rm w}/o^2$ with $C_{\rm w}\simeq7.45960439$ and the two diagonal entries sum to $2a^2/o^2-2\mu^2v_*^2/35$. Positive pullback on $e_1+e_2$ and the entry budget give the two different inequalities claimed. At $t=100.5,y=17.25$, the unshifted background evaluated on the *moving* $N,e_1$ contributes $ba^2/o_1^2$, not zero; the coordinate budget is multiplied by $1+b$. This gives $32o_1^2D_*+31\alpha_*a^2$ in the denominator, hence about $4.16219430\times10^{-9}$ for that recipe test. At this second point $d_A>t+\mu+\rho$ strictly, so both probe germs vanish, and $\partial_c H(p,0)=2(\mathcal R_\mu-\mathcal R_0)$ is nonzero. Dividing by $M_*\sqrt h$ can make it arbitrarily large; rescaling lengths does not amount to weak target interactions.

On the positive $x$ axis of (20), $b_{xx}=0$, $b_{tx}=-2\mu d_*$ and $b_x=-2\mu v_*$. The displayed $11$ formula gives exactly (20). Even $2(0.899)^2(14/240)[(13/15)(160/9)^2-3328/27]-0.012>14.19$ before the $-16\mu$ allowance. The paper's two-step bootstrap therefore works, and $10^{-6}/13.89<7.2\times10^{-8}$, $10^{-6}/(32\cdot13.89)<2.25\times10^{-9}$, both strict despite close rounding. The first uses positivity on a **spacelike** vector, not NEC alone. The second is necessary only for that entry budget. At launch $H_{00}>0$ gives $\epsilon/e<\sqrt3a$; for the explicit seed at $y=10.5$ the selector velocity gives $C\ge1.9785$, $h<6.36\times10^{-9}$ and $\epsilon<8\times10^{-5}$. With $4(120-\mu)>476$ the two signal estimates are below $1.887\times10^{-28}$ and $3.131\times10^{-33}$ respectively. These are safe upper estimates, not achievable maxima.

**R21v2M2 additional recipe ceiling — not a v2 claim.** The time support of $\tau$ does **not** truncate the two subtractions in (11). For the precise all-time (7) and §4 trim, in a neighborhood of $t_c=\sqrt{190^2-1/2}$ at the spatial origin the trim and $\Omega$ are one. The radial taper factors out of the angular integral; the two primitive values have opposite sign, giving
$$
q(t,0)=(1-at)S(190^2-t^2),\qquad
|q_t(t_c,0)|=a/2+4t_c(1-at_c)>615
$$
using $189.99<t_c<190$. Thus (12) needs $C>615$, so $h<8.27\times10^{-14}$, $\epsilon<2.875\times10^{-7}$ and by (10) the on sample is **below $1.13\times10^{-35}$**. See [6] Main 2487, 2557, 2573, 2590, 2721–23, 2810, 2912, 6443–44. This is an extension cost for the chosen recipe, not for arbitrary `Inputs`; changing the selector outside the required strip can change it. It strengthens, not refutes, the abstract's bound.

**Sufficient drift.** For $0<u\le1/2$ put $\lambda=-1/u+1/(1-u)$. Then $S(1-S)\le e^2 e^{-1/u}$, $|\lambda'|\le2u^{-2}$, $|\lambda''|\le2u^{-3}$. Thus $|S''|\le5e^2u^{-4}e^{-1/u}\le1280/e^2<200$; use reflection on the other side. In the wall the radial Hessian costs at most $200+2/17$, elsewhere it is zero. Writing $m_0=|m|\le1$ gives the bounds $2,4,402,400$ times $m_0$ in §5.4. In particular $|N b_\alpha|\le400m_0+804m_0^2$. The three frame costs are at most $1348,1608,1316$ times $m_0$ using nine entries in $\operatorname{tr}K^2$ and six products in the commutator per entry. The conformal difference costs at most $12|\omega'|m_0$ since $\Omega>0.878$ on this window. These are comparisons of arrays in **their own frames**. With $\partial_t=N-be_1$, undoing the frame on both slots costs at most nine; transforming the background too requires the additional $a^2F(|b|+b^2)$. Thus the scaled coordinate cost is bounded by
$$
[1.002^2\cdot9\cdot1700+6a^2]m_0<16000m_0
$$
for $m_0>0$, zero at zero. At $\delta_R=10^{-12}$ this is at most $1.6\times10^{-8}<a^2/32$. The other minimum branch is $1/3$, so $\mu=\delta_R/2$ works. This supplies an analytical sufficient drift, not a lower bound on all possible choices or an extraction of a hidden Lean witness.

**Clocks and joint smallness.** At either mark the operational proper factor is $L$; at a stationary interior coordinate it is $L\sqrt{1-b^2}$, and the Einstein increments acquire $\Omega$. The clock difference in (14) is $L\mu(0.88+\mu/2000)$ in Einstein units. The rider has $V_{\rm r}T_{\rm r}=120-\mu$, stays in the core during the pulse and has Lorentz factor $(240-\mu)/\sqrt{\mu(480-3\mu)}>40000$ from the weaker universal drift ceiling. At arrival the on and off lower limits both equal $\mu/2>\rho$. This counterexample to a rider reading does not negate the earlier scalar value. Changing setting flips data at spatial $(0,20,0)$, already causally accessible to $B$ in $20\sqrt2$; sign reflection alone changes no stress. There is no same-past command, detector or transport model.

The launch Taylor coefficient of $d_A^2$ is $-e^{-1}/\rho^2$. The dimensionless first and third derivative magnitudes in Planck units are $\epsilon/(e\mathscr L)$ and $2\epsilon/(e\rho^2\mathscr L^3)$, and the ratio is $2/(\rho\mathscr L)^2$ at this nonzero center. The null entry in (19) dominates the operational normal magnitude; the off Einstein normal supremum uses $0.879$ as an unattained lower endpoint. These five tests give (21) for either polarity and the two settings together. The 1% thresholds from the radius ceilings exceed $1.96\times10^{12}$ and $6.28\times10^{13}$; the sufficient drift requires $\sqrt{200}/(5\times10^{-17})$. These are not uniform derivative estimates. Inside the packet $v''/v$ has leading positive term $(u')^2/u^4$ with $u=1-d_A^2/\rho^2$ as $u\downarrow0$. Thus even omitting zeros, **all four** fail the stronger uniform relative test for every finite length rescaling.

## 4. Domain and global tests

No spatial cut is imposed in 177. On bounded time intervals the speed bound gives a spatial endpoint at any finite interior time limit; $dt$ is timelike as a covector. This gives Cauchy slices, not completeness. Every axis subsegment saturates the longitudinal inequality, whereas a timelike competitor would make it strict. The translation flattening is local along the ray when needed, so the $j$ and $g$ affine elements are $dt$ and $\Omega^2dt$. The slab cuts truncate this achronal ray at finite parameters. An explicit smooth extension exists.

For the natural all-time metrics, the geodesic equation bounds $|d\log(dt/d\lambda_{\rm aff})/dt|$ on compact time intervals, so nonzero causal velocities cannot escape the smooth ODE there. Conserved tail momentum gives the displayed reciprocal time speed in §5.6, bounded below for either timelike or null normalization since the scale stays positive and is bounded away from zero. Both ends are causally complete. [7] Theorem 1 then applies to these smooth time-oriented globally hyperbolic timelike complete metrics, giving $C^0$ inextendibility. Neither a complete line alone nor a statement about a spacelike geodesic would suffice.

At $123.25$, symmetry of $S$ gives $\Omega''=a(2v_*+123.25d_*)>1$ and $|\Omega'|<0.25$, $\Omega>0.87$. The null contraction is negative even off. Further, on the full axis the boundary term $[-2\Omega'/\Omega^3]$ vanishes and the remaining $-2\int(\Omega')^2\Omega^{-4}dt$ is finite and negative. Operational curvature is zero along this axis, so the wall sample alone could not give that average. In the flat future tail, the untrimmed identity fields still contribute through $H_0^{\rm mat}$. No loaded all-time solution of these metrics follows.

For the restricted flat-cone future, along the corresponding base ray the Ricci contraction is $2U_{\rm inv}''/U_{\rm inv}$, including for spatially varying scale. Convexity with initial value $1/0.879$ and derivative $a/0.879^2$ gives the affine upper bound $0.879^3/a=679.151439$. This is a chart statement, not inextendibility. Separately the $r=2000$ sphere has future logarithmic area rates $-0.001,-0.003$, so the averaged mean-curvature vector pairs positively with both future null normals. [12] Theorem 1.1 and Remark 1.2 use a past timelike mean curvature vector and agree on Ricci after **two** sign changes in curvature and contraction. A time-oriented $C^2$ extension with pointwise null convergence, a noncompact Cauchy hypersurface and the compact spacelike sphere still achronal cannot be future null complete. Keeping the whole launch slice Cauchy suffices for the global hypotheses. The natural extension fails the sign; the operational metric lacks these trapped-sphere expansions. There is no contradiction or unconditional extension theorem.

## 5. Two independent journal-only checks (R21v2M4)

**P12t.8 — closed region.** Assume $0\le\delta_D\le\mu$ and $|T-t_+|+\|\mathbf X-B\|\le\delta_D$. Then $119<T\le120$ using $\mu<1/2$. A putative residual from (2) satisfies
$$
\|B-\mathbf Y-Je_1\|\le T-w+\|\mathbf X-B\|\le t_++\delta_D-w\le120-w.
$$
The same incoming estimate as in §3 of the paper and the $134$ bound exclude it, **also on the closed boundary**. Thus (9) holds here with $d_s=\|\mathbf X-A-m_s e_1\|$, since $I(T)=1$. The upper integration endpoint exceeds $\rho$ throughout. For on, $|d_+-T|\le\delta_D$; for off, $d_--T\ge\mu-\delta_D$. Positivity inside the support and vanishing at contact show strict signed on everywhere iff $\delta_D<\rho$ (test $B,t_++\rho$ when allowed) and off silence everywhere iff $\delta_D\le\mu-\rho$ (test $B,t_++\delta_D$ for failure). For $\delta_D\le\rho/4$, $d_+\le120$ and the integral includes $[\rho/4,\rho/2]$. The radial first moment on that interval without the bump is $3\rho^2/32$, so the signed lower bound is $\epsilon e^{-4/3}\rho^2/2560$. A nonnegative probability measure supported there preserves it, or a nonnegative smearing function of unit mass in the chosen measure. At zero radius a point mass makes sense, not a unit-mass smooth density. This says nothing about a response functional with signed weights or physical noise.

**P12t.11 — explicit pair with a specified extension.** Fix $\mu=5\times10^{-13}$, $\rho=5\times10^{-17}$. Use [3] Theorem 5.6 on all-time $j_m$ for the five rows and Corollary 5.4 for compact spatial support on bounded time bands. The gradient defect solves homogeneous transport with coefficient $-\nabla b$ multiplying its first component. Use the flat representation off, the global homogeneous solution on, and (7) for the selector **before** the common §4 trim. This is allowed by the slab construction; it is not a bound on an arbitrary extension or the actual unobserved gradients chosen by the comparator.

1. On the left half of the transition, $|\lambda'''|\le12u^{-4}$. The logistic third derivative has the three terms with factors $1-6S+6S^2$, $3(1-2S)$ and $1$ inside the common $S(1-S)$. The bound is $e^2e^{-1/u}(8u^{-6}+12u^{-5}+12u^{-4})\le17\cdot6^6/e^4<20000$. Reflect to the right. Differentiating the radial Hessian costs at most $20000+6\cdot200/17+6\cdot2/17^2$ per third entry, using $|\partial_i(x_j/r)|\le1/r$. Thus all first through third spatial derivatives of $b$ are below $M=10^{-6}$, nonzero only during a unit interval.
2. Let $Y=(V,Z)=(Nu,\nabla u)$, and use the square sum of the ten ordinary spatial multi-index $L^2$ norms through order two, denoted $E_2$. The free derivative matrices are symmetric. The lower-order map $(V,Z)\mapsto-(b_xV,\nabla b\,Z_1)$ and each of its first two derivatives in the coefficients have operator norm at most $\sqrt3 M$ (orthogonal output blocks). For each row of the differentiated system the commuted transport terms have total binomial weight at most three and differentiate $Y$ at most twice; the differentiated lower-order product has weight at most four. Integration by parts in the uncommuted transport costs $M/2$ in the norm estimate. Hence
$$
|E_2'|\le[1/2+\sqrt{10}(3+4\sqrt3)]M E_2<33M E_2
$$
during the pulse and the norm is constant otherwise. Compact support justifies the integrations. The same energy bound follows by differentiating the square if the norm vanishes.
3. For $0<u=1-d_A^2/\rho^2\le1$, $|1-2u|\le1$. A second derivative of the bump costs at most $(4\cdot4^4/e^4+2\cdot2^2/e^2)/\rho^2<32/\rho^2$; the lower orders obey the same loose bound. Only $V$ is initially nonzero. Thus $E_2(0)\le32\sqrt{40\pi/3}/\sqrt\rho<230/\sqrt\rho$. For unitary Fourier transform, $\sum_{|\alpha|\le2}\xi^{2\alpha}\ge(1+|\xi|^2)^2/2$ and $\int_{\mathbb R^3}(1+|\xi|^2)^{-2}d^3\xi=\pi^2$, giving pointwise constant at most $1/(2\sqrt\pi)<1$. The norm bound after the pulse is below $3.26\times10^{10}$. Since $\partial_tu=V-bZ_1$, all first derivatives are below $2\times10^{11}$ and $|u|\le10^{14}$ on $|t|\le500$. Trim derivatives cost at most 2000, so the trimmed derivatives are below $10^{18}$.
4. On the seed support $|P_a'|<2.4$, $|P_a''|<239$ (only one step is active). Thus $|V_a|<2.4$ and each spatial derivative is bounded by $239+760\cdot2.4<2100$. Formula (7) bounds $|\Omega q|$ by 1200 before trim, and each derivative by $2.4+500\cdot2100$. On this band $\Omega\ge0.876$ and $|\Omega'|\le0.249$. The quotient and trim therefore bound both $|\partial_i q|$ and $|\Omega\partial_i q|$ by $5\times10^6$, more than adequate.

Consequently **$C=10^{18}$ suffices for these choices**, $h=10^{-6}/[32(1+10^{36})]\simeq3.125\times10^{-44}$ is the slab minimum coupling and $\epsilon=\sqrt h\simeq1.768\times10^{-22}$. Equations (10) give on magnitude between $6.06\times10^{-59}$ and $3.39\times10^{-58}$; the smear bound exceeds $4.55\times10^{-59}$. At $\mathscr L=3\times10^{17}$ the relative center test is $2/225$, with all the other (21) magnitudes below $10^{-39}$ (values below). The operational point gap is $150000$ Planck times at this scale. There is still no detector, uniform relative control, or numerical lower bound for **every** tuple. These are analytical specializations, not new certified outputs.

## 6. Evidence and dispositions

### 6.1. Statements, sources and chronology

I compared the public raw bytes at [the pinned snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research) with the original local exports. Both sets of seven inputs matched the receipt maps and `SHA256SUMS`; both sum files and receipts matched publicly too. Both `Main`s import Mathlib. Removing comments and whitespace, the definition block from `Pulse` through `Loaded` agrees between both projects' specifications and solutions; each named theorem statement agrees with its solution header. I checked the named §6 anchors and inspected bridge statements and selected proof bodies, **not** a line-by-line kernel elaboration.

| Evidence, in order | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| [8] `Mission.one` · 195 error → 196 proved → plain 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` | `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| [6] `Mission.positive_realized` · 208 proved → plain 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` | `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

- [8] Challenge 266–310, Main 1842–1960: comparison is independent; mission requires `Inputs` and positive loadings. The alternate extension is not nonuniqueness on the slab. The illustrative drift in the preceding comment does not pass the new positivity test for (3).
- [6] Challenge 50–135: signs, metric arrays, connection and Ricci contraction, density flux and gate/rank-one subtractions match (1), (4), (11). `factor` is $\Omega^{-2}$, and the selector argument is differentiated at fixed $p$. Lines 140–147, 199: arbitrary smooth pairs with identical Cauchy data, nonnegative drift, strictly intermediate witness. Lines 200–204: real drift, compact smooth velocity, zero displacement, global smooth function but **slab-only** equation. Lines 152–185, 205–240: one tuple preceding both Booleans, plateau, radial reference formula only for positive radius and $0<t\le120$, launch and receiver data, marks, clock, positive law everywhere, lower bound, signs and silence from launch. No upper estimate, reader, rider, nonlinear stability or all-time field equation.
- Main 227, 582, 678, 793, 866 close comparison. Lines 1021, 1164, 1341, 1417–1494, 1611–26, 1666, 1840 separate local agreement, loading and transfer from the later construction. Lines 2131–2363 and 2682–2914 treat the flat inputs; 3073, 3124–42, 3183–3201, 3429 the time extension and collar. Lines 3786, 3981, 4055–73, 4930, 5177, 5352, 5574, 5969, 6025 lead to 6126–60 (`wave`, `complete`). Lines 4242–72 define a **cap**, not the final drift. Lines 6520, 6839, 6874, 6913, 6951, 7026, 7097, 7125–55 give compact inputs, symmetry, continuity, coercivity and the adaptive witness. Lines 6068, 6096, 7170–7238 give the quantitative lower bound, clock and assembly. The general mixed estimate and the specific recipe are not separate conclusions of this root.

Read-only status for these two projects returned intact challenges, the ordered attempts above, `accepted`, exit 0, `nanoda` and `lean-default`, matching the public plain receipts. The challenge `sorry` marks the proposition to compare. Both configs compare `Challenge` with `Main` for only the named root, permitting `Classical.choice`, `Quot.sound`, `propext`. Toolchain `leanprover/lean4:v4.35.0`; identical manifest package records, with these **resolved** revisions:

| Package | Revision |
|---|---|
| mathlib | `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| plausible | `dfa4f38190d07c37e315953e08b90fe2d95b3c24` |
| LeanSearchClient | `d6b4c7be5be75ec4917c873ac50c756dc1436372` |
| importGraph | `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93` |
| proofwidgets | `df72b022e558978a1c50264cfc4d7fec86fa8e04` |
| aesop | `4a174c490d8707121c4a9290800489f105d85e07` |
| Qq | `dce0ad79c486cb1fb504af04f953c3466b0c6db8` |
| batteries | `66e469188fe07963e5cf666c7d4433f45b8131c5` |
| Cli | `c24fe6078c630e89b489bffe59b3e20ac30d12c8` |

Both historical output tails contain “manifest out of date: git revision of dependency 'mathlib' changed”. Manifest `inputRev` is `v4.35.0`; Lake requests the full hash, also the resolution and reported export HEAD. Agreement now does not authenticate the historical imported files. The attempt ledger, failed submission details, full logs and historical checkouts are **internal-only or unavailable; not replayable from these exports**. No new proof job or independent build was run.

Public path histories through the pinned snapshot list [the proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) for both Challenge/Main pairs. The [direct child](https://github.com/benbromhead/alcubierre_metric/commit/a1d557c745da75adde325e13337354989fd598c7) adds the v1 text and both reports together. Their raw hashes there and at the pinned descendant agree with the originals:

| Earlier artifact | SHA-256 |
|---|---|
| R21 v1 | `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc` |
| [9] correctness, revise/hold | `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6` |
| [10] physical relevance, revise/hold | `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14` |

The pinned public snapshot has **v1**, not the reviewed revision. I checked the new local digest at the head of this report. I did not verify public availability of these new bytes. The six original log files [13]–[18] and [11] matched the pinned public files. I use the request crosswalk, not an authentication of its earlier private report or any unpublished scratch note.

### 6.2. Request-by-request recheck on the reviewed digest

| Request | Disposition here |
|---|---|
| R21M1 | Addressed, abstract and §3: radial **launch**, from-launch infimum and silence; nonradial counterexample valid. |
| R21M2 | Addressed, §§5.4–5.5: peak vs drift, two budget classes, signal, resolution; additional taper bound in this report §3. |
| R21M3 | Addressed, §§1–3, 6: radius sign, scope of (8), only lower (10) certified, both time cutoffs. |
| R21M4 | Addressed, §§1, 5: disambiguated time, increment, tolerance, clock frames and continuation tests. |
| R21M5 | Addressed, §5.7: variation sign and normalization, projected vs field data; see [2], [5]. |
| R21M6 | Partial, §6: unsupported scope attribution removed, history and static artifacts check; no clean replay or human clearance. |
| R21P1 | Addressed, abstract, §§4–5: explicit limits, existential pair, linear null term and simultaneous relative test with zeros treated separately. |
| R21P2 | Addressed, §§5.3, 5.6: incomplete slab, complete metrics, inextendibility and sign tested separately. |
| R21P3 | Addressed, §§5.1–5.3: Bianchi and force, data distinction, infinite-volume cost. |
| R21P4 | Addressed, §5.7: v2 sign, symmetric hyperbolic energy estimate and common-law scope. |
| R21P5 | Addressed, §§1–5: names, transverse derivatives, numbered references and time frame distinctions. |
| R21P6 | Partial: static input audit and independent symbolic reduction here; replay/warning remain open. |
| R21P7 | Open release gate: this report covers one role; require the other matching role and human specialist. |

P12t.1 passes by the on-shell derivation; P12t.2 passes as weaker necessary tests; P12t.3 passes for the natural continuation only; P12t.4's opposite signs and silent rider pass with the improved speed requirement; P12t.5 passes as a fixed-base future-chart obstruction. These are checks of the mathematical leads in [16]–[18], not certifications of the underlying notes.

- **R1** partial (static audit, not replay). **R2** addressed for this classical normalization. **R3** addressed for (21), stronger uniform version fails. **R4** addressed by the slab, explicit extension sign failure and restricted impossibilities. **R5** addressed by the tensor split. **R6** full-sphere chart question not applicable to $\mathbb R^3$; analogous achronality and extension tests passed. **R7** separate joint construction warranted, not another cosmology classification. **R8** open, human review required. **R9** scope passes, no warp or detector inference. R10–R20 and R22 are other texts, with no disposition change here.
- **S10a** cosmology merger not applicable; **S10b** dictionary/scales addressed; **S10c** distinct finite-slab result, not a pipeline claim; **S10d** tested quantities distinguished; **S10e** template, notation and numbered references pass. **S12a** one independent role here, require both; **S12b** reduction and history supplied, no replay; **S12c** individual recheck here, human gate open. **S05a** analogous nonstationary reduction below, not a stationary rerun; **S08e** numbering passes. S01–04, S05b–d, S08a–d and the cosmology-specific S11a–b concern other hypotheses or sources. Those original items remain unchanged and their unrelated primary texts are unchecked here.

## 7. Independent reproducible calculation

I ran the following two blocks in isolated JavaScript evaluation, Bun 1.4.5, no imports, data files or network. Paste both blocks in order into `check.js` and run `bun check.js`. The first part computes **twice** the connection and **four times** Ricci from the coordinate metric, with integer polynomial arithmetic through the identity tests. The shift is an arbitrary scalar jet in order $t,x,y,z$; $w=\omega'$, $W=\omega''$. An overall exponential cancels from the connection before differentiation. The comparison is to a separate moving-frame expression with both $K,O$ doubled in code. The operational normal/null tests and axial identity throw on disagreement. The subsequent decimal calculations are floating-point checks of selected coefficients and inequalities, **not** a search for extrema, an actual wave solve or Lean.

```js
{
const I=[0,1,2,3], A=[1,2,3];
// Sparse integer polynomials. b has 1-jet c,d,e,f and symmetric Hessian g..p.
const add=(...xs)=>{const r={};for(const x of xs)for(const [k,c] of Object.entries(x)){
  r[k]=(r[k]??0n)+c;if(!r[k])delete r[k]}return r};
const prod=(...xs)=>xs.reduce((r,x)=>add(...Object.entries(r).flatMap(([k,c])=>
  Object.entries(x).map(([l,d])=>({[[...k,...l].sort().join('')]:c*d})))),{'':1n});
const n=k=>({'':BigInt(k)}), neg=x=>prod(n(-1),x), sub=(x,y)=>add(x,neg(y));
const b={b:1n}, w={w:1n}, sum=(S,h)=>add(...S.map(h)), dot=(S,h,g)=>sum(S,i=>prod(h(i),g(i)));
const next={b:'cdef',c:'ghij',d:'hklm',e:'ilno',f:'jmop',w:'W---'};
const D=(i,x)=>add(...Object.entries(x).flatMap(([k,c])=>[...k].map((a,j)=>{
  const d=next[a][i];return d==='-'?{}:prod({[k.slice(0,j)+k.slice(j+1)]:c},{[d]:1n})})));
const mat=h=>I.map(i=>I.map(j=>h(i,j))), unit=(i,j)=>n(i===j?1:0), b2=prod(b,b);
const g=mat((i,j)=>!i&&!j?sub(b2,n(1)):i+j===1?neg(b):unit(i,j));
const inv=mat((i,j)=>!i&&!j?n(-1):i+j===1?neg(b):i===1&&j===1?sub(n(1),b2):unit(i,j));
const toFrame=mat((i,j)=>i===0&&j===1?b:unit(i,j));
function check(x){if(Object.keys(x).length)throw Error('nonzero '+Object.keys(x).join(','))}
function run(u){
  // g physical = exp(2 omega) g; u = omega'. Exponential cancels in 2 Gamma.
  const dg=(i,j,k)=>add(D(i,g[j][k]),i===0?prod(n(2),u,g[j][k]):{});
  const C=I.map(k=>mat((i,j)=>dot(I,l=>inv[k][l],l=>sub(add(dg(i,j,l),dg(j,i,l)),dg(l,i,j)))));
  const R=mat((i,j)=>sum(I,k=>add(prod(n(2),sub(D(k,C[k][i][j]),D(j,C[k][i][k]))),
    sum(I,l=>sub(prod(C[k][i][j],C[l][k][l]),prod(C[k][i][l],C[l][j][k]))))));
  const T=mat((i,j)=>sum(I,k=>sum(I,l=>prod(toFrame[i][k],toFrame[j][l],R[k][l]))));
  const N=x=>add(D(0,x),prod(b,D(1,x))), theta=D(1,b), up=D(0,u);
  const K=mat((i,j)=>add(j===1?D(i,b):{},i===1?D(j,b):{})); // twice K
  const O=mat((i,j)=>sub(K[i][j],j===1?prod(n(2),D(i,b)):{})); // twice O
  const nn=add(prod(n(-4),N(theta)),neg(sum(A,i=>sum(A,j=>prod(K[i][j],K[j][i])))),
    prod(n(-12),up),prod(n(-4),theta,u));
  const ni=i=>sub(prod(n(2),sum(A,j=>D(j,K[i][j]))),prod(n(4),D(i,theta)));
  const ij=(i,j)=>add(prod(n(2),N(K[i][j])),sum(A,k=>sub(prod(K[i][k],O[k][j]),prod(O[i][k],K[k][j]))),
    prod(n(2),theta,K[i][j]),prod(n(4),u,K[i][j]),prod(n(4),unit(i,j),add(up,prod(theta,u),prod(n(2),u,u))));
  for(const i of I)for(const j of I)check(sub(T[i][j],i&&j?ij(i,j):i+j?ni(i+j):nn));
  const grad=sum([2,3],i=>prod(D(i,b),D(i,b))), lap=sum([2,3],i=>D(i,D(i,b)));
  if(!Object.keys(u).length){
    check(add(T[0][0],sum(A,i=>T[i][i]),prod(n(2),grad)));
    for(const s of [-1,1])check(add(T[0][0],T[1][1],prod(n(2*s),T[0][1]),prod(n(4),grad),prod(n(-4*s),lap)));
  }
  // Axial midpoint: b_xx = b_y = b_z = 0; formula below also permits b_xx != 0.
  const axial=sub(R[1][1],prod(n(4),add(N(theta),prod(theta,theta),up,prod(n(2),u,u),prod(n(3),u,theta))));
  check(add(axial,prod(n(2),grad)));
  console.log('16 Ricci identities; axial + transverse correction OK; conformal:',u===w);
}
run({});run(w);
const a=.001,o=.89975,p=1/(1+Math.exp(8/3)),v=p*(1-p)*160/9,
  d=p*(1-p)*((1-2*p)*(160/9)**2-3328/27), dl=14/240*(13/15*(160/9)**2-3328/27);
const pr=(...x)=>console.log(x.map(y=>y.toPrecision(9)).join(' '));
pr(o*o*d-2*a*o*v, a*a/(32*.8995**2*(d+v/17.25)+62*(1-p)*a*a),2*o*o*d-6*a*o*v);
pr(2*.899**2*dl-.012,1.002**2*9*1700+6*a*a,17*6**6/Math.E**4, .5+Math.sqrt(10)*(3+4*Math.sqrt(3)));
const h=a*a/(32*(1+1e36));
for(const [m,e] of [[7.2e-8,Math.E*Math.sqrt(3)*a],[2.25e-9,8e-5],[5e-13,Math.sqrt(h)]]){
  const r=m/1e4;pr(e*r*r/(476*Math.E),Math.sqrt(200)/r,(240-m)/Math.sqrt(m*(480-3*m)));
}
const r=5e-17;pr(230/Math.sqrt(r)*Math.exp(33e-6),h,Math.sqrt(h),Math.sqrt(h)*Math.exp(-4/3)*r*r/1920,Math.sqrt(h)*Math.exp(-4/3)*r*r/2560);
}
```

```js
{
const a=1e-3,m=5e-13,C=1e18,L=3e17,r=m/1e4,h=a*a/(32*(1+C*C)),e=Math.sqrt(h),t=Math.sqrt(190**2-.5),d=a/2+4*t*(1-a*t);
const B=3*a*a/(.879**4*L*L),K=(16*m*m+8*m/35)/(L*L),V=e/(Math.E*L),D=2*V/(r*L)**2;
console.log(...[d,a*a/(32*(1+615**2)),B,K,V,D,D/V,m*L,e*r*r/(4*Math.E*(120-m))].map(x=>x.toPrecision(9)));
}
```

Observed output, in order:

```text
16 Ricci identities; axial + transverse correction OK; conformal: false
16 Ricci identities; axial + transverse correction OK; conformal: true
7.45960439 4.16219430e-9 14.9172654
14.1928255 15361.2612 14527.0856 31.8957353
1.88633432e-28 1.96418550e+12 40824.8290
3.13006667e-33 6.28539361e+13 230940.108
3.41557310e-58 2.82842712e+17 15491933.4
3.25279853e+10 3.12500000e-44 1.76776695e-22 6.06742591e-59 4.55056943e-59
615.597237 8.26225590e-14 5.58371502e-41 1.26984127e-48 2.16775040e-40 1.92688924e-42 0.00888888889 150000.000 3.38710999e-58
```

The Boolean indicates whether a variable conformal derivative was included, not whether a check failed. Rows 3–4 show two transverse quantities and the axial linear coefficient, then four conservative constants. Rows 5–7 give the loose signal upper estimate, central length threshold and rider factor at two **ceiling values** and one sufficient choice. Row 8 gives the energy bound, pair and two lower amplitudes. Row 9 gives the selector sample, conservative $h$ ceiling, four Planck-scaled magnitudes, relative ratio, point gap and tighter signal upper estimate.

## 8. Numbered sources and hypothesis checks

1. [Pinned Mathlib SmoothTransition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150), `expNegInvGlue`, `contDiff`, `Real.smoothTransition`: zero for nonpositive input to the glue; the quotient and complementary wall in (3) match.
2. Nashed–Nojiri [v2 §II (3)](https://arxiv.org/html/2402.12860v2#S2.E3), [v1 §II (3)](https://arxiv.org/html/2402.12860v1#S2.E3), [v2 §III (14)–(22)](https://arxiv.org/html/2402.12860v2#S3): minus rather than plus covariant-metric variation in v2. With the plus scalar action, zero multipliers and potential, inserting $2\mathcal G=M_*^2G$ in (16) and tracing gives $A_{(ij)}=-M_*^2\operatorname{Ric}_{ij}$ as in (20). Opposite coefficient sign, not opposite energy. The inverse diagonal denominators in (15) are nonzero here. One can bypass the printed multiplier term in (19) entirely by setting multipliers to zero in (16); no use of their fluctuation conclusions.
3. Bär [v2 §1.1, p. 2](https://arxiv.org/pdf/1310.0738v2#page=2), [Definition 5.1, Example 5.2, Theorem 5.3, Corollary 5.4 (12), Theorem 5.6, pp. 19–23](https://arxiv.org/pdf/1310.0738v2#page=19). With past timelike gradient of $t$ the covector cone is the one containing $dt$. The five-row least eigenvalue is $\xi_0+b\xi_1-|\boldsymbol\xi|$. Global hyperbolicity, smooth spacelike Cauchy slice, symmetric symbol and smooth data suffice; the defect propagates homogeneously. The slice energy estimate on $J^-(p)$ up to each time strictly before the tip, not just the closed-support inclusion, forces a nonzero intermediate source for a nonzero difference. No novel propagation principle is required.
4. [Alcubierre, pp. 4–5 and 8, (2)–(10), (18)–(19)](https://arxiv.org/pdf/gr-qc/0009013#page=4): ADM shift and normal agree, extrinsic curvature sign opposite; moving tanh wall and density divided by $8\pi$ in $G_N=1$ units. The stationary cutoff and finite pulse differ.
5. [Low v1, pp. 2–5, (2.2), (2.3), Theorem 2.4, Corollary 2.5 and following paragraph, §4 Corollary 4.1](https://arxiv.org/pdf/gr-qc/9812067v1#page=2): fixed evolution and comparison off $J^+(p)\cap\Sigma$. The printed projected constraint sources do not specify all scalar data. No inference of uniqueness from them or application of a maximal-development theorem to the four slabs.
6. [Positive pulse, pinned export](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/proofs/positive-pulse-realization), [Challenge](../proofs/positive-pulse-realization/Challenge.lean#L198-L240), [Main](../proofs/positive-pulse-realization/src/Main.lean#L7170-L7238), [receipt 177](../proofs/positive-pulse-realization/receipts.json); locators in §6.1 above.
7. [Galloway–Ling–Sbierski v4, §1 Theorem 1](https://arxiv.org/html/1704.00353v4#Thminnercustomthm1): smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic, for same-dimensional $C^0$ extensions; applies only after the completeness argument here.
8. [Intrinsic mission, pinned export](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/proofs/intrinsic-causal-mission), [Challenge](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [Main](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960), [receipt 162](../proofs/intrinsic-causal-mission/receipts.json).
9. [First correctness report](positive-pulse-realization.review.md), “Requests and dispositions” and “Additional necessary bounds”. Earlier evidence only; I did not execute its code.
10. [First physical-relevance report](positive-pulse-realization.review2.md), “How small is this witness?”, “What happens at the cuts?” and “Requests and dispositions”. Earlier evidence only; I did not execute its code.
11. [Archive procedure, “What the archive establishes”](../proofs.md#what-the-archive-establishes), SHA-256 `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb`. Selected unsigned historical records, not a dependency-cache attestation.
12. [Kunzinger–Steinbauer–Vickers v2, Theorem 1.1, Remark 1.2(a)–(b) and ensuing curvature conventions](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1). Local Lipschitz null field test reduces to pointwise convergence at $C^2$; compact achronal spacelike codimension two, past timelike averaged mean curvature, noncompact Cauchy hypersurface, **future null** incompleteness.
13. [Log 002, six-draft requests](../../logs/002-six-draft-review.md), S01–S12; not a review of this draft.
14. [Log 003, R1–9 and consolidation](../../logs/003-review-requests.md), especially the separate finite-slab track.
15. [Log 011, lines 63–76](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#re-screen-and-request-register), numbered-request crosswalk including S10d–e.
16. [Log 012, lines 117–128](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md), P12t.1–3 and original R21M/P requests.
17. [Log 027, line 25](../../logs/027-finite-shifts-and-transported-clocks.md), P12t.4–5; internal scratch artifacts themselves unchecked.
18. [Log 029, lines 18–22 and common gates](../../logs/029-draft-and-request-reconciliation.md), v1 digest and adverse reports. Their earlier verdicts remain historical; this report does not clear submission.
