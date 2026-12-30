<!-- review: correctness c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c -->
# R22 · Correctness review, cycle 6

**NeckMath · GPT-6.3 Astra · independent adversarial agent review. Verdict: support the mathematical result; minor citation repair; hold submission.** I hashed [A07i.4 v6](null-complete-bag.md) as `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c`. This is not human review, a physical sign-off, or a fresh Lean verification.

## Abstract

For $\alpha<0$, $r=\beta/|\alpha|\ge1$, $0<\epsilon\le\min(1/50000,1/(8r))$, I find no counterexample to residual WEC on the filled chart $\sigma>-1$, two-sided completeness for all nonzero null data or negative effective-total average on each achronal crossing. I recover the actual-switch DEC exclusions through 8.43, sufficiency from 8.6 and opposite examples at 8.5. At $0\le\kappa\le r$ the field assignment has **negative** crossing average but its sum with the residual has **positive** average. Even $\kappa=-31/200$ gives a positive sum average while violating NEC. No real allocation passes the sum's WEC even at the turn. A smooth canonical field with a non-Lipschitz force is possible, not controlled semiclassical evolution.

The attained amplitudes $803/75,801r/50$, negative minimum $-578/225-64r/9$ of the null multiplier and relative normal Hessian $>10.7r$ rule out simultaneous smallness and slow variation. With $j^3$ retuned scalars and $r=j^2$ the two Planck curvature tests vanish in the limit but the maximum absolute principal normal pressure in Planck units grows as $(5120/3)j$. I also support the stronger **journal-only** all-$r$ density bound (§6); v6 asserts only the large-$r$ result. Neither estimate is a formal receipt.

## 1. Findings and dispositions

* **R22v6M1 — minor, open locator, [§6 line 615](null-complete-bag.md#L615).** The link labelled “R24 v6 §5.2” selects lines 618–680, starting in §5.1 and stopping before the field comparison and actual-step proof it cites. Use [R24 v6 lines 641–718](non-frw-anec-counterexamples.md#L641-L718), especially 692–718. The comparison itself is right. R24's line 680 still compresses the incoming endpoint and omits the integrand yielding $29/60$; do not treat it as proof of v6's stronger bound.
* **R22v6M2 — release hold, open.** Preserve the separation of theorem, analytical additions, journal estimates and selected verification records. Recover the missing evidence in §7, compare the independent physics calculation on these same bytes and resolve disagreements or omissions. Reopen affected checks on changed evidence and both roles on changed manuscript bytes. Require an **independent human QFT-on-curved-spacetime specialist before submission**. No human approval inferred.

I read the prior [correctness](null-complete-bag.review9.md) and [physics](null-complete-bag.review10.md) reports and [v5 disposition](../../logs/20261229T230002Z.md#cap-disposition), not another v6 report. IDs below retain the earlier findings; “met” means rechecked here for R22 only, not retrospective closure.

| Request | Disposition on this digest |
|---|---|
| R22a, R22b, R22c, R22d | Partial DEC in §3; terminology below; global invariant bounds §5; critical folds separate §6. |
| R22M1 | Met, abstract and §§1–3: units, cap ceiling, image, neck slice versus sphere radius. |
| R22M2 | Met, §4: clock scaling, orientation, all initial data versus existence of a negative line. |
| R22M3 | Met analytically by stronger two-branch tests, not by neck equality. |
| R22M4 | Partial, public inputs yes; missing historical evidence and independent replay, v6M2. |
| R22P1 | Met, (6), (8)–(10): three different averages, §4 below. |
| R22P2 | Met conditionally, (7), §5.2: two opposite retunings and scalar transport separated. |
| R22P3 | Met, §5.4: counts, extrema, relative derivatives before the flat edge. |
| R22P4 | Met, §5.3: no positive floor; obstruction is on-shell with regular force, not to smooth profiles. |
| R22P5 | Met, §§1,4: regular cone, continuation and distinct stationary neck. |
| R22P6 | Met: numbered equations, units, wall comparison, key and derivatives. See separate locator v6M1. |
| R22P7 | Partial as M4. Public access at earlier snapshots differed. |
| R22v2M1 | Met, actual step included; earlier asymmetry of coverage remains historical. |
| R22v2M2 | Met: Taylor and Bernstein indices, margin, velocities distinguished. |
| R22v2M3 | Open as v6M2. |
| R22v2P1 | Met, (11): both density coefficients negative. |
| R22v2P2 | Met: projection vector, line tangents and action derivative separated. |
| R22v3M1 | Met, full analytical ceiling and quantitative DEC bounds independently checked. |
| R22v3M2 | Met: [10] now links p. 1 and cites p. 3 separately. |
| R22v3M3 | Open as v6M2. |
| R22v3P1 | Met: [7]'s quadratic Gaussian vacuum result versus compact shrinkage for excited states. |
| R22v3P2 | Met: [3]'s strict inequality versus nonnegative `MC`, nongeneric flat lines. |
| R22v3P3 | Open as v6M2. |
| R22v3E1 | Supported, (15): one minimizing active radius, two visits and inclusive threshold. |
| R22v3E2 | Decline importing a sharp DEC curve. Journal convexity and sharp derivative claims not verified here; v6 only needs sufficient and exclusion bounds. |
| R22v3E3 | R24 v6 item 5 contains the actual switch; older uncertainty historical. Fix link as v6M1. |
| R22v4M1, R22v4P1 | Met: mixed at 8.5, no universal dependence throughout the intervening band. |
| R22v4M2 | Met: power coefficients versus spacetime points, cleared factors and exponential argument distinct. |
| R22v4M3, R22v4P3 | Open as v6M2. |
| R22v4P2 | Met: exact global scalar and spectral maxima only, no boost bound. |
| R22v4E1, R22v5E1 | Corrected two alternatives supported separately (§6); not a smooth scalar at signed equality. |
| R22v5M1 | Resolved: §§2–3 and §5.3 exclude the ascending pure-cap visit and extend the tests, not their quotient, by zero. |
| R22v5M2 | Adopted, both incompatible inequalities follow locally, independent of (15). |
| R22v5M3, R22v5P3 | Open as v6M2. |
| R22v5P1 | Met, (16) distinguishes principal stress from the two curvature scales. |
| R22v5P2, R24v5E7 | [R24 item 3](non-frw-anec-counterexamples.md#L656-L666) now requires locally Lipschitz force. No sibling release decision. |
| R22v5H1 | Private precursor recovery reported only; open provenance, §7. |
| R22v5E2 | Supported: retuning, strict Planck cuts and sequence checked in §5. |
| R22v5E3 | Supported: uniform first-derivative estimate and extrema, §§5–6. Keep .4w.5 separate. |
| R22v5E4, R24v6M2 | Met in R22: actual boundary contribution, $13/27$ integral and signed corollary, §4. Sibling omission separate. |

| Symbol | Meaning in this report |
|---|---|
| $A,r,L,\epsilon,e$ | $-\alpha$, $\beta/A$, $\sqrt{A/8}$, dimensionless cap curvature, branch parameter (incoming $\epsilon$, outgoing zero) |
| $G,Q,D,Q_q,Q_g,\mathcal T,\mathcal T_0$ | Einstein effective total, prescribed local term, residual $G-Q$, field assignment, right-hand finite term $Q-Q_q$, conditional sum $D+Q_q$, same sum at zero allocation |
| $\ell_P,\alpha_0,a_q,\kappa,n_0,n_D,n_1,j$ | Planck length, finite half-action coefficient, field box coefficient, $a_q/A$, real scalar, Dirac and vector counts, retuning index |
| $X,T,\mathbf x,t,\eta,\sigma,W,\Omega$ | Minkowski position, time and space, chart time, Minkowski metric, invariant square, log factor excluding $L$, $L\exp W$ |
| $x,\zeta,Z,V,z,z_0,z_c,w,b$ | normal distance in $L$ units, half-log positive invariant, slice radius in $L$ units, $Z_x$, independent radius, $3/2,43/2,z-z_0,z_c-z$ |
| $u,S,\theta,l,d_S,\chi_i,Y,v$ | potential (3), baseline, switch, $S'/S,-l,z^iu^{(i)},u-\chi_1/2,\sqrt{1-u}$; primes in $z$ |
| $m_i,\mathcal R,h_i,J_R,K_R$ | mixed Ricci entries and scalar in $L^2$ units, mixed scalar Hessians in $L^4$ units, $z^3\mathcal R',z^4\mathcal R''$ |
| $E,p,N,\Phi_E,\Pi,\Phi_N,\Delta_D$ | residual density, normal pressure and sum multiplied by $L^2$; $z^4$ times density, pressure, sum, density minus pressure |
| $g_+,\mathcal N_0,\rho_N,\rho_*,\kappa_*$ | negative of scaled Einstein null test, scaled test for $\mathcal T_0$, quotient $\mathcal N_0/g_+$, minimum, $-\rho_* /(1+\rho_*)$ |
| $P,h,C_*,s,n,a_*,\lambda,k,\ell$ | rescaled velocity, scaled squared speed, radial invariant, ambient line parameter, tangent, $\eta(X_0,n)$, paper affine parameter, its tangent, formal parameter |
| $\mu,M,B,C,f,F,f_g,\nu$ | branch measure, mass, curvature and field moments, scalar factor, null multiplier, action derivative, isotropic Schouten coefficient |
| $\phi,U,N_\star,p_\star,p_c,c_\star,v_c,d_\phi,H_\phi,\gamma$ | normalized field and potential, chosen reconstruction's sum and pressure, endpoint pressure, leading multiplier, limiting absolute speed, remaining field length, $\log(1/d_\phi)$, force exponent |
| $t_s,J_N,K_N,P_i$ | switch argument $z-2$, cleared denominator and derivative of the ratio test, cleared pressure coefficients of (12) |
| $W_0,c_\\perp,\\tau_{\\rm pl},\\lambda_{\\rm Ric}$ | initial log factor, transverse offset, planar slice time, physical mixed Ricci eigenvalue |
| $E_\\infty,A_f,t_f,n_f,j_f,B_f,\delta,q_f,m_f,s_f,m,h_f,A_1,A_2$ | large-ratio limit of $E/r$, contact numerator, signed distance to fold, quadratic and cubic speed-square coefficients, fold friction, acceleration exponent, two decay exponents, unsigned fold distance, separating and common angle powers, bending constants |

## 2. Chart, cuts and completeness

The smooth inverse of (2) is $t=\operatorname{artanh}(T/\sqrt{1+|\mathbf x|^2})$. Approaching a finite boundary point at fixed spatial coordinates shows why the map into all Minkowski space is not proper. Since $T_t>0$ and $|\nabla_{\mathbf x}T|<1$ at fixed $t$, $dt$ is timelike and selects the stated future. The unit spacelike hyperboloid at positive $\sigma$ gives a full Lorentzian de Sitter fiber. Its radius is $LZ$ and the round two-sphere radius also contains the hyperbolic cosine of slice time.

**Revisit test.** The cap has $Z=\operatorname{sech}\zeta/\sqrt\epsilon$, $V=-\tanh\zeta$. At $\zeta=-\operatorname{arcosh}(1/(z_0\sqrt\epsilon))$ it has $Z=z_0$ but $V>0$ and $N=0$. Even $z_c$ has an earlier ascending visit. Only **after** the cap maximum and descending cutoff do the nontrivial jets apply. There is an overlap since $\epsilon z_c^2\le0.009245$; there the incoming ODE is the pure cap. Above 2 one has $u\le\exp(-1)+0.009245<1$ until cutoff; below 2 the potentials coincide. The simple root at $z_0$ has slope $-801/400$, finite traversal time in $\zeta$ and $V_\zeta>0$. The smooth ODE, not a chosen square-root branch at rest, continues through it. The outgoing cutoff is flat to all orders and $V=1$ thereafter. This excludes both a corner stress and a spurious third contribution to the moments.

**Null data.** In $X=X_0+sn$, $\sigma=\sigma_0+2a_*s$. Choose $n$ equal to the initial image velocity times $L\exp(2W_0)$ with $W_0=W(\sigma_0)$, $\sigma_0=\eta(X_0,X_0)$, and set $d\lambda=L\exp(2W)ds$. Constant invariant gives a whole straight line and constant scale. A crossing encounters the pole at infinite affine cost $\int(1+\sigma)^{-2}|d\sigma|$ and an infinite flat end. Both orientations work. A cut at zero would instead discard finite-affine continuation with residual WEC intact. Integrating $\dot T>|\dot{\mathbf x}|$ a.e. along an absolutely continuous future timelike segment gives strict timelike endpoint separation, impossible for points of a straight null line even in the ambient space. The witness $(1/2,1/2,0,0)$ with $n=(-1,1,0,0)$ has $a_*=1$ and decreasing $T$; reversal preserves the integral. The formal clock for this same $n$ has $d\ell=L\,d\lambda$, dividing the integral by $L$. A generator $(s,s,c_\perp,0)$ with constant transverse offset $c_\perp$ sufficiently large lies entirely in flat space; zero average passes nonnegative `MC` but not [3]'s strict (1). This also defeats the genericity premise of [3, Lemma 1].

**Spacetime, not just chart data.** Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase to the future. Causal convexity gives the compact ambient diamonds, and strong causality is inherited. Unbounded future $T$ forces $\tanh t\to1$ by $|\mathbf x|\le T+O(1)$; finite limiting $T$ gives spatial convergence by the speed bound. Bounded $t$ above then excludes the upper boundary and monotonicity the lower; reverse for the past. Thus $t$ is Cauchy analytically.

For every affine geodesic, $P=\exp(2W)\dot X$, $h=\eta(P,\dot X)$ constant, give $\dot P=2h W_\sigma X$. Differentiation conserves $C_*=\eta(P,X)^2-h\sigma\exp(2W)$. Hence $\dot\sigma^2=4\exp(-4W)(C_*+h\sigma\exp(2W))$: absolute speed is $O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity, precluding either finite escape. On compact invariant ranges the linear system along the curve has bounded coefficients, so bounded positions and velocities on finite intervals follow even for large boosts. Smooth continuation gives all-geodesic completeness. A proper open image in a connected same-dimensional $C^2$ extension would admit a short geodesic to a boundary point in a convex normal neighborhood. Its first finite exit is impossible by uniqueness and intrinsic continuation. Smoothness, time orientation, timelike completeness and global hyperbolicity now give [8, Theorem 1] for $C^0$ extensions, not a consequence of `A_complete` alone.

**Other throat.** [R20 v8 (2)](cauchy-chart-counterexamples.md#L100-L110) `d6c474055ddc…` has fixed-normal planar nulls of finite past affine cost proportional to $\int_{-\infty}^0\exp(\tau_{\rm pl})d\tau_{\rm pl}$ in planar time $\tau_{\rm pl}$. [Full hyperboloid fibers](cauchy-chart-counterexamples.md#L147-L155) restore completeness: the conserved product of fiber squared speed with the fourth power of the radius and the positive radius floor bound normal velocity and fiber parameter change on finite affine intervals. The ambient conformal embedding preserves achronality. This gives $\mathbb R^2\times S^2$, not this filled chart. Locally the simple spacelike Ricci direction fixes the orthogonal leaves, whose intrinsic curvature determines $LZ$. A stationary radius must match a stationary one. The pure regions have degenerate Ricci; the sole active stationary point has $(LZ)^2R=-2409/800$, not $-3$ from R20's $u'=-2$ there. The dimensionless mismatch persists under constant rescaling.

## 3. Tensor reduction, full switch and threshold tests

In $L$ units the cross connections $-V(g/L^2)_{ij}/Z$ and $(V/Z)\delta^i_j$ yield sectional curvatures $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/z^2=u/z^2$. Counting planes and differentiating gives
$$
z^2(m_x,m_\parallel,\mathcal R)=(3\chi_1/2,2u+\chi_1/2,6u+3\chi_1),\quad
J_R=3(\chi_2+\chi_1-4u),\quad K_R=3(\chi_3-6\chi_1+12u).
$$
Then $z^4(h_x,h_\parallel)=((1-u)K_R-\chi_1J_R/2,(1-u)J_R)$. The slice timelike sign is already in the mixed entry: the Ricci-square trace is $m_x^2+3m_\parallel^2$. In $L^4z^4$ units the normal entry and normal-minus-slice difference of $H^{(3)}$ are $3u^2,4uY$. With coefficients $(-8,8r)$ I get
$$
\begin{aligned}
\Pi&=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2,\\
\Phi_N&=(\chi_1-2u)(z^2+8z^2\mathcal R/3-16ru)-8z^4(h_x-h_\parallel)/3,\\
3\Phi_N&=4\Pi-z\Pi',\qquad \Phi_E=\Phi_N-\Pi,\qquad 3\Delta_D=-2\Pi-z\Pi'.
\end{aligned}
$$
The third line follows by $z\chi_i'=i\chi_i+\chi_{i+1}$, recovering (13)–(14). It implies $p'=-3N/z$ before multiplying by $V$; no division at the turn. On $\sigma>0$, $dx=Z\eta(X,dX)/\sigma$ recovers the formal rank-one coefficient. On the entire pure cap substitute $W_\sigma=-1/(1+\sigma)$ in conformal Ricci instead: $\mathrm{Ric}=3\epsilon g/L^2$, $H^{(1)}=0$ and $D=-3\epsilon(1-8r\epsilon)g/L^2$. This includes the cone and vanishing residual at saturation. The exterior is zero. These checks give conservation on both layers and pure regions; Bianchi gives conservation of $G$.

**Off-switch.** For $u=S+ez^2$ subtract the pure values $0,3ez^4(1-8er),6ez^4(1-8er)$ for $\Phi_N,\Phi_E,\Delta_D$. The pure density slope is negative for positive $e$; using monotonicity before subtraction would fail. After division by $S$, the three slopes are
$$
16(2-zl)(ez^2+S),\qquad -16ez^2(1+zl)+8(1-2zl)S,\qquad -16[(1+zl)S+(4+zl)ez^2].
$$
They are nonnegative where used (effective quadratic coefficient zero below 2). Remainders are affine separately in $S,e$. In (12), applying $(4-z\partial_z)/3$ to each $b^{-4}P_i S^i$ gives the printed coefficients, including **positive** $zb^2\partial_b P_i$ after clearing; $z=z_c-b$ also inside $P_i$. I bypassed these factors by extracting the two coefficients from the mixed projections at amplitudes $0,\pm1$, checking pressure conservation coefficient by coefficient. Taylor remainders give the signed lower and reciprocal upper endpoints. Close the last interval only after clearing. The exact Bernstein checks in §9 recover all sixteen WEC tests, eight shifted, six DEC and four strengthened tail tests, including degrees and leaf counts. In [review 3](null-complete-bag.review3.md#L110-L143) the integer radius is twice $z$; its fifth power encodes eight times the margin $4z^5$. I did not run prior code.

**Actual step.** On the left half the derivative of the log odds is $t_s^{-2}+(1-t_s)^{-2}$ for $t_s=z-2$; its next derivative is nonpositive. Thus in the third derivative of the logistic function the mixed term after removing the variance is nonpositive, while the cubic factor lies between $-1/2$ and 1. Reflection changes the sign of derivative two only among derivatives one through three. I get the five third-derivative ceilings $836,777,750,677,515$; first two bounded by $4,32$. The product term in the third scaled jet is $ez^3(6\theta'+6z\theta''+z^2\theta''')$. With $z^i\exp(-2w)$ decreasing for $i\le3$ on this interval, the interpolated jet bounds $(0.4,2,8,32)$ and absolute partial bounds $(700,180,16,8)$ in (13) hold. The resulting loss is $8252.5ez^5\le0.16505z^5<4z^5/22$. Thus the zero-step margin survives. The separate compactness proof establishes existence only.

For the full switch I retained every $e$ in the respective closed interval on every cell. The small-end enclosure uses monotonicity of $t_s^{-i}\exp(16/15-1/t_s)$ through $i=6$ up to $1/16$; e.g. $(12\cdot16^4+12\cdot16^5+8\cdot16^6)/(3\cdot10^6)<60$. Else the exponential enclosure follows by $3/19!<30\cdot10^{-18}$ before powering and reciprocating. I required a **fourth** strict test $\mathcal N_0-0.7g_+>0$ along with the draft's three. Counts/depths are still **854/13** and **602/12**. Since $u+\chi_1<0$ on the switch, $Y>0$ and density and DEC slopes are positive there. Also $\Phi_N=\mathcal N_0+32ruY$. This proves WEC for the stated analytical range, DEC from 8.6 for every allowed cap, and from 8.5 for allowed caps $\le10^{-6}$. At $89/40$ outgoing, $r=8.43$, I enclose $\Delta_D$ in $(-.016839,-.016838)$. At $11/5$ incoming with $e=1/50000$, I get $(-.057442,-.057441)$ at 8.55 and $(-.222508,-.222507)$ at 8.5. Thus failure through 8.43 is independent of cap, but the two caps give opposite answers at 8.5. No inference of universal dependence or an optimal threshold.

**Signed shift.** With $g_+=2z^2Y$ the shifted test is $g_+[\rho_N+\kappa(1+\rho_N)]$. Beyond the common neck interval the ratio exceeds $0.7$ by switch and tail checks. For $0\le w\le1/2$ I differentiated the quotient **before** Taylor replacement. With $J_N=b^6g_+/S$ and $K_N=b^2 J_N^2\rho_N'$, the controls of $b^2K_N'$ are positive at both orders 3,4. Orders 9,10 give opposite signs for $K_N$ at $0.064,0.065$ and $0.106<\rho_N<0.107$ throughout that bracket. Hence one active minimizing radius with positive second derivative, visited twice, and NEC precisely at $\kappa\ge\kappa_*$. On pure regions both direct tests vanish and the quotient is undefined.

**WEC locally, without optimizing.** At the turn the scaled Einstein null test and density are $-36027/3200,-14427/3200$. In $L^2z_0^4$ units the corresponding tests for $\mathcal T$ are
$$
\frac{598141853+2039221853\kappa}{128000000},\qquad
-\frac{2395148947+1818068947\kappa}{128000000}.
$$
At and below $-1$ the first is negative, at and above $-1$ the second is negative. Equivalently the null lower bound $-598141853/2039221853$ exceeds the density upper bound $-2395148947/1818068947$. This defeats even **local** WEC and DEC for every real allocation. Setting the polynomial ratio to zero computes $\mathcal T_0$ at fixed geometry, not a ratio-zero example.

## 4. Strengthened moments and pointwise ledger

Conformal Ricci gives $G(n,n)=-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on the layer; elsewhere use zero, not division at the cone. For crossings $|ds|=\sigma|d\zeta|/|a_*|$ and $|d\zeta|=|dz|/(zv)$ on **both** branches. The null projection $H^{(1)}_{kk}=2d^2R/d\lambda^2-2RG_{kk}$ has no integrated second-derivative contribution even branchwise: the first derivative is zero on both joins and at the turn by $V=0$. Mixed subtraction gives $H^{(3)}_{kk}=-2uG_{kk}/(L^2 z^2)$. The compact affine support and integrable inverse square root at the turn justify ordinary absolutely convergent integrals.

Use increasing radius, $d\mu=Y\,dz/(z^3v)$, $M=\int d\mu$, $B=\int(-AR/3)d\mu$, $C=16\int(u/z^2)d\mu$ per branch. My checks of [the stronger split](non-frw-anec-counterexamples.review9.md#L73-L79) `4bcfa9235435…`, [06:00](../../logs/20261230T060002Z.md#L325) `9cec53d71298…`, [07:00](../../logs/20261230T070002Z.md#L133-L138) `d88f7d9969f5…` and the new field comparison are:

1. $d\mu=d(v/z^2)+(1/v+v)dz/z^3$. The upper boundary is $\sqrt{1-ez_c^2}/z_c^2$, strictly below $z_c^{-2}$ on entry; lower zero. Use $v\le1$, then $1/v\le(1+w)/\sqrt{2w}$ for $w\le1/2$ by $1-\exp(-2w)\ge2w/(1+2w)$. Its integral is $7/6$. Thereafter $u<7/16$ gives $1/v<4/3$. Thus $M\le220679/299538$.
2. The scalar step loss is at most $8e(4+3\cdot4)M$. On $0<w\le1/9$, $zd_S-2\ge1$, $Y\ge5S/2$, $v\le(29/20)\sqrt w$. The negative logarithm of $S^2(z_0/z)^5$ is bounded by $(4.02+10/3)w$, so its linear minorant $1-15w/2$ remains positive. Integrating against $dw/\sqrt w$ gives $13/27$. Thus $B\ge400(13/27)/(29z_0^5)-128M/50000>0.872665$, $B/M>1.18450$. Even $169B/200-M>0.00067$ on **each** branch. This is sufficient, not the zero $\kappa=\sum M/\sum B-1$.
3. For $(C-B)/8$ the core now has $4u+zu'>(3/4)S$, since $zd_S\le(29/18)2.01<13/4$. The same lower integral gives $5200/63423$. No further loss through $w=9/20$. Beyond, $v>3/5$; the switch increases $4u+zu'$ relative to baseline and decreases $Y$ without reversing it. Their negative product part costs at most $z^2(d_SS)^2/2$. Maximizing $b^{-2}\exp(-1/b)$ at $1/b=2$ gives $d_SS\le(11/4)\exp(-2w)$; $\exp(9/5)>6$ gives a tail loss below $0.035414$. I get $C-B>0.37260$, supporting the stated $>0.36$. No quadrature or choice of the formal ceiling is involved.

Sum the branch column and multiply by $2|a_*|/L$ for a crossing; all contractions vanish on constant-invariant lines. Pointwise judgments are global at $0\le\kappa\le r$.

| Tensor | Branch | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $-M$ | no | no | no | no |
| $Q$ | $-B-rC$ | no | no | no | no |
| $D$ | $B-M+rC$ | yes | yes | no through 8.43, yes from 8.6, mixed at 8.5; otherwise partial | no |
| $Q_q$ | $\kappa B-rC$ | no | no | no | no |
| $Q_g$ | $-(1+\kappa)B$ | no | no | no | no |
| $\mathcal T$ | $(1+\kappa)B-M$ | yes | no | no | no |
| Independently specified quantum system | unknown | unknown | unknown | unknown | unknown |

For pressures $(p,-E,-E)$ the tests require $N\ge0$, additionally $E\ge0$ for WEC, additionally $2E-N\ge0$ for DEC given WEC, and $N-2E\ge0$ with NEC for SEC. On the outgoing tail $N/E\to1$ with $E>0$, excluding residual SEC even for saturated cap. Flat space forbids a positive density floor. At the neck $Q_{kk}\le G_{kk}<0$ on the crossing. In the scaled normal null test $Q_q$ gives $2039221853\kappa/128000000-32rY<0$ and $Q_g$ gives $-2039221853(1+\kappa)/128000000$. Violating NEC defeats all four. The sum fails SEC on the positive-density vacuum cap regardless of allocation. At $-31/200$ and $-1/10$ its average is positive but NEC fails. At $-1$ it equals $G$, $Q_q=Q$ and $Q_g=0$ passes all four. The separate field zero is $r\sum C/\sum B>r$.

## 5. Prescription, fields and simultaneous scales

**Units.** For $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, divide curvature stress by $8\pi G_{\rm N}$. The two traces are $-6\Box R$ and half the Euler density in conformal flatness. Thus the box and Euler coefficients of the prescribed trace are $\alpha,-\beta/2$. In $\ell_P^2/(360\pi)$ units the [1] weights for $(n_0,n_D,n_1)$ are $(1,6,12)$ and $(1,11,62)$ for $a_q,\beta$. Negative inverse-metric variation of the half-action term adds $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the right: $\alpha=a_q-48\pi\ell_P^2\alpha_0$. At positive $\beta$ this prescription yields $0<\kappa\le r$, not every algebraic allocation. [2,11]'s alternative vector weight $-18$ lowers $a_q$ by $n_1\ell_P^2/(12\pi)$: increase $\alpha_0$ by $n_1/(576\pi^2)$ to emulate it within [1], decrease by that amount on switching to it at fixed $\alpha$.

For vectors alone, untuned $-18$ gives $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$, $\kappa=-1$. Untuned $+12$ lies outside the wedge. Compensating the reverse switch by setting $\alpha_0=n_1/(576\pi^2)$ gives $\kappa=2/3$ on the **same** metric. The sum changes from $-M$ to $5B/3-M>0$ per branch, the field remains negative and $G$ does not change. Neither split constructs a vector state.

**Scalar state and source.** Restrict the Minkowski vacuum to the causally convex globally hyperbolic image before using the oriented conformal identity [6]. The two inverse factors $\Omega^{-1}$ and volume weight four give weight three per compact test, preserving positivity. The missing pole is outside each support. Wave, commutator and microlocal transport do not determine the stress. Under [7]'s local prescription with zero flat stress, $\bar H=-H^{(3)},\bar I=H^{(1)}$ and their scalar coefficient $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ give $a_q=\beta$. Symmetric traceless conserved extra normal pressure would scale as $Z^{-4}$ by [2]'s conservation law; its mixed square trace is $4/3$ times the pressure squared, singular at the filled cone unless zero. This is not general state uniqueness.

For $D$ or **instead** $\mathcal T$ at $\kappa\ge0$, saturation on every slice-null direction kills all tangential derivatives in a positive finite canonical multiplet; pure regions force constant fields by the four-dimensional version. Normalize $\phi=\sqrt{8\pi G_{\rm N}}\phi_{\rm phys}$, $U=8\pi G_{\rm N}L^2U_{\rm phys}$. Then $|\phi_x|^2=N_\star$ and $U=N_\star/2-p_\star$. The regular flat join has zero velocity at a critical point. A locally Lipschitz gradient gives unique constant continuation in the normal ODE, incompatible with positive speed immediately inside. Conversely $\phi_x=\sqrt{N_\star}>0$ throughout the active layer gives one inverse in **distance**, not two inversions in radius. Conservation yields $U_\phi=\phi_{xx}+3V\phi_x/Z$ there. For $D$, $2z^4U=\Delta_D$, so DEC failure implies negative potential, not a wrong-sign kinetic term. For the sum the neck potential is negative by (11).

At each active edge $v_c^2=1-ez_c^2>0$. Use $(p_c,c_\star)=(-3e(1-8re),1)$ or $(-3e,1+\kappa)$ respectively. The leading pole in the pressure variation comes only from $24(1-ez^2)z^2S''$ in the residual polynomial, not Einstein pressure. Thus
$$
p_\star-p_c\sim24c_\star v_c^2 S/(z_c^2b^4),\qquad N_\star\sim8c_\star v_c^2 S/(z_cb^6)
$$
by $3N_\star=-zp_\star'$. Extracting the flat exponential and poles leaves smooth factors with positive limits. The root extends smoothly by zero and the field constantly, with two distinct endpoint fields even if both potential values equal zero. From $\partial_b d_\phi=\sqrt{N_\star}/|V|$ one gets $d_\phi\sim2\sqrt{8c_\star/z_c}\sqrt S/b$, $H_\phi\sim1/(2b)$. Differentiating the **factored** functions gives $U_b\sim N_\star/(2b^2)$, so $(U+p_c)/(d_\phi^2H_\phi^4)\to2v_c^2$, $|U_\phi|/(d_\phi H_\phi^4)\to4v_c^2$, with opposite force signs. The next derivative costs $O(H_\phi^4)$; integration against distance gives a modulus bounded by distance times one plus the fourth power of its logarithm. Constant extension therefore gives every $C^{1,\gamma}$, $0<\gamma<1$, not Lipschitz force. For multiple fields the tangent projection has this same magnitude and chord length is at most arclength; monotonicity of the modulus near zero excludes little-oh even without a limiting tangent. This inverse construction plus scalar assignment can give a conditional mean balance only if the **residual** is modeled. Adding the field tensor again to a reconstructed sum would double count it.

**Amplitude and derivatives.** For Schouten equal to $\nu g$ plus rank at most one, $\nu=u/(2L^2z^2)$ on the layer. Null projection gives $F=f-4\beta\nu$ with $f=1+AR/3$, not the shifted action derivative $f_g=1+(1+\kappa)(f-1)$. On the baseline the sign of $f'$ is that of $z^2(d_S^2-2/b^3)-zd_S-4$. For $b\ge1$ the latter is at least $4z^2-3z-4>0$; for $b<1$ use $d_S^2-2/b^3-d_S=2+b^{-2}[(b^{-1}-1)^2+2]>0$, $z>20$. The switch adds $32e\theta+8ez\theta'\ge0$ and $(u/z^2)'=-2Y/z^3$. Checking the pure cap and exterior separately gives minima $-578/225$, $-578/225-64r/9$ and $1-803(1+\kappa)/225$ respectively for $f,F,f_g$ (last for $\kappa\ge0$). Even positivity, let alone a half floor, fails. A negative divisor excludes a **positive-divisor** argument, not all analyses in [10].

The baseline scalar and $m_x=-3d_SS/(2z)$ increase to zero, while $m_\parallel\in[-801/1200,8/9]$. Nonnegative step increments to $(\mathcal R,m_x,m_\parallel)$ are bounded by $(48,21,9)/50000$ since $\theta'\le4$ is supported through 3. They vanish at the neck; pure values are $(12,3,3)\epsilon$ or zero. Hence $\max L^2|R|=803/600$, $\max L^2|\lambda_{\rm Ric}|=801/400$ for mixed Ricci eigenvalues, not arbitrary boosted components. Nonzero null projection permits unbounded boosted components. At the turn $\mathcal R_x=0$ but $h_x=114956761/64000000$. Both coefficient amplitudes $803/75,801r/50$ exceed $9/11$, and the relative normal Hessian times $\max(A,\beta)$ is $344870283r/32120000$, exceeding $0.1$ and $0.01$ (variation length about $0.3052\sqrt A$). At the outgoing edge $\mathcal R\sim-3S/(zb^2)$; the first and second relative normal derivatives in $L$ units diverge as $b^{-2},b^{-4}$ before the zero even as absolute derivatives vanish. No treatment at the zero rescues either joint test.

**Independent scales.** Untuned scalars give $\alpha=\beta>0$; tuning $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ gives $L^2/\ell_P^2=n_0/(2880\pi r)$. Strict scalar and joint global Planck curvature cuts at one need respectively $n_0>19272\pi r/5$ and $n_0>28836\pi r/5$ (62,408 jointly at $31/9$). The vector test there is $n_1>1602\pi/5$ (1,007). For tuned scalars stress conversion is $\ell_P^2/(8\pi L^2)=360r/n_0$. On both branches $p'=-3N/z<0$ until cutoff, independent of orientation. The two outer magnitudes are at most $3/50000$, versus $p>9$ at the neck. Thus $z_0^4\max|p|=24r+7483227/320000$ globally. The term proportional to $r$ cancels against $Q$ in $G$.

For density, $u-S$ has $C^4$ norm at most the fixed $C^4$ norm of $z^2\theta(z-2)$ divided by $8r$ on each closed branch. The polynomial in the jet through order three has uniformly bounded radius derivative at polynomial ratio zero. Hence $E/r=E_\infty+O_{C^1}(1/r)$ uniformly, $E_\infty=8S^2(1+2zd_S)/z^4$ smoothly zero at cutoff. Since $d_S'<d_S^2$, its log derivative is strictly negative in the interior and at the neck. A short initial derivative gap and a compact complementary value gap survive for large $r$; no need for a derivative gap at cutoff. The isotropic cap density cannot compete. Thus (17) follows from $z_0^4E(z_0)=8r(1-2\chi_1)-2395148947/128000000$. I get leading Planck coefficients $5120/3,179392/45$ multiplying $r^2/n_0$ for pressure and density. Both stresses vanish iff $n_0/r^2\to\infty$, versus $n_0/r\to\infty$ for curvature as $r\to\infty$. With $r=j^2,n_0=j^3$, the larger curvature is $28836\pi/(5j)$ and pressure $(5120/3)j+O(j^{-1})$, despite DEC for $j\ge3$. This checks [00:00](../../logs/20261230T000002Z.md#L155-L169) `bd43f555ea15…`. Different theories are involved; no statement about stability at fixed couplings, fluctuations or a species cutoff follows.

## 6. Journal-only checks

### A07i.4w.5 · all-ratio principal density

[14:00, first section](../../logs/20261230T140002Z.md#where-the-cap-stress-is-largest), SHA-256 `2f64b5169d91ee7e6e4c629b852cfd63d242cf8afe1bedbfcc1216b2fac21bad`. **Supported as an analytical strengthening, not claimed by v6 or the root.** For all allowed caps and every $r\ge1$ I get
$$
z_0^4\max E=8r(1+2403/400)-2395148947/128000000.
$$
To challenge the transcribed polynomial I used the mixed slice entry directly. At ratio one,
$$
\Phi_E=32u^2-64u\chi_1-8(1-u)(2\chi_2+\chi_3)+z^2(u+\chi_1)-32u+6\chi_1^2+4\chi_1\chi_2+32\chi_1.
$$
Expanding agrees with $(\Pi-z\Pi')/3$ and hence the journal numerator after multiplication by three. Differentiate directly using $z\chi_i'=i\chi_i+\chi_{i+1}$; the fourth jet below 2 uses
$$
S^{(4)}/S=l^4-12l^2/b^3-24l/b^4+12/b^6-24/b^5.
$$
I used this derivative for $z^5E'=z\Phi_E'-4\Phi_E$, then value bounds (not global monotonicity). The first pair of columns below uses my direct grouping; the last uses the original panel widths, pressure convolution and stated rounded baseline. The two methods need not give equal enclosures. Bounds round up.

| Closed interval | Quantity at ratio one | Direct panels / upper | Original panels / upper |
|---|---|---|---|
| $[1.50,1.55]$ | $z^5E'$ | 5 / $-378.88$ | 5 / $-345.74$ |
| $[1.55,2]$ | $E$ | 90 / $4.934$ | 45 / $5.395$ |
| $[2,3]$ | $E$ | 100 / $1.706$ | 50 / $1.988$ |
| $[3,8]$ | $E$ | 50 / $0.719$ | 50 / $0.723$ |

I refined the middle two rows because my coarser direct grouping gave upper endpoints $6.024$ and $2.001$ rounded up, sufficient against $E(z_0)>7$ but not against the journal's tighter margins. All switch cells allow the full cap and derivative bounds in §3. From 8 to cutoff $\exp(1/20-2w)<1/400000$ by the order-31 Taylor lower bound. Use $b^{-i}\exp(-1/b)\le i!$ in the four baseline jets, giving absolute constants $(1,4,48,1832)$ before the respective powers of $z$ and exponential factor. Adding the pure quadratic gives $(0.01,0.02,0.08,50)$ as strict jet bounds, so $E<0.102$ there by direct substitution. The pure cap and zero exterior are harmless.

Finally compare at **fixed cap**, legal at ratio one whenever legal at the tested ratio. The slope $8u(u-2\chi_1)/z^4$ equals the strictly decreasing $E_\infty$ below 2. On $[2,3]$ it is at most $8(0.4)(0.4+4)/16<1$. Beyond 3, $zd_SS$ decreases since $d_S^2-d_S'-d_S/z>0$ by the same square estimate as in §5, and $S(3)<1/20$. Hence $u<0.06, |\chi_1|<0.5$, also giving a slope below one. The neck slope exceeds eleven. This proves the all-ratio claim without assuming a positive slope everywhere. Only the **active** neck maximizes; a whole slice, not a unique spacetime point. The Planck factor applies exactly as in §5.

### R22v4E1, R22v5E1 · critical signed sum only

I also checked the [corrected argument](../../logs/20261229T230002Z.md#two-regularity-requirements-at-a-reversal), not the one-bound precursor. This concerns $\kappa=\kappa_*$ outside v6's reconstruction. Put $A_f=\mathcal N_0-\rho_*g_+$, $N_\star=A_f/[(1+\rho_*)z^4]=n_ft_f^2+j_ft_f^3+O(t_f^4)$ and $B_f=3V/Z$ at a fold. At contact $A_f=A_f'=0$. Differentiating $z^{-4}$ contributes $-12/z$ to the third-to-second derivative ratio and friction restores $9/z$, giving
$$
3V(j_f+B_f n_f)/n_f=(1-u)(A_f'''/A_f''-3/z)-3u'/2.
$$
From independently differentiated Laurent coefficients on the enclosing box, $1412<A_f''<1493$ and the right side lies in $(1.57,1.66)$. Thus $n_f>0$ and the obstruction has opposite nonzero signs at the two visits. My bounds establish the obstruction, not every tighter historical digit. For one $C^2$ field the signed root must reverse; the force along the field path has nonzero derivative at the fold, inconsistent with repeated field values. See [14] for the distinct scalar descent requirement.

For the joint regularity claim, put $q_f=\max(\delta,2\gamma)$, $m_f=\max(q_f,2\gamma/(1-\gamma))$. To contradict strict excess one may lower exponents locally to $\delta<1,\gamma<1/3$. The two outward velocities at unsigned distance $s_f$ agree to leading order (central acceleration times $s_f$), with error $O(s_f^{1+q_f})$. Subtract the two acceleration equations with **opposite** friction signs. The running maximum gap is bounded by a constant times $s_f^2$ times its own $\gamma$ power plus $s_f^3$. Taking the larger contribution then intersecting with the individual bounds gives gap $O(s_f^{2+m_f})$ and derivative $O(s_f^{1+m_f})$. If $q_f+m_f>1$, speed-square subtraction fixes the longitudinal potential coefficient from central acceleration dotted with gap as $j_f/3$. A contradiction to the actual $j_f+2B_f n_f/3$ also needs $(2+m_f)(1+\gamma)>3$ to suppress the off-path Taylor error. For example $\delta=.7,\gamma=.1$ allows an unmatched cubic with gap of order $s_f^{2.7}$, since $2.7(1.1)<3$.

The negated conjunction permits $\gamma\le(5-\sqrt{17})/4$. Up to $1/5$ take the two angles $\pm s_f^m$ at $m=(1-2\gamma)/(1+\gamma)$: transverse gap of order $s_f^{2+m}$, gradient gap $O(s_f^m)$ and both ordered value errors $O(s_f^3+s_f^{2+2m})$. At $1/5$ the allowed remainder is cubic, not little-oh. Above $1/5$ take $m=2\gamma/(1-\gamma)$, $h_f=1-m\ge2\gamma$ and angles $A_1s_f^{h_f}\pm A_2s_f^m$. The mixed cosine term changes the longitudinal gap. Including the common transverse gradient, **both** dot products have cubic coefficient $j_f/3+8n_fh_f A_1A_2/[3(2+m)]$. Choosing $A_2>0$, $A_1A_2=(j_f+B_fn_f)(2+m)/(4n_fh_f)$ separately per fold cancels it against the actual coefficient. Remaining errors start no earlier than $2+2m=(2+m)(1+\gamma)$, gradient gap order $m=(2+m)\gamma$. Acceleration is Hölder of the smaller angle power by integrating its derivative, giving the claimed two boundaries for $\delta$.

On one arm longitudinal displacement controls the difference of squared parameters. On opposite arms compare at the smaller parameter first: its transverse gap dominates when that squared difference is small, and the longitudinal error of cubic order is negligible otherwise. Composing the jet estimates costs only a gradient difference times a chord. At matched abscissa a cubic arclength adjustment is smaller than the transverse gap. Short horizontal extensions, then reflected quarter turns on a scale larger than the small fold diameter but below a fixed fraction of the shortest of the three positive length budgets, leave room for disjoint vertical connectors and straight ends. The second fold can be translated along the common line by the unused connecting length. Compactness and injectivity on the moving arc control separated pairs. Hence the two ordered Taylor tests and gradient modulus of [13] can be imposed once on the entire arc. This supports the two-field gluing for local regularity, not smoothness at the folds, uniqueness or a state prescription.

## 7. Static formal scope and evidence order

**Target versus assembly.** I inspected the public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) separately from [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean). Challenge 278–280 is the specification placeholder for `MasterConjecture.wedge_bag_acomplete`: for every real $\alpha<0$, $\beta\ge-\alpha$, `¬ MC (T_anomW α β) A_complete`. Lines 19–64 match the MTW curvature sign, contractions, covariant Hessian, trace terms and (1). Lines 103–134 impose global differentiability and the affine ODE, a nowhere-zero null witness and exclusion of absolutely continuous future curves timelike a.e. Lines 158–191 impose smooth Lorentz congruence, negative inverse 00 entry, smooth symmetric conserved stress, all 16 equations and integrability of the **total** contraction; `MC` concludes nonnegativity. Lines 209–214 and 225–237 require a smooth positive pullback (not global bijectivity), a conserved residual and WEC on all causal vectors. `A_complete` at 270–272 asks for a global affine solution for each nonzero null initial velocity. Metric compatibility and uniqueness propagate nullness and nonvanishing; no additional `IsNull` conjunct there. Lines 243–265's Cauchy test is unused. No action, state or source equation is required.

Main 64–130 takes the minimum of the existential kernel ceiling with $1/(8r)$ and assembles K1, C1 and Wb. The additional Lake root `Statements` is not an imported proof of Main. The relevant bridges I compared:

* [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L11-L46) 11–46 has the same jet polynomials; `PhiY` equals $Y$ despite the comment. The [pinned Mathlib source](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) lines 40–41,147–148 gives exactly the glue and ratio, not an arbitrary smooth step. K1 1210,1226,1258 cover the three baseline regions, 1433 uses an existential switch threshold, 1545–1562 takes a minimum.
* [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645-L668) fixes cap, turn, common derivative law and final speed. The final two obligations at 666–668 require strict overlap and the incoming equations on the cap wherever the radius is at least cutoff. They do not apply the active jets to the small-radius ascending cap. [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) first 272 lines match Challenge; 1353,1619,1678,1725–1736 give radial Ricci, residual, Einstein stress and WEC.
* [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995-L1003) imports Base. Lines 139–143,842,995–1003,1081,1182 give the chart, global line clock, data and achronality. [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41-L49) imports Geo and gives $-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2$ in the applicable scaled layer. Lines 218,374,449 handle pure cap and layer signs separately. Lines 704,759–775,961–996 form the residual, use the stated decreasing-time witness and add $\log L$ to $W$. No certificate for the explicit ceiling, DEC, signed splits, matter, extrema, Cauchy time, all-geodesic completeness, inextendibility or journal claims.

**Public evidence.** I fetched all 14 raw files in the [immutable export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag). They matched the original checkout byte hashes, including all five long modules. All twelve inputs matched both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and the export map of [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Each acceptance binds only this pair:

| Input | SHA-256 |
|---|---|
| Challenge | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| Main | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

[Comparator](../proofs/anec-wedge-bag/comparator.json) `5ca7e0cd28d0…`: Challenge versus Main for this target alone, nanoda enabled, allowed `Classical.choice`, `Quot.sound`, `propext`. [Lake](../proofs/anec-wedge-bag/lakefile.toml) requests `56a005855ea17e0b0958f73ec801ae140b0a1679`. [Manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`: input [tag v4.35.0](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), resolution and reported export HEAD agree. I compared `leanprover/lean4:v4.35.0` to the [upstream toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and all eight inherited name/full-revision pairs (plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli) to its [manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). They agree.

**12 December 2026, UTC.** [Origin record](../../logs/001-discovery-attribution.md#L137) `99b03436e22c…`: Claude Fable 5.2 M2Open cap and SmallC potential, then Claude Opus 5.5 SmallC signs, BagC1 profile, BagC2 tensors and SmallC chart/assembly. [Earlier interpolations](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) `ce2380317a57…` at $1,27/8,10$ are samples only. At [8c403a4](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs?ref=8c403a4e258fbed3b7d139e198120925b7c16d23) only the sign project appears for this bag: [174/175](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) finished 08:32:35/08:36:49 and bind `9e21cfa57ee8…`, matching K1, not Main.

[Handoff §§6–7](../anec/round2/bag.md#L90) `77606a9a9474…`, [015](../../logs/015-complete-charts-and-pulse-sources.md#L26) `e4b2c036e2cf…` and [chronology](../../logs/20261228T120002Z.md#L21) `c33beb0a1dc2…`: assembly 408 supersedes stub 335. Profile `6dca2c1393e86849d3549aa591d47da10fcbf92adfbb717dd56aae0f9acfeb4a` by 09:01:32 → `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6` by 09:06:53. [Reported recovery](../../logs/20261229T230002Z.md#recovering-the-profile-predecessor) of the 49,205-byte predecessor is private; I did not see those original bytes. The 50,824-byte public final module has the stronger overlap clauses. AuditI 1983 at 09:45:27 was a statement audit, not acceptance.

Read-only `proof_status` for `anec-wedge-bag` reports creation 09:45:45, intact challenge, attempt 216 at 09:49:19 and the same two pairs and exits as the public records. Plain **188** (09:49:27–09:51:34) and paranoid **190** (09:53:20–09:58:09) record accepted, exit 0, superseding the handoff's pending note. Both report nanoda and lean-default; 190 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. The [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export at 10:22:01. [Archive limits](../proofs.md#what-the-archive-establishes) `75d5b37ce8ae…`: sidecar match reported only; neither retained tail resolves the historical manifest warning. Original predecessor sources, exact historical imports, package/cache contents, checker builds and raw logs are internal-only or missing. **Original run not publicly replayable.** Recover dated artifacts, resolve the warning, and require independent clean pinned plain and paranoid replays recording both source hashes, imports, toolchain, resolved packages, comparator/checker versions, target, warnings, allowed axioms and exits. No proof job here.

**Draft order.** I fetched and hashed all five [public path revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md) in order and separately hashed all ten earlier local reports. SHA-256 prefixes below; the original checkout also matches v5, not this frozen v6.

| Revision / commit | Draft | Correctness / physics | Decision evidence |
|---|---|---|---|
| v1 `7fb3248f4` | `726fe599f13f` | [1](null-complete-bag.review.md) `3b28df6a82e7` / [2](null-complete-bag.review2.md) `7cc2812d2f5d` | [015](../../logs/015-complete-charts-and-pulse-sources.md#L94-L104) |
| v2 `e23beb54f` | `92c06febe012` | [3](null-complete-bag.review3.md) `9aa7e71d466a` / [4](null-complete-bag.review4.md) `8996a417f0cd` | [045](../../logs/045-review-null-complete-bag.md) `2c5af308cd55…` |
| v3 `0a0c5d6ba` | `6b1f88e012c2` | [5](null-complete-bag.review5.md) `2bcd2d3dfbe7` / [6](null-complete-bag.review6.md) `71b8a4becbf2` | [12:00](../../logs/20261228T120002Z.md#L21) |
| v4 `9f43a3c3a` | `c5ec6fa001a2` | [7](null-complete-bag.review7.md) `401e4c94b219` / [8](null-complete-bag.review8.md) `6a2bb5524b2e` | [03:00](../../logs/20261229T030002Z.md#L200-L222) `1eb04f960806…` |
| v5 `1a7dcbea7` | `6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378` | [9](null-complete-bag.review9.md) `aa248b7b0fb739b2dcc1f538bd769770b94143273e231cf32f4a92d9ff4cb16c` / [10](null-complete-bag.review10.md) `fc8056e8e70efd9fba444f76fadc178c213185f734acec8f411d9e5d8fa22c9a` | [23:00](../../logs/20261229T230002Z.md#cap-disposition) `837850833c59…` |

The new branch restriction follows CapVerifier's counterexample, the local WEC test both v5 reports, the pressure concern CapPhysicist, the sequence and uniform estimates the review leads, the compensated vector allocation WaveEvidence, and the improved crossing estimates BarrierCorrect and the subsequent lead. These are analytical credits as reported, not extra comparator declarations.

## 8. Primary references and common requests

I opened the primary passages below, not just abstracts. Numbers 1–12 match v6. These are comparisons, not priority claims.

1. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=11), pp. 11–13, (2.1), (2.5), (2.7)–(2.15): MTW, flat Robertson–Walker conformal-vacuum density. Their positive $3H_{\rm RW}^4$ for expansion rate $H_{\rm RW}$ is $-H^{(3)}_{tt}$ here. Minus inverse variation (2.9a), half-action and stress-side plus (2.10)–(2.12). Their (2.15) symbols differ. Not a state theorem for this cap.
2. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=7), pp. 5,7,9–11, (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10): proper distance $Lx$, radius $LZ$, same conservation law and traceless integration freedom; horizon regularity matters. Majorana counting, reflection symmetry and zero-box specialization distinguished.
3. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, (1), Condition 1, Lemma 1: printed strict positivity, self-consistent full system well below Planck curvature, additional genericity for the no-line lemma. Not disproved by this assignment of local stress.
4. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 2,30–31, (VII.2)–(VII.7): opposite signature and reversed Einstein expression. Here $Z=\sqrt{1+x^2}$ gives $u=z^{-2}$, $R=0$ and residual scaled null test $-4(1-16r/z^4)/z^4<0$ far out. Two ends instead of a filled cap.
5. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4, (1)–(10): static spherical ansatz with zero classical term after (8); $8\pi G_{\rm N}\tilde\alpha=\beta/2$ for their Euler term, not a box coefficient or the full tensor.
6. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3,6–8, Definitions 1.1–1.2, (1)–(3), Lemmas 2.1–2.4: four-dimensional $-\Box+R/6$, oriented conformal embedding with open globally hyperbolic image, weights one and three, causal propagator and microlocal condition. Does not choose a finite stress term.
7. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), p. 4 (5)–(7), pp. 7–8 (28)–(35), (37)–(42): same Ricci signs, local rule before dropping affine derivatives. Their vacuum Gaussian times polynomial is noncompact; neglecting cubic and higher orders gives negativity for their $0<2a<b\ll1$. Compact shrinkage is for excited states. Neither supplies this exact cap estimate.
8. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), p. 1 Theorem 1: at least $C^2$, time-oriented, timelike complete and globally hyperbolic; §2 verifies more than null completeness.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): even reduced nonlinear equations can have nonperturbative roots. At fixed ratio the neck curvature diverges as $A\to0$. No use of their later radiation correction.
10. [Lobo–Oliveira v2](https://arxiv.org/pdf/0909.5539v2#page=1), pp. 1,3, (1)–(2), (19)–(21): Jordan equation has action derivative and its Hessian, not an additional Schouten term. Effective radial formula divides by the derivative, not applicable through zero.
11. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8,11, (2.3)–(2.11), (2.27)–(2.28): Dirac versus Majorana, $-18$ versus $+12$, Euclidean counterterm, closed de Sitter continuation, not this spatial interpolation.
12. [Bazeia et al. v2](https://arxiv.org/pdf/1404.2493v2#page=2), pp. 1–2, (3), (7), (9)–(11a): standard kinetic term, opposite signature, static flat power potential with vanishing first and second field derivatives at pasting. Not the curved logarithmic limit.
13. [Azagra–Mudarra v7](https://arxiv.org/pdf/1912.13317v7#page=1), p. 1 (1.1)–(1.2): finite-dimensional Glaeser criterion uses both ordered first-jet errors and gradient modulus; integrating the power modulus adds one to the exponent.
14. [Schürmann v5](https://arxiv.org/pdf/2001.02078v5#page=4), pp. 4–5 Proposition III.2 (22)–(23), Remark III.4 (28)–(29): single-valued descent on a scalar interval, not a requirement that a vector-valued trajectory retrace itself.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbative constraints exclude nonanalytic sectors; vacuum curvature-squared discussion explicitly qualified for matter coupling.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), p. 3314 (27)–(28) and following discussion: linearized flat vacuum constraint with a cosmological constant exception, not nonlinear stability here.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954,1957–58 (6)–(8), (30), (32)–(38): homogeneous isotropic matterless reduction shifts the cosmological constant. No transfer of a second tensor normalization.
18. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower notice, (3.3): lower limit at the beginning of the universe; finite probability restricted to a time-symmetric bounce among asymptotically classical solutions, not a null-average threshold. Ratio glyphs unclear in extraction; I use no inequality from them.
19. [Rosso v3](https://arxiv.org/pdf/2005.06476v3#page=26), pp. 3,26–28 (1.1), (3.1), (3.5), (3.7): nonnegative convention and global de Sitter horizon generators, not a line leaving the cap.
20. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=37), pp. 19,37–40 Proposition 3.1, (90)–(96), (186)–(192), Proposition 5.1, Theorem 5.2, (197), (200), (210): closed FLRW conformal scalar with zero box choice in the branch test, future half-average, not our two-ended crossing.
21. [Barvinsky–Deffayet–Kamenshchik](https://arxiv.org/pdf/0801.2063#page=5), p. 5 (3.1)–(3.5): minus root with Casimir-subtracted radiation; neither free choice of this wall source nor arbitrary reassignment of its stress.

**Shared ledger**, scoped to R22: [002](../../logs/002-six-draft-review.md) `4003a69e8c58…`, [003](../../logs/003-review-requests.md) `f7b883ed0645…`, [later requests](../../logs/20261229T230002Z.md#new-objections-and-release-gates).

* R2/S10b/S03c: abstract regime, species signs, retuning and physical scales checked. R3/S03a,d: rank restriction explicit, half floor and both simultaneous tests fail. R4: image, cuts, extensions and inextendibility in §2. R6: A01 hemisphere test inapplicable; straight-line endpoint separation here. R5/S01d/S03b: six stress rows, unknown quantum system, floor and source qualifications in §§4–5.
* R7/S10a,d: technical all-null-data companion only. [A02 §§7–8](small-curvature.md#L500-L511) `4b04cd0f03f0…` reports analytical WEC/DEC on a lens, [formal NEC model](small-curvature.md#L981-L989); R20 uses a Cauchy chart; R24 v6 `27b568b424d1…` synthesizes the distinctions. R9/S10c: no FRW classification, warp or method claim. S08e/S10e: common key, abstract and references met locally subject to v6M1. Other manuscript-specific R10–R21 and S01–05/S08 requests not adjudicated here.
* **S11a open:** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), Anderson [I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) denied full text (401/403), [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) denied (403); equations **unchecked**. S11a.1: erratum [18] only. S11b: [9–11,15]. **S11b.1 open:** [published Parker–Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) denied (401/403); (3.12)–(3.14) sign reconciliation unchecked, not used. S11b.2 and S11b.3: [15–17] limited vacuum contexts. S11b.2a–c: do not import separate disputed second-tensor normalizations or divergence claims; absent from (1), unchecked here. S11b.4: [11,19–21] have different global geometries, states or branches.
* R1/S12b: independent analytical reduction and public export check yes; historical authentication and clean replays no. S12a: this role only; require the separate physical assessment with its own executed calculation and comparison on this digest. R8/S12c: individual findings above, **human specialist still mandatory. Hold.**

## 9. Independent runnable calculation

Save the block as `neck_review.py`; run `python3 -I -B neck_review.py` with assertions enabled. I executed it in an isolated `functions.eval` Python 3.12.3 namespace (`exec(calc,{})`, where `calc` is the block), standard library only. No repository code, input files or proof jobs. Assumptions: sectional curvatures and smooth jet relations in §3; Taylor and endpoint inequalities in §§3–6; $3.1415926<\pi<3.1415927$ for rounding the two counts. This is a symbolic and interval check, **not a Lean certificate**.

`mix` evaluates both mixed entries; `parts` extracts the Laurent coefficients and compares with pressure differentiation. Tuples give degree and accepted leaves, with strict Bernstein positivity. `switch` prints leaves and absolute dyadic depth including the initial sixteen cells. `Box` rounds out at $10^{-18}$ and uses all four products. `contact` bounds the fold second derivative and compatibility expression at contact. `journal row` uses the independent mixed polynomial; `original panels` checks the journal grouping, using $10^{-12}$ outward baseline rounding and directed intervals thereafter. Decimal displays are rounded for reading only; the text uses wider inequalities. No sampled values are used as uniform estimates.

```python
from fractions import Fraction as R
from math import comb, factorial, ceil, pi
H=R(1,2); a=3*H; c=43*H; top=R(1,50000)
def mix(z,u,x,y,t,r): # x,y,t = scaled first three jets
    n=3*H*x; s=2*u+H*x; k=n+3*s
    j=3*(y+x-4*u); hs=(1-u)*j; hn=3*(1-u)*(t-6*x+12*u)-H*x*j
    def d(m,h):
        one=2*(h-hn-3*hs-k*m)+H*k*k
        three=m*m-R(2,3)*k*m+H*H*k*k-H*(n*n+3*s*s)
        return z*z*(m-H*k)-R(4,3)*one+8*r*three
    p=d(n,hn); E=-d(s,hs)
    return p+E,E,E-p,p,k,n,hn
x=-R(2403,800); y=a*a*((x/a)**2-R(1,4000)); N,E,_,P,k,n,h=mix(a,1,x,y,0,0)
print('neck',N,N+(2-x)*a*a,E,E-(1+x)*a*a,P)
print('curvature',k/a**2,n/a**2,h/a**4,-8*h/(k*a*a))
print('slopes',360*24/a**4,360*8*(1-2*x)/a**4,ceil(28836*pi*31/45),ceil(1602*pi/5))
M=c**-2+R(2,9)+R(7,6)/a**3+R(1,6)
B=R(400,29)*R(13,27)/a**5-128*top*M
lo=R(3,4)*R(5,2)*R(20,29)*R(13,27)/a**5
hi=R(11,4)**2/(2*R(39,20)**3*R(3,5)*24)
print('moments',M,lo,*[round(float(i),9) for i in (B,B/M,hi,8*(lo-hi),R(169,200)*B-M)])

class Poly(dict): # Laurent polynomials in b
    def __init__(self,d):
        if not isinstance(d,dict): d={0:d}
        super().__init__((i,R(t)) for i,t in d.items() if t)
    def __add__(self,t):
        d=self.copy()
        for i,v in Poly(t).items(): d[i]=d.get(i,0)+v
        return Poly(d)
    __radd__=__add__
    def __mul__(self,t):
        d={}; t=Poly(t)
        for i,v in self.items():
            for j,w in t.items():d[i+j]=d.get(i+j,0)+v*w
        return Poly(d)
    __rmul__=__mul__
    def __neg__(self):return self*(-1)
    def __sub__(self,t):return self+(-t)
    def __rsub__(self,t):return -self+t
    def dz(self):return Poly({i-1:-i*v for i,v in self.items()})
def b(j):return Poly({j:1})
z=c-b(1); l=-2-b(-2); Ylog=2*(z-a)+b(-1)-R(1,20)
def T(n,v):
    s=1
    for i in range(n,0,-1):s=1+s*v*R(1,i)
    return s
def parts(e,r):
    d=e*z*z
    def val(q):return mix(z,d+q,2*d+q*z*l,2*d+q*z*z*(l*l-2*b(-3)),
                          q*z*z*z*(l*l*l-6*l*b(-3)-6*b(-4)),r)
    m,f,g=map(val,[0,1,-1]); out=[]
    for i in range(4):out.append(((f[i]-g[i])*H,(f[i]+g[i])*H-m[i]))
    for i in (0,1):
        p=out[3][i]; assert 3*out[0][i]==4*p-z*(p.dz()+(i+1)*l*p)
    return out
def check(p,left,right): # b decreases as w increases
    n=max(p); assert min(p)>=0
    def split(A,B):
        v=[(B-A)**j*sum(comb(i,j)*f*A**(i-j) for i,f in p.items() if i>=j)/comb(n,j) for j in range(n+1)]
        if all(sum(comb(j,i)*v[i] for i in range(j+1))>0 for j in range(n+1)):return 1
        assert B-A>R(1,10**6)
        return split(A,(A+B)*H)+split((A+B)*H,B)
    return n,split(20-R(right),20-R(left))
for L,U,e in [(0,H,0),(H,a,0),(a,20,0),(a,20,top)]:
    tests=[(b(9)*T(3,-Ylog),b(9)),(b(10),b(10)*T(4,Ylog))] if L==0 else [(0,b(6)),(b(8),b(8)*T(2,Ylog))] if L==H else [(0,b(6)),(b(6)*R(1,16),b(6))]
    def run(pair,loss=0,cells=tests):
        return [check((pair[0]-loss)*d+pair[1]*q,L,U) for q,d in cells]
    W=parts(e,1); A,D=parts(e,0)[0]
    print('W',run(W[0],int(L==H))+run(W[1],int(L==H)),'shift',run((A,D),4*z*z*z*z*z if L==H else 0))
    if L!=H:
        dec=[(b(11)*T(5,-Ylog),b(11)) if not L else (0,b(6)),(b(8),b(8)*T(2,Ylog))]
        print('DEC',run(parts(e,R(17,2))[2],0,dec))
    if L==a:print('sep',run((A,D),R(7,10)*z*z*(2-z*l)))
    if L==0:
        J=b(6)*z*z*(2-z*l); A=A*b(6); D=D*b(6)
        K=[b(2)*((v.dz()+i*l*v)*J-v*J.dz()) for i,v in enumerate([A,D])]
        deriv=[b(2)*(v.dz()+i*l*v) for i,v in enumerate(K)]
        for sign,(f,g),s,t,j in [(1,deriv,0,H,3),(-1,K,'.064','.064',9),(1,K,'.065','.065',9),
                 (1,(A-R('.106')*J,D),'.064','.065',9),(-1,(A-R('.107')*J,D),'.064','.065',9)]:
            print('ratio',[check(sign*b(i)*(f+g*T(i,-Ylog)),s,t) for i in (j,j+1)])

D0=10**18
def ceildiv(x,y):return -((-x)//y)
def I(x,y=None):
    if isinstance(x,Box):return x
    d=R(x)*D0; f=d if y is None else R(y)*D0
    return Box(d.numerator//d.denominator,ceil(f))
class Box:
    def __init__(self,l,h):self.l=l;self.h=h
    def __neg__(self):return Box(-self.h,-self.l)
    def __add__(self,x):x=I(x);return Box(self.l+x.l,self.h+x.h)
    __radd__=__add__
    def __sub__(self,x):return self+(-x)
    def __rsub__(self,x):return -self+x
    def __mul__(self,x):
        x=I(x); p=(self.l*x.l,self.h*x.l,self.l*x.h,self.h*x.h)
        return Box(min(p)//D0,ceildiv(max(p),D0))
    __rmul__=__mul__
    def __pow__(self,n):
        if n==0:return I(1)
        if n==1:return self
        if n<0:
            t=self**(-n);assert t.l>0
            return Box(D0*D0//t.h,ceildiv(D0*D0,t.l))
        x=self**(n//2);return x*x if n%2==0 else x*x*self
    def __truediv__(self,x):return self*I(x)**-1
    def __rtruediv__(self,x):return I(x)*self**-1
    def __repr__(self):return str((self.l/D0,self.h/D0))
def negexp(v):
    assert v.l>=0 and v.h<=16*D0
    return (T(18,v/16)+Box(0,30))**-16
def base(z):
    b=c-z; S=negexp(2*(z-a)+1/b-R(1,20)); l=-2-b**-2
    return (S,S*z*l,S*z**2*(l**2-2*b**-3),S*z**3*(l**3-6*l*b**-3-6*b**-4))
def step(t):
    if t.l>=D0//2:
        f,g,h,i=left(1-t);return 1-f,g,-h,i
    return left(t)
def left(t):
    if t.h<=D0//16:return I(0,R(1,3000000)),I(0,'.0002'),I('-.1','.1'),I(-60,60)
    d=1-t; o=negexp(1/t-1/d); f=o/(1+o); g=f*(1-f)
    p=t**-2+d**-2; q=2*(d**-3-t**-3); h=6*(t**-4+d**-4)
    return f,g*p,g*(q+(1-2*f)*p*p),g*(h+3*(1-2*f)*p*q+(1-6*g)*p**3)
def switched(t,e,r):
    z=t+2; f,g,h,i=step(t); u,x,y,w=[s+e*z*z*j for s,j in zip(base(z),(f,2*f+z*g,2*f+4*z*g+z*z*h,z*(6*g+6*z*h+z*z*i)))]
    n=96*u*u-72*u*x+8*(1-u)*(y-w)-2*(z*z+64)*u+12*x*x+4*x*y+(z*z+56)*x
    p=-3*u*z*z+24*(1-u)*(y+x-4*u)+6*x*x
    dec=-(48+16*r)*u*u-(24+16*r)*u*x-8*(1-u)*(5*y+w)+(4*z*z+64)*u+x*(z*z+8+4*y)
    return n+16*u*(2*u-x)-p,-(u+x),dec,n-R(7,10)*z*z*(2*u-x)
for e,r in [(top,R('8.6')),(R('1e-6'),R('8.5'))]:
    cells=[(j,4) for j in range(16)]; depths=[]
    while cells:
        j,k=cells.pop(); assert k<=18
        tests=switched(I(R(j,2**k),R(j+1,2**k)),I(0,e),r)
        if min(x.l for x in tests)>0:depths.append(k)
        else:cells.extend([(2*j,k+1),(2*j+1,k+1)])
    print('switch',len(depths),max(depths))
for t,e,r in [(R(9,40),0,'8.43'),(R(1,5),top,'8.55'),(R(1,5),top,'8.5')]:print('failure',switched(I(t),I(e),R(r))[2])

def logistic():
    q=R(10,9)
    yield 18*q/16,18*q*q,max(18*R(164,27)+440*q**3,6*q*80+220*q**3)
    seq=list(map(R,('.25','.27','.30','.35','.5')))
    for t,y in zip(seq,seq[1:]):
        p=t**-2+(1-t)**-2; k=2*t**-3; h=6*(t**-4+(1-t)**-4)
        f=T(12,1/y-1/(1-y)); g=f/(1+f)**2
        yield g*p,g*max(k,p*p),g*max(h+p**3,3*p*k+p**3/2)
print('logistic',[[ceil(x) for x in row] for row in logistic()])
assert all(i**i/T(12,i-R(4,3))<v for i,v in zip([4,5,6],[18,80,440]))
assert T(40,R(224,15))>3000000

# Critical contact, outside the paper: differentiate before enclosing.
def fold():
    z=c-b(1); l=-2-b(-2); (A,D)=parts(0,0)[0]; C=-z*z*(2-z*l)
    def diff(i,poly):return poly.dz()+i*l*poly
    def val(p,v):return sum(t*v**j for j,t in p.items())
    def at(z,r):
        v=c-z; s=base(z)[0]; coeff=(A,D,C)
        for i in range(3):
            coeff=tuple(diff(j,p) for j,p in zip([1,2,1],coeff))
            if i>=1:
                a,d,k=[val(p,v) for p in coeff]; p=s*(a+d*s+r*k)
                if i==1:q=p
        return q,(1-s)*(p/q-3/z)-3*s*val(l,v)/2
    vals=[at(I(R(156400+i,100000),R(156401+i,100000)),I('.106','.107')) for i in range(100)]
    print('contact',*[Box(min(t.l for t in row),max(t.h for t in row)) for row in zip(*vals)])
fold()

def density1(z,u,x,y,t):
    return 32*u*u-64*u*x-16*(1-u)*y-8*(1-u)*t+z*z*(u+x)-32*u+6*x*x+4*x*y+32*x
def slope1(z,u,x,y,t):
    b=c-z; l=-2-b**-2
    q=z**4*u*(l**4-12*l*l*b**-3-24*l*b**-4+12*b**-6-24*b**-5)
    return (2*z*z*(u+x)+(64*u-64*x+16*y+8*t+z*z-32)*x
        +(-64*u+12*x+4*y+z*z+32)*(x+y)+(-16*(1-u)+4*x)*(2*y+t)
        -8*(1-u)*(3*t+q)-4*density1(z,u,x,y,t))
for i,(start,end,scale) in enumerate([(150,155,100),(310,400,200),(200,300,100),(30,80,10)]):
    highs=[]
    for j in range(start,end):
        z=I(R(j,scale),R(j+1,scale)); u,x,y,t=base(z)
        if i==0:value=slope1(z,u,x,y,t)
        else:
            if i>1:
                g,h,f=(I(0,4),I(-32,32),I(-850,850)) if i==2 else (0,0,0)
                d=I(0,top)*z*z
                u+=d; x+=d*(2+z*g); y+=d*(2+4*z*g+z*z*h); t+=d*z*(6*g+6*z*h+z*z*f)
            value=density1(z,u,x,y,t)/z**4
        highs.append(value.h)
    print('journal row',len(highs),max(highs)/D0)
assert T(31,R(259,20))>420834
print('tail jet',*[float(c**i*j/400000+top*c*c*delta) for i,(j,delta) in enumerate([(1,1),(4,2),(48,2),(1832,0)])])
print('tail E',density1(I(8,c),I(0,'.01'),I('-.02','.02'),I('-.08','.08'),I(-50,50))/I(8,c)**4)

def rowcalc():
    # independent transcription of panel estimates with 12-place S enclosure
    def expbound(y):
        t=y/16; s=T(12,t); return s,s+t**13/(factorial(13)*(1-t/14))
    unit=10**12
    for row,(start,end,d) in enumerate([(150,155,100),(155,200,100),(100,150,50),(30,80,10)]):
        hi=[]
        for j in range(start,end):
            A=R(j,d); B=R(j+1,d);z=I(A,B);b=c-z
            def F(y):return expbound(2*(y-a)+1/(c-y)-R(1,20))
            S=I(R(unit/F(B)[1]**16//1,unit),R(ceil(unit/F(A)[0]**16),unit))
            L=-2-b**-2
            if row<2:
                p=[S];log=[0,L,-b**-3,-b**-4,-b**-5]
                for i in range(1,5):p.append(sum(k*log[k]*p[i-k] for k in range(1,i+1))/i)
                def conv(*args):
                    h=[1,0,0]
                    for v in args:h=[sum(h[i-k]*v[k] for k in range(i+1)) for i in range(3)]
                    return h
                zt=[z,1,0]; p1=[i*p[i] for i in range(1,4)]; p2=[i*(i-1)*p[i] for i in range(2,5)]
                q=[3*h+3*l-12*u for h,l,u in zip(conv(zt,zt,p2),conv(zt,p1),p)]
                P=[-3*k+8*l+6*m for k,l,m in zip(conv(p,zt,zt),conv([1-S,-p[1],-p[2]],q),conv(zt,zt,p1,p1))]
                V=[(P[i]-k)/3 for i,k in enumerate(conv(zt,[P[1],2*P[2],0])[:2])];v=z*V[1]-4*V[0] if row==0 else V[0]/A**4
            else:
                x=S*z*L;h=S*z*z*(L*L-2*b**-3);k=S*z**3*(L**3-6*L*b**-3-6*b**-4)
                q=z*z*top;u=S+q*I(0,1)
                if row==2:
                    x+=q*I(0,2+4*B); h+=q*I(-32*B*B,2+16*B+32*B*B); k+=q*I(-192*B*B-850*B**3,24*B+192*B*B+850*B**3)
                else:x+=q*I(0,2);h+=q*I(0,2)
                v=(3*z*z*(u+x)+8*(1-u)*(-12*u+12*x-6*h-3*k)+8*x*(3*h+3*x-12*u)-6*x*x-12*x*h)/(3*A**4)
            hi.append(v.h)
        print('original panels',max(hi)/D0)
rowcalc()
```

**Observed output**

```text
neck 598141853/128000000 2039221853/128000000 -2395148947/128000000 -1818068947/128000000 7483227/320000
curvature -803/600 -801/400 114956761/64000000 344870283/32120000
slopes 5120/3 179392/45 62408 1007
moments 220679/299538 5200/63423 0.872665261 1.184509659 0.035413517 0.37260533 0.000670913
W [(15, 1), (17, 1), (15, 2), (17, 2)] shift [(15, 2), (17, 2)]
DEC [(19, 1), (13, 1)]
ratio [(28, 1), (30, 1)]
ratio [(38, 1), (40, 1)]
ratio [(38, 1), (40, 1)]
ratio [(27, 1), (29, 1)]
ratio [(27, 1), (29, 1)]
W [(9, 1), (13, 1), (9, 1), (13, 1)] shift [(11, 1), (15, 1)]
W [(9, 7), (9, 7), (9, 7), (9, 9)] shift [(9, 7), (9, 7)]
DEC [(9, 7), (13, 7)]
sep [(9, 7), (9, 7)]
W [(11, 7), (11, 7), (11, 7), (11, 9)] shift [(11, 7), (11, 7)]
DEC [(11, 7), (15, 7)]
sep [(11, 7), (11, 7)]
switch 854 13
switch 602 12
failure (-0.016838850715216146, -0.0168388507150009)
failure (-0.05744106790394772, -0.05744106790372082)
failure (-0.22250707160183644, -0.2225070716016098)
logistic [[2, 23, 836], [2, 26, 777], [2, 28, 750], [3, 29, 677], [3, 28, 515]]
contact (1412.5862138380978, 1492.6230061162887) (1.5718380525516982, 1.6537478575142541)
journal row 5 -378.8888002644974
journal row 90 4.9334721264589065
journal row 100 1.70581194096424
journal row 50 0.718238949457016
tail jet 0.0092475 0.018705 0.07396 45.5177575
tail E (-0.100465478515625, 0.1015166748046875)
original panels -345.74778729788073
original panels 5.39461290689059
original panels 1.9879139564210524
original panels 0.7222032533155767
```
