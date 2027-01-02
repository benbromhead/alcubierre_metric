<!-- review: physics 726fe04e0849d63bd7c753f5499547668f9a507e44e7c80ba5455615405b9b96 -->
# P05 / R15 · v11 · independent physical-relevance review

## Abstract

**Support the conditional exclusion; HOLD external submission.** Agent review, not peer review. In four dimensions, for a smooth constant-speed, comoving time-independent, unit-lapse, flat-slice wall with the stipulated one-axis radial shift and endpoints, no state satisfying the prescribed exact conformal trace with nonzero net Weyl coefficient and affine additional trace can solve the equation everywhere. This says nothing comparable about general sources or errors in an effective equation. For one real conformal scalar, net box zero, $b=\sigma/(1+\sigma)$ and $\ell=10^6\ell_P$, I recover the $\sigma=1$ difference $5.52621\times10^{-29}\ell_P^{-2}$ and constant-source endpoint floor $3.125\times10^{-13}\ell_P^{-2}$. The free box/constant optimum $1.43495\times10^{-14}\ell_P^{-2}$ there violates the one-percent amplitude limit. Under joint one-percent limits a single global constant costs more than $0.61583/\ell^2$, or $0.92913354/\ell^2$ with vanishing tail error. I independently obtain stronger bounds below, including a test not restricted to the scalar species ratio. None is a quantum state, a residual matter realization or a Lean result. Clean replay, artifact, provenance and human-review gates remain open.

## 1. Evidence and notation

I measured **88,530 bytes**, 819 lines, SHA-256 `726fe04e0849d63bd7c753f5499547668f9a507e44e7c80ba5455615405b9b96` for the [candidate](radial-trace-obstruction.md). Original project `/home/ben/git/exotic_matter` contains v10, `890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f`. Its [16](radial-trace-obstruction.review16.md) `0a6e0a231d0cadb68d3f74723253e2d0892cae7f25e07a6f26c954636e6b48ca` and [17](radial-trace-obstruction.review17.md) `6395214ac725902d16bcf44510e1ff3e0efa2fadc21ea409318ca0bcef19a2b4` held submission. I used earlier adverse findings, including the [first report](radial-trace-obstruction.review.md), [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, and 1 January [09 UTC](../../logs/20270101T090003Z.md) `886583138e14`, [10 UTC](../../logs/20270101T100003Z.md) `16fbb71e04f8`, [11 UTC](../../logs/20270101T110003Z.md) `b84e70d324a9`. Short hashes are SHA-256 prefixes except commit IDs. R15 letters follow 003; S05 letters follow 002. No other new report used.

**R15v8E4, v9E2, v10E2 — verified through v10 only.** I retrieved the [public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed the ten raw revisions, last three parents and all 17 reports at [v10](https://github.com/benbromhead/alcubierre_metric/tree/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers). V10 and all reports match the originals byte for byte. UTC order (December 2026 then January 2027):

| v | Day/time · commit | Digest | Reports |
|---|---|---|---|
| 1 | 12 05:42:53 · 09bb91e9 | 8156af88ce9a | 1–3, minor then holds |
| 2 | 12 19:14:16 · fdf8f323 | a7debb750657 | no pair inferred |
| 3 | 12 21:11:06 · 916d338a | 176cf8248485 | companion; no pair inferred |
| 4 | 28 09:23:30 · a7c6805a | 8ef1579d79e3 | 4–5 |
| 5 | 29 00:18:35 · b9f894f9 | 25c607d4403c | 6–7 |
| 6 | 29 19:19:31 · b3d5cd40 | 4f92fd7a2468 | 8–9 |
| 7 | 30 11:21:38 · a9265d9a | 076731c38459 | 10–11 |
| 8 | 31 02:23:09 · c4791a83 | 178eda6beb7c | 12–13; parent d0988fe5 still v7 |
| 9 | 31 17:46:12 · 257141fc | ab351795deb1 | 14–15; parent bb2b9a66 still v8 |
| 10 | 01 09:19:25 · 30e801a9 | 890e812636c6 | 16–17; parent dc8537a9 still v9 |

Check the immutable v11 bytes, parent and matching pair after publication. No earlier verdict transfers.

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*,\ell,\sigma,\eta$ | Squared radius, squared longitudinal distance, $s-u$, $u/s$, dilation length, $s/\ell^2$, $\sigma/(1+\sigma)$ |
| $b,L,p,q,j,k$ | Shift, limit and four successive derivatives in $s$ |
| $P,T,A,\mathcal F$ | $p^2,bq,8T+6P,b^2 A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s,m,n$ | Trace residual, same plus literal square, endpoint sum minus twice midpoint, offset and slope in $u$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of Weyl, Euler, box and literal square; $\gamma/c,h/c,2\delta_s D_\gamma/(cs^2)$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,d_B,\alpha$ | Real scalar, Dirac, Maxwell counts, dimensionless box weight, finite matter-action square coefficient |
| $\phi,\mathcal V,\xi_*,N_b$ | Additional radial classical field, potential, coupling, integer wall exponent |
| $d,\mathcal R_i,M,b_0$ | Largest Planck or absolute coefficient square-root length, global frame component suprema of $\nabla^i\mathrm{Riem}$, $\ell^3\mathcal R_1$ for the rational profile, $(100M)^{-2}$ |
| $R_0,Q,B_0,a_C,b_H,m_0$ | $\ell^2R,\ell^4(C^2-E_4/3),\ell^4B,c/\ell^2,h/\ell^2,\ell^2 m$ |
| $E,\Pi,l,\lambda,F_*,\beta$ | Killing energy, longitudinal frame momentum, left null tangent, affine parameter, reciprocal left gap, power exponent |
| $a_m,\vartheta,\varphi$ | Mode amplitude, evaluation phase and reference phase |

## 2. Trace and physical interpretation

**R15a, S05b/.2, S05b.2 — supported.** Translate [1] by $x=X-vt$: $b=v(f-1)$, not $vf$. Retaining the bracket $[e_0,e_i]=-b_i e_1$ in the frame calculation gives $R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4$ and $R_{0i1a}=b_{ia}/2$ for transverse $a$ and spatial $i$. In particular $R_{0313}=p$ at $z=0$, not zero. The two-form contraction weights off-diagonal squares by eight with the odd-time ones negative. I obtain $R=4bp+2sP+uA$, $E_4=16P+32pqw$ and quadratic coefficients of $I,J$ equal to $32T^2+32TP+12P^2$, $24T^2+32TP+12P^2$. Hence $[u^2]C^2=16T^2/3$, not positivity of the invariant. Unit volume density and stationarity give $B=\Delta R-\partial_x(b^2\partial_x R)$, so $[u^2]B=-4\mathcal F'$. Section 8 instead computes the rational box by tracing the twice covariantly differentiated curvature.

The quadratic in $z_*=\cos^2\theta$ has coefficient $2\delta_sD=s^2(16cT^2/3-4h\mathcal F')$. If $A\ge0$ throughout, $(bp)'=A/8+P/4$ and the endpoint values force $p=0$, impossible. Thus $T<0$ somewhere. Failure of the signed test would pin $ch\mathcal F$ similarly despite derivative at least $4c^2T^2/3$. The proof does not integrate the fourth derivative. At unit rational radius $\delta_1D=(2c-27h)/48$, negative for both $c=\pm1$ at $h=1$, zero at $h=2c/27$ despite $A<0$. The witness follows the coefficient choices. A plateau defeats strictness on every sphere; $c=e=h=0$ permits affine cancellation and free quadratic extras defeat the projection. None constructs matter.

**S05c/.4, S05c.1, v4C2 — §4.2 supported analytically.** A literal trace square adds $r_\gamma A^2$ to $K$. Same sign preserves (1); subtracting 32 or 40 times $(bp^3)'$ from $A^2$ gives $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Thus the negative witness through $-1/12$ from below and positive witness from $-4/75$ upward include equality. Zero box permits the positive interior maximum of $|b|^{3/4}|p|$ where $A=0$. In the gap use the last nonzero component: logarithmic derivative $\mu p/b$ cancels the $A'$ terms in (6) without differentiating at zeros. At negative $\tau$ the $1/8$ power makes both diagonals positive; at positive $\tau$ eliminate the first. At double cancellation a weak sign pins the flux, and the constant-matrix integrating factor has finite invertible limit, forcing $P=0$. No division by $p$. The $5/4$ shifted square suffices, not necessarily sharply. The shrinking quartic changes the fourth jet by $-24$ at the unique zero, preserving uniqueness via third-jet control. The resulting base shift $-768(3/11)^3$ makes the base negative there. The tail numerator divided by $s^2$ is negative from two onward; only the compact remainder needs the positive minimum of $A^2$. Universal positivity fails, not exclusion.

**S05c.2, R15P1.1, v4C3/P6, C4/P7 — §4.3 supported.** Projection weight norm four and alternation $8z_*^2-8z_*+1$ give the exact free-affine angular optimum $|\delta_s D_\gamma|/4$. Compact scaling and the reciprocal squared-radius weight give (7), no integration of arbitrary offsets. Flat joins remove both fluxes; interpolation from $64/75$ to $16/3$ has slope 84. The nonnegative-ratio floor on the two $-2$ transitions is $64|c|/(3\ell^4)$. Without a terminal hit displacement is at most $\eta_{\rm hit}/2$; at the hit $|\bar A|\ge3\eta_{\rm hit}$, leaving two threshold units after the quadratic allowance. The zero-box bound follows by integrating the derivative of the $7/4$ power of the absolute normalized shift. Retain supremum for discontinuous affine data. A fourth zonal moment alone cannot ensure equality: an added odd cosine survives any even fit with squared mean $1/3$.

**R2, R15P1, v4P4, S05.3/.8, S10b/.6 — §5.1 conditional pass.** Light speed one, signature $-+++$, $G_N>0$. Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the free massless gravitational anomaly only [2–4,25],

$$
(c,e,h_{\rm matter})/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right).
$$

This uses $\kappa\hbar/(4\pi)^2$. Least ordinary nonempty content: one real scalar with coupling $1/6$, $c/\ell_P^2=1/(240\pi)$, $e=-c/3$. No positive mathematical threshold for speed or nonzero $|c|$. The scalar ratio is not a generic mixture. For the prescriptions in [25], $180d_B=N_s+6N_D-18N_v$ or $N_s+6N_D+12N_v$. The latter gives [2]'s $2c/3$; [3] packages the term as $\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored. Do not add these alternatives.

With minus twice **inverse** variation, $\delta g_{ab}=2\psi g_{ab}$ cancels homogeneous square terms and leaves $-12\alpha\int\sqrt{-g}R\Box\psi$, yielding $\Delta h=-12\kappa\alpha$. Thus $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ from the scalar convention in [2]. Net zero additionally requires no other box term. Compensating transfers leave net $h$ fixed; optimizing over it changes the prescribed equation. No literal trace square follows. A traceless state-dependent part cannot repair a failing trace, but the trace neither supplies an admissible state nor bounds its null projections. Smooth geometry and the assumed prescription matter; extra gauge backgrounds, higher operators and reduction of order are not tested.

**R15v7E1, v8E2/E5 — source test supported within restrictions.** From [17] the improvement traces to $\xi_*[3\Box(\phi^2)-R\phi^2]$. Gradient square $4(s-b^2u)\phi'^2$ and the box term $-4u(b^2\phi')'$ give affinity even off shell, not conservation. At minimal coupling the angular flux fixes a constant on the tail; equatorial uniqueness propagates through plateaus. At positive coupling $|b|^{7/4}$ and its slope start at zero at the last shift zero. Nonzero field gives regular uniqueness there; at a simple field zero the weighted source is bounded by distance to power $1/\xi_*-1$ times the running maximum of the shift power. Integrate twice to force vanishing. Quadratic field contact gives flux decreasing from zero. Vanishing of all three field jets forces $\mathcal V'(0)=0$ and the central integrating factor comparable to $s^{3/2}$ gives field uniqueness. Off shell $1-\kappa\xi_*\phi^2$ can hit zero at $|\phi|=1/\sqrt{\kappa\xi_*}$ and has no lower bound for positive coupling. Negative coupling gives floor one. It is one in every stated on-shell case.

For one field and one $C^2$ potential on $L\eta^{N_b}$ at negative coupling the central angular obstruction forces zero value and, for nontriviality, nonzero slope and $\xi_*=-4/(7N_b-4)$. The flux in §5.1 starts at zero and its derivative has sign opposite to the field wherever the shift derivative is nonzero. Without a return, integrate a strictly negative upper bound on the flux divided by a bounded positive multiplier after orienting the slope positive. This contradicts positivity. At the simple return angular smoothness permits differentiation of the equator; the $4b^2(\log|b|)'$ and $4bb'$ terms cancel. The central $\ell^2\mathcal V''(0)=-20N_b(7N_b+4)/[(N_b+1)(7N_b-4)]$ lies below the return lower bounds $-76/3$ at power one and $-52N_b/[5(1+N_b)^2]$ at larger powers. No generalization to other shapes at negative coupling, coupled fields or quantum solutions.

**R5, S10d.** Some axial point has nonzero $p$ and opposite total null stresses $\pm4p/\kappa$. WEC and SEC imply NEC by timelike limits, DEC implies WEC. Failures mean somewhere on each full nontrivial wall. The following are separate tests, not a simultaneous solution.

| Tensor when defined | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| $T^Q$ from trace alone | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace extra | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar otherwise unspecified | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on shell on rational powers, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square; constant potentials of either sign distinguish the other tests. Even conserved $G-\kappa T^Q$ at $\Lambda=0$ is a geometrized **residual tensor**, not realized matter. On the complete rational left line residual NEC would require $\kappa T^Q_{ll}\le-4E^2/\ell^2$ throughout, hence a negatively divergent quantum integral. This is a conditional contraction inequality, not a norm comparison or evidence for such a state. The broader question in 002 remains open.

## 3. The new sphere, tail and scale tests

**R15v8P1, v9M1/P1/P2, v10C1/C2, P05g.24–25 — addressed.** The abstract specifies the benchmark wall, sphere and required decay through the third derivative only. In equator, midpoint, pole order my triples $(R_0,Q,B_0)$ at $\sigma=1$ are

$$
(5/8,-7/12,-5/2),\qquad(5/16,-23/48,27/32),\qquad(0,-1/3,29/8).
$$

For $e=-c/3$, $n=\gamma=0$, the constant-independent half-gap is $|5-2a_C-49b_H|/(16\ell^2)$. Attaining the free-affine optimum $|2a_C-27b_H|/(192\ell^2)$ by one constant requires equal endpoint errors opposite to the midpoint error, even for zero error. Equal endpoints suffice by centering. Thus $2a_C+49b_H=5$, forcing amplitude at least $5/51$; $b_H=0$ would cost $5/2$. The weights $(-89,196,-107)$ on these samples give $(45/8,-19/3,0)$ and kill the constant. Their absolute sum 392 yields the lower bound; equalization and centering saturate it over all angles, not just three. At the benchmark $b_H\simeq0.10204$ fails amplitude. Zero error additionally requires $2a_C=27b_H$. Solving and using the polar constant gives $(a_C,b_H,m_0)=(135/152,5/76,35/608)$, not a solution elsewhere. At zero box $\sigma=1$ maximizes absolute projected difference by $(1+\sigma)^2\ge4\sigma$; the free-affine cost is only $1.38155\times10^{-29}\ell_P^{-2}$. At $h=2c/3$ the projected difference in $c/\ell^4$ units changes from $-1/3$ at one to $5632/19683$ at two. Neither identifies a maximum of $|D|$.

**R3 analogue, v9E1/E3/E4, v10P1, P05g.26 — supported.** The tests are $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ simultaneously, not local logarithmic bounds, eigenvalue tests or all-boost bounds. The rational Hessian block is part of $p\,\mathrm{Id}+2q\mathbf x\mathbf x^T$ with unit-scale eigenvalues $p,(1-3s)/(1+s)^3$ of modulus at most one. The longitudinal electric component is bounded by $6\eta(1-\eta)^2\le8/9$, the rest by $2\eta(1-\eta)^2$ or $3sp^2$. The center attains one. Spatial caps $(1,2,10,72,696)$ give ordinary curvature bounds $(26,252,3036)$; counting 16 then 20 connection terms and the multiplier derivative gives $1084,59124$. Both ordinary scalar prescriptions have $d=\ell_P$. At the benchmark the tests are $10^{-12},\le0.001084,\le5.9124\times10^{-8}$ even without the sharper calculation below. Shift and slope on the sphere are $1/2,1/(4\ell^2)$.

On the transverse axis the 0 and 1 slot exchange adds **positive** $4y^3p^3$ to $\partial_y(p+2y^2q)$. At $63/200$ this component is below $-2.26130664$, so $|b_H|<(0.01/2.26130664)^2<0.000019556048$. A necessary bound is enough. My axial differences at $9/50,139/200$ are $1.232098875,-2.1076740\ldots,-21.7603638\ldots$ in the three channels. With one global constant and $0\le a_C\le10^{-12}$, half the worst gap exceeds $0.61583/\ell^2$. For finite fixed coefficients rational jets scale as $O(\sigma^{-1-i})$ for positive order $i$. Uniformly in angle the scalar, quadratic contractions and box decay at least as $\sigma^{-2},\sigma^{-4},\sigma^{-3}$. Vanishing tail error forces **net** $m=0$, not separate cosmological and potential zeros. My single axial sample at $.17981635$ gives $R_0>.92952652$, $|Q|<3$, $|B_0|<20.09501$, leaving $.9291335410168\ldots>.92913354$ after outward allowances. V11 does not import the log-only optimality or infer feasibility at the probe cap. The sine tail defeats an unrestricted tail argument.

**R15v11P1 — optional physical extension, not a defect.** How much of this survives without the special scalar ratio or even the $10^{-12}$ ceiling? Under the same one-percent tests the first-rate probe caps **each** of $|a_C|,|e|/\ell^2,|b_H|$ by $0.000019556048$. Keep the rational wall, $n=\gamma=0$, one global constant. Replace the quadratic term by $a_C Q+(e/\ell^2+a_C/3)\ell^4 E_4$. On the axis $\ell^4E_4=16(1-\eta)^4$, positive and below eight at all three sample radii, hence also bounding the absolute difference by eight. The additional uncertainty in the gap or single event is at most $32/3$ times the cap. Consequently the unrestricted-constant floor exceeds **$0.61571/\ell^2$**, and with vanishing tail error **$0.92886/\ell^2$**, even for arbitrary net constant Weyl and Euler coefficients passing the tests. This is not the sharper scalar result for arbitrary field mixtures, or a theorem with free radial offsets, literal square or unknown additional operators.

### Other examples

* Compact $-2$ transitions: midpoint $b=-1$, unit slopes $-4,-315/64$, $q=0$. Smooth axial $R_0=208$, equatorial $\ell^2G_{00}=-24$, both unit curvature floors at least 104. Zero box and square give zero midpoint difference; at $5/4$ the formula $8\sigma^2(b\ell^4q)^2/3$ gives approximately $23.9053,11.0093$ in $c/\ell^4$ units, samples only. On the switch circle the reciprocal real part is at least two thirds of the inverse positive transition coordinate. Quotient induction starts with $3\exp(2)<32$; fourth spatial chain coefficient sum $172<256$. The resulting $6,118,3010$ caps times $8192^{2+i}$ suffice for all three tests below $10^{-5}$ at $10^{18}d$. Subunit rescalings need profile-specific slope floors; the polynomial is only $C^4$.
* Fixed powers $L\eta^{N_b}$ have unit floor $|L|N_b/2^{N_b+1}$ at one. Fixed small bumps, tangency and cut chirp have central floors $1,5,1$; power and log gaps give $\beta,2$; exponential gap gives $2/\exp(1)$ at one. Bounded spatial jets through four and dilation $\mathcal R_i\propto\ell^{-2-i}$ allow simultaneous smallness for each fixed shape, not uniformly or over boosts. Dilation does not remove finite contact.
* Sine and uncut chirp fail: the axial spatial derivative of $R$ has unit leading terms $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$. Neither can be rescued at fixed dilation. Smallness elsewhere is not a truncation-error estimate.

## 4. Independent check of stronger log claims (not v11 theorems)

**R15v10E1/E3, P05g.20–23, .27–30.** I regenerated the frame jets from the connection, including the bracket and derivative slot, and obtained $R_0,3Q,B_0$ by contractions without using (3)–(4) as input. Section 8 supplies my runnable certificate. Put $H=1+s$ in unit lengths. Numerator denominators are $H^4,H^6,H^8$ at orders zero, one, two. To bound a squared component with denominator $H^{2n_*}$ elevate the numerator by $H^{N-2n_*}$. All powers are even. Divide each coefficient by its matching multinomial in $H^N$: the result bounds the square by convex averaging on $(1,x^2,y^2,z^2)/H$. Degree 12 then 32 as needed bounds all but two first entries by five in square. Degree 16 then 36 as needed bounds **all** second entries by 144. The three equality entries have constant value $-12$ at zero and every nonconstant control strictly smaller in square, so $\ell^4\mathcal R_2=12$ only at the center.

For the two exceptional first entries take transverse magnitude $y$ and $v_y=y^2/H$. The component up to reflection is $-12y/H^3+24y^3/H^4+4y^3/H^6$. The positive part is at most $16v_y^{3/2}(1-v_y)^{5/2}<1.25$. For $v_y\ge.3$ the negative magnitude is at most $4.8y/(1+y^2)^3<1.25$; otherwise its derivative in $H$ at fixed $y$ has sign of $-36+96v_y+24v_y/H^2\le0$. Thus test the boundary or $H=1+y^2$. The meridian derivative has sign of $-3+27y^2+33y^4-15y^8$, increasing in $y^2\le3/7$, with root between $.314880256694933$ and $.314880256694934$. Even the nearby rational sample beats $\sqrt5$. This yields $M=2.261306961955\ldots$ and $b_0\in(.00001955604195758,.00001955604195759)$ (derivative modulus below 40 on the bracket). For common tolerance $t_*>0$ require $d^2/\ell^2\le\min((t_*/M)^2,t_*/12)$, switching at $M^2/12$, subject to all floors. Hence at the benchmark length and scalar-ratio interval the entire $[-b_0,b_0]$ is feasible at one percent. No use of a rotated maximum-component norm.

For the same $a_C$ interval and $b_H$ at the **positive** cap, the program expands the angular quadratic into Bernstein controls; each is degree at most eight in $\eta$. On all hundredth cells it bounds both signs at the four parameter corners. Positive and negative maxima are axial in $(.17,.18)$ and $(.69,.70)$, since all competitors are below $.929133,.302369$ respectively. Endpoint slopes straddle zero and signed second derivatives are below $-4$. At trial points $.179816227,.695213485$ the squared slope divided by eight bounds the additional gain by less than $10^{-15}$. Corner checks propagate by affinity and convexity. The two signed box slopes are strictly negative on those cells; freeze the contacts to see that reducing $b_H$ strictly worsens both. Thus the unique optimizing box is $+b_0$. With the best constant (negative midrange) the dimensionless cost lies in $(.61583717820,.61583717821)$; with vanishing tail the positive maximum dominates and the cost lies in $(.929133543222,.929133543225)$. These global solutions differ from the unrestricted one-sphere fit. The axial $Q$ controls lie in $(-2.245,-2.123)$ and $(-.019,-.012)$ respectively. Comparing old and new maximizing points bounds the decrease per positive increment of $a_C$ between 1.052 and 1.117 centered, 2.123 and 2.245 tail-fixed. The continuum optimum favors $10^{-12}$, **not** a freely variable physical species count. No adoption of earlier relaxed/global fits outside these hypotheses.

## 5. Geometry and physical limits

**R4/R6 analogues, v8M1, v7E1, v8E3 — supported analytically.** Bounded shift gives bounded causal coordinate speed and spatial limits at finite time ends, hence Cauchy slices on full $\mathbb R^4$. Under the relaxed contact assumptions $b=s$ permits $x=\tan t$ missing later slices; $b=0$ gives zero integral. Neither is a §1 wall. Finite time cuts truncate the centered timelike geodesic and extend naturally; a plateau satisfies $D=0$ without extras and $G=0$ passes all four tests locally. Two angular samples can be fitted by affine data. No conclusion from a proper subset alone.

Strict subunit shift in (9) bounds $\dot x,x$ on a finite affine interval and gives $|\dot{\mathbf y}_\perp|^2=O(1+|\Pi|)$. Outside the core subtract $x\mathbf y_\perp\cdot\dot{\mathbf y}_\perp/|\mathbf y_\perp|^2$ from $\Pi$: the common radial force cancels; the correction grows only as the square root and its corrected momentum derivative at most linearly. Inside the core a compact spatial gap bounds velocities and accelerations. Absorb half the momentum, use Grönwall both ways, then compact phase-space continuation, also for spacelike and zero-energy data. Global hyperbolicity plus timelike completeness and regularity give same-dimensional continuous inextendibility by [22].

Reflect the first contact to $b=1$. The rotation-fixed axis is totally geodesic. Left null $\dot x=-E$, $\dot t=E/(1-b)$ reaches the limiting radius in finite affine length, infinite time by a Lipschitz gap bound. Center timelike launches $E>1$ have $-E\le\dot x\le-\sqrt{E^2-1}$, $(1-b)\dot t\to E$ at both ends. The contractions are $-4E^2p/(1-b)^2$ and $-2[bp+2s(T+P)]+4p\dot t\Pi$ with $\Pi/\dot t\to-1$. A divergent reciprocal on a finite interval cannot have bounded derivative. This blocks $C^2$ continuation of these geodesics even at tangency, not every extension of the incomplete spacetime, a signed limit or every launch. A constant unit shift without centering is flat. **R15v10P3** is resolved: [24]'s two-dimensional extension cannot remove this four-dimensional obstruction.

**v8P2, v7E3, v8E1 — detours.** For tangency $p=(1-s)(5-s)/(1+s)^4$ the contact Killing orbit is complete, unlike the approaching ray. The left calibration proves achronality inside the cut. In the full chart two axial legs at $b+1/2$ and radius-two semicircle at $1/20<9/125$ cost at most $8+40\pi$ in unit time, permitting waiting when direct time diverges. The finite-time extension destroys achronality. On the compact $-2$ walls the midpoint plane enforces decreasing timelike crossings; the axial null Killing orbit is achronal but the affine increment proportional to $e^{b_xt}dt$ is future integrable with affine curvature divergence. The sine example reverses incompleteness direction and the subunit sphere at squared radius $5\pi/2$ permits timelike return.

Monotone nonnegative subunit shifts give achronal left rays by the calibrated time function; reflect for decreasing compact examples. On the right, positivity of $b/(1+b)$ somewhere and integration by parts against the even ramp give fixed gain against inverse-width cost. For the chirp, despite a negative slope at $1/\sqrt2$, $b>1/4$ beyond one; cubic ramp cost $3/20$ versus gain $7/40$, Taylor allowance $.0096$ and slope delay $32\times10^{-10}$ leave $1.22\times10^{-8}$. The inverse displaced-radius Jacobian excess at least $10^{-6}/(2r_*^2)$ on $[1,8]$ and central loss at most $10^{-9}/3$ per side yield $2.11333\ldots\times10^{-8}$. Cutting the oscillation only from 257 to 258 preserves this segment and dilation scales time by $\ell$. No conclusion about chirp left-line achronality.

**v4P5, v5P1 — integral versus mean.** With dimensionless cutoff $X_*=Ea_\lambda/\ell$ and $A_*(X_*)=\int_0^{X_*} F_*'(v^2)dv$, the left integral is $-8EA_*/\ell$, mean $-4E^2 A_*/(\ell^2 X_*)$. Stretching the affine parameter scales these inversely and inversely squared. Integration by parts needs central subtraction; monotonicity makes the weighted tail from $S$ to $4S$ dominate $(F_*(S)-F_*(0))/\sqrt S$. The reverse identity from integrating $2v\,dA_*$ gives the finite-mean equivalence independent of monotonicity. Powers have thresholds $1/2$ for integral convergence and one for finite mean. At one the mean is constant negative even though the integral diverges. Compact perturbation changes only a finite part. Log modulation has bounded derivative but subsequential ratios 1 and 3; the exponential gives $A_*\sim\exp(X_*^4)/(2X_*)$. Global frame bounds do not control the boost $EF_*$. Divide by $\kappa$ for total stress only.

## 6. Primary comparisons and individual minor dispositions

I opened the cited primary texts at the following locations. Numbering follows the manuscript through [24]. Public concept searches for warp invariants, trace anomalies, geodesics and extensions were targeted, not an exhaustive priority search. Abstracts were not used as proofs.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (6)–(8): lab minus shift, tanh profile and moving center. The comoving substitution in §2 above needs constant speed.
2. [Duff](https://arxiv.org/pdf/hep-th/9308075), (21)–(25), (30)–(31) and following field labels: Weyl plus two-thirds box, Euler negative weight, separate gauge term. Not an invariant box prescription.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051), (3.4)–(3.6b) and intervening state and gauge qualifications: Euler minus two-thirds box, separate double-prime coefficient; no general state-dependent source reconstruction.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187), (6), (9)–(15): minus variation against the **covariant** metric gives their positive 12 shift; compare the inverse variation in §2, not a sign change of the entire anomaly by fiat.
5. **R15b addressed for accessible evidence.** [Rodal 2023, GRG 55, 134](https://link.springer.com/article/10.1007/s10714-023-03182-9), dated 18 November, Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). His trace, traceless Ricci contraction and Weyl invariant are $-R,J-R^2/4,C^2$, **no** extra quarter. In laboratory coordinates $f_{ti}=-vf_{Xi}$, so $v(vff_{Xi}+f_{ti})=bb_{xi}$. The last Hessian groups of (A5) with prefactor reduce to $-16(w^2+uw)q^2$, affine in $u$. The selected tanh shape lacks the compact joins. Zero box is close to immediate here; arbitrary constant box endpoint flux and error estimates are the distinction. The journal body beyond the accessible material was subscription-restricted and remains **unchecked**; preprint numbering is not journal evidence.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15), §4.1 invariant plots: constant velocity invariant work, not an angular trace exclusion.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): Weyl action and fourth-order Bach tensor, not a Weyl-square term in the prescribed trace.
8. **S05d/.5/.7, v4P9 addressed.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14): relabel the travel axis; $vf'/\sqrt s=2p$ gives covariant $G_{01}=2p$, mixed $G^0{}_1=-2p$. The mean-value density bound concerns the equator, the imaginary pair $\pm2ip$ the axis at that radius. The real equations exclude any eigenvector with nonzero time component; neither point fixes the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §7.1 (7.6) and following NEC discussion, §7.4 (7.30)–(7.34) and localization discussion: directional NEC precedent and broader Eulerian evolution argument. The axial test needs no curvature falloff.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2 Fig. 6a,c and “Axis of motion cut”: type IV on the illustrated axial cut; not flat plateaus.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41), (3.50)–(3.53): broad type-I conclusion uses circular block form in a neighborhood.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3), (1a)–(1b): the first Frobenius test fails. In the manuscript's wedge order I get $2\varrho^3(1+b^2)p$; vanishing at the axis itself is insufficient.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), (20)–(23), (25)–(29): short-sampling, thin-wall and piecewise-profile assumptions behind thickness and integrated-energy estimates, not used in (5).
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): time-independent asymptotically empty state in two dimensions. Singular coordinates at (21)–(22) are insufficient; freely falling observer at (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), IV B (82)–(83) and following discussion: leading cancellation, then dynamical white-horizon growth in reduced dimension, not this four-dimensional prescription.
16. **R15e, R15M1/P2 addressed for signs.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16). The intermediate bilinears give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the printed final one. For $\epsilon_{\rm KF}=a_m/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both prefactors preserve the same-phase signs of $a_m^2\mp a_m$. Continuity gives neighborhoods and direct cosine integration gives $2\pi a_m^2/(1+a_m^2/2)>0$. No normalization or curved state inferred.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2), (3)–(6): inverse variation and $(-\Box+m_{\rm KG}^2+\xi_*R)\phi=0$; potential generalization leaves improvement unchanged. No Einstein-static state transfer.
18. **R15v7P1 addressed in [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6), §3 pp. 6,8, null speed and energy below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ conserved, yielding $E/(1-b)$ on the left. Timelike stationarity is stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3), (1)–(7) and following text: laboratory static tetrad requires $|vf|<1$, not $|b|<1$; comoving tetrad regular.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3), III (4)–(9): reflection-symmetric $2+1$, their velocity $-b$, energy $-E$. Log time at finite affine simple approach already present, not the degenerate-contact or full transverse argument.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057), (2.1)–(2.3), Theorems 2.1 and 3.2 pp. 2,6: shift bounded, lapse bounded above and away from zero, complete uniformly lower-controlled slices. Additional lapse-gradient and extrinsic-curvature integrable majorants suffice for future causal completeness. Stationary nonzero extrinsic curvature fails that test, not necessarily completeness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1), definition and Theorem 1 p. 1: at least $C^2$, time-oriented, globally hyperbolic **and timelike complete**, same-dimensional extension. Not applicable to a time cut or first contact.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708), pp. 1–2 shape after (2), “Horizons” (14) and following normalization: quartic gives $R_{\rm wall}/v^{1/4}$; laboratory speed and particular massive trajectories, not all launches.
24. [González-Díaz](https://arxiv.org/pdf/gr-qc/9907026v2#page=2), §II (2.4)–(2.6), text after (2.10), (2.14)–(2.15) and following extension discussion: static factor $1-v_0^2(1-f)^2=1-b^2$. After the four-dimensional expression the author explicitly returns to (2.6) for Kruskal extension. Its intrinsic two-dimensional Ricci tensor is proportional to the metric, hence zero null contraction. This is neither continuation of the ambient four-dimensional ray nor a counterexample.
25. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.11) and scheme paragraph: real scalars, Dirac, two vector weights; use counts, not their Euclidean action sign or cosmological state.

## 7. Formal boundary, artifact and release decision

**R1, S05a.6/.6, S10.4, S12b — public inputs checked, replay OPEN.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) were accessible anonymously and matched the original project. All seven input hashes match `SHA256SUMS` and the receipt map. Both [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` first appear together in their public path histories at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace), 12 December 09:11:40 UTC, same bytes, not separate advance public commitment.

Lines 1–73 agree. `Wall` has two-sided `HasDerivAt` including zero, decay through third only. `riemSq`, `ricSq`, `scalar`, `boxR`, `residual` match (2)–(4), odd-time signs, $8uA'$ and both box subtractions, arbitrary affine extras. `density` is geometrized; `restPossible` tests just two real equations; `mode` is scalar. Challenge 75–88 ends in specification `sorry`. Main 260–277 assembles the same-phase neighborhoods and positive integral, unit plateaus, every changing interval's density and block consequence, separate scalar drop and a witness after coefficient choices. Main's `angularObstruction` pins the flux using the reduced ring identity. No certified metric bridge, type classification, mode normalization, literal square, field equation, geodesic result or optimization.

[Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa` resolves Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching Lake request and export HEAD, despite `inputRev` tag `v4.35.0`. Inherited resolved revision prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

Read-only `proof_status` for `alcubierre-mode-trace`: intact challenge, verified; 11 December UTC partial 144–145 → refuted strategy 146 → proved 147, zero errors/sorries → plain 114 accepted/0, `nanoda`, `lean-default`. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`, 23:42:25–23:43:40, records both source bindings. Historical warning: Mathlib dependency revision changed. Raw attempt history, historical dependency trees, overrides, caches and checker environment remain internal-only, not replayable from this export. Require independent clean comparison on unchanged pins with package/checker revisions, warning analysis, output and exit. No new proof job or paranoid replay.

**S05a/.1, v4C1/P3 — derivation supplied; artifact open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v10. Static inspection only. Lines 169–479 build coordinate Christoffels before meridian restriction, transform four slots, contract, compare box and projection; 480–516 include floating benchmark and phase probes; 520–628 check weighted identities and a jet, not endpoints; 631–736 mix polynomial integrals with chirp samples, not asymptotic proofs. Assertions including the digest check can disappear while success prints survive. V11's warning is accurate, not an executable fix. Before release reject disabled assertions and correct the exactness, “macroscopic”, mode and asymptotic labels, then rebind and independently check the artifact. Neither companion nor historical scripts were executed here.

**R15M2, v4C5/P8, v10M1/P2, S10e/.8, S08e analogue — addressed.** The key and §4.3 distinguish $\eta_{\rm hit}$ from $\eta$; spatial caps, polar angle and phase are distinct. **v5C1/E1, v7E2:** parenthesized caps and display convention retained, no former nested cases. **v6E1:** actual target rendering still unchecked. **R7/S10a/.2, R9/S10c/.3/.10:** keep separate from FRW, narrowly scoped mathematical physics, not propulsion or a replayed method. **S10.1/.7:** examples and simultaneous scales above. **S10.9, S11a/a.1, b/b.1/b.2:** historical cosmology, Jordan-frame and reduction-of-order work not premises, no sibling clearance. **S12a/S10.5:** this supplies physics only; require independent same-digest correctness with its own executed calculation. **R8/S12c:** authenticate the original six-draft assessment, not merely 002. A **human QFT-on-curved-spacetime specialist is required before submission** for admissible states, subtraction, matter split, scales, omitted terms and primary literature on the release bytes. No agent sign-off substitutes. **HOLD.**

## 8. Independent runnable calculation

I ran the following original JavaScript in isolated Bun 1.5.0 eval. Standalone command: `bun -` with the block on stdin. No files, imported modules, copied evidence code or proof engine. Assumptions: stationary unit rational wall on the full Cartesian chart, signature $-+++$, frame and angular conventions in §§2–4 above. Exponent triples are packed in base 128 (degree at most 72); coefficients and comparisons use BigInt. `x1024` rows are $R_0,3Q,B_0$ times 1024 at the sphere samples. `bounds` are outward bounds for the positive maximum and negated minimum at the feasible positive box endpoint, times $10^{15}$. Decimal gap and tail lines display $R_0,3Q,B_0$, **not** $Q$ in the middle. They and the final scale displays are floating illustrations; exact sample comparisons follow the benchmark. Symbolic arithmetic, **not Lean**.

```js
const check=v=>{if(!v) throw Error('check failed')}, D=[0,1,2,3], eps=i=>i===0?-1:1
const zero=()=>new Map(), one=k=>new Map([[k,1n]])
function add(a,k,v){let c=(a.get(k)||0n)+v; if(c)a.set(k,c);else a.delete(k)}
function acc(a,p,v=1){for(let [k,c] of p)add(a,k,c*BigInt(v));return a}
function mul(a,b){let r=zero();for(let [k,c] of a)for(let [l,d] of b)add(r,k+l,c*d);return r}
const base=[0,1,128,16384], xyz=k=>[k%128,(k>>7)%128,k>>14]
const X=base.map(one), S=zero();for(let i of D.slice(1))acc(S,mul(X[i],X[i]))
const H=acc(one(0),S), G=(i,j,k)=>{
 let r=zero(); if(i===0){if(!j||!k)return r;if(j===1)acc(r,X[k]);if(k===1)acc(r,X[j],-1)}
 else if(!j||!k){if(i===1&&(j+k))acc(r,X[j+k]);if(j+k===1)acc(r,X[i])}
 return r
}
function dir(p,i,n){let r=i||1,t=zero();for(let [k,c] of p){let a=xyz(k)[r-1];if(a)add(t,k-base[r],BigInt(a)*c)}
 return mul(i?H:S,acc(mul(t,H),mul(X[r],p),-2*n))}
const cache=new Map()
function jet(...a){let id=a.join('');if(cache.has(id))return cache.get(id)
 let out=zero()
 if(a.length===4){let [h,j,r,s]=a
  for(let [u,v,w] of [[r,s,eps(h)],[s,r,-eps(h)]]){
   acc(out,dir(G(v,j,h),u,2),w)
   for(let m of D)acc(out,mul(G(v,j,m),G(u,m,h)),w)
   if(!u&&v)acc(out,mul(X[v],G(1,j,h)),2*w)
  }
 }else{let [i,...b]=a;out=dir(jet(...b),i,2*b.length-4)
  b.forEach((j,r)=>{for(let k of D){let t=G(i,j,k);if(t.size)acc(out,mul(t,jet(...b.with(r,k))),-1)}})
 }
 cache.set(id,out);return out
}
const f=[1n];for(let i=1;i<=40;i++)f.push(BigInt(i)*f[i-1]);const C=(n,k)=>k>n||k<0?0n:f[n]/f[k]/f[n-k]
function controls(p,n,N){let t=mul(p,p);for(let j=2*n;j<N;j++)t=mul(t,H)
 let m=-1n,away=-1n;for(let [k,c] of t){let [a,b,d]=xyz(k).map(v=>v/2);check([a,b,d].every(Number.isInteger))
 let z=c*f[a]*f[b]*f[d]*f[N-a-b-d];if(m<z)m=z;if(k&&away<z)away=z}return [m,away]}
const pairs=D.flatMap(i=>D.filter(j=>j>i).map(j=>[i,j]))
for(let n of [6,8]){let count=0,hits=[]
 for(let a of pairs)for(let b of pairs)if(a.join('')<=b.join(''))for(let i of D)for(let j of n===6?[null]:D){
 let t=[i,j,...a,...b].filter(x=>x!==null), id=t.join(''),p=jet(...t), cap=n===6?5n:144n;count++
 let N=2*n,[m,h]=controls(p,n,N)
 if(m>=cap*f[N]){
  if(id==='20212'||id==='30313'){
   let y=X[i], cube=mul(y,mul(y,y)), h2=mul(H,H)
   check(!acc(acc(acc(new Map(p),mul(mul(y,h2),H),12),mul(cube,h2),-24),cube,-4).size)
   hits.push(id+':axis');continue
  }
  if(m>cap*f[N]){N=n===6?32:36;[m,h]=controls(p,n,N)}
  check(m<=cap*f[N]&&h<cap*f[N]);if(m===cap*f[N])hits.push(id+':'+p.get(0))
 }
 }
 console.log(n,count,hits.sort().join(' '))
}
const R=zero(),Q3=zero(),B=zero()
for(let i of D)for(let j of D){let ric=zero()
 for(let k of D){acc(ric,jet(k,i,k,j),eps(k));if(i===j)acc(R,jet(k,i,k,j),eps(i)*eps(k))
 for(let l of D){let p=jet(i,j,k,l);acc(Q3,mul(p,p),2*eps(i)*eps(j)*eps(k)*eps(l))
 if(i===j)acc(B,jet(l,l,k,i,k,i),eps(l)*eps(k)*eps(i))}}
 acc(Q3,mul(ric,ric),-2*eps(i)*eps(j))
}
// p/H^n -> powers in eta and quadratic Bernstein controls in z
function rows(p,n){let t=Array.from({length:9},()=>Array(9).fill(0n))
 for(let [k,c] of p){let [i,j,d]=xyz(k);if(d)continue;check(!(i%2||j%2));i/=2;j/=2;check(i+j<=n);let r=i+j
 for(let h=0;h<=j;h++)for(let l=0;l<=n-r;l++)t[i+h][r+l]+=c*C(j,h)*C(n-r,l)*(-1n)**BigInt(h+l)}
 check(t[1].every(v=>v%2n===0n));check(t.slice(3).flat().every(v=>!v));return [0,1,2].map(k=>t[0].map((v,i)=>v+BigInt(k)*t[1][i]/2n+(k===2?t[2][i]:0n)))}
const cols=[rows(R,4),rows(Q3,8),rows(B,8)]
function value(p,x,y){return p.reduce((s,v,i)=>s+v*x**BigInt(i)*y**BigInt(p.length-1-i),0n)}
for(let c of cols){let [a,b,d]=c.map(p=>value(p,1n,2n));console.log('x1024',String(4n*a),String(a+2n*b+d),String(4n*d))}
const scale=10n**20n, q=10n**15n
function grad(p){return p.slice(1).map((v,i)=>v*BigInt(i+1))}
function cell(p,l){let d=p.length-1,L=BigInt(l),den=f[d]*100n**BigInt(d)
 let arr=p.map((_,j)=>p.reduce((s,v,i)=>i<j?s:s+v*C(i,j)*L**BigInt(i-j)*100n**BigInt(d-i),0n))
 return p.map((_,k)=>[arr.reduce((s,v,j)=>s+v*C(k,j)*(f[d]/C(d,j)),0n),den])}
for(let [sg,l,x] of [[1n,17,179816227n],[-1n,69,695213485n]]){
 let lo=scale,hi=0n
 for(let [v,w] of cell(cols[1][2],l)){
   let [a,b]=l===17?[-2245n,-2123n]:[-19n,-12n];check(3n*w*a<1000n*v&&1000n*v<3n*w*b)}
 for(let [v,w] of cell(cols[2][2],l))check(sg*v<0n)
 for(let h of [1955604195758000n,1955604195759000n])for(let a of [0n,10n**8n]){
  let den=3n*scale, y=10n**9n
  for(let r=0;r<3;r++){
   let p=cols[0][r].map((v,i)=>sg*(den*v+a*cols[1][r][i]+3n*h*cols[2][r][i]))
   for(let j=0;j<100;j++){
    if(j===l&&r===2)continue
    for(let [v,w] of cell(p,j))check(1000000n*v<(l===17?929133n:302369n)*den*w)
   }
   if(r!==2)continue
   let g=grad(p);check(value(g,BigInt(l),100n)>0n&&value(g,BigInt(l+1),100n)<0n)
   for(let [v,w] of cell(grad(g),l))check(v< -4n*den*w)
   let slope=value(g,x,y),num=value(p,x,y)
   check(slope*slope*q<8n*(den*y**7n)**2n)
   let t=num*q/(den*y**8n);if(t<lo)lo=t;if(t+2n>hi)hi=t+2n
  }
 }
 console.log('bounds x1e15',String(sg),String(lo),String(hi))
}
const axis=(x,d)=>cols.map(c=>Number(value(c[2],BigInt(x),BigInt(d)))/d**8)
let A=axis(18,100),Z=axis(695,1000)
console.log('gap',A.map((v,i)=>(v-Z[i]).toFixed(10)).join(' '))
console.log('tail',axis(17981635,1e8).map(v=>v.toFixed(10)).join(' '))
const r=10n**16n, y0=3148802566949330n, F=t=>-3n*r**8n+27n*t*t*r**6n+33n*t**4n*r**4n-15n*t**8n
check(F(y0)<0n&&F(y0+10n)>0n)
function magnitude(x,y){return [-12n*x*(x*x-y*y)*(x*x+y*y)**2n*y**5n-4n*x**3n*y**9n,(x*x+y*y)**6n]}
let [u,v]=magnitude(y0,r),[u1,v1]=magnitude(63n,200n)
check(100000000n*u1>226130664n*v1)
for(let m of [u*r-400n*v,u*r+400n*v]){
 let b=scale*(v*r)**2n/(10000n*m*m);check(1955604195758000n<b&&b<1955604195759000n)}
const a0=1/(240*Math.PI*1e12)
console.log('benchmark',...[a0/24,(5-2*a0)/16,(45/8-19*a0/3)/392].map(x=>(x*1e-12).toExponential(8)))
function ax(p,x,y){return value(p,x,y)}
const abs=z=>z<0n?-z:z
for(let [i,c] of cols.entries()){
 let A0=ax(c[2],180n,1000n)-ax(c[2],695n,1000n),T=ax(c[2],17981635n,10n**8n)
 if(!i)check(A0===1232098875n*10n**15n&&T>92952652n*10n**56n)
 else check(abs(A0)<[0n,6324n,21761n][i]*10n**21n&&abs(T)<[0n,900000n,2009501n][i]*10n**59n)
}
console.log('arbitrary area caps',((1.232098875-(2.108+32/3+21.761)*.000019556048)/2).toFixed(10),(.92952652-(3+32/3+20.09501)*.000019556048).toFixed(10))
```

Actual output:

```text
6 84 20212:axis 30313:axis
8 336 110101:-12 220212:-12 330313:-12
x1024 640 320 0
x1024 -1792 -1472 -1024
x1024 -2560 864 3712
bounds x1e15 1 929133543222522 929133543224650
bounds x1e15 -1 302540813181063 302540813181080
gap 1.2320988750 -6.3230221014 -21.7603638841
tail 0.9295265219 -6.3764113414 -20.0950018541
benchmark 5.52621330e-29 3.12500000e-13 1.43494898e-14
arbitrary area caps 0.6157117469 0.9288662750
```
