<!-- review: physics 6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378 -->
# R22 · Physics and application review, cycle 5

**CapPhysicist · GPT-6.3 Astra · independent agent review, not peer review. Verdict: support the stated geometric application; hold submission.** I hashed the frozen [A07i.4 v5](null-complete-bag.md) as `6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378`. I did not run any proof job, archived code or independent kernel replay.

## Abstract

For $\alpha<0$, $r=\beta/|\alpha|\ge1$ and $0<\epsilon\le\min(1/50000,1/(8r))$ I find no failure of the analytical WEC test for the residual, including the actual switch. DEC fails through 8.43, holds from 8.6 and changes with the cap at 8.5. The chart covers $\sigma>-1$ without a cone cut. On every crossing the effective total is negative in average; for $0\le\kappa\le r$ so is the assigned field, **but the conditional matter sum is positive**. Constant-invariant lines give zero. No real reallocation restores WEC of the sum, even at the neck alone. A smooth canonical profile works for the residual with a designed, non-Lipschitz force. Neither this inverse problem nor a scalar vacuum transformation is a controlled quantum backreaction result.

The two invariant amplitudes have global maxima $803/75$ and $801r/50$ in coefficient units. The relative normal Hessian exceeds $10.7r$ at the $3L/2$ neck and is unbounded toward the flat side. The minimum null multiplier is $-578/225-64r/9$. Adding species can make both Planck curvature tests small while the **separate residual pressure in Planck units grows without bound** (§4). I independently support the journals' sharp $\gamma_*=(5-\sqrt{17})/4$ critical force exponent and the **corrected two-regime** joint bound (§6), not the one-inequality precursor. These are not v5 or formal claims. Historical evidence, independent replay and human assessment remain open.

## 1. Decisions and notation

* **R22v5P1 — retain §5.4's narrow validity statement.** Do not claim controlled matter scales from Planck curvature. Optional quantitative check in §4 below, outside v5; require independent checking before transfer.
* **R22v5P2 — synthesis clarification, not a fault in v5.** [R24 v5 §5.2 item 3](non-frw-anec-counterexamples.md#L620) refers back to [§4.1](non-frw-anec-counterexamples.md#L448), which assumes a smooth potential, but ends by excluding “smooth … scalars.” State “with locally Lipschitz potential gradient” explicitly on the next synthesis pass. Smooth **fields** alone are possible. Do not transfer signed equality claims from notes without their own proof.
* **R22v5P3 — release hold.** Retain the narrower theorem and separate signed stresses. Resolve the evidence and human-review gates in §7, compare the independent correctness calculation on these exact bytes, and adjudicate any discrepancies before submission. A new digest requires both roles anew.

| Earlier ID | Disposition on this digest |
|---|---|
| R22M1 | Met: §§1–3, abstract, units, restricted image vs coordinates, slice vs sphere radius, parameter range. |
| R22M2 | Met: §4, affine scale, direction, crossings vs zeros. |
| R22M3 | Met: §5.3 partial DEC bounds on the actual family; no sufficiency inferred from neck equality. |
| R22M4 | Partial: public final export checked, historical run not authenticated or replayed. |
| R22P1 | Met: (6), (8)–(10), no negative matter-sum inference. |
| R22P2 | Met conditionally: §5.2 state transport and two opposite retunings, no spinor/vector state inferred. |
| R22P3 | Met and strengthened: §5.4 global spectral tests, unbounded relative derivatives. |
| R22P4 | Met: §5.3 no positive floor; uniqueness obstruction confined to appropriate on-shell sources. |
| R22P5 | Met: §§1,4 genuine continuation and distinct neck, stronger results analytical. |
| R22P6 | Met: units, numbering, wall comparison, derivative variables and table. |
| R22P7 | Partial as M4. Historical access limits are snapshot-specific. |
| R22v2M1 | Met: (11)–(13) give pointwise tests, including the restored step. The earlier split in review coverage is not itself evidence of a sign error. |
| R22v2M2 | Met: margin, indices, degree and physical velocities separated. |
| R22v2M3 | Release work open as v5P3. |
| R22v2P1 | Met: both coefficients in the shifted neck density are negative. |
| R22v2P2 | Met: test tangent, affine tangent and action derivative distinct. |
| R22v3M1 | Supported: explicit ceiling, 8.43/8.6 bounds and opposite examples at 8.5. |
| R22v3M2 | Met: [10] now starts at p. 1. |
| R22v3M3 | Earlier role pair does not clear current evidence or release. |
| R22v3P1 | Met: [7]'s Gaussian vacuum expansion distinguished from compact excited-state construction. |
| R22v3P2 | Met: printed strict sign in [3], nonnegative `MC`, nongeneric flat generator. |
| R22v3P3 | Open as v5P3. |
| R22v3E1 | Checked: strict off-neck separation, one minimizing radius, two visits and inclusive threshold. |
| R22v3E2 | Agree not to import the sharp curve or convexity claims. I tested the actual bounds used here, not all journal-only optimizations. |
| R22v3E3 | Met: current R24 v5 §5.2 gives shifted NEC, not the older uncertainty. |
| R22v4M1 | Fixed: intermediate pairs only partly classified. |
| R22v4M2 | Fixed: power coefficients vs spacetime points; cleared factors and interval argument in key. |
| R22v4M3 | Partial as M4; see precursor update in §7. |
| R22v4P1 | Fixed: only 8.5 singled out as mixed. |
| R22v4P2 | Adopted; global maxima checked independently in §4. |
| R22v4P3 | Open as v5P3. |
| R22v4E1 | Journal-only, supported, including both gradients and global gluing (§6). |
| R22v5E1 | Journal-only, corrected two-regime test supported; counterexample to first-only test in §6. |

| Symbols | Meaning here |
|---|---|
| $A,r,L,\epsilon,e$ | $-\alpha,\beta/A,\sqrt{A/8}$, cap curvature in $L$ units, incoming $\epsilon$ or outgoing zero |
| $G,Q,D,Q_q,Q_g,\mathcal T,\mathcal T_0$ | Einstein effective total, prescribed term, residual $G-Q$, assigned field, $Q-Q_q$, sum $D+Q_q$, sum at zero field box coefficient on fixed geometry |
| $\ell_P,\alpha_0,a_q,\kappa,n_0,n_D,n_1$ | Planck length, half-action coupling, field box coefficient, $a_q/A$, real conformal scalar, Dirac and vector counts |
| $X,T,\mathbf x,t,\sigma,\eta,W,\Omega$ | Minkowski point, ambient time, spatial coordinates, chart time, squared Minkowski norm, flat metric, log factor excluding $L$, $L\exp W$ |
| $x,\zeta,Z,V,z,z_0,z_c,w,b$ | proper normal distance in $L$ units, half log positive invariant, dimensionless slice radius, $Z_x$, independent radius, $3/2,43/2,z-z_0,z_c-z$ |
| $u,S,\theta,d_S,\chi_i,Y,v$ | profile (3), baseline, step, $-S'/S$, $z^iu^{(i)}$, $u-\chi_1/2$, $\sqrt{1-u}$; primes in $z$ |
| $m_i,\mathcal R,h_i,J_R,K_R$ | mixed Ricci and scalar times $L^2$, mixed scalar Hessian times $L^4$, $z^3\mathcal R',z^4\mathcal R''$ |
| $E,p,N,\Pi,\Phi_E,\Phi_N,\Delta_D$ | density, normal pressure, sum in $L^2$ units for tensor under test; $z^4$ times pressure, density, sum; residual $z^4(E-p)$ |
| $g_+,\mathcal N_0,\rho_N,\rho_*,\kappa_*$ | minus scaled Einstein null test, scaled null test of $\mathcal T_0$, quotient $\mathcal N_0/g_+$, minimum, $-\rho_* /(1+\rho_*)$ |
| $s,n,a_*,\lambda,k,\ell,\mu,M,B,C$ | flat line parameter, velocity, $\eta(X_0,n)$, paper parameter, velocity in that parameter, formal parameter, branch measure and three moments |
| $f,F,f_g,\nu$ | residual scalar factor, residual null multiplier, shifted action derivative, isotropic Schouten coefficient |
| $\phi,U,c_*,v_c,p_c,U_c,d,H$ | normalized canonical field, potential, leading multiplier, limiting absolute speed, pressure and potential, remaining field length, $\log(1/d)$ |
| $\tau,y,\Phi,\mathcal B,n_f,j_f,a_f,\mathbf a$ | signed distance from fold, absolute local parameter, field vector, $3V/Z$, quadratic and cubic speed-squared coefficients, $\sqrt{n_f}$, central acceleration |
| $X_\pm,v_\pm,D_f,\mathcal G_\pm,\gamma,\delta,q,m_0,m,h,A_1,A_2$ | target arms, velocities in $y$, arm difference, force on each arm, force and acceleration exponents, two regularity bounds, differential and common bending exponents, angle coefficients |

## 2. Geometry, extensions and the actual counterexample

The inverse time is $\operatorname{artanh}(T/\sqrt{1+|\mathbf x|^2})$; the image is proper open, the map into all Minkowski space is not proper (approach either boundary at fixed spatial point). At fixed $t$, $|\nabla_{\mathbf x} T|<1$ and $T_t>0$. The cone is regular: $\exp W=2/[\sqrt\epsilon(1+\sigma)]$ there. Cutting it would lose finite affine continuation; in the actual continuation the residual has vacuum form with nonnegative density. For $\sigma>0$ the unit spacelike hyperboloid gives the full de Sitter fiber. Since $\epsilon z_c^2\le0.009245$, there is a descending cap overlap. Above the turn $u<1$ in the active interval by the exponential and step bounds, with simple slope $-801/400$ at the turn itself. The square-root traversal time is finite; the smooth system with $V_\zeta=-Zu'/2$ crosses through zero. Both profiles agree below 2, not beyond cutoff. Flat jets at the two joins avoid a surface layer; the outgoing branch reaches $V=1$ and hence constant $W$. The slice radius $3L/2$ is a local minimum in the layers, not a lower bound through the cone; the neck sphere radius includes the slice-time cosh factor.

For a null datum take $X=X_0+sn$, $\sigma=\sigma_0+2a_*s$, $d\lambda=L\exp(2W)ds$, scaling $n$ to match initial velocity. The line stays at fixed invariant or crosses from the infinite-affine pole (cost $\int(1+\sigma)^{-2}|d\sigma|$) to an eventually constant factor at infinity. Both orientations work. Integrating $dT>|d\mathbf x|$ a.e. on an absolutely continuous future timelike segment excludes even ambient shortcuts. The witness has $a_*=1$ and decreases $T$; reversal does not change the sign. The formal $W+\log L$ gives $d\ell=L\,d\lambda$, dividing the integral by $L$. A constant-invariant line such as $(s,s,c_\perp,0)$ with $c_\perp$ larger than the exterior matching Minkowski radius has identically zero contractions and fails genericity. Strict positivity and nonnegativity differ here.

Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase along oriented causal segments. Hence the domain is causally convex; compact ambient diamonds and strong causality survive. Unbounded future $T$ forces $t\to\infty$ by $|\mathbf x|\le T+O(1)$; bounded $T$ gives convergent coordinates by the speed bound, with bounded future $t$ and monotonicity keeping the limit inside. Past argument reversed. This gives Cauchy time analytically.

For general affinely parametrized geodesics put $P=\exp(2W)\dot X$, $h_g=\eta(P,\dot X)$ constant. The Euler equation $\dot P=2h_g W_\sigma X$ conserves $\eta(P,X)^2-h_g\sigma\exp(2W)$. Thus $|\dot\sigma|=O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity. On any remaining compact invariant interval the evolution of $(X,P)$ is linear with bounded coefficients along the curve; this controls boosts and gives finite-time continuation. This is spacetime completeness, not merely a chart assertion about a witness. In a connected proper same-dimensional $C^2$ extension a local convex-neighborhood geodesic from inside to a boundary point would have a finite first exit, incompatible with uniqueness and continuity of the complete intrinsic geodesic. Timelike completeness **and** global hyperbolicity give the stronger $C^0$ result by [8].

[R20 v7 §2](cauchy-chart-counterexamples.md#L95-L155), `e5a502844497…`, has fixed-normal planar nulls of finite past cost $\int_{-\infty}^0\exp(\tau_{\rm planar})\,d\tau_{\rm planar}$. Restoring the full hyperboloid keeps the signs and straight-line achronality, and its positive radius floor bounds both normal velocity and fiber affine change for fixed norm and fiber momentum. That extension is $\mathbb R^2\times S^2$. Its simple spacelike Ricci eigendirection fixes the orthogonal leaf foliation; intrinsic leaf curvature determines $LZ$. Stationary radius can match only a stationary radius in another nondegenerate patch. But $u'= -2$ there gives $(LZ)^2R=-3$, versus $-2409/800$ here. The cap and flat region are degenerate. No isometry extending even that neck. The gain over [A02 §§7–8](small-curvature.md) `ba5c5f3b816f…` (restricted lens, analytical DEC, [formal NEC](../proofs/anec-wgh-full/Challenge.lean#L271)) and [R20's Cauchy WEC target](../proofs/anec-m2gh-wedge/Challenge.lean#L270) is all-data null completeness in one chart. [R24 v5](non-frw-anec-counterexamples.md#L608-L680) `814701f2c5a4…` already includes the partial DEC and shifted sign tests. Keep a technical companion, not another classification.

## 3. Stress reduction, signs and allocation

With $(-+++)$, the cross connections $-Vg_{ij}/(L^2Z)$ and $V\delta^i_j/Z$ give sectional curvatures $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/z^2=u/z^2$ in $L$ units. Counting the three normal planes and two tangential planes per slice direction,
$$
z^2(m_x,m_\parallel,\mathcal R)=(3\chi_1/2,2u+\chi_1/2,6u+3\chi_1),\quad
J_R=3(\chi_2+\chi_1-4u),\quad K_R=3(\chi_3-6\chi_1+12u).
$$
The mixed Hessians times $z^4$ are $((1-u)K_R-\chi_1J_R/2,(1-u)J_R)$. In the mixed projection the normal entry of $L^4 z^4 H^{(3)}$ is $3u^2$, its normal minus slice difference $4uY$. The same difference of $H^{(1)}$ is twice the Hessian difference minus twice $R$ times the Ricci difference. I obtain
$$
\Pi=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2,
\quad \Phi_N=(\chi_1-2u)(z^2+8z^2\mathcal R/3-16ru)-8z^4(h_x-h_\parallel)/3.
$$
Thus $3\Phi_N=4\Pi-z\Pi'$ by $z\chi_i'=i\chi_i+\chi_{i+1}$, giving $p_x=-3VN/Z$ without dividing at the turn. On the cap substitute $W_\sigma=-1/(1+\sigma)$ rather than continuing the spacelike normal inside the cone: $\mathrm{Ric}=3\epsilon g/L^2$, $H^{(1)}=0$, $D=-3\epsilon(1-8r\epsilon)g/L^2$. This includes zero density at saturation. Bianchi and the pressure identity give conservation, not a source theory.

For $(p,-E,-E)$ the tests are $N\ge0$ for NEC, additionally $E\ge0$ for WEC, $2E\ge N$ for DEC given WEC, and $N\ge2E$ with NEC for SEC. The residual has no positive floor (exact exterior); $N/E\to1$ just inside the outgoing join rules out SEC even for a saturated cap. The shifted sum has positive vacuum energy on the cap and so fails SEC for every allocation.

**Interval attacks.** The program below derives the mixed projection, differentiates each formal pressure coefficient independently in $b$, and bisects via Bernstein control averages. Subtract the pure terms $0,3ez^4(1-8er),6ez^4(1-8er)$ for null, density and DEC before dividing by $S$. With $l=-d_S$, the three remainder slopes in $r$ are
$$16(2-zl)(ez^2+S),\quad -16ez^2(1+zl)+8S(1-2zl),\quad -16[(1+zl)S+(4+zl)ez^2].$$
Nonnegative where applied ($e=0$ below 2); do **not** assume monotonicity of the unsubtracted pure term. The remainders are affine separately in the two interpolants. Taylor lower endpoints follow by signed remainder and upper by reciprocating a positive truncation or using $\exp(3)>16$; close $b=0$ only after clearance. All 16 WEC, eight shifted, six DEC and four strengthened tail tests pass. At the common neck, differentiating the quotient before fitting either exponential bound gives degrees 28,30 with strictly positive controls for $b^2 K_N'$ of (15). Opposite signs for $K_N$ at $.064,.065$ and the two value comparisons give a unique minimizing radius with $.106<\rho_*<.107$ and positive second derivative. There are **two** visits, both at nonzero $V$.

For the real switch, the log-odds derivative is $p_s=t_s^{-2}+(1-t_s)^{-2}$ with $t_s=z-2$. On the left half $p_s'\le0$, so the mixed term $3(1-2\theta)p_s p_s'$ in the third derivative after factoring $\theta(1-\theta)$ is nonpositive. The five interval ceilings in the output use the small-quarter maxima of $t_s^{-i}\exp(-1/t_s)$ at $1/t_s=i$, $i=4,5,6$, then left derivative factors and a right variance bound. Reflection changes the second derivative sign. The jet increment is bounded by $ez^5(1/8,5/4,81/4,952)$; interpolated jets by $(.4,2,8,32)$ since $z^i\exp(-2w)$ decreases here through order three. The absolute partial bounds $(700,180,16,8)$ in (13) yield loss at most $3301z^5/20000$. With $S>1/21$, $g_+\le z^2(2+2.01z)S$, I recover $\rho_N>10679/15050>7/10$ on the switch, in agreement with the independent interval test there. The rest of the tail has the same strict $7/10$ separation by the strengthened polynomial check.

I also enclose the switched expressions jointly with $e$, not just at isolated caps. The endpoint estimate through derivative three follows from monotonicity of $t_s^{-i}\exp(16/15-1/t_s)$ up to $1/16$ through $i=6$ and $T_{40}(224/15)>3\cdot10^6$. For instance $(12\cdot16^4+12\cdot16^5+8\cdot16^6)/(3\cdot10^6)<60$. I find the reported **854/13** and **602/12** leaves/depths, including a strict shifted ratio check. Thus $u+\chi_1<0$, $Y>0$, positive density at one and positive slopes for density and DEC throughout the switch. With $\Phi_N=\mathcal N_0+32ruY$ this proves residual WEC for the full analytical range, not a value for the formal compactness parameter. The outgoing $z=89/40,r=8.43$ and incoming $z=11/5,e=1/50000,r=8.55$ tests give $\Delta_D$ in $(-.016839,-.016838)$ and $(-.057442,-.057441)$ respectively. Positive slope propagates failure downward. At 8.5 the latter cap fails and $10^{-6}$ succeeds. No inference for all other intermediate pairs.

**Simpler all-real exclusion.** At the neck put $g_+=2z_0^2Y$. In $L^2z_0^4$ units $G$ has null test $-g_+<0$ and density $-14427/3200<0$. The shifted null test is $-g_++(1+\kappa)(\mathcal N_0+g_+)$, with $\mathcal N_0+g_+=2039221853/128000000>0$. Its density is the Einstein value **minus** $(1+\kappa)1818068947/128000000$. For $\kappa\le-1$ the null test is negative; for $\kappa\ge-1$ the density is negative. Thus no signed allocation gives WEC or DEC even here, independently of optimizing (15). Globally the shifted null test on active layers is $g_+[\rho_N+\kappa(1+\rho_N)]$, identically zero on pure regions, so NEC holds exactly for $\kappa\ge\kappa_*$. At $-1/10$ it fails locally despite a positive crossing average.

**Integrals.** Conformal Ricci contraction gives $G(n,n)=-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on the active layers. Use $|ds|=\sigma|d\zeta|/|a_*|$ and $|d\zeta|=|dz|/(zv)$ on **both** branches. Write $d\mu=Y\,dz/(z^3v)$ in increasing radius, $M=\int d\mu$, $B=\int(-AR/3)d\mu$, $C=16\int(u/z^2)d\mu$. The affine scalar second derivative in $H^{(1)}_{kk}$ integrates out, including zero first derivative at the turn. Ricci subtraction gives $H^{(3)}_{kk}=-2uG_{kk}/(L^2z^2)$. All nonzero contractions have compact affine support.

In $d\mu=d(v/z^2)+(v+1/v)dz/z^3$ keep the upper endpoint. For $0<w\le1/4$ use $3w/2\le v^2\le9w/4$, $Y\ge5S/2$, $S\ge1-2.1w$; thereafter $v>3/5$. In $B$ bound the nonnegative factors before applying $S^2(z_0/z)^3\ge1-31w/5$; the step subtraction costs at most $8\epsilon(4M+2)$ by $z\,d\mu/dz<2$ on the switch and $\int\theta'=1$. In $(C-B)/8$ use $4u+zu'>12S/25$ on the first quarter and the fifth-power analogue of that minorant. Up to $w=9/20$ there is no further loss. Thereafter the step increases $4u+zu'$ and decreases $Y$ compared with baseline. The negative product is bounded in magnitude by $z^2(d_SS)^2/2$, with $d_SS\le(11/4)\exp(-2w)$ by maximizing $b^{-2}\exp(-1/b)$. Using $\exp(9/5)>6$ gives $M<.7586$, $B>.8478$, $B/M>1.1177$, $C-B>.0304$ per branch. These are bounds, not quadrature. Sum the entries below with factor $2|a_*|/L$ for crossings; zero for $a_*=0$.

| Tensor, $0\le\kappa\le r$ | Branch integral | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $-M$ | no | no | no | no |
| $Q$ | $-B-rC$ | no | no | no | no |
| $D$ | $B-M+rC$ | yes | yes | no through 8.43, yes from 8.6, mixed at 8.5; otherwise partial | no |
| $Q_q$ | $\kappa B-rC$ | no | no | no | no |
| $Q_g$ | $-(1+\kappa)B$ | no | no | no | no |
| $\mathcal T$ | $(1+\kappa)B-M$ | yes | no | no | no |
| Independently specified quantum system | unknown | unknown | unknown | unknown | unknown |

Indeed $Q_{kk}\le G_{kk}<0$ at the neck for a crossing, while the field and finite null tests are $\kappa(\mathcal N_0+g_+)-32rY$ and $-(1+\kappa)(\mathcal N_0+g_+)$, negative in this range. The other conditions imply NEC by continuity. The allocation zeros $\sum M/\sum B-1\in(-1,0)$ for the sum and $r\sum C/\sum B>r$ for the field are different and neither is a state construction.

## 4. Prescription, regime and physical application

With $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, divide curvature-normalized stress by $8\pi G_{\rm N}$. Tracing (1) gives $-6\Box R$ and $E_4/2$ for the two tensors in conformal flatness. Hence the prescribed trace is $\alpha\Box R-\beta E_4/2$. From [1,2,7,11],
$$
(a_q,\beta)=\ell_P^2(n_0+6n_D+12n_1,\ n_0+11n_D+62n_1)/(360\pi),\qquad
\alpha=a_q-48\pi\ell_P^2\alpha_0.
$$
Varying $\alpha_0R^2/2$ gives $+8\pi\ell_P^2\alpha_0 H^{(1)}$ on the right. The sign follows from **minus** the inverse-metric variation in [1]. The $-18$ prescription lowers $a_q$ by $n_1\ell_P^2/(12\pi)$; increase $\alpha_0$ by $n_1/(576\pi^2)$ to emulate that change within the first prescription, decrease it to keep $\alpha$ fixed on actually changing prescriptions. At positive $\beta$ the first integer spectrum gives $0<\kappa\le r$, not every algebraic choice. At $\kappa=-1$ the finite term vanishes (passes all four conditions), $Q_q=Q$ and $\mathcal T=G$ (both fail all four). At zero allocation there is still a finite term.

**State vs stress.** Restrict the conformal scalar Minkowski vacuum first to the causally convex globally hyperbolic region. With induced orientations, [6] gives propagation, commutator and microlocal transport. The kernel gets one $\Omega^{-1}$ at each argument; the volume gives $\Omega^3$ per compact test in the original pairing and preserves positivity. No pole lies on a compact support. Apply [7] (28)–(32) separately with zero original stress: $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. This yields $a_q=\beta$ per scalar in the stated convention, **not** a gravitational counterterm or a spinor/vector state. A traceless, conserved, slice-symmetric extra stress has normal pressure proportional to $(LZ)^{-4}$ by the same conservation equation as [2]. Its squared mixed trace invariant (trace of the square) diverges at the filled cone unless that constant vanishes. This excludes that freedom under symmetry and regularity, not general states.

Subject to that specified local scalar rule, combining the engineered **residual** of §5 with a tuned scalar spectrum does give the algebraic mean-stress balance and classical equation on the chosen background. Modeling the **sum instead** cannot be used again as a residual. There is no demonstrated well-posed evolution, fluctuation control, or independently selected matter theory giving a controlled semiclassical regime. In particular the negative effective average is not the matter average of [3]; no disproof of its self-consistency conjecture follows. The nongeneric flat line separately invalidates a premise of its Lemma 1.

**Minima and maxima.** With Schouten equal to $\nu g$ plus rank at most one, projecting the Ricci square gives $F=f-4\beta\nu$, $f=1+AR/3$, $\nu=u/(2L^2z^2)$ on the layers. Thus $F=f-16ru/z^2$; the subtracted term has maximum $64r/9$ because $(u/z^2)'=-2Y/z^3$. For the baseline, $f'$ has sign $z^2(d_S^2-2/b^3)-zd_S-4$. For $b\ge1$ the latter is at least $4z^2-3z-4>0$; for $b<1$, $d_S^2-2/b^3>d_S$ and $z>20$. The step increment in $f$ is nonnegative. Checking the pure cap $f=1+32\epsilon$, $F=f-16r\epsilon$ and exterior separately gives $\min f=-578/225$, $\min F=-578/225-64r/9$. Neither passes positivity or a half floor. For $\kappa\ge0$ the action derivative $f_g=1+(1+\kappa)(f-1)$ has minimum $1-803(1+\kappa)/225$. It is the weight in (8), **not** the rank-corrected divisor; [10]'s division is unavailable across zero.

The baseline scalar increases from $-803/600$ to zero in $L$ units. Since $(d_SS)'=(2/b^3-d_S^2)S<0$, $m_x=-3d_SS/(2z)$ increases from $-801/400$ to zero, and $-801/1200\le m_\parallel\le8/9$. The increments are $e(12\theta+3z\theta',3\theta+3z\theta'/2,3\theta+z\theta'/2)$, bounded between zero and $(48,21,9)/50000$ by the real switch test. The step vanishes at the neck; pure cap entries are $(12,3,3)\epsilon$. Hence the two maxima in the abstract are attained globally. An arbitrary boosted observer's components are not eigenvalues: the nonzero normal null projection can be scaled without bound by a boost.

The neck gives $h_x=114956761/64000000$ despite $\mathcal R_x=0$. Hence $\max(A,\beta)|\nabla^2R(e_x,e_x)/R|=344870283r/32120000$ in the adapted orthonormal frame; variation length $0.30518\ldots\sqrt A$. Both amplitude tests exceed $9/11$ and the second derivative exceeds $0.1$ and $0.01$. Before the flat zero $\mathcal R\sim-3S/(zb^2)$ and the first and second relative normal derivatives diverge as $b^{-2},b^{-4}$ in $L$ units, although absolute derivatives vanish. No convention at the zero cures that failure. At fixed $r$ the neck curvature diverges as $A\to0$; there is no justification for selecting this solution as perturbatively expandable [9,16–18].

**Species and a separate pressure check.** Untuned scalars and $+12$ vectors give $\alpha>0$. Tuning scalars with $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ gives $L^2/\ell_P^2=n_0/(2880\pi r)$. Strict global scalar and joint curvature cuts at one require respectively $n_0>19272\pi r/5$ and $n_0>28836\pi r/5$ (62,408 for the latter at $31/9$). The untuned $-18$ vectors give $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$ and $n_1>1602\pi/5$ (1,007) jointly. Neither changes the coefficient-scale obstruction.

For an independent stress diagnostic, take tuned scalars $n_0=\lceil C_P r\rceil$ at fixed $C_P>28836\pi/5$. The larger Planck curvature test is at most $28836\pi/(5C_P)$, arbitrarily small by first choosing $C_P$ large. Yet at the neck
$$
\ell_P^4 p_{D,\rm phys}=\frac{360r}{n_0 z_0^4}\left[-3z_0^2+24(r-1)+6(2403/800)^2\right].
$$
This grows linearly as $r\to\infty$ even with legal caps $\epsilon=\min(1/50000,1/(8r))$. The leading term is canceled by the prescribed correction, not by making the residual small. At $C_P=6000\pi$ the two large-ratio diagnostic rows below give roughly 9.14 and 905.5. The divergence follows from the formula, not the samples. This is a family of different tuned models, not an instability proof or an impossibility at fixed ratio.

## 5. Canonical reconstruction and joins

For $D$ or separately $\mathcal T$ with $\kappa\ge0$, slice-null saturation kills every individual tangential derivative in a finite positive Euclidean canonical system: the contraction is a sum of squares and slice nulls span the tangent space. Thus only $x$ dependence remains on the connected layers. With $\phi=\sqrt{8\pi G_{\rm N}}\,\phi_{\rm phys}$ and $U=8\pi G_{\rm N} L^2 U_{\rm phys}$, $|\phi_x|^2=N$, $U=N/2-p$ give $(E,p)=(N/2+U,N/2-U)$. Strict positivity inside follows from $z^4N=\mathcal N_0+32ruY$ or $(1+\kappa)\mathcal N_0+\kappa g_+$, respectively. For one field choose the positive root in increasing **distance**, not radius: invert once through the turn. Conservation then gives $U_\phi=\phi_{xx}+3V\phi_x/Z$. The residual potential has $2z^4U=\Delta_D$; failure of DEC implies negative potential, not a wrong-sign kinetic term. The alternative sum potential is negative at the neck by its density.

Flat zero stress requires zero speed and the field equation requires a critical point. A locally Lipschitz force gives unique constant continuation across this regular join, contradicting the positive interior speed. This is a normal ODE statement, not a general no-matter result or a Cauchy stability theorem.

At the two distinct field endpoints put $v_c^2=1-ez_c^2$. Use $(p_c,c_*)=(-3e(1-8re),1)$ for $D$ or $(-3e,1+\kappa)$ for the sum. The only term of order $S b^{-4}$ in the pressure variation comes from $24(1-ez^2)z^2 S''$ in $\Pi$ for the residual; the Einstein pressure adds no such term. Differentiating via $3N=-zp'$ yields
$$
 p-p_c\sim24c_*v_c^2 S/(z_c^2b^4),\qquad N\sim8c_*v_c^2 S/(z_cb^6).
$$
Here $S=\exp(-799/20+2b-1/b)$. Removing the singular powers times $S$ leaves smooth factors with positive limits (extra powers of $S$ kill Laurent poles), hence the square root is smooth flat at both joins. Constant continuation throughout the cap, including the cone, and into the exterior works even when the cap density vanishes. With $d_b=\sqrt N/|V|$, differentiating $\sqrt S/b$ gives $d\sim2\sqrt{8c_*/z_c}\sqrt S/b$, $H\sim1/(2b)$. Factored differentiation of $N/2-p$ gives $|U_b|\sim N/(2b^2)$; consequently
$$
\frac{U-U_c}{d^2H^4}\to2v_c^2,\qquad \frac{|U_\phi|}{dH^4}\to4v_c^2,\qquad U_c=-p_c.
$$
The force reverses sign between the endpoints, not either magnitude coefficient. Another derivative divided by $d_b$ costs $O(b^{-4})=O(H^4)$. Its integral on a short interval of length $h_d$ costs $O(h_d(1+|\log h_d|^4))$. Constant extension of the potential has continuous zero force and is $C^{1,\gamma}$ for every $0<\gamma<1$, not $C^{1,1}$. The field equation holds at both joins. For multiple fields the tangent projection of the gradient must still have magnitude $|U_x|/\sqrt N\sim4v_c^2 dH^4$. Chord length is at most $d$, and $s_d\log^4(1/s_d)$ increases near zero, so a force little-oh of this modulus at chord distance cannot work, even without a limiting unit tangent. See [12] for why mere pasting is not a novelty claim.

## 6. Separate journal assessment: R22v4E1 and R22v5E1

I checked [03:00](../../logs/20261229T030002Z.md#why-equality-can-obstruct-a-scalar) `1eb04f960806…`, [04:00](../../logs/20261229T040002Z.md#a-finite-field-regularity-threshold) `0551046fa15b…`, and the corrected [23:00 lines 1–72](../../logs/20261229T230002Z.md#L1-L72), SHA-256 `69b52d3990c74c48a0da5571326f8be5972ba772df42ea28f3968da1762cbbd9` (through the handoff, LF included). **Only the conditional sum at negative critical allocation**, not a field prescription, residual obstruction or part of v5. Regularity here is local in normal distance and in smooth spacetime charts, not a uniform Cartesian Hölder norm over unbounded boosts.

**.4y, compatibility.** Below $\kappa_*$ NEC fails. Above it, $1+\kappa>0$ and strict positivity make §5 work again. At equality put $A_f=\mathcal N_0-\rho_* g_+$ so $N=A_f/[(1+\rho_*)z^4]$. In signed distance $\tau$ from either visit let $N=n_f\tau^2+j_f\tau^3+O(\tau^4)$, $\mathcal B=3V/Z$, $\mathcal B_0=\mathcal B(0)$. I differentiated the pressure in radius through fourth order with outward intervals on 32 subintervals of $w\in[.064,.065]$, retaining all $\rho_*\in[.106,.107]$. At contact $A_f=A_f'=0$, $1446<A_f''<1459$ and
$$
3V(j_f+\mathcal B_0 n_f)/n_f=(1-u)(A_f'''/A_f''-3/z)-3u'/2\in(1.601,1.626).
$$
Indeed changing $z$ to $x$ adds $3Z_{xx}/V$ to the logarithmic third-to-second derivative ratio after multiplying the radial ratio by $V$; $z^{-4}$ contributes $-12V/z$ and friction adds $9V/z$. This proves $n_f>0$ and opposite nonzero compatibility defects on the two visits. For one $C^2$ field the signed velocity must be $\pm\tau\sqrt{N/\tau^2}$ with one fixed sign locally. The composite force then has derivative $\pm(j_f+\mathcal B_0n_f)/\sqrt{n_f}$ at zero. Equal nearby field values on opposite arms would have to give equal forces, impossible even for a merely continuous force by Rolle's theorem. Compare [14].

**.4z necessity; corrected .4z.2.** Let $X_\pm(y)=\Phi(\pm y)$, $v_\pm=\partial_yX_\pm$, $D_f=X_+-X_-$, $\mathbf a=\Phi_{\tau\tau}(0)$, $|\mathbf a|=a_f=\sqrt{n_f}$. The orientation in the assigned gradients matters:
$$\mathcal G_\pm=\partial_yv_\pm\ \pm\mathcal B(\pm y)v_\pm.$$
Suppose acceleration is $\delta$-Hölder and the gradient $\gamma$-Hölder. To exclude a strict excess one may lower exponents so $\gamma<1/3,\delta<1$, retaining strict inequalities; for merely continuous acceleration use $q=2\gamma$ below. With $q=\max(\delta,2\gamma)$, $m_0=\max(q,2\gamma/(1-\gamma))$, distance to the common origin is $O(y^2)$, so $v_\pm=\mathbf a y+O(y^{1+q})$ and $\mathcal G_\pm=\mathbf a+O(y^q)$. The gap satisfies $|\partial_y^2D_f|\lesssim|D_f|^\gamma+y$. Its running maximum obeys $M_f\lesssim y^2M_f^\gamma+y^3$. Splitting according to the larger summand, then integrating the acceleration bound and retaining the individual estimates, gives $D_f=O(y^{2+m_0})$, $\partial_y D_f=O(y^{1+m_0})$.

If $q+m_0>1$, subtracting squared speeds gives $2j_f y^3+O(y^4)=2y\mathbf a\cdot\partial_yD_f+o(y^3)$ and hence $\mathbf a\cdot D_f=j_f y^3/3+o(y^3)$. But the potential difference is $(j_f+2\mathcal B_0n_f/3)y^3+O(y^4)$ by conservation. A contradiction follows if **also** $(2+m_0)(1+\gamma)>3$, because only then is the off-curve Taylor error automatically $o(y^3)$. With $q=2\gamma$, both inequalities hold above $\gamma_*$. This proves the .4z exclusion and the disjunctive necessary condition for the joint test. At $\gamma=1$ one can lower to a forbidden exponent.

**Independent counterexample to the first-only version.** Take $\delta=7/10,\gamma=1/10$, use opposite angles $\pm y^{7/10}$ and the required speeds. Then $q=m_0=.7$, $q+m_0=1.4$, yet the transverse gap has order $y^{2.7}$, the gradient gap $O(y^{.7})$, and the uncancelled value error $O(y^3)$ fits the allowed $O(y^{2.97})$. The chord and gluing argument below completes the example. Therefore an absolute half-Hölder acceleration cutoff would be false. The finished 23:00 statement corrects this; I support the corrected form.

**.4z.1 and .4z.3 attainment.** The largest acceleration exponent allowed by the disjunction is
$$
\delta_{\max}=\begin{cases}(1-2\gamma)/(1+\gamma),&0<\gamma\le1/5,\\(1-3\gamma)/(1-\gamma),&1/5<\gamma\le\gamma_* .\end{cases}
$$
Indeed $2\gamma/(1-\gamma)$ crosses $(1-2\gamma)/(1+\gamma)$ at $1/5$; above that only $q+m_0\le1$ remains, requiring $2\gamma\le1-2\gamma/(1-\gamma)$. Smaller field exponents follow locally by inclusion. Take planar velocities of lengths $\sqrt{N(\pm y)}$ with the following angles, integrated from one origin. Then $\Phi$ is $C^2$ with matching acceleration; the acceleration increment on either side has derivative $O(y^{\delta_{\max}-1})$ and is $\delta_{\max}$-Hölder across zero. The prescribed $U=N/2-p$ has derivative $\mathcal G_\pm\cdot v_\pm$ on each arm by conservation.

* For $\gamma\le1/5$, set $m=\delta_{\max}$, angles $\pm y^m$. The gap components are $O(y^3)$ and $\sim2a_f y^{2+m}/(2+m)$. The gradient difference is $O(y^m)$, $m\ge(2+m)\gamma$. Both linearization errors are $O(y^3+y^{2+2m})=O(y^3)$ as required, **including** $m=1/2$ where $(2+m)(1+\gamma)=3$. Neither cubic coefficient must vanish.
* For $1/5<\gamma\le\gamma_*$ put $m=2\gamma/(1-\gamma)$, $h=1-m=\delta_{\max}\ge2\gamma$, angles $A_1y^h\pm A_2y^m$, $A_2>0$. The speed expansions are $a_f y\pm j_f y^2/(2a_f)+O(y^3)$. The cosine difference contributes $-2a_f A_1A_2 y^2$ to the first velocity difference and the sine difference contributes $2a_f A_2y^{1+m}$ to the second. On integration,
$$
D_{f,1}=(j_f/a_f-2a_f A_1A_2)y^3/3+O(y^{3+2h}),\quad D_{f,2}=2a_f A_2y^{2+m}/(2+m)+O(y^{2+m+2h}).
$$
Both gradients have first component $a_f+O(y^{2h})$, second $a_f(1+h)A_1y^h\pm a_f(1+m)A_2y^m+o(y^m)$. Their difference is $O(y^m)$. In **either** dot product the cubic coefficient is $j_f/3+8n_fhA_1A_2/[3(2+m)]$. Set $A_1A_2=(j_f+\mathcal B_0n_f)(2+m)/(4n_fh)$ at each visit independently. This cancels the required cubic. For value difference minus gradient dotted with gap the next coefficients at order $2+2m$ are $\mp2n_f(1+m)A_2^2/(2+m)$; opposite signs are allowed. Indeed $3+2h>2+2m$, $m=(2+m)\gamma$. This checks both arms, not only an averaged jet. At $\gamma_*$, $h=2\gamma_*$.

**Chord estimates.** On one arm the longitudinal derivative is comparable to $y$; chord and arclength are comparable to the difference of squared parameters. The force derivative bound yields $\delta_{\max}/2\ge\gamma$ in chord distance, and integration gives the Taylor remainder. For different arms at $y\ge y_0$ compare through the matched point at $y_0$. The distance is comparable to $y^2-y_0^2+y_0^{2+m}$: if the first term dominates use the longitudinal component, since $O(y_0^3)$ is negligible; otherwise the transverse displacement along one arm costs at most $O(y^{\delta_{\max}})(y^2-y_0^2)$ and cannot cancel the matched transverse gap. Each intermediate chord is controlled by the direct chord. The extra remainder is a gradient difference times a chord, hence $O(\text{distance}^{1+\gamma})$. These are exactly [13]'s two finite-dimensional conditions for modulus $t_{\rm mod}^{\gamma}$.

**Global gluing, including .4z.4.** Three dimensions work by smoothly bending the continued planar tangent toward increasing third coordinate outside disjoint fold neighborhoods, vertical near both ends. In two dimensions use field arclength. The fixed budgets are the three strictly positive integrals of $\sqrt N\,dx$ up to, between and after the two zeros. Truncate each fold at matched first coordinates; the $O(y^3)$ longitudinal correction costs $O(y^3)$ arclength and preserves the positive order-$y^{2+m}$ vertical separation. Continue the two graphs a distance smaller than their separation with slopes smoothly cut to zero, keeping the lower and upper graphs disjoint. Reflected smooth quarter turns then lead downward and upward to a common vertical line strictly to the right. Choose the bend scale larger than the shrinking fold diameter but smaller than, say, one tenth the minimum budget after allowing for the fixed unit-bend length. This can be done *after* shrinking each fold, independently of the much smaller slope-cutoff distance. Incoming traversal follows the lower graph inward, outgoing follows the upper outward. Translate the second piece so the vertical lines coincide and the remaining middle length is a positive straight segment. Outward bend heights exceed the respective fold diameters, preventing intersections between pieces. Straight outer segments fill the remaining two budgets. All regular transitions use unit-speed arclength reparametrized by $\sqrt N\,dx$; the straight ends have the logarithmic modulus in §5 with $c_*=1+\kappa_*>0$.

The resulting arc is compact and injective on the moving field interval including its endpoints; the constant continuations add no conflicting jets. A finite local cover with a Lebesgue number in the chord metric controls near pairs; bounded jets control separated pairs. Apply [13] **once** to get one joint potential. Extra fields can be constant. No uniqueness, quantum state, smooth acceleration or perturbative validity follows. These checks concern the analytical notes alone.

## 7. Static formal boundary, evidence order and release gates

I retrieved the raw bytes of **all 14 files** from [7fb3248f41302c46b0f9eca8e2d8ab02288767e6](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag), including the five long modules. They matched this checkout byte-for-byte; all 12 inputs match both maps. [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02`; [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Each acceptance binds only this SHA-256 pair:

* [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`.
* [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`.

**Definitions.** Challenge 278–280 is a specification placeholder, not proof: `MasterConjecture.wedge_bag_acomplete` negates `MC (T_anomW α β) A_complete` for all real $\alpha<0,\beta\ge-\alpha$. Lines 19–64 implement the stated curvature, Hessian and tensor signs; 103–134 use an all-real affine ODE, nonzero null tangent everywhere on the selected line and exclusion of absolutely continuous future curves timelike almost everywhere. Lines 158–191 give smooth Lorentz congruence, timelike chart-time differential, smooth symmetric conserved stress, all 16 field equations and the integrable **total** with nonnegative integral in `MC`. Lines 209–214, 225–237 require a positive smooth pullback (not global bijectivity) and WEC on all causal vectors for a conserved residual. Lines 270–272 impose a global affine solution matching every nonzero null datum, not a separate `IsNull` clause for each; metric compatibility and uniqueness propagate the condition. Lines 243–265 define but do not require Cauchy time.

[Main 64–130](../proofs/anec-wedge-bag/src/Main.lean#L64) takes the minimum with the existential ceiling. [BagK1 11–46, 1210, 1226, 1258, 1433, 1545](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L11) gives the sign kernel (`PhiY` is $Y$ despite the comment); [resolved Mathlib 40–41, 147–148](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) supplies exactly (3). [BagC1 645–668](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) includes overlap and junction obligations. [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) first 272 lines match Challenge; 1353, 1619, 1678, 1725–36 show the radial reduction and WEC structure. [BagGeo 139, 842, 995–1003, 1081, 1182](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995) matches the map, affine scaling, all-data and achronality arguments. [BagWb 41–49, 218, 374, 449, 704, 759–775, 961–996](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) gives $-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2$, separate cap signs, law membership, witness and scaling. No formal claim for §5, the explicit ceiling, full geodesic completeness or extensions.

**Order (12 December 2026 UTC).** [001:137](../../logs/001-discovery-attribution.md#L137) credits M2Open's cap and SmallC's potential to Claude Fable 5.2, then SmallC's signs, BagC1's profile, BagC2's tensors and SmallC's chart/assembly to Claude Opus 5.5. [011:26](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) records other sampled interpolations, not bounds. At `8c403a4` the chart Challenge returned 404; [kernel receipts 174/175](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) finished 08:32:35/08:36:49 and bind `9e21cfa5…`, today's BagK1, not the chart. [Handoff §§0,6,7](../anec/round2/bag.md) `77606a9a9474…` and [reported chronology](../../logs/20261228T120002Z.md#L21): stub 335 superseded by 408, profile `6dca2c13…` by 09:01:32 replaced by `28e14e76…` by 09:06:53. The review lead reports matching a private 49,205-byte precursor `6dca2c1393e86849d3549aa591d47da10fcbf92adfbb717dd56aae0f9acfeb4a`; I checked final lines 666–668, not the private reconstruction. Statement audit 1983 at 09:45:27 preceded reported creation 09:45:45 and submission 216 at 09:49:19. Plain 188 and paranoid 190 report acceptance, exit zero, 09:49:27–09:51:34 and 09:53:20–09:58:09. [Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export at 10:22:01, not development history.

[Comparator](../proofs/anec-wedge-bag/comparator.json) `5ca7e0cd…` selects Challenge vs Main, this target alone, nanoda enabled, permits `Classical.choice`, `Quot.sound`, `propext`. Both receipts list nanoda and lean-default; 190 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. [Local manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` has tag input, [Lake](../proofs/anec-wedge-bag/lakefile.toml) requests a commit; [tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), resolved revision and reported HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`. Lean `leanprover/lean4:v4.35.0` and all eight transitive revisions match [upstream toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and [manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). Reported sidecar match does not resolve the [historical warning](../proofs.md#what-the-archive-establishes).

**Manuscript order.** I fetched and rehashed [public revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md) in order, commit → draft SHA-256 prefix: `7fb3248f4 → 726fe599`, `e23beb54f → 92c06feb`, `0a0c5d6ba → 6b1f88e0`, `9f43a3c3a → c5ec6fa0`. The last matches the supplied original checkout v4 `c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1`. I rehashed reports 1–6 (`3b28df6a`, `7cc2812d`, `9aa7e71d`, `8996a417`, `2bcd2d3d`, `71b8a4be`) and compared [7](null-complete-bag.review7.md) `401e4c94b219dd17f82a1408893df067e47afba605e1c4c896241f8ce85a2378` and [8](null-complete-bag.review8.md) `6a2bb5524b2ea590fbb79d090c04e66d82ea2dd99a2ce5c1fa3075ef505f6dfd`. Their v4 table and notation issues are fixed; the global maxima, signed exclusion and less regular sources now require the v5 checks above. No retrospective approval of [v1](../../logs/015-complete-charts-and-pulse-sources.md#r22--null-complete-chart), [v2](../../logs/045-review-null-complete-bag.md) or later revisions.

**General register, R22 only.** [002](../../logs/002-six-draft-review.md) `4003a69e…`, [003](../../logs/003-review-requests.md) `f7b883ed…`:

* R2/S10b/S03c: abstract and field dictionary checked. R3/S03a,d: both small-and-slow tests and positive floors fail; rank restriction explicit. R4: proper image and continuation checked. R6: hemisphere request is for a different geometry. R5/S01d/S03b: residual, source scope and four tests in §§3–5.
* R7/S10a,d: keep the all-data result within the Track B map. R9/S10c: no warp, FRW or reproducibility-method inference. S08e/S10e: common template, designation and references met locally. No sibling release decision.
* S11a: original [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) publisher PDFs denied (401/403), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML: equations **unchecked**. S11a.1: [erratum p. 2695, lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) corrects the lower limit in (3.3) and finite-probability statement to the time-symmetric bounce, not ANEC; ratio glyphs unclear in extracted text, no threshold used. S11b, b.2–4: [9–11,15–20] below. S11b.1: [published Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) inaccessible, later radiation-sign reconciliation **unchecked** and not used.
* R1/S12b: analytical calculation attached, public final inputs verified. Original predecessors, imports, caches, raw logs and exact checker builds are internal-only or missing, **not replayable** from that export. Recover dated artifacts, resolve the warning and require an independent clean pinned plain/paranoid replay with both hashes, actual toolchain and revisions, target, allowed axioms, checker versions and exit codes. S12a: this is one role; compare both same-digest calculations. R8/S12c: **independent human specialist review in quantum field theory on curved spacetime is mandatory before submission. Hold.**

## 8. Primary comparisons

I opened the following texts at the indicated PDF locations. Numbers 1–12 follow v5. These comparisons do not establish priority.

1. [Carlson et al. v5, pp. 11–13 (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11): MTW, flat Robertson–Walker conformal-vacuum density, $+3H_{\rm RW}^4=-H^{(3)}_{tt}$ here. Negative inverse-metric variation (2.9a), action half (2.10), stress-side sign (2.12); (2.15) uses different coefficients. Not a wall-state derivation.
2. [Grisa–Pujolàs v3, pp. 5, 7, 9–11 (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=5): symmetric wall with proper coordinate $Lx$ and radius $LZ$, same pressure law and traceless integration constant, horizon regularity, Majorana counts and $-18$ vectors. Their (3.10) uses zero box coefficient.
3. [Graham–Olum v2, pp. 2–3 (1), Condition 1, Lemma 1](https://arxiv.org/pdf/0705.3193v2#page=2): printed strict positivity, self-consistent systems well below Planck curvature, genericity additionally for no-line lemma. Not a statement about one prescribed term.
4. [Bachelot v3, p. 2 and pp. 30–31 (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30): two ends, opposite metric sign and reversed Einstein expression. In v5 conventions $Z=\sqrt{1+x^2}$ gives $u=z^{-2},\mathcal R=0$, residual null test $-4(1-16r/z^4)/z^4<0$ far out in $L$ units. Not this cap.
5. [Mehdizadeh–Ziaie–Lobo v2, pp. 3–4 (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3): static ansatz, zero classical tensor after (8); $8\pi G_{\rm N}\tilde\alpha=\beta/2$ matches Euler only, not the full tensor or box term.
6. [Pinamonti v2, p. 3 Definitions 1.1–1.2, pp. 6–8 (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6): massless conformal wave, positive smooth factor, oriented globally hyperbolic embedding, weights one and three. Microlocal transport, not a stress prescription.
7. [Urban–Olum v2, p. 4 (5)–(7), pp. 7–8 (28)–(35), (37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7): compatible Ricci signs, mixed local rule before dropping affine derivatives. Compact shrinkage is for excited states. The noncompact Gaussian times polynomial gives the vacuum quadratic sign for their $0<2a<b\ll1$, not an exact cap estimate or a new possibility of anomalous negativity.
8. [Galloway–Ling–Sbierski v4, p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1): at least $C^2$, time-oriented, globally hyperbolic and timelike geodesically complete. See §2, not null completeness alone.
9. [Parker–Simon v1, pp. 9–11 after (2.9), (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9): perturbative selection even for nonlinear reduced equations. No use of the later radiation calculation.
10. [Lobo–Oliveira v2, pp. 1, 3 (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539v2#page=1): Jordan equation with action derivative multiplying Ricci and its Hessian, no extra Schouten correction; radial effective relation divides by the derivative.
11. [Hawking–Hertog–Reall v4, pp. 7–8, 11 (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Dirac vs Majorana weights, vector scheme dependence and Euclidean finite shift. Closed de Sitter continuation is not a spatially joined layer.
12. [Bazeia et al. v2, pp. 1–2 (3), (7), (9)–(11a)](https://arxiv.org/pdf/1404.2493v2#page=2): flat canonical static equation, power potential, half-compact pasting at vanishing first and second derivatives. Not the curved inverse problem or logarithmic coefficients.
13. [Azagra–Mudarra v7, p. 1 (1.1)–(1.2)](https://arxiv.org/pdf/1912.13317v7#page=1): finite-dimensional Glaeser criterion for both gradient modulus and first-order remainder; the integral of the power modulus is its next power divided by $1+\gamma$, absorbed in the constant. Applicable to the complete field arc, not a dynamical uniqueness result.
14. [Schürmann v5, pp. 4–6 Prop. III.2 (22)–(23), Remark III.4, Thm III.7](https://arxiv.org/pdf/2001.02078v5#page=4): single-valued potential descent and critical constant intervals on a static spherical domain, not a multiple-field no-go.
15. [Rosso v3, pp. 3, 26–28 (1.1), (3.1), (3.5), (3.7)](https://arxiv.org/pdf/2005.06476v3#page=26): nonnegative ANEC and global de Sitter horizon modular deformation, not the crossing through a nonconstant-curvature layer.
16. [Simon 1990, p. 3730 left column, §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): perturbative constraints remove nonanalytic sectors; vacuum observation explicitly qualified for matter.
17. [Simon 1991, p. 3314 discussion of (27)–(28)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7): flat vacuum perturbations, cosmological constant exception, not a stability test here.
18. [Simon 1992, pp. 1954, 1957–58 (6)–(8), (30), (32)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): homogeneous isotropic matterless reduction shifts the cosmological constant; not this exact spatial profile.
19. [Kontou–Meda v1, pp. 19, 37–40 Prop. 3.1 (90)–(96), Prop. 5.1, Thm 5.2 (186)–(192), (197), (199)–(201), (210)](https://arxiv.org/pdf/2612.37425v1#page=37): closed conformal scalar, positive state term, zero box choice in the branch test. Stellar future half-average, not a two-ended achronal crossing.
20. [Barvinsky–Deffayet–Kamenshchik, p. 5 (3.1)–(3.5)](https://arxiv.org/pdf/0801.2063#page=5): minus root and Casimir-subtracted radiation, not arbitrary reassignment on this cap.

## 9. Standalone calculation and observed output

Save the block as `cap_physics.py`; run `python3 -I cap_physics.py` with assertions enabled. I executed these calculations in an isolated Python 3.12.3 namespace, standard library only. No file inputs, external programs, archived code or Lean. Assumptions: sectional curvature reduction above, Taylor bounds and monotonicity on the stated cells, $3.1415926<\pi<3.1415927$. The off-switch stage works in Laurent polynomials of $b$; `off` labels are polynomial parameter and test (0 null, 1 density, 2 DEC), tuples degree/leaves/depth. The actual-step stage rounds every interval operation out in $10^{-18}$ units. `fold` encloses the second derivative, third derivative and compatibility expression respectively. Decimal displays round to nearest; the prose uses wider intervals. `arms` uses synthetic local coefficients for both orientations, showing cubic error and both next coefficients; `pressure` and floating displays are diagnostics, not universal proofs. The argument above supplies the limits. This is not a Lean certificate.

```python
from fractions import Fraction as R
from math import comb, factorial, ceil, pi, sqrt
half=R(1,2); emax=R(1,50000); z0=3*half; zc=z0+20
# Mixed tensors times z^2 or z^4, inputs u and z^i u^(i).
def project(z,u,a,c,d,r):
    mx=3*a*half; mt=2*u+a*half; cur=mx+3*mt
    dr=3*(c+a-4*u); ht=(1-u)*dr; hx=3*(1-u)*(d-6*a+12*u)-a*dr*half
    def component(m,h):
        G=z*z*(m-cur*half)
        H1=2*(h-hx-3*ht-cur*m)+cur*cur*half
        H3=m*m-R(2,3)*cur*m+cur*cur/4-(mx*mx+3*mt*mt)*half
        return G-R(4,3)*H1+8*r*H3
    p=component(mx,hx); E=-component(mt,ht)
    return p,E,p+E,cur,mx,hx
l=-2-R(1,400); a=z0*l; c=z0**2*(l*l-R(1,4000))
pr,en,nu,cur,mx,hx=project(z0,1,a,c,0,0)
g=z0*z0*(2-a); eg=z0*z0*(1+a)
print('neck',cur/z0**2,mx/z0**2,hx/z0**4,-8*hx/(z0*z0*cur),sqrt(float(-cur*z0*z0/(8*hx))))
print('sum',nu,nu+g,en,en-eg,en-(en-eg)/10)
assert nu/(nu+g)<1 and en<eg<0
print('counts',ceil(28836*pi*31/45),ceil(1602*pi/5))
mu=zc**-2+(R(5,6)+R(1,4))/z0**3+R(4,3)/R(7,4)**2
bl=8*R(4,9)*R(5,2)*R(29,60)/z0**4-8*emax*(4*mu+2)
lo=R(12,25)*R(5,2)*(1-(R(21,5)+R(10,3))/12)/z0**6
hi=R(11,4)**2/(2*R(39,20)**3*R(3,5)*24)
print('moments',*[round(float(v),9) for v in (mu,bl,bl/mu,8*(lo-hi),9*bl/10-mu)])
class Poly(dict):
    def __init__(self,x):
        super().__init__((i,t) for i,t in (x if isinstance(x,dict) else {0:x}).items() if t)
    def __add__(self,x):
        p=dict(self)
        for i,t in Poly(x).items():p[i]=p.get(i,0)+t
        return Poly(p)
    __radd__=__add__
    def __mul__(self,x):
        p={}; q=Poly(x)
        for i,t in self.items():
            for j,y in q.items():p[i+j]=p.get(i+j,0)+t*y
        return Poly(p)
    __rmul__=__mul__
    def __neg__(self):return self*(-1)
    def __sub__(self,x):return self+-x
    def __rsub__(self,x):return -self+x
    def __truediv__(self,k):return self*R(1,k)
    def __pow__(self,n):return self*self**(n-1) if n else Poly(1)
    def deriv(self):return Poly({i-1:i*t for i,t in self.items() if i})
    def at(self,x):return sum(t*x**i for i,t in self.items())
def proof(p,l,h):
    assert min(p)>=0
    n=max(p); c=[sum(t*comb(i,j)*l**(i-j)*(h-l)**j for i,t in p.items() if i>=j) for j in range(n+1)]
    def split(u,d):
        if min(u)>0:return 1,d
        assert d<16
        L=[];H=[]
        while u:
            L.append(u[0]); H.append(u[-1]);u=[(x+y)*half for x,y in zip(u,u[1:])]
        a,j=split(L,d+1); b,k=split(H[::-1],d+1)
        return a+b,max(j,k)
    return (n,*split([sum(c[i]*R(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)],0))
b=Poly({1:1}); inv=Poly({-1:1}); z=zc-b; lg=-2-inv**2; y=2*(20-b)+inv-R(1,20)
def trunc(n,t):return sum(t**i*R(1,factorial(i)) for i in range(n+1))
def coeff(e,r):
    def row(q):
        # Work in b; d/dz = -d/db. Differentiate the exponential recursively.
        jets=[Poly(q)]
        for _ in range(3):jets.append(lg*jets[-1]-jets[-1].deriv())
        u,a,c,d=[z**i*t+e*k*z**2 for i,(t,k) in enumerate(zip(jets,[1,2,2,0]))]
        p,E,N=project(z,u,a,c,d,r)[:3]
        assert p==-3*z*z*u+24*(1-u)*(c+a-4*u)+24*(r-1)*u*u+6*a*a
        return N,E,E-p,p
    P=row(0); Q=row(1); H=row(-1)
    assert P[0]=={} and P[1]==3*e*z**4*(1-8*r*e)
    pairs=[((v-k)/2,(v+k)/2-t) for t,v,k in zip(P,Q,H)]
    for i,p in enumerate(pairs[-1]):assert (4*p+z*(p.deriv()-(i+1)*lg*p))/3==pairs[0][i]
    return pairs
J=b**6*z*z*(2-z*lg)
for r,i in [(1,0),(1,1),(0,0),(R(17,2),2)]:
    checks=[]
    for l,h,e in [(0,half,0),(half,3*half,0),(3*half,20,0),(3*half,20,emax)]:
        if i==2 and l==half:continue
        a,c=coeff(e,r)[i]
        if l==half:a-=1 if r else 4*z**5
        j=5 if i==2 else 3; k=2 if l or i==2 else 4
        polys=[a*b**6 if l else b**(6+j)*(a+c*trunc(j,-y)), (a+c/16)*b**6 if l>half and i!=2 else (a*trunc(k,y)+c)*b**(6+k)]
        for pol in polys:
            check=proof(pol,R(20-h),R(20-l));checks.append(check)
            if r==0 and l>half:assert proof(pol-J*R(7,10),R(20-h),R(20-l))==check
    print('off',r,i,checks)
A,C=[b**6*t for t in coeff(0,0)[0]]
K=b*b*(A*J.deriv()-J*A.deriv()); H=b*b*(C*J.deriv()+J*(lg*C-C.deriv()))
for k in (3,4):
    pol=b**(k+2)*(-K.deriv()+(lg*H-H.deriv())*trunc(k,-y))
    print('increasing',proof(pol,R('19.5'),20))
for k in (9,10):
    S=trunc(k,-y); lo=R('19.935');hi=R('19.936'); num=b**k*(K+S*H)
    assert num.at(hi)<0<num.at(lo)
    print('contact',max(num),*[proof(sign*b**k*(A+C*S-v*J),lo,hi) for v,sign in [(R('.106'),1),(R('.107'),-1)]])
# Integer intervals; every stored endpoint in 1/unit. Only divide by positives.
unit=10**18
class I:
    def __init__(self,l,h=None,raw=False):
        if raw:self.l,self.h=l,h;return
        if isinstance(l,I):self.l,self.h=l.l,l.h;return
        if h is None:h=l
        self.l=R(l)*unit//1;self.h=-(-R(h)*unit//1)
    def __add__(s,x):
        x=I(x);return I(s.l+x.l,s.h+x.h,True)
    __radd__=__add__
    def __neg__(s):return I(-s.h,-s.l,True)
    def __sub__(s,x):return s+-I(x)
    def __rsub__(s,x):return -s+x
    def __mul__(s,x):
        x=I(x);v=[a*b for a in [s.l,s.h] for b in [x.l,x.h]]
        return I(min(v)//unit,-(-max(v)//unit),True)
    __rmul__=__mul__
    def __truediv__(s,x):
        x=I(x);assert x.l>0
        return I(s.l*unit//(x.h if s.l>=0 else x.l),-(-s.h*unit//(x.l if s.h>=0 else x.h)),True)
    def __rtruediv__(s,x):return I(x)/s
    def __pow__(s,k):return s*s**(k-1) if k else I(1)
    def bounds(s):return s.l/unit,s.h/unit
    def inside(s,l,h):return R(l)*unit<s.l<=s.h<R(h)*unit
assert trunc(40,R(224,15))>3000000

def negexp(x):
    assert x.l>=0 and x.h<=16*unit
    y=x/16; t=I(1)
    for k in range(18,0,-1):t=1+t*y/k
    return 1/(t+I(0,30,True))**16

def step(t):
    if t.l>=unit//2:
        f,g,h,j=step_left(1-t);return 1-f,g,-h,j
    return step_left(t)
def step_left(t):
    if t.h<=unit//16:return I(0,R(1,3000000)),I(0,R(1,5000)),I('-.1','.1'),I(-60,60)
    a=1/t; q=1/(1-t); y=negexp(a-q); f=y/(1+y);g=f*(1-f); p=a*a+q*q; v=2*(q**3-a**3)
    return f,g*p,g*(v+(1-2*f)*p*p),g*(6*(a**4+q**4)+3*(1-2*f)*p*v+(1-6*g)*p**3)

def switch(t,e,r):
    z=t+2;b=zc-z; h=-2-1/b**2; S=negexp(1+2*t+1/b-R(1,20))
    f,g,q,j=step(t); k=e*z*z
    u=S+k*f; a=z*S*h+k*(2*f+z*g)
    c=z*z*S*(h*h-2/b**3)+k*(2*f+4*z*g+z*z*q)
    d=z**3*S*(h**3-6*h/b**3-6/b**4)+k*z*(6*g+6*z*q+z*z*j)
    nu=96*u*u-72*u*a-2*(z*z+64)*u+12*a*a+4*a*c+(z*z+56)*a+8*(1-u)*(c-d)
    p=-3*u*z*z+24*(1-u)*(c+a-4*u)+6*a*a
    delta=-(48+16*r)*u*u-(24+16*r)*u*a-8*(1-u)*(5*c+d)+(4*z*z+64)*u+a*(z*z+8+4*c)
    return nu+16*u*(2*u-a)-p,-u-a,delta,nu-R(7,10)*z*z*(2*u-a)
for e,r in [(emax,R('8.6')),(R(1,10**6),R('8.5'))]:
    leaves=depth=0; stack=[(j,4) for j in range(16)]
    while stack:
        j,k=stack.pop(); assert k<=16
        tests=switch(I(R(j,2**k),R(j+1,2**k)),I(0,e),r)
        if min(x.l for x in tests)>0:leaves+=1;depth=max(depth,k)
        else:stack.extend([(2*j,k+1),(2*j+1,k+1)])
    print('switch',r,leaves,depth)
for t,e,r in [('.225',0,'8.43'),('.2',emax,'8.55'),('.2',emax,'8.5')]:
    val=switch(I(t),I(e),R(r))[2];assert val.h<0;print('DEC',r,val.bounds())
# Contact jets in z: use a one-sided split of the coarse box, normalized Taylor products.
def mul(a,b):return [sum(a[k]*b[i-k] for k in range(i+1)) for i in range(min(len(a),len(b)))]
def add(*args):return [sum(k*x for k,x in zip(args[::2],row)) for row in zip(*args[1::2])]
def contact(w,rho):
    z=[w+z0,I(1),I(0),I(0),I(0)];zz=mul(z,z);b=20-w
    u=[negexp(2*w+w/(20*b))]
    for i in range(6):u.append((-2*u[i]-sum((k+1)*u[i-k]/b**(k+2) for k in range(i+1)))/(i+1))
    a=mul(z,[(i+1)*u[i+1] for i in range(5)])
    c=mul(zz,[(i+1)*(i+2)*u[i+2] for i in range(5)])
    P=add(-3,mul(zz,u),24,mul(add(1,[1,0,0,0,0],-1,u),add(1,c,1,a,-4,u)),-24,mul(u,u),6,mul(a,a))
    g=mul(zz,add(2,u,-1,a))
    A=[factorial(i)*(((4-i)*P[i]-z[0]*(i+1)*P[i+1])/3-rho*g[i]) for i in [2,3]]
    y=(1-u[0])*(A[1]/A[0]-3/z[0])-3*u[1]/2
    return A[0],A[1],y
boxes=[contact(I(R(64,1000)+R(j,32000),R(64,1000)+R(j+1,32000)),I('.106','.107')) for j in range(32)]
for seq in zip(*boxes):print('fold',min(x.l for x in seq)/unit,max(x.h for x in seq)/unit)
# Test cubic matching for each orientation and both choices of base gradient.
for gamma in [.21,(5-sqrt(17))/4]:
    m=2*gamma/(1-gamma);h=1-m
    for sign in [-1,1]:
        n=2;j=sign*3;B0=sign*(-.25);a=sqrt(n);A1=sign*.75;A2=(j+B0*n)*(2+m)/(4*n*h*A1)
        d1=(j/a-2*a*A1*A2)/3;d2=2*a*A2/(2+m)
        cubic=j+2*B0*n/3-a*d1-a*(1+h)*A1*d2
        assert abs(cubic)<1e-12
        print('arms',round(gamma,9),sign,round(cubic,10),*[round(-arm*(1+m)*a*A2*d2,9) for arm in [1,-1]])
for gamma in (R(1,10),R(1,5)):
    m=(1-2*gamma)/(1+gamma);assert (2+m)*(1+gamma)==3 and m>=(2+m)*gamma
    print('uncancelled',gamma,m)
# Exact scalar-count and logistic ceilings, positive exponential truncations.
for factor in [R(28836*31,45),R(1602,5)]:
    assert ceil(factor*R(31415926,10**7))==ceil(factor*R(31415927,10**7))
for i,upper in zip((4,5,6),(18,80,440)):
    assert i**i/trunc(12,i-R(4,3))<upper
p=R(10,9)
limits=[(p*18/16,max(R(2*18,4),p*p*18),max(R(164,27)*18+p**3*440,6*p*80+p**3*220))]
cuts=list(map(R,['.25','.27','.3','.35','.5']))
for left,right in zip(cuts,cuts[1:]):
    y=trunc(12,1/right-1/(1-right)); g=y/(1+y)**2
    p=left**-2+(1-left)**-2;q=2*left**-3;d=6*(left**-4+(1-left)**-4)
    limits.append((g*p,g*max(q,p*p),g*max(d+p**3,3*p*q+p**3/2)))
print('ceilings',[tuple(map(ceil,t)) for t in limits])
assert all(a<4 and b<32 and c<850 for a,b,c in limits)
loss=(R(700,8)+180*R(5,4)+16*R(81,4)+8*952)*emax
print('loss',loss,(4-21*loss)*8/R('6.02'))
# Separate pressure in Planck-density units. Choose an integral field count at each fixed r.
for ratio in (R(31,9),100,10000):
    count=ceil(6000*pi*ratio)
    jet=z0*(-2-R(1,400))
    P=project(z0,1,jet,z0*z0*(R(801,400)**2-R(1,4000)),0,ratio)[0]
    print('pressure',ratio,count,round(float(P*360*ratio/(count*z0**4)),6))
```

Observed output:

```text
neck -803/600 -801/400 114956761/64000000 344870283/32120000 0.3051826793534723
sum 598141853/128000000 2039221853/128000000 -2395148947/128000000 -1818068947/128000000 -22133420523/1280000000
counts 62408 1007
moments 0.758525136 0.847845664 1.117755529 0.030400136 0.004535962
off 1 0 [(15, 1, 0), (17, 1, 0), (9, 1, 0), (13, 1, 0), (9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
off 1 1 [(15, 2, 1), (17, 2, 1), (9, 1, 0), (13, 1, 0), (9, 7, 6), (9, 9, 8), (11, 7, 6), (11, 9, 8)]
off 0 0 [(15, 2, 1), (17, 2, 1), (11, 1, 0), (15, 1, 0), (9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
off 17/2 2 [(19, 1, 0), (13, 1, 0), (9, 7, 6), (13, 7, 6), (11, 7, 6), (15, 7, 6)]
increasing (28, 1, 0)
increasing (30, 1, 0)
contact 38 (27, 1, 0) (27, 1, 0)
contact 40 (29, 1, 0) (29, 1, 0)
switch 43/5 854 13
switch 17/2 602 12
DEC 8.43 (-0.01683885071521509, -0.016838850715002008)
DEC 8.55 (-0.05744106790394667, -0.05744106790372194)
DEC 8.5 (-0.2225070716018354, -0.22250707160161093)
fold 1446.8169173652984 1458.262159115365
fold -9539.01112661948 -9489.433821207254
fold 1.6019078069881176 1.6256787750340504
arms 0.21 -1 0.0 -12.275789303 12.275789303
arms 0.21 1 -0.0 -12.275789303 12.275789303
arms 0.219223594 -1 0.0 -14.449836156 14.449836156
arms 0.219223594 1 -0.0 -14.449836156 14.449836156
uncancelled 1/10 8/11
uncancelled 1/5 1/2
ceilings [(2, 23, 836), (2, 26, 777), (2, 28, 750), (3, 29, 677), (3, 28, 515)]
loss 3301/20000 10679/15050
pressure 31/9 64927 0.400082
pressure 100 1884956 9.142368
pressure 10000 188495560 905.503005
```
