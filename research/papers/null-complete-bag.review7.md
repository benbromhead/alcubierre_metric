<!-- review: correctness c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1 -->
# R22 · Correctness review, cycle 4

**Independent agent review (CapProofCheck, GPT-6.3 Astra) · minor revisions; hold submission.** I hashed the exact bytes of [A07i.4 v4](null-complete-bag.md): SHA-256 `c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1`. This is not human peer review, an independent kernel replay or a physical sign-off.

## Abstract

I found no counterexample to the chart theorem for $\alpha<0$, $r=\beta/|\alpha|\ge1$. I recover **854** and **602** accepted switch cells and the unique minimizing **radius**, not a unique spacetime point. Every $0<\epsilon\le\min(1/50000,1/(8r))$ works analytically for residual WEC. At $r=8.5$ two legal caps give opposite residual DEC answers. Neither the numerical ceiling nor DEC is a formal conclusion. In the $0\le\kappa\le r$ prescription the effective total and assigned field have negative crossing averages, the shifted sum positive; no such strict inequality holds on constant-invariant lines. The neck amplitudes $803/75,801r/50$ and relative Hessian $>10.7r$ defeat simultaneous smallness and slow variation. I separately checked the journal's sharp DEC curve and the two non-Lipschitz scalar reconstructions. They are **not v4 claims**. Historical reproducibility and specialist assessment remain open.

## 1. Decisions against this digest

* **R22v4M1 — minor, §5.3 energy table.** Replace “cap-dependent in between” by “mixed at 8.5; other intermediate pairs only partly classified below.” The paragraph and abstract correctly give partial bounds. The shorthand could be read as both answers at **every** intermediate ratio. That reading is false: even 8.435 fails for all caps and 8.57 succeeds for all (§4 below). No need to adopt the sharp curve.
* **R22v4M2 — minor, §§1, 3, 5.2–3.** The key handles the previous collisions. For a literal one-meaning key, use e.g. $c_i^{\rm B}$ rather than $p_i$ for power coefficients: $p_1,p_2$ reappear as spacetime points. Add a row for the local cleared factors $L_b,D_b,P_i,U_i$ and interval exponent argument $v_E$. These do not change the proof. References 1–11 and displayed equation numbers are consistent.
* **R22v4M3 — hold, §6.** Recover versioned predecessor inputs, dependency-warning history and exact checker evidence; require independent clean pinned replay, the separate physical calculation on this digest, and human QFT-on-curved-spacetime specialist review before submission. Do not treat the journal transfer checks below as release clearance.

| Earlier request | Recheck and disposition |
|---|---|
| R22M1 | Met, abstract and §§1–3: proper image, units, slice vs sphere radius, existential parameter and derivative conventions. |
| R22M2 | Met, §4: orientation, all data vs one negative line, zero lines and both affine scales. |
| R22M3 | Met analytically, §5.3: stronger than the old through-8 exclusion; not a fixed sharp threshold for all caps. |
| R22M4 | Partial: immutable final inputs found, historical gaps as M3 above. |
| R22P1 | Met: (6), (8)–(10) separate all three signs. |
| R22P2 | Met conditionally: (7), scalar transport and both retunings, not a state theorem for all fields. |
| R22P3 | Met, §5.4: local Planck counts, minima, derivative divergence at the cutoff. |
| R22P4 | Met, §5.3: no positive floor; smooth on-shell canonical obstruction, not a general no-source result. |
| R22P5 | Met, §§1–4: chart vs extension and distinct throat, including .4r. |
| R22P6 | Wall, comparison set, template and scale key met; residual notation point M2 above. |
| R22P7 | Partial as R22M4; earlier access limitations are snapshot-specific. |
| R22v2M1 | Met, (11)–(13) including the actual switch; shifted NEC is not inferred from the average. |
| R22v2M2 | Met: speed, tangents, degree, index, Taylor sum and margin separated. |
| R22v2M3 | Release gates open as R22v4M3. |
| R22v2P1 | Met: both coefficients of the shifted neck density are negative. |
| R22v2P2 | Met: generic null test and $f_g$ distinct from line tangent and $f,F$. |
| R22v3M1 | Adopted with correct cap quantifiers in §§2, 5.3; verified independently below. |
| R22v3M2 | Fixed: [10] now starts at PDF p. 1. |
| R22v3M3 | Prior cycle had both roles; no inherited approval. Historical and release gates open. |
| R22v3P1 | Fixed: §5.2 separates [7]'s Gaussian vacuum expansion from compact excited-state shrinkage. |
| R22v3P2 | Fixed: §5.4 contrasts strict (1) of [3] with nonnegative `MC` and gives a flat nongeneric generator. |
| R22v3P3 | Open as R22v4M3; this role does not assess the other new report. |
| R22v3E1 | Met mathematically: $>7/10$ on the switch and tail, both branches, and (15). |
| R22v3E2 | Separate journal .4o–p rechecked in §4. No sharp replacement in v4; physical check still required before transfer. |
| R22v3E3 | Fixed: §6 points to R24 **v4** §§5.2 lines 638–656, which gives the shifted NEC argument; the v3 uncertainty is historical. |

Notation follows the draft except for the following explicit labels. Primes on radial profiles are in $z$.

| Symbol | Meaning |
|---|---|
| $A,r,L,\kappa$ | $-\alpha,\beta/A,\sqrt{A/8},a_q/A$ |
| $G,Q,D,Q_q,Q_g,\mathcal T$ | Einstein effective total, prescribed term, residual $G-Q$, field assignment, $Q-Q_q$, sum $D+Q_q$ |
| $X,T,t,\sigma,W$ | Minkowski point and time, chart time, Minkowski norm squared, log factor excluding $L$ |
| $x,\zeta,Z,V,z$ | proper distance in $L$ units, half log of positive invariant, slice radius in $L$ units, $Z_x$, independent radius |
| $z_0,z_c,w,b,e,S,u,\theta,t_s,l$ | $3/2,43/2,z-z_0,z_c-z$, branch coefficient, exponential, potential, step, $z-2,S'/S$ |
| $\chi_i,Y,\mathcal R,J_R,K_R$ | $z^iu^{(i)},u-\chi_1/2,L^2R,z^3\mathcal R',z^4\mathcal R''$ |
| $E,p,N;\Phi_E,\Pi,\Phi_N,\Delta_D$ | $L^2$ times residual density, pressure, sum; their $z^4$ multiples, then $\Phi_E-\Pi$ |
| $\mathcal N_0,g_+,\rho_N,\rho_*$ | $L^2z^4$ normal null test of $G-AH^{(1)}/6$, **minus** that test of $G$, quotient and minimum |
| $s,n,a_*,\lambda,k,\ell$ | flat line parameter, tangent, $\eta(X_0,n)$, physical affine parameter, corresponding tangent, formal affine parameter |
| $v,\mu,M,B,C$ | absolute radial speed, branch measure, mass and two moments of (9)–(10) |
| $f,F,f_g$ | residual scalar factor, null Ricci multiplier, shifted action derivative |
| $\xi_c,r_*,d,H,v_c,\phi,U$ | normalized cap $50000\epsilon$, DEC boundary, endpoint field distance, $\log(1/d)$, join speed, dimensionless field and potential |

## 2. Geometry and tensor reduction

The map in (2) inverts by $t=\operatorname{artanh}(T/\sqrt{1+|\mathbf x|^2})$ on $\sigma>-1$. This is a proper open **image**, not a proper map into the whole ambient space (approach the upper boundary at fixed spatial point). The $t$ derivative of $T$ is positive and the spatial gradient has norm below one, making $dt$ timelike with the claimed orientation. Absolute continuity survives smooth change on compact segments; integration of $\dot T>|\dot{\mathbf x}|$ a.e. gives strict timelike endpoint separation. No timelike shortcut joins points of a straight null image even in the ambient space.

On $\sigma>0$ the spacelike unit hyperboloid is the full unit-curvature de Sitter fiber; $dx=Z\,d\zeta$. The cap has an overlap on the descending side because $\epsilon z_c^2\le0.009245$. In the interpolated region $u<1$ above $z_0$: below 2 use $S<1$, thereafter $S\le\exp(-1)$ plus the cap bound. The simple slope $-801/400$ makes the turning integral finite and $V_\zeta>0$. The potentials agree near the turn; the exponential cutoff is flat, giving $V=1$ and constant $W$ outside. No distributional stress. The neck is a **local** minimum of the slice radius, not the sphere radius $Lz_0\cosh\tau$ at every time or a global positive floor through the cap.

The connection cross terms $-Vg_{ij}/(L^2 Z)$ and $V\delta^i_j/Z$ give sectional curvatures $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/Z^2=u/z^2$ in $L$ units. Counting planes (three slice directions, no extra sign in a mixed trace),
$$
z^2(m_x,m_\parallel,\mathcal R)=(3\chi_1/2,2u+\chi_1/2,6u+3\chi_1),\quad
J_R=3(\chi_2+\chi_1-4u),\quad K_R=3(\chi_3-6\chi_1+12u).
$$
The scaled Hessians $z^4(h_x,h_\parallel)$ are $((1-u)K_R-\chi_1J_R/2,(1-u)J_R)$. Applying (1) entrywise gives $L^4z^4(H^{(3)})^x{}_x=3u^2$ and
$$
\Pi=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2,\qquad
\Phi_N=(\chi_1-2u)(z^2+8z^2\mathcal R/3-16ru)-\tfrac83 z^4(h_x-h_\parallel).
$$
Using $z\chi_i'=i\chi_i+\chi_{i+1}$ gives $3\Phi_N=4\Pi-z\Pi'$, $\Phi_E=\Phi_N-\Pi$, hence $p_x=-3VN/Z$ without dividing by $V$. This also reproduces (13)–(14). The cap cannot be treated everywhere as this spacelike foliation: substituting $W_\sigma=-1/(1+\sigma)$ in conformal Ricci gives $3\epsilon g/L^2$ including the cone, $H^{(1)}=0$ and $D=-3\epsilon(1-8r\epsilon)g/L^2$. Conservation and DEC there include the saturation case.

**All data and all geodesics.** $\sigma=\sigma_0+2a_*s$ along each flat null line. For $d\lambda=L\exp(2W)ds$, scale $n$ by $L\exp(2W_0)$ from the prescribed image velocity. The constant-invariant line is complete. On a crossing the finite endpoint costs $\int(1+\sigma)^{-2}|d\sigma|=\infty$, and the other end has eventually constant factor. A cut at zero would lose a finite-affine continuation; the actual cap is regular there. Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase on future causal curves, so ambient diamonds stay inside. Inherited strong causality and compact diamonds give global hyperbolicity. If $T\to\infty$, $|\mathbf x|\le T+O(1)$ forces $t\to\infty$; otherwise spatial convergence follows by the speed bound, and bounded future chart time plus monotonicity exclude both boundaries. Reverse for the past. This is the Cauchy endpoint property, not a formal conjunct.

For general geodesics $P=e^{2W}\dot X$, $h=\eta(P,\dot X)$ constant, the conformal equation gives $\dot P=2hW_\sigma X$. Differentiating verifies constancy of $\eta(P,X)^2-h\sigma e^{2W}$. The resulting speed bounds $O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity preclude finite escape. A compact invariant range alone need not bound boosts; the linear system along the curve for $(X,P)$ then has bounded coefficients, so finite-time continuation follows. Thus **spacetime**, not just parameterized-chart, completeness holds. A boundary of a proper open isometric image in a connected same-dimensional $C^2$ extension would admit a local geodesic from the interior reaching its first exit in finite parameter, impossible by uniqueness and continuity of the intrinsic continuation. [8] separately supplies $C^0$-inextendibility using timelike completeness and global hyperbolicity.

**.4r.** [R20 v6 §2](cauchy-chart-counterexamples.md#2-a-spacelike-normal-and-de-sitter-slices-a07i) has finite planar past affine cost $\int_{-\infty}^0 e^\tau d\tau$ on fixed-normal nulls. Its full-slice extension has topology $\mathbb R^2\times S^2$ and a positive radius floor bounding affine normal speed and fiber reparametrization; not the filled chart. In our units its $Z=3/2+\log\cosh x$ gives $u'= -2$ at the neck. A simple spacelike mixed-Ricci direction (gap $-2Y/(LZ)^2$) fixes the leaf foliation and hence radius via intrinsic curvature. Stationarity is invariant. Degenerate cap and exterior points cannot match; in the layers only the turn qualifies, but $(LZ)^2R=-2409/800\ne-3$. Not even a rescaled neck identification, and no transfer of the R20 DEC threshold. [A02 §§7–8](small-curvature.md) has analytical WEC/DEC on a lens with finite-width affine nulls, [formal NEC plus amplitude and Cauchy time](../proofs/anec-wgh-full/Challenge.lean); [R20's wedge root](../proofs/anec-m2gh-wedge/Challenge.lean) instead has WEC and Cauchy time. R22 adds all-data completeness, not a larger wedge.

## 3. Sign proof and switch attacks

I differentiated the exponential in a Laurent ring in $b$, with $d/db=-d/dz$. I used the mixed entries, not a copied sign certificate. Separate the pure quadratic: $\Phi_N=Y=0$, $\Phi_E=3ez^4(1-8er)$, $\Delta_D=6ez^4(1-8er)$. **Do not** apply positive-slope reasoning to the unsubtracted tail. After division of the remainder by $S$ the respective $r$ slopes for null sum, density and dominant test are
$$
16(2-zl)(ez^2+S),\quad -16ez^2(1+zl)+8S(1-2zl),\quad -16[(1+zl)S+(4+zl)ez^2].
$$
They are nonnegative on the applicable constant-step intervals (use $e=0$ below 2 for the last). After setting $r$ the remainder is affine separately in $S,e$. I obtained the §3 degrees and leaf counts for all sixteen tests, the shifted eight, and the six DEC tests at 8.5. I also checked (12) by independently extracting the linear and quadratic terms of the null entry; $z$ inside $P_i$ must differentiate too. The Taylor endpoints follow by signed remainder and reciprocal of a positive truncation; only the cleared polynomials extend the test to $b=0$. In §3 compactness on $[2,3]$ is valid for some common positive threshold because at $e=0$ the four signs are strict at $r=1$ and their required slopes persist. That does **not** identify the threshold with the ceiling.

**Real step.** In $0<t_s\le1/2$, $\theta'=\theta(1-\theta)p_s$ with $p_s'=2[(1-t_s)^{-3}-t_s^{-3}]\le0$. In the third derivative the mixed term is nonpositive and $1-6\theta(1-\theta)\in[-1/2,1]$, justifying a maximum of one-sided errors rather than an unsigned sum. For the small quarter the maxima of $t_s^{-i}e^{-1/t_s}$ occur at $1/t_s=i$ for $i=4,5,6$; elsewhere bound the logistic variance at the right and decreasing factors at the left. The five ceilings are in the output. Reflection flips only the second derivative among orders 1–3. Product differentiation gives the increment $ez^3(6\theta'+6z\theta''+z^2\theta''')$ for $\chi_3$, not another factor of $z$. I recover the segment bounds $(0.4,2,8,32)$ and absolute partial bounds $(700,180,16,8)$ in (13), e.g. the first costs at most $192(0.4)+72(2)+8(8)+8(32)+146$. The loss $3301z^5/20000$ is below the unswitched margin $4z^5 S$. With $S>1/21$ it leaves $\mathcal N_0>(10679/20000)z^5 S$. The step subtracts $ez^5\theta'$ from $g_+$ so the ratio lower bound increases from $10679/15050>0.7$. The subtracted tail test gives the same strict separation with seven leaves per endpoint. This uses $Y>0$ on the switch, checked next.

The independent interval enclosure uses integer endpoints in $10^{-18}$ units, outward operations, **signed** second log-odds derivative and the whole cap interval on each cell. The exponential remainder on $[0,1]$ is below $3/19!<30\cdot10^{-18}$ before taking the sixteenth power and reciprocal. At the endpoint use $T_{40}(224/15)>3000000$ and monotonicity through power six up to $1/16$; even the third derivative costs at most $(12\cdot16^4+12\cdot16^5+8\cdot16^6)/3000000<60$. I obtain exactly the two counts/depths **854/13, 602/12**. Thus throughout the switch $u+\chi_1<0$, so $Y>0$ and $u-2\chi_1>0$. The density at one is positive and increases with $r$; $\Phi_N=\mathcal N_0+32ruY$ is positive. The dominant test increases too. Off the switch add back the nonnegative pure term when $8er\le1$. WEC holds for the **full** stated cap range. DEC holds from 8.6 for every legal cap, and from 8.5 for $\epsilon\le10^{-6}$, always retaining $8r\epsilon\le1$.

At outgoing $z=89/40$, $r=8.43$ I enclose $\Delta_D$ strictly between $-0.016839$ and $-0.016838$. At incoming $z=11/5$, $\epsilon=1/50000$, $r=8.55$ I get $(-0.057442,-0.057441)$; at 8.5 the value lies in $(-0.222508,-0.222507)$. Positive slope propagates failure **downward**. Thus both opposite examples at 8.5 are admissible. The neck alone only excludes ratios strictly below $5388439747/4103680000$. No A07i.1 scan proves any of this.

**Signed allocation.** At fixed metric the shifted normal test is $g_+[\rho_N+\kappa(1+\rho_N)]$. I differentiated the quotient before Taylor substitution. The positive controls of $b^2 K_N'$ have degrees 28,30; endpoint tests for $K_N$ give opposite signs; the two ratio comparisons have the reported degrees and signs. Orders 13,14 independently give
$$
0.128962559247<2w_*<0.128962559248,\qquad 0.106290438122<\rho_*<0.106290438123.
$$
Strict increase of $K_N$ plus the exterior separation gives a unique minimizing radius visited on **both** branches. Pure regions have zero test and must not enter the quotient. Since $-\rho_N/(1+\rho_N)$ decreases with $\rho_N$, (15) follows including equality. At $\kappa=-1/10$ even $0.065\le w\le0.066$ violates NEC while the crossing sum stays positive. In the alternative vector prescription 118 scalars and 11 vectors give weights $-80,800$ at $r=1$ with $\alpha_0=1/(24\pi^2)$; that is coefficient bookkeeping, not state existence.

## 4. Journal-only sharp DEC comparison (R22v3E2)

I tested [A07i.4o–p](../../logs/20261228T190002Z.md#a-sharp-cap-dependent-dec-test) separately, not by running its code. Repeat the off-step remainder test at **8.435**. On the switch put $\xi_c=50000e$ (zero for outgoing), $r_b=8.435+0.098\xi_c$, $I_c=[0.15,0.25]$ in $t_s$. The value of (14) at the barrier is cubic or lower in $\xi_c$. Convert four interval evaluations at $0,1/3,2/3,1$ to Bernstein controls. They are negative at $t_s=0.2273$ and positive outside the interior of $I_c$. On $I_c$ my independent raw-derivative intervals, through order five for the step via the logistic ODE, give $\partial_{\xi_c}\Delta_D<0$ and $\partial_{t_s}^2\Delta_D>0$ on the **whole** box $[0,1]\times[8.435,8.57]$. The six subdivision counts in the output use different cells and arithmetic than the journal. For the six stationary tests I bracket by derivative signs and use the derivative enclosure times displacement to bound the midpoint error. The last six outputs are in units $10^{-9}$.

Consequently at the upper trial for the largest cap the entire switch passes: on $I_c$ by the minimum and cap monotonicity, elsewhere by the barrier. For each cap the minimum on $I_c$ crosses zero once between its barrier and this trial by strict positive $r$ slope. The zero is interior, strictly convex there, and the implicit Jacobian in $(r,t_s)$ has determinant $\partial_r\Delta_D\,\partial_{t_s}^2\Delta_D>0$. Thus the threshold is locally analytic even at either endpoint by continuation, with positive derivative $-\partial_{\xi_c}\Delta_D/\partial_r\Delta_D$. Outgoing never demands more. The cap constraint is automatic near these ratios; at larger ratios use only legal caps and add back the pure term. My brackets are
$$
8.43573504<r_*(0)<8.43573505,\quad 8.56739998<r_*(1)<8.56739999,\quad
0.54284723<\xi_c\big|_{r_*=8.5}<0.54284724.
$$
DEC holds at equality and for larger allowed ratios, hence at 8.5 on the smaller-cap side. Zero normalized cap here is a branch limit, not a de Sitter solution. This supports the journal mathematics only, not an inherited physical disposition or comparator certificate.

## 5. Integrals, energy tests and regime

Conformal Ricci contraction gives $-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on layers, zero on both constant-curvature ends. The given witness runs to decreasing $T$, $a_*=1$; $|ds|=\sigma|d\zeta|/|a_*|$ gives the absolute crossing factor. All nonzero contractions have compact affine support; $a_*=0$ gives zero even on a whole generator in flat space, e.g. $(s,s,c_\perp,0)$ with $c_\perp>\exp\zeta_2$. Thus no null genericity. For $H^{(1)}_{kk}$ integrate the affine second derivative of $R$ to zero; $H^{(3)}_{kk}=-2uG_{kk}/(L^2 z^2)$. This gives the following signed moments per branch, with common multiplier $2|a_*|/L$ after summation, and global pointwise tests for $0\le\kappa\le r$.

| Tensor | Moment | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $-M$ | no | no | no | no |
| $D$ | $B-M+rC$ | yes | yes | §§3–4 | no |
| $Q$ | $-B-rC$ | no | no | no | no |
| $Q_q$ | $\kappa B-rC$ | no | no | no | no |
| $Q_g$ | $-(1+\kappa)B$ | no | no | no | no |
| $\mathcal T$ | $(1+\kappa)B-M$ | yes | no | no | no |
| Unspecified independently realized quantum system | unknown | unknown | unknown | unknown | unknown |

The branch Jacobian uses $v=\sqrt{1-u}$ on **both** branches. Integration of $d\mu=d(v/z^2)+(v+1/v)dz/z^3$ retains the upper endpoint. On the first quarter $3w/2\le v^2\le9w/4$, thereafter $v>3/5$. The lower product for $S^2(z_0/z)^3$ gives $1-31w/5$ only after replacing all positive factors, so its negative portion is harmless. $\int\theta' dz=1$ and $z\,d\mu/dz<2$ there bound the subtraction. For $C-B$ the factor is $4u+zu'$, above $12S/25$ on the first quarter and nonnegative up to $w=9/20$. The step only improves the bound on its negative product with $Y$. Maximizing $b^{-2}\exp(-1/b)$ gives $(-l)S\le(11/4)\exp(-2w)$, and $T_6(9/5)>6$ bounds the tail. I find $M<0.7586$, $B>0.8478$, $B/M>1.1177$ and $(C-B)/8>0.039-0.036$ per branch. In particular $0.9B-M\ge3120748117/688001343750>0$. The shifted zero $\sum M/\sum B-1$ is in $(-1,0)$, field zero $r\sum C/\sum B>r$; zero box coefficient is not zero finite term.

At the turn $Q_{kk}\le G_{kk}<0$ on the crossing. In $L^2z_0^4$ units with unit orthonormal normal component the field gives $2039221853\kappa/128000000-32rY<0$ and the finite term gives $-2039221853(1+\kappa)/128000000$. The other three conditions imply NEC by continuity. At polynomial parameter zero (not changing the metric) I recover $\mathcal N_0=598141853/128000000$ and shifted density $-(2395148947+1818068947\kappa)/128000000$, negative for $\kappa\ge0$. The pure cap violates shifted SEC. For $D$, pressures $(p,-E,-E)$ leave $\Delta_D\ge0$ for DEC and $\Delta_D\le0$ for SEC given WEC. Near the outgoing join $\Phi_N,\Phi_E\sim8z^3 S/b^6$ so SEC fails and flat space excludes a positive floor.

**Prescription.** In $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, divide geometric stresses by $8\pi G_{\rm N}$. Traces $-6\Box R,E_4/2$ yield $\alpha\Box R-\beta E_4/2$. In units $\ell_P^2/(360\pi)$ the real-scalar, Dirac and vector counts weight $a_q$ by $(1,6,12)$ and $\beta$ by $(1,11,62)$. Varying $\alpha_0R^2/2$ contributes $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the right, so $\alpha=a_q-48\pi\ell_P^2\alpha_0$. The $-18$ convention lowers $a_q$ by $n_1\ell_P^2/(12\pi)$; add $n_1/(576\pi^2)$ to $\alpha_0$ to emulate it, subtract that amount on switching at fixed $\alpha$. Untuned scalars or positive-box vectors give $\alpha>0$. Tuned scalars require $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, $L^2/\ell_P^2=n_0/(2880\pi r)$, with strict neck tests $n_0>19272\pi r/5,28836\pi r/5$ for scalar and normal eigenvalue respectively (joint minimum 62408 at $31/9$). Pure negative-box vectors with no counterterm give $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$ and $n_1>1602\pi/5$ (1007). Here $\kappa=-1$: $Q_g=0$ passes trivially, $Q_q=Q$ and $\mathcal T=G$ fail all four and integrate negatively on crossings. None of these local tests constructs a state or guarantees global sub-Planckian curvature.

**Coupling.** The Schouten form is isotropic plus rank at most one, giving $F=f-16ru/z^2$ on layers, $f=1+AR/3$. For $S$ alone the derivative sign is bounded below by the sign of $4z^2-3z-4>0$ when $b\ge1$, and $l^2-2/b^3>-l$ for $b<1$ suffices there. The step adds $32e\theta+8ez\theta'\ge0$ and $(u/z^2)'=-2Y/z^3$. With the cap checked separately, minima are $-578/225,-578/225-64r/9$ for $f,F$; the action derivative $1+(A+a_q)R/3$ has minimum $1-803(1+\kappa)/225$ for $\kappa\ge0$. None supplies a positive divisor. From $\mathcal R=-803/600$, $m_x=-801/400$, $h_x=114956761/64000000$, both amplitudes in the abstract exceed $9/11$ and the physical normal relative Hessian multiplied by $\max(A,\beta)$ is $344870283r/32120000$, failing both 0.1 and 0.01. The variation length is about $0.3052\sqrt A$. Relative gradient and Hessian diverge like $b^{-2},b^{-4}$ in $L$ units **before** the outgoing zero, though absolute jets vanish. Neither larger counts nor a larger cap cures this failure. At fixed ratio the neck curvature scales as $1/A$; not a regular perturbative branch, a stability result or a disproof of [3].

## 6. Journal-only A07i.4s/t/u: regularity is decisive

I hashed the separate [first-section snapshot](../../logs/20261229T030002Z.md#a-scalar-at-the-two-joins) (37 lines when read) as `40a7d65f135a83d6742101737312ec5711509664f73d5935519ab9cea33644d0`. These conclusions concern that snapshot, **not** the reviewed manuscript or formal solution.

**.4s — supported with the stated regularity.** For finitely many positive Euclidean canonical scalars the slice-null test is a sum of squares; its vanishing kills all tangential gradients since slice nulls span the tangent space. On the connected layers and flat side the fields are therefore functions of $x$. Zero flat stress also forces zero normal speed. With a smooth joint potential the field equations imply critical data and locally unique constant continuation from the flat region, contradicting positive $N$ arbitrarily close. This confirms v4's obstruction, even for locally Lipschitz force. No arbitrary residual thereby becomes realized matter.

Dropping force Lipschitzness changes the answer. Put $\phi=\sqrt{8\pi G_{\rm N}}\phi_{\rm phys}$ and $U=8\pi G_{\rm N}L^2U_{\rm phys}$. Since $z^4N=\mathcal N_0+32ruY>0$ in the open layer, $\phi_x=\sqrt N$ gives one increasing field **through** the turn. Then $U=N/2-p$ gives exactly $E=\phi_x^2/2+U$, $p=\phi_x^2/2-U$; conservation gives $U_\phi=\phi_{xx}+3V\phi_x/Z$ where the speed is nonzero. The two joins at $z_c$ are distinct field values, not a double-valued potential. The cap and exterior take constant values with potential $3\epsilon(1-8r\epsilon)$ and zero respectively, including zero at both ends for a saturated cap.

**.4t — coefficients and multifield restriction supported.** With $v_c^2=1-ez_c^2$, $S=\exp(-799/20+2b-1/b)$, linearize $\Pi$ about $u=ez^2$. The leading pressure coefficient comes from $24(1-ez^2)z^2 S''$, and the conservation derivative contributes $-z/3$ times its derivative to leading order. In particular
$$
p-p_c=S b^{-4}\big(24v_c^2/z_c^2+O(b)\big),\qquad N=S b^{-6}\big(8v_c^2/z_c+O(b)\big).
$$
The bracket functions are smooth to the boundary: the only other terms after factoring are regular rational functions or flat times finite poles. Thus $\sqrt N$ is itself flat and smooth, and the field extends constantly across each join (constant throughout the cap, including the cone). The normalized diagnostic at $r=8.5$ in the output is for the **linear coefficient**, not a proof by three samples. Using $d_b=\sqrt N/|V|$ for the remaining field distance gives $d\sim 2\sqrt{8/z_c}\sqrt S/b$ by differentiating the comparison function, hence $H\sim1/(2b)$. Now $U-U_c\sim N/2$ and $|U_b|\sim N/(2b^2)$, using the smooth factors before differentiation. Division gives exactly $2v_c^2$ for $(U-U_c)/(d^2H^4)$ and $4v_c^2$ for $|U_\phi|/(dH^4)$. One more derivative costs $O(b^{-4})$ in $U_{\phi\phi}$ by differentiating $U_b/d_b$, including the derivative of the denominator. The force vanishes at the joins and the on-shell equation extends by continuity. The constant extension of $U$ has force modulus $O(h_0(1+|\log h_0|^4))$ for small field increment $h_0$, by integrating the second derivative at either end. Thus $C^{1,\gamma}$ for each $0<\gamma<1$, not $C^{1,1}$. The constant and nonconstant solutions actually share endpoint data; lack of Lipschitzness by itself would not prove that.

For multiple fields the path length is still $d$, the chord $\delta\le d$. The force's tangent component must have magnitude $|U_x|/\sqrt N\sim4v_c^2dH^4$. The function $s_0\log^4(1/s_0)$ increases near zero; little-oh at chord distance cannot suffice even for a curving path. A return exactly to the critical value would have zero gradient there and also contradict the projection. No differentiability of the unit tangent at the join is needed.

**.4u — supported separately.** For $\kappa\ge0$ the shifted normal sum is strictly positive in the open layer by the **strict** shifted polynomial and switch bounds, including at $\kappa=0$. Einstein pressure $-3u/z^2$ contributes no leading pole. The two leading coefficients acquire $1+\kappa$ and distance acquires $\sqrt{1+\kappa}$, canceling in both logarithmic limits. Now $U_c=3e$ and $U=E-N/2<0$ at the neck using the shifted entries. This optional classical model is for the **sum instead of the residual**, not a decomposition into $D$ and a quantum field. It changes neither row's energy tests nor the gravitational divisor. Compare [12] for a related flat-space nonunique pasting; neither this journal argument nor the comparison establishes stability.

## 7. Formal scope and provenance

**Source access.** I fetched all fourteen raw files at [7fb3248f41302c46b0f9eca8e2d8ab02288767e6](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag), including all five long modules, and compared their SHA-256 digests to the original checkout. All matched. All twelve inputs matched both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and the map in [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Each acceptance record binds only this pair:

| File | SHA-256 |
|---|---|
| [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

**What the target means.** `MasterConjecture.wedge_bag_acomplete`, Challenge 278–280, asserts for every real $\alpha<0,\beta\ge-\alpha$ the negation of `MC (T_anomW α β) A_complete`. The specification ends in a placeholder, not its proof. Lines 19–64 implement the draft curvature signs, contractions and (1); 103–134 require an all-real affine equation, nonzero null tangent everywhere for the witness, no absolutely continuous a.e. future timelike connection, and define the integral. Lines 158–191 give smooth Lorentz congruence, timelike $dt$, stress regularity/symmetry/conservation via law membership, all sixteen field components and integrability of the **total** in `MC`. Lines 209–214, 225–237 require one positive smooth pullback, not surjectivity, and a conserved causal-vector-WEC residual, not a Lagrangian. Lines 270–272 prescribe an all-real affine solution with each nonzero null datum. Not a second `IsNull` for each solution: compatibility and uniqueness propagate nullness and nonvanishing. The Cauchy predicate at 243–265 is unused.

**Bridges inspected statically.** Main 64–130 uses $\min(\epsilon_0,1/(8r))$ from [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean) 11–46, 1210/1226/1258, 1433, 1545 (existential switch bound; `PhiY` is $Y$, not the comment's $z^2Y$). [Resolved step](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) 40–41, 147–148 is exactly the glue and ratio in (3). [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–668 supplies the smooth profile, overlap and outgoing speed. [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) first 272 lines match Challenge; 1353, 1619, 1678–1736 reduce radial tensors, conservation and WEC. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L139) 139–141, 842, 995–1003, 1081, 1182 matches the image, affine evolution, data and achronality. [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) 41–49, 218, 374, 449 gives $(-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2)$ and separate cap signs; 704, 759–775, 961–1002 supplies membership, the same crossing and constant log shift. Thus $ds/d\ell=e^{-2(W+\log L)}$, $d\ell=L\,d\lambda$, formal integral (6) divided by $L$. No additional cap interval, Cauchy, extension, DEC, split, source or state claim follows as a root clause.

**Build and order.** [Comparator](../proofs/anec-wedge-bag/comparator.json) compares Challenge vs Main, only that root, nanoda enabled; permitted `Classical.choice`, `Quot.sound`, `propext`. Lean `leanprover/lean4:v4.35.0`. [Manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`, [Lake](../proofs/anec-wedge-bag/lakefile.toml), [upstream tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0) and reported export HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`. I compared [upstream toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and [upstream manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): all eight full transitive resolutions agree (plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`). Freeze resolved commits, not mutable input branches.

[001:137](../../logs/001-discovery-attribution.md#L137) attributes M2Open's cap and SmallC's potential to Claude Fable 5.2, then SmallC's signs, BagC1's profile, BagC2's tensors and SmallC's chart and assembly to Claude Opus 5.5. [011:26](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) records different interpolation samples at $1,27/8,10$. The [earlier tree](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs?ref=8c403a4e258fbed3b7d139e198120925b7c16d23) had only the [kernel](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json), accepted 174/175 at 08:32:35/08:36:49 UTC on 12 December 2026, solution digest `9e21cfa5…` equal to BagK1. The full bundle was internal-only there. [015:26](../../logs/015-complete-charts-and-pulse-sources.md#L26) and [closeout](../../logs/20261228T120002Z.md#cap-receipt-audit) report stub 335 superseded by 408, BagC1 `6dca2c13…` by 09:01:32 replaced by `28e14e76…` by 09:06:53, AuditI 1983 at 09:45:27 (not acceptance), creation 09:45:45 and submission 216 at 09:49:19. I cannot authenticate those intermediate events. Receipt epochs give plain 188 at 09:49:27–09:51:34 and paranoid 190 at 09:53:20–09:58:09, both accepted exit 0, nanoda and lean-default, with leanchecker-paranoid, lean4lean, con-leche and con-ron additionally in 190. [Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) gave one export at 10:22:01, not ordered development. The sidecar **reported** matched does not resolve the [historical warning](../proofs.md), imports, caches or exact checker builds. Earlier versions and raw historical evidence remain internal-only or missing, **not replayable as that run**. No proof jobs here.

## 8. Numbered primary comparisons

I opened these public texts at the indicated equations or statements. Numbers 1–11 follow v4. These comparisons delimit hypotheses, not priority.

1. [Carlson et al., v5, pp. 11–13, (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11). MTW convention, flat Robertson–Walker conformal vacuum **density**. Their $+3H_{\rm RW}^4=-H^{(3)}_{tt}$ here, (2.9a) agrees with $H^{(1)}$; action half and stress sign in (2.10)–(2.12). Their (2.15) symbols differ. Not a wall-state derivation.
2. [Grisa–Pujolàs, v3, pp. 5, 7, 9–11, (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=5). Same proper-coordinate conservation at radius $LZ$; traceless symmetric pressure scales as $(LZ)^{-4}$ before horizon regularity removes it. Here the analogous nonzero constant would make the squared mixed trace invariant diverge at the regular cone. Two Majoranas per Dirac; reflection symmetry and the zero-box specialization differ.
3. [Graham–Olum, v2, pp. 2–3, (1), Condition 1 and Lemma 1](https://arxiv.org/pdf/0705.3193v2#page=2). Printed strict $>0$, full self-consistent system well below Planck curvature, genericity separately for Lemma 1. Not supplied by $G-Q$ or a field-only average.
4. [Bachelot, v3, p. 2 and pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30). Opposite metric sign and reversed Einstein expression. Recomputing with $Z=\sqrt{1+x^2}$ gives $u=z^{-2}$, $R=0$, scaled residual null contraction $-4(1-16r/z^4)/z^4<0$ far out. Two ends, no filled chart.
5. [Mehdizadeh–Ziaie–Lobo, v2, pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3). Static radius, classical term set to zero after (8). $8\pi G_{\rm N}\tilde\alpha=\beta/2$ matches Euler, not the box term or full tensor.
6. [Pinamonti, v2, pp. 3, 6–8, Definitions 1.1–2, Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=3). Restrict first to a causally convex globally hyperbolic region. The identity conformal embedding preserves orientations. For the massless conformal scalar $-\Box+R/6$ the field and test weights are one and three. Kernel factors $\Omega^{-1}$ per slot with volume $\Omega^4$ yield positive test transport by $\Omega^3$; propagator and microlocal condition transport. The excluded pole does not affect compact smearing. Not a renormalized stress theorem.
7. [Urban–Olum, v2, p. 4 (5)–(7), pp. 7–8 (28)–(35), (37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7). Compatible Ricci signs; mixed local rule $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ gives $a_q=\beta$ for real scalars with zero flat stress. Not (33) pointwise. Gaussian times polynomial is noncompact; the quadratic sign for $0<2a<b\ll1$ uses their local parameters. Compact shrinkage concerns excited states. Not an exact cap bound, residual source, or spinor/vector state.
8. [Galloway–Ling–Sbierski, v4, p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1). At least $C^2$, time-oriented, timelike complete and globally hyperbolic, all checked separately in §2.
9. [Parker–Simon, v1, pp. 9–11 after (2.9), (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9). Perturbative expandability matters even for reduced nonlinear equations. No reliance on the later radiation sign.
10. [Lobo–Oliveira, v2, pp. 1, 3, (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539v2#page=1). Jordan action derivative multiplies Ricci with a Hessian, no extra Schouten correction. The static effective relation divides by that derivative; not valid through its zero.
11. [Hawking–Hertog–Reall, v4, pp. 7–8, 11, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7). Dirac vs Majorana, vector prescriptions $-18,+12$, Euclidean finite shift, closed de Sitter continuation, not a spatial wall.
12. [Bazeia et al., v2, pp. 1–2, (3)–(11a)](https://arxiv.org/pdf/1404.2493v2#page=2). Standard kinetic term, static equation and power potential, half-compact pasting with zero first and second derivatives. Not the curved inverse stress or the two logarithmic limits.
13. [Simon 1990, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11). Perturbative constraints exclude nonanalytic sectors; the vacuum curvature-squared statement explicitly qualifies matter.
14. [Simon 1991, p. 3314, (26)–(28)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7). Linearized flat vacuum constraint, dot is not time differentiation, no cap stability conclusion.
15. [Simon 1992, pp. 1954, 1957–58, (6)–(8), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2). Homogeneous isotropic matterless reduction shifts the cosmological constant, not a no-go here.
16. [Rosso, v3, pp. 3, 26–28, (1.1), (3.1), (3.5), (3.7)](https://arxiv.org/pdf/2005.06476v3#page=26). Nonnegative ANEC convention; modular argument on global de Sitter horizon generators, not rays crossing a variable-curvature layer.

## 9. Evidence revisions and release decision

I rehashed [public v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) `726fe599…`, examined [015](../../logs/015-complete-charts-and-pulse-sources.md) `e4b2c036…` and [045](../../logs/045-review-null-complete-bag.md) `2c5af308…` (v2 `92c06feb…` reported, not the current file), and rehashed the original v3 `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b`, [correctness 5](null-complete-bag.review5.md) `2bcd2d3dfbe77e4069179429c351372c3127a7c9ba71e9fb41e94558cf546cd6`, [physics 6](null-complete-bag.review6.md) `71b8a4becbf2524821ed990164fa83dd193578e439e213f60e8d74699f9c7f39`. Earlier reports 1–4 hash prefixes `3b28df6a,7cc2812d,9aa7e71d,8996a417`. [28 Dec 12 closeout](../../logs/20261228T120002Z.md#complete-cap-review) `c33beb0a…`, [13](../../logs/20261228T130002Z.md#unique-neck-minimum) `a8eb3c70…`, [19](../../logs/20261228T190002Z.md) `0aa5c2e0…`, [20](../../logs/20261228T200002Z.md#L132) `3578b8fc…`, [29 Dec 02](../../logs/20261229T020002Z.md#L224) `b8f50ae1…` are journal evidence, not proofs of authorship or certificates. Current comparators in the original checkout: R20 v6 `5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3`, [R24 v4](non-frw-anec-counterexamples.md#L638) `cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c`, A02 `9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892`. No sibling approval transferred.

[002](../../logs/002-six-draft-review.md) `4003a69e…` and [003](../../logs/003-review-requests.md) `f7b883ed…`, applied to R22 only:

* R2/S10b, S03c: abstract numbers, species and prescription §5. R3/S03a,d: both small-and-slow bounds and even positive coupling fail. R4: proper open image, cut and extension §2. R6's separate hemisphere test does not apply. R5/S01d/S03b: §5 table, §6 regularity and zero density floor.
* R7/S10a,d: retain this technical all-data comparison within the Track B map. R9/S10c: no Friedmann classification, warp or method claim. S08e/S10e: common structure and references; M2 minor. No disposition of unrelated R10–21 or sibling-specific S requests.
* S11a/a.1 **unchecked**: publisher PDFs for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not equation pages. S11b, b.2–3 checked as above; b.1 later radiation-sign reconciliation unchecked. These gaps are not premises here.
* R1/S12b: public final inputs and runnable analytical check, not authenticated history or independent clean plain/paranoid replay matching hashes, target, allowed axioms and exit codes. S12a: require independent physics on these bytes; renew both roles after material changes. R8/S12c: **human QFT-on-curved-spacetime specialist assessment mandatory before submission. Verdict: hold.**

## 10. Independent runnable calculation

Save the single block as `cap_check.py`; run `python3 -I cap_check.py` with assertions on. I executed the block in an isolated namespace in Python 3.12.3, standard library only. No imported evidence code or Lean. Assumptions: §2 mixed-curvature derivation, Taylor inequalities and endpoint limits above; all decimal inputs are exact. `W`, `N0`, `D`, `tail`, `neck`, `tight` print (actual degree, accepted leaves, maximum depth). `D` compares 8.5 and the journal 8.435. `end` prints the potential coefficient and the three linear diagnostics. `curve` uses cuts $0,1/16,.15,.25,.5,15/16,1$. Floating output is for display only; the Planck integer cutoffs also use rational bracketing. The journal-only checks do not alter the manuscript scope.

```python
from fractions import Fraction as F
from math import comb, factorial, pi, ceil
# Laurent polynomials in b. Primes in z = -d/db.
class P(dict):
 def __add__(a,b):
  p=P(a)
  for k,v in (b if isinstance(b,P) else {0:b}).items(): p[k]=p.get(k,0)+v
  return P((k,v) for k,v in p.items() if v)
 __radd__=__add__
 def __neg__(a):return -1*a
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  p=P()
  for i,v in a.items():
   for j,w in (b if isinstance(b,P) else {0:b}).items():p[i+j]=p.get(i+j,0)+v*w
  return p+0
 __rmul__=__mul__
 def __pow__(a,n):
  p=P({0:F(1)})
  for _ in range(n): p=p*a
  return p
 def d(a):return P((k-1,-k*v) for k,v in a.items() if k)
 def at(a,t):return sum(v*t**i for i,v in a.items())
def cert(p,left,right,sgn=1,strict=True):
 assert min(p)>=0
 n=max(p)
 def sub(l,h,d):
  assert d<20
  c=[sum(v*comb(k,i)*(20-l)**(k-i) for k,v in p.items() if k>=i)*(l-h)**i/comb(n,i) for i in range(n+1)]
  m=min(sgn*sum(comb(j,i)*c[i] for i in range(j+1)) for j in range(n+1))
  if m>0 or (not strict and m==0):return 1,d
  r=(l+h)/2; a,b=sub(l,r,d+1);f,g=sub(r,h,d+1);return a+f,max(b,g)
 return (n,*sub(F(left),F(right),0))
# Mixed Ricci, Hessian in z^2, z^4 units; return N,E,Delta,Pi, curvature and normal Hessian.
def entries(z,r,u,a,c,d):
 X=F(3,2)*a; H=2*u+a*F(1,2); R=X+3*H
 R1=3*(a+c-4*u); R2=36*u-18*a+3*d
 J=(1-u)*R2-a*R1*F(1,2); K=(1-u)*R1
 def val(m,h):
  return (m-R*F(1,2))*z**2-F(4,3)*(2*(h-J-3*K-R*m)+F(1,2)*R**2)+8*r*(m**2-F(2,3)*R*m+F(1,4)*(R**2-2*X**2-6*H**2))
 p=val(X,J); E=-val(H,K); N=p+E
 assert p==-3*u*z**2+24*(1-u)*(c+a-4*u)+24*(r-1)*u**2+6*a**2
 assert N==96*u**2-72*u*a+8*(1-u)*(c-d)-2*(z**2+64)*u+12*a**2+4*a*c+(z**2+56)*a+16*r*u*(2*u-a)
 assert E-p==-(48+16*r)*u**2-(24+16*r)*u*a-8*(1-u)*(5*c+d)+(4*z**2+64)*u+a*(z**2+8+4*c)
 return N,E,E-p,p,R,J
b=P({1:F(1)}); inv=P({-1:F(1)}); z=F(43,2)-b; l=-2-inv**2; y=2*(20-b)+(20*inv-1)*F(1,20)
ep=F(1,50000); half=F(1,2)
def T(x,n):return sum(x**i*F(1,factorial(i)) for i in range(n+1))
jet=[b**0];
for _ in range(3):jet.append(jet[-1].d()+l*jet[-1])
def data(e,r):
 def row(s):return entries(z,r,*[s*jet[i]*z**i+j*e*z**2 for i,j in enumerate((1,2,2,0))])
 a,c,h=row(0),row(1),row(-1)
 assert a[0]=={} and a[1]==3*e*z**4*(1-8*e*r)
 return [(half*(x-y),half*(x+y)-v) for v,x,y in zip(a,c,h)]
rows=[(0,half,0,[(T(-y,3),b**9),(1,b**10,T(y,4))]),(half,3*half,0,[(0,b**6),(1,b**8,T(y,2))])]+[(3*half,20,e,[(0,b**6),(F(1,16),b**6)]) for e in (0,ep)]
def run(pair,row,loss=0,strict=True):
 a,h=pair; return [cert(((a-loss)*(t[0] if t else 1)+h*q)*fac,row[0],row[1],strict=strict) for q,fac,*t in row[3]]
for i,row in enumerate(rows):
 e=row[2]; a=data(e,1); c=data(e,0)
 print('W',sum([run(x,row,int(i==1),False) for x in a[:2]],[]),'N0',run(c[0],row,4*z**5 if i==1 else 0))
 if i>=2:print('tail',run(c[0],row,F(7,10)*z**2*(2-z*l)))
 if i!=1:
  drow=(*row[:3],[(0,b**6) if i else (T(-y,5),b**11),(1,b**8,T(y,2))]);print('D',*[run(data(e,r)[2],drow) for r in (F('8.5'),F('8.435'))])
A,B=[b**6*x for x in data(0,0)[0]]; J=b**6*z**2*(2-z*l)
D0=b**2*(A.d()*J-J.d()*A); D1=b**2*((B.d()+l*B)*J-J.d()*B)
for low,high,j,a,c,sign in [(0,half,3,b**2*D0.d(),b**2*(D1.d()+l*D1),1),('.064','.064',9,D0,D1,-1),('.065','.065',9,D0,D1,1),('.064','.065',9,A-F('.106')*J,B,1),('.064','.065',9,A-F('.107')*J,B,-1)]:
 print('neck',*[cert((a+T(-y,n)*c)*b**n,low,high,sign) for n in [j,j+1]])
z0=F(3,2); q=[v.at(F(20))*z0**i for i,v in enumerate(jet)]
n0,e0,_,_,R,HN=entries(z0,0,*q);N,E,D,*_=entries(z0,1,*q)
g=z0**2*(2-q[1]); print('neck constants',n0,e0,e0-z0**2*(1+q[1]),n0+g,-D,1-D/(-16*(1+q[1])),R/z0**2,HN/z0**4,-8*HN/(R*z0**2))
print('counts',ceil(28836*pi*31/45),ceil(1602*pi/5))
# Moment and step inequalities and endpoint coefficient diagnostics
from math import ceil
zc=F(43,2); MU=1/zc**2+(F(5,6)+F(1,4))/z0**3+F(8,3)/(2*F(7,4)**2)
BL=F(8*4,9)*F(5,2)/z0**4*F(29,60)-8*ep*(4*MU+2)
CL=F(12,25)*F(5,2)/z0**6*(1-(F(21,5)+F(10,3))/12)
CU=F(11,4)**2/(2*F(39,20)**3*F(3,5)*24)
print('moments',*[round(float(i),8) for i in (MU,BL,BL/MU,CL,CU)],F(9,10)*BL-MU)
assert T(F(224,15),40)>3000000 and T(F(9,5),6)>6
assert T(F('3.01'),13)+2*F('3.01')**14/factorial(14)<21
assert T(F('3.05'),12)+F('3.05')**13/(factorial(13)*(1-F('3.05')/14))<22
f4,f5,f6=[i**i/T(i-F(4,3),12) for i in (4,5,6)]
v=F(10,9)
limits=[(v*18/16,max(F(2*18,4),v**2*18),max(F(164,27)*18+v**3*440,6*v*80+v**3*220))]
assert f4<18 and f5<80 and f6<440
cuts=list(map(F,['.25','.27','.3','.35','.5']))
for a,c in zip(cuts,cuts[1:]):
 t=T(1/c-1/(1-c),12); g=t/(1+t)**2
 p=a**-2+(1-a)**-2; q=2*a**-3; d=6*(a**-4+(1-a)**-4)
 limits.append((g*p,g*max(q,p*p),g*max(d+p**3,3*p*q+p**3/2)))
print('ceilings',[tuple(map(ceil,row)) for row in limits])
for e in (0,ep):
 p=data(e,F('8.5'))[3][0]
 n=(4*p-z*(p.d()+l*p))*F(1,3)
 assert n==data(e,F('8.5'))[0][0]
 v2=1-e*zc**2
 assert (p*b**4).get(0)==24*v2*zc**2 and (n*b**6).get(0)==8*v2*zc**3
 print('end',float(2*v2),*[round(float((n*b**6).at(F(1,10**i))/(8*v2*zc**3)),8) for i in (3,5,7)])
for e in (0,ep):
 Lb=-2*b**2-1;Db=3*z**2*(Lb**2-2*b)+3*z*Lb*b**2-12*b**4
 ps=[-3*z**2*b**4+8*(1-e*z**2)*Db-48*e*z**2*b**4+24*e*z**3*Lb*b**2,-8*Db-24*b**4+6*z**2*Lb**2]
 for i,pol in enumerate(ps,1):
  assert ((4*b**2-4*z*b-i*z*Lb)*pol-z*b**2*pol.d())*F(1,3)==b**6*data(e,0)[0][i-1]
small=F('0.128962559247')/2;large=F('0.128962559248')/2
for a,h,f,g,sign in [(small,small,D0,D1,-1),(large,large,D0,D1,1),(small,large,A-F('.106290438122')*J,B,1),(small,large,A-F('.106290438123')*J,B,-1),(F('.065'),F('.066'),A-F(1,9)*J,B,-1)]:
 print('tight',*[cert((f+T(-y,n)*g)*b**n,a,h,sign) for n in (13,14)])
# Endpoint e=epsilon or 0. Test the distinct shifted example at kappa=1/2 too.
for e in (0,ep):
 p1=data(e,0)[3][0]*F(3,2)+F(3,2)*z**2
 n1=(4*p1-z*(p1.d()+l*p1))*F(1,3)
 assert n1==data(e,0)[0][0]*F(3,2)+F(1,2)*z**2*(2-z*l)
 assert (p1*b**4)[0]==36*(1-e*zc**2)*zc**2 and (n1*b**6)[0]==12*(1-e*zc**2)*zc**3
for pi0 in [F('3.1415926'),F('3.1415927')]:
 assert ceil(28836*pi0*31/45)==62408 and ceil(1602*pi0/5)==1007
q=F('2.01');v=F('18.5')
jets=[1,q,q*q+2/v**3,q**3+6*q/v**3+6/v**4]
errs=[F(1,8),F(5,4),F(81,4),952]
assert all(j*F(3,8)*2**i+loss*ep*3**5<cap for i,(j,loss,cap) in enumerate(zip(jets,errs,[F(2,5),2,8,32])))
assert ep*sum(x*y for x,y in zip(errs,[700,180,16,8]))==F(3301,20000)
assert (12*16**4+12*16**5+8*16**6)<60*3000000
from fractions import Fraction as F
from math import comb,factorial
SCALE=10**18
class I:
 def __init__(self,l,h):self.l=l;self.h=h
 def __neg__(a):return I(-a.h,-a.l)
 def __add__(a,b):
  b=box(b);return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return (-a)+b
 def __mul__(a,b):
  if type(b)==int:return I(a.l*b,a.h*b) if b>=0 else I(a.h*b,a.l*b)
  b=box(b);s=(a.l*b.l,a.h*b.l,a.l*b.h,a.h*b.h)
  return I(min(s)//SCALE,-(-max(s)//SCALE))
 __rmul__=__mul__
 def __pow__(a,n):
  if n==0:return box(1)
  if n==1:return a
  t=a**(n//2);return t*t*a if n%2 else t*t
 def rec(a):
  assert a.l>0
  return I(SCALE**2//a.h,-(-SCALE**2//a.l))
 def __truediv__(a,b):
  if type(b)==int and b>0:return I(a.l//b,-(-a.h//b))
  return a*box(b).rec()
 def __rtruediv__(a,b):return box(b)*a.rec()
 def __repr__(a):return str((a.l/SCALE,a.h/SCALE))
def box(x,y=None):
 if isinstance(x,I):return x
 if y==None:y=x
 return I(int(F(x)*SCALE//1),-int(-F(y)*SCALE//1))
def ex(x):
 assert 0<=x.l<=x.h<=16*SCALE
 h=box(1)
 for j in range(18,0,-1):h=1+h*(x/16)/j
 return ((h+I(0,30))**16).rec()
def step(t):
 if t.l>=SCALE//2 and t.h>SCALE//2:
  a,d,b,c=step(1-t);return 1-a,d,-b,c
 if t.h<=SCALE//16:return [box(0,'1/3000000'),box(0,'1/5000'),box('-.1','.1'),box(-60,60)]
 x=1/t; y=1/(1-t); f=ex(x-y); a=f/(1+f); g=a*(1-a)
 p=x**2+y**2; q=2*(y**3-x**3)
 return a,g*p,g*(q+(1-2*a)*p**2),g*(6*(x**4+y**4)+3*(1-2*a)*p*q+(1-6*g)*p**3)
def tests(t,e,r):
 z=2+t;b=box('21.5')-z;l=-2-1/b**2;s=ex(1+2*t+1/b-box('0.05'))
 A,B,C,D=step(t); w=e*z**2
 u=s+w*A;a=z*l*s+w*(2*A+z*B);c=z**2*(l**2-2/b**3)*s+w*(2*A+4*z*B+z**2*C)
 d=z**3*(l**3-6*l/b**3-6/b**4)*s+w*z*(6*B+6*z*C+z**2*D)
 n=96*u**2-72*u*a+8*(1-u)*(c-d)-2*(z**2+64)*u+12*a**2+4*a*c+(z**2+56)*a
 p=-3*u*z**2+24*(1-u)*(c+a-4*u)+6*a**2
 D=-(48+16*r)*u**2-(24+16*r)*u*a-8*(1-u)*(5*c+d)+(4*z**2+64)*u+a*(z**2+8+4*c)
 return n+16*u*(2*u-a)-p,-(u+a),D
for e,r in [('1/50000','8.6'),('1/1000000','8.5')]:
 cells=[(F(i,16),F(i+1,16),4) for i in range(16)]; n=depth=0
 while cells:
  a,b,d=cells.pop();assert d<=20
  if min(q.l for q in tests(box(a,b),box(0,e),box(r)))<=0:
   m=(a+b)/2;cells.extend([(a,m,d+1),(m,b,d+1)])
  else:n+=1;depth=max(depth,d)
 print(e,r,n,depth)
for t,e,r in [('.225',0,'8.43'),('.2','1/50000','8.55'),('.2','1/50000','8.5')]:print(t,r,tests(box(t),box(e),box(r))[2])
# Journal-only .4o-p. Raw t derivatives, with cap varied independently.
def mul(a,b,n):return sum(comb(n,i)*a[i]*b[n-i] for i in range(n+1))
def local(t,x,r,axis='t'):
 z=2+t;b=box('21.5')-z
 a=list(step(t));s=[ex(1+2*t+1/b-box('.05'))]
 # Derivatives of S from log derivative; step orders 4,5 only inside J.
 m=5 if axis=='t' else 3
 l=[-factorial(k+1)/b**(k+2) for k in range(m)];l[0]=l[0]-2
 for k in range(m):s.append(mul(l,s,k))
 if m==5:
  p=[factorial(k+1)*(((-1)**k)/t**(k+2)+1/(1-t)**(k+2)) for k in range(5)]
  for k in [3,4]:a.append(mul([a[j]-mul(a,a,j) for j in range(k+1)],p,k))
 f=[mul(a,[z**2,2*z,box(2),0,0,0],k)/50000 for k in range(m+1)]
 u=[s[i]+x*f[i] for i in range(m+1)]
 q=[]
 for i in range(4):
  zz=[z**i,i*z**max(i-1,0),i*(i-1)*z**max(i-2,0)]
  q.append([mul(zz,u[i:],k) for k in range(3)] if m==5 else [zz[0]*u[i],zz[0]*f[i],0])
 u,a,c,d=q;Z=[z**2,2*z,box(2)] if m==5 else [z**2,0,0]
 return [-(48+16*r)*mul(u,u,k)-(24+16*r)*mul(u,a,k)-8*mul([1-u[0],-u[1],-u[2]],[5*c[i]+d[i] for i in range(3)],k)+4*mul(Z,u,k)+64*u[k]+mul(a,Z,k)+8*a[k]+4*mul(a,c,k) for k in range(3)]
def controls(t):
 # Cubic in normalized cap evaluated at equally spaced nodes
 a,b,c,d=[tests(t,box(i)/150000,box('8.435')+box('.098')*i/3)[2] for i in range(4)]
 return a,(-5*a+18*b-9*c+2*d)/6,(2*a-9*b+18*c-5*d)/6,d
print('barrier',max(i.h for i in controls(box('.2273')))/SCALE)
assert max(i.h for i in controls(box('.2273')))<0
lo=F('.15');hi=F('.25');X=box(0,1);R=box('8.435','8.57')
for a,b in [(0,F(1,16)),(F(1,16),lo),(lo,hi),(hi,F(1,2)),(F(1,2),F(15,16)),(F(15,16),1)]:
 cells=[(F(a),F(b),0)];n=dep=0
 while cells:
  l,h,d=cells.pop();assert d<=20;t=box(l,h)
  ok=[-local(t,X,R,'x')[1],local(t,X,R)[2]] if a==lo else controls(t)
  if min(i.l for i in ok)>0:n+=1;dep=max(d,dep)
  else:m=(l+h)/2;cells.extend([(l,m,d+1),(m,h,d+1)])
 print('curve',n,dep)
for x,r in [('0','8.43573504'),('0','8.43573505'),('1','8.56739998'),('1','8.56739999'),('.54284723','8.5'),('.54284724','8.5')]:
 l=lo;h=hi
 for _ in range(44):
  m=(l+h)/2;v=local(box(m),box(x),box(r))[1]
  if v.l>0:h=m
  elif v.h<0:l=m
  else:break
 assert local(box(l),box(x),box(r))[1].h<0<local(box(h),box(x),box(r))[1].l
 mid=(l+h)/2; err=(h-l)/2
 y=local(box(mid),box(x),box(r))[0]+box(-err,err)*local(box(l,h),box(x),box(r))[1]
 print(x,r,y*10**9)
```

Observed output:

```text
W [(15, 1, 0), (17, 1, 0), (15, 2, 1), (17, 2, 1)] N0 [(15, 2, 1), (17, 2, 1)]
D [(19, 1, 0), (13, 1, 0)] [(19, 1, 0), (13, 1, 0)]
W [(9, 1, 0), (13, 1, 0), (9, 1, 0), (13, 1, 0)] N0 [(11, 1, 0), (15, 1, 0)]
W [(9, 7, 6), (9, 7, 6), (9, 7, 6), (9, 9, 8)] N0 [(9, 7, 6), (9, 7, 6)]
tail [(9, 7, 6), (9, 7, 6)]
D [(9, 7, 6), (13, 7, 6)] [(9, 7, 6), (13, 7, 6)]
W [(11, 7, 6), (11, 7, 6), (11, 7, 6), (11, 9, 8)] N0 [(11, 7, 6), (11, 7, 6)]
tail [(11, 7, 6), (11, 7, 6)]
D [(11, 7, 6), (15, 7, 6)] [(11, 7, 6), (15, 7, 6)]
neck (28, 1, 0) (30, 1, 0)
neck (38, 1, 0) (40, 1, 0)
neck (38, 1, 0) (40, 1, 0)
neck (27, 1, 0) (29, 1, 0)
neck (27, 1, 0) (29, 1, 0)
neck constants 598141853/128000000 -2395148947/128000000 -1818068947/128000000 2039221853/128000000 1284759747/128000000 5388439747/4103680000 -803/600 114956761/64000000 344870283/32120000
counts 62408 1007
moments 0.75852514 0.84784566 1.11775553 0.03921353 0.03541352 3120748117/688001343750
ceilings [(2, 23, 836), (2, 26, 777), (2, 28, 750), (3, 29, 677), (3, 28, 515)]
end 2.0 0.99387334 0.99993861 0.99999939
end 1.98151 0.9938742 0.99993861 0.99999939
tight (46, 1, 0) (48, 1, 0)
tight (46, 1, 0) (48, 1, 0)
tight (35, 1, 0) (37, 1, 0)
tight (35, 1, 0) (37, 1, 0)
tight (35, 1, 0) (37, 1, 0)
1/50000 8.6 854 13
1/1000000 8.5 602 12
.225 8.43 (-0.01683885071521624, -0.016838850715000908)
.2 8.55 (-0.05744106790394764, -0.05744106790372085)
.2 8.5 (-0.22250707160183636, -0.22250707160160982)
barrier -0.002210379534721663
curve 78 7
curve 371 10
curve 304 9
curve 1510 14
curve 183 8
curve 16 4
0 8.43573504 (-9.538676817, -9.538460776)
0 8.43573505 (20.538537945, 20.538753471)
1 8.56739998 (-27.63724671, -27.637013135)
1 8.56739999 (5.388355297, 5.388589122)
.54284723 8.5 (0.663648243, 0.663871836)
.54284724 8.5 (-3.671802371, -3.671577371)
```
