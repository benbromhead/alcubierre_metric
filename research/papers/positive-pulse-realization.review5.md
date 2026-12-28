<!-- review: correctness 939c8f749dc31a66d266e2c33c00bb84009ae1f65a7710eeb26467333257ef71 -->
# R21 · Correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

**Role:** independent adversarial correctness agent, report 5. **Reviewed [v3](positive-pulse-realization.md) SHA-256:** `939c8f749dc31a66d266e2c33c00bb84009ae1f65a7710eeb26467333257ef71`. **Agent verdict: pass the scoped mathematical claims, with a minor quantifier clarification; hold external submission.** Not peer review, a comparator rerun or specialist approval.

## Abstract

On $(-1,121)\times\mathbb R^3$, $a=10^{-3}$, $\rho=\mu/10^4$, I recover the drift ceilings $7.2\times10^{-8}$ (joint tuple) and $2.25\times10^{-9}$ (entry budget), the whole-target selector cost and the two sharp closed-aperture thresholds. A further center test lowers the universal on-point ceiling to **$6.5\times10^{-29}$** in the same field units, without contradicting v3. The specified all-time linear waves before trimming support the analytical choice $\mu=5\times10^{-13}$, $h\simeq3.125\times10^{-44}$, $\epsilon=\sqrt h$. At $L/\ell_P=3\times10^{17}$ the central ratio is $2/225$; the uniform relative tests still fail. The natural metrics are causally complete but do not continue the positive source. Separately, the journal's weighted estimate supports $h=10^{-22},\epsilon=10^{-5}$, **a different law**, and a quadratic order for the best small-drift response. Neither numerical choice, the aperture estimates, nor any extension is a new certified output.

## 1. Findings and notation

Equation numbers refer to v3. References [1]–[15] retain its numbering.

- **R21v3M1 — minor, §3, “Independent arrival test”.** Put “for $m\ge0$” directly on the projection from actual causal curves to `Mixed`. The intended settings and immediately following bound already obey this. Read without the restriction, the projection is false; see §2 below. No root change.
- **R21v3M2 — additional bound, §§3, 5.4.** Testing the off field just after launch is stronger than testing it at launch. The improvement in §4 below is optional; the printed ceilings are valid, not maxima.
- **R21v3M3 — journal only, [16].** P12t.14, .15 and .15a pass under the explicit pre-trim evolution and normalization. Specify the comparator for “more than 34 times” as **(12) with the 615 test**, not merely $h=\epsilon^2$. The latter equality is neither imposed by 177 nor sufficient to deduce that numerical ratio.
- **R21v3M4 — release hold.** Static public evidence through v2 checks out. Original build evidence, independent clean replay, warning reconciliation, an independent same-v3 physics assessment and a human specialist decision are separate gates. No approval transfers from v1 or v2.

| Symbol | Meaning |
|---|---|
| $t,\mathbf x=(x,y,z),r$ | chart time, position, distance from spatial origin |
| $A,B,d_A,e_1$ | spatial marks $(-100,0,0),(20,0,0)$, distance to $A$, longitudinal unit vector |
| $S,I,f,b$ | smooth transition, cumulative pulse, stationary cutoff, $mI'f$ |
| $m,\mu,\rho,a$ | generic drift, on drift, packet radius, positive conformal slope magnitude |
| $s,\sigma,m_s$ | setting sign, polarity, drift $0$ or $\mu$ selected by $s$ |
| $j,g,\Omega,F,N$ | operational metric, Einstein metric, scale, $\Omega^{-2}$, $\partial_t+b\partial_x$ |
| $D_m,\mathcal R_m,G$ | divergence wave operator of $j_m$, coordinate Ricci of $g_m$, Einstein tensor operator |
| $\Phi,q,\chi,u_s,U,\psi,v$ | material fields, unsigned and signed selector, unsigned probes, flat reference, loaded probe, launch bump |
| $H,h,\epsilon,C$ | material block, selector coefficient, probe magnitude coefficient, common first-partial bound in (12) |
| $T,\mathbf X,w,\mathbf Y,J$ | observation time and position, intermediate time and position, scalar drift increment |
| $R,\mathcal D,t_+,\delta_{\rm obs}$ | launch-ball radius, cumulative path drift, $120-\mu$, closed aperture radius |
| $d,V,Z,Y$ | field under the energy estimate, $Nd$, $\nabla d$, derivative rows $(V,Z)$ |
| $l,\varpi,M,E_2,\lambda,E_\lambda$ | Sobolev grade, radial integration variable, shift derivative cap, unweighted energy norm, journal length weight, weighted norm |
| $K,O,\theta,\omega$ | deformation, frame rotation, $b_x$, $\log\Omega$ |
| $\mathcal P,T_E,\mathcal B_E$ | kinetic pullback, Einstein kinetic stress, specified Einstein residual |
| $L,\ell_P,M_*,\mathscr L,\zeta$ | chart length unit, Planck length, reduced Planck mass, $L/\ell_P$, test tolerance |

## 2. Quantifiers, propagation and construction

**Statement.** [6] `Challenge` 8–48, 50–135, 140–185, 198–240: the cutoff is smooth on the real line with range constrained on nonnegative radii, not assumed decreasing. Comparison is for arbitrary globally smooth pairs with equal value and time derivative **as functions** on the launch slice, $m\ge0$, $0<T\le120$. Existence allows **all real** $m$ but zero displacement and compact smooth velocity; the function is global, the equation only on the open slab. The last conjunct fixes the displayed profiles and **one** tuple before both Booleans. `Inputs` is supplied by the proof. Its reference formula requires $d_A>0$ and $0<t\le120$; the root does not fix the exterior continuation, tie the loadings or assert that a full signed wave is radial. `Loaded` is a pullback, an entrywise derivative at fixed material point and two divergences on the slab, not six Euler–Lagrange equations. It is the material block which has `PosDef` at every material point and every selector argument. Only the **lower** side of (10), not (10a), is a root bound.

**Comparison.** Inverting the $t,x$ block gives determinant $-1$ and inverse entries $-1,-b,1-b^2$. For a difference $d$, $NV=\operatorname{div}Z-b_xV-D_md$ and $NZ=\nabla V-Z_1\nabla b$. The free terms cancel against $-\operatorname{div}(VZ)$ in (5). The absolute value of $\mathcal E-V^2-Z_1^2$ is at most $\mathcal E$; each transverse product and $dV$ costs at most another $\mathcal E$. For nonnegative left and right overshoots $l_-,l_+$ the transported gap derivative is
$$
-2(T-w)-2l_-(mI'-b)-2l_+ b.
$$
The two endpoint squares are $C^1$, even at segment collapse. The spatial gradient norm of the gap is at most $2(T-w)$ inside, and $|VZ|\le\mathcal E$. Hence the squared positive-part weight contributes no positive flux. If the intermediate witness is absent, the weighted forcing vanishes. The base has zero spatial derivatives by equal data, the sides and tip zero weight. The damping $2+3B_1$ leaves at least one unit of bulk energy with negative sign. Vertical approach to the tip uses continuity, not a timelike vertical path for arbitrary shifts. There is no requirement that a path realize the increment in (2).

**Linear evolution.** Projected multiplication is convolution; differentiating the first row of (6) uses $\partial_\alpha Z_1=\partial_1 Z_\alpha$ before estimating transport. The symmetric free derivative pair cancels in the real pairing; the displacement–velocity term is bounded, not skew. Spatial differentiation commutes with projection. The integer-grade recurrence is exact for the stated weights. After commuting the differentiated transport, every remaining product has a differentiated smooth coefficient in Fourier $\ell^1$ and at most the current grade on the state. The form bound loses no grade, the operator bound loses one. Regarding the projections as forced unprojected systems, the discarded operator tail therefore needs $l+2$, the initial tail $l+1$. Uniform energy bounds forward and backward for fixed data suffice for the $O_l((n+1)^{-1})$ Cauchy estimate. Higher grades give summability after polynomial weights, and the evolution equations inductively control time derivatives; bare $L^2$ convergence would not do so.

The first time multiplier is supported in $[-2.5,122.5]$ inside the smooth strip and equals one on $[-2,122]$ **before** comparison. In the collar the flat cone stays above $R_0$ and below $D_{\rm box}+122<2D_{\rm box}-R_0$, hence misses the periodic copies and the wall. Time times the periodized velocity matches both initial data and vanishes there. Dilation by a negative query time also multiplies the flat residual by the square of the dilation; this does not require comparison at negative drift. The second time window leaves space for a smooth spatial join. Neither the truncation of modes nor a global uniform translate supplies this collar.

**Fields and cancellation.** Angular integration in (7) kills the spherical Laplacian, with polar boundary factor $\sin$ and periodic azimuth. The normalization in [6] Main 2487, 2557, 2573, 2590, 2721–23, 2912 puts $1/(4\pi)$ in the seed. On the buffer $r+t<165$, $y+t>56$, $y-t<-56$; the primitive difference divided by two is $1-at$. Affinity of $\Omega$ removes the extra $\Omega''q$ term. At launch the velocity is zero on the specified strip and exterior, and $-a$ at spatial $(0,20,0)$. In (8) the odd integrand has an even primitive; the even radial lift is smooth by iterating the integral formula for radial derivative divided by radius. This proves the flat equation at the center by continuity. The representation is pre-trim or on-slab, not an all-time formula for the final field.

The flat residual of the difference of the two probes is confined in the slab to $100\le t\le101$, $r\le18$. Its reach before 121 has $r<39$; the strict $41,43$ and $100,99$ buffers give equality of **germs** or a locally constant selector. Thus either the curvature and both gradient squares coincide or the gate is flat at the loaded sign. This gives the entrywise selector force, not just a traced cancellation. The shifted selector equation holds because its gradient vanishes locally where the shift can act; $\Omega^2F=1$ gives the probe density. The gate interpolates two squares, not a square of a mixture. The spacetime trim is one on the required plateau and on all potentially nonzero slab germs ($121^2+400^2<500^2-1$).

**Transfer and thresholds.** A uniform translate solves the uniform-shift equation only. A discrepancy requires a pulse-time residual outside the open core and inside the incoming reach of the packet. Throughout the closed aperture, $0\le\delta_{\rm obs}\le\mu$, the outgoing bound becomes
$$
\|B-\mathbf Y-Je_1\|\le T-w+\|\mathbf X-B\|\le120-w.
$$
Together with the incoming inequality this gives $-1\le x\le5/2$, $20-x-J\ge33/2$ and $r^2\le25/4+400-(33/2)^2=134<289$. The contradiction includes the boundary. At the receiver the sample prefactor cancels only for positive time and distance. The first-response infima **from launch** are $120-m_s-\rho$, with zero at contact; at $t_+$ the point $(-220,0,0)$ is silent by flat agreement although it has the same $d_A$ as $B$. Neither an all-time silence statement nor on-field radiality survives.

At the aperture the upper endpoint exceeds $\rho$ and the distance is positive. Signed on positivity is equivalent to lower endpoint $<\rho$. The maximum on mismatch is $\delta_{\rm obs}$ and the minimum off mismatch $\mu-\delta_{\rm obs}$, both attained at $(t_++\delta_{\rm obs},B)$. Thus on requires **strictly** $\delta_{\rm obs}<\rho$; off requires $\delta_{\rm obs}\le\mu-\rho$. At the first equality on vanishes at contact, at the second off still vanishes; radius $\mu$ includes the nonzero off point. For $\delta_{\rm obs}\le\rho/4$ the included interval $[\rho/4,\rho/2]$ has first moment $3\rho^2/32$, versus $\rho^2/8$ at the on point using $[0,\rho/2]$. Dividing by at most 240 gives 2560 and 1920 respectively. Nonnegative unit mass preserves the first bound, with a point mass allowed at zero radius; neither signed tests nor necessity for a particular average follows.

**R21v3M1.** With $m\ge0$ and the stated endpoints, integrate $|\dot{\mathbf x}-be_1|\le1$ and use the reverse triangle inequality for the transverse radii. The integrated continuous drift has the required derivative even if the velocity inequality holds only almost everywhere. The subinterval upper and core equalities use the pulse and cutoff. If one imported the all-real drift quantifier from existence, $m=-1/2$ gives the actual null axial path $x=-100+t-I(t)/2$ arriving at $120.5$ inside the slab, while `Mixed` would demand $0\le\Delta\mathcal D\le-1/2$ on $[100,101]$. For the intended range the endpoint inequality gives $T\ge120-R-m$; negative $R$ would break this since the squared launch condition admits the point ray at $R=-1,m=0$. The axis attains the two point minima and the off-ball exclusion follows from $120-\mu/2<120-\rho$. These are independent of the distributed response infima.

## 3. Source and tensor checks

In $(-+++)$, $c_{\rm light}=\hbar=1$, $\ell_P^2=G_{\rm N}$, $M_*^2=(8\pi\ell_P^2)^{-1}$, there are four identity material scalars, one selector and one probe. The scalar term is $-M_*^2/2$ times the positive target form contracted with $g^{-1}$ and the volume density. No potential, cosmological term, anomaly, finite curvature counterterm, free conformal species count, quantum state, renormalization scheme or reduction of order is used. Restoring $L^2g$ gives curvature scale $L^{-2}$ and stress $M_*^2/L^2$, i.e. dimensionless orthonormal $G$ times $1/(8\pi\mathscr L^2)$ in Planck density units. A local probe increment at fixed other fields is canonically scaled by $M_*\sqrt F$.

Trace reversal gives $T_E/M_*^2=\mathcal P-g\operatorname{tr}_g\mathcal P/2$, hence $\mathcal P=\mathcal R_m$ in four dimensions. In its divergence the Hessian on the last gradient cancels the two half-trace Hessian terms. The target derivative of the trace supplies the force in (15), including $-F'(\Phi^0)(\partial\psi)^2/2$. Vanishing auxiliary equations and contracted Bianchi give the remaining four coefficients because $d\Phi$ is invertible. Varying after fixing the chart could lose them. This is an on-shell check, not nonlinear well-posedness. Outside the wall the density $3M_*^2a^2/(L^2\Omega^4)$ has infinite proper-volume integral on each slab slice, not a finite apparatus or ADM mass.

From $[N,e_\alpha]=-b_\alpha e_1$, Koszul gives the symmetric $K$ and antisymmetric $O$ of §5.3. In (16) $\operatorname{tr}K^2=b_x^2+|\nabla_\perp b|^2/2$, $\operatorname{tr}(KO-OK)=0$. For a transverse index $\alpha$, the spatial $1\alpha$ entry is $Nb_\alpha/2+b_x b_\alpha$ before conformal correction. In (18) the additions are $-3\omega''-\theta\omega'$ normal, zero mixed, and $2\omega'K+(\omega''+\theta\omega'+2\omega'^2)\mathrm{Id}$ spatial. In particular
$$
\mathcal R_{m,11}=N b_x+b_x^2-|\nabla_\perp b|^2/2+\omega''+2\omega'^2+3b_x\omega'.
$$
Section 8 below independently reduces the coordinate metric to **all 16** entries for general shift jets. At the transverse midpoint event the normal and plus-null operational samples are $-4\mu^2,-16\mu^2-8\mu/35$. The latter gains $4a^2/\Omega^2$ in $g$ for that same vector, before dividing by $\Omega^2$ for Einstein unit-time normalization. These are samples, not extrema.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each material, selector and probe stress in $g$, and $T_E$, slab or evaluated off shell on the continuation | yes | yes | yes | yes |
| $G[g_0],G[g_\mu]$ on the slab | yes | yes | yes | yes |
| $G[j_0]$ on slab or natural continuation | yes | yes | yes | yes |
| $G[j_\mu]$ on slab or natural continuation | no | no | no | no |
| $G[g_0],G[g_\mu]$ on natural continuation | no | no | no | no |
| $\mathcal B_E=G[g]-T_E/M_*^2$ on the slab (zero) | yes | yes | yes | yes |
| Same residual for the continued metrics and prescribed fields | no | no | no | no |
| Separate operational source, quantum contribution or unspecified split residual | unknown | unknown | unknown | unknown |

“No” means somewhere. After pointwise diagonalization each kinetic square gives a nonnegative null and trace-reversed timelike square, and observer density at least flux magnitude by $2|xy|\le x^2+y^2$. Sums preserve causal flux, not necessarily separate conservation. A negative null contraction excludes the other tests by timelike limits and trace invariance on nulls. At the negative continuation event subtracting the kinetic stress can only lower the null value. **A subtraction from $G$ is a residual, not realized matter absent a separate realization.**

## 4. Necessary bounds and constructive estimates

**Wall.** The log-odds derivatives at $1/4$ are $160/9,-3328/27$. The exponential bracket in §5.4 uses a tail ratio $\le1/3$ after term seven. The displayed lower bound for $d_*=S''(1/4)$ exceeds $8.7879$. The slope estimate uses $(1-z_*^2)^2+4z_*^2=(1+z_*^2)^2$ and attains 2 at the midpoint. Thus $2\mu<1$. At time 100.25 and $y=17.5$ on the transverse axis, the $xx+yy$ sum before conformal correction is $b b_{xx}$; the scaled mixed component is $-\mu C_{\rm w}$ with $C_{\rm w}\simeq7.45960439$. At 100.5 and $y=17.25$, the background on the **moving** pair $(N,e_1)$ contributes $ba^2/0.8995^2$; the entry budget costs a factor $1+b$. I obtain $D_*\simeq9.27951401$ and the second transverse recipe bound $4.1622\times10^{-9}$ approximately. Here $d_A>t+\mu+\rho$ excludes both probe germs. Thus $\partial_cH(p,0)=2(\mathcal R_\mu-\mathcal R_0)$ need not vanish, and division by $M_*\sqrt h$ can amplify it. Length rescaling alone is not a weak-interaction test.

At 100.25 and $x=17.5$ on axis, $b_{xx}=0,b_{tx}=-2\mu d_*,b_x=-2\mu v_*$ give (20). The conservative linear coefficient exceeds $14.19$ before allowing $-16\mu$. First $B_{\rm w}>5.9$, so the positive spatial pullback forces $\mu<2\times10^{-7}$; then $B_{\rm w}>13.89$. This excludes a large quadratic branch. Testing a **spacelike** vector needs strict pullback positivity, not just NEC. The two drift ceilings follow from $a^2/13.89$ and $a^2/(32\cdot13.89)$ respectively. Launch gives $\epsilon/e<\sqrt3a$, and the selector at $y=10.5$ costs $C\ge1.9785$ for (12). Row 2 of the numerical output checks all three signal ceilings including the close $3.14\times10^{-33}$ rounding.

**R21v3M2 — stronger universal test, not in v3 or [6].** For *every* joint tuple, comparison with $m=0$ gives $u_-=U$ through time 120. At fixed $t>0$ let $d_A\downarrow0$ in `kirchhoff`: the integral divided by $2d_A$ averages $\varpi v(\varpi)$ on $[t-d_A,t+d_A]$ for small enough $d_A$. Continuity gives $u_-(t,A)=t v(t)$ on an open time interval around $t_0=\sqrt{2/3}\,\rho$. Differentiate **this identity**, not the formal zero-radius quotient. At $t_0$, $1-t_0^2/\rho^2=1/3$ and $\partial_tu_-=-11e^{-3}$. From (4) in the off setting, multiplying the $00$ slot by $\Omega^2$ gives $3a^2>\epsilon^2(\partial_tu_-)^2$, hence $\epsilon<\sqrt3 a e^3/11$.

At the on point the exact magnitude is $\epsilon\rho^2\int_0^1e^{-1/u}\,du/[4(120-\mu)]$ by substitution in (9). The tangent bound $1/u\ge3-9u/4$ gives integral at most $4(e^{-3/4}-e^{-3})/9$. Therefore
$$
|\psi(t_+,B)|<\frac{\sqrt3 a\rho^2}{4(120-\mu)}\frac{4(e^{9/4}-1)}{99}<6.5\times10^{-29}.
$$
Use $e^{9/4}<9.49$ (through degree seven plus $4/3$ times term eight), $\sqrt3<1.733$, $\rho<7.2\times10^{-12}$, $120-\mu>119$. No optimality or positive lower bound uniform over witnesses follows.

**Positivity and explicit loading.** On the affine band $\mathcal R_0=a^2F\operatorname{diag}(3,1,1,1)$; symmetry follows from the connection trace $4\partial_i\log\Omega$. Choose drift before the gradient bound. Off the band the background replacement costs nothing; the gradient subtractions are **not** windowed. The three scaled entry costs sum to at most $3a^2/32<a^2/8$. The quadratic form loses at most four times the latter, giving (13). On the slab $F$ has infimum $1/1.001^2$ and the full target minimum is $h$ for (12), attained in the selector direction. Over all target points the infimum is zero as $t\to-\infty$, not a singularity at a finite point. Inflating $C$ destroys any uniform lower guarantee on the loadings.

For exactly (7) and the stated trim, at the origin near $t_c=\sqrt{190^2-1/2}$ the trim and $\Omega$ are one. The common sphere taper factors out and polar integration gives $q=(1-at)S(190^2-t^2)$. Thus $|q_t|=a/2+4t_c(1-at_c)\simeq615.59724$. Even $189.99<t_c<190$ gives $>615$. The cap in (12) is then $h<8.27\times10^{-14},\epsilon<2.875\times10^{-7}$. This explains the $1.13\times10^{-35}$ ceiling **for that construction**, not for a free exterior extension or separate budgets.

For sufficiency the lower-half bound $5e^2u^{-4}e^{-1/u}$ on $|S''|$ peaks at $1280/e^2<200$; reflect. The shift Hessian and mixed derivative cost $402|m|,400|m|$, so $|N b_\alpha|\le1204|m|$ for $|m|\le1$. Counting products in (16) gives $1348,1608,1316$ times $|m|$. The conformal **frame** difference adds at most $12|\omega'||m|$. Transform both slots by $\partial_t=N-be_1$, including the basis error on the background: $9\cdot1700\cdot1.002^2+6a^2<16000$. The $10^{-12}$ tolerance works; half of it costs $8\times10^{-9}<a^2/32$.

For (20a), use **global homogeneous linear** evolution before the common trim [3], not an estimate on arbitrary time extensions. The five-row principal matrices are symmetric with least eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$ in the cone containing $dt$. The gradient defect obeys $N(Z-\nabla d)=-\nabla b\,(Z_1-\partial_xd)$, hence vanishes. Compact support on bounded strips justifies integration by parts. Log-odds differentiation gives $|S'''|\le17\cdot6^6/e^4<20000$; the radial composition adds at most $600/17+12/17^2$ before multiplication by $2\mu$. This fits $M=10^{-6}$.

The free derivative pair cancels. Uncommuted transport costs $M/2$ in the norm inequality, the transport commutator has total weight at most three, and the lower-order product at most four with block norm $\sqrt3 M$ by orthogonal outputs. Combining ten spatial multi-indices gives $1/2+\sqrt{10}(3+4\sqrt3)<33$ multiplying $M$, active for just one unit. The initial Hessian entry costs at most $[4(4/e)^4+2(2/e)^2]/\rho^2<20/\rho^2$; even $32/\rho^2$ for all ten rows and ball volume $<5\rho^3$ gives $E_2(0)<230/\sqrt\rho$. Inversion with the squared weight majorizing $(1+|\boldsymbol\xi|^2)^2/2$ gives embedding constant $1/(2\sqrt\pi)$, since the reciprocal majorant integrates to $2\pi^2$. The propagated norm is below $3.3\times10^{10}$. Consequently $|\partial_i\widetilde u_s|<2\times10^{11}$, $|\widetilde u_s|<10^{14}$ on $|t|\le500$; trimming adds at most $2000\cdot10^{14}$.

The seed costs $3$ and its spatial partials at most $300+760\cdot3=2580$. The time derivative of the sphere average requires the directional factor $\sqrt3$, retained in v3. With $\Omega\ge0.876$, $|\Omega'|\le0.249$, even using 2600, the weighted selector bound after quotient and trim is below $9\times10^6$. Thus $C=10^{18}$ covers all three families. The slab floor is $h\simeq3.125\times10^{-44}$; $\epsilon\simeq1.76777\times10^{-22}$. I recover $6.06\times10^{-59}<|\psi(t_+,B)|<3.39\times10^{-58}$ and signed average $>4.54\times10^{-59}$. The coarser outward replacements in v3 give $4.5499987\ldots\times10^{-59}$ for the latter lower estimate, so retaining 4.54 is prudent. These are inequalities from an analytical example, not sampled extrema or a numerical extraction from Lean.

## 5. Observers, derivatives and continuations

Reflection at fixed setting changes the signed field, not stress. Changing setting instead flips data even at spatial $(0,20,0)$, causally accessible to $B$ in $20\sqrt2$ before the pulse. Neither comparison is a late command after an identical past. The operational proper increment is $L\,dt$ at a mark or along the normal, $L\sqrt{1-b^2}\,dt$ at an interior fixed coordinate; Einstein increments gain $\Omega$. The point-time gaps are $L\mu$ and $L\mu(0.88+a\mu/2)$. For the rider $V_{\rm r}T_{\rm r}=120-\mu$, its pulse path stays in the core, and $(240-\mu)/\sqrt{\mu(480-3\mu)}>40000$ even with the weaker printed drift bound. Both lower limits are $\mu/2>\rho$ at arrival, so no reading survives there. This is not a universal speed bound on riders or a detector model.

At the nonzero launch center the absolute derivatives in Planck units are $\epsilon/(e\mathscr L)$ and $2\epsilon/(e\rho^2\mathscr L^3)$. Their ratio is $2/(\rho\mathscr L)^2$. The two other thresholds in (21) use the off normal supremum $3a^2/0.879^4$ before scaling and the operational null magnitude $16\mu^2+8\mu/35$ dominating the normal. The 1% relative criterion alone requires $\mathscr L>1.96\times10^{12}$ universally, $>6.28\times10^{13}$ for the entry recipe and $\ge\sqrt{200}/(5\times10^{-17})$ in (20a). At $3\times10^{17}$ the radius is 15 Planck lengths, aperture 3.75, point gap 150000 Planck times. All tests hold together; see §8 for absolute values. The selector taper width at launch is $L/(190+\sqrt{190^2-1})$.

Excluding zeros does not cure either relative failure. Inside the packet $u=1-d_A^2/\rho^2\downarrow0$ gives $v''/v=(1-2u)(u')^2/u^4+u''/u^2$ with $|u'|\to2/\rho$. Independently, on the transverse axis at fixed interior pulse time $\mathcal W=G[j_\mu](N,N)\propto-S'(18-y)^2$. The log derivative in $18-y$ has leading term $2/(18-y)^2$ and derivative $O((18-y)^{-3})$, so $\mathcal W_{yy}/\mathcal W\sim4/(18-y)^4$. No finite rescaling controls either supremum. This is a specified operational scalar, not a result for all Einstein-frame stress derivatives or an effective-theory expansion.

**Domain.** All spatial points are present. Timelike $dt$ and bounded spatial speed on compact time bands give a spatial limit at any finite interior limiting time, hence Cauchy slices. Every subsegment of the axial null path saturates $\Delta x\le\Delta t+m_s\Delta I$, impossible for a timelike competitor. The local translation where needed gives affine elements $dt,\Omega^2dt$. Both cuts are at finite affine parameter; the slab is incomplete and smoothly extendible. The whole line in the specified extension is complete and achronal.

For **all causal geodesics**, bounded connection and speed on compact strips bound the coordinate-time derivative of the log time velocity. Thus the velocity remains bounded and the positive time component stays away from zero, allowing ODE continuation. In shift-free tails, for scale $A_{\rm tail}=1$ or $\Omega$, conserved spatial momentum gives affine density $A_{\rm tail}^2/\sqrt{|\mathbf P_{\rm tail}|^2+\kappa_{\rm tail}A_{\rm tail}^2}$ with $\kappa_{\rm tail}=1,0$ for unit timelike and null respectively, nonzero null momentum. This is bounded below for each geodesic because the scale is bounded below. The two tails are causally complete. Only now does [7] give same-dimensional $C^0$ inextendibility for the smooth time-oriented globally hyperbolic timelike-complete metrics. No spacelike-completeness or full coupled-development conclusion is needed.

At 123.25 I get $4(\Omega'/\Omega)^2-2\Omega''/\Omega\simeq-2.483516$ in both settings. The affine axial integral has vanishing boundary term $[-2\Omega'/\Omega^3]$ and remainder $-2\int(\Omega')^2/\Omega^4\,dt<0$, convergent by both tails; operational curvature is zero on that line. Beyond 124 outside the trim, the identity fields still contribute while the metric is flat. This continuation cannot carry the positive source; it is not a loaded ANEC counterexample.

For retained future flat cones, conformal null Ricci on a flat affine ray is $2U_{\rm inv}''/U_{\rm inv}$ even with spatial dependence. Convexity and matching value and slope at 121 bound remaining affine length by $0.879^3/a=679.151439$ **in this chart**. Separately the Einstein launch sphere at 2000 has expansions $-0.001,-0.003$ in chart units, giving positive mean-curvature pairings $0.0005,0.0015$ in [12]. With time orientation, $C^2$ regularity, global null convergence, a noncompact Cauchy hypersurface and this compact spacelike sphere remaining achronal, future null incompleteness follows, not necessarily on the axis. Keeping the whole launch slice Cauchy suffices for the global slicing hypotheses. This is not a ban on other extensions, and the operational sphere is not trapped.

## 6. Separate journal assessment — R21v3M3

[16] **only**, lines 41–80 including final LF, SHA-256 `990de9729da6b4c1ff89602b630c606581dea43841864865844fcb6ca521eeb0`. No dependency on any other part of the growing journal. These are not v3 claims or amendments to [6].

**P12t.14.** For $0<\mu\le1.9\times10^{-12}$ the more conservative radial third-derivative allowance gives at most $7.63\times10^{-8}<M$. The support and constraint argument of §4 applies to both whole-time pre-trim waves. With $\lambda=\rho/4<1$, in the commutator term with $j_c\ge1$ derivatives on transport coefficient the leftover weight is $\lambda^{j_c-1}$, and in the zeroth-order term with $j_c\ge0$ it is $\lambda^{j_c}$. Both are at most one. There is no lost $1/\lambda$; the undifferentiated transport is integrated by parts. Thus the same $33M$ norm exponent works for the ten weighted multi-indices. The initial zero-, first- and second-order bounds after multiplying by corresponding powers of $\rho$ are $1/e,1.1,20$. Hence
$$
E_\lambda/\rho^{3/2}\le e^{33M}\sqrt{(4\pi/3)(e^{-2}+3(1.1/4)^2+6(20/16)^2)}<6.4.
$$
The weighted squared symbol dominates $(1+\lambda^2|\boldsymbol\xi|^2)^2/2$. For the field itself, the spatial-gradient rows through order one control $|\boldsymbol\xi|^2(1+\lambda^2|\boldsymbol\xi|^2)|\widehat d|^2$. Its reciprocal weight is integrable in three dimensions, including at zero: $4\pi\int_0^\infty(1+\lambda^2\varpi^2)^{-1}d\varpi=2\pi^2/\lambda$. Compact spatial support excludes an undetected constant mode. Unitary inversion gives $\|Y\|_\infty<14.45$ and $\|d\|_\infty<3.62\rho$. The extra $|b|\le2\mu$ in time differentiation and trim cost $\le8000\rho$ easily fit 17. No analogous uniform higher-derivative claim follows.

**P12t.15.** Keeping the specified selector extension, the weighted bound is below $10^7$ as checked above. For $h=10^{-22},\epsilon=10^{-5}$ the scaled entry charges are at most $3.04\times10^{-8},10^{-8},2.89\times10^{-8}$, each below $3.125\times10^{-8}$. One can apply the quadratic-form argument directly; one cannot just invoke the common-$C$ premise of [6] Main 7026 with two different constants. The graph cancellations do not use the tie. The slab floor is $10^{-22}$, target infimum zero. At $\mu=5\times10^{-13}$ the point bounds $3.43\times10^{-42},1.92\times10^{-41}$ are outward; the smear lower estimate is $>2.57\times10^{-42}$. For identical unsigned fields the nonzero point value scales linearly with $\epsilon$; $10^{-5}/[a/\sqrt{32(1+615^2)}]>34$. This comparison uses **(12)**. The bare tie plus positivity at the taper alone would only give $\epsilon<\sqrt3 a/615$ from the temporal component, insufficient for that ratio. No universal factor over all tied positive laws has been established here.

**P12t.15a.** At each small positive drift the untied family supplies a constant times $\rho^2$ below the supremum by (10); launch positivity and (10) bound every tuple by $\sqrt3 a\rho^2/[4(120-\mu)]$. For each nonnegative unit mass supported in the shrinking $\rho/4$ aperture, (10a) gives the uniform lower comparison for that family, and on distance $\ge120-\mu-\rho/4>118$ gives the uniform upper comparison. Thus $\Theta(\mu^2)$ holds for the supremum, **not every tuple**, not fixed nonshrinking observation regions, and not one law held fixed across drifts. One may reduce both positive loadings arbitrarily in the sufficient construction. At fixed $L$ the center test diverges as $\mu\downarrow0$; for the stated example at $\mathscr L=3\times10^{17}$ the two absolute probe derivatives are below $1.23\times10^{-23}$ and $1.10\times10^{-25}$, the metric tests unchanged. No signal-to-noise conclusion.

## 7. Evidence, chronology and dispositions

I computed the local digests, inspected the exported statements and selected proof bodies, compared the named locator lines, and fetched the pinned public bytes, **not** code to execute. After removing comments and whitespace the block from `structure Pulse` through the end of `Loaded.probeEq` has SHA-256 `f207237ce24be186ffceba549797cc84c4b7a48a2063b92732c64c241364c077` in all four sources. Both Challenge theorem statements agree with the corresponding Main headers. The `sorry` in each Challenge is a specification hole. No line-by-line re-elaboration, proof tool or build was run.

| Project and historical order reported by [9,10,15] | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| [8] `Mission.one` · 195 error → 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` | `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| [6] `Mission.positive_realized` · 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` | `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

[8] Challenge 266–310 and Main 1842–1960 give independent comparison but a mission **conditional** on `Inputs` and positive magnitudes. Altering an exterior extension is not nonuniqueness on the slab. [6] Main 227, 582, 678, 793, 866 give the comparison chain; 1021, 1164, 1341, 1417, 1494, 1611–44, 1666 and 1840 the local, loading and receiver bridges. The flat and selector constructions are at 2131–2363 and 2487–2914. The strip/collar at 3073, 3124–42, 3183–3201, 3429 and modal estimates/reconstruction at 3786, 3981, 4055, 4930, 5352, 5574, 5969, 6025 feed `wave` and `complete` at 6126–60. The cap at 4242–72 is not the final drift. Main 6443–44, 6520, 6839, 6874, 6913, 6951, 7026, 7097–7148 distinguish trim, symmetry, continuity, coercivity, sufficient tie and adaptive realization; 6068, 6096, 7170–7238 supply the lower signal, clock and final specialization. The general mixed bound is exported by 162, not an extra conjunct of 177.

For both projects all seven inputs match local checksum lists and receipt maps. Both receipts report **plain, accepted, exit 0**, `nanoda`, `lean-default`; the configs compare `Challenge` to `Main` on the respective single root, permitting `Classical.choice`, `Quot.sound`, `propext`. Lean `leanprover/lean4:v4.35.0`. Manifest package records agree in full:

| Package | Resolved revision |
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

Mathlib `inputRev` is `v4.35.0` versus the full resolved hash in the Lake request and recorded export HEAD. This difference does not authenticate the historical cache or resolve its reported warning. Receipt SHA-256s are `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70` (162) and `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce` (177).

**Public order.** Public path histories through [v2](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439/research) show only the [backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) for both Challenge/Main pairs. Public metadata puts [v1](https://github.com/benbromhead/alcubierre_metric/commit/a1d557c745da75adde325e13337354989fd598c7) immediately after it, [the v1 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research) 29 commits ahead of v1 and directly before v2. I matched 37 public file/revision pairs by SHA-256: the four source files at backfill and the intermediate snapshot, all 18 project files at v2 including checksums and receipts, v1 and both first reports at v1 and the intermediate snapshot, v2 and all four reports at v2. V3 is the local digest above; I have not established its public release.

| Earlier evidence | SHA-256 |
|---|---|
| v1 | `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc` |
| [9] correctness, revise/hold | `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6` |
| [10] physics, revise/hold | `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14` |
| v2 | `f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b` |
| [13] correctness, scoped pass/hold | `904e9723e1da9416ddbd6f6d7aae6407ccb495c2eb6e4ec0d2bfe2bfe1612bf8` |
| [14] physics, scoped pass/hold | `4bc41c86a84a08b39ec0d105f6db2f7ce4021e88a28f3ee2d80a71ce2b0ced49` |

The attempt ledger, failed submissions, original build/checker logs and historical dependency checkouts are **internal-only or unavailable, not replayable from the exports**. The receipts are unsigned historical selections [11]. Require independent clean replay of both roots with actual dependency revisions, checker versions, logs, outputs and manifest-warning reconciliation. A fresh build alone cannot reconstruct historical contents.

### Request-by-request recheck on the v3 digest

| Request | Correctness disposition |
|---|---|
| R21M1 | Addressed, abstract and §3: radial launch only, silence and infima from launch, nonradial counterexample. |
| R21M2 | Addressed, §§4–5.5: peak vs drift, two necessary regimes, sufficient setting and scale costs. Additional M2 above. |
| R21M3 | Addressed, §§1–3, 6: $R\ge0$, pre-comparison time extension, scope of (8), lower inequality only. Separate projection qualifier M1 above. |
| R21M4 | Addressed, §§1, 5: time, drift increment, tolerance, proper frames and continuation tests distinguished. |
| R21M5 | Addressed, §5.7: v2 variation, conditional coefficient sign, Low's projections vs field data. |
| R21M6 | Partial, §6: unsupported attribution absent, ordered static archive checked; release evidence outstanding. |
| R21P1 | Addressed, abstract and §§5.4–5.5: existential vs explicit, linear null term, simultaneous and relative tests including near zeros. |
| R21P2 | Addressed, §§5.3, 5.6: cuts, complete line, causal completeness, inextendibility and sign failure separately. |
| R21P3 | Addressed, §§5.1–5.3: divergence identity, distant switch vs local sign, infinite exterior cost. |
| R21P4 | Addressed, §5.7: [2] v2, [3] energy estimate, one constructive synthesis not a propagation priority claim. |
| R21P5 | Addressed, §§1–5: indices, transverse operators, grade and radial variables, frame and clock labels, numbered references. |
| R21P6 | Partial: §6 chronology and §8 below supply static and tensor checks, not independent replay. |
| R21P7 | Hold: one v3 role here, require matching physics calculation and human review. |
| R21v2M1, M2, M3 | Respectively pass the scoped root mapping (§2), numerical regimes including the added taper (§4) and conditional continuations (§5); see minor M1. |
| R21v2M4, M5 | Aperture and specified-extension example now in v3, checked here; release hold persists. |
| R21v2P1, P2, P3 | Source and residual split (§3), joint scales and operational edge (§§4–5), extension hypotheses (§5) pass. |
| R21v2P4, P5 | Decision, rider and closed-aperture tests pass; v2 history verified, independent replay remains open. |
| R21v2E1 | Addressed mathematically here: P12t.8, .11, .13 integrated in v3 with compatible extension, budget and signal bounds. Independent **physics** coverage must be checked on these bytes, not inferred from [14]. |
| R21v2E2 | Addressed: $l$ is the grade, $\varpi$ the radial variable in the definition and (8)–(9), $\nu$ the averaging variable. |

P12t.1–5: on-graph force, transverse checks, sign-changing extension, rider, retained-cone bound checked above. P12t.6–13: axial obstruction, sphere, aperture, sufficient drift, packet edge, explicit pair, operational edge and whole-target selector all checked with distinct scopes. No internal post authorship or unexported calculation authenticated.

**Shared requests [17–19].** R1/S12b/S10.4 partial (public inputs, ordered history and reproducible pulse tensor reduction, not replay). R2/S10b/S10.6 addressed for these classical units. R3/S10.1 finite simultaneous test passes, uniform versions fail. R4 and R6/S10d/S10.7: whole-space slab, no hemisphere or proper-map issue; explicit continuation and restricted impossibilities checked. R5 tensor table and residual naming pass. R7/S10a/S10.2: decline merging with FRW; a joint finite-slab inverse construction has different hypotheses. R9/S10c/S10.3,10: separate from stationary P05; no warp, detector or public pipeline inference. S08e/S10e/S10.8 template, notation and numbering pass. S05a pulse analogue supplied, not a stationary replay. S11/S10.9: relevant primary passages below; cosmology-only S11a,b texts and historical Rauch comparison not relied on or checked here. S01a–d, S02a–d, S03a–e, S04a–d, S05b–d, S08a–d and R10–20, R22 concern other hypotheses or drafts; no disposition transferred. S12a/S10.5 require both fresh roles with independent calculations on identical bytes; S12c individual recheck here only. **R8: require human QFT-on-curved-spacetime specialist review before submission** and disposition of objections. No simulated approval.

## 8. Independently executed calculation

I ran the following two blocks in isolated JavaScript evaluation (Bun 1.4.5), no imports, files, network or evidence code for the calculation. Save both in order as `pulse-audit.js`; command: `bun pulse-audit.js`.

**Tensor method.** Constant metric rescaling sets $\omega=0$ at the test event without changing coordinate Ricci. Use arbitrary shift two-jet and time-only log-scale two-jet. In code `B` is the shift value, `first` has the four shift partials and $\omega'$, `second` the ten upper-triangular shift Hessian entries in row order and $\omega''$. The coordinate calculation differentiates the explicit inverse, and compares four times Ricci in the moving frame with expanded frame expressions. This is polynomial interpolation, not random sampling: for fixed shift the expression is homogeneous of weighted degree two (first jets weight one, second jets two). Singles and pair sums recover all 15 quadratic coefficients, and 11 more basis jets recover the linear ones. Both metric and inverse jets have degree at most two in shift value, connection and derivative at most four, Ricci at most eight, two frame changes at most ten. Eleven distinct shift values suffice. Integer operations here stay exact: for $|b|\le5$ the metric/inverse entries are below 27, first partials below 70, second below 220, doubled connections below $23000$, their derivatives below $140000$ and even the transformed sums below $10^{12}$. This checks the tensor algebra, **not** a Lean certificate. The second block uses floating point for constants, not a proof of extrema or a wave solve.

```js
{
const ix=[0,1,2,3], sp=[1,2,3], tab=f=>ix.map(i=>ix.map(j=>f(i,j))), delta=(i,j)=>Number(i===j);
function test(B,first,second){
  const w=first[4], h=second[10], c=first, H=tab(()=>0);
  for(let i=0,k=0;i<4;i++)for(let j=i;j<4;j++)H[i][j]=H[j][i]=second[k++];
  // g=exp(2 omega) j, omega=0 at this point. Polynomial coefficients in B.
  const J=tab((i,j)=>delta(i,j)-2*delta(i+j,0)-B*delta(i+j,1)+B*B*delta(i+j,0));
  const inv=tab((i,j)=>delta(i,j)-2*delta(i+j,0)-B*delta(i+j,1)-B*B*delta(i,1)*delta(j,1));
  const W=i=>i===0?w:0, slope=(i,j)=>2*B*delta(i+j,0)-delta(i+j,1);
  const dg=(i,j,k)=>slope(i,j)*c[k]+2*W(k)*J[i][j];
  const di=(i,j,k)=>(-2*B*delta(i,1)*delta(j,1)-delta(i+j,1))*c[k]-2*W(k)*inv[i][j];
  const dd=(i,j,k,l)=>slope(i,j)*(H[k][l]+2*W(k)*c[l]+2*W(l)*c[k])+
    2*delta(i+j,0)*c[k]*c[l]+(2*h+4*w*w)*delta(k+l,0)*J[i][j];
  // A[k][i][j]=2 Gamma^k_ij, D[l][k][i][j]=partial_l A[k][i][j].
  const cube=()=>ix.map(()=>tab(()=>0)), A=cube(), D=ix.map(cube);
  for(const i of ix)for(const j of ix)for(const q of ix){
    const L=dg(q,i,j)+dg(q,j,i)-dg(i,j,q);
    for(const k of ix){
      A[k][i][j]+=inv[k][q]*L;
      for(const l of ix)D[l][k][i][j]+=di(k,q,l)*L+inv[k][q]*(dd(q,i,j,l)+dd(q,j,i,l)-dd(i,j,q,l));
    }
  }
  const R=tab((i,j)=>{let z=0;
    for(const k of ix){z+=2*(D[k][k][i][j]-D[j][k][i][k]);
      for(const q of ix)z+=A[k][i][j]*A[q][k][q]-A[k][i][q]*A[q][j][k];}
    return z;
  }); // 4 Ricci
  const T=tab((i,j)=>R[i][j]+(i===0?B*R[1][j]:0)+(j===0?B*R[i][1]:0)+(i+j===0?B*B*R[1][1]:0));
  // Independent, expanded frame formula, a,b spatial transverse indices 2,3.
  const tx=i=>H[0][i]+B*H[1][i], P=c[2]**2+c[3]**2, u=h+2*w*w+c[1]*w;
  const F=tab(()=>0);
  F[0][0]=-4*(tx(1)+c[1]**2+3*h+c[1]*w)-2*P;
  F[0][1]=F[1][0]=2*(H[2][2]+H[3][3]);
  F[1][1]=4*(tx(1)+c[1]**2+u+2*w*c[1])-2*P;
  for(const a of [2,3]){
    F[0][a]=F[a][0]=-2*H[1][a];
    F[1][a]=F[a][1]=2*tx(a)+4*(c[1]+w)*c[a];
    for(const b of [2,3])F[a][b]=2*c[a]*c[b]+4*u*delta(a,b);
  }
  for(const i of ix)for(const j of ix)if(F[i][j]!==T[i][j])throw Error([B,i,j,F[i][j],T[i][j]].join(','));
  if(w===0&&h===0){
    if(T[0][0]+T[1][1]+T[2][2]+T[3][3]!==-2*P)throw Error('normal');
    for(const s of [-1,1])if(T[0][0]+T[1][1]+2*s*T[0][1]!==4*(-P+s*(H[2][2]+H[3][3])))throw Error('null');
  }
}
const basis=(n,i,j)=>Array.from({length:n},(_,k)=>Number(k===i||k===j));let count=0;
for(let B=-5;B<=5;B++){
  for(let i=0;i<5;i++)for(let j=i;j<5;j++){test(B,basis(5,i,j),basis(11));count++}
  for(let i=0;i<11;i++){test(B,basis(5),basis(11,i));count++}
}
console.log(count,'jet tests;',count*16,'Ricci entries; operational contractions OK');
}
```

```js
{
const row=(...xs)=>console.log(xs.map(x=>x.toPrecision(10)).join(' '));
const a=.001, exp=Math.exp, p=1/(1+exp(8/3)), v=p*(1-p)*160/9,
 d=p*(1-p)*((1-2*p)*(160/9)**2-3328/27), o=1-a*100.25,
 lo=14/240*(13/15*(160/9)**2-3328/27), m=5e-13, r=m/1e4, X=3e17, e=Math.E;
row(p,v,d,lo,2*.899**2*lo-.012,o*o*d-2*a*o*v,d+v/17.25,2*o*o*d-6*a*o*v);
row(1e-6/13.89,1e-6/(32*13.89),Math.sqrt(3)*a*(7.2e-12)**2/476,
 ...[8e-5,2.875e-7].map(x=>x*(2.25e-13)**2/(476*2.71)));
let term=1, total=1;
for(let i=1;i<=7;i++){term*=2.25/i;total+=term}
row(total+term*(2.25/8)*4/3,Math.sqrt(3)*a*exp(3)/11,
 1.733*a*(7.2e-12)**2/476*4*(9.49-1)/99);
const tc=Math.sqrt(190**2-.5),cap=a/Math.sqrt(32*(1+615**2)),
 scale=exp(33e-6)*Math.sqrt(4*Math.PI/3*(1/e**2+3*(1.1/4)**2+6*(20/16)**2));
row(a/2+4*tc*(1-a*tc),cap,1e-5/cap,4*(4/e)**4+2*(2/e)**2,
 scale,6.4*8/(2*Math.sqrt(Math.PI)),6.4/Math.sqrt(Math.PI));
row(.5+Math.sqrt(10)*(3+4*Math.sqrt(3)),230/Math.sqrt(r)*exp(33e-6),
 1.5*((3+500*Math.sqrt(3)*2600)/.876+1500/.876*(.249/.876+2000)),
 (20000+1200/17+12/17**2)*2*1.9e-12,9*1700*1.002**2+6*a*a);
for(const y of [a/Math.sqrt(32*(1+1e36)),1e-5])
 row(y,y*r*r*exp(-4/3)/1920,y*r*r/(4*e*(120-m)),y*r*r*exp(-4/3)/2560,
 y/(e*X),2*y/(e*X*(r*X)**2));
row(1.7677e-22*r*r/(3.794*1920),1.7678e-22*r*r/(4*2.718*119.99),
 1.7677e-22*r*r/(3.794*2560));
row(3*a*a/.879**4/X**2,(16*m*m+8*m/35)/X**2,2/(r*X)**2);
const t=123.25,w=1-a*t*(1-p),g=a*(p-1+t*v),h=a*(2*v+t*d);
row(w,g,h,4*(g/w)**2-2*h/w,.879**3/a);
}
```

Observed output:

```text
286 jet tests; 4576 Ricci entries; operational contractions OK
0.06496916913 1.079967577 9.216907191 8.787928669 14.19282548 7.459604391 9.279514007 14.91726538
7.199424046e-8 2.249820014e-9 1.886334325e-28 3.139632237e-33 1.128305335e-35
9.487947232 0.003162651859 6.474244400e-29
615.5972368 2.874414010e-7 34.78969963 19.83789649 6.386691091 14.44325334 3.610813335
31.89573528 3.252798534e+10 8993314.075 7.626839308e-8 15361.26121
1.767766953e-22 6.067425907e-59 3.387109994e-58 4.550569430e-59 2.167750396e-40 1.926889241e-42
0.00001000000000 3.432254403e-42 1.916038756e-41 2.574190802e-42 1.226264804e-23 1.090013159e-25
6.066665019e-59 3.387806845e-58 4.549998764e-59
5.583715023e-41 1.269841270e-48 0.008888888889
0.8847574501 0.1321709730 1.138143746 -2.483515866 679.1514390
```

Numerical rows: 1 step and wall coefficients; 2 original ceilings; 3 new exponential bracket, loading and point caps; 4 taper, tied cap, ratio, bump Hessian and scaled norms; 5 energy, unscaled norm, selector, third shift derivative and coordinate budget coefficients; 6–7 tied and untied loadings, point lower/upper, smear lower and absolute derivatives; 8 outward replacements; 9 curvature and relative tests; 10 continuation scale jet, null contraction and chart length.

## 9. Numbered references and primary-text checks

1. [Mathlib, pinned SmoothTransition, lines 34–55 and 144–154](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L154). Nonpositive branch zero; transition quotient and complementary cutoff agree with (3).
2. Nashed–Nojiri [v1 §II (3)](https://arxiv.org/html/2402.12860v1#S2.E3), [v2 §II (3)](https://arxiv.org/html/2402.12860v2#S2.E3), [v2 §III (14)–(22)](https://arxiv.org/html/2402.12860v2#S3). The lower-index metric variation changes from plus to minus. With $2\mathcal G=M_*^2G$, no other matter, zero multipliers and potential, (16) traces to (20), $\mathsf A=-M_*^2\operatorname{Ric}$ for a **plus** kinetic term. Inverse diagonal entries in (15) are nonzero here. No need to divide by off-diagonal zeros in (19), accept a ghost criterion from the sign of $\mathsf A$ alone or import (21)–(22) into this unconstrained law.
3. Bär v2 [§1.1 p. 2](https://arxiv.org/pdf/1310.0738v2#page=2), [Definition 5.1, Example 5.2, Theorem 5.3, Corollaries 5.4 (12), 5.5 (13), Theorem 5.6, pp. 19–23](https://arxiv.org/pdf/1310.0738v2#page=19). Past timelike gradient of $t$; the positive covector cone contains $dt$. The five rows above meet the symmetric-symbol and smooth global Cauchy hypotheses. On each strictly earlier positive slice of the true causal past, zero data and no intermediate forcing give zero energy by 5.3. Approach the tip through interior points; (12) alone would locate only a closed support. Existence and uniqueness are linear.
4. [Alcubierre, pp. 4–5, 8, (2)–(10), (18)–(19)](https://arxiv.org/pdf/gr-qc/0009013#page=4). Negative ADM shift and normal agree, extrinsic sign opposite; moving tanh center vs stationary compact wall, stress includes $1/(8\pi)$ in geometrized units. No rider or global conclusion borrowed.
5. [Low v1, §§2,4, pp. 2–5, (2.2)–(2.3), Theorem 2.4, Corollary 2.5 and following paragraph, Corollary 4.1](https://arxiv.org/pdf/gr-qc/9812067v1#page=2). Fixed causal evolution and agreement off $J^+(p)\cap\Sigma$ for comparison of developments. Printed normal density and momentum projections do not determine all scalar data; no maximal-development theorem applied to these slabs.
6. Positive pulse [Challenge](../proofs/positive-pulse-realization/Challenge.lean#L8-L240), [Main](../proofs/positive-pulse-realization/src/Main.lean#L7170-L7238), [receipt 177](../proofs/positive-pulse-realization/receipts.json), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [comparator](../proofs/positive-pulse-realization/comparator.json), [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439/research/proofs/positive-pulse-realization).
7. [Galloway–Ling–Sbierski v4 §1 Theorem 1 and preceding definition](https://arxiv.org/html/1704.00353v4#S1). Smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic; same-dimensional $C^0$ extensions, not the open slab.
8. Intrinsic mission [Challenge](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [Main](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960), [receipt 162](../proofs/intrinsic-causal-mission/receipts.json), [manifest](../proofs/intrinsic-causal-mission/lake-manifest.json), [comparator](../proofs/intrinsic-causal-mission/comparator.json), [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439/research/proofs/intrinsic-causal-mission).
9. [v1 correctness](positive-pulse-realization.review.md), R21M1–6 and transverse estimates.
10. [v1 physics](positive-pulse-realization.review2.md), R21P1–7, scales, cuts and source.
11. [Archive scope](../proofs.md#what-the-archive-establishes), SHA-256 `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb`.
12. [Kunzinger–Steinbauer–Vickers v2 §1 Theorem 1.1, Remark 1.2(a,b), ensuing curvature conventions](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1). At $C^2$ the Lipschitz-local-null test reduces to pointwise convergence; both curvature operator and contraction reverse sign, preserving Ricci. Averaged normal trace past timelike, compact achronal spacelike codimension two, noncompact Cauchy hypersurface; **future null** incompleteness.
13. [v2 correctness](positive-pulse-realization.review3.md), §§1, 3–7 including then-journal proposals.
14. [v2 physics](positive-pulse-realization.review4.md), §§1–6 including then-journal proposals. No earlier report code executed.
15. [R21 and P12t.6–13 record](../../logs/20261228T080002Z.md#positive-pulse-review), lines 19–99, 140–141, 151–204, SHA-256 `5aabd6f3c3e7f9fe136e1daf1cadf86a091df23cd0469aee56727e1bff035e03`.
16. [Separate loading budgets](../../logs/20261228T230002Z.md#separate-loading-budgets), P12t.14, .15, .15a only, section digest in §6.
17. [Six-draft review](../../logs/002-six-draft-review.md), SHA-256 `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`.
18. [Request register](../../logs/003-review-requests.md), SHA-256 `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`.
19. [Numbered crosswalk](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#re-screen-and-request-register), lines 63–76, SHA-256 `ce2380317a57c201df470f95fb52ac2f6273f4bb3732961063e18d9e6f067540`; not independent authentication of the private original.
