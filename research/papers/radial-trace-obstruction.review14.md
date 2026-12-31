<!-- review: correctness ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376 -->
# P05 / R15 · v9 · independent correctness review

## Abstract

**Support the scoped mathematics; HOLD external submission.** Independent agent assessment, not peer review. I obtained SHA-256 `ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376` for [v9](radial-trace-obstruction.md). The signed projection concerns a four-dimensional constant-speed, stationary comoving, unit-lapse shift along one axis on flat slices, radial in squared distance with the stated central zero, nonzero finite tail and jet limits. It excludes an **exact** trace with constant nonzero Weyl coefficient and affine extras, not general sources. One conformal scalar, zero net box and rational scale $10^6\ell_P$: difference $5.5262\times10^{-29}\ell_P^{-2}$, constant-extra endpoint floor about $3.125\times10^{-13}\ell_P^{-2}$, simultaneous frame tests below $0.002$. I find no counterexample to the new integer-power field exclusion, timelike criterion, contact and detour distinctions. These are analytical, not certified by the archived proof. Replay, companion safeguards, final rendering, provenance and human specialist review remain open.

## 1. Evidence and notation

I used the original checkout for v8 `178eda6beb7c72de3a499d0d1163abc55ae29c3dcf77612000d84c7e47078d2a`, [12](radial-trace-obstruction.review12.md) `1e865bfe0e1de9fb2211d658c0cab5907758de29b28eb207dd3381f278317dbd` and [13](radial-trace-obstruction.review13.md) `59e9f9240f37c7e7f86e7ce169f04d69adc7d283a2e076ecfe0771dd47f87dca`, not for the candidate. I checked [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, the [closeout](../../logs/20261231T020002Z.md#radial-review) `cd320edebe49`, [incoming node test](../../logs/20261231T030002Z.md#incoming-radial-evidence) `9df1f7644748` and [next recheck](../../logs/20261231T040002Z.md#other-incoming-checks) `06c3ac145c95`; these log hashes agree in both checkouts. Hashes abbreviated hereafter are SHA-256 prefixes unless marked commit.

**R15v8E4 — checked.** I retrieved the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed all eight raw versions, v8's immediate parent and both v8 reports anonymously (HTTP 200). December 2026 UTC, day/time · commit → digest, in order:

- 12 05:42:53 · `09bb91e9` → `8156af88ce9a` (reports 1–3, minor then holds); 12 19:14:16 · `fdf8f323` → `a7debb750657`; 12 21:11:06 · `916d338a` → `176cf8248485` with companion. No pair inferred on v2–3.
- 28 09:23:30 · `a7c6805a` → `8ef1579d79e3` (4–5); 29 00:18:35 · `b9f894f9` → `25c607d4403c` (6–7); 29 19:19:31 · `b3d5cd40` → `4f92fd7a2468` (8–9); 30 11:21:38 · `a9265d9a` → `076731c38459` (10–11); 31 02:23:09 · [c4791a83](https://github.com/benbromhead/alcubierre_metric/commit/c4791a83208c4a302c9ba37fe87ac5a61f93d8fe) → v8 above (12–13). Parent `d0988fe5` still v7. Preserve all holds; v9 is local evidence. After publication check immutable v9 and both reports anew.

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*,\ell,\sigma$ | Squared radius, squared axial distance, $s-u$, $u/s$, dilation length, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Shift, tail and successive four derivatives in $s$ |
| $P,T,F,U,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Affinely adjustable residual, same plus literal square, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of Weyl, Euler, box, literal square; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $Y,W,\mathcal E$ | Unit normalized transition, squared-radius width, three-sample error supremum |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts; finite matter-action square coefficient |
| $\phi,\xi,\mathcal V,Z_b$ | Additional classical radial field, curvature coupling, potential, $\lvert b\rvert^{7/4}$ |
| $N,\zeta,w_0,f,\psi,D_N,V$ | Integer shift exponent, $\sigma/(1+\sigma)$, $1-\zeta$, field in $\zeta$, $f/\zeta$, $7N-4$, $\ell^2\mathcal V$ |
| $d,\mathcal R_i$ | Maximum Planck or absolute coefficient square-root length; global frame suprema of $\nabla^i\mathrm{Riem}$ |
| $E,\lambda,l,\Pi,\mathbf y,\mathbf V$ | Killing energy, affine parameter, left null tangent, longitudinal momentum, transverse position and cutoff vector |
| $Q_*,f_*,N_*,\epsilon_*$ | $b/(1+b)$, detour ramp, half-width and displacement |
| $F_*,H_*,A_*,X_*,a_\lambda$ | Inverse left gap, increment from center, integrated dimensionless derivative, dimensionless cutoff and affine half-length |

## 2. Metric and scalar reduction

**R15a, S05b/.2, S05b.2 — pass, §§1–3.** For the orthonormal coframe $(dt,dx-bdt,dy,dz)$, torsion freedom with $[e_0,e_i]=-b_i e_1$ gives symmetric spatial expansion and rotation $(b_j\delta_{i1}-b_i\delta_{j1})/2$. The commutator contributes $-b_jS_{1i}$ in $R_{0i0j}$. Before setting the third spatial coordinate to zero I get, for transverse indices $a,d'$,

$$
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_xb_a,\quad R_{0a0d'}=-3b_ab_{d'}/4,\quad R_{1a1d'}=-b_ab_{d'}/4,\quad R_{0i1a}=b_{ia}/2.
$$

Thus $R_{0313}=p$ on the meridian. Contracting with $-+++$ gives (2), $G_{00}=-wP$, and (3) with factor four per pair entry, doubled off diagonal and negative for odd time parity. In particular $E_4=16P+32pqw$. The quadratic coefficients of $I,J$ are $32T^2+32TP+12P^2,24T^2+32TP+12P^2$; adding the appropriate multiple of $A^2$ leaves $16T^2/3,0$ for Weyl and Euler. This is not positivity of $C^2$. With determinant −1 and stationarity the box is the spatial Laplacian less $\partial_x(b^2\partial_x)$; $8uA'$ is the Laplacian cross term and only the subtraction contributes $-4\mathcal F'$ at order two. See §7 for an independent frame calculation.

The difference annihilates arbitrary affine terms and takes $u^2$ to $s^2/2$. Assuming $A\ge0$ forces $(bp)'=A/8+P/4\ge P/4$, impossible since both primitive endpoints vanish and $L\ne0$. Thus $T<-3P/4$ somewhere. Failure of (1) forces $(ch\mathcal F)'\ge4c^2T^2/3$, contradicting identical endpoint pinning. No integral or continuity of $k$ needed. At unit rational radius $A=-5/8$, $\mathcal F'=9/32$; $(2c-27h)/48$ is negative for both $c=\pm1,h=1$ and zero for $h=2c/27$. No common drop/sign witness is asserted. Plateaus defeat every-sphere strictness; $c=e=h=0$ allows affine cancellation; a free quadratic addition can cancel the projection.

**S05c/.4, S05c.1, R15v4C2 — §4.2 passes.** Removing 32 or 40 times $(bp^3)'=P^2+3TP$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$ from $A^2$. By endpoint pinning these force a negative witness through $-1/12$ from below and positive from $-4/75$ upwards, including equality (use (1) for nonnegative ratio). At $\tau=0$ an interior positive maximum of $|b|^{3/4}|p|$ forces $A=0$ and $K=3P^2$. In the gap differentiate the weight only after the last zero: logarithmic derivative $\mu p/b$ even for negative shift. The mixed coefficient cancels by $3J_\mu=96r_\gamma-4\tau\mu(6+8\nu)$; the remaining $P^2$ coefficient is $36r_\gamma-24\tau\mu\nu-\nu J_\mu$. Both flux limits vanish. Negative box ratio permits $\mu=1/8$ with both positive; positive permits cancelling the $T^2$ coefficient. If both vanish a weak sign pins the flux. Using $8bT'=bA'-12pT$, $bP'=2pT$ yields the displayed system. Multiplication by the inverse matrix exponential gives a constant tending to zero without dividing by $p$, impossible. The $5/4$ weight gives $B_\mu+9C_\mu/16=3$ and the sufficient two-sign strip, not necessity.

The shrinking quartic preserves the unique simple zero by uniform smallness through order three. At $3/8$ the fourth jet decreases by 24, giving $36(8/11)^8-768(3/11)^3<0$ for the base. The tail numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$ from 2. Only the compact remainder needs a positive minimum of $A^2$; zero uses jets, not division. This defeats universal positivity, not exclusion.

**S05c.2, R15P1.1 — §4.3 passes.** Weight norm four and alternation of $8z_*^2-8z_*+1$ prove the exact free-affine minimax $|c|s^2|K|/8$ even on the continuum. Scaling by $L^4/W^4$ and integrating the reciprocal squared radius gives $1/(s_1s_2)$ without integrating offsets. Flat joins remove fluxes and $\int\bar T=-\int\bar P\le-1$. The lower endpoints $16/3,64/75$ interpolate with slope 84; the negative branch retains the upper bound $4r_\gamma$. For $L=-2$ and nonnegative ratio the floor is $64|c|/(3\ell^4)$. No terminal hit would limit displacement to $\eta/2$; at the hit $|\bar A|\ge3\eta$, and $Y^{-2}\le4$ through the terminal interval. Two integrations leave $2|\tau|\eta$ after the quadratic allowance. At zero box integrate the derivative of $|Y|^{7/4}$ to its maximum to get $|Y'|\ge4\max|Y|/7$ at the weighted peak. **R15v4C3/P6, C4/P7:** keep supremum for discontinuous offsets (resetting a rising offset at its endpoint can prevent attainment); a cosine odd under axial reflection has zero fourth zonal moment but leaves squared mean $1/3$ after even adjustments. Do not import broader equality claims.

## 3. New scalar exclusion and physical interpretation

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — conditional pass, §5.1.** Negate the Einstein trace: $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the stipulated smooth background, admissible state and gravitational trace only, [2–4] give

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}\left((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B\right).
$$

Here $d_B$ is in $\hbar/(4\pi)^2$ units. Least ordinary nonempty list: one free massless real scalar at coupling $1/6$, $c=\ell_P^2/(240\pi)$ and $e=-c/3$. No mathematical minimum positive speed or nonzero $|c|$. Minus twice inverse-metric variation of the positive matter square action gives $-12\alpha R\Box\psi_{\rm conf}$ in its conformal variation density, thus $\Delta h=-12\kappa\alpha$. From [2]'s $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Zero net box assumes no gravitational remainder. Compensated redistribution cannot change the net law; a literal trace square is different. State existence, higher-order errors and reduced-order solutions are not settled.

**R15v7E1 (source), P05h–h.3.** [17] gives improvement trace $\xi(3\Box\phi^2-R\phi^2)$. The gradient square $4(s-b^2u)\phi'^2$ and radial box angular term $-4u(b^2\phi')'$ prove affinity off shell, even for sums. For $\xi=0$ central regularity forces $b^2\phi'=0$, hence a critical constant on the tail, extending through plateaus by equatorial uniqueness. For $\xi>0$ the angular equation becomes $\xi\phi Z_b''+\phi'Z_b'+7\phi''Z_b/8=0$ on the final component. Both wall data start at zero. Nonvanishing field gives ordinary uniqueness; a simple zero gives weighted source $O(t_b^{1/\xi-1})\sup Z_b$ in distance $t_b$ from the endpoint, integrable, then $|Z_b'|\le C\sup Z_b$, impossible locally. A quadratic zero makes the weighted flux decrease from zero. Vanishing field jets through order two force $\mathcal V'(0)=0$. At the origin the equatorial factor comparable to $s^{3/2}$ gives $|\phi'|\le C\sup|\phi|$, again local uniqueness; elsewhere use ordinary uniqueness. Effective factor $1-\kappa\xi\phi^2$ is one on these solutions; for positive coupling no positive off-shell floor (constant $1/\sqrt{\kappa\xi}$), for negative coupling minimum one at a zero.

**R15v8E2, E5 — independent attack on §5.1, P05h.8–10.** Take one real $C^2$ field in squared radius through zero, one $C^2$ potential, constant negative coupling, $b=L\zeta^N$, $L\ne0$, integer $N\ge1$. Leading $A$ forces zero central field; a nonzero solution has slope $V'(0)/6\ne0$ by the preceding uniqueness argument. In my compactified variable, derivatives below in $\zeta$, the angular equation becomes

$$
\zeta^2w_0 f''+2\zeta(Nw_0-\zeta)f'+\xi[(ND_N/2)w_0-4N\zeta]f=0.
$$

The linear term forces $\xi=-4/D_N$. Reflect field and potential together for positive slope. Substitution of $f=\zeta\psi$ gives an alternative node proof:

$$
(\zeta^{2N+2}w_0^2\psi')'=-\frac{2N+8}{D_N}\zeta^{2N+1}w_0\psi.
$$

The flux starts at zero since $\psi'$ has a finite central limit. If $\psi$ stayed positive, the flux would eventually stay below a negative constant, forcing a crossing by divergence of $\int^{1}w_0^{-2}d\zeta$. The first interior zero is simple by ordinary uniqueness. At zero $\psi'(0)/\psi(0)=-(2N+8)/[(2N+2)D_N]$. Since $d/d\sigma=w_0^2d/d\zeta$, the equator gives $V''(0)=20(\psi'(0)/\psi(0)-1)=-20N(7N+4)/[(N+1)D_N]$. No third derivative at zero.

At the return the equator is $V'(f)=4\zeta w_0^3 f''+(6-8\zeta-2b^2)w_0^2 f'-\xi\widehat U f$, with $\widehat U=\ell^2U>0$. Differentiate there using the regular angular equation; the terms in $b^2$ cancel except the displayed curvature term. I get the manuscript's return expression. An independent uniform contradiction: subtract the center value from the return value **without** its positive $-\xi\widehat U$, and multiply by $(N+1)D_N\sigma(1+\sigma)^2/N$. The result is

$$
56N(N-\sigma/4)^2+N(N-1)(56N+76)+16+(64N+32)\sigma+(553N/2+160)\sigma^2+20(7N+4)\sigma^3>0.
$$

Thus even the smaller value exceeds the same potential's required second derivative. This also checks $N=1$ without the old amplitude restriction. The proof uses no sign of $1-b^2$. It does not transfer to arbitrary resonant shapes, multiple coupled fields or nonradial data.

**Log-only P05h.4–7.** For a smooth wall, nonzero field at a finite wall zero bordering a component contradicts regular $Z_b$ uniqueness. Simple or quadratic field zeros make the log-distance system for $(Z_b,t_b\partial_{t_b}Z_b)$ bounded-coefficient, incompatible by Grönwall with two infinitely flat data. Accumulating endpoints force the three vanishing field jets by Rolle twice. Thus nontrivial solutions would start at the center with finite wall order. Balancing wall and field orders $n_b,m_b$ gives $4m_b(m_b-1+2n_b)+\xi(14n_b^2-8n_b)=0$; double zeros require $2n_b+1$ dividing 15 and $n_b=1,2,7$ all give noninteger central orders. The §5.1 flux derivative has factor $\xi/2-4\xi^2<0$; its zero endpoint limit excludes a one-signed component (bounded shift at infinity forces eventual crossing). The old rational bracket at $3/8$ after clearing denominators is $(11-9L^2)/32$, increasing thereafter for $L^2\le11/9$. Sufficient only. Do not promote these wider endpoint arguments into the stated theorem.

## 4. Scales and tensor tests

**R3 analogue, S10.1/.7, §5.2.** I used $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ together. Ordinary differentiation of a Hessian times at most one shift and four gradient products gives coefficients 9 then 10 and 9. Covariant differentiation costs 16 then 20 connection terms, including differentiation of the frame multiplier. Dilation gives $\ell^{-2-i}$, not local logarithmic control through zeros or control over boosts.

- Rational caps $(1,2,10,72,696)$ give ordinary $(26,252,3036)$, frame $(26,1084,59124)$ with unit floor one from $R_{0313}$. For either scalar benchmark $d=\ell_P$; tests at $10^6\ell_P$ at most $2.6\times10^{-11},0.001084,5.9124\times10^{-8}$. At $\sigma=1$, $b=1/2$, $\ell^2p=1/4$. For $h/c=0,2/3$ the projected differences in $c/\ell^4$ units are $1/24,-1/3$; the latter becomes $5632/19683>0$ at 2. Only the former absolute projection peaks at 1 by $(1+\sigma)^2\ge4\sigma$, not necessarily $|D|$.
- **R15v8P1 / P05g.10 addressed.** §7 gives scaled equator minus axis $(5/8,-11/12,-2,-49/8)$ for $R,C^2,E_4,B$. For one quantum scalar, no literal square and constant extras the mandatory endpoint floor is $|5/(8\ell^2)-c/(4\ell^4)-49h/(8\ell^4)|/2$. At the zero-box benchmark this dwarfs the free-affine optimum $1.3816\times10^{-29}\ell_P^{-2}$. **R15v9M1 (minor scope caution, not a benchmark defect):** keep the last nonattainment sentence explicitly attached to that benchmark. It is not universal: with $h=0,\ell^2=2c/5$ the gap vanishes. Equal endpoints of a quadratic already give the optimal linear coefficient; centering by a constant alone attains the affine optimum on that sphere. This is not the weak-curvature example or global cancellation.
- Compact $-2$ profiles give midpoint slopes $-4,-315/64$ in unit lengths and $q=0$, hence zero projection at zero box and square. Smooth axial $R=208$, equatorial $G_{00}=-24$. At $5/4$ I obtained $23.905278,11.009310$ in $c/\ell^4$ units, **samples**. The switch circle has real reciprocal part at least $2/(3\xi_{\rm tr})$ in transition coordinate $\xi_{\rm tr}$; denominator at least $\exp(-2)$, induction starts at $3\exp(2)<32$, fourth chain sum $172<256$. The caps $6,118,3010$ times $8192^{2+i}$ and floor 104 give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Subunit rescalings need their own floor. The polynomial join is only $C^4$.
- Fixed rational powers have floor $|L|N/2^{N+1}$ at 1 and bounded spatial jets. Small bumps, tangency and the modified chirp preserve bounded jets with central floors 1, 5 and 1; fixed-shape dilation suffices. Both original oscillatory controls fail: at unit length the axial spatial derivatives of $R$ lead with $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ respectively, unbounded. The chirp fourth jet leads with positive $16\pi^4\sqrt{s}\cos(\pi s^2)$; decay through $j$ does not repair this.

**R5, S10d, §5.3.** At nonzero axial slope, total null contractions $\pm4p/\kappa$ have opposite signs even with $\Lambda$. Timelike limits give NEC from WEC or SEC, DEC implies WEC. Failure means somewhere. Rows are separate when defined, not simultaneous solutions.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ from trace only | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Unspecified affine extra stress | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal Vg$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar unrestricted | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on shell on rational powers, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square. Constant potentials of either sign distinguish the other tests. $G-\kappa T^Q$ is a geometrized **residual**, not realized matter. Even conservation would not realize it. Residual NEC at a violating null vector requires $\kappa T^Q_{ll}\le G_{ll}<0$, not a norm estimate. The residual-NEC/achronal-ANEC research question stays open.

## 5. Global and causal checks

**R15v8M1, R4/R6 analogues, R15v7E1, §5.3 — addressed.** Temporal $t$ and bounded shift give bounded coordinate speeds, spatial limits at finite time endpoints and Cauchy slices on the full chart. The broader contact theorem alone does not: $b=s$ gives $x=\tan t$. Zero shift has zero integral, hence the restored nonconstant premise. A finite time cut extends and can truncate a timelike geodesic. A flat plateau satisfies the zero-addition trace and $G=0$ passes all four non-strict tests, but extension through the transition fails the trace. Two angular values alone fit arbitrary affine data. No hemisphere or proper-map premise.

**P05b.12–14, R15v8E3 — pass.** With $\dot t=E-b\Pi$, $\dot x=bE+(1-b^2)\Pi$, I recover (9). In finite affine time strict subunit shift bounds $\dot x,x$ and gives $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. Radial force on $(\dot\Pi,\ddot{\mathbf y})$ is $-2p\dot t\Pi(x,\mathbf y)$. Outside the core the force cancels upon differentiating $\Pi-x\mathbf V\cdot\dot{\mathbf y}$, leaving at most linear growth in $1+|\Pi|$; inside compact spatial closure gives a strict gap and bounded velocities and forces. Correction of order $\sqrt{1+|\Pi|}$ is absorbable; two-sided Grönwall bounds momentum, velocities and positions. The $C^2$ metric's ODE continues, including spacelike and zero-energy data. Completeness excludes a proper connected same-dimensional $C^2$ extension by a short exiting geodesic. Timelike completeness plus global hyperbolicity and orientation by $e_0$ meet [22] for continuous inextendibility **only on this branch**.

Reflect the first contact to $+1$ at radius $a_c$. The rotation-fixed axis is totally geodesic. The approaching left ray has $\dot x=-E$, $\dot t=E/(1-b)$, finite remaining affine length and divergent time by the Lipschitz upper bound on the gap. For a unit timelike center launch $E>1$, $-E\le\dot x=-\sqrt{E^2-1+b^2}\le-\sqrt{E^2-1}$ toward the future. Each end takes at most $a_c/\sqrt{E^2-1}$ proper time and $E-b\dot x\to2E$ makes time diverge at both ends. The null contraction is $-4E^2 p/(1-b)^2$; the timelike one is $-2F+4p\dot t\Pi$ with $(1-b)\dot t\to E$, $\Pi/\dot t\to-1$. The derivative of the reciprocal gap cannot remain bounded in finite squared radius. Thus no regular $C^2$ continuation of those geodesics, even at degenerate contact; no general signed limit or global maximality. The center itself is stationary at $E=1$. Constant unit shift without centering is flat and complete.

**R15v8P2, P05b.16 — addressed.** Tangency gives $p=(1-s)(5-s)/(1+s)^4$, so the null Killing orbit at 1 has zero nonaffinity and is complete while the approaching left ray has contraction $-4E^2(1+s)^2(5-s)/(1-s)^3$. Inside the ball monotonicity calibrates it. In the full chart the two increasing axial legs at $b+1/2$ and fixed slow semicircle at radius 2 with gap $9/125$ have bounded time, permitting waiting at a nearby subunit target while direct time diverges. This defeats achronality. The sphere itself at finite time is regular. For the compact $-2$ walls instead the whole midpoint plane forces negative timelike crossing speed, precluding return. The null orbit has affine increment proportional to $\exp(b_xt)dt$, future integrable at the positive pole; its affine contraction diverges as $4p\exp(-2b_xt)$ up to normalization. The sine contact at $\pi$ has opposite sign, past incompleteness and factor $-4p$; a subunit arc at $5\pi/2$ permits timelike return.

**R15v7E3, R15v8E1, P05b.6a–g.** For nondecreasing subunit shifts the left calibration follows from $dx/dt>b(s)-1\ge b(x^2)-1$; sufficiently small bumps retain the slope margin. Reflect decreasing compact examples. On the right the positive time root has derivative at most $1/2$ in squared transverse slope. Integration by parts gives gain against $Q_*(x^2)$ with weight $f_*^2/(2x^2)-f_*f_*'/x\ge0$ and zero central boundary term. A fixed positive contribution beats ramp cost of order $1/N_*$ before shrinking displacement. No monotonicity required. The chirp is subunit, exceeds $1/4$ from 1 and has negative scaled slope at $1/\sqrt2$ despite positive initial slope. The derivative bounds imply $|Q_*''|<575<600$. Cost $3/20$, plateau gain $7/40$ and Taylor allowance $0.0096$ leave $1.22\times10^{-8}$ after slope delay. Independently, $r_*^2=x^2+\epsilon_*^2 f_*^2$ has $0<dr_*/dx\le1$ on the positive half away from zero. The excess inverse derivative on $1\le r_*\le8$ is at least $\epsilon_*^2/(2r_*^2)$; central loss at most $\epsilon_*^3/3$ per side. Thus waiting margin at least $10^{-6}/40-2\cdot10^{-9}/3-32\cdot10^{-10}=2.11333\ldots\times10^{-8}$. Cutting only the oscillatory addition between squared radii 257 and 258 keeps the entire segment, endpoints $\pm16\ell$, displacement $10^{-3}\ell$ and margin multiplied by $\ell$. Not optimality or a chirp left-line claim.

**R15v4P5, R15v5P1, P05b.8–10.** Left integral $-8EA_*(X_*)/\ell$, mean $-4E^2 A_*(X_*)/(\ell^2 X_*)$, $X_*=Ea_\lambda/\ell$. Positive affine stretch scales them inversely and inversely squared respectively. Divide by $\kappa$ only for total stress. Subtracting the central inverse gap gives $H_*(v^2)=O(v^2)$; integrate $dH_*(v^2)/(2v)$ by parts. For monotone profiles the tail integral over $[S,4S]$ dominates $H_*(S)/\sqrt S$, killing the boundary term if convergent. Nonnegativity proves necessity. Conversely $H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*}A_*(v)dv$ gives the finite slope from a finite mean; each term in the first identity contributes half the slope in reverse, without differentiating asymptotics. For powers the integral threshold is $1/2$ (logarithmic there), mean threshold 1 (constant $-4E^2/\ell^2$ there despite infinite negative integral). A compact bump adds bounded integral change. Log modulation has bounded derivative but gap ratios approaching 1 and 3. For exponential inverse gap, differentiating $\exp(X_*^4)/(2X_*)$ gives leading $2X_*^2\exp(X_*^4)$ and divergent mean. Bounded spatial jets through four and respective unit floors $\beta,2,2/\exp(1)$ permit simultaneous dilation in all three families, not uniform boost control.

## 6. Primary comparisons, formal boundary and dispositions

I opened the following passages. Numbers follow v9, not v8's log-only references. No priority finding.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): laboratory shift and translation give $b=v(f_{\rm lab}-1)$ for constant speed.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, negative Euler coefficient, Dirac counts.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): box $b''_{\rm MV}-2b'_{\rm MV}/3$, separate gauge terms.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(15), [HTML (6), (17)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus **covariant** variation, hence their $+12\alpha$; vector box prescriptions differ.
5. **R15b addressed, §5.4.** [Rodal, GRG 55, 134, 18 Nov 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9) journal Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). Journal body **unchecked**: direct PDF also returned subscription preview. His $G,r_1,I$ are $-R,J-R^2/4,C^2$ without an extra quarter. Keep $f_{\rm lab,ti}=-vf_{\rm lab,Xi}$; the last negative Hessian groups of (A5) give $-16(w^2+uw)q^2$. Tanh lacks exact plateaus. Zero box is close algebra; nonzero box needs the endpoint step.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15) and plot discussion after (18): specific constant-velocity invariants, not the projection theorem.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach equation, not the prescribed trace.
8. **R15v4P9, S05d/.5/.7 addressed, Appendix A.1.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14): relabel travel axis, $vf_{\rm lab}'/\sqrt s=2p$. Axial covariant $G_{01}=2p$, mixed $-2p$. The changing-interval mean-value slope gives equatorial $-sp^2$ at that same squared radius, not the axial density. Neither need witness (1).
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and subsequent observer argument: special NEC precedent versus broader return to asymptotics.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 “Axis of motion cut”, Fig. 6a,c: particular type-IV example, not a plateau theorem.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) assume circular blocks before diagonal (3.50)–(3.53). Here $\pm2ip$ with real transverse block gives type IV at nonzero slope; eliminating a real eigenvalue would force $2p[(v^0)^2+(v^1)^2]=0$.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) require neighborhood validity. The first wedge coefficient in Appendix A order is $\varrho^2(1+b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling and approximate wall energy.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state, singular coordinates (21)–(22) versus freely falling divergence (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then dynamical white-horizon growth, not a stationary four-dimensional argument.
16. **R15e, R15M1/P2 addressed for signs, Appendix A.2.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): the intermediate bilinears give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the last line. At $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$ both positive prefactors preserve signs. At common phase numerators $a^2\mp a$ have opposite signs for $0<a<1$; continuity gives neighborhoods and period integral $2\pi a^2/(1+a^2/2)>0$. No curved state or absolute normalization.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation, $(-\Box+m^2+\xi R)\phi=0$; replacing mass potential changes algebraic and field derivative terms, not improvement. No Einstein-static state imported.
18. **R15v7P1 addressed, [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8, speed and equation below Fig. 2: Eulerian energy times $1+\mathbf X\cdot\mathbf n$ conserved; left energy $E/(1-b)$. Timelike stationarity stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (1)–(7) and following text: regular comoving tetrad, laboratory static requires $|vf_{\rm lab}|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) §III (4)–(9): reflection-symmetric $2+1$, their velocity $-b$ and energy $-E$. Log time at finite affine simple crossing already present; not transverse control or degenerate-contact test.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1, 3.2: bounded shift, positive lapse bounded above and away from zero, complete lower-controlled slices; future causal sufficiency additionally uses time-integrable bounds on lapse gradient and extrinsic curvature. The latter fails here, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) Theorem 1 p. 1: at least $C^2$, time-oriented, globally hyperbolic **and** timelike complete; no application to first contact or finite cut.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) p. 2 interior shape, “Horizons” (14) and following normalization: quartic gives $R_{\rm wall}/v^{1/4}$; laboratory speed and particular incoming massive trajectories, not every centered launch.

**R1, S05a.6/.6, S10.4, S12b — inputs checked, replay open.** I retrieved all nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously (200); all matched local bytes. All seven inputs matched both checksum list and [receipt](../proofs/alcubierre-mode-trace/receipts.json) map. [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`, [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines identical. Two-sided `HasDerivAt` includes zero, decay only through $j$. `riemSq`, `ricSq`, `scalar`, `boxR` including both subtractions and `residual` match (2)–(4) and affine extras. `density` geometric, `restPossible` real block only, `mode` scalar only. Challenge 75–88 has specification `sorry`; Main 76–122, 132–162, 165–190, 192–210, 214–277 give pinning/drop, unit plateaus, mode, interval and angular proof with matching root. Neither general tensors, type classification, literal square, §§4–5 nor QFT follow formally.

[Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Toolchain `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa`, Mathlib resolved/requested/export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, `inputRev` tag `v4.35.0`. Inherited resolved prefixes plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

[Report 3](radial-trace-obstruction.review3.md) records Dec 11 partial 144–145 → failed strategy 146 → proved 147 at 23:42:16. Receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114, 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, both source bindings, sidecar matched. Both public source histories start together at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) Dec 12 09:11:40, same hashes, not an earlier separate statement commitment. Internal attempts, historical checker and cache are not authenticated or replayable from this export. Preserve the [manifest warning](../proofs.md); require clean independent comparison of unchanged inputs recording actual package/checker revisions, warnings, output and exit. No fresh proof job or paranoid claim.

**S05a/.1, R15v4C1/P3 — derivation supplied, companion still open.** [Script](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v3. Static inspection only. Lines 169–479 form coordinate Christoffels before meridian restriction, transform all four slots, contract and compare box, axis and projection. Lines 480–516 mix exact wedge and floating benchmark/phase; 520–628 check weighted algebra and a jet, not endpoints; 631–736 include exact polynomial integrals and two floating chirp samples, not minimax or asymptotics. Both Lean sources needed. §6 correctly warns that disabling assertions leaves success output. Guard the executable and correct all-exact, macroscopic, integral and asymptotic labels before relying on it as a release check.

**R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** single key, phases, angle, caps and numbered references distinguished. **R15v5E1/C1, R15v7E2:** squared caps parenthesized, nested cases gone, 62 display pairs with blank prose boundaries. **R15v6E1:** final publication rendering unchecked. **R7/S10a/.2:** decline FRW merger, different reduction. **R9/S10c/.3/.10:** distinct conditional physics note, not propulsion or a pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** historical cosmology, Jordan frame and order reduction are not premises; unchecked here, no sibling clearance. **S12a/S10.5:** this supplies correctness only; require separate same-digest physics review and independent calculation. **R8/S12c:** authenticate the original six-draft assessment and require a human QFT-on-curved-spacetime specialist on admissible states, subtraction, stress split, scales, omitted terms and literature before submission.

## 7. Independent runnable calculation

I ran each original block separately in isolated JavaScript eval, Bun 1.5.0. Standalone command for each: `bun -` with the block on stdin; no imports or files. Neither check is Lean. First: integer polynomial arithmetic in ascending powers of $\zeta$, $a=L^2=1,49$. `H,B,C0` encode the compactified angular coefficients (last multiplied by `D`); `R` is minus `B`. At a hypothetical simple return `third` is $D_N H^2 f'''/f'$ and `v` is $D_N H^2(V''(0)+\xi\widehat U)$. Both amplitudes tested; printed once per exponent: exponent, center fraction, return coefficients of powers 3–8. The proof for all exponents is in §3, not this finite check.

```js
{
console.log(Bun.version);
const add=(...a)=>Array.from({length:Math.max(...a.map(v=>v.length))},(_,i)=>a.reduce((s,v)=>s+(v[i]??0n),0n));
const mul=(...a)=>a.reduce((v,w)=>add(...w.map((x,i)=>[...Array(i).fill(0n),...v.map(y=>x*y)])),[1n]);
const d=v=>v.slice(1).map((y,i)=>y*BigInt(i+1)), Z=[0n,1n], W=[1n,-1n];
for(const N of [1n,2n,3n,9n,30n])for(const a of [1n,49n]){
 const D=7n*N-4n,H=mul(Z,Z,W),B=mul([2n],Z,[N,-N-1n]),R=mul([-1n],B);
 const C0=[-2n*N*D,2n*N*D+16n*N];
 const op=v=>add(mul([D],H,d(d(v))),mul([D],B,d(v)),mul(C0,v));
 const slope=op(Z)[2],weight=op(mul(Z,Z))[2];
 const center=-20n*(slope+weight);
 if(weight!==2n*(N+1n)*D || center!==-40n*N*(7n*N+4n))throw Error('center');
 const P=mul([4n],Z,W,W,W),Q=mul(add([6n,-8n],mul([-2n*a],Array(2*Number(N)).fill(0n).concat(1n))),W,W);
 const third=mul([-1n],add(mul([D],add(d(H),B),R),mul(add(mul([D],d(B)),C0),H)));
 const v=add(mul(P,third),mul([D],add(d(P),Q),R,H),mul([D],d(Q),H,H));
 const target=mul([N],Z,Z,Z,W,W,W,W,add(mul([D*(16n*N-4n)],W),mul([-4n*D-64n],Z)));
 if(add(v,mul([-1n],target)).some(Boolean))throw Error('return');
 if(a===1n)console.log(String(N),`${center}/${weight}`,v.slice(3,9).join(','));
}
}
```

Observed:

```text
1.5.0
1 -440/12 36,-256,664,-816,484,-112
2 -1440/60 560,-3008,6432,-6848,3632,-768
3 -3000/136 2244,-11616,24024,-24816,12804,-2640
9 -24120/1180 74340,-374400,754200,-759600,382500,-77040
30 -256800/12772 2941680,-14735040,29523360,-29576640,14814960,-2968320
```

Second: rational wall at $\sigma=1$. Differentiate the frame connection including the noncommuting term and contract all slots. For the box use the hand scalar rational function in the comment, Taylor-expanded separately along each spatial axis. Code-local `h` denotes $\ell^2$ and `v` denotes $u/\ell^2$; dyadic arithmetic at these three nodes. Columns $\ell^2R,3\ell^4 C^2,\ell^4 E_4,\ell^4 B,\ell^2G_{00},\ell^2G_{01}$; equator, midpoint, pole, equator minus pole, angular projection.

```js
{
// Unit-profile sphere: ell^2=x^2+y^2+z^2 = h. Use coordinates of norm 1 or sqrt(2).
const A=[0,1,2,3],sum=f=>A.reduce((u,i)=>u+f(i),0),g=[-1,1,1,1];
function sphere(X){
 const h=sum(i=>X[i]**2),v=X[1]**2/h;
 const grad=i=>X[i]/(2*h), hess=(i,j)=>i&&j?(+(i===j)/2-X[i]*X[j]/h)/h:0;
 // L(a,b,c) = coefficient of e_c in nabla_a e_b; D(a) acts as e_a on stationary components.
 function L(a,b,c,f=grad){
  if(!a)return b&&c?((b===1)*f(c)-(c===1)*f(b))/2:0;
  if(!b===!c)return 0;
  const j=b+c;
  return ((a===1)*f(j)+(j===1)*f(a))/2;
 }
 const K=(a,b,i,j)=>L(j,b,a,k=>(i?1:.5)*hess(i||1,k))+sum(k=>L(j,b,k)*L(i,k,a))+(i?0:grad(j)*L(1,b,a));
 const R=(a,b,i,j)=>h*g[a]*(K(a,b,i,j)-K(a,b,j,i));
 const Ric=(b,j)=>sum(a=>g[a]*R(a,b,a,j));
 const I=sum(a=>sum(b=>sum(i=>sum(j=>g[a]*g[b]*g[i]*g[j]*R(a,b,i,j)**2))));
 const J=sum(b=>sum(j=>g[b]*g[j]*Ric(b,j)**2)),r=sum(a=>g[a]*Ric(a,a));
 // h R=(6 sigma+4 sigma^2+(6-16 sigma)v)/(1+sigma)^4. Quadratic Taylor in x_i, other axes fixed.
 const B=sum(i=>{
  if(!i)return 0;
  const t=2*X[i]/h,w=1/h,l=i===1?t:0,m=i===1?w:0;
  const a=10-10*v,b=(14-16*v)*t-10*l,c=(14-16*v)*w-10*m+4*t*t-16*t*l;
  const first=(b-2*t*a)/16,second=(c-2*t*b+(2.5*t*t-2*w)*a)/8;
  return h*(i===1?.75*second-grad(i)*first:second);
 });
 return [r,3*I-6*J+r*r,I-4*J+r*r,B,Ric(0,0)+r/2,Ric(0,1)];
}
const [x,y,z]=[[0,0,1,0],[0,1,1,0],[0,1,0,0]].map(sphere);
for(const v of [x,y,z,x.map((a,i)=>a-z[i]),x.map((a,i)=>a+z[i]-2*y[i])])console.log(v.join(' '));
}
```

Observed:

```text
0.625 -2.75 -1 -2.5 -0.0625 0
0.3125 -1.4375 0 0.84375 -0.03125 0.25
0 0 1 3.625 0 0.5
0.625 -2.75 -2 -6.125 -0.0625 -0.5
0 0.125 0 -0.5625 0 0
```
