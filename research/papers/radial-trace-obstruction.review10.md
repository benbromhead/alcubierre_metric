<!-- review: correctness 076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f -->
# P05 / R15 · v7 · correctness review

## Abstract

**Accept the scoped mathematics; hold external submission. Agent review, not peer review.** I independently hashed [v7](radial-trace-obstruction.md): `076731c38459e1365a632ad2ac836781bb085c776b7b47314ceabbbe56fd7f3f`. For a four-dimensional constant-velocity, stationary comoving, unit-lapse radial shift on flat slices along one axis, with the stated center and tail jets, I find no counterexample to the signed projection for nonzero constant Weyl coefficient and affine extra trace. With a literal trace square, noncancellation survives but the sign need not. One conformal scalar, net box coefficient zero and rational length $10^6\ell_P$ give a projected $5.5262\times10^{-29}\ell_P^{-2}$ despite all three global frame tests being below $0.002$. This is an exact-equation obstruction, not an error estimate for a truncated theory. The new scalar, detour and tail arguments withstand the tests below. The companion's success labels, clean replay, final rendering and specialist review remain open.

## 1. Evidence and notation

I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), [029](../../logs/029-draft-and-request-reconciliation.md), [035](../../logs/035-manuscript-reconciliation-after-consolidation.md), the [v4 qualifications](../../logs/20261228T090002Z.md), [v5](../../logs/20261229T000002Z.md), [v6 closeout and analytical additions](../../logs/20261229T190002Z.md) (SHA-256 `f1196a0ffcdec69146532069eb5c8c629ba80f3649eb1f33a1b2c0f9f1953655`) and [subsequent qualification](../../logs/20261229T210002Z.md#L48). I use 003's R15a–e; 035's a–d instead mean S05a–d, its e groups ancillary checks.

I checked the [public path order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), fetched each manuscript at its listed revision and all nine older reports at v6 anonymously (HTTP 200), and matched report hashes to the local copies. Dates below are December 2026 UTC; shortened identifiers are prefixes, draft and report hashes SHA-256. No judgment transfers.

| Version | Time · revision | Draft | Earlier agent reports in order |
|---|---|---|---|
| 1 | 12 05:42:53 · `09bb91e9` | `8156af88ce9a` | [1](radial-trace-obstruction.review.md) `34a5e61b` minor; [2](radial-trace-obstruction.review2.md) `1e9829f1` narrow pass/hold; [3](radial-trace-obstruction.review3.md) `cdfdfd54` physics hold |
| 2 | 12 19:14:16 · `fdf8f323` | `a7debb750657` | intermediate, not approved |
| 3 | 12 21:11:06 · `916d338a` | `176cf8248485` | companion supplied, not approval |
| 4 | 28 09:23:30 · `a7c6805a` | `8ef1579d79e3` | [4](radial-trace-obstruction.review4.md) `6def04e3`, [5](radial-trace-obstruction.review5.md) `1095e30b`, both hold |
| 5 | 29 00:18:35 · `b9f894f9` | `25c607d4403c` | [6](radial-trace-obstruction.review6.md) `79067960`, [7](radial-trace-obstruction.review7.md) `0555120a`, both hold |
| 6 | 29 19:19:31 · [b3d5cd40](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b3d5cd406d70d2a112d0d920fd48eb7ab558eba8/research/papers/radial-trace-obstruction.md) | `4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96` | [8](radial-trace-obstruction.review8.md) `bad891806a19`, [9](radial-trace-obstruction.review9.md) `3716ebb4a83e`, both hold |

V7 is local on this evidence; I found no later public revision in the returned history.

| Symbol | Meaning in this report |
|---|---|
| $s,u,w,z_*,\sigma,\ell$ | Squared radius, squared axial coordinate, $s-u$, $u/s=\cos^2\theta$, $s/\ell^2$, profile length |
| $b,L,p,q,j,k$ | Shift, limiting shift, successive derivatives in $s$ |
| $P,T,F,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci contractions, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Prescribed residual with affine $m+nu$, residual with added $\gamma R^2$, endpoint sum minus twice midpoint in $z_*$ |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of $C^2,E_4,B,R^2$; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $W,Y,\mathcal E$ | Squared-radius width, unit-interval shift normalized by $L$, supremum over three samples; bars use $Y$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real conformal scalar, Dirac, Maxwell counts, finite matter action square coefficient |
| $\phi_*,\mathcal V,\xi_*$ | Additional radial field, potential, curvature coupling |
| $d,\mathcal R_i$ | Largest Planck or coefficient length, supremum of absolute frame entries of $\nabla^i\mathrm{Riem}$ |
| $E,\varepsilon,\lambda,\Pi_x,l$ | Killing energy, tangent norm squared, affine parameter, longitudinal momentum, left null tangent |
| $F_*,H_*,A_*,X_*,\beta$ | Inverse left shift gap, increment from center, integrated derivative, dimensionless cutoff, power exponent |

## 2. Reduction and adversarial checks

**R15a, S05b, S05b.2/.2 — verified for the stated quantifiers.** From the comoving metric the orthonormal dual is $(dt,dx-b\,dt,dy,dz)$. With $[e_0,e_i]=-b_i e_1$, the connection matrices acting on column vectors have spatial block $(\delta_{j1}b_i-\delta_{i1}b_j)/2$ for direction zero, and equal time-space entries $(\delta_{i1}b_j+\delta_{j1}b_i)/2$ for direction $j$. Including the bracket in their curvature gives, for transverse indices $a,d'$,

$$
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_x b_a,\quad R_{0a0d'}=-3b_a b_{d'}/4,
$$
$$
R_{0i1a}=b_{ia}/2,\qquad R_{1a1d'}=-b_a b_{d'}/4.
$$

Hence $b_{zz}=2p$ survives the meridian restriction. Contracting each independent pair square four times, each off-diagonal eight times with odd-time sign negative, gives (2)–(3); in particular $R=4F+2Pw$, $E_4=16P+32pqw$. I get $[u^2]I=32T^2+32TP+12P^2$, $[u^2]J=24T^2+32TP+12P^2$. Combining with $A^2$ gives $[u^2]C^2=16T^2/3$, despite $C^2=-11/12$ on the unit rational equator. Stationary divergence with determinant $-1$ subtracts $\partial_x(b^2\partial_xR)$ from the spatial Laplacian. The latter contains $8uA'$ but no quadratic term; the former yields $[u^2]B=-4\mathcal F'$. Section 8 tests this independently of (4)'s expanded derivatives.

Thus $2\delta_s D=s^2(16cT^2/3-4h\mathcal F')$ for any affine additions, including discontinuous ones. If $A\ge0$ everywhere, $(bp)'=A/8+P/4\ge P/4$ and both limiting zeros force $p\equiv0$, contradicting the tail. At a drop $T<-3P/4$. Failure of (1) everywhere requires $(ch\mathcal F)'\ge4c^2T^2/3$, impossible by the same endpoint argument. No integral of $k$ is justified or needed. The sphere follows the coefficients: at unit rational radius $A=-5/8$, $\mathcal F'=9/32$, giving $-25/48,-29/48$ for $h=1,c=1,-1$, and zero at $h=2c/27$. A plateau rules out every-sphere strictness. With $c=e=h=0$ the affine terms alone can cancel $R$; allowing a free quadratic addition defeats the projection even for nonzero $c$.

**S05c/.4, R15v4C2 — sign and exclusion distinguished.** The increment in $K$ is $r_\gamma A^2$. Subtracting 32 or 40 times $(bp^3)'=P^2+3TP$ from $A^2$ gives respectively $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. These fluxes vanish at both ends too. Nonzero slope forces a negative witness through $-1/12$ from below, the drop forces a positive one from $-4/75$ upwards, including both boundaries. At zero box the interior positive maximum of $|b|^{3/4}|p|$ forces $A=0$ since $(b^3p^4)'=b^2p^3A/2$; $K=3P^2>0$ for every ratio there.

**S05c.1.** The zero set has a last point by the center and nonzero tail. On its right, the weight derivative divided by weight is $\mu p/b$ for either shift sign. In (6), writing $\nu=1+\mu$, I obtain coefficients $16/3+64r_\gamma-32\tau\mu$, $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu$, $36r_\gamma-24\tau\mu\nu-\nu J_\mu$ on $T^2,TP,P^2$ after removing the weighted flux derivative. These are $C_\mu,0,B_\mu$. Jets through $j$ suffice at both ends. In the gap $\mu=1/8$ works for $\tau<0$; for $\tau>0$ cancel $C_\mu$. At $r_\gamma=-4/63$ that choice gives $B_\mu=8(5\mu-1)(2\mu+11)/189$. At double degeneracy a weak sign pins the flux, yielding $bA'=\mu pA+J_\mu p^3/(4\tau)$. Since $8bT'=bA'-12pT$ and $bP'=2pT$, the integrating matrix in §4.2 applies without dividing by $p$. Its finite invertible tail limit forces the transformed constant to vanish, contradicting shift change. Both signs follow. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ gives the stated sufficient region, not necessity.

**Counterexample.** A shrinking quartic perturbs jets through third order by $O(\epsilon^{4-i})$ at order $i$, preserving the isolated simple zero of $A$ and strict local decrease. The fourth-jet change $-24$ gives $36(8/11)^8-768(3/11)^3=-2735573760/214358881$ for the base at $3/8$. The tail numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$ for $s\ge2$. Only the compact remainder admits the required positive minimum of $A^2$; at zero use jets, not the quotient. The chosen negative ratio works. This refutes universal positivity, not noncancellation.

**S05c.2, R15P1.1.** Weight norm four and alternation of $8z_*^2-8z_*+1$ give the exact minimax $|c|s^2|K|/8$, also for continuous angle variation. With $K=L^4\bar K/W^4$, integrating the reciprocal squared radius weight over the unit transition gives $1/(s_1s_2)$, proving (7) without integrating the offsets. Flat joins and $\int\bar T=-\int\bar P\le-1$ give $16/3,64/75$ at the interpolation endpoints (slope 84) and negative upper bound $4r_\gamma$ below the negative threshold. At $L=-2$ the nonnegative-ratio floor is $64|c|/(3\ell^4)$, not a sampled extremum. Without a first hit the displacement is at most $\eta/2$; through the hit $Y^{-2}\le4$, $|\bar A|\le13\eta$ and at it $|\bar A|\ge3\eta$. Two integrations from the flat end leave $\int|\bar K|\ge2|\tau|\eta$. At zero box use $|Y|^{7/4}$ up to peak magnitude, giving $|Y'|\ge4\max|Y|/7$ at the weighted maximum.

**R15v4C3/P6 and C4/P7 — keep the log corrections.** A discontinuous offset can subtract the largest base sample then add a large positive increasing function reset at its endpoint, leaving an unattained supremum. A $\cos\theta$ term has zero zonal fourth moment but retains squared norm $1/3$ after even adjustments. Neither general attainment claim belongs in §4.3.

## 3. Trace, scalar and scale tests

**R2, R15P1, R15v4P4, S05.3/.8, S10b/.6.** Negating the Einstein trace in signature $-+++$ gives $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the smooth background and stipulated admissible state, excluding external gauge terms, [2–4] give

$$
(c,e,h_{\rm matter})/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right),
$$

where $d_B$ is the box weight in $\hbar/(4\pi)^2$ units. The minimum ordinary nonempty count is one massless real scalar with coupling $1/6$, $c=\ell_P^2/(240\pi)$ and $e=-c/3$. No positive mathematical threshold for nonzero net $|c|$ or speed; $G_N>0$ fixed. Under $\delta g_{ab}=2\psi g_{ab}$ the homogeneous variations cancel in the square action and leave $-12\alpha R\Box\psi$ under the volume integral. Minus twice inverse-metric variation therefore gives $\Delta h=-12\kappa\alpha$, opposite [4]'s covariant convention. From [2]'s displayed $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Zero net box assumes no other contribution. Compensated redistribution does not change the net law. This is not a literal trace square.

**New §5.1 — supported.** Direct divergence gives $\Box W_*=4sW_*''+(6-2b^2)W_*'-4u(b^2W_*')'$ for a radial scalar. Its kinetic norm is $4(s-b^2u)(W_*')^2$. Taking the trace of the improvement in [17] therefore leaves the stated affine expression even off shell and even at zeros of $1-\kappa\xi_*\phi_*^2$. No positive floor on that expression was used or proved. Nonlinear kinetic actions need not be affine. For minimal coupling subtract the equator equation from an off-equator equation: $b^2\phi_*'$ is constant, zero by regularity at the center. The nonzero tail supplies constant data with $\mathcal V'=0$. One cannot divide through plateaus; uniqueness of the equatorial first-order system on every compact subinterval of $s>0$ propagates the constant instead. The $C^2$ potential is sufficient and continuity finishes the center. The same argument does not dispose of the improvement term (see separate §7).

**R3 analogue, S10.1/.7 — simultaneous tests.** I used $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$ and $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$. A Hessian and up to four gradient products give ordinary derivative coefficients 9 then 10 and 9. Four then five connection slots cost 16 then 20 terms; differentiating the frame multiplier is needed as well. Fixed-shape dilation gives $\ell^{-2-i}$, not control uniform in boosts or relative to local zeros.

* Rational caps $(1,2,10,72,696)$ yield ordinary bounds $26,252,3036$, frame bounds $26,1084,59124$ and floor one from central $R_{0313}$ in unit lengths. At $10^6\ell_P$ with either box prescription the tests are at most $2.6\times10^{-11},0.001084,5.9124\times10^{-8}$. At $\sigma=1$, $b=1/2$, $\ell^2p=1/4$, $\ell^4\delta_sD/c=1/24,-1/3$ respectively for $h/c=0,2/3$. Project before rounding: these give $5.5262\times10^{-29},-4.4210\times10^{-28}$ in inverse Planck area. One magnitude is at least a quarter of the absolute difference. At $\sigma=2$ I obtain $5632/19683>0$ for the second choice. Only the first choice's absolute difference is maximized at 1 by $(1+\sigma)^2\ge4\sigma$; not a maximum of $|D|$.
* Smooth and polynomial $-2$ compact transitions: $b=-1$, $\ell^2p=-4,-315/64$, $q=0$ at midpoint. The smooth axial scalar is $208/\ell^2$ and equatorial $G_{00}=-24/\ell^2$. Both projections vanish there for $h=\gamma=0$ but at $5/4$ yield about $23.9053,11.0093$ in $c/\ell^4$ units (samples). On the switch circle $\Re(1/\zeta)\ge2/(3\xi)$; denominator $\ge e^{-2}$ and $e^2(1+2\sum_{a<i}32^a)\le32^i$ for $i\ge1$ close the induction. Fourth spatial chain sum $172<256$. Thus caps $6,118,3010$ times $8192^{2+i}$ and floor 104 give tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Fixed nonzero subunit versions have their own slope floor. Polynomial joins are only $C^4$.
* Fixed small bumps keep the rational tails and a positive floor, so pass by dilation even for the fixed negative-ratio counterexample. Every fixed positive power and the log-oscillating inverse gap pass: the reciprocal derivatives decay as $O(\sigma^{-\beta-i})$ and $O(\sigma^{-1-i})$ respectively through four, and $\ell^2p(0)=\beta,2$ respectively. The sine and chirp controls fail at every finite dilation. On axis $R'=12(P+T)+8s(3pq+bj)$; their leading unit spatial derivatives are $16\sqrt{s}\cos s$ and **positive** $128\pi^3s\sin(\pi s^2)$, unbounded along subsequences. The chirp fourth derivative leads with $+16\pi^4\sqrt{s}\cos(\pi s^2)$ although $j\to0$.

**R5, S10d.** For each full wall a nonzero slope yields axial null contractions $\pm4p$. Timelike limits give NEC from WEC or SEC, and DEC implies WEC. Failure is somewhere. Separate tensors when defined:

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Total $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ given trace only | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace addition | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | depends on potential | depends on potential | depends on potential |
| Minimal scalar on shell $-\mathcal V g$ | saturated | iff $\mathcal V\ge0$ | iff $\mathcal V\ge0$ | iff $\mathcal V\le0$ |
| Improved scalar unspecified | unknown | unknown | unknown | unknown |

The minimal null contraction is a square. Constant fields of either potential sign suffice to vary the other conditions. $G-\kappa T^Q$ is a geometrized **residual**, not realized matter. Its NEC would require $\kappa T^Q_{ll}\le G_{ll}<0$ in a violating direction, not a norm estimate. Conservation does not realize a state or source.

## 4. Global and axial claims (R4/R6 analogues, R15v4P5, R15v5P1)

* **Domain.** Bounded shift and temporal $t$ bound coordinate speed, so finite coordinate time endpoints can be continued and the full slices are Cauchy. A finite time cut extends; a flat plateau with zero additions solves the trace locally and has $G=0$ satisfying all four weak inequalities, not a global wall solution. Two angular values can be fitted independently at each positive radius. Neither a hemisphere nor a proper-map argument enters.
* **Continuation.** For $|b|<1$ the norm identity bounds $|\dot x|$ for every causal character. Linear growth of the inverse squared gap in $s$ suffices for a linear spatial speed bound in radius. Alternatively bounded $|p|/(1-b^2)$ bounds the multiplier $-2xp\dot t$ on finite affine intervals by $\dot t=(E-b\dot x)/(1-b^2)$. This bounds $\Pi_x$, then $\dot t=E-b\Pi_x$, then transverse velocities. ODE continuation works in both directions. A short geodesic from the image to a boundary point in a convex neighborhood excludes a proper connected same-dimensional $C^2$ isometric extension in these complete cases. This is not just chart completeness.
* **Detour, including the nonmonotone chirp.** For $0<s\le1$ in unit lengths the loss relative to the rational shift is at most $\pi^2/(2\cdot2^{5/2})<1$; for $s\ge1$ at most $2/[s(1+s)^{5/2}]<1$. Thus $0\le b\le s/(1+s)$, not monotonicity (sample $p(0.6)\simeq-0.02531$). The positive null slope is $H/(\sqrt{b^2+(1-b^2)H}+b)$ with $H=1+\epsilon_*^2(f_*')^2$. Its first derivatives at $H=1$ are $1/2$ in $H$ and $-1/(1+b)^2$ in $b$. For $Q_*=b(x^2)/(1+b(x^2))$, integration by parts on **both** half-axes gives gain $\int Q_*[f_*^2/(2x^2)-f_*f_*'/x]dx$. The center term vanishes because $b(0)=0$; $f_*'/x\le0$ on the ramps. The first term alone stays positive on a fixed subinterval, beating the $O(1/N_*)$ cost. Fix ramps before expansion; increasing slope slightly makes the curve timelike since the null quadratic has positive slope derivative. Waiting at the endpoint is timelike. Section 8 checks actual times, not just the expansion. No conclusion for an unanchored positive profile, short segments or the chirp's left line.
* **Other direction.** The rotation-fixed axis is totally geodesic. For nondecreasing subunit shifts $dx/dt>b(s)-1\ge b(x^2)-1$ gives the stated left-line calibration. It covers the sufficiently small bump by the compact slope margin. Reflect decreasing compact transitions. On the left $x=-E\lambda$, $l=E(e_0-e_1)/(1-b)$ with $E>0$. Each finite $x$ is regular. $R_{ll}=-4E^2F_*'/\ell^2$; hence the symmetric integral is $-8EA_*(X_*)/\ell$ and mean $-4E^2 A_*(X_*)/(\ell^2 X_*)$. The integral at fixed endpoints scales inversely with positive affine stretch, the mean inversely squared. Divide by $\kappa$ for total stress only.
* **Sharp means.** Integration by parts in $dH_*(v^2)/(2v)$ gives the boundary term $H_*(X_*^2)/(2X_*)$ plus a quarter of the weighted integral. Subtract $F_*(0)$, equal to one here, at the origin. Under monotonicity the tail on $[S,4S]$ bounds $H_*(S)/\sqrt S$ from above, proving the finite-integral criterion in both directions since both terms are nonnegative. Conversely $H_*(X_*^2)=2X_*A_*(X_*)-2\int_0^{X_*}A_*(v)dv$. Dividing by $X_*^2$ gives the forward finite-mean implication by averaging; in reverse $H_*(s)=a_*s+o(s)$ in dimensionless arguments contributes $a_*/2$ to each term after division by $X_*$. No differentiation of asymptotics or monotonicity needed for this equivalence.
* **Examples.** For powers the rapidity derivative is $\beta/[\ell^2(1+\sigma)(1+b)]$ even above one. The integral converges exactly below $1/2$, has $A_*=\operatorname{arsinh}(X_*)/2$ there at equality, and $A_*\sim\beta X_*^{2\beta-1}/(2\beta-1)$ above. The limiting mean is zero below one, $-4E^2/\ell^2$ at one, and $-\infty$ above. At one the integral equals $-8a_\lambda E^2/\ell^2$; the bump gives a bounded integral change, not necessarily zero, and an $O(1/a_\lambda)$ mean change. For the log example the derivative $2+\sin\log(1+\sigma)+\sigma\cos\log(1+\sigma)/(1+\sigma)$ is between $2\pm\sqrt2$, yet $F_*/\sigma$ has subsequential limits 1 and 3. This is bounded contraction without a limiting mean, not a failure of completeness.
* **Incomplete cases.** At both $-2$ midpoint orbits on the positive axis, Killing nonaffinity $b_x<0$ makes $e^{b_xt}dt$ future integrable; crossing the plane timelike requires decreasing $x$, excluding return. For the sine wall at $\sigma=\pi$, $b_x>0$ instead gives past incompleteness; speed $b+1/2$ on axial legs and a sufficiently slow arc at $5\pi/2$ give timelike return. Affine Ricci proportional to $4p e^{-2b_xt}$ and $-4p e^{-2b_xt}$ respectively diverges. This obstructs regular continuation of those geodesics, **not** every spacetime extension.

## 5. Primary comparisons and minor requests

Numbers match v7. I opened the primary passages, using HTML as well as PDF for ambiguous symbols. These comparisons are limited to the indicated claims.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (2)–(8): laboratory shift and tanh shape, $b=v(f-1)$ only after constant velocity and translation.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus two-thirds box, negative Euler, Dirac rather than Weyl fermions.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): $b''-2b'/3$ in box channel and separate external fields, not full stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6),(9)–(10),(12)–(15); [HTML (6),(17)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus covariant variation and $+12\alpha$ as distinguished above.
5. **R15b checked.** [Rodal, published GRG 55, 134](https://link.springer.com/article/10.1007/s10714-023-03182-9), [18 Nov 2023 metadata](https://api.crossref.org/works/10.1007/s10714-023-03182-9), (3),(9)–(12),(16),(18), Appendix A (A1)–(A5); [preprint HTML §6](https://arxiv.org/html/2512.20738v1#S6) (19)–(23). His $G,r_1,I$ correspond to $-R,J-R^2/4,C^2$, no extra quarter. Including $f_{ti}=-vf_{Xi}$ gives $v(vff_{Xi}+f_{ti})=bb_{xi}$. In (A5) the final negative Hessian groups become $-(4wq)^2-16uwq^2=-16swq^2$. The tanh shape has no exact compact ends. The zero-box projection is close algebra; arbitrary constant box needs the endpoint argument.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15)–(18) and discussion: constant-speed invariant plots, not a general projection.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action, Bach equation, not a trace square.
8. **R15v4P9, S05d/.5/.7 checked.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14): relabel $z$, $vf'/\sqrt s=2p$, giving covariant $G_{01}=2p$, mixed $-2p$. At the interval mean-value slope the equator has $-sp^2$, the axis a longitudinal pair $\pm2ip$. Elimination gives $2p[(v^0)^2+(v^1)^2]=0$, impossible for nonzero time component. Neither point is prescribed by the signed witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 at and after (7.6); §7.4 (7.30)–(7.34) and ensuing observer argument: distinguish the special NEC result from the more general asymptotic return premise.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: type-IV example, not a plateau theorem.
11. **R15c checked.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41) impose circular blocks before the diagonal (3.50)–(3.53).
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b): not just on-axis vanishing. In Appendix A's ordering the wedge coefficient is $\varrho^2(1-b^2+2b^2)b_\varrho=2\varrho^3(1+b^2)p$, nonzero nearby.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23),(25)–(29): short sampling and approximated wall, not exact trace.
14. **R15d checked.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional prescription; (23)–(24) test freely falling divergence, not just singular components (21)–(22).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and discussion: leading cancellation and dynamical white-horizon growth in reduced dimension.
16. **R15e, R15M1/P2 checked for signs only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (17)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): four bilinears give numerator $K_{00}^{\rm KF}\epsilon(4\epsilon-2\sqrt2\cos 2\theta_{\rm KF})$, twice the final line. At $\epsilon=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both positive factors give the same signs. At the common phase $a^2\mp a$ give opposite signs, continuity gives neighborhoods, cosine cancellation gives $2\pi a^2/(1+a^2/2)$. No absolute normalization or curved-wall source inferred.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse-metric variation with mass potential gives exactly the improved stress used in §3 upon replacing the mass potential; not importing an Einstein-static state or reduced-order conclusion.

**R15M2, R15v4C5/P8, S10e/.8, S08e analogue:** key and numbered comparisons distinguish gravitational and geometric symbols, frame and phase data. **R15v5E1** spatial bounds are parenthesized before squaring. **R15v5C1** the earlier nested cases are gone; v7 §5.2 uses separate prose and formulas for the two prescriptions. **R15v6E1** final target rendering of the cap displays, lists and new displays unchecked; no source error identified. **R7/S10a/.2:** decline FRW merger, different reduction. **R9/S10c/.3/.10:** conditional mathematical physics, not propulsion or a replay pipeline. **S10.9, S11a/a.1, S11b/b.1/b.2:** early cosmology, Jordan-frame and order-reduction comparisons are not premises, unchecked here; no sibling disposition changes.

## 6. Exact proof scope and release conditions

**R1, S05a.6/.6, S10.4, S12b — public inputs checked; replay open.** All nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) returned anonymous HTTP 200 matching local SHA-256. All seven inputs match both [checksums](../proofs/alcubierre-mode-trace/SHA256SUMS) and [receipt](../proofs/alcubierre-mode-trace/receipts.json) map. Both source paths start at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace), Dec 12 09:11:40 UTC, already with the same hashes; not separately timestamped public statement then proof.

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`; [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. I compared the identical first 73 lines and exact theorem types at 75–88 and 260–273. `Wall` has two-sided jets at zero and decay through $j$ only; `riemSq`, `ricSq`, `scalar`, `boxR` including $8uA'$ and the two subtractions, `residual`, `density`, `restPossible` and `mode` match the reduced prose. No tensor definitions. Challenge's `sorry` is specification only. Main proves mode neighborhoods at the same phase and integral **positivity**, existence of unit plateaus via `smoothTransition`, then for every wall each changing interval's shared radius, a separate scalar drop, and the signed existential after the coefficients and arbitrary affine functions. `pinFlux` is monotonicity, not an integral. Not certified: physical interpretation, exact normalization, metric bridge, circularity, §§4–5 or §7 below.
* [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f529326` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. `Statements` imports Mathlib and is a Lake library root. Lean `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607`: Mathlib resolved, requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; `inputRev` tag `v4.35.0`. Resolved inherited prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
* Report 3 records Dec 11 partial 144–145 → refuted strategy 146 → proof 147 at 23:42:16, not independently authenticated by the archive. Receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114, 23:42:25–23:43:40, accepted/0, `nanoda` and `lean-default`, matched sidecar. Preserve the [manifest warning](../proofs.md): historical cache, raw attempts and exact checker environment are internal-only, not replayable from this export. No proof job, fresh replay or paranoid check here. Require independent clean comparison on unchanged inputs recording actual package and checker revisions, warnings, result and exit status.

**S05a/.1, R15v4C1/P3 — runnable derivation supplied; artifact remains open.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v3. Static inspection only. Lines 171–479 differentiate the coordinate metric before meridian restriction, transform all slots and test contractions, divergence, axial and projected identities. Lines 480–516 mix exact wedge and floating benchmark/phase probes; 520–628 test weighted algebra and one jet, not endpoints or uniqueness; 631–736 test alternation, polynomial integrals, constants and two floating chirp probes, not general minimax or limits. The digest test needs both sources. §6 correctly warns that disabled assertions still permit success output. Correct the artifact's “macroscopic”, integral/asymptotic and all-exact labels and prevent false success with assertions disabled before relying on it. Rebind and recheck if changed. I did not execute it.

**S12a/S10.5:** this supplies correctness only; require separate same-digest physics review and calculation. **R8/S12c:** recover the underlying six-draft assessment for authentication; require human QFT-on-curved-spacetime review of admissible states, subtraction, source split, scales and omitted terms before submission. No automated sign-off.

## 7. Separate log-only assessments — not v7 prerequisites or Lean results

**P05b.12: the proposed equivalence survives.** Assume smooth radial shift on the full chart with $b(0)=0$. For strict subunit shift suppose a finite affine endpoint exists. The norm bounds $\dot x$ and hence $x$; write $Y_\perp=(y,z)$, $r=|Y_\perp|$. Then $|\dot Y_\perp|^2=\varepsilon+E^2-2bE\Pi_x-(1-b^2)\Pi_x^2\le C(1+|\Pi_x|)$. At $r\ge1$ put $D_\perp=Y_\perp\cdot\dot Y_\perp/r^2$. The equations give

$$
(\Pi_x-xD_\perp)^{\cdot}=-\dot xD_\perp-x(|\dot Y_\perp|^2/r^2-2D_\perp^2).
$$

Indeed the common $-2p\dot t\Pi_x$ cancels. Cut off $D_\perp$ to zero below $1/2$. The entire inner region has compact spatial closure and uniform gap because $x$ is bounded; the cutoff derivative is harmless there. The modified momentum differs from $\Pi_x$ by $O(\sqrt{1+|\Pi_x|})$, so absorption bounds $|\Pi_x|$ by twice its magnitude plus a constant. Its derivative has at most linear growth. Grönwall, the energy and norm then bound all velocities and positions, contradicting maximality in either direction. No global bound on $p$ or inverse gap was used. This gives the same regular inextendibility as §4.

At first contact $b(a^2)=+1$ the internal left null line reaches $x=-a$ in finite affine parameter. Local Lipschitz continuity gives $1-b(x^2)\le C(x+a)$, hence infinite coordinate time. If $p/(1-b)^2$ were bounded on that inner tail, $(1-b)^{-1}$ would have bounded derivative in $s$ but diverge at a finite point. Thus affine Ricci is unbounded at least along a sequence, enough to exclude regular $C^2$ continuation of **this line** even for tangency. Reflect $x,b$ for first contact $-1$. Do not infer divergence of fixed-frame invariants, global inextendibility on the incomplete side, or achronality for arbitrary walls. The center and full radial domain matter.

For $b=1-\exp(-s^2)$ at unit length, $F_*=\exp(s^2)$ beats every power, $p/(1-b^2)=2s/(1+b)$ is unbounded, but the argument just given applies. The left line is calibrated; $A_*=\int_0^{X_*}2v^2\exp(v^4)dv\sim\exp(X_*^4)/(2X_*)$ by derivative comparison, so integral and mean both diverge negatively. Spatial derivatives through four are polynomial times a rapidly decaying exponential. Although $p(0)=0$, $R_{0313}=p(1)=2\exp(-1)$ in unit lengths on the axis. This positive floor and dilation give simultaneous global frame control.

**P05h.3: supported for $\xi_*>0$ and $C^2$ field and potential.** At the last zero $a_s$ of the shift in squared radius set $Z=|b|^{7/4}$ and on the right $w_\phi=|\phi_*|^{1/\xi_*}$. The angular equation $4(b^2\phi_*')'+\xi_*A\phi_*=0$ indeed yields $(w_\phi Z')'=-\frac{7}{8\xi_*}w_\phi(\phi_*''/\phi_*)Z$ wherever both are nonzero. $Z,Z'$ vanish at $a_s$. Nonzero field there gives regular linear uniqueness. For a simple field zero, with $t_s=s-a_s$, the right side is bounded by $C t_s^{1/\xi_*-1}\sup Z$ on a short right interval. Integration and division by $w_\phi\asymp t_s^{1/\xi_*}$ give $|Z'|\le C\sup Z$, impossible by shrinking the interval. For a double zero $\phi_*''/\phi_*>0$ nearby and the flux starts at zero, forcing $Z'\le0$. If all three field jets through second order vanish, the equatorial equation forces $\mathcal V'(0)=0$. Regular uniqueness gives zero for $a_s>0$. At $a_s=0$ use $M=s^{3/2}\exp(-\int_0^s b(v)^2/(2v)dv)$: $|(M\phi_*')'|\le C M |\phi_*|/s$ by local Lipschitz continuity and bounded equatorial curvature. Since $M\asymp s^{3/2}$, integration gives $|\phi_*'|\le C\sup|\phi_*|$, hence local then global zero. Necessity, not existence for an arbitrary potential. No extension to negative coupling inferred.

## 8. Independent runnable calculation

I ran this original block in isolated JavaScript eval, Bun 1.5.0. Reproduce with `bun -` and the block on stdin. No imports, files or supplied code. Part one takes a local quartic jet at $s=25$, not a global wall: $b=2-3t+t^2-t^3+t^4$, $t=s-25$. Cartan connection matrices have output index first; the antisymmetrized product includes the noncommuting frame correction. The scalar on each coordinate line has degree at most 14 (shift degree eight, two derivatives in curvature). Thus 15-node Lagrange differentiation with denominator $14!$ is exact. Columns are $R,3C^2,E_4,B$; squared axial nodes $0,9,16,25$ give two checks of the quadratic coefficient. At the center of this jet $T=4$, $\mathcal F'=6464$. An initial transpose of the spatial rotation block in my calculation spoiled the Weyl check; the corrected index order below gives the reported result. Part two directly integrates the positive null root minus the axial slope on $[-8,8]$ for the unit chirp, even ramp equal to one through 4, by midpoint quadrature. Columns are half-interval cell count, lateral amplitude, time change divided by amplitude squared. Those rows are floating samples, not bounds. Neither check is a Lean certificate.

```js
{
const v=[0,1,2,3], sum=f=>v.reduce((z,i)=>z+f(i),0n), delta=(i,j)=>BigInt(i===j);
const sg=[-1n,1n,1n,1n],check=ok=>{if(!ok)throw Error('mismatch')};
function geo(X,full){
  const t=sum(i=>X[i]**2n)-25n;
  const b=2n-3n*t+t*t-t**3n+t**4n,p=-3n+2n*t-3n*t*t+4n*t**3n,q=2n-6n*t+12n*t*t;
  const r=i=>p*X[i], dr=(a,i)=>a?p*delta(a,i)+2n*q*X[a]*X[i]:b*dr(1,i);
  function omega(a,i,j,f){
    if(a===0)return i&&j?delta(j,1)*f(i)-delta(i,1)*f(j):0n;
    const m=i+j;return !i!==!j?delta(a,1)*f(m)+delta(m,1)*f(a):0n;
  }
  const O=(a,i,j)=>omega(a,i,j,r);
  function half(a,d,i,j){
    return omega(d,i,j,k=>dr(a,k))+sum(k=>O(a,i,k)*O(d,k,j))+(a?0n:2n*r(d)*O(1,i,j));
  }
  const R=(i,j,a,d)=>half(a,d,i,j)-half(d,a,i,j);
  const ric=(j,d)=>sum(i=>R(i,j,i,d)),S=sum(i=>sg[i]*ric(i,i));
  if(!full)return S;
  const I=sum(i=>sum(j=>sum(a=>sum(d=>sg[i]*sg[j]*sg[a]*sg[d]*R(i,j,a,d)**2n))));
  const J=sum(i=>sum(j=>sg[i]*sg[j]*ric(i,j)**2n));
  check(2n*ric(0,0)+S===-2n*(25n-X[1]**2n)*p*p);
  if(X[1]===5n)check(ric(0,1)===2n*p&&ric(0,0)+ric(1,1)===0n);
  let box=0n;
  for(let axis=1;axis<=3;axis++)for(let h=-7n;h<=7n;h++){
    let a=1n,c=0n,d=0n,den=1n;
    for(let m=-7n;m<=7n;m++)if(m!==h){[a,c,d]=[-m*a,a-m*c,c-m*d];den*=h-m}
    const z=geo(X.map((x,i)=>i===axis?x+h:x),false);
    box+=z*(87178291200n/den)*(axis===1?2n*d*(1n-b*b)-4n*b*r(1)*c:2n*d);
  }
  check(box%87178291200n===0n);
  return [S,3n*I-6n*J+S*S,I-4n*J+S*S,box/87178291200n];
}
const [a,b,c,d]=[[0,3,4],[3,4,0],[4,0,3],[5,0,0]].map(V=>geo([0n,...V.map(BigInt)],true));
const top=v.map(i=>{let z=9n*(d[i]-a[i])-25n*(b[i]-a[i]);
  check(z%3600n===0n&&25n*(c[i]-a[i])-16n*(d[i]-a[i])===-z);return z/3600n});
console.log('equator',a.join(' '),'quadratic',top.join(' '));
check(top.join(' ')==='0 256 0 -25856');
const wall=s=>s/(1+s)-2*Math.sin(Math.PI*s*s/2)**2/(1+s)**3.5;
for(const n of [65536,131072])for(const e of [.125,.0625]){
  let dt=0;
  for(let i=0;i<n;i++){
    const x=(i+.5)*8/n,u=(x-4)/4;
    let f=1,g=0;
    if(u>0){f=1/(1+Math.exp(1/(1-u)-1/u));g=-f*(1-f)*(1/u**2+1/(1-u)**2)/4}
    const B=wall(x*x+(e*f)**2),h=1+(e*g)**2;
    dt+=h/(Math.sqrt(B*B+(1-B*B)*h)+B)-1/(1+wall(x*x));
  }
  console.log(n,e,(16*dt/n/e**2).toFixed(8));
}
}
```

Observed:

```text
equator 426 3163776 -4656 203744 quadratic 0 256 0 -25856
65536 0.125 -0.61938301
65536 0.0625 -0.63914754
131072 0.125 -0.61938301
131072 0.0625 -0.63914754
```
