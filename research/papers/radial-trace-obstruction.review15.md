<!-- review: physics ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376 -->
# P05 / R15 · v9 · independent physical-relevance review

## Abstract

**Support the conditional exclusion; HOLD external submission.** Independent agent judgment, not peer review. I obtained SHA-256 `ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376` for [v9](radial-trace-obstruction.md). On the smooth four-dimensional, constant-speed, unit-lapse, flat-slice background with a comoving time-independent radial shift along one axis, central zero, finite nonzero tail and stated jet limits, the **exact** prescribed conformal trace fails for nonzero constant Weyl coefficient and affine extra trace. For one real conformal scalar, zero net box and the rational wall at one radius of $10^6\ell_P$, the difference is $5.5262\times10^{-29}\ell_P^{-2}$; all three global frame tests are below $0.002$. With constant extras the two-angle floor is $3.125\times10^{-13}\ell_P^{-2}$ to quoted precision. Even freeing the net box coefficient cannot remove a substantial mismatch there (§3 below). Neither this nor the complete, achronal examples construct a quantum state, realize the residual tensor or compare against a controlled effective-theory remainder. The new scalar and contact arguments survive my checks. Clean replay, artifact and provenance issues, publication rendering and human QFT-on-curved-spacetime review remain open.

## 1. Evidence and notation

I read the original [requests 002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [31 Dec 02:00 closeout and handoffs](../../logs/20261231T020002Z.md#radial-review) `cd320edebe49`, [03:00](../../logs/20261231T030002Z.md#incoming-radial-evidence) `9df1f7644748`, [04:00](../../logs/20261231T040002Z.md#other-incoming-checks) `06c3ac145c95` and the actual v8 pair below. Hashes here and in short tables are SHA-256 prefixes unless labeled as commits. I use 003's R15a–e and [011's numbering](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L72-L73); [035](../../logs/035-manuscript-reconciliation-after-consolidation.md#L7) instead uses a–d for S05a–d, e for ancillary checks. No old approval transfers.

**R15v8E4 — public snapshot check passes, not a provenance guarantee.** I fetched the [anonymous path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), hashed all eight public drafts, and matched all 13 raw reports at the [v8 commit](https://github.com/benbromhead/alcubierre_metric/tree/c4791a83208c4a302c9ba37fe87ac5a61f93d8fe/research/papers) to the original checkout. December 2026 UTC:

| Version | Day/time · commit | Draft digest | Assessments or change |
|---|---|---|---|
| 1 | 12 05:42:53 · `09bb91e9` | `8156af88ce9a` | [1](radial-trace-obstruction.review.md) minor, [2](radial-trace-obstruction.review2.md) narrow support/hold, [3](radial-trace-obstruction.review3.md) physics hold |
| 2 | 12 19:14:16 · `fdf8f323` | `a7debb750657` | intermediate |
| 3 | 12 21:11:06 · `916d338a` | `176cf8248485` | companion supplied |
| 4 | 28 09:23:30 · `a7c6805a` | `8ef1579d79e3` | reports 4–5 hold |
| 5 | 29 00:18:35 · `b9f894f9` | `25c607d4403c` | 6–7 hold |
| 6 | 29 19:19:31 · `b3d5cd40` | `4f92fd7a2468` | 8–9 hold |
| 7 | 30 11:21:38 · `a9265d9a` | `076731c38459` | 10–11 hold; same draft at v8's immediate parent `d0988fe5` |
| 8 | 31 02:23:09 · `c4791a83` | `178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a` | [12](radial-trace-obstruction.review12.md) `1e865bfe0e1de9fb2211d658c0cab5907758de29b28eb207dd3381f278317dbd`, [13](radial-trace-obstruction.review13.md) `59e9f9240f37c7e7f86e7ce169f04d69adc7d283a2e076ecfe0771dd47f87dca`, hold |

V9 is the local candidate, not those public bytes. Publication and anonymous recovery of its exact bytes and paired reports are unchecked.

| Symbol | Meaning in this report |
|---|---|
| $s,u,z_*,\ell,\sigma$ | Squared radius, squared axial distance, $u/s$, dilation length, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Dimensionless shift, limiting shift, derivatives of orders 1–4 in $s$ |
| $P,T,U,A,\mathcal F$ | $p^2,bq,4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Trace residual, same with literal square, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of Weyl, Euler, box and literal square; $\gamma/c,h/c,2\delta_s D_\gamma/(cs^2)$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,d_B,\alpha$ | Real scalar, Dirac and Maxwell counts, dimensionless box weight, matter-action square coefficient |
| $\phi,\mathcal V,\xi,Z$ | Additional classical radial field, potential, improvement coupling, $\lvert b\rvert^{7/4}$ |
| $N,r_b,d_1,d_2,\mathcal V_\ell$ | Integer wall power, logarithmic shift derivative in $\sigma$, central first and second field derivatives in $\sigma$, $\ell^2\mathcal V$ |
| $d,\mathcal R_i$ | Largest Planck or coefficient length; global sup of absolute frame components of $\nabla^i\mathrm{Riem}$ |
| $E,\lambda,l,\Pi,\mathbf y$ | Killing energy, affine parameter, left null tangent, longitudinal momentum, transverse position |
| $Q_*,f_*,\epsilon_*,r_*$ | $b/(1+b)$, detour ramp, displacement amplitude, displaced radius |
| $F_*,H_*,A_*,X,\beta$ | Reciprocal left gap, increment over central value, integrated dimensionless derivative, dimensionless axial cutoff, gap exponent |

## 2. Necessity, sign and extensions

**R15a, S05b/.2, S05b.2 — pass, §§1–3.** Set $x=X_{\rm lab}-vt$ in [1], giving $b=v(f_{\rm lab}-1)$, not $vf_{\rm lab}$. The Eulerian frame has $[e_0,e_i]=-b_i e_1$. Keeping this bracket and differentiating before choosing the meridian gives, for instance, $R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4$ and $R_{0313}=b_{zz}/2=p$ at $z=0$. The time-odd squares enter negatively. Tracing gives $R=U+uA$; the $u^2$ coefficients of $I,J$ are $32T^2+32TP+12P^2,24T^2+32TP+12P^2$. Adding the appropriate multiples of $A^2$ gives $16T^2/3,0$ for Weyl and Euler. The stationary divergence with determinant $-1$ gives $B=\Delta R-\partial_x(b^2\partial_x R)$ and coefficient $-4\mathcal F'$. My calculation in §8 also checks the full box independently of this divergence expansion.

Thus $2\delta_s D=s^2(16cT^2/3-4h\mathcal F')$ even with arbitrary affine offsets. Since $(bp)'=A/8+P/4$, nonnegative $A$ everywhere would pin $bp$ to zero by its endpoints, then force $p=0$, impossible. So $T<0$ somewhere. If $c\delta_sD\le0$ always, $(ch\mathcal F)'\ge4c^2T^2/3$ with primitive again zero at both ends, impossible. Only monotonicity, not integration of an uncontrolled fourth derivative, is needed. The radius follows the coefficients: unit rational $\delta_1D=(2c-27h)/48$ is negative for both $c=\pm1,h=1$ and vanishes for $h=2c/27$ despite $A=-5/8$. A plateau defeats strictness everywhere. Removing all curvature-square and box coefficients allows affine cancellation; a free quadratic offset can also kill the projection. Neither is a source construction.

**S05c/.4, S05c.1, R15v4C2 — §4.2 supported analytically.** The increment in $K$ is $r_\gamma A^2$. Removing 32 or 40 times $(bp^3)'$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Zero endpoint primitives force a negative witness at and below $-1/12$ and a positive one from $-4/75$ upward, using nontrivial slope and scalar drop respectively. For zero box the positive interior maximum of $|b|^{3/4}|p|$ has $A=0,K=3P^2$. In the gap, on the final nonzero component the weight's logarithmic derivative is $\mu p/b$ also for negative shift. The mixed coefficient in (6) is $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$ in v9's notation; both flux limits vanish. For negative $\tau$, $\mu=1/8$ gives positive diagonals; for positive $\tau$ eliminate the first. At double zero, either weak sign pins the flux. The matrix integrating factor then has a finite invertible limit at infinity, killing the vector $(T,P)$ without division by $p$. For $\mu=5/4$ the shifted square uses $B_\mu+9C_\mu/16=3$; sufficient only. The shrinking quartic preserves the simple unique zero through third-jet control, changes the base at $3/8$ by $-768(3/11)^3$, and the tail numerator divided by $s^2$ is negative from 2 onward. Only the compact remainder needs $\min A^2>0$. This defeats universal positivity, not noncancellation or general nonconformal matter.

**S05c.2, R15P1.1 — §4.3 supported.** Weight norm four and alternation of $8z_*^2-8z_*+1$ give the exact free-affine minimax $|\delta_sD_\gamma|/4$ even over continuous angles. Scaling by squared-radius width to the fourth power and integrating the reciprocal squared weight gives $1/(s_1s_2)$. Flat joins remove both primitives. The bounds $16/3,64/75$ interpolate with slope 84; the negative branch uses $4r_\gamma<0$. For nonnegative ratio on the $-2$ compact wall the resulting uniform floor is $64|c|/(3\ell^4)$. Without a first hit the displacement is at most $\eta/2$; at the hit $3\eta$ leaves the stated $2|\tau|\eta$ after quadratic allowance. For zero box differentiate the normalized absolute shift to power $7/4$ up to its peak instead. **R15v4C3/P6, C4/P7:** keep the older qualifications: arbitrary affine offsets can reset at an endpoint, leaving a supremum not attained; an odd cosine preserves the fourth zonal moment but leaves squared mean $1/3$ after optimal even adjustment. No general attainment from one moment.

## 3. Physical prescription, units and the constant-source test

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — conditional pass, abstract and §§5.1–2.** Light speed one, $(-+++)$, $G_N>0$. Negating the trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. With the stipulated smooth background, admissible state and gravitational trace only [2–4],

$$
(c,e,h_{\rm matter})/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right).
$$

The common factor comes from $\kappa\hbar/(4\pi)^2$. Minimal nonempty ordinary content: one real massless conformal scalar at coupling $1/6$, $c/\ell_P^2=1/(240\pi)\simeq0.00132629$, $e=-c/3$. No positive mathematical lower cutoff on nonzero $|c|$ or speed. Under $\delta g_{ab}=2\psi g_{ab}$ the volume and homogeneous curvature variations of the matter square cancel; $-12\alpha\int\sqrt{-g}R\Box\psi$ remains. With minus twice inverse-metric variation this shifts $h$ by $-12\kappa\alpha$. Starting with the displayed [2] prescription $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero assumes no other box contribution. A compensated move between sides cannot change the net law; this is not a literal $\gamma R^2$ trace. Extra gauge backgrounds are excluded. If the rest of the trace is affine, the tensor equation implies the impossible scalar equation. No traceless state term can restore that exact trace. Extra trace structures, changing the ansatz, or solving only perturbatively are different problems.

**R15v8P1 / P05g.10 — addressed.** For $b=\sigma/(1+\sigma)$ at $\sigma=1$, $\gamma=0$, equator minus axis in $(\ell^2R,\ell^4 C^2,\ell^4E_4,\ell^4B)$ is $(5/8,-11/12,-2,-49/8)$ (§8). With only a constant extra trace, the endpoint maximum is at least half of

$$
\left|5/(8\ell^2)-c/(4\ell^4)-49h/(8\ell^4)\right|.
$$

This is the actual scalar-model distinction, not a sharper estimate for arbitrary affine sources. At zero box and the quoted scale it is about $3.125\times10^{-13}\ell_P^{-2}$ after halving, versus $1.38155\times10^{-29}\ell_P^{-2}$ for the free-affine optimum. At the same sphere $h/c=2/3$ instead gives $\delta_sD=-4.42097\times10^{-28}\ell_P^{-2}$; at $\sigma=2$ its scaled difference is $5632/19683>0$. Only for zero box here does $(1+\sigma)^2\ge4\sigma$ locate the peak of the absolute projection at one. These are not maxima of $|D|$.

**R15v9P1 · minor clarity, abstract.** The numbers are reproducible from §5.2 but “a rational wall” and “the same sphere” leave the profile and radius implicit despite the new power family. Name $b=\sigma/(1+\sigma)$, $\sigma=s/\ell^2=1$ at evaluation, and distinguish existence of the fourth jet for the box from decay of the first three. This is not a sign or numerical error.

**R15v9P2 · optional robustness comparison, not a v9 theorem.** The endpoint bound alone can be tuned to zero with another net $h$. For the same one-scalar benchmark with no angular slope in the extra trace, combine nine times the endpoint difference with $-98\delta_sD$. On the ordered samples $0,1/2,1$ the weights $(-89,196,-107)$ kill both a constant and the entire box. Thus for **every** $h$,

$$
\max_{z_*\in\{0,1/2,1\}}|D(\ell^2,\ell^2 z_*)|
\ge \frac1{392}\left|\frac{45}{8\ell^2}-\frac{19c}{3\ell^4}\right|.
$$

This is $1.43495\times10^{-14}\ell_P^{-2}$ at $10^6\ell_P$. The bound is sharp on this sphere if *both* constant and box are freely adjustable: those two independent columns span the kernel of the weight row, so one can leave an alternating error with the prescribed weighted value. No simultaneous fit on other spheres, physical freedom to change theory, smallness at arbitrary $h$, or bound with a free angular slope is implied. This check separates a large Einstein-scale residual from the much smaller anomaly projection without assuming a measured subtraction.

## 4. Scalar realization and stress tests

**R15v7E1, P05h–h.3 — §5.1 passes.** The improvement in [17] gives $\xi(3\Box\phi^2-R\phi^2)$ in the trace. The gradient square is $4(s-b^2u)\phi'^2$; the angular part of the box on radial data is $-4u(b^2\phi')'$. Affinity holds even off shell and for sums, without dividing by $1-\kappa\xi\phi^2$. Minimal coupling gives zero central flux $b^2\phi'=0$, a constant tail at a critical potential value and propagation across every zero plateau by equatorial uniqueness. For $\xi>0$, $Z$ and its slope start from zero at the last shift zero. A nonzero field there would force zero $Z$ by regular uniqueness; at a simple field zero the weighted flux derivative is bounded by a constant times distance to power $1/\xi-1$ times the running maximum of $Z$. Integrating and dividing by the weight bounds $|Z'|$ by that maximum times a constant, a short-interval contradiction. A quadratic zero forces decreasing flux from zero. Three vanishing field jets imply $\mathcal V'(0)=0$; away from zero use ordinary uniqueness. At the center the integrating factor comparable to $s^{3/2}$ makes the weighted right side at most a constant times $s^{1/2}|\phi|$, again a short-interval contraction. The effective factor is exactly one for both on-shell cases. Off shell positive coupling reaches zero already at amplitude $1/\sqrt{\kappa\xi}$ and has no positive floor.

**R15v8E2 and E5 / P05h.4–10 — restricted transfer supported.** I tested one field and one $C^2$ potential, with the field $C^2$ in squared radius. The broader smooth-wall log arguments are not all in v9. At a finite zero endpoint nonzero field again contradicts regular uniqueness for $Z$; simple or quadratic field zeros make the log-distance system for $(Z,t_b Z_{t_b})$ bounded-coefficient ($t_b$ is distance to the endpoint). Grönwall excludes faster-than-every-power decay of both data. An accumulation forces three zero field jets by Rolle twice. Thus a nonzero solution cannot start after a smooth zero plateau. Matching wall order $n_b$ and field order $m_\phi$ gives $4m_\phi(m_\phi-1+2n_b)+\xi(14n_b^2-8n_b)=0$. A double zero at another wall endpoint would require $7N(2n_b+1)=7n_b^2+4n_b+4$, hence $2n_b+1$ divides 15; $n_b=1,2,7$ all give nonintegral $N$. The old rational $L^2\le11/9$ test used the first return after $3/8$ and the increasing bracket numerator $-2+4\sigma+(6-2L^2)\sigma^2$, nonnegative already there. Sufficient, not sharp.

For v9's powers, work in $\sigma$ units. The leading angular coefficient $L^2(14N^2-8N)$ forces $\phi(0)=0$; the equator and central estimate force $d_1=\mathcal V_\ell'(0)/6\ne0$ for a nonzero solution. Substitute $r_b=N/\sigma-N+O(\sigma)$ into the angular ODE. The pole gives $\xi=-4/(7N-4)$, the constant gives $(N+1)d_2=N(2+7N\xi)d_1$, and the equator gives $\mathcal V_\ell''(0)=10d_2/d_1$. With $d_1>0$ after joint reflection, the flux derivative is $(\xi/2-4\xi^2)|b|^{-2\xi}p^2\phi$ in unscaled variables. The expanded flux starts at zero; if the field stayed positive, a strictly negative upper bound eventually and bounded $|b|^{2-4\xi}$ would force $|b|^{2\xi}\phi$ negative. The first return is simple by regular angular uniqueness. There, not at the center, differentiating the angular ODE is legitimate. In the differentiated equator $4b^2r_b-4b\,db/d\sigma=0$. The same potential curvature must therefore equal

$$
\frac{N[16N-4-(4-16\xi)\sigma]}{\sigma(1+\sigma)^2}-\xi\ell^2U.
$$

An independent all-powers check: subtract the central value, discard the strictly positive $-\xi\ell^2U$, multiply by $(N+1)(7N-4)\sigma(1+\sigma)^2/N$, and subtract the nonnegative square $14N(\sigma-N)^2$. The remainder has **positive** coefficients in $\sigma,N-1$ (zeros omitted, §8). Thus equality is impossible for any allowed $N,L$. The result does not classify arbitrary resonant shapes, coupled fields or quantum states. For negative coupling the effective factor is at least one even off shell, with equality at field zeros. The only surviving field here is zero if $\mathcal V'(0)=0$.

**R5, S10d — §5.3.** Each full nontrivial wall has an axial point with opposite total null stresses $\pm4p/\kappa$ independent of $\Lambda$. WEC and SEC imply NEC by timelike limits, DEC implies WEC. Failures mean somewhere, not for every observer; the rows are separate when defined.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ from trace only | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace extra stress | unknown | unknown | unknown | unknown |
| Minimal classical scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar unspecified | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on shell for the stated powers: $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square. Constant fields at either potential sign distinguish the other tests. $G-\kappa T^Q$ at zero cosmological constant is a geometrized **residual tensor**, not realized matter even if conserved. Its NEC requires $\kappa T^Q_{ll}\le G_{ll}$ in each direction, not a norm inequality. On the complete calibrated rational line it would require $\kappa T^Q_{ll}\le-4E^2/\ell^2$ all along it, hence a negatively divergent quantum integral. That is a conditional requirement, **not** quantum stress determined by the trace, a proof of residual NEC or a resolution of 002's general question.

## 5. Regime, domain and causality

**R3 analogue, S10.1/.7 — §5.2.** I used $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$ and simultaneously $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$. Fixed-shape dilation gives $\ell^{-2-i}$ for $\mathcal R_i$. One Hessian and four gradient products give ordinary coefficient sums 9, then 10 and 9; four then five slots cost 16 then 20 connection terms, including differentiation of the frame multiplier in the second bound. Not logarithmic control through zeros or uniform boost control.

* Rational spatial caps $(1,2,10,72,696)$ give ordinary bounds $26,252,3036$ and frame bounds $26,1084,59124$ in unit lengths, floor one by $R_{0313}$ at zero. At $10^6\ell_P$ for either scalar box choice, $d=\ell_P$ and the tests are at most $2.6\times10^{-11},0.001084,5.9124\times10^{-8}$. This is microscopic despite the hierarchy. For integer powers the floor $|L|N/2^{N+1}$ at one and bounded spatial jets work for fixed parameters only; $|L|>1$ gives finite unit contact regardless of dilation.
* Smooth and polynomial compact $-2$ walls at $3/2$ have $b=-1$, unit slopes $-4,-315/64$, $q=0$; smooth axial $\ell^2R=208$, equatorial $\ell^2G_{00}=-24$. The zero-box, zero-square differences vanish there; $5/4$ gives about $23.9053,11.0093$ in $c/\ell^4$ units, **samples**. The switch circle has real reciprocal at least two thirds of the reciprocal center; the quotient induction starts with $3\exp(2)<32$, fourth spatial coefficient sum $172<256$. Caps $6,118,3010$ times $8192^{2+i}$ with floor 104 give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Subunit rescalings need their own nonzero slope floor. The polynomial is only $C^4$.
* Fixed compact perturbations, tangency and the cut chirp have bounded jets through four and respective unit amplitude floors $1,5,1$. Power and log gaps have reciprocal derivatives decaying as $O(\sigma^{-\beta-i})$ and $O(\sigma^{-1-i})$ with central floors $\beta,2$. For exponential gap use $2/\exp(1)$ at one and polynomial times exponential derivatives. Each permits joint smallness by dilation. Neither sine nor uncut chirp does: axial spatial derivatives of $R$ lead with $16\sqrt s\cos s$ and $128\pi^3s\sin(\pi s^2)$ in unit lengths. The chirp fourth jet leads with positive $16\pi^4\sqrt s\cos(\pi s^2)$ despite decay through $j$. No inferred EFT remainder from any of these finite-order checks.

**R4/R6 analogues, R15v4P5, R15v7E1, R15v8M1 — §5.3 scope restored.** Temporal $t$ and bounded shift give bounded causal coordinate speed and finite-time spatial limits, hence Cauchy slices in the full chart. The relaxed theorem alone permits $b=s$, $x=\tan t$ missing later slices, and $b=0$ with zero integral. Neither is a §1 wall. A time cut extends and can be incomplete; on flat plateaus $G=0$ passes all four non-strict conditions and zero additions solve the trace locally, not after extension through the wall. Two distinct squared cosines per sphere fit arbitrary affine data. No hemisphere or proper-map conclusion.

**R15v8E3 / P05b.12–14 — completeness and extension distinguished.** For strict subunit shift (9) bounds $\dot x,x$ on finite affine intervals and $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. Outside the core subtract $x\mathbf y\cdot\dot{\mathbf y}/|\mathbf y|^2$ from $\Pi$: the radial force cancels and remaining terms cost at most $|\dot x||\dot{\mathbf y}|/|\mathbf y|+3|x||\dot{\mathbf y}|^2/|\mathbf y|^2$. Inside, compact spatial closure gives a uniform gap and controls smooth cutoff errors. The square-root correction is absorbable into half the momentum plus a constant. Grönwall controls all velocities and positions both ways, even spacelike or zero-energy data. The $C^2$ metric through the origin gives locally Lipschitz flow. A short exiting geodesic contradicts completeness in a proper connected same-dimensional $C^2$ extension; the stronger **continuous** inextendibility uses [22] with time orientation, global hyperbolicity and timelike completeness, not completeness of a cut.

Reflect first contact to $b(a_c^2)=1$. The rotation-fixed axis is totally geodesic. Left null $\dot x=-E,\dot t=E/(1-b)$ has finite length $a_c/E$ to contact, infinite time by the Lipschitz gap. A unit timelike launch $E>1$ has $-E\le\dot x\le-\sqrt{E^2-1}$ and $(1-b)\dot t\to E$ at **both** ends, hence both times diverge within proper half-length $a_c/\sqrt{E^2-1}$. The axial Ricci contraction is $-2[bp+2u(T+P)]+4p\dot t\Pi$, with $\Pi/\dot t\to-1$. As for the null contraction $-4E^2p/(1-b)^2$, the divergent reciprocal on a finite interval forces unboundedness along a sequence. No regular $C^2$ continuation of those geodesics, even at flat contact; not a signed limit, global inextendibility or a claim for $E=1$. Without the center condition a constant unit shift is complete and flat.

**R15v8P2 / P05b.16 — addressed.** For $b=1-(1-s)^2/(1+s)^3$, $p=(1-s)(5-s)/(1+s)^4$; the axial contact orbit is affine complete since $p(1)=0$, whereas the approaching left ray has $R_{ll}=-4E^2(1+s)^2(5-s)/(1-s)^3$. Inside $s<1$ the left calibration increases strictly on timelike curves since $dx/dt>b(s)-1\ge b(x^2)-1$. In the full spacetime the proposed detour works: for example arc speed $1/25<9/125$ at radius two costs $50\pi$ in time, axial legs together cost at most eight, and the target admits waiting. Direct time diverges. Finite-time extension across the cut need not preserve achronality. At the two compact $-2$ midpoints instead the whole plane forces decreasing timelike crossings; the orbit is achronal with future-integrable affine increment proportional to $\exp(b_xt)dt$, $b_x<0$. The sine contact at $\pi$ has the opposite time end and a timelike return via $5\pi/2$. Affine curvature divergence there concerns each orbit, not all possible extensions.

**R15v7E3, R15v8E1 / P05b.6a–g — supported.** Left calibration applies to nondecreasing subunit examples including the small bump; reflect for decreasing shifts. For right travel the positive null root has derivative at most $1/2$ in squared transverse slope. The radial gain after parts uses $Q_*(x^2)[f_*^2/(2x^2)-f_*\partial_xf_*/x]$ with zero central boundary. Nonnegativity, not monotonicity of the shift, suffices; fix large ramp width before small amplitude. The chirp stays subunit and nonnegative by relative loss at most $\pi^2/2^{7/2}$ through one and $2/[s(1+s)^{5/2}]$ thereafter. Its slope at $1/\sqrt2$ is negative. $|p|<15,|q|<125$ imply $|Q_*''|<575$. At width 8 the cubic ramp costs $3/20$, gain at least $7/40$ and Taylor allowance at most $0.0096$ in the bracket. After delay $32\times10^{-10}$ the conservative margin is $1.22\times10^{-8}$. More directly $r_*'= (x+\epsilon_*^2 f_*\partial_x f_*)/r_*$ lies in $(0,1]$ for $x>0$. The excess inverse Jacobian on $[1,8]$ is at least $\epsilon_*^2/(2r_*^2)$ while each central loss costs at most $\epsilon_*^3/3$. Thus the stronger waiting margin is at least $2.11333\ldots\times10^{-8}$ at $\epsilon_*=10^{-3}$. Cutting only the oscillatory term between 257 and 258 leaves the whole segment unchanged. Dilation gives endpoints $\pm16\ell$, displacement $10^{-3}\ell$, margin multiplied by $\ell$; not an optimum or a verdict on the chirp's left ray.

**R15v5P1 / P05b.8–10.** On the complete calibrated line the integral and mean are $-8EA_*(X)/\ell$ and $-4E^2 A_*(X)/(\ell^2 X)$, scaling inversely and inversely squared under affine stretch at fixed events. Divide by $\kappa$ for total stress only. Subtract $F_*(0)$ before integrating by parts. Under monotonicity the tail integral of $H_*(\sigma)\sigma^{-3/2}$ from $S$ to $4S$ dominates $H_*(S)/\sqrt S$, controlling the boundary term; nonnegativity gives necessity. The mean equivalence needs no monotonicity: $H_*(X^2)=2XA_*(X)-2\int_0^X A_*(v)dv$ gives one direction and each term of the reciprocal integration by parts gives half the linear coefficient in reverse. For powers the integral changes behavior at $1/2$ (logarithmic there), mean at one (constant negative there); a compact bump changes the integral by a bounded amount. The log modulation gives bounded derivative but subsequential ratios 1 and 3. Differentiating $\exp(X^4)/(2X)$ confirms the exponential example's divergent negative mean. Frame bounds do not bound $EF_*$.

## 6. Primary texts and scope of overlap

I opened the following passages; numbering 1–23 follows v9, 24–25 are log comparisons only. These are not novelty certificates.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): laboratory lapse, shift, tanh profile and translation as in §2 above.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and following count sentence: Weyl plus two-thirds box, negative Euler weight, Dirac not Weyl spinor count. I use the displayed prescription, not a universal box convention.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): box weight $b''_{\rm MV}-2b'_{\rm MV}/3$, separate gauge terms, restore $\hbar$.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6),(9)–(10),(12)–(15); [HTML (6),(17)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus **covariant** variation, hence their printed $+12\alpha$.
5. **R15b addressed with access limit.** [Rodal, GRG 55, 134, 18 November 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9), journal Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3),(9)–(12),(16),(18). His $G,r_1,I$ are $-R,J-R^2/4,C^2$, no extra quarter. Keep $f_{{\rm lab},ti}=-vf_{{\rm lab},Xi}$, so $v(vf_{\rm lab}f_{{\rm lab},Xi}+f_{{\rm lab},ti})=bb_{xi}$. Last negative (A5) groups give $-16[(s-u)^2+u(s-u)]q^2$. The tanh does not have exact flat ends. Zero-box projection is close algebra; arbitrary box and compact bounds require more. The [direct journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) also yielded subscription preview; corresponding body equations **unchecked** there.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15)–(18) and plot discussion: specific invariants, not a general angular lower bound.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach tensor law, not this trace.
8. **R15v4P9, S05d/.5/.7.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14): relabel travel axis $z$, $vf'_{\rm lab}/\sqrt s=2p$. Covariant axial $G_{01}=2p$, mixed $-2p$. Appendix A.1 gives equatorial $-sp^2$ and the axial real-block contradiction at the same mean-value squared radius, not the same point or necessarily the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and following observer argument: Alcubierre NEC precedent versus broader localization/return assumptions.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c caption and “Axis of motion cut”: type IV on his cut, not a plateau theorem.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) start with circular blocks before (3.50)–(3.53). Here the longitudinal pair $\pm2ip$ and real transverse block exclude a timelike eigenvector for $p\ne0$.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and following sentence require neighborhood validity; the first wedge in Appendix A's order has coefficient $2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23),(25)–(29): short sampling and approximate thickness and energy, not this exact trace.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional prescription, singular coordinates in (21)–(22), freely falling divergence test in (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and discussion: leading cancellation then dynamical white-horizon growth in reduced dimension.
16. **R15e, R15M1/P2 addressed for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): the four bilinears give $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$ in the numerator, twice the final line. With $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both positive factors preserve the signs at the same phase $a^2\mp a$, $0<a<1$. A period gives $2\pi a^2/(1+a^2/2)$ for the scalar mode. No imported normalization or curved state.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation and $(-\Box+m^2+\xi R)\phi=0$; general potential changes the algebraic and field derivative terms, not the improvement. No transfer of the Einstein-static state.
18. **R15v7P1 addressed in [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3) §3 pp. 6,8, speed equation and equation below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ conserved, giving $E/(1-b)$ on the left. Timelike stationarity stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1) §2 (1)–(7) and ensuing text: regular comoving tetrad versus laboratory static restriction $|vf_{\rm lab}|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458) §III (4)–(9): reflection-symmetric $2+1$, velocity $-b$, conserved quantity $-E$; logarithmic time at finite affine simple crossing already present, not the general transverse estimate.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) pp. 2,6 (2.1)–(2.3), Theorems 2.1, 3.2: positive bounded lapse away from zero, bounded shift and complete uniformly controlled slices for global hyperbolicity; time-integrable lapse-gradient and extrinsic-curvature majorants for a sufficient future causal test. The latter curvature bound fails here by stationarity, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) p. 1 definition and Theorem 1: at least $C^2$, time-oriented, timelike geodesically complete and globally hyperbolic; same-dimensional $C^0$ inextendibility as applied in §5 above, not on the incomplete branch.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) pp. 1–2 shape after (2), “Horizons” (14) and following massive normalization: interior quartic gives radius $R_{\rm wall}/v^{1/4}$ for constant $v>1$. Their lab speed and particular front-horizon approach are not the general comoving proper-time estimate.
24. [Ayón-Beato et al.](https://arxiv.org/html/hep-th/0505086v1#S1.E2) (2)–(4): vanishing improved tensor on Minkowski, not just the wall field equation.
25. [Abellán–Bolívar](https://arxiv.org/pdf/2305.03736v1) §2.1 (3)–(8): shift along $dr$, not a fixed Cartesian direction.

## 7. Formal boundary and remaining gates

**R1, S05a.6/.6, S10.4, S12b — public inputs yes, replay open.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) returned anonymous HTTP 200 matching this checkout. The seven input digests match [checksums](../proofs/alcubierre-mode-trace/SHA256SUMS) and [receipt](../proofs/alcubierre-mode-trace/receipts.json).

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`; [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines identical. `Wall` requires two-sided derivatives including zero and decay only through $j$. `riemSq`, `ricSq`, `scalar`, `boxR` match (2)–(4), including odd-time signs, $8uA'$ and both subtractions; `residual` includes arbitrary affine functions. `density` is geometrized; `restPossible` only the two real block equations; `mode` only a function. Challenge 75–88 ends the specification in `sorry`; Main 260–277 assembles same-phase neighborhoods and integral positivity, unit plateau existence, every changing interval's density and block witness, separate scalar drop, then sign after coefficient choices. Not a formal proof of the metric bridge, type classification, exact integral value in the conclusion, states or §§4–5.
* [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects solely `WarpSource.subvacuum_and_source_obstruction`, Challenge to Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa` resolves Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`, agreeing with the Lake request and export HEAD despite `inputRev` tag `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
* [Report 3](radial-trace-obstruction.review3.md) records Dec 11 partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16 UTC. Receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114 at 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, matched sidecar. Both public source path histories begin at the [same backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) Dec 12 09:11:40 UTC, after v1, with the same hashes, not separate public precommitment. Raw attempts and historical environment/cache are internal-only, not replayable from this export. Preserve the [manifest warning](../proofs.md); require independent clean comparison on unchanged inputs recording resolved package and checker revisions, warnings, output and exit. No proof job, fresh replay or paranoid comparison here.

**S05a/.1, R15v4C1/P3 — derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches [public v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/alcubierre/verify_p05_invariants.py). Static inspection, not execution: lines 169–479 differentiate the coordinate metric before meridian restriction, transform all slots, contract and test the box and projection; 480–516 mix exact wedge with floating benchmark and phase probes, not an integral; 520–628 check weighted algebra and one jet, not uniqueness or endpoints; 631–736 include polynomial integrals but only two floating chirp probes. Lines 739–764 need both sources. Removing assertions leaves success messages. V9 §6 warns correctly, but the executable needs an assertion guard and accurate non-macroscopic, mixed-exactness, phase and asymptotic labels, then a fresh binding and independent check.

**R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** the single key, derivative caps, phase/angle distinction and numbering work. **R15v5E1/C1, R15v7E2:** spatial powers parenthesized, nested cases gone, 62 display pairs with blank outer boundaries. **R15v6E1:** inspect the actual typeset release, especially the new return and detour formulas; source inspection is not target rendering. **R7/S10a/.2:** decline FRW merger, different geometry and reduction. **R9/S10c/.3/.10:** conditional mathematical physics, not propulsion or a replay method. **S10.9, S11a/a.1, S11b/b.1/b.2:** historical cosmology, Jordan-frame and order-reduction questions are not premises, unchecked here; no sibling clearance.

**S12a/S10.5:** this is the physics assessment only. Require an independent same-digest correctness report with its own executed calculation. **R8/S12c:** recover and authenticate the underlying six-draft assessment, not just 002. Require a human specialist in quantum field theory on curved spacetime to assess the exact candidate's state assumptions, subtraction, split, scales, omitted terms and literature before submission. Agent judgments cannot substitute.

## 8. Independent runnable calculations

I executed the following original blocks separately in isolated JavaScript eval, Bun 1.5.0. Standalone command for each: `bun -` with the block on stdin. No imports, evidence code or files. These are calculations, **not Lean**.

**Frame and anomaly.** Code-local `d` is $\ell^2$, `X` the coordinate tuple with time slot zero, `Q` is $\ell^2+s$. For the rational wall, form the bracket and Koszul connection multiplied by `Q²`, their frame derivatives and curvature multiplied by `Q⁴`. `dg` omits the final factor `Q` for spatial differentiation or `s` for $e_0$. The scaled scalar numerator is degree at most four along any coordinate line: terms are products of two linear scaled gradients or a quadratic times `Q` or `s`. Hence the five-point first and second stencils on the **numerator** are exact, not a small-step approximation. Apply the quotient rule, then trace the frame Hessian including connection terms. Integer/dyadic operations at these nodes are small and exact until the final Planck decimals. Rows are $\ell^2 R,3\ell^4 C^2,\ell^4 E_4,\ell^4 B$ on the equator, midpoint and axis at $\sigma=1$, using a different transverse direction for the midpoint. Then weighted rows and corresponding one-scalar zero-box lower bounds in inverse Planck area; last row independent of box.

```js
{
console.log(Bun.version);
const V=[0,1,2,3],sg=[-1,1,1,1],sum=f=>V.reduce((a,i)=>a+f(i),0);
function frame(d,X,full=false){
  const s=sum(i=>X[i]**2),Q=d+s;
  const grad=i=>2*d*X[i];
  const dg=(i,j)=>2*d*((i||1)===j?Q:0)-8*d*X[i||1]*X[j];
  const C=(i,j,k,h=-1)=>{
    const v=a=>h<0?grad(a):dg(h,a)*(h?s+d:s);
    return k!==1?0:(j===0?v(i):0)-(i===0?v(j):0);
  };
  const G=(i,j,k,h)=>sg[k]*(C(i,j,k,h)-C(j,k,i,h)+C(k,i,j,h))/2;
  const R=(a,b,i,j)=>G(j,b,a,i)-G(i,b,a,j)+sum(m=>
    G(i,m,a)*G(j,b,m)-G(j,m,a)*G(i,b,m)-C(i,j,m)*G(m,b,a));
  const ric=(b,j)=>sum(i=>R(i,b,i,j)),S=sum(i=>sg[i]*ric(i,i));
  if(!full)return S;
  const I=sum(a=>sum(b=>sum(i=>sum(j=>sg[a]*sg[b]*sg[i]*sg[j]*R(a,b,i,j)**2))));
  const J=sum(i=>sum(j=>sg[i]*sg[j]*ric(i,j)**2));
  const W=d*d/Q**8,g=[0],H=[0];
  for(let i=1;i<=3;i++){
    const a=t=>frame(d,X.map((u,j)=>u+(i===j?t:0)));
    const m=a(-2),n=a(-1),o=a(1),p=a(2);
    const D=(m-8*n+8*o-p)/12,T=(-m+16*n-30*S+16*o-p)/12;
    g[i]=(D-8*X[i]*S/Q)/Q**4;
    H[i]=(T-16*X[i]*D/Q+(80*X[i]**2/Q**2-8/Q)*S)/Q**4;
  }
  g[0]=s*g[1]/Q;
  H[0]=s*(grad(1)*g[1]/Q**2+s*H[1]/Q)/Q;
  const B=sum(i=>sg[i]*(H[i]-sum(k=>G(i,i,k)*g[k])/Q**2));
  return [d*S/Q**4,W*(3*I-6*J+S*S),W*(I-4*J+S*S),d*d*B];
}
const rows=[[1,[0,0,1,0]],[2,[0,1,0,1]],[1,[0,1,0,0]]].map(([d,X])=>frame(d,X,true));
for(const row of rows) console.log(row.join(' '));
const dot=v=>V.map(j=>rows.reduce((a,row,i)=>a+v[i]*row[j],0));
for(const w of [[1,-2,1],[1,0,-1],[-89,196,-107]]){
 const [r,c3,e,b]=dot(w),mag=w.reduce((a,z)=>a+Math.abs(z),0);
 const bound=Math.abs(r*1e-12+(c3-e)/(720*Math.PI*1e24))/mag;
 console.log([r,c3,e,b].join(' '),bound.toExponential(9));
}
}
```

Observed:

```text
1.5.0
0.625 -2.75 -1 -2.5
0.3125 -1.4375 0 0.84375
0 0 1 3.625
0 0.125 0 -0.5625 1.381553325e-29
0.625 -2.75 -2 -6.125 3.125000000e-13
5.625 -37 -18 0 1.434948980e-14
```

**Negative-coupling return.** Starting from the differentiated equator $-8(1+\xi)\sigma r_b'+(16-14\xi)\sigma r_b^2-20r_b-\xi\ell^2 U$, insert $r_b=N/[\sigma(1+\sigma)]$ and the pole value of $\xi$. `num0,num1` form the first three terms after clearing $(7N-4)\sigma(1+\sigma)^2/N$. Subtract the center and the square as in §4. Rows are ascending powers of $\sigma$, columns ascending powers of $N-1$. This exact polynomial test does not rely on simulated nodes or on differentiating three times at the center.

```js
{
// m=N-1. Polynomial coefficient arithmetic over m only.
const add=(...a)=>Array.from({length:Math.max(...a.map(v=>v.length))},(_,i)=>a.reduce((z,p)=>z+(p[i]??0),0));
const mul=(...a)=>a.reduce((p,q)=>add(...q.map((c,j)=>Array(j).fill(0).concat(p.map(x=>c*x)))));
const n=[1,1],g=[3,7],j=[2,1],a=mul([20],[11,7]);
const num0=add(mul([8],add(g,[-4])),mul(add(mul([16],g),[56]),n),mul([-20],g));
const num1=add(mul([16],add(g,[-4])),mul([-20],g));
const rem=[add(mul(j,num0),mul([-14],n,n,n)),add(mul(j,num1),a,mul([28],n,n)),add(mul([2],a),mul([-14],n)),a];
for(const p of rem)console.log(p.join(' '));
}
```

Observed:

```text
58 258 314 98
96 64 0
426 266
220 140
```
