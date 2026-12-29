# R15 / P05 · v6 · physical relevance
<!-- review: physics 4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96 -->

## Abstract

**Agent review, not peer review. Support the conditional physics corollary; HOLD external submission.** I independently hashed [v6](radial-trace-obstruction.md): SHA-256 **4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96**. For the stationary comoving four-dimensional constant-speed, unit-lapse, flat-slice radial shift along one axis, with the stated center and tail jets, the exact prescribed trace with nonzero constant Weyl coefficient and only affine additional angular trace fails somewhere. With one real conformal scalar, the rational wall at $10^6\ell_P$ passes all three global frame tests ($2.6\times10^{-11},0.001084,5.913\times10^{-8}$ upper limits). The projected mismatch at $s=\ell^2$ is $5.5262\times10^{-29}\ell_P^{-2}$ for chosen net $h=0$, versus $-4.4210\times10^{-28}\ell_P^{-2}$ at $h=2c/3$. The latter is **positive** at $2\ell^2$. This is not a comparison with computed truncation errors, a stress realization, or a general warp-drive exclusion. The rational geometric ANEC integral diverges negatively despite a finite mean. No new physics revision requested; the artifact, replay, provenance and human-review holds below remain.

## 1. Conventions and revision evidence

| Symbol | Meaning here |
|---|---|
| $s,u,z_*,\sigma,\ell$ | Squared radius, squared axial coordinate, $u/s$, $s/\ell^2$, profile length |
| $b,L,p,q,j,k$ | Shift, limiting shift and successive derivatives in $s$ |
| $T,P,A,\mathcal F$ | $bq,p^2,8T+6P,b^2 A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci squares, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Prescribed residual; with literal square added; sum at $z_*=0,1$ minus twice value at $1/2$ |
| $c,e,h,\gamma$ | Coefficients of $C^2,E_4,B,R^2$, in area units |
| $r_\gamma,\tau,K$ | $\gamma/c,h/c,2\delta_s D_\gamma/(cs^2)$ for $s>0$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N,\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, four-component Dirac and Maxwell counts; finite matter-action square coefficient |
| $d,\mathcal R_i$ | Largest Planck or absolute coefficient square-root length; global frame component supremum of $\nabla^i\mathrm{Riem}$ |
| $l,E,\lambda,a_\lambda$ | Affine null tangent, its positive Killing energy, affine parameter, symmetric affine half-length |
| $F_*,A_*,X,\beta$ | Log-only inverse shift gap, its integrated squared-radius derivative along the half-axis, axial cutoff, power exponent |

I checked the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed each anonymous raw response (HTTP 200). December 2026 UTC, commit prefixes and SHA-256:

~~~text
12 05:42:53  09bb91e9  8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70
12 19:14:16  fdf8f323  a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9
12 21:11:06  916d338a  176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e
28 09:23:30  a7c6805a  8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60
29 00:18:35  b9f894f9  25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95
~~~

[Public v5](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b9f894f97f498e77a79000a5f2fc3dac81610b85/research/papers/radial-trace-obstruction.md) matches the [closeout](../../logs/20261229T000002Z.md#radial-review); v6 is local in this review. Reports [1](radial-trace-obstruction.review.md), [2](radial-trace-obstruction.review2.md), [3](radial-trace-obstruction.review3.md) concern v1, [4](radial-trace-obstruction.review4.md) and [5](radial-trace-obstruction.review5.md) v4; no retrospective judgment on v2–3. I hashed all seven earlier reports; the v5 holds [6](radial-trace-obstruction.review6.md) and [7](radial-trace-obstruction.review7.md) match the closeout at 7906796078cd59d4362ac6eab9365db955cd6550c3b6196a46a783bab8c51b59 and 0555120addd19f5cadd86785542a3ba1cc4528e2d7526f119a9c5a3af0296fa7. Evidence keys: [002](../../logs/002-six-draft-review.md) 4003a69e, [003](../../logs/003-review-requests.md) f7b883ed, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) numbered crosswalk, closeout 372a3b80. I use 003 letters; 035's a–d correspond to S05a–d. The underlying six-draft external report is not independently authenticated.

**R15v5P1 resolved** in §5.3, including energy scaling and bump tails (§4 below). **R15v5C1 resolved in source:** §5.2's cases now have separate double-dollar display lines inside the list. **R15v5E1 resolved:** both spatial-cap squares parenthesized. I checked source syntax, not a rendered target. **R15M2, R15v4C5, R15v4P8, S10e/.8, S08e analogue:** the single key now separates the spatial bounds from the residual, the angular and phase variables and the two gravitational symbols; numbering consistent.

## 2. Trace, physical prescription and numerical regime

**R15a, S05b.2/.2.** With $(-+++)$ I obtain $R=4bp+2sP+uA$. At fixed $s$, the $u^2$ coefficients of $I,J$ are $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$. Combining with $A^2$ gives $16T^2/3$ for Weyl and zero for Euler. Stationarity and unit determinant magnitude give $B=\Delta R-\partial_x(b^2\partial_xR)$; the only quadratic piece is $-4u^2\mathcal F'$. Hence

$$
2\delta_sD=[z_*^2]D=s^2(16cT^2/3-4h\mathcal F').
$$

If $A\ge0$ everywhere inside, $(bp)'=A/8+P/4\ge P/4$ with both endpoint values zero forces a constant shift, impossible. So $T\ne0$ somewhere. If $c\delta_sD\le0$ everywhere then $(ch\mathcal F)'\ge4c^2T^2/3$ with the same endpoint contradiction. This does not integrate discontinuous $k$. The witness follows the coefficients: at unit rational radius $A=-5/8$, $\mathcal F'=9/32$, $\delta_1D=(2c-27h)/48$, negative at $h=1$ for both signs $c=\pm1$, zero at $h=2c/27$. Even $C^2=-11/12$ on that equator. No pointwise reversal, universal sphere, or positivity of the contraction.

**R2, R15P1, R15v4P4, S05b/.3/.8, S10b/.6 — supported conditionally.** Negating the Einstein trace gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the smooth background and admissible state satisfying [2–4]'s stipulated gravitational law (no external gauge term), light speed one,

$$
\frac{(c,e,h_{\rm matter})}{\ell_P^2}=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right).
$$

Here $d_B$ is the matter box coefficient in units $\hbar/(4\pi)^2$; in [3] $h_{\rm matter}=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored. Least nonempty ordinary content: one massless real scalar with curvature coupling $1/6$, $c=\ell_P^2/(240\pi)$, $e=-c/3$. No positive mathematical floor on nonzero net $|c|$ or speed; $G_N>0$ fixed, no varying coupling to minimize. $D$ has units of inverse area, not stress.

For minus twice the **inverse** metric variation, a matter addition $+\alpha\int\sqrt{-g}R^2$ gives conformal variation $-12\alpha\int\sqrt{-g}R\Box\psi$; compact support transfers both derivatives. Thus $\Delta h=-12\kappa\alpha$, not a trace square; [4] instead negates the **covariant** metric variation. From [2]'s displayed $2c/3$, subtracting $12\kappa\hbar/[2160(4\pi)^2]=\ell_P^2/(360\pi)$ gives zero for one scalar if no other box contribution survives. Changing the net law is not a compensated change of split. For $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m(s)+n(s)u$ the projection indeed excludes the full exact equation. It cannot test an independently adjustable quadratic trace, certify an approximate solution, or justify reduction of order.

**R3 analogue, S10.1/.7, P05b.1–4.** For $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$ the tests are $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$. Dilation gives powers $\ell^{-2-i}$. One Hessian and up to four gradient products suffice for frame curvature; differentiating costs the stated 9 then 10 and 9 product coefficients. Covariant derivatives cost 16 then 20 connection terms, including an ordinary derivative on the frame multiplier in the second bound. These are global frame controls, neither boost-uniform nor local ratios across flat joins.

* Rational: spatial caps $1,2,10,72,696$ (fourth $384+288+24$), curvature floor $\ell^2\mathcal R_0\ge1$ from the central transverse Hessian. The bounds $26,1084,59124$ give the abstract regime at $d=\ell_P$. At $\sigma=1$, $b=1/2$, $\ell^2p=1/4$, $\ell^4\delta_sD/c=1/24$ or $-1/3$. At $\sigma=2$, $\ell^4\delta_sD/c=512/19683+2560\tau/6561=5632/19683$ for $\tau=2/3$, namely $3.79499\times10^{-28}\ell_P^{-2}$. At zero box the **absolute difference** is maximized at 1 by $(1+\sigma)^2\ge4\sigma$ applied to $32\sigma^4/[3(1+\sigma)^8]$. Not a maximum of $|D|$. At least one sample there has magnitude $\ge1.3815\times10^{-29}\ell_P^{-2}$, whereas $R_{\rm eq}=6.25\times10^{-13}\ell_P^{-2}$. Project algebraically before rounding. Small relative to the Einstein scale is not small compared to an independently bounded remainder; none is given.
* Smooth and polynomial compact transitions, $L=-2$: at $\sigma=3/2$, $\ell^2p=-4,-315/64$, $q=0$. Axial $\ell^2|R_{0101}|=2|\ell^2p|+6(\ell^2p)^2\ge104$; smooth $\ell^2 R=208$ there and $\ell^2G_{00}=-24$ at the equator. Both differences vanish for $h=\gamma=0$. At $5/4$ I instead obtain $23.90528,11.00931$ in $c/\ell^4$ units, **samples**. The switch circle has $\Re(1/\zeta)\ge2/(3\xi)$; the quotient bound uses $\exp(2)(1+2\sum_{a=0}^{i-1}32^a)\le32^i$, and the fourth chain sum is $172<256$. Thus with $M=8192$, caps $6M^2,118M^3,3010M^4$ give joint tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Only the first is smooth; the polynomial is a $C^4$ control. Fixed nonzero subunit rescalings still work by dilation using a profile-dependent floor, not 104.
* Each fixed small quartic bump has bounded first four spatial derivatives and retains rational tails; dilation works. The two oscillatory controls fail even the first derivative test at every fixed dilation: the unit axial spatial derivatives of $R$ have leading terms $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$, unbounded along subsequences. Bare wall hypotheses do not assure slow curvature.

**S05c/.4, S05c.1, R15v4C2.** A literal $\gamma R^2$ adds $r_\gamma A^2$ to $K$. Same sign preserves the witness. Subtracting 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$: negative somewhere for $K$ if $r_\gamma\le-1/12$, positive somewhere for $r_\gamma\ge-4/75$. At $\tau=0$ the interior positive maximum of $|b|^{3/4}|p|$ forces $A=0$, $K=3P^2$. In the gap the weighted mixed term cancels by $3J_\mu=96r_\gamma-4\tau\mu(6+8\nu)$; the flux vanishes at the last zero and infinity. For negative $\tau$ take $\mu=1/8$; for positive $\tau$ eliminate $C_\mu$. At simultaneous degeneracy a weak sign pins the flux, and the inverse matrix exponential in §4.2 has an invertible tail limit, forcing $P=0$ without dividing by the slope. Noncancellation is credible, not universal positivity: the fourth-jet change at $3/8$ lowers the base by $768(3/11)^3$; negativity on the tail is separate from the compact minimum away from the unique zero. The center uses the jet expression, not division by zero. This is not a general nonconformal source law.

**S05c.2, R15P1.1.** Weight norm four and quadratic alternation give exact affine minimax $|c|s^2|K|/8$. Flat joins, squared-radius width $W=s_2-s_1$ and $\int_0^1(s_1+W\xi)^{-2}d\xi=1/(s_1s_2)$ give (7) without integrating free offsets. Endpoint bounds $16/3,64/75$ give slope 84; at zero ratio the $-2$ correction floor is $64|c|/(3\ell^4)$. The terminal first hit must exist or displacement is at most $\eta/2$; the bound $3\eta$ there leaves $2|\tau|\eta$ after the quadratic allowance. At zero box use the derivative of $|Y|^{7/4}$ up to peak absolute shift instead. **R15v4C3/P6:** supremum, not necessarily attained under discontinuous offsets. **R15v4C4/P7:** log-only RMS attainment cannot extend to arbitrary zero-fourth-moment terms (an odd cosine leaves norm squared $1/3$); no such claim needed here.

## 3. Stress and sources

**R5, S10d.** On every full nontrivial profile an unequal-value interval gives $p\ne0$ somewhere. There the axial $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$ violates NEC in one direction, unchanged by $\Lambda$. Timelike limits of WEC and SEC imply NEC, and DEC implies WEC. Failure means somewhere. The other rows are separate when defined, not simultaneous solutions.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ on each full example | fails | fails | fails | fails |
| $T^Q$ given only the stipulated trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independently assumed affine-trace $T^{\rm add}$ | unknown | unknown | unknown | unknown |

$G-\kappa T^Q$ is a geometrized **residual tensor**, not realized matter. Residual NEC requires $\kappa T^Q(l,l)\le G(l,l)<0$ on a violating direction, not a tensor norm comparison. If a conserved quantum tensor were supplied, Bianchi would conserve the residual without providing a matter model. No quantum state on a rough background follows.

As a concrete failed repair, $g^{ab}\partial_a\phi\partial_b\phi=4(s-b^2u)(\phi')^2$ for a stationary radial scalar. Its canonical trace is minus this quantity minus $4V$, affine even off shell. Even adding a term proportional to $3\Box(\phi^2)-R\phi^2$ preserves affinity since $\Box W_*=4sW_*''+(6-2b^2)W_*'-4u(b^2W_*')'$ for any radial $W_*$. This is not a classification: a nonlinear function of the kinetic scalar can already generate $u^2$; that freedom alone solves no tensor equations.

## 4. Cuts, causal tests and averaged contraction

**R4/R6 analogues, R15v4P5, S10d/.7.** On the full chart $g^{tt}=-1$ and coordinate speed is bounded by $1+\sup|b|$. Finite time endpoints have spatial limits and allow continuation, hence Cauchy slices. A finite time cut extends; a flat plateau at zero additions has $D=0$ locally ($G=0$ satisfies the four non-strict tests), but extending to the full wall forces failure in the transition. One angular sample can be fitted by the offset. Neither a hemisphere nor a proper-map assertion is at issue.

* For the rational, fixed small bump, chirp and subunit compact profiles, $(1-b^2)^{-1}=O(1+\sigma)$ with $|b|<1$ (chirp decrease bounded by $\pi^2/32$ up to $1/2$ and $2/(3/2)^{7/2}$ thereafter). For any affine geodesic the squared spatial speed is at most $E_{\rm geo}^2/(1-b^2)+|\varepsilon_{\rm geo}|$ by the norm and Killing integrals. Thus finite affine intervals bound radius, then all velocities including time, giving all-geodesic completeness by continuation. A short geodesic in a normal neighborhood exiting a proper open image would contradict completeness. This excludes a proper connected same-dimensional isometric extension at the stated regularity, not just a larger coordinate patch.
* For increasing $b<1$, $dx/dt>b(s)-1\ge b(x^2)-1$ makes $t+\int_0^x(1-b(\zeta^2))^{-1}d\zeta$ strictly increasing on timelike paths and constant along the left-going axial null line. Rotation fixes a totally geodesic axis. The rational wall and sufficiently small bump meet the test; reflect decreasing subunit compact examples. Chirp left-line achronality is not established. A separate check against assuming the opposite direction: on an increasing nonconstant subunit profile, take a right-going path $y=\epsilon f(x)$ with compactly supported smooth $f$, $z=0$. Solving the null quadratic for $dt/dx$ changes travel time to second order by

  $$
  \epsilon^2\int\left(\tfrac12(f')^2-\frac{p(x^2) f^2}{(1+b(x^2))^2}\right)dx+O(\epsilon^4).
  $$

  Here $f'$ differentiates in $x$. Take $f=1$ on a fixed positive-slope interval, taper to zero over increasingly long ramps. The first integral cost tends to zero and the gain stays positive. Fix the ramps before taking small $\epsilon$; the expansion is uniform on that compact interval. Increasing $dt/dx$ slightly makes the path timelike while still faster; waiting is timelike. So the opposite line need not be achronal.
* **R15v5P1 / P05b.8.** A left-going null tangent has $\dot x=-E$, $\dot t=E/(1-b)$, $l=E(e_0-e_1)/(1-b)$. These satisfy the null and Killing equations on the axis. With origin at the center, $x=-E\lambda$. The rational contraction is $-4E^2p/(1-b)^2=-4E^2/\ell^2$. Thus the integral on $[-a_\lambda,a_\lambda]$ is $-8a_\lambda E^2/\ell^2$ and the mean is exactly $-4E^2/\ell^2$. The bump changes only a bounded compact contribution to the integral and not the limiting mean. Under $\lambda\mapsto t_*\lambda$ for constant $t_*>0$ the energy and fixed-segment integral scale by $1/t_*$, the mean by $1/t_*^2$. Divide by $\kappa$ for total stress. Neither the divergent integral nor the finite mean is a separate-source conclusion.
* At the positive axial $b=-1$ orbit on both $-2$ transitions the Killing nonaffinity is $b_x=2xp<0$. Affine length element proportional to $e^{b_xt}dt$ is future integrable, while affine Ricci scales as $4p e^{-2b_xt}$. Timelike crossings at that plane require decreasing $x$, so no timelike return. At $\sigma=\pi$ the sine wall instead has $b=1$, $b_x>0$, past finite end and divergent affine Ricci from $-4p$. There is a timelike detour by increasing $x$ with speed $b+1/2$, crossing slowly to the far pole on $\sigma=5\pi/2$ where $b=1-2/(5\pi)$, then increasing $x$ again. These singular affine contractions obstruct regular $C^2$ continuation of those **geodesics**. They do not settle global inextendibility of the incomplete spacetimes. Global hyperbolicity is not affine completeness.

### Separate log-only result, not a v6 acceptance condition

In unit lengths let $0\le b<1$ be smooth nondecreasing, $F_*=(1-b)^{-1}$, $A_*(X)=\int_0^X F_*'(x^2)dx$ (prime in squared radius). The left-going geometric integral out to $|x|\le X$ is $-8EA_*(X)$; its mean is $-4E^2 A_*(X)/X$. Write $Q(X)=F_*(X^2)-F_*(0)=O(X^2)$ near zero. Integration by parts in both directions yields

$$
Q(X)=2XA_*(X)-2\int_0^X A_*(t)dt,\qquad
A_*(X)=\frac{Q(X)}{2X}+\frac12\int_0^X\frac{Q(t)}{t^2}dt.
$$

Thus $A_*(X)/X\to a$ iff $F_*(s)/s\to a$ finite: divide the first identity by $X^2$ and take the weighted mean of $A_*(t)/t$, or divide the second by $X$ and take the ordinary mean of $Q(t)/t^2$. Nonnegativity gives the necessity of the tail test $\int_1^\infty(F_*(s)-1)s^{-3/2}ds<\infty$ for finite $A_*(\infty)$. Conversely $Q(X)/X\le\int_X^\infty Q(t)t^{-2}dt\to0$ by monotonicity and tail integrability. **Origin caveat:** the integral from zero with subtraction 1 needs $b(0)=0$ as in the draft; otherwise subtract $F_*(0)$ or test only the tail. With central zero the full integral equals $4A_*(\infty)$ when finite.

For $F_*=(1+s)^\beta$, $\beta>0$, the integrand is $\beta(1+x^2)^{\beta-1}$. The integral converges below $1/2$, grows as $\operatorname{arsinh}(X)/2$ at $1/2$, and is asymptotic to $\beta X^{2\beta-1}/(2\beta-1)$ above. The mean factor $A_*/X$ tends to zero below 1, equals 1 at 1, diverges above 1. The axial line remains complete for every such exponent since $\dot x=-E$ and every finite $x$ is regular; no all-geodesic conclusion for $\beta>1$ follows from this calculation.

## 5. Primary texts and prior objections

Numbers 1–16 follow v6. I opened the equations and relevant surrounding text, using HTML to resolve PDF extraction where necessary. The search was limited, not proof of priority.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (2)–(8): laboratory trajectory and tanh profile; $x=X_{\rm lab}-vt$ gives $b=v(f-1)$ only after the constant-speed specialization used here.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21), (21)–(25), (30)–(31) and the Dirac count immediately following: $+2\Box R/3$ inside the Weyl bracket, separate external field invariant.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051), (3.4)–(3.6b), [HTML](https://arxiv.org/html/gr-qc/0604051v1): Euler minus two-thirds box and independent local term, same species weights; not a reconstruction of the full stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187), (6), (9)–(10), (12)–(15), [HTML](https://arxiv.org/html/hep-th/0307187v1) (6), (15)–(18): minus variation with respect to $g_{\mu\nu}$ and $+12\alpha\Box R$, consistent after the variation distinction in §2.
5. **R15b — published-text gap closed for this comparison.** [Rodal, GRG 55, 134 (18 November 2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9), directly read (3), (9)–(12), (16), (18), **Appendix A (A1)–(A5)**. His $G,r_1,I$ are $-R,J-R^2/4,C^2$ without an extra $1/4$. (A1)–(A2) fix shape and speed; (A3)–(A5) use laboratory derivatives. At constant $v$, $f_{ti}=-vf_{X_{\rm lab}i}$, $vf_i=b_i$, $v(vff_{X_{\rm lab}i}+f_{ti})=bb_{xi}$. In (A5) the final negative terms with prefactor become $-(b_{zz}-b_{yy})^2-4b_{yz}^2-b_{xz}^2-b_{xy}^2=-16s(s-u)q^2$ on the meridian. The code below also tests the other groups in (A3)–(A5) at radial samples. [Preprint PDF](https://arxiv.org/pdf/2512.20738v1) (A1)–(A5), [HTML](https://arxiv.org/html/2512.20738v1#S6) (19)–(23) correspond; I rely on journal signs, not broken PDF layout. The tanh illustration lacks flat compact ends. The zero-box projection is close to this prior algebra; the arbitrary constant box endpoint argument and error bounds are the meaningful distinction.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15) and discussion after (18): constant-speed invariant plots, not evidence for the flux identity or a full angular bound.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): Weyl **action** and Bach equation, not this trace law.
8. **R15v4P9 resolved.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14): relabel travel axis $z$, $vf'/\sqrt s=2p$; covariant orthonormal $G_{01}=2p$ on axis, mixed $G^0{}_1=-2p$.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §7.1 (7.1)–(7.6) and ensuing NEC discussion; §7.4 (7.30)–(7.34) and subsequent asymptotic return argument. The axial test needs no such localization premise.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2 Fig. 6a,c and “Axis of motion cut”: type-IV precedent for that example, not a theorem on plateaus.
11. **R15c resolved.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41) impose a circular block before (3.50)–(3.53)'s diagonal result. The draft's mixed longitudinal block instead has eigenvalues $\pm2ip$ at nonzero slope.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3), (1a)–(1b) require neighborhood circularity; in A.1's wedge order (1a) gives $\varrho^2[1-b^2+2b^2]b_\varrho=2\varrho^3(1+b^2)p$, nonzero arbitrarily near the changing axis.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), (20)–(23), (25)–(29): short-sampling locally flat approximation and thickness-dependent energy estimate, not an exact trace exclusion.
14. **R15d resolved.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): stationary asymptotically empty two-dimensional prescription; (21)–(22) in singular coordinates need the regular freely falling test (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B (82)–(83) and following discussion: leading cancellation, then dynamical white-horizon growth in reduced dimension. No such horizon enters (5).
16. **R15e, R15M1, R15P2 resolved as signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16), [HTML](https://arxiv.org/html/gr-qc/9304008v1) (17)–(18): the two mixed and two pure bilinears give $K_{00}\epsilon(4\epsilon-2\sqrt2\cos2\theta_{\rm KF})/(1+\epsilon^2)$ before simplification, twice the final line. At $\epsilon=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$ these are $2K_{00}\mathcal M$ versus $K_{00}\mathcal M$; both positive prefactors. The shared-phase numerators are $a^2\mp a$ and the cosine integrates to zero. No absolute stress normalization or curved source.
17. Additional comparison: [Van Den Broeck](https://arxiv.org/pdf/gr-qc/9906050), §§3–4, (3)–(4): questions extrapolation to newly formed horizons and inserts a spatial conformal factor in a different geometry. Neither is a counterexample to this stationary flat-slice test.

**S05d/.5/.7:** Appendix A correctly separates the mode, unit plateau and changing interval from the trace sign. The latter interval gives an equatorial density $-rp(r)^2$ and axial real-block obstruction at the same squared radius $r$; neither need coincide with the sign witness.

## 6. Verification and release decision

**R1, S05a.6/.6, S10.4, S12b — partial.** Anonymous HTTP 200 for all nine files at the [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace). I hashed the responses and matched all seven inputs to both checksum list and receipt map. The [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace/Challenge.lean) and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace/src/Main.lean) SHA-256 are respectively 58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd and 33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab. Both match [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace), first public commit on both paths, Dec 12 09:11:40 UTC. Not separately prior public commitment.

* First 73 lines equal. Two-sided jets through zero, decay only through $j$, density, real block with nonzero time entry, negative odd-time squares, $8uA'$ and both box subtraction terms, arbitrary affine functions and coefficient-dependent existential sign match. Target types agree at 75–88 vs 260–273 before proof. Challenge contains a specification hole; Main assembles phase neighborhoods and integral **positivity**, unit plateaus, interval witnesses, drop and signed residual via endpoint pinning. Neither the metric bridge, explicit integral normalization, causal claims nor §§4–5 are certified by this reduced statement.
* [Comparator](../proofs/alcubierre-mode-trace/comparator.json) 8f529326 selects only WarpSource.subvacuum_and_source_obstruction, Challenge → Main, Nanoda on; Classical.choice, Quot.sound and propext. Statements imports Mathlib; Lean v4.35.0. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) e2f11607 has Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 matching Lake request and export HEAD despite inputRev tag v4.35.0. Resolved inherited prefixes: plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c.
* Report 3 records Dec 11 partial 144–145 → refuted strategy 146 → proved 147 at 23:42:16. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) 5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa records plain 114 accepted/0, 23:42:25–23:43:40, nanoda and lean-default, sidecar matched. Historical attempt logs, checker build and cache are internal-only, not replayable from the export. Keep the stale-manifest warning; export agreement is not a fresh or paranoid check. Require independent clean comparator replay on unchanged inputs recording actual dependency/checker revisions, warnings and output before submission.

**S05a/.1, R15v4C1, R15v4P3 — derivation supplied, artifact wording still open.** [Companion](../alcubierre/verify_p05_invariants.py) ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f matches public v3. Static inspection: coordinate jets before meridian restriction, signed contractions, box and axial checks; lines 480–516 and 699–731 include floating probes, not a normalization proof, integral or asymptotic certificate. Header and final “ALL P05 EXACT” label still overclaim; correct at source when authorized, including “macroscopic” and enabled assertions. §6 accurately narrows the claim. No supplied script or proof job executed.

**R7/S10a/.2:** keep separate from FRW; no shared cosmological reduction. **R9/S10c/.3/.10:** title and numerical abstract frame conditional mathematical physics, not propulsion or a replay pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** early cosmology, Jordan-frame and reduction-of-order issues are not premises, not cleared. **S12a/S10.5:** physics role only; require separate correctness calculation on identical bytes. **R8/S12c:** retain adverse evidence and require a human QFT-on-curved-spacetime specialist to review states, subtraction, scales and omitted terms before submission.

## 7. Independent runnable calculation

I ran the following original self-contained JavaScript in isolated Bun 1.5.0; reproduce with **bun -** and this block on stdin, no imports. Stationary metric as in §1 of v6, unit profile lengths and unit affine energy on the left axis; time coordinate slot zero because time derivatives vanish. First-kind Christoffels and coordinate metric Hessians give lower curvature; raising the first pair computes a matrix trace without a moving tetrad. On the rational wall $(1+s)^4R=4s(1+s)+2s+u(6-16s)$ is quartic along coordinate lines. Five-point interpolation differentiates that numerator before restoring the denominator; the transverse Hessian at zero transverse coordinate is retained. The compact inputs are point jets, not used for interpolation. Floating comparisons (tolerance shown), not exact proofs or a Lean certificate.

Rows: $c,e,12\kappa\alpha$ in Planck area units; then rational $\sigma,C^2_{\rm eq},R_{ll},\delta_s C^2,\delta_s B$ in unit lengths and two projected physical differences at $10^6\ell_P$ in inverse Planck area ($\tau=0,2/3$); compact $\sigma,b,\ell^2p,\ell^4q,\ell^2R_{\rm axis},\ell^4\delta_s C^2$ smooth then polynomial; finally curvature upper coefficients and three simultaneous bounds, rational then compact (strip powers $M^{2+i}$ from compact coefficients). The tiny smooth midpoint remainder is numerical cancellation: $q=0$ makes the projected value exactly zero.

~~~js
const ids=[0,1,2,3], sum=f=>ids.reduce((r,i)=>r+f(i),0);
const sq=x=>x*x, fmt=(...x)=>console.log(x.map(v=>+v.toPrecision(10)).join(' '));
const check=(x,y)=>{if(!(Math.abs(x-y)<2e-10*(1+Math.abs(y))))throw Error([x,y])};
function geometry(X,wall){
  const s=sum(i=>X[i]**2), [b,p,q]=wall(s);
  const inv=(i,j)=>i+j===1?-b:i!==j?0:i===0?-1:i===1?1-b*b:1;
  const grad=i=>2*p*X[i], hess=(i,j)=>4*q*X[i]*X[j]+(i===j&&i?2*p:0);
  const coeff=(i,j)=>i+j===1?-1:i+j?0:2*b;
  const dg=(i,j,k)=>coeff(i,j)*grad(k);
  const dd=(i,j,k,m)=>coeff(i,j)*hess(k,m)+(i+j?0:2*grad(k)*grad(m));
  const conn=(i,j,k)=>(dg(i,k,j)+dg(i,j,k)-dg(j,k,i))/2;
  const dot=(i,j,k,m)=>sum(a=>conn(a,i,j)*sum(d=>inv(a,d)*conn(d,k,m)));
  const cov=(i,j,k,m)=>(dd(i,m,j,k)+dd(j,k,i,m)-dd(i,k,j,m)-dd(j,m,i,k))/2+dot(i,m,j,k)-dot(i,k,j,m);
  // Raise only the first pair. Trace of the squared bivector matrix.
  const raised=(i,j,k,m)=>sum(a=>inv(i,a)*sum(d=>inv(j,d)*cov(a,d,k,m)));
  const ric=ids.map(i=>ids.map(j=>sum(a=>raised(a,i,a,j))));
  const R=sum(i=>ric[i][i]), J=sum(i=>sum(j=>ric[i][j]*ric[j][i]));
  const I=sum(i=>sum(j=>sum(k=>sum(m=>raised(i,j,k,m)*raised(k,m,i,j)))));
  const C=I-2*J+R*R/3, Euler=I-4*J+R*R;
  const l=[1/(1-b),-1,0,0], ll=-sum(i=>(ric[0][i]+l[0]*ric[1][i])*l[i]);
  if(X[3]===0){ // independently specialize Rodal A3-A5, on the meridian
    const a=grad(1),d=grad(2),h=b*hess(1,1),v=hess(1,2),w=b*v;
    const f=hess(2,2),g=hess(3,3);
    check(R,d*d/2+2*(a*a+h));
    check(J-R*R/4,(11*d**4+8*(2*sq(a*a+h)+w*w-v*v)+32*a*d*w-8*d*d*(h-3*a*a)-8*sq(f+g))/16);
    check(C,4*(sq(a*a+d*d)+h*h+(2*a*a-d*d)*h)/3+w*w+4*a*d*w-sq(g-f)-v*v);
  }
  return [R,C,Euler,ll];
}
const rational=s=>[s/(1+s),(1+s)**(-2),-2/(1+s)**3];
function sample(s,z){
  const X=[0,Math.sqrt(s*z),Math.sqrt(s*(1-z)),0], t=1+s;
  const [R,C,H,ll]=geometry(X,rational), [b,p]=rational(s);
  let box=0;
  for(const i of [1,2,3]){
    // N=(1+s)^4 R is quartic in each coordinate. Interpolate at step 1/2.
    const [a,d,e,f,g]=[-1,-.5,0,.5,1].map(h=>{
      const Y=X.slice();Y[i]+=h;
      return geometry(Y,rational)[0]*(1+sum(k=>Y[k]**2))**4;
    });
    const u=2*X[i]/t, v=(a-8*d+8*f-g)/6, w=(-a+16*d-30*e+16*f-g)/3;
    const second=(w-8*u*v+(20*u*u-8/t)*e)/t**4;
    box+=i===1?(1-b*b)*second-4*X[i]*b*p*(v-4*u*e)/t**4:second;
  }
  return [R,C,H,box,ll];
}
const c=1/(240*Math.PI), alpha=1/(2160*(4*Math.PI)**2);
fmt(c,-c/3,96*Math.PI*alpha);
for(const s of [1,2]){
  const [eq,mid,ax]=[0,.5,1].map(z=>sample(s,z));
  const [r,w,h,k]=ids.map(i=>eq[i]+ax[i]-2*mid[i]);
  check(r,0);check(h,0);check(ax[4],-4);
  fmt(s,eq[1],ax[4],w,k,1e-24*c*(w-h/3),1e-24*c*(w-h/3+2*k/3));
}
for(const x of [.25,.5]){
  const a=1/(1+Math.exp(1/x-1/(1-x))), g=x**(-2)+(1-x)**(-2);
  const h=2*((1-x)**(-3)-x**(-3)), t=x*(1-x);
  for(const jet of [[a,a*(1-a)*g,a*(1-a)*(h+(1-2*a)*g*g)],
      [126*x**5-420*x**6+540*x**7-315*x**8+70*x**9,630*t**4,2520*t**3*(1-2*x)]]){
    const wall=()=>jet.map(v=>-2*v), s=1+x;
    const [a0,m0,x0]=[0,.5,1].map(z=>geometry([0,Math.sqrt(s*z),Math.sqrt(s*(1-z)),0],wall));
    fmt(s,...wall(),x0[0],a0[1]+x0[1]-2*m0[1]);
  }
}
for(const [m,u,v,w,j,floor,L] of [[1,2,10,72,696,1,1e6],[2,1,1,1,1,104/8192**2,1e18/8192]]){
  const A=m*v+4*u*u, B=m*w+9*u*v, D=m*j+10*u*w+9*v*v;
  const first=m*B+16*u*A, next=m*(17*u*B+m*D+16*v*A)+20*u*first;
  fmt(A,first,next,A/L**2,first/(floor*L),next/(floor*L**2));
}
~~~

Observed output:

~~~text
0.001326291192 -0.0004420970641 0.0008841941283
1 -0.9166666667 -4 0.04166666667 -0.5625 5.526213302e-29 -4.420970641e-28
2 -0.3284052228 -4 0.02601229487 0.3901844231 3.449987759e-29 3.794986534e-28
1.25 -0.1299383383 -2.159935153 -18.43381438 71.7284243 23.90527782
1.25 -0.09785461426 -1.557312012 -16.61132813 41.11671874 11.00930975
1.5 -1 -4 0 208 -1.091393642e-11
1.5 -1 -4.921875 0 310.3857422 0
26 1084 59124 2.6e-11 0.001084 5.9124e-8
6 118 3010 4.02653184e-28 6.237614042e-7 1.303445661e-19
~~~
