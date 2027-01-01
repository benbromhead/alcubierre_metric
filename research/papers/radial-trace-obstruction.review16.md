<!-- review: correctness 890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f -->
# P05 / R15 · v10 · independent correctness review

## Abstract

**Support the scoped obstruction and the new bounds; hold external submission.** Agent correctness assessment of [v10](radial-trace-obstruction.md), SHA-256 `890e812636c6f2583b78496d5ca1e606cff84e25f8b305ee5dc943fdfdfb1d4f`. Not peer review. The four-dimensional constant-speed, comoving time-independent, unit-lapse, flat-slice metric has one axial shift depending on squared radius, starting at zero and tending to a nonzero constant. The exact trace with constant nonzero Weyl coefficient and affine extras is impossible under the stated jet hypotheses. This is not an exclusion of general matter or a bound on omitted terms.

For one conformal scalar, zero net box and $b=\sigma/(1+\sigma)$, $\sigma=s/\ell^2=1$, $\ell=10^6\ell_P$, I obtain $5.52621\times10^{-29}\ell_P^{-2}$ for the difference and $3.125\times10^{-13}\ell_P^{-2}$ for the constant-source endpoint floor. The three global tests are below $0.002$. Even freeing the net box gives a sharp one-sphere cost $1.43495\times10^{-14}\ell_P^{-2}$, **outside** the smallness regime at its optimizer. With one global constant and all tests at most $0.01$, the two-radius floor $0.61583/\ell^2$ survives. No global constrained optimizer follows. Minor symbol collision below; companion safety, publication, rendering, historical evidence, clean replay and human review remain open.

## 1. Evidence and notation

I used the candidate checkout for v10, the original project for v9 and the requests. I obtained the following SHA-256 values; shorter strings are digest prefixes unless labeled as commits. The local prior reports and logs matched the originals.

| Evidence | SHA-256 |
|---|---|
| [v9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/257141fcadddf86098e14b18228a30fce1552a31/research/papers/radial-trace-obstruction.md) | `ab351795deb1a2f4efa94f1e64cb2447dcbed2488e32b71b400a1a0118fca376` |
| [14 correctness](radial-trace-obstruction.review14.md) | `55256691866c60a59b03e23f2397c74e920b91de88bd282e0026492f30b22286` |
| [15 physics](radial-trace-obstruction.review15.md) | `3a7f02aa7e0d50134d4b12965aead52795b2cc90a2e4e6ae955208851f6f520e` |
| [002](../../logs/002-six-draft-review.md) · [003](../../logs/003-review-requests.md) | `4003a69e8c5803a2` · `f7b883ed06451fad` |
| [31 Dec 17:00](../../logs/20261231T170003Z.md#radial-review) · [18:00](../../logs/20261231T180003Z.md#stationary-radial-error-under-physical-cutoffs) · [20:00](../../logs/20261231T200004Z.md#a-stronger-radial-rate-test) | `3d397339ddb792ac` · `45d3681099bbcf16` · `d1b83140b3007b74` |

**R15v9E2, R15v8E4 — public transitions checked through v9 only.** I fetched the [anonymous path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), all nine raw drafts, immediate parents of v8 and v9, and all 15 raw prior reports at [v9](https://github.com/benbromhead/alcubierre_metric/tree/257141fcadddf86098e14b18228a30fce1552a31/research/papers). Reports match the original project. In December 2026 UTC order:

| v | Day/time · commit | Digest | Reports |
|---|---|---|---|
| 1 | 12 05:42:53 · `09bb91e9` | `8156af88ce9a` | 1–3; minor then holds |
| 2 | 12 19:14:16 · `fdf8f323` | `a7debb750657` | no pair inferred |
| 3 | 12 21:11:06 · `916d338a` | `176cf8248485` | companion, no pair inferred |
| 4 | 28 09:23:30 · `a7c6805a` | `8ef1579d79e3` | 4–5 |
| 5 | 29 00:18:35 · `b9f894f9` | `25c607d4403c` | 6–7 |
| 6 | 29 19:19:31 · `b3d5cd40` | `4f92fd7a2468` | 8–9 |
| 7 | 30 11:21:38 · `a9265d9a` | `076731c38459` | 10–11 |
| 8 | 31 02:23:09 · `c4791a83` | `178eda6beb7c` | 12–13; parent `d0988fe5` still v7 |
| 9 | 31 17:46:12 · `257141fc` | `ab351795deb1` | 14–15; parent `bb2b9a66` still v8 |

Earlier holds do not transfer as approvals. V10 and its pair are not yet verified as immutable public bytes. Check those and parent after publication by the custodian.

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*,\ell,\sigma,\eta$ | Squared radius, squared axial distance, $s-u$, $u/s$, dilation length, $s/\ell^2$, $\sigma/(1+\sigma)$ |
| $b,L,p,q,j,k$ | Shift, tail, successive four derivatives in $s$ |
| $P,T,F,U,A,\mathcal F$ | $p^2,bq,bp+2(T+P)u,4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar, Riemann contraction, Ricci contraction, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Residual, residual plus literal square, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of Weyl, Euler, box, literal square; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $m,n,Y,W,\eta_{\rm hit},\mathcal E$ | Constant and slope in $u$, normalized transition, squared-radius width, hit threshold, sample error supremum |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,d_B,\alpha$ | Real scalar, Dirac, Maxwell counts; dimensionless box weight and finite matter-action coefficient |
| $\phi,\xi_*,\mathcal V,Z_b,N_b,r_b$ | Extra radial field, coupling, potential, $\lvert b\rvert^{7/4}$, integer power, logarithmic shift derivative in $\sigma$ |
| $d,\mathcal R_i$ | Maximum Planck or absolute coefficient square-root length; global frame component suprema of $\nabla^i\mathrm{Riem}$ |
| $a_W,b_H,R_0,Q,B_0$ | $c/\ell^2,h/\ell^2,\ell^2 R,\ell^4(C^2-E_4/3),\ell^4 B$ |
| $D_y,\Delta_{\rm ax}$ | Unit meridian component $(\nabla_2\mathrm{Riem})_{0212}$; first minus second axial value |
| $E,\lambda,l,\Pi,\mathbf y,\mathbf V$ | Killing energy, affine parameter, left null tangent, longitudinal momentum, transverse position and cutoff vector |
| $Q_*,f_*,\epsilon_*,N_*$ | $b/(1+b)$, transverse ramp, displacement amplitude and plateau half-width |
| $F_*,H_*,A_*,X_*,a_\lambda,\beta$ | Inverse left gap, increment over center, integrated derivative, dimensionless axial cutoff, affine half-length, gap exponent |

## 2. Angular theorem and attacks on its extensions

**R15a, S05b, S05.2, S05b.2 — supported, §§1–3.** Translating the laboratory coordinate by $vt$ gives $b=v(f_{\rm lab}-1)$, not $vf_{\rm lab}$. For the coframe $(dt,dx-bdt,dy,dz)$ the commutator $[e_0,e_i]=-b_i e_1$ contributes $-b_j S_{1i}$ to $R_{0i0j}$. Applying Koszul before restricting the meridian gives, with transverse indices $a,f$,

$$
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_xb_a,\quad R_{0a0f}=-3b_ab_f/4,\quad R_{1a1f}=-b_ab_f/4,\quad R_{0i1a}=b_{ia}/2.
$$

Thus $R_{0313}=p$ at $z=0$. Contracting with $-+++$ gives $R=4F+2wP$, $G_{00}=-wP$, and $E_4=16P+32pqw$. In the bivector contraction each diagonal gets weight four; the off-diagonals get eight, negative for odd time parity. I obtain quadratic coefficients $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$ for $I,J$. With $[u^2]R^2=A^2$ this leaves $16T^2/3,0$ for Weyl and Euler, not a positivity theorem for $C^2$. Stationarity and unit absolute determinant give $B=\Delta_{\rm space} R-\partial_x(b^2\partial_xR)$; the spatial mixed term is $8uA'$, and only the subtraction contributes to $[u^2]B=-4\mathcal F'$. Section 7 regenerates the rational controls by a separate contraction and a box in angular variables.

The affine terms disappear and $\delta_s(u^2)=s^2/2$. Nonnegative $A$ everywhere would give $(bp)'=A/8+P/4\ge P/4$, impossible since $bp$ vanishes at both ends and $L\ne0$. Hence $T<-3P/4$ somewhere. Failure of (1) forces $(ch\mathcal F)'\ge4c^2T^2/3$ everywhere, contradicting the same endpoint test. This uses monotonicity, not integrability of $k$. At unit rational radius $A=-5/8$ and $\delta_1D=(2c-27h)/48$. Both signs of unit $c$ give negative differences at $h=1$; $h=2c/27$ kills this sample. A drop is not necessarily the witness. Plateaus defeat every-sphere strictness; $c=e=h=0$ permits affine cancellation; a free quadratic term defeats the projection even with nonzero $c$.

**S05c, S05.4, S05c.1, R15v4C2 — supported, §4.2.** Removing 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ gives $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Endpoint pinning forces negative somewhere for $r_\gamma\le-1/12$, positive somewhere for $r_\gamma\ge-4/75$ (use (1) at nonnegative ratios), including threshold equalities. At zero box a positive interior maximum of $|b|^{3/4}|p|$ forces $A=0,K=3P^2$. For the gap use only the component after the last zero. The logarithmic derivative of the weight is $\mu p/b$ for either sign of $b$. In (6), $3J_\mu=96r_\gamma-4\tau\mu(6+8\nu)$ kills the mixed coefficient, leaving $B_\mu=36r_\gamma-24\tau\mu\nu-\nu J_\mu$. For negative $\tau$, $\mu=1/8$ gives positive diagonals; for positive $\tau$ eliminate $C_\mu$. At double cancellation either weak sign would pin the weighted flux to zero. Then $8bT'=bA'-12pT$, $bP'=2pT$ give the stated constant-matrix system. Multiplication by $\exp(-M_\mu\log|b|)$ gives a constant with zero limit at infinity; no division by $p$. Hence both signs there. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ gives the sufficient two-sign region, not necessity.

Shrinking the quartic perturbation preserves the only zero of $A$ by uniform control through order three. At $3/8$ the fourth jet decreases by 24, giving base value $36(8/11)^8-768(3/11)^3<0$. On $s\ge2$ the scaled numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$. Thus a positive minimum of $A^2$ is needed **only** on the compact remainder; the value at zero uses jets. This defeats universal positivity, not exclusion.

**S05c.2, R15P1.1 — supported, §4.3.** Weight norm four and alternation of $8z_*^2-8z_*+1$ give the exact continuous-angle free-affine optimum $|c|s^2|K|/8$, including zero. The reciprocal weight integrates to $1/(s_1s_2)$ after scaling by $L^4/W^4$. No integration of arbitrary offsets. Flat joins kill the primitives and $\int\bar T=-\int\bar P\le-1$. The positive endpoint bounds $16/3,64/75$ interpolate with slope 84; the negative branch gives $\int\bar K\le4r_\gamma$. At $L=-2$ and nonnegative ratio the uniform floor is $64|c|/(3\ell^4)$. No terminal hit would give displacement at most $\eta_{\rm hit}/2$; at the hit $|\bar A|\ge3\eta_{\rm hit}$, and $Y^{-2}\le4$ back to the flat end. Two integrations leave $2|\tau|\eta_{\rm hit}$ after the quadratic allowance. For zero box integrate the derivative of $|Y|^{7/4}$ to its peak; at the weighted slope maximum $|Y'|\ge4\max|Y|/7$ and $\bar A=0$.

**R15v4C3/P6, C4/P7 — retain the log qualifications.** A large constant minus the largest base sample minus a positive deficit tending to zero but reset at the endpoint can leave a supremum unattained. Adding $\cos\theta$ preserves the fourth zonal moment but leaves squared mean $1/3$ after any optimal even fit. No general attainment from one moment.

## 3. Physical prescription, attainment and cutoffs

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6 — conditional pass. R15v9P1 addressed.** The abstract now names the rational wall and evaluation point and separates fourth-jet existence from lower-jet decay. Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. On the stipulated smooth geometry with an admissible renormalized state and gravitational anomaly only [2–4],

$$
(c,e,h_{\rm matter})/\ell_P^2=(2\pi)^{-1}\left((N_s+6N_D+12N_v)/120,-(N_s+11N_D+62N_v)/360,d_B\right).
$$

The common factor comes from $\kappa\hbar/(4\pi)^2$. Minimum ordinary nonempty content is one massless real conformal scalar, coupling $1/6$, $c=\ell_P^2/(240\pi)$ and $e=-c/3$. No mathematical positive minimum speed or nonzero $|c|$. With minus twice inverse-metric variation, a positive matter-action $R^2$ coefficient gives $-12\alpha\int\sqrt{-g}R\Box\psi$ under $\delta g_{ab}=2\psi g_{ab}$, hence $\Delta h=-12\kappa\alpha$. Starting with [2]'s $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero assumes no remaining gravitational box. Compensated transfers cannot tune the net law. Neither finite subtraction nor changing angular offset is adding a literal trace square. State existence and reduction of order are not settled.

**R15v8P1, R15v9M1 / P05g.14 and R15v9P2 / P05g.13 — addressed, §5.2.** For $n=\gamma=0$, $e=-c/3$, $Q=2\ell^4(I-J)/3$. I obtain at $\sigma=1$, ordered by $z_*=0,1/2,1$,

$$
(R_0,Q,B_0)=(5/8,-7/12,-5/2),\quad(5/16,-23/48,27/32),\quad(0,-1/3,29/8).
$$

Equator minus pole is $(5/8,-1/4,-49/8)$. Half the absolute gap bounds the largest endpoint magnitude independently of the constant. Equality in the **affine** triangle bound forces equal endpoint errors opposite to the midpoint error, including all-zero errors. Conversely, equal endpoints center against the midpoint by one constant. Hence attainment with a constant alone iff $5=2a_W+49b_H$. The zero-box exception $\ell^2=2c/5$ costs amplitude at least $5/2$. More generally, **every** such attainment costs $d^2\mathcal R_0\ge\max(|a_W|,|b_H|)\ge5/51$, even without a species constraint. This is stronger than just excluding the benchmark.

The weights $(-89,196,-107)$ annihilate both fitting columns and give $(45/8,-19/3,0)$ with absolute sum 392. Equalization fixes $b_H=(5-2a_W)/49$; centering gives the alternating quadratic and saturates the bound throughout the angular interval in sup norm. At the benchmark the free affine zero-box error is $1.38155\times10^{-29}\ell_P^{-2}$, not the two-parameter constant/box error in the abstract. The latter optimizer has $b_H>0.10$. The bound can even vanish at $a_W=135/152,b_H=5/76$ on this sphere only; no positive all-coefficient single-sphere claim is justified. At $h=2c/3$ the difference in $c/\ell^4$ units changes from $-1/3$ at one to $5632/19683$ at two. At zero box $(1+\sigma)^2\ge4\sigma$ proves the absolute projection peaks at one, not necessarily $|D|$.

**R3 analogue, S10.1/.7, R15v9E3/E4 — supported for the transferred claims.** The tests are $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ together. For the unit rational wall the mixed Hessian block is part of $p\mathrm{Id}+2q\mathbf x\mathbf x^{\mathsf T}$ with eigenvalues $p,(1-3s)/(1+s)^3$ of modulus at most one. The time-longitudinal entry interpolates between $-\eta(1+\eta)(1-\eta)^2$ and $-6\eta(1-2\eta)(1-\eta)^2$, bounded by $8/9$. The other slots above cost at most $2\eta(1-\eta)^2$ or $3sp^2$. Equality at the origin proves $\ell^2\mathcal R_0=1$ in the specified frame. Differentiating the one Hessian and up to four gradient products gives ordinary coefficients 9, then 10 and 9; the two covariant derivatives cost 16 then 20 summed connection terms plus the frame-multiplier derivative. The spatial caps $(1,2,10,72,696)$ give ordinary bounds $(26,252,3036)$ and upper derivative caps $1084,59124$. At $10^6\ell_P$ for both named scalar prescriptions the tests are $10^{-12},\le0.001084,\le5.9124\times10^{-8}$. Not pointwise logarithmic control or uniform over boosts.

At $(0,y,0)$ the direction-2 connection exchanges frame vectors 0 and 1 with coefficient $yp$; the correction is **positive** $4y^3p^3$. With $v_y=y^2$,

$$
D_y=4y(-3-2v_y+3v_y^2+3v_y^3)/(1+v_y)^6.
$$

I recover $-563517/250000$ at $1/3$ and less than $-2.2613$ at $63/200$. Thus the first-rate ceiling $0.01$ forces $|b_H|<(0.01/2.2613)^2<2\times10^{-5}$. At $\eta=36/200,139/200$, the axial differences in §7 give $\Delta_{\rm ax}R_0=1.232098875$, $|\Delta_{\rm ax}Q|<2.108$, $|\Delta_{\rm ax}B_0|<21.761$. For $0\le a_W\le10^{-12}$ and **one global constant** the wall-unit half-gap exceeds $(1.232098875-2.108\times10^{-12}-21.761\times0.00002)/2>0.61583$. This fails as an argument with freely varying radial offsets. The premise $e=-c/3$, $n=\gamma=0$ matters.

### Checks of the separate log results (not claims of v10 or receipt 114)

**R15v9E1 / P05g.11–12a.** I independently regenerated all nine controls in the [17:00 calculation](../../logs/20261231T170003Z.md#how-much-can-a-constant-and-a-box-term-remove). Compactify to $\eta\in[0,1]$, adding only a limiting value. The best constant is minus the midrange. At zero box and zero anomaly the axial extrema occur at $(7\mp\sqrt{17})/16$ by factoring the derivative; the equator lies between zero and $8/9$ inside that range. I get half-range $153\sqrt{17}/1024$, constant $-321/1024$. The Cartesian product of Bernstein bases bounds $|Q|\le16/3$; the optimized cost changes by at most $16a_W/3$.

For the free net box the corner checks in §7 bound all three controls by subdivision into hundredths. Near zero all decrease through .05. Only the equator on [.26,.32] can rival the center above .715, and only the axis on [.68,.74] can drop below −.273. The relevant signed curvatures are below −4; endpoint slopes bracket unique extrema. The increase from a trial point to its peak is at most the squared slope divided by eight by the quadratic tangent bound. Affinity in coefficients and convexity of squared slope extend these enclosures to the rectangle. At box endpoints .014916197016 and .014916197018, equator maximum minus center is respectively above $4.01\times10^{-11}$ and below $-6.16\times10^{-11}$. Its box slope is strictly negative (equator box negative, center 48). At the unique tie the axial box is positive and less than 48. Freeze all three positions: increasing the box increases center minus axis; decreasing it increases equator minus axis, even beyond the rectangle. Thus the global unrestricted half-range is in $(.4976311648,.4976311655)$ and the fit is unique but violates the amplitude ceiling. The two trial points already force more than .51376561 at box .01. I support keeping this longer global argument separate from the one-sphere theorem.

**R15v9E3 / P05g.15–17.** For the [18:00 relaxations](../../logs/20261231T180003Z.md#sharp-amplitude-and-a-necessary-rate-bound) at $10^6\ell_P$, I get the half-range brackets $(.514022769315,.514022769317)$ at $b_H=.01$, and $(.615835809310,.615835809314)$ at $b_H=(2500/563517)^2$. Each extremum is a genuine angular endpoint. Section 7 excludes the other controls and cells, checks signed concavity on the remaining intervals and brackets values via the tangent estimate. The maximizing control's box slope is negative, the minimizing one's positive. Freeze the pair: smaller box strictly increases their gap. These optimize the amplitude-only and the $y=1/3$ **necessary-condition relaxation**, respectively. The second optimizer itself fails the stronger first-rate sample.

**R15v9E4 / P05g.18–19.** In the [20:00 calculation](../../logs/20261231T200004Z.md#a-stronger-radial-rate-test), $D_y'$ has sign of $-3+27v_y+33v_y^2-15v_y^4$, strictly increasing for $0\le v_y\le1$ since $66v_y\ge60v_y^3$. Its root in positive $y$ there is bracketed by .3148802566 and .3148802568; for $v_y\ge1$ the two absolute derivative-form terms are bounded by $12/16+4/64=13/16$. Thus only this meridian and component are optimized. The $63/200$ event alone gives $|b_H|\le(100D_{63/200})^{-2}<.000019556048$. The log's closer axial pair $.17981635,.69521360$ has box difference below $-21.76$; evaluating at the upper box endpoint and both anomaly endpoints gives a half-gap above $.61583717813$. V10 uses a looser, valid floor. No global derivative maximum or feasible simultaneous optimizer inferred.

### Other simultaneous tests

* Smooth and polynomial compact $-2$ transitions at $3/2$ have unit slopes $-4,-315/64$, $q=0$, hence zero projection for zero box and square. Smooth axial $R_0=208$, equatorial $\ell^2G_{00}=-24$. At $5/4$ I get $23.90527782,11.00930975$ in $c/\ell^4$ units, **samples**. The switch circle has reciprocal real part at least $2/(3\xi)$ in transition coordinate $\xi$; denominator at least $\exp(-2)$, quotient induction starts at $3\exp(2)<32$, fourth chain sum $172<256$. The caps $6,118,3010$ times $8192^{2+i}$ and floor 104 give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Subunit versions need their own nonzero slope floor. The polynomial is only $C^4$.
* Fixed integer powers give floor $|L|N_b/2^{N_b+1}$ and bounded spatial jets; the bump, tangency and cutoff chirp have central floors $1,5,1$. For the inverse-gap powers and log example the shift derivatives of orders $i=1,\ldots,4$ decay as $O(\sigma^{-\beta-i}),O(\sigma^{-1-i})$ with floors $\beta,2$. The exponential has polynomial times exponential derivatives and floor $2/\exp(1)$ at one. Dilation scales frame suprema by $\ell^{-2-i}$, sufficient for each fixed profile and fixed coefficients. It does not remove contact.
* The original sine and uncut chirp fail at every dilation: axial spatial derivatives of $R$ lead with $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ at unit scale. The chirp's fourth jet has leading term $16\pi^4\sqrt{s}\cos(\pi s^2)$ even though its first three jets decay. Neither wall hypotheses nor weak scalar curvature imply slow variation.

## 4. Field equation and stress scope

**R15v7E1 (field), R15v8E2/E5 — supported within §5.1.** From [17] the improvement trace is $\xi_*[3\Box\phi^2-R\phi^2]$. The kinetic square $4(s-b^2u)(\phi')^2$ and angular box term $-4u(b^2\phi')'$ give affinity off shell, even for finite sums. For one radial $C^2$ field in squared radius with one $C^2$ potential, minimal coupling pins $b^2\phi'$ to zero, giving a critical constant on the nonzero tail propagated through any plateau by equatorial uniqueness.

For positive coupling I get $\xi_*\phi Z_b''+\phi' Z_b'+7\phi''Z_b/8=0$ on the component beyond the last shift zero. Both initial data for $Z_b$ vanish. Nonzero field there would force zero $Z_b$ by regular uniqueness. At a simple field zero the weighted flux derivative is controlled by a constant times distance to power $1/\xi_*-1$ times the running maximum of $Z_b$. Integrate from zero flux, divide by the weight, then integrate once more; a short interval forces zero. A quadratic zero would make the flux decrease from zero. Thus all field jets through two vanish, requiring $\mathcal V'(0)=0$. Ordinary equatorial uniqueness suffices away from zero. At zero the integrating factor comparable to $s^{3/2}$ bounds $|\phi'|$ by a constant times $\sup|\phi|$, again forcing zero.

For negative coupling and $b=L\eta^{N_b}$ the leading angular coefficient $L^2(14N_b^2-8N_b)$ forces central field zero. A nonzero solution has nonzero central slope in $\sigma$, else the preceding central estimate applies. Substituting $r_b=N_b/\sigma-N_b+O(\sigma)$, the pole forces $\xi_*=-4/(7N_b-4)$ and the constant term gives the ratio of second to first field derivatives $N_b(2+7N_b\xi_*)/(N_b+1)$. The equator requires ten times that ratio for $\ell^2\mathcal V''(0)$. With positive initial slope (reflect the potential too), the expanded field flux starts at zero like $O(\sigma^{2N_b(1-\xi_*)})$. Its derivative has factor $\xi_*/2-4\xi_*^2<0$ while the field is positive, forcing a return since the outer weight is bounded above. Equivalently dividing by $\eta$ gives the compactified flux with weight $\eta^{2N_b+2}(1-\eta)^2$ and source multiplier $-(2N_b+8)/(7N_b-4)$ as in report 14. The first interior zero is simple by angular uniqueness. Only there is a third derivative needed.

At the return the terms $4b^2r_b-4b\,db/d\sigma$ cancel in the differentiated equator. The return expression in §5.1 follows since $16N_b-12+(8-14N_b)\xi_*=16N_b-4$. Dropping the positive $-\xi_*\ell^2 U$, the return exceeds $-76/3$ at $N_b=1$ versus central $-110/3$. For $N_b\ge2$ a negative value requires $\sigma>N_b$, so even that value exceeds $-52N_b/[5(1+N_b)^2]$, above the central value. No amplitude restriction; no general negative-coupling, multiple-field or nonradial theorem. Wider smooth-wall log arguments are not needed. The factor $1-\kappa\xi_*\phi^2$ is one on the proved solutions, at least one off shell for negative coupling and can vanish at $1/\sqrt{\kappa\xi_*}$ off shell for positive coupling.

**R5, S10d.** At an axial point with $p\ne0$, the total contracts to $\pm4p/\kappa$ with $e_0\pm e_1$ regardless of $\Lambda$. Timelike limits give NEC from WEC or SEC; DEC implies WEC. Failure means somewhere. Rows are separate when defined, not jointly realized.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ given only trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace stress | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | depends | depends | depends |
| Minimal on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Unspecified improved scalar | unknown | unknown | unknown | unknown |
| Positive on shell or negative on shell on these powers, $-\mathcal V(0)g$ | saturated | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\ge0$ | iff $\mathcal V(0)\le0$ |

Minimal null stress is a square. Constant fields at either potential sign distinguish the remaining tests. At zero cosmological term $G-\kappa T^Q$ is a geometrized **residual tensor**, not realized matter even if conserved. Residual NEC requires $\kappa T^Q_{ll}\le G_{ll}<0$ in a violating direction, not a norm inequality. Trace data do not solve 002's residual-NEC/achronal-ANEC question.

## 5. Geometry, continuation and causal tests

**R4/R6 analogues, R15v8M1, R15v7E1 (geometry), R15v8E3.** Temporal $t$ plus bounded shift gives bounded coordinate speeds and spatial limits at finite time endpoints, hence Cauchy slices on the full chart. Under relaxed hypotheses $b=s$ gives $x=\tan t$ escaping at $\pi/2$ and $b=0$ gives zero integral. Neither is a §1 wall. A finite time cut extends but truncates the central geodesic. A flat plateau with zero additions passes all four total non-strict tests and the trace locally, not after extension through the transition. Two angular samples can be fitted by arbitrary affine data. No hemisphere or proper-map premise.

For strict subunit shift $\dot t=E-b\Pi$, $\dot x=bE+(1-b^2)\Pi$ yield (9); $x,\dot x$ are bounded in finite affine time, $|\dot{\mathbf y}|^2\le C(1+|\Pi|)$. The force on $(\dot\Pi,\ddot{\mathbf y})$ is $-2p\dot t\Pi(x,\mathbf y)$. Differentiating $\Pi-x\mathbf V\cdot\dot{\mathbf y}$ outside the core cancels this force, costing at most linear growth in $1+|\Pi|$. Inside, compact spatial closure gives a strict gap and bounded velocities and accelerations. The square-root correction is absorbable into half the momentum plus a constant. Grönwall in either direction bounds positions and velocities; the $C^2$ metric gives locally Lipschitz flow. This includes spacelike and zero-energy data. A short exiting geodesic contradicts any proper connected same-dimensional $C^2$ extension. Timelike completeness, global hyperbolicity and time orientation by $e_0$ meet [22] for **continuous** inextendibility only on this branch.

Reflect first contact to $+1$. The rotation-fixed axis is totally geodesic. Left null $\dot x=-E$, $\dot t=E/(1-b)$ has finite affine distance but infinite time by the Lipschitz upper bound on the gap. For a central unit timelike launch $E>1$, $\sqrt{E^2-1}\le-\dot x=\sqrt{E^2-1+b^2}\le E$ before contact, so each proper half-length is at most contact radius divided by $\sqrt{E^2-1}$. At **both** ends $(1-b)\dot t\to E$ and $\Pi/\dot t\to-1$. Ricci contracts to $-2F+4p\dot t\Pi$, versus null $-4E^2p/(1-b)^2$. The derivative of the divergent reciprocal cannot be bounded up to a finite squared radius. This prevents regular $C^2$ continuation of these geodesics even at flat contact, not every extension or a signed limit. The center admits rest at $E=1$; dropping centering permits constant unit shift, flat and complete.

**R15v8P2, P05b.16.** For tangency $p=(1-s)(5-s)/(1+s)^4$; the contact orbit has zero nonaffinity and is complete. The approaching left ray instead has contraction $-4E^2(1+s)^2(5-s)/(1-s)^3$. Inside $s<1$ monotonicity calibrates it. In the full domain the axial legs at $b+1/2$ take at most eight units together, the semicircle at radius two and speed $1/25<9/125$ takes $50\pi$, and waiting at a subunit target is possible. Direct time diverges. Achronality does not survive this extension of the cut. For compact $-2$ profiles the entire midpoint plane forces decreasing timelike crossings. The positive pole orbit is achronal but its affine increment proportional to $\exp(b_xt)dt$ is future integrable and the affine Ricci contraction proportional to $4p\exp(-2b_xt)$ diverges. For the sine contact at $\pi$, $b_x>0$, past incompleteness and $-4p$ replace these signs; the subunit arc at $5\pi/2$ permits timelike return.

**R15v7E3, R15v8E1.** For nondecreasing subunit shifts the left calibration follows from $dx/dt>b(s)-1\ge b(x^2)-1$, including small bumps; reflect decreasing examples. On the right, the positive null time root has derivative at most $1/2$ in squared transverse slope. Integration by parts gives gain weighted by $f_*^2/(2x^2)-f_*\partial_x f_*/x\ge0$ against $Q_*(x^2)$, with zero central boundary term. A fixed positive contribution beats the $O(1/N_*)$ ramp cost before shrinking displacement; no monotonicity needed. The chirp's relative loss is bounded by $\pi^2/2^{7/2}$ through one and $2/[s(1+s)^{5/2}]$ thereafter. Its slope at $1/\sqrt2$ is negative, and $|p|<15,|q|<125$ give $|Q_*''|<575$. At width 8, cost $3/20$, gain $7/40$, Taylor allowance $.0096$ and delay $32\times10^{-10}$ leave $1.22\times10^{-8}$. Direct radial substitution has positive derivative at most one off zero, excess Jacobian at least $\epsilon_*^2/(2r_*^2)$ on $1\le r_*\le8$, central loss at most $\epsilon_*^3/3$ per side. Thus the stronger margin is $10^{-6}/40-2\cdot10^{-9}/3-32\cdot10^{-10}=2.11333\ldots\times10^{-8}$. The cutoff beyond 257 preserves the whole detour. No optimality or chirp left-line conclusion.

**R15v4P5, R15v5P1.** On the complete calibrated left line of a nonconstant §1 wall the integral and mean are $-8EA_*(X_*)/\ell$ and $-4E^2A_*(X_*)/(\ell^2X_*)$, $X_*=Ea_\lambda/\ell$. Fixed-event affine stretch scales them inversely and inversely squared respectively. Divide by $\kappa$ only for total stress. Subtract the central inverse gap before parts. The monotone tail integral of $H_*(\sigma)\sigma^{-3/2}$ on $[S,4S]$ dominates $H_*(S)/\sqrt S$, controlling the boundary term; positivity gives necessity. The mean equivalence follows separately from $H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*} A_*(v)dv$ and the reverse integration by parts giving half the asymptotic slope from each term. No monotonicity for this equivalence. Power thresholds are $1/2$ for the integral (logarithmic at equality) and one for the mean (constant $-4E^2/\ell^2$ there). A compact bump adds bounded integral change. Log modulation has bounded derivative but subsequential ratios 1 and 3. Differentiating $\exp(X_*^4)/(2X_*)$ verifies the exponential asymptotic and divergent negative mean. Global frame bounds do not control the boost $EF_*$.

## 6. Primary comparisons, proof boundary and dispositions

I opened the following primary passages; numbers match v10. No priority inference.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): unit lapse, flat slices, laboratory shift, tanh example and constant-speed translation. His trajectory is more general.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, negative Euler weight, Dirac counts. Use displayed prescription only.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): box $b''_{\rm MV}-2b'_{\rm MV}/3$, separate gauge terms, restore $\hbar$.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(10), (12)–(15), Appendix (A1)–(A2); [HTML (6),(17)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): matching curvature contraction but minus **covariant** variation gives their $+12\alpha$.
5. **R15b addressed with access limit.** [Rodal, GRG 55, 134, published 18 Nov 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9), journal Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3),(9)–(12),(16),(18). His $G,r_1,I$ mean $-R,J-R^2/4,C^2$; no extra quarter. Retain laboratory $f_{ti}=-vf_{Xi}$. The final two negative Hessian groups in (A5) yield $-16(w^2+uw)q^2$ after the prefactor, affine. The tanh lacks exact plateaus. Zero box is close algebra; the arbitrary-box flux is additional. The [journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) also returned a subscription preview. **Journal body unchecked**; compare the full authoritative text before relying on identical numbering or content.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15) and plot discussion after (18): specific constant-speed invariants, not a general angular estimate.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach tensor equation, not the trace prescription.
8. **R15v4P9, S05d, S05.5/.7 addressed in Appendix A.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14): relabel travel axis; $vf'_{\rm lab}/\sqrt{s}=2p$. Covariant axial $G_{01}=2p$, mixed $-2p$. The interval mean-value slope gives equatorial $-sp^2$ at that squared radius, not axial density or necessarily the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6) and §7.4 (7.30)–(7.34) and following observer argument: special NEC precedent versus broader localization and return assumptions.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: type IV on his profile, not a plateau theorem.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) start with circular blocks before diagonal (3.50)–(3.53). Here eliminating a real eigenvalue forces $2p[(v^0)^2+(v^1)^2]=0$. At nonzero slope the pair $\pm2ip$ with real transverse block gives type IV.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and following sentence require neighborhood validity. My first wedge coefficient in Appendix A's order is $\varrho^2(1+b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling and approximate wall thickness and energy.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state; singular coordinates (21)–(22) versus freely falling divergence (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then dynamical white-horizon growth in reduced dimension.
16. **R15e, R15M1/P2 addressed for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): intermediate bilinears give numerator $K_{00}^{\rm KF}\epsilon_{\rm KF}(4\epsilon_{\rm KF}-2\sqrt2\cos 2\theta_{\rm KF})$, twice the last line. At $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$ both positive prefactors preserve signs. The same-phase numerators $a^2\mp a$ have opposite signs for $0<a<1$. Continuity gives neighborhoods and the scalar mode's period integral is $2\pi a^2/(1+a^2/2)$. No absolute stress normalization or curved state.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation and $(-\Box+m_{\rm KG}^2+\xi_*R)\phi=0$. Generalizing the potential changes the algebraic and field derivative terms, not improvement. No transfer of the Einstein-static state.
18. **R15v7P1 addressed in [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8 speed equation and equation below Fig. 2: conserved Eulerian energy times $1+\mathbf X\cdot\mathbf n$ gives left energy $E/(1-b)$. Timelike stationarity stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (1)–(7) and following text: regular comoving frame; laboratory static requires $|vf_{\rm lab}|<1$, not $|b|<1$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) §III (4)–(9): reflection-symmetric $2+1$, velocity $-b$, energy $-E$. Log time at finite affine simple crossing already present, not the general transverse or degenerate-contact test.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1, 3.2 pp. 2,6: bounded shift, positive lapse bounded above and away from zero, complete uniformly lower-controlled slices; sufficient future causal completeness additionally uses integrable lapse-gradient and extrinsic-curvature bounds. The latter fails here by stationarity, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) definition and Theorem 1 p. 1: at least $C^2$, time-oriented, globally hyperbolic **and** timelike complete. No use on a finite cut or first-contact branch.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) p. 2 interior shape, “Horizons” (14) and following normalization: quartic gives $R_{\rm wall}/v^{1/4}$, laboratory speed and particular incoming massive trajectories, not all central launches.

### Public reduction versus replay

**R1, S05a.6, S05.6, S10.4, S12b — inputs checked; independent replay open.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) were publicly retrievable without credentials and matched both checkouts. All seven input digests match the checksum list and [export map](../proofs/alcubierre-mode-trace/receipts.json). [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` share lines 1–73 and the exact theorem type. Two-sided `HasDerivAt` includes zero; only $p,q,j$ decay. `riemSq`, `ricSq`, `scalar`, `boxR` match (2)–(4) including odd-time signs, $8uA'$ and both subtractions. `residual` includes free affine functions; `density` geometrized, `restPossible` two real block equations, `mode` scalar only. Challenge 75–88 ends in `sorry` as specification. Main 260–277 assembles mode neighborhoods and integral positivity, one unit pair of plateaus, every changing interval's density and block consequence, separate scalar drop, then signed difference **after** coefficient choices. No Lean tensors, type classification, mode normalization, literal square, field equation, geometry or optimization.

[Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Toolchain `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa` resolves Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching the Lake request and export HEAD despite `inputRev` tag `v4.35.0`. Inherited resolved revision prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

[Report 3](radial-trace-obstruction.review3.md) records Dec 11 partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16 UTC. Export receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114, 23:42:25–23:43:40, accepted/0, `nanoda` and `lean-default`, both source bindings and matched build sidecar. Both public path histories begin together at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) Dec 12 09:11:40, same hashes; no separate prior public statement commitment. Attempts, historical checker environment and cache are internal-only, not authenticated or replayable from this export. Preserve the [manifest warning](../proofs.md). Require clean independent comparison on unchanged pins recording resolved package/checker revisions, warning analysis, output and exit. I inspected data only; no comparison or proof job.

**S05a, S05.1, R15v4C1/P3 — runnable derivation supplied, artifact still open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches [public v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/alcubierre/verify_p05_invariants.py). Static inspection only: lines 169–479 differentiate before meridian restriction, transform all four slots, contract and compare the box, axis and projection; 480–517 mix exact wedge with floating benchmark and phase samples, not integration; 520–628 check algebra and a jet, not endpoints; 631–736 include exact polynomial integrals but floating chirp probes, not asymptotics or minimax. Lines 739–760 need both sources. Disabled assertions leave success output. Section 6 warns correctly but the executable still needs a guard before any success message, accurate mixed-exactness, microscopic, phase and asymptotic labels, rebinding and independent check.

**R15M2, R15v4C5/P8, S10e/.8, S08e analogue — minor R15v10M1.** The prior derivative-cap collision is fixed, phases and polar angle distinguished, references numbered. However, §4.3 line 328 uses $\eta$ for the first-hit threshold while the key and §5.2 line 489 use it for the rational shift fraction. Rename only the threshold $\eta_{\rm hit}$ and add it to the key. This does not change any estimate. **R15v5E1/C1, R15v7E2:** squared caps parenthesized, old nested cases gone, 65 display pairs with blank outer boundaries and no internal dollar signs. **R15v6E1:** final typeset rendering unchecked.

**R7/S10a/.2:** decline FRW merger, different reduction. **R9/S10c/.3/.10:** retain distinct conditional physics note, not propulsion or a reproducible pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** early anomaly cosmology, Jordan-frame and order-reduction comparisons are not premises; unchecked here, no sibling clearance. **S12a/S10.5:** this supplies correctness only; require the same-digest physical-relevance assessment with its own executed calculation. **R8/S12c:** recover and authenticate the original six-draft assessment, not merely its register. A **human QFT-on-curved-spacetime specialist is mandatory before submission** for admissible states, subtraction, split, scales, omitted terms and primary comparisons. No agent sign-off substitutes.

## 7. Independent runnable calculation

I executed the following original standalone calculation in isolated JavaScript eval, Bun 1.5.0. Reproduce with `bun -` and the whole block on standard input. No imports, files or evidence code; not Lean. Assume the unit rational wall, meridian with nonnegative coordinates, $e=-c/3$, $n=\gamma=0$ for the fits. The last transition calculations instead use the two $L=-2$ walls and $h=\gamma=0$.

* `tensor` uses Koszul on bracket coefficients, differentiates the connection and contracts all slots. Only gradient products and Hessians are needed; `nn` gives direction products. The two antisymmetrized halves each include half the bracket correction. Small dyadic polynomial operations at the three angular nodes precede integer conversion. For $R_0=f(\eta)+z_*g(\eta)$ use $\partial_\sigma=(1-\eta)^2\partial_\eta$ at fixed angle. The angular Laplacian contributes $(2-6z_*)g/\sigma$. With $M=b^2(\partial_\sigma R_0+(1-z_*)g/\sigma)$ subtract $2M+4z_*[\sigma\partial_\sigma M+(1-z_*)\partial_{z_*}M]$. This avoids using (4) as numerical input.
* The first nine rows are ascending powers of $\eta$, for $R_0,3Q,B_0$ in order, three angular Bernstein controls each. The middle control is twice the midpoint minus half the endpoint sum. `band` changes variables to a hundredths interval and converts power coefficients to degree-$n$ Bernstein coefficients using $\binom{k}{j}/\binom{n}{j}$; 2520 clears all such denominators through degree eight. `fit` uses $10^{12}a_W=0,1$ and a common integer scale. `contact` returns a trial value and an outward error bound. The relaxed lines print anomaly endpoint then lower and upper half-range bounds in trillionths. The meridian fraction is signed. Axial entries share the printed denominator. Sphere rows apply the second difference, endpoint gap and box-annihilating weights. Final two lines are floating Planck values and compact samples, not interval bounds.

```js
const V=[0,1,2,3],sg=[-1,1,1,1],t=[0,1],w=[1,-1];
function check(ok){if(!ok)throw Error('comparison failed')}
const plus=(...a)=>Array.from({length:Math.max(...a.map(p=>p.length))},(_,i)=>a.reduce((s,p)=>s+(p[i]||0),0));
const sc=(n,p)=>p.map(x=>x*n),sub=(p,q)=>plus(p,sc(-1,q));
const mul=(...a)=>a.reduce((p,q)=>plus(...q.map((n,i)=>Array(i).fill(0).concat(sc(n,p)))),[1]);
const sum=f=>plus(...V.map(f)),der=p=>p.slice(1).map((u,i)=>u*(i+1));
const sd=p=>mul(w,w,der(p)),rs=p=>mul(t,w,der(p)),overS=p=>{check(!p[0]);return mul(w,p.slice(1))};
function tensor(z){
 const nn=(i,j)=>!i||!j||i===3||j===3?0:i===j?(i===1?z:1-z):z===.5?.5:0;
 const H=(i,j)=>mul(w,w,[i===j?2:0,-8*nn(i,j)]),G=(i,j)=>sc(4*nn(i,j),mul(t,w,w,w));
 // C(i,j,k,l) is the coefficient of b_l in [e_i,e_j]^k; L is nabla_i e_j.
 const C=(i,j,k,l)=>k===1&&l?+(j===0&&i===l)-+(i===0&&j===l):0;
 const L=(i,j,k,l)=>(C(i,j,k,l)-sg[k]*sg[i]*C(j,k,i,l)+sg[k]*sg[j]*C(k,i,j,l))/2;
 function half(a,b,i,j){return sum(l=>l?plus(
   sc(L(j,b,a,l),mul(i?[1]:t,H(i||1,l))),
   sum(m=>m?sc(V.reduce((s,k)=>s+L(j,b,k,l)*L(i,k,a,m)-C(i,j,k,l)*L(k,b,a,m)/2,0),G(l,m)):[0])
 ):[0])}
 const R=(a,b,i,j)=>sub(half(a,b,i,j),half(a,b,j,i)); // first slot raised
 const ric=(b,j)=>sum(a=>R(a,b,a,j)),sq=(p,n)=>sc(n,mul(p,p));
 const S=sum(i=>sc(sg[i],ric(i,i)));
 const I=sum(a=>sum(b=>sum(i=>sum(j=>sq(R(a,b,i,j),sg[a]*sg[b]*sg[i]*sg[j])))));
 const J=sum(i=>sum(j=>sq(ric(i,j),sg[i]*sg[j])));
 return [S,sc(2,sub(I,J))];
}
const zz=[0,.5,1],rows=zz.map(tensor),g=sub(rows[2][0],rows[0][0]);
const M=rows.map(([s],i)=>mul(t,t,plus(sd(s),sc(1-zz[i],overS(g)))));
for(const [i,z] of zz.entries()){
 const d=sd(rows[i][0]);
 rows[i].push(plus(sc(6,d),sc(4,rs(d)),sc(2-6*z,overS(g)),sc(-2,M[i]),sc(-4*z,rs(M[i])),sc(-4*z*(1-z),sub(M[2],M[0]))));
}
const basis=V.slice(0,3).map(i=>{const [a,m,b]=rows.map(r=>r[i]);return [a,sub(sc(2,m),sc(.5,plus(a,b))),b].map(p=>{check(p.slice(9).every(x=>x===0));return Array.from({length:9},(_,i)=>BigInt(p[i]||0))})});
for(const v of basis)for(const p of v)console.log(p.join(' '));
const S=10n**12n,L=563517n**2n,F=3n*S*L;
const fit=(i,a,h,sign=1n)=>basis[0][i].map((x,j)=>sign*(x*F+a*L*basis[1][i][j]+3n*h*basis[2][i][j]));
const dd=p=>p.slice(1).map((x,i)=>x*BigInt(i+1));
const choose=(n,k)=>k===0?1n:k<0||k>n?0n:choose(n-1,k-1)*BigInt(n)/BigInt(k);
function band(p,l,r){
 const n=p.length-1,u=BigInt(l),v=BigInt(r-l),d=100n**BigInt(n)*2520n;
 const c=p.map((_,j)=>p.slice(j).reduce((s,b,i)=>s+b*choose(i+j,j)*u**BigInt(i)*v**BigInt(j)*100n**BigInt(n-i-j),0n));
 const a=c.map((_,k)=>c.slice(0,k+1).reduce((s,b,j)=>s+b*choose(k,j)*(2520n/choose(n,j)),0n));
 return [a.reduce((x,y)=>x<y?x:y),a.reduce((x,y)=>x>y?x:y),d];
}
const val=(p,x,d)=>p.reduceRight((s,b,i)=>s*x+b*d**BigInt(p.length-1-i),0n);
const at=(p,x)=>val(p,BigInt(x),100n);
const below=(p,l,r,cap)=>{const [,hi,d]=band(p,l,r);check(hi*1000000n<cap*F*d)};
const inside=(p,l,r,a,b)=>{const [lo,hi,d]=band(p,l,r);check(lo*1000n>a*d&&hi*1000n<b*d)};
const T=F*S**8n;
function contact(c,a,h){
 const [i,sign,l,r,x,low,high]=c,p=fit(i,a,h,sign),q=dd(p);
 check(at(q,l)>0n&&at(q,r)<0n);below(dd(q),l,r,-4000000n);inside(basis[2][i],l,r,low,high);
 const v=val(p,x,S),u=val(q,x,S)*S;
 return [v,u*u/(8n*T)+1n]; // outward rounded in units of 1/T
}
const [pos,neg]=[1n,-1n];
for(const p of basis[1]){const [lo,hi,d]=band(p,0,100);check(lo>=-16n*d&&hi<=16n*d)}
const unlim=[[0,pos,26,32,288789000000n,-5350n,-4430n],[2,neg,68,74,709334000000n,1060n,1910n]];
for(const a of [0n,1n])for(const b of [14916197016n,14916197018n]){
 const h=b*L;
 for(let i=0;i<3;i++){
  below(dd(fit(i,a,h)),0,5,0n);
  for(let j=0;j<100;j++)for(const [id,sign,l,r] of unlim){
   if((sign===pos&&j<5)||(id===i&&l<=j&&j<r))continue;
   below(fit(i,a,h,sign),j,j+1,sign===pos?715000n:273000n);
  }
 }
 const [[v,e],[w,f]]=unlim.map(c=>contact(c,a,h)),z=fit(0,a,h)[0]*S**8n;
 check(z*1000n>715n*T&&w*1000n>273n*T);
 check((b===14916197016n?v-z:z-v-e)*10n**13n>(b===14916197016n?401n:616n)*T);
 check((z+w)*S>995262329600n*T&&(z+w+f)*S<995262331000n*T);
 const trial=unlim.map(([i,sign,,,x])=>val(fit(i,a,S*L/100n,sign),x,S));
 check((trial[0]+trial[1])*S>1027531220000n*T);
}
console.log('free: tie bracket and half-range, 4 corners');
for(const [h,cases,lower,upper] of [
 [S*L/100n,[[0,pos,27,32,298536807816n,-5343n,-4725n,739684n],[2,neg,68,73,704820558989n,1187n,1901n,281879n]],514022769315n,514022769317n],
 [S*2500n**2n,[[2,pos,16,20,179816350000n,-20253n,-19272n,921221n],[2,neg,68,71,695213600000n,1452n,1901n,300915n]],615835809310n,615835809314n]
])for(const a of [0n,1n]){
 let sum=0n,err=0n;
 for(const c of cases){
  const [id,sign,l,r,,,,cap]=c;
  for(let i=0;i<3;i++)for(let j=0;j<100;j++)if(i!==id||j<l||j>=r)below(fit(i,a,h,sign),j,j+1,cap);
  const [v,e]=contact(c,a,h);check(v*1000000n>cap*T);sum+=v;err+=e;
 }
 check(sum*S>2n*lower*T&&(sum+err)*S<2n*upper*T);
 console.log('relaxed',String(a),String(sum*S/(2n*T)),String((sum+err)*S/(2n*T)+1n));
}
const diff=(x,y,k)=>basis.map(group=>val(group[2],x,k)-val(group[2],y,k));
const pAt=(u,v)=>{const x=u*u,y=v*v;return [4n*u*v**5n*(-3n*y**3n-2n*x*y*y+3n*x*x*y+3n*x**3n),(x+y)**6n]};
let [num,den]=pAt(1n,3n);check(num*250000n===-563517n*den);
[num,den]=pAt(63n,200n);check(num*10000n< -22613n*den);
const hn=den*den,hd=10000n*num*num;check(hn*S<19556048n*hd);
const [r,q,b]=diff(36n,139n,200n),m=200n**8n;
console.log('meridian numerator denominator',String(num),String(den));console.log('axis: denominator R 3Q B',[m,r,q,b].join(' '));
check(r*S===1232098875000n*m&&q*q*1000000n<(6324n*m)**2n&&b*b*1000000n<(21761n*m)**2n);
check((r*S-2108n*m/1000n-21761n*m*S/50000000n)>1231660000000n*m);
const [R,Q,B]=diff(17981635n,69521360n,10n**8n);
for(const a of [0n,1n]){
 const H=(3n*R*S+a*Q)*hd+3n*S*B*hn;
 check(B*100n< -2176n*10n**64n);check(H>6n*615837178130n*hd*10n**64n);
 console.log('tight half gap x 10^12, floor',String(H/(6n*hd*10n**64n)));
}
for(const a of [[1,-2,1],[1,0,-1],[-89,196,-107]]){
 const f=rows[0].map((_,j)=>rows.reduce((v,p,i)=>v+a[i]*p[j].reduceRight((s,u)=>s/2+u,0),0));
 console.log('sphere R 3Q B',f.join(' '));
}
const c=1/(240*Math.PI),d=1e12;
console.log([c/(24*d*d),Math.abs(5/8-c/(4*d))/(2*d),Math.abs(45/8-19*c/(3*d))/(392*d)].map(x=>x.toExponential(9)).join(' '));
const dy=(u,v)=>-3n*v**8n+27n*u**2n*v**6n+33n*u**4n*v**4n-15n*u**8n;
check(dy(3148802566n,10n**10n)<0n&&dy(3148802568n,10n**10n)>0n);
const mprod=(p,q)=>p.reduce((s,x,i)=>{q.forEach((v,j)=>s[i+j]+=x*v);return s},Array(p.length+q.length-1).fill(0n));
const yp=[0n,0n,0n,0n,630n,-2520n,3780n,-2520n,630n],y=[0n,...yp.map((x,i)=>x/BigInt(i+1))];
const Y=mprod(y,dd(yp)),P=mprod(yp,yp),A=Y.map((x,i)=>8n*x+6n*P[i]);
const fact=n=>n?n*fact(n-1n):1n,denom=fact(33n);
const integrate=p=>mprod(p,p).reduce((s,x,i)=>s+x*(denom/BigInt(i+1)),0n);
const it=integrate(Y),ia=integrate(A);
check(it*73465381n===1030323504n*denom&&ia*73465381n===68274476256n*denom);
check((400n*it-4n*ia)*108037325n===75n*2726107776n*denom);
const y0=1/(1+Math.exp(8/3)),f=16+16/9,f2=-128+128/27;
const smooth=y0*(1-y0)*(f2+(1-2*y0)*f*f);
const atQuarter=p=>Number(val(p,1n,4n))/4**(p.length-1);
console.log('compact samples',[y0*smooth,atQuarter(y)*atQuarter(dd(yp))].map(x=>(16*(8/3)*(5/4)**2*x*x).toFixed(8)).join(' '));
```

Observed output:

```text
0 6 -14 10 -2 0 0 0 0
0 9 -31 35 -13 0 0 0 0
0 12 -48 60 -24 0 0 0 0
-16 128 -496 928 -688 -192 624 -352 64
-16 96 -224 -80 1488 -3136 3072 -1488 288
-16 64 48 -1088 3728 -6336 5904 -2880 576
48 -480 1592 -2448 1856 -608 24 16 0
48 -760 3496 -6856 5600 -120 -2504 1208 -112
48 -1040 5400 -10944 6368 9840 -18792 11808 -2688
free: tie bracket and half-range, 4 corners
relaxed 0 514022769316 514022769317
relaxed 1 514022769315 514022769316
relaxed 0 615835809312 615835809313
relaxed 1 615835809311 615835809312
meridian numerator denominator -16339508573340798720000000000 7225693416412320612631639681
axis: denominator R 3Q B 2560000000000000000 3154173120000000000 -16186936579628097600 -55706531543341840000
tight half gap x 10^12, floor 615837178143
tight half gap x 10^12, floor 615837178142
sphere R 3Q B 0 0.125 -0.5625
sphere R 3Q B 0.625 -0.75 -6.125
sphere R 3Q B 5.625 -19 0
5.526213302e-29 3.125000000e-13 1.434948980e-14
compact samples 23.90527782 11.00930975
```
