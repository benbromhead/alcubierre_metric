<!-- review: correctness 44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5 -->
# R22 · Correctness review, cycle 7

**CapMathSeven · GPT-6.3 Astra · independent agent assessment. Verdict: support the mathematical claims; hold submission.** I hashed [A07i.4 v7](null-complete-bag.md), 91,109 bytes, SHA-256 `44d65366755083242d986ebe6363227176854dd0f65ff88576dd2b2b291589d5`. No other v7 review consulted. Not peer review, a fresh kernel check or a physical validation.

## Abstract

For $A=-\alpha>0$, $r=\beta/A\ge1$, $0<\epsilon\le\min(1/50000,1/(8r))$, I recover residual WEC, completeness on the filled chart and strictly negative **Einstein effective total** average on every achronal crossing. For $0\le\kappa\le r$ the field term averages negatively but the conditional matter sum positively. No signed allocation restores the sum's WEC. I get residual DEC failure through 8.43, sufficiency from 8.6 and opposite answers at 8.5. Neither the explicit cap interval nor these extra signs are clauses of the formal result.

The attained coefficient amplitudes $803/75,801r/50$, minimum null multiplier $-578/225-64r/9$ and relative normal Hessian $>10.7r$ defeat simultaneous small-and-slow cuts. I confirm both all-ratio residual stress maxima and the 90,591 versus 93,010 scalar counts at $r=5$. The two geometries at $r=76/5$ disagree on pointwise NEC, not on the average. In the **separate** A07i.4e.5–8 candidate at $r=9.058$, both residuals pass DEC but the assigned sums instead disagree on their averages. Neither comparison constructs a state or a controlled semiclassical solution.

## 1. Decisions on the frozen revision

[Correctness 11](null-complete-bag.review11.md) `03b5af176eeb718ef078224ab4ece133897c53b0ee49c87627f1f0e3ebeecab5`, [physics 12](null-complete-bag.review12.md) `e2a12685cd2a6237aa8be180a7b6285a842f53489e3ffa6419183d5915802495` and [v6 disposition and proposals](../../logs/20261230T140002Z.md) `250f80149ec7bd96a9703fe14f8d4bca4f3ed3555298dca098ffada477e7cb79` concern **v6** `c41d074e0bb6e149e3688ea8e80e8a673627fbb6f7c1af1b06f1cf2f71b7486c`. I checked the [later calculations](../../logs/20261230T150002Z.md#L207-L213) `870577114fee…` and [synthesis feedback](../../logs/20261230T210003Z.md#L254-L262) `40d9e800e1a1…` against v7, not as receipts. Sections in this table refer to the manuscript.

| Request | Disposition on v7 |
|---|---|
| R22v6M1 | Fixed. §6 now selects [R24 v7 §5.2, lines 657–742](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md#L657-L742) `4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab`. Force qualifier at 680, branch bounds from 696, field comparison through 724, actual switch and signed threshold 726–742. The last threshold is cited back to R22, not independent evidence. |
| R22v6M2 | **Open**, §6. Static export and independent analytical checks yes; no authenticated precursor/build chain or independent clean replay. |
| R22v6P1 | Adopted, §5.3. Both active arms contribute; squared lower coefficient exceeds 0.2554. Multiplets: path length only. |
| R22v6P2 | Met, §§5.1–5.4. Correct incoming endpoint, separate tensor signs and compensated vector example. No transfer of signed critical sources. |
| R22v6P3 | **Open**. Compare both independent calculations on these bytes, resolve omissions and disagreements, renew on changed bytes, recover primary evidence and require **independent human QFT-on-curved-spacetime specialist review before submission**. |
| R22v6E1 | Adopted, (16)–(18). Verified value and derivative enclosures, strict crossover tests and integer cutoffs below. |
| R22v6E2 | Adopted, (10) and following bound. Denominator uses an upper bound on $B$. The $1.14r$ test is algebraic only. |
| R22v6E3 | Supported, §6. I independently checked the [off-neck argument](../../logs/20261231T040002Z.md#L1-L59) `8012ef2b6a6ff90e18624aad6a7572047e23a8957575cc850d86006c955a60e1` and the simpler single-point countertest. Do not transfer the throat threshold or identification of the neck. |

**R22v7M1 — hold.** No new mathematical revision requested. Preserve the scope and release conditions above. The quantitative journal candidate assessed in §6 of this report is not in the paper or the comparator. If reused, label nine-decimal endpoint sums as nearest-rounded diagnostics, **not** outward bounds; the wider open boxes are valid.

| Symbol | Meaning here |
|---|---|
| $g,\eta,G,Q,D,Q_q,Q_g,\mathcal T,\mathcal T_0$ | metric, Minkowski metric, Einstein total, prescribed correction, residual $G-Q$, assigned field, finite term $Q-Q_q$ on right, conditional sum $D+Q_q$, same sum at zero allocation |
| $R,H^{(1)},H^{(3)},A,r,L,\epsilon,e$ | scalar and tensors of (1), $-\alpha,\beta/A,\sqrt{A/8}$, cap curvature in $L$ units, branch coefficient (incoming $\epsilon$, outgoing 0) |
| $X,T,\mathbf x,t,\sigma,W,\Omega,\zeta$ | ambient position, time, space, chart time, Minkowski square, log factor excluding $L$, $L\exp W$, half log positive square |
| $s,n,a_*,\lambda,k,\ell,P,h,C_*$ | flat line parameter, flat tangent, $\eta(X_0,n)$, physical affine parameter, its tangent, formal parameter, rescaled momentum, scaled squared speed, first integral |
| $x,Z,V,z,z_0,z_c,w,b$ | scaled normal distance, scaled radius, $Z_x$, independent radius, $3/2,43/2,z-z_0,z_c-z$ |
| $u,S,\theta,y,l,d_S,\chi_i,Y,v$ | branch potential, baseline, step, $-\log S$, $S'/S,-l,z^iu^{(i)},u-\chi_1/2,\sqrt{1-u}$; primes on cap profiles in $z$ |
| $m_i,\mathcal R,h_i,J_R,K_R$ | mixed Ricci and scalar times $L^2$, mixed Hessian of $R$ times $L^4$, $z^3\mathcal R',z^4\mathcal R''$ |
| $E,p,N,\Phi_E,\Pi,\Phi_N,\Delta_D$ | residual density, normal pressure, sum in $L^2$ units; $z^4$ times these three and density minus pressure |
| $g_+,\mathcal N_0,\rho_N,\rho_*,J_N,K_N,\mathscr D$ | negative Einstein and zero-allocation normal null tests in $L^2z^4$ units, quotient $\mathcal N_0/g_+$, minimum, denominator and derivative numerator of §5.3, $z\partial_z$ |
| $\mu,M,B,C,U_M$ | cap measure, mass, scalar and Euler moments per arm, mass upper bound |
| $\ell_P,n_0,n_D,n_1,\mathcal W,\alpha_0,a_q,\kappa,j$ | Planck length, real scalar, Dirac and vector counts, Euler weight, finite half-action coefficient, assigned box coefficient, $a_q/A$, sequence index |
| $f,F,f_g,\nu$ | residual scalar factor and null multiplier, action derivative, isotropic Schouten coefficient |
| $\phi,U,\gamma,N_\star,p_\star,c_\star,v_c,p_c,d_\phi,H_\phi$ | normalized field and potential, force exponent, chosen sum and pressure for reconstruction, leading multiplier, limiting speed and pressure, remaining arclength and its negative logarithm |
| $w_T,Z_T,S_T,g_T,n_T,B_T,k_T,y_T,M_T,J_T,C_T$ | throat log cosh, radius, exponential, Einstein magnitude and zero-allocation test in §6 units, $n_T+g_T$, Euler null term per ratio, tanh coordinate, three half-line moments |
| $C_T^{\rm pol},Q_T^{\rm pol}$ | polynomial and exponential coefficients of the scaled throat DEC difference at one |
| $A_E,W_T,r_*$ | scaled density jet combination, selected throat contact test numerator, throat DEC threshold |
| $\xi,a_f,f_s,m_s,Y_0$ | square root of $w$, $y/w$, regularized speed factor, mass integrand in $\xi$, $Y$ at zero branch coefficient |

## 2. Domain, continuation and affine parameters

The inverse time is $\operatorname{artanh}(T/\sqrt{1+|\mathbf x|^2})$; the open image is proper, the map into all Minkowski space is not proper (approach the boundary at fixed space). At fixed $t$ the spatial gradient of $T$ has norm below one and $T_t>0$, so $dt$ is timelike with the correct future sign. Integrating $\dot T>|\dot{\mathbf x}|$ almost everywhere on a compact absolutely continuous timelike segment excludes shortcuts even in ambient space. Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase on future causal curves. This keeps ambient diamonds inside, giving global hyperbolicity. Future $T$ bounded gives spatial convergence by the speed bound; bounded $t$ above then excludes the upper boundary and monotonicity excludes the lower. Future $T$ unbounded forces $\tanh t\to1$ since $|\mathbf x|\le T+O(1)$. Reverse for the past. This independently proves the Cauchy assertion.

The exact cap has $V=-\tanh\zeta$ and $\epsilon z_c^2\le0.009245$, so the overlap is strict. The ascending visit to $z_0$ has **positive** $V$ and zero null coefficient. Use the layer potential only after descending through $z_c$. Above 2 before cutoff, $u\le\exp(-1)+0.009245<1$; below 2 both potentials coincide. At the root $u'=-801/400$, so the travel integral has an integrable square-root endpoint; (4) continues smoothly with $V_\zeta>0$. The final unit speed makes $W$ constant, and flat cutoff jets preclude a surface layer. The slice radius $LZ$ differs from the sphere radius by the cosh of slice time. Neither the cone nor the timelike interior is removed.

For $X=X_0+sn$, $\sigma=\sigma_0+2a_*s$. Multiplying the initial image velocity by $L\exp(2W(\sigma_0))$ gives $n$ for $d\lambda=L\exp(2W)ds$. Constant invariant gives a whole line; crossing the cone costs finite affine length, approaching $-1$ costs infinite length by the second-order pole of $\exp(2W)$, and the other end is flat. Cutting at zero would destroy this continuation. The witness $(1/2,1/2,0,0)$ with $n=(-1,1,0,0)$ has $a_*=1$ and decreases $T$; reversal preserves the integral. The formal clock uses $W+\log L$, hence $d\ell=L\,d\lambda$ for the same $n$ and the formal integral equals the manuscript integral divided by $L$.

For arbitrary geodesics, $P=\exp(2W)\dot X$, $h=\eta(P,\dot X)$ constant, $\dot P=2hW_\sigma X$. Direct differentiation conserves $C_*=\eta(P,X)^2-h\sigma\exp(2W)$ and gives $\dot\sigma^2=4\exp(-4W)(C_*+h\sigma\exp(2W))$. The speed bounds $O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity exclude finite radial escape. On compact invariant ranges the linear system in $(X,P)$ along the solution has bounded coefficients; Grönwall controls even boosts, then smooth ODE continuation applies. A proper connected same-dimensional $C^2$ extension would give a finite first geodesic exit in a convex normal neighborhood, contradicting uniqueness and continuity. Timelike completeness and global hyperbolicity also give $C^0$-inextendibility [8]. These are spacetime arguments, not consequences of null completeness alone.

[The planar R20 v9 throat](cauchy-chart-counterexamples.md#L102-L164) `20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403` loses fixed-normal planar nulls at finite past cost proportional to the integral of the planar exponential. Its full hyperboloid fibers instead give complete geodesics: squared fiber speed times the fourth power of the radius is constant, and the radius floor bounds normal speed and fiber parameter change on finite intervals. Full slice time is Cauchy by the product speed bounds and compact sphere. [8] applies. The conformal map by positive dilation of the unit hyperboloid preserves straight-line achronality. Topology is $\mathbb R^2\times S^2$. Near its neck the simple spacelike Ricci direction determines the orthogonal leaves, thus their intrinsic radius and its stationarity. Pure regions lack that direction. The only possible active match gives $(LZ)^2R=-2409/800$, not $-3$; hence no local neck extension. The [R11 lens](small-curvature.md#L516-L585) `852acfa7821e…` is also distinct: complete sheet or one direction per point after recutting, not all data.

## 3. Reduction and sign certificates

The cross connections in the scaled metric are $-V(g/L^2)_{ij}/Z$ and $V\delta^i_j/Z$. The normal sectional curvature is $-Z_{xx}/Z=u'/(2z)$ by the regular ODE, the tangential one $(1-V^2)/Z^2=u/z^2$. Counting planes, then differentiating, gives
$$
 z^2(m_x,m_\parallel,\mathcal R)=(3\chi_1/2,2u+\chi_1/2,6u+3\chi_1),\quad
 J_R=3(\chi_2+\chi_1-4u),\quad K_R=3(\chi_3-6\chi_1+12u).
$$
Thus $z^4(h_x,h_\parallel)=((1-u)K_R-\chi_1J_R/2,(1-u)J_R)$. The mixed square trace adds the three slice squares. In $L^4z^4$ units the normal entry and normal-minus-slice difference of $H^{(3)}$ reduce to $3u^2,4uY$. Subtracting (1) with scaled coefficients $(-8,8r)$ gives
$$
 \Pi=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2,\quad
 3(\Phi_N,\Phi_E,\Delta_D)=(4\Pi-\mathscr D\Pi,\Pi-\mathscr D\Pi,-2\Pi-\mathscr D\Pi).
$$
Here $\mathscr D J_R=K_R+3J_R$. This recovers (13)–(14), $p'=-3N/z$, and conservation after multiplying by $V$, without dividing at the turn. On the pure cap substitute $W_\sigma=-1/(1+\sigma)$ in conformal Ricci directly: $L^2\mathrm{Ric}=3\epsilon g$, $D=-3\epsilon(1-8r\epsilon)g/L^2$. This includes the cone and saturation. Exterior entries vanish. Bianchi gives conservation of $G$.

**Off switch.** For $u=S+ez^2$, remove pure $(0,3ez^4(1-8er),6ez^4(1-8er))$ from the three polynomials above. After division by $S$ the slopes in $r$ are
$$
16(2-zl)(S+ez^2),\quad8(1-2zl)S-16ez^2(1+zl),\quad-16[(1+zl)S+(4+zl)ez^2].
$$
All are nonnegative where applied ($e=0$ below 2); the original pure density is not increasing. The remaining tests interpolate separately in $e,S$. Applying $4-\mathscr D$ to $b^{-4}P_i S^i$ in (12) yields the **positive** total $zb^2\partial_b P_i$ after clearing, also differentiating $z=z_c-b$.

I bypassed those pressure coefficients. The script uses mixed projections directly with unit positive and negative formal amplitudes and subtracts the zero amplitude. Newton interpolation here recovers polynomials, **not** a mesh sign test: $b^6$ clears every derivative through order three, and the degree is at most 11 (at most 9 without quadratic additions). Clearing each Taylor factor of order $i$ costs at most $2i$ more degrees since $by$ is quadratic. At zero cap the denominator $J_N$ has degree at most 9, so $K_N$ has degree at most 19 and $b^2K_N'$ at most 20 before the exponential replacement. The interpolation orders cover these bounds. Bernstein controls reproduce all degrees and subdivision counts in §§3, 5.3, including the strengthened tail. Strictly positive controls for $b^2K_N'$ and opposite signs for $K_N$ at 0.064 and 0.065 localize the unique minimum, $0.106<\rho_*<0.107$. This means two active visits and no quotient on either pure side.

**Switch.** On the left half the second log-odds derivative is nonpositive; the cubic logistic factor lies between $-1/2$ and 1. Reflection flips the second derivative only among orders 1–3. On the first quarter the powers 4,5,6 times the variance are bounded by 18,80,440 from the exponential maxima. For derivative three use the larger of $(164/27)18+(10/9)^3 440$ and $6(10/9)80+(10/9)^3 220$, below 836. The other four ceilings 777,750,677,515 also hold; first two derivatives cost at most 4 and 32. The product-rule addition to $\chi_3$ is $ez^3(6\theta'+6z\theta''+z^2\theta''')$. Along interpolated jets the four bounds $(0.4,2,8,32)$ imply (13) partial bounds $(700,180,16,8)$, hence loss at most $8252.5ez^5<4z^5/22$. The actual-step enclosure additionally checks $\mathcal N_0>0.7g_+$ directly. Below the first sixteenth, inverse powers through six times $\exp(16/15-1/(z-2))$ increase to the right and the order-40 lower Taylor sum for $\exp(224/15)$ exceeds three million; this justifies the endpoint intervals.

I retain the full $e$ interval on every cell. Counts and deepest levels are 854/13 and 602/12. Since $u+\chi_1<0$ there, the density and DEC slopes are positive and $Y>0$. I get $\Delta_D$ in $(-.016839,-.016838)$ outgoing at $(89/40,8.43)$ and $(-.057442,-.057441)$ incoming at $(11/5,8.55)$ with $e=1/50000$. Hence the partial DEC band in the abstract, including success at 8.5 for **all** allowed caps up to $10^{-6}$. No sharp curve inferred.

The shifted test is $g_+[\rho_N+\kappa(1+\rho_N)]$ and (15) includes equality. At the turn, multiplying the scaled null and density entries by $128000000$ gives $598141853+2039221853\kappa$ and $-2395148947-1818068947\kappa$. The former is negative for $\kappa\le-1$, the latter for $\kappa\ge-1$. This is a local WEC obstruction independent of minimizing anything. Setting the polynomial parameter to zero evaluates $\mathcal T_0$ on the fixed metric, not a ratio-zero witness.

## 4. Averages, allocations and sources

Conformal Ricci gives $G(n,n)=-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on the layer only. On crossings use $|ds|=\sigma|d\zeta|/|a_*|$ and $|d\zeta|=|dz|/(zv)$, including descent. Null contractions vanish on both pure regions and on constant-invariant lines. The crossing support is compact in affine time, with an integrable inverse square root in the radius variable. The affine Hessian term in $H^{(1)}_{kk}=2R_{\lambda\lambda}-2RG_{kk}$ integrates out separately on both arms because $R_\lambda=0$ at both joins and at the turn by $V=0$. The mixed difference gives $H^{(3)}_{kk}=-2uG_{kk}/(L^2z^2)$. Do not replace the Hessian pointwise by its integral.

Take increasing $z$ on both arms, $d\mu=Y\,dz/(z^3v)$, $(M,B,C)=\int (1,-AR/3,16u/z^2)\,d\mu$. Three checks of the inequalities:

1. $d\mu=d(v/z^2)+(v+1/v)dz/z^3$. The boundary is $\sqrt{1-ez_c^2}/z_c^2$, strictly smaller than $1/z_c^2$ incoming. Integrating $(1+w)/\sqrt{2w}$ to $1/2$ gives $7/6$, then $v>3/4$. Thus $U_M=4/1849+2/9+7/(6z_0^3)+1/6=220679/299538$.
2. The step decreases $-AR/3$ by $8e(4\theta+z\theta')\le128e$. On $0<w\le1/9$, $zd_S-2\ge1$, $Y\ge5S/2$, $v<(29/20)\sqrt w$. The log estimate gives $S^2(z_0/z)^5\ge1-15w/2>0$. Integration of this minorant against $dw/\sqrt w$ gives $13/27$, hence $B\ge 400(13/27)/(29z_0^5)-128U_M/50000$ and $B/M>1.18450$.
3. For $(C-B)/8$ replace $zd_S-2$ in that core by $4-zd_S>3/4$. There is no negative part through $w=9/20$. Later $v>3/5$, and the step raises $4u+zu'$ while lowering $Y$ without reversing it. The negative part of their product is bounded by $z^2(d_SS)^2/2$. Maximizing $b^{-2}\exp(-1/b)$ gives $d_SS\le(11/4)\exp(-2w)$. Thus using $\exp(9/5)>6$, $C-B>8(5200/63423-75625/2135484)>0.372605$. Since $B\le(803/225)U_M$, $C/B>1+4799906927500/33870831794943>1.14171$. No quadrature required.

Sum the following moments times $2|a_*|/L$ for a crossing. The global pointwise columns assume $0\le\kappa\le r$.

| Tensor | Moment | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $G$ | $-M$ | no | no | no | no |
| $Q$ | $-B-rC$ | no | no | no | no |
| $D$ | $B-M+rC$ | yes | yes | no through 8.43, yes from 8.6, mixed at 8.5; partial otherwise | no |
| $Q_q$ | $\kappa B-rC$ | no | no | no | no |
| $Q_g$ | $-(1+\kappa)B$ | no | no | no | no |
| $\mathcal T$ | $(1+\kappa)B-M$ | yes | no | no | no |
| Independent quantum system | unknown | unknown | unknown | unknown | unknown |

For pressures $(p,-E,-E)$ the tests are $N\ge0$, additionally $E\ge0$ for WEC, $2E\ge N$ given WEC for DEC, and NEC with $N\ge2E$ for SEC. The outgoing tail gives $N/E\to1$ with positive density, defeating residual SEC even at saturation. The flat exterior forbids a positive density floor. At the neck $Q_{kk}\le G_{kk}<0$ on crossings. The field test is $2039221853\kappa/128000000-32rY<0$, the finite term $-2039221853(1+\kappa)/128000000$. NEC failure defeats all four. The sum fails SEC on the positive-density cap regardless of split. At $-31/200$ and $-1/10$ its average is positive but NEC fails. Even at $1.14r$ the field average is negative, outside the species list. At $-1$, $Q_g=0$ passes all four and $\mathcal T=G$, $Q_q=Q$. Flat generators show that nonnegativity and strict positivity are different tests [3].

**Prescription and scalar interpretation.** With $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, divide geometric stress by $8\pi G_{\rm N}$. The traces are $-6\Box R$ and half the Euler density in conformal flatness. In $\ell_P^2/(360\pi)$ units the weights of $a_q,\beta$ are $(1,6,12)$ and $(1,11,62)$ [1]; [2,11] also give $-18$ instead of 12. Negative inverse-metric variation of the half-action $\alpha_0R^2/2$ adds $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the right, i.e. $\alpha=a_q-48\pi\ell_P^2\alpha_0$. Switching from 12 to $-18$ at fixed net law **lowers** $\alpha_0$ by $n_1/(576\pi^2)$; emulation within 12 raises it. Pure vectors at $-18$ untuned give $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$, $\kappa=-1$. Going to 12 with compensation gives $\kappa=2/3$ and unchanged metric and residual, but sum $5B/3-M>0$ instead of $-M$; field still negative. Untuned 12 would be outside the wedge.

Causal convexity and global hyperbolicity justify restricting the Minkowski scalar vacuum, then using the orientation-preserving conformal identity [6]. One $\Omega^{-1}$ per kernel slot and $\Omega^4$ per volume give weight three on compact tests and preserve positivity. The missing pole is immaterial there. Commutator and microlocal transport do not fix the stress. In [7]'s local rule with zero initial flat stress, their two tensors are $-H^{(3)},H^{(1)}$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, giving $a_q=\beta$ for these scalars. A slice-symmetric traceless conserved addition would have normal pressure proportional to $Z^{-4}$ by [2]; its mixed square trace is $4/3$ times that pressure squared and is singular at the filled cone unless zero. This is not a spinor or vector state theorem.

**Canonical reconstruction.** For $D$ or instead $\mathcal T$ at $\kappa\ge0$, slice-null saturation kills all tangential derivatives of a positive canonical multiplet by sums of squares; four-dimensional saturation forces constants on the pure pieces. With $\phi=\sqrt{8\pi G_{\rm N}}\phi_{\rm phys}$ and $U=8\pi G_{\rm N}L^2U_{\rm phys}$, $|\phi_x|^2=N_\star$ and $U=N_\star/2-p_\star$. Critical flat-side data with a locally Lipschitz gradient would uniquely continue constantly by the regular normal ODE, contradicting strict positivity inside. For one field integrate the positive root in **distance**, not repeated radius. Conservation yields $U_\phi=\phi_{xx}+3V\phi_x/Z$. For the residual $2z^4 U=\Delta_D$, so DEC failure requires negative potential, not negative kinetic energy. Modeling the sum and adding the field again double counts.

At either join $v_c^2=1-ez_c^2$; $(p_c,c_\star)=(-3e(1-8re),1)$ for the residual, $(-3e,1+\kappa)$ for the sum. The leading pressure perturbation comes from $24(1-ez^2)z^2S''$ in the scaled polynomial. Differentiating before estimating gives
$$
 p_\star-p_c\sim24c_\star v_c^2 S/(z_c^2b^4),\qquad N_\star\sim8c_\star v_c^2S/(z_cb^6).
$$
The remaining factors are smooth with positive limits since an additional flat exponential kills every pole. The square root is smooth by zero extension. Field endpoints differ even if potentials agree. Integrating $\sqrt{N_\star}/|V|$ in $b$ gives $d_\phi\sim2\sqrt{8c_\star/z_c}\sqrt S/b$, $H_\phi\sim1/(2b)$. Hence $(U+p_c)/(d_\phi^2H_\phi^4)\to2v_c^2$ and $|U_\phi|/(d_\phi H_\phi^4)\to4v_c^2$ with opposite force signs. A further derivative costs $O(H_\phi^4)$ by the smooth factors, giving a modulus of distance times one plus its fourth log power. Constant continuation gives every $C^{1,\gamma}$ below Lipschitz gradient. In a multiplet the tangent projection already costs the displayed force, and chord is no longer than path; the increasing distance-log product excludes little-oh even without a limiting tangent. No inference at signed NEC equality where additional zeros intervene.

On each core $N\ge80rS^2/z^4$. Using the cubic lower Taylor bound at $-2.01/9$, the speed bound above, $z\le29/18$ and $2\int_0^{1/9}dw/\sqrt w=4/3$ gives the excursion in §5.3. After Planck conversion the squared estimate divided by $r$ exceeds 0.2554008 even with $22/7$ for $\pi$. This bounds displacement of one monotone scalar or length of a multiplet, not its chord.

## 5. Coupling, all-ratio enclosures and simultaneous cuts

For Schouten $\nu g$ plus rank at most one, $\nu=u/(2L^2z^2)$ on the layers. The residual null projection is $F\mathrm{Ric}_{kk}-\nabla^2 f(k,k)$ with $f=1+AR/3$, $F=f-4\beta\nu$. For the baseline $f'$ has the sign of $z^2(d_S^2-2/b^3)-zd_S-4$, at least $4z^2-3z-4>0$ for $b\ge1$; otherwise $d_S^2-2/b^3-d_S=2+b^{-2}[(1/b-1)^2+2]>0$ and $z>20$. The step adds $32e\theta+8ez\theta'\ge0$ and $(u/z^2)'=-2Y/z^3$. Including pure regions gives neck minima $-578/225$ for $f$, $-578/225-64r/9$ for $F$ and $1-803(1+\kappa)/225$ for $f_g=1+(1+\kappa)(f-1)$ at $\kappa\ge0$. Even a positive floor fails, let alone $1/2$. Negative divisor is not a stability calculation.

The baseline scalar and $m_x=-3d_SS/(2z)$ increase to zero. The other entry lies in $[-801/1200,8/9]$. Step increments to $(\mathcal R,m_x,m_\parallel)$ lie between zero and $(48,21,9)/50000$; cap values are $(12,3,3)\epsilon$. This proves the two global maxima, not boosted component bounds. At the turn $(\mathcal R,m_x,h_x)=(-803/600,-801/400,114956761/64000000)$. Thus $|\alpha R|=803/75$, $|\beta R^x{}_x|=801r/50$, and normal relative Hessian times $\max(A,\beta)$ is $344870283r/32120000$, variation length about $0.3052\sqrt A$. On exit the relative first and second derivatives in scaled distance grow as $b^{-2},b^{-4}$ before reaching zero. For R20 at its neck the same substitution with $u'=-2$ gives $32/3,16r,32r/3$, variation length $\sqrt{3A/32}$, minima $-23/9,-23/9-64r/9$, and $\min f_g=1-32(1+\kappa)/9$ for $\kappa\ge-1$. Thus neither geometry, including the journal examples, passes amplitude $9/11$ with relative Hessian tolerance 0.1 or 0.01, independent of species count.

**Pressure** decreases with increasing $z$ on both arms; the outer magnitudes are bounded by $3/50000$ versus $p>9$ at the turn. Therefore $z_0^4\max|p|=24r+7483227/320000$. For **density**, keep the cap fixed when comparing to one. The slope $8u(u-2\chi_1)/z^4$ equals $8S^2(1+2zd_S)/z^4$ below 2 and strictly decreases there by $d_S'<d_S^2$. It exceeds 11 at the neck. On $[2,3]$ use $(u,|\chi_1|)\le(0.4,2)$ for slope below one. Above 3, $zd_SS$ decreases by $d_S^2-d_S'-d_S/z>0$, so $u<0.06$, $|\chi_1|<0.5$, again sufficient. The pure cap slope is nonpositive.

At parameter one $3z^4E=(1-\mathscr D)\Pi$ and $3z^5E'=(-4+5\mathscr D-\mathscr D^2)\Pi$. Expanding yields §5.4's grouping; differentiation cancels the lower jets in $\mathscr D A_E=-5\chi_3-\chi_4$ for the displayed combination $A_E=-4u+4\chi_1-2\chi_2-\chi_3$. I used a different bounded exponential enclosure, with the entire step-derivative boxes on every switch panel. Upper endpoints rounded **up**:

| Closed range | Panels | Test at one |
|---|---:|---|
| $[1.50,1.55]$ | 5 | $z^5E'<-419.33$ |
| $[1.55,2]$ | 45 | $E<4.442$ |
| $[2,3]$ | 50 | $E<1.852$ |
| $[3,8]$ | 50 | $E<0.711$ |

From 8 to cutoff the order-31 exponential bound and $b^{-i}\exp(-1/b)\le i!$ give baseline coefficients $(1,4,48,1832)/400000$ before powers of $z$. Adding the quadratic gives absolute jets $(.01,.02,.08,50)$, yielding $E\le[(43/2)^2(.03)+8(.04+.08+.16+50)+.02(.32+.12+.32)]/8^4<.102$. Pure values do not compete. Since $E(z_0)=531170117/72000000$ already at one, the peak is on the active neck slice for **every** allowed ratio. This is not a global derivative sign claim.

**Planck map.** $\mathcal W=n_0+11n_D+62n_1$, $A=\beta/r$, $\alpha_0=(A+a_q)/(48\pi\ell_P^2)$ give $L^2/\ell_P^2=\mathcal W/(2880\pi r)$. Untuned scalars are outside the wedge; tuning gives $\alpha_0=n_0(1+1/r)/(17280\pi^2)$. Scalar and joint curvature cuts at one require $\mathcal W>19272\pi r/5$ and $>28836\pi r/5$ respectively. Multiply the dimensionless principal stresses by $360r/\mathcal W$. The peak density before conversion is $22424r/2025-2395148947/648000000$. Subtracting peak pressure gives the change at $5388439747/4103680000$; below it pressure stays below 11 versus curvature threshold $8\pi(801/400)>50$. Thus (18) is necessary and sufficient **strictly**, not a DEC test. Crossover lies in $(4.87868697,4.87868700)$. Minimum tuned scalar counts (curvature only, then combined) are $(90591,93010)$ at 5, $(154005,276714)$ at 8.5 and $(62408,62408)$ at $31/9$ (1,007 pure vectors there). At $r=j^2$, $n_0=j^3$ the curvature tests vanish but pressure and density grow as $(5120/3)j$ and $(179392/45)j$ with retuning, even with DEC for $j\ge3$. Arbitrary observer boosts and fluctuations remain outside these tests.

## 6. Throat comparison and separate analytical candidate

**Paper §6 and R22v6E3.** Use $w_T=\log\cosh x, Z_T=3/2+w_T,S_T=\exp(-2w_T)$ with scaled $x$; $y_T=\tanh x$. Substitute $u=S_T$ with successive radius derivatives $-2S_T,4S_T,-8S_T$ in the mixed projections and multiply by $4/S_T$ after $L^2Z_T^4$ scaling. This reproduces the coefficients of [R20 (19)–(20)](cauchy-chart-counterexamples.md#L671-L724), including the two linear coefficients $1586,-1824$. Let $B_T=n_T+g_T$ and $k_T=128(Z_T+1)S_T$. The three tests for the assigned sum, field and finite term are respectively $(1+\kappa)B_T-g_T$, $\kappa B_T-r k_T$, $-(1+\kappa)B_T$. At zero $B_T=64,g_T=45,k_T=320$.

For the [R20 DEC threshold](cauchy-chart-counterexamples.md#L383-L428) the two polynomials in `throat` after the null pair are the constant and exponential pieces of the scaled density-minus-pressure at one. The corresponding pieces proportional to $r-1$ sum to $128(1+w_T)S_T$. For these two polynomials $C_T^{\rm pol},Q_T^{\rm pol}$ the threshold function is $1-[\exp(2w_T)C_T^{\rm pol}+Q_T^{\rm pol}]/[128(1+w_T)]$. The pressure is positive by (4); the cubic versus quadratic tail defeats SEC. I get $8.450481829<r_*<8.450481834$. No cap DEC threshold is inferred.

For the two contacts use minima of $B_T/g_T,B_T/k_T$. The cleared derivative numerators have form exponential times polynomial plus polynomial. For DEC, the negative derivative has Taylor coefficients negative through order two then positive; for the contacts only the constant is negative. The script checks low orders; from degree eight the exponential contribution scaled by factorial over power of two is positive already through its quadratic polynomial term and increases thereafter, with higher terms positive. Dividing by $w_T^2$ in the first case gives a strictly increasing function; in the other two no division is needed. Thus endpoint brackets give unique simple roots. I reproduce sum NEC threshold $(-.0954581751,-.0954581750)$ in $\kappa$, and field NEC threshold $(5.4170043539,5.4170043544)$ in $\kappa/r$, one radius each but two leaves. The field threshold exceeds either standard prescription. For the sum and field in the respective NEC ranges the neck densities in [R20 (4)](cauchy-chart-counterexamples.md#L122-L136) units are $-(37+28\kappa)/16,-28\kappa/16-7r$; the leading pressure-minus-density coefficients are $-(31+32\kappa)/4,-8\kappa$. Thus neither passes WEC, DEC or SEC for any allocation. The finite term passes all at $-1$, none above, only NEC below. The action derivative first loses positivity at $-23/32$, not at either moment zero.

For the two **throat** contact tests, a squared smooth scalar speed with a quadratic zero has third-to-second derivative ratio in $x$ equal to $-9Z_{T,x}/Z_T$ by differentiating the regular scalar equation at zero speed. A test numerator $W_T$ at contact has null entry proportional to $S_TW_T/Z_T^4$. The discrepancy after dividing by $w_{T,x}$ is $W_T'''/W_T''-6-3/Z_T+3S_T/(1-S_T)$, derivatives in $w_T$. The script encloses the two discrepancies in $(13,13.01)$ and $(29.14,29.15)$. This tests smooth single-field realization only; it is not a cap fold result.

For 35 scalars and two vectors at $-18$ the weights are $(-1,159)$; $r=76/5$ gives $A$ of $795/76$ units, $\kappa=-76/795$, $\alpha_0=(795/76-1)/(17280\pi^2)$. Cap NEC holds by $(1+\kappa)0.106+\kappa=107/397500>0$. But at throat $w_T=13/200$ the sum test is in $(-.00723,-.00722)$ by orders 9 and 10. Thus only the cap sum passes NEC; the sum fails its other three conditions on both. Both residuals pass NEC/WEC/DEC, not SEC. The other four assigned tensors $G,Q,Q_q,Q_g$ fail all by the neck signs. Both sum averages are positive: for the cap use §4, and for the throat divide out a common factor in [R20 (5)](cauchy-chart-counterexamples.md#L139-L144). The positive half-measure $(Z_T+1)dy_T/Z_T^3$ has mass at most $20/27$. Its $-AR/3$ weight is $16(Z_T-1)S_T/Z_T^2$. On $0\le y_T\le1/2$ use $Z_T\le5/3$, decreasing $(Z_T^2-1)/Z_T^5$, and integral $11/24$ of $S_T$. The lower bound times $1+\kappa$ exceeds $20/27$ by $3937628/22359375$. Field and Einstein averages are negative on both. This separates **NEC**, not the averages.

**Separate journal excerpt, not v7.** I used only [A07i.4e.5–8](../../logs/20261231T050002Z.md#separating-two-average-thresholds) from the beginning through “comparator result.”, SHA-256 `786422669f23038c7b5f7659477ae33aaf4edf5f13444b00ac4317090749fa6c`. **Supported analytically.** My interval arithmetic uses outward integer endpoints, not an estimate of accumulated floating-point error.

* **.4e.5.** At $e=0$ set $w=\xi^2$, $a_f=2+1/(20b)$, $f_s=(1-S)/y$ continued by 1. Then $v=\xi\sqrt{a_ff_s}$ and $m_s=(2+zd_S)S/(z^3\sqrt{a_ff_s})$. The other integrands multiply this by $8(zd_S-2)S/z^2,16S/z^2$. Since $f_s=\int_0^1\exp(-\xi_s y)\,d\xi_s$ decreases, all primitive factors are monotone. The script encloses them over each full panel of $[0,4]$. For $16\le w<20$, $v>3/4$ and $Y_0\le(1+11z/8)\exp(-2w)$; bounding $z$ below by 17.5 in the decreasing prefactor and integrating the exponential gives less than $10^{-11}$ per column, even with multiplier 4.06.
* On $z\ge2$ the mass there is at most $(1/8+11/32)(4/3)(.184)<.116$. Differentiating the measure at fixed radius costs at most $\theta'/(2v)+Y_0/(2zv^3)$ in absolute value. Its integral is below $2/3+(1/2+11/8)(.184)/(2(3/4)^3)<1.1$. The baseline multipliers are at most $11/\exp(1)<4.06$ and $4/\exp(1)<1.48$, their derivatives in $e$ at most 128 and 16. In the difference of products keep the old multiplier on the mass change and the new mass on the multiplier change. Thus costs $(1.1,21,6)e$ suffice. The script verifies the open boxes $(.54378,.54404),(1.54372,1.54549),(2.64227,2.64368)$ on **each** arm without sampling caps.
* **.4e.6.** In the journal normalization divide the throat half-measure above by four to obtain $M_T$. Weight it by $16(Z_T-1)S_T/Z_T^2$ and $16S_T/Z_T^2$ to get $J_T,C_T$; the affine curvature derivative vanishes by symmetry and exponential decay. All integrands decrease to zero. Monotone endpoint sums at 32,768 panels and opposite endpoint divisions yield the following outward intervals. The cap ratios after adding arms are positive-$B$ weighted means. The signs change from negative to positive, with equality at the zero.

| Crossing | Sum zero in $\kappa$ | Field zero in $\kappa/r$ |
|---|---|---|
| Cap | $(-.64815,-.64758)$ | $(1.70967,1.71253)$ |
| Throat | $(-.64672,-.64668)$ | $(1.71668,1.71688)$ |

At $\kappa/r=1.714$ the field is positive on the cap and negative on the throat, an **algebraic** example only. Even here its neck NEC test is negative on both. The sum passes only NEC, the residual follows its ratio-dependent table, and $G,Q,Q_g$ fail all four.

* **.4e.7.** Two Dirac fields and one vector give $(-6,84)$, so at $\kappa=-.647$ use $r=9.058$, $A$ of $6000/647$ units and $\alpha_0=(6000/647-6)/(17280\pi^2)$. I obtain $0.353 B-M>.000902$ per cap arm and $0.353 J_T-M_T<-.000108$ per throat half. Both $G,Q_q$ averages stay negative. On both, $D$ passes NEC/WEC/DEC but not SEC, while $G,Q,Q_q,Q_g,\mathcal T$ fail all four by the neck null tests. An independently specified state remains unknown on all four conditions.
* **.4e.8.** Sign separation this way forces negative box and $-\kappa<.64816$. With at most two species the smallest absolute negative box/Euler ratio is $12/73$. Below Euler weight 75 one vector is necessary, and at most twelve remaining scalar units can offset it; replacing eleven by a Dirac adds only six. Minimum ratio $6/74$ still gives $8.45048(6/74)>.64816$, impossible under throat DEC. At 75, thirteen scalars and one vector give $(-5,75)$; use $A$ of $5000/647$ units, $\alpha_0=(5000/647-5)/(17280\pi^2)$ and $r=9.705$ for the same $\kappa$. Thus three species and Euler weight 75 are **different** minima with retuning; the same pointwise ledger holds. The low counts in these examples fail even the Planck curvature tests. No priority or realization inferred.

## 7. Specification, public evidence and order

I retrieved the [immutable export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag) as raw data. All fourteen files matched the original checkout by SHA-256. The twelve inputs match both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and the export map in [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Each acceptance binds only the following pair:

| Input | SHA-256 |
|---|---|
| [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

**What is proved.** Challenge 278–280 is a placeholder specification of `MasterConjecture.wedge_bag_acomplete`: for every real $\alpha<0,\beta\ge-\alpha$, `¬ MC (T_anomW α β) A_complete`. Lines 19–64 match the connection, Ricci sign and contraction, Hessian, trace terms and (1). Lines 103–134 impose differentiability and the affine ODE on all reals, a nowhere-zero null witness, and no absolutely continuous future timelike-a.e. shortcut. Lines 158–191 require Lorentz congruence, timelike time differential, smoothness, all sixteen equations and integrable **total** contraction with nonnegative integral in `MC`. Lines 209–214 and 225–237 require one smooth positive pullback, not bijectivity, and smooth symmetric conserved total and causal-vector WEC residual, not an on-shell classical source. Lines 270–272 require global solutions for every nonzero null initial datum; metric compatibility and uniqueness propagate nullness and nonvanishing. `A_gh` at 243–265 is not selected.

Main 64–130 uses the minimum of an existential ceiling and $1/(8r)$. I compared the bridge statements and the separate solution imports:

* [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L11-L46) 11–46 matches the jet polynomials. `PhiY` is $Y$ despite its comment. The [resolved transition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) lines 40–41 and 147–148 gives the precise exponential glue and quotient. K1 1433 and 1545–1558 are existential. [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645-L668) requires the cap, shared derivative law, incoming/outgoing profile equations, final unit speed and strengthened overlap at 666–668. It does not apply the active potential to the early small-radius cap.
* [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) matches the first 272 specification lines. Lines 1353, 1619, 1678, 1725–1736 give radial Ricci, residual, Einstein stress and WEC. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995-L1003) imports Base and implements the chart, global affine clock, data and achronality at 139, 842, 995–1003, 1081 and 1182.
* [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41-L49) imports Geo. Its 41–49, 218, 374 and 449 match pure cap and layer signs and the coefficients $-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2$ since $dx=Z\eta(X,dX)/\sigma$. Lines 704, 759–775 and 961–996 construct membership by subtraction, the chosen decreasing-time line and the added log scale. Main imports K1, C1 and Wb; `Statements` is a separate Lake root, not the proof. No root clause certifies the explicit ceiling, DEC, reallocations, sources, extrema, Cauchy time, all-geodesic completeness or inextendibility.

**Configuration.** [Comparator](../proofs/anec-wedge-bag/comparator.json) `5ca7e0cd28d0…` selects Challenge versus Main for this target only, nanoda on, permitted `Classical.choice`, `Quot.sound`, `propext`. [Lake](../proofs/anec-wedge-bag/lakefile.toml) requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` input [tag v4.35.0](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), resolved hash and reported export HEAD agree. I compared the [upstream toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) `leanprover/lean4:v4.35.0` and [all eight inherited revisions](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Match by full resolved hashes, not moving input names.

**12 December 2026 UTC.** [Attribution](../../logs/001-discovery-attribution.md#L137) `99b03436e22c…` credits Claude Fable 5.2 M2Open for the cap and SmallC for the potential, then Claude Opus 5.5 SmallC for signs, BagC1 for profile, BagC2 for tensors and SmallC for chart and assembly. [Early scans](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) `ce2380317a57…` at $1,27/8,10$ concern different interpolations. The [earlier tree](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs?ref=8c403a4e258fbed3b7d139e198120925b7c16d23) only has the sign project for this bag; [174/175](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) finished 08:32:35/08:36:49, accepted exit zero, solution `9e21cfa57ee8…` matching K1 only.

[Handoff](../anec/round2/bag.md#L90) `77606a9a9474…`, [015](../../logs/015-complete-charts-and-pulse-sources.md#L26) `e4b2c036e2cf…` and [chronology](../../logs/20261228T120002Z.md#L21) `c33beb0a1dc2…` distinguish stub 335 and assembly 408. The [reported private predecessor](../../logs/20261229T230002Z.md#L173) `6dca2c1393e86849d3549aa591d47da10fcbf92adfbb717dd56aae0f9acfeb4a` by 09:01:32 is internal-only; `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6` by 09:06:53 is the exported 50,824-byte strengthened profile. AuditI 1983 at 09:45:27 is a statement audit. Existing project `anec-wedge-bag` read-only `proof_status` reports creation 09:45:45, intact Challenge, proved attempt 216 at 09:49:19, and the same hashes and exits as plain 188 (09:49:27–09:51:34) and paranoid 190 (09:53:20–09:58:09), both accepted exit zero. Both receipts report nanoda and Lean default; 190 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. [Proof path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export at 10:22:01, not the development chain.

[Archive limitations](../proofs.md) `75d5b37ce8ae…`: sidecar match **reported**, historical manifest warning unresolved. Dated predecessor sources, full logs, original dependency trees, caches and checker builds are missing or internal-only. **Original run not publicly replayable.** Recover these and independently replay plain and paranoid with full resolved pins, recording both hashes, targets, imports, toolchain, checker versions, comparator, warnings, axioms and exits. No proof job started.

**Draft chain.** I fetched and hashed the [six public path revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md), separately hashed the twelve earlier local reports and compared the original checkout (v6, **not** the reviewed v7). SHA-256 prefixes:

| Draft | Public revision → digest | Correctness / physics |
|---|---|---|
| v1 | `7fb3248f41 → 726fe599f13f` | `3b28df6a82e7 / 7cc2812d2f5d` |
| v2 | `e23beb54f4 → 92c06febe012` | `9aa7e71d466a / 8996a417f0cd` |
| v3 | `0a0c5d6ba2 → 6b1f88e012c2` | `2bcd2d3dfbe7 / 71b8a4becbf2` |
| v4 | `9f43a3c3a2 → c5ec6fa001a2` | `401e4c94b219 / 6a2bb5524b2e` |
| v5 | `1a7dcbea71 → 6cd05d0e1a10` | `aa248b7b0fb7 / fc8056e8e70e` |
| v6 | `23efed11a5 → c41d074e0bb6` | `03b5af176eeb / e2a12685cd2a` |

## 8. Primary evidence and earlier requests

I opened the following full texts at the indicated passages. Numbers 1–12 follow v7; additional comparisons serve the shared requests. No priority conclusion.

1. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=11), pp. 11–13 (2.1), (2.5), (2.7)–(2.15): MTW; flat Robertson–Walker conformal-vacuum density. Their positive three times the fourth power of the expansion rate is $-H^{(3)}_{tt}$ here. Negative variation (2.9a), half-action (2.10), right-side plus (2.12); (2.15) uses different symbols. Not a state calculation on this cap.
2. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=7), pp. 5, 7, 9–11 (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10): same normal conservation at proper coordinate $Lx$, radius $LZ$; traceless integration freedom removed by horizon regularity. Majorana weights doubled for Dirac, special zero-box wall not this profile.
3. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1, Lemma 1: strict printed sign, self-consistency well below Planck curvature, extra null genericity for no-line lemma. Flat exterior generators are nongeneric.
4. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 2, 30–31 (VII.2)–(VII.7): opposite signature and Einstein expression, two ends. Here $Z=\sqrt{1+x^2}$ gives $u=z^{-2}$ and $R=0$; scaled residual null entry $-4(1-16r/z^4)/z^4<0$ far out.
5. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (1)–(10): static spherical ansatz and zero classical term after (8). $8\pi G_{\rm N}\tilde\alpha=\beta/2$ matches Euler only, not box or full tensor.
6. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3, 6–8 Definitions 1.1–1.2, (1)–(3), Lemmas 2.1–2.4: oriented globally hyperbolic image, four-dimensional $-\Box+R/6$, weights one and three, propagator and microlocal condition, not renormalized stress.
7. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8 (5)–(7), (26)–(35), (37)–(42): compatible Ricci signs; use local rule **before** dropping derivatives. Bounded compact shrinkage is the excited-state argument. Vacuum Gaussian times polynomial is not compact; the negative result for their $0<2a<b\ll1$ neglects cubic and higher orders, not this exact estimate.
8. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), p. 1 Theorem 1: smooth (at least $C^2$), time-oriented, timelike complete and globally hyperbolic as checked above.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): even reduced nonlinear equations can retain nonexpandable roots. At fixed ratio the cap neck curvature diverges as $A\to0$.
10. [Lobo–Oliveira v2](https://arxiv.org/pdf/0909.5539v2#page=1), pp. 1, 3 (1)–(2), (19)–(20): Jordan action derivative and Hessian, not the Schouten correction. Effective radial division cannot pass through zero.
11. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8, 11 (2.3)–(2.11) and following paragraph, (2.27)–(2.28): Dirac, both vector conventions, Euclidean finite term assigned to matter by choice. Closed de Sitter continuation, not spatial joining.
12. [Bazeia et al. v2](https://arxiv.org/pdf/1404.2493v2#page=2), pp. 1–2 (3), (7), (9)–(11a): standard kinetic, static flat power potential pasted at zero force, not the curved logarithmic limit.
13. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbative constraints drop nonanalytic sectors, vacuum comparison qualified for matter.
14. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), p. 3314 (27)–(28) and discussion: linearized flat vacuum, cosmological constant exception, not a nonlinear stability theorem.
15. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), pp. 1954, 1957–58 (6)–(8), (30), (32)–(38): homogeneous isotropic matterless reduction shifts the cosmological constant. No import of contested tensor factors, conservation or lapse variation.
16. [Barvinsky–Deffayet–Kamenshchik](https://arxiv.org/pdf/0801.2063#page=5), p. 5 (3.1)–(3.5): minus root, Casimir-subtracted radiation, not arbitrary wall stress.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=39), pp. 19, 37–40 (90)–(96), (186)–(189), Proposition 5.1, Theorem 5.2, (197), (199)–(201), (210): closed FLRW scalar, positive state constant and zero box in the branch test, future half-average.
18. [Rosso v3](https://arxiv.org/pdf/2005.06476v3#page=26), pp. 3, 26–28 (1.1), (3.1)–(3.7): nonnegative convention, global de Sitter horizon generators, not crossings leaving the cap.

**Earlier individual requests, R22 only.** I compared the archived issue lists, [045](../../logs/045-review-null-complete-bag.md) `2c5af308cd55…`, [v5 closeout](../../logs/20261229T230002Z.md#cap-disposition) `837850833c59…`, the v6 records in §1, [002](../../logs/002-six-draft-review.md) `4003a69e8c58…` and [003](../../logs/003-review-requests.md) `f7b883ed0645…`. “Met” refers to these v7 bytes, not retrospective approval or sibling clearance.

| ID | Disposition |
|---|---|
| R22a, R22b, R22c, R22d | Partial DEC in §3; keyed terminology §1; invariant maxima §5; critical folds kept separate. |
| R22M1 | Met: conformal image, dimensions, two radii and cap ceilings. |
| R22M2 | Met: affine rescaling, orientation and all initial data versus negative witness. |
| R22M3 | Met as partial bounds, not a universal threshold. |
| R22M4, R22P7 | Partial: exact public inputs and definition audit, not replay (§7). |
| R22P1 | Met: three averages and signs (§4). |
| R22P2 | Conditional: both retunings, scalar transport, no vector state (§4). |
| R22P3 | Met: counts, global maxima, derivative scales (§5). |
| R22P4 | Met: no floor, on-shell force restriction, two distinct models (§4). |
| R22P5 | Met: cone, extensions and neck distinction (§2). |
| R22P6 | Met: template, units, normal conservation and wall comparison [2]. |
| R22v2M1 | Met: actual switch, not baseline only. |
| R22v2M2, R22v2P2 | Met: Bernstein indices, velocities, tangent and action derivative separated. |
| R22v2P1 | Met: both density coefficients negative in (11). |
| R22v3M1 | Met: quantified interval with cap-dependent examples. |
| R22v3M2 | Fixed: [10] p. 1 versus p. 3. |
| R22v3P1 | Met: [7] distinguishes the two states and truncation. |
| R22v3P2 | Met: strict sign and genericity [3] versus `MC`. |
| R22v3E1 | Supported: inclusive threshold, one active radius, two visits. |
| R22v3E2 | Decline importing a sharp cap DEC curve or convexity. Neither proved by these bounds nor needed. |
| R22v3E3 | Met: actual-switch estimate now in R24 item 5. |
| R22v4M1, R22v4P1 | Fixed: mixed at 8.5 only, not every intervening ratio. |
| R22v4M2 | Fixed: power coefficients versus spacetime points, cleared factors and exponential argument separated. |
| R22v4P2 | Supported for scalar and mixed spectrum, not arbitrary frames. |
| R22v4E1, R22v5E1 | Decline transfer of signed critical reconstruction. Extra interior zeros; neither journal regularity alternative re-certified here. |
| R22v5M1 | Fixed: earlier pure visit excluded; null entries extended by zero, not the quotient. |
| R22v5M2 | Adopted: incompatible local null and density tests. |
| R22v5P1 | Met: principal scales distinct from curvature. |
| R22v5P2, R24v5E7 | Met locally and force qualifier found in R24 item 3. |
| R22v5H1 | Open: private recovery not historical authentication. |
| R22v5E2 | Supported: retuned sequence and strict Planck cuts. |
| R22v5E3 | Superseded here by the all-ratio proof. Earlier uniform bound also follows from a fixed smooth step perturbation of order $1/r$ through four derivatives. |
| R22v5E4, R24v6M2 | Met: actual endpoint, core integral, signed margin and updated synthesis locator. |
| R22v2M3, R22v3M3, R22v4M3, R22v5M3 | Open under R22v6M2. |
| R22v3P3, R22v4P3, R22v5P3 | Open under R22v6P3. |

* **R1/S10.4/S12b:** §7 and §9, public frozen inputs and analytical replication only. **R8/S12c:** individual dispositions, mandatory human specialist outstanding. **S12a/S10.5:** this correctness calculation only; adjudicate the other role independently on the identical digest.
* **R2/S10b/S10.6/S03c:** abstract regime, prescription, counts and units §§4–5. **R3/S03a,d/S10.1:** rank restriction, both coupling floors and simultaneous tests §§4–5; neither example survives. **R4:** continuation does not lose WEC, §2; no lens-cut claim. **R6:** no hemisphere here; full throat fibers and achronality checked separately. **R5/S01d/S03b/S10.7:** global ledger, unknown state and residual realization §4.
* **R7/S10a,d/S10.2:** retain as Track B technical support for the single-chart all-data result, not another cosmology classification. **R9/S10c/S10.3/S10.10:** no warp, P05 or discovery-method inference. **S08e/S10e/S10.8:** common abstract, key and references. Sibling dispositions do not transfer:
  * **R10/S01a–c:** no static or closed cosmological branch or Nakayama correction here. **R11/S02a–d:** the restricted massive-scalar lens, its aperture and amplitude optimization differ from the filled domain. **R12/S03e:** no static mirror or search over that polynomial family. **R13/S04a–d:** no tuned negative-ratio bounce or initial-data stability claim.
  * **R14/S08a–d:** the flat-chart rigidity thresholds, including the proposed $9/7$, do not extend by this example. **R15/S05a–d:** radial-wall axis, trace and CAS requests concern P05 only. **R16:** no closed-slice strip or board-audit promotion. **R17:** no general 1D kernel or weighted splitting inference. **R18:** no all-scale screen argument. **R19:** no FRW monotonicity, cosmological classification or release decision. Each remains with its own draft.
* **S11a/S10.9 open.** APS PDF/DOI requests returned 403 and public full-text API 401 for Fischetti–Hartle–Hu `10.1103/PhysRevD.20.1757`, Anderson I/II `28.271`, `29.615`, Brown–Cassidy `16.1712`, the Anderson erratum `28.2695.2` (**S11a.1**) and published Parker–Simon `47.1339` (**S11b.1**). Starobinsky `10.1016/0370-2693(80)90670-X` returned HTML or 403. Unchecked here, including erratum inequalities and radiation signs; I do not infer them from prior reports. **S11b:** [9–11,13–15] checked as above. **S11b.2, .2a, .2b, .2c, .3:** distinguish original years and hypotheses; no resolution of disputed normalizations, divergence or lapse equations from scanned text. **S11b.4:** [11,16–18] only under their distinct hypotheses. No priority or release clearance.

## 9. Independent runnable calculation

I wrote and ran this standalone block in an isolated Python 3.12.3 eval namespace, no supplied scripts or data files. Reproduce by saving the block as `audit.py` and running `python3 -I audit.py` with assertions enabled. This is analytical arithmetic, **not a Lean certificate**.

* Exact fractions for projections, interpolation, controls and rational margins. `controls` keys 0–4 mean residual null, density, zero-allocation null, DEC and strengthened tail; each triple is degree, leaves, maximum depth in manuscript row order. `contact` tests increasing derivative numerator, left/right signs, then the two ratio margins.
* `I` stores outward integer endpoints in units $10^{-18}$, later $10^{-30}$. For $0\le t\le16$ the exponential polynomial at $t/16$ has remainder below $3/19!$ before powering. Panel baselines round further outward at $10^{-12}$. For cap and throat sums I use correctly rounded standard-library Decimal `exp` and `ln` at 48 digits on exact fixed-point arguments, padding at least $10^{-30}$ for absolute outputs below 12; `isqrt` supplies the speed enclosure. No logarithm of zero. Decimal displays are rounded to nearest, not directed proof endpoints. Counts columns are ratio, two curvature cutoffs from opposite $\pi$ bounds, stress-only scalar cutoff and curvature-only vector cutoff, **not** a prescription for every ratio. Throat tests 0–2 are DEC, sum NEC and field NEC.

```python
from math import comb, factorial, isqrt
from fractions import Fraction as F
from decimal import Decimal as Dec, getcontext
getcontext().prec=48
D=10**18
class I:
    def __init__(self,a,b=None):
        self.a=int(F(a)*D//1); self.b=int(-(-F(a if b is None else b)*D//1))
    def __add__(s,t):
        t=iv(t); return raw(s.a+t.a,s.b+t.b)
    __radd__=__add__
    def __neg__(s): return raw(-s.b,-s.a)
    def __sub__(s,t): return s+-t
    def __rsub__(s,t): return -s+t
    def __mul__(s,t):
        if isinstance(t,int) and t>=0: return raw(s.a*t,s.b*t)
        t=iv(t); p=s.a*t.a,s.b*t.b,s.a*t.b,s.b*t.a
        return raw(min(p)//D,-(-max(p)//D))
    __rmul__=__mul__
    def __truediv__(s,t):
        t=iv(t); assert t.a>0
        return raw(s.a*D//(t.b if s.a>=0 else t.a),-(-s.b*D//(t.a if s.b>=0 else t.b)))
    def __rtruediv__(s,t): return iv(t)/s
    def __pow__(s,n):
        if n==0:return I(1)
        if n<0:return 1/s**(-n)
        if n==1:return s
        a=s**(n//2);return a*a*s if n%2 else a*a
    def root(s):return raw(isqrt(D*s.a),isqrt(D*s.b)+1)
    def __repr__(s):return '[%.10f,%.10f]'%(s.a/D,s.b/D)
def raw(a,b):
    t=object.__new__(I);t.a=a;t.b=b;return t
def iv(x):return x if isinstance(x,I) else I(x)
def negexp(t): # Horner with a geometric majorant
    assert 0<=t.a<=t.b<=16*D
    v=I(1)
    for k in range(18,0,-1):v=1+v*(t/16)/k
    return 1/(v+raw(0,30))**16
def taylor(x,n):return sum(x**i/F(factorial(i)) for i in range(n+1))
def base(z,roundS=False):
    b=I('21.5')-z; l=-2-1/b**2
    y=2*(z-I('1.5'))+1/b-I('.05'); s=negexp(y)
    if roundS:
        unit=D//10**12; s=raw(s.a//unit*unit,-(-s.b//unit)*unit)
    return (s,z*l*s,z**2*(l**2-2/b**3)*s,z**3*(l**3-6*l/b**3-6/b**4)*s,
            z**4*(l**4-12*l**2/b**3-24*l/b**4+12/b**6-24/b**5)*s)
def bend(t):
    if 2*t.a>=D and 2*t.b>D:
        a,b,c,d=bend(1-t)
        return 1-a,b,-c,d
    if 16*t.b<=D:return I(0,F(1,3000000)),I(0,'.0002'),I('-.1','.1'),I(-60,60)
    w=1-t; a=negexp(1/t-1/w); x=a/(1+a); y=x*(1-x)
    h=t**-2+w**-2; j=2*(w**-3-t**-3); k=6*(w**-4+t**-4)
    return x,y*h,y*(j+(1-2*x)*h*h),y*(k+3*(1-2*x)*h*j+(1-6*y)*h**3)
def addjet(z,e,step,jet):
    a,b,c,d=step
    return tuple(t+e*z**2*s for t,s in zip(jet,(a,2*a+z*b,2*a+4*z*b+z**2*c,z*(6*b+6*z*c+z**2*d),0)))
def panel(z,part):
    jet=base(z,True)
    if part>=2:jet=addjet(z,I(0,'.00002'),(I(0,1),I(0,4),I(-32,32),I(-850,850)) if part==2 else (1,0,0,0),jet)
    u,c,h,j,k=jet; a=4*(c-u)-2*h-j; b=4*h+6*c-32*u
    psi=z*z*(u+c)+8*(1-u)*a+c*b
    if part:return psi/z**4
    return z*z*(2*u+4*c+h)-8*((1-u)*(5*j+k)+c*a)+(c+h)*b+c*(14*h+4*j-26*c)-4*psi
for part,(start,step,count) in enumerate(((150,1,5),(155,1,45),(200,2,50),(300,10,50))):
    print('panel',part,max(panel(I(F(i,100),F(i+step,100)),part).b for i in range(start,start+step*count,step))/D)
def stepcheck(z,e,r):
    u,c,h,j,_=addjet(z,e,bend(z-2),base(z)); g=z*z*(2*u-c)
    n=96*u*u-72*u*c+8*(1-u)*(h-j)-2*(z*z+64)*u+12*c*c+4*c*h+(z*z+56)*c
    p=-3*u*z*z+24*(1-u)*(h+c-4*u)+6*c*c
    dd=-(48+16*r)*u*u-(24+16*r)*u*c-8*(1-u)*(5*h+j)+(4*z*z+64)*u+c*(z*z+8+4*h)
    return n+16*u*(2*u-c)-p,-u-c,n-I('.7')*g,dd
for limit,r in [('.00002','8.6'),('.000001','8.5')]:
    cells=[(D*(32+i)//16,D*(33+i)//16,4) for i in range(16)]; ok=[]
    while cells:
        a,b,d=cells.pop(); c=(a+b)//2
        if min(t.a for t in stepcheck(raw(a,b),I(0,limit),I(r)))>0:ok.append(d)
        else:
            assert d<18
            cells.extend(((a,c,d+1),(c,b,d+1)))
    print('switch',len(ok),max(ok))
for z,e,r in [('2.225','0','8.43'),('2.2','.00002','8.55')]:print('counter',stepcheck(I(z),I(e),I(r))[-1])

D=10**30
def el(i,op): # i/D exact; Decimal exp & ln correctly rounded at 48 digits
    y=F(op(Dec(i)/D))*D
    return raw(y//1-1,y//1+2)
def endpoints(X,op):
    l,r=X.a,X.b
    return raw(el(l,op).a,el(r,op).b)
def capnode(t):
    w=t*t; b=20-w; a=2+1/(20*b); y=a*w
    s=endpoints(-y,Dec.exp)
    return I('1.5')+w,2+1/b**2,a,s,(1-s)/y if y.a else I(1)
def integrals(size):
    cap=[I(0)]*3; throat=[I(0)]*3
    t=I(0); hop=I(F(1,size)); prev=capnode(t)
    for i in range(size):
        nxt=capnode(4*(t+hop))
        z,d,a,s,f=[raw(min(u.a,v.a),max(u.b,v.b)) for u,v in zip(prev,nxt)]
        H=(2+z*d)*s/(a*f).root()
        for k,j in enumerate((H/z**3,8*H*(z*d-2)*s/z**5,16*H*s/z**5)):cap[k]+=j
        prev=nxt
        h=1-t*t; R=I('1.5')-endpoints(h,Dec.ln)/2
        vals=((R+1)/(4*R**3),4*(R**2-1)*h/R**5,4*(R+1)*h/R**5)
        for k,j in enumerate(vals):throat[k]+=raw(j.a if i else 0,j.b)
        t+=hop
    return [v*4*hop for v in cap],[v*hop for v in throat]
cap,th=integrals(32768)
print('core',cap);print('throat',th)
for val,lo,hi in zip(th,('0.13600267','0.38495031','0.66087200'),('0.13600834','0.38497041','0.66091220')):
    assert I(lo).b<val.a<=val.b<I(hi).a
for i,cost in enumerate((11,210,60)):
    cap[i]+=I(-cost,cost)/500000+I(0,'1e-11')
for val,lo,hi in zip(cap,('.54378','1.54372','2.64227'),('.54404','1.54549','2.64368')):
    assert I(lo).b<val.a<=val.b<I(hi).a
for cur in (cap,th):
    m,B,C=cur;print('zeros, test',m/B-1,C/B,I('.353')*B-m)

# Interpolate at w=0,-1,... using the integral-node Newton basis.
def interp(fn,n):
    v=[fn(-F(i)) for i in range(n+1)]; p=[F(0)]*(n+1); base=[F(1)]
    for j in range(n+1):
        for k,u in enumerate(base): p[k]+=v[0]*u
        v=[h-k for k,h in zip(v,v[1:])]
        base=[-(j*x+y)/(j+1) for x,y in zip(base+[0],[0]+base)]
    while len(p)>1 and not p[-1]:p.pop()
    return p
def bern(p,a,b,d=0):
    n=len(p)-1
    vals=[sum(p[j]*comb(j,i)*a**(j-i) for j in range(i,n+1))*(b-a)**i/comb(n,i) for i in range(n+1)]
    if all(sum(comb(j,i)*vals[i] for i in range(j+1))>0 for j in range(n+1)):return (1,d)
    assert d<10
    m=(a+b)/2; u,v=bern(p,a,m,d+1); s,t=bern(p,m,b,d+1);return u+s,max(t,v)
def mixed(z,r,u,c,h,j): # L^2 z^4 units for D
    nx,nt=3*c/2,2*u+c/2; R=nx+3*nt
    J=3*(h+c-4*u); K=3*(j-6*c+12*u)
    hx=(1-u)*K-c*J/2; ht=(1-u)*J
    def elem(m,H):
        return (m-R/2)*z*z-F(4,3)*(2*H-2*(hx+3*ht)+R**2/2-2*R*m)+8*r*(m*m-2*R*m/3+R**2/4-(nx**2+3*nt**2)/2)
    P=elem(nx,hx); E=-elem(nt,ht); N=P+E
    assert P==-3*u*z*z+8*(1-u)*J+24*(r-1)*u*u+6*c*c
    dzP=-3*(c+2*u)*z*z+8*((1-u)*(K+3*J)-c*J)+48*(r-1)*u*c+12*c*(c+h)
    assert 3*N==4*P-dzP
    return N,E,N-32*r*u*(u-c/2),E-P
def coeff(w,e,key):
    z=w+F(3,2); b=20-w; l=-2-1/b**2; t=e*z*z
    def project(S):return mixed(z,F(17,2) if key==3 else F(1),S+t,z*l*S+2*t,z**2*(l*l-2/b**3)*S+2*t,z**3*(l**3-6*l/b**3-6/b**4)*S)[key]
    v0,v1,v2=map(project,(0,1,-1))
    return b**6*(v1-v2)/2,b**6*((v1+v2)/2-v0)
def poly(p,x,j=0):return sum(c*comb(i,j)*factorial(j)*x**(i-j) for i,c in enumerate(p) if i>=j)
limit=F(1,50000)
rows=[(0,F(1,2),0),(F(1,2),F(3,2),0),(F(3,2),20,0),(F(3,2),20,limit)]
for key in range(5):
    stats=[]
    for row,(lo,hi,e) in enumerate(rows):
        if key==3 and row==1 or key==4 and row<2: continue
        for top in (False,True):
            def evalrow(w):
                z=w+F(3,2); b=20-w; y=2*w+w/(20*b)
                h,j=coeff(w,e,2 if key==4 else key)
                cut=0
                if row==1: cut=4*z**5 if key==2 else 1
                if key==4:cut=F(7,10)*z*z*(2+z*(2+1/b**2))
                h-=b**6*cut
                if top:
                    if row>=2 and key!=3:return h+j/16
                    n=4 if row==0 and key!=3 else 2
                    return b**n*(h*taylor(y,n)+j)
                n=0 if row else (5 if key==3 else 3)
                return b**n*(h+(j*taylor(-y,n) if n else 0))
            p=interp(evalrow,21); stats.append((len(p)-1,)+bern(p,F(lo),F(hi)))
    print('controls',key,stats)
def den(w):
    z,b=w+F(3,2),20-w;return b**6*z*z*(2+z*(2+1/b**2))
A0,A1,J0=interp(lambda w:coeff(w,0,2)[0],11),interp(lambda w:coeff(w,0,2)[1],11),interp(den,11)
def num(w,i):
    a=[A0,A1][i]; b=20-w
    return b*b*(poly(a,w,1)*den(w)-poly(a,w)*poly(J0,w,1))-i*(2*b*b+1)*poly(a,w)*den(w)
K0,K1=[interp(lambda w:num(w,i),20) for i in range(2)]
for test in range(5):
    degrees=[]
    for n in ([3,4] if test==0 else [9,10]):
        def stat(w):
            b=20-w; f=taylor(-2*w-w/(20*b),n)
            if not test:v=b*b*poly(K0,w,1)+f*(b*b*poly(K1,w,1)-(2*b*b+1)*poly(K1,w))
            elif test<=2:v=(-1 if test==1 else 1)*(poly(K0,w)+f*poly(K1,w))
            else:v=(1 if test==3 else -1)*(poly(A0,w)+f*poly(A1,w)-F(103+test,1000)*den(w))
            return v*b**n
        p=interp(stat,41);degrees.append(len(p)-1)
        lo,hi=F(64,1000),F(65,1000)
        if test in (1,2):assert poly(p,lo if test==1 else hi)>0
        else:assert bern(p,*((F(0),F(1,2)) if not test else (lo,hi)))==(1,0)
    print('contact',test,degrees)

for i in [4,5,6]:print('switch moment',float(i**i/taylor(i-F(4,3),12)))
for a,b in zip([25,27,30,35],[27,30,35,50]):
    l,h=F(a,100),F(b,100); U=taylor(1/h-1/(1-h),12); g=U/(1+U)**2
    p=l**-2+(1-l)**-2; q=2*l**-3; d=6*(l**-4+(1-l)**-4)
    assert g*p<4 and g*max(q,p*p)<32
    print('switch third',float(g*max(d+p**3,3*p*q+p**3/2)))
z=F(3,2); c=-z*F(801,400); h=c*c-z*z/F(4000)
N,E,n0,_=mixed(z,F(1),F(1),c,h,0); g=z*z*(2-c)
print('turn',E/z**4,N-E-24,n0,n0+g,E-8*(1-2*c),E-8*(1-2*c)-z*z*(1+c))
a=8*(1-2*c)/z**4; b=a-E/z**4
P=I('3.14159265','3.14159266')*8*801/400
print('change',(P+b)/a)
for r in [F(5),F(17,2),F(31,9)]:
    U=P*360*r; stress=360*r*(a*r-b)
    print('counts',r,U.a//D+1,U.b//D+1,stress//1+1,U.b//(62*D)+1)
M=F(4,1849)+F(2,9)+F(7,6)/z**3+F(1,6)
B=F(400,29)*F(13,27)/z**5-128*M/50000
ex=F(70,22)*(F(4,3)*taylor(-F(201,900),3)*F(20,29)*F(18,29)**2)**2
V=8*(F(3,4)*F(5,2)*F(20,29)*F(13,27)/z**5-F(11,4)**2/(2*F(39,20)**3*F(3,5)*24))
print('moments',M,B,float(B/M),float(V),225*V/(803*M),float(ex))
def throat(w,r):
    R=w+F(3,2)
    def at(S):return mixed(R,r,S,-2*R*S,4*R**2*S,-8*R**3*S)
    N,E,_,dd=at(F(1)); T,H,_,d=at(F(-1)); return ((N-T)*2,(N+T)*2,(dd-d)*2,(dd+d)*2)
A,H,C,Q=[interp(lambda w:throat(w,F(0) if k<2 else F(1))[k],5) for k in range(4)]
G=interp(lambda w:8*(w+F(5,2))*(w+F(3,2))**2,3)
print('throat',*[list(map(int,p)) for p in (A,H,C,Q)])
x=F(13,200); q=-F(76,795)
for j in (9,10):print('witness',float((1+q)*(poly(A,x)+taylor(-2*x,j)*poly(H,x))+q*poly(G,x)))
print('half gain',(1+q)*16*(F(5,3)**2-1)/F(5,3)**5*F(11,24)-F(20,27))
def exp2(x):
    s=2*iv(x); return 1/negexp(s)
def ev(p,x,k=0):return poly(p,iv(x),k)
# derivative tests for the throat DEC and two signed contacts
for row,(aa,bb) in enumerate([('0.7294867957','0.7294867958'),('.065416236650','.065416236651'),('.038389302813','.038389302814')]):
    if not row:P0,H0,T0,t=C,Q,[F(1),F(1)],2
    else:
        P0,H0=[a+b for a,b in zip(A,G)],H
        T0,t=(G,0) if row==1 else ([F(320),F(128)],2)
    def numer(x):
        return ((poly(P0,x,1)+t*poly(P0,x))*poly(T0,x)-poly(P0,x)*poly(T0,x,1),
                (poly(H0,x,1)+(t-2)*poly(H0,x))*poly(T0,x)-poly(H0,x)*poly(T0,x,1))
    L,J=[interp(lambda w:numer(w)[i],6) for i in range(2)]
    def term(k):return sum(c*F(2**(k-i),factorial(k-i)) for i,c in enumerate(L) if i<=k)+(J[k] if k<len(J) else 0)
    assert L[2]>0 and L[1]+8*L[2]>0 and all(x>0 for x in L[2:]) and all(term(k)>0 for k in range(3 if not row else 1,8)) and 28*L[2]+4*L[1]+L[0]>0
    assert term(0)<0 and (row or term(1)<0 and term(2)<0)
    for sign,x in [(-1,I(aa)),(1,I(bb))]:
        assert (sign*(exp2(x)*ev(L,x)+ev(J,x))).a>0
    x=I(aa,bb); value=exp2(x)*ev(P0,x)+ev(H0,x)
    ratio=1-value/(128*ev(T0,x)) if not row else (exp2(x) if row==1 else 1)*ev(T0,x)/value-(1 if row==1 else 0)
    print('threshold',row,ratio)
    if row:
        lo,hi=[('-.0954581751','-.0954581750'),('5.4170043539','5.4170043544')][row-1]
        assert I(lo).b<ratio.a<=ratio.b<I(hi).a
        s0=1/exp2(x); R0=x+I('1.5')
        def norm(p,i):return s0*sum(comb(i,j)*(-2)**(i-j)*ev(p,x,j) for j in range(i+1))
        def deriv(i):
            return ((1+ratio) if row==1 else ratio)*(ev(P0,x,i)+norm(H0,i))-(ev(G,x,i) if row==1 else norm(T0,i))
        defect=deriv(3)/deriv(2)-6-3/R0+3*s0/(1-s0)
        print('saturation',deriv(2),defect)
    else:
        l,u=I(aa),I(bb)
        print('DEC endpoint bounds',1-(exp2(l)*ev(C,u)+ev(Q,l))/(128*(1+u)),1-(exp2(u)*ev(C,l)+ev(Q,u))/(128*(1+l)))
# Integer spectra: minima for negative signed box and the two small-list obstructions
for count,weight in ((2,124),(74,74)):
    print('small lists',min(F(18*v-6*d-s,s+11*d+62*v) for v in range(1,weight//62+1)
          for d in range(weight//11+1) for s in range(weight+1) if s+d+v<=count and s+11*d+62*v<=weight and 18*v>6*d+s))
```

**Observed output**

```text
panel 0 -419.333722737686
panel 1 4.441099961031434
panel 2 1.851657531008526
panel 3 0.7103642868987763
switch 854 13
switch 602 12
counter [-0.0168388507,-0.0168388507]
counter [-0.0574410679,-0.0574410679]
core [[0.5438116885,0.5440106326], [1.5441469548,1.5450630203], [2.6423922063,2.6435516304]]
throat [[0.1360026795,0.1360083309], [0.3849503141,0.3849704079], [0.6608720071,0.6609121949]]
zeros, test [-0.6481425668,-0.6475849366] [1.7096740447,1.7125254063] [0.0009029824,0.0017658176]
zeros, test [-0.6467191330,-0.6466860114] [1.7166826164,1.7168766222] [-0.0001208700,-0.0001081255]
controls 0 [(15, 1, 0), (17, 1, 0), (9, 1, 0), (13, 1, 0), (9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
controls 1 [(15, 2, 1), (17, 2, 1), (9, 1, 0), (13, 1, 0), (9, 7, 6), (9, 9, 8), (11, 7, 6), (11, 9, 8)]
controls 2 [(15, 2, 1), (17, 2, 1), (11, 1, 0), (15, 1, 0), (9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
controls 3 [(19, 1, 0), (13, 1, 0), (9, 7, 6), (13, 7, 6), (11, 7, 6), (15, 7, 6)]
controls 4 [(9, 7, 6), (9, 7, 6), (11, 7, 6), (11, 7, 6)]
contact 0 [28, 30]
contact 1 [38, 40]
contact 2 [38, 40]
contact 3 [27, 29]
contact 4 [27, 29]
switch moment 17.78784776559742
switch moment 79.88933907885504
switch moment 439.2207976536951
switch third 776.1947565824421
switch third 749.9466586118634
switch third 676.0126859952094
switch third 514.3533793213926
turn 531170117/72000000 7483227/320000 598141853/128000000 2039221853/128000000 -2395148947/128000000 -1818068947/128000000
change [4.8786869792,4.8786869937]
counts 5 90591 90591 93010 1462
counts 17/2 154005 154005 276714 2484
counts 31/9 62408 62408 42714 1007
moments 220679/299538 959406500116/1099398065625 1.1845096588859805 0.3726053298954773 4799906927500/33870831794943 0.2554008048246645
throat [-77, 1586, 1236, 248] [96, -1824, -1664, -384] [-407, -262, 492, 248] [368, -352, -1088, -384]
witness -0.00722450636361174
witness -0.007224506363621943
half gain 3937628/22359375
threshold 0 [8.4504818288,8.4504818340]
DEC endpoint bounds [8.4504818293,8.4504818293] [8.4504818335,8.4504818335]
threshold 1 [-0.0954581751,-0.0954581750]
saturation [5954.5918148300,5954.5918152929] [13.0056942251,13.0056942256]
threshold 2 [5.4170043540,5.4170043543]
saturation [35989.3126170506,35989.3126196459] [29.1434648835,29.1434648846]
small lists 12/73
small lists 3/37
```
