<!-- review: physics 890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f -->
# P05 / R15 · v10 · independent physical-relevance review

## Abstract

**Support the conditional exclusion; HOLD external submission.** Agent assessment, not peer review. I obtained SHA-256 `890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f` for [v10](radial-trace-obstruction.md). For the smooth four-dimensional, constant-speed, stationary comoving, unit-lapse, flat-slice metric with a radial shift along one axis and the stated endpoint data, the prescribed **exact** conformal trace with nonzero constant Weyl coefficient and affine extras is impossible. For one massless real conformal scalar, zero net box, $b=\sigma/(1+\sigma)$, $\sigma=s/\ell^2=1$, $\ell=10^6\ell_P$, I get a difference of $5.5262\times10^{-29}\ell_P^{-2}$, but a constant-extra endpoint floor of $3.125\times10^{-13}\ell_P^{-2}$. The three simultaneous tests are at most $10^{-12},0.001084,6\times10^{-8}$. Freeing the net box reduces the optimum on that sphere to $1.43495\times10^{-14}\ell_P^{-2}$ **outside** this regime. With one global constant and all tests at most 1%, the required maximum error exceeds $6.1583\times10^{-13}\ell_P^{-2}$. No quantum stress reconstruction, matter realization, controlled truncation, or general ANEC result follows. Replay, artifact, provenance and human review gates remain open.

## 1. Evidence and notation

I compared the review checkout to `/home/ben/git/exotic_matter`: that original has **v9**, `ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376`. Both copies of [correctness 14](radial-trace-obstruction.review14.md) `55256691866c60a59b03e23f2397c74e920b91de88bd282e0026492f30b22286` and [physics 15](radial-trace-obstruction.review15.md) `3a7f02aa7e0d50134d4b12965aead52795b2cc90a2e4e6ae955208851f6f520e` agree; both held submission. The same applies to the evidence files [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, and 31 December [17:00](../../logs/20261231T170003Z.md#how-much-can-a-constant-and-a-box-term-remove) `3d397339ddb7`, [18:00](../../logs/20261231T180003Z.md#stationary-radial-error-under-physical-cutoffs) `45d3681099bb`, [20:00](../../logs/20261231T200004Z.md#a-stronger-radial-rate-test) `d1b83140b300`. Abbreviated hashes are SHA-256 prefixes unless marked commit. I use 003's R15 letters and [011's numbered requests](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L72-L73); [035](../../logs/035-manuscript-reconciliation-after-consolidation.md#L7) instead maps a–d to S05a–d, e to ancillary checks.

**R15v9E2 and v8E4 — public transition checked.** I retrieved the anonymous [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), hashed all nine raw revisions and both latest parents, and matched all 15 public reports at [v9](https://github.com/benbromhead/alcubierre_metric/tree/257141fcadddf86098e14b18228a30fce1552a31/research/papers) to both checkouts. December 2026 UTC, day/time · commit → manuscript, reports:

- 12 05:42:53 · `09bb91e9` → `8156af88ce9a`, 1–3 (minor, then holds); 12 19:14:16 · `fdf8f323` → `a7debb750657`; 12 21:11:06 · `916d338a` → `176cf8248485` with script. No pair inferred for v2 or v3.
- 28 09:23:30 · `a7c6805a` → `8ef1579d79e3`, 4–5; 29 00:18:35 · `b9f894f9` → `25c607d4403c`, 6–7; 29 19:19:31 · `b3d5cd40` → `4f92fd7a2468`, 8–9; 30 11:21:38 · `a9265d9a` → `076731c38459`, 10–11.
- 31 02:23:09 · `c4791a83` → `178eda6beb7c`, 12–13, parent `d0988fe5` still v7; 31 17:46:12 · `257141fc` → v9 above, 14–15, parent `bb2b9a66` still v8. Preserve earlier holds. V10 is local evidence; its eventual immutable public bytes, parent and matching pair are unchecked.

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*,\ell,\sigma,\eta$ | Squared radius, squared axial coordinate, $s-u$, $u/s$, dilation length, $s/\ell^2$, $\sigma/(1+\sigma)$ |
| $b,L,p,q,j,k$ | Shift, tail and successive derivatives in $s$ |
| $P,T,U,A,\mathcal F$ | $p^2,bq,4bp+2sP,8T+6P,b^2 A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Scalar residual with affine offset $m+nu$, same plus literal square, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of Weyl, Euler, box and literal square; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $Y,W,\mathcal E$ | Normalized transition, squared-radius width, absolute three-sample supremum |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,d_B,\alpha$ | Real scalar, Dirac, Maxwell counts, dimensionless box weight, finite matter-action square coefficient |
| $\phi,\xi_*,\mathcal V,N_b,Z_b$ | Classical scalar, coupling, potential, integer wall power, $\lvert b\rvert^{7/4}$ |
| $d,\mathcal R_i,D_y$ | Largest Planck or absolute coefficient square-root length, global frame component suprema of $\nabla^i\mathrm{Riem}$, unit-wall $(\nabla_2\mathrm{Riem})_{0212}$ on the transverse axis |
| $R_0,Q,B_0,a_C,b_H,m_0$ | $\ell^2 R,\ell^4(C^2-E_4/3),\ell^4 B,c/\ell^2,h/\ell^2,\ell^2m$ |
| $E,\lambda,l,\Pi,\mathbf y$ | Conserved Killing energy, affine parameter, left null tangent, axial frame momentum, transverse position |
| $F_*,H_*,A_*,X_*,\beta$ | Reciprocal left gap, increment from center, integrated dimensionless derivative, axial cutoff in wall lengths, power exponent |
| $a_m,\vartheta,\varphi$ | Mode amplitude, evaluation phase, reference phase |

## 2. What the exclusion actually uses

**R15a, S05b/.2, S05b.2 — supported, §§1–3.** From [1], $x=X_{\rm lab}-vt$ gives $b=v(f_{\rm lab}-1)$, not $vf_{\rm lab}$. The jet theorem permits a fourth derivative not continuous or decaying; the application assumes more. In a chart translating at the **constant** shift at the evaluation point, the metric there is Minkowski. First derivatives come only from $g_{01}$; the second derivatives of $g_{00}$ contribute twice a gradient product. Differentiating before rotation, for transverse indices $i,j_\perp$ I get

$$
R_{0101}=-bb_{xx}-b_x^2+\tfrac14(b_y^2+b_z^2),\quad R_{010i}=-bb_{xi}/2-b_xb_i,\quad R_{0i0j_\perp}=-3b_i b_{j_\perp}/4,\quad R_{1i1j_\perp}=-b_i b_{j_\perp}/4.
$$

Also $R_{0k'1i}=b_{k'i}/2$ for any spatial $k'$, so $R_{0313}=p$ at $z=0$. With odd-time squares negative, $R=U+uA$, and the quadratic coefficients of $I,J$ are $32T^2+32TP+12P^2$, $24T^2+32TP+12P^2$. Indeed $E_4=16P+32pqw$; $[u^2]C^2=16T^2/3$ despite possible negative $C^2$. Unit volume density and stationarity give $B=\Delta R-\partial_x(b^2\partial_xR)$ with quadratic coefficient $-4\mathcal F'$. Section 8 uses two routes to test these signs and the box.

Thus $2\delta_sD=s^2(16cT^2/3-4h\mathcal F')$. If $A\ge0$ then $(bp)'=A/8+P/4\ge P/4$; zero limits at both ends force $p=0$, impossible. Hence $T<0$ somewhere. If the signed test failed everywhere then $(ch\mathcal F)'\ge4c^2T^2/3$, impossible by the same endpoint argument. No integration of $k$ is required. The radius depends on coefficients: at unit rational radius $(2c-27h)/48$ is negative at $h=1,c=\pm1$ and zero for $h=2c/27$ despite $A<0$. Plateaus defeat strictness everywhere. With $c=e=h=0$ affine cancellation is possible; with a freely adjustable quadratic offset even the projection can be canceled. Neither is a stress construction.

**S05c/.4, S05c.1, R15v4C2 — analytical, §4.2.** Literal trace-square addition changes $K$ by $r_\gamma A^2$. Removing 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. This gives a negative witness through $-1/12$ from below and a positive one from $-4/75$ upward, including equality; for nonnegative ratio use (1). At zero box a positive interior maximum of $|b|^{3/4}|p|$ gives $A=0,K=3P^2$. In the gap the final nonzero component avoids differentiating the weight at a zero. The logarithmic derivative $\mu p/b$ cancels the $A'$ terms in (6); the remaining mixed term is $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$ in v10 notation. Both flux limits vanish. For negative $\tau$ the $1/8$ power gives positive diagonals; for positive $\tau$ eliminate the first. At double zero a weak sign pins the flux and the matrix integrating factor has invertible finite limit, forcing $(T,P)=0$ without dividing by $p$. At $\mu=5/4$ the shifted square leaves $3P^2$, sufficient only. The shrinking quartic preserves the unique simple zero by third-jet control and shifts the base there by $-768(3/11)^3$; the tail numerator divided by $s^2$ is negative from 2 onward. Only the compact remainder requires a strictly positive minimum of $A^2$. This defeats universal positivity, not noncancellation.

**S05c.2, R15P1.1, v4C3/P6, v4C4/P7 — §4.3.** The absolute weights sum to four and $8z_*^2-8z_*+1$ alternates, proving the free-affine optimum $|\delta_sD_\gamma|/4$ even over all angles. Flat joins remove boundary terms, $K$ scales by $L^4/W^4$ and the reciprocal squared weight integrates to $1/(s_1s_2)$. The signed-integral endpoints $64/75,16/3$ interpolate with slope 84; the negative branch retains $4r_\gamma$. The nonnegative-ratio floor is $64|c|/(3\ell^4)$ for the compact $-2$ wall. Without the terminal hit the displacement is at most half the hit threshold; the lower bound at the hit is three times that threshold and the quadratic allowance costs one of these three after two integrations. At zero box integrate the derivative of $|Y|^{7/4}$ to its peak instead. These are not measured maxima. Keep the supremum: a discontinuous offset subtracting the largest base sample and adding a large rising function reset at its endpoint can prevent attainment. Decline general equality from a fourth zonal moment: an odd cosine has zero such moment but remaining mean square $1/3$ after optimal even subtraction.

## 3. Physical law, normalization and realization

**R2, R15P1, v4P4, S05.3/.8, S10b/.6 — conditional pass, §5.1.** Light speed one, signature $-+++$ and $G_N>0$. Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. In the smooth, admissible-state, free massless gravitational-anomaly setting [2–4,24], excluding extra gauge backgrounds,

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}\left((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B\right).
$$

The factor is from $\kappa\hbar/(4\pi)^2$. The least ordinary nonempty content is one real scalar at conformal coupling $1/6$, $c/\ell_P^2=1/(240\pi)\simeq0.00132629$, $e=-c/3$. No positive mathematical threshold on $|c|$ or speed. The scalar benchmark ratio $e/c$ does **not** hold for arbitrary mixtures. In [24]'s two prescriptions $180d_B=N_s+6N_D-18N_v$ or $N_s+6N_D+12N_v$; the latter gives [2]'s $2c/3$. In [3] use $\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored. These are not three additional independent box terms.

For compactly supported $\delta g_{ab}=2\psi g_{ab}$ the homogeneous variations in $\sqrt{-g}R^2$ cancel, leaving $-12\sqrt{-g}R\Box\psi$. With **minus twice inverse-metric variation** of the matter action, $\Delta h=-12\kappa\alpha$. For one scalar $\alpha=\hbar/[2160(4\pi)^2]$ subtracts $\ell_P^2/(360\pi)$; net zero additionally presumes no other box term. A compensated redistribution between sides preserves the law. Optimization over different net $h$ instead compares **different equations**. Neither operation inserts $\gamma R^2$ in the trace. Traceless state-dependent terms cannot fix a failing exact trace, but the trace gives neither the state nor an upper bound on its null stress. No claim about nonconformal fields, unknown higher operators, order reduction or approximate solutions follows.

**R15v7E1, v8E2/E5, P05h–h.10 — restricted source test supported.** The improvement term from [17] traces to $\xi_*[3\Box\phi^2-R\phi^2]$. The gradient square $4(s-b^2u)\phi'^2$ and angular box contribution $-4u(b^2\phi')'$ imply affinity off shell, also for sums. Off-shell tensors need not even be conserved. At minimal coupling the central condition sets $b^2\phi'=0$ and equatorial uniqueness propagates a critical constant from the tail across zero plateaus. For positive coupling the last shift zero has $Z_b=Z_b'=0$. A nonzero field gives regular uniqueness there; at a simple field zero the weighted source is bounded by distance to power $1/\xi_*-1$ times the running maximum of $Z_b$. Integration bounds $|Z_b'|$ by a constant times that maximum, impossible locally. A quadratic zero forces decreasing flux from zero. If all three field jets vanish, $\mathcal V'(0)=0$; the central equatorial factor comparable to $s^{3/2}$ gives the analogous short-interval uniqueness for the field. For positive coupling **off shell** $1-\kappa\xi_*\phi^2$ reaches zero at $|\phi|=1/\sqrt{\kappa\xi_*}$ and is unbounded below; for negative coupling its minimum is one. In all the stated on-shell cases it equals one.

For $b=L\eta^{N_b}$, one $C^2$ field in squared radius and one $C^2$ potential, the leading angular term forces zero central field at negative coupling. A nonzero solution must have nonzero central slope. The logarithmic derivative $N_b/[\sigma(1+\sigma)]$ in (8) then requires $\xi_*=-4/(7N_b-4)$. As a check, divide the field by $\eta$ and call the quotient $f_*$, differentiating next in $\eta$:

$$
(\eta^{2N_b+2}(1-\eta)^2 f_*')'=-\frac{2N_b+8}{7N_b-4}\eta^{2N_b+1}(1-\eta)f_*.
$$

The flux starts at zero; choosing positive initial sign, failure to cross would give a negative upper bound on the flux eventually, contradicting positivity by the divergent reciprocal weight. The first return is simple. At the center the equator requires $\ell^2\mathcal V''(0)=20(f_*'(0)/f_*(0)-1)=-20N_b(7N_b+4)/[(N_b+1)(7N_b-4)]$. At return differentiating the equator is legitimate by regular angular uniqueness and smooth coefficients; $4b^2(d\log|b|/d\sigma)-4b(db/d\sigma)=0$. The remaining value is $N_b[16N_b-4-(4-16\xi_*)\sigma]/[\sigma(1+\sigma)^2]-\xi_*\ell^2U$. Already omitting the positive final term it exceeds $-76/3$ at power one; for larger powers negativity requires $\sigma>N_b$ and the lower bound $-52N_b/[5(1+N_b)^2]$ exceeds the center value. This removes the old amplitude restriction, not the shape restriction. No need to import the two duplicate v9 node certificates or stronger log-only general endpoint conjectures. No coupled, nonradial or quantum-field classification.

**R5, S10d.** For each nontrivial full wall there is a nonzero axial slope with opposite null totals $\pm4p/\kappa$. WEC and SEC imply NEC by timelike limits, DEC implies WEC. Failures are somewhere; rows are individual tests when defined, not simultaneous solutions.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Geometric total $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ from trace alone | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace extra tensor | unknown | unknown | unknown | unknown |
| Minimal classical scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar, otherwise unspecified | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on shell for rational powers, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square; constant potentials of either sign distinguish the other tests. $G-\kappa T^Q$ is a geometrized **residual tensor** at zero cosmological constant, not realized matter even if conserved. Residual NEC on the complete rational left line requires $\kappa T^Q_{ll}\le-4E^2/\ell^2$ everywhere, hence a negatively divergent quantum integral. This conditional inequality is neither a norm comparison nor evidence such a state exists. The general question in 002 remains open.

## 4. Size of the mismatch and cost of a fit

**R15v9P1 — addressed.** The abstract names the profile and sphere and distinguishes fourth-jet existence from decay. **R15v8P1, v9M1 / P05g.10,.14 — addressed.** In equator, midpoint, axis order at $\eta=1/2$, I obtain

$$
(R_0,Q,B_0)=(5/8,-7/12,-5/2),\quad(5/16,-23/48,27/32),\quad(0,-1/3,29/8).
$$

The free-affine optimum is $|2a_C-27b_H|/(192\ell^2)$; the constant-only endpoint floor is $|5-2a_C-49b_H|/(16\ell^2)$. Equality with the affine optimum after fitting a constant requires equal endpoints by saturation of the projection triangle inequality, including the all-zero case. Conversely equal endpoints admit exact centering against the midpoint. At $h=0,\ell^2=2c/5$ this works but $d^2\mathcal R_0\ge5/2$. Nonattainment is now correctly tied to the much larger benchmark. At $h=0$ there the free-affine optimum is $1.38155\times10^{-29}\ell_P^{-2}$. The projection magnitude peaks at $\sigma=1$ by $(1+\sigma)^2\ge4\sigma$, not necessarily $|D|$. At $h=2c/3$ the signed difference at one is $-4.42097\times10^{-28}\ell_P^{-2}$ but at two is $5632c/(19683\ell^4)>0$.

**R15v9P2 / P05g.13 — addressed.** The weights $(-89,196,-107)$ annihilate the constant and box and give $(45/8,-19/3,0)$ on these channels. Dividing by 392 gives the lower bound in §5.2. At $b_H=(5-2a_C)/49$ the equal endpoints allow an alternating centered quadratic confined to its three-sample range, so this is sharp for the continuous sphere too. At the benchmark $b_H\simeq0.10204$; the optimizer fails even the amplitude test at 1%. This is neither a universal source freedom nor a global fit.

**R15v9E1 / P05g.11–12a — log-only global optimization independently supported, not a v10 theorem.** For $n=\gamma=0,e=-c/3$ and one global offset minimize the half-range of $R_0+a_C Q+b_H B_0$, then subtract the midrange. The tail limit is included by continuity. At zero corrections the axial stationary values occur at $\eta=(7\mp\sqrt{17})/16$, with the equator inside their range; the half-range is $153\sqrt{17}/1024=0.61604996164\ldots$, $m_0=-321/1024$. The three rows for $3Q$ in §8 converted to degree-eight Bernstein coefficients by $\sum_{i\le j}q_i\binom ji/\binom8i$ have extrema $-16,64/35$ across all entries. Thus the zero-box perturbation costs at most $16a_C/3$ for $a_C\ge0$.

I regenerated the nine angular controls, not a grid fit. For $0\le a_C\le10^{-12}$ and $0.014916197016\le b_H\le0.014916197018$, every control decreases through .05. The only other possible maximum is equatorial in [.26,.32] and the minimum is axial in [.68,.74]. Signed second derivatives are below $-4$, so trial value plus squared slope over eight bounds each peak. The equatorial peak minus center is positive at the lower box endpoint and negative at the upper. Its box slope is negative versus 48 at center; the axial minimum has positive box slope less than 48 (on [.68,.74] the coefficients of $48-B_0$ are positive by the same interval transform, or use the bound below). Hence exactly one tie. Freeze all three contacts at that tie: increasing box increases center minus axis; decreasing it increases equator minus axis. This proves unique global optimality even outside the bracket, half-range in $(.4976311648,.4976311655)$. For a direct upper check on the axial box slope, the unit axial scalar has $R_0=12s(1-s)/(1+s)^4$; at the axis $B_0=(1-b^2)(2R_0'+4sR_0'')+4(R_0'-A)-8bpsR_0'$ in unit lengths. Alternatively the printed axial $B_0$ row has degree-eight controls $48,-82,\ldots$; the local interval is what matters. This optimizer already costs $>0.0149$ in amplitude. It is not the one-sphere optimizer.

**R3 analogue, R15v9E3 / P05g.15–17 — amplitude and rate checks pass; relaxed optima log-only.** The tests are $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ with $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$. In unit lengths $pI_{\rm sp}+2q\mathbf x\mathbf x^T$ has eigenvalues $p,(1-3s)/(1+s)^3$ of magnitude at most one, attained at the center. The longitudinal electric component interpolates between two endpoints of magnitude at most $6\eta(1-\eta)^2\le8/9$. The mixed electric entries cost at most $2\eta(1-\eta)^2$ and the transverse products at most $3sp^2<1$. Thus $\ell^2\mathcal R_0=1$ exactly. The caps $(1,2,10,72,696)$ give ordinary $(26,252,3036)$; four then five connection slots including differentiation of the frame multiplier give frame derivative caps $1084,59124$. For the two ordinary box benchmarks $d=\ell_P$. This is global frame control at a microscopic length, not a logarithmic derivative bound through zeros or a boosted bound.

In direction 2 the connection exchanges 0 and 1 with coefficient $yp$ on the transverse axis. The two lower-slot corrections add $4y^3p^3$, not its negative. I find

$$
D_y=\frac{4y(-3-2y^2+3y^4+3y^6)}{(1+y^2)^6},\qquad D_{1/3}=-563517/250000.
$$

At the benchmark length the amplitude-only interval ends at $b_H=.01$; the necessary first-rate interval from $1/3$ ends at $(2500/563517)^2$. Section 8 gives half-ranges in $(.514022769315,.514022769317)$ and $(.615835809310,.615835809314)$ respectively at those upper endpoints. Signed contact intervals are equator [.27,.32] and axis [.68,.73], then axis [.16,.20] and axis [.68,.71]. Both positive contacts have negative box slope, both negative contacts positive box slope before negation. Thus every smaller box worsens the frozen gap. These are optima of relaxations, **not** simultaneous optima.

**R15v9E4 / P05g.18–19 — weaker v10 transfer passes; stronger log bounds reproduced.** The sign of $dD_y/dy$ is that of $-3+27y^2+33y^4-15y^8$, strictly increasing as a polynomial in $y^2$ up to one. For $y^2\ge1$ the two original terms are bounded together by $13/16$. The negative minimum near $y=.31488$ gives the absolute peak for this component on this meridian only. The rational **sample** $63/200$ gives $D_y<-2.2613$, so the 1% first-rate test alone requires $|b_H|\le(100D_y)^{-2}<0.000019556048$. At the v10 axial pair the differences in §8 give $(1.232098875-2.108\times10^{-12}-21.761\times2\times10^{-5})/2>0.61583$. At the log pair $.17981635,.69521360$ the half-gap exceeds $.61583717813$ using the exact sample cap. Neither pair is asserted extremal. No inference that the cap endpoint passes the second rate test.

**R15v10P1 — optional physical sharpening, not a defect.** If the prescribed error must itself tend to zero on the rational tail, then every finite fixed $h$ leaves $D\to m$ since all three curvature channels tend to zero. Thus a *global constant* must be zero, including any cosmological–potential cancellation. The second column of `floor` in §8 shows that even the single axial event $\eta=.17981635$ then costs **more than $0.92913354/\ell^2$** under the same necessary rate cap and $a_C$ interval. The box channel there is negative, so the upper cap is the favorable sign. This is a stronger lower bound under an additional boundary requirement, not a replacement for v10's unrestricted constant fit. It stresses why freely centering the error is a generous relaxation. It does not apply to arbitrary tails in §1.

### Other profiles under simultaneous tests

- Compact smooth and polynomial $-2$ transitions have unit midpoint slopes $-4,-315/64$, $q=0$. Smooth axial $R_0=208$, equatorial $\ell^2G_{00}=-24$, both curvature floors at least 104. Zero box and square give zero midpoint difference; at $5/4$ the two scaled differences are about $23.9053,11.0093$ **samples**. The switch-circle reciprocal has real part at least $2/(3\xi_{\rm tr})$ for positive transition coordinate $\xi_{\rm tr}$; the quotient induction starts at $3\exp(2)<32$. Fourth chain coefficient sum $172<256$. Thus the $6,118,3010$ caps times $8192^{2+i}$ give all tests below $10^{-5}$ at $10^{18}d$. Subunit rescalings need their own nonzero slope floor; the polynomial is only $C^4$.
- For fixed rational powers the unit floor is $|L|N_b/2^{N_b+1}$ at one. Bounded spatial jets through four and positive floors also hold for fixed small bumps, tangency and the cut chirp (central $1,5,1$), power and log gaps (central $\beta,2$), exponential gap ($2/\exp(1)$ at one). Each allows simultaneous control by fixed-shape dilation, not uniformly over shape parameters or boosts. Dilation does not remove finite contact for $|L|>1$.
- Neither the sine nor the uncut chirp permits this: the axial spatial derivative of $R$ has leading terms $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ respectively in unit lengths. The latter has unbounded fourth jet despite decay through third order. No finite-order cap computes an effective-theory remainder.

## 5. Domain, causal tests and extensions

**R4/R6 analogues, R15v8M1 — addressed.** Temporal $t$ and bounded shift give bounded causal coordinate speed and spatial limits at finite time ends, hence Cauchy slices on the full chart. Under the wider contact hypotheses $b=s$ allows $x=\tan t$ missing later slices; $b=0$ gives zero integral. Neither is a §1 wall. A time cut can truncate the central timelike geodesic and extends naturally. On a flat plateau $G=0$ passes all four non-strict tests, and the trace with no extras holds locally but fails through the full transition. Two distinct angular samples fit arbitrary affine data. No hemisphere or proper-map premise.

**R15v7E1, v8E3 / P05b.12–14 — analytical iff supported.** Under strict subunit shift (9) bounds $\dot x,x$ on finite affine intervals and $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. Outside the core subtract $x\mathbf y\cdot\dot{\mathbf y}/|\mathbf y|^2$ from $\Pi$: the force $-2p\dot t\Pi(x,\mathbf y)$ cancels. Remaining terms grow at most linearly in $1+|\Pi|$; the correction grows only as its square root. Compact spatial closure inside the core gives a uniform gap and bounds velocities, accelerations and cutoff terms. Absorb half the momentum, apply Grönwall both ways and continue in compact phase space. This includes spacelike and zero-energy data. Completeness contradicts a short exiting geodesic in a proper connected same-dimensional $C^2$ extension; the stronger continuous inextendibility follows from [22] with global hyperbolicity and time orientation, not merely from a complete chart curve.

Reflect first contact to $b(a_c^2)=1$. The axis is totally geodesic by rotation symmetry. Left null $\dot x=-E,\dot t=E/(1-b)$ reaches the limiting radius in affine length $a_c/E$ but infinite time by a Lipschitz upper bound on the gap. A unit center launch with $E>1$ has $-E\le\dot x\le-\sqrt{E^2-1}$ and $(1-b)\dot t\to E$ at both ends. Both proper half-lengths are at most $a_c/\sqrt{E^2-1}$. The null contraction is $-4E^2p/(1-b)^2$ and the massive one $-2[bp+2s(T+P)]+4p\dot t\Pi$, with $\Pi/\dot t\to-1$. An unbounded reciprocal on a finite interval cannot have bounded derivative. This excludes regular $C^2$ continuation of these geodesics even at degenerate contact, not all extensions, a signed limit or incompleteness of every launch. The centered $E=1$ orbit is complete. Without centering constant unit shift is flat and complete. See also [25] for the dimension-sensitive extension issue.

**R15v8P2 — addressed.** Tangency $p=(1-s)(5-s)/(1+s)^4$ makes the contact Killing orbit affine complete; the approaching ray instead has $R_{ll}=-4E^2(1+s)^2(5-s)/(1-s)^3$. Inside the ball it is achronal by monotone calibration. In the full chart the axial legs at $b+1/2$ plus an arc at radius 2 of speed $1/20<9/125$ cost at most $8+40\pi$, so direct time divergence permits waiting at a subunit target. Finite-time extension across the sphere destroys achronality of the approaching ray. For compact $-2$ walls the entire midpoint plane enforces decreasing timelike crossing, making the axial null Killing orbit achronal; $e^{b_xt}dt$ is future integrable at the positive pole and affine curvature diverges. For the sine contact at $\pi$ the sign reverses, giving past incompleteness and the subunit arc at $5\pi/2$ permits timelike return.

**R15v7E3, v8E1 — direction matters.** For increasing subunit shifts the left calibration follows from $dx/dt>b(s)-1\ge b(x^2)-1$; small bumps retain the slope margin. Reflect decreasing compact examples. On the right the null time root has slope at most $1/2$ in squared transverse speed per axial distance. Integrating the gain by parts gives the nonnegative weight $f^2/(2x^2)-ff'/x$ on $b/(1+b)$ for the even ramp $f$; the center boundary vanishes. A fixed gain beats inverse-width cost, then shrink displacement. No monotone shift required. For the chirp the relative loss through one is at most $\pi^2/2^{7/2}<1$ and the shift exceeds $1/4$ thereafter despite negative slope at $1/\sqrt2$. The derivative bounds give $|[b/(1+b)]''|<575$. The cubic ramp costs $3/20$ versus gain $7/40$; the Taylor allowance .0096 and delay $32\times10^{-10}$ leave $1.22\times10^{-8}$ in unit time. The positive displaced-radius Jacobian is at most one; the inverse excess on [1,8] is at least $10^{-6}/(2r^2)$ at displaced radius $r$, with central loss at most $10^{-9}/3$ per side. This gives the stronger $2.11333\ldots\times10^{-8}$ margin. Cutting only the oscillatory addition from 257 to 258 leaves the segment unchanged. Dilation multiplies the margin by $\ell$. No optimality or chirp left-line verdict.

**R15v4P5, v5P1 — addressed.** For affine half-length $a_\lambda$ and $X_*=Ea_\lambda/\ell$, the left integral and mean are $-8EA_*(X_*)/\ell$ and $-4E^2A_*(X_*)/(\ell^2 X_*)$; affine stretch scales them inversely and inversely squared. Divide by $\kappa$ for total stress only. Integration by parts of $dH_*(v^2)/(2v)$ needs central subtraction; under monotonicity the tail integral over $[S,4S]$ dominates $H_*(S)/\sqrt S$, controlling the boundary. Conversely $H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*}A_*(v)dv$ proves the finite-mean implication; each term of the first identity contributes half the slope in reverse. Powers have integral threshold $1/2$ (logarithmic there), mean threshold one (constant negative there despite divergent integral). A fixed bump changes only a finite part. Log modulation has bounded derivative but ratios tending subsequentially to 1 and 3. The exponential example has $A_*\sim\exp(X_*^4)/(2X_*)$ by derivative comparison. The unbounded boost $EF_*$ is not controlled by the frame tests.

## 6. Primary comparisons

I opened the indicated primary passages. Numbers 1–23 follow v10; 24–25 are additional checks. Targeted public searches on warp invariants, trace anomalies and geodesic extensions do not establish priority.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): laboratory lapse, flat slices, traveling profile; translation as in §2.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, negative Euler, Dirac counts.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): box combined with Euler plus independent term, separate gauge contributions, $\hbar=1$ in counts.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(10), (12)–(15); [HTML (6), (17)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus **covariant** variation, hence printed $+12\alpha$.
5. **R15b — addressed with access limit.** [Rodal, GRG 55, 134, 18 November 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9), published Appendix A (A1)–(A5), [preprint](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). His $G,r_1,I$ are $-R,J-R^2/4,C^2$ without extra quarter. Keep $f_{{\rm lab},ti}=-vf_{{\rm lab},Xi}$; the last Hessian groups of (A5) give $-16(w^2+uw)q^2$. The illustrated tanh lacks exact plateaus. Zero-box projection is close algebra, arbitrary-box flux and error estimates additional. [Direct journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) also returned subscription preview; **journal body unchecked**.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15), plot discussion following (18): specific constant-speed invariants; no use here of their numerical plots or generalization of the cut.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach tensor, not the Einstein trace with an anomaly.
8. **R15v4P9, S05d/.5/.7.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14): relabel travel axis, $vf'_{\rm lab}/\sqrt s=2p$. Covariant $G_{01}=2p$ on axis, mixed $-2p$. The interval slope gives equatorial $-sp^2$ at that same squared radius, not axial density or necessarily the sign witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and observer discussion: Alcubierre NEC precedent versus broader localization and return assumptions.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: particular type-IV cut, not a plateau result.
11. **R15c — addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) assume circular blocks before diagonal (3.50)–(3.53). Here $\pm2ip$ with real transverse block excludes timelike eigenvectors at $p\ne0$; the two real block equations force $2p[(v^0)^2+(v^1)^2]=0$.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and next sentence require neighborhood validity; the first wedge coefficient in Appendix A order is $2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling and approximate wall energy, not this trace.
14. **R15d — addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional prescription. Singular coordinates in (21)–(22), freely falling test in (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following text: leading cancellation then dynamical white-horizon growth, not the four-dimensional stationary argument.
16. **R15e, R15M1/P2 — addressed for signs.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): the intermediate bilinears give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the final line. At $\epsilon_{\rm KF}=a_m/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both factors preserve opposite same-phase signs $a_m^2\mp a_m$ for $0<a_m<1$. Continuity gives neighborhoods; the scalar mode integral is $2\pi a_m^2/(1+a_m^2/2)$. No absolute stress normalization or curved state.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation, $(-\Box+m_{\rm field}^2+\xi_*R)\phi=0$. General potential changes the algebraic and field derivative terms, not improvement. No Einstein-static state imported.
18. **R15v7P1 — comparisons [18–21] supported.** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8, speed relation and equation below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ conserved, giving $E/(1-b)$ on the left. Timelike stationarity is stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (1)–(7) and following paragraph: regular comoving frame versus laboratory static restriction $|vf_{\rm lab}|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) §III (4)–(9): reflection-symmetric $2+1$, their velocity $-b$ and energy $-E$. Log time at finite affine simple approach already present; not the transverse argument or degenerate-contact test.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1, 3.2: bounded shift, lapse bounded above and away from zero, complete lower-controlled slices. Additional time-integrable lapse-gradient and extrinsic-curvature majorants suffice for future causal completeness; the latter fails here by stationarity, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) p. 1 definition and Theorem 1: at least $C^2$, time-oriented, globally hyperbolic **and** timelike complete; no application to a cut or first contact.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) pp. 1–2 shape after (2), “Horizons” (14) and following normalization: quartic gives $R_{\rm wall}/v^{1/4}$, lab speed and particular incoming massive trajectories, not all center launches.
24. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7) pp. 7–8 (2.3)–(2.11) and intervening scheme paragraph: real scalars, Dirac, alternative Maxwell weights. Use counts, not their Euclidean action sign or cosmological state.
25. [González-Díaz](https://arxiv.org/pdf/gr-qc/9907026v2) §II (2.4)–(2.6), (2.10), (2.14)–(2.15) and extension discussion: the static factor is $1-v_0^2(1-f)^2=1-b^2$. The Kruskal construction there concerns the **two-dimensional** (2.6). A longitudinal extension does not extend the ambient four-dimensional transverse curvature; in two dimensions the intrinsic null Ricci contraction vanishes identically. Do not infer a contradiction or full-spacetime extension from that calculation.

## 7. Formal boundary and remaining requests

**R1, S05a.6/.6, S10.4, S12b — public inputs checked, replay OPEN.** All nine files in the [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) were anonymously retrievable and matched both checkouts. All seven input digests match the checksum list and receipt map. This was inspection as data, no proof job.

- [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`, [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines identical. `Wall` uses two-sided `HasDerivAt` through zero, decay only through third order. `riemSq`, `ricSq`, `scalar`, `boxR` and `residual` match (2)–(4), including odd-time signs, cross term $8uA'$ and both box subtractions. `density` geometric, `restPossible` real block only, `mode` scalar only. Challenge 75–88 ends in specification `sorry`; Main 260–277 assembles same-phase neighborhoods and integral positivity, unit plateau existence, every changing interval's equator and block witness, separate scalar drop and sign after coefficient choices. No formal tensors, type classification, absolute mode normalization, literal-square extension, error fit, field equation or geodesic result.
- [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects solely `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa`: Mathlib resolved/requested/export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, `inputRev` tag `v4.35.0`. Inherited resolved prefixes plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
- [Report 3](radial-trace-obstruction.review3.md) records 11 December creation 23:38:52 → partial 144–145 → refuted strategy 146 → proved 147 at 23:42:16 UTC. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114 at 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, source bindings above, matched sidecar. Both public source histories begin at the [same backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) on 12 December 09:11:40 UTC, after v1, same hashes, not separate advance public commitment. Raw attempts, historical dependency cache and checker environment are internal-only, not replayable from this export. Preserve the [manifest warning](../proofs.md); require independent clean comparison on unchanged pins with actual package/checker revisions, warning analysis, output and exit. No fresh or paranoid verification claimed.

**S05a/.1, v4C1/P3 — derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches [public v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/alcubierre/verify_p05_invariants.py). Static inspection, no execution. Lines 169–479 differentiate the coordinate metric before meridian restriction, transform four slots and check the contractions, box, axis and projection. Lines 480–516 mix exact wedge with floating scale and phase probes; 520–628 check weighted algebra and a jet, not endpoints or uniqueness; 631–736 include exact polynomial integrals and floating chirp probes, not minimax or asymptotic proofs. Both Lean sources are needed. Assertions including the digest comparison can vanish while success messages survive. V10 §6 warns correctly; guard the executable and fix its all-exact, macroscopic, integral and asymptotic labels before relying on it for release, then rebind and recheck.

**R15M2, v4C5/P8, S10e/.8, S08e analogue — minor remaining issue R15v10P2.** The single key, frame caps, distinct phases and numbered references help. But line 41 assigns $\eta=\sigma/(1+\sigma)$ while §4.3 line 328 uses $\eta$ for the terminal-hit threshold. Rename the latter throughout that argument, e.g. $\eta_{\rm hit}$. **v5E1/C1, v7E2:** parenthesized caps, no nested cases, 65 display pairs with blank outer boundaries. **v6E1:** actual target rendering still unchecked, especially the long new fits.

**R7/S10a/.2:** decline FRW merger, different geometry and reduction. **R9/S10c/.3/.10:** separate conditional mathematical physics, not propulsion or an independently replayed pipeline. **S10.1/.7:** scale and domain limits in §§4–5 above. **S10.9, S11a/a.1, b/b.1/b.2:** historical cosmology, Jordan-frame and order-reduction results are not premises; apart from [24]'s coefficients unchecked here, no sibling clearance. **S12a/S10.5:** this supplies physics only. Require an independent same-digest correctness report with its own executed calculation. **R8/S12c:** recover and authenticate the original six-draft assessment, not just 002. A **human QFT-on-curved-spacetime specialist is mandatory before submission** to assess admissible states, subtraction and split, normalization, omitted terms, regime and literature on the exact release bytes. Agent reports do not substitute.

## 8. Independent runnable calculations

I ran both original blocks separately in isolated JavaScript eval, Bun 1.5.0. Standalone command for each: `bun -` with the block on stdin. No imports, files, companion code or proof engine. **Not Lean.**

### Pointwise tensor test

Use the constant local translation of §2, not a moving chart differentiated as if constant. Code-local `d` is $\ell^2$, `C` the lowered connection. The small dyadic tensor samples are exact; Planck decimals are floating evaluations **after** projection. Columns $R_0,3\ell^4 C^2,\ell^4 E_4,\ell^2 G_{00},\ell^2G_{01}$: center, equator, midpoint, pole. Then $b_H$, difference and signed endpoint half-gap in Planck units for zero box, Duff's prescription and the equal-endpoint fit; last line the joint one-sphere optimum.

```js
{
const set=[0,1,2,3],h=[-1,1,1,1],sum=f=>set.reduce((s,k)=>s+f(k),0);
function point(x,y,d){
 const X=[0,x,y,0],s=x*x+y*y,u=d+s,b=s/u,p=d/u**2,q=-2*d/u**3;
 const a=i=>i?1:b,v=i=>i||1,db=i=>2*p*a(i)*X[v(i)];
 const ddb=(i,j)=>a(i)*a(j)*(2*p*(v(i)===v(j))+4*q*X[v(i)]*X[v(j)]);
 const g=(i,j,k)=>i+j===1?-db(k):0;
 const gg=(i,j,k,l)=>i+j===1?-ddb(k,l):i+j===0?2*db(k)*db(l):0;
 const C=(i,j,k)=>(g(i,j,k)+g(i,k,j)-g(j,k,i))/2;
 const R=(i,j,k,l)=>(gg(i,l,j,k)+gg(j,k,i,l)-gg(i,k,j,l)-gg(j,l,i,k))/2+sum(a=>h[a]*(C(a,i,l)*C(a,j,k)-C(a,i,k)*C(a,j,l)));
 const Ric=(i,j)=>sum(k=>h[k]*R(k,i,k,j)),r=sum(k=>h[k]*Ric(k,k));
 const I=sum(i=>sum(j=>sum(k=>sum(l=>h[i]*h[j]*h[k]*h[l]*R(i,j,k,l)**2))));
 const J=sum(i=>sum(j=>h[i]*h[j]*Ric(i,j)**2));
 return [d*r,d*d*(3*I-6*J+r*r),d*d*(I-4*J+r*r),d*(Ric(0,0)+r/2),d*Ric(0,1)];
}
for(const xyz of [[0,0,1],[0,1,1],[1,1,2],[1,0,1]])console.log(point(...xyz).join(' '));
const c=1/(240*Math.PI),r=c*1e-12;
for(const h of [0,2*r/3,(5-2*r)/49])console.log([h,1e-12*(2*r-27*h)/48,1e-12*(5-2*r-49*h)/16].map(x=>x.toExponential(8)).join(' '));
console.log((1e-12*(45/8-19*r/3)/392).toExponential(8));
}
```

Observed:

```text
0 0 16 0 2
0.625 -2.75 -1 -0.0625 0
0.3125 -1.4375 0 -0.03125 0.25
0 0 1 0 0.5
0.00000000e+0 5.52621330e-29 3.12500000e-13
8.84194128e-16 -4.42097064e-28 3.12500000e-13
1.02040816e-1 -5.73979592e-14 0.00000000e+0
1.43494898e-14
```

### Exact rational-wall controls and fits

Use the frame entries of §2 in unit lengths and $3Q=2(I-J)$. Code-local `t` is $\eta$, `z` is $z_*$, `D` the operator $\mathscr D=s\partial_s|_{z_*}=\eta(1-\eta)\partial_\eta$. With $\mathscr H=\mathscr D+(1-z_*)\partial_{z_*}$, $\partial_x=(2x/s)\mathscr H$. Thus the spatial Laplacian on the affine scalar, multiplied by $s$, gives $(4\mathscr D^2+2\mathscr D)R_0+(2-6z_*)\partial_{z_*}R_0$. Subtract $2(1-2z_*)b^2\mathscr H R_0+4z_*\mathscr H(b^2\mathscr H R_0)$, then divide by $s$. This does not import the box polynomial. Values at formal $z_*=-1,0,1$ recover the exact angular quadratic. The three rows are the Bernstein controls, **not** midpoint samples; columns $R_0,3Q,B_0$ in ascending powers.

`pos` clears the positive denominator under $\eta=(l+r v)/[100(1+v)]$ for $v\ge0$ and checks every coefficient strictly positive, including endpoints. It is a sufficient interval certificate, not sampling. `peak` bounds all nonexempt hundredth cells, checks signed derivative signs and second derivative, and brackets the extremum using the tangent estimate. Corner bounds extend by affinity and convexity of the squared slope. `rate` prints signed component times $10^{12}$ and necessary cap times $10^{15}$ truncated toward zero. Other numeric outputs after the rows are scaled by $10^{15}$. For each $a_C=0,10^{-12}$ the two `tie` rows at the two candidate box endpoints give lower/upper peak-minus-center, lower/upper negated axial minimum, floor of center. `range` gives lower/upper **full** ranges for the .01 and $1/3$-event caps. `delta` prints axial channel differences (truncated); `floor` at each $a_C$ endpoint gives lower integers for the half-gap and first value at zero offset using the tighter cap. This last calculation is a necessary bound, not an interval optimization.

```js
{
console.log(Bun.version);
const ok=b=>{if(!b)throw Error('inequality')}, neg=p=>p.map(a=>-a);
const add=(...ps)=>Array.from({length:Math.max(...ps.map(p=>p.length))},(_,i)=>ps.reduce((v,p)=>v+(p[i]??0n),0n));
const mul=(...ps)=>ps.reduce((p,q)=>add(...q.map((v,i)=>Array(i).fill(0n).concat(p.map(u=>u*v)))),[1n]);
const m=(c,...ps)=>mul([c],...ps),sq=p=>mul(p,p),der=p=>p.slice(1).map((v,i)=>v*BigInt(i+1));
const t=[0n,1n],g=[1n,-1n],p=sq(g),D=v=>mul(t,g,der(v));
function inv(z){
 const f=mul(t,p,[1n+2n*z,-6n*z]),d=m(1n-z,t,g,p),r=add(m(4n,f),m(2n,d));
 const off=m(16n*z*(1n-z),sq(t),sq(p),add(sq([1n,-2n]),[-1n]));
 const i=m(4n,add(sq(add(d,m(-2n,f))),m(10n,sq(d)),m(2n,off),m(-2n,sq(mul(p,[1n,-4n*(1n-z)]))),m(-2n,sq(p))));
 const j=add(m(8n,sq(f)),m(12n,sq(d)),m(2n,off),m(-8n,sq(mul(p,[1n,-2n*(1n-z)]))));
 return [r,m(2n,add(i,neg(j)))];
}
const a1=add(inv(1n)[0],neg(inv(0n)[0]));
function channels(z){
 const [r,q]=inv(z),dot=add(D(r),m(1n-z,a1)),v=mul(sq(t),dot),hv=add(D(v),m(1n-z,sq(t),add(D(a1),neg(a1))));
 const b=mul(g,add(m(4n,D(D(r))),m(2n,D(r)),m(2n-6n*z,a1),m(4n*z-2n,v),m(-4n*z,hv)));
 ok(b[0]===0n);return [r,q,b.slice(1)];
}
const r0=channels(0n),r1=channels(1n),rm=channels(-1n);
const rows=[r0,r0.map((p,i)=>add(p,add(r1[i],neg(rm[i])).map(x=>{ok(x%4n===0n);return x/4n}))),r1];
const T=10n**12n,W=10n**15n;
const at=(p,x,d=T)=>p.reduceRight(([a,b],v)=>[x*a+b*v,b*d],[0n,1n])[0];
const norm=p=>T**BigInt(p.length-1);
function pos(p,l,r){
 let q=[],h=[1n];
 for(let i=p.length-1;i>=0;i--){q=add(mul([l,r],q),m(p[i],h));h=mul(h,[100n,100n])}
 return q.every(v=>v>0n);
}
const rate=(u,v)=>{
 const a=4n*u*v**5n*(-3n*v**6n-2n*u*u*v**4n+3n*u**4n*v*v+3n*u**6n),b=(u*u+v*v)**6n;
 console.log('rate',String(a*T/b),String(b*b*W/(10000n*a*a)));return [b*b,10000n*a*a]
};
const c1=rate(1n,3n),c2=rate(63n,200n);
for(const row of rows){
 const [r,q,b]=row;ok(pos(add([17n],q),0n,100n)&&pos(add([17n],neg(q)),0n,100n));
 console.log(row.map(p=>p.join(' ')).join(' | '));
}
function fit(A,[H,K]){
 const den=3n*T*K,pp=rows.map(([r,q,b])=>add(m(den,r),m(A*K,q),m(3n*T*H,b)));
 function peak(id,sign,lo,hi,x,cut,skip=0n){
  const a=m(sign,pp[id]),b=der(a);
  ok(at(b,lo,100n)>0n&&at(b,hi,100n)<0n&&pos(add(neg(der(b)),[-4n*den]),lo,hi));
  for(let i=0;i<3;i++){
   const q=add(m(-sign*T,pp[i]),[cut*den]);
   for(let j=skip;j<100n;j++)if(i!==id||j<lo||j>=hi)ok(pos(q,j,j+1n));
  }
  ok(pos(m(-sign,rows[id][2]),lo,hi));
  const base=at(a,x),unit=norm(a)*den,du=norm(b)*den,slope=at(b,x);
  ok(base*T>unit*cut);const lower=base*W/unit,upper=lower+2n+slope*slope*W/(8n*du*du);
  return [lower,upper];
 }
 if(K===T){
  for(const q of pp)ok(pos(neg(der(q)),0n,5n));
  const hi=peak(0,1n,26n,32n,288789000000n,715000000000n,5n),lo=peak(2,-1n,68n,74n,709334000000n,273000000000n);
  const center=pp[0][0]*W/den; console.log('tie', [hi[0]-center-1n,hi[1]-center,lo[0],lo[1],center].join(' '));
 }else{
  const hi=K===100n?peak(0,1n,27n,32n,298536807816n,739684000000n):peak(2,1n,16n,20n,179816350000n,921221000000n);
  const lo=K===100n?peak(2,-1n,68n,73n,704820558989n,281879000000n):peak(2,-1n,68n,71n,695213600000n,300915000000n);
  console.log('range',[hi[0]+lo[0],hi[1]+lo[1]].join(' '));
 }
}
for(const A of [0n,1n])for(const h of [[14916197016n,T],[14916197018n,T],[1n,100n],c1])fit(A,h);
for(const [x,y] of [[180000000000n,695000000000n],[179816350000n,695213600000n]]){
 const [H,K]=c2,den=3n*T*K;
 console.log('delta',r1.map((p,i)=>(at(p,x)-at(p,y))*W/norm(p)/(i===1?3n:1n)).join(' '));
 for(const A of [0n,1n]){
  const [r,q,b]=r1,l=add(m(den,r),m(A*K,q),m(3n*T*H,b));
  ok(at(b,x)<0n&&at(b,y)>0n);
  console.log('floor',[(at(l,x)-at(l,y))*W/(2n*den*norm(l)),at(l,x)*W/(den*norm(l))].join(' '));
 }
}
}
```

Observed:

```text
1.5.0
rate -2254068000000 19681852503
rate -2261306649992 19556047353
0 6 -14 10 -2 | -16 128 -496 928 -688 -192 624 -352 64 | 48 -480 1592 -2448 1856 -608 24 16 0
0 9 -31 35 -13 | -16 96 -224 -80 1488 -3136 3072 -1488 288 | 48 -760 3496 -6856 5600 -120 -2504 1208 -112
0 12 -48 60 -24 | -16 64 48 -1088 3728 -6336 5904 -2880 576 | 48 -1040 5400 -10944 6368 9840 -18792 11808 -2688
tie 40108 40214 279284873649608 279284873649622 715977456768000
tie -66096 -65990 279284873646685 279284873646699 715977456864000
range 1028045538632204 1028045538632208
range 1231671618624233 1231671618624898
tie 44471 44577 279284873649616 279284873649630 715977456762666
tie -61734 -61628 279284873646693 279284873646707 715977456858666
range 1028045538631264 1028045538631268
range 1231671618622123 1231671618622788
delta 1232098875000000 -2107674033805741 -21760363884117906
floor 615836664146727 929132858859186
floor 615836664145674 929132858857063
delta 1232099918197128 -2109963683136223 -21761141275313881
floor 615837178143942 929133543115912
floor 615837178142887 929133543113787
```
