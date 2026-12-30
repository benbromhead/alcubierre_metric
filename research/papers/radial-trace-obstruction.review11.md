# P05 / R15 · v7 · independent physical-relevance review
<!-- review: physics 076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f -->

## Abstract

**Support the conditional trace exclusion; HOLD external submission.** Agent review, not peer review. I independently hashed [v7](radial-trace-obstruction.md): `076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f`. The application follows for a smooth, four-dimensional, constant-speed stationary comoving shift along one axis, radial in squared distance, unit lapse and flat slices, central zero and the stated nonzero tail and jet limits. It needs a prescribed exact conformal trace with nonzero constant Weyl coefficient and only affine additional trace in the squared polar cosine. With one real conformal scalar, chosen net zero box coefficient and rational length $10^6\ell_P$, I get a projected mismatch $5.5262\times10^{-29}\ell_P^{-2}$ while global frame amplitude and two relative derivative tests are bounded by $2.6\times10^{-11},0.001084,5.913\times10^{-8}$. This is not a state, a matter realization, a bound on omitted physics or a propulsion result. The nonmonotone detour, minimal scalar rigidity and distinct integral and mean thresholds survive. Release still needs artifact corrections, final rendering, independent clean replay and human specialist review.

## 1. Evidence and notation

I used the [six-draft requests](../../logs/002-six-draft-review.md), [original letters](../../logs/003-review-requests.md), [numbering](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), [consolidation](../../logs/035-manuscript-reconciliation-after-consolidation.md), [v6 disposition and analytical additions](../../logs/20261229T190002Z.md) and [later carry-forward](../../logs/20261230T100002Z.md#L158), respective SHA-256 prefixes `4003a69e8c58 f7b883ed0645 ce2380317a57 6640b1ca94fb f1196a0ffcde 79e525476347`. R15a–e below use 003; 035's a–d instead denote S05a–d, its e the ancillary checks. The original external assessment is not authenticated by these registers.

[Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md): I retrieved and hashed each raw predecessor anonymously (HTTP 200; December 2026 UTC). The last is the previous revision; v7 is the local candidate, not in that history.

| v | Day/time | Commit | SHA-256 |
|---|---|---|---|
| 1 | 12 05:42:53 | `09bb91e9` | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| 2 | 12 19:14:16 | `fdf8f323` | `a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9` |
| 3 | 12 21:11:06 | `916d338a` | `176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e` |
| 4 | 28 09:23:30 | `a7c6805a` | `8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60` |
| 5 | 29 00:18:35 | `b9f894f9` | `25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95` |
| 6 | 29 19:19:31 | [b3d5cd40](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b3d5cd406d70d2a112d0d920fd48eb7ab558eba8/research/papers/radial-trace-obstruction.md) | `4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96` |

All nine older reports matched their public v6-tree bytes. [1](radial-trace-obstruction.review.md), [2](radial-trace-obstruction.review2.md), [3](radial-trace-obstruction.review3.md) concern v1 (minor requests, narrow acceptance with hold, physics hold). V2 and v3 are intermediate revisions, not approved by association. [4](radial-trace-obstruction.review4.md)/[5](radial-trace-obstruction.review5.md) on v4 and [6](radial-trace-obstruction.review6.md)/[7](radial-trace-obstruction.review7.md) on v5 held release. V6 [correctness 8](radial-trace-obstruction.review8.md) `bad891806a19764b7f1e1736fed9ed94b2cdcf10a6e2e49b4906d84276096385` and [physics 9](radial-trace-obstruction.review9.md) `3716ebb4a83e7526b3b7a64fc7b2d237c9e2def82c8b7af9cb5e6892f6edb59d` likewise held. No verdict transfers.

| Symbol | Meaning in this review |
|---|---|
| $s,u,z_*,\sigma,\ell$ | Squared radius, squared axial distance, $u/s$, $s/\ell^2$, dilation length |
| $b,L,p,q,j,k$ | Shift, asymptotic shift and four successive derivatives in $s$ |
| $P,T,U,A,\mathcal F$ | $p^2,bq,4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Prescribed trace residual, with extra literal square, sum at $z_*=0,1$ minus twice midpoint |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of $C^2,E_4,B,R^2$; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac, Maxwell counts and finite matter-action square coefficient |
| $\phi,\xi,\mathcal V$ | Additional classical scalar, curvature coupling and potential (draft's starred field and coupling) |
| $d,\mathcal R_i$ | Largest Planck or absolute coefficient square-root length; global frame component supremum of $\nabla^i\mathrm{Riem}$ |
| $E,\varepsilon,\lambda,l,a_\lambda,\Pi$ | Conserved Killing energy, squared tangent norm, affine parameter, left null tangent, symmetric affine half-length, longitudinal momentum |
| $F_*,H_*,A_*,X,\beta$ | Inverse left gap, increment from center, integrated dimensionless derivative, axial cutoff, power exponent |

## 2. What the trace excludes

**R15a, S05b/.2, S05b.2 — resolved.** Differentiating before taking the meridian retains $b_{zz}=2p$. The orthonormal odd-time squares enter with minus sign. I recover $R=U+uA$ and quadratic coefficients in $u$ of $I,J$ equal to $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$. Combining with $A^2$ gives $16T^2/3,0$ for Weyl and Euler. Unit determinant magnitude and stationarity give $B=\Delta R-\partial_x(b^2\partial_xR)$, quadratic part $-4u^2\mathcal F'$. Thus

$$
[z_*^2]D=2\delta_sD=s^2(16cT^2/3-4h\mathcal F').
$$

If $A\ge0$ everywhere then $(bp)'=A/8+P/4$ is nonnegative with zero primitive at both ends, forcing zero slope, impossible. Hence $T<0$ somewhere. Failure of the signed witness everywhere would force $(ch\mathcal F)'\ge4c^2T^2/3$, impossible by the same endpoints. No integration of a discontinuous $k$. The radius comes **after** the coefficients. At rational unit radius $A=-5/8$, $\mathcal F'=9/32$, $\delta_1D=(2c-27h)/48$: both signs $c=\pm1$ give negative values at $h=1$, and $h=2c/27$ cancels it despite the scalar drop. Nor is $C^2$ positive definite: it is $-11/12$ on that equator. Affine additions can cancel the entire Einstein trace alone; a freely adjustable quadratic addition can also cancel the projected discrepancy. These are scalar fits, not tensor solutions.

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — supported conditionally.** With $(-+++)$, light speed one, $G_N>0$, negating the traced Einstein equation gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the assumed smooth background and admissible renormalized state with [2–4]'s gravitational trace and no external gauge invariant,

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}
\left((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B\right),
$$

where $d_B$ is in $\hbar/(4\pi)^2$ units; [3] gives $h_{\rm matter}=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored. The least nonempty ordinary content is one real massless scalar with coupling $1/6$: $c=\ell_P^2/(240\pi)$, $e=-c/3$. No positive mathematical floor on nonzero net $|c|$ or speed. The coefficient of the Einstein term is fixed. At fixed theory reallocating a local term requires compensation; the observable equation is not changed by renaming the split.

For minus twice the inverse-metric variation, $+\alpha\int\sqrt{-g}R^2$ on the matter side gives $-12\alpha\int\sqrt{-g}R\Box\psi$ under $\delta g=2\psi g$; the homogeneous variations cancel. Compact support transfers both derivatives, so $\Delta h=-12\kappa\alpha$. [4] uses a different variation. Starting at [2]'s $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero assumes no remaining gravitational box term. This choice is not a universal scalar prediction and does **not** add $\gamma R^2$ to the trace.

With $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m(s)+n(s)u$, the exact trace is $D=0$, so the full equation really is impossible in this class. Neither the unrestricted traceless stress nor its conservation can fix a wrong trace. But a massive field, nonradial source, general state-dependent trace, changed lapse or dynamics may leave the class. Even a tiny non-affine neglected contribution must be bounded **in this projection** before drawing an EFT conclusion. No reduced-order claim follows.

**New §5.1 scalar test — supported.** Varying the action as in [17] gives the improvement $\xi[\phi^2G_{ab}+(g_{ab}\Box-\nabla_a\nabla_b)\phi^2]$. The radial gradient square is $4(s-b^2u)\phi'^2$. For radial $W_*$ the divergence identity gives $4sW_*''+(6-2b^2)W_*'-4u(b^2W_*')'$ for $\Box W_*$. Thus the full trace, including $\xi(3\Box\phi^2-R\phi^2)$, stays affine off shell and under finite sums. No division by $1-\kappa\xi\phi^2$: its minimum is one for minimal coupling; for arbitrary improved off-shell data and positive $\xi$ there is **no** universal positive floor (constant amplitude $1/\sqrt{\kappa\xi}$ already attains zero). A nonlinear kinetic Lagrangian need not have affine trace.

For a minimally coupled solution, the angular equation integrates to $b^2\phi'=0$ by center regularity. On a nonzero tail $\phi$ is constant with $\mathcal V'(\phi)=0$. Uniqueness for the equatorial equation, locally Lipschitz in the field and slope at every $s>0$ for $C^2$ potential, propagates those data through all plateaus; take the continuous limit to zero, not ODE uniqueness at the singular center. I read the last sentence about improvement as **this argument** failing, not evidence of a nonconstant positive-coupling solution; see §8 below.

## 3. Quantitative and regularity attacks

**R3 analogue, S10.1/.7 — global frame tests only.** The quantities are $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ with $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$. Each fixed profile has dilation powers $\ell^{-2-i}$ for finite $\mathcal R_i$. One Hessian and four gradient products suffice; ordinary differentiation costs the coefficients 9 then 10 and 9. The first frame derivative adds at most 16 connection terms, the next 20 plus the derivative of the frame multiplier. No logarithmic bound through a flat join and no uniform control over boosts.

* Rational: spatial bounds $1,2,10,72,696$ (fourth $384+288+24$), ordinary curvature bounds $26,252,3036$ and frame bounds $26,1084,59124$. The center has $\ell^2R_{0313}=1$. Both scalar prescriptions have $d=\ell_P$. At $\sigma=1$ the shift is $1/2$, $\ell^2p=1/4$, and $\ell^4\delta_sD/c=1/24,-1/3$ for $h/c=0,2/3$. Thus in the first case at least one sample has magnitude $\ge1.3815\times10^{-29}\ell_P^{-2}$; the unprojected equatorial $R$ is $6.25\times10^{-13}\ell_P^{-2}$. Project before rounding. At 2 the second case gives $5632/19683>0$. Only the zero-box, zero-square **absolute difference** is maximized at 1 by $(1+\sigma)^2\ge4\sigma$, not necessarily $|D|$.
* Compact $L=-2$: smooth and polynomial midpoint slopes $-4,-315/64$ in unit lengths, $b=-1,q=0$ for both. Smooth axial $\ell^2R=208$, $\ell^2R_{0101}=-104$, equatorial $\ell^2G_{00}=-24$. Both projections vanish there at $h=\gamma=0$. At $5/4$ substituting the logistic switch and polynomial gives $23.9053,11.0093$ in $c/\ell^4$ units, samples only. On the switch circle $\Re(1/\zeta)\ge2/(3\xi_{\rm tr})$ for transition coordinate $\xi_{\rm tr}$; the denominator is at least $e^{-2}$ in exponential notation. The fourth chain sum is $172<256$. Using $M=8192$, caps $6M^2,118M^3,3010M^4$ and common curvature floor 104 gives simultaneous upper bounds below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. The polynomial joins only in $C^4$, not a smooth QFT example. Each fixed nonzero subunit rescaling has its own positive slope floor.
* Each fixed small bump, fixed power and the logarithmically modulated reciprocal pass all three at sufficient dilation: bounded spatial jets through four and nonzero central slope (respectively $1,\beta,2$ at unit length). For the modulation $F_*^{(i)}=O(\sigma^{1-i})$ and $F_*\gtrsim\sigma$ give $(1/F_*)^{(i)}=O(\sigma^{-1-i})$ by the product rule. Power decay is $O(\sigma^{-\beta-i})$. No uniformity over exponents or changing bumps. The sine and chirp controls **fail** at every finite dilation: axial spatial derivatives of the scalar lead with $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ in unit lengths. For the chirp the fourth derivative leads with **positive** $16\pi^4\sqrt{s}\cos(\pi s^2)$ despite decay through $j$. These distinctions matter even though all are walls.

**S05c/.4, S05c.1, R15v4C2 — noncancellation, not universal positivity.** In the normalized coefficient $K$ the literal square contributes $r_\gamma A^2$. Subtracting 32 or 40 times $(bp^3)'$ from $A^2$ gives $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. The signed remainder forces a negative witness for $r_\gamma\le-1/12$ and a positive one for $r_\gamma\ge-4/75$ (use the original witness for nonnegative ratio). At $\tau=0$ the interior positive maximum of $|b|^{3/4}|p|$ forces $A=0,K=3P^2$. In the gap the last zero exists; multiplying by $|b|^\mu$ gives logarithmic derivative $\mu p/b$ on the final component, also for negative shift. The mixed term vanishes by $3J_\mu=96r_\gamma-4\tau\mu(6+8\nu)$ and both endpoint fluxes vanish. Take $\mu=1/8$ for negative $\tau$, or eliminate $C_\mu$ for positive $\tau$. At double degeneracy a weak sign pins the flux; the inverse matrix exponential has an invertible finite tail limit, forcing $P\equiv0$ without dividing by $p$. The $5/4$ square gives a sufficient two-sign region only.

The quartic bump preserves the unique zero of $A$ by uniform smallness through order three; at $3/8$ the fourth-jet change lowers the base by $768(3/11)^3$, giving $-2735573760/214358881$. At zero use the jets, not a quotient. The cubic numerator is negative beyond 2 (divide by $s^2$); only the compact remainder away from the zero neighborhood uses a positive minimum of $A^2$. This counterexample attacks the sign, not exclusion, and is not a renormalization ambiguity.

**S05c.2, R15P1.1 — checked.** Absolute weight sum four and alternation of $8z_*^2-8z_*+1$ give the exact free-affine minimax $|c|s^2|K|/8$. For flat $C^4$ joins the unit-interval integral of $s^{-2}$ is $1/(s_1s_2)$, giving (7) without integrating arbitrary offsets. Endpoint bounds $16/3,64/75$ interpolate with slope 84. For $L=-2$ and nonnegative ratio the error floor is $64|c|/(3\ell^4)$. Without the terminal first hit, displacement is at most $\eta/2$; the hit gives $3\eta$ and leaves $2|\tau|\eta$ after the quadratic allowance. For zero box differentiate the normalized absolute shift to power $7/4$ up to its peak. These are necessary error scales, not measurements. **R15v4C3/P6** retain supremum: a discontinuous offset can reset the endpoint before attainment. **R15v4C4/P7** retain restricted RMS attainment: an odd cosine has zero fourth Legendre projection but leaves squared norm $1/3$ against even adjustments.

## 4. Stress, domain and axial tests

**R5, S10d.** At nonzero axial slope the total geometric null contractions are $\pm4p/\kappa$ independent of $\Lambda$. Every full wall has such a point. WEC and SEC imply NEC by timelike limits; DEC implies WEC. Failure means somewhere. Separate rows are not simultaneous solutions.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$, every full wall | fails | fails | fails | fails |
| $T^Q$ known only by trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Unspecified affine-trace extra tensor | unknown | unknown | unknown | unknown |
| Minimal classical scalar off shell | holds | depends | depends | depends |
| Minimal on shell, $-\mathcal Vg$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar, unrestricted data | unknown | unknown | unknown | unknown |

Minimal null stress is the squared directional derivative; constant fields of either potential sign suffice to show the dependence. $G-\kappa T^Q$ at zero cosmological constant is a geometrized **residual**, not realized matter. Bianchi plus quantum conservation would conserve it without realizing it. Residual NEC would require $\kappa T^Q_{ll}\le G_{ll}<0$ on a violating direction, not a norm comparison. No conclusion on separate-source averages.

**R4/R6 analogues, R15v4P5, S10.7.** Bounded shift and $g^{tt}=-1$ bound causal coordinate speed and give a spatial limit at any finite time endpoint. Thus full slices are Cauchy. A time cut extends. A plateau passes the local zero-addition test ($G=0$ satisfies all four non-strict conditions), but extension through the transition fails the exact trace test. Two distinct angular data per sphere can always be fitted. No hemisphere or proper-map claim is involved.

* The conserved norm bounds $\dot x$ for $|b|<1$; inverse squared gap $(1-b^2)^{-1}=O(1+\sigma)$ bounds spatial speed by a linear function of radius. Alternatively $\dot\Pi=-2xp\dot t\Pi$ has bounded coefficient on finite intervals if $|p|/(1-b^2)$ is bounded, because $(1-b^2)\dot t=E-b\dot x$. Then $\Pi$, $\dot t=E-b\Pi$ and both transverse velocities stay bounded. These are two sufficient tests, not necessities. ODE continuation in both directions excludes proper connected same-dimensional $C^2$ isometric extensions by the short exiting geodesic argument. This covers the complete examples below, not merely the axial chart.
* For nondecreasing $0\le b<1$, the time-plus-inverse-gap primitive in §5.3 strictly increases on timelike curves and is constant on the left null axis. The small bump keeps positive slope on its support; reflect for decreasing subunit compact profiles. Both axial branches have $\dot x=\pm E$ and finite time velocity at finite $x$; total geodesicity follows from rotational fixed points. Completeness does not imply achronality of the other branch.
* **Nonmonotone extension passes.** The chirp is subunit and nonnegative: for $0<\sigma\le1$ the subtracted fraction divided by the base is at most $\pi^2/(2\cdot2^{5/2})<1$, thereafter at most $2/[\sigma(1+\sigma)^{5/2}]<1$. It really loses monotonicity (see §7). On the right branch the derivative of the positive null time slope with respect to squared transverse slope at zero is $1/2$. Variation of $1/(1+b)$ contributes **minus** $p f_*^2/(1+b)^2$. For the even decreasing ramp and $Q_*=b(x^2)/(1+b(x^2))$, integrating $Q_*' f_*^2/(2x)$ separately on both sides gives the gain $\int Q_*[f_*^2/(2x^2)-f_*\partial_x f_*/x]dx$. The central zero removes the boundary term. Both summands are nonnegative, one with fixed positive integral; derivative cost tends to zero. Fix the ramp before expanding. A slightly slower timelike detour still arrives early and waiting is timelike. This defeats achronality of the **full right line**, not necessarily short arcs. No verdict on the chirp's left line or arbitrary sign-changing shifts.
* **R15v5P1, P05b.8–10 — resolved including sharpness.** On the calibrated left line $l=E(e_0-e_1)/(1-b)$, $R_{ll}=-4E^2F_*'/\ell^2$ with derivative in $\sigma$. Thus the integral is $-8EA_*(X)/\ell$, mean $-4E^2 A_*(X)/(\ell^2X)$, $X=Ea_\lambda/\ell$. Positive affine rescaling multiplies the fixed-segment integral by the inverse factor and mean by its inverse square. Divide by $\kappa$ for total stress. At the rational wall the mean is constant $-4E^2/\ell^2$ despite divergent integral; a compact bump changes the latter by a bounded amount and the limiting mean not at all.

Writing $H_*=F_*-F_*(0)$, the origin term vanishes since $H_*(X^2)=O(X^2)$. Integration in both directions gives

$$
2A_*(X)=H_*(X^2)/X+\int_0^X H_*(v^2)v^{-2}dv,\qquad
H_*(X^2)=2XA_*(X)-2\int_0^X A_*(v)dv.
$$

The finite limiting ratio $A_*/X$ is equivalent to the same limiting $F_*/\sigma$ by ordinary averaging in the first identity and weighted averaging in the second, without monotonicity. For nondecreasing profiles nonnegativity forces the stated tail integrability when the integral is finite; conversely $H_*(X^2)/X$ is bounded by the tail of $\int H_*(v^2)v^{-2}dv$. Thus the boundary term vanishes. Subtract 1 at zero only with the central normalization. A nontrivial increasing wall gives strictly negative total integral if finite.

For powers, $A_*'=\beta(1+X^2)^{\beta-1}$: integrable below $1/2$, half inverse hyperbolic sine primitive at equality, $A_*\sim\beta X^{2\beta-1}/(2\beta-1)$ above. The mean vanishes below 1, stays nonzero at 1, diverges negatively above. All positive powers pass the second continuation test since $p/(1-b^2)=\beta/[\ell^2(1+\sigma)(1+b)]$. For $F_*=1+\sigma[2+\sin\log(1+\sigma)]$ the derivative is between $2\pm\sqrt2$, yet the ratio has subsequential limits 1 and 3. This example is complete by the first test with bounded contraction but no limiting mean; global frame control is not a bound on $EF_*$.

**Incomplete cases.** For both compact $-2$ walls the specified positive axial Killing orbit has $b_x<0$; the affine increment $e^{b_xt}dt$ is future integrable. Timelike crossings on that plane require decreasing $x$, preventing return. For the sine wall at $\sigma=\pi$, $b_x>0$ and the end is past incomplete; two increasing axial legs and a slow arc at $5\pi/2$ where $b=1-2/(5\pi)$ give timelike return. The respective affine Ricci factors $4p e^{-2b_xt},-4p e^{-2b_xt}$ diverge. This excludes regular $C^2$ continuation of those geodesics, not every extension of either spacetime.

## 5. Primary comparisons and individual minor dispositions

Numbers 1–17 follow v7. I opened the texts at these locations, not merely their abstracts. Comparisons concern the indicated results only.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (6)–(8): constant speed and $x=X_{\rm lab}-vt$ give $b=v(f-1)$; not a time-dependent conclusion.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, separate external invariant, Dirac count, negative Euler weight.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b): Euler minus two-thirds box, independent local term, possible extra gauge terms. No full tensor determined.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(10), (12)–(15), [HTML](https://arxiv.org/html/hep-th/0307187v1) (17)–(18): negative **covariant** variation, hence their $+12\alpha$, not the draft's inverse-metric sign.
5. **R15b resolved.** [Rodal, GRG 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9), published 18 November, journal (3), (9)–(12), (16), (18), Appendix A (A1)–(A5); [preprint PDF](https://arxiv.org/pdf/2512.20738v1) A labels, [HTML](https://arxiv.org/html/2512.20738v1#S6) (19)–(23). His $G,r_1,I$ are $-R,J-R^2/4,C^2$; no extra quarter. Include laboratory time differentiation: $v(vff_{Xi}+f_{ti})=bb_{xi}$. The last negative Hessian groups in (A5) give $-(4(s-u)q)^2-16u(s-u)q^2=-16s(s-u)q^2$. The tanh profile lacks exact plateaus. Zero-box projection is close algebra; the arbitrary-box endpoint step and error estimates require more. No priority inference.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15) and discussion after (18): particular invariant expressions and plots, not a general projection bound.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach equation, different dynamics.
8. **R15v4P9 resolved.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14), relabel $z$, $vf'/\sqrt{s}=2p$: covariant $G_{01}=2p$ on axis, mixed $G^0{}_1=-2p$.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and following Eulerian return argument: Alcubierre NEC precedent and separate localization assumptions; here no asymptotic curvature falloff needed.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c, “Axis of motion cut”: profile-specific type IV, not a plateau theorem.
11. **R15c resolved.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) assumes circular blocks before the diagonal result (3.50)–(3.53). In Appendix A.1 the longitudinal eigenvalues are $\pm2ip$ with real transverse block; a real eigenvector would require $2p[(v^0)^2+(v^1)^2]=0$.
12. [Babichev–Mazza](https://arxiv.org/html/2505.08880v3#S2.E1) (1a)–(1b) require the equations throughout, not merely on the axis. The first wedge in the stated order has coefficient $\varrho^2(1-b^2+2b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero arbitrarily close to a changing axis.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling and approximate wall energy, not an exact trace law.
14. **R15d resolved.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state. (21)–(22) use singular coordinates; (23)–(24) give the freely falling test at a superluminal horizon.
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then white-horizon growth in a dynamical reduced model. No analogous horizon premise in (5).
16. **R15e, R15M1, R15P2 resolved for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML](https://arxiv.org/html/gr-qc/9304008v1#S2.E18) (17)–(18): summing two mixed and two pure bilinears gives numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the final line. At $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both positive prefactors give the same interference signs. Shared-phase numerators $a^2\mp a$ have opposite signs for $0<a<1$, and a period gives $2\pi a^2/(1+a^2/2)$ for the scalar mode. No absolute normalization or curved source.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) p. 2 (3)–(6): classical inverse-metric variation, $(-\Box+m^2+\xi R)\phi=0$ and improvement as in §2 above. Replacing the quadratic potential changes the algebraic term and its field derivative, not the improvement. No transfer of an Einstein-static state result.
18. Additional relevant precedent: [Natário](https://arxiv.org/pdf/gr-qc/0110086v3) §3 pp. 6–8, null speed equation and the equation immediately below Fig. 2. His Eulerian energy times $1+\mathbf X\cdot\mathbf n$ equals the conserved energy; on the left axis this is precisely the inverse-gap boost. His timelike-Killing use of “stationary” is stricter than §1. [Müller et al.](https://arxiv.org/pdf/1107.5650v1) (5)–(7) distinguish the everywhere regular comoving tetrad from the restricted laboratory-static one.
19. [Barceló et al., Warp Drive Aerodynamics](https://arxiv.org/pdf/2207.06458) §III (4)–(9): $2+1$ metric uses $v=-b$, their energy in (6) is $-E$ here. They already obtain finite affine approach with logarithmic time at a simple axial crossing. Distinguish that from tangencies, affine Ricci obstruction, four-dimensional all-geodesic continuation and mean thresholds. Consider citing [18–19] if expanding the causal discussion.

**S05d/.5/.7:** Appendix A keeps the unit plateaus and scalar mode separate. The mean-value slope gives the equatorial density $-s p^2$ and axial block at the same squared radius, different points; neither need be the trace witness. **R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** one key, numbered references, separate spatial caps, phase, angle and energy. **R15v5E1/C1:** cap squares correctly parenthesized; v7 §§5.2–5.3 no longer use the old list-nested cases display. I counted 51 paired display blocks, no interior dollars. **R15v6E1 remains open** for visual inspection of the publication renderer, including the long bound at lines 384–387 and rational list continuation. Source structure is not a rendering test.

## 6. Reproducibility and release decision

**R1, S05a.6/.6, S10.4, S12b — public inputs verified, replay open.** I retrieved all nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously (200), matched local hashes, and compared the seven inputs to both `SHA256SUMS` and the receipt map. [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` also match their [first public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace); both source path histories begin 12 Dec 09:11:40 UTC, not a separate public statement commitment.

* First 73 lines identical. `Wall` uses two-sided derivatives at zero and decay through $j$ only. `riemSq`, `ricSq`, `scalar`, `boxR` include the odd-time signs, $8uA'$ and both box subtraction terms; `density` is geometrized, `restPossible` only a real block test with nonzero time component, `mode` a scalar despite comments. `residual` includes arbitrary affine functions. Challenge 75–88 and Main 260–273 agree modulo the specification hole. Main 76–122, 132–162, 165–190, 192–210, 214–277 cover endpoint pinning/drop, unit plateaus, mode neighborhoods and integral positivity, the changing-interval witness and the coefficient-dependent sign and assembly. No metric reduction, exact integral value in the conclusion, state, type classification, causal results or §§4–5 certified.
* [Configuration](../proofs/alcubierre-mode-trace/comparator.json) `8f529326` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib. Toolchain `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607` has Mathlib resolved, Lake requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` but `inputRev` tag `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
* Report 3 records Dec 11 partial 144–145 → refuted strategy 146 → proved 147 at 23:42:16 UTC. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records **plain 114**, 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, matched sidecar. Historical attempts, cache and actual checker build are internal-only, not replayable from this export. Keep the [manifest warning](../proofs.md); require independent clean comparison of unchanged files recording actual package and checker revisions, warnings and output. No proof tools or companion executed here.

**S05a/.1, R15v4C1/P3 — derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches its first public v3 revision; that does not identify its original author. Static inspection: lines 171–479 differentiate before the meridian, transform all slots, contract, check divergence, axial signs and projection. The wedge is polynomial; 480–482 and 509–515 are floating samples, not a mode integral. Lines 520–628 check algebra including the cleared weighted identity and bump point, not the last-zero, uniqueness or tail reasoning. Lines 631–736 check alternation and polynomial integrals but only probe the chirp at two radii. Hashes are not a proof. V7 §6 is appropriately cautious, but the script header and final “EXACT” message still overstate coverage. Correct those labels and “macroscopic”, and prevent success with disabled assertions before relying on its output; rebind the digest and recheck affected claims. The independent calculation below is not a replacement for clean replay.

**R7/S10a/.2:** decline FRW merger; no shared reduction. **R9/S10c/.3/.10:** distinct title and quantitative abstract describe a conditional physics theorem, not a reproducible pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** early cosmology, Jordan-frame and order-reduction comparisons are not premises; unchecked here, no clearance of sibling papers. **S12a/S10.5:** this is the physics half only; require separate correctness review and calculation on identical bytes. **R8/S12c:** obtain the original six-draft assessment for provenance and require actual human QFT-on-curved-spacetime specialist review of state assumptions, subtraction, field split, scales and omitted terms before submission. No blanket sign-off.

## 7. Independent runnable calculation

I ran this original block in isolated JavaScript eval, Bun 1.5.0. Reproduce with **`bun -`** and the block on stdin, no imports. First part: unit rational wall, signature $-+++$, unit left Killing energy. I derive coordinate acceleration from the geodesic Lagrangian: $\ddot t=-\Pi\,\nabla b\cdot(\Pi,\dot y,\dot z)$, $\ddot x=b\ddot t+\dot t(b b_x\dot t+b_y\dot y+b_z\dot z)$, transverse acceleration $-\dot t\Pi\nabla_\perp b$. Polarizing minus acceleration gives the connection; differentiate at fixed coordinate velocity, freezing the tetrad vectors at the evaluation point. `curl` is the one-sided derivative plus connection product; antisymmetrize and contract. `box` traces the scalar Hessian from partials in order $s,u,ss,su$ (zero $uu$), using $(1+s)^4 R=6s+4s^2+u(6-16s)$ after checking the scalar. Off-shell control: $\phi=1+s+s^2,\xi=1/6,\mathcal V=\phi^4/4$. The assertions test vanishing scalar, Euler and improved-trace projections and the axial contraction. All results are floating checks, **not bounds or a Lean certificate**.

Rows 1–2: $\sigma,R_{ll},\delta_s C^2,\delta_s B$ in unit lengths, then $\delta_sD$ in inverse Planck area for $10^6\ell_P$ and $h/c=0,2/3$ (project before scaling). Row 3: chirp slopes at $0.5,0.65,1$. Last rows: midpoint cells per half-axis, quadratic travel coefficient, actual null time change divided by transverse amplitude squared at amplitude 0.02. The even cosine ramp is one through 4 and zero from 8, $C^1$ and piecewise smooth, sufficient for a numerical path check; the smooth-ramp proof in §4 is independent. The direct null root is rationalized to avoid subtracting close numbers near the tail.

```js
{
const ix=[0,1,2,3], sum=f=>ix.reduce((a,i)=>a+f(i),0), sig=[-1,1,1,1];
const fmt=(...v)=>console.log(v.map(x=>x.toPrecision(9)).join(' '));
function at(s,z){
  const x=[0,Math.sqrt(s*z),Math.sqrt(s*(1-z)),0],u=x[1]**2,d=1+s,b=s/d;
  const db=x.map(v=>2*v/d**2), eye=(i,j)=>+(i===j);
  const frame=ix.map(i=>ix.map(j=>eye(i,j)+(!i&&j===1?b:0)));
  function acc(v,r){
    const [t,a,m,n]=v,P=a-b*t,f=m*db[2]+n*db[3],T=-P*(db[1]*P+f);
    if(r===-1)return [T,b*T+t*(b*db[1]*t+f),-db[2]*t*P,-db[3]*t*P];
    if(!r)return [0,0,0,0];
    const h=x.map((w,i)=>2*eye(i,r)/d**2-8*w*x[r]/d**3);
    const D=-db[r]*t,g=m*h[2]+n*h[3],H=-D*(db[1]*P+f)-P*(h[1]*P+db[1]*D+g);
    return [H,db[r]*T+b*H+t*((db[r]*db[1]+b*h[1])*t+g),
      -t*(h[2]*P+db[2]*D),-t*(h[3]*P+db[3]*D)];
  }
  const conn=(v,w,r=-1)=>{
    const a=acc(v,r),c=acc(w,r),f=acc(v.map((q,i)=>q+w[i]),r);
    return a.map((t,i)=>(t+c[i]-f[i])/2);
  };
  function curl(i,j,k){
    const a=frame[i],v=frame[j],w=frame[k],m=conn(a,conn(v,w));
    for(const r of ix)if(a[r]){const z=conn(v,w,r);for(const l of ix)m[l]+=a[r]*z[l]}
    return [m[0],m[1]-b*m[0],m[2],m[3]];
  }
  const C=ix.map(i=>ix.map(j=>ix.map(k=>curl(i,j,k))));
  const R=(i,j,k,l)=>C[k][l][j][i]-C[l][k][j][i];
  const ric=(j,l)=>sum(i=>R(i,j,i,l)),S=sum(j=>sig[j]*ric(j,j));
  const J=sum(i=>sum(j=>sig[i]*sig[j]*ric(i,j)**2));
  const I=sum(i=>sum(j=>sum(k=>sum(l=>sig[i]*sig[j]*sig[k]*sig[l]*R(i,j,k,l)**2))));
  function box(a,c,f,g){return sum(i=>{
    const v=frame[i],m=conn(v,v),ds=2*sum(j=>v[j]*x[j]),du=2*v[1]*x[1];
    return sig[i]*(ds*ds*f+2*ds*du*g+2*c*(v[1]**2-m[1]*x[1])+
      2*a*sum(j=>j?v[j]**2-m[j]*x[j]:0));
  })}
  const N=6*s+4*s*s+u*(6-16*s),Ns=6+8*s-16*u;
  if(Math.abs(S-N/d**4)>1e-11)throw Error('scalar');
  const B=box((Ns-4*N/d)/d**4,(6-16*s)/d**4,(8-8*Ns/d+20*N/d**2)/d**4,
              (-16-4*(6-16*s)/d)/d**4);
  const phi=1+s+s*s,p=1+2*s;
  const stress=-4*(s-b*b*u)*p*p-phi**4+(3*box(2*phi*p,0,2*p*p+4*phi,0)-S*phi**2)/6;
  return [S,I-2*J+S*S/3,I-4*J+S*S,B,stress,(ric(0,0)+ric(1,1)-2*ric(1,0))/(1-b)**2];
}
for(const s of [1,2]){
  const [a,m,w]=[0,.5,1].map(z=>at(s,z)),h=a.map((x,i)=>x+w[i]-2*m[i]);
  const [r,c,e,B,t]=h;
  if(Math.max(Math.abs(r),Math.abs(e),Math.abs(t),Math.abs(w[5]+4))>1e-10)throw Error('projection');
  fmt(s,w[5],c,B,...[0,2/3].map(z=>(c-e/3+z*B)/(240*Math.PI*1e24)));
}
function wall(s){const d=1+s,a=Math.PI*s*s;return [s/d+(Math.cos(a)-1)/d**3.5,
  1/d**2-2*Math.PI*s*Math.sin(a)/d**3.5-3.5*(Math.cos(a)-1)/d**4.5]}
fmt(...[.5,.65,1].map(x=>wall(x)[1]));
for(const n of [32768,65536]){
  const dx=8/n,eps=.02;let detour=0,quad=0;
  for(let i=0;i<n;i++){
    const x=(i+.5)*dx,r=Math.max(0,x-4)*Math.PI/4,f=(1+Math.cos(r))/2,g=-Math.PI*Math.sin(r)/8;
    const [b,p]=wall(x*x),[a]=wall(x*x+(eps*f)**2),q=(eps*g)**2;
    detour+=(1+q)/(Math.sqrt(1+q*(1-a*a))+a)-1/(1+b);
    quad+=g*g/2-p*f*f/(1+b)**2;
  }
  fmt(n,2*dx*quad,2*dx*detour/eps**2);
}
}
```

Observed:

```text
1.00000000 -4.00000000 0.0416666667 -0.562500000 5.52621330e-29 -4.42097064e-28
2.00000000 -4.00000000 0.0260122949 0.390184423 3.44998776e-29 3.79498653e-28
0.0723581323 -0.0406070966 0.559359217
32768.0000 -0.746918564 -0.746224390
65536.0000 -0.746918564 -0.746224390
```

## 8. Separate log-only checks — not v7 prerequisites or Lean results

**P05b.12 — the proposed iff survives, including arbitrarily steep subunit tails.** Smooth radial $b(s)$, full $\mathbb R^4$, $b(0)=0$. On a putative finite affine interval the subunit norm identity bounds $\dot x$, hence $x$. Write $Y=(y,z)$, $r=|Y|$. Then

$$
|\dot Y|^2=\varepsilon+E^2-2bE\Pi-(1-b^2)\Pi^2\le C(1+|\Pi|).
$$

Take $D_*=\Pi-\chi(r)xY\cdot\dot Y/r^2$ with smooth cutoff zero through $1/2$ and one from 1, extending the correction by zero. On $r\ge1$, $\dot\Pi$ cancels $xY\cdot\ddot Y/r^2$ exactly by radiality. The remaining terms cost at most $|\dot x||\dot Y|/r+3|x||\dot Y|^2/r^2$. On $r\le1$, bounded $x$ puts the motion in a compact spatial core, so the gap has a positive minimum and velocities and accelerations are bounded, including the cutoff annulus. Thus $|\dot D_*|\le C(1+|\Pi|)$ and $|\Pi-D_*|\le C\sqrt{1+|\Pi|}$, giving $|\Pi|\le 2|D_*|+C'$ by absorption. Grönwall works in either direction, bounding all velocities, then positions and the ODE state. No global bound on $p$ required. Completeness excludes a proper connected same-dimensional $C^2$ isometric extension as above.

Conversely let the first contact be $b(a^2)=1$, $a>0$ a **radius**. From the center $x=-E\lambda$ reaches $-a$ at $a/E$ for $E>0$. Smoothness gives $0<1-b(x^2)\le C(x+a)$ on approach, forcing $t\to\infty$. The reciprocal diverges on a finite squared-radius interval, so its derivative is unbounded there near contact. Hence $R_{ll}=-4E^2\partial_s(1-b)^{-1}$ is unbounded along a sequence even for tangency or flat contact, not necessarily a signed limit. This rules out a regular $C^2$ continuation of this geodesic, **not** every extension of the spacetime. Reflect for first contact $-1$. Neither bounded causal speeds nor a nondegenerate horizon is needed for this direction. Compare [19] for the simple crossing only.

**Stress test.** At unit length $b=1-\exp(-s^2)$ has $F_*=\exp(s^2)$ and $p/(1-b^2)=2s/(1+b)\to\infty$; it escapes both v7 sufficient tests and all fixed power growth bounds. Yet it is subunit, complete by the preceding argument and has an achronal left line. All spatial derivatives through four are bounded by polynomial times quartic-exponential decay. The central slope vanishes, so use $\ell^2\mathcal R_0\ge2/\exp(1)$ at $\sigma=1$ from $R_{0313}$. Joint frame smallness follows by dilation, not uniform affine smallness: $A_*(X)=\int_0^X2v^2\exp(v^4)dv\sim\exp(X^4)/(2X)$ by differentiating the comparison function, giving negatively divergent mean. The same total failures and separate-source unknowns apply.

**P05h.3 — positive improvement.** Under the v7 wall, stationary radial $C^2$ field and $C^2$ potential, I also find only the zero on-shell field for $\xi>0$, which requires $\mathcal V'(0)=0$. On the component after the last zero $s_b$ set $Z=|b|^{7/4}$. Multiplying the angular equation $4(b^2\phi')'+\xi A\phi=0$ by $7|b|^{-1/4}/32$ yields $\xi\phi Z''+\phi'Z'+(7/8)\phi'' Z=0$. Both $Z,Z'$ tend to zero at $s_b$. If $\phi(s_b)\ne0$, the regular linear equation forces zero $Z$, impossible. For a simple zero, put $t_*=s-s_b$; the integrating factor $|\phi|^{1/\xi}$ is comparable to $t_*^{1/\xi}$. The derivative of its product with $Z'$ is bounded by $C t_*^{1/\xi-1}Z$. Integrating from zero and dividing gives $|Z'|\le C'\sup_{[s_b,s]} Z$; a short interval forces $Z=0$. For a double zero $\phi''/\phi>0$ immediately to the right, so the weighted derivative of $Z'$ is nonpositive, again impossible.

If all field jets through order two vanish there, the equator gives $\mathcal V'(0)=0$ and ordinary uniqueness forces $\phi=0$ for $s_b>0$. For $s_b=0$ use $M_0=s^{3/2}\exp[-\int_0^s b(v)^2/(2v)\,dv]$, comparable to $s^{3/2}$ since $b=O(s)$. Then $(M_0\phi')'=M_0[\mathcal V'(\phi)+\xi U\phi]/(4s)$. Integration bounds $|\phi'|$ by a constant times the running supremum of $|\phi|$, forcing local zero and hence global zero. This conditional refinement would restore unit effective factor and the constant-potential row on shell; it does not settle negative improvement or general quantum sources. No change to the unrestricted improved row is implied.
