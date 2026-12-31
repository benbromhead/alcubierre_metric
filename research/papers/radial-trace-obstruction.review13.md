<!-- review: physics 178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a -->
# P05 / R15 · v8 · independent physical-relevance review

## Abstract

**Support the conditional exclusion; HOLD external submission.** Agent assessment, not peer review. I independently hashed [v8](radial-trace-obstruction.md): `178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a`. The application follows for a smooth four-dimensional constant-speed, comoving time-independent shift along one fixed axis, radial in squared distance, unit lapse, flat slices, central zero and the stated nonzero tail and jet limits. It requires an **exact** gravitational conformal trace with constant nonzero Weyl coefficient and only affine extra trace in the squared polar cosine. For one real conformal scalar, zero net box term and rational length $10^6\ell_P$, I recover a projected mismatch of $5.5262\times10^{-29}\ell_P^{-2}$ while all three global frame tests are below $0.002$. Restricting the extras to the two on-shell scalar cases and a cosmological term gives a much larger two-angle test. The full-domain completeness criterion, positive-improvement result and finite right-going shortcut survive my checks. None constructs a state, realizes the residual, bounds an effective-theory remainder or proves global inextendibility at contact.

## 1. Evidence and notation

The original checkout at `d0988fe5a26e1124ba2783f45167aae438bcd5f2` has **v7**, not the candidate; the new negative-coupling log is in the review checkout only. I compared the [six-draft register](../../logs/002-six-draft-review.md), [original letters](../../logs/003-review-requests.md), [v7 review and new criteria](../../logs/20261230T110002Z.md#radial-review) and [finite shortcut](../../logs/20261230T120002Z.md#incoming-evidence-and-the-finite-chirp-detour) in both checkouts, SHA-256 prefixes `4003a69e8c58`, `f7b883ed0645`, `d73789e735c7`, `bc1aeca8a6f9`. I use 003's R15a–e and [011's numbering](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L72-L73); [035](../../logs/035-manuscript-reconciliation-after-consolidation.md#L7) instead uses a–d for S05a–d and e for the ancillary checks. The registers do not authenticate the original external assessment.

I obtained the [public path order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed all seven anonymous raw revisions, plus the eleven reports at [the original revision](https://github.com/benbromhead/alcubierre_metric/tree/d0988fe5a26e1124ba2783f45167aae438bcd5f2/research/papers) against their local copies. December 2026 UTC; abbreviated commits and SHA-256. No verdict transfers.

| Version | Day/time · commit | Draft digest | Earlier assessments |
|---|---|---|---|
| 1 | 12 05:42:53 · `09bb91e9` | `8156af88ce9a` | [1](radial-trace-obstruction.review.md) minor, [2](radial-trace-obstruction.review2.md) narrow pass/hold, [3](radial-trace-obstruction.review3.md) physics hold |
| 2 | 12 19:14:16 · `fdf8f323` | `a7debb750657` | intermediate |
| 3 | 12 21:11:06 · `916d338a` | `176cf8248485` | companion added |
| 4 | 28 09:23:30 · `a7c6805a` | `8ef1579d79e3` | [4](radial-trace-obstruction.review4.md), [5](radial-trace-obstruction.review5.md) hold |
| 5 | 29 00:18:35 · `b9f894f9` | `25c607d4403c` | [6](radial-trace-obstruction.review6.md), [7](radial-trace-obstruction.review7.md) hold |
| 6 | 29 19:19:31 · `b3d5cd40` | `4f92fd7a2468` | [8](radial-trace-obstruction.review8.md), [9](radial-trace-obstruction.review9.md) hold |
| 7 | 30 11:21:38 · `a9265d9a` | `076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f` | [10](radial-trace-obstruction.review10.md) `1f5bda0c4e5f`, [11](radial-trace-obstruction.review11.md) `3ba6e2a1a7b3` hold |

| Symbol | Meaning in this report |
|---|---|
| $s,u,z_*,\sigma,\ell$ | Squared radius, squared axial distance, $u/s$, $s/\ell^2$, wall length |
| $b,L,p,q,j,k$ | Shift, limiting shift and successive four derivatives in $s$ |
| $P,T,U,A,\mathcal F$ | $p^2,bq,4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci squares, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Prescribed scalar residual, with additional literal square, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of $C^2,E_4,B,R^2$; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts; matter-action square coefficient |
| $\phi,\mathcal V,\xi,Z$ | Additional classical field, potential, curvature coupling, $\lvert b\rvert^{7/4}$ |
| $d,\mathcal R_i$ | Largest Planck or coefficient length; global frame amplitude of $\nabla^i\mathrm{Riem}$ |
| $E,\lambda,l,\Pi,Y$ | Killing energy, affine parameter, left null tangent, longitudinal momentum, transverse position |
| $F_*,H_*,A_*,X,\beta$ | Inverse left gap, increment from center, integrated dimensionless derivative, axial cutoff, power exponent |
| $f,Q,\epsilon,N$ | Detour ramp, $b/(1+b)$, transverse amplitude, ramp length |

## 2. Does the application follow?

**R15a, S05b/.2 — yes, with the quantifiers in §§1–3.** In a linear shear with the shift frozen at the event, differentiate the metric twice, including $b_{zz}=2p$ before setting $z=0$ (independent calculation below). The odd-time squares enter negatively. With $R=U+uA$, I get quadratic coefficients in $u$ of $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$ for $I,J$. Combining with $A^2$ leaves $16T^2/3,0$ for Weyl and Euler. Stationarity and determinant $-1$ give $B=\Delta R-\partial_x(b^2\partial_xR)$, hence

$$
[z_*^2]D=2\delta_sD=s^2(16cT^2/3-4h\mathcal F').
$$

The derivative $(bp)'=A/8+P/4$ and two zero endpoint values exclude $A\ge0$ everywhere, hence $T<0$ somewhere. Failure of the signed conclusion would require $(ch\mathcal F)'\ge4c^2T^2/3$ with the same zero endpoints. Monotonicity suffices; no integral of an irregular $k$. The radius follows the coefficients. At unit rational radius $A=-5/8$ yet $\delta_1D=(2c-27h)/48$, negative for both $c=\pm1,h=1$, zero for $h=2c/27$. The Weyl contraction is itself negative on that equator. A free quadratic correction can fit the projected coefficient; a free affine correction alone can fit the Einstein trace if $c=e=h=0$. Neither fit realizes a stress tensor.

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — supported conditionally.** With $(-+++)$, light speed one and $G_N>0$, negate the Einstein trace to get $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the assumed smooth background and admissible renormalized state with the stipulated gravitational trace [2–4], excluding external gauge terms,

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}
\left((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B\right),
$$

where $d_B$ is in $\hbar/(4\pi)^2$ units. The least nonempty ordinary content is one real free massless scalar at coupling $1/6$: $c=\ell_P^2/(240\pi)$, $e=-c/3$. No positive mathematical threshold on nonzero $|c|$ or speed. Under $\delta g_{ab}=2\psi g_{ab}$, the homogeneous parts of the square action cancel, leaving $-12\alpha\int\sqrt{-g}R\Box\psi$. For minus twice inverse-metric variation and compact support this gives $\Delta h=-12\kappa\alpha$. Starting with [2]'s $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero assumes no remaining gravitational box term. A compensated transfer at fixed theory cannot change net $h$; a local square counterterm is not $\gamma R^2$ in the trace.

If $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}$ is affine in $u$ at each $s$, the full equation necessarily has $D=0$, impossible. No traceless state dependence or conservation condition repairs that failure. A massive or interacting field with further trace terms, nonlinear kinetic action, nonradial source, changed geometry or time dependence can escape the hypotheses. Small curvature does not compare the *projected* omitted terms with the mismatch. There is no reduced-order or general quantum-source exclusion.

**P05h–h.3, R15v7E1 — the new field restriction survives.** Variation as in [17] adds $\xi[\phi^2G_{ab}+(g_{ab}\Box-\nabla_a\nabla_b)\phi^2]$. The radial gradient square is $4(s-b^2u)\phi'^2$; the only angular term in $\Box W(s)$ is $-4u(b^2W')'$. This proves affinity even off shell and for sums. For minimal coupling, (8) and central regularity give $b^2\phi'=0$. The nonzero tail is constant in field value with $\mathcal V'=0$; equatorial uniqueness on $s>0$ propagates this through plateaus without dividing by $b$.

For $\xi>0$ the last shift zero exists. On its right the angular equation gives $\xi\phi Z''+\phi'Z'+7\phi'' Z/8=0$ with zero limiting $Z,Z'$. Nonzero field there contradicts linear uniqueness. For a simple field zero at distance $t_b=0$, the flux weight is comparable to $t_b^{1/\xi}$ and $|\phi''/\phi|=O(1/t_b)$. Integrating the flux estimate gives $|Z'|\le C\sup Z$ on the short initial interval, impossible after another integration. For a quadratic zero the flux decreases from zero since $\phi''/\phi>0$. If all three field jets vanish, the equator forces $\mathcal V'(0)=0$. At a positive endpoint apply ordinary uniqueness; at the center the integrating factor in (8)'s discussion is comparable to $s^{3/2}$ because $b=O(s)$. The weighted right side is bounded by $Cs^{1/2}|\phi|$, so $|\phi'|\le C'\sup|\phi|$ forces local then global zero. No analyticity assumption. The minimum of $1-\kappa\xi\phi^2$ is **one** in both on-shell cases; off shell at positive coupling the constant amplitude $1/\sqrt{\kappa\xi}$ reaches zero and larger amplitudes make it negative.

**R15v8P1 · minor application clarification.** Separate the free-affine optimum from the actual source example. With only the stated on-shell minimal or positive-coupling scalar extras, their traces and the cosmological term are constants. For one conformal quantum scalar and $\gamma=0$, at $s=\ell^2$ my endpoint difference is

$$
D(s,0)-D(s,s)=\frac5{8\ell^2}-\frac{c}{4\ell^4}-\frac{49h}{8\ell^4}.
$$

Thus even after tuning the constant, the larger endpoint magnitude is at least half the absolute value, about $3.125\times10^{-13}\ell_P^{-2}$ at the zero-box benchmark. This is **not** a stronger bound for arbitrary affine sources. Mentioning the distinction would prevent interpreting the much smaller projected floor as an attainable scalar-model error. No correction to (1) needed.

## 3. Regime and error tests

**R3 analogue, S10.1/.7.** I tested $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ together, $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$. For a fixed shape with finite suprema and positive curvature floor, $\mathcal R_i$ scales as $\ell^{-2-i}$. One Hessian and four gradient products suffice; ordinary differentiation costs 9 then 10 and 9 in the product terms. Four then five connection slots cost 16 then 20, including differentiation of the frame multiplier in the second bound. This is neither pointwise relative control through zeros nor uniform boost control.

* **Rational.** Spatial caps $1,2,10,72,696$ give ordinary bounds $26,252,3036$, frame bounds $26,1084,59124$, unit floor one at the center. Both scalar prescriptions have $d=\ell_P$. At $10^6\ell_P$ the tests are at most $2.6\times10^{-11},0.001084,5.9124\times10^{-8}$. At $\sigma=1$, $b=1/2,\ell^2p=1/4$, and $\ell^4\delta_sD/c=1/24,-1/3$ for $h/c=0,2/3$. Project before rounding. At least one sample exceeds or equals $|\delta_sD|/4$, about $1.382\times10^{-29}\ell_P^{-2}$ in the first case. Only that case's **absolute difference** is maximized at 1 by $(1+\sigma)^2\ge4\sigma$, not $|D|$. At 2 the second case gives $5632/19683>0$.
* **Compact $L=-2$.** At $3/2$ both have $b=-1,q=0$, unit slopes $-4,-315/64$; the smooth case has axial $\ell^2R=208$, equatorial $\ell^2G_{00}=-24$. Both projected differences vanish there for $h=\gamma=0$. At $5/4$ I get shifts $-0.1299383,-0.0978546$, unit second derivatives $-18.4338,-16.6113$ and differences $23.9053,11.0093$ in $c/\ell^4$ units, **samples**. On the switch circle $\Re(1/\zeta)\ge2/(3\xi_{\rm tr})$ for transition coordinate $\xi_{\rm tr}$; denominator at least $\exp(-2)$, fourth spatial chain sum $172<256$. The loose caps $6,118,3010$ times $8192^{2+i}$, with floor 104, give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Fixed subunit rescalings have their own nonzero slope floor. Polynomial joins are only $C^4$, not the smooth state application.
* **Other shapes.** Fixed small bumps, positive powers and the log-modulated inverse gap have bounded spatial jets through four and unit central slopes $1,\beta,2$ respectively. For the log example differentiate $F_*(1/F_*)=1$, using $F_*\gtrsim\sigma$ and $F_*^{(i)}=O(\sigma^{1-i})$; reciprocal derivatives are $O(\sigma^{-1-i})$, versus $O(\sigma^{-\beta-i})$ for powers. The exponential $1-\exp(-\sigma^2)$ instead has unit floor $2/\exp(1)$ at 1 and polynomial times exponential derivatives. All pass at sufficiently large fixed dilation, not uniformly over parameters. Sine and chirp **fail** at any finite dilation: the unit axial spatial derivative of $R$ leads with $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ respectively. The chirp's $k$ leads with positive $16\pi^4\sqrt{s}\cos(\pi s^2)$ despite decay through $j$.

**S05c/.4, S05c.1, R15v4C2 — noncancellation, not universal sign.** The increment in $K$ is $r_\gamma A^2$. Subtracting 32 or 40 times $(bp^3)'$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. These fluxes vanish at both ends, giving a negative witness for $r_\gamma\le-1/12$, positive for $r_\gamma\ge-4/75$ (original proof for nonnegative ratio). At $\tau=0$ the interior positive peak of $|b|^{3/4}|p|$ forces $A=0,K=3P^2$. In the gap the weight derivative divided by the weight is $\mu p/b$ on the last component even for negative shift. The mixed coefficient $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu$ vanishes; the flux has zero limits. At $\tau<0$, $\mu=1/8$ makes both diagonal coefficients positive; at $\tau>0$ eliminate $C_\mu$. If also $B_\mu=0$, either weak sign pins the flux and the integrating matrix has an invertible limit at infinity, forcing $P=0$ without dividing by $p$. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ gives only a sufficient two-sign region. The quartic perturbation preserves the unique simple zero of $A$ by smallness through order three; at $3/8$ the base shifts by $-768(3/11)^3$. The cubic tail divided by $s^2$ is negative beyond 2. Only the compact remainder uses a positive minimum of $A^2$; at zero use jets, not the quotient. This counterexample is not an action subtraction.

**S05c.2, R15P1.1.** Weight norm four and alternation of $8z_*^2-8z_*+1$ give the exact free-affine minimax $|c|s^2|K|/8$. Integrating the reciprocal squared weight gives $1/(s_1s_2)$ on the normalized interval. The signed endpoints $16/3,64/75$ interpolate with slope 84. At $L=-2$ and nonnegative ratio the uniform floor is $64|c|/(3\ell^4)$. No terminal first hit would limit displacement to $\eta/2$; the hit gives $3\eta$, leaving $2|\tau|\eta$ after the quadratic allowance. At zero box integrate the derivative of the normalized absolute shift to power $7/4$ to its peak. These are necessary error bounds, not observed maxima. **R15v4C3/P6, C4/P7:** keep supremum for discontinuous offsets (endpoint reset defeats attainment); an odd cosine has zero fourth Legendre moment but squared norm $1/3$ after optimal even adjustment. No general attainment claim imported.

## 4. Tensors, domain and contact physics

**R5, S10d.** At nonzero axial slope the total null stresses are $\pm4p/\kappa$ independently of $\Lambda$. WEC and SEC imply NEC by timelike limits; DEC implies WEC. Failure means somewhere on each full nontrivial example. Rows are separate, not simultaneous solutions.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ from trace only | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Unspecified affine-trace extra tensor | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | depends | depends | depends |
| Minimal on shell, $-\mathcal Vg$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar, unrestricted data | unknown | unknown | unknown | unknown |
| Positive improvement on shell, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

The minimal null contraction is a square; constant fields with either potential sign show the other dependencies. At $\Lambda=0$, $G-\kappa T^Q$ is a geometrized **residual**, not realized matter. Bianchi plus quantum conservation does not supply a source. Residual NEC in a violating direction would require $\kappa T^Q_{ll}\le G_{ll}<0$, not a norm bound. The trace data do not settle the register's residual-NEC/achronal-ANEC question.

**R4/R6 analogues, R15v4P5, R15v7E1, P05b.12–12b.** On full §1 walls the bounded shift and temporal $t$ give a spatial limit at any finite time endpoint, hence Cauchy slices. Time cuts extend. A flat plateau passes the local zero-addition test and $G=0$ satisfies all four non-strict conditions, but extension across the transition fails the exact equation. Two samples per sphere can always be fitted; three distinct squared cosines suffice for the quadratic test. No hemisphere or proper-map inference. Do not transfer bounded shift to the broader contact theorem's arbitrary superunit tails.

* **Strict subunit.** Equation (9) bounds $\dot x$, hence $x$ on a finite affine interval, and $|\dot Y|^2\le C(1+|\Pi|)$. For $|Y|\ge1$, $\dot\Pi=xY\cdot\ddot Y/|Y|^2$ by radiality. Subtract $xY\cdot\dot Y/|Y|^2$ with the stated smooth cutoff. Differentiating costs at most $|\dot x||\dot Y|/|Y|+3|x||\dot Y|^2/|Y|^2$ outside; inside, compact spatial closure gives a strict gap, so velocities, forces and cutoff terms are bounded. The correction is $O(\sqrt{1+|\Pi|})$, absorbable into half the momentum plus a constant. Grönwall in either direction bounds the modified momentum, hence all velocities and positions. This continues the full $C^2$ metric's geodesic flow including spacelike and zero-energy data. A short exiting geodesic in a convex normal neighborhood contradicts uniqueness and completeness in any proper connected same-dimensional $C^2$ isometric extension.
* **First contact.** Reflect for negative contact. The rotation-fixed axis is totally geodesic. With $x=-E\lambda$, $E>0$, $\dot t=E/(1-b)$ and local Lipschitz continuity at radius $a_c$, time diverges by affine length $a_c/E$. The derivative of $(1-b)^{-1}$ cannot stay bounded up to a finite squared-radius blowup. Thus $R_{ll}=-4E^2\partial_s(1-b)^{-1}$ is unbounded at least along a sequence, obstructing regular continuation of **that geodesic**, not every extension. No fixed-frame singularity or general achronality follows. Constant unit shift without the center condition is a flat countercontrol.
* **Orbits.** Both compact $-2$ walls have $b_x<0$ at the positive midpoint pole. The Killing orbit has future-integrable affine element proportional to $\exp(b_xt)dt$ and diverging affine Ricci $4p\exp(-2b_xt)$ up to normalization. The whole plane forces decreasing $x$ on timelike crossings; no return. For sine at $\sigma=\pi$, $b_x>0$, the analogous past end has factor $-4p$. Two increasing axial legs and a slow arc at $5\pi/2$ give a timelike return, so that orbit is not achronal.

**R15v8P2 · optional contact clarification.** A useful adversarial example in unit lengths is $b=1-(1-s)^2/(1+s)^3$. Smooth, centered, tail one, bounded spatial jets through four and $p(0)=5$: all three frame tests pass by dilation. At $s=1$ the axial Killing orbit has zero nonaffinity and is complete, yet on approach from inside $R_{ll}=-4E^2(1+s)^2(5-s)/(1-s)^3$. The incoming left ray is calibrated on the open ball $s<1$ since $b$ increases there, but **not** achronal in the full spacetime: go from the center to $x=2$ at speed $b+1/2$, take a slow semicircle at radius 2 where $b<1$, return from $-2$ at the same axial speed and wait at the target $x>-1$ near $-1$. Travel time stays bounded while direct null time diverges. This explicitly distinguishes a domain cut, an orbit and an approaching geodesic; it is my analytical check, not a v8 assertion about every contact.

## 5. Directionality, finite shortcut and averages

**P05b.6a–d, R15v7E3 — supported.** For nondecreasing subunit shifts the left calibration has strictly positive timelike derivative since $dx/dt>b(s)-1\ge b(x^2)-1$. A small bump preserves slope on its fixed compact support. Reflect decreasing compact profiles. For the other direction the positive null time root has derivative at most $1/2$ in squared transverse slope. Integration by parts on both halves gives gain $\int Q(x^2)[f^2/(2x^2)-ff'/x]dx$; no boundary term since $Q(x^2)=O(x^2)$. A fixed positive contribution beats the scaled ramp cost. Fix the ramp before shrinking $\epsilon$. Nonnegativity, not monotonicity, is used.

The chirp's relative loss through one is bounded by $\pi^2/2^{7/2}<1$ and thereafter by $2/[s(1+s)^{5/2}]$. It exceeds $1/4$ in shift for $s\ge1$ but has negative slope at $1/\sqrt2$. Bounding the derivatives separately gives $|Q''|\le|q|+2p^2<600$. With $N=8$, $\epsilon=10^{-3}$ the cubic ramp costs $3/20$, plateau gain is at least $7/40$, Taylor allowance $0.0096$. The claimed $1.22\times10^{-8}$ after the extra slope is conservative.

**Independent bound without a Taylor estimate.** On $0\le x\le16$ put $r=\sqrt{x^2+\epsilon^2 f(x)^2}$. It increases from $\epsilon$ to 16: on the ramp $x\ge8$, $|f'|\le3/16$. Since $0<dr/dx\le x/r\le1$ away from zero, the change of variable in the shifted $Q$ integral only loses $\int_0^\epsilon Q(r^2)dr\le\epsilon^3/3$ at the center. On $1\le r\le8$ the Jacobian excess is $(1-\epsilon^2/r^2)^{-1/2}-1\ge\epsilon^2/(2r^2)$ and $Q(r^2)>1/5$. Doubling gives gain at least $7\epsilon^2/40-2\epsilon^3/3$. After cost and $32\times10^{-10}$ delay the waiting margin is at least $2.1133\times10^{-8}$. This is a timelike shortcut on one segment, not a minimum or a result on the left ray. The chirp itself fails joint derivative control. Multiplying just its oscillatory correction by a smooth cutoff equal to one through $s=257$, zero from 258 and valued in $[0,1]$, preserves this segment, central slope and subunit range, restores bounded jets and thus permits joint smallness by dilation. This modified example is a hand extension, not the original tail.

**R15v5P1, P05b.8–10.** For affine half-length $a_\lambda$, $X=Ea_\lambda/\ell$ and $F_*=(1-b(\ell^2\sigma))^{-1}$, the left integral and mean are $-8EA_*(X)/\ell$ and $-4E^2A_*(X)/(\ell^2X)$; a positive affine stretch scales them inversely and inversely squared at fixed events. Divide by $\kappa$ only for total stress. Integrating $dH_*(v^2)/(2v)$ with $H_*=F_*-F_*(0)$ eliminates the origin term. For increasing profiles the integral of $H_*(\sigma)\sigma^{-3/2}$ from $S$ to $4S$ dominates $H_*(S)/\sqrt S$, proving sufficiency of tail integrability; both terms are nonnegative for necessity. For the finite mean equivalence, integrating $2v\,dA_*$ gives $H_*(X^2)=2XA_*(X)-2\int_0^X A_*(v)dv$; conversely a linear asymptote of $H_*$ contributes half its coefficient from each term of the first identity after dividing by $X$. No monotonicity needed there.

Powers have integrand $\beta(1+v^2)^{\beta-1}$, integrable below $1/2$, half inverse hyperbolic sine primitive at equality, integral asymptotic to $\beta X^{2\beta-1}/(2\beta-1)$ above. Mean zero below one, $-4E^2/\ell^2$ at one despite divergent integral, negatively divergent above. A compact bump alters the integral by a bounded amount. The log example's derivative is between $2\pm\sqrt2$ but its ratio has subsequential limits 1 and 3. For $F_*=\exp(\sigma^2)$ derivative comparison gives $A_*\sim\exp(X^4)/(2X)$, so both integral and mean diverge negatively despite completeness and global frame control. None bounds the boost $EF_*$.

## 6. Primary-source checks and earlier objections

Numbers 1–21 follow v8. I opened the equations and surrounding text, not just abstracts. These are comparisons, not a novelty determination.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): laboratory shift, tanh profile, $x=X_{\rm lab}-vt$ gives $b=v(f_{\rm lab}-1)$ only at constant speed here.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, separate external invariant, negative Euler weight, Dirac count. I use the displayed combination as a prescription, not a universal box sign independent of convention.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): $b''_{\rm MV}-2b'_{\rm MV}/3$ in the box channel; restore $\hbar$ and multiply by $\kappa$. Background gauge terms are additional.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(10), (12)–(15), [HTML](https://arxiv.org/html/hep-th/0307187v1#S2.E17) (6), (17)–(18): negative **covariant** variation and $+12\alpha$, consistent with the distinction in §2.
5. **R15b addressed.** [Rodal, GRG 55, 134](https://link.springer.com/article/10.1007/s10714-023-03182-9), [published 18 November 2023](https://api.crossref.org/works/10.1007/s10714-023-03182-9), journal Appendix A (A1)–(A5); [preprint PDF](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). The journal body remained subscription preview even through its PDF link; corresponding body equations **unchecked** there. His $G,r_1,I$ map to $-R,J-R^2/4,C^2$, no extra quarter. Keep $f_{\rm lab,ti}=-vf_{\rm lab,Xi}$, so $v(vf_{\rm lab} f_{\rm lab,Xi}+f_{\rm lab,ti})=bb_{xi}$. The final negative Hessian groups in (A5) give $-16[(s-u)^2+u(s-u)]q^2$. The tanh shape lacks exact plateaus. Zero-box projection is close algebra; arbitrary box and compact errors need more.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15)–(18) and ensuing plot discussion: specific invariant formulas, not a general angular bound.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach equation, not a square in this trace.
8. **R15v4P9, S05d/.5/.7 addressed.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14): relabel $z$, $vf_{\rm lab}'/\sqrt s=2p$; covariant $G_{01}=2p$, mixed $-2p$. At the interval mean-value slope the density is $-sp^2$ on the equator and the block is axial. Neither point need witness (1).
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and ensuing Eulerian return argument: special NEC precedent versus broader localization assumption; no curvature falloff needed here.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: type IV for his example, not a plateau theorem.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) assume circular blocks before the diagonal (3.50)–(3.53). Here $\pm2ip$ with a real transverse block excludes a timelike eigenvector: $2p[(v^0)^2+(v^1)^2]=0$.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) require neighborhood validity. In Appendix A's ordering the first wedge has coefficient $\varrho^2(1-b^2+2b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero arbitrarily close to a changing axial point.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling and approximate wall energy, not a trace law.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional prescription; (21)–(22) use singular coordinates; (23)–(24) test freely falling divergence at a superluminal horizon.
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then dynamical white-horizon growth in reduced dimension. No such premise in (5).
16. **R15e, R15M1/P2 addressed for signs.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): two mixed and two pure terms give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the final line. At $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both positive prefactors give the same signs. Common-phase numerators $a^2\mp a$ have opposite signs for $0<a<1$, and a period gives $2\pi a^2/(1+a^2/2)$ for the scalar mode. No absolute stress normalization or curved state.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) p. 2 (3)–(6): inverse-metric variation and $(-\Box+m^2+\xi R)\phi=0$; generalizing the mass potential changes the algebraic term and field derivative, not the improvement. No transfer of the Einstein-static state construction.
18. **R15v7P1 addressed.** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3) §3 pp. 6, 8, null speed and equation below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ is conserved, giving $E/(1-b)$ on the left. Timelike stationarity is stronger than §1's time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1) §2 (1)–(7) and following text: everywhere regular comoving tetrad versus laboratory static frame requiring $|vf_{\rm lab}|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458) §III (4)–(9): reflection-symmetric $2+1$ metric with $v=-b$, conserved quantity $-E$ in (6). Logarithmic time at finite affine simple crossing is already present; not transverse control of all geodesics or the tangent-contact Ricci test.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) pp. 2, 6, (2.1)–(2.3), Thms. 2.1, 3.2: bounded shift, lapse bounded above and away from zero, complete uniformly lower-controlled slices for global hyperbolicity. The sufficient future causal criterion also needs time-integrable lapse-gradient and extrinsic-curvature bounds. Here the latter fails for a stationary nontrivial wall, not evidence of incompleteness.
22. [Ayón-Beato et al.](https://arxiv.org/html/hep-th/0505086v1#S1.E2) (1)–(4): flat-space vanishing improved tensor, not just a curved-background field equation.
23. [Abellán–Bolívar](https://arxiv.org/pdf/2305.03736v1) §2.1 (3)–(8): spherical shift along $dr$, not a fixed Cartesian axis. Neither [22] nor [23] establishes priority for the log argument.

## 7. Reproducibility and release

**R1, S05a.6/.6, S10.4, S12b — public inputs yes, clean replay no.** I retrieved all nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously and compared the seven input hashes to both `SHA256SUMS` and the [receipt](../proofs/alcubierre-mode-trace/receipts.json) map. Both path histories begin at the same [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) on Dec 12 at 09:11:40 UTC. Both match the later export and the named project's read-only status text after removing line numbers and restoring final LF:

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`, [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines identical. `Wall` has two-sided derivatives through zero and decay only through $j$; `riemSq`, `ricSq`, `scalar`, `boxR` include the odd-time signs, $8uA'$ and both box subtractions. `residual` includes arbitrary affine functions; `density` is geometrized, `restPossible` a real block test, `mode` a scalar despite the comments. Challenge 75–88 and Main 260–277 have the same target type; `sorry` is in the specification. The proof assembles same-phase neighborhoods and integral positivity, unit plateau existence, each changing interval's density and block consequences, a separate scalar drop and the coefficient-dependent sign. No tensor derivation, quantum interpretation, exact mode integral value in the conclusion, type classification or §§4–5.
* [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f529326` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Lean `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607` has Mathlib resolved, requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, but `inputRev` tag `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
* Named `alcubierre-mode-trace` status: intact, verified. Dec 11 UTC partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16 → **plain 114** 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`; receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`. Status output explicitly warns the Mathlib manifest is out of date, also module-system imports and the Challenge hole. Export sidecar agreement is not historical cache evidence. Raw attempts and historical build/checker environment remain internal-only, not replayable from this export. Preserve the [warning and procedure](../proofs.md); require independent clean comparison of unchanged inputs recording actual package and checker revisions, warnings, output and exit. No proof job, replay or paranoid check here.

**S05a/.1, R15v4C1/P3 — derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v3. Static inspection only. Lines 169–479 differentiate before meridian restriction, transform all slots, contract and check divergence, axial signs and projection. Lines 480–516 mix an exact wedge with floating benchmark and phase probes, not an integral. Lines 520–628 check weighted algebra and a jet, not uniqueness or endpoints; 631–736 check alternation, polynomial integrals and constants but only sample the chirp. Digest checks require both sources. V8 §6 correctly warns about the misleading labels and success under disabled assertions. Guard the executable, correct labels, rebind the digest and independently reproduce before trusting output. No supplied code executed.

**R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** single key and numbered comparisons separate phase, angle, derivative caps and gravitational symbols. **R15v5E1/C1, R15v6E1, R15v7E2:** cap squares parenthesized, nested cases gone; I counted 54 display pairs, all separated from prose by blank lines. Source repair passes; actual publication rendering, especially aligned caps and new field and detour displays, unchecked. **R7/S10a/.2:** decline FRW merger, different reduction. **R9/S10c/.3/.10:** distinct conditional physics note, not propulsion or a pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** historical cosmology, Jordan-frame and order-reduction claims are not premises; unchecked here, no sibling clearance.

**S12a/S10.5:** this is the physics half only. Require independent correctness review and calculation on identical bytes. **R8/S12c:** recover and authenticate the original six-draft assessment; require a human QFT-on-curved-spacetime specialist to check state assumptions, subtraction, source split, derivative regime, omitted terms and prior work before submission. Hold remains even if the two minor suggestions are declined.

## 8. Independent runnable calculations

I ran these original blocks in isolated JavaScript eval, Bun 1.5.0. Exact invocation: `bun -` with each block separately on stdin, no imports or files. These are checks, not Lean or proofs by sampling.

**Tensor and field.** Use $\sigma=1$, set the code's local `d` to $\ell^2=x^2+y^2$ so all three angles have dyadic input. In coordinates $x=X_{\rm sh}+t/2$ the metric is Minkowski at the event; differentiate the *unfrozen* residual shift $b-1/2$ in these fixed coordinates. `g,gg` are first and second metric derivatives, `H` first-kind Christoffels. Compute curvature directly from metric Hessians and products. `box` traces the covariant Hessian using partials in $\sigma,u/\ell^2$ (zero second derivative in the latter). For the box test I use the hand scalar $(1+\sigma)^4\ell^2R=6\sigma+4\sigma^2+(6-16\sigma)u/\ell^2$, checked against contraction at the events. Field probe $\phi=1+\sigma+\sigma^2$, zero potential, $\xi=1/6$, off shell. Columns: $\ell^2R,3\ell^4C^2,\ell^4E_4,\ell^4 B,6\ell^2\operatorname{tr}T^\phi,\ell^2G_{00},\ell^2G_{01}$ in unit field amplitude. Then the first five projections, one-scalar Planck signals for $h/c=0,2/3$ at $10^6\ell_P$, and equator-minus-axis coefficients of the Einstein, scalar anomaly and box terms.

```js
console.log(Bun.version);
{
const A=[0,1,2,3],sg=[-1,1,1,1],sum=f=>A.reduce((r,i)=>r+f(i),0);
function probe(x,y){
  const d=x*x+y*y,u=x*x/d, vx=[.5,1,0,0], vy=[0,0,1,0];
  const S=A.map(i=>2*(x*vx[i]+y*vy[i])/d), X=vx.map(r=>2*x*r/d);
  const SS=(i,j)=>2*(vx[i]*vx[j]+vy[i]*vy[j]+(i===3&&j===3))/d;
  const g=(i,j,k)=>i+j===1?-S[k]/4:0;
  const gg=(i,j,k,l)=>i+j===0?S[k]*S[l]/8:i+j===1?(S[k]*S[l]-SS(k,l))/4:0;
  const H=(i,j,k)=>(g(i,j,k)+g(i,k,j)-g(j,k,i))/2;
  const R=(i,j,k,l)=>(gg(i,l,j,k)+gg(j,k,i,l)-gg(i,k,j,l)-gg(j,l,i,k))/2+
    sum(m=>sg[m]*(H(m,i,l)*H(m,j,k)-H(m,i,k)*H(m,j,l)));
  const r=(j,l)=>d*sum(i=>sg[i]*R(i,j,i,l)),t=sum(j=>sg[j]*r(j,j));
  const a=d*d*sum(i=>sum(j=>sum(k=>sum(l=>sg[i]*sg[j]*sg[k]*sg[l]*R(i,j,k,l)**2))));
  const j2=sum(i=>sum(j=>sg[i]*sg[j]*r(i,j)**2));
  const box=(p,q,m,n)=>d*sum(i=>sg[i]*(p*SS(i,i)+2*q*vx[i]**2/d+m*S[i]**2+
    2*n*S[i]*X[i]-sum(k=>sg[k]*H(k,i,i)*(p*S[k]+q*X[k]))));
  if(t!==(10-10*u)/16)throw Error('scalar');
  const B=box((-6+4*u)/16,-10/16,(2+14*u)/16,4/16);
  const field=3*box(18,0,30,0)-9*t-54*d*sum(i=>sg[i]*S[i]**2);
  return [t,3*a-6*j2+t*t,a-4*j2+t*t,B,field,r(0,0)+t/2,r(0,1)];
}
const rows=[[0,1],[1,1],[1,0]].map(v=>probe(...v));
for(const row of rows)console.log(row.join(' '));
const [a,m,b]=rows,delta=i=>a[i]+b[i]-2*m[i];
console.log('projection',a.slice(0,5).map((v,i)=>delta(i)).join(' '));
for(const h of [0,2/3])console.log('Planck',(((delta(1)-delta(2))/3+h*delta(3))/(240*Math.PI*1e24)).toExponential(8));
console.log('equator-axis',a[0]-b[0],(a[1]-b[1]-a[2]+b[2])/3,a[3]-b[3]);
}
```

Observed:

```text
1.5.0
0.625 -2.75 -1 -2.5 435.375 -0.0625 0
0.3125 -1.4375 0 0.84375 393.1875 -0.03125 0.25
0 0 1 3.625 351 0 0.5
projection 0 0.125 0 -0.5625 0
Planck 5.52621330e-29
Planck -4.42097064e-28
equator-axis 0.625 -0.25 -6.125
```

**Shortcut.** Unit chirp and cubic ramp as in §5. Rationalize the difference of the positive root from its zero-transverse-slope value at the shifted radius, then add the radial change. Midpoint cells per half, null time change and remaining time after increasing the slope; the last row evaluates the independent inequality, not a quadrature error estimate.

```js
{
const b=s=>s/(1+s)-2*Math.sin(Math.PI*s*s/2)**2/(1+s)**3.5;
const e=.001,delay=32e-10;
for(const n of [131072,262144,524288]){
  let dt=0;const h=16/n;
  for(let i=0;i<n;i++){
    const x=(i+.5)*h,v=Math.max(0,x/8-1),f=(1-v)**2*(1+2*v),fp=6*v*(v-1)/8;
    const l=b(x*x),r=b(x*x+(e*f)**2),z=(e*fp)**2;
    dt+=z/(1+Math.sqrt(1+(1-r*r)*z))+(l-r)/((1+l)*(1+r));
  }
  console.log(n,(2*h*dt).toExponential(8),(-2*h*dt-delay).toExponential(8));
}
console.log('lower bound',((7/40-3/20-2*e/3)*e*e-delay).toExponential(8));
}
```

Observed:

```text
131072 -9.06284733e-7 9.03084733e-7
262144 -9.06284733e-7 9.03084733e-7
524288 -9.06284733e-7 9.03084733e-7
lower bound 2.11333333e-8
```

## 9. Separate log-only attack — not v8 or receipt 114

**[P05h.4–7](../../logs/20261231T020002Z.md#negative-curvature-coupling-on-a-stationary-wall)** (`67c41882fef160b70b8a4c0ae8e07be785292818187a29e9c090f70cbef560a3`), smooth centered wall, finite nonzero tail, one stationary radial $C^2$ field and $C^2$ potential, constant $\xi<0$, signs [17], not [22–23]'s problems. **.4:** endpoint nonzero field contradicts regular uniqueness for $Z$; vanishing field jets through two force zero by the equator including the center argument above. For simple or quadratic zeros the log-distance system for $(Z,t_bZ_{t_b})$ has bounded coefficients, so both data cannot vanish faster than every power. Accumulating endpoints force vanishing field jets by Rolle. Thus a nonzero solution must start at zero without a flat plateau. **.5:** balancing wall and field orders $n_b,m_\phi$ gives $4m_\phi(m_\phi-1+2n_b)+\xi(14n_b^2-8n_b)=0$. The central field zero must be simple, hence $\xi=-4/(7n_0-4)$ for central wall order $n_0$. A double field zero elsewhere would require $2n_b+1$ dividing 15; $n_b=1,2,7$ all fail the integer $n_0$ test. **.6:** direct differentiation gives the stated flux derivative $(\xi/2-4\xi^2)|b|^{-2\xi}p^2\phi$. Its primitive $|b|^{-2\xi}(b^2\phi'+2\xi bp\phi)$ vanishes at finite endpoints even if the transformed field diverges. Oriented positive, the field must cross: strictly negative flux cannot return to zero or allow positivity forever with bounded shift. **.7:** the rational return must follow $3/8$; the stated polynomial there is $(11-9L^2)/32$ and increasing for the proposed range. I find a **stronger analytical check**, not a certified extension: no upper cutoff on $L^2$ is needed for this rational family. Work in $\sigma$ units, replacing the potential by $V_\ell=\ell^2\mathcal V$ and using primes in this paragraph's remaining calculation for $\sigma$ derivatives of profiles. Then $\xi=-4/3$. At the center write $\phi=D_1\sigma+D_2\sigma^2/2+o(\sigma^2)$, $D_1\ne0$. The order-two coefficient in three times the angular equation divided by $L^2$ is $88D_1+24D_2$, so the equator to first order gives $V_\ell''(0)=10D_2/D_1=-110/3$. At a return with nonzero slope put $r_b=b'/b$; the angular ODE is regular there, giving $\phi''/\phi'=-2r_b$, $\phi'''/\phi'=-2r_b'+4r_b^2-\xi A/(4b^2)$ in unit-profile notation. Differentiate the equator there and divide by the slope. The terms $4b^2r_b-4bb'$ cancel, leaving $V_\ell''(0)=-8\sigma r_b'+16\sigma r_b^2-20r_b-\xi(\sigma A/b^2+U)=(36-76\sigma)/[3\sigma(1+\sigma)^2]+4U/3>-76/3$ since $U>0$. Contradiction at the **same field value**, without a third derivative at the center. This leaves general resonant shapes undecided. The zero solution requires $\mathcal V'(0)=0$, effective factor one and the same constant-potential row as in §4; the factor is at least one even off shell for negative coupling. No quantum-source conclusion.

Coefficient check for this paragraph only, same isolated invocation `bun -`, ascending powers. The gap is multiplied by $3\sigma(1+\sigma)^2$; the last polynomial is the additional numerator multiplying $L^2/(1+\sigma)^2$ after this scaling.

```js
{
// s here is dimensionless. polynomials in s, coefficients from low to high.
const add=(...p)=>Array.from({length:Math.max(...p.map(v=>v.length))},(_,i)=>p.reduce((a,v)=>a+(v[i]||0),0));
const mul=(...p)=>p.reduce((a,v)=>add(...v.map((c,i)=>Array(i).fill(0).concat(a.map(x=>c*x)))),[1]);
const t=[0,1],w=[1,1],d=[1,2];
// Angular through order two, multiplied by 3. Center field slope 1, second derivative h.
for(const h of [0,1]){
  const y=[0,1,h/2],yp=[1,h],b=[0,1,-1],bp=[1,-2],bpp=[-2];
  const A=add(mul([8],b,bpp),mul([6],bp,bp));
  console.log('center',h,add(mul([12*h],b,b),mul([24],b,bp,yp),mul([-4],A,y)).slice(0,3).join(' '));
}
// 3s(1+s)^2 times the derivative of the equatorial RHS per unit field slope,
// moving the curvature term over to isolate the potential. Separate L^2 U term.
const r0=add(mul([24],d),[48],mul([-60],w),mul([4],[6,-16]));
const gap=add(r0,mul([110],t,w,w));
const shift=mul([4],t,t,add(mul([4],w),[2]));
console.log('return',r0.join(' '),'gap',gap.join(' '),'L^2 numerator',shift.join(' '));
}
```

Observed:

```text
center 0 0 0 88
center 1 0 0 112
return 36 -76 gap 36 34 220 110 L^2 numerator 0 0 24 16
```
