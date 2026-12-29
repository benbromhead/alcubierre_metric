# A07d v5 · independent correctness review

<!-- review: correctness 67f5df1572493ac604283dd8babfc9ba36ce5c0d7326e0c7d647da583b2c3596 -->

## Abstract and decision

**Agent verdict: retain the scalar result and the stated analytical sufficient tests; clarify scope and source signs; HOLD external submission.** I checked the [v5 draft](closed-frw-rigidity.md), 66,641 bytes, SHA-256 `67f5df1572493ac604283dd8babfc9ba36ce5c0d7326e0c7d647da583b2c3596`. I found no counterexample to the three A07d clauses. Two primitive limits do not exclude time cuts. The full-sphere, whole-cosmic-axis, height-at-most-$\pi$ conclusions for $K=0$, $\alpha<0<\beta$ and **global pointwise** residual NEC survive the inclusive WEC ratio $17/6$ and the $A\le9/11$ ratio $51/2$. They are not in the receipts. One unshifted vector at $h\ell_P=10^{-3}$ gives $A=1.90986\times10^{-7}$, $D_1=D_2=0$, $F=0.99999995402$ and **zero**, not negative, total null integral. The negative-transfer examples pass the joint cut with the small-scale hypothesis and a **different** residual. The weaker averaged premise has different sharpness behavior (§7 below, outside v5).

This is neither peer review nor a clean replay, novelty assessment, quantum-state construction or submission clearance. Require a separate physical-relevance assessment with its own calculation on the same bytes and **independent human review by a QFT-on-curved-spacetime specialist before submission**.

| Notation in this report | Meaning |
|---|---|
| $I=(p,q),\eta,T,v,u,z,j,h$ | Tangent strip, conformal time, its tangent, profile and first three conformal derivatives, cosine amplitude |
| $t,a,H,X,Y,U$ | Cosmic time, radius, Hubble rate, $H^2+a^{-2},\dot H-a^{-2},Y+2X$ on the round slices |
| $G,T^Q,D;K$ | Einstein tensor, prescribed model and residual $G-T^Q$; radiation added to the model, indicated by subscript $K$ |
| $\alpha,\beta,b,C,\chi,f,F$ | Coefficients, $-\alpha,2\beta+4\alpha,\beta/b,1-2\alpha U,f-2\beta X$ |
| $W,\Xi,r,N,Q,B;s,Q_s,B_s$ | Defect, quadratic, derivative auxiliary, residual null sum, primitive terms of (1); constant shift, bracket and primitive of (6) |
| $S_X,A,D_i(L),J,\ell_P$ | $\sup X$, joint amplitude, relative variation on length $L$, positive null momentum, Planck length |
| $y,e,\varepsilon,\xi,m,x$ | $\beta h^2,(h\ell_P)^2/(360\pi)$, deformation, $\cos^2\eta,1+\varepsilon\xi^2,\eta^2$ |
| $\mathcal H,\sigma,c_\omega$ | $a'/a,1+\mathcal H^2$, radiation parameter of draft §4.3 |
| $w,g,P_0,\zeta,Z,\phi$ | In §7: $\sin\eta$, ratio $v/\cos\eta$, $-W$ on the right of the short example, $\operatorname{artanh}w$, compact pulse, its unweighted test function |

Equation and primary reference numbers follow the draft. Code names are local to §8.

## 1. Findings and revision lock

* **R16v5M1 — scope of the last paragraph of §4.1.** Repeat $h^2\max(|\alpha|,|\beta|,\ell_P^2)\le10^{-6}$ there or explicitly restrict the “positive average only” row to this regime for the scale claims. Its earlier construction has only $h>0$. The sign row is correct at arbitrary $h$; the subsequent Planck and variation conclusions would not be. At the zero pair and $h\ell_P=1$, $R(0)\ell_P^2\ge12$ and $D_2(\ell_P)\ge2m_1^2(8+2\varepsilon/m_1)>16$, $m_1=1+\varepsilon$. Indeed $\max_{[0,1]}\xi^2|6\xi-5|=1$ (the other lobe peaks at $125/243$), so $\|Y\|_\infty=Y(0)$ in conformal time and the central second derivative gives the bound. This is a counterexample to an **unqualified reading**, not to the small-scale result.
* **R16v5M2 — one more distinction at §6 [12,15].** The displayed right sides of Simon (3) and Parker–Simon (2.3) match the manuscript's $H^{(1)}$, but both scans print a **positive** inverse-metric functional derivative on the left. In the draft convention that derivative gives $-H^{(1)}$. Check with $ds^2=-\mathcal N^2dt^2+d\Omega_3^2$: per spatial volume $\sqrt{-g}R^2=36\mathcal N$, $g^{tt}=-\mathcal N^{-2}$, so the derivative at unit lapse is $+18$, versus $-18$ on the printed right. A compactly supported lapse variation suffices. Say explicitly that **even the first** tensor is compared by the expanded expression, not by transporting the variational sign. This does not remove the separate relative factor of three or change v5 (3), (7). No inference about an author's intended correction.
* **R16v5M3 — scalar versus metric in the first abstract sentence.** Identify $N$ there as the scalar (1), representing the residual contraction **when** $v=1/a>0$ is a metric profile. At $v\equiv0$ all the scalar assumptions hold but no such metric exists. The body already makes the distinction. Keep the second paragraph's whole-axis restrictions separate.

I read the earlier reports and tracked their objections rather than carrying over their verdicts. SHA-256 prefixes below are my measurements of the evidence, not claim-authentication. I did not use another new review.

| Evidence | Revision(s) |
|---|---|
| v1 reports [1](closed-frw-rigidity.review.md), [2](closed-frw-rigidity.review2.md), [3](closed-frw-rigidity.review3.md) | `ea1aff1f01c0`, `4741c07948f2`, `d4d68bfae0ad` |
| v3 adverse reports [4](closed-frw-rigidity.review4.md), [5](closed-frw-rigidity.review5.md); [closeout](../../logs/048-review-closed-frw-rigidity.md) | `f269a9e6c0b4`, `9ac6fdd052e8`, `8f73585756e9` |
| v4 [correctness](closed-frw-rigidity.review6.md), [physics](closed-frw-rigidity.review7.md) | `1014f83f25178c1ba701fc952ec147ed9d919aee4e19323dbc5ea65fca600b24`, `243d52d4d8f5b885092c627e15d5036e5938b7e5f86430d91cdace4802eac295` |
| [Six drafts](../../logs/002-six-draft-review.md), [request list](../../logs/003-review-requests.md), [v4 closeout](../../logs/20261228T150002Z.md#closed-frw-review) | `4003a69e8c58`, `f7b883ed0645`, `38003954dc37` (expanded journal, not the initial v4 report snapshot) |
| [Transfer and divergence](../../logs/20261229T040002Z.md), [lapse action](../../logs/20261229T050002Z.md) | `0551046fa15b`, `c47b5bb8255b` |
| [Track A](frw-anec-classification.md), [FRW comparison](frw-classification.md), [positive coupling](positive-coupling.md) | `26bc6e2ce28d`, `ea87cbb8423f`, `5cce6e00df28` |

### Disposition of the v4 requests on the exact v5 bytes

| Request | Result |
|---|---|
| R16v4M1 | Addressed §4.1. Future $l^t=Jv$ gives the single factor $J$ in both integrals, not $J^2$. |
| R16v4M2 | Addressed §§3,7. A07j clause 4 has no sign guard; clause 1 and clause 5 do. |
| R16v4M3 | Addressed §7. Public v3 with both adverse reports and now v4 with both reports verified separately below. |
| R16v4M4 | Addressed §6 [15]. Restriction to the printed (9) and static factor test correct; see M2 above. |
| R16v4P1 | Addressed for the relative coefficient: expanded tensors and lapse equation are distinct tests. No unrestricted action dictionary. |
| R16v4P2 | Addressed §§4.3,6 [18]: tuned scalar, positive increment, stellar future half-line and separate full-sphere calculation checked in §§4–5 below. |
| R16v4P3 | Addressed abstract and §4.2: $K=0$, diagnostic references, scale cost, upper-root exclusion and two different calibration fractions. |
| R16v4P4 | Addressed §§4.1–4.2: no nonempty field list at $\beta=0$, conditional scalar obstruction, no vector state inferred. |
| R16v4E1 | Analytical check passes for **all** coefficients under the displayed small products, not just zero or one vector. See §§4,8 and M1. No quantum or formal promotion. |

## 2. Scalar theorem, metric reduction and end attacks

**R16f, A07d.1.** The abstract states the strip, sign, automatic regime, strict pointwise hypothesis, both limits, cuts and a numerical regime; M3 clarifies the type. For (1) the coefficient of $z$ in $Q'$ is $-vX$, also that in $XY$. The remaining difference is $-W^2\Xi/3$. With $(vW)'=W^2-Y$ this gives (2), including $-4\alpha Y^2$. A compact-interval MVT applies without continuity of the fourth derivative. Both limits trap the monotone quantity at zero; no uniform bracket gap, integration of $j'$ or positivity of the scalar profile is needed. Strictness gives $W=0$ and $W'=z+v+TW$ handles zeros and $\alpha=0$. The cosine ratio is constant. Each extra zero-profile implication uses its own interior end. On the specified jets $r$ is identically zero, so $N=0$ even at a cosine zero; the $B$ assertion is guarded. The nonpositive-$C$ test is independent of the other clauses.

For weak $C\Xi\le3$ the nonzero-$W$ patch would have $C\Xi=3$ and $\alpha r=0$ since for negative $\alpha$, $Y$ vanishes **on the patch**. Shrink to $vT\ne0$. The second quadratic from $B/(2vW)=0$ gives $uvT=2v^2T^2+3v^2$, i.e. $v=c_0\sin^3\eta/\cos^2\eta$ with $c_0\ne0$. Its $\Xi=3c_0^2 T^4(T^2+3)$ varies. This proof is analytical and uses pointwise NEC; it is not the weak averaged argument in §7.

**R16P1, S12b.** Independent reduction: at a point of a unit round spatial slice use a normal orthonormal frame; with the stated curvature convention the time-space components are $R_{0i0j}=-(\dot H+H^2)\delta_{ij}$, the spatial ones $R_{ijkl}=X(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})$ from intrinsic curvature $a^{-2}$ and second fundamental form $Hg_{ij}$. Mixed Ricci entries are $E=3(\dot H+H^2)$ and $L_s=\dot H+3H^2+2a^{-2}$; the scalar Hessian has mixed entries $-\ddot R,-H\dot R$. Take minus the mixed time component for density and spatial minus temporal for the null sum. I obtain

$$
\begin{array}{c|cc}
 & tt & ll/(l^t)^2\\ \hline
 H^{(1)} & -6H\dot R-R^2/2+2RE & 2[\ddot R-H\dot R-R(L_s-E)]\\
 H^{(3)} & (3L_s^2-E^2)/2+2RE/3-R^2/4 & (L_s-E)(L_s+E-2R/3)
\end{array}
$$

These give $18YU-6H\dot R,-3X^2$ in the first column and $2(\ddot R-H\dot R+2RY),4XY$ in the second. With $R=6U$, $r=v^2U'=v\dot U$, $\dot X=2HY$, adding $\alpha/6,\beta$ times these columns to the Einstein entries gives (4) and $\dot\rho_D+3HN=0$ including at a turn. The §2 coordinate recipe includes the connection, off-diagonals, Hessian, all three pressures and chain rule. I inspected rather than executed it; §8 independently uses these frame contractions. Neither is Lean evidence.

**R16e, R16P3, A07d.2–4.** At a regular end $v=O(d)$ by bounded $u$, $d$ the conformal distance to that end. Thus $vT$ is bounded, $vW,Q,v^2W^2T\to0$ and $r=v(\dot Y+4HY)\to0$. Both $1/v$ and $1/v^2$ tails diverge. Conversely finite $S_X$ gives endpoint limits by Lipschitz continuity; infinite cosmic or null tails exclude positive limits, not unbounded $\dot Y$. For example near a pole $v=d+d^3\sin(1/d^2)/10$ has bounded first derivative and both divergent tails but unbounded $Y$. No NEC is asserted there. For $m_0>\sqrt{S_X}$ the arcsine is 1-Lipschitz. The distance to the appropriate end is at most $\pi/2-|\eta|$. Passing the **two-point** inequality to the limit gives (5) and the coincident upper and lower cones if a global maximum of $X$ occurs at a turn. Then both half-widths must be at least $\pi/2$. This never differentiates arcsine at 1 and uses $6S_X$, not $6X$ locally.

**Automatic control, §§3.1–3.2.** For the smooth whole-axis, finite-height problem with $b>0$, $K=0$, $\ddot U-H\dot U=\ddot Y+3H\dot Y+4Y(Y+v^2-H^2)$. The $F$ term brings the coefficient to $-6Y^2$ on solving NEC for $\ddot Y+3H\dot Y$. Bounded $X$ bounds the upper envelope, not both derivative signs directly. The signed unit integral gives a point taking the mean of continuous $Y$. The two separated intervals give a derivative anchor of magnitude $\le2M_2$ by MVT. Forward integration with the $a^3$ factor costs at most $e^{9\sqrt{S_X}}$ in the chosen time units; time reversal preserves $N$ and supplies the opposite inequality. This bounds $\dot Y$, then $Y$, not their smallness. A finite upper bound $U\le M$ gives the Riccati barrier and the finite-height bound on $v$. With $C>0$, an excess $CX>1-\delta$ under $F\ge\delta$ persists in the orientation $H\ge0$, including a stationary start: $Y$ stays positively bounded below and eventually $\dot H\ge CH^2/(4b)$. So $CS_X\le1-\delta$.

**Density alone, A09b.10b.** The strengthened proof does not need $N$ for this intermediate step. Above $X_0>1/\beta$ and with $Y\ge0$ orient towards expansion. In $2H\dot U\ge Y^2+2XY+\mu X^2$, comparison of the three coefficients with $\min(1/2,\mu/4)(Y+2X)^2$ is valid. This excludes $H=0$, keeps $\dot X\ge0$, and at $Y=0$ gives $\dot Y=\dot U>0$. Hence the region cannot be left and $H\le\sqrt{U/2}$ forces finite-time blowup of $U$. Therefore $Y<0$ throughout the excess. From **each** point with $X\ge X_0$ the contracting orientation reaches a turn at least as high: otherwise $v$ cannot decrease and the remaining conformal time is infinite. At every such turn the sine kernel is nonnegative up to the fixed $d_*$, and $v^2\ge X_0\cos^2d_*>1/\beta$ prevents first exit on both sides. A nearby endpoint would have finite cosmic distance. The closed set of these turns therefore has a compact interior maximum bounding all $X$, not just the values at the turns. The zero ends and two-point equality then force the negative-density cosine. This contradiction proves $\beta S_X\le1$, not rigidity from density alone.

**A07j.1–3, S03a, S08c.** If the maximum is not a turn then $Y=0$ there. If unattained, penalization forces escaping maximizers with $|2HY|\le\epsilon$, $v\to0$, $H^2\to S_X>0$; so $Y\to0$ without needing derivative bounds on $Y$. In fact $A\ge\max(12b,3\beta)S_X$ here. At $\chi=41/16$ one has $C=9b/8$; below this the bound $12(1-2/\chi)\beta S_X$ suffices for $2<\chi<41/16$ and $C\le0$ is automatic. Above it, the two slacks and $W^2$ in the expansion of $Q_{1/2}$ have nonnegative coefficients. At $17/6$ and $51/2$ the factors $4-17/(2\chi)$ are $1,11/3$ respectively. The surviving $bv^2/2$ is strictly positive **inside**, proving inclusion of both endpoints and the $A\le3/4$ all-ratios case. This is not a weakening of exported clause 5.

I get the two floor formulas by writing $c_*=C/b>0$ and completing the $vT$ square. For $c_*\le9/8$ the coefficient of $u^2$ in the loss divided by $b$ is $k_*=c_*(99-4c_*)/(81-18c_*)$ at $s=9c_* /(18+2c_*)$; its excess over $2c_*-2s$ has positive numerator $c_*(162+63c_*+32c_*^2)$ over $(81-18c_*)(9+c_*)$. Thus $1-c_*/k_*$ works even at equality. For larger $c_*$ replace $k_*$ by $2c_*-1/2$ and use both bounds. Both floors give $5/14$ at the join. The $11/9$ infimum concerns only the first estimate, by the square $(2s/c_*-1)^2$ and the strictly smaller positive denominator. The [A07j.4–6a](../../logs/20261228T150002Z.md#the-limit-of-the-shifted-test) obstruction is a jet test: putting $vT=-t_1u$, $u^2=S_X-v^2$ then minimizing over $s$ at vanishing $v$ gives $c_*(1+2t_1+3t_1^2)/3-(2-3t_1)^2/2$, maximized at $2(9+c_*)/(27-6c_*)$ below the join and 1 above. A variable common shift adds $2bs'v^2T$ to the bracket, not an improved constant. Bad jets need not satisfy NEC; a negative bracket on the exact cosine does nothing to $B_s'$.

## 3. Cuts, extensions and global energy tests

**R4, R6, R16c.** Spatial projection of a null geodesic is a unit-speed great circle in conformal time. Every interior arc of a strip of height at most $\pi$ realizes distance; a timelike competitor covers strictly less. Beyond $\pi$ there are shortcuts. A complete null geodesic must cover the strip, since an interior endpoint is regularly continuable at finite parameter. Full slices are Cauchy by compactness and the speed bound. Filling an angular chart does not introduce shortcuts on these short arcs; the chart alone need not be complete or Cauchy. With $J=1$ the cosine affine primitive is $\tan\eta/h^2$, giving span $2/h^2$ on the symmetric cut and only a past infinite tail on the half cut. Both have the required primitive limits. They are proper open images but not proper maps and extend through missing interior times. On the full cosine, static product and full deformations with $a$ bounded below, constant norm and $J=a^2|dx_{\rm spatial}/d\lambda|_\gamma$ bound **all** geodesic velocities on finite intervals. Compact time slabs then give continuation. A first exit along a short normal-neighborhood geodesic contradicts uniqueness and completeness in any connected same-dimensional $C^2$ extension. This is distinct from the polynomial obstruction below; no rough-extension claim.

**R5, S10d.** Entries are global NEC/WEC/DEC/SEC in order, `1` true including saturation, `0` false somewhere. Before applying the tests, no matter realization or signs for an unspecified state follow; absent additional hypotheses they are unknown.

| History | $G$ | $T^Q$ | $D$ | $T^Q_K$ | $D_K$ |
|---|---|---|---|---|---|
| Positive cosine, full or cut, $K=0$ | 1110 | $1,\beta\ge0,\beta\ge0,\beta\le0$ | $1,y\le1,y\le1,y\ge1$ | same | same |
| One-limit static, also extension | 1111 | 1111 | 1111 | same | same |
| No-bracket static, also extension | 1111 | 1111 | 1110 | same | same |
| Polynomial cut | 0000 | 0000 | 1001 | same | same |
| Full polynomial | 0000 | 0000 | 0000 | same | same |
| Strict negative transfer, zero pair | 0000 | 1111 | 0000 | 0000 | 1110 |
| Strict negative transfer, nonzero pair | 0000 | 0000 | 0000 | 0000 | 1110 |
| Positive average only, zero pair | 0000 | 1111 | 0000 | 0000 | 0000 |
| §4.3 positive increment, upper branch | 0000 | 0000 | 1111 | 0000 | 1111 |

**R16v3P3.** For vacuum density $d_0$ plus signed radiation $w_r$, test $4w_r/3$, $d_0+w_r$, $2(d_0+w_r/3)$ and $2(w_r-d_0)$ for null sum, density, density minus pressure and SEC trace combination. Model and residual increments are opposite. A positive model increment makes residual NEC impossible after rigidity, since $N_K\ge0$ would imply $N\ge0$ and then $N=0$. With $K=-12/h^2$ at the zero pair, residual SEC holds on the symmetric cut but not in the extension. Thus preservation of verdicts for cosine cuts is properly restricted to $K=0$.

**§5, R16v3M1/P1 and M2/P2.** The static examples give $B=2T$ and $B=T(1-T^2)/2$ respectively, so reflection loses the opposite limit in the first case and the second really loses the bracket. Both cuts are incomplete; full products are complete but their long arcs cease minimizing. $(A,\min F)=(0,1),(3/4,1/4)$ and both variations vanish. For the polynomial, direct substitution into $6(v^2+2u^2-vz)$ gives the **positive** leading $6\eta^8$. At 1 I get $Y=-11,r'=560,F=-21,f=-1,N=-1582$. Hence $F$ is unbounded below, while $f$ grows to positive infinity after its minimum at the sole positive root in $x$ of the printed cubic (one sign change, bracketed by 0 and 1). The full cylinder is globally hyperbolic but has finite cosmic and null tails and timelike shortcuts. Compact full-sphere slabs and scalar divergence exclude a regular boundary even though geodesics are incomplete.

On the cut, expanding $r'=4x(v^2U_x)_x+2v^2U_x$ and (4), the six slopes in row order are $6,18,84,-348,-78,366$. The coefficient-sum bound in the draft, even rounded up to $0.22$ for each remainder after division by $x$, leaves four minima and two maxima and the indicated signs. In particular the null sums at zero are $-2,-28,26$. $A=18$ there; $\inf f>6.99$, $\inf F>2.996$ at missing endpoints, not attained. The factor $\dot Y/\eta=-24+68x-128x^2+96x^3-52x^4-8x^5$ gives the lower $0.239$ and $\ddot Y(0)=-24$ in example units. Thus even for $L_0=10^3\ell_P$ and $R(0)\ell_P^2=1.8\times10^{-5}$ both coefficient lengths fail variation. The extension has unbounded amplitude, undefined relative ratios. The canonical residual construction on the three positive-$N$ cuts gives $V=2,13/8,-25$ at their centers in the indicated units, not one common potential, nor a continuation through $N<0$. The two list scalings $L_0^2/G_N=16n/(27\pi),31n/(360\pi)$ follow from the respective $\beta$ entries; the latter needs the extra $-13n$ in count units.

## 4. Changed split, physical scales and branches

**R16v4E1, A09b.11a–g.** With future normalization as in §1, the geometric integral is $-2J\int Y=-2J\int W^2=-7\pi J\varepsilon^2h^2/8$ since $\int_I\cos^8\eta\sin^2\eta\,d\eta=7\pi/256$. For $|K|h^2=2\varepsilon^2$ the extra residual integral is at least $\pi J\varepsilon^2h^2$, yet below the center requirement at the zero pair. The order in $\varepsilon$ differs. For the pointwise question, $N_K/(8\varepsilon h^2\xi^2)=|K|h^2m^4/(6\varepsilon)-M_c$. My independent §8 calculation on the four normalized coefficient vertices controls **all** $0<\varepsilon\le10^{-3}$ and $0<\xi\le1$: $m(M_c)_\xi-4m_\xi M_c>5.94$, $|M_c|<5.006$, $\rho_D/h^2>2.99999$. These looser bounds already suffice. Directly $\bar U_\xi=24\varepsilon\xi^2[1+5\varepsilon\xi(1-\xi)]$ and $Z_c(1)=-48m_1^2$. Thus the exact maximum is at one, giving the printed $6\varepsilon[1-Ch^2m_1^2+4\alpha h^2(3-2\varepsilon)m_1]/m_1^3$. No endpoint samples are used as a monotonicity proof.

For fixed $K<0$, $\varepsilon=|K|h^2/12$ with both small products imposed gives strict slack. The two $6000G_N$ cases instead have $|K|h^2=0.006$; their thresholds in Planck areas are $6000/1.001^3$ and $5982.034521632$ (rounded). In every strict case $0<N_K/h^2<8(0.001)(5.006)+4(0.006)(1.001)^4/3<0.05$; hence DEC, but not SEC at the tails. $\dot\phi_{\rm cl}=\sqrt{N_K}$ and conservation give a potential for **this residual** on its open history; no claim at the equality zero. The original model's NEC expression at $\xi=0,5/6,1$ requires successively $\beta\ge-2\alpha$, $\alpha\le0$ and $\beta m_1+\alpha(-4+6\varepsilon)\le0$. Together they force both coefficients zero. A strict limiting violation persists in the interior. This resolves the former unknown for this profile only, not the unrelated constant-$R$ family in the 04:00 journal.

With M1's scale premise the conformal derivative bounds for $Y/(4\varepsilon h^2)$ follow from powers $6,4,10,8$ with absolute weights $6,5,6\varepsilon,5\varepsilon$. Thus $D_1\le58hL,D_2\le360(hL)^2$, simultaneously on both active coefficient lengths and $\ell_P$. $A<1.21\times10^{-5}$, $\inf F\ge0.999993$ generally; for the vector $A<2.3\times10^{-7}$, $\inf f=1+72e$, and $F>0.99999995$ with its minimum at the unique root of $3840\xi-2480+\varepsilon\xi^2(10560\xi-8080)$ (derivative positive on the unit interval, endpoint signs opposite). No fixed-law small-and-slow counterexample follows.

**R2, R16P2, R16v3M3/P4, S03c, S10b.** With $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, divide absorbed stresses by $8\pi G_N$ to recover physical densities. $\alpha,\beta,K$ have area units. Contracting (3) gives $\alpha\Box R-\beta E_4/2$; in $G_N/(360\pi)$ units the trace weights are $(1,3,-18)$ and $(1,11/2,62)$ for real scalar, Majorana, vector. Double fermion entries for Dirac. The Lorentzian source $+\kappa\int\sqrt{-g}R^2$ contributes $+2\kappa H^{(1)}$, hence $\Delta\alpha=-96\pi G_N\kappa$ or $-48\pi G_N\alpha_0$ for the half-action convention. The $+12$ switch needs $\kappa=n_v/(1152\pi^2)$ compensation. Uncompensated it loses the nonempty unshifted sign admission but not the $K=0$ cosine stress, since $H^{(1)}=0$. No nonempty list has zero $\beta$. For negative unshifted $\alpha$, $\chi\ge31/9>17/6$.

On a cosine $A=h^2\max(12|\alpha|,3|\beta|)$, $\min f=1-4\alpha h^2$, $\min F=1-Ch^2$, curvature is parallel and $D_i=0$. For the vector $\sqrt{|\alpha|}/\ell_P=1/\sqrt{20\pi}$, $\sqrt\beta/\ell_P=\sqrt{31/(180\pi)}$. At $10^{-3}$, $2\beta X=124e$, $R\ell_P^2=1.2\times10^{-5}$; at $10^{-2}$ multiply both, $A$, $f-1$ and $F-1$ by 100. Both pass. With $b/\beta\le9/31$, strict (2) gives $y<31/52$; on the **full** cosine the pole limit of (6) instead gives $(2C-b/2)h^2\le1$ since $s(1-s)\le1/4$. At equality $b>0$ is essential and the half shift leaves a positive interior remainder. Thus fraction $33/95$ at $y=62/95$, $F=43/95$ is attainable, not excluded by the strict test's **different** $21/52$ bound. Vacuum $y=1$ requires $b/\beta>3/8$ strictly or $\ge6/17$ with a shift. For fixed positive $\Lambda$ the two roots $9/20,11/20$ both solve $y(1-y)=99/400$, with $F=193/310,167/310$, $A=243/155,297/155$ and $R\ell_P^2\simeq98.50/n,120.39/n$. Even $n\ge121$ does not repair the amplitudes. $A\le9/11$ forces $y\le3/11$, not all lower roots. For $\beta=0$ the trace mass parameter $-1/\alpha$ requires a fixed trace source; for fixed vacuum source and nonzero $\beta$, $\delta E_4=4h^2\delta R$ gives $(2y-1)/\alpha$ instead. Neither is a stability theorem.

**A13b.5–6.** For a common subtraction, $\psi=a\phi_{\rm cl}$ in the conformal scalar stress cancels the $H$ cross terms; the improvement Laplacian integrates away on $S^3$. The smooth Cauchy difference on the compact product gives rapid mode decay after integration by parts. The ground-subtracted oscillator Hamiltonian is the sum of nonnegative $(n+1)\langle b^\dagger_{n\nu}b_{n\nu}\rangle$; homogeneity, volume $2\pi^2$ and absorption give $K\ge0$. This argument does not require a stationary increment but **does** require the stated scalar, common prescription, full sphere and ground identification. It is not a spinor/vector transfer or a state construction. At constant radius the physical reference already includes $[18\alpha_{\rm KM}+1/(480\pi^2)]/a_0^4$.

**A06b.1–3.** For §4.3 differentiating $\log a$ with respect to $\mathcal H$ gives $\mathcal H\,d\eta/d\mathcal H$. The height integrand is $2\sigma/(\sigma^2+c_\omega)-1/\sigma<1/\sigma$, positive at the turn; the affine differential tends to $\beta/J$, cosmic differential to $\sqrt\beta/|\mathcal H|$. This full-sphere solution has complete achronal lines and the §3 extension obstruction. $X-\beta X^2=\beta c_\omega/a^4$, so radiation and zero residual are the two splits. Multiplying $-2JY$ by the height differential gives exactly $-4Jc_\omega\sigma/[\beta(\sigma^2+c_\omega)^2]$, finite negative. $F$ approaches $-1$ without attaining it; $C\Xi=12/(1+c_\omega)$ at the turn. $\beta(X+Y)=\sigma^2/(\sigma^2-c_\omega)$ and $\beta U=2\sigma^4/(\sigma^4-c_\omega^2)$ give $A=3/(1-c_\omega)$, $R_{\max}\ell_P^2=4320\pi/(1-c_\omega^2)$. At $\mathcal H=0$, $Y_{\mathcal H\mathcal H}/Y=-4(1+c_\omega^2)/(1-c_\omega^2)$, yielding the stated $D_2(\sqrt\beta)$ lower bound, already $>4$. The zero-increment solution has $F=-1,A=3$, zero variations. Neither is a counterexample to the bracket. No exterior matching follows.

## 5. Primary texts opened at the relied passages

I compared full-text equations and theorem statements, not abstracts. Numbers refer to draft §6.

* **R16b.** [1, Cor. 1, p. 11](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) and following paragraph use compact Cauchy surface, global hyperbolicity, null completeness, geometric convergence and genericity; de Sitter fails the last. [2, §5.2 Fig. 6, p. 16](https://arxiv.org/pdf/hep-th/0202094v3#page=16) contrasts equal height/width with the taller focusing case. Neither is the residual sign.
* **R16c.** [3, Thm 4.1, p. 16](https://arxiv.org/pdf/math/9909158v1#page=16) gives a smooth closed achronal totally geodesic null hypersurface from a line, null completeness and geometric convergence. [4, Thm 1.2](https://arxiv.org/pdf/gr-qc/0703131v1#page=3), [3.7, A–D, (4.2), 4.1, pp. 13–14](https://arxiv.org/pdf/gr-qc/0703131v1#page=13) add asymptotically de Sitter ends, connecting line, positive-$\Lambda$ Einstein equations, vacuum or restricted matter: DEC, trace sign near infinity, null saturation forcing vanishing, and falloff. A nonzero vacuum term in matter fails C. Open subset containing a Cauchy surface; the maximal vacuum development gives more.
* **R16d.** [5, Thms 1–2, PDF pp. 8–9](https://arxiv.org/pdf/2106.09037v1#page=8) concern the bounded $C^2$ log factor on a connected complete zero-null-curvature background, or a lower bound with both null-complete. The rescaled metric needs geometric convergence. Here the full-strip log is $\log(\cos\eta/v)$ in fixed units. [6, (2.5)–(2.6)](https://arxiv.org/pdf/2605.18965v2#page=4), [Thm 3, (4.1)–(4.3)](https://arxiv.org/pdf/2605.18965v2#page=6), [(5.7)–(5.9)](https://arxiv.org/pdf/2605.18965v2#page=8) use independent endpoints and the **total** Einstein contraction, closed saturation versus flat negative. The closed finite-integrals formula additionally assumes the all-time positive $C^2$ scale and bounded scalar polynomial invariants.
* **R16P1/P2, S11b.** [7, (3.2), (3.4)–(3.9), pp. 9–11](https://arxiv.org/pdf/0712.2786v3#page=9) separates state freedom, Majorana weights and finite shift, not a round state. [8, (2.6)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) uses Dirac counts and two vector schemes. Euclidean pole regularity selects **their** constant $\alpha_{\rm HHR}/2$. The trace gives $\beta=N_{\rm rank}^2G_N/(4\pi)$, $\alpha/\beta=2\alpha_{\rm HHR}$, hence the strict vacuum threshold $\alpha_{\rm HHR}<-3/16$; our end limits do not select it.
* [9, (2.5a)–(2.15), pp. 12–13](https://arxiv.org/pdf/1607.01699v5#page=12) is flat with dark energy, opposite third tensor, $+12$, half action and effective pair $8\pi(-6\alpha_C,6\beta_C)$ for $G_N=1$. [10, (27)–(33), (41)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives equal positive scalar weights, separates excited and geometric effects and removes a Hessian **under integration**. **S11b.3:** [11, (2.13a,b)](https://arxiv.org/pdf/2308.11040v1#page=9), [(4.1)–(4.6b), following text, pp. 14–16](https://arxiv.org/pdf/2308.11040v1#page=14) gives the closed conformal-vacuum split, same first/opposite third, separate radiation, $+12$, rejecting the plus root by the classical limit.
* **S11b.1.** [12, v1 (2.3)–(2.6)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7), [(3.6)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13): first order with radiation and $\Lambda$, division by nonzero speed after (3.8). Expanding the minus in (3.12) does not give the plus in (3.14); journal version unchecked. [13, (6)–(8), following (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) uses positive action derivative, separate matter and Hessian tests, opposite flat scalar sign. At $\beta=0$ the undivided projection here is $fR_{ll}-\nabla^2 f(l,l)$. [14, (6)–(9)](https://arxiv.org/pdf/2402.18785v3#page=5) includes gauge-induced $a^{-4}\log(a/a_0)$, not just radiation.
* **S11b.2, .2a–d.** [15a, 1990 p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from imposing perturbative smallness. [15b, 1991 p. 3313 (18)–(24)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6) treats linearized flat solutions. I inspected [15c, 1992 pp. 1954–55 (3)–(10)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) and [pp. 1957–58 (32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6). On the unit static cylinder the expanded $tt$ entries are $-18,-6,+3$, so after dividing by three the $\beta_S$ term is $-2\beta_S$ versus $-6\beta_S$ in (9). Only (9) gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. It contains the nonexpandable (10); (37)–(38) replace $\Lambda$ by $\Lambda(1-\gamma_S\Lambda/3)$ through first order.
* The single final contraction in [12] (2.4) and [15c] (4) leaves the trace excess $R_{ab}R^{ab}$. In conformal flatness the Codazzi divergence gives the draft's $\Box R_{ab}$ identity. Independently the extra contraction has mixed time entry $3(3X+Y)(X+Y)$ and spatial entry $3(X+Y)^2+2X(3X+Y)$; differentiating the former and adding $3H$ times their difference gives $\partial_t(R^2/12)$, not zero generally. For (39) the printed cross term contributes $+2\partial_t(a\ddot a\dot a)$ to the lapse Euler derivative at one. Together with $-3a\ddot a^2-3\dot a^4/a-2k\dot a^2/a+k^2/a$, division by $a^3$ gives $2H\dot U-YU$. The $\gamma_S$ bracket yields $X^2$. The cross term's $\mathcal N^{-3}$ makes its constant time-rescaling weight $2+2+1-3=2$, not one. This supports the unit-lapse comparison, not a covariant identification. Keep M2, off-gauge and authoritative-edition checks open.
* **S11a.1.** I read [16, Starobinsky 1981 pp. 438–39 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf): opposite signature, photon $62,-18$, scales $1/\beta,-1/\alpha$, nonlocal polarization in perturbations. [17, Anderson erratum p. 2695, lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): (3.3) starts when the universe begins; only the time-symmetric bounce ACS has finite probability, with **his** ratio above three. Not an ANEC threshold.
* **S11b.4, R16v4P2.** [18, v1 (4)–(5)](https://arxiv.org/pdf/2612.37425v1#page=5), [(69a), (79), Prop. 3.1 (91)–(96), (111)–(121)](https://arxiv.org/pdf/2612.37425v1#page=15), [Prop. 3.5 (139)–(149)](https://arxiv.org/pdf/2612.37425v1#page=27), [Prop. 5.1, Thm 5.2 (186)–(210)](https://arxiv.org/pdf/2612.37425v1#page=37). Auxiliary closed $C^4$ FLRW, regular homogeneous isotropic massless conformal scalar, $I_{\rm KM}=-H^{(1)}$ and same third. $\alpha=8\pi G_N[6\alpha_{\rm KM}+1/(2880\pi^2)]$, $\beta=G_N/(360\pi)$, $K=8\pi G_N C_\omega=3\beta c_\omega$. Thus zero $\alpha$ is tuned. With $0<c_\omega<1$ on the regular upper branch, $L_+\le\chi_0<\pi/2$ keeps the generator from the center inside the star with finite negative **future half** integral. This is not the complete line of draft §4.3.
* **R16v4P4.** [19, v2 (6)](https://arxiv.org/pdf/2007.14311v2#page=2), [Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=6), [(63), (74)–(79), ground evaluation, (95)–(98)](https://arxiv.org/pdf/2007.14311v2#page=10): for the symmetric static state $a_n\ge0$, coincidence cancels the Gegenbauer denominator; two time derivatives yield the increment $\sum a_n(n+1)^2/a_0^2$. The nonstationary slice calculation in v5 is separate.
* **S11a open.** No usable full equations from [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) (APS PDF access denied) or [Starobinsky 1980](https://doi.org/10.1016/0370-2693%2880%2990670-X) (publisher PDF denied). Neither an abstract, [16] nor [17] closes these gaps.

## 6. Formal and revision evidence; remaining dispositions

**R1 partial, R16a addressed, S12b partial.** I fetched all nine files per project anonymously at [e23beb54](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs). They match the local exports, all seven hashes in each `SHA256SUMS` and receipt map, and both Challenge/Main bindings per project. I inspected the existing status records only; no proof job. Both report intact Challenges. Actual SHA-256:

| Project | Challenge | Main | Receipts |
|---|---|---|---|
| [A07d](../proofs/anec-m2-gh-6/) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | `25bea1a778e98130895fc6ef638ffaa1afe87b028f4171aa8ceadc987b4f579d` |
| [A07j](../proofs/anec-m2-gh-7/) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` | `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | `bd868a67c69f3f89af50e88e433caafb15c10772412efe7d24467ab5b7cde055` |

* [A07d Challenge 12–32,49–72](../proofs/anec-m2-gh-6/Challenge.lean#L12) vs [Main 236–280](../proofs/anec-m2-gh-6/src/Main.lean#L236): all five definitions and theorem type match textually. `v1,v2,v3` are $u,z,j$; `Yc,Xc,rc,Nc,Bc` include `deriv rc`. Four interior jet conditions on `Ioo`, sign and strict test everywhere there, filters `𝓝[>] p`, `𝓝[<] q` and two separate profile-limit implications. No positive $v$ premise; the short-height comment is too broad by itself. Universal cosine and automatic clauses independent. [A07j Challenge through 48,62–95](../proofs/anec-m2-gh-7/Challenge.lean#L62) vs [Main from 246](../proofs/anec-m2-gh-7/src/Main.lean#L246): all eight definitions and type match; `wj,Qs,B2` use the shifted limits. The algebraic clause 4 uses $d_s>0$ and the two lower bounds on its `K` (not radiation) without an $\alpha$ guard. Clause 5 needs the sign and both bounds with a strict product. The specifications' `sorry` is not submitted proof. No certification of the metric reduction, domains, averages, weak bracket, density argument, hand thresholds, numerical tests or states.
* Lean `v4.35.0`, both implicit flags false, `Statements` importing Mathlib, resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` matches both Lake requirements and export heads. Same eight inherited pins (prefixes): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. The manifests have **different** hashes `a7d06b1afdcd…` and `21c0a3ac8ab3…` despite equal package arrays; v5 corrects the older closeout. Preserve the `inputRev` tag versus commit warning. Configs compare `Challenge` with `Main` at `ClosedRigid.closed_rigid` and `ClosedRigid2.closed_rigid2`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Records report run-file configuration, matching sidecars, plain `nanoda, lean-default`, paranoid adding `leanchecker-paranoid, lean4lean, con-leche, con-ron`.
* Internal status, 12 December 2026 UTC: A07d creation 05:51:29 → proved attempt 184 at 05:51:53 → plain 146 at 05:53:17 → paranoid 148 at 05:57:32. A07j 07:12:17 → proved attempt 194 at 07:12:41 → 160 at 07:14:03 → 167 at 07:54:35. All four reported accepted exit 0. Board references 1111/1180 and 1566 are not authenticated comparator records or human review.
* I compared public commit records, draft bytes at each revision, and additions of all seven prior reports and both proof pairs. UTC December 2026: [12, 06:17:31 v1 + report 1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) `4e1524e1be27` → [08:25:07 reports 2–3](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → [09:11:40 simultaneous backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) (v1 unchanged) → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `410906ff8252` → [13, 05:25:44 v3 + 4–5](https://github.com/benbromhead/alcubierre_metric/commit/166bb14813eb0c821f8282ddf7916bece1e9a740) `6d64882e3569` → [28, 15:28:35 v4 + 6–7](https://github.com/benbromhead/alcubierre_metric/commit/ded5993152faae93bb2da0bfd17506e4d4181f77) `f9e16e1238c0`. Not public challenge-first ordering or proof of priority. Pre-backfill operations, historical raw runs, checker and package bytes remain internal-only or unavailable, not replayable as a historical run. [Fresh pinned comparison](../proofs.md) in both modes remains open.

**R16v3M4, S08a–e, S10e.** The shared substitutions in §3.3 use $k/a^2$ and reserve the tangent for closed slices. [A08a coupling 2,4](../proofs/anec-effective-coupling/Challenge.lean#L277) and [amplitude 1–2](../proofs/anec-small-curvature/Challenge.lean#L291) require a two-sided complete null geodesic (nonzero tangent, all real affine parameters), global residual sign via `T_anom` and `FieldEq`. The spatial Schouten eigenvalue $X/2$ gives $F$. These flat sufficient tests overlap; no general sharp $9/11$, $9/7$ or negative-$\beta$ extension follows. [A09b I–II](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L36) uses positive $\alpha$ and both signs **where $Y>0$** in I, zero $\alpha$ separately algebraic, global NEC and $\beta+9\alpha\le0$ for monotonicity in II. A02 is outside round FRW; A03 loses the amplitude/floor controls. [A03 §§4.5,5](positive-coupling.md#45-a-simultaneous-amplitude-and-variation-test) distinguishes hemisphere from full extension. S03a–e are not a new check of all rational cells, DEC or the mirror here; the floor and field comparisons are the relevant transfers.

**R16v3P5, R23b.1, R23v3E12/.1.** Current [Track A row 4](frw-anec-classification.md#L123) and [§4.3](frw-anec-classification.md#L501) pair $Q_s$ with $B_s$, distinguish the two algebraic tests, say **noncosines** and include the endpoint argument. Do not revive the stale wording objection. Table 2's regular round range is not by itself v5's automatic end proof. Here $\chi$ corresponds to $\varrho$ there. No sibling clearance.

**R3–6, R7, R9, S10a–e, S12a–c, R8.** Joint variation, cuts, energy conditions and full sphere checked above for this manuscript, not closure of A01/A02. Keep one flat-first synthesis and this technical companion, not a second classification. The local template, dictionary, notation key, numbered references and open cells support that distinction. Conditional cosmology, not propulsion, P05 or a certified discovery pipeline. S10.1–10 correspond in order to R3, R7/S10a, R9/S10c, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. S12a: correctness side only. S12b: reproducible local reduction and ordering, no independent replay. S12c/R8: preserve objections and recheck changed bytes; human specialist review outstanding.

## 7. Separate analytical leads, outside v5 and both receipts

Scope: [06:00 journal](../../logs/20261229T060002Z.md#averaging-the-shifted-identity), lines 1–50 SHA-256 `c65b772ef35533e2c2c07eed5fec5ff082a04a758f29f938f5f22ca22e4f7c97` and [“A sharp boundary for the averaged premise”](../../logs/20261229T060002Z.md#a-sharp-boundary-for-the-averaged-premise), lines 52–89 `8ce8c921e6360bdda798b7df97bbb34202dfcacefc1b97f4d9dc9037b09755ee`. These are separate mathematical checks, not a disposition on a changing journal.

**A07j.8.** For smooth positive $v$, $J>0$, $K=0$, fixed $s$, $b\ge0$, $Q_s\ge0$, integration of (6) on compact intervals gives $J\int N$ as the primitive difference times $J$ minus nonnegative costs. Independent-endpoint lower limit $\ge0$ and zero primitive limits kill both costs on every compact subinterval. Strict $Q_s$ suffices. With $b>0$ one gets $W'=(1-s)TW$. If $W\not\equiv0$, it is nowhere zero and $Q_s\equiv0$. In fact the continuation is explicit:

$$
 W=k_0(1+T^2)^{(1-s)/2},\qquad
 v=\frac{a_0+k_0\int_0^T(1+u_0^2)^{-s/2}du_0}{\sqrt{1+T^2}}.
$$

The real-analytic identity continues to zero even across a sign change of $v$. My linear coefficient is $8a_0 k_0(bs-C/3)$. For $a_0\ne0$, $C=3bs$ makes the cubic $-20bs^2a_0k_0/3$; $s=0$ would leave $Q_s=1$. For $a_0=0$, $Ck_0^2=3$, the quadratic divided by $k_0^2$ is $-C+6bs+Cs/3$, the quartic before substitution $-Cs/18-Cs^2/6-16bs^2/3$. Thus $0<s<3$ and the latter becomes $-Cs(51-7s)/54<0$. This rules out equality without relying on discrete samples.

**A07j.8a.** With $b=0$ a component of nonzero $W$ has $C>0$, $\Xi=3/C$ and strictly monotone positive bounded $g=v/\cos\eta$ since $\Xi\ge2g^2$. At an interior component boundary $W=0$; at a pole bounded monotonicity gives a sequence $W\to0$ or $|g'|=|W|/\cos\eta$ would have divergent integral. Using $\Xi=W^2-4wgW+6g^2$ gives the same positive limit $1/\sqrt{2C}$ at both boundaries, impossible. This uses the full strip, not a derivative limit at a regular interior cut.

**A07j.8b.** The short-strip counterexample survives. The transformed right side has $P(0,z_0)=\sqrt{4+12z_0}-2-2z_0$, hence derivative $-1/2$ at $z_0=1$. On a small symmetric complex disk the stated branch is analytic and even; the inverse of $w\partial_w+1/2$ on the even analytic subspace has sup norm at most 2 by the integral kernel. Thus the two quarter bounds preserve the ball and give contraction constant below $1/2$. Conjugation gives a real solution. Expanding $\Xi=6$ one step farther gives $g=1-w^2-9w^4/10+O(w^6)$. The negative right side for $0<g<1$ stays bounded away from zero after any positive start until the first zero; division by $1-w^2$ forces a transverse crossing before 1. Both simple zeros give infinite cosmic and affine tails, compact spatial sections, bounded-below radius, complete achronal lines and the same $C^2$ obstruction. $Q_s=0$, $B_s\to0$, and smooth extension of the scalar jets to the ends yields residual integral zero but geometric integral $-2J\int W^2<0$. At the center $N=-2$; all three tensors fail all four global tests.

**Further analytical bounds on .8b.** On the right $P_0=-W>0$. Differentiating $\Xi=6$ gives
$$
 X=6-2wgP_0-5g^2,\qquad
 Y=\frac{gP_0(wP_0+4g)}{P_0+2wg}.
$$
Thus $0<Y\le wgP_0+4g^2<6-X$. By symmetry $A=9/2$ and $\inf F=-2$, both limiting, not attained. Also $Y$ is a convex combination of $4g^2$ and $P_0^2/2$ with weights proportional to $P_0,2wg$, so $\|Y\|_\infty\le4$. The expansion $v=1-3\eta^2/2-\eta^4/40+O(\eta^6)$ gives $\ddot Y(0)=-12/5$, hence $D_2(\sqrt\beta)\ge3/20$ at $\beta=1/4$. It fails variation **as well as** amplitude. §8 gives independent unvalidated crossing estimates only.

**A07j.9/.9a.** Whole cosmic axis, height $\le\pi$, $0<S_X<\infty$ give both zero ends and $v=O(d)$. If $r$ had no sequence tending to zero at an end it would be of fixed sign and bounded away from zero eventually. Integrating $U'=r/v^2$ gives eventual fixed sign and magnitude at least a constant over $d$; subtracting bounded $2X$ and dividing by $v$ in $v''=-Y/v-v$ forces a one-signed $d^{-2}$ lower bound in magnitude, contradicting bounded $u$. Two **independent** sequences suffice for the liminf test, not for convergence of arbitrary primitives. For a noncosine a compact positive cost then forces a strictly negative lower residual integral, possibly $-\infty$. No import of the pointwise bootstrap. Bounded amplitude with $\beta>0$ bounds $X$ by inversion. The escaping-maximum proof and half-shift expansion of §2 above need no sign premise beyond the new averaged one, giving both stated sufficient ranges.

**A07j.10–.10c / R16v5E2.** I support the sharp high-ratio boundary **for the averaged premise**. For $C\ge9b/8$, $b>0$, write $L_c=2C-b/2$. Either $A\le\max(12b,3\beta)/L_c$ or $F\ge1-C/L_c$ gives $L_cS_X\le1$ as above, so the strict interior remainder suffices. Conversely write $v=h\operatorname{sech}\zeta\,m_p$, $m_p=1+\tau\int_{-\infty}^\zeta Z$. Then $u=h(\tau Z-wm_p)$, $W=h\tau Z$, $Y=h^2\tau m_p(wZ-Z_\zeta)$, $\partial_t=hm_p\partial_\zeta$ and $\Xi/h^2=6m_p^2-4\tau wm_p Z+\tau^2Z^2$. For **fixed** compact pulse the tails are exact cosines and all these estimates are uniform as $\tau\to0$. The negative geometric integral at $J=1$ is $-2h^2\tau^2\int Z^2\operatorname{sech}\zeta\,d\zeta$. Dividing $-\int N$ by its magnitude leaves $1-2Ch^2+2bh^2\mathcal Q$ in the limit, where $Z=\sqrt{\cosh\zeta}\,\phi$ gives
$$
 \mathcal Q=\frac14+\frac{\int(\phi_\zeta^2+\operatorname{sech}^2\zeta\,\phi^2/4)d\zeta}{\int\phi^2d\zeta}.
$$
The cross term contributes **positive** $\operatorname{sech}^2\zeta/2$ before combination with $\tanh^2\zeta/4$. Translation then dilation on a far-right interval drives the excess to zero, never attained on a nonzero compact test. Choose $h^2>1/L_c$ first, then a fixed test with strict negative limiting cost. Small $\tau$ preserves positive residual average and negative geometric and model averages on every line. The full strip, full sphere, positive lower radius and divergent time tails give completeness, achronality and the same smooth extension obstruction. Both thresholds are approached, not contradicted at equality.

For the second pulse fix a wide plateau first, then its large amplitude to dominate the first pulse in the global norm, then translate far enough that both weighted costs are negligible. On its support derivatives of $\tanh\zeta$ go uniformly to zero, and the first two derivatives of the limiting $Y/(h^2\tau)$ divided by the plateau amplitude are $O(1/\text{width})+o(1)$. Only **then** choose $\tau$ small, controlling $m_p$ and its derivatives on the now fixed supports. This works for finitely many fixed lengths and global ratios, not pointwise slow variation. The plateau limit $N/Y\to-2(1-Ch^2)+8bh^2$ need not be negative. On an exponential right taper at distance $d_r$ from its edge, $Y>0$, $Y_\zeta/Y\sim-d_r^{-2}$ and $Y_{\zeta\zeta}/Y\sim d_r^{-4}$ for the unit exponential scale. Hence $N/Y\to-\infty$ at fixed small $\tau$; the total and residual fail NEC, the model fails by its negative integral. All three therefore fail all four global conditions; no matter realization. Uniform convergence gives the limiting infimum of $F$, not necessarily an attained minimum on every perturbation.

At $\chi=32$, $(25,2,2)$ in **Majorana** units gives $(-5,160)$, $A_*=192/239$, floor $119/239$. At $\beta h^2=0.27$ the limits are $A=0.81,F=0.49375,f=1.03375,R\ell_P^2=7.29\pi/n$, below unit Planck scalar curvature for $n\ge23$ copies. The crossing of $9/11$ at $51/2$ follows by solving $3/(4-17/(2\chi))=9/11$. No conclusion about the pointwise NEC gap.

**Independent rigorous sign for the particular .10c bump.** Put $x_b=(\zeta-20)/10$, $t_b=x_b/\sqrt{1-x_b^2}$. The squared bump becomes $e^{-2t_b^2}$. Before dilation the derivative quotient is
$$
 \frac{4\int t_b^2(1+t_b^2)^{3/2}e^{-2t_b^2}dt_b}
 {\int(1+t_b^2)^{-3/2}e^{-2t_b^2}dt_b}.
$$
Bound the numerator weight by $4t_b^2(1+t_b^2)^2$ and the denominator weight below by $1-3t_b^2/2$. In units of the Gaussian integral the bounds are $55/16$ and $5/8$ by moments $1/4,3/16,15/64$. Thus $\mathcal Q\le1/4+11/200+e^{-20}<0.306$, well below the sign threshold $20/27$. This proves the limiting sign, not the decimal or any fixed finite-$\tau$ error bar. The extra pulse need only preserve strict slack.

## 8. Independent runnable calculation

Executed in isolated Python eval, not a manuscript script or a proof job. Reproduce with `python3 -` and the block on stdin, standard library with assertions enabled. First part: $h=1$ after rescaling, $x$ in code is $\xi$, second polynomial variable $1000\varepsilon$. `D` gives the time derivative divided by $\sin\eta$; `S` differentiates $\sin\eta$ times a polynomial. `E,L` are the two mixed Ricci entries from §2 above. `strip` divides by $\varepsilon\xi^2$. The first printed evaluations use $\varepsilon=0.001$. For the three enclosures the coefficient absolute sum controls the whole square; affine dependence on the two normalized couplings makes its four vertices sufficient. The columns after those vertices are a lower bound on the quotient-derivative numerator, upper bound on $|M_c|$, lower bound on $\rho_D/h^2$ (using $X/h^2\ge1$). Threshold output is rounded. The final two loops are **samples only**: RK4 seeded with the quartic short-strip series and composite Simpson on the compact bump, direct square versus integrated square and limiting signed cost.

```python
from fractions import Fraction as F
from itertools import product
from math import asin,cosh,exp,fsum,pi,tanh
class P(dict):
    def __add__(p,q):
        d=p.copy()
        for k,c in pol(q).items(): d[k]=d.get(k,0)+c
        return P((k,c) for k,c in d.items() if c)
    __radd__=__add__
    def __mul__(p,q):
        d={}
        for (i,j),c in p.items():
            for (k,l),a in pol(q).items():
                r=(i+k,j+l); d[r]=d.get(r,0)+a*c
        return P((k,c) for k,c in d.items() if c)
    __rmul__=__mul__
    def __neg__(p):return -1*p
    def __sub__(p,q):return p+(-q)
    def __rsub__(p,q):return q+(-p)
    def dx(p):return P(((i-1,j),c*i) for (i,j),c in p.items() if i)
    def val(p,x):return sum(c*x**i for (i,j),c in p.items())
    def norm(p):return sum(map(abs,p.values()))
def pol(q):return q if isinstance(q,P) else P({(0,0):F(q)})
x=P({(1,0):F(1)}); eps=P({(0,1):F(1,1000)})
m=1+eps*x*x; j0=5*m-4
D=lambda p:-2*x*m*p.dx()
S=lambda p:x*m*p+(1-x)*D(p)
H2=(1-x)*j0*j0; g=x*m*m; X=H2+g
E=3*(S(j0)+H2); L=S(j0)+3*H2+2*g; R=E+3*L; d=L-E
HR=(1-x)*j0*D(R); R2=S(D(R))
t1=-6*HR-R*R*F(1,2)+2*R*E
t3=(3*L*L-E*E)*F(1,2)+F(2,3)*R*E-R*R*F(1,4)
Z=(R2-HR)*F(1,6)
def strip(p):
    assert all(i>=2 and j>=1 for i,j in p)
    return P(((i-2,j-1),1000*c) for (i,j),c in p.items())
print('Z at 5/6,1',strip(Z).val(F(5,6)),strip(Z).val(1))
for a,beta in product([F(-1,10**6),F(1,10**6)],repeat=2):
    rho=R*F(1,2)-E+(a/6)*t1+beta*t3
    N=d+(a/3)*(R2-HR-R*d)+beta*d*(L+E-F(2,3)*R)
    assert not D(rho)+3*j0*N
    M=F(-1,8)*strip(N); T=m*(6*x-5)
    C=2*beta+4*a; m1=F(1001,1000)
    assert M.val(1)==m1*(1-C*m1**2+4*a*(3-F(2,1000))*m1)
    slope=m*M.dx()-4*m.dx()*M
    vals=[6-(slope-6).norm(),F(5005,1000)+(M-T).norm(),3-(rho-3*X).norm()]
    print(a,beta,*[f'{float(z):.8f}' for z in vals])
e=1e-6/(360*pi); m0=1.001
print('threshold',f'{6000*(1-52*e*m0**2-72*e*2.998*m0)/m0**3:.9f}')
def crossing(n):
    f=lambda x,g:(2*x*g-(4*x*x*g*g+6*(1-g*g))**.5)/(1-x*x)
    h=1/n; x=h; g=1-h*h-.9*h**4
    while x+h<1:
        a=h*f(x,g); b=h*f(x+h/2,g+a/2); c=h*f(x+h/2,g+b/2); d=h*f(x+h,g+c)
        q=g+(a+2*b+2*c+d)/6
        if q<=0:return x+h*g/(g-q)
        x+=h;g=q
for n in [1024,4096,16384]:
    w=crossing(n); print(n,f'{w:.9f}',f'{2*asin(w):.9f}')
for n in (512,2048,8192):
    den=[]; direct=[]; parts=[]
    for i in range(1,n):
        x=2*i/n-1; r=20+10*x; u=1/(1-x*x)
        w=exp(2-2*u)*(2 if i%2==0 else 4); d=-x*u*u/5
        den.append(w); direct.append(w*(d-.5*tanh(r))**2)
        parts.append(w*(d*d+.25/cosh(r)**2))
    q=fsum(direct)/fsum(den); q2=.25+fsum(parts)/fsum(den)
    print(n,f'{q:.12f}',f'{q2:.12f}',f'{1-.27*(120-2*q)/32:.12f}')
```

Observed output:

```text
Z at 5/6,1 2992209121/223948800 -3006003/62500
-1/1000000 -1/1000000 5.94562126 5.00524769 2.99999605
-1/1000000 1/1000000 5.94564310 5.00520453 2.99999626
1/1000000 -1/1000000 5.94565474 5.00520453 2.99999626
1/1000000 1/1000000 5.94563012 5.00524769 2.99999605
threshold 5982.034521632
1024 0.726436258 1.626244009
4096 0.726403309 1.626148122
16384 0.726386729 1.626099874
512 0.280776091313 0.280776091313 -0.007761903459
2048 0.280776091313 0.280776091313 -0.007761903459
8192 0.280776091313 0.280776091313 -0.007761903459
```
