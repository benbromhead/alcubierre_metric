<!-- review: correctness 726fe04e0849d63bd7c753f5499547668f9a507e44e7c80ba5455615405b9b96 -->
# P05 / R15 · v11 · independent adversarial correctness review

## Abstract

**Support the scoped theorem and the v11 additions; HOLD external submission.** Agent correctness review, not peer review. I measured 88,530 bytes for [v11](radial-trace-obstruction.md), SHA-256 as above. For the four-dimensional constant-speed, comoving time-independent, unit-lapse, flat-slice metric with one axial shift radial in squared radius, I find no counterexample to the signed angular obstruction under §1's endpoint and derivative conditions. This excludes a prescribed **exact** trace with nonzero constant Weyl coefficient and affine extras, not general matter or a controlled approximate solution.

For one real conformal scalar, zero net box term and $b=\sigma/(1+\sigma)$ at $\sigma=1$, $\ell=10^6\ell_P$, I get $5.5262\times10^{-29}\ell_P^{-2}$ for the projection but $3.125\times10^{-13}\ell_P^{-2}$ for the constant-source endpoint floor. The three global frame tests are below $0.002$. Varying the constant **and** the net box gives a sharp full-sphere cost of $1.43495\times10^{-14}\ell_P^{-2}$ outside the one-percent regime. Within that regime the global floors $0.61583/\ell^2$ and, with zero tail error, $0.92913354/\ell^2$ survive. My separate integer calculation supports the tighter log-only results too. Missing clean replay, publication checks, artifact safeguards, full journal comparison and human review still matter.

## 1. Evidence and notation

I compared the assigned draft with the original repository's v10, SHA-256 `890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f`. I used the earlier adverse reports, including [16](radial-trace-obstruction.review16.md) `0a6e0a231d0cadb6` and [17](radial-trace-obstruction.review17.md) `6395214ac725902d`, not a new parallel report. Other original evidence (digest prefixes): [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a2`, [003](../../logs/003-review-requests.md) `f7b883ed06451fad`, 1 January [09 UTC](../../logs/20270101T090003Z.md) `886583138e147344`, [10 UTC](../../logs/20270101T100003Z.md) `16fbb71e04f851fc`, [11 UTC](../../logs/20270101T110003Z.md) `b84e70d324a97642`. A historical recommendation is not closure.

**R15v8E4, v9E2, v10E2.** I retrieved the anonymous [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), hashed each raw draft and checked all 17 public [reports at v10](https://github.com/benbromhead/alcubierre_metric/tree/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers) against the originals. UTC, commit → SHA-256 prefix:

- 12 Dec 2026: 05:42:53 `09bb91e9` → `8156af88ce9a` (1–3, minor then holds); 19:14:16 `fdf8f323` → `a7debb750657`; 21:11:06 `916d338a` → `176cf8248485` with script. No v2/v3 pair inferred.
- 28 Dec 09:23:30 `a7c6805a` → `8ef1579d79e3` (4–5); 29 Dec 00:18:35 `b9f894f9` → `25c607d4403c` (6–7); 19:19:31 `b3d5cd40` → `4f92fd7a2468` (8–9); 30 Dec 11:21:38 `a9265d9a` → `076731c38459` (10–11).
- 31 Dec 02:23:09 `c4791a83` → `178eda6beb7c` (12–13); 17:46:12 `257141fc` → `ab351795deb1` (14–15); 1 Jan 2027 09:19:25 `30e801a9` → `890e812636c6` (16–17). Immediate parents `d0988fe5`, `bb2b9a66`, `dc8537a9` retained v7, v8, v9 respectively. Holds through v10. **V11 is local evidence**; public immutable bytes, parent and pair not checked.

| Symbol | Meaning in this report |
|---|---|
| $s,u,w,z_*,\ell,\sigma,\eta$ | Squared radius, squared axial coordinate, $s-u$, $u/s$, wall length, $s/\ell^2$, $\sigma/(1+\sigma)$ |
| $b,L,p,q,j,k$ | Shift, tail and four successive derivatives in $s$ |
| $T,P,U,A,F,\mathcal F$ | $bq,p^2,4bp+2sP,8T+6P,bp+2(T+P)u,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar, Riemann and Ricci contractions, Weyl square, Euler scalar, box of scalar |
| $D,D_\gamma,\delta_s,m,n$ | Scalar residual, same with literal square, endpoint sum minus twice midpoint, affine intercept and slope in $u$ |
| $c,e,h,\gamma,r_\gamma,\tau,K$ | Area coefficients on Weyl, Euler, box and literal square; $\gamma/c,h/c,2\delta_s D_\gamma/(cs^2)$ |
| $Y,W,\eta_{\rm hit}$ | Normalized transition, squared-radius width, terminal hit threshold |
| $G_{ab},G_N,\kappa,\ell_P,\alpha$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ and finite matter-action coefficient |
| $N_s,N_D,N_v,d_B$ | Real scalar, Dirac and Maxwell counts and matter box weight |
| $\phi_*,\xi_*,\mathcal V,N_b,Z_b$ | Classical scalar, improvement coupling, potential, wall power, $\lvert b\rvert^{7/4}$ |
| $R_0,Q,B_0,a_C,b_H,m_0$ | $\ell^2R,\ell^4(C^2-E_4/3),\ell^4B,c/\ell^2,h/\ell^2,\ell^2m$ |
| $d,\mathcal R_i,D_y,M,b_0$ | Largest Planck or absolute coefficient square-root length, frame derivative suprema, unit meridian derivative component, rational first norm in wall units, one-percent upper box fraction |
| $X_i,H,v_y$ | Cartesian wall-unit positions, $1+\sum X_i^2$, transverse fraction $y^2/H$ |
| $E,\lambda,l,\Pi,\mathbf y,\mathbf V$ | Killing energy, affine parameter, left null tangent, longitudinal frame momentum, transverse position and cutoff vector |
| $Q_*,F_*,H_*,A_*,X_*,\beta$ | $b/(1+b)$, inverse left gap, increment from center, integrated derivative, dimensionless axial cutoff, gap exponent |

## 2. Reduction, sign and counterexamples

**R15a, S05b, S05b.2/.2 — supported.** In [1] translating $x=X-vt$ gives $b=v(f-1)$, not $vf$. The coframe $dt,dx-bdt,dy,dz$ gives $[e_0,e_i]=-b_i e_1$. In the commutator defining curvature one must subtract this bracket **once**. Koszul with the constant frame metric gives the manuscript's symmetric spatial coefficients and skew time coefficients. Before rotation, for transverse $a,f_\perp$ and spatial $i$ I obtain

$$
\begin{aligned}
R_{0101}&=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,&R_{010a}&=-bb_{xa}/2-b_xb_a,\\
R_{0a0f_\perp}&=-3b_ab_{f_\perp}/4,&R_{1a1f_\perp}&=-b_ab_{f_\perp}/4,\qquad R_{0i1a}=b_{ia}/2.
\end{aligned}
$$

Thus $R_{0313}=p$ even on the meridian. Contracting with $-+++$ gives $R=U+uA$, $G_{00}=-wP$, $E_4=16P+32pqw$. The bivector sum counts diagonals four times, off-diagonals eight times and odd-time squares negatively. The $u^2$ coefficients of $I,J$ are respectively $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$; the bare $q^2$ terms cancel. This leaves $16T^2/3$ for Weyl, not nonnegativity of the invariant (unit equator: $-11/12$). Unit volume density and time independence give $B=\Delta R-\partial_x(b^2\partial_x R)$, with mixed spatial term $8uA'$ and quadratic coefficient $-4\mathcal F'$. My §7 instead traces the twice covariantly differentiated curvature for the benchmark.

Since $\delta_s(u^2)=s^2/2$, (5) follows. If $A\ge0$ then $(bp)'=A/8+P/4\ge P/4$; a nondecreasing function pinned to zero at both ends forces $p=0$, contradicting $L\ne0$. Thus $T<-3P/4$ somewhere. Failure everywhere forces $(ch\mathcal F)'\ge4c^2T^2/3$, impossible by the same endpoint test. No continuity or integration of $k$. On the unit rational sphere $A=-5/8$, $\mathcal F'=9/32$ and $\delta_1D=(2c-27h)/48$. At $h=1$ both unit signs of $c$ give negative values; $h=2c/27$ erases the sample. The scalar drop is not necessarily the witness. Plateaus defeat pointwise strictness; $c=e=h=0$ allows affine cancellation; a free quadratic addition defeats the projection even for nonzero $c$.

**S05c, S05c.1/.4, R15v4C2 — analytical pass.** A literal $\gamma R^2$ adds $r_\gamma A^2$ to $K$. Removing 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Hence negative somewhere through $-1/12$ from below, positive somewhere from $-4/75$ up (use (1) for nonnegative ratios), including equality. At zero box the positive interior maximum of $|b|^{3/4}|p|$ gives $A=0,K=3P^2$. In the gap use only the last nonzero component. The weighted logarithmic derivative $\mu p/b$ cancels the $A'$ terms; setting $3J_\mu=96r_\gamma-4\tau\mu(6+8\nu)$ kills the mixed term, leaving $B_\mu=36r_\gamma-24\tau\mu\nu-\nu J_\mu$ in (6). Flux limits vanish even for fractional powers. Negative $\tau$ gives two positive diagonals at $\mu=1/8$; positive $\tau$ allows eliminating $C_\mu$. Double cancellation plus either weak sign forces zero flux. The matrix equation then transports $(T,P)$ by the invertible exponential of a constant matrix times $\log|b|$, without dividing by $p$; the finite nonzero tail and vanishing jets force $p=0$, impossible. The $5/4$ identity leaves $3P^2$ even on the two-sign boundary.

For the bump, control through jet three preserves the unique simple $A$ zero, while $\Delta k=-24$ changes $4\mathcal F'$ by $-768(3/11)^3$ there. The new base value is $36(8/11)^8-768(3/11)^3<0$. On $s\ge2$ the scaled numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$. Only on the remaining compact set is a positive minimum of $A^2$ needed; use jets at zero. Thus universal positive sign really fails, not noncancellation.

**S05c.2, R15P1.1 — supported.** Alternation of $8z_*^2-8z_*+1$ attains the three-weight lower bound $|\delta_sD_\gamma|/4$ on the continuous sphere, even at zero. With $C^4$ flat joins the scaling is $L^4/W^4$ for $K$, the reciprocal weight integrates to $1/(s_1s_2)$ and no affine integrability is needed. From $\int\bar T=-\int\bar P\le-1$, the endpoints $64/75,16/3$ interpolate with slope 84, and the negative branch retains $4r_\gamma$. For $L=-2$ and nonnegative ratio the floor is $64|c|/(3\ell^4)$. Absence of a hit would bound displacement by $\eta_{\rm hit}/2$; at the hit $|\bar A|\ge3\eta_{\rm hit}$ and $Y^{-2}\le4$ through the final segment. Two integrations cost at most one threshold in the quadratic allowance, giving $2|\tau|\eta_{\rm hit}$. At zero box integrate the derivative of $|Y|^{7/4}$ to its maximum, then use the interior product maximum. **v4C3/P6 and C4/P7:** retain supremum, not attainment for arbitrary offsets (cancel the largest sample then add a large increasing positive offset reset at the endpoint). A fourth zonal moment alone does not guarantee an even fit: adding $\cos\theta$ leaves that moment unchanged but costs mean square at least $1/3$.

## 3. Physical conditions and v11 quantitative changes

**R2, R15P1, v4P4, v9P1, S05.3/.8, S10b/.6 — conditional pass.** Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. Under the smooth, admissible-state, free massless prescription without background gauge terms [2–4],

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B).
$$

This uses $\kappa\hbar/(4\pi)^2$. Minimum ordinary content: one real scalar at $1/6$, $c=\ell_P^2/(240\pi)$, $e=-c/3$ (not a general mixture). No positive mathematical speed or coupling threshold beyond $c\ne0$. Under $\delta g_{ab}=2\psi g_{ab}$ the homogeneous terms in $\delta(\sqrt{-g}R^2)$ cancel, leaving $-12\sqrt{-g}R\Box\psi$. Minus twice inverse-metric variation thus gives $\Delta h=-12\kappa\alpha$ for a positive matter-action coefficient. Starting with Duff's displayed $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero assumes no other box contribution. Moving a term with compensation cannot tune that net law. No state existence, reduction of order, or omitted-term bound follows.

**R15v8P1, v9M1/P2, v10C1/C2 (P05g.24–25) — addressed.** Set $n=\gamma=0$, $e=-c/3$, so $Q=2\ell^4(I-J)/3$. At $\sigma=1$, equator, midpoint and pole give $(R_0,Q,B_0)$ equal to $(5/8,-7/12,-5/2)$, $(5/16,-23/48,27/32)$ and $(0,-1/3,29/8)$. Half the absolute endpoint gap is $|5-2a_C-49b_H|/(16\ell^2)$. The free-affine optimum is $|2a_C-27b_H|/(192\ell^2)$, only $1.38155\times10^{-29}\ell_P^{-2}$ at the zero-box benchmark. Saturating its triangle bound requires equal endpoints opposite the midpoint including the zero case. Equal endpoints suffice by centering; thus **every** such constant fit requires $5=2a_C+49b_H$, forcing amplitude at least $5/51$. At zero box $a_C=5/2$ does work, but not weakly.

The weights $(-89,196,-107)$ annihilate the constant and box and give $(45/8,-19/3,0)$; divide by 392. Endpoint equalization followed by centering saturates the lower bound because the alternating quadratic stays inside its nodal range. The benchmark optimizer has $b_H>0.10$. Requiring zero cost adds $2a_C=27b_H$, giving $a_C=135/152$, $b_H=5/76$, $m_0=a_C/3-29b_H/8=35/608$. I checked cancellation at **all angular controls**; no other spheres follow. The zero-box projection magnitude peaks at one by $(1+\sigma)^2\ge4\sigma$; at $h=2c/3$ its signed value in $c/\ell^4$ units moves from $-1/3$ there to $5632/19683$ at two. Not extrema of the residual.

**R3 analogue, R15v9E1/E3/E4, v10P1 (P05g.26), S10.1/.7.** Test $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ together, using the global frame amplitude and the largest Planck or absolute coefficient square-root length. Rational mixed Hessian eigenvalues in wall units are $p,(1-3s)/(1+s)^3$ of modulus at most one. The axial electric entry interpolates between magnitudes bounded by $6\eta(1-\eta)^2\le8/9$, other electric and spatial slots cost at most $2\eta(1-\eta)^2$ or $3sp^2$. Equality at the origin gives $\ell^2\mathcal R_0=1$. Ordinary derivative caps $(26,252,3036)$ and 16 then 20 connection terms give $\ell^3\mathcal R_1\le1084$, $\ell^4\mathcal R_2\le60000$. Thus the zero and Duff-box examples pass at $(10^{-12},\le.001084,\le6\times10^{-8})$.

At $(0,y,0)$ the direction-2 connection exchanges time and axis with coefficient $yp$, so the two slot corrections **add** $4y^3p^3$. At $63/200$, $D_y=(\nabla_2\mathrm{Riem})_{0212}=-2.26130664999\ldots$ in wall units. Thus $|b_H|<(.01/2.26130664)^2<.000019556048$ is necessary. For $0\le a_C\le10^{-12}$ and one global constant, the two axial fractions $.18,.695$ give half-gap above $(1.232098875-2.108\cdot10^{-12}-21.761\cdot.000019556048)/2>.61583$. The compactified rational jets give $U=O(\sigma^{-2}), A=O(\sigma^{-3})$ in wall units, gaining one inverse power per derivative. With $u,w\le s$, (3) is $O(\sigma^{-4})$ and (4) $O(\sigma^{-3})$ uniformly. Thus zero tail error forces **net** $m=0$. The axial point $.17981635$ gives $(.92952652192\ldots,-2.1254704471\ldots,-20.095001854\ldots)$, and even the rounded lower estimate $.92952652-3\cdot10^{-12}-20.09501\cdot.000019556048=.929133541016879\ldots$ clears $.92913354$. These are samples bounding suprema. A free radial offset evades the two-point comparison; the sine tail defeats the general tail inference.

**Other simultaneous tests.** Dilation scales frame norms by $\ell^{-2-i}$ for fixed shapes. Smooth and polynomial compact $-2$ transitions at $3/2$ have unit slopes $-4,-315/64$, $q=0$, zero projection for zero box and square, curvature floor 104. Smooth axial $R_0=208$, equatorial $\ell^2G_{00}=-24$. The switch circle gives reciprocal real part at least $2/(3\xi)$, quotient induction starts at $3\exp(2)<32$, fourth chain sum $172<256$. The resulting $6,118,3010$ caps times $8192^{2+i}$ suffice at $10^{18}d$; subunit rescalings need their own nonzero slope floor. Polynomial only $C^4$. Fixed powers have floor $|L|N_b/2^{N_b+1}$; bump, tangency and cut chirp have central floors $1,5,1$; inverse-gap powers and log example have $\beta,2$, exponential has $2/\exp(1)$ at one. All have bounded spatial jets through four, so sufficient dilation works individually, not uniformly or over boosts; finite contact persists. The sine and uncut chirp fail at every fixed dilation: axial spatial derivatives of $R$ lead with $16\sqrt s\cos s$ and $128\pi^3s\sin(\pi s^2)$ respectively. Four phase derivatives in the chirp give $16\pi^4\sqrt s\cos(\pi s^2)$ to leading order while the first three decay.

## 4. Sources, causal domain and extensions

**R15v7E1 (field), v8E2/E5.** By [17] improvement contributes $\xi_*[3\Box\phi_*^2-R\phi_*^2]$ to the trace. Both the kinetic square $4(s-b^2u)(\phi_*')^2$ and radial box with angular term $-4u(b^2\phi_*')'$ are affine off shell, even for sums. Conservation and realization are separate. In (8) minimal coupling pins $b^2\phi_*'$ to zero; equatorial uniqueness propagates a critical constant from the nonzero tail. For positive coupling I recover $\xi_*\phi_*Z_b''+\phi_*'Z_b'+7\phi_*''Z_b/8=0$ after the last shift zero, where both initial data for $Z_b$ vanish. Nonzero field gives regular uniqueness. At a simple field zero the weighted flux derivative is bounded by distance to power $1/\xi_*-1$ times the running maximum of $Z_b$; integrate, divide by the weight, integrate again to force local zero. A quadratic zero makes the flux decrease from zero. Thus the field jets through order two vanish there, requiring $\mathcal V'(0)=0$. At the center the integrating factor comparable to $s^{3/2}$ gives $|\phi_*'|\le C\sup|\phi_*|$ locally, sufficient even for the singular equator.

For negative coupling restrict to one squared-radius $C^2$ field, one $C^2$ potential and $b=L\eta^{N_b}$. The leading angular coefficient $L^2(14N_b^2-8N_b)$ forces central zero. Nonzero solution requires nonzero central slope by the preceding uniqueness argument. Expanding $N_b/[\sigma(1+\sigma)]$ in the reduced angular equation fixes $\xi_*=-4/(7N_b-4)$ and the second-to-first derivative ratio $N_b(2+7N_b\xi_*)/(N_b+1)$. The equator requires ten times that ratio for $\ell^2\mathcal V''(0)$. Reflect the potential too when orienting the field. The expanded flux starts at zero and its derivative has factor $\xi_*/2-4\xi_*^2<0$ while the field is positive. Bounded outer weight forces a return, simple by angular uniqueness. At that regular node differentiating the equator cancels the two shift-derivative terms, leaving the stated return expression since $16N_b-12+(8-14N_b)\xi_*=16N_b-4$. Even dropping the positive $-\xi_*\ell^2 U$, this exceeds $-76/3$ versus central $-110/3$ at power one. At higher powers a negative return requires $\sigma>N_b$ and exceeds $-52N_b/[5(1+N_b)^2]$, above the central value. No arbitrary negative-coupling extension. The effective factor is one on these solutions, at least one off shell for negative coupling, and zero is possible at $1/\sqrt{\kappa\xi_*}$ off shell for positive coupling.

**R5/S10d.** At a changing axial point the total contracts to $\pm4p/\kappa$ on $e_0\pm e_1$. WEC and SEC imply NEC by timelike limits; DEC implies WEC. Failures are somewhere on each full nontrivial wall. Rows are separate when defined.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ given trace only | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace extra stress | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | dependent | dependent | dependent |
| Minimal on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar with unspecified data | unknown | unknown | unknown | unknown |
| Positive on shell or negative on shell on these powers, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square; constant potentials of opposite signs separate the other tests. $G-\kappa T^Q$ at zero cosmological term is a geometrized **residual tensor**, not realized matter. Residual NEC in a violating direction requires $\kappa T^Q_{ll}\le G_{ll}<0$, not a norm comparison. No solution to 002's general residual-NEC/achronal-ANEC question follows.

**R4/R6 analogues, v8M1, v7E1 (geometry), v8E3.** Temporal $t$ and bounded shift bound causal coordinate speeds, giving spatial limits at finite time ends and full Cauchy slices. Under the relaxed completeness hypotheses $b=s$ admits $x=\tan t$ escaping at $\pi/2$; $b=0$ gives zero null average. Neither is a §1 wall. A finite time cut extends but can truncate the center geodesic. A flat plateau passes all four non-strict total tests and the trace without extras, not the full transition. Two angular samples are always affinely fittable. No hemisphere or proper-map premise.

At strict subunit shift, (9) bounds $x,\dot x$ on finite affine intervals and $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. The force on $(\dot\Pi,\ddot{\mathbf y})$ is $-2p\dot t\Pi(x,\mathbf y)$. Subtracting $x\mathbf V\cdot\dot{\mathbf y}$ from $\Pi$ cancels that force outside the core. Remaining derivatives grow at most linearly, the correction as a square root. The compact spatial core has a strict gap and bounded velocities and accelerations. Absorb half the momentum and use Grönwall in either direction. This gives compact phase-space continuation including spacelike and zero-energy data. A short exiting geodesic forbids a proper connected same-dimensional $C^2$ extension. For continuous extensions use [22] with global hyperbolicity **and** timelike completeness.

Reflect first contact to $+1$. On the rotation-fixed axis the left null ray has $\dot x=-E$ and $\dot t=E/(1-b)$; local Lipschitz control gives infinite time in finite affine length. A unit timelike center launch $E>1$ has $\sqrt{E^2-1}\le-\dot x\le E$, so both half-lengths are finite. At either end $(1-b)\dot t\to E$, $\Pi/\dot t\to-1$. Ricci contracts to $-2F+4p\dot t\Pi$ versus null $-4E^2p/(1-b)^2$. The divergent reciprocal cannot have bounded derivative on a finite interval, including tangency. This obstructs regular $C^2$ continuation of those geodesics, **not** every spacetime extension, a signed limit or every launch (center rest at $E=1$). Without central normalization constant unit shift is flat. **v10P3 addressed:** [24] returns to the two-dimensional longitudinal metric. Its intrinsic Ricci tensor is pure trace; its null contraction cannot detect the transverse curvature here.

**v8P2, v7E3, v8E1.** For increasing subunit shifts the left calibration follows from $dx/dt>b(s)-1\ge b(x^2)-1$; reflect decreasing examples. The small bump preserves monotonicity. At tangency $p=(1-s)(5-s)/(1+s)^4$, the null orbit at one has zero nonaffinity, unlike the approaching ray. Inside the ball the latter is achronal. In the full chart axial legs at $b+1/2$ cost at most eight, the radius-two semicircle at speed $1/20<9/125$ costs $40\pi$; waiting beats the divergent direct time. For either compact $-2$ transition the entire midpoint plane forces decreasing timelike crossings. Its positive-pole orbit is achronal but $e^{b_xt}dt$ is future integrable and affine curvature diverges. Sine contact at $\pi$ instead gives past incompleteness and permits a timelike return via $5\pi/2$.

On the right, integrating the shift gain by parts gives the nonnegative weight $f_*^2/(2x^2)-f_*\partial_x f_*/x$ against $Q_*(x^2)$, central boundary zero. A fixed positive gain beats the inverse-width ramp cost before shrinking displacement. No monotonicity required. For the chirp the relative loss through one is at most $\pi^2/2^{7/2}$, the shift exceeds $1/4$ beyond one and $|Q_*''|<575$. The cubic ramp at width eight costs $3/20$, gain $7/40$, remainder $.0096$; displacement $.001$ and added slope $10^{-10}$ leave $1.22\times10^{-8}$. The radial change of variable instead loses at most $2\cdot10^{-9}/3$ at the center and gains at least the same plateau contribution from the inverse Jacobian, leaving $2.11333\ldots\times10^{-8}$. Cutting only the oscillatory addition beyond 257 preserves this whole path. No left-line conclusion for the chirp.

**v4P5, v5P1.** On the calibrated complete left line the integral and mean are $-8EA_*(X_*)/\ell$ and $-4E^2 A_*(X_*)/(\ell^2X_*)$, scaling inversely and inversely squared under affine stretch. Divide by $\kappa$ for total stress only. Subtract the center value before parts; monotonicity makes the tail integral on $[S,4S]$ dominate $H_*(S)/\sqrt S$. This controls the boundary term for finite integral, with necessity from positivity. The mean equivalence follows independently from $H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*}A_*(v)dv$ and the reverse integration by parts contributing half the slope from each term. Powers have integral threshold $1/2$ (logarithmic there), mean threshold one (constant negative there). A compact bump changes the integral by a bounded amount. The logarithmic oscillation keeps $F_*'$ bounded without a mean limit; exponential inverse gap gives $A_*\sim\exp(X_*^4)/(2X_*)$ by derivative comparison. Small global frame derivatives do not bound this boost.

## 5. Equation-level primary checks

Numbers match v11. I opened the following passages, not just abstracts. No priority claim.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): lapse, flat slices, laboratory shift, tanh example. Constant speed is a specialization.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, negative Euler, Dirac counts.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): box combination $b''_{\rm MV}-2b'_{\rm MV}/3$, separate gauge terms, restore $\hbar$.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6),(9)–(10),(12)–(15),(A1)–(A2); [HTML (6),(17)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): matching curvature contraction but minus **covariant** variation gives their $+12\alpha$.
5. **R15b — addressed with access limit.** [Rodal, GRG 55, 134, 18 November 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9), published Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3),(9)–(12),(16),(18). Their $G,r_1,I$ are $-R,J-R^2/4,C^2$, no extra quarter. Retain $f_{ti}=-vf_{Xi}$ for constant laboratory velocity. The last two negative Hessian groups in (A5) yield $-16(w^2+uw)q^2$ including the prefactor, affine. Tanh lacks exact plateaus. Zero-box projection is close algebra, arbitrary-box flux additional. [Journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) also gave subscription preview: **journal body unchecked**.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15), discussion after (18): specific constant-speed invariants; no use of plotted extrema.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and fourth-order Bach equation, not the prescribed trace.
8. **S05d/.5/.7, v4P9.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14): relabel travel axis; $vf'/\sqrt s=2p$, covariant axial $G_{01}=2p$, mixed $-2p$. The interval slope gives equatorial $-sp^2$, not axial density or necessarily the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and subsequent observer argument: NEC precedent versus broader localization/falloff assumptions.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: profile-specific type IV, not a plateau result.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) assume circular blocks before diagonal (3.50)–(3.53). Here the mixed block has pair $\pm2ip$; eliminating the eigenvalue gives $2p[(v^0)^2+(v^1)^2]=0$, excluding timelike eigenvectors at nonzero slope.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and next sentence: conditions must hold off-axis too. The first wedge coefficient in Appendix A order is $\varrho^2(1+b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (21)–(23),(25)–(29): short sampling and approximate wall thickness/energy.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state, singular coordinates (21)–(22) versus freely falling divergence (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then dynamical white-horizon growth, reduced dimension.
16. **R15e, R15M1/P2 addressed for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): intermediate numerator $K_{00}^{\rm KF}\epsilon(4\epsilon-2\sqrt2\cos2\theta_{\rm KF})$ is twice the final line. At $\epsilon=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$ both prefactors preserve opposite signs $a^2\mp a$ near the same phase for $0<a<1$. The scalar integral is $2\pi a^2/(1+a^2/2)$. No absolute normalization or curved source.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation and $(-\Box+m_{\rm field}^2+\xi_*R)\phi_*=0$. General potential changes algebraic terms, not improvement; no transfer of the Einstein-static state.
18. **v7P1 addressed in [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8 speed relation and equation below Fig. 2: conserved Eulerian energy times $1+\mathbf X\cdot\mathbf n$ gives $E/(1-b)$ on the left; timelike stationarity is stronger.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (5)–(7) and next paragraph: regular comoving frame, laboratory static requires $|vf|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) §III (4)–(9): reflection-symmetric $2+1$, their velocity $-b$ and energy $-E$. Log time at finite affine simple crossing already present; not the transverse or degenerate-contact proof.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1, 3.2 pp. 2,6: bounded shift, positive bounded lapse bounded away from zero and complete lower-controlled slices; sufficient future causal completeness also uses integrable lapse-gradient and extrinsic-curvature bounds. The latter fails by stationarity, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) definition and Theorem 1 p. 1: at least $C^2$, time-oriented, globally hyperbolic and timelike complete. No application to time cuts or first contact.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) shape after (2), “Horizons” (14) and following timelike normalization: interior quartic gives $R_{\rm wall}/v^{1/4}$, laboratory speed and particular incident particles, not every launch.
24. [González-Díaz](https://arxiv.org/pdf/gr-qc/9907026v2#page=2) §II (2.4)–(2.6), text after (2.10), (2.14)–(2.15): same static factor $1-v_0^2(1-f)^2=1-b^2$, explicitly returns to (2.6) for the extension. No inference of four-dimensional continuation.

## 6. Proof boundary and outstanding requests

**R1, S05a.6/.6, S10.4, S12b — public inputs checked, replay OPEN.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) were anonymously retrievable and matched the original repository. All seven input hashes match both checksum list and receipt map.

- [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`, [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines and theorem types match. `Wall` uses two-sided `HasDerivAt` through zero and decay only through third order. `riemSq`, `ricSq`, `scalar`, `boxR`, `residual` agree with (2)–(4), including odd-time signs, $8uA'$ and both subtractions. `density` geometric, `restPossible` real block only, `mode` scalar only. Challenge 75–88 has specification `sorry`; Main 260–277 assembles same-phase neighborhoods and integral positivity, existence of unit zero and $-2$ plateaus, then for every wall an interval witness for equator and block, a separate scalar drop and the coefficient-dependent (1). The flux pinning and ring identity are reduced mathematics, **not** the metric derivation, literal square, (8), (9), global extensions or field interpretation.
- [Comparator](../proofs/alcubierre-mode-trace/comparator.json) selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa`: resolved, requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` tag `v4.35.0`. I checked all nine upstream commit IDs via their anonymous repository APIs; [Mathlib's own lock](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and toolchain agree. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
- Read-only `proof_status` for `alcubierre-mode-trace`: intact challenge, verified; Dec 11 UTC creation 23:38:52 → partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`: plain 114, 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, both source bindings, matched build sidecar. Both public histories start at the [same backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) Dec 12 09:11:40 after v1, same source bytes, not a separate prior public statement commitment. Attempt ledger, historical cache and checker environment are internal-only, not replayable from the export. The status output still records the [manifest warning](../proofs.md). Preserve inputs and warnings in a clean independent comparator run recording actual dependencies and checker revisions. No replay or paranoid check here.

**S05a/.1, v4C1/P3 — derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches [public v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/alcubierre/verify_p05_invariants.py). Static inspection only. Lines 169–479 use coordinate jets before restriction, Christoffels, four-slot transformation, contractions, divergence box and projection; 480–517 mix exact wedge and floating benchmark/phase; 520–628 check algebra and a jet, not endpoints or matrix uniqueness; 631–736 include exact integrals but floating chirp samples, not asymptotics or minimax. Hash assertions at 739–752 also disappear under optimization, leaving success output. The manuscript correctly warns; the program still needs a fail-closed guard and accurate labels. No execution of evidence code.

**R15M2, v4C5/P8, v10M1/P2, S10e/.8, S08e analogue:** resolved in source. The key and §4.3 now use $\eta_{\rm hit}$, leaving $\eta$ solely the shift fraction. Phase, polar angle and derivative caps distinguished, references numbered. **v5E1/C1, v7E2:** parenthesized caps and separated displays retained. **v6E1:** final rendering unchecked. I found no new manuscript-level mathematical objection.

**R7/S10a/.2:** decline cosmology merger, different reduction. **R9/S10c/.3/.10:** separate conditional physics note, neither propulsion nor a replayed pipeline. **S10.9, S11a/a.1 and b/b.1–3:** historical cosmology, Jordan-frame and order-reduction literature are not premises; unchecked here, no sibling clearance. **S12a/S10.5:** correctness only; require independent physics review on these exact bytes with its own executed calculation. **R8/S12c:** recover and authenticate the original external assessment, not merely 002. A **human QFT-on-curved-spacetime specialist is required before submission** for admissible states, subtraction, scale choices, omitted terms and literature. No agent verdict substitutes.

## 7. Independent runnable calculation

I ran the following standalone calculation in isolated JavaScript eval, Bun 1.5.0. Command: `bun -` with the complete block on standard input. No imports, files or proof engine. **Symbolic and integer arithmetic, not Lean.** Assume the unit rational shift and the manuscript frame; fits use $e=-c/3$, $n=\gamma=0$. The single Planck output row uses floating point after projection. All polynomial coefficients and rational comparisons use BigInt. Earlier trial implementations with incorrect commutator sign or doubled bracket failed the component checks; the block below uses half the bracket in each antisymmetric half.

**R15v10E1/E3, P05g.20–23 and .27–30 — separate log audit.** I built the connection from the lowered bracket by Koszul. Sparse monomial keys pack three exponents in base 128 (maximum degree here 72). `jet` prepends derivative directions and subtracts connection action on **all** existing slots. Denominator powers of $H$ are 4, 6, 8. $B_0$ is a triple signed trace, not the manuscript box formula. For each ordered derivative tuple and unordered bivector pair, compare the numerator square times the necessary power of $H$ coefficientwise with $5H^N$ or $144H^N$. Even exponents ensure domination everywhere. Use $N=12,16$ initially, then 32 for the four nonexceptional first excesses, 36 for 110101 and 20 for the other two second excesses. For the second norm the three center hits are $-12$ and the strict pure-square deficits exclude nonzero points; all others have a strict constant deficit. Thus $\ell^4\mathcal R_2=12$ only at zero.

The two remaining first entries are verified as $-12y/H^3+24y^3/H^4+4y^3/H^6$ up to transverse reflection, $y\ge0$. Their positive part is bounded by $16v_y^{3/2}(1-v_y)^{5/2}<1.14$; for $v_y\ge.3$ the negative part is at most $4.8y/(1+y^2)^3<1.25$. Below .3, differentiating the negative at fixed $y$ in $H$ gives sign controlled by $-36+96v_y+24v_y/H^2\le0$, so check the boundary or $H=1+y^2$. The latter gives $D_y$ and its derivative has sign polynomial $-3+27y^2+33y^4-15y^8$, strictly increasing in $y^2\le3/7$. The code brackets its zero at $.314880256694933$ to $.314880256694934$, with $|D_y'|<40$ there by substitution. The rational probe already beats $\sqrt5$. Thus $M=\ell^3\mathcal R_1=2.26130696\ldots$. For tolerance $t_0>0$ the ceiling on $d^2/\ell^2$ is $\min((t_0/M)^2,t_0/12)$ subject to all floors. At $10^6\ell_P$ and $0\le a_C\le10^{-12}$ the inclusive one-percent box interval is $[-b_0,b_0]$, $b_0=(100M)^{-2}\in(.00001955604195758,.00001955604195759)$.

I substitute formal angles $0,1,-1$ to recover degree-two angular Bernstein controls (middle = left plus one quarter the difference between $1,-1$). For the last four rows use the anomaly endpoints and both positive cap bracket endpoints. On each hundredth cell substitute $\eta=(i+(i+1)t)/(100(1+t))$ and clear the degree-eight positive denominator. Coefficient positivity excludes every competing control above .929132859 or .302368802 respectively. The winning signed axial cells are [.17,.18] and [.69,.70], with opposite endpoint slopes and signed second derivative below $-4$. Trial error at .179816227 or .695213485 is at most slope squared over eight, below $10^{-17}$. Affinity and convexity of squared slopes carry the checks across the rectangle. Both signed contacts have negative box slope: freezing them proves every smaller box strictly worse. Center by minus the midrange for one global constant; with zero tail the positive contact dominates. Thus sharp costs in wall units lie in $(.61583717820,.61583717821)$ and $(.929133543222,.929133543225)$ respectively. The checked $Q$ ranges $(-2.245,-2.123)$ and $(-.019,-.012)$ bound differences by comparing old and new maximizing points: the costs decrease by between 1.052 and 1.117, or 2.123 and 2.245, per unit increase in $a_C$. This optimizes coefficient assignments, not continuous field counts or states. V11 itself needs only the more conservative bounds.

Output order: component counts, initial excesses and second center hits; ascending axial power rows $R_0,3Q,B_0$; angular samples at one in the same columns times 256; Planck projection, endpoint floor and free-box cost. Remaining integers truncate toward zero in units of $10^{-15}$: tail event and axial difference ($R_0,Q,B_0$), meridian probe and necessary cap, then positive trial, negated negative trial and half-range estimate at each corner (allow two last-place units for truncation and trial error).

```js
{
const ok=x=>{if(!x)throw Error('failed')}, V=[0,1,2,3], g=[-1,1,1,1];
const term=(i,c=1n)=>new Map(c?[[i,c]]:[]), one=term(0), axis=[0,1,128,16384];
function put(p,k,c){const a=(p.get(k)||0n)+c;if(a)p.set(k,a);else p.delete(k)}
function add(...ps){const out=new Map;for(const p of ps)for(const [i,c] of p)put(out,i,c);return out}
function mul(...ps){return ps.reduce((p,q)=>{const out=new Map;for(const [i,c] of p)for(const [j,d] of q)put(out,i+j,c*d);return out})}
const scale=(a,p)=>mul(term(0,BigInt(a)),p),sub=(p,q)=>add(p,scale(-1,q)),sum=f=>add(...V.map(f)),sq=p=>mul(p,p);
const pow=(p,n)=>n?mul(p,pow(p,n-1)):one,X=axis.map((a,i)=>term(a,i?1n:0n)),s=sum(i=>sq(X[i])),H=add(one,s);
const ex=(i,a)=>Math.floor(i/a)%128;
function D(p,i,n){const d=axis[i||1],q=new Map;for(const [k,c] of p)if(ex(k,d))put(q,k-d,BigInt(ex(k,d))*c);
 return mul(i?H:s,sub(mul(H,q),scale(2*n,mul(X[i||1],p))))}
// H^2 times half the lowered commutator and H^2 times the connection
const C=(i,j,k)=>k!==1?term(0,0n):sub(j?X[0]:X[i],i?X[0]:X[j]);
const G=(i,j,k)=>scale(g[k],add(C(i,j,k),C(k,i,j),C(k,j,i)));
const partR=(a,b,i,j)=>add(D(G(j,b,a),i,2),sum(m=>mul(G(j,b,m),G(i,m,a))),scale(-1,mul(C(i,j,1),G(1,b,a))));
const cache=new Map;
function jet(...I){const key=I.join('');if(cache.has(key))return cache.get(key);
 const [a,b,i,j]=I,[u,...J]=I;
 const p=I.length===4?scale(g[a],sub(partR(a,b,i,j),partR(a,b,j,i))):sub(D(jet(...J),u,2*J.length-4),add(...J.map((v,r)=>sum(m=>{const h=G(u,v,m);return h.size?mul(h,jet(...J.with(r,m))):h}))));
 cache.set(key,p);return p}
const tr=(f)=>sum(i=>scale(g[i],f(i))),ric=(i,j,...d)=>tr(a=>jet(...d,a,i,a,j));
const R=tr(i=>ric(i,i)),B=tr(j=>tr(i=>ric(i,i,j,j)));
const I=tr(a=>tr(b=>tr(i=>tr(j=>sq(jet(a,b,i,j)))))),J=tr(i=>tr(j=>sq(ric(i,j)))),q3=scale(2,sub(I,J));
const pairs=['01','02','03','12','13','23'];
for(const [len,limit] of [[1,5],[2,144]]){
 const n=8+4*len,den=pow(H,n),bad=[],hits=[];let count=0;
 for(let k=0;k<4**len;k++)for(const [i,p] of pairs.entries())for(const q of pairs.slice(i)){
  const key=k.toString(4).padStart(len,'0')+p+q,v=jet(...key.split('').map(Number)),w=sq(v);count++;
  ok([...w.keys()].every(u=>den.has(u)));
  const exceed=(poly,d)=>[...poly].some(([j,c])=>c>BigInt(limit)*d.get(j));
  if(exceed(w,den)){bad.push(key);if(key==='20212'||key==='30313'){
    const y=X[+key[0]];ok(!sub(v,add(scale(-12,mul(y,pow(H,3))),scale(24,mul(pow(y,3),sq(H))),scale(4,pow(y,3)))).size);continue}
   const N=len===1?32:key==='110101'?36:20;
   const lifted=mul(w,pow(H,N-n)),cap=pow(H,N);
   ok([...lifted.keys()].every(u=>cap.has(u))&&!exceed(lifted,cap))}
  if(len===2&&w.get(0)===144n){hits.push(key);ok(v.get(0)===-12n);for(const a of axis.slice(1))ok((w.get(2*a)||0n)<144n*den.get(2*a))}
  else if(len===2)ok((w.get(0)||0n)<144n);
 }
 console.log(count,bad.join(','),hits.join(',')||'-')
}
// H^-8 times a spatial numerator; replace X1^2=t*z/(1-t), X2^2=t*(1-z)/(1-t), X3=0.
const channels=[mul(R,pow(H,4)),q3,B],t=term(1),g0=sub(one,t);
function row(p,z){const a=[];for(const [k,c] of p){if(k>=16384)continue;const i=ex(k,1)/2,j=ex(k,128)/2;ok(Number.isInteger(i)&&Number.isInteger(j)&&i+j<=8);
 a.push(scale(c*BigInt(z)**BigInt(i)*BigInt(1-z)**BigInt(j),mul(term(i+j),pow(g0,8-i-j))))}return add(...a)}
const rows=channels.map(p=>{const l=row(p,0),r=row(p,1),neg=row(p,-1),mid=add(scale(4,l),sub(r,neg));return [l,new Map([...mid].map(([i,c])=>{ok(c%4n===0n);return [i,c/4n]})),r]});
for(const group of rows)console.log(Array.from({length:9},(_,i)=>group[2].get(i)||0n).join(' '));
const at=(p,x,d)=>[...p].reduce((v,[i,c])=>v+c*x**BigInt(i)*d**BigInt(8-i),0n);
for(let k=0;k<3;k++)console.log(rows.map(([l,m,r])=>String(at([scale(4,l),add(l,scale(2,m),r),scale(4,r)][k],1n,2n)/4n)).join(' '));
const nodes=rows.map(([l,m,r])=>[l,m,r].map(p=>at(p,1n,2n)));
for(let i=0;i<3;i++)ok(608n*nodes[0][i]+180n*nodes[1][i]+40n*nodes[2][i]+35n*256n===0n);
const a0=1/(240*Math.PI*1e12);
console.log([a0/24,(5-2*a0)/16,(45/8-19*a0/3)/392].map(x=>(x*1e-12).toExponential(7)).join(' '));
const U=10n**8n,T=10n**15n,ax=x=>rows.map((a,i)=>at(a[2],x,U)*T/U**8n/(i===1?3n:1n));
console.log(ax(17981635n).join(' '));
console.log(rows.map((r,i)=>(at(r[2],18000000n,U)-at(r[2],69500000n,U))*T/U**8n/(i===1?3n:1n)).join(' '));
const slope=(x,d)=>-3n*d**8n+27n*x*x*d**6n+33n*x**4n*d**4n-15n*x**8n;
const rate=(x,d)=>[4n*x*d**5n*(-3n*d**6n-2n*x*x*d**4n+3n*x**4n*d*d+3n*x**6n),(d*d+x*x)**6n];
const [a,b]=rate(63n,200n);console.log(String(a*T/b),String(b*b*T/(10000n*a*a)));
const y=314880256694933n;ok(slope(y,T)<0n&&slope(y+1n,T)>0n);
const [m,v]=rate(y,T),S=10n**17n,Blo=1955604195758n,Bhi=Blo+1n;
const L=-m*T-40n*v,A=-m*T+40n*v;
ok(10000n*Blo*A*A<S*(v*T)**2n&&10000n*Bhi*L*L>S*(v*T)**2n);
// Sign by mapping a hundredth cell onto [0,infinity), clearing degree eight.
const cell=(p,i)=>add(...[...p].map(([k,c])=>scale(c*100n**BigInt(8-k),mul(pow(add(term(0,BigInt(i)),term(1,BigInt(i+1))),k),pow(add(one,t),8-k)))));
function pos(p,i){const b=cell(p,i);for(let j=0;j<=8;j++)ok(b.get(j)>0n)}
const der=p=>new Map([...p].filter(([k])=>k).map(([k,c])=>[k-1,BigInt(k)*c]));
for(const c of [0n,100000n])for(const h of [Blo,Bhi]){
 const f=[0,1,2].map(i=>add(scale(3n*S,rows[0][i]),scale(c,rows[1][i]),scale(3n*h,rows[2][i])));
 const vals=[];
 for(const [sign,i,x,cut,lower,upper] of [[1,17,179816227n,929132859n,2123n,2245n],[-1,69,695213485n,302368802n,12n,19n]]){
   const den=3n*S,d=10n**9n,idx=BigInt(i);for(let j=0;j<3;j++)for(let z=0;z<100;z++)if(j!==2||z!==i)pos(sub(term(0,cut*den),scale(d*BigInt(sign),f[j])),z);
   const p=scale(sign,f[2]),dp=der(p);pos(sub(term(0,-4n*den),der(dp)),i);pos(scale(-sign,rows[2][2]),i);
   pos(add(term(0,3n*upper),scale(1000,rows[1][2])),i);pos(sub(term(0,-3n*lower),scale(1000,rows[1][2])),i);
   ok(at(dp,idx,100n)>0n&&at(dp,idx+1n,100n)<0n);
   const val=at(p,x,d),denom=den*d**8n;ok(val*d>cut*denom&&at(dp,x,d)**2n*S<denom**2n*8n);
   vals.push(val*T/denom);
 }
 console.log(vals.join(' '),String((vals[0]+vals[1])/2n));
}
}
```

Actual output:

```text
84 00101,10101,20202,20212,30303,30313 -
336 110101,220202,330303 110101,220212,330313
0 12 -48 60 -24 0 0 0 0
-16 64 48 -1088 3728 -6336 5904 -2880 576
48 -1040 5400 -10944 6368 9840 -18792 11808 -2688
160 -448 -640
80 -368 216
0 -256 928
5.5262133e-29 3.1250000e-13 1.4349490e-14
929526521923737 -2125470447134132 -20095001854085791
1232098875000000 -2107674033805741 -21760363884117906
-2261306649992581 19556047353
929133543224648 302540813181063 615837178202855
929133543224648 302540813181063 615837178202855
929133543222523 302540813181078 615837178201800
929133543222522 302540813181078 615837178201800
```
