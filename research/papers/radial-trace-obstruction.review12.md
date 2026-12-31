<!-- review: correctness 178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a -->
# P05 / R15 · v8 · independent correctness review

## Abstract

**Support the scoped mathematics; minor clarification R15v8M1; HOLD external submission.** Agent review, not peer review. I independently obtained SHA-256 `178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a` for [v8](radial-trace-obstruction.md). The signed obstruction survives for the four-dimensional constant-velocity, stationary comoving, unit-lapse, flat-slice shift along one axis, radial in squared distance, with central zero, nonzero finite tail and the stated jets. It concerns an exact trace, constant nonzero Weyl coefficient and affine extra trace, not general sources. One conformal scalar, net box zero, rational length $10^6\ell_P$: the difference is $5.5262\times10^{-29}\ell_P^{-2}$ with all three frame tests below $0.002$. The positive-improvement, full-domain $C^2$ continuation and finite right-going shortcut arguments withstand my checks. Receipt 114 does **not** certify those results or the metric reduction. Independent replay, artifact corrections, provenance and human specialist review remain open.

## 1. Evidence and notation

Evidence base `d0988fe5a26e1124ba2783f45167aae438bcd5f2`; v8 and the new log section are local evidence, not attributed to that commit. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L72), [029](../../logs/029-draft-and-request-reconciliation.md#L10), [035](../../logs/035-manuscript-reconciliation-after-consolidation.md#L7), [30 Dec 11:00](../../logs/20261230T110002Z.md#radial-review) `d73789e735c7`, [12:00](../../logs/20261230T120002Z.md#incoming-evidence-and-the-finite-chirp-detour) `bc1aeca8a6f9` and [31 Dec 02:00](../../logs/20261231T020002Z.md#negative-curvature-coupling-on-a-stationary-wall) `67c41882fef1`. I use 003's R15a–e; 035's a–d instead index S05a–d and its e groups ancillary issues.

I checked the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), retrieved and hashed all seven earlier raw manuscripts and the eleven reports in the [v7 tree](https://github.com/benbromhead/alcubierre_metric/tree/a9265d9a8f5768940142d065d687b75aa542bb05/research/papers) anonymously (HTTP 200). Report digests match the working copies. Dates are December 2026 UTC; shortened hashes are prefixes. No earlier verdict transfers.

| Version | Day, time · commit | Draft SHA-256 | Agent reports |
|---|---|---|---|
| 1 | 12 05:42:53 · `09bb91e9` | `8156af88ce9a` | [1](radial-trace-obstruction.review.md) minor; [2](radial-trace-obstruction.review2.md) narrow pass/hold; [3](radial-trace-obstruction.review3.md) physics hold |
| 2 | 12 19:14:16 · `fdf8f323` | `a7debb750657` | intermediate |
| 3 | 12 21:11:06 · `916d338a` | `176cf8248485` | companion supplied, not approval |
| 4 | 28 09:23:30 · `a7c6805a` | `8ef1579d79e3` | [4](radial-trace-obstruction.review4.md), [5](radial-trace-obstruction.review5.md) hold |
| 5 | 29 00:18:35 · `b9f894f9` | `25c607d4403c` | [6](radial-trace-obstruction.review6.md), [7](radial-trace-obstruction.review7.md) hold |
| 6 | 29 19:19:31 · `b3d5cd40` | `4f92fd7a2468` | [8](radial-trace-obstruction.review8.md), [9](radial-trace-obstruction.review9.md) hold |
| 7 | 30 11:21:38 · `a9265d9a` | `076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f` | [10](radial-trace-obstruction.review10.md) `1f5bda0c4e5f`, [11](radial-trace-obstruction.review11.md) `3ba6e2a1a7b3` hold |

| Symbol | Meaning in this review |
|---|---|
| $s,u,w,z_*,\ell,\sigma$ | Squared radius, squared axial coordinate, $s-u$, $u/s$, dilation length, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Shift, limiting shift, successive derivatives in $s$ |
| $P,T,F,U,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Residual with affine offsets, same plus $\gamma R^2$, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients for Weyl, Euler, box, literal square; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $W,Y,\mathcal E$ | Squared-radius width, unit transition normalized by $L$, three-sample supremum; bars use $Y$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts, finite matter-action square coefficient |
| $\phi,\xi,\mathcal V,Z$ | Additional classical radial scalar, curvature coupling, potential, $\lvert b\rvert^{7/4}$ |
| $d,\mathcal R_i$ | Largest Planck or absolute coefficient square-root length; supremum of absolute frame components of $\nabla^i\mathrm{Riem}$ |
| $E,\varepsilon,\lambda,l,a_\lambda$ | Killing energy, squared tangent norm, affine parameter, left tangent, affine half-length |
| $\mathbf y,\Pi,\mathbf V,\Pi_*$ | Transverse position, longitudinal momentum, cutoff vector and corrected momentum of (9) |
| $Q,f,N,\epsilon$ | $b/(1+b)$, transverse ramp, plateau half-width and displacement amplitude |
| $F_*,H_*,A_*,X,\beta$ | Inverse left gap, increment from center, integrated dimensionless derivative, axial cutoff and power exponent |

## 2. Metric bridge, quantifiers and attacks

**R15a, S05b/.2, S05b.2 — pass.** The coframe is $(dt,dx-b\,dt,dy,dz)$. Torsion freedom and metric compatibility fix the spatial-time symmetric coefficients $S_{ij}$ and the time-direction rotation $(b_j\delta_{i1}-b_i\delta_{j1})/2$. The bracket $[e_0,e_j]=-b_j e_1$ contributes $-b_j S_{1i}$ in $R_{0i0j}$, not zero. Before taking a meridian, for transverse indices $a,d'$ I get

$$
\begin{aligned}
R_{0101}&=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4, &R_{010a}&=-bb_{xa}/2-b_xb_a,\\
R_{0a0d'}&=-3b_a b_{d'}/4, &R_{1a1d'}&=-b_a b_{d'}/4,\qquad R_{0i1a}=b_{ia}/2.
\end{aligned}
$$

Thus even at $z=0$, $R_{0313}=p$. With signature $-+++$, tracing gives $R=4F+2Pw=U+uA$ and $G_{00}=-wP$. Counting antisymmetric pairs with multiplicity four, doubled off diagonal, negative for odd time parity, gives (3). In particular $E_4=16P+32pqw$ and $[u^2](I,J)=(32T^2+32TP+12P^2,24T^2+32TP+12P^2)$. The Weyl coefficient is consequently $16T^2/3$, not a positivity result for $C^2$ itself (unit rational equator at $s=1$: $-11/12$). Stationarity, $\det g=-1$ and $g^{xx}=1-b^2$ give $B=\Delta R-\partial_x(b^2\partial_xR)$. The cross term in $\Delta(uA)$ is $8uA'$, and only the subtraction contributes at order two: $-4\mathcal F'$. Section 7 independently probes all four contractions, including a null Killing point, without the meridian or (4)'s expanded jets.

The difference sends $u^2$ to $s^2/2$ and kills **arbitrary** affine offsets. If $A\ge0$ everywhere inside, $(bp)'=A/8+P/4\ge P/4$ with primitive zero at both ends forces $p\equiv0$ by monotonicity, impossible. Thus $T<-3P/4$ somewhere. Failure of (1) would give $(ch\mathcal F)'\ge4c^2T^2/3$; the same endpoints force zero, contradicting that drop. Differentiability suffices; the fourth jet need not be continuous, bounded or integrated. The witness follows the coefficients. At unit rational radius $A=-5/8$, $\mathcal F'=9/32$, $\delta_1D=(2c-27h)/48$: both $c=\pm1$ give negative differences at $h=1$, and $h=2c/27$ gives zero despite the drop. A plateau defeats strictness on every sphere. Affine offsets cancel $R$ alone when $c=e=h=0$; a free quadratic offset can also kill the projected trace when $c\ne0$.

**S05c/.4, R15v4C2 — sign versus exclusion.** Adding $r_\gamma A^2$ to $K$ keeps the original witness for $r_\gamma\ge0$. Removing 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. The vanishing flux endpoints force a negative witness at and below $-1/12$ and a positive one from $-4/75$ upwards, using nonzero slope and the scalar drop respectively. At zero box the positive interior maximum of $|b|^{3/4}|p|$ forces $A=0$ by $(b^3p^4)'=b^2p^3 A/2$; there $K=3P^2>0$ regardless of ratio.

**S05c.1 — gap and degeneracy pass.** The final nonzero component exists by central zero and nonzero tail. Differentiating its weight gives logarithmic derivative $\mu p/b$ even for negative $b$. After subtracting the flux derivative divided by the weight in (6), I get coefficients $16/3+64r_\gamma-32\tau\mu$, $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$, $36r_\gamma-24\tau\mu\nu-\nu J_\mu$ on $T^2,TP,P^2$ respectively. Both flux limits vanish by continuity through $j$ and the tail limits. Negative $\tau$ gives positive diagonals at $\mu=1/8$; positive $\tau$ permits $C_\mu=0$. At double zero either weak sign would pin the flux, yielding $bA'=\mu pA+J_\mu p^3/(4\tau)$. With $8bT'=bA'-12pT$ and $bP'=2pT$ the stated matrix follows. Its exponential integrating factor has invertible finite limit at infinity; no division by a turning slope. This forces $p=0$ throughout the component, impossible. At $r_\gamma=-4/63$ with $C_\mu=0$ I get $B_\mu=8(5\mu-1)(2\mu+11)/189$, matching the three cases. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ gives the shifted square and the claimed sufficient two-sign region, not an exhaustive map.

**Counterexample survives.** The shrinking quartic changes order-$i$ jets by $O(\epsilon_b^{4-i})$ through order three for bump width $\epsilon_b$, preserving the simple unique $A$ zero by the slope margin. At $3/8$ the fourth-jet change $-24$ gives $36(8/11)^8-768(3/11)^3=-2735573760/214358881$ for the base. On $s\ge2$ its numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$. Only on the remaining compact set outside the zero neighborhood can one use $\min A^2>0$; zero radius uses jets, not the quotient. The selected negative ratio therefore defeats positivity, not noncancellation.

**S05c.2, R15P1.1 — quantitative bounds pass.** Absolute weight sum four and alternation of $8z_*^2-8z_*+1$ give the exact minimax $|c|s^2|K|/8$ also on the continuum. Scaling $K=L^4\bar K/W^4$ and integrating the reciprocal squared-radius weight gives $1/(s_1s_2)$, proving (7) without integrating arbitrary offsets. Flat joins give $\int\bar T=-\int\bar P\le-1$. The two endpoint estimates $16/3,64/75$ interpolate with slope 84; the other branch has upper bound $4r_\gamma<0$. For $L=-2$ and nonnegative ratio the uniform floor is $64|c|/(3\ell^4)$. Without the terminal hit the displacement would be at most $\eta/2$; at it $|\bar A|\ge3\eta$ and through it $Y^{-2}\le4$, $|\bar A|\le13\eta$. Two integrations leave $\int|\bar K|\ge2|\tau|\eta$. At zero box integrate the derivative of $|Y|^{7/4}$ to the peak, giving the interior slope $\ge4\max|Y|/7$ in magnitude at a zero of $\bar A$. These are lower bounds, not sampled maxima. **R15v4C3/P6, C4/P7:** retain the log qualifications. Subtracting the largest base sample then adding a large increasing offset reset at its endpoint can leave an unattained supremum. Adding $\cos\theta$ preserves the fourth zonal moment but leaves squared norm $1/3$ after even adjustments; it does not preserve general affine attainment.

## 3. Field and scale checks

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — conditional pass.** Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the stipulated smooth background, admissible state and gravitational trace only, [2–4] give

$$
(c,e,h_{\rm matter})/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right),
$$

with $d_B$ in $\hbar/(4\pi)^2$ units. Least nonempty ordinary content: one massless real scalar at coupling $1/6$, $c=\ell_P^2/(240\pi)$, $e=-c/3$. No positive mathematical threshold for nonzero net $|c|$ or speed. With minus twice inverse-metric variation, the conformal variation of the matter square action leaves $-12\alpha R\Box\psi$ under the volume integral, hence $\Delta h=-12\kappa\alpha$. From [2]'s displayed $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ subtracts $\ell_P^2/(360\pi)$ for one scalar. Zero net box assumes no other contribution. Compensated redistribution does not change the net law, nor is this a literal trace square. No EFT remainder, state realization or reduced-order exclusion follows.

**P05h.3, R15v7E1 — pass including the singular endpoint.** [17]'s improvement gives $\xi(3\Box\phi^2-R\phi^2)$ in the trace. The gradient square is $4(s-b^2u)\phi'^2$ and the angular part of a radial box is $-4u(b^2\phi')'$. Thus even the off-shell trace is affine. Minimal coupling gives $b^2\phi'=0$ by central regularity; a constant tail at a critical potential value propagates through all zero plateaus by equatorial uniqueness at positive radii. For positive coupling, on the last component, $Z''/Z=7q/(4b)+21P/(16b^2)$ gives $\xi\phi Z''+\phi'Z'+7\phi''Z/8=0$. Both $Z,Z'$ tend to zero at the starting point. Nonzero field there forces zero $Z$ by regular uniqueness. At a simple field zero the weighted derivative of $Z'$ is bounded by a constant times distance to power $1/\xi-1$ times the running maximum of $Z$; integration and division by the weight bound $|Z'|$ by a constant times that maximum. A short interval forces zero. At a genuine double zero $\phi''/\phi>0$ immediately inside, forcing decreasing flux from zero, impossible. With all three jets zero, (8) requires $\mathcal V'(0)=0$. At positive radius usual uniqueness applies; at zero the integrating factor is comparable to $s^{3/2}$, so integration of the Lipschitz right side divided by $4s$ bounds $|\phi'|$ by a constant times $\sup_{[0,s]}|\phi|$. This forces local then global zero. The on-shell factor $1-\kappa\xi\phi^2$ is exactly one in both cases; for positive improvement off shell $1/\sqrt{\kappa\xi}$ already zeros it. No division by that factor, no classification of general matter.

**R3 analogue, S10.1/.7 — simultaneous, global-frame tests.** I used $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$. At most one Hessian and four gradient products give ordinary coefficients 9, then 10 and 9; the two covariant derivatives add 16 then 20 connection terms, including differentiation of the frame multiplier in the second step. Dilation gives $\ell^{-2-i}$, not pointwise logarithmic or arbitrary-boost control.

* Rational spatial caps $(1,2,10,72,696)$ give ordinary caps $26,252,3036$, frame caps $26,1084,59124$, lower amplitude one at the center in unit lengths. At $10^6\ell_P$ both box prescriptions have $d=\ell_P$, tests at most $2.6\times10^{-11},0.001084,5.9124\times10^{-8}$. At $\sigma=1$, $b=1/2$, $\ell^2p=1/4$, $\ell^4\delta_sD/c=1/24,-1/3$ for $h/c=0,2/3$. Projecting first gives $5.5262\times10^{-29},-4.4210\times10^{-28}$ in inverse Planck area. At least one sample is as large in magnitude as a quarter of the absolute difference. Only the first **absolute difference** peaks at 1 by $(1+\sigma)^2\ge4\sigma$; for the second I get $5632/19683>0$ at 2. No maximum of $|D|$ inferred.
* Smooth and polynomial compact $-2$ walls: midpoint $b=-1$, $\ell^2p=-4,-315/64$, $q=0$; smooth axial $\ell^2R=208$, equatorial $\ell^2G_{00}=-24$. Both differences vanish there at zero box and square; $5/4$ gives about $23.9053,11.0093$ in $c/\ell^4$ units, samples only. The switch circle gives $\Re(1/\zeta)\ge2/(3\xi_{\rm tr})$ for transition coordinate $\xi_{\rm tr}$; the denominator is at least $\exp(-2)$. The quotient induction starts with $3\exp(2)<32$, and the geometric sum stays within $32^i$ after normalization. Fourth spatial chain sum $172<256$. Thus caps $6,118,3010$ times $8192^{2+i}$ respectively and common amplitude floor 104 give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Fixed nonzero subunit rescalings have their own slope floor. The polynomial is only $C^4$.
* Each fixed small bump, including the sign counterexample, passes by dilation since it preserves the center and tail with bounded compact jets. Power and log-modulated gaps have reciprocal derivatives of order $i$ decaying as $O(\sigma^{-\beta-i})$ and $O(\sigma^{-1-i})$; central slope floors $\beta,2$. For $1-\exp(-\sigma^2)$ use floor $2/\exp(1)$ at 1 and polynomial times exponential derivative bounds. Each passes for large enough fixed-shape dilation, not uniformly over shapes.
* The sine and chirp controls fail at every finite scale. The chirp fourth jet leads with **positive** $16\pi^4\sqrt{s}\cos(\pi s^2)$ despite decay through $j$. At unit length $dR(s,s)/ds=12(P+T)+8s(3pq+bj)$; the two axial spatial derivatives lead with $16\sqrt{s}\cos s$ and $128\pi^3 s\sin(\pi s^2)$ respectively. Thus $\mathcal R_1$ is unbounded even though $\sqrt{s}|p|$ and $s|q|$ are bounded in both cases, sufficient for bounded curvature amplitude. Small amplitude alone misses this failure.

**R5, S10d.** Every full wall has nonzero slope somewhere; the axial null contractions $\pm4p/\kappa$ of the total have opposite signs, independent of $\Lambda$. Timelike limits give NEC from WEC or SEC; DEC implies WEC. Failure means somewhere. Each row is separate when defined.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ specified by trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Unspecified extra affine-trace tensor | unknown | unknown | unknown | unknown |
| Minimal classical scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal Vg$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar unspecified | unknown | unknown | unknown | unknown |
| Positive improvement on shell $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square; constant fields with either potential sign vary the other conditions. $G-\kappa T^Q$ is a geometrized **residual**, not realized matter. Residual NEC would require $\kappa T^Q_{ll}\le G_{ll}<0$ in a violating direction, not a tensor norm bound. Conservation alone would not realize a source.

## 4. Domain, continuation and shortcuts

**R4/R6 analogues, R15v4P5, R15v7E1.** Bounded shift for §1 and temporal $t$ give bounded causal coordinate speed, hence finite-time spatial limits and Cauchy slices on the full domain. A finite time cut extends, and cutting even a complete case can cause finite affine endpoints. A flat plateau with zero additions passes the local trace and $G=0$ passes the four non-strict tests; extending to the full wall forces failure in the transition. Two angular samples per positive sphere can be fitted freely. No hemisphere or proper-map assumption here.

**P05b.12–12b — the $C^2$ iff survives.** From $\dot t=E-b\Pi$ and $\dot x=bE+(1-b^2)\Pi$ I recover both identities (9). On a finite affine interval under strict subunit shift, $\dot x,x$ are bounded and $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. The Euler–Lagrange force is $-2p\dot t\Pi(x,\mathbf y)$ on $(\dot\Pi,\ddot{\mathbf y})$. Outside the core $\mathbf V\cdot\mathbf y=1$ cancels it in $\dot\Pi_*$. The remaining two terms cost at most $|\dot x||\dot{\mathbf y}|/|\mathbf y|+3|x||\dot{\mathbf y}|^2/|\mathbf y|^2$. Inside, bounded $x$ gives compact spatial closure and positive minimum gap; velocities, accelerations and cutoff errors stay bounded even if the global derivatives blow up. The correction is $O(\sqrt{1+|\Pi|})$, absorbable into $|\Pi|\le2|\Pi_*|+C'$. Grönwall bounds all velocities then positions both ways. A $C^2$ profile on the closed half-line gives a $C^2$ metric through the spatial origin and locally Lipschitz geodesic flow. Neither a positive energy nor a causal norm was used. A geodesic from the open image to a boundary point in a convex normal neighborhood would contradict uniqueness and completeness in a proper connected same-dimensional $C^2$ extension.

Conversely reflect the first contact to $+1$. The rotation-fixed axis is totally geodesic. From the center $x=-E\lambda$, $E>0$, reaches the limiting coordinate $-a_c$ at $a_c/E$; local Lipschitz continuity gives $1-b(x^2)\le C(x+a_c)$ so $t\to\infty$. If $R_{ll}=-4E^2\partial_s(1-b)^{-1}$ stayed bounded, the reciprocal could not diverge on a finite interval. Unboundedness along a sequence excludes $C^2$ continuation of that geodesic even for tangency. For instance $b=1-(1-s)^2/(1+s)^2$ touches 1 at 1 without crossing; the reciprocal has a double pole. This does not prove a signed limit in general, achronality, or global inextendibility of an incomplete spacetime. A constant unit shift without the central zero is flat, complete.

**R15v8M1 — minor scope clarification, not a counterexample to (1) or the iff.** Explicitly restore “nonconstant §1 wall” at “Integral versus mean” and “bounded shift” at the Cauchy conclusion when quoting it separately. Under just the nearby relaxed completeness theorem's assumptions, $b\equiv0$ is nondecreasing and subunit, with a finite **zero** integral despite the stated strict negativity; $b(s)=s$ gives a right null curve $x=\tan t$ on $(-\pi/2,\pi/2)$, inextendible in the chart and missing later slices. The latter does not satisfy the subunit branch. The §1 hypotheses already exclude both examples; the issue is the change of scope within §5.3.

**P05b.6d, R15v7E3 — finite shortcut passes.** On the left for nondecreasing shifts, $dx/dt>b(s)-1\ge b(x^2)-1$ proves strict increase of the time-plus-integrated-gap calibration along timelike curves. This includes sufficiently small bumps by the compact slope margin. Reflect for decreasing subunit examples. On the right, solving the null quadratic for increasing $x$ gives derivative at most $1/2$ in squared transverse slope. Taylor's remainder in squared radius is at most $\epsilon^4 f^4\sup|Q''|/2$ per unit length. Integrating $Q'(x^2)f^2$ by parts separately on both halves gives the positive weights $f^2/(2x^2)-ff'/x$ against $Q(x^2)$; the center term vanishes by $Q(x^2)=O(x^2)$. A positive contribution on a fixed compact interval beats the scaled ramp cost; fix the ramp before shrinking the amplitude.

For the chirp the relative loss is at most $\pi^2/2^{7/2}<1$ up to one, then $2/[s(1+s)^{5/2}]<1$. Above one $b>1/4$. At $s=1/\sqrt2$ the scaled slope is below $3.82-3.14(2.414)+3.5<0$, unlike at zero. Using $\pi<22/7$ gives $|p|\le100/7$, $|q|\le12083/98$, $|Q''|\le52083/98<600$. For $N=8$ the two ramps cost $3/20$ after the half factor, the plateau gain is at least $7/40$, and the remainder in the bracket at $\epsilon=10^{-3}$ is at most $0.0096$. Section 7 gives the exact resulting savings. Adding $10^{-10}$ to the positive root makes the path timelike and leaves positive waiting time at fixed spatial endpoint since $|b|<1$. No assertion on the chirp's left line or on optimality.

**R15v5P1, P05b.8–10 — mean is not integral.** On the left $l=E(e_0-e_1)/(1-b)$, $R_{ll}=-4E^2F_*'/\ell^2$. Hence the integral is $-8EA_*(X)/\ell$, the mean $-4E^2 A_*(X)/(\ell^2X)$ where $X=Ea_\lambda/\ell$. Affine stretching rescales the fixed-segment integral inversely, the mean inversely squared. Divide by $\kappa$ only for the geometric total. Integrate $dH_*(v^2)/(2v)$, subtracting the central value to kill the boundary term at zero. Under monotonicity the tail integral on $[S,4S]$ dominates $H_*(S)/\sqrt S$, so convergence kills the other boundary term; necessity follows from nonnegativity. Conversely $H_*(X^2)=2XA_*(X)-2\int_0^X A_*(v)dv$. Thus $A_*/X\to a_*$ gives $F_*/\sigma\to a_*$ by averaging; in reverse each term of the first integration by parts contributes $a_*/2$ after division by $X$. The finite-mean equivalence needs no monotonicity or differentiation of asymptotics.

For powers, $A_*'=\beta(1+X^2)^{\beta-1}$: integrable below $1/2$, half inverse hyperbolic sine primitive at equality, $A_*\sim\beta X^{2\beta-1}/(2\beta-1)$ above. Mean tends to zero below 1, is $-4E^2/\ell^2$ at 1 despite divergent integral, diverges negatively above 1. The compact bump adds a bounded integral change. The log example has derivative between $2\pm\sqrt2$ yet subsequential gap ratios 1 and 3, so no limiting mean. For $F_*=\exp(\sigma^2)$ differentiation of $\exp(X^4)/(2X)$ gives leading $2X^2\exp(X^4)$, confirming the divergent mean even though full continuation and dilation hold. Global frame control does not bound the affine boost.

**Incomplete orbits.** At each $-2$ midpoint on the positive axis the Killing nonaffinity is $b_x<0$, giving future integrable affine increment $\exp(b_xt)dt$. Timelike crossings of that plane must decrease $x$, forbidding return. For the sine wall at $\sigma=\pi$ instead $b_x>0$ gives past incompleteness; two axial legs at speed $b+1/2$ and a slow arc on $\sigma=5\pi/2$ where $b=1-2/(5\pi)$ permit timelike return. The affine Ricci factors $4p\exp(-2b_xt)$ and $-4p\exp(-2b_xt)$ diverge respectively. These obstructions are geodesic-specific.

## 5. Primary comparisons and prior requests

Numbering follows v8, with [22–23] only for the log. I opened these primary passages. The [5] journal body was a subscription preview and is **unchecked**; I used the available journal appendix and the preprint body separately.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (3)–(8): constant velocity and $x=X_{\rm lab}-vt$ give $b=v(f_{\rm lab}-1)$, not a time-dependent conclusion.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and following count sentence: Weyl plus two-thirds box, negative Euler weight, Dirac rather than Weyl count.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b): box weight $b''_{\rm MV}-2b'_{\rm MV}/3$, separate gauge invariants, not full stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6),(9)–(10),(12)–(15); [HTML (6),(17)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus **covariant** variation, hence their $+12\alpha$.
5. **R15b addressed.** [Rodal, GRG 55, 134, 18 Nov 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9) Appendix A (A1)–(A5), [preprint](https://arxiv.org/pdf/2512.20738v1) (1)–(3),(9)–(12),(16),(18). His $G,r_1,I$ are $-R,J-R^2/4,C^2$, no extra quarter. Keep $f_{\rm lab,ti}=-vf_{\rm lab,Xi}$, so $v(vf_{\rm lab}f_{\rm lab,Xi}+f_{\rm lab,ti})=bb_{xi}$. The last negative groups of (A5) including prefactor give $-(4wq)^2-16uwq^2=-16swq^2$. The tanh shape lacks exact plateaus. The zero-box projection is close algebra; arbitrary box needs the endpoint argument.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15) and discussion after (18): constant-speed invariant expressions and plots, not a general projection bound.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach equation, not a squared term in the trace.
8. **R15v4P9 addressed.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14): relabel $z$, $vf_{\rm lab}'/\sqrt{s}=2p$; covariant $G_{01}=2p$, mixed $-2p$ on axis. At the changing interval's mean-value slope, equatorial density $-sp^2$ obeys the stated bound; axial longitudinal eigenvalues $\pm2ip$ and real transverse block give type IV. Elimination gives $2p[(v^0)^2+(v^1)^2]=0$, impossible for nonzero time component. Neither point need be the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 at and after (7.6), §7.4 (7.30)–(7.34) and ensuing observer argument: distinguish Alcubierre NEC precedent from the broader localization/return premise.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 “Axis of motion cut” referring to Fig. 6a,c: particular type-IV profile, not a plateau theorem.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) starts with circular blocks before the diagonal result (3.50)–(3.53).
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and following sentence: conditions throughout, not merely on axis. In Appendix A's order the wedge coefficient is $\varrho^2(1-b^2+2b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23),(25)–(29): short sampling and approximate thickness/energy, not an exact trace.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional prescription; (23)–(24) test freely falling divergence, unlike singular-coordinate components (21)–(22).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and discussion: leading cancellation and dynamical white-horizon growth in reduced dimension.
16. **R15e, R15M1/P2 addressed for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): four bilinears give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos2\theta_{\rm KF})$, twice the final line. With $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both positive prefactors preserve signs. Shared-phase numerators $a^2\mp a$ have opposite signs for $0<a<1$; continuity gives neighborhoods, cosine cancellation gives period integral $2\pi a^2/(1+a^2/2)$. No stress normalization or curved source follows.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): classical inverse-metric variation, $(-\Box+m^2+\xi R)\phi=0$ and improvement used above; general potential changes the algebraic and field-derivative terms, not the improvement. No import of an Einstein-static state.
18. **R15v7P1 addressed in [18–20].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8, speed equation and equation below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ is conserved; for left travel this gives $E/(1-b)$. His stationarity test requires timelike flow of the Killing time, stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (1)–(7) and following sentence: regular comoving tetrad; lab-static requires $|vf_{\rm lab}|<1$ in light units, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) §III (4)–(9): even transverse profile in $2+1$, their velocity $-b$ and conserved quantity $-E$. They already get logarithmic time at finite affine approach to a simple crossing, not all-geodesic transverse control or the degenerate-contact argument.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) pp. 2,6, (2.1)–(2.3), Theorems 2.1, 3.2: bounded positive lapse away from zero, bounded shift and complete uniformly lower-controlled slices for global hyperbolicity; additional time-integrable lapse-gradient and extrinsic-curvature majorants suffice for future causal completeness. The latter curvature requirement fails for the stationary nontrivial walls.
22. [Ayón-Beato et al.](https://arxiv.org/html/hep-th/0505086v1#S1.E2) HTML (2)–(4): vanishing improved stress on Minkowski space, stronger and different from the imposed field equation.
23. [Abellán–Bolivar](https://arxiv.org/pdf/2305.03736v1) (3)–(8): shift points along $dr$, not a fixed Cartesian direction.

**S05d/.5/.7:** appendix separation preserves the bundled root. **R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** derivative caps, angles, phase, flux and coefficients are distinguished; numbered comparisons retained. **R15v5E1/C1, R15v7E2:** cap squares parenthesized, old nested cases gone; I counted 54 paired displays with no adjacent nonblank prose. **R15v6E1 / final rendering remains open**; this is a source check, not a target math-rendering test. **R7/S10a/.2:** decline FRW merger, different reduction. **R9/S10c/.3/.10:** scoped mathematical physics, not propulsion or a replay method. **S10.9, S11a/a.1, S11b/b.1/b.2:** cosmology, Jordan-frame and reduction-of-order comparisons are not premises here; unchecked, no sibling clearance.

## 6. Exact proof scope and release gates

**R1, S05a.6/.6, S10.4, S12b — verified inputs, replay open.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) returned anonymous HTTP 200 with matching local hashes. All seven inputs match both [checksums](../proofs/alcubierre-mode-trace/SHA256SUMS) and [receipt](../proofs/alcubierre-mode-trace/receipts.json). I also used only read-only `proof_status` for `alcubierre-mode-trace`: intact, verified; stripping numbered prefixes and restoring one final LF gave exact public bytes for both files.

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`; [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. Identical first 73 lines, corresponding types at 75–88 and 260–273. `Wall` uses two-sided jets through zero, decay only through $j$; `riemSq`, `ricSq`, `scalar`, `boxR` (including $8uA'$ and both subtractions) and `residual` agree with (2)–(4) and affine extras. `density` is geometric, `restPossible` only the real block test, `mode` only a scalar. Challenge's `sorry` is the specification. Main 76–122, 132–162, 165–190, 192–210, 214–277 prove endpoint pinning/drop, unit plateaus, same-phase signs and integral positivity, shared changing-interval witness, then coefficient-dependent sign and assembly. Not a tensor proof, exact period value in the conclusion, state, type classification, or §§4–5.
* [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f529326` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607`: Mathlib resolved, requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, `inputRev` tag `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
* Live ledger, Dec 11 UTC: creation 23:38:52 → partial 144/145 at 23:40:34/58 → strategy refuted 146 at 23:41:38 (not a disproof) → proved 147 at 23:42:16, zero errors/sorries → **plain 114**, 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, both bindings matched. Receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` reports matched sidecar. Both public source histories begin at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) Dec 12 09:11:40 with the same hashes, not separate public statement then proof. The export alone does not authenticate the internal chronology. Historical raw attempts, checker environment and cache are internal-only, not replayable from this export. Preserve the [manifest warning](../proofs.md); require clean comparison on unchanged inputs recording actual package/checker revisions, warnings, output and exit. No new proof job, replay or paranoid check here.

**S05a/.1, R15v4C1/P3 — derivation supplied, artifact open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v3. Static inspection only. Lines 171–479 differentiate before meridian restriction, transform all slots and test contractions, box, axial and projected identities. Lines 480–516 mix exact wedge and floating benchmark/phase probes; 520–628 check weighted algebra and one jet, not endpoints or uniqueness; 631–736 include exact polynomial integrals but only two floating chirp samples, not general minimax or limits. The script needs both sources. Disabled assertions still permit success messages: fix guard and inaccurate all-exact, macroscopic, integral and asymptotic labels, then rebind and independently check the changed artifact. The manuscript warning alone cannot change executable behavior.

**S12a/S10.5:** this supplies correctness only; require a distinct same-digest physics review with its own attached calculation. **R8/S12c:** obtain the original six-draft assessment for authentication and require a human QFT-on-curved-spacetime specialist on admissible states, subtraction, source split, scales and omitted terms before submission. No blanket approval.

## 7. Independent runnable calculation

I ran the following two original blocks separately in isolated JavaScript eval (Bun 1.5.0). Exact standalone invocation for each: `bun -` with that block on stdin. No imports, files or evidence code. These are integer calculations, **not Lean**.

First block: signature $-+++$, unit lengths, local polynomial $b=-1+t_j+2t_j^2+3t_j^3-t_j^4$, $t_j=s-9$, not a global wall. I form lower coordinate curvature directly from metric second derivatives and products of first-kind Christoffels. The induced inverse metric on six antisymmetric pairs gives $I$ by four times a matrix-square trace; the mixed Ricci matrix gives $J,R$. To obtain the box independently I evaluate this scalar after shifting one spatial coordinate by $10^{50}$ and recover signed linear and quadratic Taylor coefficients from successive base digits. Exactness: at these integer nodes a unit formal displacement gives coefficient absolute sums at most $7$ for $t_j$, $3536,1842,718$ for $b,p,q$ respectively. Thus the inverse metric costs under $2\cdot10^7$, the first-kind symbols under $3\cdot10^8$ and lower curvature under $6\cdot10^{25}$ per component (16 products per half). The scalar costs under $256(2\cdot10^7)^2(6\cdot10^{25})<10^{44}$, far below half the base. The halves are exact because spatial first and second metric derivatives are even here. At $u=0,1,4,9$ the last node checks the quadratic interpolant. Columns are $R,3C^2,E_4,B$; $T=-4$, $\mathcal F'=1144$ predict the final row of coefficients. The last calculation integrates the cubic ramp's derivative square with denominator 60, subtracts the Taylor allowance from the plateau gain and pays for the added slope; the printed integers are guaranteed time savings in units $10^{-12}$, not optimal travel times.

```js
{
const V=[0,1,2,3], sum=f=>V.reduce((a,i)=>a+f(i),0n), id=(i,j)=>BigInt(i===j);
const pairs=V.flatMap(i=>V.filter(j=>j>i).map(j=>[i,j]));
function point(X,full=false){
  const t=sum(i=>X[i]**2n)-9n;
  const b=-1n+t+2n*t*t+3n*t**3n-t**4n,p=1n+4n*t+9n*t*t-4n*t**3n,q=4n+18n*t-12n*t*t;
  const inv=(i,j)=>i&&j?id(i,j)-id(i+j,2)*b*b:i+j?-b*id(i+j,1):-1n;
  const w=i=>2n*p*X[i], H=(i,j)=>i&&j?2n*p*id(i,j)+4n*q*X[i]*X[j]:0n;
  const D=(i,j)=>2n*b*id(i+j,0)-id(i+j,1);
  const d=(i,j,k)=>D(i,j)*w(k);
  const h=(i,j,k,l)=>D(i,j)*H(k,l)+2n*id(i+j,0)*w(k)*w(l);
  const G=(i,j,k)=>(d(i,j,k)+d(i,k,j)-d(j,k,i))/2n;
  const part=(i,j,k,l)=>(h(i,l,j,k)+h(j,k,i,l))/2n+sum(a=>sum(c=>inv(a,c)*G(a,i,l)*G(c,j,k)));
  const R=(i,j,k,l)=>part(i,j,k,l)-part(i,j,l,k);
  const ric=V.map(j=>V.map(l=>sum(i=>sum(k=>inv(i,k)*R(i,j,k,l)))));
  const M=V.map(i=>V.map(j=>sum(k=>inv(i,k)*ric[k][j]))),S=sum(i=>M[i][i]);
  if(!full)return S;
  const J=sum(i=>sum(j=>M[i][j]*M[j][i]));
  const P=pairs.map(([i,j])=>pairs.map(([k,l])=>pairs.reduce((a,[m,n])=>a+
    (inv(i,m)*inv(j,n)-inv(i,n)*inv(j,m))*R(m,n,k,l),0n)));
  const I=4n*P.reduce((a,row,i)=>a+row.reduce((r,z,j)=>r+z*P[j][i],0n),0n);
  const step=10n**50n,digit=n=>(n%step+3n*step/2n)%step-step/2n;
  const box=sum(i=>{
    if(!i)return 0n;
    const v=(point(X.map((x,k)=>x+step*id(i,k)))-S)/step;
    const g=digit(v),f=digit((v-g)/step);
    return 2n*(inv(i,i)*f-id(i,1)*b*w(i)*g);
  });
  return [S,3n*I-6n*J+S*S,I-4n*J+S*S,box];
}
const rows=[[0,0,3],[1,2,2],[2,1,2],[3,0,0]].map(a=>point([0n,...a.map(BigInt)],true));
const [a,m,n,z]=rows, top=V.map(i=>{
  const b=n[i]-4n*m[i]+3n*a[i];
  if(b%12n||z[i]-a[i]!==9n*(m[i]-a[i])+6n*b)throw Error('quadratic');
  return b/12n;
});
console.log('equator',a.join(' '),'axis',z.join(' '),'u2',top.join(' '));
const ramp=[0n,-6n,6n],sq=ramp.flatMap((x,i)=>ramp.map((y,j)=>x*y*(60n/BigInt(i+j+1)))).reduce((x,y)=>x+y);
const save=1000000n*(7n*60n*8n/40n-sq)-9600n*60n*8n;
console.log('saving / 1e12',String(save/480n),'after slope',String(save/480n-3200n));
}
```

Observed:

```text
equator 14 -56720 1168 44888 axis -220 48400 16 -35464 u2 0 256 0 -4576
saving / 1e12 15400 after slope 12200
```

Second block: unit polynomial transition $Y'=630\xi_{\rm tr}^4(1-\xi_{\rm tr})^4$, $Y(0)=0$. Flat endpoints remove the integrated flux. Convolution and denominator $33!$ give respectively $\int\bar T^2,\int\bar A^2,\int\bar K$ at $r_\gamma=-4/75$ for any box ratio.

```js
{
const slope=[0n,0n,0n,0n,630n,-2520n,3780n,-2520n,630n],mul=(a,b)=>{let c=Array(a.length+b.length-1).fill(0n);a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]+=x*y));return c};
const Y=[0n,...slope.map((x,i)=>x/BigInt(i+1))],T=mul(Y,slope.slice(1).map((x,i)=>x*BigInt(i+1))),P=mul(slope,slope),A=T.map((x,i)=>8n*x+6n*P[i]);
const den=Array.from({length:33},(_,i)=>BigInt(i+1)).reduce((x,y)=>x*y),gcd=(x,y)=>y?gcd(y,x%y):x;
const sq=a=>mul(a,a).reduce((x,y,i)=>x+y*den/BigInt(i+1),0n);
for(const [n,d] of [[sq(T),den],[sq(A),den],[400n*sq(T)-4n*sq(A),75n*den]]){
  const g=gcd(n,d);console.log(`${n/g}/${d/g}`);
}
}
```

Observed:

```text
1030323504/73465381
68274476256/73465381
2726107776/108037325
```

## 8. Separate log-only assessment — not v8 or receipt 114

**[P05h.4–7](../../logs/20261231T020002Z.md#negative-curvature-coupling-on-a-stationary-wall) — supported under the smooth-wall, single real stationary radial $C^2$ field, $C^2$ potential and constant $\xi<0$ hypotheses.** **.4:** At either finite wall endpoint nonzero field contradicts zero initial data for the regular $Z$ system. A zero field jet through order two forces $\mathcal V'(0)=0$ and global zero by the equatorial argument of §3, including at the origin. Simple or double field zeros make the system for $(Z,t_b Z_{t_b})$ in log distance $\log t_b$ bounded-coefficient since $t_b\phi_{t_b}/\phi$ and $t_b^2\phi_{t_bt_b}/\phi$ are bounded. Its nonzero interior data require a polynomial lower bound toward the endpoint, incompatible with a smooth flat wall there. Finite accumulation of endpoints forces the three vanishing field jets by Rolle twice. Thus a nonzero solution starts at the center without a zero plateau. **.5:** Its slope $d_0=\mathcal V'(0)/6\ne0$. For wall order $n_b$ and field order $m_\phi$ I obtain $4m_\phi(m_\phi-1+2n_b)+\xi(14n_b^2-8n_b)=0$, hence $\xi=-4/(7N_b-4)$ at central order $N_b$. A double zero requires $N_b=(7n_b^2+4n_b+4)/(7(2n_b+1))$; multiplying the numerator by four modulo $2n_b+1$ gives 15. The only positive candidates $1,2,7$ give $15/21,40/35,375/105$, none integral. **.6:** Differentiating $|b|^{-2\xi}(b^2\phi'+2\xi bp\phi)$ leaves $(\xi/2-4\xi^2)|b|^{-2\xi}P\phi$. Orient the field positive from the left. The flux starts at zero even if $|b|^{2\xi}\phi$ diverges, becomes strictly negative, and cannot return to zero at a finite right endpoint while the field stays positive. At infinity bounded $|b|^{2-4\xi}$ forces at least linear decrease of the transformed field, also impossible. The first interior node has negative slope. **.7:** For the rational family $A\ge0$ through $3/8$, excluding return by then. At return $(6-2b^2-8sp/b)\phi'=6d_0>0$, whereas multiplying the bracket by $(1+\sigma)^2$ gives $-2+4\sigma+(6-2L^2)\sigma^2$, increasing and already nonnegative at $3/8$ for $0<L^2\le11/9$. This contradiction includes equality, not sharpness or existence at other resonances. Each fixed such rational shape passes all three frame tests by dilation (central slope floor $|L|$); above unit amplitude finite contact still obstructs completeness. For negative coupling the effective factor is at least one, equal to one at a node; zero solution has the constant-potential row of §3 when $\mathcal V'(0)=0$. No priority or quantum conclusion from [22–23].
